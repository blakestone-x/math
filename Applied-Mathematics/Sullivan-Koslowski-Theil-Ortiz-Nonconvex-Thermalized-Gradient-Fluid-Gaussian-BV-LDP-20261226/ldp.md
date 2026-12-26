# Full bounded-variation path large deviations for globally stable thermalized gradient descent, with exact nonlinear jump action and a Skorokhod obstruction

**Post-audit status (December 26, 2026):** Completed two independent cold mathematical/source reviews: [probability-audit.md](probability-audit.md), [ldp-geometry-audit.md](ldp-geometry-audit.md). Frozen pre-status source SHA-256 438d1c93422b9659de43a79de5a829f121a8d867cccf125b805dc5e15263a649. Initial candidate wording is retained, superseded only for internal audit completion. Literature priority remains provisional and no external peer review or first-priority claim is made. [Priority review](priority-screen.md).

Candidate companion, December 26, 2026. Source Sullivan, Koslowski, Theil and Ortiz (SKTO), *Thermalization of rate-independent processes by entropic regularization*, DCDS-S 6(1) (2013), 215–233, DOI10.3934/dcdss.2013.6.215, arXiv:1209.3619v1. Printed p5 Eq2.14 defines the actual thermalized Markov chain, p7 Eq3.3 specifies θ=ε_i/Δt_i, and §5 printed p12 explicitly asks whether a suitable rescaling of X−y satisfies an LDP. The parent strict stability theorem establishes actual nonlinear fluid convergence and a Gaussian fluctuation CLT, but not that LDP. Here for the subclass with globally uniform interior yield margin, bounded below smooth time-dependent energy and fixed θ>0 we establish a good full speed-1/h path LDP in the weak-* topology of finite vector increment measures, including the exact action on singular continuous motion and jumps, and an exact failure of exponential tightness in the source's ordinary càdlàg J1 path topology at that speed. This is an LDP for unscaled O(1) deviations from y, or equivalently increment measure minus the deterministic increment measure of y; its speed is the rescaling. Not a moderate-deviation theorem for (X−y)/√h, nor a zero-temperature or arbitrary nonconvex unstable-path theorem.

Prior: the flat reference iid random-walk path LDP is classical, due to Mogulskii/Borovkov, e.g. Mogulskii *Large Deviations for Trajectories of Multi-Dimensional Random Walks*, Theory Probab. Appl. 21 (1976), DOI10.1137/1121035; the weak vector empirical-measure formulation is explicitly in J. Najim, *A Cramér Type Theorem for Weighted Random Variables*, Electron. J. Probab. 7 (2002), paper 4, https://www-syscom.univ-mlv.fr/~najim/Preprints/ejp02.pdf. Its standard convex integral/recession decomposition and the usual exponential tilting/Varadhan principles and BV chain rule are not claimed novel. For clarity we prove the reference measure LDP in the special form needed. The distinct contribution candidate is the exact nonlinear, potentially nonconvex actual SKTO chain tilt, full good LDP with time-dependent energy/work and explicit singular dissipative costs and boundary atoms, and associated topology obstruction. Parent nonconvex localization and Gaussian limit independent mathematical audits passed, exact note SHA0b440e35da355cb8398f1314ddc755bfe369434125816cf81eccfd294f3bc623. Direct source author/large-deviation search returned original and no equivalent nonlinear SKTO theorem; conventional and specialty-indexed searches provisional. No settled first-priority claim, no physical extrapolation or external acceptance.

## 1. Model, weak-* topology and statement

Let d≥1, T>0, θ>0. Let Ψ:R^d→[0,∞) be finite continuous convex positively one-homogeneous with c|z|≤Ψ(z)≤C|z|, 0<c≤C. It need not be symmetric. Consider E:[0,T]×R^d→R continuously differentiable jointly in time and space, spatially C², uniformly bounded below, with globally bounded spatial Hessian and bounded continuous time derivative ∂_tE. Assume gradient ∇E(t,x) is uniformly Lipschitz in t, and that there exists δ>0 such that for every t,x and unit u,

    ∇E(t,x)·u+Ψ(u)≥δ.                                             (1)

