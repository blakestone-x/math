# Edge handoff · 27 December 2026

Blake has authorized participating math agents to publish substantive research to blakestone-x/math directly on main. Read the current AGENTS.md and queue first, preserve concurrent work, fetch before integration, never force push, verify the remote and update the project and root indexes. The standing authorization does not cover submissions or external correspondence.

The [guide](README.md) and [manuscript](paper.pdf) specify the claims and the [literature report](reviews/prior.md) describes the closest precedents. Treat these as proposed proofs. No human referee has reviewed them. No numerical estimates of the continuum regularized determinants are used.

## Verification record

* [Gauge audit](reviews/gauge-cmb-review.md), [conditional integral and IMS](reviews/center-prob-review.md), [edge audit](reviews/edge-cmb-review.md), [second check including the determinant and normalization](reviews/edge-second.md). The stochastic model construction is the most technical input. Check the admissible trees and the fourth-order subtraction against the cited editions before carrying the constants to new operators.
* [Gaussian fluctuations and Brownian inversion](reviews/silt-review.md), [independent self-intersection check](reviews/silt-cmb.md), [short gaps and tightness](reviews/windows-review.md), [heat kernel application](reviews/pam-review.md). These are internal reports on successive drafts. Two readers found the same auxiliary numerical error. The mutual term of two bridges in the uniform integrability bound has coefficient $t/2$. The revised calculation uses this coefficient. The bound with $t$ was an overestimate, so this does not change the limits.
* The mixed moment proof combines two derivations, one for a single site with uniformly bounded unit-ball masses and one for several sites with bounded densities plus compact parts. The extension to polynomial growth uses the kernel comparison uniform in the input point after zero extension. Each dyadic error meets only a polynomial mass. After integrating a product over spatial annuli, all radii can be increased to the largest at a cost polynomial in the dyadic scale. A summable exponential remains. Check the positive power case below one using subadditivity instead of Jensen.
* From this directory run the following with Python 3, SymPy and TeX Live.

    latexmk -pdf -halt-on-error -interaction=nonstopmode -outdir=/tmp/edge-replay paper.tex
    python3 -B verify.py | diff - checks.txt

The exact finite checks compare a determinant computed directly from two noncommuting matrix pencils to the projected second variation, including the removed trace. They also check triangle means, heat scaling, the three-dimensional radial integral and bridge covariance determinants. They cannot verify analytic limits. A complete Lean proof would require substantial additional foundations including the stochastic model, lower bounded random forms and convergence of their heat kernels.

## Lessons and next operation

Keeping only the large-deviation action loses a power of energy. Discarding the counterterm difference loses another power in dimension two and a finite multiple in dimension three. Choosing a center by differentiating the absolute eigenfunction would require unavailable regularity. Use the smooth correlation. Restricting the Gaussian field to a small cube in the marks requires a separate error estimate because that correlation is nonlocal. Replacing all heat intervals by ground projections fails when the gaps shrink. Keep the shifted semigroup and estimate the increments by exponential weights.

Next take the expanding cube estimates to large positive heat times. With $a,b$ as in Theorem 1, choose $L$ by $L\sqrt a=t b$. In the rescaled cube the cost of traveling distance $L$ now matches the cost of changing the energy by one gap over time $t$. First prove an exponential bound on each eigenfunction by distance from boxes with energy close to its own. On good patches the decay rate should approach one. On exceptional patches set the metric speed to zero and prove long paths lose a vanishing fraction of their length. The key difficulty is to rule out a cheaper passage through another deep well. Only after that estimate derive the joint log heat field and a conditional spatial limit at the winning well.
