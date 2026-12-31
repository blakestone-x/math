# Sharp constant, quadratic and exponential operator-Schmidt trichotomy for all sixteen nearest-neighbor quantum update rules

Primary source: Müllenbach–Bienaimé–Whitlock, *Logarithmically bounded entanglement in asymmetrically constrained quantum circuits*, arXiv:2612.48726v1 (30 December 2026), Eq. (1), (5), Supplement II.B Eq. (S23). Their theorem uniformly bounds the operator Schmidt rank of the asymmetric single-neighborhood rule QVP and its mirror by a quadratic for all local gate choices and gate order. We prove that this quadratic order is attained in the worst case, and place it in a complete rank-growth classification of all sixteen binary nearest-neighbor control rules. The sixteen-rule model is established in Hillberry et al., *Entangled quantum cellular automata, physical complexity, and Goldilocks rules*, Quantum Sci. Technol. 6 (2021), 045017, and their simulations use fixed activation gates. Our scope is arbitrary site-addressable and time-varying one-qubit gates, not a fixed homogeneous Floquet circuit.

## 1. Definitions and complete classification

Fix L qubits with virtual end neighbors 0, and a Boolean function f:{0,1}²→{0,1}. For any site i and any V∈U(2), allow a gate G_i(V) performing V on i precisely when f(s_{i−1},s_{i+1})=1, otherwise identity; the projectors on the two neighbors define this as a unitary also on superpositions. We allow all finite products of these gates, with arbitrary V and site/order at each step. Let χ_f(L) be the maximum operator Schmidt rank of any such product across any cut of the physical chain. Since the ranks lie in a finite integer range, maximum over the product family poses no compactness issue.

Write S_f⊆{00,01,10,11} for the set of enabled neighbor pairs. Then:

(i) S empty or all four: χ_f(L)=1.

(ii) S={01} or {10}: χ_f(L)=Θ(L²) as L→∞.

(iii) Every remaining S (twelve rules): χ_f(L) is exponential in L, in the uniform sense χ_f(L)≥2^{cL−O(1)} for a fixed c>0 and χ_f(L)≤2^L. More specifically, for the four one-sided control rules χ_f(L)≥2^{floor(L/2)}; for the other eight rules χ_f(L)≥4^{floor((L−1)/4)}. In these twelve rules a product input can be evolved into a state with a linear-in-L bipartite entanglement entropy by finite allowed gates. For the two asymmetric rules all product-input entropies remain logarithmic (by the source theorem). Thus the all-time worst-case distinction is an intrinsic property of the control rule, not a statement about generic time evolutions.

The one-sided rules have S={00,01}, {10,11}, {00,10}, or {01,11}. The other eight exponential rules consist of the two equal-neighbor singletons, the two parity rules, and the four three-element subsets. No exclusion of diagonal V is made in this theorem, because arbitrary choices are the controllability resource.

## 2. Exponential rules: elementary encoded constructions

For any bipartite operator U, contraction against fixed input/output ancilla product states on the two sides cannot increase its operator Schmidt rank: apply the corresponding local linear map to each term in an operator Schmidt decomposition. Likewise, an evolved pure product state has Schmidt rank at most the operator Schmidt rank of U. We use both facts.

For one-sided rules, reflect the chain if necessary so the gate condition is that the left neighbor equals one specified bit. Choose V=X. On computational bits this is the affine controlled flip on each adjacent oriented pair

  T_{i+1,i}(a): x_{i+1} ← x_{i+1} xor x_i xor a,

where a=0 for positive control (left=1), a=1 for negative control (left=0). Other coordinates are unchanged. All these gates are available for i=1,...,L−1; the exterior boundary need not be used. Define T_{j,i}(a) analogously for i<j. If i<k<j and T_{k,i}(a), T_{j,k}(a) have been realized, their four-gate commutator realizes T_{j,i}(a): apply T_{k,i}, T_{j,k}, T_{k,i}, T_{j,k} in that order, so k returns to its initial bit and j receives (x_k xor x_i xor a xor a) xor (x_k xor a)=x_i xor a. All other bits are restored. As these are exact computational-basis permutations without phases, the bit identity proves the full unitary identity. Inductively this constructs every forward long-range positive or negative controlled flip as dictated by the rule.

