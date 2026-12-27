# All positive Cauchy–Riemann Robin parameters and all nonnegative-mass quantum-dot boundary angles: strict Faber–Krahn on simply connected smooth planar domains

Candidate extension of the very recent Ammari–Qiu result, explicitly prior-aware. Scope: bounded simply connected C∞ planar domains only. No holes, corners, general C² limiting equality, or negative-mass first-positive Dirac claim.

Primary source: Joaquim Durán, Albert Mas, Tomás Sanz-Perela, J. Funct. Anal. 290 (2026), 111398, DOI 10.1016/j.jfa.2026.111398, latest arXiv2507.18698v2 Feb 17 2026, https://arxiv.org/html/2507.18698v2. Conjecture1.1 asks strict Faber–Krahn for all local quantum-dot boundary angles −π/2<θ<π/2, m≥0; Conjecture1.3 asks the corresponding strict inequality for the ∂bar-Robin Laplacian for every a>0. Theorem2.1 and Corollary2.2 establish equivalence. Their new asymptotic near-zigzag theorems already prove the inequalities for parameter values close enough to endpoints, not all intermediate values.

Mandatory immediate priority: Habib Ammari and Jiayu Qiu arXiv2610.08665v2, Nov 27 2026, https://arxiv.org/html/2610.08665, Theorem1.1 establishes strict Faber–Krahn and simple nonvanishing upper component for every simply connected smooth planar domain with infinite-mass boundary condition and all m≥0. Their Introduction final discussion explicitly raises extension of stream-potential method to other local quantum-dot boundary conditions and mentions multiply connected and nonsmooth domains separately; those are not solved in that preprint. Their Lemmas3.2,3.3,4.1,5.2 and Theorem6.1 supply nearly all analytic and geometric ingredients. The new step below is to continue the first scalar ∂bar-Robin eigenfunction in the fixed-domain Robin parameter a, rather than continue the IMB Dirac first-positive eigenvalue through geometries. This avoids the negative transformed mass spectral-order obstruction and transfers their sharp geometric comparison to every finite a, including the previously uncovered intermediate angles. This is an explicitly dependent extension, not first solution of the massless IMB conjecture or independent proof of Ammari–Qiu's comparison theorem.

Direct current repo searches exact arXiv2507.18698 and 2610.08665 returned zero. Direct clopen registry https://clopen.solutions/OP-00374/ lists Ammari–Qiu v2 as partial (simply connected IMB). Authors' current further results Durán arXiv2605.30228v2 and Durán–Mas–Sanz-Perela arXiv2609.02325 cover geometric bounds and thin convex cases; targeted searches for all-angle Robin extension using Ammari–Qiu revealed no match. Priority provisional; direct live registry searches returned no exact matching all-angle companion and two independent cold checks passed.

## 1. Statement and operator foundations

Let Ω be bounded simply connected with C∞ boundary, A=|Ω|, and D the disc of radius R=sqrt(A/π). For a>0 let μΩ(a) be the first eigenvalue of the scalar ∂bar-Robin problem
    −Δu=μu in Ω,       2 conjugate(ν) ∂bar u + a u=0 on ∂Ω,                 (1)
where ν is the outward unit normal represented as complex number. Here ∂bar=(∂x+i∂y)/2 and ∂=(∂x−i∂y)/2. 
Then μΩ(a) is simple for every a>0, every nonzero associated eigenfunction is nonvanishing on the closure, and
                     μΩ(a)≥μD(a),                                         (2)
strict unless Ω is a disc. Consequently for every m≥0 and θ in the open interval (−π/2,π/2) the source's smallest nonnegative quantum-dot Dirac eigenvalue satisfies its strict Faber–Krahn conjecture within this domain class.

We use DMSP Theorem3.3, citing Durán's ∂bar-Robin operator theory, which gives the positive first eigenvalue, attained Rayleigh quotient
 Q_a(u)=[4∫Ω |∂bar u|²+a∫∂Ω |u|²]/∫Ω|u|²
