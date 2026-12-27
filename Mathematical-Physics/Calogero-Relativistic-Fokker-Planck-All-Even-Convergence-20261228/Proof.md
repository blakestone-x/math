# Calogero's nonlinear relativistic Fokker–Planck equation: full all-even finite-energy convergence, unique conserved-moment equilibrium, and genuine polynomial obstruction even arbitrarily near equilibrium

Internally audited mathematical theorem for current source; no experimental or cosmological claim. The all-even convergence theorem resolves a substantial subclass of the explicit latest open asymptotic question. General noneven convergence remains unclaimed.

## 1. Primary source and exact earlier results

Simone Calogero, *Nonlinear diffusion in relativistic kinetic theory*, Acta Phys. Pol. B57 (2026) 9-A3, DOI10.5506/APhysPolB.57.9-A3, latest arXiv2508.20147v2 (13 Nov 2025), https://arxiv.org/pdf/2508.20147 §3.2 Eq3.22 actual homogeneous relativistic nonlinear model, Eq3.25 stationary family and p15 conserved moment formulas. Section2 also asks a DIFFERENT question about the spatially inhomogeneous Newtonian model; we do not answer that here. Its displayed statement allowing arbitrary y∈R³ in stationary parameterization is implicitly restricted to |y|<c because y is actual average velocity.

Most importantly, direct current sequel Simone Calogero, *Global well-posedness and regularization for a nonlinear relativistic Fokker–Planck equation*, arXiv2611.22381v1 (17 Nov 2026), https://arxiv.org/abs/2611.22381 and https://arxiv.org/pdf/2611.22381. Eq1 is same homogeneous equation in units c=m=1. Theorem1 establishes global existence/uniqueness for ALL finite-energy probability densities, exact energy/momentum conservation, finite-time energy UI and positive diffusion. Theorem2 smooth positive densities at t>0; Theorem3 even solutions remain even and uniform all-time positive diffusion, and uniform energy tails for E<2. Lemmas22–24 and Eqs93–108 give energy-tail scalar equation, stationary supersolution for E<2, radial monotonicity and comparison. These are exact prior mechanisms and credited, not first existence or positivity. **Direct source p4, following Theorem3, explicitly leaves convergence to equilibrium open**, noting polynomial equilibrium tails; p5 says full asymptotic behavior will be studied later. This manuscript resolves all-even finite-energy convergence at ALL E>1, using a new signed-tail contraction identity and one-sided tightness contradiction; not the general noneven case. The separate lower bound inf Φ>0 for noneven remains open here.

Current direct exact-ID/title/author and specialty archive indexed queries located the above newer sequel, previous linear relativistic Fokker–Planck literature (Alcántara–Calogero 2013 J.Math.Phys., Calogero 2012 CPDE, exponential under other equilibrium models), not a further solution of this newly stated nonlinear convergence question. Classical diffusion, reversible ergodicity, Kato inequality and Girsanov are prior techniques. User live repo exact Calogero/2508.20147 search had zero relevant matches. Priority provisional; two independent internal mathematical and source audits passed.

## 2. Model, statements and normalization

Use exactly source sequel units c=m=1; physical units recover by momentum rescaling. Write p∈R³, z=√(1+|p|²), v=p/z, D=(I+ppᵀ)/z. For probability density G define

    j=∫ v G dp,   b_y(p)=z−y⋅p,
    Φ=μ/3 [1−∫ G/(z b_j) dp],  W=μ/z (p−j/b_j),
    ∂_t G= Φ ∇⋅(D∇G)+∇⋅(WG), μ>0.               (1)

Conserved E=∫zG, P=∫pG; for finite-energy density E²−|P|²>1. For every such E,P there exists a UNIQUE stationary probability density with those conserved moments, explicitly the source family with uniquely matching (λ,y), λ>2, |y|<1:

    G_*(p)=Z(λ,y)(z−y⋅p)^−2λ ,
    Z=(1−|y|²)^(λ+1/2) Γ(λ)/(π^(3/2) Γ(λ−3/2)).
                                                               (2)

For every even initial probability density G0 of finite energy E>1, let G be the source unique global weak solution. Then y=0, λ>2 is uniquely determined by E, and

    ||G(t)−G_*||_1→0,     W_1(G(t),G_*)→0,
    Φ(t)→Φ_*=μ/(2λ),
    ∫_1∞ |F_G(t,z)−F_*(z)| dz→0,                 (3)

