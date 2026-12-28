# Actual finite-time L²-optimal Robin parameter for alternating Schwarz waveform relaxation: exact all fixed iteration short-time laws

Internally audited theorem, 28 December 2026. Two independent cold mathematical reconstructions and director review passed. Source A. Alfonso Rodriguez, M. J. Gander, F. Kwok, *A First Closed-Form Robin Parameter for Optimized Schwarz Waveform Relaxation as a Function of Iteration Count, Overlap, and Time Window Length*, latest arXiv2611.05576v1 (3 Nov 2026), https://arxiv.org/abs/2611.05576 and exact text https://arxiv.org/html/2611.05576v1. Their §2–4 optimizes a valid exponentially weighted Laplace/Fourier upper bound, not the actual truncated time convolution operator norm. Source Theorem7 lines455–469 gives the large ν=nδ²/T optimal majorant parameter p ∼ nδ/T+3/(2δ), with Eq4.6 quartic refining it. The actual optimum differs at a diverging subleading scale, and its contraction is smaller by an additional power of time than that of the majorant-optimized parameter. No claim their bound is incorrect. Their opening of kernel-free methodology and prior short-time kernel work are credited below. The new theorem optimizes the actual induced L² norm for every fixed positive iteration count, exact leading prefactor and localization of all minimizers. Scope continuous half-space waveforms, no discretized speed or commercial implementation claim.

## 1. Exact model and result

For the source two overlapping half-lines (-∞,δ), (0,∞) with overlap δ>0, zero initial error, homogeneous heat equation, identical constant Robin parameter p>0, n full alternating iterations has outgoing Robin-quantity Laplace multiplier, source §3.1 line164,
 F_{l,m,p}(s)=e^{-l√s}[(p−√s)/(p+√s)]^m,
 l=2nδ, m=2n.
Take the principal square root. Let k_p(t) be inverse Laplace kernel and actual interface error operator
 (V_{T,p}g)(t)=∫_0^t k_p(t−s)g(s)ds, 0<t<T.
The worst-case L² contraction is C_T(p)=||V_{T,p}||_{2→2}, not the upper bound obtained by optimizing over Re(s). Arbitrary real L² interface inputs are allowed (smooth compactly supported dense); no special initial waveform. The following applies more abstractly to any fixed integer m≥1, l>0, with m odd corresponding to an odd number of single exchanges up to orientation. Use
 P_m(u)=2^(−m) H_m(u)=∫ e^{-y²}(u−iy)^m dy/√π,
 with H_m the physicists' Hermite polynomial. All roots simple real, P_m'=mP_{m−1}, P_{m+1}=uP_m−(m/2)P_{m−1}. Let Z_m^* be the roots of P_m with minimum absolute derivative J_m=min_{P_m(u)=0}|P_m′(u)|>0. For even m, these are exactly the two roots of smallest absolute value; for odd m the unique central root zero is optimal. Indeed P_m''−2uP_m′+2mP_m=0 implies derivative of (P_m′)²+2mP_m² equals 4u(P_m′)², strictly increasing between positive successive roots; parity handles negative roots.

**Theorem.** Fix l>0,m≥1 while T↓0. Then
 inf_{p>0} C_T(p) ∼ [J_m/(√π l^(m+2))] T^((m+2)/2) exp(−l²/(4T)).   (1)
 For all sufficiently small T an actual minimizing p exists in (0,∞). Every choice p_T attaining relative 1+o(1) optimal value satisfies
 dist(p_T−l/(2T)−(m+2)/(2l), T^(−1/2) Z_m^*)=o(1).           (2)
 Conversely every parameter family in (2) attains relative 1+o(1) optimal value. Branch choice need not converge, and the theorem does not assert both signs are exact minimizers at finite T.
 In source notation m=2n,l=2nδ, let u_n be the smallest positive root of H_{2n}. Then
 p_T = nδ/T ± u_n/√T +(n+1)/(2nδ)+o(1)
 for every asymptotically optimal sequence (sign may vary);
 inf C_T ∼ |H_{2n}'(u_n)| T^(n+1) exp(−n²δ²/T) / [2^(2n)√π(2nδ)^(2n+2)].
 In contrast for every p_T=nδ/T+O(1), including source large-ν quartic solution p∞=nδ/T+3/(2δ)+O(T), its actual contraction is
 C_T(p_T) ∼ |P_{2n}(0)| T^(n+1/2) exp(−n²δ²/T) / [√π (2nδ)^(2n+1)].       (3)
 Thus its actual operator norm divided by optimum diverges like explicit positive constant T^−1/2 (P_{2n}(0) nonzero). This is an optimization-target distinction; the source legitimately minimizes its particular majorant. No uniform n→∞ or joint large-n/short-time claim.

