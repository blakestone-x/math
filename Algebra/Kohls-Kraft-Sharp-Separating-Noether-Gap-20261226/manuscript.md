# The sharp separating Noether gap for all finite groups in positive characteristic

Independent internal mathematical audits passed, 26 December 2026. Priority provisional; no external peer review.

## Abstract

For an algebraically closed field k of characteristic p>0, let beta_sep(G) be the universal degree bound for separating polynomial invariants. If a Sylow p-subgroup P of a finite group G is not normal with cyclic quotient, we prove the uniform sharp gap
  beta_sep(G) <= (2/3)|G|  if p=2,
  beta_sep(G) <= (3/4)|G|  if p is odd.
Both constants are optimal for every fixed characteristic in the respective statement, by the previously known dihedral group of order six in characteristic two and the elementary abelian group of order four in odd characteristic. The new ingredient is a short mixed-monomial reconstruction bound for C_q⋊C_p in modular characteristic p with distinct odd primes p<q: a determinant-q pair of positive exponent vectors of total degree at most (q+3)/2, leading to a smaller interpolating transfer bound. The exceptional q=7,p=3 case admits an even shorter support-orbit argument. Combined with the subgroup/subquotient multiplicative bounds and classical finite-group structural reduction, these estimates give a uniform multiplicative gap away from maximal degree. The analogous nonmodular generating Noether bounds of Domokos–Hegedüs and Sezer and the characteristic-two dihedral theorem of Kohls–Sezer are prior, not claimed new.

## 1. Scope and source

For finite G, the universal beta_sep(G) and its upper bound |G| in all characteristics are as in Kohls–Kraft, Degree bounds for separating invariants, arXiv:1001.5216, Math. Res. Lett. 17 (2010), 1171–1182, DOI10.4310/MRL.2010.v17.n6.a15. Their Question 1 asks when maximal equality holds; their Proposition 11 obtains 3/4 or 5/8 factors when there is a noncyclic nonmodular subquotient of even or odd order, respectively. Their relative inequalities are:
  beta_sep(G) <= [G:H] beta_sep(H) for H<=G,
  beta_sep(H) <= beta_sep(N) beta_sep(H/N) for N normal in H.
Hence a bound beta_sep(H/N)<=c|H/N| propagates to beta_sep(G)<=c|G|. Here the purpose is a uniform quantitative extension to all nonextremal groups, including groups without any noncyclic nonmodular subquotient. Our earlier candidate answers Question1 by showing maximal iff normal Sylow p with cyclic quotient; the sufficiency is prior Elmer–Kohls theorem. The earlier manuscript used weaker strict bound pq-p+1 for the odd-prime semidirect obstruction. We now replace it by uniformly sharp relative constants for the entire class complement. We do not claim a gap for ordinary algebra generating degree beta(G) in modular characteristic (that universal number can be infinite).

Exact dependency earlier source candidate:
 Kohls-Kraft-Separating-Noether-Question1-All-Finite-Groups-Maximal-Degree-Semidirect-Transfer-Review-20261226.md
 21008 bytes, SHA256 9103959477e2b4ba1e3e05d84e64a5fd031101e4a1e9813637070d4230cdb544.
Here the needed structural reduction and transfer mechanism are reproduced; no reliance on an unproved sharpening.

## 2. Positive determinant-q lattice pair lemma

Lemma 1. Let q>=5 be an odd prime and let 2<=r<=q-2 be an integer. There exist two positive integer pairs (i,j),(i',j') obeying i≡rj and i'≡rj' modulo q, determinant i j'−i' j = ±q, and both total degrees i+j,i'+j' at most B=(q+3)/2.

Proof. We construct the pairs explicitly.

Case r<=q/2. Set j=ceil(q/r), i=rj−q. Since q prime and 2<=r<q, 1<=i<=r-1 and j>=3. Take (r,1),(i,j); determinant rj−i=q. Their lengths are bounded by r+1<=(q+1)/2 and r-1+j. Write q=r(j-1)+t for 1<=t<=r-1. Then
  q+3−2(r−1+j) = (r−2)(j−3)+t−1 >=0.
