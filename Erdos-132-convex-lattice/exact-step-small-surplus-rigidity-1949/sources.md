# Scope, precedents and checks

The geometric input is the exact-window theorem in [1933, §§1–2](../four-by-seven-antidiagonal-rigidity-1933/theorem.md)
(theorem SHA-256 **6252d4776ee5c93f4ee5e5faf6ee4f50af63de49ed89e257c54a345e91d5ce10**).
The ordered failure-chain argument also occurs there. The proof here
uses an individual-step count in place of a majority argument, a
least-cost rank obstruction across matched row intervals, and a
common angular lift to pass from local rotations to an integer
sumset. It does not assume the two lists are already on circles.

The step about the **integer** sumset is not claimed as new. Compare
V. Lev and P. Smeliansky, [On addition of two distinct sets of integers](https://doi.org/10.4064/aa-70-1-85-91),
Acta Arith. 70 (1995), 85–91, and Y. Stanchescu,
[On addition of two distinct sets of integers](https://doi.org/10.4064/aa-75-2-191-194),
Acta Arith. 75 (1996), 191–194, in particular
[Corollary 2, p. 194](https://matwbn.icm.edu.pl/ksiazki/aa/aa75/aa7526.pdf#page=4).
There is a common gcd of one here because of the ordinary steps.
The present size condition is well inside the small-sum range of that
corollary. The special dense case needed here has the direct residue
proof in §4, including equal diameters.

For geometric context, J. Pach and F. de Zeeuw,
[Distinct distances on algebraic curves in the plane](https://doi.org/10.1017/S0963548316000225),
treat sets already constrained to algebraic curves, including a
two-curve lower bound with concentric circles among the exceptions.
Cinna Davis's posted [Fishburn threshold proof, §§1–4](https://itsdavis.com/solved-conjectures/results/fishburn-polygon-rigidity/proof/)
uses monotone rank profiles and studies a different asymptotic
inverse question about the full distance set and a large convex
subset. Neither result is required here. These comparisons are a
bounded literature check (13 December 2026), not a priority claim.

To replay the auxiliary exact checks, use
**python3 -IB verify.py** and compare stdout with **replay.txt**.
The theorem is analytic. The script tests finite representatives
of the ordered counts, cap inequalities, endpoint arithmetic and
phase and sumset conclusions; it is not an exhaustive search over
planar coordinates.
