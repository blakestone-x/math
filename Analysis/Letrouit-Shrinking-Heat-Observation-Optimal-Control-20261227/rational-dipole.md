# Rational shrinking heat intervals: exact scaled dipole optimum for all initial data, strong profile and operator-norm convergence

AI-assisted companion dated 27 December 2026. Independent and complementary internal mathematical audits passed; priority provisional.

## 1. Source and exact statement
Cyril Letrouit, *From internal to pointwise control for the 1D heat equation and minimal control time*, Systems & Control Letters 133 (2019)104549 DOI10.1016/j.sysconle.2019.104549, arXiv2002.02398v1 https://arxiv.org/pdf/2002.02398, printed pp4–5 §1.3: conjecture 2 gives ε^{3/2} lower observability scale, rational eigenmode example, conjecture 3 optimality and subsequence for usual normalized limit. Rational point has infinite minimal time; original Thm2 only says usual ε^{1/2}-cost diverges for inaccessible data. This companion specifies exact larger cost and profile including all data at rational points. Source printed observability convention corrected to standard terminal norm and unsquared observation as in main, consistent with source p6 eigenmode calculation. Direct exact prior searches for Letrouit title/arXiv ID and rational shrinking heat dipole found source, classical Fattorini–Russell biorthogonals/point and boundary control, no exact scaled rational profile result. This priority screen remains incomplete, no first claim.

Fix reduced x0=p/q∈(0,1); hence q≥2. Let I={n≥1:q|n}, P_I orthogonal projection onto span of Dirichlet modes φ_n=√2 sin(nπx), λ_n=π²n². Fix any T>0. For u0∈L²(0,1), let physical fε∈L²((0,T)×(x0−ε,x0+ε)) be unique minimum-norm real (or complex consistently) null-control. Define H=L²((0,T)×(-1,1),dt dz/2). For u=P_Iu0 define f_d as unique minimum L²(0,T) function satisfying all I modal dipole moment constraints
φ'_n(x0) ∫_0^T e^{-λ_n(T−t)} f_d(t)dt = −e^{-λ_n T}⟨u,φ_n⟩, n∈I.                      (1)
This is derivative observation dual / distributional forcing −f_d δ'_{x0} projected onto I; it is not an assertion of L² well-posedness for arbitrary unprojected derivative point forcing. Since |φ'_n(x0)|=√2 nπ on I, existence and bounded linear minimum map for every u follow from source Fattorini–Russell q_n with ||q_n||≤C_T e^{C_T n}. In fact f_d is an ordinary boundary heat null-control on interval length1/q modulo normalization: set ψ_k=√(2q)sin(kqπs), isometric identification u_{qk} as its coefficients. If p even, ψ'_k(0)=√q φ'_{qk}(x0), use Dirichlet control boundary at left with value f_d/√q; if p odd, ψ'_k(1/q)=√q φ'_{qk}(x0), use right boundary value −f_d/√q (integration by parts gives right sign minus); the other endpoint held zero. Boundary moment interpretation is sufficient throughout.

Theorem: for every u0 and T>0,
2 ε² fε(t,x0+ε z) → 3 z f_d(t) strongly in H.                    (2)
Moreover this holds in operator norm from L²(0,1) to H for the linear minimum-control maps. In particular
√2 ε^{3/2} ||fε||_{L²(dt dx)} → √3 ||f_d||_{L²(dt)},               (3)
uniformly on ||u0||≤1. If P_Iu0≠0, then f_d≠0 and exact ε^{-3/2} cost coefficient follows. If P_Iu0=0, dipole limit zero; such datum is actually ordinary point-controllable at every T>0 since |sin(nπp/q)|≥sin(π/q)>0 off I and FR series converges. Hence ordinary ε^{-1/2} scale and point profile from all-T companion apply. This gives complete two-scale cost/profile classification for each fixed rational-point datum. No claim of residual subleading monopole term for mixed nodal+non-nodal data.

## 2. Terminal image compactness and convergence

Write Jε a(t,z)=S_t a(x0+εz) for Dirichlet heat semigroup. Source FR time dual q_n real functions satisfying ∫_0^T q_n e^{-λ_m t}=δ_{nm} and exponential norm. Main elementary local norm Mε,n=||φ_n(x0+εz)||_{L²(dz/2)}≥cε uniformly. Define Eε=closure ran(Jε) in H (same for Jε/ε) and compact linear terminal map Kε:Eε→L², Kε(Jεa/ε)=S_Ta. This is well-defined via time extraction and continuity:
|a_n| Mε,n/ε≤C e^{Cn} ||Jεa/ε||, so ||Kε|| uniformly bounded and all norm-unit terminal images have a common square-summable tail envelope |(Kεy)_n|≤C e^{-λ_nT+Cn}. Injectivity of observed coefficients follows same bound for each mode. This applies by continuous extension from initial data observers.

Define E_I=closed linear span of e^{-λ_n t}, n∈I, in L²(0,T), and L_d:E_I→L²(0,1) by
(L_dp)_n=e^{-λ_nT}⟨q_n,p⟩/φ'_n(x0) for n∈I, zero otherwise.
It is compact, by square-summable coefficient envelope, and equals S_Ta on derivative observations J^d a=Σ_{n∈I} a_n φ'_n(x0)e^{-λ_n t} for finite nodal sequences. Finite such observations span all finite I exponentials. Equation (1) says f_d(T−t)=−L_d^* u0(t) in E_I, the minimum Riesz representative, because extending by E_I⊥ can only increase norm.

