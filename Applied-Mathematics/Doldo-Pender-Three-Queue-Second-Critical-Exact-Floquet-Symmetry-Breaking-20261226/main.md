# The second critical update period in the Doldo–Pender three-queue fluid model

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `181f3cd3f56ec34772c380d66634d6f786e103e9050c27c2288c52434fd5e098`. 


Independent internal mathematical audits passed, priority provisional. Companion executable exact-arithmetic certificate: check.js. This is a sampled fluid-system theorem, not a measured implementation.

## 1. Original question and exact result

Philip Doldo and Jamol Pender, “Queues with Updating Information: Finding the Amplitude of Oscillations,” International Journal of Bifurcation and Chaos 32 (2022), article 2230006, DOI 10.1142/S0218127422300063; openly accessible primary preprint https://arxiv.org/pdf/2104.13350. Equation (2.1) gives infinite-server fluid choice with periodically refreshed logit queue-length information. Table 4, figures 17–18, and the discussion at PDF indices 26–28 explicitly use three queues, λ=10, μ=θ=1, with all queues oscillating at Δ=3 but one constant queue at Δ=1.5. The first threshold is approximately 0.619. Section 4, PDF index 35, explicitly asks how to compute the second critical value of Δ and why the odd three-queue phenomenon occurs.

Theorem A (all parameter values). Put R=λθ/μ and a=exp(−μΔ). In the actual three-queue model, the nontrivial period-two orbit exchanging two coordinates and keeping the remaining coordinate constant exists exactly when R>3 and Δ>μ⁻¹ log((R+3)/(R−3)). It is unique up to permutation and phase. It is computed by a single strictly increasing scalar equation in d. Its precise strict linear/local exponential stability is characterized by two explicit scalar inequalities, with no simulation or long-run fitting. See equations below.

