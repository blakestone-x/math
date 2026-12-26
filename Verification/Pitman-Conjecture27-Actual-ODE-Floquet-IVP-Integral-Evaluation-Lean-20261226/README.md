# Actual deterministic IVP, monodromy and Floquet integral core for Pitman Conjecture 27 in Lean

Four source modules formalize the deterministic analytic theorem behind Pitman's Brownian cover-return conjecture: Wronskian constancy and actual three interval integrals; actual Dirichlet cross-ratio source F/G and beta evaluations; maximum principle, positive determinant-one 2×2 monodromy and positive reciprocal Floquet pair; positivity of actual fundamental IVP monodromy and derivation of periodic shifts. The final construction assumes actual globally existing normalized fundamental solutions of the common continuous nonnegative periodic second-order ODE, positive potential somewhere interior. Classical global IVP existence, the zero-potential endpoint, the Brownian/Feynman–Kac local-time interpretation and all-measure extension remain prose. No drift-companion formalization or publication.

- [Floquet integrals](PitmanFloquet.lean) · [ODE and cross-ratio](PitmanODE.lean) · [Positive monodromy](PitmanMonodromy.lean) · [Actual IVP bridge](PitmanIVP.lean)
- [Integrated checker](Check.lean) · [Pinned full build](build.sh) · [Root fresh two-module receipt](root-two-build.txt) · [Root exact incremental four-module receipt](root-four-build.txt)
- [Independent fresh two-module receipt](two-module-audit.md) · [Independent four-module replay](independent-audit.md).

Root exact two source modules and importer passed50 standard-only reports; new modules compiled against exact prefix and final integrated importer passed53 standard-only reports. Independent fresh prefix and targeted four-module source/importer checks passed. The deterministic theorem is actual conditional on global fundamental existence; we do not label Pitman's full stochastic theorem Lean-formalized.
