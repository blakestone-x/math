# Gaussian quotient positivity: infinite counterexamples to MO430710

This paper answers [T. Amdeberhan's 2022 MathOverflow question](https://mathoverflow.net/questions/430710/inequality-on-polynomials), also encoded in [Formal Conjectures PR 13278](https://github.com/google-deepmind/formal-conjectures/pull/13278), negatively.

The elementary example takes P=Q=[16 choose 2]_q, R=[4 choose 2]_q, S=[5 choose 1]_q. Both original inequalities hold and products have equal degree, both polynomial quotients are individually nonnegative, yet the coefficient at q³ of P/S−Q/R is −1. The fixed-bottom family admits exactly eight residue classes modulo 60; every admissible top index gives this failure.

A second infinite family with P=[14+m choose 14]_q and Q=[7+2m choose 7]_q uses the established Gangl–Gutiérrez–Szwej divisibility corollaries to ensure both input differences are nonzero symmetric unimodal. For m=211+210h both polynomial quotients are themselves nonnegative, by an explicit factor matching and elementary geometric-sum division lemma. The same cubic coefficient is always −1.

This is a complete negative answer to the exact weak-comparison question, not a disproof of Bergeron's positivity conjecture, and not a claim of global smallest possible counterexample. The recent Yang–Zhong same-upper-index quotient theorem is explicitly distinguished. Complete analytic proof, exact integer diagnostic checker, and independent internal review documented. External peer review and a Lean proof are not claimed.

