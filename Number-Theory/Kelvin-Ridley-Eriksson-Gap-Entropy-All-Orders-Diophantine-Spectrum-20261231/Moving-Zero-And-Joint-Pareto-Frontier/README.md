# Moving-zero Rényi entropy window and joint Diophantine Pareto frontier

Companion to the separately verified [all-order large-digit and count-normalized three-gap entropy spectrum](https://github.com/blakestone-x/math/blob/e13cc66f03154b6aa687323382c10ee3636510aa/Number-Theory/Kelvin-Ridley-Eriksson-Gap-Entropy-All-Orders-Diophantine-Spectrum-20261231/paper.pdf). It contains two precise additions.

* At moving order (r=lambda/log p), for (D_r=E_r/r) (continuous at zero as Burg reverse relative entropy), the nonlast peak is (log p-loglog p-log[(1-e^{-lambda})/lambda]-1+o(1)). Its maximizing scale is (log p,(e^lambda-1)/lambda). The competing last-ripple term is exact to (O(1/q)) with the actual discrete mesh coefficient and is uniform even for arbitrary next-tail smallness.
* For finite (eta=mu(alpha)-2), each fixed positive-order gap-count normalized shortfall (P), paired with fixed inverse/Burg order (I), has exact maximal frontier (I/c+(1+eta)P=eta) for (0le Ple c_reta/(1+c_reta)), where (c_r=min(r,1)) and (c=s/(s+1)) for finite inverse order, otherwise 1. Every point on this frontier occurs along actual rotation-wave counts.

No claim that all below-frontier points occur, no infinite-exponent joint frontier, and no new claim concerning prior golden–silver extrema. The moving-window constant agrees with the unscaled moving-Shannon window, but the peak position scales differ.

Primary sources: [Ridley arXiv:2612.00093v2](https://arxiv.org/abs/2612.00093v2), [Eriksson AIRR v2](https://airr.science/papers/ARR-2026-4X7V0HX1P584ERK0/versions/v2/). The base companion credits their original three-gap wave and affine moment formulas and earlier fixed-order results.

Verification: two nonauthor independent analytical reviews, no formal Lean or external review. Build with pdflatex manuscript.tex (twice for references). External priority remains provisional.

[Compiled manuscript (PDF)](paper.pdf)
