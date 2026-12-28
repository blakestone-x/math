# Smooth shells: parity of local full-form heat coefficients and exact topological positive-mode constants

Two independent mathematical audits passed; separate companion to frozen 7957B `Teo-Casimir-SphericalShell-SectionIV-EvenDimensional-HeatKernel-Constant-Conjecture-Full-Exact-FourBoundaryConditions-MultiplicityPolynomial-ZetaZeros-Review-20261229.md`. Independent reviews passed. The central geometric extension is an explicit all-form-degree Betti formula for the constant term of the **positive coexact** spectral shell difference, with arbitrary topology and any finite Euclidean enclosing ball. Local orientation cancellation, Hodge decomposition, and Mayer–Vietoris are classical, not first discoveries here. No force, device, or existence of full exterior free-energy limit claim.

## 1. Theorem and exact conventions

Let d≥2, B be a closed Euclidean d-ball and M a nonempty compact smooth d-dimensional submanifold of its interior with smooth boundary Σ=∂M. M may be disconnected or have holes; Σ may have arbitrary finitely many components and topology. Let A be the closure of B\M. M, A, B are compact manifolds with smooth boundary (possibly disconnected, disjoint smooth components). On each fix **the same** natural absolute (a) or relative (r) Hodge boundary condition on every boundary component, including the outer boundary of A and B. The Hodge Laplacian Δ_{p,b}=dδ+δd has its standard selfadjoint elliptic realization on p-forms (de Rham differential denoted d in formulas, spatial dimension also d by context).

Absolute BC: i_ν ω=i_ν dω=0. Relative BC: tangential traces j*ω=j*δω=0. The choice of sign of unit normal ν in these conditions is immaterial. These are natural under any Euclidean isometry, including orientation reversal. On scalars they give Neumann and Dirichlet respectively.

Let K_{p,b}^U(t)=Tr exp(−tΔ_{p,b}^U), including zero eigenvalues, and let C_{p,b}^U(t) sum exp(−tλ) **only over positive coexact p-form eigenmodes**, equivalently coclosed p-form positive modes (for p=0 all positive scalar modes). Define shell differences

    K̂_{p,b}=K^M_{p,b}+K^A_{p,b}−K^B_{p,b},
    Ĉ_{p,b}=C^M_{p,b}+C^A_{p,b}−C^B_{p,b}.

Each is a finite combination of compact heat traces. Let B_q=dim H^q(Σ;R), with B_q=0 outside 0≤q≤d−1. Then:

(a) For every 0≤p≤d and every **even heat index n≥0**, the coefficient at t^((n−d)/2) in K̂_{p,b} is zero. This holds for every d, even or odd. All odd-index coefficients are local on Σ and independent of the enclosing radius. The cancellation is for full Hodge traces, not yet zero-mode-subtracted traces.

(b) The same cancellation at even indices holds for Ĉ_{p,b} except possibly n=d. In even spatial dimension d, the exact constant coefficient at n=d for 0≤p≤d−1 is

    Ĉ_{p,a}[t⁰] = − Σ_{q=0}^p (−1)^(p−q) B_q,                 (1)
    Ĉ_{p,r}[t⁰] = − Σ_{q=1}^p (−1)^(p−q) B_{q−1}.             (2)

Empty sum zero. These equal the corresponding finite-enclosure positive-mode spectral zeta differences at s=0. They are independent of radius, shape within fixed topology, and of whether exterior A is connected.

(c) In particular for scalar and Maxwell (positive coclosed one-forms) in even d, the coefficients (Dirichlet, Neumann, perfectly conducting, infinitely permeable) are

    (0, −B₀, −B₀, B₀−B₁).                                  (3)

For a sphere Σ=S^(d−1) and d≥4, B₀=1, B₁=0, reproducing the exact four constants (0,−1,−1,+1) from the source-specific proof. A connected Σ with B₁>0 has a different IP constant; for instance a tubular neighborhood of an embedded circle in R⁴ has Σ=S¹×S², B₁=1, so IP constant 0. The theorem itself is purely spectral and includes d=2, where (3) gives IP=0 for a union of smooth circles; we do not identify that low-dimensional case with Teo's D≥3 electromagnetic Bessel model.