Example n=1,m=2,l=2δ: P_2=u²−1/2, u_1=1/√2, J_2=√2. True finite-window L² minimizers asymptotically p=δ/T±1/√(2T)+1/δ+o(1), and optimum C~√2 T²/(16√π δ⁴) e^{-δ²/T}. The upper-bound optimum's actual contraction instead ~T^(3/2)/(16√π δ³) e^{-δ²/T}.

## 2. Exact contour integral

Bromwich inversion with z=√s maps vertical Re s=r>0 to hyperbola Re z=√(r+(Im z)²)>0. Choose r=a_t², a_t=l/(2t). Analyticity of rational factor on Re z>0 permits deforming to z=a_t+i y/√t; on horizontal connections at Im z=Y, Re(tz²−lz)=t(X²−Y²)−lX is convex in X, endpoints give respectively O(1)−tY² and tr−l√(r+Y²), hence connector integrals vanish exponentially after polynomial factors. For p≥0 we use |(p−z)/(p+z)|≤1 on Re z>0, including p=0 and ∞ by limits. Consequently
 k_p(t)=e^{-l²/(4t)} (a_t/(√π√t)) E[(1+iY/(a_t√t)) ((p−a_t−iY/√t)/(p+a_t+iY/√t))^m],      (4)
 where Y has density e^{-y²}/√π. For p=∞ this reduces to the positive Dirichlet heat propagation kernel k_D(t)=l exp(−l²/(4t))/(2√π t^(3/2)); p=0 yields (-1)^m times it. Formula real by symmetry. The same contour yields bound |k_p(t)|≤C (a_t/√t+1/t)e^{-l²/(4t)} uniformly over all p≥0 and small t. This is square-integrable up to t=0 and controls continuity in p, including at infinity.

## 3. Endpoint rescaling and two-term operator limit

Set h=2√T/l, a=l/(2T)=1/(h√T), w=T h²=4T²/l². Inputs are localized at 0 on scale w, outputs near T on scale w. Unitarily rescale input g(w y) and reversed output g(T−w x) by √w onto L²(0,T/w); extend by zero to L²(R_+). Reflection/rescaling preserve norm, so the resulting operator has kernel w k_p(T−w(x+y)) when x,y≥0,x+y<T/w, zero otherwise. It is real symmetric. Different dimensional constants do not affect the actual induced norm.

Write p=a+u/√T, u bounded, and let z0=x+y≥0. In (4) put v=1−h² z0=t/T and
 R_h(u,z0,Y) = [u−h z0/v−iY/√v] / [ (1+1/v)/2 + h(u+iY/√v)/2 ].
 Then the Robin ratio is (h/2) R_h. The complete rescaled kernel divided by
 M_h = h^(m+1) exp(−1/h²)/(2^m√π)
 is exactly, for z0<h^-2,
 L_h(u;x,y)=v^(−3/2) exp(−z0/v) E[(1+i h√v Y) R_h(u,z0,Y)^m],       (5)
 with zero kernel outside. Direct fixed (u,z0,Y) expansion yields
 R_h = (u−iY)−h[z0+(u−iY)(u+iY)/2]+O(h²).
 Thus in Hilbert–Schmidt norm on R_+², uniformly for bounded u,
 L_h(u;x,y) = e^{−z0}[ P_m(u)+h(B_m(u)−z0 P_m′(u)) ]+o(h),        (6)
 where
 B_m(u)=E[(iY−(m/2)(u+iY))(u−iY)^m]
       =(1−m)uP_m(u)−(1−m/2)P_{m+1}(u).
 At a root r, P_{m+1}(r)=−P_m′(r)/2; hence B_m(r)=(1−m/2)P_m′(r)/2.