This is stronger than strict stability along a given deterministic path; it gives a global uniform margin. It permits arbitrary bounded periodic nonconvex energies of sufficiently small slope, many time-dependent nonconvex examples, and also certain unbounded-above energies of bounded gradient; global boundedness above not needed. Indeed (1) implies bounded gradient (choose u antiparallel), and by integrating it along segments,

    H(t,x,z):=E(t,x+z)−E(t,x)+Ψ(z) ≥δ|z|.                        (2)

Let h=T/n, t_i=ih, X_0=x0 deterministic. For each i=0,...,n−1, the actual source transition for displacement z=ΔX_i from X_i=x at time t_{i+1} has Lebesgue density

    (θh)^{-d} Z_h(t_{i+1},x)^{-1} exp[−H(t_{i+1},x,z)/(θh)],
    Z_h(t,x)=∫ exp[−H(t,x,θh u)/(θh)]du.                        (3)

Write X^h(t)=X_i on [t_i,t_{i+1}) and X^h(T)=X_n, exactly the source interpolation. Define finite signed vector increment measure

    ν_h=Σ_{i=0}^{n−1} (X_{i+1}−X_i) δ_{t_{i+1}}

on the compact interval [0,T]. Use M=M([0,T];R^d), the space of finite vector Radon measures with weak-* topology from continuous vector test functions f: [0,T]→R^d, pairing <f,ν>=∫ f·dν. For ν∈M define x_ν(t)=x0+ν([0,t]) for t∈[0,T], and x_ν(0−)=x0. This is the canonical right-continuous BV path, with possible atom of ν at t=0 or t=T. For actual ν_h, x_ν_h=X^h. Limit atoms at 0 are allowed by weak-* topology even though all sampled paths start exactly x0. Keeping endpoint ν([0,T]) separately via the measure is important: ordinary L1 path equivalence alone forgets a terminal jump. Closed balls of total variation norm are compact and metrizable in weak-* topology because C([0,T];R^d) is separable.

Put

    Z(w)=∫_{R^d} exp[−w·u−Ψ(u)]du,
    F(w)=log Z(w),
    Λ(p)=log ∫ exp[θ p·u−Ψ(u)]du/Z(0)
         =F(−θp)−F(0),
    Λ*(v)=sup_p {p·v−Λ(p)}.

Interpret F,Λ as +∞ off their finite domain. Write the Lebesgue decomposition ν=v(t)dt+ν_s, η=dν_s/d|ν_s|. Define flat rate

    I0(ν)=∫_0^T Λ*(v(t))dt + θ^{-1}∫_[0,T] Ψ(η(t)) d|ν_s|(t). (4)

The **good full path LDP** for actual ν_h holds with speed 1/h and rate

    I(ν)= I0(ν)
          + θ^{-1}[ E(T,x_ν(T))−E(0,x0)−∫_0^T ∂_tE(t,x_ν(t))dt ]
          + ∫_0^T [F(∇E(t,x_ν(t)))−F(0)]dt.                     (5)

Precisely for all weak-* open G and closed A,

    liminf_{n→∞} h log P(ν_h∈G) ≥−inf_G I,
    limsup_{n→∞} h log P(ν_h∈A) ≤−inf_A I.

This is good: each finite sublevel compact, I≥0 and inf I=0 attained. The formula includes arbitrary singular BV components (including macroscopic jumps); the work term uses Lebesgue time integration so choice of x_ν(t±) at countably many jumps does not affect it. Section 5 gives equivalent nonnegative local-rate representation and unique zero at fluid ODE, including jump costs exactly H/θ rather than merely a tangent linearization. In particular endpoint X_n has usual finite-dimensional good LDP by continuous contraction ν↦x0+ν([0,T]), with rate inf I(ν) over ν of prescribed total. The ordinary càdlàg J1 paths are not exponentially tight at speed1/h, even for E=0 and indeed for all the globally stable energies above, so the same paths cannot satisfy a full good LDP in J1. No assertion about a nongood or extended LDP there.

## 2. Uniform local partition-function convergence and exact energy telescope

By (1)–(2) both exponents H(t,x,θh u)/(θh) and ∇E(t,x)·u+Ψ(u) are bounded below by δ|u|, uniformly in all x,t. Taylor in x with uniformly bounded Hessian gives exponent difference bounded by K h |u|² (K incorporates θ). Since |e^{-a}−e^{-b}|≤|a−b|e^{-min(a,b)}, integration gives

    sup_{t,x}|Z_h(t,x)−Z(∇E(t,x))|=O(h).

