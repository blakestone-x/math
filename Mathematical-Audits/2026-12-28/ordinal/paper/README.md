# How far can ordinal coverage fall?

**28 December 2026 · Four ordered labels · Research manuscript for review**

At a 90% target, every possible test observation can be missed even when the returned interval covers enough calibration observations. With nine independent calibration observations we get **85.7472%** coverage in a separate example. These are synthetic stress tests of a mathematical guarantee. They do not measure performance on a benchmark.

**[Read the seven-page manuscript](manuscript.pdf)** · [LaTeX source](manuscript.tex) · [Prior work and review](PRIORITY.md) · [Exact checks](verify.py) · [Correction](repair.py)

## What changed since our first audit

The [earlier certificate](../bisection.md) used five labels. Four are sufficient and minimal for this nesting failure. We now have an exact worst-case formula, including all positive search depths, and a depth-uniform result for independent samples. The repair uses established conformal methods. The [priority review](PRIORITY.md) separates those contributions.

Use the leftmost shortest mode-containing interval of mass at least $t$, a unique mode and weak radial monotonicity including equality at equal distances. Use exact bisection on $[.001,.999]$, requiring $k=N-h$ calibration hits on $N-1$ observations and returning the last successful upper threshold. Assume the initial upper threshold covers almost surely. For $1\le h<N$, the maximum exchangeable **number of errors out of $N$ possible holdouts** is

| Midpoint probes $D$ | Maximum errors |
|---|---|
| 1 or 2 | $h$ |
| 3 | $\min(N,2h)$ |
| 4 or more | $\min(N,(D-1)h-1)$ |

At $h=0$ the upper endpoint is always returned and the error count is zero. At $D=20$ and $N=100$, nominal levels of 90%, 95% and 99% have worst-case coverages of **0%, 6% and 82%**. This is specific to the rule and bracket above. Arbitrary-precision proofs and checks apply to the mathematical algorithm. Separate numerical checks cover selected inputs to the released Python implementation.

## Reproduction

Run from this directory with Python 3.10 or later. The exact checks use the standard library. Keep assertions enabled.

~~~sh
python3 verify.py
~~~

The optional replay uses NumPy and a separately obtained copy of the [upstream file](https://github.com/xrty/OCP/blob/676fbca8aeb7a2ede586d821eaddc687a4fa78fc/IMDB/ocp.py). Substitute the location of a checkout at the pinned revision in both commands.

~~~sh
git -C /path/to/OCP rev-parse HEAD
python3 verify.py --upstream /path/to/OCP/IMDB/ocp.py
~~~

Expected commit is 676fbca8aeb7a2ede586d821eaddc687a4fa78fc. The program checks the Git blob ID before compiling only the three inspected functions. It skips training and file loading. NumPy may warn about averages over empty label strata in the upstream diagnostics. Only the overall calibration rate enters the search. The replay compares every returned threshold to absolute tolerance $10^{-13}$ and every true-label membership exactly, including rows absent from calibration.

[Expected output](replay.txt) records a run with Python 3.12 and NumPy 2.3.5. Without the optional argument the first line is absent. The checks cover

- 3,024 sample-size, rank and depth combinations for the attaining construction, plus five larger or representative cases checked against upstream
- the exact count from all 5,005 histograms of nine independent observations on seven types, including multinomial weights and a second closed-form count
- a rational lower certificate for the asymptotic constant
- every unimodal row with a unique mode formed by normalizing weights in $\{0,1,2,3,4\}$ on up to six labels, and the radial path classification on up to four labels
- 9,002 multiset and rank checks for the repair, plus fallback and mass equality tests

## Building the paper

Use a LaTeX installation with geometry, amsmath, amssymb, amsthm, mathpazo, booktabs, TikZ, microtype and hyperref. The figure and references are in the source.

~~~sh
pdflatex -halt-on-error manuscript.tex
pdflatex -halt-on-error manuscript.tex
~~~

## Using the correction

[repair.py](repair.py) accepts rational probabilities, one-based labels and a prespecified increasing grid. This example exercises a mass equality.

~~~python
from repair import calibrate, predict

row = (".10", ".12", ".66", ".12")
grid = [".50", ".78", ".87425", ".999", "1"]
threshold = calibrate([(row, 1)], ".5", grid)
assert predict(row, threshold) == (1, 4)
~~~

The returned value `None` requests the full interval. The minimum-width claim concerns actual mass thresholds. A full fallback may include labels of zero probability. Grid selection from calibration labels and changing the tie convention after calibration are outside the guarantee.

**Next question.** Determine the optimal independent-sampling asymptotic constant. The lower and upper constants proved here differ. The exact exchangeable theorem does not resolve this question.
