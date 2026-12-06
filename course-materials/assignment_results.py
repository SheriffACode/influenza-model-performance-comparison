"""Replot the reported course metrics for assignments 3 to 7.

Run with Python, pandas and Matplotlib. The comparison plots summarize the
original Overleaf tables. They do not refit the third-party course toolboxes.
Assignment 7 uses skill-scores1.csv from the original statistical dashboard.
"""
from pathlib import Path
from io import StringIO
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import pandas as pd

# Assignment, stage, model, MAE, MSE, interval coverage in percent, WIS
rows = [
    (3,"Calibration","NLS",5.6929,48.2741,94.12,3.2522),
    (3,"Calibration","Poisson MLE",5.7339,59.6896,58.82,3.8702),
    (3,"Forecast","NLS",136.1902,24018.4767,20,106.5195),
    (3,"Forecast","Poisson MLE",65.4426,7980.3007,60,53.3731),
    (4,"Calibration","Normal",12.6811763,587.488555,92.8571429,9.95597071),
    (4,"Calibration","Negative binomial",11.6336186,628.077965,94.2857143,8.05925057),
    (4,"Forecast","Normal",478.712807,335374.484,6.666666667,441.825414),
    (4,"Forecast","Negative binomial",592.8949206,497409.2262,3.333333333,537.2213478),
    # Forecast coverage comes from the original per-model tables.
    (5,"Calibration","Poisson",3.911765,24.25,100,2.230592),
    (5,"Calibration","Negative binomial",3.823529,22.764706,100,2.333766),
    (5,"Forecast","Poisson",281.8,114693,0,255.080656),
    (5,"Forecast","Negative binomial",268.85,103816.225,20,204.346522),
    (6,"Calibration","Rank 1",185.60,67838.88,93.33,121.18),
    (6,"Calibration","Rank 2",191.12,70851.99,93.33,125.37),
    (6,"Calibration","Rank 3",195.89,71348.85,94.67,126.09),
    (6,"Calibration","Rank 4",195.19,71468.02,92,126.20),
    (6,"Forecast","Rank 1",336.92,170103.74,80,214.64),
    (6,"Forecast","Rank 2",223.77,77712.07,100,142.77),
    (6,"Forecast","Rank 3",316.61,142650.33,80,192.78),
    (6,"Forecast","Rank 4",400.53,225903.72,80,256.56),
    (6,"Forecast","Ensemble 2",335.38,168871.80,80,210.37),
    (6,"Forecast","Ensemble 3",335.06,168612.51,80,210.20),
    (6,"Forecast","Ensemble 4",336.36,169623.01,80,210.11),
]


def run(out):
    out.mkdir(exist_ok=True,parents=True)
    df = pd.DataFrame(rows,columns=["assignment","stage","model","MAE","MSE","Coverage (%)","WIS"])
    df.to_csv(out/"reported_assignment_scores.csv",index=False)
    for (number,stage),part in df.groupby(["assignment","stage"]):
        fig,axes=plt.subplots(2,2,figsize=(10,7))
        for ax,metric in zip(axes.flat,df.columns[3:]):
            ax.barh(part.model,part[metric],color="#126865" if stage=="Calibration" else "#51578e")
            ax.set_title(metric,loc="left")
            ax.invert_yaxis()
            if metric=="Coverage (%)":
                ax.set_xlim(0,100)
                ax.axvline(95,ls=":",color="black")
        fig.suptitle(f"Assignment {number}  |  {stage}")
        fig.tight_layout()
        fig.savefig(out/f"assignment_{number}_{stage.lower()}.png",dpi=160)
        plt.close(fig)


