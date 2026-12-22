# Complete classification of trees positive on all PSD signed kernels

Theorem. A finite connected tree T with E>=1 edges has t(T,U)>=0 for every bounded real symmetric PSD operator kernel U if and only if it has one of the following symmetries:
(i) E even: at its (unique) centroid, each distinct rooted incident branch type occurs an even number of times;
(ii) E odd: its centroid is an edge (two adjacent centroid vertices), and deleting this edge gives two isomorphic rooted halves, rooted at those edge endpoints.
Thus PSD-positive trees are exactly vertex-reflection or edge-reflection trees; unrestricted signed-positive trees are precisely the first type. The latter signed-positive characterization is classical (Antolín Camarena et al., Positive graphs, arXiv:1205.6510 Corollary 19); the PSD extension is the proposed complete new classification.

## Sufficiency

In case (i), root at the centroid. Integrate each branch, and the paired identical output functions give pointwise a product of squares, so the full density is nonnegative on every real symmetric kernel, regardless of PSD.

In case (ii), write F for the rooted density input function of either of the two identical halves after deleting the centroid edge. Gluing them across that edge gives t(T,U)=<F,U F>, nonnegative because U is PSD. The singleton half case is the single edge and is included.

## Necessity by exact PSD local dual

Use the independently audited theorem [proof](../signed-tree-local-dual-4448/local-dual.md). Root T at a centroid, let I be its distinct proper descendant rooted types tau_i, z_i the edge-output variable, F_i(z) the product of child output variables, q_ij=F_i z_j−F_j z_i, and B_ij=(F_i z_j+F_j z_i)/2. Let P_T(z) be the root product monomial. If t(T,U)>=0 for all PSD kernels, there exist real multipliers lambda and PSD M such that
P_T(z)−lambda·q(z)−tr(M B(z))>=0 for all real z.
Assign variable z_i the positive integer weight w_i=|V(tau_i)|. The root monomial has weighted degree E. Every q_ij and B_ij is weighted homogeneous of degree w_i+w_j−1 (q_ii identically zero). If a polynomial is nonnegative globally, so is its highest weighted homogeneous part, by evaluating z_i→s^(w_i) z_i, dividing by the highest weight power, and sending s→+infinity.

Case 1: E even. Then T has odd order n=E+1 and unique centroid, with every root branch of size <=E/2. All proper descendant types also have w_i<=E/2. Hence every correction q/B term has weighted degree <=E−1. The leading polynomial is precisely P_T(z), which must be nonnegative at all real tuples. A monomial with coefficient 1 has this property iff every exponent is even, by flipping any coordinate with odd exponent while all others equal 1. This gives the paired centroid criterion.

Case 2: E odd and T has unique centroid. Then n=E+1 is even; every branch at this unique centroid has size strictly less than n/2, since an edge with an equal-half split gives the other centroid. Thus w_i<=(E−1)/2 for all types, and all correction weights are even further below E. The same leading monomial argument requires every root multiplicity even, which would make its weighted degree even, contradicting odd E. No such tree is PSD-positive.

Case 3: E odd and T has two centroids. Their joining edge splits into two halves A,B each of order w=(E+1)/2, rooted at its endpoints. Root the whole tree at the A endpoint. Then the proper descendant type list contains precisely ONE type of weight w, namely the rooted half B; every other type is a proper subtree of one of the two halves and has weight <=w−1. Let z_B denote the maximal output variable. Define F_A as the product monomial from children of A's root inside the smaller half (excluding the edge to B), and F_B as the corresponding input of rooted B. Both involve only smaller variables. Thus P_T=F_A z_B.

All q_ij have degree<E unless i=j=B, when q=0. All B_ij have degree<E except B_BB=F_B z_B of exact degree 2w−1=E. Therefore the weighted-degree E part of the nonnegative dual polynomial is
(F_A − M_BB F_B) z_B.
Even if this part vanishes identically, it is still nonnegative by the same scaling limit. The coefficient is independent of free real variable z_B, so it must vanish identically (otherwise one sign of z_B would make the polynomial negative). Thus F_A=M_BB F_B as real polynomials. Both are nonzero monomials with coefficient 1, so M_BB=1 and the monomials coincide. The child-type multiset uniquely determines a rooted tree, hence A and B are isomorphic as rooted halves. This is exactly condition (ii). QED.

Consequences. For all finite connected trees, one now has a direct combinatorial test of positivity on PSD hosts, not merely an algorithm or sufficient symmetry condition. Together with the tensor-square PSD strict-source minimality theorem and the two-tangent local polynomial criterion, this supplies an explicit positivity gate for the full PSD signed tree domination order at every edge parity. For even E, the PSD and unrestricted signed positivity conditions coincide; odd E differs precisely by the edge-reflection class. Independent internal cold audit passed; external priority remains provisional.
