# Two open problems on nilpotent multilinear algebras: exact variety dimension and sharp generalized Fibonacci length

**Research preprint.** The mathematical arguments have undergone independent internal AI-assisted audits; this is not a peer-reviewed or formally verified paper. Research priority is provisional. We give proposed resolutions of the general geometric-dimension question and the sharp length conjecture from Kaygorodov–Khrypchenko–Lopes, with an extension to any number of disjoint symmetric and alternating slot blocks. The construction does not impose associativity, Jacobi, Filippov, or any further identity.

## 1. Exact source, terminology and prior work

Ivan Kaygorodov, Mykola Khrypchenko and Samuel A. Lopes, *The geometric classification of nilpotent algebras*, J. Algebra (2023), DOI 10.1016/j.jalgebra.2023.04.028, preprint arXiv:2102.10392v1 (2021), §5.3, Definition 40 and following paragraphs, pose:
- the geometric dimension of the variety of k-dimensional nilpotent (A,C)-commutative n-ary algebras for disjoint sets A,C⊆{1,…,n};
- the sharp upper bound on the length of arbitrary (A,C)-commutative n-ary algebras, given by the generalized Fibonacci recursion in Definition 41 (the recurrence coefficients are the exponents of the specified prime factorization).
The published journal article explicitly includes both the fully symmetric/alternating special-case dimension question and the general partially (anti)commutative question, and the length conjecture. We work in their complex-vector-space setting. The length definition follows source Definition 37, extending products with arbitrary bracketing to full n-ary trees. Arity n≥2; dimension k≥1. The construction in source Remark 42 is credited for the extremal chain, and their binary Theorems A–C and Corollaries 36,39 are prior special cases. The standard algebraic-geometric tools of flags, vector bundles, proper projections and rank-open loci are not new.

A literature search on 26 December 2026 using the source title, authors, exact conjecture phrases, nilpotent n-ary variety dimension and Fibonacci length queries found the 2023 paper and the 2024 geometric-classification survey arXiv:2410.10825, but no equivalent answer to the general questions. The survey covers smaller families such as Filippov algebras with further identities, not the unrestricted partially symmetric/alternating space studied here. Search is not exhaustive; priority remains unconfirmed.

## 2. The general setting and results

Let V be k-dimensional over C. An n-ary algebra law is an n-linear map µ: V^n→V. Fix mutually disjoint subsets of the n ordered input slots:
- alternating blocks A₁,…,A_r of sizes a₁,…,a_r≥2;
- symmetric blocks C₁,…,C_s of sizes c₁,…,c_s≥2;
- u=n−Σ a_i−Σ c_i remaining unconstrained slots.

Within each A_i the law changes by the sign of a permutation; within each C_i it is invariant under permutations. There are no further identities. Blocks of size 0 or 1 may simply be dropped; a singleton is an unconstrained slot. The source (A,C)-commutative law has at most one alternating and one symmetric block. Put
 a=max(1,a₁,…,a_r).
For j≥1 define
 f(j)=j^u ∏_{i=1}^r binom(j,a_i) ∏_{i=1}^s binom(j+c_i−1,c_i),                   (1)
with usual binomial conventions, empty product 1. Thus f(j) is the dimension of the space of scalar multilinear forms on C^j with these slot symmetries. For the source single A,C, sizes a₀=|A|,c₀=|C| (including zero), the formula can be written without dropping blocks as
 f(j)=binom(j,a₀) binom(j+c₀−1,c₀) j^{n−a₀−c₀}, a=max(1,a₀).                   (2)

Define nilpotent to mean that every fully bracketed n-ary product of sufficiently many leaves is zero, with arbitrary elements of V at the leaves. The leaf count of a full n-ary tree is 1 mod(n−1); we therefore state the sharp vanishing cutoff as one beyond the last possible nonzero leaf count, rather than counting intrinsically absent arities as nilpotency.

**Theorem 1 (geometric question).** The variety N of nilpotent laws of the above slot-symmetry type is closed, irreducible and rational. For k≤a, it consists only of the zero law, dimension zero. For k>a,
 dim N = k(k−1)/2 − a(a−1)/2 + Σ_{j=a}^{k−1} f(j).                              (3)
More precisely, a natural vector bundle over partial flags with one block of size a and all remaining blocks of size 1 admits a proper birational map onto N. There is a nonempty Zariski-open smooth locus on which the flag is canonically and regularly recovered from the successive nested-product subspaces.

To state the length result, put b=n−Σ a_i (the number of nonalternating slots, including symmetric ones), and define positive integers γ₁,…,γ_a by
 γ₁=b+r,
 γ_ℓ=#{i:a_i≥ℓ}, 2≤ℓ≤a.