# Assignment 7 uses a different comparison unit. A separate panel shows each
# pair of models. Preserve undefined scores in the table but mask them in plots.
SKILL = """Location,Calibration,Date,Metric,Baseline Model,Comparison Model,Skill Score
US,75,2020-05-11,MSE,GLM,Prophet,21.38
US,75,2020-05-11,MAE,GLM,Prophet,11.27
US,75,2020-05-11,WIS,GLM,Prophet,24.6
US,75,2020-05-11,PI,GLM,Prophet,-Inf
US,75,2020-05-11,Winkler Score,GLM,Prophet,47.3
US,75,2020-05-11,MSE,GAM,Prophet,-2678.59
US,75,2020-05-11,MAE,GAM,Prophet,-487.45
US,75,2020-05-11,WIS,GAM,Prophet,-736.22
US,75,2020-05-11,PI,GAM,Prophet,92.85
US,75,2020-05-11,Winkler Score,GAM,Prophet,-2564.83
US,75,2020-05-11,MSE,ARIMA,Prophet,-4117.09
US,75,2020-05-11,MAE,ARIMA,Prophet,-631.87
US,75,2020-05-11,WIS,ARIMA,Prophet,-580.59
US,75,2020-05-11,PI,ARIMA,Prophet,93.33
US,75,2020-05-11,Winkler Score,ARIMA,Prophet,-1312.14
US,75,2020-05-11,MSE,Prophet,GLM,21.38
US,75,2020-05-11,MAE,Prophet,GLM,11.27
US,75,2020-05-11,WIS,Prophet,GLM,24.6
US,75,2020-05-11,PI,Prophet,GLM,-Inf
US,75,2020-05-11,Winkler Score,Prophet,GLM,47.3
US,75,2020-05-11,MSE,GAM,GLM,-3434.36
US,75,2020-05-11,MAE,GAM,GLM,-562.07
US,75,2020-05-11,WIS,GAM,GLM,-1009.04
US,75,2020-05-11,PI,GAM,GLM,100
US,75,2020-05-11,Winkler Score,GAM,GLM,-4956.74
US,75,2020-05-11,MSE,ARIMA,GLM,-5264.14
US,75,2020-05-11,MAE,ARIMA,GLM,-724.84
US,75,2020-05-11,WIS,ARIMA,GLM,-802.64
US,75,2020-05-11,PI,ARIMA,GLM,100
US,75,2020-05-11,Winkler Score,ARIMA,GLM,-2579.65
US,75,2020-05-11,MSE,Prophet,GAM,-2678.59
US,75,2020-05-11,MAE,Prophet,GAM,-487.45
US,75,2020-05-11,WIS,Prophet,GAM,-736.22
US,75,2020-05-11,PI,Prophet,GAM,92.85
US,75,2020-05-11,Winkler Score,Prophet,GAM,-2564.83
US,75,2020-05-11,MSE,GLM,GAM,-3434.36
US,75,2020-05-11,MAE,GLM,GAM,-562.07
US,75,2020-05-11,WIS,GLM,GAM,-1009.04
US,75,2020-05-11,PI,GLM,GAM,100
US,75,2020-05-11,Winkler Score,GLM,GAM,-4956.74
US,75,2020-05-11,MSE,ARIMA,GAM,-51.77
US,75,2020-05-11,MAE,ARIMA,GAM,-24.58
US,75,2020-05-11,WIS,ARIMA,GAM,18.61
US,75,2020-05-11,PI,ARIMA,GAM,6.67
US,75,2020-05-11,Winkler Score,ARIMA,GAM,47.01
US,75,2020-05-11,MSE,Prophet,ARIMA,-4117.09
US,75,2020-05-11,MAE,Prophet,ARIMA,-631.87
US,75,2020-05-11,WIS,Prophet,ARIMA,-580.59
US,75,2020-05-11,PI,Prophet,ARIMA,93.33
US,75,2020-05-11,Winkler Score,Prophet,ARIMA,-1312.14
US,75,2020-05-11,MSE,GLM,ARIMA,-5264.14
US,75,2020-05-11,MAE,GLM,ARIMA,-724.84
US,75,2020-05-11,WIS,GLM,ARIMA,-802.64
US,75,2020-05-11,PI,GLM,ARIMA,100
US,75,2020-05-11,Winkler Score,GLM,ARIMA,-2579.65
US,75,2020-05-11,MSE,GAM,ARIMA,-51.77
US,75,2020-05-11,MAE,GAM,ARIMA,-24.58
US,75,2020-05-11,WIS,GAM,ARIMA,18.61
US,75,2020-05-11,PI,GAM,ARIMA,6.67
US,75,2020-05-11,Winkler Score,GAM,ARIMA,47.01"""


def compare_skill(out):
    scores=pd.read_csv(StringIO(SKILL))
    scores.to_csv(out/"assignment_7_skill.csv",index=False)
    scores["Skill Score"]=scores["Skill Score"].replace([np.inf,-np.inf],np.nan)
    for metric,part in scores.groupby("Metric"):
        matrix=part.pivot(index="Baseline Model",columns="Comparison Model",values="Skill Score")
        fig,ax=plt.subplots(figsize=(6.4,5))
        clip=max(1,np.nanpercentile(np.abs(matrix.to_numpy()),75))
        im=ax.imshow(matrix,cmap="BrBG",vmin=-clip,vmax=clip)
        ax.set_xticks(range(len(matrix.columns)),matrix.columns)
        ax.set_yticks(range(len(matrix.index)),matrix.index)
        ax.set(xlabel="Comparison model",ylabel="Baseline model",title=f"Assignment 7 | {metric} skill score")
        for (i,j),val in np.ndenumerate(matrix.to_numpy()):
            if np.isfinite(val):
                ax.text(j,i,f"{val:.2f}",ha="center",va="center",color="white" if abs(val)>.65*clip else "black")
        fig.colorbar(im,ax=ax,extend="both",label="Skill score (color scale clipped at the 75th percentile)")
        fig.tight_layout()
        fig.savefig(out/("assignment_7_"+metric.replace(" ","_")+".png"),dpi=160)
        plt.close(fig)


if __name__=="__main__":
    out=Path("results/assignments")
    run(out)
    compare_skill(out)
    print("Saved assignment tables and figures in",out.resolve())
