# A variance-driven failure of adaptive ALOHA stability

**Internally audited negative answer to Conjecture 2** of Foss, Hajek and Turlikov, [arXiv:1304.7626](https://arxiv.org/abs/1304.7626) (2013 preprint, final 2016 journal, p.159). The source conjectures that every admissible A3 protocol is stable for arrival rate below 1/e.

An explicit integer-compatible update schedule h(s) ~ s^(9/10), ε(s)=s^(-3/10)/2 satisfies every stated A3 admissibility condition. For every positive Poisson arrival rate, including every subcritical λ<1/e, the backlog grows at rate λ and delivered throughput tends to zero almost surely, from every finite start. The proof isolates a variance-dominated regime a+b>1 (with 2b<a): the second-order concavity loss overwhelms the intended corrective drift. The result holds more generally for unbounded-support iid arrivals with finite second moment.

[Full proof](Counterexample.md) · [Independent audit 1](Audit-Hypercube.md) · [Independent audit 2](Audit-Geometry.md). Both mathematical/source audits passed. Historical priority is provisional; there is no external peer review or Lean verification claim. This does not contradict the original fixed-step protocol's existence theorem or imply instability for every binary-feedback protocol. The complementary regime and boundary require separate analysis.
