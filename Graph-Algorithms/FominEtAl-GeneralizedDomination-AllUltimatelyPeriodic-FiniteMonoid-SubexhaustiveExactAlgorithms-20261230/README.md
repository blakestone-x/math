# Subexhaustive exact algorithms for finite-monoid neighborhood constraints

[Read the paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification and source scope](VERIFICATION.md)

For every fixed pair of ultimately periodic sets `σ,ρ`, the existence, exact counting, minimum and maximum cardinality, and partial minimum-violation variants of `(σ,ρ)`-domination admit deterministic (O^*((2-ε)^n)) algorithms for some (ε>0). This answers the ultimately periodic part of the 2009 question of Fomin, Golovach, Kratochvíl, Kratsch, and Liedloff, encompassing every fixed finite or cofinite pair and arbitrary fixed unions of residue classes with finite exceptions.

More generally, for a fixed number (q) of labels and a fixed bound on finite commutative monoid state sizes, exact feasibility, counting, witnesses, and minimum/maximum violated neighborhood predicates have deterministic (O^*((q-ε)^n)) algorithms. Local predicates, neighbor contributions, and monoids may vary across vertices. Fixed bounded integer penalties and label cardinalities are supported.

The key identity encodes every violated vertex as exactly one shared Boolean coordinate across two half-labelings. Offline dominance counting gives the full-satisfaction count; exact bichromatic Hamming farthest-neighbor search gives minimum violations. The result uses established fast-search algorithms and does not cover arbitrary nonperiodic sets or unbounded state spaces.