on the stated form space E(Ω), and continuity and strict increase of μΩ(a) from zero to the first Dirichlet eigenvalue. We do not replace the form domain by H¹. Its operator domain (source before Eq3.6) consists of H¹ functions with ∂bar u∈H¹ and the boundary condition. Thus first eigenfunctions belong to that domain. For every such eigenfunction with μ>0 set
               b=μ/a, k=√μ, v=−2i ∂bar u/a.                               (3)
Then u,v∈H¹, and the equation and trace give precisely
        ∂bar u=i a v/2,       ∂v=i b u/2,        v=iνu on ∂Ω.                (4)
Both a and b are strictly positive for every Robin eigenfunction. Equivalently this spinor solves an IMB Dirac eigenproblem with transformed mass m'=(a−b)/2 and energy λ'=(a+b)/2. In particular λ'>|m'|. Crucially m' may be negative; we never assert (λ',spinor) is the first positive Dirac mode in that case. The first scalar eigenvalue is the quantity tracked throughout.

## 2. Three stream-function facts, all valid for a,b>0

These are the AQ §§3–4 tools, not new. We spell out why the sign m'≥0 is unnecessary once one works with the first scalar eigenvalue.

Given (4), the real vector field represented by i conjugate(u)v is curl-free, since its ∂ derivative is (a|v|²−b|u|²)/2, real. Simple connectedness produces a real stream p with gradient represented by i conjugate(u)v. On the boundary this is −|u|²ν, so p is constant on the connected boundary; normalize p=0 there. Put U=|u|², V=|v|², W=U−ap. Direct differentiation yields
 |∇p|²=UV,      Δp=aV−bU,
 ∂bar W=u conjugate(∂u),    ΔW=4|∂u|²−abU.                                  (5)
All signs depend only on a,b>0.

(i) If u is nonvanishing on the closure, U>0. At an interior critical point of p, V=0, so Δp=−bU<0. There can be no interior minimum; boundary p=0 implies p>0 in Ω. Similarly at a critical point of W, ∂u=0, so ΔW=−abU<0. Thus W≥min_boundary U>0 on the closure.

(ii) AQ Lemma3.2 exact scalar weighted identity: if (1) holds with μ=ab,
  T_{a,μ}(uξ) := 4∫Ω|∂bar(uξ)|² + a∫∂Ω|uξ|² − μ∫Ω|uξ|²
               =4∫Ω W|∂bar ξ|² +4a∫Ω p|∂ξ|².                             (6)
This holds for ξ∈H¹ by the product rule and integration by parts against p=0 on the boundary; AQ proof Eqs3.7–3.8 uses only (4). Equivalently subtract real weak equation at test u|ξ|² and integrate the mixed term using conjugate(u)∂bar u=a∂bar p; bounded smooth u,p extend by density of smooth test ξ in H¹. We use (6) only for smooth eigenfunctions ratios, so no hidden substitution of H¹ for the form domain E.

If u nonvanishing is any smooth eigenfunction of (1), compare to a first eigenfunction h, smooth by elliptic regularity in Section3 below. Its quotient ξ=h/u is smooth H¹, so (6) gives nonnegative T_{a,μ}(h)=(μΩ(a)−μ)||h||². Hence μ=μΩ(a). If h has the same eigenvalue, then both weighted derivative terms vanish; W>0 on closure and p>0 in interior imply ξ constant. Thus μ is simple. This directly replaces AQ Lemma3.3's identification of first positive Dirac mode, which would not be valid for negative m'.