Both lengths <=B.

Case r>q/2. Put u=q−r, so 2<=u<q/2, and m=floor(q/u)>=2, t=q−um in {1,...,u−1}. If m>=3, take (t,m),(t+u,m−1). Both pairs satisfy the congruence i≡−uj≡rj mod q, determinant magnitude um+t=q. The larger length is t+u+m−1, and
  q+3−2(t+u+m−1) = (u−2)(m−2)+1−t >=0
because m>=3 and t<=u−1. Hence both lengths <=B.

If m=2, then q=2u+t with t odd and 1<=t<u, so t<q/3. The pair (t,2) obeys the congruence and length <=B. If t=1, pair it with (r,1)=((q+1)/2,1); determinant magnitude q, length B. If t>=3, let J be the smallest odd integer strictly greater than q/t, and I=(tJ−q)/2. Then 1<=I<=t−1 since J<q/t+2 (strict because q/t not an integer), and r=(q+t)/2, so rJ−I=q(J+1)/2 is divisible by q. Determinant tJ−2I=q. For q>=15, the length I+J < t+q/t+1 <= q/3+4 <= (q+3)/2. The middle inequality follows by convexity on 3<=t<=q/3, evaluating at its endpoints. The remaining small primes q=5,7,11,13 either have t=1, already handled, or q=11,13 and t=3, for which J=5,I=2 or 1 respectively, length at most B. This completes all cases.

For r=1 (opposite weights) the simple positive pair (1,1) suffices for the one relation needed below; no claim about a determinant-q pair with small positive length is made in that case.

## 3. Separating the odd-prime semidirect obstruction

Proposition 2. Let p<q be odd primes, p | q−1, char(k)=p, G=C_q⋊C_p with nontrivial action. Then
  beta_sep(G) <= q+(p−1)(q+3)/2,
and in the particular case p=3,q=7 one has beta_sep(G)<=15.

Proof. We work with an arbitrary finite-dimensional kG-module V. Write H=<h>=C_q, C=<c>=C_p. Fix primitive qth root xi. Decompose V into eigenspaces V_a, a∈F_q, of h with eigenvalue xi^a. The C-action permutes weights by multiplication by some omega∈F_q^* of order p, so every nonzero-weight orbit has size p. Let x_a denote the component of x. Let U_B be the vector space of all H-invariant polynomials on V of total degree <=B; this is C-stable. Define evaluation E_B:V→U_B^*, polynomial degree <=B, H-invariant, C-equivariant.

Assume v,w agree on every G-invariant of degree <=D=q+(p−1)B. Since degree <=p separates C-orbits in every characteristic by finite-group orbit polynomial bound, pulling these polynomials back through E_B (degree <=pB<=D as B<=q) gives E_B(v),E_B(w) in the same C-orbit. Replace w by a C-translate and assume common evaluation.

If this evaluation has C-orbit size p, choose a linear functional separating its p orbit points, then univariate Lagrange interpolate a degree <=p−1 polynomial lambda on U_B^* taking 1 at E_B(v) and 0 at the remaining p−1 points. For any H-invariant f of degree <=q, the transfer
  sum_{j=0}^{p−1} lambda(E_B(c^j x)) f(c^j x)
is G-invariant of degree <=(p−1)B+q=D. On both v,w only the j=0 term contributes. Hence f(v)=f(w) for all H-invariants of degree <=q. The general separating bound |H|=q then gives v,w same H-orbit. This proof never divides by p, and all interpolation denominators are differences of distinct field scalars.

