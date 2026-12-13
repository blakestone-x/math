# How many dimensions and frequencies help at a fixed budget?

[33-page manuscript](paper/Heat-Transport.pdf) · [Editable source](paper/Heat-Transport.tex) · [Exact verification guide](certificate/README.md) · [Endpoint radius-count supplement](endpoint-count/README.md) · [Prescribed-accuracy shell complexity](shell-complexity/README.md) · [Dated research record](../../notes/Heat-spectrum-2026-12-12.md)

**Research draft for independent review, 12 December 2026.** The mathematics and the internal reviews are AI-generated. The argument has not undergone external peer review or proof-assistant verification.

## A finite comparison

Suppose the stirring in a unit-height periodic slab can be designed subject to a total squared gradient cost of at most $B^2$. Count the vertical direction in $d$. The question is how much mean heat can pass between two plates, relative to conduction alone. One more horizontal direction makes additional wavelengths available. Once all the optimal wavelengths fit, extra directions no longer help.

At $B=100$, Theorems 9 and 10 give strict bounds for the optimum $S_d$ and the complete set of squared horizontal frequencies used by every optimizer.

| Total dimension | Lower bound | Upper bound | Squared radii | Minimum real drivers |
|---|---:|---:|---|---|
| 2 | 11.0501864080701 | 11.0501864080704 | 36, 484, 2500, 2601 | 8 |
| 3 | 11.05628760266521301 | 11.05628760266521302 | 32, 433, 2458, 2465 | 8 |
| 4 and above | 11.05637611378641977 | 11.05637611378641978 | 32, 33, 441, 2466, 2467 | Between 8 and 10 |

**The plateau starting at dimension four is exact.** Relax the allowable squared radii to all positive integers. At this budget the only five active values in the relaxation are the squared lengths of $(0,4,4)$, $(1,4,4)$, $(0,0,21)$, $(0,21,45)$ and $(1,21,45)$. All fit in three horizontal coordinates. Their realizability proves equality, independently of the printed decimal precision. The [earlier enclosures](../dimension/README.md) left the gain from three to four open at this budget. The same question at $B=1000$ is separate.

Theorem 11 gives two wider intervals for strict comparison, using the physical dimension on both sides.

| Squared cost range | Guaranteed flux gain |
|---|---|
| $9600\le B^2\le10400$ | $S_3-S_2>0.00036$ |
| $9950\le B^2\le10050$ | $S_4-S_3>0.00000082$ |

The proof also keeps all supports and the exact plateau for $|B^2/10000-1|\le10^{-11}$. We do not know the largest interval of constant support. A change in the active set is compatible with a strict gain.

## What to verify

1. **Model and reduction.** The conductivity is $I+\tfrac12\sum_j u_j\otimes u_j$ with real smooth divergence-free no-slip fields, horizontal periods $2\pi$, unit diffusivity and unit temperature drop. The energy integral is normalized by horizontal area. A vertical test gives the upper bound. Pairs of sine and cosine modes attain the reduced problem. The model describes prescribed stirring white in time. No experimental or turbulent-flow claim follows.
2. **Continuum bounds.** The proof checks the energy outside the polynomial approximation space and at all omitted frequencies. The lower witness need only be clamped and piecewise smooth, by approximation. The nonlinear optimum is trapped between this trial and a dual upper bound. A spectral gap excludes other radii, then a separate upper bound after each deletion proves necessity.
3. **Dimension and driver counts.** Recheck the torus eigenfunction argument in [Shells.tex](paper/Shells.tex) and the six sumset tests in [planar.py](certificate/planar.py). A count of radii alone does not in general determine the number of drivers.
4. **Stability.** Check [interval.tex](paper/interval.tex) against the two interval programs. The second one recomputes norms by Legendre orthogonality and uses rounded published endpoints for the comparison. Both rely on the original gap bounds.
5. **High budgets.** Theorems 5–7 give the intermediate loss from a frequency ceiling, a simultaneous bound on the number of radii, and the limiting correction as a function of that ceiling. The [endpoint supplement](endpoint-count/README.md) closes the previously unresolved (s=O(1)) count criterion. The [shell-complexity supplement](shell-complexity/README.md) proves matching order bounds through fixed polynomial relative accuracy, an exact \(\Omega(\log^2B)\) radius obstruction and the leading-ratio threshold. The hard steps are localization at two walls, errors in cutting and inserting strips, and the rank estimates. The [separate correction analysis](../../transport-correction/README.md) has stronger numerical bounds on the unrestricted constant. The [earlier numerical trials](../heat/heat-notes.md) illustrate restricted families only.

## Replay

Use Python 3.10 or later, with assertions enabled. From this directory the following checks use only the standard library.

```sh
set -e
sha256sum -c SHA256SUMS
python3 -B ../heat/certify_J.py ../heat/J-witness.txt
python3 -B ../heat/check_J.py ../heat/J-witness.txt
cd certificate
python3 -B verify.py
python3 -B check_high.py
python3 -B planar.py
python3 -B interval.py
python3 -B interval_audit.py
python3 -B enclose.py
```

For a second implementation, run `python3 -B replay.py` from `certificate` with NumPy. Its polynomial bases, pivot order and rounding choices differ. It shares the integer inputs and analytic reduction. Run `python3 -B algebra.py` there for the symbolic checks with SymPy. The [environment versions](../requirements.txt) also cover optional candidate generation. Expected outputs are beside each script. Rebuild the paper with three runs of `pdflatex Heat-Transport.tex` from `paper`. The checksums record the distributed artifacts. A new PDF can differ in build time and font metadata.

[Parent project](../README.md) · [Earlier dimension theorem](../dimension/Dimension.pdf) · [Rigidity and rank](../../transport-extensions/rank/Noise-Rank.pdf) · [Related passive model](https://arxiv.org/abs/2611.41078)