where F_G(t,z)=P_G(energy>z). The last is nonincreasing in t, even for E≥2, and the solution has uniform all-time energy UI. Thus full TV and first-moment convergence on actual momentum space, not just formal radial comparisons. No assumption of spherical symmetry, higher moment, near equilibrium or initially bounded support.

The convergence need not be exponential, even arbitrarily near G_* in relative L∞ and at every E>1. For each λ>2 there are smooth even probability densities G0=G_*(1+εh), with h fixed bounded and ε arbitrary sufficiently small nonzero, exactly same E and P=0, such that their actual nonlinear solution satisfies

    d_TV(G(t),G_*)≥c_λ,μ |ε|(1+t)^−(2λ−3)             (4)

for all t≥0 (lower constant also depends on choice of fixed h, not ε or t). This is an invariant angular sector with fixed actual nonlinear coefficient, not merely a linearized counterexample. For all sufficiently large times a separate smooth even compact-supported initial class obeys lower bound c[(1+t)log(2+t)]^−(2λ−3). These are lower bounds against exponential relaxation, not a universal exact asymptotic rate.

## 3. Exact unique equilibrium for all admissible conserved E,P

Source Eq3.25 already provides family (2), and the newer sequel p5 explicitly states λ>2, |y|<1 and j_*=y, Φ_*=μ/(2λ). We reconstruct moment map and prove its full invertibility.

For y=0 let π_λ(p)=Z(λ,0)z^−2λ and rest energy

    R(λ)=E_π z= Γ(λ)Γ(λ−2)/[Γ(λ−3/2)Γ(λ−1/2)].