If the common evaluation is C-fixed, let S(x)={a∈F_q^*: x_a !=0}. For distinct nonzero weights a,b put r=−b/a mod q. If b=−a use positive exponents (1,1) of length2. Otherwise a!=b implies 2<=r<=q−2 and Lemma1 supplies positive exponents i,j length <=B with ai+bj=0 mod q. For each pair and arbitrary linear functionals l_a,l_b on the two weight spaces, the monomial l_a(x_a)^i l_b(x_b)^j belongs to U_B. It is identically zero in dual variables iff one weight component vanishes, and otherwise not zero. Equality of evaluations determines the set of pairs of distinct occupied nonzero weights. Consequently if either support contains at least two elements then both supports coincide, and S(cv)=S(v) because the evaluation is C-fixed. Thus the common support is a union of nonzero-weight C-orbits and has at least p>=3 elements, including a pair a,b distinct and nonopposite.

For every occupied weight d, choose another occupied weight e. Fix a linear functional on V_e nonzero at v_e,w_e by finite hyperplane avoidance. Equality of the available mixed invariant family as the V_d functional varies gives an identity of nonzero scalar multiples of positive powers of linear forms in the dual coordinates. Unique factorization (or equality of their zero hyperplanes) implies the two linear forms are proportional. Thus w_d=t_d v_d for each occupied d, with t_d≠0. Weight-zero components agree already from the H-invariant degree-one forms.

For chosen nonopposite a,b, use both positive exponent pairs from Lemma1. Evaluations with functional values nonzero, divided, give relations t_a^i t_b^j=1 and t_a^{i'} t_b^{j'}=1. Their determinant ±q implies t_a^q=t_b^q=1. Write t_a=xi^z. For any occupied c different from a, if c=−a then quadratic mixed invariant forces t_c=t_a^-1. If c is not opposite, use both Lemma1 pairs for a,c to force t_c^q=1, then use one relation t_a^i t_c^j=1; since 1<=j<B<q and ai+cj=0 mod q, it implies t_c=xi^{z c/a}. The same relation holds in opposite case. Therefore h^{z/a} v=w (interpreting exponent mod q). This proves separation in the multisupport case.

If both supports have at most one nonzero weight, the weight-zero components are equal and C-fixed from E_B. For each nonzero a and linear l_a use degree-q invariant
  R_a(x)=sum_{j=0}^{p−1} l_a((c^j x)_a)^q.
For a single occupied weight in the C-orbit of a, just one term can contribute. Thus when one support nonempty and the other empty a suitable l_a separates; when both occupied but in different C-orbits similarly. After translating one by C, align their unique nonzero weight a without changing the C-fixed V_0 component. Equality of R_a for all l_a then gives polynomial identity l_a(v_a)^q=l_a(w_a)^q. Factor the difference over the qth roots of unity in the integral domain polynomial ring on independent dual coordinates, obtaining w_a=xi^z v_a for some z. Because a≠0 modulo q, this scalar is induced by an element of H, which fixes V_0. Empty supports simply have identical weight-zero component. Thus all cases establish beta_sep<=D with B=(q+3)/2.

### The exceptional pair p=3,q=7 with B=4

The previous general bound gives 17, whereas we need <=15. Use the identical evaluation and interpolation mechanism with B=4 and D=7+2·4=15. The only step to modify is recovery from a C-fixed evaluation with at least two occupied weights. For r∈{1,2,3,4,5}, the positive exponent pairs (1,1),(2,1),(3,1),(1,2),(1,3) respectively satisfy i≡rj mod7 and degree <=4. Hence exactly as above pair support detection and component-direction recovery work. (r=6 would mean identical weights, excluded.) The support of a C-fixed evaluation is a union of the two orbits {a,2a,4a} and {−a,−2a,−4a} under multiplication by an order-three element of F_7^*. With at least two weights the support contains one full orbit. For its three scalars t_a,t_{2a},t_{4a}, the invariant mixed monomials of exponent patterns (3,1) on (a,4a) and (4a,2a), and (1,1,1) on (a,2a,4a), total degree 4 or3, give
  t_a^3 t_{4a}=1,  t_{4a}^3 t_{2a}=1,  t_a t_{2a} t_{4a}=1.
