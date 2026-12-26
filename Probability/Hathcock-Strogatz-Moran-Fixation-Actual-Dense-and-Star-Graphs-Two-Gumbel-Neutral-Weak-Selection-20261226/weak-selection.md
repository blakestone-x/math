# Exact critical selection window for Moran fixation on quasi-regular dense graphs

Companion to the beneficial and neutral actual-graph fixation laws for David Hathcock and Steven H. Strogatz, Phys. Rev. E 100 (2019), 012408, arXiv:1812.05652v3, especially §IV, Fig. 5 (nonuniform near-neutral shape transition), and §VI.B.1, Fig. 7 (actual random-graph range of validity). Classical well-mixed Wright–Fisher diffusion, harmonic scale function, and advantageous/deleterious fixation-time symmetry for well-mixed birth–death models are prior (Maruyama, Ewens, and Taylor et al., *A symmetry of fixation times in evolutionary dynamics*, J. Theor. Biol. 243 (2006), DOI as in source reference; see also classical Kimura diffusion theory). We claim here the actual configuration-dependent graph theorem uniformly from a single mutant conditioned on its rare success, not that the classical one-dimensional diffusion or its symmetry is new. Conventional direct searches found these related classical results, no matching dense graph conditional path/absorption theorem. Priority provisional, candidate awaiting independent audit. Same original research program, not another count.

## 1. Statement

Use the deterministic quasi-regular cut assumptions (1) of the preceding two companions: degrees d_n(1+O(ε_n)) and all cuts of size k satisfy e(S,S^c)=d_n k(n−k)/(n−1)(1+O(ε_n)) with ε_n→0 uniformly. Put w_v=(1/deg(v))/sum_u(1/deg(u)) and x(S)=sum_{v∈S}w_v. Let mutant fitness be r_n=1+β_n/n, with β_n→β∈R (so r_n>0 for all sufficiently large n); wild fitness one. Run the standard birth–death Moran process from a single mutant at arbitrary v. Let p_n(S) be its exact fixation probability from configuration S, T_n the update count to absorption including unchanged attempts.

Define

H_β(x)=(1−e^{−βx})/(1−e^{−β}) for β≠0, and H_0(x)=x.

Then uniformly over nonempty S, including singletons,

p_n(S)/H_β(x(S))→1.                                      (1)

In particular n p_n({v})→H_β'(0)=β/(1−e^{−β}) (value one at β=0).

Under conditioning on eventual fixation, the weighted mass process x(S_{floor(n²t)}) converges in D([0,∞),[0,1]) to the diffusion started at zero, absorbed at one, with generator

L_β^+F(x)=x(1−x)F''(x)+(1−x) B_β(x)F'(x),
B_β(x)=β x coth(β x/2), with continuous value 2 at βx=0.   (2)

Its first hitting time τ_β of one is the limit of T_n/n², in law and in every fixed positive integer moment, under the rare-success conditioning. All assertions are uniform in starting vertex. For G(n,p_n^{edge}) with n p_n^{edge}/log n→∞, the same holds in probability conditionally on the graph.

The limiting absorption law is invariant under β→−β and stochastically nonincreasing in |β|. For s≥0 its Laplace transform is

E exp(−s τ_β)= y_{β,0}(1)/y_{β,s}(1),                       (3)

where y_{β,s} is the unique continuous Volterra solution on [0,1],

y(x)=x+∫_0^x (x−t)[β²/4+s/(t(1−t))] y(t) dt,

interpreting the endpoint integrands by continuity/integration, and y_{β,0}(1)=2 sinh(β/2)/β (value one at β=0). At β=0 this agrees with the independently derived neutral product law. The critical window |r_n−1|~1/n therefore gives an entire, exact family connecting neutrality to nonneutral selection. This theorem does not cover fixed r<1 on irregular graphs or triangular |β_n|→∞; the beneficial fixed-r theorem is separate.

## 2. Uniform generator approximation before conditioning

Use a Poisson attempted-update clock of rate n² (i.e. macroscopic diffusion time). Write Q_n for the unconditioned configuration generator. Let γ_n=r_n−1=β_n/n and D_n(k)=1+γ_n k/n. For a crossing edge u mutant, v wild, the two changing rates are n r_n/[D_n(k) deg(u)] and n/[D_n(k) deg(v)], with mass increments +w_v and −w_u. For each such edge, w_v/deg(u)=w_u/deg(v)=1/[D^{sum}_n deg(u)deg(v)] where D^{sum}_n=∑_u 1/deg(u). Hence the first mass-jump rate b_n(S) is exactly

