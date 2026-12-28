# Quaternary Hamming frameworks: exact local finite-motion classification and obstruction to the extra infinitesimal flexes

Internally audited theorem, 28 December 2026. Two independent cold mathematical reviews and director reconstruction passed. Source Haroldo Costa Silva Filho and Edward Pegg Jr., arXiv:2609.13757v3 https://arxiv.org/html/2609.13757v3. Zixuan He's December 10 WRS-P005062-v1 https://worldresearchstate.com/research/papers/WRS-P005062/v/1/ already proves the exact infinitesimal rank and alternating exterior mechanism for all q,d; fully credited, not our priority claim. The finite-motion theorem below goes beyond that prior's explicit non-integrability disclaimer. No global classification or q≥5 claim.

## Statement

Let d≥1 and, for each i=1,...,d, let X_i consist of the four vertices of a centered regular unit tetrahedron in the same Euclidean space V=R³, indexed by a_i∈{0,1,2,3}. Take the Hamming framework H(d,4)=K_4^{box d} with indexed positions p(a)=Σ_i x_i(a_i). Assume the unlabelled centered tetra vertex sets X_i are pairwise distinct. In particular this assumption holds whenever p is an injective position: if X_i=X_j, swapping two distinct shared vectors between coordinates i,j gives different tuples with identical sums.

**Theorem.** There exists a neighborhood of p in the full indexed configuration space (R³)^{4^d} such that every edge-length-preserving realization in this neighborhood is of the form

 p'(a)=b+Σ_i U_i x_i(a_i),       U_i∈SO(3) near I, b near0.       (1)

Conversely all such configurations preserve unit edge lengths. Thus near p the actual equivalent-position set is a smooth manifold of dimension 3+3d, with internal dimension 3(d−1) modulo ambient rigid motions. In contrast the full infinitesimal internal dimension from He's prior classification is 3(d−1)+C(d,2). The additional mixed modes, each proportional to x_i×x_j, cannot occur as the velocity of a differentiable actual edge-length-preserving path through p, even combined with arbitrary independent infinitesimal rotations. The same obstruction excludes even a formal second-order flex with any nonzero mixed coefficient. No assumption of generic relative orientations beyond the pairwise distinct sets; the entire local equivalent-position set, not merely an analytic branch, is classified. No global statement, no claim of isolation modulo only ambient motions (independent factor rotations are genuine), no q≥5 extension.

## Proof

### 1. Exact separate affinity of every equivalent configuration

Fix all coordinates but i. The four resulting indexed vertices form a unit regular tetrahedron because that fiber is a complete graph K_4 with all six unit distances. Since the reference coordinate tetra X_i has full affine dimension3, any such configuration is uniquely the image of X_i under an affine isometry. This follows by sending the three independent edge vectors at one reference vertex to the three new edge vectors and observing their Gram matrices agree by the six distance equations. Hence any equivalent full position p' has a unique multi-affine expression

 F(x_1,...,x_d)=b+Σ_i A_i x_i+Σ_{J⊂[d], |J|≥2} T_J(x_J),        (2)

where T_J are V-valued multilinear maps. This is simply the tensor product interpolation of four affinely independent vertices in each variable, as in the parent proof, applied to the position field itself. The linear map in variable x_i for fixed remaining coordinate tuple is

 B_i(x_{−i})=A_i+L_i(x_{−i}),   
 L_i(x_{−i}) u=Σ_{J∋i, |J|≥2} T_J(x_{J\{i}},u),

where input u occupies the i slot. Its exact orthogonality condition is

 B_i(x_{−i})^T B_i(x_{−i})=I                                  (3)

for every tuple. In the reference additive position A_i=I, b=0, all T_J=0. All coefficients depend linearly and continuously on the complete indexed configuration.

Put c=E_i x_i x_i^T per component variance, i.e. E_i[x_i x_i^T]=c I under uniform choice of a vertex of tetra i. Each E_i x_i=0, ||x_i||²=3c. For a unit tetra c=1/8. Treat coordinate choices independently in averages below. Each mixed L_i has zero full average because every summand has at least one other centered variable. Averaging (3) gives

 A_i^T A_i = I−E[L_i^T L_i].                                  (4)

### 2. Contradiction sequence and polar gauge

Suppose the local theorem fails. Then there exists a sequence of equivalent positions tending to p with nonzero mixed coefficients in (2). Indeed if all T_J=0 then (3) makes A_i orthogonal, necessarily determinant+1 close to reference; that position already has form (1). Work along this sequence. Write h=(Σ_{|J|≥2}||T_J||_HS²)^{1/2}>0, h→0, using ordinary Euclidean multilinear tensor norms.

Each A_i near I has polar decomposition A_i=U_i P_i with U_i orthogonal near I and P_i symmetric positive. Absorb U_i into the reference coordinate variable y_i=U_i x_i, so A_i is replaced by A_i U_i^T=U_i P_i U_i^T, symmetric positive. Each tetra set Y_i now is U_i X_i and tends to X_i, with same centered covariance cI and vertex norms. Transform mixed coefficients correspondingly, still denoted T_J; their Hilbert-Schmidt norms hence h unchanged by orthogonal input substitutions. The equations (3)–(4) continue to hold on the rotated tetra sets. Uniformly in the remaining coordinate tuples, L_i=O(h) because all factor vertices have fixed bounded norm and d is fixed. Since A_i is symmetric positive near I, (4) yields

 A_i−I=O(h²).                                                (5)