Hence t_{4a}=t_a^-3, t_{2a}=t_a^9, and t_a^7=1. Therefore these scalars have the desired weight-proportional exponents modulo7. If the negative orbit is also occupied, mixed opposite quadratic monomials give t_{-b}=t_b^-1 for each b in the first orbit. Thus all weights align by one H-element as before. The remaining single-support case uses the same degree-7 traces, and nonfixed evaluation uses the degree-15 selectors; no other adjustment. This proves the exception bound.

Consequently for all odd p<q with p | q−1 one has beta_sep(C_q⋊C_p)<=3pq/4. Indeed for p=3,q=7, 15<=63/4; for p=3 other q≥13 (prime q≡1 mod3), ratio (q+(p−1)B)/(pq)=2/3+1/q<=2/3+1/13<3/4. For p>=5, q-1 is an even multiple of p so q>=2p+1>=11, and ratio=(p+1)/(2p)+3(p−1)/(2pq) < 3/5+3/22 <3/4. All inequalities are exact rational.

## 4. Global sharp gap

Define the good class for characteristic p by normal Sylow p and cyclic p'-quotient, including cyclic groups when p∤|G|. Elmer–Kohls prior theorem gives beta_sep(G)=|G| for this class via sigma maximality. Now consider any G outside the class. Choose a subquotient H/N outside the class of minimal order and rename it S. It exists because G itself is outside the class; all proper subgroups and proper quotient groups of S are inside the class by transitivity of being a subquotient. We show beta_sep(S)<=c_p|S|, then propagate to G by the relative inequalities and the bound beta_sep(N)<=|N|.

If p∤|S|, S is noncyclic. The prior Sezer nonmodular ordinary Noether bound is <=3|S|/4 for even order and <=5|S|/8 for odd order, and beta_sep no larger. In char2 only the odd order alternative applies, giving <=5/8<2/3. In odd characteristic both <=3/4.

Now assume p divides |S|. Its Sylow p-subgroup is nonnormal (otherwise its proper quotient by that Sylow is good, hence cyclic, contradiction). Also O_p(S)=1: a nontrivial normal p-subgroup would have proper good quotient, whose normal Sylow p lifts to a normal Sylow p in S. 

If p=2, by Baer–Suzuki some involution t and conjugate t' generate a group that is not a 2-group. They generate dihedral, with rotation tt' of order divisible by an odd prime q. Thus a subgroup D_{2q} occurs in S, generated by t and the order-q subgroup of the rotations. By Kohls–Sezer's established characteristic-two theorem, beta_sep(D_{2q})=q+1, so ratio <=(q+1)/(2q)<=2/3. The subgroup inequality gives the result for S, whether or not it equals the dihedral subgroup.

For odd p, if |S| is even, a Sylow 2-subgroup is proper (because p divides |S|), in the good class, hence cyclic. It is central in its normalizer since automorphisms of a cyclic 2-group form a 2-group and the normalizer-centralizer index is odd. Burnside normal complement theorem gives normal odd-order complement; that complement and its 2-group quotient are solvable by Feit–Thompson, hence S solvable. If S is odd order, Feit–Thompson directly gives solvability. Let Q be minimal nontrivial normal subgroup, elementary abelian prime-power order, necessarily proper (otherwise S elementary abelian and good). Its prime q≠p from O_p(S)=1; since Q is proper and good, it is cyclic of order q. Write P for a Sylow p-subgroup. Good quotient S/Q implies PQ normal; if proper it is good, its unique Sylow p-subgroup P characteristic there, contradiction. Thus S=Q⋊P. The action kernel in P is normal in S because Q centralizes it and P normalizes it; hence trivial from O_p(S)=1. Faithful P embeds in cyclic Aut(Q)=C_{q-1}, so P cyclic and p|q−1. If |P|>p then its unique order-p subgroup P_1 acts nontrivially; QP_1 is proper and has nonnormal Sylow p (two normal coprime-order subgroups would commute), contradictory. Hence S=C_q⋊C_p, covered by Proposition2, with beta_sep(S)<=3|S|/4. This completes the global inequality.