These satisfy Σ_ℓ γ_ℓ=n and if a>1 then every γ_ℓ>0; if a=1 then r=0 and γ₁=n. Define
 F_j=1 for 1≤j≤a,
 F_j=Σ_{ℓ=1}^a γ_ℓ F_{j−ℓ} for j>a.                                             (4)

For a finite generating set S, let L_d(S) be the span of values of all n-ary bracketed words of at most d generator letters. A generating set means the union of these spaces is V. Its length l(S) is the first integer d≥1 with L_d(S)=V; the length l(µ) is the supremum over finite generating sets.

**Theorem 2 (length and nilpotency questions).**
(i) Every such k-dimensional algebra law, nilpotent or not, satisfies l(µ)≤F_k. The bound is attained by a nilpotent law, for every k≥1 and every block pattern.
(ii) In every nilpotent law, every word of more than F_k arbitrary leaves is zero. Some nilpotent law has a nonzero word with exactly F_k leaves, hence the sharp least all-length vanishing cutoff is F_k+1.
(iii) For k>a, if a generating set has l(S)=F_k, then its span has dimension a, and its adapted word filtration has successive basis weights exactly F₁,…,F_k. This gives a necessary extremal-characteristic condition, not a classification of all extremal laws.

For the source single alternating block with effective size a, (4) becomes
 F_j=(n−a+1)F_{j−1}+F_{j−2}+⋯+F_{j−a} for j>a,
 with first a terms 1. If a=1 this is F_j=n F_{j−1}. This is exactly Definition 41's N-generated Fibonacci sequence with N=2^{n−a+1}·3·5···p_a; when a=1 the product over primes after 2 is empty. The source omits |A|=1 in its words specifying a, but a singleton alternating condition is vacuous, so a=1 covers that case. The length result addresses the literal conjecture, not merely the nilpotent subclass.

## 3. A flag criterion for arbitrary arity

For any law µ write I₀=V and
 I_{t+1}=Σ_{h=1}^n µ(V,…,V,I_t,V,…,V),                                             (5)
where I_t is in the h-th slot. These are ordinary linear subspaces. By induction I_{t+1}⊆I_t, since this holds at t=0, and each inclusion persists after applying all the linear-slot images. Each I_t is spanned by evaluations of a nested chain of t products along one chosen branch, allowing arbitrary V elements in the other slots. In particular every generating word for this subspace has 1+t(n−1) leaves.

If µ is nilpotent, then I_t=0 for all sufficiently large t. Conversely, if I_t=0, every tree of height at least t (height is maximal number of internal vertices on a root-to-leaf path) evaluates into I_t: start from that leaf and move up the chosen path, allowing the other subtrees' outputs as arbitrary V inputs. A full n-ary tree of height at most t−1 has at most n^{t−1} leaves. Thus I_t=0 implies nilpotency in the stated sense. If I_t=I_{t+1}≠0, the recurrence stabilizes at that nonzero subspace, so in a nilpotent law the flag I₀⊋I₁⊋⋯⊋0 is strictly decreasing until zero.

Any such descending sequence can be refined to a full decreasing flag by inserting complete flags in each quotient I_t/I_{t+1}. For this full flag F_j of codimension j, j=0,…,k, we have
 µ(V,…,F_j,…,V)⊆F_{j+1} for 0≤j<k and every input slot: if F_j is in the segment from I_t down towards I_{t+1}, with F_j⊆I_t and F_{j+1}⊇I_{t+1}, then (5) gives the inclusion. Choosing an adapted basis e_1,…,e_k with F_j=span(e_{j+1},…,e_k) shows the equivalent triangular condition:
 µ(e_{i₁},…,e_{i_n})∈span{e_m: m>max(i₁,…,i_n)}.                                (6)
Conversely (6) forces I_j⊆F_j for every j by (5), hence I_k=0 and nilpotency. This proves the full n-ary version of the source's binary triangularization criterion (Lemma 3), without additional algebra identities.

If there is an alternating block of size a≥2, any nonzero evaluation on basis elements must have mutually distinct indices in that block. Its maximal input index is therefore at least a. If a=1, any basis tuple already has maximal index at least 1. Hence in (6) every output lies in F_a. The full flag's first a−1 subspaces are irrelevant. If k≤a, then either the entire multilinear law vanishes by alternation (k<a) or every basis tuple is zero by (6) (k=a); the case k=a=1 follows similarly. Suppose henceforth k>a.

