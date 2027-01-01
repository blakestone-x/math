# Mixed finite queries in random convex hulls

This paper gives the exact exponential probability of simultaneous capture of prescribed inside points and exclusion of prescribed outside points, for independent samples from an arbitrary Borel probability measure in finite-dimensional Euclidean space. The base is the supremum of the mass remaining after deleting a feasible collection of closed halfspace caps, one through each outside query.

Feasibility requires positive restricted Tukey depth of every inside query. This captures boundary points as well as atoms, singular distributions and measures supported in lower-dimensional affine spaces. No continuity assumption on the measure is needed. A bounded-size witness argument yields an explicit polynomial prefactor, while conditioning on any feasible cap complement yields the matching exponential lower bound.

The same method gives exponential concentration of the conditional empirical measure near the compact set of limiting near-optimal cap restrictions, and an essential-supremum formula for independent random query configurations. The claim is a mixed-query and conditional-law extension, not a new one-point estimate or a full shape large-deviation principle.

## Prior work

Hayakawa, Lyons and Oberhauser, [arXiv:2101.04250](https://arxiv.org/abs/2101.04250), Proposition 13 and Theorem 14, provide the one-point noncapture bound and positive-depth capture criterion. Pafis, [arXiv:2612.01179v1](https://arxiv.org/abs/2612.01179v1), Lemma 3.4 and Theorem 3.5, develops joint noncapture bounds in the wet-part setting. Both sources are credited explicitly in the manuscript. The proof uses classical Carathéodory and bounded-Lipschitz concentration.

## Files

- `paper.tex`: complete proof and bibliography.
- `VERIFICATION.md`: independent proof-review scope and limitations.


[Proof PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
