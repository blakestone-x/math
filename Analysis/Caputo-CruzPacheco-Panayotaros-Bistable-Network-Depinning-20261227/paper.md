# Bistable graph diffusion: complete small-excitation equilibrium phases and sharp stable depinning

Candidate mathematical research manuscript, 2026-12-27. AI-assisted; independent math and current-prior audits required. No empirical, epidemic-prediction, hardware, priority or external publication claim.

## 1. Exact source and prior

J.-G. Caputo, G. Cruz-Pacheco and P. Panayotaros, Bistable reaction–diffusion on a network, J. Phys. A: Math. Theor. 48 (2015) 075102, DOI 10.1088/1751-8113/48/7/075102, https://arxiv.org/html/1406.7742 (v1), author's published PDF https://mym.iimas.unam.mx/panos/CruzCaputoPan15.pdf, journal abstract https://iopscience.iop.org/article/10.1088/1751-8113/48/7/075102. Source Eq.(10), (11), (14)–(16) uses
  x'=εΔx+f_a(x), f_a(x)=x(1−x)(x−a), 0<a<1, γ=1,
with Δ the symmetric negative-semidefinite graph Laplacian (source prose near Eq.11 calls it non-negative, but its displayed matrix and Eq.19 spectrum have negative sign). They explicitly permit edge weighting. We use L=−Δ≥0. Source §3.2 asks the largest ε allowing any nonconstant equilibria (Prop.3.1), considers whether stable equilibria can persist arbitrarily close to this last value, and numerically continues branches from binary front data. Their §3.2 Eq.(23), for a single presumed critical low node with N hot neighbors and degree K, estimates its depinning value by
  ε₀=a²(2−a)/[4(2N−Ka)].
Remark 3.4 questions whether fixed-a small-ε expansions justify this estimate; §6 expressly leaves justification open and suggests small a. Source §3.3 Prop.3.2 already proves analytic expansions at *fixed* a for sufficiently small diffusion, with power given by graph distance. Their conjectural count of pairs joined by folds in the specific six-node graph is a separate statement, not what this manuscript claims to settle. Their §3.2 numerical value for a=.1 is not replaced by a rigorously certified finite-a number here.

Prior art credited: Keener, SIAM J. Appl. Math. 47 (1987) 556–572, propagation and failure at weak coupling; Erneux–Nicolis, Physica D 67 (1993) 237–244, discrete bistable fronts/pinning; Carpio–Bonilla, SIAM J. Appl. Math. 63 (2003) 1056–1082, discrete reaction-diffusion depinning and local fold mechanism. All are cited by the source itself and no first weak-coupling or first saddle-node claim is made. Graph Allen–Cahn freezing is also reviewed in A Prolegomenon to Differential Equations and Variational Methods on Graphs (2025 Cambridge Elements), §10, https://www.cambridge.org/core/elements/prolegomenon-to-differential-equations-and-variational-methods-on-graphs/63BBE86225E30BBF1ED5C6D0612EC1AA. Classical finite-dimensional mountain-pass and implicit-function arguments are standard. A broad indexed direct source/follow-up search using source authors, exact title, depinning, small a, finite network threshold and graph Allen–Cahn spectral thresholds found no matching all-weighted-network singular limit with complete mixed-equilibrium counts and tied-node cubic coefficient. Current repo exact 1406.7742 returned no result before investment, broad Caputo/depinning queries at main 0dec80191fa83be944fa3dc609a57e64cdb86908 returned unrelated active-bath oscillators and Derrida–Retaux work only, not this source. Specialized direct archive gates not yet independently cleared; first priority not claimed.

## 2. Statement

Let G be any fixed finite connected undirected weighted graph on n≥2 vertices, symmetric weights w_ij≥0, w_ii=0, d_i=Σ_j w_ij, L=D−W. Let 0<a<1 and ε≥0. Equilibria satisfy
  −εLx+f_a(x)=0.                                           (1)
The Jacobian J=−εL+diag f'_a(x_i) is symmetric. A strict stable equilibrium means all eigenvalues of J are negative; the unstable index counts its positive eigenvalues. Nonpositive J is called linearly nonpositive here; this is only a necessary condition for nonlinear stability when zero eigenvalues occur.