A nilpotent law therefore admits a partial flag
 V⊃F_a⊃F_{a+1}⊃⋯⊃F_{k−1}⊃F_k=0,  dim F_j=k−j,
 such that
 µ(V^n)⊆F_a,
 µ(V,…,F_j,…,V)⊆F_{j+1} for j=a,…,k−1, all slots.                               (7)
Conversely if (7) holds, I₁⊆F_a, then I_t⊆F_{a+t−1} until zero, so the law is nilpotent. Equivalently, refine the first missing segment arbitrarily; (7) implies (6) in every compatible full basis. This equivalence is intrinsic and avoids counting flags in the top a-dimensional quotient where the law cannot distinguish them.

## 4. The incidence bundle and its dimension

Let W be the vector space of all laws with the fixed slot permutation identities. Let X be the projective variety of flags of type (7), with one quotient of dimension a and k−a quotients of dimension 1. It is smooth, irreducible, and
 dim X = a(k−a)+(k−a)(k−a−1)/2
       = k(k−1)/2−a(a−1)/2.                                                       (8)
For example first choose a codimension-a subspace F_a (Grassmannian dimension a(k−a)), then a full flag inside F_a (dimension (k−a)(k−a−1)/2).

Form E={(F,µ)∈X×W: µ satisfies (7)}. These conditions are linear homogeneous in µ and are closed algebraic incidence conditions: each relevant multilinear map to a quotient bundle has zero restriction to the specified tautological subbundles. In an adapted basis the fiber E_F has, independently for each output coefficient e_{j+1} (j=a,…,k−1), an arbitrary scalar n-linear form on the first j input coordinates with the required symmetries. Indeed (6) says no input index greater than j may contribute to this output; multilinearity and slot permutations preserve that restriction. There are no conditions coupling different output coefficients. Exterior and symmetric powers give the dimension (1); explicitly choose increasing distinct basis indices within each alternating block, nondecreasing basis indices within each symmetric block, and arbitrary ordered indices elsewhere. Thus the fiber dimension is constant:
 rank E=Σ_{j=a}^{k−1} f(j).                                                        (9)
The incidence space is a vector bundle, since these linear restrictions in locally trivial flag-adapted coordinates are the same fixed linear equations. Alternatively, the homogeneous action of GL(V) transports a fixed fiber, and ordinary flag coordinate charts provide algebraic adapted bases. Therefore E is smooth and irreducible of dimension (8)+(9).

The projection π:E→W is proper: E is closed in X×W and X is projective. By §3 its image equals N. Thus N is closed, irreducible, and dim N≤dim E. The following explicit law and intrinsic rank argument prove equality and a stronger birational assertion.

## 5. Canonical flag recovery and exact dimension

In a fixed basis e_1,…,e_k define a chain law µ_* as in source Remark 42 for the single alternating block, now with multiple blocks allowed. For every j=a,…,k−1 choose the following n-tuple of basis vectors:
- in an alternating block of size a_i, put e_{j−a_i+1},…,e_j in the increasing order of its slot labels;
- in every nonalternating slot put e_j.

Declare its image e_{j+1}; impose the prescribed sign on permutations within any alternating block and invariance within symmetric blocks. Declare all other basis tuples to be zero. This is consistent: every alternating block has distinct entries, the symmetric blocks are constant, and the prescribed nonzero tuples for different j have different maximal index. Also (6) holds, so the law is nilpotent.

For this chain law I₁=span(e_{a+1},…,e_k)=F_a. More generally, if I_t=F_{a+t−1} with a+t−1<k, (7) gives I_{t+1}⊆F_{a+t}. The reverse follows because for each j=a+t,…,k−1 the prescribed input tuple for e_{j+1} has at least one input e_j, which belongs to F_{a+t−1}. Hence that e_{j+1} lies in I_{t+1}. Induction yields
 dim I_t=k−a−t+1 for 1≤t≤k−a, and I_{k−a+1}=0.                                 (10)
For every nilpotent law the corresponding dimensions are at most these numbers, by any compatible partial flag (7).

For each fixed t, I_t is the column space of a finite matrix whose entries are polynomials in the structure constants of µ. Indeed repeatedly insert one nested output into one slot and choose basis vectors for all other arguments; the resulting columns span (5) by multilinearity. Therefore the locus in N where equality holds for all the dimensions in (10) is Zariski-open: the relevant maximal-rank minors must not all vanish. It is nonempty since it contains µ_*. Call it U; by irreducibility it is dense.

