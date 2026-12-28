# Smooth additive perturbations can destroy genuine rho-irregularity: exact half-exponent loss via time-changed Brownian motion

Two independent mathematical audits passed; direct specialist priority searches found no matching genuine-rough counterexample. No external submission or claim of settled priority.

## 1. Exact source, scope, and theorem

R. Catellier and M. Gubinelli, *Averaging along irregular curves and regularisation of ODEs*, Stochastic Processes and their Applications 126 (2016), arXiv:1205.1735v4, https://arxiv.org/html/1205.1735v4, Definition 1.3 (HTML lines127–137), and paragraph preceding Theorem 1.6 (lines156–167), conjecture preservation of (rho,gamma)-irregularity under any smooth additive perturbation. L. Galeati and M. Gubinelli, *Prevalence of rho-irregularity and related properties*, Annales de l'Institut Henri Poincare Probab. Statist., arXiv:2004.00872v2, https://arxiv.org/html/2004.00872v2, §5.3–5.4, especially lines1705–1735, explicitly reiterate this conjecture in the genuinely rough regime delta*=(1−gamma)/rho<1. Their Lemma 83 gives a spatial loss rho−1/(2 beta) under C^beta perturbations with beta>max(1/2,1/(2rho)); they ask whether smoothness removes this loss. The present theorem disproves the conjecture even in its intended genuinely rough regime, and proves that the half-exponent loss cannot uniformly be improved even for affine perturbations for original rho in (1/2,1). Their positive Theorem 85 for the stronger polynomial-phase notion of irregularity is untouched. Their separate time-reparametrization question (Conj79) is not claimed.

For continuous real path x on [0,1] write
 I_x(s,t;xi)=int_s^t exp(i xi x_r) dr.
It is (gamma,rho)-irregular if sup_{xi real,0≤s<t≤1} (1+|xi|)^rho |I_x|/(t−s)^gamma is finite. It is rho-irregular if this holds for some gamma>1/2. This is exactly the source convention, with parameter order reversed between the two papers.

**Theorem.** Fix any a in (0,1). There exists a continuous real path z with z(0)=0 such that, simultaneously:
1. z is rho-irregular for every 0<rho≤a and is not rho-irregular for any rho>a (indeed the Fourier transform of its occupation measure on [0,1] fails O(|xi|^−rho) for every rho>a).
2. For every nonzero real v, x^v(t)=z(t)+vt is rho-irregular for every 0<rho<min(1,a+1/2), and is not rho-irregular for any rho≥min(1,a+1/2).
3. More precisely, for 1/2<gamma<1, x^v is (gamma,rho)-irregular whenever
      0<rho< min(2(1−gamma), a+1−gamma).
   Necessary inequalities are rho≤2(1−gamma) and, when a<1/2, rho≤a+1−gamma. The equality lines in this two-parameter formulation are not classified, except the maximal rho endpoint in assertion 2. For z, the sufficient region rho≤a, rho<2(1−gamma) and necessary region rho≤a, rho≤2(1−gamma) follow by the same argument.
4. An explicit probabilistic construction gives these properties almost surely, simultaneously for all v≠0 and all the stated exponents. Both z and x^v are time-Hölder of every exponent eta<1/2.

In particular, choose a=1/4, gamma=rho=3/5. Then rho<min(4/5,13/20), rho>1/2, delta*=2/3<1, and gamma>1/2, satisfying the later source’s explicit additional rho>1/2 convention. The source starting path x^1 is (gamma,rho)-irregular, but adding the smooth perturbation phi(t)=−t yields z, not even rho-irregular for any gamma>1/2. This is not the trivial smooth-path counterexample outside the intended rough regime. Further, for any starting exponent rho0 in (1/2,1) and any proposed universal loss ell<1/2 (ell≥0), choose a with rho0−1/2<a<min(1/2,rho0−ell). Then x^1 is rho0-irregular and z is not (rho0−ell)-irregular. Thus the loss 1/2 in the source's C^1 theorem is sharp in this whole starting-exponent range, in the sense of the supremum of rho-irregularity exponents (not universal exact endpoint regularity for arbitrary paths).

## 2. Construction and Brownian oscillatory preliminaries