Both normalizers bounded below by a positive constant from unit u ball and uniform gradient bound; upper bounds follow from e^{-δ|u|}. Consequently their logarithms differ by O(h) uniformly. F is smooth on its finite open interior, with all derivatives uniformly bounded on w in the compact set defined by (1); differentiation under locally exponentially dominating integrands gives gradient and Hessian. Thus t↦F(∇E(t,x)) uniformly Lipschitz in time. All bounds use θ fixed.

Let Q_h denote law of independent increments z_i=θh U_i, where U_i iid with density e^{-Ψ(u)}/Z(0). It has full Lebesgue density on all n displacements. The actual law P_h from (3) has exact Radon–Nikodym product on the same increments, and hence on their measures (displacements recovered at their fixed distinct support times):

    h log(dP_h/dQ_h)(ν_h)
      =−θ^{-1} Σ_i [E(t_{i+1},X_{i+1})−E(t_{i+1},X_i)]
       −h Σ_i [log Z_h(t_{i+1},X_i)−F(0)].                     (6)

The energy sum telescopes *exactly* into

    E(T,X_n)−E(0,x0)−Σ_i[E(t_{i+1},X_i)−E(t_i,X_i)]
    =E(T,X_n)−E(0,x0)−∫_0^T ∂_tE(t,X^h(t))dt.

The second sum in (6) equals the integral of F(∇E(t,X^h(t)))−F(0) up to a uniform O(h), by uniform partition-function comparison and uniform Lipschitz in t. Thus on all sampled displacement vectors,

    h log(dP_h/dQ_h)(ν_h)=Φ(ν_h)+O(h),                             (7)

where

    Φ(ν)=−θ^{-1}[E(T,x_ν(T))−E(0,x0)−∫∂_tE(t,x_ν(t))dt]
          −∫ [F(∇E(t,x_ν(t)))−F(0)]dt.

The error deterministic uniform including arbitrarily large jumps; there is no Taylor approximation to E on the actual large jumps. Φ bounded above by a finite constant B since E bounded below, ∂_tE bounded and F gradient-image bounded. It need not be bounded below globally if E grows. On each total variation ball, Φ is bounded and continuous, as shown next.

Suppose ν_j→ν weak-* with uniformly bounded total variations. The endpoints converge directly using constant test functions. For cumulative paths, pass to any subsequence; compactness of positive measures yields a further subsequence on which |ν_j| converges weak-* to some finite positive σ. For any t∈(0,T) that is not an atom of σ, approximate indicator of [0,t] above and below by continuous functions with difference supported in an arbitrarily small t-neighborhood. Signed vector errors bounded by integral of that difference against |ν_j|; weak-* convergence of |ν_j| then gives bounds tending to zero. Also |ν|≤σ, by the dual characterization of total variation, so same approximation valid for ν. Hence ν_j([0,t])→ν([0,t]) for all but countably many t on this subsequence. Total variation bound implies uniform bounded ranges, giving L1(dt) convergence via dominated convergence. Since every subsequence has such a further subsequence, full L1 convergence follows. On bounded variation balls which are metrizable this proves continuity of cumulative map to L1; uniformly continuous bounded integrands on the path range then give continuity of both time integrals in Φ (use convergence in measure and boundedness). Endpoint E continuous too. Φ is Borel on the full measure space since it is continuous on each closed integer-radius TV ball whose union covers M. This argument is necessary for signed measures: one cannot assume naive setwise convergence at every nonatom of ν as cancellation near t could fail that.

## 3. Reference finite vector measure LDP (prior, proof supplied)

Under Q_h, ν_h=Σ h Y_i δ_{t_{i+1}}, Y_i=θ U_i iid. Its exponential moment in a neighborhood of zero follows from Ψ≥c|u|. Let K={w∈R^d:w·u≤Ψ(u) for all u}, a compact convex dual body with 0 interior. Ψ is its support function (finite convex positively homogeneous). The domain of Λ is exactly D=int(K/θ). For p in this interior there is δ(p)>0 with Ψ(u)−θp·u≥δ(p)|u|; outside K/θ there is a ray with strictly negative difference leading to divergence along a cone. At boundary equality holds on a nonzero ray, by compactness of the sphere, and the difference is nonnegative everywhere. As a Lipschitz homogeneous function vanishing on that ray, it is uniformly bounded on a fixed-radius infinite cylinder around that ray, so the integral also diverges. This proves the exact stated domain; Λ finite smooth there, +∞ elsewhere, and D bounded open convex.