E.g. spectral square root on a neighborhood of I or (A_i−I)(A_i+I)=−E L_i^T L_i proves this with bounded inverse. No rotation perturbation is discarded; it was absorbed exactly into each tetra variable and will only affect a limiting coefficient continuously.

Take a subsequence so the tensor family T_J/h converges to tensors T_J^*, with sum of squared norms1. Divide (3), after subtracting I, by h, use (5), and let h→0. The limiting fiber maps L_i^* are skew for every base tetra tuple. By He's prior exterior-algebra proof, each T_J^* corresponds to an alternating (|J|+1)-form. In dimension3 all |J|≥3 vanish; for |J|=2 the space of alternating 3-forms is one-dimensional. Hence there are real scalars a_{ij}, i<j, not all zero, such that

 T_{ij}^*(u,v)=a_{ij} u×v.                                    (6)

Fix a pair i,j with a=a_{ij}≠0. We next isolate its second-order compatibility condition by averaging all other independent tetra variables. This makes the argument work simultaneously for arbitrary fixed d, not just d=2.

### 3. Pairwise cubic compatibility

Assume i<j for notation. For y∈Y_j let M_{ij}(y) be the matrix whose linear action on u is T_{ij}(u,y), and for x∈Y_i let N_{ij}(x) be the matrix whose action on v is T_{ij}(x,v). Centering of other variables gives the exact conditional expectation

 E[L_i | y_j=y] = M_{ij}(y),

because every other multilinear summand contains another centered variable and vanishes under this averaging. Similarly E[L_j | y_i=x]=N_{ij}(x). Average (3) for coordinate i conditional on y_j=y and subtract its unconditional average (4). We obtain exactly on the four vertices y∈Y_j

 A_i^T M_{ij}(y)+M_{ij}(y)^T A_i+H_i(y)=0,                   (7)

 H_i(y)=E[L_i^T L_i | y_j=y]−E[L_i^T L_i].

By symmetry on the four vertices x∈Y_i,

 A_j^T N_{ij}(x)+N_{ij}(x)^T A_j+H_j(x)=0,                   (8)

 H_j(x)=E[L_j^T L_j | y_i=x]−E[L_j^T L_j].

Each H array is indexed on four affinely independent centered tetra vertices, with zero average. Consequently there is a unique *linear* matrix-valued map extending it to all V: affine interpolation unique and constant term equals mean, which is zero. Denote the extensions by the same symbol. Equations (7)–(8) are linear in the variable after this extension, so they hold for all y,x∈V. This is important: we can now evaluate both at the same arbitrary z in physical coordinates, even if the original tetra sets differ. As the rotated tetra sets converge to full-dimensional base sets, their linear interpolation matrices are uniformly invertible and extension coefficients depend continuously on the four values and on vertex positions.

By (5) and ||T_{ij}||=O(h), contracting (7) with z on both left and right at y=z gives

 2⟨z,T_{ij}(z,z)⟩+z^T H_i(z)z=O(h³||z||³).

Doing the same for (8) at x=z gives precisely the same first term 2⟨z,T_{ij}(z,z)⟩ plus z^T H_j(z)z. Their difference therefore gives

 z^T [H_i(z)−H_j(z)]z=O(h³||z||³).                         (9)

This cancellation does not require the second-order symmetric part of T_{ij} itself to have a limit after division by h²; only the quadratic H arrays do.

Compute that limit. By (6), the normalized L_i/h tends to a sum of skew maps u→±a_{ik}u×x_k for the coordinates k≠i. The sign according to slot order does not matter. In the quadratic conditional variance given x_j, cross terms between different k vanish by independence and centering of at least one of the other variables, while any terms k≠j average to the same constant in both conditional and unconditional averages. Thus at a base vertex y∈X_j,

 H_i(y)/h² → a²[(||y||²I−yy^T)−E_j(||x_j||²I−x_jx_j^T)]
            =−a²(yy^T−cI),                                  (10)

using standard cross-product Gram identity and fixed tetra vertex norm. Similarly H_j(x)/h²→−a²(xx^T−cI) on X_i. These formulas remain valid when higher-degree tensors were present before normalization because all such tensors tend to zero after division by h by §2; their quadratic contributions vanish. All averages are finite, and the rotated sets converge. Hence the linear extensions H_i/h² and H_j/h² converge to the unique linear extensions of the respective arrays (10).

Let C_X be the symmetric cubic moment tensor E_{x∈X} x⊗x⊗x of a centered regular tetra. The linear matrix-valued extension of yy^T−cI on such a tetra X is

 J_X(z)=c^{-1} E_{y∈X}[(yy^T−cI)⟨y,z⟩]
       =c^{-1} E_{y∈X}[yy^T⟨y,z⟩].                       (11)