For µ∈U, any compatible flag necessarily has I_t⊆F_{a+t−1} and equality of the dimensions, hence I_t=F_{a+t−1} for every t in (10). These equations identify the entire partial flag uniquely, without requiring identification of arbitrary refinements in its top a-dimensional quotient.

Furthermore at fixed rank, the map from a matrix to its column span is a regular map into the relevant Grassmannian: cover the rank locus by nonzero minors, use those independent columns, and represent the span by their Plücker coordinates or divide by the pivot minor in that affine chart. Thus µ↦(I₁,…,I_{k−a}) is regular on U. It gives a regular inverse to π over U. Hence π restricts to an isomorphism π^{-1}(U)≅U, is birational, and dim N=dim E, proving formula (3). Since E is smooth, U is smooth. Finally the flag variety has a dense affine big cell parameterizing flags by elementary matrices, providing an explicit algebraic adapted basis on this cell. The vector bundle is trivial there by the fiber-coordinate description in §4. Thus E has a dense affine open subset and is rational; so is N by birationality. This proves Theorem 1 including the additional structural assertions. It does not imply every point of N is smooth or the underlying scheme of arbitrary defining equations is reduced.

Checks against the binary source: n=2, no symmetry, a=1, f(j)=j², formula (3) gives k(k−1)(k+1)/3 (source Theorem A); full commutativity gives f(j)=j(j+1)/2, a=1 and k(k−1)(k+4)/6 (Theorem B); full alternation gives a=2, f(j)=j(j−1)/2 and (k−2)(k²+2k+3)/6 (Theorem C, k≥2). These agree exactly with the published special cases, including k=2 alternating dimension zero.

## 6. Adapted word basis and sharp length upper bound

The proof works for an arbitrary algebra law with the prescribed slot permutations, without nilpotency. Let S be a finite generating set and set L_0(S)=0. Because the L_d form a nested sequence of finite-dimensional subspaces exhausting V, choose an ordered basis b_1,…,b_k from actual word values, adapted to the filtration: first choose a basis of L_1 from generators, then at each length d extend a basis of L_{d−1} to L_d by words of length exactly d; ignore lengths without growth. Let w_i be the number of generator leaves in the chosen word for b_i. Then
 1≤w_1≤⋯≤w_k,  L_d=span{b_i:w_i≤d}, and l(S)=w_k.                               (11)
In particular if w_i=d, the selected word evaluating to b_i does not lie in L_{d−1}.

Let m=dim span S≥1. If m<a, there is an alternating block of size a, and every product of n elements from span S vanishes because the alternating arguments lie in a vector space of smaller dimension than their number. Therefore no longer word can leave span S; induction on trees shows S generates only its span. Since S is generating, then k=m<a and l(S)=1. Otherwise m≥a, so the initial a weights are all 1. For k≤a this already settles the result (including k=a where any generating set must span if m<a).

Now let i>a with w_i=d>1. The chosen generating word for b_i is a root operation whose n child subwords have positive lengths d_1,…,d_n summing to d, each strictly smaller than d since n≥2. Their values lie in L_{d_h}(S), each a linear combination of basis elements b_{j_h} with w_{j_h}≤d_h<d. In particular j_h<i independent of ties. Expand the root by multilinearity. Terms in any alternating block with repeated basis index vanish. Every nonzero term is a product of earlier basis words and belongs to L_{Σ_h w_{j_h}}(S). If all nonzero contributions had weight sum ≤d−1, their linear combination b_i would belong to L_{d−1}, a contradiction. Thus some nonzero term uses a tuple of earlier indices, distinct within each alternating block, whose weight sum is exactly d, since weights are individually≤d_h.

Among b_{1},…,b_{i−1}, the largest possible sum in an alternating block of size a_q is
 w_{i−1}+w_{i−2}+⋯+w_{i−a_q},
 because its indices must be distinct and weights are ordered increasingly. Each nonalternating slot contributes at most w_{i−1}; indices may repeat across distinct blocks. Summing the block bounds yields
 w_i≤Σ_{ℓ=1}^a γ_ℓ w_{i−ℓ}.                                                       (12)
If w_i=1 this inequality is automatic because all weights positive and Σγ=n≥2. Applying (12) by induction from the first a weights yields w_i≤F_i for every i. It remains true for k<a by the separate trivial case. Equation (11) now proves l(S)≤F_k for arbitrary finite generating S and hence l(µ)≤F_k. This directly answers the original conjecture; the binary nilpotent reduction from the source is not needed.