Choose a middle cut and pair m=floor(L/2) distinct left controls with m right targets. The product of those pair gates acts separately on the pairs. Starting all controls in |+〉 and targets in |0〉, each produces a maximally entangled pair (the negative control gives a locally equivalent Bell state). The resulting Schmidt rank across the cut is 2^m and entropy m log 2. The operator Schmidt lower bound follows; reflected one-sided rules are identical by reversing left/right roles.

For the remaining exponential rules, let

  Δ=f(0,0)+f(1,1)−f(0,1)−f(1,0).

In precisely the eight rules listed in the statement Δ≠0 and either an equal pair (00 or 11) is enabled or both unequal pairs are enabled. This follows immediately by inspecting subsets: singleton equal has Δ=1, parity same/different have Δ=±2, triples have Δ=±1. Singleton unequal is excluded (and also has Δ=−1), while one-sided and constant rules have Δ=0.

Use an encoded chain of 2m logical qubits on physical sites 2,4,...,4m, where m=floor((L−1)/4). Sites 1,3,...,4m+1 are guard qubits maintained in fixed computational basis states. If there is an enabled equal pair bb, choose every guard bit b. Otherwise both unequal pairs are enabled, and choose the guard bits alternately 0 and 1. Thus every logical site sees an enabled neighbor pair, so any desired logical one-qubit gate is available as a single allowed physical gate on that site. Any extra physical sites remain untouched.

Consider an internal guard site between two adjacent logical sites. Since its value is fixed, choose a diagonal physical target gate with value exp(iθ) on its fixed guard bit and value 1 on the other bit. This does not change the guard state. Restricted to the logical input subspace its effect on the two adjacent logical bits x,y is the diagonal phase exp(iθ f(x,y)). By independent single-logical-qubit phases and an irrelevant global scalar this two-qubit diagonal operator is equivalent to diag(1,1,1,exp(iθΔ)), as is seen by subtracting f00 and the separate one-bit differences from the four exponents. Set θ=π/Δ. The resulting logical operator is an exact controlled-Z up to a global phase (which may also be corrected by a scalar logical gate). Conjugation by a logical Hadamard on the chosen target gives a controlled-NOT in either direction. Three such gates give nearest-neighbor logical SWAP, so arbitrary logical permutations are available, with every guard returned exactly to its initial basis state. In fact this gives ordinary universal nearest-neighbor logical circuit control, although we use only the listed exact gates.

Build the logical permutation swapping the first m logical qubits with the last m, pairing in order. Cut the physical chain between the logical blocks. Restricted to all fixed guards and untouched extra sites, this operator is the swap of two m-qubit registers. If d=2^m, their swap is Σ_{x,y=1}^d |x〉〈y|⊗|y〉〈x| and has operator Schmidt rank d²=4^m, as the matrix units on both sides are independent. Contraction onto the guard subspace cannot increase physical rank, so χ_f(L)≥4^m. To see the separate product-state entanglement claim, instead use the same gates to prepare m Bell pairs across the logical cut, starting with all logical qubits in a product basis state and guards fixed. This gives entropy m log 2 and requires no pre-entangled input. All gate products in this argument are finite; no uniform time bound is required for our classification.

The two constant rules produce respectively the identity or a tensor product of one-qubit gates, proving (i). The universal upper bound χ≤min(4^m,4^{L−m})≤2^L follows from the size of the operator spaces on either side.

## 3. Asymmetric singleton: independent segment control

By spatial reflection it suffices to treat S={10}, the source QVP rule. The source Eq. (S23) supplies a uniform bound χ_f(L)=O(L²) for all choices of local V and gate order. We prove a matching lower order. The two-wall description from source Appendix I.B and II.B is essential.

