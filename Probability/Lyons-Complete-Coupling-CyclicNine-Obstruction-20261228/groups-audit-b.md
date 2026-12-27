# Independent geometry cold audit: Lyons finite-group classification through order eight

**PASS** on exact frozen manuscript 10,721 bytes, SHA-256 f6dea876bdab14850972fca724b864eefa21df93810825f585e1348fbec3c64a, at Lyons-Determinantal-CompleteCoupling-AllFiniteGroups-ThroughOrderEight-Exact-MinimalObstruction-C4TimesC2-OneNonlinearBlock-QuotientLift-Companion-20261228.md. This is independent mathematical and exact enumeration review, not outside human validation.

## Source and dependencies

Lyons, Determinantal probability measures, IHES 98 (2003), section 11 printed pp. 205–206 (author PDF pp. 41–42), asks simultaneous direct-sum unions for invariant isotypic projections. Each linear character has rank one; a nonlinear regular-representation isotypic block associated to a dimension d irreducible has rank d². This exact scope matches the claimed small-order classification. Earlier source computer feasibility of cyclic groups through seven is credited. Previously independently audited exact cyclic positive orders 1–8 and binary four-mode obstruction supply the precise dependencies; no assertion of new named problem.

## Analytic lifting argument

For an abelian quotient H, repeated quotient coordinates make two lifted character matrix rows proportional (indeed identical), so any rank-k DPP configuration with repeated quotient sites has probability zero. A fixed distinct quotient k-set has r^k ground lifts, each with determinant mass |det U|²/|G|^k. Summation gives |det U|²/|H|^k, precisely the quotient law. This yields necessity for all abelian quotients, even when there are many nonlinear blocks.

For sufficiency with at most one nonlinear block, first draw a quotient complete coupling, then choose independent uniform fiber representatives for all quotient sites. For each partial union the conditional probability of any specific lift of the quotient set is r^{-k}, and hence the desired normalized determinant mass. No repeated ground points occur. Assign the one remaining isotypic block the complement; for every subfamily containing that block, the orthogonal complement is a subfamily consisting entirely of the linear characters. Unitary complementary minors give exactly complementary projection sample laws, so every subfamily, including the full and empty ones, is correct. Sufficiency does not extend automatically to multiple nonlinear components.

## C4 × C2 exact obstruction

Independently subtract row 1 from rows 2/3 and row 3 (original) from row 4 of the printed four-mode unnormalized Fourier minor. The remaining 3x3 determinant is -2[(i-1)(i+1)-(i-1)(-i-1)]=8. Squared normalized mass is 64/8^4=1/64. The pairing exponent formula follows by the modulus square of the difference of two unit phases and is zero exactly for exponent 0 mod 4. Thus every supported permutation satisfies all 28 pair inequalities.

I independently used prefix backtracking with pair checks at each newly assigned image, rather than the printed 24-assignment table: encode a+4b, test (((a&3)-(b&3))*((c&3)-(d&3))+2*((a>>2)-(b>>2))*((c>>2)-(d>>2)))&3 for each indexed input/output difference. The complete search found 256 admissible full permutations, zero with image of {0,1,4,5} equal to {0,1,4,7}. For every input and output unordered pair (28²=784 equations), independent counts were exactly [0,8,16,8] for exponent [0,1,2,3], with zero errors. This verifies both the obstruction and simultaneous correct pair marginals under the uniform admissible distribution. Pair laws alone are insufficient.

## Finite group exhaustion

Orders 1,2,3,5,7 cyclic; order 4 cyclic or V4; order 6 cyclic or S3. S3 has abelianization C2 and exactly one remaining irreducible of dimension 2 by sum of squares. Orders 8 abelian are C8,C4×C2,C2³; the two nonabelian are D8,Q8, each has abelianization V4 and exactly one nonlinear dimension-two irreducible by sum of squares. Thus quotient sufficiency gives S3,D8,Q8, while the separately certified cyclic and V4 positive laws and binary and C4×C2 negatives exhaust all cases. Minimum obstruction order is eight, minimum cyclic obstruction nine. No unproved classification of larger groups. Prior group theory, character dimensions, complementary minors and earlier cyclic computational feasibility correctly distinguished. Priority on new classification remains provisional.
