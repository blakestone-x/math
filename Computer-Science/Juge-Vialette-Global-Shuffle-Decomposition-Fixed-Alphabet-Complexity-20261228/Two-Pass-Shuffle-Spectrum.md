# All shuffle multiplicities of words formed by two alphabet-ordered passes

Internally audited partial structural companion to Jugé–Vialette §7 shuffle spectra; not a complete characterization for arbitrary words and not a first four-run square result.

Source: Vincent Jugé and Stéphane Vialette, "On the Structure and Complexity of Shuffle Decompositions", ISAAC 2026 DOI10.4230/LIPIcs.ISAAC.2026.43, final §7 p43:13 raises characterizing achievable shuffle spectra and arithmetic constraints. As source §2, k-shuffle means partition of positions into k identical subsequences; proper multiplicities 1<k<|w|. The separate fixed-alphabet hardness result is not reproduced here. Mandatory classical special case: J. Grytczuk, B. Pawlik, M. Pleszczyński, Variations on Shuffle Squares, arXiv2308.13882, credited explicitly by J. Grytczuk, B. Pawlik, A. Ruciński, Shuffle squares and ordered nest-free graphs, https://arxiv.org/html/2503.22043v2 (29 Nov 2025), §3.1 Proposition2 lines272–284, and WORDS2025 DOI10.1007/978-3-031-97548-6_15. Their exact binary four-run k=2 criterion is not new. Our theorem extends it to every multiplicity and arbitrary alphabet-sized two passes. Source priority gate: live WRS13,749 exact ISAAC.2026.43 zero, shuffle decomposition zero, shuffle spectrum gives two irrelevant random-transposition papers, exact2503.22043 zero; Diderot330 live shuffle zero. Conventional exact formula/alias searches return GPR squares and related anti-square/cover work, no matching arbitrary-pass alphabet all multiplicities theorem. Conditional priority, not a guarantee.

## Theorem (exact two-pass spectrum)

Fix m≥1 and distinct symbols a_1,...,a_m in a chosen order. Let A_i,B_i be nonnegative integers with T_i=A_i+B_i>0. Form

 W=(a_1^{A_1}...a_m^{A_m})(a_1^{B_1}...a_m^{B_m}).

Write G=gcd(T_1,...,T_m). A positive integer d is a shuffle multiplicity iff d|G and at least one of:

 (D) d divides every A_i (hence also every B_i);
 (S) for every adjacent pair i,i+1,
 floor(d A_i/T_i) >= ceil(d A_{i+1}/T_{i+1}).

The empty adjacent condition holds for m=1. This gives all multiplicities, including d=1 and unary maximal d=|W|, and proper spectrum by restriction. Arithmetic computation takes O(m) exact products/divisions per d; enumeration over all divisors G is immediate (polynomial for explicitly written W). For compressed run lengths the spectrum formula is exact; no polynomial-time integer-factorization assertion.

Proof. Each equal root has exactly R_i=T_i/d occurrences of a_i, so d|G necessary. Each root is a subsequence of two nondecreasing passes of the alphabet; therefore its symbol index sequence has at most one strict descent between consecutive positions. If there is a descent, it is the same unique descent in all d identical roots. Within either ambient pass indices never decrease, hence the entire prefix through the higher symbol of that descent lies in first ambient pass, and the entire suffix from the lower symbol lies in second. Every root has the same first-pass counts, forcing d|A_i for all i. Conversely if (D) holds, divide every run into d equal contiguous portions and assign one to each color; each root is exactly the concatenation of the two smaller passes, so sufficient.

Otherwise any feasible root must be nondecreasing, necessarily r=a_1^{R_1}...a_m^{R_m}. In each chosen root, first-pass positions form a prefix of r. Let y_{ij} be number of occurrences of a_i in that prefix for row j, so 0≤y_{ij}≤R_i and Σ_j y_{ij}=A_i. The prefix constraint says y_{i+1,j}>0 implies y_{ij}=R_i. Thus the number of rows started at i+1 is at least ceil(A_{i+1}/R_{i+1}), and number complete at i at most floor(A_i/R_i). This gives (S).

Conversely fill the d rows in common rank order for each first-pass letter: give R_i to rows 1,...,floor(A_i/R_i), remainder A_i mod R_i to next row if positive, zero to later rows. Adjacent condition guarantees that if a row receives any i+1 first-pass letter it is complete in i, so by induction each row of first-pass assignments is a prefix of r. Give every row its complement R_i−y_{ij} in the second pass. This sums to B_i for each i; second assigned subword is suffix of r, and every row spells r. Allocation uses disjoint positions from each constant-symbol run, proving sufficiency. The proof covers zero runs and all one-symbol degeneracies.

## Arithmetic consequences and examples

Put x_i=A_i/T_i in [0,1]. If sequence x_i is not nonincreasing, (S) is impossible because at some i x_i<x_{i+1}, so spectrum consists precisely divisors of gcd(A_1,...,A_m,B_1,...,B_m). If sequence is nonincreasing, (D) implies (S), and spectrum is exactly d|G such that each adjacent interval [x_{i+1},x_i] contains a point of the lattice (1/d)Z. Thus this subclass's admissible multiplicities are upward closed **within the divisors of G**, since multiplying d refines its grid. This is a structural contrast to the previous nonmonotone-ratio subclass's downward spectrum. Formula remains valid when adjacent ratios equal: then they require a common exactly denominator-compatible fraction.

For m=2, positive A_1=A, A_2=B, B_1=C, B_2=D (rename letters 0 and1), total P=A+C, Q=B+D, exact formula becomes d|gcd(P,Q) and either d|A,B,C,D or ceil(d B/Q)≤floor(d A/P). At d=2 with positive runs not all even, second iff A≥C and B≤D, giving GPR Proposition2 exactly. If all even the first case supplies trivial square.

For every positive divisor m0≥2 of G0, let W=0^{G0/m0}1^{G0/m0}0^{G0−G0/m0}1^{G0−G0/m0}; spectrum all d with m0|d|G0. Both totals G0; ratios equal 1/m0. This realizes every such exact arithmetic band already over binary, and supplies immediate counterexamples to divisor-downward closure. E.g. W=01000111 (G0=m0=4) has 4-shuffle root 01, is not a 2-shuffle: no two-run root 0011 can fit first 1 with only first single 0, and four-run root 0101 requires even run lengths. Its proper spectrum is {4}; hence a d-shuffle need not be an e-shuffle even when e is a proper divisor of d. One cannot group arbitrary scattered copies into equal super-copies.

Conversely no general upward closure either. Explicit with two totals 6,6: W=0^2 1^4 0^4 1^2 has all counts even and nonincreasing-ratio condition fails 1/3<2/3; spectrum divisors gcd(2,4,4,2)=2, hence 2-shuffle but not 3- or 6-shuffle even though 6 is a multiple of 2 dividing total length and both letter counts. More general choose positive A/B with increasing ratios and gcd run lengths prescribed.

These arithmetic counterexamples are exact within the literal source model. No claim of full arbitrary-word spectra, existence of every possible divisibility set, or general enumeration. 
