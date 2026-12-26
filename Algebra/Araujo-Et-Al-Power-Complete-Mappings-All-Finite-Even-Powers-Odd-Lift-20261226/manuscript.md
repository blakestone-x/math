# Power-complete permutations of finite semigroups: exact even-power classification and odd-power reductions

Internally audited mathematical manuscript, 26 December 2026. No external priority claim.

## 1. Exact source problem and scope

João Araújo, Wolfram Bentz, Peter J. Cameron, Kevin Hendrey and Michael Kinyon, *Complete Mappings of Semigroups*, arXiv:2608.25092v1, https://arxiv.org/html/2608.25092v1 (August 2026), Definition 15.1 and Problem 15.8, printed section 15. In the authors' terminology a bijection f:S→S is k-complete when x↦x(f(x))^k is a bijection. Problem 15.8 asks for classifications in groups, Clifford semigroups, inverse semigroups, regular semigroups, Rees zero-matrix semigroups and natural transformation classes, and where possible infinite counterparts. We use this precise definition with positive integer k. It differs from older uses of “k-complete mapping” for cycle length or multiple slopes over finite fields.

We prove a necessary structural condition at every k≥2, and a full if-and-only-if classification for every finite semigroup at every even k≥2. For odd k≥3 we prove an exact reduction to ordinary complete mappings when every maximal subgroup has a normal odd-order subgroup N with k coprime to the exponent of its quotient. This includes all finite completely regular semigroups with nilpotent maximal subgroups, and more generally those whose maximal subgroups admit normal 2-complements; it also includes arbitrary finite completely regular semigroups with k coprime to the least common multiple of maximal subgroup exponents. We do not claim the unrestricted odd-power question, nor all infinite semigroups.

## 2. Main theorem: all even k and all finite semigroups

Theorem 1. Let S be a nonempty finite semigroup and k≥2 an integer.

(a) If S admits a k-complete mapping, then S is completely regular (every element lies in a subgroup of S).

(b) If k is even, the converse holds. Consequently, for each even k≥2, S admits a k-complete mapping if and only if S is completely regular.

(c) More generally, for completely regular finite S, a power map f(x)=x^l with positive integer l is a k-complete mapping if and only if gcd(l,E)=gcd(1+kl,E)=1, where E is the least common multiple of the exponents of the maximal subgroups of S. Such a power map exists exactly when k is even or E is odd.

Proof.

Write S¹ for S with an identity adjoined when needed. For x∈S, J(x)=S¹xS¹ is its principal two-sided ideal. We write x≤_J y when J(x)⊆J(y); equivalence J(x)=J(y) is Green's J relation. The integer w(x)=|J(x)| is strictly increasing on strict inclusions.

Let f and θ(x)=x f(x)^k both permute S. For every x,
J(θ(x))⊆J(x), J(θ(x))⊆J(f(x)^k)⊆J(f(x)).
Summing the corresponding cardinal inequalities over x and using that θ and f each permute all elements shows equality in every individual inequality. Since each comparison is an inclusion, we obtain
J(θ(x))=J(x)=J(f(x)^k)=J(f(x)).
As f is surjective, J(y^k)=J(y) for every y. The nested chain J(y^k)⊆J(y²)⊆J(y) for k≥2 gives y J y².

