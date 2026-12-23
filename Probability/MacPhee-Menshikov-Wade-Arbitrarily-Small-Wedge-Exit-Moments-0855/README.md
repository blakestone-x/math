# Arbitrarily small divergent moments of exit times from wedges

**Status:** Candidate answer to a published open question, supported by two independent internal mathematical cold audits. Not Lean-verified or externally peer-reviewed. Priority checks are provisional.

MacPhee–Menshikov–Wade, [arXiv:0806.4561v2](https://arxiv.org/pdf/0806.4561v2), p. 6, explicitly ask whether a moment of order below 1/2 can be infinite for a bounded-jump planar walk with a drift of order the reciprocal distance from the origin. The answer is yes, for **every prescribed positive order**. Even a uniformly elliptic nearest-neighbour walk with explicitly specified horizontal drift has an infinite moment of that order while exiting the wedge almost surely.

The proof also strengthens the directional Theorem 2.3: for each p>0 and each narrow wedge, sufficiently large directional drift yields a lower survival bound C_x t^(-p/2) and therefore divergence of the p/2 moment. This includes endpoint divergence under the stated assumptions, not just divergence above an unspecified threshold. It does not say one fixed critically drifting walk has all positive moments infinite.

A separate caveat identifies a literal common-threshold obstruction in arXiv v2 Theorem 2.2 when the weak isotropy assumption permits disconnected parity classes. This does not refute the source's weaker intended two-order polynomial moment bounds, make a claim for irreducible chains, or settle wide-wedge positive-moment bounds.

- [Proof PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Independent audit 1](AUDIT-1.md)
- [Independent audit 2](AUDIT-2.md)
- [Final editorial diff audit](FINAL-DIFF-AUDIT.md)
- [Prior-art comparison](PRIOR-ART.md)
- [SHA-256 manifest](SHA256SUMS)

The original source's Lyapunov and stopped-martingale approach is credited. The new choice separates the angular frequency from the radial degree and uses a narrow-wedge escape probability followed by a diffusive-duration block in the original wedge.