(iii) A common spinor zero on the boundary forces p to change sign. This is exactly AQ Lemma4.1 and its proof §§4.1–4.5. The hypothesis λ>m≥0 there supplies positive a,b but the proof uses nothing else about m. To make the transfer explicit: local conformal upper-half-disc chart Ψ with square root h of Ψ', spinor χ1=h(u∘Ψ), χ2=conjugate(h)(v∘Ψ). Then ∂bar χ1=i a |Ψ'|χ2/2, ∂χ2=i b |Ψ'|χ1/2, and χ2=χ1 on the real diameter by the IMB relation. Reflect by interchanging χ1,χ2 at conjugate arguments; this is continuous locally Lipschitz and solves a reflected first-order system with bounded coefficients a|Ψ'| and b|Ψ'| interchanged across the diameter. Exactly as AQ Eq4.5, F=(χ1,conjugate(χ2)) satisfies ∂bar F=B conjugate(F), bounded B. Write this as ∂bar F=C F with bounded rank-one C using C=(B conjugate(F))F*/|F|² off its zeros and C=0 at zeros. The Cauchy–Green fixed-point construction Q=I+T(CQ) in a sufficiently small disc yields invertible Q close to identity, W^{1,r} for all finite r>2. Hence F=QH for holomorphic H. At a common zero, H has finite order n≥1 (otherwise the spinor identically vanishes by unique continuation); the leading terms on the upper chart are χ1=α z^n+O(r^{n+1}), χ2=α conjugate(z)^n+O(r^{n+1}), α≠0, using the reflected factorization, smooth Taylor expansion on the closed half-disc and boundary equality. Then 2∂bar(p∘Ψ)=i conjugate(χ1)χ2 leads to
    p∘Ψ(z)=|α|² Im(z^{2n+1})/(2n+1)+O(r^{2n+2}).
This is both positive and negative along suitable rays within the half-disc. Thus p≥0 forbids every boundary common zero. All these details are AQ's prior proof, and it applies literally to (4) with a,b>0 regardless of a−b.

## 3. Fixed-domain continuation in a: global nonvanishing

Fix Ω as above. On any compact parameter interval I⊂(0,∞), the continuous first eigenvalue μΩ(a) is bounded above and below by positive constants. Normalize upper components in L² norm. From the Rayleigh identity, (3) gives ||v||²≤μΩ(a)/a², uniformly bounded on I. The spinor (u,v) belongs to fixed H¹ IMB domain and solves D_0(u,v)=(b u,a v) in the component convention of AQ, where D_0 is the massless Dirac operator with off-diagonal entries −2i∂,−2i∂bar; more explicitly −2i∂v=b u and −2i∂bar u=a v.

The fixed smooth domain and fixed elliptic MIT boundary condition have standard uniform bootstrapping estimates ||ψ||_{H^{s+1}}≤C_s(||D_0ψ||_{H^s}+||ψ||_{L²}) for compatible homogeneous boundary restrictions, valid for arbitrary constant coefficients and smooth boundary. This is the regularity used in AQ Lemma5.2, citing their ref.[18] Theorem3.9, in the more general varying-domain setting. Here coefficients a,b are bounded and spatially constant; induction gives uniform H^s for every s, and by compact Sobolev embedding any sequence a_j→a_* has a subsequence of normalized first eigenfunctions and spinors converging in every C^r to a smooth nonzero normalized first scalar eigenfunction spinor at a_* (use μ continuity). There is no assertion of compactness uniformly as a→0 or ∞.

Let S be the set of a>0 for which μΩ(a) admits a nonvanishing upper ground state on the closure. It is nonempty: choose a sufficiently large that a²≥μΩ(a), possible since μΩ(a)<Dirichlet first eigenvalue. With b=μΩ(a)/a, m'=(a−b)/2≥0, λ'=(a+b)/2. The DMSP ground-state correspondence Proposition3.2 maps precisely the first scalar eigenvalue at the pair (a,μ) to the first nonnegative Dirac eigenvalue with θ=0 for this m', because a=λ'+m'. Therefore by AQ Theorem1.1 the scalar mode is nonvanishing. This seed uses the established recent IMB prior, not an unproved comparison at negative mass.

S is relatively open: at a_0∈S simplicity follows from (6). If parameters outside S approached a_0, choose normalized first eigenfunctions there and use the uniform smooth compactness just proved. A limit is the unique normalized first eigenfunction at a_0 up to phase, with positive minimum modulus on closure. Uniform convergence then gives nonvanishing for large j, a contradiction.

