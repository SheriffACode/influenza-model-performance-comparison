"""Compare exported calibration metrics, the final paper and new curve fits."""
from pathlib import Path
import runpy
import pandas as pd
import matplotlib.pyplot as plt
import analysis

def main(out):
    analysis.observed_and_report(out)
    analysis.refit(out)
    dims = ["Model", "Error"]
    archived = pd.read_csv("data/calibration_exports.csv")
    report = pd.read_csv("data/report_table_6.csv")
    if len(archived) != 12 or archived.duplicated(dims).any():
        raise ValueError("Expected four models under three error structures")
    joined = archived.merge(report, on=dims, validate="one_to_one", suffixes=("_export","_paper"))
    assert len(joined) == 12
    joined.to_csv(out/"source_comparison.csv", index=False)
    ranked = archived.sort_values("MAE")
    ranked.to_csv(out/"calibration_ranking.csv",index=False)
    fig,axes=plt.subplots(1,2,figsize=(11,5.6),sharey=True,gridspec_kw={"width_ratios":[1.3,1]})
    colors = ["#0b746e" if x=="Gompertz" else "#496887" for x in ranked.Model]
    names = ranked.Model+" / "+ranked.Error
    axes[0].barh(names,ranked.MAE,color=colors,height=.63)
    axes[0].invert_yaxis()
    axes[0].set(xlabel="Mean absolute error (pupils)",xlim=(0,75))
    axes[1].axvline(95,color="#b8542f",ls="--",lw=1.3)
    axes[1].scatter(ranked.PI95_coverage_pct,names,color=colors,s=42)
    axes[1].set(xlabel="95% interval coverage (%)",xlim=(0,118))
    for i,r in enumerate(ranked.itertuples()):
        axes[0].text(r.MAE+1,i,f"{r.MAE:.2f}",va="center",fontsize=9)
        axes[1].text(r.PI95_coverage_pct+2,i,f"{r.PI95_coverage_pct:.1f}",va="center",fontsize=9)
    for ax in axes:
        ax.spines[["top","right","left"]].set_visible(False)
        ax.tick_params(axis="y",length=0)
    fig.suptitle("English boarding school, 1978   |   Calibration across 14 days",fontsize=15,weight="bold",color="#173450")
    fig.tight_layout()
    fig.savefig(out/"performance.png",dpi=130)
    plt.close(fig)
    task=runpy.run_path("course-materials/assignment_results.py")
    task["run"](out/"assignments")
    task["compare_skill"](out/"assignments")
    fit=pd.read_csv(out/"new_fits.csv")
    assert len(fit)==168 and fit.Fitted.notna().all()