For every computational word with initial virtual zero, the 01 walls are conserved. Its wall tiling consists of leading zeros and blocks 01 followed by a monotone segment. A monotone segment's active physical sites form some interval I=[a,b]⊂{2,...,L}; its kink basis |x〉, x=0,...,ℓ with ℓ=b−a+1, has dimension d_I=ℓ+1. For any site i∈I the gate acts on its adjacent kink pair |i−a〉,|i−a+1〉 by V, and identity on the other kink positions. Sites outside I act as identity on this factor. These effective actions depend only on I, not on the remainder of the wall configuration, so one may record a circuit by its tuple (G_I)_I of segment matrices for all intervals I⊂{2,...,L}. The physical product is the direct sum over wall sectors of tensor products of those matrices on their constituent segments. Zero-length segments have no nontrivial matrix.

We claim that the closure of the attainable tuple group contains

  ∏_{I nonempty interval ⊂{2,...,L}} SU(d_I),

so all special-unitary segment actions can be selected simultaneously and independently in the closure. The statement is about arbitrary time/site-dependent gate choices, not about a single fixed gate V.

Let K be the closure of this subgroup in the finite product ∏ U(d_I), a compact matrix Lie group, and let k be its real Lie algebra. For every site and every skew-Hermitian 2×2 matrix X, the full one-parameter tuple induced by exp(tX) on that site lies in the group, and its infinitesimal generator lies in k. In coordinate I containing that site its projection is the embedded two-level X, otherwise zero. The projections to each u(d_I) are onto, because adjacent arbitrary two-level unitary gates generate U(d_I) by Givens elimination (equivalently their embedded skew-Hermitian elementary matrices generate the full Lie algebra by successive commutators). Thus the derived Lie algebra h=[k,k] lies in ⊕_I su(d_I) and projects onto every simple factor su(d_I), d_I≥2.

There can be no diagonal linkage between two distinct interval factors. Indeed for distinct I,J pick a site in their symmetric difference, say i∈I\J after possible interchange. Take two noncommuting two-level skew-Hermitian matrices at site i. Their corresponding infinitesimal tuple commutator in h has nonzero projection in su(d_I) but zero projection in su(d_J). In particular the projection onto this pair cannot be the graph of an isomorphism.

For clarity, the elementary finite-dimensional Lie algebra lemma here is as follows: a subalgebra of a finite direct product of simple Lie algebras that projects onto every factor is the full product if no two-factor projection is the graph of an isomorphism. Prove by induction on the number of factors. By the induction assumption the projection onto all but the last is the full product. The kernel of that projection, inside the last factor, is an ideal of the last factor because the last projection is onto. If nonzero it is the whole factor, and subtracting it shows the full product is present. If zero the subalgebra is a graph of a surjective Lie homomorphism from the product of earlier factors to the last simple algebra. The images of the individual factors are commuting ideals in the last algebra, so exactly one is nonzero and equals the last; simplicity makes that restriction an isomorphism. This contradicts the non-graph assumption for that factor pair. The base case is immediate. The lemma applies to compact simple real su(d), including d=2.

It follows that h=⊕_I su(d_I). Exponentiation or the connected subgroup associated with each embedded su(d_I) now shows the full product SU(d_I) is contained in K. Explicitly exponentials of tuples supported in a single su(d_I) lie in K, and these generate that connected factor; multiply over intervals. Thus arbitrary desired segment special unitaries are limits of allowed finite circuits. We will use only an open rank-minor condition, so a sufficiently close finite tuple is enough for the lower bound. No efficient simultaneous control synthesis or circuit-length estimate is asserted.

## 4. Quadratic rank lower witness

Let L≥8, m=floor(L/2), q=floor(L/8). We cut at (m,m+1). Choose q distinct segment starts

  a_j=j+1, j=1,...,q  (thus a_j∈[2,q+1]),

and q distinct ends

  b_j=m+q+j−1, j=1,...,q  (thus b_j∈[m+q,m+2q−1]).

Every interval [a_j,b_k] crosses the cut with at least q active sites on each side, and b_k≤L−2 so a following 01 wall fits. For left kink count x=0,...,q−1 and right kink count y=1,...,q define the computational matrix-unit row and column labels of the physical operator flattening as follows.