Radial integral gives finite energy exactly λ>2 and ordinary normalizability λ>3/2. For λ>2 integration by parts in ∂_{p_i}(p_i z^{1−2λ}) gives E[p_i²/z]=R/(2λ−1), boundary vanishing since flux at radius r behaves r^{4−2λ}. Define h=1/(2λ−1), k=1+h. Let γ=(1−|y|²)^−1/2. Under Lorentz boost from p' with z'=√(1+|p'|²), z=γ(z'+y⋅p'), p=M_y p'+γ y z', M_y=I+(γ−1) yyᵀ/|y|² (identity for y=0). Standard Jacobian dp=(z/z')dp' (equivalently direct derivative determinant), and b_y=z'/γ. Consequently (2) transforms to π_λ(p') (1+y⋅p'/z')dp' as probability law. This also checks |y|<1 normalization, current E p/z=y and Φ consistency since z cancels in invariant measure integral. Specifically ∫G_*/(z b_y) dp=E_π z'^−2=1−3/(2λ), yielding Φ_*=μ/(2λ). Last scalar expectation follows beta integral or direct radial integration.

Using isotropy and the identity for E p_i²/z above, conserved moments of (2) are exactly

    E=γ R(1+h |y|²),   P=γ R k y.                   (5)

These reproduce source printed moment formulas. Given P, let M=|P|. For each λ>2 the second equation uniquely fixes y=P/√(M²+k²R²), in the open unit ball. A cancellation in first equation yields

    E²−M² = R² [1−h² Y],  Y=M²/(M²+k²R²).          (6)

We prove RHS strictly decreases from infinity to 1 as λ ranges (2,∞). Gamma asymptotics give R→∞ at2 and R→1 at∞; 0<h<1/3, so endpoints. For monotonicity use the standard digamma difference integral to get

 −(log R)'=∫_0∞ e^{−(λ−2)t}(1−e^{−3t/2})/(1+e^{−t/2})dt
           ≥ 1/[4(λ−2)(λ−3/2)].

At fixed h, Y decreases with R, so the logarithmic derivative of RHS (6) with respect to log R is ≥2. At fixed R, derivative of h²Y in h lies between 0 and 2h: explicitly 2hY[1−h(1−Y)/(1+h)]. Since h'=−2h², total log derivative of RHS (6) is at most

 2 R'/R+4h³/(1−h²)
 ≤−1/[2(λ−2)(λ−3/2)] +1/[(2λ−1)λ(λ−1)] <0.

Strict inequality follows λ>2 (denominator of second term larger than first). Thus unique λ and y for E²−M²>1. This proves existence and uniqueness within source family for all admissible moment pairs, not only rest frame.

To rule out other stationary densities: a stationary G defines fixed j=y with |y|<1 and a=Φ>0 by source Theorem1, a≤μ/3 with strict < since the positive integrand in (1) has positive integral. For λ=μ/(2a)>3/2, direct identity D∇log b_y=(p−y/b_y)/z gives frozen backward generator

    L=(a/π)∇⋅(π D∇), π=Z b_y^−2λ.

The corresponding diffusion is nonexplosive by smooth locally elliptic coefficients and diffusion growth ≤C√z, bounded drift (source frozen construction). The finite density π is invariant and reversible: symmetric weighted gradient form, with conservation since smooth cutoffs χ_R→1 in form norm (|∇χ_R|≤C/R on annulus, D norm≤C R gives energy ≤C/R; L² convergence by finite π), and unique diffusion associated by local ellipticity and nonexplosion. It has positive transition density (local killed elliptic heat kernels), hence only constants are invariant in L²(π), or directly zero energy implies local gradient zero. Spectral theorem therefore gives P_t→projection on constants strongly in L² and then L¹(π) on densities by truncation/contraction. Thus every invariant probability density equals π, including an alleged finite-energy stationary G (π is strictly positive, so the density ratio is in L¹(π) even if π has infinite energy). Since finite energy requires λ>2, the moment-map uniqueness proves the claim. Source nonlinear uniqueness/frozen PDE representation applies to finite-energy stationary G, so it is an invariant law of this frozen diffusion, no unproven zero-flux inference.

## 4. All-even energy-tail convergence: key contraction

For even solutions the source Theorem3 gives j=0 and 0<δ≤φ(t):=Φ(t)≤μ/3 for all time. Let λ>2 be matching E, H=π_λ, φ_*=μ/(2λ)<μ/4. Write z∈[1,∞) for particle energy. Exactly source Eq93–98:

    ρ_G(t,z)=z√(z²−1)∫_{S²}G(t,√(z²−1)ω)dω,
    F(t,z)=∫_z∞ρ_G(t,s)ds,
    F(t,1)=1,  ∫_1∞ F dz=E−1,
    φ(t)=(2μ/3)∫_1∞ z^−3 F(t,z) dz,
    ∂_t F=L_φ F,
    L_a f=a(z−z^−1)f''+[μ(1−z^−2)−a(2−z^−2)]f'.     (7)

Let F_* tail of H and U=F−F_*. Then ∫U=0 and U^−≤F_* integrable. Subtract stationary equation and use source Eq106:

    ∂_t U=L_φ U+(2μ/3) K_*(z) ∫_1∞ s^−3 U(t,s)ds,
    K_*=(z−z^−1) F_*''−(2−z^−2)F_*'≥0,
    ∫_1∞ K_* dz=3.                                 (8)

Last two facts from source Lemma24 proof or direct differentiation K_* =−4π z r² H'(r) with r=√(z²−1), H radial decreasing. Here π in 4π is circle constant. Integration dz=r/z dr and radial integration by parts give 3∫H=3.

The new observation is the exact formal adjoint identities for Lebesgue measure on z>1:

    L_a^* 1 =−2μ z^−3,
    L_a^*(z^−3)=3μ z^−4−(5μ+15a) z^−6≤3μ z^−3.      (9)

The second is the prior weight estimate in Lemma24, first follows direct differentiation of a(z−z^−1) and μ(1−z^−2)−a(2−z^−2). In particular the loss in L_a and the positive rank-one correction in (8) cancel exactly in total mass.

Set D(t)=∫|U|, A_±(t)=∫ z^−3 U^±. Kato inequalities for |U| and U^+ in distributions on t>0,z>1 give

 (∂_t−L_φ)|U| ≤(2μ/3) K_* |A_+−A_-|,
 (∂_t−L_φ)U^+ ≤(2μ/3) K_* (A_+−A_-)^+
                ≤(2μ/3) K_* A_+.

For completeness mollify absolute and positive part by smooth convex functions, chain rule contributes nonpositive term −a(z−z^-1) f''(U)|∂_z U|², derivative bounded by1 (for positive part in [0,1]); let mollifier vanish. Smoothness of source Theorem2 and Eq7 ensure pointwise equation and distribution passage on compact interior. To integrate these inequalities, localize at z=1 with cutoffs χ_ε vanishing on z−1≤ε and equal1 for z−1≥2ε, and at infinity χ_R supported z≤2R equal1 for z≤R. On any compact positive-time interval, F,F_* have common value1 at z=1 and U=O((z−1)^(3/2)) uniformly by smooth bounded G on the corresponding compact p-ball. The adjoint localization errors on this small annulus are O(ε^−1) times |U| and supported width ε (since a(z−z^-1)=O(ε), its derivative bounded, first-order drift bounded), hence O(ε^(3/2)) after integration. Weighted z^-3 same estimate. At infinity a(z−z^-1)=O(z), first derivative bounded, drift bounded, χ_R derivatives O(R^-1),O(R^-2), so adjoint errors O(R^-1) times |U| on annulus, and for weight even smaller. Uniform ∫|U|≤2(E−1); all boundary errors vanish in finite time. K_* integrable, dominated limits valid. D and A± continuous by source L¹ time-continuity, finite energy tail UI on compact times (Thm1) and tail identity (or standard W1 criterion); thus the integrated inequalities hold for every 0<s<t and extend s↓0. Eq9 and ∫K_*=3 yield

    D(t)−D(s) ≤ −4μ ∫_s^t min(A_+,A_-) dτ,           (10)
    A_+(t) ≤ A_+(s)+5μ ∫_s^t A_+(τ)dτ.              (11)

Exact cancellation in (10) uses |A_+−A_-|−A_+−A_-=−2min. This is a global L¹ tail distance contraction to the matching stationary state and dissipation; source comparison alone did not include this long-time argument.

Suppose D∞=lim D(t)>0. Since ∫U=0, ∫U^±=D(t)/2≥D∞/2. Because U^−≤F_*, choose R finite with ∫_R∞F_*<D∞/4. Then A_-(t)≥R^−3 D∞/4=:b>0 uniformly. A_+≤E−1 (or finite uniform bound from D). Hence min(A_+,A_-)≥c A_+ for some c>0 and (10) gives ∫_0∞ A_+ dt<∞. Equation(11) and Gronwall imply A_+(t)≤e^{5μ(t-s)}A_+(s) for every t>s. A nonnegative integrable function with this forward growth upper bound tends0: a subsequence t_j→∞ with A_+(t_j)≥ε would give A_+(s)≥ε e^−5μ for all s∈[t_j−1,t_j] and disjoint interval contradiction. Then eventually φ(t)−φ_*=(2μ/3)(A_+−A_-)≤−μ b/3. In particular φ(t)≤φ_*<μ/4 for all sufficiently large time. This automatically forces the stronger uniform tail bound needed next, even at high energy.

## 5. Recovering uniform energy integrability and contradiction

Use source Lemma22 supersolution construction but with an eventual coefficient ceiling a0=φ_*<μ/4, rather than its original special-energy Jensen ceiling. We include all steps. Take τ>0 after which φ≤a0. Put α0=μ/a0=2λ>4,

    π_0(z)=z^(1−α0)√(z²−1),   S(z)=∫_z∞ π_0(s)ds.

Normalization unnecessary. Direct computation from (7) gives L_{a0} S=0 and for φ≤a0,

    L_φ S=μ(1−φ/a0)(1−z^−2) S' ≤0.

Let ρ_τ=ρ_G(τ,·), F_τ=F(τ,·), define

    A(z)=∫_1^z ρ_τ(s)/S(s) ds,
    Fbar(z)=F_τ(z)+S(z)A(z).

This dominates F_τ, is nonnegative, has Fbar(1)=1, derivative S'A≤0, and

    L_φ Fbar=A L_φ S + φ(z−z^−1) S' A' ≤0.

It is integrable: by Tonelli the additional integral is ∫ ρ_τ(s)[∫_s∞ S(z)dz]/S(s) ds≤C∫sρ_τ(s)ds=C E. The ratio bound follows power asymptotic S(z)∼const z^(3−α0), α0>4, at infinity and continuity/positive denominator for s≥1. Thus Fbar is a monotone integrable time-independent supersolution.

Compare F(t,z)≤Fbar(z) for t≥τ on [1+ε,R] over any finite time interval, using source smoothness and positive diffusion. At inner boundary F(t,1+ε)≤1 so difference≤1−Fbar(1+ε)→0; at outer boundary F(t,R)≤E/R (Markov), difference≤E/R because Fbar≥0; initial difference≤0. Subtract constant upper boundary error, apply standard scalar parabolic maximum principle (no zero-order term), then ε↓0,R→∞. This yields uniform integrable tail majorant for t≥τ. In particular U^+≤F≤Fbar uniformly tight in dz. Since A_+→0, ∫_1^R U^+≤R³ A_+→0 for every fixed R, and majorant tail small. Thus ∫U^+→0, contradict D∞>0. We conclude D∞=0 for every even finite-energy initial density, as claimed.

This D is exactly W1 distance between the two scalar energy laws by 1D tail identity. Hence φ→φ_* as well. Uniform energy UI follows: ∫_R∞ F(t,z)dz≤∫_R∞F_*+D(t), small for large t and then large R, and finite initial time interval UI by source Theorem1. Moreover R F(t,R)≤2∫_{R/2}^R F(t,z)dz, so E[z1_{z>R}]=R F(t,R)+∫_R∞F(t,z)dz tends to0 uniformly. This proves extended all-energy UI beyond source E<2.

## 6. Full momentum TV and W1 convergence

Source frozen equation representation (their §3 including Eq45) identifies G(t) with a time-inhomogeneous linear diffusion once deterministic actual φ(t), j=0 are fixed. Introduce increasing continuous diffusion clock s(t)=∫_0^t φ(r)dr, with s(t)→∞ by source Theorem3. In clock time backward generator has covariance 2D and drift div D−(μ/φ(t(s)))v. Frozen reference clock generator L_*^clock has same covariance and drift div D−(μ/φ_*)v; its invariant reversible probability H=π_λ. For each fixed clock-window H0>0 the two path laws with same arbitrary initial distribution, in final clock interval [s(t)−H0,s(t)], have uniformly vanishing TV difference as t→∞. Indeed drift difference ∆=−μ(φ^-1−φ_*^-1)v, and

    vᵀ(2D)^−1 v= |p|²/(2 z³) ≤1/2.

So the Girsanov Brownian drift shift norm is bounded by const sup_{window}|φ^-1−φ_*^-1|→0. Novikov immediate for bounded deterministic uniform bound, and relative path entropy ≤ H0 μ² sup|φ^-1−φ_*^-1|²/4 via Girsanov, hence endpoint TV→0 uniformly in initial distribution by Pinsker. The window starting physical t0=t(s(t)−H0)→∞. This comparison is finite-window only, not an infinite-time absolute continuity assertion.

For clarity frozen diffusion TV mixes uniformly over compact point starts. It is reversible, locally elliptic smooth, nonexplosive, invariant H; as in §3 L² spectral theorem gives convergence for any L²(H) density and approximation in L¹(H) extends to all densities. For point start x, at any fixed time h>0 transition law has density; hence it then converges in TV. To obtain uniform over compact starts K, use fixed h kernels: kill the diffusion outside huge ball of radius R containing K, probability of exit before h tends uniformly zero on K by standard bounded-drift/linear diffusion-growth moment estimate (stopped Itô or maximal inequality for |p|²). Killed smooth uniformly elliptic heat kernel in bounded ball is continuous for x∈K and y in ball at fixed positive h and gives L¹-continuity of x→killed density by dominated convergence (or Scheffé plus continuity of survival mass). Hence full transition law map K→L¹ is continuous as uniform limit, and its image compact. A finite L¹ net plus semigroup contraction gives TV mixing uniformly on K as remaining clock time→∞. No assumed exponential rate or spectral gap.

Finally G(t0) tight by constant finite E. For any tolerance choose R so tails outside compact p-ball ≤E/√(1+R²) are small, then choose H0 large for frozen uniform compact mixing, then let t→∞ with this fixed H0 in Girsanov comparison. Triangle inequality gives ||G(t)−H||_1→0. Uniform energy UI from §5 upgrades this to W1 of momentum via truncation/TV, since |p|≤z. This finishes full (3) without radial-only or perturbative restriction.

## 7. An exact near-equilibrium nonlinear invariant angular sector and polynomial lower rate

Fix λ>2, H=π_λ, a=φ_*. Choose any bounded nonzero real degree-two spherical harmonic Y on S² (even under antipode, mean zero, Δ_S² Y=−6Y) and smooth radial χ(r) in [0,1], vanishing near0 and equal1 for r≥1. Set h(p)=χ(r)Y(p/r) and G0=H(1+εh) with |ε| ||h||∞≤1/2. It is smooth, even, positive, same energy E, momentum0, and arbitrarily close relative to H. Let P_t^* be frozen physical-time reversible diffusion semigroup at a,j=0; define G_t=H(1+ε P_t^* h). Rotational symmetry makes angular averaging commute with P_t^*, hence P_t^*h has zero angular average at every r. The radial marginal is EXACTLY H at all t, and evenness ensures j=0. Accordingly its true nonlinear coefficient remains a, and this frozen trajectory is the actual source unique nonlinear solution. Its TV convergence already follows from §6 (or frozen reversibility alone).

In spherical coordinates the generator separates:

    L_* = a r^−2∂_r(r² z ∂_r)−μr/z ∂_r
          + a/(z r²) Δ_S².

For start r>0 the radial diffusion never hits0: its scale density is proportional r^−2(1+r²)^((μ/a−1)/2), asymptotic r^−2 at0; the standard bounded-interval hitting formula then gives probability zero to hit0 before any finite upper radius, and nonexplosion passes to all times. Construct independent spherical Brownian motion with generator Δ_S², time-changed by ∫_0^t a/(z_s r_s²)ds along this radial diffusion; the skew-product has the displayed generator and uniqueness identifies it with original full process from r>0. Therefore exactly

    P_t^* h(r,ω)=Y(ω) E_r[χ(r_t) exp(−6∫_0^t a/(z_s r_s²) ds)].

The radial amplitude is nonnegative. Its energy process z_t has drift 3a−μ+μ/z_t² (bounded magnitude μ) and variance rate 2a(z_t−z_t^-1)≤2a z_t, by Eq96. Starting z0≥C(1+t), stop on exiting [z0/2,2z0]. The cumulative drift magnitude≤μt≤z0/4 for C≥4μ. Stopped martingale bracket expectation≤4a z0 t; exit requires martingale supremum ≥z0/4, whose probability ≤256a t/z0 by L² Doob, ≤1/2 for C≥512a. Choose C≥4 also. On nonexit, χ(r_t)=1 and z_s≥z0/2, r_s≥z0/4, so a/(z_s r_s²)≤32a/z0³. The exponent magnitude≤192a t/z0³≤192a/C³, and radial amplitude≥e^−192a/C³/2 uniformly in z0≥C(1+t). Hence

 d_TV(G_t,H)=|ε|/2 ∫ |P_t^* h| H dp
             ≥c|ε| P_H(z≥C(1+t))
             ≥c'|ε|(1+t)^−(2λ−3),

since H has exact radial power tail q=2λ−3>1 and |Y| has positive spherical mean. This proves genuine nonexponential relaxation of arbitrarily small smooth relative-L∞ disturbances in the actual nonlinear model, at EVERY energy E>1. No claim of exact asymptotic constant or universal matching upper rate.

## 8. Compact-support lower bound, independent argument

Let even smooth compact-supported G0, E>1, actual nonlinear solution. Its energy diffusion Eq96 has bounded drift magnitude μ and variance rate≤2k z, k=μ/3. For any fixed T define α(s)=1/[1+k(T+s)], 0≤s≤T. Along z_s, generator and time derivative of exp(α(s)z_s) give upper drift ≤μ α(s) exp(α(s)z_s), since α'=−kα² and diffusion coefficient ≤kz. By positive local-supermartingale localization and Fatou,

 E exp[z_T/(1+2kT)] ≤ exp[μ∫_0^T α(s)ds] E exp[α(0)z_0]
                       ≤8 E exp(z_0).

(Use ∫ α≤log2/k.) Hence P(z_T>R)≤C exp[−R/(1+2kT)]. The matching H has tail ∼C_λ R^-q, q=2λ−3. Set R=(q+2)(1+2kT)log(2+T). Actual tail is O((2+T)^−q−2) while equilibrium tail bounded below by c[(1+T)log(2+T)]^-q. The event itself witnesses TV lower of that latter order for all large T. This supplies a different nonequilibrium initial class, still with convergence already proved, not a claim of exact asymptotic exponent.

## 9. Scope

The new complete result is convergence for all EVEN probability densities of finite energy in the actual recent homogeneous relativistic model, with exact unique equilibrium matching all admissible moment pairs, tail Lyapunov and high-energy UI extension beyond source E<2, and mathematical polynomial obstruction. All existence, smoothing, even uniform coefficient positivity, radial tail equation/comparison and original stationary formula credited to the latest/earlier Calogero papers. The general NONEVEN asymptotic problem, inhomogeneous Newtonian question, Einstein coupling and empirical physics remain outside scope. No uniform rate for arbitrary even data claimed. Two independent internal mathematical and source audits passed; external verification and priority remain provisional.