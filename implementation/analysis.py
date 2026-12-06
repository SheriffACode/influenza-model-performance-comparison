"""Recreate the observed series and report comparison, then fit new curves.

Run python analysis.py from a working directory with numpy, scipy and matplotlib.
The first two tables are transcribed from the Fall 2024 report by Sheriff Akeeb,
Fadil-Rahman Ibrahim and Gerardo Chowell. The new fits are a separate analysis.
They do not require the course forecasting packages.
"""
from pathlib import Path
import csv

import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from scipy.integrate import solve_ivp
from scipy.optimize import least_squares

import pandas as pd
DATA = Path(__file__).resolve().parents[1] / "data"
table = pd.read_csv(DATA / "report_table_1.csv")
DAY = table.Day.to_numpy()
Y = table.Infected.to_numpy()
RECOVERY = table.Recovery.to_numpy()
ERRORS = ["Normal", "Poisson", "Negative binomial"]
scores = pd.read_csv(DATA / "report_table_6.csv")
REPORT = {name: part.iloc[:,2:].to_numpy().tolist() for name,part in scores.groupby("Model",sort=False)}


def write(path, header, rows):
    with path.open("w", newline="") as stream:
        out = csv.writer(stream)
        out.writerow(header)
        out.writerows(rows)


def observed_and_report(out):
    write(out/"observations.csv", ["Day","Infected","Recovery"], zip(DAY,Y,RECOVERY))
    fig, ax = plt.subplots(figsize=(8,4))
    ax.plot(DAY,Y,"o-",label="Pupils in bed",color="#14655f")
    ax.plot(DAY,RECOVERY,"s-",label="Recovery series",color="#c66232")
    ax.set(xlabel="Study day",ylabel="Number of pupils",title="English boarding school, 1978",xticks=DAY)
    ax.legend(frameon=False)
    fig.tight_layout()
    fig.savefig(out/"observations.png",dpi=180)
    plt.close(fig)
    rows = [(name,err,*stats) for name,data in REPORT.items() for err,stats in zip(ERRORS,data)]
    write(out/"reported_scores.csv", ["Model","Error","MAE","MSE","PI95_coverage_pct","WIS"], rows)
    fig, axes = plt.subplots(2,2,figsize=(11,7))
    for index,(ax,metric) in enumerate(zip(axes.flat,["MAE","MSE","95% interval coverage (%)","WIS"])):
        for j,(error,color) in enumerate(zip(ERRORS,["#176f72","#da8c42","#725899"])):
            ax.bar(np.arange(4)+(j-1)*.24,[v[j][index] for v in REPORT.values()],.23,
                   color=color,label=error)
        ax.set_xticks(range(4),list(REPORT))
        ax.set_title(metric,loc="left")
        if index==2:
            ax.axhline(95,ls=":",color="black",lw=1)
    fig.legend(*axes[0,0].get_legend_handles_labels(),loc="lower center",ncol=3,frameon=False)
    fig.suptitle("Model performance reported in the Fall 2024 project")
    fig.tight_layout(rect=(0,.06,1,.97))
    fig.savefig(out/"reported_comparison.png",dpi=180)
    plt.close(fig)


def curve(name, pars):
    # We compare observed prevalence with I(t) and three descriptive bell curves.
    # The growth-model derivatives are shape functions, not new incident cases.
    if name=="SEIR":
        beta, sigma, gamma, exposed = pars
        def rhs(t,x):
            s,e,i,r=x
            flow=beta*s*i/763
            return [-flow,flow-sigma*e,sigma*e-gamma*i,gamma*i]
        sol=solve_ivp(rhs,(1,14),[760-exposed,exposed,3,0],t_eval=DAY,rtol=1e-7,atol=1e-8)
        return np.maximum(sol.y[2],1e-9)
    if name=="GLM":
        # Generalized logistic growth with a free deceleration exponent.
        k,r,p,c0=pars
        def rate(c):
            return r*np.maximum(c,0)**p*(1-c/k)
        c=solve_ivp(lambda t,x: rate(x),(1,14),[c0],t_eval=DAY,rtol=1e-7,atol=1e-8).y[0]
        return np.maximum(rate(c),1e-9)
    scale,rate,center=pars[:3]
    z=np.exp(-rate*(DAY-center))
    if name=="Gompertz":
        return scale*rate*z*np.exp(-z)
    shape=pars[3]
    return scale*rate*z*(1+shape*z)**(-1/shape-1)


def residual(y,mu,error):
    mu=np.maximum(mu,1e-8)
    if error=="Normal":
        return mu-y
    dev=y*np.log(y/mu)
    if error=="Poisson":
        dev+=mu-y
    else:
        # Fixed dispersion is an explicit choice for this companion fit.
        r=10.
        dev-=(y+r)*np.log((y+r)/(mu+r))
    return np.sign(mu-y)*np.sqrt(np.maximum(2*dev,0))


def refit(out):
    starts={
        "SEIR":([3,1,.4,6],[.02,.02,.02,0],[12,10,5,300]),
        "GLM":([1600,1,.95,2],[300,.01,.5,.05],[5000,8,1,90]),
        "Richards":([1600,.8,6,.9],[300,.1,1,.05],[5000,3,13,6]),
        "Gompertz":([1600,.55,6],[300,.1,1],[5000,3,13])}
    fig,axes=plt.subplots(2,2,figsize=(11,7),sharex=True,sharey=True)
    rows=[]
    for ax,(name,(seed,lower,upper)) in zip(axes.flat,starts.items()):
        ax.scatter(DAY,Y,s=24,color="#182836",label="Observed",zorder=5)
        for err,color in zip(ERRORS,["#176f72","#da8c42","#725899"]):
            fit=least_squares(lambda p:residual(Y,curve(name,p),err),seed,bounds=(lower,upper),
                              x_scale="jac",max_nfev=300)
            if not fit.success:
                raise RuntimeError(f"{name} / {err} failed: {fit.message}")
            fitted=curve(name,fit.x)
            ax.plot(DAY,fitted,color=color,label=err)
            rows.extend((name,err,int(t),int(y),float(v)) for t,y,v in zip(DAY,Y,fitted))
        ax.set_title(name,loc="left")
    fig.supxlabel("Study day")
    fig.supylabel("Pupils in bed")
    fig.legend(*axes[0,0].get_legend_handles_labels(),loc="upper center",ncol=4,frameon=False)
    fig.tight_layout(rect=(.025,.025,1,.94))
    fig.savefig(out/"new_fits.png",dpi=180)
    plt.close(fig)
    write(out/"new_fits.csv",["Model","Error","Day","Observed","Fitted"],rows)


if __name__=="__main__":
    out=Path("outputs")
    out.mkdir(exist_ok=True)
    observed_and_report(out)
    refit(out)
    print("Saved the observed series, report comparisons and new fits in",out.resolve())
