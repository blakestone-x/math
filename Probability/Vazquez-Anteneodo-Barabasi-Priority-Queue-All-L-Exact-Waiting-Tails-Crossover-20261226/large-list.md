# Large-list Barabási queue: exact defective finite-waiting law, 3/2 tail and macroscopic mixture

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `ffbbdba61dccfd209ad2f377126fbbc21e326af923002e6478f0d9e116f38cf4`. Ordered L→∞ then t→∞ law only, no extrapolation to joint regimes. No external review or settled priority.

Independently internally audited companion, 26 December 2026; independent derivation and two mathematical audits passed. Parent exact fixed-list all-L tagged killed-chain and near-greedy results SHA f60769ec94ae777228deb365c6d0f8bdd6f90b700fbe86ce25832efd540b3035, source Anteneodo PRE80 041131 (2009) arXiv0907.4687 §III explicitly approximate waiting distribution Eq(18); source Fig6 and text note simulations power −3/2 at fixed p as L→∞ with approximate spurious −2, §IV studies avalanche return-time −3/2 rather than exact tagged waiting. Vázquez PRL95 248701 (2005) exact L=2 and greedy asymptotic prior, and source simulation/avalanche power-law observation credited. Exact stationary rank counts prior Anteneodo §II; use parent simple old-count derivation. Conventional exact-source/author searches all-L and large-L actual waiting found prior approximate or avalanche analysis, exact L2, no identical ordered-limit law; actual repo source/title gate zero. Priority provisional, no claim first observed −3/2 exponent, no experimental or accepted erratum claim. Same named source program, no separate solve count.

## 1. Theorem and precise two scales

Fix p∈(0,1), ε=1−p; L→∞. Same stationary fixed-list queue: each discrete step selects highest priority with probability p, otherwise one uniformly, replaces by fresh uniform [0,1] (continuous priorities transformed by CDF). T_L tagged fresh arrival waiting in steps, earliest1, priority x. Put a=p ε.

(i) Macroscopic waiting-time law:
    T_L/L => p δ_0 + ε Exp(rate ε).
Conditional on fixed priority x<ε, limit Exp(ε); for x>ε, limit zero. The atom at0 is faster component. Exact E T_L=L known, also mean1 of scaled limiting mixture; no new arbitrary-list mean claim.

(ii) For every x>ε, conditional finite waiting converges in distribution to proper integer-valued W_x with exact PGF below. Let defective finite-waiting distribution m_t=∫_ε^1 P(W_x=t) dx, t≥1, total mass p and survivor S_t=∑_{j>t}m_j. Then for fixed integer t≥1,
    lim_{L→∞} P(T_L=t)=m_t,
    lim_{L→∞} P(T_L>t)=ε+S_t,
and the exact tail constants
    S_t ∼ (4√(pε)/(3√π)) t^(−1/2),
    m_t ∼ (2√(pε)/(3√π)) t^(−3/2).
In particular
    lim_{t→∞} t^(3/2) lim_{L→∞} P(T_L=t)
      = 2√(p(1−p))/(3√π).
This is ordered L-first, then t; not claim jointly all t=o(L) or t~L. Low-priority component has positive macroscopic mass and may dominate finite-size waiting PMF at sufficiently long times. No claim at threshold priority exactly ε (measure-zero in integration), p simultaneous to0 or1, or changing list length dynamics.

## 2. Recall exact finite-L old-rank and marked matrix

Set m=L−1, c=ε/L, r=1−c, n=0,...,m. Define a_n=p+cn, b_n=c(m−n). Conditional threshold x∈(0,1), count of old items above x just after removal, before independent new arrival, is reversible birth-death P^(L)_x with up b_n(1−x), down a_n x for n≥1, holds otherwise; stationary row R^(L)_n explicit ratios
    R_{n+1}/R_n = b_n(1−x)/(a_{n+1} x), 0≤n≤m−1.
This is from Anteneodo stationary rank mechanism, parent exact derivation. Marked item survival matrix K^(L)_x=P^(L)_x−c I−p E00, nonnegative substochastic (all hold probabilities ≥c, and row0 after extra subtract p has b0 x); exact survival S_t^L(x)=R^(L) K^t1. Row sums r except n0 sum r−p; tag random-branch kill probability c and extra greedy kill p at n0. No independence of tag priority rankings beyond initial independent x. Stationary unique from per-slot refresh via positive random branch.