For even d the only local heat term at index n=d cancels and the residual spectral constant is precisely topological. For odd d, n=d is odd and there may be additional local geometric contribution; no topological-only formula is asserted for that constant. In all odd d, index d+1 is even and different from d; hence it vanishes for the positive coexact shell trace, matching the familiar ultraviolet parity cancellation (prior).

## 2. All-degree, all-order normal reversal

We use the standard heat expansion for smooth local mixed boundary conditions, in which full heat coefficients are sums of volume and boundary integrals. Direct primary citation: T. Branson, P. Gilkey, K. Kirsten, D. Vassilevich, *Heat kernel asymptotics with mixed boundary conditions*, Nucl. Phys. B563 (1999), arXiv:hep-th/9906144, https://arxiv.org/pdf/hep-th/9906144 , Lemma3.2(1) printed p.9 (PDF index8): the full coefficient a_n(F,Δ,B) has an interior homogeneous local term of weight n and a boundary sum with νth normal derivative of smearing F multiplying a local weight n−ν−1 invariant. For F=Id, only ν=0 occurs. The same article pp.4–5 explains mixed projectors Π_D,Π_N and Robin endomorphism S; natural Hodge absolute/relative conditions are special smooth mixed local boundary systems. Standard heat coefficient local smooth finite-jet construction (Gilkey, *Invariance Theory, the Heat Equation and the Atiyah–Singer Index Theorem*, and Vassilevich hep-th/0306138 §4–5) applies at every order. These facts are classical.