For each a and x, the left input string is

  l_in(a,x)=0^(a−2) 1^(x+1) 0^(m−a+1−x),

and output string

  l_out(a)=0^(a−2)1^(m−a+2).

Both have length m. The one at site a−1 belongs to the frozen wall (possibly its zero is virtual); x counts segment ones. Left input has its kink strictly on the left, whereas left output has ones throughout the left part of the segment. The ordered pair (l_out,l_in) uniquely identifies (a,x), since the position of its first one determines a and the length of the one run of the input determines x.

For b and y, the right input string (length L−m) is

  r_in(b)=0^(b−m+1) 1^(L−b−1),

and output string

  r_out(b,y)=1^y 0^(b−m+1−y) 1^(L−b−1).

The first one of the input determines b, and the initial run of ones of the output determines y. The bit at b+1 is zero and at b+2 is one (a frozen wall), while any trailing segment b+3,...,L stays all ones. The output kink is strictly to the right of the cut. These q² row and q² column labels are all distinct.

Concatenating the left and right inputs produces exactly a wall sector with wall pair at a−2,a−1 and a second pair at b+1,b+2, with no other walls. The concatenated outputs have precisely the same walls, with the kink shifted from x to m−a+1+y in the crossing segment [a,b]. The possible trailing segment is unchanged. Consequently if every non-crossing segment matrix is identity, the flattening entry at these row/column labels is exactly

  G_[a,b](m−a+1+y, x).

This is a single matrix entry, not a sum over wall sectors, because these specific computational strings determine their wall set. It is valid also if a=2 (virtual left wall) or b=L−2 (trailing segment zero length).

Now choose from the independent special-unitary segment tuples of section 3 the following target. For crossing intervals [a_j,b_k] with j≠k choose identity. For [a_j,b_j], for each x=0,...,q−1 perform a determinant-one two-level rotation sending the kink state |x〉 to |m−a_j+1+x+1〉 and that latter state to −|x〉. The q input and q output coordinates are pairwise distinct; the input coordinates are strictly left, outputs strictly right, and all are within the segment basis. Use identity on the remaining kink states. This is an element of SU(d_I) and gives matrix entry δ_{y,x+1} in the indicated crossing submatrix. On all other intervals choose identity.

For this target tuple, the flattening minor on the selected q² rows and q² columns is a block diagonal matrix with q identity matrices of size q (up to arbitrary ordering of labels). Its determinant has modulus one. The determinant depends continuously on the finite tuple of segment matrices, since each physical matrix entry in this minor is a product of finitely many segment entries. Because the target lies in the closure, at least one attainable finite tuple has a nonzero determinant. The actual physical product has operator Schmidt rank at least q². This proves χ_{10}(L)≥floor(L/8)^2 and the same for its mirror. Together with the source uniform upper it gives Θ(L²) for both asymmetric singletons.

## 5. Scope and priority

The upper bound for the asymmetric singleton is the source theorem, not a new proof. The novel mathematical claims here are its matching quadratic lower order under freely chosen local gates and the exhaustive all-sixteen worst-case trichotomy. The independent segment group argument uses standard compact Lie group theory and the elementary subdirect-product lemma, while the exponential constructions use standard controlled-phase and SWAP identities. The sixteen-rule model predates this work, and fixed-activation studies such as Hillberry et al. (2021), the Goldilocks integrability result arXiv:2404.02994 and the recent integrability-breaking arXiv:2612.40850 study different, more constrained dynamics. No claim of universal behavior of those fixed gates, of breaking integrability in an integrable subclass, or of efficient circuit synthesis is made. In particular free-fermion integrability and exponential worst-case operator Schmidt rank are not contradictory.

The asymptotic lower construction for the exceptional rules establishes sharp quadratic *order*, not the sharp leading constant in the source bound. The other twelve rules have exponential worst-case rank, not necessarily the maximum possible exponent for each rule. All entropy statements concern product inputs and arbitrary finite gate products in this precise controllable model. No hardware validation follows from these mathematical circuit identities.