For completeness, finite-semigroup stability used next has a short elementary proof. If a J ab, then a=uabv=u a (bv) for some u,v∈S¹. Iterating gives a=u^m a(bv)^m. Choose m≥1 so u^m is idempotent, possible in a finite monoid. Left multiplication by u^m gives u^m a=a, hence a=a(bv)^m lies in ab S¹. Since ab∈a S¹, this proves a R ab (equality of principal right ideals). Dually a J ba implies a L ba. Apply this twice with a=b=y: y R y² and y L y², hence y H y². The R equivalence is preserved by left multiplication and L equivalence by right multiplication, giving y H y^m for every m≥1. Some positive power e=y^m is idempotent by finiteness. The H-class of an idempotent in a semigroup is a group with identity e (Green's standard maximal subgroup theorem). Thus y is a group element. This proves (a), including all nonregular and regular non-completely-regular obstruction classes.

For the converse, assume S completely regular, so it is the disjoint union of its maximal subgroups H_e indexed by the idempotents e. On H_e, x↦x^l is bijective precisely if gcd(l,exp H_e)=1: coprimality gives a positive-power inverse modulo the exponent; if p divides both, a group element of order p and e have the same lth power. If f(x)=x^l, then θ(x)=x^{1+kl}. Both preserve each maximal subgroup, so precisely the two gcd conditions of (c) are necessary and sufficient.

Choose l by Chinese remainders over the distinct prime divisors p of E. We need l not congruent to 0 mod p and 1+kl not congruent to 0 mod p. When p|k, any nonzero l works; when p∤k and p is odd, exclude 0 and -k^{-1}, leaving at least one residue. If p=2 and k even, choose l=1 mod 2. If p=2 and k odd, both residues are excluded, so no power-map solution. Thus for even k the CRT always succeeds, with a positive representative l, and for odd k succeeds iff E is odd. E=1 (a band) is harmless: choose l=1; all powers are the identity map. This proves all assertions.

In particular the statement is finite, not a claim for arbitrary infinite semigroups. For example the additive positive rational numbers have a k-complete identity permutation for every positive k (multiplication by k+1 is bijective), but no subgroup elements.

Corollary 1. For even k≥2, a finite inverse semigroup admits a k-complete mapping exactly if it is a Clifford inverse semigroup (a union of groups); a finite Rees zero-matrix semigroup over nonempty index sets whose regular principal factor has a genuine zero sandwich entry never admits a k-complete mapping. Indeed a nonzero element in the indicated H-class then has square zero and cannot lie in a subgroup. If the matrix has no zero entries, the nonzero semigroup is completely simple and hence completely regular, and the adjoined zero is a trivial subgroup. 

Transformation corollary: I_n is completely regular iff n≤1. T_n is completely regular iff n≤2. For n=2, full maps are the two constants (idempotent) and the two permutations (group S_2), so the proof applies. For n≥3 take a map sending 1→2→3→3 and every other point to 3, so rank drops from 2 at first power to 1 at second. A subgroup member cannot change rank under positive powers, because its inverse gives mutual factorization. In the full linear monoid End(F_q^d), the map sending basis vector e_1 to e_2 and every other basis vector to 0 has rank drop for d≥2; dimensions 0,1 are completely regular (all scalars nonzero invertible, zero idempotent). These classifications follow solely from Theorem 1, not from any stronger source result.

## 3. Odd powers: finite principal-factor reduction and necessary ordinary complete mapping

Fix odd k≥3. Any candidate semigroup is completely regular by Theorem 1. The cardinal argument above shows both f and θ preserve every J-class. Every J-class in a finite completely regular semigroup is a completely simple subsemigroup. One way to see the closure, using the Rees principal-factor theorem credited in source Theorem 4.1, is to write the regular principal factor as a Rees zero-matrix semigroup (or a completely simple minimal class). Each nonzero element lies in a group, so every sandwich entry is nonzero: otherwise a nonzero member of that H-class squares to zero in the principal factor. Thus multiplying two elements of this J-class never leaves it; its product is the completely simple Rees matrix product. A singleton zero class is just the trivial group. It follows that a finite completely regular S admits a k-complete mapping iff each of its completely simple J-classes admits one, since local mappings patch disjointly.

Theorem 2. If k≥3 is odd and finite S admits a k-complete mapping, then S is completely regular and has an ordinary complete mapping.

Proof. Work in one completely simple class M(G,I,Λ,P) with normalized sandwich entries, using source Theorem 5.1. Recall multiplication
(i,g,λ)(j,h,μ)=(i,g p_{λj} h,μ).
The source proves that the component has an ordinary complete mapping unless all three obstructions hold: G has nontrivial cyclic Sylow 2-subgroups, |I| and |Λ| are odd, and every normalized entry of P has odd order. Assume all hold. By Burnside's normal 2-complement theorem (the source Lemma 5.3 checks hypotheses), G has normal odd-order subgroup N and cyclic quotient C=G/N of order 2^a, a≥1. Each normalized P entry maps to 1 in C. Let ε be the unique involution of C; the product of images of the group coordinates of all elements of the Rees semigroup is ε because |N||I||Λ| is odd.

For y=(j,h,μ), the middle coordinate of y^k is h(p_{μj}h)^{k−1}, which maps to h^k in C. The product in C of all middle coordinates of x f(x)^k is therefore ε·ε^k=1 for odd k, because f is a permutation; but θ is a permutation too and forces that product to equal ε≠1. This contradiction excludes all source obstructions, hence the J-class has an ordinary complete mapping. Patch classes. No assumptions about odd primes dividing k were needed in this necessary implication.

If gcd(k,E)=1, ordinary complete mapping implies k-complete, since on each maximal subgroup the kth power map is bijective and its inverse is a positive power. For any ordinary complete mapping b, let f(x) be the unique kth root of b(x) in the maximal subgroup containing b(x). This is bijective and x f(x)^k=x b(x). Thus in this full coprime-exponent regime the necessary conditions in Theorem 2 are sufficient.

## 4. Odd-normal extension in completely simple semigroups

The following lifting lemma extends the converse to important cases where k shares odd prime factors with |G|.

Lemma 3. Let G be finite, N normal in G and an elementary abelian p-group for an odd prime p, S=M(G,I,Λ,P) a finite completely simple Rees matrix semigroup, and ̄S=M(G/N,I,Λ,̄P). If ̄S admits a k-complete mapping for a positive integer k, then S admits one. No coprimality between p and k is needed.

Proof. Identify N with a finite-dimensional vector space V over F_p, written additively inside multiplicative group expressions. For t∈G write A_t:V→V for conjugation n↦t n t^{-1}, an invertible F_p-linear operator. Fix one lift a∈G of each quotient group coordinate. Suppose a quotient row ̄x=(i,aN,λ) is mapped by the prescribed quotient permutation to ̄y=(j,bN,μ). Pick the lift b. The rows over ̄x are x=(i,n a,λ) for n∈V. Define their image to be y=(j,(Tn)b,μ), with T an invertible linear map chosen for this quotient row. This defines a bijection between its row fiber and image fiber; since the quotient map is bijective, the global f is bijective.

For a semigroup element y=(j,h,μ), write d=p_{μj}. The formula y^k=(j,d^{-1}(dh)^k,μ) holds by direct induction (also k=1). With c=d b and h=(Tn)b we have d h=(A_d Tn)c. For any v∈V,
(v c)^k = (v+A_c v+...+A_c^{k−1}v)c^k,
because N is abelian and normal. Thus y^k has group coordinate d^{-1}(M T n)c^k, where M=(∑_{h=0}^{k−1} A_c^h)A_d.

The middle coordinate of x y^k becomes
(n a) p_{λj} d^{-1} (M T n)c^k
= [n + A_{a p_{λj} d^{-1}} M T n] (a p_{λj} d^{-1} c^k).
Put B=A_{a p_{λj} d^{-1}}M. We need T invertible such that I+B T is invertible, which is always possible over an odd field. Indeed choose a subspace U complementary to ker B. Map im B isomorphically onto U by the inverse of B|_U, and map a chosen complement of im B isomorphically onto ker B; these two maps together define invertible T. Then B T is precisely the projection onto im B along the chosen complement. Therefore I+B T acts as multiplication by 2 on im B and identity on its complement, both invertible because p is odd. This remains valid for B=0, full rank B, or zero-dimensional N.

Consequently θ=x f(x)^k gives a bijection from each row fiber onto its prescribed output quotient fiber (constant right group factor displayed above). The distinct quotient output fibers cover ̄S by its k-complete property. Thus θ is a bijection, proving the lemma.

Corollary 2. The same lifting holds for any normal odd-order subgroup N of G. By the Feit–Thompson odd-order theorem N is solvable. Take a G-normal series 1=N_0<...<N_s=N refining a chief series inside N. Each factor is an elementary abelian group of odd prime power order: explicitly a minimal nontrivial normal subgroup in the solvable normal section must be abelian by its derived subgroup's characteristic property, then have prime-power order and exponent that prime by characteristic Sylow and pth-power subgroups. Apply Lemma 3 successively from G/N down the series. Each quotient has the same index sets and projected nonzero P. This standard odd-order solvability input is cited; no new proof of it.

Theorem 3 (exact class at odd k). Let S be finite and completely regular. Assume each maximal subgroup G has a normal odd-order subgroup N for which gcd(k,exp(G/N))=1. For odd k≥3, S has a k-complete mapping iff S has an ordinary complete mapping.

Proof. Necessity is Theorem 2. For sufficiency treat each completely simple J-class separately. An ordinary complete mapping of S necessarily preserves J-classes by the same cardinal comparison at k=1, so each class has one. By the source Theorem 5.1, an ordinary complete mapping in M(G,I,Λ,P) exists iff at least one of: G has odd order; its Sylow 2-subgroups are noncyclic; |I||Λ| is even; a normalized entry of P has even order. All four conditions are invariant under quotient by normal odd-order N: odd-order kernels preserve Sylow 2-subgroup isomorphism and whether an element has even order; normalization commutes with quotient. Therefore M(G/N,I,Λ,̄P) has an ordinary complete mapping. Because gcd(k,exp(G/N))=1, kth power is a bijection of this completely regular quotient semigroup, so its ordinary complete mapping can be converted to a k-complete mapping by the inverse-power construction of Section 3. Corollary 2 lifts through N. Patch all classes.

In particular the hypothesis holds whenever each maximal subgroup admits a normal 2-complement, including all finite nilpotent groups and all finite abelian groups; it also holds when the maximal subgroup has odd order (take N=G), when k is coprime to its exponent (take N=1), and for arbitrary finite group G whose maximal normal odd-order subgroup has quotient exponent coprime to k. These cover all finite completely regular semigroups with such maximal subgroups, not just direct products.

For the special group case of a finite nilpotent group, the classification can be seen directly: the product of Sylow p-groups is direct; for p|k the identity is k-complete on that p-group because gcd(1+k,p)=1; for p∤k kth power is bijective and the ordinary Hall–Paige theorem classifies existence. Thus odd k iff the Sylow 2-subgroup is trivial or noncyclic, while even k always works. The preceding theorem is broader and includes nontrivial semidirect extensions through normal odd-order subgroups.

The same exact classification holds for all finite Clifford semigroups satisfying the maximal-subgroup condition: every J-class is a group, so at odd k each such group's Sylow 2-subgroup must be trivial or noncyclic. For any finite inverse semigroup not Clifford, no k≥2 works at all. For a finite completely simple Rees matrix semigroup under the stated condition, read the explicit four source alternatives directly. A finite regular Rees zero-matrix semigroup with any zero sandwich entry fails for every k≥2, before considering group obstructions.

## 5. Literature, originality and limitations

Primary source exact Definition 15.1, Problem 15.8 and structural Theorems 4.1/5.1, Lemma 5.3, arXiv:2608.25092v1. The source's ordinary complete-map regularity theorem and strong/involutive complete-map complete-regularity theorems (11.2, 13.1) are different statements. The source notes trivial power-map identities, but does not give the even-k exact if-and-only-if for arbitrary finite semigroups in Problem 15.8. Our proof uses the finite Green stability argument, CRT power maps, Hall–Paige and Burnside, and Feit–Thompson; all these ingredients are classical and credited, with the application to the source definition and odd-normal lifting as the candidate new contributions. Standard Green's maximal subgroup theorem and Rees principal-factor theorem are ordinary finite semigroup theory, not proposed new results. Relevant background includes Howie, *Fundamentals of Semigroup Theory*, Oxford (1995), Green relations and completely simple semigroups.

Prior screening December 26, 2026: exact GitHub source ID 2608.25092 returned no result; source title query returned unrelated README/HIGHLIGHTS excerpts. Conventional searches combining k-complete mapping, semigroups, finite groups, power maps and Araújo yielded older uses of k-complete mapping for prescribed cycle structures and different slope-complete finite-field polynomials, not this exact power-map statement. The companion Brauer classification Problem 15.11 has already been treated independently by TrueTuring (https://www.trureturing.org/research/araujo-brauer-complete-mapping/); not claimed here. Likewise previous literature on standard Hall–Paige and group/semigroup complete mappings is fully credited. This limited prior screen is not comprehensive; WRS/AI Proof Watch specialist access was unavailable and no claim of first discovery or independent peer review is made.

Unrestricted odd k with nontrivial shared prime factors and arbitrary non-solvable maximal subgroups without the normal odd subgroup hypothesis remains unresolved by this manuscript. Infinite semigroups are not classified, although positive rationals illustrate why the finite structural proof cannot be extended verbatim. The all-even-k theorem is complete, not a finite set of examples or evidence. The odd theorem is exact only under the explicit hypotheses. No physical, cryptographic-performance or hardware claims.

References: primary source https://arxiv.org/abs/2608.25092 ; Hall and Paige (1955), *Complete mappings of finite groups*, Pacific Journal of Mathematics 5(4), 541–549, https://msp.org/pjm/1955/5-4/pjm-v5-n4-p07-s.pdf ; modern Hall–Paige theorem credited to Wilcox, Evans and Bray in source Theorem 1.1; Burnside normal 2-complement in source Lemma 5.3; Feit and Thompson (1963), *Solvability of groups of odd order*, Pacific Journal of Mathematics 13(3), 775–1029; Howie 1995 cited above.