Here is full uniform integrability/differentiability justification for (6), not a merely formal endpoint saddle. On z0≤1/(2h²), v≥1/2; for all intermediate θ∈[0,h], the corresponding v_θ≥1/2 and the real part of the denominator of R_θ is ≥1/2 for bounded u and small h. All factors in (5) and their first θ derivatives are bounded by C exp(−z0) times a fixed polynomial in 1+z0+|Y|. Indeed inverse powers of v_θ and denominator bounded; θ z0 and θ² z0 are polynomially bounded; derivative of exp(−z0/v_θ) brings at most C z0²; all numerator/denominator derivatives polynomial. Integrate Y Gaussian and use the square integrability of exp(−z0)polynomial on quadrant (cross section of x+y=z0 has length z0). For bounded u, derivative converges uniformly in u for each z0,Y by elementary continuity on compact u intervals. Dominated convergence of difference quotient integrated in θ gives uniform o(h) HS error on this region. On the complement z0∈(1/(2h²),1/h²), use original ratio ≤1 and |1+i h√vY|≤1+h|Y| to obtain
 |L_h(u;x,y)|≤C h^(−m) v^(−3/2) exp(−z0/v).
 For v≤1/2, split exp(−z0/v)≤exp(−z0/2) exp(−1/(8h²v)); the last exponential dominates all powers of h^-1 and v^-1, uniformly. Hence after any fixed negative power of h, HS contribution of this tail is o(1). Outside z0<h^-2 the kernel is zero and limiting Taylor terms are exponentially tiny. This proves (6) exactly as stated.

For u→r fixed root and u=r+h b+o(h), (6) gives L_h/h→P_m′(r) K_c in HS, with
 K_c(x,y)=e^{−x−y}(c−x−y), c=b+(1−m/2)/2.                 (7)
 For a generic fixed u, L_h→P_m(u) e^{-x-y}; operator norm is |P_m(u)|/2. In particular p=a+O(1) means u→0; if m even this proves (3).

## 4. Exact optimizer of the endpoint rank-two kernel

On L²(R_+) the two orthonormal functions φ0=√2 e^-x and φ1=√8(x−1/2)e^-x span the range of K_c. In this basis its real symmetric matrix is
 [[(c−1)/2, −1/4], [−1/4, 0]].
 Indeed ∫e^-2x=1/2, ∫x e^-2x=1/4 and ∫(x−1/2)²e^-2x=1/8. Consequently its operator norm equals (|c−1|+√((c−1)²+1))/4, uniquely minimized at c=1 with value 1/4. All remaining singular values zero. Thus for each root r optimal local offset b=1−(1−m/2)/2=(m+2)/4, and limiting norm is |P_m′(r)|/4 after scaling by M_h h. Since u=√T(p−a), h/√T=2/l, this is exactly the physical offset (m+2)/(2l). Minimizing over roots yields candidate (1),(2).

## 5. Global exclusion of all other parameter scales

It remains necessary to justify optimization over arbitrary positive p, not just postulated saddle scaling. First C_T(p) is continuous on compactified [0,∞] for each T, by (4), the uniform square-integrable t-kernel envelope and dominated convergence in the original L²(0,T)² triangle. At both endpoints p=0,∞, operator norm is Dirichlet one. Endpoint rescaling directly (ratio ±1) gives C_D∼ h e^{-1/h²}/(2√π). It dominates the trial (1) for m≥1 and small T, so a finite interior global minimizer exists.

