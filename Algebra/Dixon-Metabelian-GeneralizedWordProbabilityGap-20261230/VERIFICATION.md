# Verification and exact scope

The standalone theorem was frozen in a 7,373-character derivation and independently checked by the root research reviewer and the discovery reviewer. Both checked the crossed-map section formula and injectivity, the action homomorphism for abelian quotient, word expansion including all inverse letters and fixed coefficients, the finite-difference reduction preserving the added pure-type list, support union bound, quotient affine fiber dichotomy, and profinite finite-quotient argument.

Primary sources directly inspected:
- J. D. Dixon, Probabilistic group theory, C. R. Math. Rep. Acad. Sci. Canada 24 (2002), 1–15. Author PDF Section 1.2, pp. 1–2, lines 77–87, asks the word probability-gap question and notes special cases for words representing nilpotent or metabelian varieties.
- Adam Przeździecki, MathOverflow 229525 (28 January 2016), question lines 32–33 asks the version with arbitrary constants. Sean Eberhard's answer line 82 relates the (k=0) version to Dixon.
- Amir–Blachar–Gerasimova–Kozma arXiv:2304.09144v1, p.1 lines 38–55, Question 1.1 records the finite-group gap as open, and Section 13 specifically asks the generator-independent power-word case. Their references include Delizia–Jezernik–Moravec–Nicotera on gaps for specific commutator-like laws.
- Putignano–Vannacci arXiv:2610.23100v2 (19 October 2026) compares lower bounds for selected word probabilities; its stated scope does not cover the current class-wide result.

Priority screening: own repository exact 2304.09144 and targeted Dixon+word+gap search found no matching theorem. World Research State live index exact source, MO identifier, probabilistic laws, word probability gap, Dixon conjecture, and metabelian groups queries returned zero. Targeted public historical and current scans for arbitrary words on metabelian groups, probabilistic word laws, coefficients, and gap near one, including aiXiv and Hexagon, found only adjacent results about gaps for particular words and the distinct metabelian law on arbitrary groups. The classical extension embedding is credited. No external expert review or Lean formalization represented.

Claimed scope: all finite and profinite metabelian groups, not unrestricted finite groups, with arbitrary coefficient letters and explicit nonoptimal gap (2^{-2L}).


Priority clarification: [Yankovskiy, arXiv:2612.39889v1 (December 23, 2026)](https://arxiv.org/abs/2612.39889) already gives constant-free counterexamples for every nonsquarefree positive exponent, among finite nilpotent groups of bounded derived length. The present theorem concerns a different restricted class or a specific arbitrary-constant construction. Actual arXiv abstract and submission date verified from the primary page. This attribution correction makes no changes to any proof or theorem statement.