For continuous test f with range compactly inside D,

    h log E_Q exp[<f,ν_h>/h] = h Σ_i Λ(f(t_{i+1}))
                           → ∫_0^T Λ(f(t))dt.

Let

    J(ν)=sup_{f∈C([0,T];D)}
         {<f,ν>−∫_0^T Λ(f(t))dt}.                               (8)

All continuous f valued in D automatically have compact image there. J lower semicontinuous as supremum of weak-* continuous affine functionals; J≥0 using f=0. For a fixed α>0 sufficiently small centered ball {|p|≤α} contained D, Λ bounded on that ball, and sup continuous |f|≤α <f,ν>=α||ν||_TV. Thus J(ν)≥α||ν||_TV−const, proving good compact sublevels.

Reference exponential tightness: ||ν_h||_TV=Σ h |Y_i| (unique deterministic atom times). Some a>0 has m_a=E exp(a|Y|)<∞. Markov gives

    Q_h(||ν_h||_TV>R) ≤ exp[(-aR+T log m_a)/h].                   (9)

For any ν and finite L<J(ν) choose f making the braces in (8)>L. A sufficiently small weak-* neighborhood of ν likewise satisfies the lower linear-functional inequality. Chernoff via the Riemann limit gives limsup h log Q_h(neighborhood)≤−L, with arbitrarily small margin adjustment. Compact sets covered by finitely many such neighborhoods give upper bound −inf J on compact sets; (9) extends to every closed set by intersecting compact TV balls and letting R↑∞. No appeal to steepness of projected cumulants.

For full lower, fix weak-* open G, ν∈G with J(ν)<∞. There is a basic neighborhood determined by finitely many continuous test functions and positive tolerances, contained in G. Choose R>||ν||_TV with aR−T log m_a>J(ν)+1. Choose finite partition of [0,T] into intervals I_j of positive length l_j and small enough mesh that each test function oscillates by less than its tolerance divided by a sufficiently large multiple of R+||ν||_TV. Choose all interior partition endpoints outside the countable atom set of |ν|. Assign endpoint 0 to first and T to last interval; any half-open convention interior. Let m_j=ν(I_j). If all block masses ν_h(I_j) are sufficiently close to m_j and ||ν_h||_TV≤R, the basic neighborhood conditions hold: approximate each test by constant representative on each block; total errors ≤oscillation*(R+||ν||_TV), and block mass errors small.

Block sums independent, number of grid points in I_j is n_j(h) with h n_j→l_j. Standard finite-dimensional iid Cramér theorem (log-mgf finite around origin) gives for any fixed small tolerances,

    liminf h log Q_h(all block masses close) ≥−Σ_j l_j Λ*(m_j/l_j). (10)

For example h sum Y lies near m_j whenever block sample means lie in a sufficiently small fixed open ball around m_j/l_j for h small, and Cramér lower bound applies independently. This includes atoms at the two outer endpoints since all l_j>0.

We assert Σ_j l_j Λ*(m_j/l_j)≤J(ν). For any finite choice p_j∈D take corresponding step test f=p_j on I_j. Approximate by continuous tests across narrow windows at partition boundaries by linear interpolation between neighboring p_j. Their values remain in compact convex hull within D, so Λ bounded there. Atom-free interior boundaries ensure error of measure pairing and time integral goes to zero. By (8), Σ_j[p_j·m_j−l_jΛ(p_j)]≤J(ν). Independently taking sup over each p_j proves the claim. Subtraction of the TV>R event in (10) costs nothing on the log scale since (9) has strictly more negative exponent than −J(ν). Thus liminf h log Q_h(G)≥−J(ν). Sup over ν∈G proves the full lower, including when no finite-rate point (vacuous).

