# Joint optimization of steady source and flow under kinetic energy only: complete dimension/Sobolev well-posedness dichotomy

Mathematical manuscript, December 26, 2026, companion to the [prescribed-flow optimal-source theorem](../Thiffeault-Pavliotis-Optimal-Source-Sobolev-Symmetry-20261226/README.md). Two independent internal cold audits passed. No external review, priority guarantee, physical/engineering validation, or extra named open-problem count.

Source context: Thiffeault–Pavliotis, Physica D 237 (2008), 918–929, DOI10.1016/j.physd.2007.11.013; source preprint physics/0703135 §II and §V. Thiffeault review, Nonlinearity 25 (2012), R1–R44, DOI10.1088/0951-7715/25/2/R1, arXiv1105.1101 §§10.1,10.2, Eqs10.1–10.13. These explicitly consider source optimization for a fixed flow and velocity optimization for a fixed source, with kinetic-energy constraint. The theorem here is a **separate joint optimization in that mathematical framework**, not claimed as a named conjecture in the source and not a contradiction to fixed-source efficiency bounds. Classical Sobolev embeddings, critical Fourier concentration and scaling are credited prior methods. The value of the theorem is the exact full dimension/exponent well-posedness classification: an energy-only design with source shape and velocity both free can have infinite formal optimum, even for smooth real fields at fixed diffusivity; the issue is lack of uniform regularity/length scale, not unlimited physical performance.

## 1. Setup and exact theorem

Fix d≥1, torus Ω=(R/2πZ)^d, normalized L² measure dx/(2π)^d, κ>0 and U>0. Other rectangular tori or length choices are equivalent with adjusted constants; the proof is written for the source square/cube scale. Work with smooth real time-independent u divergence free, ||u||₂=U (or ≤U), and smooth real nonzero mean-zero source s. No constraint on source shape or its norm except nonzero mean-zero; the ratio is invariant under nonzero scalar multiplication of s, so imposing any fixed positive amplitude does not alter the optimum. No additional gradient/enstrophy bound on velocity, and no requirement of zero-mean velocity unless explicitly discussed below.

Let A=−Δ on mean-zero space and B=u·∇. Let θ solve (κA+B)θ=s and θ_diff=κ^-1 A^-1 s, both mean-zero. Define joint optimum

    J_{d,q}(U,κ)=sup_{u smooth, div u=0, ||u||₂=U}
               sup_{s smooth, s≠0, meanzero}
          [ ||A^{q/2}θ_diff||₂ / ||A^{q/2}θ||₂ ].

For any real q, this is a supremum in [1,∞], not assumed attained.

**Theorem.** The joint optimum is finite precisely in the following cases:
* d=1: all q, with exact J_{1,q}=sqrt(1+(U/κ)²).
* d=2: exactly 0<q<2. In this range J_{2,q}≤1+C_q U/κ, with C_q finite independent of U,κ. For example a constant flow supplies J_{2,q}≥sqrt(1+(U/κ)²) under the stated nonzero-mean-allowed velocity class.
* d≥3: no q; J_{d,q}=∞ for every real q.

In d≥2, all infinity constructions have zero-mean velocity; the finite bound remains true for that subclass, although no claim of a constant-flow lower bound within it. The d=1 result assumes nonzero-mean velocity allowed (otherwise the only smooth divergence-free 1D flow is zero). For U=0 all J are identically1, excluded in the theorem. Replacing equality energy by upper-bound energy leaves the classification and 1D value unchanged.

The finite 2D range including q=1 has linear-in-Pe order at high U/κ in this unconstrained velocity class (upper plus constant-flow lower). No claim of its sharp coefficient except d=1. The infinite cases do not require rough velocities: each member of the sequence is smooth and the exact source is admissible. No limit exchanging source or flow smoothness is imposed in the problem.

## 2. Exact operator reduction and tools from the main result

