# Singly exponential exact algorithms for products of determinantal point processes by exterior-algebra elimination

Candidate research manuscript v2 (attribution correction only), Blake Stone, December 25, 2026. Independent cold mathematical and priority audits required before publication. V1 mathematics is unchanged.

## 1. Source and result

For rational n-by-n matrices A^(1),...,A^(m), and rational vertex weights h_1,...,h_n, define the exact weighted principal-minor-product polynomial

Z(z)=sum_{S⊆[n]} z^{|S|} (product_{i∈S} h_i) product_{l=1}^m det(A^(l)_{S,S}).   (1)

The empty determinants and products are one. The normalizing constant Z_m of a product of determinantal point processes (Π-DPP) is Z(1) with h_i=1; the fixed-cardinality normalizer Z_{m,k} is [z^k]Z(z). In particular A repeated p times for fixed integer p≥1 yields the exponentiated-DPP normalizer Z_p. We work algebraically for arbitrary rational matrices, including nonsymmetric and signed matrices; probabilistic interpretation is only when the appropriate nonnegativity conditions hold.

Ohsaka and Matsuoka, *Computational complexity of normalizing constants for the product of determinantal point processes*, Theoretical Computer Science 997 (2024), 114513, arXiv:2111.14148, Theorem 6.4 gives exact FPT time r^{O(mr)}n^{O(1)} for rank at most r (PSD case), and Theorem 6.11 gives w^{O(mw)}n^{O(1)} for the treewidth of the union support graph. Corollary 7.3 carries these bounds to fixed-size versions. Their §9 Q2 explicitly asks whether more practical FPT algorithms of small exponential factor can avoid enumerating bijections. We establish both bounds with singly exponential parameter dependence and no bijection states.

**Theorem.** Let L denote the binary input length of the rational matrices and weights, including any explicitly supplied decomposition, with m≥1.

(a) Let r_l=rank A^(l), R=sum_l r_l, and r=max_l r_l. Then all coefficients of (1) can be computed exactly in

O(poly(L) 2^{2R}) ⊆ 2^{O(mr)} poly(L)

bit operations, using exterior-algebra arithmetic on 2R generators. Given exact rank factorizations, the main arithmetic work is O(n(1+sum_l r_l)2^{2R}), up to a polynomial factor to compute monomial ordering signs. No PSD assumption is needed.

(b) Let G be the undirected union support graph on [n], with {i,j} for i≠j an edge whenever any A^(l)_{ij} or A^(l)_{ji} is nonzero. With a width-w tree decomposition given, all coefficients of (1) can be computed exactly in

O(poly(L) 3^{2m(w+1)}) = 2^{O(m(w+1))} poly(L)

bit operations. At most 2^{2m(w+1)} coefficients per bag table are stored. In the absence of a supplied tree decomposition, a classical singly exponential-time constant-factor treewidth approximation gives the same asymptotic 2^{O(m(w+1))} poly(L) bound.

Both are exact evaluation algorithms and include weighted and all fixed-cardinality variants. For m fixed they improve the parameter dependence from r^{O(r)} or w^{O(w)} to singly exponential. We do not assert a literal optimal base 2 in r or w, practical runtime at large parameter values without benchmarking, an improved complexity for arbitrary simultaneously different sparsity patterns whose union treewidth is large, or an algorithm for fractional determinant powers. This is an explicit constructive answer to the source's Q2 request for smaller exponential dependence; no claim of novelty for the classical exterior algebra, determinant signs, Cauchy–Binet or tree-decomposition contraction itself.

## 2. Elementary exterior-algebra computation

Let ξ_1,...,ξ_d be formal generators of the exterior algebra over Q. They satisfy ξ_i ξ_j=−ξ_j ξ_i and ξ_i²=0. For each subset U⊆[d], let e_U be their product in increasing order, with e_∅=1. Every element has exactly one coefficient expansion sum_U f_U e_U. Its representation is an array of 2^d rational coefficients.

For U∩V=∅ the product is

e_U e_V = (−1)^{inv(U,V)} e_{U∪V}, 
inv(U,V)=#{(u,v):u∈U,v∈V,u>v},    (2)