To check: an affine map matching the array has constant term zero because its mean is zero; writing its linear coefficients D and multiplying by y then averaging gives D(cI), exactly the right-hand expression. Thus its uniqueness and covariance fix (11). In particular

 z^T J_X(z)z=c^{-1} C_X[z,z,z].

Divide (9) by h², use (10)–(11), and let h→0. Since a≠0 and c>0,

 C_{X_j}[z,z,z]=C_{X_i}[z,z,z]  for every z∈R³.           (12)

Equality of these homogeneous cubic polynomials also implies equality of the cubic tensors by polarization.

### 4. Cubic moment determines oriented regular tetra vertex set

Set a0=1/(2√2). A standard centered unit tetra has vertices a0 times the sign triples (ε_1,ε_2,ε_3) with product ε_1 ε_2 ε_3=+1. Edge vectors differ in two slots, so edge length 2a0√2=1, and covariance c=a0²=1/8. Its cubic polynomial is

 E[(z·x)^3]=6a0³ z_1 z_2 z_3,

because all individual and two-sign odd moments vanish and the product of all three signs equals1. Every centered unit regular tetra is its image by some orthogonal U; its cubic polynomial is the corresponding rotated product of three orthonormal linear forms. If two such polynomials coincide, their relative orthogonal transformation preserves z_1z_2z_3. Unique factorization into real linear factors means it permutes the three coordinate linear forms up to scalars; orthogonality forces each scalar ±1, and their product must be +1. Such signed permutation maps exactly preserve the standard unlabelled tetra vertex set (and conversely every tetra symmetry preserves its moment tensor). Thus (12) implies X_i=X_j, contradicting the hypothesis.

Therefore no sequence of nonadditive equivalent configurations can approach the reference. Some neighborhood has exactly additive equivalent configurations, as claimed. This is a finite-dimensional compactness contradiction, not a generic smoothness inference from tangent rank. It holds even if nonadditive families were nonsmooth, isolated points, or different branches. It also shows that no continuous motion through p can immediately leave the additive family.

### 5. Local manifold and formal second-order distinction

The additive positions (1) near p form a smooth embedded manifold: the multiaffine interpolation coefficients recover b and every U_i uniquely and linearly from the full indexed positions, so the smooth parameter map is injective with smooth inverse onto its image. SO(3)^d×R³ has dimension 3d+3. The ambient Euclidean motions have local dimension6, act freely because the configuration affinely spans R³, so the local internal dimension is 3(d−1). Independent rotations preserve all fiber edge lengths, so the dimension is achieved. At a faithful reference position, the open conditions of injective vertices and unequal lengths for nonedges persist in sufficiently small neighborhoods; the same local statement holds there even if requiring faithful realizations.

A differentiable path in the local manifold has velocity b'+Σ_i A_i' x_i with skew A_i', so no mixed term is an actual velocity. In fact the second-order equations alone exclude mixed coefficients. Suppose a twice differentiable formal position expansion p(t)=p+t v+t² w+O(t³) preserves all squared edge lengths through order t². Tensor interpolation on each simplex fiber is exact for any indexed positions, so its fiber matrices satisfy (3) with O(t³) residual (polarization in the fixed simplex edge basis recovers the entire Gram residual). Apply polar gauge as above with h=O(t) and A_i−I=O(t²) from averaging. First-order tensors are alternating pair terms whenever they are mixed. If any pair coefficient is nonzero, divide (7)–(9) by t² with residual O(t³); formulas (10)–(12) apply directly to the first-order terms, forcing X_i=X_j. This contradiction proves that any first-order flex extendable through second order must have zero mixed coefficients. Conversely every additive infinitesimal rotation/translation is integrable to the exact additive family, hence extends through every order. This formal corollary uses the same local cubic compatibility, not an unsupported second-order-rigidity criterion modulo arbitrary motions.

## Prior and scope

Source latest v3 Remark7 discusses extra infinitesimal motions in q≥4 and asks exact dimension; He WRS-P005062-v1 previously solved that calculation. The current companion is a finite-motion versus infinitesimal-mode distinction in q=4 only. Conventional targeted web searches specifically for Hamming tetrahedral Minkowski finite flex, cross-product mixed modes and second-order obstructions found general rigidity literature (classical distinction between infinitesimal and finite rigidity) and the existing source rather than matching local theorem. General second-order rigidity methodology is prior; this explicit cubic tensor obstruction is the candidate contribution, not a first general rigidity criterion. Direct WRS/Diderot and primary-source gate completed 28 December 2026; no matching finite local theorem located. No external priority/acceptance assertion. No claim about algebraic multiplicity beyond the actual realization-set manifold and tangent dimension, no global classification and no q≥5 inference. 

[Exact converse, explicit faithful nonadditive examples and disconnectedness](Local-Additivity-Dichotomy.md), with exact [integer arithmetic checker](check.js). [Lean prior-derived infinitesimal lower-bound companion](Lean/README.md).

[Actual 16-point nonadditive witness and exact all-angle branch formalization](Actual-Quaternary-Witness-Lean/README.md): 25 kernel-checked declarations, real coordinates and edge equivalence. Local rigidity and all-d disconnectedness remain prose.