b_n(S)= n γ_n/D_n(k) sum_cross w_v/deg(u).

Using uniform degree and cut bounds and w_v=(1+O(ε_n))/n as in the neutral companion, we obtain

b_n(S)=β x(1−x)+O(δ_n x(1−x)),
V_n(S):=sum_{S'} q(S,S')Δ²=2 x(1−x)(1+O(δ_n)),            (4)

where δ_n=ε_n+1/n+|β_n−β| and Δ=x(S')−x(S). These estimates are uniform even at single mutants and single wild vertices: the crossing sum of w_v/deg(u) is e(S,S^c)/(n d_n)(1+O(ε_n)) and x,1−x are relatively comparable with k/n,(n−k)/n. The quadratic intensity formula is n/[D_n(k)] times the sum of r_n w_v²/deg(u)+w_u²/deg(v) over crossing edges. The denominator D_n(k)=1+O(1/n), β_n bounded, and max jump ≤C/n. Thus for fixed C³ F the unconditioned generator on the mass is

Q_n(F(x))(S)=x(1−x)[F''(x)+β F'(x)+O_F(δ_n)],             (5)

with uniform error, by Taylor and third-jump-rate bound w_max V_n. The identity remains true at absorbing states, both sides zero.

## 3. Exact harmonic barriers and rare-success asymptotics

For real θ near β, H_θ is smooth in θ and x on compact parameter intervals, with derivatives in x uniformly bounded through third order and H'_θ bounded below by a positive constant. It solves H''_θ+θ H'_θ=0 and has endpoint values 0,1. Applying (5) uniformly to H_θ gives

Q_n H_θ(x(S))=x(1−x)[(β−θ) H'_θ(x)+O(δ_n)].

Choose a fixed sufficiently large constant K. The function H_{β+Kδ_n}(x(S)) is a supermartingale and H_{β−Kδ_n}(x(S)) a submartingale up to absorption. The graph is finite and connected, and r_n>0, so absorption almost surely follows by the same finite-state positive probability path argument as in the neutral proof. Optional stopping for bounded super/submartingales gives

H_{β−Kδ_n}(x(S))≤p_n(S)≤H_{β+Kδ_n}(x(S)).

Uniformly for θ near β, H_θ(x)/x is continuous and strictly positive on [0,1] when extended at zero by H'_θ(0); it is smooth in θ with bounded derivative. The squeeze proves

p_n(S)/H_β(x(S))=1+O(δ_n)                                 (6)

uniformly over x>0. This relative control, rather than an absolute diffusion approximation, is crucial because a single initial mutant has fixation probability of order 1/n. Since n w_v→1 uniformly, it gives the stated singleton probability limit.

## 4. A nearby conservative transform and finite-horizon path likelihood

Write H(S)=H_β(x(S)). The exact law conditioned on fixation is the Doob transform by p_n, harmonic for Q_n, with type-changing rates q^p(S,S')=q(S,S')p_n(S')/p_n(S) on nonempty configurations. Transitions to extinction have rate zero. Construct also a conservative finite-state Markov chain on these configurations with rates q^#(S,S')=q(S,S')H(S')/H(S), skipping self-transitions and using diagonal equal to negative total outgoing rates. The full set is absorbing. This is a valid positive-rate chain even though H need not be exactly harmonic for Q_n.

Claims (5) and H'>0 with H(x)≥c x give

|Q_n H(S)/H(S)|≤Cδ_n                                      (7)

uniformly over nonempty S, including full (value zero). For a fixed initial state and time horizon t, the conditional law P^p of the full configuration path is absolutely continuous with respect to the approximate chain law P^#. All allowed type-changing transitions between nonempty configurations have the same support (positive weights in both transforms). The standard finite-state path likelihood, obtained by multiplying jump-rate factors and exponential no-jump densities, telescopes exactly to

dP^p/dP^# = [(p_n/H)(S_t)/(p_n/H)(S_0)] exp(∫_0^t [Q_nH/H](S_u) du).       (8)

Indeed each jump-rate ratio is the ratio of p_n/H between its target and source; the total outgoing rate in the exact transform is the original rate because Q_n p_n=0, while that of the approximate chain is original plus Q_n H/H. The likelihood exponent has the displayed positive sign. The formulas remain valid at the full absorbing state.

By (6)–(7), this likelihood is uniformly between (1−Cδ_n)e^{−Cδ_n t} and (1+Cδ_n)e^{Cδ_n t} for n sufficiently large, with adjusted constants. Thus full configuration path total variation on every fixed horizon tends to zero, uniformly over nonempty starting states. This avoids differentiating p_n, which is not known to be a function of the mass alone.

## 5. Diffusion and absorption of the approximate transform

Let b_n^#, V_n^# be mass drift and quadratic intensity in the approximate chain. For x=x(S)>0, H is smooth with H≥c x and uniformly bounded derivatives. Taylor expansion of H at x gives

b_n^#= b_n +(H'_β(x)/H_β(x)) V_n+O(w_max V_n/x),
V_n^#=V_n+O(w_max V_n/x).

The estimates use ∑ q|Δ|³≤w_max V_n and |\Delta H|≤C|Δ|. Since xH'/H is bounded and V_n≤C x(1−x), and using (4), it follows uniformly that

b_n^#=(1−x)[β x+2xH'_β(x)/H_β(x)+O(δ_n)]
      =(1−x)[B_β(x)+O(δ_n)],
V_n^#=2x(1−x)+O(δ_n).

The elementary identity for B_β in (2) follows by substituting H'_β/H_β=β/(e^{βx}−1), interpreted continuously for β=0 and x→0. For all real β and x, B_β(x)≥2 since z coth z≥1. Therefore b_n^#≥c(1−x) for all nonabsorbed states and all large n; V_n^#≤C and, when x≥1/2, V_n^#≥c x(1−x), since H(x+Δ)/H(x)≥1−C/n there. Jump sizes unchanged.

Taylor expansion for C³ test functions now gives uniform convergence to (2), using the preceding drift/quadratic estimates and bounded remainder. The tightness and martingale-problem proof of the neutral companion applies verbatim: compact containment, bounded drift and second jump rate for Aldous, vanishing jumps, passage of bounded martingale identities to continuous limits. The limiting SDE has diffusion coefficient sqrt(2x(1−x)) and drift (1−x)B_β(x), Lipschitz on [0,1] including the removable singularity at zero. One-dimensional pathwise uniqueness follows by the standard Yamada–Watanabe criterion; weak existence follows from tightness. The law is therefore unique, and the approximation starts at x=w_v→0 uniformly. By (8) the exact conditional chain also has this path limit for each bounded horizon.

The same full-endpoint absorption control is essential. Fix α∈(0,1), F_α(x)=(1−x)^α. The exact strong-concavity argument from the neutral proof gives L_n^# F_α≤−c uniformly at nonabsorbing states: for x≤1/2 use decreasing concavity and b_n^#≥c, while for x≥1/2, 1−x≥w_min, w_max≤2(1−x), so curvature on all jump segments is bounded above by −c(1−x)^{α−2} and V_n^#≥c x(1−x). At x=1 the state is absorbing. Therefore approximate-chain absorption time σ_n^# has mean at most C(1−x)^α from all states and a uniform exponential tail by the Markov/strong Markov restart argument. The limiting diffusion has the same expected remaining-time bound by stopped Itô and monotone convergence as in the neutral proof. It hits each interior threshold with immediate crossing after first hit, by local nondegeneracy. Path convergence plus control of remaining time after crossing the threshold 1−η thus gives σ_n^#⇒τ_β, and exponential tails give all moments.

For the exact conditioned chain, its absorption-time event up to t depends only on the path on [0,t]. Equality of absorbing full state with mass one, together with (8), implies the absorption CDF has the same limit at each continuity point. Moreover for all t≥0 and n sufficiently large,

P^p(σ_n^p>t)≤(1+Cδ_n)e^{Cδ_n t}P^#(σ_n^#>t)≤C' e^{-c' t},

where the final constants are uniform (take n so δ_n is sufficiently small). This transfers all conditional moment convergence to the true chain, with no uncontrolled rare-event error. The absorption-time claim is therefore rigorous even when the original fixation probability tends to zero.

## 6. Exact limit law and symmetry

For β fixed, B_β(x) is even in β. Moreover z coth z is increasing for z>0: derivative is (sinh z cosh z−z)/sinh² z>0 because derivative of the numerator is 2sinh² z>0 and its value at zero is zero. Thus the conditioned diffusion drift is nondecreasing in |β| at every x. With the same driving Brownian motion, the standard one-dimensional diffusion comparison principle (Lipschitz drifts and common 1/2-Hölder diffusion coefficient, using the same zero-local-time criterion as pathwise uniqueness) orders solutions from the same initial condition. Hence their hitting times of one are stochastically nonincreasing in |β|. This is only a non-strict stochastic ordering claim.

For the Laplace transform, let A_β=x(1−x)(∂²+β∂) be the unconditioned diffusion generator. Its Doob transform by H_β is exactly (2). Seek F solving L_β^+ F=sF, F(1)=1, regular at zero. Writing u=H_β F yields A_β u=s u; put u=e^{−β x/2}v to obtain

v''=[β²/4+s/(x(1−x))] v,   v(0)=0, v(1)=e^{β/2}.

For s≥0 the fundamental solution y with initial values y(0)=0, y'(0)=1 has the Volterra form in (3). To justify the singular endpoints, divide by x, write f=y/x, and use integral kernel [(x−t)/x][β² t/4+s/(1−t)] for 0<t<x≤1. It is nonnegative and bounded by β²/4+s, since (x−t)≤x(1−t). The usual Volterra iterates are bounded by (C x)^j/j!, giving unique bounded solution f on (0,1] and continuous extension f(0)=1 by dominated convergence; continuity at one uses the same kernel bound. Hence y is continuous, y≥x, finite on [0,1], and twice differentiable on the interior by the integral equation. Near zero, y''=(β²/4)y+s(y/x)/(1−x) extends continuously, so y/x has continuous first derivative there; the differential equation then gives y''' continuous near zero and y/x is C² there. This suffices for the stopped Itô argument. In particular y(1)>0. For s=0 the explicit solution is 2 sinh(β x/2)/β (continuous β=0).

Set u(x)=e^{β(1−x)/2} y_{β,s}(x)/y_{β,s}(1). Then F=u/H_β is regular at zero, bounded and continuous on [0,1], with F(1)=1 and L_β^+F=sF on [0,1) by continuity at zero. Apply Itô to e^{-s t}F(Z_t) stopped upon hitting 1−η and bounded time; absolute boundedness gives valid optional limiting as time↑∞ (finite hitting), then η↓0 (finite absorption and continuity). Thus F(0)=E_0 e^{-s τ_β}. Since y'(0)=1 and H'_β(0)=β/(1−e^{−β}), we have

F(0)= e^{β/2}/[H'_β(0)y_{β,s}(1)]
    = [2 sinh(β/2)/β]/y_{β,s}(1),

proving (3), including β=0 by continuity. At β=0 this is the neutral Laplace law already evaluated in the preceding companion. No closed special-function expression for arbitrary β,s is asserted.

## 7. Discrete clock and random graph

The true conditioning event depends only on discrete update choices; the independent Poisson attempted clock stays independent under conditioning. If σ_n is the accelerated absorption time, conditional on T_n it is sum of T_n iid mean-one exponentials divided by n². The exact conditional uniform exponential tail of σ_n gives by Jensen bounded moments of T_n/n². Centered exponential-sum moments give σ_n−T_n/n²→0 in every fixed L^m under conditioning. The clock inverse converges uniformly on compact times in probability to identity, by the elementary Poisson martingale maximal inequality, so the continuous path limit with continuous sample paths transfers to discrete attempted time as in the neutral companion.

Finally for G(n,p_n^{edge}), choose d_n=(n−1)p_n^{edge}, ε_n=C sqrt(log n/(n p_n^{edge})). The cut-binomial Chernoff bound and union over all subsets of each size k≤n/2 yields simultaneous degree/cut bounds with probability→1 if n p_n^{edge}/log n→∞; complements and singleton cuts include all conditions. All error controls above are uniform over good graphs and vertices, proving the random-graph assertion in probability conditional on graph. No annealed moment over bad graphs or arbitrary sparse-degree extension is claimed.