and for U∩V≠∅ it is zero. Hence arbitrary multiplication needs at most 3^d scalar multiply-add operations, by considering each generator in one of three states (left, right, neither). Computing the parity of inv(U,V) costs polynomial in d by bitmask comparisons or pair counting. Multiplication by a linear form having s terms takes O(s 2^d) such operations and polynomial sign overhead. Even-degree homogeneous elements commute with every element; sums of such homogeneous components commute as well. Only even-degree factors need to be reordered in the algorithms.

A basic determinant identity fixes our sign convention. Introduce pairs (ξ_i,η_i), ordered by increasing i with ξ_i immediately before η_i, all anticommuting. For any matrix B of size k indexed by an ordered index set U, the coefficient of product_{i∈U}(ξ_i η_i) in

product_{i,j∈U} (1+B_{ij}ξ_i η_j)    (3)

is det B. Every term yielding the complete paired monomial chooses each ξ_i and each η_j exactly once, hence represents a permutation σ. The chosen even factors can be ordered by i. The product ∏_{i∈U} ξ_i η_{σ(i)} moves the η variables behind all ξ variables with sign (−1)^{k(k−1)/2}; sorting the η variables multiplies by sgn σ, and comparing with the similarly reordered paired monomial cancels the first sign. Thus its coefficient is exactly sgn σ times the corresponding matrix-entry product, proving (3). This reasoning allows diagonal entries and nonsymmetric B.

## 3. Rank algorithm

Take exact rational rank factorizations A^(l)=X^(l)(Y^(l))^T with X^(l),Y^(l) of size n-by-r_l. For completeness choose column basis C_l and rows R_l for which A^(l)[R_l,C_l] is nonsingular; set X=A[:,C_l] and Y^T=A[R_l,C_l]^{-1}A[R_l,:]. Every column of A belongs to the chosen basis, and its coefficients are recovered on the independent rows, so this is exact. Standard rational Gaussian elimination and determinant bounds give polynomial-time factorization with polynomial-bit entries. The zero-rank case immediately forces (1)=1 since every nonempty principal minor vanishes; otherwise all r_l≥1.

Use 2R exterior generators, grouped by layer l and then by latent index α∈[r_l] in adjacent pairs ξ_{lα},η_{lα}. All variables across all layers anticommute. For each input item i define degree-one linear forms inside layer l,

U_{il}=sum_{α=1}^{r_l} X^(l)_{iα} ξ_{lα},
V_{il}=sum_{α=1}^{r_l} Y^(l)_{iα} η_{lα}.

Let E_i=∏_{l=1}^m U_{il}V_{il}, an even element of total degree 2m, and compute

P=∏_{i=1}^n (1+h_i E_i).    (4)

Every subset S contributes (∏_{i∈S}h_i)∏_{i∈S}E_i, with the factors ordered by increasing input label (their even degree also permits reordering). Because the individual U_{il}V_{il} are even, we can regroup this selected product by layer with no signs crossing layers. In a single layer, if |S|=k and T⊆[r_l] has size k, the coefficient of the matched latent monomial ∏_{α∈T}ξ_{lα}η_{lα}, ordered by α, in ∏_{i∈S} U_{il}V_{il} is

det X^(l)_{S,T} det Y^(l)_{S,T}.    (5)

Indeed, reorder all ξ-linear forms before all η-linear forms, giving sign (−1)^{k(k−1)/2}. Expanding each wedge separately gives the two determinants in sorted latent order. The comparison of the all-ξ-then-all-η monomial with the paired target contributes the same sign, canceling the first one. This proves (5), without requiring the forms U and V to be identical or nonnegative.

The coefficient sum over all monomials in which the ξ-index set equals the η-index set separately for every layer l is, by Cauchy–Binet and (5),

sum_S ∏_{i∈S}h_i ∏_l ∑_{T⊆[r_l],|T|=|S|} det X^(l)_{S,T} det Y^(l)_{S,T}
=Z(1).