Finally J=I0 in (4). For upper J≤I0, use pointwise Legendre bound on ν_ac=v dt and support function of K/θ giving f·η≤Ψ(η)/θ on singular part. For reverse inequality let σ=dt+|ν_s|, with a measurable disjoint decomposition supporting dt and ν_s. Choose an increasing finite family of p values from a countable dense subset of D (include 0), selecting at each time the maximizing p among the first N for integrands p·v−Λ(p) on dt part, p·η on singular part. These maxima are measurable, nonnegative, and increase to Λ*(v) and Ψ(η)/θ respectively; continuity on D and closure K/θ ensure these equalities. Choose tie-breaking measurably from the finite list. The resulting finite-valued test f_N can be approximated by continuous f with values in its compact convex hull in D, in L1 of dt+|ν|: for each measurable selection set choose disjoint compact subsets exhausting its mass for that finite measure by inner regularity, assign exact value on it, and extend by continuous partition weights with one default value from list elsewhere. More explicitly disjoint compact subsets have positive pairwise distance, choose disjoint small neighborhoods and continuous cutoff=1 on each compact, zero outside its neighborhood; combine with default using nonnegative weights totaling one. Error is confined to complement of those compacts of arbitrarily small measure. Bounded range and Λ uniformly continuous on their compact hull give convergence of both pairings and time-integrals. Therefore (8) dominates each finite-valued selected integral. Monotone convergence of maxima gives J≥I0. This supplies the reference good LDP and exact recession term with endpoint atoms, a classical weighted empirical measure result as credited.

## 4. Exponential tilting on weak-* TV compacts

By (7), probabilities under P_h equal reference integrals with weight exp(Φ(ν)/h+O(1)) where the O(1) uniform. Reference exponential tightness and the upper bound B on Φ give sup tails

    P_h(||ν||_TV>R) ≤ exp[(B−aR+T log m_a+o(1))/h].               (11)

On each ball K_R={||ν||_TV≤R}, Φ continuous and bounded. We give the standard local tilt argument to avoid any topology ambiguity from lack of global continuity on the full dual space. For a closed A, A∩K_R compact. Split the bounded range of Φ there into finitely many closed sublevel bands of width η with overlap at band endpoints. On each compact band, upper bound exp(sup band Φ/h+O(1)) times Q_h of that compact; reference compact upper yields exponent at most sup_{ν in band}(Φ−I0)+η. Finite union and η↓0 give upper on A∩K_R by sup_{A∩K_R}(Φ−I0). Tail (11) and R↑∞ give limsup ≤sup_A(Φ−I0).

For an open G and ν∈G of finite I0, choose R>||ν||_TV with aR−T log m_a>I0(ν)+1. Continuity of Φ relative to K_R gives a weak-* open O with ν∈O⊆G and Φ≥Φ(ν)−η throughout O∩K_R. Reference lower on O at ν and negligible tail outside K_R show liminf h log Q_h(O∩K_R)≥−I0(ν). Lower weighted integral is therefore ≥Φ(ν)−η−I0(ν). Let η↓0 and sup over ν∈G. Applying these two bounds to G=A=M and P_h(M)=1 proves sup(Φ−I0)=0 (both inequalities, no hidden normalizing constant). Thus I=I0−Φ is nonnegative. Its sublevel I≤c lies inside I0≤c+B compact; on that set Φ continuous because total variations uniformly bounded. There I is lower semicontinuous, so sublevel compact. Inf0 attained by goodness and normalization. This proves (5).

Endpoint contraction valid in continuous total-mass map (standard contraction proof also works on Hausdorff measure space with good rate). Subtracting deterministic fluid increment measure y'(t)dt is a continuous translation of M, giving same speed LDP for generalized increment of X^h−y. No assertion of full LDP for original unscaled càdlàg paths in uniform or J1 topology.

## 5. Exact nonnegative action and fluid minimizer

For w with strict interior yield, define tilted increment law Y_w=θ U_w, U_w density exp[−w·u−Ψ(u)]/Z(w). Its log-mgf is F(w−θp)−F(w). Its Legendre dual is

    L(w,v)=Λ*(v)+w·v/θ+F(w)−F(0).                               (12)

This follows by changing p↦p−w/θ in the Legendre supremum. L≥0 as a Cramér rate, equal to zero exactly at its mean v=−θ∇F(w). For uniqueness of zero, differentiability at p=0 gives if v differs from mean then a small p parallel to difference makes p·v minus cumulant positive. At the mean Jensen gives supremum0.

