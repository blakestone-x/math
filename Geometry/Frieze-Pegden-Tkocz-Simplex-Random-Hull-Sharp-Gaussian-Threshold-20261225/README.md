# Frieze–Pegden–Tkocz: sharp simplex random-hull threshold and Gaussian profile

**Status:** full sharp upper threshold for the actual uniform simplex chart has completed independent local replay and a fresh public proof-source/zero proof-object Lean build; the Gaussian critical-window profile and extensions have two separate cold mathematical audits but are not formalized. Lower threshold credited prior; public proof-source build completed against pinned installed dependencies. No external peer review or established priority.

For a simplex with m vertices and N independent uniform samples, the normalized volume of their convex hull is within O(log m/√m) in expected absolute difference of the Gaussian profile Φ((log N−γm)/√(m(π²/6−1))), uniformly for every deterministic N. The exact exponential threshold is e^γ. The same rate holds eventually almost surely for every deterministic sample-size sequence under arbitrary cross-dimensional coupling. An extension gives the improved upper sampling factor M exp((γ+ε)(d+1)) for any d-dimensional simplicial polytope with M facets.

- [Paper PDF](proof.pdf) · [Typeset source](proof.tex) · [Exact audited original](audited.tex)
- [Cold audit 1](audit-recovery4.md) · [Cold audit 2](audit-taranenko.md)
- [Original FPT paper](https://arxiv.org/abs/2002.11693)

The direct exponential-tilting estimate and Gaussian depth-cost expansion combine with the known Hayakawa–Lyons–Oberhauser capture result; Lovász–Vempala log-concavity bounds and Pafis's related depth results are credited. Typesetting changes only margins and line wrap settings where applicable.

- [Partial Lean verification: tilt, integral comparison, and block capture](formal/README.md), with pinned dependency and actual axiom reports. See the completed full sharp upper theorem below; Gaussian profile remains prose-audited.

- [Updated partial Lean v3](formal/v3/README.md): 16 independently replayed statements, standard axioms only. Full sharp upper theorem is now checked in the final package; Gaussian profile remains prose-audited.

- [Full actual uniform-simplex sharp upper expected missing mass: three final exact Lean modules and independent replay](formal/uniform-simplex-upper/README.md). The complete 27-module chain was independently rebuilt in stages; a separate end-to-end fresh public source build rebuilt all 27 proof modules from zero proof objects using pinned installed dependencies. [Public replay receipt](formal/uniform-simplex-upper/public-clean-replay.md). The Gaussian window remains prose-audited.

- [Modern Lean normalized-simplex Gaussian barrier CLT and pointwise CDF](formal/gaussian-barrier-modern/README.md): four exact Lean 4.30.0-rc1 modules independently replayed in fresh proof objects, actual gamma-centered normalized exponential law and nondegenerate canonical variance. This is the barrier distribution, not the full geometric Gaussian hull window; variance closed form and same-toolchain hull transfer remain pending.
