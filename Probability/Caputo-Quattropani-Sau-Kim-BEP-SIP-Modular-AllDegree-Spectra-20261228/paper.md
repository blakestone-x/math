# Exact modular spectral decomposition for Brownian energy and symmetric inclusion processes

Restricted spectral theorem passed two independent internal mathematical audits. See the priority correction below; no unrestricted conjecture resolution or independent degree-two novelty claim.

## 1. Source and scope

Caputo–Quattropani–Sau, Aldous' spectral gap phenomena in stochastic exchange models, arXiv2609.10450v1 (September 9, 2026; current unversioned abstract only v1), https://arxiv.org/html/2609.10450v1 §1.4.6, Eq1.98–1.99, asks whether Brownian energy process (BEP) on every finite weighted graph with positive Dirichlet parameters has spectral gap attained at polynomial degree at most two. The equivalent symmetric inclusion process (SIP) exact two-particle identity is Kim–Sau arXiv2412.01489v2 (June 22, 2026 final journal version) §1.3 Eq1.10, https://arxiv.org/html/2412.01489, published CMP DOI10.1007/s00220-026-05728-9. Their complete-graph degree-k eigenspace formula Prop3.1 and small-diffusivity asymptotics, and their earlier arXiv2303.16607v2 all-alpha>=1 one-particle theorem are prior, not claimed here. CQS hidden Markov approach explicitly fails for BEP. The current registry https://clopen.solutions/OP-00279/ now records a solution claim (Dec. 25) by Kaiwen Jin (Dec. 3), unverified; see [priority editorial](priority-editorial.md). 

We give a complete spectral reduction under arbitrary weighted modular graph substitution, establishing degree-r property preservation, including degree two, with no separate conjecture-resolution claim. This proves the stronger one-particle identity for all connected weighted hierarchical join/union graphs (including all ordinary connected cographs), for every positive site parameter, outside the classical log-concave range. The full spectrum of every degree for those graphs is explicit from a tree recursion. More broadly it gives exact finite candidate cutoff for any graph with true weighted modules, irrespective of currently unknown spectral property inside a module, and reduces a minimal counterexample to a weighted prime graph. The theorem is structural restricted progress, not an all-graphs proof.

Live repository code exact queries 2609.10450 and 2412.01489 both zero matches; broad Brownian energy process search unrelated general diffusion results at observed main indexed revision 4e1559f52f9c1d0503c231e8cb73e4df8bfcfa06. Current indexed targeted WRS/LTS/AI Proof Watch/Hexagon/certXiv/aiXiv searches no direct overlap found (not complete archives). Direct source v1 and Kim–Sau v2 state the conjecture; Jin's recent full claim and shared Fischer preliminaries are explicitly credited in the priority editorial; latter Prop3.1 gives complete-graph harmonic spectral identity and §§1.2,1.3 gives related bounds and asymptotics, not modular decomposition, no multipartite term in HTML. Classical su(1,1) symmetry and Dirichlet polynomial decompositions are known; our proposed contribution is exact modular generator and shifted-parameter spectral formula, its finite cutoff and conjecture closure. Searches exact SIP/BEP hierarchical, graph substitution, complete multipartite, cographs found adjacent ordinary graph spectra and SIP hierarchical lookdown, no matching formula. Priority provisional.

## 2. Definitions and exact spectral statement

Let V finite, alpha_x>0, symmetric w_xy≥0, w_xx=0. Use source unordered-edge BEP generator
L_G = sum_{x<y} w_xy [ x_x x_y (∂_x−∂_y)^2 + (alpha_x x_y−alpha_y x_x)(∂_x−∂_y) ].
Here x_x denotes coordinate labeled x (we also write eta_x below). Work on simplex sum eta_x=1 and reversible Dirichlet(alpha) law. Preserve constants and polynomial degree. Negative generator spectrum on each finite polynomial degree is the object of source gap; no domain ambiguity from an unspecified alternative boundary realization. Via source prior polynomial/SIP intertwining it is exactly the k-particle SIP spectrum up to degree k.

Partition V=M_1 ⊔ ... ⊔ M_b into nonempty blocks, b≥2, such that each between-block edge weight is constant: w_xy=w_ij whenever x∈M_i,y∈M_j,i≠j. No restriction on internal weights G_i. Quotient weighted graph H on b vertices has weights w_ij, site masses A_i=sum_{x∈M_i} alpha_x. Assume H connected for gap conclusions. For each block i and degree m≥0 define H_{i,m} the homogeneous Dirichlet harmonic space in its coordinate polynomial algebra:
Q_i=sum_{x∈M_i}(eta_x ∂_x²+alpha_x∂_x),
H_{i,m}=ker Q_i on homogeneous degree m.
Let spec_i(m) be the eigenvalue multiset of −L_{G_i} on H_{i,m}; spec_i(0)={0}; it can contain zero at m>0 if G_i disconnected. If block singleton then H_{i,m}=0 for m>0, its multiset empty. For the quotient H with positive parameters parameter vector A', define spec_H(k;A') in its corresponding harmonic degree k.