Sharpness for characteristic two: D_6=S_3 outside the good class has beta_sep=4 by Kohls–Sezer, ratio 2/3. Sharpness for every fixed odd characteristic: G=C_2×C_2, nonmodular and not cyclic, has beta_sep=3. The upper bound is the known nonmodular Noether bound 3|G|/4. For a self-contained lower bound, use the direct sum of its three distinct nontrivial sign characters. The two vectors (1,1,1) and (−1,1,1) are not in the same orbit (every action sign triple has product +1); homogeneous invariants of degrees <=2 are spanned by squares and constants, equal at these vectors, whereas the invariant product xyz separates since char≠2. Thus 3/4 attained. This demonstrates sharpness at each p, though the odd-characteristic sharp witness is nonmodular in that fixed characteristic. If one requires a modular witness for the same bound, take G'=C_p×C_2×C_2; the upper gap still holds, but we do not assert exact attainment for that subclass here without additional lower proof. This theorem is over all finite groups in each characteristic.

## 5. Implications and limitations

We have no possible normalized separating Noether number in (2/3,1) in characteristic two, or (3/4,1) in odd characteristic, and both endpoints achieved in each fixed characteristic. This is a quantitative all-group statement, not merely improved constants for one construction. The exact value sigma outside extremality still unknown, but sigma<=beta_sep gives the same universal upper gaps for sigma; their sharpness for sigma is NOT claimed. No first priority assertion for the nonmodular or dihedral ingredients, no classification of all equality cases at the lower endpoint, no claim about ordinary generating-degree gaps in modular characteristic. Algebraic closedness and infinite field align with source; finite field pointwise separation not addressed.

## 6. Prior and audit status

Primary original Kohls–Kraft arXiv1001.5216 and Elmer–Kohls arXiv1308.0991 inspected in previous companion; exact repo source searches zero. Ordinary current searches 26 December 2026 for "separating Noether" "gap" modular group degree bound noncyclic global ratio; "separating Noether" "3/4" "2/3" modular invariant degree gap groups; "separating Noether number" "normal Sylow" "3/4" finite groups modular gap yielded prior nonmodular generating-degree results, known modular dihedral result, and other separating invariant papers but no matching all-group sharp gap found. Search scope not exhaustive; WRS/AI Proof Watch direct specialist access unavailable/unauthorized here. No priority settling, publication or external peer review. Exact new proof of the positive determinant lattice lemma, modular semidirect bound and global propagation is supplied here for independent review.

References:
- M. Kohls and H. Kraft, Degree bounds for separating invariants, Math. Res. Lett. 17 (2010), 1171–1182, DOI10.4310/MRL.2010.v17.n6.a15, arXiv1001.5216, Theorem2, Proposition11, Question1.
- J. Elmer and M. Kohls, Zero-separating invariants for finite groups, J. Algebra (2014), DOI10.1016/j.jalgebra.2014.03.044, arXiv1308.0991.
- M. Kohls and M. Sezer, Invariants of the dihedral group D2p in characteristic two, Math. Proc. Cambridge Philos. Soc. (2012), arXiv1010.2761.
- M. Sezer, Sharpening the generalized Noether bound in the invariant theory of finite groups, J. Algebra 254 (2002), 252–263 (credited by Kohls–Kraft Proposition11); Domokos–Hegedüs predecessor.
- W. Feit and J. G. Thompson, Solvability of groups of odd order, Pacific J. Math. 13 (1963), 775–1029.
- Classical Burnside normal complement theorem and Baer–Suzuki theorem (standard finite group theory).