The F_j are nondecreasing and strictly increasing after the initial a terms: F_{a+1}=n>1, and at each next step γ₁≥1, with either γ₁=n>1 or additional positive coefficients. If k>a and w_k=F_k, (12) and all positive γ_ℓ force w_{k−ℓ}=F_{k−ℓ} for ℓ=1,…,a. Repeating for each predecessor index >a gives equality throughout the weight list. In particular w_{a+1}=F_{a+1}=n>1 while w_1,…,w_a=1, proving m=a and the extremal-characteristic consequence.

## 7. Extremal chain, exact sharpness and nilpotent leaf cutoff

For k>a, take µ_* from §5 and S={e_1,…,e_a}. Every e_{j+1} with j≥a is generated by the prescribed tuple of earlier vectors, so S generates. A word on S evaluates to zero or ±one basis element, since these are the only possible nonzero products of basis vectors. An output e_i with i≤a must be a leaf (no multiplication has such an output). For j≥a, any word giving ±e_{j+1} must at its root have precisely the prescribed j tuple, up to the allowed block permutations and the signs of its child values. Distinct j cannot give the same output index. Thus the minimum number of generator leaves needed for e_{j+1} is exactly the sum of the minima for its prescribed child basis elements. By induction and (4), that number is F_{j+1}; the same induction explicitly constructs a word of exactly that length. Since all words produce individual basis vectors up to sign or zero, shorter words cannot span e_k by linear combinations of other basis vectors. Consequently L_{F_k−1}(S)≠V and l(S)=F_k. For k≤a the zero multiplication with a basis as generating set has length 1=F_k, giving sharpness in every dimension.

For a general nilpotent law choose the triangular basis (6). We prove a stronger elementary fact: if a fully bracketed product whose leaves are arbitrary basis elements has a nonzero e_j coefficient after evaluation, then its leaf count is at most F_j. For a leaf this holds because F_j≥1. For an internal vertex, expand the n child values into basis tuples. If the output e_j coefficient is nonzero, at least one basis tuple with nonzero coefficients in each child contributes nontrivially to e_j. By (6) each of its indices is strictly less than j, and within each alternating block they are distinct. The induction hypothesis applied to each child gives its own leaf count at most F_{i_h}. The sum is at most the same maximal block weight bound as (12), now with the nondecreasing list F_1,…,F_{j−1}. If j≤a, no internal product can contribute by the observation preceding (7). Otherwise the sum is ≤Σ_{ℓ=1}^aγ_ℓF_{j−ℓ}=F_j. This completes induction over tree structure. Multilinearity expands arbitrary leaves in V into basis leaves, so all words of more than F_k leaves vanish identically. The chain µ_* has a nonzero word of F_k leaves as just proved (for k≤a any nonzero vector itself is a one-leaf word), giving exact cutoff F_k+1.

For binary algebras this is precisely the usual nilpotency index convention and agrees with the source's Fibonacci+1 Corollary 36. For n>2, the allowed nonzero word length congruence is handled explicitly: first a terms equal 1, and recurrence (4) has integer coefficients summing to n, so each F_j≡1 mod(n−1). Our cutoff is a maximum over all actual bracketed words; it is not confused with the first integer length for which no full n-ary tree exists. This proves Theorem 2 in full.

## 8. Scope and implications

The dimension formula and birational incidence model answer the published source's general dimension questions simultaneously, for all arities and dimensions, while the exact recurrence proves the source length conjecture even for nonnilpotent algebras. The new multi-block extension shows each independent alternating block contributes its own rank-weight coefficients to the recurrence and exterior factor to the dimension; symmetric blocks alter geometric dimension but not the sharp length upper bound. None of these conclusions applies without further proof to subvarieties defined by the Jacobi, Filippov, associative, Jordan, or other identities. The two original kinds of open result, geometry and length, are logically distinct; the special arities and multiple block extension follow from a common mechanism. The extremal-characteristic condition in Theorem 2(iii) is not a classification of all extremal laws.

References:
- I. Kaygorodov, M. Khrypchenko, S. A. Lopes, *The geometric classification of nilpotent algebras*, J. Algebra (2023), https://doi.org/10.1016/j.jalgebra.2023.04.028; preprint https://arxiv.org/pdf/2102.10392 (Lemma 3; Theorems A–C; §5.1–5.3; Definitions 37,40,41; Corollaries 36,39; Remark 42).
- A. Guterman, D. Kudryavtsev, *Upper bounds for the length of non-associative algebras*, J. Algebra 544 (2020), 483–497 (source reference for length definitions).
- I. Kaygorodov, M. Khrypchenko, P. Páez-Guillán, *The geometric classification of non-associative algebras: a survey*, https://arxiv.org/pdf/2410.10825 (survey context; not used as mathematical input).