Let B be standard one-dimensional Brownian motion started0. Set N_j=4^j for j≥1 and choose c>0 so that sum_{j≥1} c N_j^−a<1/2. Let
 w(y)=1+sum_{j≥1} c N_j^−a cos(N_j y)=sum_{m in Z} w_m exp(i m y).
Then w_0=1, w_{±N_j}=(c/2)N_j^−a, all other w_m=0. Uniform absolute convergence gives continuous real w, 1/2<w<3/2. Its nonconstant Fourier coefficients have total l1 norm r0<1/2, and for L≥1,
 sum_{|m|≥L} |w_m| ≤ C L^−a.                         (2.1)
This is a geometric series. There is no differentiability requirement for w.

Define A(s)=int_0^s w(B_u)du and C=A^−1. These are strictly increasing bi-Lipschitz continuous clocks, with A in C^1 and C'(t)=1/w(B_{C(t)}). Set z_t=B_{C(t)}. Since C(t) is a bounded stopping time for t≤1, z is a continuous local martingale in the time-changed filtration, with bracket C(t), and d[z]_t=dt/w(z_t). Itô's formula applies to every C^2 bounded test with bounded derivatives; its generator is Lf=f''/(2w). Each clock is bounded by deterministic constants on [0,1], so z and z+vt inherit every Brownian time-Hölder exponent less than 1/2.

We use two elementary Brownian Fourier facts, both with any fixed deterministic horizon U≤2 (or U=2).
- For real eta≠0, Itô on exp(i eta B_s) gives
  int_0^s exp(i eta B_u)du = (2/eta²)(1−exp(i eta B_s)) + (2i/eta)int_0^s exp(i eta B_u)dB_u.
  BDG yields E sup_{s≤2}|int_0^s exp(i eta B_u)du| ≤ C/|eta| for |eta|≥1.