For a proper nonempty hot set S define C=V\S and
  m_i(S)=Σ_{j∈S}w_ij (i∈C), M(S)=max_{i∈C}m_i(S)>0,
  k₀(S)=1/(4M(S)).
For finite nonnegative k fix ε=a²k. Exclude the finitely many critical values k=k₀(S). Then for all sufficiently small a>0:
* All equilibria lie in [0,1]^n, and are exhausted by the following disjoint classes.
* All-hot class: x=1 only, strict stable.
* All-cold class: exactly 2^n equilibria, one for each y⁰∈{0,1}^n, with x_i=a y_i⁰+O(a²) and unstable index # {i:y_i⁰=1}. The all-zero one is exactly x=0 and the all-one rescaled one exactly x=a. No index-zero other than x=0 in this class.
* Mixed hot set S: none if k>k₀(S). If k<k₀(S), exactly 2^{|C|} equilibria, one for each assignment of roots
    y_i⁰=(1±√(1−4k m_i))/2, i∈C.
  Their profiles satisfy
    x_i=a y_i⁰+O(a²) (i∈C),
    x_j=1−a² k Σ_{i∈C}w_ji+O(a³) (j∈S).
  Their unstable indices equal the number of upper-root choices in C; precisely the all-lower-root branch is strict stable.
* These results are uniform for k in compact subsets of the noncritical regimes for each S, and at k=0 include the exact uncoupled labels and indices.

For each fixed proper nonempty S, denote by ε_S(a) the supremum of diffusion coefficients ε≥0 admitting a strict stable mixed equilibrium with hot set exactly S, defined by x_j>1/2 iff j∈S. The same asymptotic results if the supremum is taken over linearly nonpositive J. Put M=M(S), k₀=1/(4M), I={i∈C:m_i=M}, and
  Y_j=(1−√(1−m_j/M))/2  (j∈C).
Then the complete first two terms are
  ε_S(a)=a²/(4M)+a³ k₁(S)+o(a³),                          (2)
  k₁(S)= min_{i∈I} [−1/(8M)+(d_i/2−Σ_{j∈C} w_ij Y_j)/(4M²)].  (3)
This includes arbitrarily many tied critical nodes and requires no generic edge weights. Consequently, if ε_st(a) is the last diffusion admitting any strict stable nonconstant equilibrium,
  ε_st(a)=a²/(4M_*)+a³ max_{S:M(S)=M_*}k₁(S)+o(a³),
  M_*=min_{∅≠S⊊V}M(S).
In every connected simple unweighted graph M_*=1: M≥1 and a singleton S has M=1. Thus ε_st(a)~a²/4 universally in that class. This is not the corresponding last diffusion for *any* nonconstant equilibrium.

Define ε_all(a)=sup{ε≥0: a nonconstant equilibrium exists}. For every a∈(0,1),
  ε_all(a)≥a(1−a)/λ₂(L),                                   (4)
and for small a, ε_all(a)=Θ_G(a). Thus for every fixed connected weighted graph,
  ε_st(a)/ε_all(a)→0 as a↓0.
In fact for all sufficiently small a there is an interval of diffusion of order a with nonconstant equilibria present but every one of them has a positive Jacobian eigenvalue. A fixed-a exact special case is
  ε_all(1/2)=1/(4λ₂(L)),                                    (5)
with strictly unstable nonconstant equilibria in an open left neighborhood of this threshold, and no nonconstant equilibrium at equality. This is a sharp answer to the source all-equilibrium threshold in the equal-well case, separate from its a=.1 computations.

## 3. Uniform exhaustive equilibrium localization

For ε≥0, if a real stationary vector has minimum x_i<0, then −(Lx)_i≥0 and f_a(x_i)>0, contradicting (1). Similarly maximum x_i>1 gives both signs nonpositive, f strictly negative. All equilibria belong to the cube.

Summing (1) gives Σ_i f_a(x_i)=0. Each negative value occurs only in 0<x<a and has magnitude ≤a²/4 because x(a−x)≤a²/4 and 1−x≤1. Consequently for a≤1/4 every positive f_a(x_i)≤n a²/4. If x_i≤1/2 and x_i>a, then f≥(1/2)x_i(x_i−a). It follows that x_i≤C_n a with C_n=(1+√(1+2n))/2 (or larger); values below a already satisfy this. If x_i≥1/2, then f=x_i(x_i−a)(1−x_i)≥(1−x_i)/8, so 1−x_i≤2n a². For sufficiently small a these two regions are disjoint, and every equilibrium lies in cold x_i=O_n(a) or hot 1−x_i=O_n(a²), uniformly in ε. If all sites hot, at a minimum m>a one has Δx≥0 and f_a(m)≥0, strictly positive unless m=1. Hence the only all-hot equilibrium is 1.