We prove Hausdorff convergence in L² of compact sets
Kε(unit ball Eε) → √3 L_d(unit ball E_I).                        (4)
Compactness of each image follows weak compactness of Hilbert unit ball and compact map; common tail envelope gives relative compactness of union.

Outer inclusion asymptotic: given ε_j→0 and unit observations y_j=Jε_j a_j/ε_j (by density, after arbitrarily small errors/rescaling suffice for general unit vectors), pass to weak y_j⇀y in H and strong Kε_j y_j→v in L² by envelope. Then fixed coefficients a_{j,n}→a_n=e^{λ_nT}v_n; for n∉I, Mε,n→|φ_n(x0)|>0 while extraction gives |a_{j,n}|≤Cε_j e^{Cn}/Mε_j,n, so a_n=0. Define p_j(t)=3 avg_z z y_j(t,z), where avg integrates dz/2. Then ||p_j||≤√3 and weak p_j⇀p=3avg_z z y. For all n, coefficient b_{j,n}=a_{j,n} 3avg_z z φ_n(x0+ε_j z)/ε_j obeys |b_{j,n}|≤√3 C e^{Cn} by Cauchy–Schwarz and extraction; for fixed n, b_{j,n}→a_n φ'_n(x0). For t≥h>0 uniform convergence of exponentials by envelope implies p_j→Σ_{n∈I} a_n φ'_n(x0)e^{-λ_n t} uniformly there. Thus weak p equals this series on t>0. It extends smoothly for t≥T (use same absolutely convergent envelope); shifts p(t+h)→p in L²(0,T) via translation continuity, and fixed shifts are uniform sums of I exponentials. Hence p∈E_I (not assuming dual system complete outside E_I). Finally ⟨q_n,p⟩=a_n φ'_n(x0) by temporal extraction from p_j and weak convergence, giving v=L_dp∈√3 L_d(unit ball E_I). All subsequential outer limits lie in this compact set.

Inner inclusion asymptotic: for every finite nodal a, Jεa/ε→z J^d a strongly in H with norm →||J^da||/√3. Consequently Kε unit image contains approximants of every √3 L_d p with p finite exponential combination, ||p||≤1: choose a_n=p_n/φ'_n and use normalized observation (multiply a by √3, divide by max(1, current norm)). Compactness and finite dense approximation in E_I yield inner distance uniform by finite nets. This proves (4).

## 3. Scaled profile and operator convergence

Time reverse all controls briefly. The constraints for physical fε are ∫ fε(T−t,x) S_t a(x) dxdt=−⟨u0,S_Ta⟩ for finite a, and all a follow density / bounded observation. With Yε(t,z)=2ε² fε(T−t,x0+εz), constraints read ⟨Yε,Jεa/ε⟩_H=−⟨u0,S_Ta⟩. Thus unique minimum Yε=−Kε^*u0∈Eε. Hausdorff convergence (4) implies uniform cost convergence
||Yε||_H→√3||L_d^*u0||, uniformly ||u0||≤1:
support function of the terminal unit image at u0 equals adjoint norm; difference bounded by Hausdorff distance times ||u0||. In particular Yε bounded.

For any fixed u0, weak limit Y along subsequence satisfies for all finite nodal a,
⟨Y,z J^d a⟩=−⟨u0,S_Ta⟩.
Thus g(t)=avg_z z Y(t,z) is an admissible reversed derivative control; ||g||≥||L_d^*u0|| and ||Y||≥√3||g|| by Cauchy–Schwarz (avg z²=1/3). Weak lower semicontinuity with already-proved norm limit forces both inequalities equality. Unique minimum in E_I gives g=−L_d^*u0; equality in spatial Cauchy–Schwarz implies Y=3z g a.e., also when g=0 by norm0. Hence all subsequences same weak limit and norms converge, yielding full strong convergence in H. Undo time reversal, exactly (2).

To upgrade to operator norm, suppose for contradiction ε_j→0 and ||u_j||≤1 having a fixed positive discrepancy of the two profile maps. Extract a subsequence u_j⇀u. Uniform precompactness of terminal images Kε_j(B_1) gives
||Kε_j^*(u_j−u)||=sup_{v∈Kε_j(B_1)} |⟨u_j−u,v⟩|→0
because a common compact closure permits a finite-net uniform weak pairing bound. Compact L_d gives ||L_d^*(u_j−u)||→0 similarly. Strong convergence for fixed u established above now contradicts discrepancy by triangle inequality. This proves operator norm including all T>0 and arbitrary initial data.

Finally ||Yε||²_H=∫|2ε² fε|² dzdt/2 = 2ε³ ||fε||²_{physical}, while ||3z f_d||²_H=3||f_d||². Therefore (3) and exact constants. f_d=0 iff all nodal u_n=0 by (1); all other datum components are irrelevant at dipole leading order. Ordinary point profile theorem for nodal-free data has separate audited proof. No assertion of strong convergence of unnormalized physical control, all-dimensional point observation, or literal unrestricted arbitrary-control convergence. Classical FR time duals, source arithmetic mechanism, source Thm2 and earlier companion credited. Independent audit required.