The exact degree-D spectrum of G, including multiplicities, is the multiset union over all m_i≥0, k≥0 with k+sum_i m_i=D, all choices λ_i∈spec_i(m_i), and h∈spec_H(k; A+2m), of

λ = sum_i λ_i + h + C(m),
C(m)=sum_{i<j} w_ij [2m_i m_j + A_j m_i + A_i m_j].      (1)

Here exact degree-D means orthogonal complement of degree≤D−1 within degree≤D in L² Dirichlet(alpha), not homogeneous degree restriction without removing redundant lower degree. The formula for D=0 yields one zero eigenfunction.

Define d_i=Σ_{j≠i}w_ij A_j>0 (connected quotient). Let μ_i(m)=min spec_i(m), with empty minimum +infinity. Then the full spectral gap is exactly

gap(G,alpha)=min{ gap(H,A), min_i inf_{m≥1}[ μ_i(m)+ m d_i ] }.       (2)

Infima in block terms are finite computable minima with cutoff m≤floor(gap_1(G,alpha)/d_i) whenever such candidates can improve degree-one gap. Here gap_1 computed from ordinary reversible single-particle graph; equivalently from (1) at D=1. Empty candidate sets are discarded. Thus arbitrary modular replacement reduces original full problem to smaller quotient and finitely many degrees on internal graphs.

For any nonnegative integer degree r≥1, say a graph with parameters has r-property if on every harmonic degree m>r the minimum eigenvalue is at least min_{1≤t≤r} min spec(t); for disconnected graphs allow zero minima, so any disconnected weighted graph has the r-property by a nonconstant degree-one invariant (block mass). For connected graph this is exactly gap attained in degree≤r. If all internal graphs G_i and quotient H with original A have r-property, then G has r-property. In particular r=1,2 both preserved.

## 3. Homogeneous harmonics and complete-graph generator

For any coordinate set of size n≥1 and positive weights alpha define S=sum eta_x, E=sum eta_x∂_x (Euler), Q=sum(eta_x∂_x²+alpha_x∂_x), A=sum alpha. On homogeneous polynomials P_m degree m, E=m. Algebraically
[Q,S]=2E+A, [Q,E]=Q.
With the Fischer inner product making distinct monomials orthogonal and squared monomial norm
||eta^a||²=Π_x a_x! (alpha_x)_{a_x}
(rising factorial; a multiindex), Q:P_m→P_{m−1} is the adjoint of multiplication S:P_{m−1}→P_m, since Q eta^a sums a_x(a_x−1+alpha_x) eta^{a−e_x}. Multiplication S is injective, so
P_m = H_m ⊕ S P_{m−1}, H_m=ker Q,
and recursively P_m is direct sum S^{m−j}H_j, j≤m. For one coordinate, H_m=0 m>0. All polynomials of degree≤m restricted to simplex arise as restriction of homogeneous P_m by multiplying lower homogeneous pieces by powers S; restriction injective on P_m since homogeneous vanishing on positive S=1 implies vanishes on open positive orthant.

Direct sum all unweighted edges yields complete-graph BEP generator
L_complete = S Q − E(E+A−1).                 (3)
To verify, expand pair diffusion and drift; second-order offdiagonal term −2 Σ_{x<y} eta_x eta_y ∂x∂y; subtract E(E−1) from SΣ eta_x∂x², and subtract A E from SΣ alpha_x∂x. Thus on h∈H_m, −L_complete h=m(m−1+A)h. Restrict to simplex. The Dirichlet measure is reversible for complete graph, and these eigenvalues are distinct for m≥0 since gap between successive values=2m+A>0. Hence the H_m restrictions are mutually orthogonal in Dirichlet L² and precisely the orthogonal exact-degree layers by the decomposition above. This is another direct proof of the complete-graph formula credited to Kim–Sau Prop3.1 and earlier spectral theory.