Each monomial from the selected subset S has total exterior degree 2m|S|; all terms in each matched monomial therefore correspond to the same cardinality k=degree/(2m). To output all coefficients of (1), accumulate the coefficient of each matched monomial of degree 2mk into the kth output. No explicit fugacity polynomial need be stored. Degrees impossible for any layer contribute zero automatically; output trailing zero coefficients as needed.

### Arithmetic and bit complexity

Do not explicitly expand each potentially dense E_i. Given current array P_{i−1}, successively multiply a temporary copy by U_{i1},V_{i1},...,U_{im},V_{im}, then add h_i times the resulting array to P_{i−1}. This computes P_i=P_{i−1}(1+h_iE_i) exactly. Each linear multiplication uses O(r_l 2^{2R}) scalar operations and polynomial sign overhead by (2); there are two forms per layer. Thus the whole main work is O(n(1+R)2^{2R}) scalar operations, plus polynomial sign overhead and rank factorization. Storage for the main array and a constant number of temporary arrays is O(2^{2R}) coefficients.

For rational bit complexity, consider expanding (4) only conceptually. Each factor for one input row chooses either 1 or one product of two linear-form coefficients in each layer together with h_i. Within every expanded term, each individual entry of each of X,Y and each individual h_i appears at most once (entries in different positions are treated as separate input numbers even if numerically equal). The product of positive denominators of all these rational entries is consequently a common denominator for every coefficient, including any intermediate temporary-array coefficient. Its binary length is polynomial in L by the bit bound for rank factorization. Absolute coefficient sums are bounded by the unsigned expansion

∏_i [1+|h_i| ∏_l (∑_α |X^(l)_{iα}|)(∑_β |Y^(l)_{iβ}|)],

with harmless partial-product bounds when computing temporaries (replace every factor by a maximum with 1). The logarithm of this expression is polynomial in L, using polynomial lengths of the rational entries and number of factors. Thus reduced rational coefficient numerators and denominators have polynomial bit lengths. Exact rational operations cost polynomial in L each, as do output accumulation and adding zero trailing coefficients. This establishes theorem (a).

## 4. Union-treewidth algorithm

We now use 2mn exterior generators, but never store their full exponential array. For each graph vertex i, make a contiguous even-sized block consisting of pairs (ξ_{il},η_{il}) for all layers l in increasing order. Order all variables globally by vertex label i and then layer and pair within that vertex. Let

U_i=∏_{l=1}^m ξ_{il} η_{il}

in that fixed order. For a rational fugacity z, place the vertex factor

g_i=z h_i+U_i,

and, for every nonzero entry in layer l (including diagonal entries), place the edge/diagonal factor

f_{lij}=1+A^(l)_{ij} ξ_{il} η_{jl}.

Every factor is even. Consider the formal product

P(z)=(∏_i g_i) (∏_{l,i,j: A^(l)_{ij}≠0} f_{lij}).    (6)

For identical matrix layers and z=h_i=1, the factorization (6) is precisely the expansion of the replicated Berezin–Grassmann representation of Najafi, Ramezanpour and Rajabpour, arXiv:2403.09874, §IV Eqs. (22)–(26), since exponential of each even nilpotent U_i equals 1+U_i. We explicitly credit that established representation. Allowing distinct layers and item weights is the direct algebraic extension written here. The coefficient of the global complete paired monomial ∏_i U_i in (6) is exactly Z(z). To see this, choose constant z h_i from g_i for i in selected S, and U_i for all others. Any subsequent variable term involving an unselected vertex repeats one of its generators and vanishes. Thus the remaining chosen terms must supply all ξ_{il},η_{il} for selected i, using only selected matrix entries, separately in each layer. Equation (3) gives the determinant of A^(l)_{S,S}. Reuniting the layer monomials with the omitted vertex monomials introduces no extra sign because the final paired ξη blocks have even degree and are only reordered as whole pairs. Each selected S contributes exactly its term in (1). In particular the empty subset corresponds to choosing every U_i and every matrix factor's constant term. This proves the coefficient identity, despite the large ambient algebra.

### Elimination property and why signs do not obstruct separators