## 3. Macroscopic lower-priority component x<ε

Fix x∈(0,ε). The ratio in (2) decreases with n. For n/L→u∈[0,1), ratio tends
    g_x(u)= ε(1−u)(1−x)/[(p+ε u)x],
strictly decreasing and crosses1 at v=1−x/ε∈(0,1). In particular take any u_0∈(0,v). For sufficiently large L, all ratios n≤floor(L u_0)−1 exceed 1+η for some fixed η>0 (monotone ratio and limit at u0>1). Therefore R_0≤(1+η)^(-floor(L u0)) since total probability≥R_floor. This exponential smallness suffices; no full fluid approximation needed.

Define ~K=K+p E00=P−c I nonnegative row sum r, entrywise ≤P. Both ~K and K nonnegative and ~K≥K. Powers telescoping gives
    0≤r^t−R K^t1
      = R(~K^t−K^t)1
      = sum_{j=0}^{t−1} R ~K^j p E00 K^{t−1−j}1
      ≤p t R_0.
Indeed ~K^t1=r^t1; K^u1≤1; R ~K^j ≤ R P^j=R entrywise by nonnegative matrix order. No assumption on visited-state conditioning. For t=floor(sL), s≥0, t R0→0 while r^t=(1−ε/L)^floor(sL)→e^-εs. Thus T_L/L conditional x→Exp(ε). Also for each fixed t survival→1, hence finite-time PMF→0 at x<ε. x=0 boundary null, no need case.

## 4. Higher-priority component x>ε and exact PGF

Fix x∈(ε,1). Let
    A=p x, B=ε(1−x), Δ=x−ε=A−B>0, q=B/A<1,
    H=1−A−B=p(1−x)+ε x.
The finite-L ratios at any fixed n tend q, are decreasing with n, hence uniformly ≤q'<1 for sufficiently large L. Thus R^(L)_n converges to geometric R_n=(1−q)q^n on n≥0 (normalize by dominated geometric series; tails uniform). Fixed n marked kernel converges to substochastic infinite birth-death K: n≥1 up B, down A, hold H, no killing; n0 up B, hold ε x, kill p. For fixed t, finite initial n and nearest-neighbor moves use only finitely many n, so entry convergence and uniform geometric initial tails yield exact conditional finite-step survival convergence. Limiting killed process proper: ordinary birth-death with negative drift A−B from n≥1 hits0 a.s. (strong law of constant-increment random walk before hitting), repeated state0 killing chance p>0, eventual kill a.s. by Markov property. Thus W_x finite a.s. with this exact law and T_L|x⇒W_x on integers. In particular T_L/L|x→0 in probability, since tight.

Let g_n(z)=E_n z^W for limiting killed chain, 0<z<1. At n≥1,
    g_n=z[A g_{n−1}+H g_n+B g_{n+1}].
Characteristic equation
    B z λ²−(1−H z) λ+A z=0
has smaller root λ∈(0,1), larger root>1 (polynomial positive at0, negative at1 as z<1, leading positive). Bounded solution g_n=g_0 λ^n. At n0,
    g_0=z[p+ε x g_0+B g_1].
Hence g_0=z p/[1−z ε x−z B λ]. Root equation gives
    1/z−H=A/λ+B λ,
and H−ε x=p(1−x). Thus
    g_0 = λ/[x+(1−x)λ].
Average over stationary geometric R:
    g_x(z):=E z^{W_x}
      = [λ/(x+(1−x)λ)] · Δ/[Δ+B(1−λ)].                (1)

Write v=1−λ∈(0,1), η=1/z−1>0. Root relation equivalently
    η = Δ v + A v²/(1−v).                            (2)
This is unique v in(0,1) for η>0. At z→1 v→0. This exact scalar PGF is not source mean-field hazard.

Combining (i) low x and higher conditional law, integrate over x uniform by bounded convergence for bounded continuous scaled-time tests and for fixed t finite-survival probabilities. Since prior x threshold null, gives stated macroscopic mixture and defective finite probabilities. Total mass ∫_ε^1 1 dx=p. The limiting scaled mean1 is ε*(1/ε), matching exact finite mean; no joint tail limit inferred from this.

## 5. Integrated PGF singularity at critical priority; sharp survivor constant

Let F(z)=∫_ε^1 g_x(z) dx PGF of defective mass, F(1)=p. As z↑1 (η↓0), set Δ=x−ε∈(0,p). Here A≥pε=a>0, B≤a. Equation (2) gives uniform
    0<v≤min(η/Δ, √(η/a)).
