# The Ivanov–Keus–Vdovin realizable Abelian-symmetry conjecture is false: complete finite toral six-Higgs-doublet classification

**Internally audited proof, December 25, 2026. Two internal mathematical audits have passed, including the exact finite rank certificate. No independent human review, peer review, or Lean formalization is claimed. Priority screening remains provisional. No assertion of experimental particle physics.** Original mathematical source frozen as 17813 bytes, SHA256 `b8e4d34a0c47fbf49d2e4e3fd0616e3e5296c2a2bc812f725f8f22d5afe4d46b`; this version changes verification wording only.

## 1. Source and result

I. P. Ivanov, V. Keus and E. Vdovin, *Abelian symmetries in multi-Higgs-doublet models*, J. Phys. A: Math. Theor. **45** (2012), 215201, DOI [10.1088/1751-8113/45/21/215201](https://doi.org/10.1088/1751-8113/45/21/215201), [arXiv:1112.1660v2](https://arxiv.org/pdf/1112.1660), Section 5, pp.20–24. Conjecture 6 states that any finite abelian group of order at most 2^{N−1} is realizable in the N-Higgs-doublet model (NHDM). Section 5 explicitly restricts the phrase finite abelian group to realizable subgroups of the maximal torus. Immediately before the conjecture the authors single out Z_5×Z_5 for N=6 as an open example, not handled by their cyclic-block construction. Their Section 2.3 definition of realizable means the **entire unitary symmetry group** of some potential, not merely a subgroup of a larger, possibly continuous symmetry group. We adopt exactly that interpretation.

**Theorem.** For the standard quadratic-plus-quartic scalar potential of six Higgs doublets, the finite Abelian groups realizable as exact unitary symmetry groups contained in a maximal torus are precisely the finite Abelian groups of order at most 32, **except** for

    Z_5 × Z_5,   Z_3 × Z_9,   Z_3 × Z_3 × Z_3.

In particular Conjecture 6 is false, and its explicitly singled-out Z_5×Z_5 question has a negative answer. For each of these three groups the smallest number of doublets for exact realization within a maximal torus is seven. The Z_5×Z_5 obstruction at N=6 holds for arbitrary unitary reparametrization symmetries, even without requiring toral containment. We do not classify non-toral projective groups with order divisible by three, antiunitary/CP symmetries, Yukawa-sector groups, higher-degree potentials, or any phenomenological consequences.

The proof uses a small exact exhaustive finite computation over normalized group-character tuples, **14,265 tuples total**, whose arithmetic is complete and reproducible in the included checker, together with a short group/linear-algebra reduction. The three nonrealizabilities all follow from failure of rational rank of every possible invariant charge relation, not from heuristic searches or failure to find a particular potential. The positive cases are implications of the source's established cyclic-block theorem, explicitly credited below.

## 2. Exact charge-relation criterion

Let the finite abelian target group be A. Work in its finite character group C=Hom(A,U(1)), abstractly isomorphic to A. The maximal torus of PSU(N), or equivalently U(N) modulo scalar phases, can be coordinatized by relative phase rotations after fixing the phase of the first doublet. This is a genuine (N−1)-torus T=(U(1))^{N−1}. Every homomorphism A→T is specified by relative characters q_1,...,q_{N−1} in C. It is faithful iff these characters generate C, by finite abelian duality; if the generated subgroup were proper, it would have a nontrivial annihilator in A. Equivalently describe N characters q_0,...,q_{N−1}, defined up to common translation, with the differences q_i−q_0 generating C. A faithful tuple can be translated to q_0=0 without affecting any charge balance.

In the standard potential, a bilinear φ_i†φ_j transforms with charge q_j−q_i. A quartic product of bilinears (φ_i†φ_j)(φ_k†φ_l) transforms with charge q_j+q_l−q_i−q_k, allowing repeated indices. These are all relevant charge types in the source's polynomial potential (see its Eq.(57) derivation). Bilinear charges are also included among quartic-form balances by appending the same arbitrary index on both sides.

Let e_0,...,e_{N−1} be the integer coordinate vectors. The full common-phase-zero integer character lattice is

    L_0={v∈Z^N: sum_i v_i=0} ≅ Z^{N−1},

identified with Z^{N−1} by deleting coordinate zero. For a faithful character tuple define the homomorphism Q:L_0→C by Q(v)=Σ_i v_i q_i. Let R be the integer lattice spanned by **all** rows

    e_i+e_j−e_k−e_l,   whenever q_i+q_j=q_k+q_l in C,

where each pair of indices may repeat. They lie in ker Q. All monomials invariant under A can have only these charge weights or zero. This assertion does not depend on a particular independent monomial basis: averaging any invariant polynomial expression over A retains its A-invariant monomial terms and discards every nontrivial character component, leaving the identical invariant potential.

Every A-invariant potential is therefore invariant under the annihilator of R in T, the closed subgroup of all phases satisfying all available charge relations. If rank_Q R<N−1 the real kernel of R in relative-angle space has positive dimension; its exponential lies in the symmetry group of every A-invariant potential, which consequently cannot have finite exact symmetry A. This is precisely the rank obstruction of the source's Eqs.(26)–(27). Using **all** relation rows makes the obstruction stronger than searching particular monomial subsets.

For completeness, the full criterion is that a faithful character tuple admits realization exactly when R=ker Q as integer lattices. Necessity: if R is properly contained in ker Q, finite abelian duality for L_0/R (including its free part) implies its compact annihilator is strictly larger than the embedded A. For sufficiency, select a nonzero bilinear-product monomial for each nonzero charge vector, up to sign, represented among the finitely many allowed rows and add it and its conjugate to the potential. Distinct weights of the full torus are independent weight spaces of polynomial functions; each selected term is a nonzero polynomial. A generic real Hermitian choice of coefficients yields exactly the annihilator of R as toral symmetry. Add distinct diagonal quadratic mass coefficients, which are torus-invariant and force every unitary symmetry of the quadratic term to be diagonal. Since the symmetry transformation is linear, the quadratic and quartic homogeneous pieces must be invariant separately. Thus there are no additional nondiagonal unitary symmetries. If desired the quartic potential can be made bounded below by adding a sufficiently large positive multiple of (Σ_i φ_i†φ_i)^2, which is invariant under all family unitaries and does not change the symmetry group. This proves the target-directed criterion. It rephrases the source's charge-matrix method, rather than claiming novelty for Smith normal form or for the existence of a general exhaustive algorithm.

Only the rational rank obstruction is needed for the three negative results. All positive groups use source Propositions 4–5. The full lattice criterion makes explicit why rank sufficiency alone would not establish an arbitrary target group: torsion/index must also be correct.

## 3. Compressing every potential into finitely many normalized character tuples

The rational row rank is unchanged under reordering the doublet indices, translating all q_i by a common character, or applying an automorphism of C. The first operation is a lattice coordinate permutation (then possibly deleting another anchor), the second preserves every sum equality, and the third preserves equality of charges. The first deleted coordinate is always legitimate because every row has coordinate sum zero.

### 3.1 C=(Z_p)^r

If the N characters give a faithful tuple, they affinely span F_p^r. Among them choose r+1 affinely independent characters, permute those to the first r+1 slots, translate the first to zero and apply an invertible linear automorphism taking the r differences to the standard basis e_1,...,e_r. All remaining characters are an arbitrary multiset of N−r−1 elements of F_p^r (not necessarily distinct), and can be ordered lexicographically without loss. Thus for C=(Z_3)^3 and N=6 there are only binom(27+2−1,2)=378 normalized possibilities; for C=(Z_5)^2 there are binom(25+3−1,3)=2925.

The normalization covers every faithful torus embedding because the affine span condition is exactly the character-generation condition in these elementary abelian groups. We do not assume that distinct Higgs fields necessarily have distinct characters.

### 3.2 C=Z_3 × Z_9

Write elements as (a,b), taken modulo (3,9). After translation and reordering set q_0=0. The images of the remaining generators in C/3C≈F_3² must span it. In particular at least one character has b not divisible by 3, hence order 9. Choose this as q_1. Some other character has image independent of q_1 modulo 3C; choose it as q_2.

An element x=(a,b) with b a unit modulo 9 can be sent to (0,1) by an automorphism of C: apply (s,t)↦(s−a b^{-1}t mod 3,b^{-1}t mod 9), where b^{-1} is taken modulo 9 and reduced modulo 3 in the first coordinate. The image of the independently chosen y=q_2 necessarily has a nonzero first component, because its reduction in C/3C is independent of (0,1). Scale that first component by a nonzero element of F_3 so it becomes one, keeping q_1 fixed. With q_1=(0,1) fixed, the automorphisms (s,t)↦(s,t+3ks) for k∈{0,1,2} can make the second component of q_2 equal to its residue j∈{0,1,2} modulo 3. This gives q_0=(0,0), q_1=(0,1), q_2=(1,j) as normal form. The remaining three characters are an unordered multiset of 27 possibilities, so there are exactly 3 binom(29,3)=10,962 tuples to test (some may be equivalent to each other, which does not harm completeness).

Conversely each of these anchored tuples is faithful because (0,1) and (1,j) generate C. In all three families the chosen base already generates the group.

## 4. Complete exact arithmetic certificate

For any normalized tuple, form the 21 unordered pairs (i,j) with 0≤i≤j<6. Group pairs by their common sum q_i+q_j in C. In every class choose one reference pair. Subtract its coordinate count vector from the count vector of each other pair in the class. The resulting differences span all possible pair differences in that class over the integers, since an arbitrary difference is the difference of two reference differences. This computes all R generators with no need to enumerate quartic tensor coefficients. Delete coordinate zero and perform exact rank over the rational numbers.

The following table lists the full number of tuples of each rank. In every family rank five is absent.

| Target character group C | Anchors after normalization | rank 0 | rank 1 | rank 2 | rank 3 | rank 4 | rank 5 | total |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| (Z_3)^3 | 0,e_1,e_2,e_3 | 0 | 25 | 194 | 132 | 27 | 0 | 378 |
| (Z_5)^2 | 0,e_1,e_2 | 0 | 15 | 587 | 1768 | 555 | 0 | 2925 |
| Z_3×Z_9 | (0,0),(0,1),(1,0) | 0 | 125 | 1230 | 1700 | 599 | 0 | 3654 |
| Z_3×Z_9 | (0,0),(0,1),(1,1) | 0 | 125 | 1230 | 1700 | 599 | 0 | 3654 |
| Z_3×Z_9 | (0,0),(0,1),(1,2) | 0 | 105 | 1112 | 1849 | 588 | 0 | 3654 |

**Reproduction.** Run `node checker.js`. The checker uses two independent rank arithmetic implementations for every tuple: division-free BigInt row elimination, where the pivot a≠0 replaces a row r with a r−b pivot if its current entry is b, and modular Gaussian elimination over the prime 10007. Each reduced matrix has five columns and every row has absolute coordinate sum at most four. By Hadamard all square minors of size at most five have absolute value at most 4^5=1024<10007. Thus reduction modulo 10007 preserves exactly the vanishing/nonvanishing of every minor; modular rank equals rational rank and is not a heuristic. BigInt elimination and the modular implementation agree on all tuples. Both verify the displayed complete rank distribution.

The checker also exhausts the invariant-factor types below, and asserts that the three exceptional types are the only ones not covered by the block cost. Its deterministic successful output ends:

    PASS 14265 normalized tuples; three exceptional groups [[3,3,3],[3,9],[5,5]]

Exact checker SHA256: 493ca54ca55aeb3486a08d31918500bc6b560567ba2a594ec9018c1f27ce2ce1. This computation was performed in JavaScript with arbitrary-precision integer arithmetic and independently cross-checked modular ranks; it is not a probabilistic test, numerical optimization, or Lean formalization. Its finite loops implement the exhaustive normal forms proved in Section 3.

From this certificate every invariant potential for any of the three groups necessarily has at least one continuous relative-phase symmetry in addition to its finite subgroup. Consequently none is realizable in the strict sense from the source.

## 5. Complete six-doublet classification and minimal dimensions

The source Theorem 3 establishes the upper bound |A|≤2^{N−1} for finite toral realizable groups. Its Proposition 4 gives every cyclic group of order at most 2^k on k relative phases. Proposition 5 extends by independent block-diagonal products (its printed inequality is strict in the statement, but the proof explicitly permits ≤ and the endpoint cyclic groups are already constructed in Proposition 4). In particular if the invariant-factor decomposition of A is Z_{d_1}×...×Z_{d_s}, where 2≤d_1|...|d_s, then A is realizable whenever

    Σ_i ceil(log_2 d_i) ≤ N−1.

Any unused relative phases can be pinned by independent trivial-group blocks, or a linear relative phase equality (equivalently d=1). This is exactly the source's positive construction, not new here.

For N=6 and |A|≤32 the only invariant-factor sequences failing the displayed sufficient bound are

    (3,3,3), (3,9), (5,5).

The checker verifies this via complete recursion: starting with empty sequence and product one, append any integer d≥2 divisible by the previous factor and with updated product ≤32, and count powers of two until ≥d to obtain ceil(log_2 d). This terminates because each appended factor is ≥2. Every finite abelian group has its unique invariant-factor sequence, and this recursion generates all with order≤32 exactly once, including the empty sequence for the trivial group. Thus all other groups follow from the source's existing realizability theorem. The three exceptional sequences are precisely those excluded by our rank certificate. This completes the full six-doublet classification in the toral unitary scope.

All three have order≥25>2^4, so at most five Higgs doublets are impossible by the source's order bound. Each has block cost six, so seven doublets suffice by the source Proposition 5. Together with the rank certificate this proves exact minimal N=7 for these three group types within the source's toral class. The historical author slide deck *Symmetries in the multi-Higgs-doublet scalar sectors* (2013), p.33, states the known positive order classification for N<6; we do not claim those smaller cases as new.

For the explicit originally singled-out target Z_5×Z_5, we can drop the torus assumption for N=6. Any commuting pair of projective unitary transformations has unitary lifts U,V with UV=ζ VU, scalar ζ. Because both projective elements have order dividing five, U^5 is scalar and hence ζ^5=1. Taking determinants in dimension six yields ζ^6=1. Therefore ζ=1. Any chosen lifts of this entire finite abelian group commute pairwise, so simultaneous unitary diagonalization makes it toral, modulo the common phase. The previous rank obstruction applies. The same reasoning in dimensions at most five whose N is coprime to five would force toral containment there too, but no assertion about exceptional non-toral dimension five is needed and our minimal-dimension statement is restricted to the toral class.

## 6. Priority and limitations

On Dec 25, 2026, exact internal repository search arXiv1112.1660 returned no matches. Direct WRS exact 1112.1660, author phrase 'Ivanov Keus Vdovin' and 'Higgs rephasing realizable abelian symmetry' all returned zero in the independent prior-work lane. Direct Hexagon search 1112.1660, Ivanov Keus Vdovin, multi-Higgs, and Higgs abelian symmetry returned zero works. Direct Left to Solve exact 1112.1660 was explicitly absent from the catalogue (one unrelated fuzzy Erdős-number result); authors and title terms produced only irrelevant partial matches. The complete live EvidencePress /api/papers.json catalogue, 12,582,615 UTF-8 bytes at the time of screening, returned zero exact substrings 1112.1660, Ivanov Keus Vdovin, multi-Higgs, multihiggs, Higgs-doublet, Higgs rephasing and Abelian symmetries. Conventional exact source, Conjecture 6, Z_3³/Z_5² and NHDM realizability searches located the original and related work (3HDM classification, Yukawa extensions, compatible sector symmetries, and author 2013 slides), but no exact resolution of the six-doublet exceptions. These checks are provisional and do not establish absolute novelty or historical priority.

The source already establishes determinant bounds, allowed monomial row types, exact symmetry-group definition, the rank/Smith-matrix strategy, all cyclic and block-product realizations, and the smaller-dimension classifications. We credit those results. The proposed new contributions are the exhaustive negative rank certificates for the three missed six-doublet types, thereby the complete finite toral six-doublet classification and explicit negative answer to Conjecture 6, and the observation removing the toral assumption for the singled-out Z_5² target in dimension six. No claim about nature realizes any such potential, model phenomenology, physical symmetry breaking, or beyond-Standard-Model predictions is made. No independent human review or Lean formalization is asserted.

**End of manuscript.**
