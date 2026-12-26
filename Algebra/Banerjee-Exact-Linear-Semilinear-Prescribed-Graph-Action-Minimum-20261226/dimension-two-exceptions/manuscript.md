# Completing the dimension-two exceptions in the scalar-quotient graph-size theorem

Companion to the exact minimum graph-size theorem for prescribed linear and semilinear vector actions. Research companion, 26 December 2026, independently internally audited. This addendum closes its deliberately left-over dimensions d=2,q=7,9,11, not a distinct named problem or a new factoring claim.

## Statement

Let q be a prime power, q>=3, V=F_q^2, X=V minus zero. For each prime power maximal divisor ell_i of q−1 put s(q−1)=sum_i ell_i. For q=7,9,11 the least number of vertices in a simple undirected graph containing X as an invariant set, inducing exactly GL(2,q) or exactly GammaL(2,q) on X, with arbitrary kernel of restriction allowed, is

    (q²−1)+(q+1)s(q−1).

Together with the main theorem and Banerjee's q=3,5 prior results, this completes **every** q>=3,d>=2 for the prescribed semilinear action, and every q>=3,d>=2 except q=4 for the prescribed linear action. In particular q=7 and q=11 give strict compression, while q=9 equals the original full evaluation size because q−1=8 is a prime power. The exact auxiliary counts q7: 8·5=40, q9: 10·8=80, q11: 12·7=84; total 88,160,204 respectively. No GL result at q4 is asserted.

## Reduction to projective subgroup index

We reuse only two exact conclusions of the main manuscript, already independently audited:

- the scalar quotient construction on X with auxiliary forms modulo subgroups of F_q^× of pairwise coprime maximal prime-power indices realizes GammaL, and (using internal ratio cycles and q>4) GL, on the claimed number of vertices;
- for any admissible graph, consider the GL(d,q)-orbits of distinct X-neighborhood subsets of auxiliary vertices. For an orbit stabilizer K≤G=GL(d,q), let Z=the scalar center and ell=[Z:K∩Z]. The lcm of all ell equals q−1; for each ell>1, KZ does not contain SL(d,q) (by perfection and transitivity of SL on X). Also the orbit has size [G:K]=ell[G:KZ].

Thus for d=2 it is enough to show that every subgroup H of PGL(2,q)=G/Z not containing S=PSL(2,q), the image of SL, has index at least q+1. Then each scalar-sensitive orbit costs at least (q+1)ell, and grouping the prime-power divisors using the lcm proves the matching lower bound exactly as in the main theorem. The crucial improvement over the original proof is to use the projective linear group itself rather than merely the minimum subgroup index in its simple socle.

We establish this group-theoretic bound for q=7,9,11 by a short classical argument.

## Preliminaries for the exceptional projective groups

For these odd q, S has index 2 in P=PGL(2,q), and |P|=q(q²−1), |S|=q(q²−1)/2. Determinant modulo squares gives this index. The groups S are nonabelian simple. The familiar proper subgroup classification is Dickson (1901), e.g. R.M. Guralnick and M.E. Zieve, *Polynomials with PSL(2) monodromy*, Annals of Mathematics 172 (2010), 1315–1359, Appendix Theorem A.1, printed p.1354, https://annals.math.princeton.edu/wp-content/uploads/annals-v172-n2-p11-p.pdf. The listed subgroups are dihedral of order 2(q±1)/gcd(2,q−1) and subgroups, the upper triangular group of order q(q−1)/gcd(2,q−1) and subgroups, certain A4,S4,A5, and subfield-type PSL2(r), PGL2(r) with r powers of the characteristic satisfying the stated field degree conditions. This directly gives maximum proper subgroup orders in S for q=7,9,11 equal to 24,60,60 respectively, hence minimum proper indices 7,6,11. They agree with the linear groups discussion of Ballester-Bolinches–Esteban-Romero–Jiménez-Seral, arXiv:2203.16976v2 pp7–8, credited in the main manuscript.