For a mixed equilibrium and a cold i with m_i=M(S)>0, 
  (Δx)_i = Σ_j w_ij x_j−d_i x_i
         ≥ m_i(1−2na²)−d_i C_n a.
This is ≥m_i/2 uniformly for small a, over finitely many subsets. Equation (1) now forces f_a(x_i)≤0, so 0≤x_i≤a, and
  ε ≤ [a²/4]/[m_i(1−2na²)−d_i C_n a]
     = a²/(4M(S))+O_G(a³).                                 (6)
Every mixed equilibrium therefore lies on the a² scale, and (6) bounds every possible mixed equilibrium independent of stability.

Any all-cold nonzero equilibrium is unstable for sufficiently small a. Indeed, using ε Lx=f_a(x),
  xᵀJx=Σ_i[x_i² f'_a(x_i)−x_i f_a(x_i)]
        =Σ_i x_i³(1+a−2x_i)>0
because x_i≤C_n a and at least one x_i>0. Thus no linearly nonpositive nonconstant all-cold state. This also covers x=a. It follows already that every possible stable nonconstant equilibrium must be mixed and obey (6).

## 4. Full mixed equilibrium phase at ε=a²k

Fix S and write x_i=a y_i for i∈C, x_j=1−a² z_j for j∈S. Uniform localization bounds y,z for all mixed equilibria. Divide the ith cold equation by a². The exact rescaled system is polynomial in a,k,y,z:
  G_i=(1−a y_i)y_i(y_i−1)
        +k[m_i+a(Σ_{ℓ∈C}w_iℓ y_ℓ−d_i y_i)
              −a²Σ_{j∈S}w_ij z_j]=0.                        (7)
For hot j, divide its equation by a²:
  H_j=z_j(1−a² z_j)(1−a−a² z_j)
       +k[−Σ_{i∈C}w_ji+a Σ_{i∈C}w_ji y_i
              +a²(d_j z_j−Σ_{ℓ∈S}w_jℓ z_ℓ)]=0.            (8)
At a=0 these decouple as
  y_i(y_i−1)+k m_i=0,
  z_j=k Σ_{i∈C}w_ji.
For k>k₀ there is a negative cold discriminant and no limit solution, hence no mixed solution at small a by compactness. For k<k₀ each cold discriminant is strictly positive, even if m_i=0. Each of the 2^{|C|} root assignments gives an invertible diagonal Jacobian in (y,z) at a=0, hence a unique analytic local branch by IFT. These constructed real equilibria automatically lie in [0,1]^n by the exact extrema argument of §3, including cold or hot leading coefficients zero. Their leading hot/cold sets are correct by scale. Any actual mixed equilibrium along a sequence a↓0 has a subsequence with its rescaled variables converging to one of these finite roots, so IFT neighborhoods exhaust all solutions at sufficiently small a. Uniformity over compact k ranges follows either by the same compactness/parameterized IFT or finite subcover of the compact root curves; root separation and nonzero derivative bounds are then uniform.

For stability, cold diagonal entries obey f'_a(a y_i)=a(2y_i−1)+O_G(a²); hot diagonal f'_a(1−a² z_j)=−1+O_G(a). Since k stays bounded, ∥ε L∥=O_G(a²). For each fixed subcritical k all cold signed leading coefficients are nonzero, so the symmetric Jacobian inertia equals the number of positive diagonal cold signs by eigenvalue perturbation (e.g. Weyl bound). Therefore there is one strict stable assignment, all lower roots, and every other precisely indexed. At ε=0 the statement follows directly as well.

For the all-cold class put x=a y everywhere. The exact limiting system is
  (1−a y_i)y_i(y_i−1)−a k(Ly)_i=0.
At a=0 each y_i is 0 or 1 and the Jacobian is diagonal ±1. Uniform localization plus the same IFT/compactness/inertia gives the asserted 2^n branches. The homogeneous two are exact and their indices as stated. This completes global enumeration at every fixed noncritical diffusion scale.

## 5. Cubic depinning coefficient, including multiple tied sites

Fix S, and use I,M,k₀,Y as in §2. Define for i∈I
  A_i=1/8+k₀(Σ_{j∈C} w_ij Y_j−d_i/2).
We prove sup expansion (2) with k₁=min_i (−A_i/M), equivalent to (3).

Upper bound: by (6) every mixed equilibrium has k=ε/a²≤k₀+O_G(a). To prove the refined upper bound for linearly nonpositive equilibria it suffices to consider a sequence a↓0 with k close to its upper endpoint, k≥k₀+a r for some fixed r. Passing to a subsequence k→k₀ and q=(k−k₀)/a has a bounded subsequence (upper by (6), lower by r). By compactness of scaled variables and (7),(8), each i∈I necessarily has y_i→1/2. Every other cold coordinate converges to the lower root Y_i, because the necessary inequality J_ii≤0 implies, dividing by a and using bounded k, that any limit y_i satisfies 2y_i−1≤0. Therefore all cold limits equal Y_i and hot limits as above. At i∈I, expand the exact polynomial (7):
  0=(y_i−1/2)² + a[M q+A_i+o(1)].
The term 1/8 in A_i comes from −y_i²(y_i−1)→1/8. No rate of convergence of y_i to 1/2 is presumed. Nonnegativity of the square implies any subsequential q≤−A_i/M for every i∈I. Thus limsup refinement ≤k₁.

Lower bound: fix any r<k₁, set a=h² (h>0), k=k₀+h² r. On the tied nodes set y_i=1/2+h ξ_i; on others retain y_j and retain all z_j. First solve the equations (7) for i∉I and (8) for hot variables, smoothly and locally as functions of h,ξ near any finite ξ. At h=0 they have the lower roots Y_j and z_j=k₀ Σcold w_ji, an invertible diagonal derivative. Substitute these local solutions into tied equations (7) and divide by h². This is analytic at h=0: the exactly centered quadratic y_i(y_i−1)+1/4=h² ξ_i², k−k₀=h² r, and all remaining terms in (7) have a factor h². The limiting equations are independent
  ξ_i²+M r+A_i=0.
By r<k₁ every constant Mr+A_i is strictly negative. Choose the negative roots ξ_i⁰=−√(−Mr−A_i), whose derivatives 2ξ_i⁰ are nonzero. IFT provides a real equilibrium for all small h>0, with hot and cold coordinates as intended. Every non-tied cold derivative has leading strictly negative order a. The tied cold derivatives are
  f'_a(a y_i)=2a^{3/2} ξ_i⁰+o(a^{3/2})<0,
and the hot derivatives are negative order one. Because the graph term −ε L is negative semidefinite, this diagonal strict negativity gives strict negative J (no comparison of perturbation orders needed). Hence the mixed equilibrium is strict stable at k=k₀+a r. Arbitrarily increasing fixed r to k₁ proves the matching liminf of the supremum, and the same asymptotic for the supremum of all linearly nonpositive equilibria. Since the number of S finite, maximizing gives the global formula in §2, and strict stable versus linearly nonpositive definitions agree to these orders. No assertion of a unique exact fold in the critical a³ window or branch pairing at all ε is required.

For unweighted graph and single unique critical node i, the source Eq.(23) expansion with N=M,K=d_i is
  ε_est=a²/(4M)+a³[−1/(8M)+d_i/(8M²)]+O(a⁴).
It agrees with our leading coefficient, and its cubic coefficient is larger than (3) by Σ_{j∈C}w_ij Y_j/(4M²), a strictly positive quantity whenever that node touches a cold vertex with positive hot influx. With tied critical nodes the minimum over competing site corrections is essential. The source heuristic is thus rigorously justified to leading order in the small excitation limit and its next-order applicability precisely qualified; no claim of a published error at fixed a or accepted erratum.

## 6. Distinguishing last stable from last stationary and the equal well exact threshold

The system is a gradient flow for the coercive polynomial energy on R^n
  E(x)=ε xᵀLx/2 + Σ_i V_a(x_i), V_a'(u)=−f_a(u),
  V_a(u)=u⁴/4−(1+a)u³/3+a u²/2.
Both 0 and 1 constant vectors are strict local minima by the negative diagonal derivative f'_a(0)=−a and f'_a(1)=−(1−a). The only homogeneous stationary points are 0,a,1. Along the constant segment from 0 to 1, E strictly increases up to a and strictly decreases afterwards, since V_a'=−f_a. In particular E(a1)>max(E(0),E(1)).

For ε<a(1−a)/λ₂, at x=a1 the Hessian ε L−a(1−a)I is negative definite on the plane spanned by 1 and any unit eigenvector for λ₂. A small circle arc centered at a1 in this plane joining the constant vectors at a−δ and a+δ therefore lies strictly below E(a1): by Taylor, the quadratic form is negative definite and remainder O(δ³), uniformly along the arc. Join the arc to the rest of the constant path to obtain a path from 0 to 1 with maximum strictly below E(a1). The finite-dimensional mountain-pass minimax over all continuous paths from 0 to 1 is strictly above max endpoint energies: leave a sufficiently small sphere around the higher-energy strict local minimum, disjoint from the other endpoint, and use the positive minimum energy gap there. Coercivity ensures the Palais–Smale condition, so the minimax is a critical value. This is the standard finite-dimensional mountain-pass theorem, or follows by negative-gradient deformation of a compact energy sublevel if no critical point near that level. It cannot be any homogeneous equilibrium by the strict inequalities, and every real equilibrium belongs to [0,1]^n as proved earlier. Hence for every ε in the stated open interval there is a nonconstant equilibrium, even when λ₂ has multiplicity. This proves (4) without requiring a simple spectral bifurcation.

For small a, every mixed equilibrium obeys ε=O_G(a²). In an all-cold nonconstant equilibrium write u=x−mean(x)1. Taking inner product of (1) with u gives
  ε λ₂ ||u||²≤ε uᵀLu
     = Σ_i u_i[f_a(x_i)−f_a(mean(x))]
     ≤ sup_{0≤s≤C_n a} f'_a(s) ||u||²
     ≤ C'_G a ||u||²,
since f'_a(s)=−3s²+2(1+a)s−a and the interval is O(a). Thus ε_all(a)=O_G(a), and (4) gives a matching lower order. Every ε between e.g. twice the leading stable threshold and half the lower bound (4), for all small a when this interval is nonempty, has nonconstant equilibria, but none linearly nonpositive by §3 and (6). In particular last stable and last stationary scales separate, rather than a fold of a stable front necessarily giving the all-equilibrium threshold.

At a=1/2 set y=x−(1/2)1, so f_{1/2}(x_i)=y_i/4−y_i³. Let u=y−mean(y)1. For nonconstant y, the strict monotonicity of the cube gives
  ε λ₂ ||u||² ≤ ε uᵀLu
    = (1/4)||u||²−Σ_i u_i[y_i³−mean(y)³]
    < (1/4)||u||².
Thus ε<1/(4λ₂) is necessary, and §6 mountain-pass proves it sufficient, giving (5) including no equilibrium at equality. If ε_j approaches this threshold from below and x_j is any nonconstant equilibrium, compactness of cube implies any subsequential limit homogeneous at threshold. It cannot converge to 0 or 1 because each of those is a uniformly invertible isolated local equilibrium near threshold, by IFT at the limiting parameter and uniqueness of its constant branch. Hence every such sequence tends to x=1/2. The Rayleigh quotient of J on 1 is then close to f'_{1/2}(1/2)=1/4>0, proving uniform strict instability of all nonconstant solutions for ε sufficiently close to the threshold from below. No generic λ₂ assumption.

## 7. Scope
This provides exact singular small-a depinning threshold and all equilibria/Morse indices at fixed noncritical ε/a², tied-site cubic correction, and separation of stationary and stable scales for arbitrary fixed weighted networks. The source §6 open justification is addressed in its own small-excitation regime, not the question of fold count or exact finite-a source graph numerical threshold. At a=1/2 the entire stationary existence interval is exact. Outside that equal-well case the exact all-equilibrium threshold coefficient of the a scale for general graphs is not determined here. No claim of dynamical trajectory selection, epidemiological prediction, or validated physical hardware. Independent audits and current direct priority checks pending.
