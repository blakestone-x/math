# Every nonzero modular-hole invariant of a binary elementary abelian group in Lean

The theorem `HongZhao.least_forcing_length` gives the exact least sequence length forcing a nonempty zero-sum subsequence of length **not** congruent to a, for every nonzero residue 0<a<k over F₂^r. It proves that the forcing length is r+1+D, where D is the maximum rank allowed by the simplex multiplicity congruence and length bound. All smaller lengths fail to force.

The formal development includes integer Walsh inversion, the minimum column multiplicity congruence, the repeated simplex extremizer, zero-sum subset/parity-check kernel equivalence, rank-nullity and subcode extraction, exact finite maximum, and residual-code classification. The zero-residue formulas are a separate part of the [mathematical paper](../../README.md).

[Lean source](HongZhao.lean) · [Reproduce](build.sh) · [Supporting records](VERIFICATION.md)
