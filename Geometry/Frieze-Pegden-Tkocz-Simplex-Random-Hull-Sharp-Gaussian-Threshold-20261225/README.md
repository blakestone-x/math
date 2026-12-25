# Frieze–Pegden–Tkocz: sharp simplex random-hull threshold and Gaussian profile

**Status:** full sharp upper threshold for the actual uniform simplex chart has completed independent local Lean replay; the Gaussian critical-window profile and extensions have two separate cold mathematical audits but are not formalized. Lower threshold credited prior; clean public-checkout build remains pending. No external peer review or established priority.

For a simplex with m vertices and N independent uniform samples, the normalized volume of their convex hull is within O(log m/√m) in expected absolute difference of the Gaussian profile Φ((log N−γm)/√(m(π²/6−1))), uniformly for every deterministic N. The exact exponential threshold is e^γ. The same rate holds eventually almost surely for every deterministic sample-size sequence under arbitrary cross-dimensional coupling. An extension gives the improved upper sampling factor M exp((γ+ε)(d+1)) for any d-dimensional simplicial polytope with M facets.

- [Paper PDF](proof.pdf) · [Typeset source](proof.tex) · [Exact audited original](audited.tex)
- [Cold audit 1](audit-recovery4.md) · [Cold audit 2](audit-taranenko.md)
- [Original FPT paper](https://arxiv.org/abs/2002.11693)

The direct exponential-tilting estimate and Gaussian depth-cost expansion combine with the known Hayakawa–Lyons–Oberhauser capture result; Lovász–Vempala log-concavity bounds and Pafis's related depth results are credited. Typesetting changes only margins and line wrap settings where applicable.

- [Partial Lean verification: tilt, integral comparison, and block capture](formal/README.md), with pinned dependency and actual axiom reports. The full sharp threshold/Gaussian profile is still prose-verified.

- [Updated partial Lean v3](formal/v3/README.md): 16 independently replayed statements, standard axioms only. Full threshold remains prose-verified.

- [Full actual uniform-simplex sharp upper expected missing mass: three final exact Lean modules and independent replay](formal/uniform-simplex-upper/README.md). The complete 27-module chain was independently rebuilt in stages; this is local pinned-dependency replay, not a complete clean public-checkout build. The Gaussian window remains prose-audited.