For a set W of whole graph vertices, let E(W) be the corresponding union of complete variable blocks. Given an exterior polynomial, define C_W by extracting those monomials containing every variable of E(W), then deleting these variables from their canonical ordered monomials, retaining their coefficients. This is the full-block coefficient extraction, not a sequence of arbitrarily oriented odd derivatives.

If Q is independent of every generator in E(W), then

C_W(PQ)=C_W(P)Q.    (7)

To verify on monomials, a surviving product must obtain all removed variables from P (since Q has none), and nonzero products have disjoint generator supports. In the inversion parity (2), each deleted contiguous block contains exactly 2m generators; relative to any generator of Q, either every member of that block precedes it or every member follows it. Their contribution to the crossing count is therefore 0 or 2m, even. Thus signs before and after extraction agree. Terms of P not containing a whole block cannot survive and do not contribute on either side. Linearity proves (7). Also C_W C_{W'}=C_{W∪W'} for disjoint W,W' simply by selecting and deleting their full generator sets. Extraction of an even number of generators preserves parity, so each extracted message is even. These points are essential: arbitrary individual odd-variable extraction or arbitrary reordering of odd factors would not have these commutation properties.

### Bag recursion

Let (T,B_t) be a tree decomposition of G of width at most w, rooted at a chosen bag. Each factor g_i and diagonal f_{lii} is assigned to one bag containing i; each offdiagonal f_{lij} is assigned to one bag containing both i,j, which exists by the definition of the union support graph and the edge coverage axiom. Assign each factor exactly once, arbitrarily among possible bags. This can be done in polynomial time by inspecting bags and entry supports.

For each nonroot bag t with parent p(t), put S_t=B_t∩B_{p(t)}. For the root use S_t=∅. Process bags from leaves to root. The message from t is

M_t=C_{B_t\S_t} [ (∏_{f assigned to t} f) (∏_{u child of t} M_u) ].    (8)

All factors inside the bracket are polynomials on generator blocks indexed by B_t, since M_u has support contained in S_u⊆B_t. Store their coefficients in the induced order from the global ordering; no reordering signs from changing bag arrays are necessary because the relative order of surviving global indices never changes. Empty products are one.

For rigor, let V_t be the union of graph vertices whose bags occur in the subtree of t, and let F_t be all original factors assigned in that subtree. The inductive invariant of (8) is

M_t=C_{V_t\S_t}(∏_{f∈F_t} f),

with all remaining generators drawn from S_t. The running-intersection property of a tree decomposition implies that a vertex occurring in a child subtree and also outside it must lie in the child separator S_u. Consequently the eliminated sets V_u\S_u are disjoint for distinct children and disjoint from B_t; no factor outside child subtree depends on their variables. The even factors commute, so use (7) and composition of extractions to integrate all these child interiors separately, giving the product in the bracket of (8). The remaining vertices of V_t outside S_t are exactly B_t\S_t after child interiors have been removed. This proves the invariant by induction, including leaf bags. At the root S_t=∅ and V_t=[n], so the scalar M_t is the exact coefficient of the complete global monomial in (6), namely Z(z).

This recursion also works when a vertex does not actually appear in some message polynomial: extracting its full block gives zero if absent from the full relevant factor product, exactly as coefficient extraction requires. Empty separators and disconnected underlying support pose no problem. A root bag of width zero allows isolated vertices; m≥1 fixed or variable.

### Complexity

Each bag contains at most w+1 graph vertices and at most d=2m(w+1) generators. The coefficient table therefore has at most 2^d entries. Multiplying its factors and incoming messages sequentially uses the bound 3^d per binary multiplication by (2). The total number of such multiplications across the rooted decomposition is bounded by the number of original factors plus the number of child-parent edges, since each factor assigned once and each child message used once. Extracting full blocks is a scan of the table, requiring O(2^d poly(d)) elementary operations. With the given decomposition in the input, the number of bags is automatically within the input length; no assumption of an optimally short decomposition is needed. All graph and assignment preprocessing polynomial.