For each q their natural action of P on the q+1 projective lines is faithful: a nonidentity projective transformation cannot fix three distinct projective points, as follows from the fractional-linear formula or choice of basis. Its restriction S is doubly transitive: SL acts transitively on lines by determinant-correcting a linear map, and the stabilizer of infinity contains all projective translations x→x+b, represented by determinant-one matrices, acting transitively on the remaining affine points. Therefore the centralizer of S in P is trivial. Indeed, a commuting projective transformation must send any x to a point fixed by S_x; because S_x acts transitively on more than one remaining point, its unique fixed point is x itself. Thus the transformation fixes all projective points.

Let H≤P not contain S. The kernel N of the P-action on left cosets P/H is a normal subgroup of P contained in H. Its intersection with S is a normal subgroup of the simple S, and cannot be all S, so is trivial. For normal groups N and S, every commutator belongs to N∩S, hence N centralizes S. The preceding argument gives N=1. Thus the coset action is faithful. In particular an element of P of order m must appear as a permutation of order m on the [P:H] cosets. Also [P:H]>=[S:H∩S]. More explicitly, if H⊂S then [P:H]=2[S:H], and if H is not contained in S then HS=P and [P:H]=[S:H∩S]. In both cases H∩S is proper in S.

Finally P has an element of order q+1: regard F_{q²} as a two-dimensional F_q vector space, act by multiplication of a generator of F_{q²}^×, and take its projective class. Its order modulo scalar multiplication by F_q^× is exactly the index q+1. These facts require no subgroup classification beyond simplicity and the elementary cyclicity of finite-field multiplicative groups.

## Case q=7

The preceding minimum index in S is 7. If [P:H]<8, it must be 7. But P contains an element of order 8, whereas S_7 has no element of order 8: the lcm of cycle lengths would be divisible by 8, requiring a cycle of length divisible by8. The faithful coset action on 7 points is impossible. Hence [P:H]>=8=q+1.

## Case q=9

Here |P|=720, |S|=360 and the minimum proper index in S is 6. If H⊂S, then [P:H]>=12, so assume not. Suppose [P:H]<10. The only possibilities from the min-index bound are 6,7,8,9. Index 6 is impossible because P has an element of order10, but a permutation on 6 points with order divisible by 10 would need either a cycle of length divisible by10 or disjoint cycles with lengths divisible by5 and2, requiring at least7 points. Index7 does not divide 720 and is impossible by Lagrange. For index8 or9, put J=H∩S. Since H is not contained in S, these are also [S:J], so |J|=45 or40 respectively. Neither order occurs in the Dickson list: upper triangular group order36 and its subgroups; dihedral orders8 and10 and their subgroups; exceptional A4,S4,A5 of orders12,24,60; proper subfield PSL2(3) and PGL2(3) of orders12 and24. The full group PSL2(9) has order360, not proper; subfield PGL2(r) requires r²^m=9 and hence r=3. Thus impossible. Equivalently, a subgroup of order45 or40 would have a normal Sylow5 subgroup by Sylow arithmetic (n5 divides9 or8 and equals1 mod5), but the normalizer of C5 in PSL2(9) has order10 (Guralnick–Zieve Lemma A.2 or the nonsplit torus normalizer formula). Therefore [P:H]>=10=q+1.

## Case q=11

Here |P|=1320, |S|=660 and the minimum proper index in S is11. If [P:H]<12 then [P:H]=11. H cannot be contained in S (would give even index); thus J=H∩S has index11 in S and order60, and H has order120. Dickson's list for q=11 gives J~A5: dihedral orders10 or12, upper triangular order55, A4 order12, S4 absent since 11 is neither 1 nor −1 mod8, no proper subfield groups because q is prime. A5 is the only listed proper group of order60. The subgroup J is normal in H since S is normal in P.

We claim the normalizer of any such J in P is exactly J. The proof uses no unproved classification of PGL subgroups.

