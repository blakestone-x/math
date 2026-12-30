# Exact randomized optimization by one-sided dyadic hashing

[Paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

For any fixed clause width and linear clause-density bound, a Boolean formula whose clauses contain arbitrary dense linear-threshold literals admits randomized exact maximum satisfiability in (O^*((2-ε)^n)) time for some (ε>0). More generally, the theorem handles arbitrary bounded-arity Boolean combinations of binary-weighted additive interval predicates with a fixed label alphabet and fixed bounded violation penalties.

The central construction partitions forbidden local tuples into disjoint dyadic prefix boxes and hashes their prefix tuples. Every hashed cost is at least the true cost. A fixed true optimum has no false contribution with sufficient probability that repetition, exact Hamming search, and a moderate-dimensional range recursion retain the constant saving in the exponential base.

This strengthens the interval-union companion from single-atomic optimization to every fixed Boolean arity.