Consider any asymptotically minimizing parameters, or just any p with C_T(p)=O(M_h h). Suppose some subsequence has |u|=|√T(p−a)|→∞. Put d_h=|(p−a)/(p+a)|∈[0,1]. Then d_h/h→∞, since p/a=1+h u>0 and d_h/h=|u|/(2+h u). On fixed compact z0=x+y (e.g. x,y≤1), set z=a_t+iY/√t. The rational ratio R=(p−z)/(p+z) differs from R0=(p−a)/(p+a) by
 |R−R0|≤2p|z−a|/[(p+a)|p+z|]≤C h(1+|Y|),
 uniformly for p≥0, using a_t≥a, t/T→1 and bounded z0. Divide by the nonzero signed real R0. Then R/R0→1 pointwise (uniform on compact z0 and Y), dominated by C(1+|Y|), because d_h/h→∞. Formula (4) consequently implies that after dividing the rescaled kernel by [h e^{-1/h²}/√π] R0^m it tends to e^{-x-y} uniformly on x,y∈[0,1]. Testing against constant functions on this square proves
 C_T(p)≥c h e^{-1/h²} d_h^m.
 Dividing by M_h h gives at least c (d_h/h)^m/h→∞, contradicting the trial. This excludes every unbounded-u sequence, including p→0, p→∞ and any p/a not tending one.

With u bounded, the HS expansion (6) and norm lower bound for rank-one kernel give
 ||L_h||≥ |P_m(u)|/2−C h
 uniformly. Our minimizing sequence has ||L_h||=O(h), so |P_m(u)|=O(h). Real polynomial simple roots imply u=r+h b with r among finitely many roots and b bounded. Passing to subsequences fixing root and limiting b, (7) gives the limiting normalized norm |P_m′(r)| ||K_c||≥J_m/4. The explicit trials attain equality. All subsequential equality cases must have r∈Z_m^* and b→(m+2)/4, since K_c minimizer unique and other derivative values separated. This proves both optimal asymptotic and all relative near-opt parameter localization (2), including variable signs. Inserting M_h h J_m/4 and h=2√T/l gives (1) exactly.

## 6. Prior and scope

Direct source latest arXiv2611.05576v1, §3.1 Eq multiplier and §4 Theorem7; Eq4.6 positive quartic p̃^4=ν²(p̃+1)(p̃+2) has p̃=ν+3/2+O(ν^-1). Their contraction expression is a sharp bound in some senses but text starts from Plancherel upper inequality; this note does not refute theorem about that upper bound. It instead solves true finite-window induced L² optimizer at fixed n in the short-time regime. The actual best parameter depends on a Hermite root at scale 1/√T absent from upper-bound optimization. Not a first answer to the broad original three-decade question under all regimes.

Mandatory prior Yves Courvoisier and Martin J. Gander, *Optimization of Schwarz waveform relaxation over short time windows*, Numer Algorithms64 (2013)221–243 DOI10.1007/s11075-012-9662-y, direct author PDF https://unige.ch/~gander/Preprints/HeatShortTime.pdf. §4.2 pp9–13 already gives the exact all-iteration Hermite inverse Laplace kernel representation. §4.4 p19 (Remark 2 in author preprint; Remark 1, p239 in published version) explicitly notes optimization for n>1 not treated, while its one-iteration optimization concerns L¹ kernel norm (a Young bound in L², actual L∞ induced norm) and partial zero-location cases. It also already establishes p proportional to 1/T in short windows, so neither Hermite appearance in kernel nor 1/T scaling is new. Present derivation uses different parabolic complex contour, exact Hermite cancellation at saddle, rank-two operator limit and global actual L² optimization all fixed iteration counts. No priority claim on elementary Gaussian/Hermite identities, small-time saddle mechanism in general, classical boundary layer rescaling or source two-halfline multiplier.

Current exact arXiv ID 2611.05576 no hit in blakestone-x/math connector search. Direct arXiv full HTML checked latest version and old author PDF checked exact kernel/optimization scope. Conventional queries exact short-time L² optimal waveform, Hermite Robin and combined WRS/Diderot/EvidencePress/certXiv/AIProofWatch source ID found original and old Courvoisier prior; no exact same true-L² operator theorem located. Direct live 28 December specialty gates: WRS 13,646 papers/13,839 versions, no exact source ID or Schwarz waveform relaxation hits; Robin parameter hits inspected and unrelated. Diderot 330 papers no source/title/Robin hits; AI Proof Watch indexed searches no exact match. Priority remains provisional. No all n(T), heterogeneous/bounded subdomain, higher-dimensional discretization, convergence for arbitrary stopping criterion or benchmark claim. No practical performance assertion.