Every weighted edge generator commutes with Q. Indeed for two-coordinate edge set use same identity (3) with S_e,Q_e,E_e,A_e, and Q on other coordinates commutes trivially. Then [Q_e,S_e Q_e]=(2E_e+A_e)Q_e, while [Q_e,E_e(E_e+A_e−1)]=Q_e E_e+E_e Q_e+(A_e−1)Q_e=(2E_e+A_e)Q_e. Difference zero. Therefore every L_G preserves homogeneous H_m and its simplex restriction, and is selfadjoint there by reversibility. Choose orthogonal eigenbasis in each H_m, including zero modes if graph disconnected. Nonnegative eigenvalues of negative generator follow from Dirichlet energy sum of squares. On full L², polynomials are dense by Stone–Weierstrass on compact simplex (measure full support), finite layers provide complete orthogonal eigenbasis of the closed source polynomial Dirichlet form. For the conjecture's polynomial infimum this spectral completeness already suffices directly.

## 4. Modular decomposition: calculation and completeness

Use global block sums S_i=Σ_{x∈M_i}η_x, E_i,Q_i as above. Between-block generator for edge weight w_ij equals w_ij times operator
D_ij = S_j Q_i + S_i Q_j −2 E_i E_j − A_j E_i − A_i E_j.       (4)
This is direct expansion of all cross edges: sum eta_x eta_y diagonal diffusion terms equals S_jΣ_{x∈i}eta_x∂x²+S_iΣ_{y∈j}eta_y∂y²; cross −2 E_iE_j; drift positive S_jΣ alpha_x∂x + S_iΣ alpha_y∂y, negative −A_jE_i−A_i E_j.

Fix for each i an internal homogeneous eigenpolynomial h_i∈H_{i,m_i} with L_{G_i}h_i=−λ_i h_i. For F a polynomial in the b sums S_i, set h=Π_i h_i(η_{M_i}). Internal L preserves S_i and tangent derivative differences kill S_i, so L_{G_i}(hF)=−λ_i hF. Product rules on block i yield
E_i(hF)=h(m_i+S_i∂_{S_i})F,
Q_i(hF)=h[S_i∂_{S_i}²+(A_i+2m_i)∂_{S_i}]F,
since Q_i h_i=0, Euler identity E_i h_i=m_i h_i supplies product mixed term. Substituting (4) and expanding shows
D_ij(hF)=h[ L^{quot}_{ij,A+2m}F − (2m_i m_j +A_j m_i+A_i m_j)F ],
where quotient generator has exactly source edge form in S_i,S_j with parameters A_i+2m_i,A_j+2m_j. E.g. coefficient of S_j∂_{S_i} is A_i+2m_i, coefficient of −S_i∂_{S_i} is A_j+2m_j; the second-order terms are S_iS_j(∂_{S_i}−∂_{S_j})². Summing w_ij and internal generators proves intertwining
L_G(hF)=h[(L_{H,A+2m}−Σλ_i−C(m))F].      (5)
These are exact polynomials and identities before restricting to simplex.

For completeness, Dirichlet aggregation: distribution of block masses S is Dirichlet(A), independent of normalized within-block proportions z_i=η_{M_i}/S_i, which are independent Dirichlet(alpha|M_i). Derive from independent gamma variables sharing common scale or the change-of-variables Jacobian; all S_i>0 almost surely. Homogeneity h_i(η)=S_i^{m_i} h_i(z_i). For unequal internal degree/eigenbasis index tuples, product inner products vanish by orthogonality in proportions. For fixed normalized internal h, inner product of hF and hF' reduces to constant times Dirichlet(A+2m) inner product of F,F' because weight Π_i S_i^{2m_i}. Thus any quotient orthogonal eigenbasis gives orthogonal global eigenfunctions. This shows quotient harmonic degree k global total exact degree sum m_i+k: global homogeneous polynomials of degree D decompose as linear combinations of products h_i times homogeneous quotient monomials in S of degree D−sum m_i using Fischer decomposition blockwise, respecting degree. Every such quotient homogeneous polynomial decomposes into H_{H,k}(A+2m) multiplied by S_total powers, which equal one on simplex. Hence these eigenvectors span precisely all global degree≤D for all D and are orthogonal; those with total exactly D form complementary layer. No missing modes near boundary since Dirichlet proportions defined a.s., polynomial identities everywhere. This proves (1), all multiplicities. For SIP source intertwining gives degree≤k multiset equivalence on k-particle chain, so no repeated-particle labeling extra multiplicities.

## 5. Exact gap and closure

All λ_i,h nonnegative; h=0 attained by quotient constant for every shifted parameter. For m=0, nonconstant quotient degree≥1 gives minimum gap(H,A). For m≠0, C(m)=Σ_i m_i d_i +2Σ_{i<j}w_ij m_i m_j. Thus each nonempty internal slot contributes nonnegative λ_i plus strictly positive m_i d_i; all cross terms nonnegative. Lower bound min of single-block candidate μ_i(m_i)+m_i d_i, and this is attained choosing that slot alone and quotient constant, because then cross m_i m_j terms vanish. This proves (2) and positivity. Connected G follows connected quotient with all inter-block complete links at positive quotient edges. Candidate m d_i strictly growing, any term bigger than known gap_1 cannot minimize; cutoff exact including ties.

