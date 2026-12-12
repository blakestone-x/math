# A 43-test example of two-sided Gaussian FDR failure

**12 December 2026 · Computer-assisted proof proposal for independent review**

[Manuscript source](Gaussian-BH-43.tex) · [Proof and definitions](proof.md) · [Direct finite proof and supplement](direct.md) · [Internal referee report](audit.md)

For 42 true nulls and one alternative, form the ordinary two-sided Gaussian p-values and run the Benjamini–Hochberg step-up procedure at level $q$. The example has a positive-definite covariance matrix with positive pairwise correlations. Its false discovery rate exceeds $q$. This is a theoretical resolution of a finite-size question. The levels are exceptionally small. Nothing here suggests failure in a particular experiment at conventional levels.

| Normal threshold $u$ | $q=2\bar\Phi(u)$ | Proved lower threshold for FDR divided by $q$ in the positive-definite case | Evidence |
|---:|---:|---:|---|
| 27 | About $1.48\times10^{-160}$ | 1.000002 | [Supplement](refined.txt) |
| 28 | About $1.62\times10^{-172}$ | 1.0000035 | [Direct computation](moderate.txt) |
| 1,000,000 | $2\bar\Phi(10^6)$ | 1.00018 | [Transfer computation](certificate.txt) |

The manuscripts of [Dobriban](https://arxiv.org/abs/2607.12208) and [Meng](https://hexagonmath.org/pdf/2612.00070v1) establish relevant failure results. Meng gives a 44-test construction for unrestricted level. Here we condition on the alternative and allow negatively correlated residuals. The key is to apply an independent-residual calculation to the unconditional null baselines only. The term describing the change in rejection behavior when the alternative switches status retains the dependence. This distinction lets us bound the contribution of simultaneous null passes.

The smallest possible number of tests remains unknown here. The comparison is to the cited version of Meng. Search coverage and internal reproduction cannot establish priority or external acceptance.

## Reproduce

Use Python 3 with assertions enabled. The three certificates use python-flint 0.9.0. The two independent diagnostics use NumPy 2.3.5 and SciPy 1.17.0 and rely on a different recurrence. Only the certificate calculations include rigorous quadrature and tail bounds. Compile the article with two pdfLaTeX runs. The article contains the first two derivations at $u=10^6$ and $28$. The direct proof file adds $u=27$.

~~~sh
python3 prove.py
python3 moderate.py
python3 refined.py
python3 independent.py
python3 independent.py --refined
~~~

A sensitivity run of the transfer proof used 300 bits and 32 nodes on the larger range $[-40,24]$. The Taylor cutoff then has degree 63. Both lower bounds exceed 1.00020. See [output](alternate-panels.txt). Reproduce with

~~~sh
sed -e 's/ctx.prec=220/ctx.prec=300/' -e 's/m=23/m=32/' -e 's/-31,15/-39,25/' prove.py | python3 -
~~~

For external review, first reconstruct the decomposition conditioned on the sign of the common factor. Check the largest-crossing recurrence against the descending binomial calculation, then the negative-covariance inequality, and finally the integration error and one-sided tail deductions. The numerical excess is small enough that ordinary simulation would be uninformative.

The [supplement review](refined_audit.md) also checks the tail denominators and error terms using a 480-node implementation. Run `python3 refined_check.py` and compare [its output](refined-check.txt).
