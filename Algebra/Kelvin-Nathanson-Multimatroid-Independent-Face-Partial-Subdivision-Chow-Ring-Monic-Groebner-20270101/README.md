# Ordered independent-face Chow rings for multimatroids

A rank-sensitive existence construction for Nathanson's Question 6.1. Start with the colored product fan, remove loop rays, and stellar-subdivide precisely the cones indexed by independent subtransversals of size at least two, in descending size with a specified tie order. Singleton skew classes are handled by an optional auxiliary-ray convention. For the free multimatroid on color classes of size at least two, the fan and integral Chow ring are exactly the multipermutohedral fan and ring of the source. The labeled fan records all independent subtransversals.

More generally the paper provides a recursive monic Gröbner basis and integral monomial basis for any admissible ordered partial sequence of original colored-face stellar subdivisions. The key restriction to the quotient star is triangular in chronological exceptional variables; the standard integral blowup decomposition then yields exact defining relations and the basis.

The construction does **not** claim order independence, functoriality, ordinary-matroid Chow-ring compatibility for singleton skew classes, or a Hodge theorem. It is an explicit existence construction meeting the stated free-case specialization, not a canonical or unique proposed answer to stronger interpretations of Question 6.1.

Primary: [Nathanson arXiv:2612.47367v1](https://arxiv.org/abs/2612.47367v1), Thm 3.2, Cor 3.5, Q 6.1; [Clader–Damiolini–Eur–Huang–Li arXiv:2311.09314v2](https://arxiv.org/abs/2311.09314v2), Def 2.5, Prop 2.10. The classical Feichtner–Yuzvinsky bases, toric stellar subdivision and blowup formulas are credited. The paper gives a complete proof; `check.py` and `out.txt` contain a supplementary bounded direct-presentation check.