First, C_P(J) is trivial. Choose a∈J of order5. Over an algebraic closure of F_11, the element a has exactly two distinct eigenlines, and its eigenvalue ratio has order5: a representative matrix satisfies A^5=cI, so it is diagonalizable since characteristic11 does not divide5; repeated eigenvalue would mean scalar and a identity. A projective transformation centralizing a must preserve these two eigenlines individually, because swapping them conjugates its eigenvalue ratio to its inverse, and a≠a^-1. Because <a> is not normal in simple group J, choose b∈J with <bab^-1> distinct from <a>. The eigenline pair for a'=bab^-1 differs from that for a: otherwise both lie in the same projective diagonal torus on these two eigenlines, whose elements of order dividing5 form a unique subgroup of order5 (in the algebraic closure's multiplicative group, the fifth roots of unity are exactly one cyclic group). Thus any c∈C_P(J) fixes both pairs individually, at least three distinct projective points over the algebraic closure. It must be identity. This argument works whether eigenlines are rational or not.

Next, every automorphism of A5 is conjugation by some element of S5. One standard proof is via its five Sylow2 subgroups, the Klein four subgroups each consisting of the identity and the three double transpositions on the four symbols other than one fixed symbol. Aut(A5) acts on these five groups. This action is faithful: if automorphism alpha fixes each group setwise, then for any j∈A5 the action by conjugation of alpha(j) on these five groups equals that of j (apply alpha to jP_i j^-1); the action of A5 itself is faithful by simplicity and nontriviality. Hence alpha(j)=j for all j. The automorphism group thus embeds into S5. Conversely conjugation by S5 maps to Aut(A5) injectively: the centralizer of A5 in S5 is trivial, since A5 is doubly transitive on the five letters and the same point-stabilizer argument as above applies. Therefore Aut(A5)=S5, with inner automorphisms A5 and outer coset the odd conjugations.

In A5, the 5-cycles form precisely two conjugacy classes of size12: for a 5-cycle its centralizer in S5 is its cyclic order5 group, all even, so its A5 orbit has size12. On residues mod5 write a=(0,1,2,3,4) acting by x→x+1. Conjugation by x→−x is a product of two transpositions, so a^-1 is in the same A5 class; conjugation by x→2x is a 4-cycle on the nonzero symbols, odd, so a² is in the other class. Accordingly every outer automorphism sends the class of a to the class of a². These statements hold for any representative of either class.

But in PGL(2,11) an element of order5 is not conjugate to its square (nor to its inverse square). Its representative semisimple matrix has unordered eigenvalue ratio set {r,r^-1} with r order5. This unordered set is invariant under projective conjugation, as similarity preserves eigenvalues and scalar multiplication multiplies both eigenvalues equally. For a² the set is {r²,r^-2}, disjoint from the first since r has exact order5. Hence no element of P normalizing J can induce an outer automorphism of J: that would send a to a² up to conjugation by J, producing an impossible projective conjugacy.

Every element of N_P(J) therefore induces an inner automorphism of J, so after multiplying by a suitable inverse element of J it centralizes J. The centralizer is trivial, giving N_P(J)=J. Since J is normal in H, we have H⊂N_P(J)=J, contradiction to |H|=120. Thus [P:H]>=12=q+1.

## Consequence and scope

For any scalar-sensitive orbit of the main prescribed-action problem in these exceptions, H=KZ/Z does not contain S, since SL⊂KZ would contradict the main scalar-sensitive transitivity/perfection argument (and containing the image S in this quotient implies containing SL because Z⊂KZ). The proven bound [P:H]>=q+1 gives orbit-size ≥(q+1)ell. Summing and applying the lcm prime-power grouping yields the lower bound matching the existing scalar quotient construction. That construction works for these q>4 in both linear and semilinear versions, completing the stated new parameter range.

All small group facts are classical; Dickson's exact list as stated in Guralnick–Zieve Appendix A and the previously cited minimum-index paper are credited. The group-theoretic observation is a way of refining the prescribed-action orbit-size argument to avoid exceptional smaller PSL permutation actions. It does not claim a new classification of finite subgroups of PGL. Conventional priority remains provisional from the main manuscript. No new named-conjecture count, no external peer review or formal verification claimed.