To compute all the coefficients in (1), which has degree ≤n, run the algorithm at n+1 distinct integer z values z=0,1,...,n and interpolate the polynomial exactly using ordinary rational Lagrange interpolation. This adds a polynomial factor to the runtime and yields every fixed-size normalizer. For just total normalization set z=1 and avoid interpolation. Other rational weights h_i are already included. Alternatively one may carry scalar polynomial coefficients through each arithmetic operation, also with only polynomial overhead.

For bit complexity, expand the original factors (6) conceptually. Every coefficient is a signed sum of products of distinct input numerical entries (one use per factor) and weights z h_i. Their common denominator divides the product of all entry and weight denominators, with polynomial length. The absolute sum is bounded by the product of all individual factors' unsigned coefficient sums, namely ∏_i(1+|z h_i|)∏_{l,i,j}(1+|A^(l)_{ij}|); each intermediate message is an extraction of a subproduct of original factors by the invariant, and a partial multiplication likewise involves disjoint factor subsets integrated over independent eliminated blocks. Thus the same bound with every factor at least one controls intermediate coefficients. Its logarithm is polynomial in L for z≤n. The number of rational terms or cancellations never creates an uncontrolled output bit length. Arithmetic with reduced rationals costs polynomial(L) bits per coefficient operation, and interpolation uses n+1 integer nodes with polynomial-bit values and coefficients. This proves theorem (b) with exact bit bounds.

Bodlaender, Drange, Dregi, Fomin, Lokshtanov and Pilipczuk, *A c^k n 5-approximation algorithm for treewidth*, SIAM J. Comput. 45 (2016), 317–378, give a singly exponential-time constant-factor treewidth approximation, also explicitly invoked in Ohsaka–Matsuoka Remark 6.6. Replacing w by at most 5w+4 (constant-factor on w+1) preserves singly exponential dependence. A supplied decomposition is not necessary for the asymptotic result.

## 5. Consequences, comparisons and finite verification

The two algorithms apply to m copies of the same matrix for integer m; therefore the exact normalizer, and all fixed-size normalizers, of integer exponent E-DPPs can be computed in 2^{O(mr)} or 2^{O(m(w+1))} time times a polynomial in input size. The algorithms also incorporate arbitrary rational item weights; nonnegative ones give the usual external fields.

For nonnegative product weights, exact sampling by the ordinary self-reduction of Ohsaka–Matsuoka Theorem 3.1 follows with these improved parameter dependences. One can avoid any concern about inverse/schur fill increasing treewidth: conditioning items to be excluded sets their selected weights h_i to zero; conditioning items to be included removes the omitted U_i option in g_i (use constant z h_i) in the treewidth recursion, or replaces 1+h_iE_i by h_iE_i in the rank product. Thus the conditional partition values needed for sequential sampling are obtainable in the same graph decomposition/rank factorization with no parameter increase. With rational weights and positive current partition, sample exact rational Bernoulli decisions via standard rejection from fair bits; expected polynomial overhead in bit length. No sampling assertion when product weights are negative.

The source's approximate fractional exponent and MAP consequences can substitute the faster integer normalizing oracle where their other hypotheses hold. This improves their parameter runtime bounds, but does not give an exact fractional-power DP. No claim is made that the algorithms beat exponential-in-n brute force at high parameters or that their base constants are optimal. In particular the source Q2 example f(k)=2^k is illustrative; the established explicit bases here are 4^{sum ranks} for main rank array computation and 9^{m(w+1)} for naive treewidth coefficient multiplication, not literally base 2 in k.

As a finite regression, we implemented independent modular arithmetic checks on GF(1009). For the treeward identity and elimination, 120 seeded small integer matrix tuples with n=1..4,m=1..3, entries and external weights in [-3,3], including signed and nonsymmetric, were solved by direct enumeration of all principal subsets and recursive determinant expansion. In the exterior method, sparse monomial coefficient maps computed (2) exactly with crossing parities, and vertex block elimination combined all active factors involving that block before selecting/deleting it. This is the same coefficient-elimination identity in a sequential elimination order, not a benchmark of tree decomposition quality. Every answer agreed. For the rank identity, 120 seeded integer rectangular pairs X,Y (n=1..5,m=1..3, latent ranks 1..3), formed exact A=XY^T, compared the brute weighted principal-minor-product sum with sequential linear-form exterior products and matched monomial projection. All agreed modulo 1009. These checks cover negative signs, repeated rank dimensions and nonidentical layers, but are finite regressions, not proof of asymptotic runtime or external verification.

