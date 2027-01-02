# Universal holonomy containment and exact gap labels for metric quantum graphs with arbitrary metric data and rotated vertex couplings

January 2, 2027

## Abstract

We transport the Berkolaiko–Borgnia–Faust maximal-abelian spectral containment theorem from finite discrete graphs to metric Schrödinger graphs. All edge lengths and bounded real edge potentials may vary independently. At each endpoint we permit a real rotation of the value and outward derivative traces, followed by weighted continuity of the rotated first trace and a real weighted condition on the second trace. The fiber Hilbert space can be arbitrary, and the edge holonomies arbitrary unitary operators. Every such quantum graph spectrum is contained in the spectrum of the scalar maximal abelian cover. This includes exceptional separated-edge eigenvalues, which are handled by an energy-dependent Kirchhoff subdivision rather than excluded from the conclusion. In every open gap of the maximal abelian spectrum, the number of states below any gap energy per fundamental graph is exactly the corresponding scalar untwisted eigenvalue count, for finite twists and for finite von Neumann algebra twists with their normal trace. For identical reflection-symmetric edges with normalized equal rotated couplings and no leaves, the maximal abelian spectrum equals that of the corresponding one-dimensional periodic chain. For arbitrary identical oriented edges and a balanced orientation, the same statement holds after adjoining the separated-edge levels if the graph has more edges than vertices; the additional levels are isolated flat bands whenever their endpoint secondary traces have unequal absolute values.

These statements use the discrete containment and gaplessness theorems of Berkolaiko, Borgnia and Faust [1] as essential inputs and classical boundary spectral reduction for equilateral quantum graphs as in Pankrashkin [2]. They do not purport to reprove the discrete theorem or originate equilateral spectral mapping.

## 1. Setup

Let G be a finite connected undirected multigraph, loops permitted, with at least one edge. Choose one orientation for each unoriented edge e, writing its endpoints o(e), t(e). An incidence means an edge endpoint, hence a loop contributes two at the same vertex. Give each edge a length l_e>0 and real potential V_e∈L∞(0,l_e). Let H be a nonzero complex Hilbert space. The quantum graph Hilbert space is

    X_H = ⊕_e L²((0,l_e); H).