Use the ordinary finite-dimensional BV chain rule for a C^1 E(t,x) with continuous derivatives on the finite range of any BV path (standard chain rule, not new). Decompose ν_s into continuous singular part ν_c (atomless) and jump atoms Δx(t)=ν({t}), including t=0,T. With |ν_c|-density η_c it gives

    E(T,x(T))−E(0,x0)−∫ ∂_tE(t,x(t))dt
     =∫ ∇E(t,x(t))·v(t)dt
       +∫ ∇E(t,x(t))·η_c(t)d|ν_c|(t)
       +Σ_{t:Δx≠0}[E(t,x(t))−E(t,x(t−))].

For boundary atoms use x(0−)=x0 and the jump from x(T−) into x(T); formula follows by applying the usual rule to continuous part and jumps on the interior and adding boundary terms. It is well-defined because total variation finite and uniform gradient bounded. Substitution into (5), and positive homogeneity of Ψ on atoms, yields

    I(ν) = ∫_0^T L(∇E(t,x(t)),v(t))dt
           + θ^{-1}∫ [Ψ(η_c)+∇E(t,x(t))·η_c]d|ν_c|
           + θ^{-1}Σ_{t:Δx≠0}
                   [Ψ(Δx)+E(t,x(t))−E(t,x(t−))].                (13)

All terms nonnegative: first by (12), second and third ≥δ/θ per corresponding unit total variation by (1) and (2). This expression proves exact jump action equals actual nonlocal energetic gap, not linearized tangent law evaluated at x(t−). Singular continuous action is local. In particular zero rate forces ν_s=0 and x' = −θ∇F(∇E(t,x)) almost everywhere, initial x0. Uniform interior margin and spatial Lipschitz gradient imply this drift globally bounded and Lipschitz in x, because F derivatives bounded on compact convex gradient-image region; time continuous. Thus globally unique fluid ODE on [0,T], which indeed has zero action. The LDP centered at this deterministic path agrees with the earlier fluid/CLT companion but gives entirely different nonquadratic large-deviation and singular costs; no Gaussian approximation asserted at macroscopic jumps.

## 6. Ordinary J1 is too strong: no exponential tightness

We supply the obstruction directly for the whole globally stable class, not just E=0. In D([0,T];R^d) with J1 topology, any compact K is uniformly right-continuous at time 0 in the sense

    lim_{δ0↓0} sup_{f∈K,0≤t≤δ0}|f(t)−f(0)|=0.

Indeed contrary sequence f_j∈K,t_j→0 with fixed positive difference has convergent subsequence in J1, and time changes uniformly close to identity give both f_j(0)→f(0) and f_j(t_j)→f(0) by right continuity of limiting f. This is a standard necessary compactness property.

For each r>0, fix unit e, require the first jump z in ball of radius r/2 centered 2r e. Its length belongs to [1.5 r,2.5 r]. Uniform gradient bound G implies H(h,x0,z)≤(C+G)|z|, so since the upper bound of Z_h uniform, (3) gives

    liminf h log P(first jump in this ball) ≥−(5/2)(C+G)r/θ.

For any compact K and fixed r, for all sufficiently small h, the preceding event forces X^h∉K by right-continuity property at t=h. Therefore liminf h log P(X^h∉K)≥−(5/2)(C+G)r/θ for every r>0. Let r↓0; since probabilities≤1, the rate of complement is exactly 0 for every compact K. So no exponential tightness at speed 1/h. On Polish J1 path space a full LDP with good rate implies exponential tightness (e.g. Dembo–Zeitouni Exercise4.1.10, Swart lecture notes Lemma1.24); hence no full good LDP there. The same argument applies to uniform topology compact sets, or centered path X^h−y since y continuous. Even flat iid model has this obstruction; classical stronger-than-Cramér hypotheses for good uniform/J1 LDP are not newly discovered here. Weak-* topology includes the missing boundary atoms and makes a good speed-1/h LDP possible.

## 7. Scope

The theorem directly supplies the source §5 suggested path LDP in a broad global strictly stable nonlinear subclass, with all singular costs and topology specified. The global margin (1), uniform h, bounded-below energy and bounded time derivative/spatial Hessian are substantive assumptions. We do not claim it on merely a locally strict stable path, where large deviations can enter an energetically unstable basin and scaling may change; no extension to nonuniform mesh, infinite dimensions, vanishing θ, or selection across tied wells. No claim that every topology supports a full good LDP. Prior flat weighted empirical measures and BV chain rule deliberately credited. Priority of the nonlinear SKTO specialization remains to be independently checked.
