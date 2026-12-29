# Exact stationary convergence criterion for finite linear reaction networks

This six-page manuscript proves a necessary and sufficient three-condition criterion for tightness and total-variation convergence of every finite linear reaction network, from any fixed finite initial population. It extends the qualitative classification of Bingjie Wu, Hao Kang and Chen Jia, [arXiv:2610.11443v1](https://arxiv.org/abs/2610.11443v1), Section 7, specifically its question about when the time-dependent distribution converges to a boundary-supported law in divergent spectral regimes.

The graph tests exclude immigration reaching a nonstable strongly connected component, initial particles reaching a supercritical component, and initially reachable critical components conserving an internal particle reaching distinct critical components. If the tests pass, an explicitly identified ancestral subnetwork becomes empty at a finite time almost surely, and the limiting probability is the mixture of stationary residual laws at that hitting time. If a test fails, the laws are not tight; immigration into a nonstable component forces divergence of the total population in probability.

The manuscript credits the source's stable and regular-case convergence, classical multitype branching and decomposable extinction theory. It is not a classification of every closed class or an exact escape-probability formula. It does not claim first branching survival or general regular-case convergence.

- [Manuscript PDF](manuscript.pdf)
- [Editable TeX](manuscript.tex)
- [Verification record](VERIFICATION.md)

Developed with AI assistance; independent internal audits are not external peer review or a full formal proof.

- [Exact defective stationary limit and residual absorption probability](DefectiveStationaryLimit/README.md): separately dual-audited companion identifies the exact retained mass even when the law is not tight. Classical branching extinction PGF and martingale prior credited.

- [Lean conditional trial core](lean-conditional-trials/README.md): 11 independently compiled declarations for history-adaptive harmonic lower-tail probabilities; continuous-time protected-lineage construction remains prose.

- [All positive recurrent classes and marked absorption PGF](PositiveRecurrentClasses/README.md): separately dual-audited exact class/mass formulas, classical Petri net/reaction-network class theory credited.
- [All closed communicating classes and exact entry probabilities](AllClosedCommunicatingClasses/README.md): complete Boolean immortal-token characterization, including nonpositive-recurrent classes, exact marked absorption with support filtering. Does not classify recurrence subtype.

- [Every closed class recurrence trichotomy and exact return exponent](AllClosedClassRecurrence/README.md): dual-audited complete positive recurrent/null recurrent/transient classification, arbitrary token-modulated emission and critical β=1 endpoint. Classical branching-immigration thresholds/Poisson formula credited.
