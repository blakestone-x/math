# Verification

Status: independent internal analytic verification of all three scopes, not external peer review or machine formalization.

## Sources and dependency

- Direct primary source: Davoodi, [arXiv:2612.47431v1](https://arxiv.org/abs/2612.47431v1), Appendix A.1. It gives the exact formula on the interval ending at one, the repeated-pair identities for samples of two, three and four tail indices, and the initial split construction.
- Immutable [predecessor paper](https://github.com/blakestone-x/math/tree/7b53b5b4836faae4d8fc16a6a55a9a24dad2b82d/Graph-Theory/Kelvin-Davoodi-One-Color-Clique-Partition-Critical-Cubic-Exact-Split-Envelope-20261231) supplies the independent Bernoulli inequality, arbitrary multiplicity bound, sharp critical law, exact near-critical split aggregation, and fractional-to-integral asymptotic interpretation.
- Classical EFO split-density lower bound: [Discrete Mathematics 72 (1988), 93–101](https://www.renyi.hu/~p_erdos/1988-04.pdf). Classical negative-type Euclidean construction: [Schoenberg, 1938](https://doi.org/10.1090/S0002-9947-1938-1501980-0).

## Independent mathematical audit

Two independent nonauthor reviews passed the strongest first-transition proof after reconstructing the (h\le0) repetition signs, the compensated five-draw bound, exact support cutoff, convexity of cleared denominators, all four chart endpoints and equality of the first two integer split values at the stated radical threshold. Earlier reviews also passed the narrower cost interval, but the present paper supersedes that bound. The strongest proof's arithmetic checks are fully displayed: (154/4485>81/2500), (1133/38125<11/345), (11/350<11/345), (37/1190<11/345), and the exact sign polynomial (11+9c-18c^2). No numerical optimization is required.

Two independent reviews (one cold nonauthor, one separate root reconstruction) passed near-critical concentration of the greatest atom, diffuse tail and support growth, strict finite nonattainment using the collision deficit and feasible split perturbation, and strict conditional negative definiteness with spherical-simplex converse. The latter is an exact reformulation, not a claimed original embedding theorem.

The proof is entirely analytic; no computational experiment or proof-assistant certification is claimed. Source companion papers announced as in preparation were not available, so absolute priority remains provisional.


Final publication-stage gate: December 31, 2026; recent query window October 2–December 31 and earlier literature. Direct arXiv abstract and HTML still show v1, Dec 29. Focused Davoodi penalty and first-transition searches did not locate an identical later theorem; older split graph clique partition papers establish relevant lower families, not claimed new. The root also independently re-expanded the rational expressions and threshold sign polynomial in exact symbolic arithmetic; identities verified. This is not an originality certificate.
A supplemental exact identity checker is provided in `verify.py` (SymPy); root replay output is in `checker-output.txt`. It checks the sign polynomial, bounding-chart identities and rational endpoint comparisons, not the entire proof.
