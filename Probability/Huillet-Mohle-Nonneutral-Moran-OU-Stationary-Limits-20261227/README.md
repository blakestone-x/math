# Nonneutral Moran model: stationary limits and finite-second-moment OU scaling

Two independent mathematical/source audits passed for both manuscripts. The finite-second-moment theorem resolves the published 2009 Conjecture 5.1 (stationary Gaussian weak limit) and its functional OU question. A finite exact counterexample disproves the published stationary log-concavity lemma; no local-CLT conclusion is asserted or refuted. The infinite-mean companion answers Example 6.4 and classifies all subsequential mean-scaled deficit laws, including convergence iff the selection law is regularly varying and the prior Urbanik family. No smaller centered scale at exponent 1, external peer review or settled priority claim.

[Proof and counterexample](paper.md) · [Audit A](audit-a.md) · [Audit B](audit-b.md)

[Infinite-mean companion](infinite-mean-companion.md) · [Audit A](infinite-mean-audit-a.md) · [Audit B](infinite-mean-audit-b.md)

[Finite-mean, infinite-variance regularly varying selection](heavy-tail-stable-ou.md) · [Audit A](heavy-tail-audit-a.md) · [Audit B](heavy-tail-audit-b.md): stable Ornstein–Uhlenbeck functional and stationary limit for tail index 1<ρ<2, with exact Lévy intensity and invariant characteristic function. No claim for all infinite-variance laws or borderline Gaussian domain here.

[Infinite-variance Gaussian domain of attraction](gaussian-doa-borderline.md) · [Audit A](gaussian-doa-audit-a.md) · [Audit B](gaussian-doa-audit-b.md): the truncated second-moment normalization yields functional Gaussian OU and stationary Gaussian weak limits when the truncated second moment is slowly varying and diverges. This covers the normal-attraction borderline alongside the strict stable range; no raw variance convergence, or arbitrary irregular finite-mean law claim.

[Actual finite occupancy counterexample in Lean 4](Formal-MoranLC/README.md): all 9 transition entries, real stationary uniqueness, complete-monotonicity condition and strict failure of log concavity independently replayed in 22 named declarations. General CLT and functional limits remain prose.
