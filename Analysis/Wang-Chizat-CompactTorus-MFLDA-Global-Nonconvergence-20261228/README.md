# Counterexample on the actual compact torus to the Wang–Chizat single-timescale mean-field Langevin descent-ascent convergence question

Internally audited full negative answer to the compact-torus global convergence aspect of Wang–Chizat, "Open problem: Convergence of single-timescale mean-field Langevin descent-ascent for two-player zero-sum games", COLT 2024, PMLR247:5345–5350, https://proceedings.mlr.press/v247/wang24c.html and https://proceedings.mlr.press/v247/wang24c/wang24c.pdf, p2 Eq.(2) and weak convergence question. External review and worldwide priority remain provisional. The source specifically asks a smooth f on the flat unit torus T^d×T^d with strictly positive entropic temperature; we prove nonconvergence already for d=1 and hence every d≥1, with C∞ payoff and even smooth initial densities if desired. The other questions of local stability and conditional rate are distinct; no contradiction with positive local results.

Mandatory substantial prior: Mourrat–Pillaud-Vivien, "Oscillating solutions to the mean-field Langevin descent-ascent flow", arXiv2604.11134v1 https://arxiv.org/html/2604.11134v1, Eq1.3, Theorem1.1 and Theorem3.3 already give a global negative example on R×R at small positive noise, using the quartic double-well payoff, deterministic cycle, and variance induction over its period. Author current primary page https://perso.ens-lyon.fr/jean-christophe.mourrat/research.html and author-hosted current PDF https://perso.ens-lyon.fr/jean-christophe.mourrat/wasserstein_gda.pdf still state R², not compact torus. Our new result is the periodic compact transfer in the exact literal COLT source setting, using uniform all-time barrier domination and a shorter full-angle-turn induction (not an assertion of first MFL-DA nonconvergence generally). We explicitly credit their quartic model, radial and angular regime and centered moment technique, and do not need their exact deterministic limit-cycle existence or spatial ODE stability theorem. Seo–Shin–Monmarché–Choi arXiv2602.01564 https://arxiv.org/abs/2602.01564 and Wang–Chizat arXiv2602.11999 https://arxiv.org/abs/2602.11999 establish local positive stability; this global nonconvergence does not refute them. Current direct ordinary searches compact torus counterexample returned the literal COLT source and R² prior, no verified compact example. Live math repo exact 2604.11134 and 2602.01564 both zero; direct Project Diderot public search of 325 papers for Langevin descent, Wang Chizat, Mourrat and both IDs no match; indexed specialty WRS/certXiv/AIProofWatch/Hexagon query no matching result. Prior remains provisional and independent reviewers must repeat current checks.

## 1. Statement

For every integer d≥1 and every diffusion coefficient nu>0, there is a smooth real payoff F∈C∞(T^d×T^d) and probability initial measures such that the unique global MFL-DA flow
    ∂_t μ = nu Δμ + div(μ ∇_x∫F(x,y)dν(y)),
    ∂_t ν = nu Δν − div(ν ∇_y∫F(x,y)dμ(x))
has no joint weak limit as t→∞. Both marginals individually fail to converge weakly. In particular they do not converge to the unique entropically regularized mixed Nash equilibrium in any stronger metric (W₂, KL); we do not assert literal nonexistence of every other scalar diagnostic limit. Smooth initial densities can be supported in small neighborhoods of two chosen points. The main mechanism keeps two bounded smooth expectation observables in a fixed annulus and rotating forever; no exact law-periodic orbit or finite-dimensional microscopic approximation is claimed.

We establish the result first on a circle of circumference 8L with diffusion ε>0, then rescale to unit circle and arbitrary desired nu. The regularized diffusion remains strictly positive, not a zero-noise flow. Coupling α large is selected first, L afterward, and ε sufficiently small but fixed afterward; none vary in time. Constants below called absolute are independent of α,L,ε after the explicitly required tiny error condition, while barrier constants may depend on α,L.

## 2. Smooth periodic payoff and global exponentially small tail

