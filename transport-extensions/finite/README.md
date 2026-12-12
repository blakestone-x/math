# Finite-budget enclosures for the maximum mean flux

[Model and normalization](../../stochastic-wall-transport/paper/Heat-Transport.pdf) · [Upper proof](proof.md) · [Lower proof and second verification](lower-audit.md)

| Budget $B$ | Achievable lower bound | Universal upper bound | Gap divided by lower bound |
|---:|---:|---:|---:|
| 100 | 11.050157 | 11.061708 | 0.1046% or less |
| 1,000 | 271.652662 | 271.871430 | 0.0806% or less |

These inequalities apply in every dimension $d\ge2$ with horizontal periods $2\pi$. Both sides depend on the analytic reduction in the original manuscript. The upper certificate tests all continuous frequencies $k\ge1$, a relaxation that also covers every lattice radius. The lower construction uses one horizontal coordinate, with four radii at 100 and twelve at 1,000. No assumption that these radii are optimal is needed.

## Verification

Run in this directory with Python 3, without the optimization flag. The four checks require only the standard library.

~~~sh
python3 check.py 100 1000
python3 audit_dual.py
python3 lower.py
python3 lower_bernstein.py .
~~~

- The first two use [100.txt](100.txt) and [1000.txt](1000.txt). One works by block Schur complements. The other integrates the cubic basis in closed form and eliminates scalar pivots. Both account for the interpolation remainder and lower the local forms to control integer rounding. Compare [block output](results.txt) and [scalar output](dual-independent.txt). The corrected interpolation ratio is $(x+y)/(1+xy)$.
- The other two read [lower100.txt](lower100.txt) and [lower1000.txt](lower1000.txt). The first line lists the radii. Each subsequent line gives a height in units of $10^{-14}$ and then a value and physical derivative per radius in units of $10^{-18}$. Reflect the piecewise cubic Hermite profiles across the midpoint and normalize to the exact energy budget. One check integrates a quadratic majorant for reciprocal conductivity. The other uses Bernstein polynomials, subdivision and Jensen's inequality. Compare [power basis](lower-results.txt) and [Bernstein basis](lower-independent.txt). Each floors the reciprocal of an upper resistance bound to millionths.

### Optional numerical search

The [upper proof](proof.md) includes commands for generating new candidate meshes and lower seeds. Use a separate working directory with copies of the scripts, so experiments leave the supplied certificates intact. After generating both seed files, run `python3 make_primal.py .` to retain every fourth node and round to integers. Search used NumPy 2.3.5 and SciPy 1.17.0. Floating-point choices can change the candidate. Every such change requires a fresh exact check.

These are computer-assisted inequalities with human-readable mathematical arguments. The programs do not constitute a formal proof of the analytic reduction.
