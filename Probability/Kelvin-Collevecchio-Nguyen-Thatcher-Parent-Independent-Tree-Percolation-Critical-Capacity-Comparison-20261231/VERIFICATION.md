# Verification

**Status:** two independent nonauthor analytic reviews passed the full theorem, the pair/triple generalization, the bounded-degree version and the necessity examples. No computational checks are required for the proof. This is not external peer review or formal proof-assistant certification.

## Checks

- The local model and comparator use the same individual marginals. Independence of whole parent vectors makes all descendant success indicators independent conditional on the parent's outgoing subset.
- The core Cauchy–Schwarz identity, with factorial moments E(X)₂ and E(X)₃, was independently reconstructed. The loss inequality works for any number of children, includes the case of zero pair mass, and introduces no hidden degree factor. Triple control replaces the sum of child success probabilities by Λ times their expected open count.
- The clipped comparison vector min(Kt,1) was verified. In the nontrivial case KI(t)<1, the logarithmic product bound gives K times the total open-child mean at most 2. Bonferroni then closes the recursion at K=max(2,(1+Λ)/η). For bounded degree, the same inequality applies with denominator D+2 and K=max(1,(D+2)/(2η)).
- Weighted second moment uses the exact pair ratio at the last common ancestor, and the diagonal contribution is correct. Independent capacity upper bound is classical Lyons; the included self-contained proof was separately reconstructed by the coordinating reviewer using the energy recursion and the atanh inequality. Degenerate zero/one capacity and marginal-one zero resistances are handled.
- Finite target induction, infinite level limits and the electrical capacity identity were checked.
- The binary exactly-one model has dependent survival one and independent critical extinction, showing the missing pair lower condition is genuinely needed. In the unbounded-degree rare-all-open model the pair ratio lies in [4/9,1], marginal positive means have bounded cumulative product, and every binary-or-more layer has resistance bounded below. Hence the independent comparator dies although the dependent process always survives.
- Primary source readback: [arXiv:2612.47612v1, Section 3 and Proposition 3.2](https://arxiv.org/html/2612.47612v1) states strict subcritical/supercritical conditions and transversal independence; the present full-vector independence and pair/triple conditions are stronger. No claim for the original critical random-environment walk follows automatically.

## Prior and scope

Classical precise sources are R. Lyons, Ann. Probab. 20 (1992), 2043–2088; R. Lyons and Y. Peres, *Probability on Trees and Networks*, Theorem 5.24 and §16.2; and P. Olofsson, Ann. Appl. Probab. 6 (1996), 238–268. Focused recent and older priority queries found no identical upper comparison for the stated class, not an exhaustive priority guarantee.

No new claim is made for the classical capacity definition, independent percolation inequalities, or quasi-independent second-moment sufficiency. The explicit constants are not claimed optimal. Full-vector independence cannot silently be weakened to transversal edge independence. The pair/triple theorem permits arbitrarily small positive edge marginals and unbounded degree. The bounded-degree theorem needs no triple condition. The lower bound is always conditional on a uniform pair upper ratio. No external acceptance, full random-environment critical classification, or computational formalization is asserted.

Coordinating reviewer compiled the standalone TeX manuscript twice, rendered and inspected every page.

Supplemental older-literature check: direct Mathieu–Temmel (2012), arXiv:1103.1291 / DOI 10.1016/j.spa.2011.10.014, studies distance-dependent bond/site percolations and sharp parameter bounds; explicitly credited as related prior, not the same local parent-vector controlled comparison.