If block i has r-property, any m>r has μ_i(m)≥μ_i(t) for some t≤r and t<m, hence μ_i(m)+m d_i>μ_i(t)+t d_i. The strictly positive d_i means degree>r cannot minimize that block. Quotient r-property at ORIGINAL A suffices; no assumptions required at shifted A+2m, because quotient ground constant zero always minimizes any sector with m≠0. This proves closure. In particular arbitrary site weights on a base quotient already known one-particle (complete, or any with aggregated parameters ≥1) and internal one-particle components lift one-particle property even though individual alpha may be arbitrarily small. Disconnected interior graph generalized min zero degree1, nothing problematic; singleton has no modes. More generally any counterexample to degree-two on a modular graph implies either an internal connected smaller counterexample at its actual alpha or quotient counterexample at A. Thus minimal number of vertices counterexample (if exists) cannot have a proper nonsingleton weighted module (group with identical external edge weights); partition of that module plus singleton other vertices is enough. This decomposition yields a weighted-prime reduction independently of the recent full claim; it does not prove the remaining graphs' identity. For graphs with a single such substitution and d_i sufficiently large, m bound can settle even unknown internal component cases without invoking general r-property.

## 6. Weighted rooted hierarchy and all cographs

Let rooted finite tree leaves identified with vertices and each internal node v have a nonnegative scalar w_v; assign edge weight between two leaves equal to w_{LCA}. Each internal node has at least two children (unary nodes can be dropped). Ordinary cographs via union (w_v=0) and join (w_v=1) are included; weighted values arbitrary, not required monotone by levels. At root with w_root>0 graph connected. Any internal node with w=0 yields disconnected subgraph and nonconstant zero degree-one mode from child mass, hence r=1 property in generalized zero sense. At positive node quotient is complete weighted uniformly w_v, which has one-particle gap w_v A_v by (3); induction from singleton via closure proves one-particle for all connected weighted rooted graphs of this type. No log-concavity alpha_x>=1 required.

Full exact spectrum in every harmonic degree D explicit: assign nonnegative integers d_v to each internal node v representing its harmonic degree in the quotient separating its children, d_v=0 at leaves. Define subtree total k_v=sum_{u internal descendant incl v} d_u; at root k_root=D. At every internal node with children c and A_v=sum leaf alpha, the contribution is
w_v [ d_v(d_v−1 + A_v+2Σ_c k_c) + Σ_c k_c (A_v−A_c) +2Σ_{c<c'} k_c k_{c'}].
Global eigenvalue sum of these contributions over internal nodes, including zero nodes. This is immediate iteration of (1), since at each quotient complete graph with shifted alpha sum A_v+2Σ k_c the degree-d_v eigenvalue is w_v d_v(d_v−1+A_v+2Σ k_c). Multiplicity of each such label choice is product over internal nodes of dim quotient H_{d_v} on its child count b_v, which is binom(d_v+b_v−2,b_v−2) by homogeneous dimension subtraction, including d_v=0 gives1. If distinct degree tuples happen to share eigenvalue, sum their multiplicities. This provides finite exact spectrum even if w_v=0 quotient, then all zero but same polynomial basis.

Degree1 explicit by taking exactly one internal node v with d_v=1; all ancestors u have k_{child on path}=1, d_u=0. Its eigenvalue equals
w_v A_v + Σ_{strict ancestors u} w_u(A_u−A_{child of u leading to v}),
with multiplicity b_v−1. Gap min such eigenvalues, all strictly positive when root weight positive. This agrees with single-particle graph prediction and gives exact closed tree formula. It establishes the stronger degree-one identity and full spectrum in this entire class, not an independently novel degree-two resolution.

## 7. Exploratory check and limitations

Numerically explored an independent 500 random n=4 connected weighted graphs with alpha_i from roughly 0.001 to 10, edge weights log-uniform 0.01 to100, enumerating exact two- and three-particle generator entries in symmetric reversible basis and floating Jacobi eigenvalue diagonalization. No substantial degree-three gap improvement found; best apparent ratio 0.999999998897 at gap ~9e-5 was numerical roundoff, not a counterexample certificate. This non-result motivated modular theorem; no general evidence claim from 500 trials. The full unrestricted degree-two theorem is not proved in this note; Jin's earlier unverified claim is credited. No new general convergence/mixing cutoff or physical engineering inference. 