Fix U_e∈U(H). We regard U_e as identifying the terminal vertex fiber with the coordinate fiber of edge e, while the initial identification is the identity. For an H² edge function f_e, the value and derivative traces in the vertex fiber are

    (u_{o,e}, d_{o,e}) = (f_e(0), f'_e(0)),
    (u_{t,e}, d_{t,e}) = (U_e* f_e(l_e), -U_e* f'_e(l_e)).           (1)

Thus d is the derivative pointing into the edge from the vertex. All endpoint rotations below are real scalar rotations, so they commute with holonomy transport. Choose real θ_{ve}, nonzero real κ_{ve}, and real α_v. Define

    a_{ve} = cos θ_{ve} u_{ve} + sin θ_{ve} d_{ve},
    b_{ve} = -sin θ_{ve} u_{ve} + cos θ_{ve} d_{ve}.                (2)

At each vertex the boundary conditions are, for some common φ_v∈H,

    a_{ve}=κ_{ve} φ_v for all incidences at v,
    Σ_{e∼v} κ_{ve} b_{ve}=α_v φ_v.                                (3)

The operator Q_U acts as -f''_e+V_e f_e on the direct sum H² domain satisfying (3). When θ=0 and κ=1, these are standard δ conditions, with strength α_v. When θ=π/2 and κ=1, these impose common outward derivative and sum of values = -α_v times that derivative. Different incidences may have different rotations.

Use Q_γ for H=C and holonomies γ_e∈T. Let Q_ab be the scalar operator on the maximal abelian cover of G, with the same local edge and vertex data. Its deck group is the abelianization of the free fundamental group of G, hence Z^{b_1(G)}, and is trivial for a tree.

The main theorem is as follows.

**Theorem 1.** For every choice of the foregoing data:

(i) all Q_U are selfadjoint and bounded below by one common real number depending only on the finite scalar edge and vertex data, not on H or U;

(ii) the following inclusion and equality hold:

    σ(Q_U) ⊂ σ(Q_ab) = ⋃_{γ∈T^E} σ(Q_γ);                        (4)

(iii) suppose E∉σ(Q_ab), and suppose U_e lie in a finite von Neumann algebra M acting faithfully and normally on H, with normal tracial state τ. Relative to the identification X_H=X_C⊗H, the projection P_U(E)=1_{(-∞,E)}(Q_U) lies in B(X_C)⊗bar M, and

    (Tr⊗τ)(P_U(E)) = Tr(1_{(-∞,E)}(Q_1)).                          (5)

The trace on the right is the ordinary eigenvalue count with multiplicities of the compact scalar graph with all holonomies identity. In particular a finite cover of degree r has exactly r times the scalar base eigenvalue count below E, and a normal infinite cover has exactly that count as its integrated density of states per fundamental copy of G. No normalization by total metric length is imposed here; if desired, divide both sides by Σ_e l_e.

The discrete input [1, Theorem B] is used in the following precise form. For a finite multigraph with real diagonal entries, strictly positive real edge weights, and arbitrary unitary edge identifications acting between identical Hilbert fibers, the selfadjoint discrete operator has spectrum contained in the union of scalar phase spectra on that graph. Signed nonzero real weights are equivalent after multiplying both edge identifications by the sign. The scalar phase union is the spectrum of the maximal abelian discrete cover. Theorem 1 applies this input only at a single real energy at a time, including after subdivision.

## 2. Selfadjointness and uniform bounds

We prove (i) directly. At a vertex of valence d, first consider scalar endpoint pairs (a,b)∈C^d×C^d. Conditions (3) describe the subspace

    a=κ φ,  κ* b=α φ,

where κ is the nonzero real column of weights and φ∈C. This is a d-dimensional Lagrangian subspace for the skew-Hermitian Green pairing

    ω((a,b),(a',b')) = <b,a'> - <a,b'>.

Indeed, b may range over an affine translate of κ^⊥ for each φ; the pairing vanishes because α is real. Endpoint rotation (2) preserves this pairing incidence by incidence. Thus the subspace in coordinates (u,d) is likewise Lagrangian.

Let W_v be its projection onto the u coordinates, a finite-dimensional subspace of C^d. The vertical kernel {d:(0,d) is allowed} is W_v^⊥: inclusion follows from isotropy and equality from the dimension formula. Consequently there is a well-defined linear map L_v:W_v→W_v given by the projection of d onto W_v for any allowed pair (u,d), and isotropy makes L_v selfadjoint. The allowed pairs are exactly

    u∈W_v,   P_{W_v} d=L_v u.                                     (6)

This finite-dimensional argument tensors verbatim with H. More explicitly, the given scalar finite matrices impose (6) on C^d⊗H, where W_v and its orthogonal complement are tensored with H. Terminal transport in (1) is unitary, so the norms of trace vectors and the operator norm of L_v do not depend on U.

On ⊕_e H¹((0,l_e);H) impose the closed trace condition u_v∈W_v⊗H. On this domain define the symmetric form

    q_U[f] = Σ_e ∫ (||f'_e||²+V_e ||f_e||²) dx
                  + Σ_v <(L_v⊗I)u_v,u_v>.                         (7)

The Hilbert-valued one-dimensional trace estimate, obtained by integrating the fundamental theorem of calculus for the squared norm and then using Cauchy–Schwarz, gives for every ε>0 a constant C_ε depending only on the finite lengths such that

    Σ_{v,e} ||u_{ve}||² ≤ ε Σ_e ||f'_e||² + C_ε Σ_e ||f_e||².

For example, select a point in each edge with norm squared at most its average and bound the variation by 2||f'||_2||f||_2; use Young's inequality. This works for arbitrary H. Therefore (7) is closed, densely defined (compactly supported interior functions are admissible) and uniformly bounded below. The representation theorem defines a selfadjoint operator.

Integration by parts with the outward-into-edge convention (1) yields

    <-f'',g> = ∫ <f',g'> + Σ_{v,e}<d_{ve},u_{ve}(g)>.

Thus (6) gives exactly (7) for an H² function satisfying (3). Conversely, if f is in the form operator domain, interior tests imply its second distributional derivative is L², because V_e is bounded. A Hilbert-valued H¹ function with second derivative L² is H². Every trace vector in W_v⊗H can be realized by H¹ test functions, independently at vertices, using affine functions or endpoint cutoffs on each edge and unitary transport. The boundary pairing then imposes (6). This proves the stated operator domain and (i). For H=C the form embedding into X_C is compact by the finite interval Rellich theorem, hence the scalar graph operators have compact resolvent.

## 3. Removing all exceptional energies by subdivision

A standard separated boundary reduction would exclude an energy E at which some edge has a nontrivial solution with a=0 at both endpoints. We show this restriction is unnecessary.

Fix any real E. On each original edge solve

    -y''+V_e y=E y

with its initial primary condition a_{o,e}=0 and arbitrary nonzero compatible initial data. The solution y_o is real and nonzero. Similarly solve y_t using the terminal primary condition a_{t,e}=0 and nonzero data at the terminal endpoint, with the derivative sign appropriate to that endpoint. The potential is bounded, so the ODE initial-value problem has unique solutions in H², and the solutions and first derivatives are continuous. A nonzero solution cannot have accumulating zeros in the closed interval, since accumulation gives zero value and zero derivative at the limit, contradicting uniqueness. In particular both zero sets are finite. Choose a point c_e∈(0,l_e) where neither y_o nor y_t vanishes.

Insert a degree-two vertex at c_e with θ=0, κ=1 on its two incidences and α=0. It enforces equality of the two values and the sum of the two outward derivatives equal to zero. Concatenating the two H² edge functions is consequently precisely the old H² edge function. Put the original unitary on the second oriented subedge and identity on the first. This is a unitary identification of the old and subdivided operator, with no dependence on spectral type.

For each new subedge, the separated primary-zero condition at the inserted endpoint is Dirichlet. A nonzero solution satisfying the primary-zero original endpoint condition is a multiple of y_o or y_t; that solution is nonzero at c_e. Thus E is not in the spectrum of any new scalar separated-primary-zero operator. The latter are ordinary finite interval selfadjoint operators, including general real Robin or Dirichlet endpoints. Subdivision does not change the fundamental group or maximal abelian metric cover. If arbitrary scalar phases are allowed on both subedges, an elementary unitary scalar gauge at the inserted vertex makes the first subedge phase one and replaces the old edge phase by the product of the two; the differential operator and the endpoint constraints are preserved. Hence the scalar phase union is unchanged.

For the remainder of the proof at the selected E we work on this subdivided graph; it will still be denoted by G. In statements concerning identical original edge data below, the subdivision is not needed away from separated levels.

## 4. Exact fiber-valued boundary reduction

On an oriented subedge, use initial edge coordinates and let the terminal endpoint data be transported back by U_e as in (1). Let Q_e^0 be the scalar interval operator with both primary traces zero. By construction E∈ρ(Q_e^0). The equation

    (-d²/dx²+V_e-E)f=0

has a unique solution with any prescribed pair (a_0,a_1) of primary traces. Indeed the ODE solution space has real dimension two, and the map to the two primary traces has zero kernel, hence is invertible. Write the corresponding solution as P_e(E)(a_0,a_1); its two secondary traces are N_e(E)(a_0,a_1). The 2×2 matrix N_e(E) is real symmetric. For any two scalar homogeneous solutions Green's identity shows that the paired boundary expression in (u,d) vanishes, hence also in (a,b), proving symmetry. Its off-diagonal entry μ_e is nonzero: if a_0=0, a_1=1 and b_0=0, then value and derivative at the initial endpoint are both zero by (2), an impossibility.

All these scalar solution and boundary maps extend to H by tensoring with the identity. Given vertex vector φ=(φ_v)∈H^V, define a homogeneous edge family P_U(E)φ by the prescribed edge-coordinate primary traces

    a_0=κ_{o,e} φ_{o(e)},  a_1=κ_{t,e} U_e φ_{t(e)}.             (8)

Its vertex-coordinate secondary traces satisfy the weighted sum equations exactly when B_U(E)φ=0, where

    [B_U(E)φ]_v =
      (Σ_{e∼v} κ_{ve}² N_{e,vv}(E) - α_v) φ_v
      + Σ_{e:o(e)=v} κ_{o,e}κ_{t,e} μ_e U_e φ_{t(e)}
      + Σ_{e:t(e)=v} κ_{o,e}κ_{t,e} μ_e U_e* φ_{o(e)}.          (9)

Here N_{e,vv} denotes the diagonal entry at the incidence, counted twice for a loop. B_U is bounded selfadjoint. Formula (9) is exactly the admissible discrete class in [1]; the nonzero real off-diagonal coefficients can be made positive by multiplying U_e by their signs.

It is essential that this reduction gives an equivalence of full resolvent sets, not merely of eigenvalues. Let

    R_0(E)=⊕_e (Q_e^0-E)^(-1)⊗I.

It maps X_H boundedly into edge H² spaces, with scalar constants independent of H. For f∈X_H, any solution of (Q_U-E)u=f must be

    u=R_0(E) f + P_U(E)φ.                                        (10)

The weighted secondary trace sums of R_0(E)f define a bounded map J_U(E):X_H→H^V; its primary traces vanish. Equations (3) are therefore equivalent to

    B_U(E)φ = -J_U(E) f.                                        (11)

The map J_U(E) is surjective, with a bounded right inverse. For each vertex choose one incidence; at that edge endpoint prescribe zero primary and secondary trace y_v/κ_{ve} in the vertex coordinate, transported by U_e if terminal. Set all unchosen endpoint traces zero. The rotation (2) gives the required values and derivatives. Smooth endpoint cutoffs realizing these value/derivative pairs can be chosen with disjoint support on an edge even if both endpoints are selected. The resulting H² edge family z belongs to the separated reference domain. Take f=(⊕_e Q_e^0-E)z. Then R_0(E)f=z and J_U(E)f=y. All maps in this construction are bounded for finite graph data.

Also P_U(E) is injective, since its primary traces are (8) and every vertex has at least one incidence with κ nonzero. Therefore if Q_U-E is invertible, (11) and the right inverse of J give surjectivity of B_U(E), while its kernel is zero by (10) with f=0. The bounded inverse theorem applies. Conversely if B_U(E) is invertible, (10)–(11) solve the differential equation uniquely with the admissible domain, and give its bounded inverse. We have proved

    E∈ρ(Q_U)  ⇔  0∈ρ(B_U(E)),                                   (12)

    (Q_U-E)^(-1)=R_0(E)-P_U(E) B_U(E)^(-1) J_U(E).                (13)

There is no finite-dimensional restriction on H in this argument. Moreover P_U and J_U depend continuously in norm on the finitely many holonomies, as shown explicitly by the endpoint transport formulas.

## 5. Spectrum and the maximal abelian cover

By choosing a spanning tree and gauging phases on the tree, scalar phase choices reduce to a torus of dimension b_1(G). The maximal abelian cover, with scalar local conditions, decomposes by Fourier transform on its deck group Z^{b_1(G)} into the scalar operators Q_γ over that torus. One can justify the equality of its spectrum with the scalar phase union without assuming norm-continuous operators on a common differential domain: for each fixed real E, use the subdivision and formulas (9)–(13). If E belongs to none of the scalar spectra, every finite matrix B_γ(E) is invertible; continuity and compactness of the phase torus imply a uniform inverse bound. Integrating (13) therefore gives the resolvent of the cover at E. If E belongs to one scalar spectrum, it is an eigenvalue of that compact scalar graph. For phases approaching the selected phase, its eigenvector can be transported by a continuous edgewise phase gauge which interpolates smoothly along edges and is constant near the endpoints, with value one at the initial and the requisite terminal phase ratio at the terminal endpoint. The transported vector satisfies the new boundary condition, since the gauge is constant near the endpoints; its differential residual at E tends to zero. Thus on a neighborhood of positive Haar measure, there are measurable normalized vectors with uniformly small residual. These give approximate eigenvectors of the direct integral at E. For a tree, the torus is a point and the same assertion is immediate. Therefore the second equality in (4) holds.

Now assume E∈σ(Q_U). By (12), 0∈σ(B_U(E)). The discrete theorem [1, Theorem B] implies that 0 belongs to σ(B_γ(E)) for some scalar phase choice on the subdivided graph. The scalar equivalence (12) and subdivision gauge then imply E∈σ(Q_ab). Every Q_U is selfadjoint, so considering real E suffices. Conversely the entire right-hand side is attained among the allowed holonomies already on H=C, or on any fixed nonzero H by U_e=γ_e I_H. This proves (4), and its optimality as an envelope over arbitrary twists.

A finite or infinite covering graph is a special case: label the sheets over each vertex by one common fiber set and the incidences by edge permutations, giving permutation unitary holonomies on the sheet Hilbert space. Edge lengths, potentials, and local couplings are lifted unchanged. The operator then identifies with Q_U and satisfies the inclusion. This conclusion does not require regularity of the cover.

## 6. Exact trace labels in gaps

Suppose E∉σ(Q_ab). Fix the subdivision for this E. Represent all holonomies in a finite von Neumann algebra M with normal trace τ as in Theorem 1(iii). By bounded Borel functional calculus choose selfadjoint A_e∈M with ||A_e||≤π and exp(iA_e)=U_e. Along the norm-continuous path

    U_e(t)=exp(it A_e),  0≤t≤1,

each B_{U(t)}(E) has spectrum contained in the fixed scalar union of B_γ(E). That union avoids zero by (12) and scalar phase compactness. Thus the matrix inverses remain uniformly bounded, with a positive lower spectral distance independent of t. They belong to matrix algebra M_{|V|}(M) by continuous functional calculus and are norm-continuous in t. Formula (13) then proves norm-continuity of

    R(t)=(Q_{U(t)}-E)^(-1)

in B(X_C)⊗bar M. Indeed R_0(E) is a scalar operator tensored with identity and the P,J maps are finite scalar interval maps tensored with identity or with the appropriate layer of U_e(t); the product in (13) belongs to that von Neumann algebra. This argument also proves membership without reliance on common form domains.

By Section 2 there is m real with Q_{U(t)}≥m for all t. If E≤m, all projections in (5) are zero. Otherwise the negative spectrum of R(t) is contained in

    [-||R(t)||, -1/(E-m)],

and its nonnegative spectrum lies in [0,∞). This follows directly from the spectral map λ↦1/(λ-E) and may also allow zero as a spectral limit of R(t). The separated negative spectral projection is consequently a norm-continuous function of t by continuous functional calculus with a single cutoff function supported below zero and equal to one on the negative interval. It is exactly P_{U(t)}(E) by the spectral theorem and belongs to B(X_C)⊗bar M.

A norm-continuous path of projections in a von Neumann algebra has constant value under any normal semifinite trace: on each sufficiently short parameter interval the projection norm distance is less than one, and then the projections are unitarily conjugate within the algebra. For completeness this last fact follows from the invertible element W=QP+(1-Q)(1-P), satisfying WP=QW and W*W commuting with P; its polar unitary conjugates P to Q. Compactness of [0,1] makes finitely many steps suffice. Here at t=0 the operator is Q_1⊗I, and compact scalar resolvent and uniform lower bound make its count below E finite. Hence

    (Tr⊗τ)(P_{U(1)}(E))=(Tr⊗τ)(P_{U(0)}(E))
                     =Tr(1_{(-∞,E)}(Q_1)).

This is (5). For finite sheet number r, τ can be the normalized matrix trace, so the ordinary eigenvalue count is multiplied by r. For a normal infinite cover its monodromy permutations are represented by regular deck-group unitaries in the corresponding group von Neumann algebra. With the canonical trace given by the diagonal coefficient at the identity, Tr⊗τ of the spectral projection is precisely the usual trace per fundamental copy of the edge Hilbert space. The statement does not require amenability of that group. The method is a differential analogue of the discrete gap-label corollary of [1], not a new discrete gap-label argument.

## 7. Identical-edge geometry: exact one-dimensional envelope and marked flat bands

We now obtain a second consequence of the discrete theorem and distinguish the role of the local metric spectrum. This section concerns the original, unsubdivided graph.

Fix a common length l>0, real bounded potential V(x) on (0,l), the same endpoint rotation θ at every incidence, κ=1, and α_v=α deg(v) for fixed α∈R. Let Q_chain denote the scalar differential operator on the bi-infinite chain of these identical oriented intervals, with this rotation at both endpoints and vertex parameter 2α at every join. Let D_θ be the separated interval operator imposing a_0=a_1=0. Its eigenvalues are real, discrete and simple by separated Sturm–Liouville theory; denote this set by S_θ.

**Theorem 2.** Suppose all vertices of G have degree at least two.

(a) If V(x)=V(l-x) almost everywhere, then

    σ(Q_ab)=σ(Q_chain).                                         (14)

(b) If G has an orientation with exactly as many initializing as terminating incidences at each vertex, keep that orientation for the copies of V (without assuming reflection symmetry). If |E(G)|>|V(G)|, then

    σ(Q_ab)=σ(Q_chain) ∪ S_θ.                                  (15)

Every level of S_θ is an eigenvalue of every scalar phase fiber. Such a level λ lies outside σ(Q_chain) exactly when the two endpoint secondary traces of its real separated eigenfunction have unequal absolute values. Those levels are isolated eigenvalues of the scalar maximal abelian cover, and are flat bands. If |E(G)|=|V(G)|, G is a cycle and σ(Q_ab)=σ(Q_chain), with the usual interpretation of a single loop or a two-edge cycle. 

In (a), all separated-edge levels already belong to the one-dimensional spectrum. Taking V=0, θ=0 and α=0 yields σ(Q_ab)=[0,∞) on every finite connected base graph without leaves. This is a maximal-abelian-cover conclusion, not a statement about the spectrum of each finite cover or each scalar phase.

### 7.1 Nonexceptional energies

At a real energy λ∉S_θ, no subdivision is necessary. Denote the identical 2×2 real symmetric secondary matrix by

    N(λ) = [[m_0(λ), μ(λ)], [μ(λ), m_1(λ)]],    μ(λ)≠0.

In the reflection-symmetric case, reflection x↦l-x preserves the outward derivative convention and rotation, and interchanges the two traces. Thus m_0=m_1=m. In the balanced-orientation case, each vertex has exactly half of each incidence type, so the diagonal sum in (9) is deg(v) times m=(m_0+m_1)/2. Let A_γ be the scalar phase adjacency matrix with every edge weight one and let D be diagonal with entries deg(v); loops are counted twice. Consequently 

    B_γ(λ)= μ(λ) A_γ + (m(λ)-α) D.

Because D is positive definite on the finite vertex space, (12) gives

    λ∈σ(Q_γ) ⇔ (α-m(λ))/μ(λ)∈σ(D^(-1/2) A_γ D^(-1/2)).        (16)

The latter normalized adjacency is similar to the normalized discrete random walk and is precisely the unit-edge-weight no-leaf situation of [1, Theorem A]. That theorem (or its direct formulation for nonnegative probabilities with each incident edge probability at most 1/2) says that the union over scalar phases is the entire interval [-1,1].

The one-dimensional chain has a one-cell Floquet decomposition with one vertex and one oriented loop (the loop represents the translation to the next cell). Its normalized adjacency is the scalar cos t for phase exp(it), hence also has union [-1,1]; its diagonal contribution is 2(m-α). It follows from (16) and the same compact Floquet-resolvent argument as Section 5 that

    λ∈σ(Q_ab) ⇔ |(α-m(λ))/μ(λ)|≤1 ⇔ λ∈σ(Q_chain)                (17)

at every nonexceptional energy. This is the familiar discrete-to-metric preimage mechanism for identical edges, coupled with the new discrete no-leaf theorem. The point here is the exact endpoint and flat-band classification, along with the general rotated boundary setting, not the invention of a spectral preimage formula.

### 7.2 Separated-edge energies

Let λ∈S_θ and let y be a real nonzero eigenfunction of D_θ. Its primary traces vanish and its endpoint secondary traces s_0,s_1 are nonzero: vanishing of both traces at one endpoint forces zero initial data. For any homogeneous solution f of the same ODE, Green's identity with y yields

    s_0 a_0(f)+s_1 a_1(f)=0.                                     (18)

In the one-cell chain fiber at phase γ∈T, the primary traces in edge coordinates are a_0=φ and a_1=γ φ. If |s_0|≠|s_1|, (18) forces φ=0. Then f is a multiple of y, and the remaining condition from (3) is that its coefficient times (s_0+barγ s_1)=0. This, too, forces a zero coefficient. Conversely if |s_0|=|s_1|, choose γ so that s_0+barγ s_1=0 and f=y satisfies all vertex equations with φ=0. Thus

    λ∈σ(Q_chain) ⇔ |s_0|=|s_1|.                               (19)

Here using an exact scalar phase characterization rather than a limiting argument is valid: the union of the one-cell chain fiber spectra is closed in the energy variable, by the subdivision resolvent proof of Section 5.

If V is reflection symmetric, the separated operator is invariant under reflection. Simplicity of its eigenvalue implies y(l-x)=±y(x), giving s_1=±s_0. As G is finite connected without leaves, it contains a cycle; this includes a loop or a cycle formed by two parallel edges. Put a nonzero multiple of y on each of the edges of one such cycle, and zero on all other edges. All primary traces vanish. At each vertex along the cycle exactly two nonzero incident secondary traces must sum to zero in the vertex coordinate. Since |s_0|=|s_1|, one can satisfy these equations with coefficients of equal nonzero absolute value and unit scalar edge phases. To see the closure explicitly, traverse the cycle and choose its vertex data successively: along each edge there is one free phase (its holonomy in the traversal direction or its inverse), and the ratio of its entering and exiting secondary traces has modulus one. Assign the edge phases so that these ratios, including the minus sign imposed at each vertex, multiply to one. One phase is sufficient to enforce the final closure; a single loop uses exactly this phase. Therefore λ belongs to a scalar fiber. Equations (17) and (19) and the occurrence of all S_θ in both spectra prove (14).

In the balanced case with |E(G)|>|V(G)|, put f_e=c_e y on every oriented edge, with independent unknown complex coefficients. All primary traces vanish, and the secondary sum equations become |V(G)| homogeneous linear equations for |E(G)| coefficients. For every scalar phase choice these equations admit a nonzero solution. Thus λ belongs to every scalar phase fiber; this conclusion does not require the orientation balance. Balance was needed only to obtain (17). In the direct integral, measurable fiber eigenvectors exist; for example use the measurable orthogonal projection onto the kernel of the finite continuous secondary matrix and choose the first standard basis column of nonzero norm, on its measurable support. The measurable field yields an eigenfunction of the cover, with infinite multiplicity when the deck group is infinite. If (19) fails, λ lies in the open complement of the closed chain spectrum, and the separated levels are discrete. Equation (15) then makes λ isolated in the maximal abelian spectrum. If |E|=|V| and all degrees are at least two, all degrees must equal two by the handshake identity. The connected graph is a cycle; balance forces consistent traversal orientation. Its maximal abelian cover is exactly the oriented bi-infinite chain with these edge data. This completes Theorem 2.

### 7.3 A concrete isolated marker

The unequal endpoint magnitudes in (19) are not vacuous. Here is an elementary example with standard θ=0 separated Dirichlet conditions, l=π, and piecewise constant real bounded potential

    V(x)=0 for 0<x<π/2,  V(x)=8 for π/2<x<π.

At λ=9 take y(x)=sin(3x)/3 on the first half. Its value and derivative at π/2 are -1/3 and 0. On the second half take y(x)=-(1/3) cos(x-π/2). These match the value and derivative, and y(π)=0. Thus y is an H² separated eigenfunction at λ=9, with outward derivative traces s_0=1 and s_1=-1/3. By (19), 9 is in a gap of the corresponding oriented chain, regardless of α. Take G to be one vertex with two oriented loops, both carrying this potential and length, with vertex parameter 4α. The orientation is balanced, and |E|=2>|V|=1. By (15), 9 is an isolated flat eigenvalue in the maximal abelian quantum graph spectrum. The same proof works for every balanced base graph with edge surplus. No genericity of potentials is asserted.

## 8. Scope and sources

The data in Theorem 1 are arbitrary scalar lengths and bounded real scalar potentials, with arbitrary fiber Hilbert dimension and arbitrary distinct unitary holonomies. The endpoint conditions have the weighted rank-one rotated trace structure (3); arbitrary selfadjoint vertex conditions have not been claimed. The result concerns the exact spectral envelope and trace gap labels and is independent of the spectral type inside that envelope. The gap-label proof uses finite von Neumann algebras with a tracial state and applies to normal covering graphs, not an arbitrary trace constructed on an irregular infinite cover. The discrete input is essential. The spectral containment known for discrete operators is not a corollary of our work in the opposite direction.

[1] Gregory Berkolaiko, Dan S. Borgnia and Matthew Faust, *The maximal abelian cover of a graph has the largest spectrum and, often, no gaps*, arXiv:2612.49153v1, December 30, 2026, Theorems A and B and the gap-labeling Corollary B*. https://arxiv.org/html/2612.49153v1 . Theorem B supplies the discrete containment exactly; Theorem A supplies the no-leaf normalized phase envelope used in (17). Their Corollary B* is the discrete trace/count predecessor. We use these as imported results, not original discoveries.

[2] Konstantin Pankrashkin, *Spectra of Schrödinger operators on equilateral quantum graphs*, arXiv:math-ph/0512090v2, January 5, 2006; Letters in Mathematical Physics 77 (2006), 139–154. https://arxiv.org/abs/math-ph/0512090 . The introduction and main spectral mapping proof explicitly give the spectrum away from the separated Dirichlet levels by a Hill discriminant preimage of a discrete magnetic Laplacian for identical edges, with arbitrary L² real edge potentials and δ conditions. The method of Section 4 and nonsingular equivalence (17) have this classical antecedent. Theorem 2 extends the formulation to the rotated primary and secondary conditions and makes the maximal abelian envelope exact by [1], including the asymmetric endpoint marks. It is not a first equilateral-graph reduction claim.

[3] The earlier repository manuscript *Exact distance SDP and rational gap certificates for maximal abelian spectra*, December 31, 2026, https://github.com/blakestone-x/math/blob/bc91010f808102e8eadc9362443273d80d451c93/Mathematical-Physics/BerkolaikoBorgniaFaust-MaximalAbelianSpectrum-ExactDistanceSDP-RationalGapCertificates-20261231/manuscript.tex . Its Kelvin companion on linear-size constant-cone aggregate Gram compression and short certificates is https://github.com/blakestone-x/math/blob/bc91010f808102e8eadc9362443273d80d451c93/Mathematical-Physics/BerkolaikoBorgniaFaust-MaximalAbelianSpectrum-ExactDistanceSDP-RationalGapCertificates-20261231/Kelvin-Linear-Size-Constant-Cone-Aggregate-Gram-Compression-Short-Certificates-20270101/paper.tex . These concern the finite discrete local Gram problem, not the present differential operator reduction. No discrete polygon or Gram criterion is claimed anew here.

Independent cold mathematical audits by prior and discovery reviewers both reconstructed the complete 32,971-byte proof, including exact primary scope, all-energy subdivision, trace labels and isolated markers; no gap was identified. The director's broad canonical repository scan at immutable main bc91010f808102e8eadc9362443273d80d451c93 found only the earlier distinct discrete manuscripts above; no exact metric continuum overlap. Fresh independent source search from the prior reviewer at 06:07 UTC on January 2, 2027, found no relevant exact maximal-abelian metric graph, unitary holonomy or quantum graph gap-label match in WRS (14,045 records) or AIRR (5,353 records); contemporary exact search returned the discrete [1], the equilateral antecedent [2], and classical abelian quantum-graph Floquet theory, with no exact arbitrary metric-data and rotated-coupling analogue surfaced. This is a bounded scoped search, not an assertion of exhaustive worldwide priority.


Director independently reconstructed the full metric theorem and all stated endpoint cases on January 2, 2027; full canonical own-tree scope checked.