For any fixed smooth u, the prescribed-flow companion proves on complex or real mean-zero L²

    E_q(u,κ)=sup_s (source ratio)=||I+κ^-1K_q(u)||,
    K_q=A^{q/2−1} B A^(−q/2).

This follows by smooth elliptic invertibility and parametrizing f=A^{q/2}θ; both directions range over all smooth mean-zero functions. Each K_q is bounded compact for each individual smooth u. The joint supremum is over these actual norms; no uniform compactness is presumed. In particular a uniform bound on ||K_q|| over ||u||₂=U gives E_q≤1+κ^-1||K_q||; unbounded ||K_q|| gives unbounded E_q by reverse triangle ||I+κ^-1K_q||≥κ^-1||K_q||−1.

Use the previously proved identities, valid separately at each fixed u and κ:

    E_q(u,κ)=E_{2−q}(−u,κ),
    E_1(u,κ)=sqrt(1+κ^-2||K_1(u)||²)≤E_q(u,κ) for all q,
    q↦log E_q(u,κ) convex.

The first is reversed-flow adjoint relation, not false same-flow symmetry. Convexity and the minimum at1 imply E_q≥E_0 for q≤0 and E_q≥E_2 for q≥2, for each fixed u. Proof of this consequence: for q<0, 0 lies strictly between q and1; convex interpolation bounds log E_0 by convex combination of log E_q and log E_1≤log E_0, hence log E_q≥log E_0. Right half identical. All uses of these tools are within the previously verified smooth individual-flow domain. We will independently bound q in (0,1)∪(1,2) so the midpoint finite result needs only log-convexity, no endpoint product estimates.

## 3. d=1 exact and d=2 finite interior range

In one dimension divergence-free u is constant, |u|=U by normalized energy. A and B commute so K_q=A^-1 B independent of q. On Fourier k∈Z\{0}, T_q=I+κ^-1 K_q has multiplier 1+i u/(κ k). Its largest modulus is sqrt(1+(U/κ)²), attained by the first Fourier frequency, realized by real cosine/sine source. This is the 1D formula. Constant flows in higher d with u=U e_1 give the same lower bound, since the mode k=e_1 has multiplier 1+i U/κ (indeed the norm is that value as |u·k|/|k|²≤U).

Now d=2 and smooth f,g mean-zero. Write φ=A^(−q/2) f, ψ=A^(q/2−1) g. Then

    <g,K_q f>=∫ conjugate(ψ) u·∇φ.

Homogeneous Sobolev norms on the fixed mean-zero torus are equivalent to usual Sobolev norms of any real order; A^α powers give the following estimates with dimension/exponent constants. For 1<q<2, ∇φ is in H^{q−1} with norm ≤C||f||₂, and ψ is in H^{2−q} with norm ≤C||g||₂. The two regularities lie strictly in (0,1) and sum to1. The classical finite-exponent 2D Sobolev embedding H^s→L^{2/(1−s)}, 0<s<1, gives

    ||∇φ||_{2/(2−q)} ≤ C_q||f||₂,
    ||ψ||_{2/(q−1)} ≤ C_q||g||₂.

Those exponents' reciprocal sum is (2−q+q−1)/2=1/2, so Hölder with u∈L² gives |<g,K_q f>|≤C_q U||f||||g||. For 0<q<1, shift the derivative by periodic integration by parts and div u=0:

    <g,K_q f>=−∫ φ u·∇conjugate(ψ).

Now φ∈H^q and ∇ψ∈H^{1−q}, norms bounded by f,g respectively, and exponents 2/(1−q),2/q again reciprocal sum1/2. This gives the same bound. All calculations on smooth tests, then density extends the norm bound; no assumption of a well-posed PDE at rough L² velocities is needed, since only smooth u occur in the supremum. The constants may diverge as q→0 or2.

