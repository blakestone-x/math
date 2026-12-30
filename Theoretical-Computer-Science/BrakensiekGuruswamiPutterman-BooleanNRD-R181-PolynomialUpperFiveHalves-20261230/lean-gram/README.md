# R181 O(n^(5/2)): exact real pair design and Gram algebra

Lean 4.30.0-rc1 and pinned Mathlib. This is the new real-algebra component of the polynomial upper bound for the remaining arity-four Boolean nonredundancy predicate R181. It complements the preceding R181 finite link reduction; the latter's independent degree-two polynomial argument handles the bad class.

## Literal combinatorics and pair vectors
The original P=R181 and Q=all four bits of weight not 2 are checked by finite kernel reductions. The exact conditional violation is 1110. For any set E of ordered tuples across four independent parts, `Witnesses E` specifies a witness per edge with this own violation and P on every other edge. The following are proved for arbitrary types:
- Each of the three triples consisting of d and two ABC vertices identifies at most one edge.
- Common ABC triples appearing with two distinct labels d,d′ are pairwise vertex-disjoint in their three respective parts.
- Actual real entrywise pair-vector equalities on all witnesses: AB+CD=AC+BD=AD+BC. Actual relations for repeated ABC across d,d′: AD−BD−AD′+BD′=0, AD−CD−AD′+CD′=0.
- The actual standard unit vector δ_e equals x_a*(x_b−x_b*x_d) pointwise, including other constraints with same ABC. Its family is proved linearly independent.
- If an arbitrary submodule S of real witness-column vectors contains every BD pair vector appearing in E, then `pair_span_dimension` proves |E|≤|A|(|B|+dim S), by taking an actual finite basis of S, generating a product-vector span, and putting every δ_e in that span. No independence of the vertex columns is assumed.

## Exact sparse design rank theorem
The code defines column degree, ordered row incidence and pair meeting counts for arbitrary finite matrices M with real entries. It defines the actual column-normalized matrix using square roots of positive degrees, and G=normalizedᵀ*normalized. Exact matrix rank preservation under normalization is checked by inverse diagonal column scaling; the Gram rank equality uses Mathlib's real Gram rank theorem. For entries {-1,0,1}, positive degree ≥k, row support count ≤4 and pair meeting count ≤c0 for distinct columns, it proves:
- Diagonal G entries are 1; |G_ij|≤meeting(i,j)/k;
- Sum over all ordered distinct column pairs of meeting counts ≤12 times the row count, proved by exact per-row double-sum identity;
- Actual off-diagonal squared sum ≤12 c0*(number of rows)/k²;
- Actual Gram symmetry, trace N and trace-square N+offSquare;
- Given the explicit orthogonal diagonalization G=U*diag(ev)*Uᵀ, UᵀU=I (the standard real symmetric spectral theorem input), it derives the exact spectral trace, squared trace and nonzero-eigenvalue cardinality equal rank by actual matrix identities, then Cauchy–Schwarz proves N−rank(M)≤offSquare. This is not a hypothesis assuming the desired rank bound. Only existence of the spectral diagonalization remains prose.

`relation_span_bound` proves for actual relation M*V=0 that the span dimension of rows of V plus rank(M) is at most the number of columns of M. It uses literal matrix linear maps and rank-nullity. `pair_design_bound` then combines the actual witness-column product theorem, relation span, and sparse Gram bound.

## Final conditional retained-class theorem
`retained_class_bound`: suppose a retained set E from a class of size m has |E|≥m/2, each first/second part has size≤n (n>0), its actual relation design M has at most 2m rows, row support≤4, entries ±1 or 0, each active column has degree≥m/(12n²), and cooccurrence≤4. Assume the actual row-vector relation M*V=0, every BD column occurs as a row in V, and the explicit spectral diagonalization above. Then it proves
  m ≤ 4 n² + sqrt(55296 n^5),
with all constants checked. This is the required O(n^(5/2)) numerical bound for each retained class. The class trimming and actual construction of sparse row families, in particular proof that the constructed consecutive-label path has the required degree/row/codegree bounds, are prose; the witness combinatorial ingredients needed by those constructions are checked. No full unconditional NRD181 asymptotic theorem is claimed as Lean-verified. The previous finite link module verifies the degree-two bad class bound independently. Source lower Ω(n²) and full classification remain open.

## Reproduction
Use ./build.sh with pinned MATHLIB_ROOT and LEAN_BIN; set MATHLIB_DEPS if external to Mathlib's .lake/packages. Fresh build and independently imported Check.lean each report exactly 42 declaration axiom sets, only standard propext, Classical.choice, Quot.sound or fewer. No sorry/admit/native_decide or new axioms. Exact frozen source stdin compile exited 0 clean. Independent root replay required before release.