Let α≥1 (coupling). Choose a fixed C∞ even cutoff χ on R, 0≤χ≤1, χ=1 on [−1,1], χ=0 off (−2,2). On circle T_{8L}=R/(8L Z), use coordinate x∈[−4L,4L]. Set g(x)=x χ(x/L), a smooth odd periodic function, g=x for |x|≤L, g=0 for |x|≥2L, G=||g||∞≤2L and ||g'||∞≤C_g independent of L. Define U to be smooth even and periodic, with U'(r)=(r³/3−r) for 0≤r≤2L and U'(r)=(r³/3−r)ψ(r/L) on r≥0, where fixed smooth ψ=1 on [0,2], nonnegative, vanishes for r≥3. Thus U is exactly quartic r⁴/12−r²/2 (plus irrelevant additive constant chosen zero) on |x|≤2L and constant near the seam. The smooth payoff is
    f(x,y)=α g(x)g(y)+U(x)−U(y).
The two stochastic realizations of MFL-DA on this circle solve
    dX_t=[−α n_t g'(X_t)−U'(X_t)]dt+sqrt(2ε)dB_t,
    dY_t=[ α m_t g'(Y_t)−U'(Y_t)]dt+sqrt(2ε)dB'_t,
    m_t=E g(X_t), n_t=E g(Y_t).
B,B' independent Brownian drivers. Classical global well-posedness follows by globally bounded Lipschitz coefficients on circle and Lipschitz dependence on laws via bounded Lipschitz g. For example fix continuous mean paths, solve the two SDEs uniquely, and obtain a contraction of the mean-path map on sufficiently short intervals by synchronous driving, then iterate. Their marginals solve the stated Fokker–Planck model by Itô and uniqueness. Choose initial X_0=2,Y_0=0, or laws supported in sufficiently small fixed coordinate neighborhoods of 2 and0 specified below.

We prove for every t≥0 that both marginal probabilities of being outside |x|<L are at most C_{α,L} exp(−c_{α,L}/ε) for 0<ε≤1; crucially this is not a finite-time escape bound. Choose L≥10 so large depending on α that L²≥128(C_g+1)α. For radial coordinate R=|x|∈[0,4L], the upper drift bound for either process, independently of its actual deterministic means |m_t|,|n_t|≤G, is
    q(r)=−U'(r)+α G |g'(r)|.
For r∈[L/2,2L] we have U'(r)=r³/3−r≥r³/4≥L³/32, and αG|g'|≤2α L C_g≤L³/64, so q(r)≤−L³/64 there. For r≥2L, g'≡0 and U'≥0, hence q≤0. Let H(r)=−∫_0^r q(s)ds, continuous derivative, so H nondecreasing on [L/2,4L] and H(L)−H(L/2+1)≥c_L>0.

Distance from the reference point on a circle, R_t=|X_t| using the representative in [−4L,4L], is a reflected semimartingale on [0,4L]. This follows by the Tanaka formula for the piecewise-linear folding of a real lift of X. Its interior Brownian driver is the stochastic integral of the slope ±1 against B and has quadratic variation t; the finitely many cusps per period contribute local-time regulators with correct signs, increasing at 0, decreasing at 4L. The time spent at those levels is zero by nondegenerate diffusion and occupation formula. The interior signed drift is ≤q(R_t), since U even, g odd, and means bounded. Thus for a reflected comparison diffusion Z on [0,4L] driven by the same transformed Brownian,
    dZ=q(Z)dt+sqrt(2ε)dW+dK_0−dK_{4L},
and initialized with Z_0≥R_0, we have R_t≤Z_t pathwise for all t. To verify, take the positive part of R−Z; their Brownian terms cancel, the Lipschitz q bounds drift on {R>Z} by Lip(q)(R−Z)^+, and boundary regulators have only favorable signs there: the lower regulator of R and upper regulator of Z cannot act with R>Z; the others decrease the difference. Gronwall proves comparison. The same applies to Y. q is Lipschitz since |g'| is Lipschitz. An auxiliary randomized Z_0 independent of W can be chosen on an extension; W is Brownian also in the original filtration and remains so after independent enlargement.