At q=1 one may avoid any critical L∞ Sobolev or Jacobian inequality: interpolate using previous log-convexity at q=1/2,3/2,

    E_1≤sqrt(E_{1/2} E_{3/2})≤1+C_1 U/κ,

where C_1 is the larger of the finite constants at these exponents. Thus the whole open interval (0,2) is uniformly bounded. The argument does not assert an H¹→L∞ endpoint embedding.

## 4. d≥3: divergence already at the midpoint, with localized smooth divergence-free fields

Use a coordinate chart around 0 in the periodic torus and a fixed smooth compactly supported cutoff χ on unit ball in R^d equal to1 on B_(1/2). Define

    w(z)=(∂_2(z_2 χ(z)), −∂_1(z_2 χ(z)), 0,...,0).

It is smooth compactly supported divergence free in every d≥2, with w=e_1 on B_(1/2), and each integral ∫w_j=0 by derivative structure. Fix smooth real η≥0, nonzero supported in B_(1/4), and smooth compactly supported φ with φ(z)=z_1 on B_(1/2). Thus

    I=∫ η(z) w(z)·∇φ(z) dz=∫η dz>0.

For sufficiently small r>0, define on torus the localized functions (zero extension in the remaining chart):

    u_r(x)= c_u r^(−d/2) w(x/r),
    θ_r^raw(x)= c_φ r^(1−d/2) φ(x/r),
    ζ_r^raw(x)= c_η r^(1−d/2) η(x/r),

where constants fixed positive make ||u_r||₂=U and ||∇θ_r^raw||₂=||∇ζ_r^raw||₂=1. Explicitly c_u=U(2π)^(d/2)/||w||_{L²(R^d)}, c_φ=(2π)^(d/2)/||∇φ||_L² and c_η analogous. Scaling of each normalized integral shows these are independent of r and exact, and u_r remains divergence-free, mean-zero. Subtract spatial means from θ_r^raw and ζ_r^raw to produce θ_r,ζ_r. This preserves both gradient norms and the advection bilinear form because ∫u_r·∇θ_r=0 and the other scalar mean disappears upon differentiation.

Set f_r=A^(1/2) θ_r and g_r=A^(1/2) ζ_r. Both smooth real mean-zero with ||f_r||₂=||g_r||₂=1. At the midpoint

    <g_r,K_1(u_r) f_r>=<ζ_r,B_r θ_r>
     = (2π)^(-d) c_u c_φ c_η I r^(1−d/2).

For d>2 the right side→+∞. Thus K_1 norms unbounded at fixed U and E_1= sqrt(1+κ^-2||K_1||²) unbounded. The universal individual-flow minimum then gives infinite J_{d,q} for every q, not merely a neighborhood of the midpoint. This is a smooth localized concentration construction, no fractional-power scaling approximation required because the midpoint test reduces exactly to the H¹-gradient form.

## 5. d=2: logarithmic critical endpoint unboundedness at q=0, then q=2 and all exterior exponents

We give an explicit Fourier gradient concentration sequence with a ball of controlled sign, rather than relying only on failure of a Sobolev embedding. Use the 2π-square normalized Fourier basis. For integer N≥2 put

    L_N={(n,m):1≤n≤N, −n≤m≤n},   S_N=Σ_(n,m)∈L_N n²/(n²+m²)².

Since n²+m²≤2n², S_N≥Σ_(n=1)^N (2n+1)/(4n²)≥(1/2)Σ 1/n→∞ at least logarithmically. It is also O(log N) by the opposite bound n²+m²≥n² (not needed for divergence). Define real smooth mean-zero

    θ_N(x,y)= sqrt(2/S_N) Σ_(n,m)∈L_N [n/(n²+m²)²] sin(nx+my),
    f_N=A θ_N.