Theorem B (source's parameters). For R=10, there is exactly one strict-linear-stability transition along the entire nontrivial branch, at μΔ₂ in the certified interval (1.5242943, 1.5242945). The branch is locally exponentially attracting for Δ₁<Δ<Δ₂ and linearly unstable for every Δ>Δ₂; at Δ₂ it has a simple critical multiplier +1 for the two-update map. Moreover it undergoes a supercritical symmetry-breaking bifurcation: for all sufficiently small Δ−Δ₂>0 there exists a pair (up to symmetry/phase) of locally attracting two-update cycles in which the formerly constant third coordinate genuinely oscillates. Thus this is not merely a numerical stability diagnostic. We establish a sharp local onset of the third amplitude. No claim is made about the global basin, the absence of unrelated stable cycles, arbitrary initial states, the full post-onset continuation, the author's higher-dimensional question, or whether every trajectory selects this branch. The term stable below means strict hyperbolic attraction; the critical point is nonhyperbolic.

The published author's fixed-point amplitude equations and first threshold are prior. The new analysis is the constant-third branch, its true Floquet stability, and certified symmetry breaking. Exact internal repository search for 2104.13350 returned zero before work began. Exact-title/author and second-critical searches, and the author publication lists, identified the 2021 preprint, 2022 journal article and Cornell thesis “Delay Differential Equation Models for Queueing Theory” https://ecommons.cornell.edu/entities/publication/3f5ca9c0-1b60-45a3-b757-fc8830a031b0, which retains the open question. General update/continuous-delay literature and separate asymmetric delay analysis are distinct. Prior searches remain provisional, not definitive first-priority proof; current database and direct archive comparison should be checked independently before release.

## 2. Exact update map and swapped branch

Write x_i=θq_i. During the interval [kΔ,(k+1)Δ), arrival routing probabilities p_i(x)=e^(−x_i)/Σ_j e^(−x_j) stay constant at their value at the update. Exact integration gives
    F(x)=a x+K p(x),   K=R(1−a).
Total sum evolves by S↦a S+K, so every periodic orbit has sum R. The sum coordinate contracts by a. Adding a common offset to x does not change p; coordinates on the centered sum-R plane are invariant independently of this contracting common offset. The continuous-time inter-update solution is explicit, hence stability in the sampled system transfers to the actual piecewise fluid trajectory. At a point with p_3=x_3/R, the third coordinate stays constant throughout the entire following update interval, not merely at sampling instants.

Let x=(m−d,m+d,w), m=(R−w)/2, d>0. The swapped branch is F(x)=(m+d,m−d,w). Put
    z=w/R, P=1−z, t=tanh d, D=d/t,
    r=exp((R−3w)/2).
Then
    z=r/(2 cosh d+r),
or equivalently
    log[z/(1−z)]+log(2 cosh d)=R(1−3z)/2.         (1)
For each d≥0 this equation has a unique z∈(0,1/3], since its left-minus-right is strictly increasing from −∞, and at z=1/3 is log cosh d≥0. At d=0, z=1/3; for d>0 it lies strictly below 1/3. Implicit differentiation gives
    z' = − zP t /(1+3R zP/2).                      (2)
Because p_1−p_2=P t, the coordinate difference swap is equivalent to
    b(d):= 2D/P = R(1−a)/(1+a),                   (3)
with b(0)=3. Then
    a=(R−b)/(R+b), μΔ=log[(R+b)/(R−b)].
Conversely these equations directly give F(x)=swap(x). The actual coordinates are strictly positive: solving the two equations for x1,x2 gives x1=K(a p1+p2)/(1−a²), x2=K(p1+a p2)/(1−a²); all p_i>0. Any physical solution has b<R, and hence d<R/2.

We claim b'(d)>0 for all d∈(0,R/2]. Logarithmic differentiation using (2) gives
    b'/b = 1/d−2/sinh(2d)− z t/(1+3RzP/2).      (4)
The function z/[1+3Rz(1−z)/2] is increasing on [0,1/3], so is at most 1/(R+3). For d>0,
    1/d−2/sinh(2d) > tanh(d)/(d+2).
Indeed after multiplying by positive factors, the difference sign is that of
    (d+2)(sinh d cosh d−d)−d sinh²d
      = sinh(2d)−2d−d²+d(1−e^(−2d))/2
      ≥ sinh(2d)−2d−d³ >0,
using e^(−2d)≤1−2d+2d² and sinh(2d)≥2d+4d³/3. For d≤R/2, d+2<R+3, proving (4) positive. Since b(R/2)>R, and (3)'s right side strictly increases from 0 to R, the existence and uniqueness assertion follows, including nonexistence for R≤3.

## 3. Exact Floquet criterion

Let P_swap exchange the first two coordinates, and let M=P_swap∘F; M commutes with F and P_swap. The swapped state is a fixed point of M. Moreover M²=F², so strict stability of F² is precisely strict stability of DM at that state.

Use orthonormal zero-sum basis (1,−1,0)/sqrt(2), (1,1,−2)/sqrt(6). Differentiation gives DF=aI−K(diag(p)−pp^T). With h=P t the covariance entries are C11=(P−h²)/2, C22=3zP/2, C12=sqrt(3)zh/2, since p1−p2=h. Thus DM has matrix
    [ A   H ]
    [−H   B ],
where
    A=−a+(1+a)D(1−P t²),
    B=a−3(1+a)zD,
    H=(1+a)sqrt(3) zD t.
Here K P/2=(1+a)D by (3).

For real two-by-two matrices the Jury/Schur criterion is exactly
    det(I−DM)>0, det(I+DM)>0, 1−det(DM)>0.       (5)
This also follows immediately from the quadratic characteristic polynomial: complex conjugate roots satisfy |λ|²=det, and real roots are inside (−1,1) iff these three tests hold (both roots outside the same end force det≥1, opposite ends force one negative product). Define c=2/(R P) and
    E=(1+c−t²)(1−3zD)+z t²,
    J=1−AB−H².
Expansion shows
    det(I+DM)=(1+a)² D E,                        (6)
    det(I−DM)=(1+a)² D(c+3z) D t (b'/b).         (7)
For (7), divide the expression by (1+a)²D(c+3z); result is
    1−D+D t²(1−zc/(c+3z)),
and zc/(c+3z)=z/(1+3RzP/2). Multiply (4) by Dt to recover it. Thus the first condition (5) is always strict on the physical nontrivial branch. The exact all-parameter strict stability criterion is simply E>0 and J>0.

## 4. Certified unique crossing for R=10

Set R=10. All scalar variables are defined by (1)–(6), no fitted quantities. We provide executable BigInt outward-rounded interval verification of the following finite certificate:

(a) For 0≤d≤0.5, set v=tanh²d. Regard z and D as functions of v; D(v)=atanh(sqrt(v))/sqrt(v)=Σ_{n≥0}v^n/(2n+1), and
    dz/dv=−zP/[2(1−v)(1+15zP)].
For v=0, E=0 and E_v=0 exactly: D(0)=1, D_v(0)=1/3, z(0)=1/3, z_v(0)=−1/39, c(0)=3/10. Substitution gives E_v= (13/10)(3/39−1/3)+1/3 =0. Certificate proves E_vv>0 and J>0 on this range, so E>0 for all d>0 in it.
(b) On [0.5,1], E_d>0 and J>0.
(c) On [1,2.37], E>0 and J>0.
(d) On [2.37,2.38], E_d<0, J>0; E(2.37)>0>E(2.38).
(e) On [2.38,4.19], E<0. Also b(4.19)>10, hence every physical d is <4.19.

The check uses exact intervals with rational endpoints integer multiples of S⁻¹, S=10²⁴. Each operation rounds outward via integer floor and ceiling; reciprocals exclude zero. To enclose exp(x), 0≤x≤10, sum terms through 48 with outward-rounded positive arithmetic; remainder ≤first omitted term/[1−x/50]. For tanh(d) use (exp(2d)−1)/(exp(2d)+1) and monotonic evaluation at interval endpoints. For z at each rational d, an approximate double-precision bisection merely suggests bracket endpoints; the two signs of
    2 cosh(d) z−(1−z)exp(5−15z)
are verified by exact intervals. Strict monotonicity plus (1) certifies the bracket. Fallback exact bisection preserves valid sign brackets even if the next sign interval contains zero. No double-precision comparison is accepted as a proof of a mathematical inequality.

Differentiations for (a) are explicit: write g=zP and use
    z_v=−g/[2(1−v)(1+15g)],
    g_v=z_v(1−2z),
    z_vv=z_v[g_v/(g(1+15g))+1/(1−v)],
    c_v=c z_v/P,
    c_vv=c[z_vv/P+2(z_v/P)²].
Set L=1+c−v, U=1−3zD; then E_vv=L_vv U+2L_v U_v+L U_vv+2z_v+v z_vv. D and its first two derivatives are summed through n=63. On v≤0.22, all positive omitted tails are <10⁻²¹: each first omitted term is bounded by 64² (0.22)⁶² and the subsequent ratio by (65/64)²·0.22<1/4. Code adds 1000 exact grid units (10⁻²¹) to the upper bound. The interval routine explicitly enforces this v range. For (b)–(e) direct use of (2), t'=1−t², D'=(t−d t')/t², c'=c z'/P gives
    E'=(c'−2t t')(1−3zD)−3(1+c−t²)(z'D+zD')+z't²+2zt t'.
Adaptive subdivision proves all signs over each complete closed interval, no gaps; midpoint computed by integer arithmetic, near-zero denominator and unresolved interval cause failure rather than acceptance. The executed exact runs certified 5, 105, 58, 1, 25 accepted leaves respectively, with 9, 209, 115, 1, 49 visited nodes. All exact assertions passed.

By (a)–(e), E has a unique zero d_* in the entire physical range, with E'_d(d_*)<0; J>0 up through d_*. Equation (7) stays positive. From (6) the multiplier −1 is crossed transversely by DM, and all larger d in the physical range have E<0, which forces an eigenvalue <-1 of the real quadratic characteristic polynomial because det(I+DM)<0 and characteristic polynomial tends to +∞ as λ→−∞. Twenty further verified bisections isolate
    2372233562469482421875000/S < d_* <
    2372233572006225585937500/S.
The exact exp inequalities compare ratio (10+b)/(10−b) with exp(1.5242943) and exp(1.5242945). Both pass, establishing the certified delay bracket. At this point trace DM lies in (−1.384886,−1.384884), so the other multiplier lies in (−0.384886,−0.384884), strictly inside the unit disk. The first threshold at R=10 is log(13/7)≈0.619; between it and the second threshold the two nontrivial oscillating queues and the constant third make the source's observed branch.

## 5. Proof of supercritical symmetry breaking

The criterion establishes literal stability loss of the observed branch. We verify a genuine nonlinear transition as well, not merely unstable linearization. Work on the sum-R plane in coordinates d=(x2−x1)/2 and w=x3. At arbitrary nearby state, let z be the smooth softmax third probability, not w/10:
    z=logistic(R/2−3w/2−log(2 cosh d)).
Then the map M=P_swap F is exactly
    M(d,w)= (−a d+(K/2)(1−z)tanh d, a w+K z).
At the critical fixed point its Jacobian L is
    [ A             (3K/4)zP t ]
    [ −K zP t       B          ],
with A,B as in Section 3. Its eigenvalue −1 is simple. Write the upper off-diagonal entry as U>0, lower as V<0. Choose right critical eigenvector f=(1,−(A+1)/U). The left critical eigenvector g is (1,−(A+1)/V) normalized by g·f=1. At criticality the exact identities Lf=−f, g^T L=−g^T hold from det(I+L)=0.

Let B₂ and B₃ denote the second and third derivative multilinear maps of M. Standard local center-manifold/flip theory gives normal form s↦−s+κs³+O(s⁴), at the critical parameter after removing the quadratic term, with
    κ = (1/6)g·B₃(f,f,f)
         + (1/2)g·B₂(f,(I−L)⁻¹ B₂(f,f)).        (8)
For completeness, expand center manifold x=sf+½hs²+O(s³), with g·h=0. The scalar quadratic coefficient is β=½g·B₂(f,f). The order-two invariance equation is (I−L)h=B₂(f,f)−2βf, hence h=(I−L)⁻¹B₂(f,f)−βf. The scalar cubic before removing the quadratic is γ=g·B₃(f,f,f)/6+g·B₂(f,h)/2. Scalar coordinate change eliminating β replaces γ by γ+β², exactly (8).

The exact arithmetic verifies (8) positive with rigorous intervals. For direction (x,y), put l1=−tx−3y/2, l2=−(1−t²)x², l3=2t(1−t²)x³. The derivatives along that direction are
    z1=g0 l1,
    z2=g0[(1−2z)l1²+l2],
    z3=g0[(1−6g0)l1³+3(1−2z)l1 l2+l3],
where g0=zP; t1=(1−t²)x, t2=−2t(1−t²)x², t3=−2(1−t²)(1−3t²)x³. Direct differentiation gives
    B₂((x,y)^2)=(K/2·[P t2−2z1 t1−z2 t], K z2),
    B₃((x,y)^3)=(K/2·[P t3−3z1 t2−3z2 t1−z3 t], K z3).
Mixed B₂(f,h) recovered by polarization. The exact 2×2 inverse of I−L uses positive determinant verified by interval. At the certified d_* interval, exact outward computations give κ∈(1/110,1/100), and the w-component of f is negative, approximately −1.47524. For clarity approximate diagnostic intervals from exact enclosures: κ∈[0.0098242270,0.0098245249], trace L∈[−1.384885061,−1.384885037], f_w∈[−1.475241032,−1.475241015]. The exact comparisons, not printed rounded numbers, are the certificate.

By simple-eigenvalue differentiation of det(I+L)= (1+λ1)(1+λ2), (6) and E'_d<0 show λ1 decreases through −1, while λ2 stays inside the unit disk. The smooth branch parameter d strictly increases with Δ by (3)–(4). Thus the ordinary supercritical flip theorem (equivalently solving the two-cycle equation on the one-dimensional center manifold, with leading second iterate s↦s+2εs−2κs³, where ε=−1−λ1>0) yields a locally attracting M-two-cycle with points x± near the critical fixed point and separation along f of order sqrt(Δ−Δ₂). The second iterate's derivative is 1−4ε+o(ε), strictly inside the unit disk; transverse multiplier remains of magnitude <1. Since f_w≠0, the third coordinates differ. Because M²=F² and P_swap commutes with M, the M-cycle near d>0 gives F-two-cycles x+↔P_swap x− and x−↔P_swap x+, related by the swapping symmetry. They have distinct third endpoints and hence nonzero continuous-time third amplitude. The original oscillating coordinates stay nonconstant by continuity from the critical branch. The decaying common-sum mode and explicit interpolation transfer local attraction to the full three-queue fluid model.

General nontrivial cycle classification, higher-dimensional mechanism and global basins remain open here. This closes the concrete second-critical computation and local onset question illustrated in the original source; no global attractor selection or stochastic queueing theorem is asserted.

## 6. Certificate output

Exact BigInt evaluation completed without unresolved intervals; counts and root bracket are listed in Section 4. The interval normal-form tests positivity, nonzero third direction, and negative trace between −2 and 0, with the exact root relation and other multiplier strictly inside unit circle. Independent internal mathematical audits and exact checker rerun completed before release.