The stationary probability π_ε of Z has density proportional to exp(−H(r)/ε) on [0,4L] by the zero probability flux equation and reflecting boundary. It is invariant (integration by parts in the Neumann generator, equivalently the stationary one-dimensional Fokker–Planck solution). Start comparator Z_0 distributed as π_ε conditioned on I=[L/2,L/2+1], independent of its driver. It dominates either prescribed initial R_0≤3. Since its starting density relative to π_ε is bounded by 1/π_ε(I), Markov positivity and invariance yield at every t
    P(R_t≥L)≤P(Z_t≥L)≤π_ε([L,4L])/π_ε(I)
    ≤4L exp[−(H(L)−H(L/2+1))/ε].
The last bound uses monotonic H on this range and |I|=1. This proves the asserted uniform tail bound for both X,Y. There is no accumulating-in-time rare-event term or assumption that particles never wrap around the torus.

## 3. Exact moment equations up to a uniformly tiny deterministic error

Put ξ_t=g(X_t), ζ_t=g(Y_t), so m=E ξ,n=E ζ and define centered x=ξ−m, y=ζ−n. On |X|≤L, Itô for ξ has exactly the real quartic coefficients:
    dξ=[−α n+ξ−ξ³/3]dt+sqrt(2ε)dB.
Outside that region the drift difference from this formula and the difference of squared noise coefficient from 2ε are uniformly bounded by constants depending on α,L for ε≤1. This follows directly by applying Itô to g: drift −α n(g')²−U'g'+εg'', noise sqrt(2ε)g'. Both discrepancies vanish on |X|≤L. Same for ζ with opposite coupling. All ξ,ζ,m,n are bounded by G. Therefore for every integer moment order up to 14, uncentered or centered, differentiating its expectation gives the exact real quartic model formula plus deterministic error e(t) in absolute value ≤η(ε)=C_{α,L} exp(−c_{α,L}/ε), uniformly in t≥0. The constant can be enlarged for finitely many moments and equations. In centered formulas, the error in m' or n' enters multiplied by the bounded lower centered moment; still of this size. This rigorous statement uses the uniform probability tail, not stochastic-coordinate approximation over only one period. Choose ε afterward small enough that η≤α^{−10} and ε≤α^{−4}. Throughout α≥1, hence η≤1, ε≤1.

In particular
    m'=−α n+m−E ξ³/3+e_m,
    n'= α m+n−E ζ³/3+e_n.                                           (3.1)
For S=E ξ²+E ζ², the exact cross terms ±αmn cancel, and Jensen gives
    S'/2≤S−S²/6+2ε+η.                                               (3.2)
At S=9 right side≤−1.5, and for S≥9 it decreases. Thus with initial S≤8, S≤9 globally. This bounds m²+n² and each centered variance by 9 independent of α,L,ε. The centered even moment equations (r≥2 up to14) are
    (E x^r)'/r =
       E[x^{r−1}((1−m²)x−m(x²−E x²)−(x³−E x³)/3)]
        +ε(r−1)E x^{r−2}+e_r,                                      (3.3)
with same for y. For r=3 the formula also holds. The errors have been absorbed in η by maxima over all these fixed orders.

For clarity establish uniform high moment bound independently of the circle radius L that grows with α. For r=4, bounded m and E x² and Hölder E|x|³≤(E x²)^{3/4}(E x^6)^{1/4} give |E x³|²≤C(E x^6)^{1/2}. In (3.3) the negative −E x^6/3 absorbs every positive term: E|x|^4,E|x|^5,E|x|³, and (E x^6)^{1/2} can each be bounded by arbitrarily small constant times E x^6 plus a constant independent of α,L,ε, by elementary Young inequalities; lower moments and error bounded. Hence (E x^4)'/4≤C−c E x^6≤C−c(E x^4)^{3/2}. Comparison bounds fourth moment uniformly from bounded initial coordinate support. Thus |E x³| now uniformly bounded globally. For each fixed even r=6,8,10,12,14, the term −E x^{r+2}/3 similarly absorbs positive terms E|x|^{r+1}, E|x|^r, E|x|^{r−1} times bounded E x² or E x³, and E|x|^{r−2}. This yields (E x^r)'/r≤C_r−c_r(E x^r)^{1+2/r}; same for y. Therefore
    sup_t [E|x_t|^{14}+E|y_t|^{14}] ≤ C                              (3.4)
with constant independent of all α,L,ε subject to small-error conditions. This is the real quartic moment method of Mourrat–Pillaud-Vivien Prop3.1–3.2, now justified on torus. Initial Dirac gives zero centered moments; smooth laws in sufficiently small coordinate neighborhoods give uniformly bounded initial moments.

## 4. Annulus invariant and full angular-turn variance induction

Let p=(m,n), radius r²=m²+n², and write V_x=E x², C_x=E x³, similarly for y. Fix α sufficiently large by uniform estimates below. Initialize r²=4 and V_x=V_y=0 (Dirac case). More generally start r² in [11/4,25/4] and each V≤α^{−2}; small smooth neighborhoods of means2,0 ensure these and initial S≤8. We prove every full angular turn preserves these inequalities.

On an interval where both V≤2α^{−2}, interpolation using (3.4) gives for each j=3,4,5
    E|x|^j ≤ (E x²)^[(14−j)/12] (E|x|^{14})^[(j−2)/12]
             ≤ C α^{−3/2},                                        (4.1)
and same for y since (14−j)/12≥3/4. Equations (3.1),(3.3) then imply
    p'=F_α(p)+R, F_α(m,n)=(−α n+m−m³/3, α m+n−n³/3),
    R=(−m V_x−C_x/3+e_m, −n V_y−C_y/3+e_n), |R|≤Cα^{−3/2}.          (4.2)
Also uniformly while this small variance condition holds,
    |V_x'|+|V_y'|+|C_x'|+|C_y'|≤Cα^{−3/2}.                          (4.3)
For V derivatives this is immediate from
    V_x'=2(1−m²)V_x−2m C_x−(2/3)E x^4+2ε+O(η).                     (4.4)
For C_x derivative use r=3 in (3.3), involving only moments ≤5, |m|≤3, and vanishing ε term because E x=0; all terms bounded by (4.1), V≤2α^{-2}. Constants absolute.

The deterministic radial identity is
    (r²)'=2r²−(2/3)(m⁴+n⁴)+2p·R,
between 2r²(1−r²/3)−Cα^{−3/2} and 2r²(1−r²/6)+Cα^{−3/2}. At lower boundary r²=11/4 (<3) the lower bound is strictly positive for large α; at upper boundary r²=25/4 (>6) upper bound strictly negative. Thus annulus [11/4,25/4] invariant as long as variances small. In it choose continuous unwrapped angular coordinate θ:
    θ'=α+(r²/12)sin(4θ)+ (m R_y−n R_x)/r² =α+O(1),                 (4.5)
and |r'|≤C by radial cancellation; constants uniform α. Therefore angle increasing and each full turn time T lies between c/α and C/α. No deterministic limit-cycle theorem or approximate orbit period required.

Start at any turn boundary t0 with r² in annulus and V_x,V_y≤α^{−2}. Consider first stopping at variance exiting ≤2α^{−2}, annulus exit, or completion of angular increase2π. On this interval (4.2) ensures inward radial vector at annulus boundary, so no annulus exit. Angle speed lower α−C implies interval length ≤C/α until a full turn or other stop. By (4.3), variance changes by at most Cα^{−5/2}<α^{−2} for α large, so neither variance can reach the threshold. Consequently full turn completed at time t0+T within annulus and low-variance range. No stopping at infinite t, as angle increases at least α/2 while condition holds.

During turn, |r(t)−r(t0)|≤CT≤C/α. In θ variable, dt/dθ=1/(α+O(1))=α^{-1}+O(α^{-2}) uniformly, integrate through exactly 2π. For m=r cosθ and n=r sinθ, their leading integrals cancel:
    |∫_{t0}^{t0+T} m dt|+|∫ n dt|≤Cα^{-2}.                          (4.6)
In the same way T=(2π/α)(1+O(1/α)); using r²≥11/4,
    T^{-1}∫ m² dt ≥ (11/4)(1/2)(1−C/α)≥5/4,
    T^{-1}∫ n² dt ≥5/4                                             (4.7)
for α large. These time-average estimates follow solely from full angular turns in an invariant annulus, rather than closeness to a fixed deterministic cycle.

Now integrate (4.4). By (4.3), sup |V_x(t)−V_x(t0)| and |C_x(t)−C_x(t0)| ≤C T α^{−3/2}≤C α^{−5/2}. Thus (4.7) gives
    ∫ 2(1−m²)V_x dt ≤−(T/2)V_x(t0)+C T² α^{−3/2}.
By (4.1),(4.6),
    |∫ m C_x dt|
       ≤|C_x(t0)||∫m dt| + 3T sup|C_x(t)−C_x(t0)|
       ≤C α^{−3/2} α^{−2}+C T² α^{−3/2}≤Cα^{−7/2}.
The fourth moment term in (4.4) is nonpositive, diffusion and error ≤2εT+CηT≤Cα^{−5}. Consequently
    V_x(t0+T)≤(1−T/2)V_x(t0)+Cα^{−7/2}.
Same for y. For sufficiently large α, T≤C/α<2 ensures coefficient nonnegative; substitute V_x(t0)≤α^{−2}, and T≥c/α gives
    V_x(t0+T)≤α^{−2}−c'α^{−3}+Cα^{−7/2}≤α^{−2},
and similarly y. This closes the induction with an absolute choice of α. The error choice ε after L causes no circularity: all moment/turn constants independent of α,L once η≤α^{-10},ε≤α^{-4}. First choose α sufficiently large, then L as barrier construction, then ε≤ fixed positive threshold to realize these inequalities.

Repeat full turns indefinitely. Every turn length ≥c/α for fixed α, so their endpoints tend to infinity, and the estimates cover all times. Radius stays bounded away from zero and angle diverges monotonically. At successive angular values 2π j and (2j+1)π the smooth observable m has opposite signs and magnitude ≥sqrt(11/4); at successive π/2 and3π/2 modulo2π the observable n does too. Hence no weak limit of either marginal law on its compact circle (expectations of continuous bounded g would otherwise converge). If initial smooth densities desired, choose supported in |x−2|<δ and |y|<δ with δ≤c/α small, giving S≤8, r² in annulus and variances≤α^-2, and support radii ≤3, so identical proof. The PDE densities smooth for positive times by standard nondegenerate parabolic regularization.

## 5. Exact source torus normalization and arbitrary dimensions

Let circumference C=8L and coordinates z=X/C, w=Y/C mod1 on unit torus, time s=ε t/(nu C²). Then stochastic rescaling gives diffusion sqrt(2nu) and payoff
    F(z,w)=(nu/ε) f(C z,C w).
Indeed drift in s from x derivative becomes −nu C/ε times ∂_x f, which is exactly −∂_z F, and analogously ascent y. F smooth periodic; multiplying payoff by positive constant is allowed in literal source. Thus the source entropic diffusion coefficient nu (their β^{-1}, can in particular fix nu=1) is strictly positive, not a singular limit. Weak nonconvergence preserved by homeomorphism and linear time change. For d>1 define F(x,y) depending only on first coordinates by this one-dimensional F; others undergo independent free heat dynamics, start uniformly if desired. The first-coordinate marginal system is the same and excludes weak convergence. This answers exact original compact-torus global convergence question negatively for every dimension and every fixed temperature by suitable payoff. No contradiction to local stability or source-specific sufficient monotonicity classes.

## 6. Scope

This is an explicit smooth compact counterexample with fully deterministic parameter choice hierarchy and a rigorously uniform barrier. It is materially distinct from the prior real-line result because merely periodic extension without controlling rare escapes over infinite time would not suffice, and because the original 2024 question explicitly specifies flat torus. We credit the prior model and its negative phenomenon, and avoid any first global nonconvergence claim outside exact compact scope. No empirical ML or physical device performance claim. No assertion of a true periodic orbit in the nonlinear measure dynamics; persistent cycling of moments proves no convergence, which is the literal question. Two independent cold mathematical/source reviews passed the barrier, moment and time-rescaling arguments.