All sine modes are mutually orthogonal in normalized L² because they are distinct and no negatives occur (n>0); each has norm squared1/2. Hence ||f_N||₂²=(2/S_N)(1/2) Σ n²/(n²+m²)²=1 exactly. On the Euclidean ball |(x,y)|≤1/(4N) about zero in the chart, every |nx+my|≤sqrt2/4<π/3, and cos≥1/2. Therefore

    ∂_x θ_N(x,y)=sqrt(2/S_N) Σ n²/(n²+m²)² cos(nx+my)
                 ≥sqrt(S_N/2).

This is a uniformly positive directional gradient on the whole specified ball, not merely at its center.

Use the same local divergence-free w in d=2 as above, w=e_1 on B_(1/2). Let r_N=1/(4N) and u_N(x)=U (2π) r_N^-1 w(x/r_N)/||w||_{L²(R²)}, localized smoothly in fundamental chart. Then exact normalized energy ||u_N||₂=U, zero mean, and on B_(r_N/2) this field is precisely positive constant in the first coordinate. The fraction of its L² energy in this core is the fixed number |B_(1/2)|/||w||²_L²>0. Thus, using f_N=A θ_N and K_0* = −B A^-1,

    ||K_0(u_N)|| = ||K_0(u_N)*||
       ≥||B_N A^-1 f_N||₂=||u_N·∇θ_N||₂
       ≥U sqrt(|B_(1/2)|/||w||²_L²) sqrt(S_N/2) →∞.

There is no cancellation by transverse derivatives in the core, where u_N has exactly one nonzero coordinate, and the full norm squared is at least its core contribution. Hence E_0(u_N,κ)≥κ^-1||K_0(u_N)||−1 diverges for fixed κ,U. Exact reversed-flow symmetry gives E_2(−u_N,κ)=E_0(u_N,κ)→∞ with equally smooth mean-zero velocity. Monotonicity from convexity and midpoint minimum, separately for each u_N or −u_N, gives infinite J for every q≤0 or q≥2. This proves the complete 2D classification, including strict exclusion of both endpoints. No assumption that source itself is a delta or distribution is made; actual optimizing-test sources can be chosen smooth via the operator reduction for every individual flow.

## 6. Prior and interpretation

Thiffeault–Pavliotis primary DOI10.1016/j.physd.2007.11.013 and review DOI10.1088/0951-7715/25/2/R1 directly verified. Their actual source problem freezes u when optimizing source (or vice versa); the review velocity optimization Eq10.11 uses L² kinetic-energy constraint at fixed source. Earlier Thiffeault–Doering–Gibbon, JFM521 (2004) 105–114, DOI10.1017/S0022112004001739, primary abstract explicitly states the equivalent diffusivity bound depends on shape of both source and advecting field; no conflict. Related Doering–Thiffeault PRE74 025301 (2006), DOI10.1103/PhysRevE.74.025301, and Shaw–Thiffeault–Doering Physica D231 (2007) 143–164, treat steady-source efficiencies under statistical velocity assumptions and particular saturation examples. Their fixed-source, shape-dependent or homogeneous/isotropic bounds are not claimed new or contradicted here. The present support of concentrated deterministic velocities is neither statistically homogeneous nor uniform in regularity. Conventional targeted searches of primary literature for joint source/velocity optimum and unbounded energy-only Sobolev efficiency did not find the exact full phase diagram (not exhaustive). Specialist priority check incomplete; no exclusive novelty claim. Main source IDs exact repo zero before study; this is a follow-on in the same program and not a second named solution.

The result mathematically identifies why a joint energy-only design can be ill-posed: the velocity can concentrate around an increasingly sharp favorable gradient with no penalty for decreasing length scale. In d≥3 even the most conservative midpoint norm fails, while 2D interior Sobolev indices remain controlled; endpoints fail at critical logarithmic concentration. In physical engineering, further constraints on source shape, length scales, viscosity/enstrophy, flow realizability and boundary conditions would be needed before interpreting optimization values. No claims of a device, finite physically realizable infinite efficiency, fixed-source failure, or arbitrary rough-flow existence. 
