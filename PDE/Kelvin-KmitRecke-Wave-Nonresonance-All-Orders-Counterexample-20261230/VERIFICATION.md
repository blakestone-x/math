# Verification

Date: December 30, 2026.

## Direct source and audit

The latest arXiv abstract and full text were checked directly: [Kmit–Recke, arXiv:2612.46999v1](https://arxiv.org/html/2612.46999v1), submitted December 29. Theorem 1.1 states the bounded classical solution assumption, smoothness and bounded derivative conditions (3)–(7), characteristic definition (8) and uniform nonresonance condition (15). The auxiliary Lemma 5.2 states the derivative-weight criteria (5.3)–(5.6) and the two-function system (5.7). The counterexample targets those literal statements. Source version 1 was rechecked at the final audit.

Three independent nonauthor reviewers reconstructed or independently checked the full PDE proof, including:
- the exact positive-speed bounds, all smoothness/boundedness conditions, global characteristic derivative bounds and exact local return slope;
- the two traveling phases, cusp lifetimes, homogeneous Dirichlet reduction and failure of the asserted highest regularity;
- the wave-operator product and chain identities, lower-order coefficient signs, and smooth forcing obtained by cutoffs that vanish on entire neighborhoods of cusp sets;
- the exact source phase coefficients and the positive nonresonance margin for every required order (m=1,ldots,n). No approximate or asymptotic inequality is used.

The auxiliary lemma counterexamples and sufficient replacement were also independently verified analytically. The homogeneous periodic cusp example was separately reconstructed by a nonauthor reviewer. The candidate derivative can be bounded while the actual difference-quotient error has infinite limsup, so the source's contraction argument does not imply the asserted differentiability. The replacement uses convergent Neumann series in the bounded-continuous and bounded-differentiable spaces; the derivative-jet block estimates and inverse-direction case were checked. This is a sufficient abstract criterion, not a complete repair of the PDE result.

No numerical computation or proof-assistant verification is claimed; the proofs are entirely analytical.

## Source and prior boundaries

- The source itself gives examples where nonresonance fails; those examples are distinct because the present construction satisfies all required inequalities strictly.
- [Kmit–Recke, arXiv:1411.5556](https://arxiv.org/abs/1411.5556) and [arXiv:1411.5562](https://arxiv.org/abs/1411.5562) are earlier periodic and abstract regularity works. The source's Remark 1.4 references an earlier periodic linear result. Those older theorem statements and their exact equivalence were not independently audited, so no assertion is made about their validity.
- [Autonomous regularity, arXiv:2301.00605](https://arxiv.org/abs/2301.00605) and [first-order nonautonomous regularity, arXiv:2608.30658](https://arxiv.org/abs/2608.30658) concern related but distinct settings and hypotheses. Their theorem status is not assessed here.
- The valid abstract Neumann-series argument is elementary operator analysis. No novelty is claimed for the general contraction principle.

Exact source-ID and semantic repository checks, the historical research archive, and focused rolling 90-day and older primary-literature/registry searches found no exact corresponding strict-nonresonance counterexample to the literal version 1 theorem. This is not proof of external priority.

The PDE examples are one-dimensional, linear inhomogeneous, and smooth in the data. The theorem failure holds independently of the auxiliary lemma counterexample. No full PDE repair, older-theorem refutation, author accusation, or external referee acceptance is asserted.

Root independently compiled TeX twice, seven pages, no overfull or undefined warnings; visually inspected every page.