S is relatively closed: let a_j∈S→a_*>0, select normalized first eigenfunctions u_j nonvanishing, and pass to smoothly convergent spinors (u_*,v_*). Stream p_j converge uniformly to p_* with zero boundary normalization (gradient formula (5) and fixed-domain Dirichlet Poincaré, or integrate along fixed finite-length curves); by (i), p_j>0, hence p_*≥0. By (iii) there are no common boundary zeros, and because v_*=iνu_* on the boundary, c_*=min_boundary |u_*|²>0. Pass to limit in W_j≥min_boundary |u_j|² to obtain
                     |u_*|²−a_*p_*≥c_*>0.
Thus u_* is nonvanishing throughout closure. S closed. Since (0,∞) is connected, S=(0,∞). By (ii), all first scalar eigenvalues are simple and every nonzero first eigenfunction is nonvanishing. This is the central new parameter continuation avoiding negative-mass Dirac spectral ordering.

## 4. Sharp all-a disc comparison by AQ's all-latitude theorem

Given a>0 and first eigenfunction u, let b=μΩ(a)/a, k=√μΩ(a), v as before. Define f=√b u, g=√a v, η=g/conjugate(f), and stereographic sphere map
            N=(2Reη,2Imη,1−|η|²)/(1+|η|²).
Smooth to boundary, real analytic in interior by Helmholtz analyticity and nonvanishing u; ∂bar f=ikg/2, ∂g=ikf/2. Direct derivative η_z=ik(|f|²+|g|²)/(2 conjugate(f)²) gives |∇N|²+2J_N=4k² as AQ Eqs6.9–6.12. On the boundary |v|=|u| yields fixed latitude c=(b−a)/(b+a)∈(−1,1). The degree over the northern cap y_3>c is one: η boundary is iν√(a/b) u/conjugate(u), unit normal winds once and phase of u is globally defined by nonvanishing on simply connected Ω. For any target η-value of smaller modulus, homotopy to zero preserves winding, hence degree one. These are exactly AQ Theorem6.1 hypotheses, and that theorem explicitly covers every latitude −1<c<1, not just c≤0 of original nonnegative-mass application.

Therefore k² A≥π x_c², where x_c is the unique solution in (0,j_{0,1}) of J1(x_c)/J0(x_c)=√((1−c)/(1+c))=√(a/b)=a/k. Equality requires Ω a disc. Put x=kR. Then x≥x_c. If x≥j_{0,1}, it already exceeds the unique disk root x_D∈(0,j_{0,1}) solving
                  x_D J1(x_D)/J0(x_D)=aR.                                  (7)
If x<j_{0,1}, monotonicity of J1/J0 on this interval, AQ Lemma2.2, gives x J1(x)/J0(x)≥x a/k=aR. The left side is strictly increasing from zero to infinity; hence x≥x_D. The disk radial eigenfunction u_D=J0(x_D r/R) satisfies (1) and is strictly positive up to boundary. Its eigenvalue x_D²/R² is the scalar first by (6) comparing to first eigenfunction, as detailed in (ii). Thus μΩ(a)=k²≥μD(a). Equality means x=x_D<j_{0,1}, and J1(x_D)/J0(x_D)=a/k forces x_D=x_c, so equality holds in AQ Theorem6.1 and Ω is a disc. Conversely equality on a disc clear.

## 5. All quantum-dot boundary parameters, strictness and scope

Use DMSP Theorem2.1(i) directly for each nonnegative mass m and interior angle θ: for nondisc Ω let a=μΩ^−1(λ_D(θ)²−m²)>0 (existence source by classical Dirichlet Faber–Krahn and positivity/range). Our all-a scalar inequality ensures μΩ(a)>μ_D(a), so λΩ(θ)>λ_D(θ). This is their Conjecture1.1 on the simply connected C∞ class, and the equivalent Conjecture1.3 (all positive Robin parameters) holds on the same class. AQ's IMB case and near-zigzag comparisons already existed and must be credited. What is new is no gap between the endpoint ranges, including arbitrarily negative transformed m' while keeping a,b>0 and the first scalar mode. No claim for genuinely negative physical mass Dirac first-positive spectrum, θ endpoints, multiply connected domains, or extension of strict equality to all nonsmooth domains. The AQ all-latitude geometric comparison is a substantial external mathematical dependency; its validity is not independently re-proved here.
