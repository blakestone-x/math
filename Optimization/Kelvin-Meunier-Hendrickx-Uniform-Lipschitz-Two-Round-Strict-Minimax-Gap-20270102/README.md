# Uniform Lipschitz continuity strictly reduces two-round strongly convex minimax regret

Source: [Meunier–Hendrickx, arXiv:2612.44646v1](https://arxiv.org/html/2612.44646v1), especially §6.2. Their equality-persistence question for positive curvature is answered **negatively**, already at horizon two with normalized diameter μD/L≥√5/2.

For all sufficiently small positive δ, the first step (1−δ)/μ guarantees worst-case regret ≤(L²/μ)(3/4−δ/500), below their original B*=3L²/(4μ). The proof is uniform over all finite ambient dimensions and uses compactness of a three-point loss restriction and a quantitative limiting gradient-angle separation. The all-horizon uniform-Lipschitz lower bound is also sharpened to B*/(1+min{κ,κ_T}²), using the source's own box construction with a componentwise gradient estimate.

No exact minimax formula, explicit small-step threshold, strict gap for small diameter, or longer-horizon strict gap is claimed. This is a new bound relative to the cited paper, not a reproduction of its minimax theorem.

- `paper.tex`: standalone proof, build with two pdflatex runs.
- `VERIFICATION.md`: mathematical audit and scope.