- For any b>0 and 1/2<gamma<1 with b<2(1−gamma), almost surely
  |int_s^t exp(i eta B_u)du|≤C_B (1+|eta|)^−b (t−s)^gamma
  simultaneously for eta real, 0≤s<t≤2.
  This is the Brownian case of Catellier–Gubinelli Theorem1.4 with explicit time exponent, or follows directly: the same Itô decomposition over [s,t], bounded endpoints O(|eta|^−2), martingale O(|eta|^−1+epsilon h^(1/2−epsilon)) uniformly on polynomially fine dyadic frequency grids by the moment and Borel–Cantelli argument in §4 below. Combine with the bound h and interpolate as there. Continuity and |exp(i eta B)−exp(i eta' B)|≤sup|B| |eta−eta'| yield all real eta. Countable exponents and monotonicity give all strict pairs simultaneously. No unproved improved Brownian theorem is needed.

## 3. Exact unshifted phase

For fixed real xi, change variables in the occupation integral:
 I_z(s,t;xi) = sum_m w_m int_{C(s)}^{C(t)} exp(i(xi+m)B_u)du.   (3.1)
Termwise integration is allowed by absolute uniform convergence. Choose b≥rho, b<2(1−gamma). Using the Brownian Fourier bound, the terms |m|≤|xi|/2 contribute at most C (t−s)^gamma (1+|xi|)^−b. The remaining terms contribute at most C(t−s)^gamma |xi|^−a by (2.1) (even the trivial interval bound suffices). Thus if rho≤a and rho<2(1−gamma), z has (gamma,rho)-irregularity. Since a<1, one can choose gamma>1/2 for rho=a. This proves all rho≤a.

At xi=N_j the unique zero frequency in (3.1) for [0,1] is m=−N_j; its contribution is (c/2) N_j^−a C(1). Every other nonzero term satisfies |N_j+m|≥ (3/4)N_j (indeed m=0, ±N_k, k≠j, or m=+N_j), by ratio4 lacunarity. Applying the first Brownian Fourier fact to each term and summing l1 gives
 E sup_{0≤s≤2}|sum_{m≠−N_j} w_m int_0^s exp(i(N_j+m)B_u)du| ≤ C N_j^−1.
For any epsilon in (0,1−a), Markov and geometric N_j imply by Borel–Cantelli that this remainder is O_omega(N_j^−1+epsilon)=o_omega(N_j^−a). Since C(1)≥2/3 deterministically,
 N_j^a I_z(0,1;N_j)→(c/2)C(1)>0 almost surely.          (3.2)
Consequently no rho>a can satisfy the required bound even for this fixed interval. No assumption on absolute continuity of the sample occupation measure is needed.

## 4. Oscillatory resolvent and uniform stochastic bounds

Fix V in a compact subset K of R\{0}, and |xi|≥2. We give estimates uniform over v in K. The two-term split of the operational Fourier forcing is
 f_H(y)=sum_{m:|xi+m|≥|xi|/2} w_m exp(i(xi+m)y),
 f_L(y)=sum_{m:|xi+m|<|xi|/2} w_m exp(i(xi+m)y).
Both have absolutely summable generalized Fourier series over xi+Z. The low part has l1 norm≤C|xi|^−a by (2.1), since all its m satisfy |m|>|xi|/2. The high has l1 norm≤1+r0.

For F=f_H or f_L, solve
 u''/2+i v xi w(y)u=F(y).                             (4.1)
On the Wiener algebra of functions exp(i xi y)sum_{m in Z} u_m exp(i m y) with l1 norm, write R the diagonal multiplier of (partial_y²/2+i v xi)^−1. Its coefficient is (-eta²/2+i v xi)^−1 at eta=xi+m, with
 ||R||≤1/(|v xi|),   ||partial_y R||≤C_K |xi|^−1/2,
 ||partial_y² R||≤2.
Hence u=RF−R(i v xi(w−1)u) has a unique l1 solution by Neumann series: the perturbation has operator norm≤||w−1||_l1=r0<1. Moreover
 ||u||_l1≤(1−r0)^−1 ||RF||_l1,
 ||u'||_l1≤||partial_y RF||_l1+C_K |xi|^1/2 r0 ||u||_l1.
Since the high forcing is on |eta|≥|xi|/2,
 ||u_H||_∞≤C_K |xi|^−2,        ||u'_H||_∞≤C_K |xi|^−1.
For low forcing, using its l1 mass and the full multiplier bounds,
 ||u_L||_∞≤C_K |xi|^−1-a,      ||u'_L||_∞≤C_K |xi|^−1/2-a.       (4.2)
All u are C^2 with bounded derivatives: the equation u=R[F−i v xi(w−1)u] and the bounded second derivative multiplier give absolutely summable differentiated series twice, for each fixed xi,v. Thus (4.1) is pointwise and Itô needs no distributional regularity theorem.

Divide (4.1) by w(y). By time-dependent Itô,
 d(e^{iv xi t}u(z_t))
   = e^{iv xi t} F(z_t)/w(z_t) dt + e^{iv xi t}u'(z_t) dz_t.
For h=t−s let J_H,L(s,t;xi,v)=int_s^t e^{iv xi r} f_H,L(z_r)/w(z_r) dr. Their sum equals I_{x^v}(s,t;xi), since f_H+f_L=w(y)e^{i xi y}. The pathwise absolute deterministic bounds are |J_H|≤C h and |J_L|≤C |xi|^−a h. Their endpoint contributions from Itô are bounded by twice (4.2); their martingales have bracket density bounded by 2||u'||_∞² because w≥1/2. In real and imaginary parts, BDG and Kolmogorov (or GRR) imply for every eta<1/2 and every sufficiently large p, the C^eta seminorm of each martingale divided by its respective deterministic derivative scale in (4.2) has p-th moment bounded uniformly over xi,v. Explicitly choose p with p(1/2−eta)>1, from the increment estimate E|Delta M|^p≤C_p scale^p h^{p/2}; the usual dyadic chaining gives the moment of the Hölder norm for eta<1/2−1/p.

For dyadic bands |xi|∈[2^j,2^{j+1}], take frequency and slope grids of mesh 2^−4j in a slightly enlarged compact K away from zero (finite union of intervals suffices). Joint grid cardinality O_K(2^{9j}). For any epsilon>0 set eta=1/2−epsilon, take p large enough that p epsilon>10 and 1/p<epsilon, and apply Markov, union bound and Borel–Cantelli. Almost surely, for all large j simultaneously at all such grid points and all intervals, the martingale Hölder seminorms are at most O_omega,K,epsilon(2^{j epsilon}) times their derivative scale. The finite exceptional j are harmless because each has a finite grid and finite Hölder constant. Consequently at grid points,
 |J_H| ≤ C_omega min(h, |xi|^−2+|xi|^−1+epsilon h^(1/2−epsilon)),
 |J_L| ≤ C_omega |xi|^−a min(h, |xi|^−1+|xi|^−1/2+epsilon h^(1/2−epsilon)).       (4.3)
The same argument for fixed xi=N_j and a slope grid, with the special split isolating only the single zero shifted mode f_L=(c/2)N_j^−a, is legitimate and included in the countable collection of grids. It gives the high estimate in (4.3) at these xi and all slope grid points. (For N_j the two splits in fact coincide because all other shifted frequencies are ≥3N_j/4.)

We do not require the separate J_H and J_L bounds for all real frequencies near a cutoff where the split jumps. We only extend their sum to all frequencies. Indeed for fixed bounded sample path z and v,v' in a compact set,
 |I_{x^v}(s,t;xi)−I_{x^{v'}}(s,t;xi')|
 ≤ h ( C_omega,K|xi−xi'| + |xi'| |v−v'| ).
This is at most O_omega,K(h 2^−3j) for nearby grid points, negligible compared with h^gamma |xi|^−rho for the stated rho<1 and gamma<1. For the special high remainder at xi=N_j, F is fixed and |F/w| uniformly bounded, so its integral is also Lipschitz in v with bound C h N_j |v−v'|; the high bound at this fixed xi therefore extends to all v in the compact slope band. This avoids any assumption of smoothness of the frequency cutoff. Countable bands K={v:1/k≤|v|≤k} and rational epsilon establish one probability-one event suitable for all slopes and exponents.

## 5. Shifted lower (positive) irregularity result

For h∈(0,1], gamma∈(1/2,1), use min(h,A+B)≤min(h,2A)+min(h,2B). For constant A=|xi|^−d,
 min(h,A)≤ h^gamma |xi|^−d(1−gamma).
For B=|xi|^−e h^eta with eta<gamma, set theta=(1−gamma)/(1−eta)∈(0,1). Then
 min(h,B)≤ h^(1−theta) B^theta = h^gamma |xi|^−e theta.
Applying these to (4.3) with eta=1/2−epsilon yields high exponents
 2(1−gamma), (1−epsilon)(1−gamma)/(1/2+epsilon),
and low exponents
 a+1−gamma, a+(1/2−epsilon)(1−gamma)/(1/2+epsilon).
The second of each pair approaches the first as epsilon↓0. Thus for every strictly smaller rho than min(2(1−gamma),a+1−gamma), choose a sufficiently small epsilon and obtain at all grid frequencies a bound O_omega(h^gamma |xi|^−rho) for I_x. The direct Lipschitz interpolation proves the full real-frequency norm as in §4. Tiny frequencies |xi|≤2 are trivial from |I|≤h. This proves all strict pairs; take countable intermediate rational parameters if needed to make the conclusion simultaneous. For each rho<min(1,a+1/2), there exists gamma>1/2 with those strict inequalities, proving part of the shifted phase.

## 6. Sharp upper exponent for each nonzero slope

First, every time-Hölder path with all exponents eta<1/2 fails (gamma,rho)-irregularity if rho>2(1−gamma). Indeed take [0,h], and xi=c_omega h^−eta where c_omega small enough that |xi(x_t−x_0)|≤1/2 for t≤h. Rotating the phase by exp(−i xi x_0) gives |I_x(0,h;xi)|≥h cos(1/2). Hence the asserted norm forces rho eta≤1−gamma for all eta<1/2. Since our paths are all such Hölder, no gamma>1/2 permits rho≥1.

For a<1/2 we get the sharper restriction from a short resonant interval. Fix compact K away from zero, choose q>0 with q sup_{v in K}|v|≤1/2, let h_j=q/N_j. At xi=N_j, the unique low frequency is m=−N_j with f_L=(c/2)N_j^−a constant. Thus
 Re J_L(0,h_j;N_j,v)
   = (c/2)N_j^−a int_0^{h_j} cos(v N_j r)/w(z_r) dr
   ≥ C_K N_j^−1-a.
This bound is deterministic and uniform over v in K. High term Itô endpoints are O(N_j^−2), and the high martingale estimate in §4 gives
 |J_H(0,h_j;N_j,v)|≤C_omega,K,epsilon N_j^−3/2+2epsilon,
uniformly on K after the fixed-frequency slope interpolation. Choose epsilon<(1/2−a)/2. Then high is o(N_j^−1-a). Consequently |I_{x^v}(0,h_j;N_j)|≥C_K' N_j^−1-a for all sufficiently large j. A (gamma,rho)-irregular bound would require N_j^(rho+gamma−1−a)=O(1), so rho≤a+1−gamma. In particular if gamma>1/2 then rho<a+1/2. The case a≥1/2 already follows from universal Hölder upper bound rho<1. These arguments also handle exact endpoints of the supremal rho-irregularity spectrum. This finishes the theorem.

## 7. Scope and direct priority

Current source primary PDFs/HTML inspected: Catellier–Gubinelli 1205.1735v4 Definition1.3 and introduction before Theorem1.6; Galeati–Gubinelli 2004.00872v2 §5.4 Lemma83, text after its proof, then stronger irregularity Theorem85. The latter text explicitly assumes genuinely rough delta*<1 in §5.3; the stronger exhibited counterexample has delta*=2/3 with (gamma,rho)=(3/5,3/5), satisfying §5.4’s explicit rho>1/2. Their earlier related results in generic/prevalent paths are different and not disputed. The 2024 Galeati–Gerencser *Solution theory of fractional SDEs in complete subcritical regimes*, Forum Math Sigma, DOI10.1017/fms.2024.136 §9, obtains full rho for structured adapted fBm perturbations via stochastic sewing; it explicitly contrasts the deterministic smooth-perturbation problem and half-loss of earlier approaches. No claim that our time-changed Brownian path is fBm, or that this contradicts those structured or strengthened positive theorems.

Conventional searches by exact names and terms smooth additive perturbation conjecture, counterexample rho-irregularity and time change returned the two sources, the later same-author prevalence and adapted-fBm papers, and unrelated work, no exact counterexample found. Live internal repo at indexed main afe94149c71a3270b5a7f62164ec5b55b7de9140 yielded zero results for exact source IDs1205.1735,2004.00872. Live WRS full-text 13,937 PDF versions, 101,173 pages: Catellier Gubinelli irregularity, smooth perturbation irregularity, Galeati Gubinelli additive perturbation, exact IDs1205.1735 and 2004.00872 all returned zero. Project Diderot 330 live papers, searches Catellier, Gubinelli, rho-irregularity, additive perturbation, both source IDs all zero. Luminary 807 entries exact same six queries all zero. This is negative screening, not proof of novel priority. Classical Fourier Wiener algebra, Brownian time change, Itô, BDG/Kolmogorov, geometric lacunarity, and Borel–Cantelli are standard and credited as methods. Contribution is their combined exact source-specific genuine rough counterexample and quantitatively sharp half-exponent loss family. No proof of universal half-loss for every rho beyond the source's stated positive theorem, no endpoint phase claim for arbitrary paths, and no new general stochastic regularization theorem.

## All smooth perturbations and sharp fixed-time loss

[Exact fixed-smooth spectrum](All-Fixed-Smooth-Phase.md): for the constructed time-changed Brownian path, each smooth perturbation is classified by maximal order K of its finite critical points (or any flat point), with exact exponent supremum min(1,a+1/(2K)) in the finite case and the original a in the flat case. [Common full-measure event](All-Smooth-Common-Event.md) upgrades this to all smooth perturbations simultaneously, including sample-selected smooth functions, using deterministic entropy nets. It also proves that the known Gubinelli 2014 fixed-γ positive loss 1−γ is sharp in the stated band. Two independent mathematical audits per companion: [fixed, geometry](Audit-Fixed-Geometry.md), [fixed, prior](Audit-Fixed-Prior.md), [common, geometry](Audit-Common-Geometry.md), [common, prior](Audit-Common-Prior.md). No generic all-path classification or first known positive loss inequality claimed.