## 6. Prior work and scope

The precise source question and prior bounds are N. Ohsaka and T. Matsuoka, *Computational complexity of normalizing constants for the product of determinantal point processes*, Theor. Comput. Sci. 997 (2024), 114513, arXiv:2111.14148, https://arxiv.org/html/2111.14148, Theorems 6.4 and 6.11, Cor. 7.3, Remark 6.6, §9 Q2. Source Theorem 6.4 already uses rank factors and Cauchy–Binet in the PSD class; that reduction is prior. Source 6.11 uses arbitrary rational matrices and union nonzero graph, not maximum individual treewidth; our algorithm uses the identical union parameter. Source 6.33 proves hardness even when individual treewidths are small, which is not contradicted.

Exterior-algebra methods in parameterized algorithms are established, notably Cornelius Brand, Holger Dell and Thore Husfeldt, *Extensor-coding*, STOC 2018, 151–164, and Cornelius Brand and Kevin Pratt, *Parameterized Applications of Symbolic Differentiation of (Totally) Multilinear Polynomials*, ICALP 2021, 38:1–38:19, DOI 10.4230/LIPIcs.ICALP.2021.38, https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ICALP.2021.38. The latter relates the determinant apolar algebra to the tensor square of the exterior algebra (Lemma 24) and gives 4^d-style algorithms for certain matroid intersection/derivative computation tasks. These are closely related prior mechanisms; the low-rank direct calculation here should be read as an explicit application/normalizer algorithm, not an original invention of determinant exterior arithmetic. Tree decomposition methods for permanents/mixed discriminants/hyperdeterminants are also established, e.g. Diego Cifuentes and Pablo A. Parrilo, *An efficient tree decomposition method for permanents and mixed discriminants*, Linear Algebra Appl. 493 (2016), 45–81, DOI 10.1016/j.laa.2015.12.004. We do not claim these problems or generic network contraction methods as new. Importantly, M. N. Najafi, A. Ramezanpour and M. A. Rajabpour, *A field theory representation of sum of powers of principal minors and physical applications*, SciPost Phys. Core 8, 051 (2025), arXiv:2403.09874, https://arxiv.org/pdf/2403.09874, §IV Eqs. (22)–(26), already establish the replicated Grassmann integral and local shared omission term for repeated identical matrices. Our identity (6) in the unweighted equal-matrix case is their exact representation written as a finite product, not a novel identity. Their paper develops mean-field methods and an exact chain-Laplacian special case; direct full-text checks found no 'treewidth' or 'low rank' occurrence. The contribution here is the general exact singly exponential rank and union-treewidth algorithms, including weighted, distinct-matrix and all-cardinality variants, the sign-safe separator analysis and polynomial-bit implementation, not first discovery of the replicated Grassmann expression.

Indexed searches on December 25, 2026 for "determinantal point processes" "Grassmann" normalizing constants treewidth product; determinant products/exterior algebra/principal minors rank FPT; Ohsaka Matsuoka singly exponential determinant algorithms; determinant sums/treewidth/Grassmann; and prior exterior-algebra matroid algorithms, followed by an expanded search for sum of powers principal minors Grassmann, found the cited original, the Najafi–Ramezanpour–Rajabpour replicated representation, and classical related methods, not a source explicitly establishing both presented exact Π-DPP normalizer bounds. Independently performed direct WRS queries exact 2111.14148 (zero works); title "determinantal point process Grassmann treewidth", "determinant product exterior algebra rank parameterized" (zero); full text "Ohsaka Matsuoka singly exponential FPT Grassmann" (zero). This is provisional priority screening, not proof of priority. A later result or an immediate corollary of broader algebraic algorithm frameworks could overlap; all identified prior tools are explicitly credited. No claim of expert review or Lean verification.