Write g_x=g0·Δ/(Δ+Bv), g0=λ/[x+(1−x)λ]. Thus
    1−g_x = Bv/(Δ+Bv) + [Δ/(Δ+Bv)](1−g0).
For all x, 1−g0=x v/[1−(1−x)v]≤2v for η small. Its integrated contribution bounded by C∫₀^p min(η/Δ,√(η/a)) dΔ =O(η ln(1/η))=o(√η). For main term substitute Δ=y√η, extend integrand0 beyond p/√η. For fixed y>0, A,B→a and v/√η→w(y)=(√(y²+4a)−y)/(2a) from (2): v≤√(η/a) ensures bounded, any limit solves 1=y w+a w² and unique positive. Therefore
    Bv/(Δ+Bv) → (√(y²+4a)−y)/(√(y²+4a)+y).
Dominator min(1,a/y²) from v≤η/Δ. Integral of limit: y=2√a sinh u, ratio e^-2u, dy=2√a cosh u du, integral = √a(1+1/3)=4√a/3. Hence
    p−F(z) ∼ (4/3)√(aη) ∼ (4/3)√a √(1−z).           (3)
(The independent geometry lane computed same PGF and integral constant.)

Since m_j defective distribution on positive integers and S_t=∑_{j>t}m_j,
    p−F(z)=(1−z)∑_{t≥0} S_t z^t.
Equation (3) yields sum S_t z^t∼(4/3)√a(1−z)^−1/2. Standard Karamata Tauberian theorem for nonnegative sequences, followed by monotone density theorem for S_t decreasing, gives S_t∼(4/3)√a /Γ(1/2) t^-1/2 =4√a/(3√π) t^-1/2. More explicitly, Laplace version z=e^-s gives partial sums through t ∼(4/3)√a/Γ(3/2) sqrt(t); sandwich increments of these sums and monotonicity gives half that coefficient times t^-1/2. Monotonicity holds because S_t genuine survival.

## 6. PMF exponent rigorously (not mere derivative of an asymptotic)

We need separate regularity to turn survival asymptotic into mass asymptotic. For each x>ε, limiting K self-adjoint on weighted ℓ²(R) by geometric detailed balance A R_{n+1}=B R_n, holds/killing diagonal. Equivalent symmetric Jacobi matrix on ordinary ℓ² by isometry f↦√R f. Its subdiagonal/superdiagonal √(AB), diagonal at n≥1 H=p(1−x)+εx and at0 εx. Put α=p(1−x), β=ε x, αβ=AB. For finitely supported complex vector u=(u_0,u_1,...),
    <u,~K u>=∑_{n≥0} |√β u_n+√α u_{n+1}|² ≥0.
This exact bidiagonal factorization verifies positive semidefiniteness (geometry lane independent check). Also ||K||≤1 on ℓ²(R): by sub-Markov row Jensen |K f|²≤K |f|², then ∑ R K f² ≤∑ R f² by reversibility and row sums≤1. Thus spectral measure ν_x of unit constant vector has support [0,1] and survival R K^t1=<1,K^t1>_R =∫λ^t ν_x(dλ). Consequently each conditional mass S_{t−1}(x)−S_t(x)=∫λ^(t−1)(1−λ) ν_x is nonincreasing in t, and integrated defective m_t is nonincreasing. No negative spectral mode, no need to differentiate an uncontrolled error.

Since S_t=∑_{j>t}m_j∼C t^-1/2 with C=4√a/(3√π), monotone density theorem for a regularly varying survivor yields
    m_t∼(C/2)t^-3/2.
Elementary proof: for h=⌊δ t⌋ and 0<δ<1, compare m_t to average of masses on [t,t+h] and [t−h,t] by monotonicity, substitute S asympt at endpoints, divide by t^-3/2, send δ↓0. Thus coefficient 2√a/(3√π), as claimed. This is the waiting probability (not avalanche return-time) and is ordered L-first large t; source power-law observation credited.

No assertion of a joint intermediate t_L law from this argument. In particular low-priority random kills at rate ε/L produce finite-L probability of long waits of order L^-1, which can compete with t^-3/2 before t approaches order L, so blanket extension to t=o(L) would be unjustified. Parent fixed list near-greedy regime is a different ordered/joint limit (p→1 at fixed L), not conflated here.
