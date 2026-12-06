# Layer-aware residual pathways and over-smoothing in deep GNNs

Code that accompanies the manuscript

> **A Theoretical Analysis of Over-Smoothing in Deep Graph Neural Networks: Layer-Aware Residual Pathways and Their Effect on Expressivity**
> Dharmendra Kumar. Submitted to *Neurocomputing*.

The paper is theoretical. This repository contains the scripts that check every theorem numerically on synthetic graphs and that generate the figures. No dataset is needed: all graphs and features are generated from fixed random seeds.

## What is checked

| Paper item | Where it is checked |
|---|---|
| Lemma 2 (elementary inequalities), Theorem 1 (contraction), Theorem 2 (exact linear dynamics) | `src/larp_verify.py`, per-schedule lines of the output |
| Theorem 3 (two-sided exponential bounds and summability dichotomy) | `src/larp_verify.py`, `T3=[lower, upper]` column |
| Theorem 4 (critical depth, polynomial rates) | `src/larp_verify.py`, critical-depth tables; Figure 5 |
| Theorem 5 (degrees of freedom, Jacobian rank) | `src/larp_verify.py`, Jacobian-rank lines |
| Theorem 6 (condition number) | `src/larp_verify.py`, condition-number lines |
| 20 random graphs, five further graph families (Table 8) | end of the `larp_verify.py` output |
| Worked example of Procedure 1 (Section 3.9) | last lines of the `larp_verify.py` output |
| Figures 3, 4, 5 and the graphical abstract | `src/make_figures.py`, `src/make_graphical_abstract.py` |

`applies=False` in the output marks rows whose gate exceeds 1/4 (the GCN, gate 1). Theorem 3 is not claimed there, and the script reports it only for completeness.

## Quick start

```bash
python -m venv .venv && source .venv/bin/activate   # optional
pip install -r requirements.txt
bash reproduce.sh                                    # about one minute
```

`reproduce.sh` runs the three scripts in order. It writes:

* `results/verification_output.txt`: the full printed log (a copy from the run used for the paper is already included);
* `results/larp_results.json`: the numbers behind the tables;
* `figures/`: `fig_smoothing.pdf`, `fig_gain.pdf`, `fig_critical.pdf`, `graphical_abstract.{pdf,png}`.

You can also run each script on its own from the repository root, for example `python src/larp_verify.py`.

## Repository layout

```
src/larp_verify.py              theorem checks, graph families, worked example
src/make_figures.py             Figures 3-5
src/make_graphical_abstract.py  graphical abstract
results/                        output of the run reported in the paper
figures/                        figures as used in the paper
reproduce.sh, requirements.txt
```

## Model in one line

Layer ell computes `H_l = sigma(((1 - eps_l) I + eps_l A_hat) H_{l-1} W_l)`, where `A_hat` is the symmetrically normalised adjacency matrix with self-loops and `eps_l` in (0, 1] is a scalar gate. With `eps_l = 1` this is a GCN layer. The total diffusion time `sum_l eps_l`, not the depth, decides whether the representations collapse.

## Environment

Tested with Python 3.13, NumPy 2.5 and Matplotlib 3.11. The code only needs NumPy and Matplotlib and should work on any recent version. Runs are deterministic: seed 7 is used for the main tables, seeds 100 to 119 for the 20-graph robustness check, and seeds 0 to 2 for the other graph families.

## Citation

Please cite the paper. The reference below is a placeholder until the paper is published (see also `CITATION.cff`).

```bibtex
@article{kumar2026larp,
  author  = {Kumar, Dharmendra},
  title   = {A Theoretical Analysis of Over-Smoothing in Deep Graph Neural Networks: Layer-Aware Residual Pathways and Their Effect on Expressivity},
  journal = {Neurocomputing},
  year    = {2026},
  note    = {Under review}
}
```

## Licence

MIT, see `LICENSE`.
