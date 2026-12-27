# Hyperbolic linear spin waves: exact joint distance–temperature crossover and elementary sphere-return bound
AI-assisted companion dated 27 December 2026. Two independent internal mathematical audits passed; priority provisional. This is a companion to the team's already public December 26 resolution of source Eq52, not a new named solve, and no claim about an interacting magnet, thermal transition, material/device, or experimental effect.

## 1. Exact prior, scope and statement
A. Hickey and J. Maciejko, *Magnetic long-range order at finite temperature in two-dimensional hyperbolic lattices*, arXiv:2606.27422v2 (https://arxiv.org/pdf/2606.27422), Phys Rev B114 134430 2026 DOI10.1103/bbzf-dzrc. §III.E Eqs43,44,47,48,52 give normalized equal-time transverse staggered shell average and conjecture the inverse graph-volume entropy length at T=0; they explicitly leave temperature dependence beyond scope. Appendix D43,D44,D52–55 proves Bethe special case and Appendix E continuum, both prior. Crucially, this team's public repository already proves Eq52 and sharp shell-factor Θ(n^-1/2/Q_n) at zero T and Θ(1/Q_n) at each fixed positive T within this model: https://github.com/blakestone-x/math/blob/7505b4325c493c13f56737795a464e89e7add46a/Mathematical-Physics/Hickey-Maciejko-Hyperbolic-Antiferromagnet-Entropy-Correlation-Length-LSWT-20261226/manuscript.md , §5 fixed-temperature proof and §3 Ancona-based uniform Green shell bound. Do not republish that result as novel. We add exact relative joint T_n,n crossover, no Green-shell constant convergence needed, and an elementary sphere-return proof avoiding Ancona. Current repo search exact source exposed the parent and full manuscript §5 confirms fixed positive temperature only (not uniform or scaling profile). Direct specialty prior not complete; no first-priority claim.

Let G infinite connected q-regular vertex-transitive bipartite graph, Gromov δ-hyperbolic, symmetric simple walk transition P=A/q on ℓ²(V), ρ=||P||<1. Applies to source's infinite regular bipartite hyperbolic tilings (not finite open clusters). Fix root o, S_n={x:d(o,x)=n}, Q_n=|S_n|, ordinary Green shell mass
G_n=Σ_{k≥0} Pr_o(X_k∈S_n).
Write v=lim |X_k|/k>0 the deterministic walk speed, and l_n=floor(n/(2v)). Let exchange J>0, spin length S>0, b=JSq/(2T) for positive absolute energy temperature T, b=∞ if T=0. This is exactly the parent harmonic normalization. Define 
a_l(b)= b^-1 Σ_{m∈Z} [1+π²m²/b²]^(-l-1) for 0<b<∞, and a_l(∞)=c_l=binom(2l,l)/4^l.
For the source staggered shell correlation weight W_n(T)=Q_n C̄⊥(na;T) in infinite bulk LSWT:
**For every temperature sequence T_n∈[0,∞),**
W_n(T_n) / [G_n a_{l_n}(b_n)] → 1.
No convergence of G_n is required; 1≤G_n≤C uniformly, and it is an ordinary unweighted random walk occupation observable. Consequently:
- if b_n/√l_n→∞ (T_n√n→0), then W_n/G_n ∼1/√(π l_n) ∼√(2v/(π n));
- if b_n/√l_n→B∈(0,∞), then √l_n W_n/G_n→ F(B)=B^-1 Σ_{m∈Z} exp(−π²m²/B²);
- if b_n/√l_n→0, then W_n/G_n∼1/b_n=2T_n/(JSq).
This is a sharp theta-function crossover at temperature order n^-1/2. It also gives uniform bounds W_n(T)≈_G n^-1/2+2T/(JSq) for n≥1 and all T≥0 in the actual quadratic model. The source's exponential entropy scale follows from the already public parent but is not a separate new claim. The normalization by G_n is essential: no assumption or assertion G_n converges, and no directionwise pointwise correlator law.

## 2. Exact positive coefficient expansion
On bipartite graph the source's zero-T Bogoliubov even kernel is q/√(q²−A²) and the odd coefficient is minus A/√(q²−A²) before staggering. Parent established this for all infinite regular bipartite graphs with ||P||<1, and finite T multiplies by coth(JSq√(1−P²)/(2T)). Stagger removes the odd sign; with e=n mod2 the kernel is P^e f_b(P²), where
f_b(x)=(1−x)^-1/2 coth(b√(1−x)),
f_∞(x)=(1−x)^-1/2.
Mittag–Leffler partial fractions coth z/z=1/z²+2Σ_{m≥1}1/(z²+π²m²) imply f_b(x)=Σ_{l≥0}a_l(b)x^l with a_l as above. Expansion converges in operator norm since x=P² has norm ρ²<1 and the positive m terms are summable for any fixed b. Exactly
W_n(T)=Σ_{k≥0} a_{floor(k/2)}(b) Pr_o(d(o,X_k)=n),
because walk reaches shell only with parity n, and time k=2l+e corresponds to P^e(P²)^l. All summands nonnegative, and k≥n.

For finite b let F_l(u)=(1+u²)^(-l-1), decreasing for u≥0. The integral comparison for sum over m≥1 gives
|a_l(b)−(2/π)∫₀∞ F_l(u)du|≤1/b.
The integral is c_l by beta/gamma identities, equal to binomial coefficient. Also a_l(b)≥1/b. Hence absolute difference ≤1/b, and a_l(b)≥max(1/b,c_l−1/b)≥(c_l+1/b)/3, while a_l(b)≤c_l+1/b. This comparison is uniform over every l≥0,b>0 and extends to ∞. For b fixed, a_l decreases with l; c_l≈(l+1)^-1/2.

For l→∞ and b/√l→B>0 finite, multiply series by √l and pass to limit. For each m, (1+π²m²/b²)^(-l-1)→exp(−π²m²/B²). Uniform domination by (1+c m²)^-1 for large l follows from (1+x/l)^l≥1+x, since b²/l bounded above. Thus dominated summation yields stated theta series. If b/√l→∞, |a_l−c_l|≤1/b=o(l^-1/2); if b/√l→0, 1/b≤a_l≤1/b+c_l implies a_l∼1/b. These cover every sequence by subsequence. In particular for k_l/l→1 and arbitrary b_l∈(0,∞], one has a_{k_l}(b_l)/a_l(b_l)→1: for any subsequence select limiting b_l/√l∈[0,∞], apply appropriate preceding case and note b_l/√k_l has same limit. Monotonicity additionally makes the ratio uniform over |k/l−1|≤ε_l→0. For coarse constant multiplier k/l bounded above/below, uniform comparison already gives bounded ratio.

## 3. Elementary exponential conditional return to a sphere
This lemma replaces the prior Ancona-based Green argument and in fact holds for any bounded-degree symmetric nearest-neighbor walk on a graph with ℓ² norm ρ<1 and δ-hyperbolic geodesic metric, with constants depending only on degree bound, ρ, δ. Let x∈S_n(o). Uniformly in o,n,x:
Pr_x(X_k∈S_n(o))≤C e^{-c k}.   (1)
Proof. A ball of radius r has size≤C₀(q+1)^r. Any finite set D has Pr_x(X_k∈D)≤ρ^k √|D| by ℓ² Cauchy–Schwarz. Choose ε>0 small enough that ρ(q+1)^{ε/2}<1. Then probability of displacement d(x,X_k)<ε k is exponentially small.

For any endpoint y∈S_n(o) of displacement d=d(x,y)≥ε k, choose point m on a geodesic [x,y] with distance l≈d/2−δ−1 from x (integer rounding downward if needed). For sufficiently large k this l nonnegative. By thin triangle m is within δ of either [x,o] or [y,o]. The latter is impossible when l<d/2−δ: if z∈[y,o] with d(m,z)≤δ, then d(y,z)≥d−l−δ, hence n=d(o,x)≤l+δ+d(o,z)≤n−d+2l+2δ<n. Thus there is z on the fixed geodesic [x,o] within δ (or δ+1 with rounding) of m, and d(x,z)≥d/2−Cδ−C. Also d(x,z)≤d+δ≤k+δ. This works for a fixed arbitrary choice of [x,o] and geodesic [y,o].

Any k-edge path from x to y stays logarithmically close to each point of some fixed geodesic [x,y] in the following one-way sense: every point on [x,y] has distance at most δ ceil(log₂ k)+1 to the path. Split the path into two halves at its middle vertex, apply thin triangle to [x,y] and the two geodesic halves, and recurse on the selected half geodesic; after ceil(log₂ k) steps only a single edge remains. Therefore, the actual k-step walk with such endpoint must hit a ball B(z,L_k) where z ranges over at most k+C vertices of [x,o] at distance≥ε k/2−Cδ−C from x, and L_k=C'(δ+1)(1+log k). For large k each such ball lies at distance≥ε k/4 from x and has polynomial cardinality in k. The probability of hitting it at any time is at most
Σ_{j≥ε k/4} ρ^j √|B(z,L_k)|≤ (1−ρ)^-1 ρ^{ε k/4} poly(k).
Union over at most k+C possible centers gives exponential small bound uniform in o,n,x. Adjust constants for finitely small k, proving (1). No shadow estimates, stationarity, isoperimetric direction count, or Ancona needed.

Let τ_n be first sphere hitting time. It is almost surely finite: spectral tail for P_o(X_k∈B_n)→0 and nearest-neighbor path must hit S_n before leaving. By strong Markov at τ_n, expected number N_n of all visits to S_n satisfies
1≤G_n=E N_n=E[Σ_{j≥0}1{X_{τ_n+j}∈S_n}]≤Σ_{j≥0}Ce^-cj≤C₁.
Moreover expected visits with j≥m after τ_n are uniformly O(e^-cm), and on any event measurable at τ_n the expected total visits conditioned on first-hit history are bounded by C₁. This is stronger than the uniform ordinary Green shell occupation used in the parent.

## 4. Deterministic linear escape speed without an implicit directional independence claim
By vertex transitivity choose once automorphisms g_1,...,g_q mapping o to its q neighbors. Let iid indices J_i uniform and take G_k=g_{J_1}...g_{J_k}, X_k=G_k o. Conditional on accumulated automorphism G_k this is uniform over neighbors of X_k, hence correct simple walk. Define a_{m,n}=d(o,g_{J_{m+1}}...g_{J_n}o). Triangle inequality and isometries give subadditivity a_{0,n}≤a_{0,m}+a_{m,n}; iid shift ergodic and 0≤a_{0,n}≤n. Kingman's subadditive ergodic theorem yields |X_n|/n→v deterministic a.s. and L¹. The ℓ² small-displacement bound in Section3 with x=o shows Pr(|X_k|<ε k) exponentially small, so Borel–Cantelli v≥ε>0. No Gromov-boundary theorem is used for the speed. Since τ_n≥n→∞, at hitting |X_{τ_n}|=n, evaluation of the pathwise speed limit along τ_n yields τ_n/n→1/v a.s.

## 5. Exact Green-normalized crossover
Set l_n=floor(n/(2v)), b_n arbitrary including ∞, d_n=a_{l_n}(b_n)>0. For every k≥n, monotonicity and uniform comparison in Section2 imply
a_{floor(k/2)}(b_n)/d_n ≤ a_{floor(n/2)}(b_n)/d_n ≤C_v
for n large, uniformly in b_n. We show
Σ_{k≥0} Pr_o(X_k∈S_n) |a_{floor(k/2)}(b_n)/d_n−1|→0.
Choose deterministic ε_n↓0 sufficiently slowly that Pr(|τ_n/n−1/v|>ε_n)→0 and ε_n n→∞ (possible by convergence in probability). On the bad event measurable at τ_n, expected all shell visits ≤C₁ times its probability, so its contribution to the above absolute difference is o(1). Visits with lag j=k−τ_n>ε_n n similarly contribute o(1) by (1) and strong Markov, regardless of good event. On all remaining visits k/n=1/v+O(ε_n), and floor(k/2)/l_n=1+O(ε_n+1/n). The all-sequence coefficient ratio in Section2, using monotonicity to squeeze endpoint indices, gives uniform a_floor(k/2)/d_n→1 on this range, and expected visit count ≤C₁. Thus the sum tends zero, proving W_n(T_n)/d_n−G_n→0. Since G_n≥1, divide by G_n to obtain exact relative asymptotic. Plugging the coefficient scaling yields the three crossover cases. Uniform comparability also follows from a_{floor(k/2)}≲n^-1/2+1/b for k≥n, bounded occupancy, and first-hit by Cn with probability bounded away from zero (spectral escape, or speed), giving matching lower for n sufficiently large; adjust finite n by first-hit prescribed path. No limit of G_n asserted.

For regular hyperbolic tessellation applicability of hyperbolicity, transitivity and spectral gap is as established in public parent §4: graph quasi-isometric to hyperbolic plane, degree bounded, nonamenable by discretized hyperbolic isoperimetry, bipartite as p even. Tree case also applies. All statements are for infinite quadratic linear spin-wave correlator with global zero modes excluded, no finite-cluster approximation or interacting finite-temperature validity claim. In particular T_n may be mathematically large without physical reliability of LSWT. Existing Eq52 resolution, prior Bethe and continuum, and prior fixed-T theorem explicitly credited. No public edits.