We give a direct parity derivation to make clear why no unproved sign rule for vector mixed BC is needed. At a fixed point of Σ use Euclidean Cartesian coordinates (x',x_d), x'∈R^(d−1), with point0 and tangent plane x_d=0. Locally Σ is graph x_d=f(x'), f(0)=0, ∇f(0)=0. Choose the interior side as x_d≥f(x'); the opposite side x_d≤f(x') is isometric under x_d→−x_d to the first convention with graph −f. Both absolute and relative BC are natural under this Euclidean reflection. All local metric/operator/boundary jets in any smooth flattened coordinates are smooth functions of finitely many graph derivatives f^(k)(0), k≥2 (the leading Euclidean metric/tangent derivatives of order0,1 are normalized). For example the flattening coordinates (x',r) with x_d=r+f(x') give a smooth pullback metric; unit normal, projections and their derivatives, and Hodge BC coefficients are smooth expressions in the graph derivatives. Thus the boundary scalar **fiber-traced** density of a_n is a smooth universal function P_n of a finite list of graph jets, invariant under orthogonal changes of x'. This is the local construction just cited, with no external background fields or orientation-sensitive projections.

Under spatial dilation by factor L, graph becomes L f(x'/L). Its kth derivative at origin is L^(1−k) f^(k)(0). The boundary local coefficient density scales by L^(1−n), as follows from a_n scaling L^(d−n) and boundary measure scaling L^(d−1), equivalently weight n−1 in Lemma3.2. Let τ=1/L>0. Then

    P_n((τ^(k−1) J_k)_k)=τ^(n−1) P_n((J_k)_k).              (4)

Each graph jet J_k has positive integer weight k−1, and P_n is smooth at the flat graph jet (mixed elliptic Hodge boundary operator remains elliptic there). For n≥1, weighted homogeneity plus this smoothness make P_n a polynomial of weighted degree n−1: Taylor expand at the flat graph to ordinary degree n−1; substituted scaled jets all have O(τ) norm, so remainder O(τ^n). Divide by τ^(n−1); terms of lower weighted degree must vanish identically by comparing powers of τ for each J, terms of higher degree vanish in the limit, and the weighted-degree n−1 portion equals P_n. This argument also handles n=1 (constant). For n=0 there is no boundary term by the expansion theorem. Thus no assumption of a convergent power series in the graph is needed.

Tangent inversion x'→−x' sends each J_k→(−1)^k J_k with no change to the scalar density. The ambient isometry may reverse orientation; the Hodge Laplacian and absolute/relative conditions are nevertheless equivariant (the codifferential can be defined via metric adjoint, independent of choosing orientation). Consequently the invariant polynomial P_n has only monomials with even sum of k over its jet factors; one may average the homogeneous Taylor polynomial under inversion to enforce this representation explicitly. A monomial with r jet factors has weight Σk−r=n−1. With Σk even, r has parity n−1. Switching to the other side replaces every graph jet by −J_k, hence multiplies all these monomials by (−1)^(n−1). Therefore

    P_n(opposite side) = (−1)^(n−1) P_n(original side).      (5)

In particular opposite boundary local densities cancel for all even n. This includes arbitrary p-form mixed projectors because the argument used the fiber trace and naturality of the full Hodge operator, not scalar-only curvature formulas. The graph area density at the base point is 1 in normalized coordinates, and compares the same Euclidean surface element on both sides. If one chooses alternate boundary density conventions differing by tangential total derivatives, their integrals over each closed component are unchanged; the canonical local coefficient from the cited mixed-boundary theorem suffices.

The volume terms of M+A−B cancel identically since the same Euclidean operator is used and M∪A=B up to the measure-zero interface. Outer boundary terms cancel because the same local region/boundary conditions occur for A and B there. The only contribution for any index is on Σ; for even n its two copies cancel by (5). This proves (a). Note the classical prior Eq.(3.65) in Bordag–Mohideen–Mostepanenko already states this sign pattern for boundary coefficients in the standard scalar Casimir discussion: the parity mechanism is not a first claim here.

## 3. Why positive coexact modes produce a nonzero constant

Let z_{p,b}(U)=dim ker Δ_{p,b}^U. Hodge theory with boundary gives z_{p,a}=b_p(U), z_{p,r}=b_p(U,∂U) (de Rham absolute/relative Betti numbers). For each λ>0 the Hodge eigenspaces form an exact de Rham complex, with decomposition in degree p into exact and coexact modes. Indeed d and δ commute with the Laplacian on the relevant Hilbert de Rham complexes; on λ eigenspaces ω=(dδω+δdω)/λ. The two pieces are mutually orthogonal, and d is an isomorphism from positive coexact degree p−1 to exact degree p, inverse δ/λ. This is valid for the absolute complex (maximal extension of d) and relative complex (minimal extension of d), where the associated Hodge Laplacians are precisely the prescribed boundary conditions. There is no harmonic contribution in either positive piece. Thus

    K^U_{p,b}−z_{p,b}(U)=C^U_{p,b}+C^U_{p−1,b},   C^U_{−1,b}=0,
    C^U_{p,b}=Σ_{q=0}^p (−1)^(p−q)(K^U_{q,b}−z_{q,b}(U)).  (6)

In degree0 this gives exactly the positive scalar spectrum. For positive coclosed one-forms it is the spectral Maxwell space: Teo arXiv1304.7557 §II proves PC and IP frequency modes correspond to relative and absolute one-forms; §IV displays the full one-form minus scalar heat combination (16). Formula (6) makes the excluded zero-eigenvalue correction explicit. Omitting it would give incorrect constant coefficients when there are harmonic forms.

Take shell difference of (6). Full K̂ local even heat indices vanish by (a). The correction Σ(−1)^…Δz is a constant in t, so changes only index n=d. In even d only this correction survives in the constant term. A Mellin transform of the positive compact heat traces gives ζ(0) equal to the constant coefficient: after splitting at t=1, negative powers produce simple poles away from s=0, the constant term gives pole 1/s canceled by Γ(s)^−1∼s, and the tail is analytic near zero because there is a strictly positive first eigenvalue for each nonempty positive mode space. This also proves the finite zeta statement.

## 4. Exact topology of all disconnected configurations

Write b_q(U)=dim H_q(U;R), and use tilde to denote the shell combination
    Δb_q=b_q(M)+b_q(A)−b_q(B).

Mayer–Vietoris for B=M∪A can be applied by thickening along the common smooth boundary collars, so intersection deformation retracts to Σ. Since B contractible, for q≥1 the exact sequence has 0→H_q(Σ)→H_q(M)⊕H_q(A)→0. For q=0 it gives
    0→H₀(Σ)→H₀(M)⊕H₀(A)→H₀(B)→0.
There is no requirement that M or A or Σ be connected. Hence in every degree
    Δb_q=B_q.                                               (7)

For absolute BC this is Δz_{q,a}. For relative BC, all pieces compact orientable d-manifolds with boundary, so Poincaré–Lefschetz duality on each component gives z_{q,r}=b_{d−q}(U). Thus
    Δz_{q,r}=B_{d−q}.
In particular Δz_{0,r}=B_d=0. For q≥1, Σ is a closed orientable (d−1)-manifold, possibly disconnected, and its own Poincaré duality gives B_{d−q}=B_{q−1}. Substitution into (6) proves exact formulas (1),(2) including all disconnected cases.

Sphere check: for d≥4, B_0=B_{d−1}=1 and all others zero. Absolute p=1: +1−0=1; relative p=1: −1. Scalar p=0: absolute −1, relative 0. In d=2 all components circles and B₀=B₁, so absolute p=1 gives0 and relative −B₀, also consistent with Hodge-star transfer of coexact 1-form positive spectra to opposite scalar BC. These checks distinguish the exceptional d=2 source scope from the general mathematical theorem.

## 5. Exact prior and honest scope

Mandatory PRIOR: M. Bordag, U. Mohideen, V. M. Mostepanenko, *New developments in the Casimir effect*, Phys. Rep.353 (2001) 1–205, DOI10.1016/S0370-1573(01)00015-1, arXiv:quant-ph/0106045, direct PDF https://arxiv.org/pdf/quant-ph/0106045 p54 Eq.(3.65) states inside/outside sign (−1)^(2n+1) of boundary heat coefficients in their half-index notation. We give a transparent full-Hodge graph-jet proof, but do not claim first normal-reversal parity. Fulling 2003 *Systematics of the relationship between vacuum energy calculations and heat-kernel coefficients*, arXiv:quant-ph/0302117, discusses odd curvature cancellation and even-d divergence. This is standard physics and no new ultraviolet finiteness claim is made. Teo arXiv1304.7557 §II, IV, V already proves natural PC/IP identification for arbitrary smooth cavity, full one-form minus scalar combo, bulk/outer cancellation and opposite-normal lower coefficient cancellation; also states odd-dimensional index D+1 vanishes. Source Teo1305.2240 §IV adds the spherical explicit constant conjecture that the separate algebraic note resolves. Our broader result is an explicit positive-mode all-degree topology formula, rather than those already-known geometric cancellations. Classical Hodge-with-boundary, Poincaré–Lefschetz duality and Mayer–Vietoris fully credited.

Direct related modern literature: Fang–Strohmaier 2022 Ann. Henri Poincaré 23, 1399–1443, DOI10.1007/s00023-021-01119-z, Sect.6 scalar relative trace and local heat kernel jets; Strohmaier/Waters et al. arXiv2111.15331 (published Anal. PDE18 (2025)) relative trace for electromagnetic scattering in R³ with Lipschitz obstacles, related low-energy Betti analysis *Geometric and obstacle scattering at low energy* https://eprints.whiterose.ac.uk/id/eprint/160937/1/resolvents09.pdf. Their scattering framework addresses an unbounded exterior and actual interaction-trace definitions, not claimed here. Dowker arXiv:math/0601334 obtains topological cancellations for coexact middle forms of different spherical/hemispherical geometries. Ordinary and registry exact source gates as in main spherical note; additional specialty searches for Betti heat coefficients/coexact shell/high-temperature topology yielded these prior mechanisms and no matching explicit all-degree finite-ball Betti formula. This is a prior-derived theorem and potentially novel explicit application, provisional only. No claim to first topology in spectral geometry, first Casimir relative trace, or first general parity rule.

Our theorem requires a smooth thin interface, the **same** absolute or relative BC on both sides and outer shell, finite enclosing ball, and positive eigenvalue convention. It gives the exact finite-enclosure zeta combination at zero for even d and no claim that the complete exterior zeta derivative/free-energy limit exists; the local coefficient itself is independent of enclosing radius. In the source's high-temperature asymptotic form when valid, its negative is the coefficient of T log T. No force sign, physical realization, electromagnetic effect of topology beyond this explicitly specified spectral model, or discontinuous topology-change dynamics asserted.
