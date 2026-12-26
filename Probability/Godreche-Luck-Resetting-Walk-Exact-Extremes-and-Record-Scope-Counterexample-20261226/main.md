# Godrèche–Luck stochastic resetting random walks: exact fixed-reset extremes, weak-reset trajectory theorem, and failure of asserted wider equivalence

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `141b115c3b98893fddb7e04f5e56481aa74f1639ef7cd509d41ee25eb7d96503`. No external peer review or settled priority. The source Eq.5.9 is a generating function rather than a block-tail identity; the proof uses an independent tilted memoryless derivation of the exact block-tail coefficient.

Internally audited mathematical proof, 26 Dec 2026. Source C. Godrèche, J.-M. Luck, Maximum and records of random walks with stochastic resetting, arXiv:2203.01102v2 https://arxiv.org/pdf/2203.01102v2, J. Stat. Mech. (2022) 063202, DOI10.1088/1742-5468/ac6d60. Eq1.1 physical model, Eq3.1 / §3.1 p9 asserts trajectory maximum proportional to record count when r≪n^{-2/3}, including fixed nr, under continuous symmetric finite-variance increments. We give rigorous joint functional convergence for fixed nr, and an explicit finite-variance counterexample to the wider assertion (not an accepted erratum). §4.2 pp19–21 proposes heuristic fixed-r extremes with unknown effective factor; in particular Eq4.13's power-tail amplitude is not predicted. We derive exact Fréchet normalization and mean constant, and general Cramér-regime Gumbel law with renewal overshoot constant. Prior GL Eqs3.4, 5.11–5.12, §5.1 exact exponential model and universal record mean (credited earlier paper [2]) are used, not new. Standard regenerative EVT, Donsker, Spitzer ladder-height identity, renewal overshoot theorem, exponential tilting and heavy-tail one-big-jump arguments are classical. Evans–Majumdar–Schehr 2020 resetting review DOI10.1088/1751-8121/ab7cfe discusses iid excursion maximum heuristic for continuous Brownian resetting, distinct from our exact discrete heavy-tail factor. Conventional source-ID/title/author searches found no direct exact discrete correction/prefactor/full joint theorem, specialist priority provisional. Internal repository exact 2203.01102 query zero. No external review.

## 1. Setup and main results

At each integer time independently reset to zero with probability r, otherwise add an independent increment ξ. Start at zero. A reset replaces a jump (not an additional jump). Write X_j for position, \(M_j=\max(0,X_1,\ldots,X_j)\), \(R_j\) for strict upper records excluding initial zero.

**A. Fixed 0<r<1, regularly varying positive tail.** Suppose \(\bar F(x)=P(\xi>x)\) regularly varying at infinity with index −θ, θ>0. No symmetry required for this part. Choose a_n>0 so \(n(1-r)\bar F(a_n)\to1\). Then \(M_n/a_n\Rightarrow Z_\theta,\ P(Z_\theta\le y)=e^{-y^{-\theta}}, y>0\). For θ>1, \(E M_n/a_n\to\Gamma(1-1/\theta)\); positive moments of order p<θ converge to \(\Gamma(1-p/\theta)\). If source symmetric density \(\rho(x)\sim A |x|^{-1-\theta}\), then
\[
 E M_n\sim \Gamma(1-1/\theta)\left((1-r)A n/\theta\right)^{1/\theta},\quad \theta>1.
\]
This identifies the unknown Eq4.13 prefactor exactly. If θ≤1 we claim the distribution and p<θ moments, not finite mean at θ=1 with arbitrary slowly varying tails.

**B. Fixed r, light-tail Cramér regime.** Suppose increment law absolutely continuous, and some κ>0 satisfies \((1-r)E e^{\kappa\xi}=1\) with moment generating function finite in a neighborhood of κ. Let P_κ be the exponentially tilted increment law \(dP_\kappa(\xi)=(1-r)e^{\kappa\xi}dP(\xi)\); its walk has positive mean. Let H be its first strict ascending ladder height, with finite positive mean. Define
\[
 C=\frac{1-E_\kappa e^{-\kappa H}}{\kappa E_\kappa H}>0,\qquad b_n=\kappa^{-1}\log(nr C).
\]
Then \(\kappa(M_n-b_n)\Rightarrow G\) standard Gumbel, CDF \(e^{-e^{-x}}\), and \(E M_n=b_n+\gamma_E/\kappa+o(1)\). In particular the exact constant beyond leading logarithm is determined. This covers symmetric bounded increments and many exponential/superexponential laws when positive jumps occur, not arbitrary light tails at mgf endpoint lacking a genuine root. Arithmetic/lattice oscillations not claimed.

**C. Correct weak-reset theorem, fixed nr_n.** For continuous symmetric nondegenerate finite-variance increments, variance σ²=2D, and \(nr_n\to u\in[0,\infty)\), on every bounded physical time interval [0,T] the maximum and record processes jointly satisfy
\[
 \left(\frac{M_{\lfloor nt\rfloor}}{\sigma\sqrt n},
       \frac{\sqrt D\,R_{\lfloor nt\rfloor}}{\sigma\sqrt n}\right)
 \Rightarrow (\mathcal M_u(t),\mathcal M_u(t)),
\]
where \(\mathcal M_u\) is the cumulative maximum of a standard Brownian motion reset to zero at independent rate-u Poisson times. Both coordinate limits are continuous, and sup over [0,T] of their difference converges to zero in probability. Thus the source fixed-nr scaling relation is valid rigorously, including joint trajectory—not just mean—convergence. No local density convergence is asserted.

**D. Counterexample to the wider r≪n^{-2/3} statement; exact moving heavy-tail maximum.** Take symmetric continuous increments with regularly varying positive tail index −θ, 2<θ<3, so variance finite. For \(r_n=n^{-\beta}\) with \(2/3<\beta<2/\theta\), the asserted wider condition holds. Select a_n with \(n\bar F(a_n)\to1\). In fact for any 0<β<2/θ (and β<1) we have
\[
  M_n/a_n\Rightarrow Z_\theta,\qquad R_n/a_n\to0
\quad\text{in probability}.
\]
Hence in the wider asserted regime M_n and \(\sqrt D\,R_n\) are not asymptotically proportional; their ratio diverges in probability (with infinity if R_n=0). The fixed-nr result C is unaffected.

## 2. Exact regenerative decomposition, all fixed-r results

Let L be number of successful non-reset jumps before the next reset, \(P(L=m)=r(1-r)^m,\ m\ge0\), independent of increments. An excursion is this finite ordinary walk followed by the reset step, of length L+1. Let B=max(0,S_1,...,S_L), with S ordinary partial sums. Successive excursions (length, path, maximum) iid. They may have zero jumps. Let K_n be number of completed resets by step n, binomial(n,r). In a coupling with full iid excursions,
\[
 \max_{1\le j\le K_n}B_j\le M_n\le\max_{1\le j\le K_n+1}B_j.
\]
On K_n∈[(r−ε)n,(r+ε)n], deterministic fixed-size bounds follow, with floors/ceilings. This event has probability→1 exponentially for each fixed ε∈(0,r), regardless of dependence between K_n and excursion maxima. Therefore whenever block maxima satisfy \(rn P(B>y_n)\to\Lambda\), sandwich and iid maxima give \(P(M_n\le y_n)\to e^{-\Lambda}\), sending ε↓0. This uses real resetting probability as excursion rate, not an effective number guessed from stationary correlations.

### Heavy tail (A)

For a fixed m≥1 let B_m=max_{0≤j≤m}S_j. Then \(P(B_m>x)\sim m \bar F(x)\). Lower bound: one increment > (1+ε)x and all other absolute increments ≤ε x/m, so the partial sum at that increment exceeds x; disjoint events over location, each with prob asymptotic \((1+ε)^{-\theta}\bar F(x)\) because other increments finite a.s. Upper bound: if max partial sum>x, sum positive increments>x. Either some increment >(1−ε)x, or at least two positive increments > εx/m (otherwise total≤x). The latter union probability O_m(\bar F(εx/m)^2)=o(\bar F(x)). Let ε↓0. This does not require a symmetric negative tail.

To pass to geometric L, \(P(B_m>x)\le m\bar F(x/m)\) for m≥1. Potter bound for regular variation gives for x/m≥x_0 and x≥x_0, ratio ≤C m^{θ+δ} for any fixed δ>0. If x/m<x_0, use probability≤1 and lower tail bound \(\bar F(x)\ge c x^{-\theta-\delta}\) for large x, implying ratio ≤C m^{θ+δ}. Hence ratio is dominated by a polynomial in m, summable against geometric L. DCT:
\[
 P(B>x)\sim E L\,\bar F(x)=\frac{1-r}{r}\bar F(x).
\]
Apply the sandwich at y_n=a_n y: \(rn P(B>a_n y)\to y^{-\theta}\). For moments use deterministic upper \(M_n\le\max_{j≤n+1}B_j\), union bound and tail asymptotic/Potter: for y≥1 and n large, \(P(M_n/a_n>y)\le C y^{-\theta+\delta}\) with δ chosen so p<θ−δ. Dominated tail integration yields convergence of pth moments. This proves the exact amplitude from power density, since tail integral asymptotic A x^{-θ}/θ. Negative jumps need only finite values a.s.

### Cramér case (B)

Let \(\tau_x=\inf\{j≥1:S_j>x\}\) for x>0. Block event B>x exactly τ_x≤L. Thus \(\Pr(B>x)=E[(1-r)^{\tau_x};\tau_x<\infty]\). For each finite j, change measure with product likelihood \((1-r)^j e^{\kappa S_j}\) to obtain \(E[(1-r)^j;\tau_x=j]=E_\kappa[e^{-\kappa S_j};\tau_x=j]\). Sum nonnegative terms. Tilted drift is positive: M(κ)=1/(1-r)>M(0)=1 and convex mgf implies M'(κ)>0; finite by neighborhood assumption. Thus τ_x finite a.s. under tilt and
\[
 P(B>x)=e^{-\kappa x}E_\kappa[e^{-\kappa(S_{\tau_x}-x)}].
\]
Under tilt, strict ascending ladder heights iid with law H. H finite mean: choose small ε>0 such that E_κ e^{-εξ}<1 by positive tilted drift. Then first strict positive time τ_0 satisfies \(P_\kappa(\tau_0>j)\le P_\kappa(S_j≤0)\le(E_\kappa e^{-εξ})^j\). Also H≤ξ_{\tau_0}^+ because pre-crossing position≤0; integrability follows from \(E_\kappa\sum_{i≤\tau_0}\xi_i^+=E_\kappa\tau_0 E_\kappa\xi^+\) by Tonelli and independence before step i. The ladder law is nonarithmetic since increment law absolutely continuous and τ_0 countable (each S_j absolutely continuous). First crossing x is renewal crossing by accumulated iid H. Classical finite-mean nonarithmetic renewal overshoot theorem gives limiting residual distribution with density \(P_\kappa(H>y)/E_\kappa H\), y>0. Test bounded continuous exp(−κy) and Tonelli to obtain
\[
 P(B>x)\sim C e^{-\kappa x},\quad C=\frac{1-E_\kappa e^{-\kappa H}}{\kappa E_\kappa H}.
\]
Since H>0 a.s., C>0. This is exact constant, even without solving source integral equation. Sandwich at y_n=b_n+x/κ proves Gumbel.

For expectation, positive tails of \(\kappa(M_n-b_n)\) for x≥0 bounded by \(C_1 e^{-x}\) uniformly n sufficiently large (union over n+1 block maxima; tail asymptotic exponential). Negative tails for 0≤x≤κ b_n−κ x_0 use at least floor(rn/2) completed cycles except exponentially small probability e^{-c n}, and \(P(B>b_n-x/\kappa)\ge C_2 e^{-\kappa b_n+x}\). Then \(P(\kappa(M_n-b_n)<-x)\le \exp(-c_1 e^x)+e^{-c_2n}\), uniform in that range. For κ b_n−κ x_0<x≤κ b_n the same probability ≤P(M_n<x_0)≤e^{-c_3n} by fixed-tail block estimate, and beyond κ b_n zero since M_n≥0. Error integrates over O(log n), hence vanishes. Tail layer cake yields mean convergence to Euler gamma. The exact Cramér coefficient agrees with source symmetric exponential test: for density \(β e^{-β|\xi|}/2\), κ=β√r; tilted positive increments have exponential memoryless rate β−κ, so H has same exponential law on crossing; C=(β−κ)/β=1−√r. This confirms source exact scale independently; for general laws constant is non-universal.

## 3. Weak reset fixed nr: rigorous trajectory theorem

For each excursion use an independent full infinite ordinary walk, stopped at its independent reset length; this realizes all excursion paths. For a continuous symmetric finite-variance ordinary walk, strict ladder pairs (waiting time, height) are iid by strong Markov. The ascending height H_i>0 has finite mean \(\mu=\sigma/\sqrt2=\sqrt D\), the classical Spitzer identity cited in source Eq3.4. Record number by length nT is O_p(√n): each step j is a record with probability \(q_j=P(S_1>0,\ldots,S_j>0)=\binom{2j}j4^{-j}\) by reversal plus Sparre Andersen, so expected number O(√n). This does not require independence of height and waiting time.

Define ordinary cumulative height error E_k=Σ_{i≤k}(H_i−μ). By SLLN, for every fixed A, sup_{k≤A√n}|E_k|/√n→0 a.s.; this follows by controlling all k≥K by εk and finitely many k<K separately. Hence the same holds in probability up to the actual number of ladder records by nT, truncating with the preceding tight bound. Also max height increment up to that count divided by √n→0, from differences E_k−E_{k−1} and μ/√n.

In an excursion, any new global records are a suffix of its ordinary record sequence up to the current time (possibly empty). At the first ordinary record exceeding the previous global maximum, the global increment is the ordinary ladder increment MINUS the nonnegative gap from prior ordinary height to old global maximum, at most that single ladder increment. Thereafter every ordinary record increment equals the global increment. Thus the discrepancy in total new global maximum height minus μ times number of new global records, uniformly over all times within the excursion, is bounded in absolute value by 2 sup|E_k|+max H_i of that ordinary walk (same bound covers arbitrary suffix via difference of prefix sums). Across all excursions, sum these bounds. Since nr_n→u, number of excursions intersecting [0,nT] is tight (reset count mean≤constant). For any finite deterministic bound on this number, couple that many independent infinite ordinary walks, and apply the estimates to each; no conditioning on number of records or heights. Let the bound grow. This proves \(\sup_{t≤T}|M_{\lfloor nt\rfloor}-\mu R_{\lfloor nt\rfloor}|/\sqrt n\to0\) in probability.

Reset time point process in [0,T] converges to independent rate-u Poisson process: for disjoint intervals binomial independent counts and rare-event limit; no repeated points and no fixed endpoint reset in the limit. Given finitely many reset times, apply independent Donsker paths from each excursion (scaled time step 1/n and amplitude σ√n), stopped at those times; joint convergence with reset times by independence. On a compact interval where limiting reset times are distinct and not endpoints, align reset times by increasing piecewise-linear time changes, and use uniform convergence of each ordinary walk to its continuous Brownian limit in Skorokhod coupling. Reset discontinuities are aligned; endpoint position may be replaced by zero at the exact reset instant, as in model. This yields convergence of the reset position process in J1. The cumulative maximum mapping is continuous in J1 at these paths, directly since max commutes with increasing time change, and limiting cumulative maximum is continuous (reset jumps go to zero which cannot exceed past maximum, while within excursions path continuous). Thus convergence of scaled cumulative maxima; pair with uniform record discrepancy by Slutsky. The stated joint theorem follows. In particular no unjustified LLN conditioned on stopped ladder count or ignored inter-reset overshoots. The classical Brownian-reset maximum law is source scaling function, not claimed new.

## 4. Exact moving heavy-tail maximum and counterexample

Suppose symmetric continuous increments with \(\bar F\in RV_{-\theta}\), θ>2, r_n=n^{-β}, 0<β<2/θ<1, and n tail(a_n)→1. The reset times are independent of the increments, and the actual jump at time j is non-reset ξ_j. Let \(J_n=\max(0,\xi_j:\text{non-reset times }j≤n)\). Because the pairs (reset mark, increment) independent across times,
\[
 P(J_n≤a_n y)=[1-(1-r_n)\bar F(a_n y)]^n\to e^{-y^{-\theta}},\ y>0.
\]
We prove \(M_n-J_n=o_p(a_n)\), not just one-sided lower bound.

Fix large constant K>0. With prob→1 all blocks of non-reset steps in first n have length at most \(d_n=\lceil K r_n^{-1}\log n\rceil\): union over n possible starting indices gives \(n(1-r_n)^{d_n}\le n^{1-K}\). Let \(h_n=a_n/(\log n)^2\). Since tail symmetric, Potter gives \(P(|\xi|>h_n)=O(n^{-1}(\log n)^{2(\theta+1)})\); hence probability two absolute jumps exceeding h_n in the same block is bounded, on the length event, by union over at most n d_n pairs, \(O(d_n n^{-1}(\log n)^{4(\theta+1)})=o(1)\) since β<1. Independence of increments at distinct indices enough for this bound, even ignoring reset locations in candidate nearby pairs.

Define truncated increments \(\xi'_j=\xi_j 1_{|\xi_j|≤h_n}\), centered by symmetry, variance≤σ², |ξ'|≤h_n. For each possible starting index i, maximal Bernstein for independent bounded centered sums over at most d_n steps yields probability of any absolute partial sum >δ a_n at most
\[
 2\exp\left[-\frac{\delta^2 a_n^2}{2(d_n\sigma^2+h_n\delta a_n/3)}\right]
 \le 2 e^{-c_\delta(\log n)^2}
\]
for large n, because a_n=n^{1/θ+o(1)}, d_n=n^{β+o(1)}, β<2/θ and h_n a_n=a_n²/(log n)². The maximal inequality follows by the usual exponential submartingale/Doob bound for the Bernstein mgf, or union over partial-sum lengths at an additional polynomial factor. Union over n starts remains o(1). Consequently on an event of prob→1, every excursion contains at most one large absolute increment, and every truncated partial sum from its start is bounded by δ a_n. If a block has positive jump >h_n, its maximum differs from that jump by at most δ a_n; if its only large jump is negative, block maximum ≤δ a_n. Blocks with no large jump have max≤δ a_n. Thus global M_n differs from J_n by ≤δ a_n+h_n, taking also account of J_n≤h_n when no positive large jump. Since δ>0 arbitrary, result follows, including truncated last excursion. Hence M_n/a_n converges exactly to the Fréchet law in this moving regime.

For records, use the exact prior universality of E R_n for every finite n and r in symmetric continuous model: source Eq5.11 and Eq5.12 explicitly identify it with expected maximum of symmetric exponential increments of unit scale. This is an exact identity before any limits, so applies to triangular r_n. We need only an upper bound. The geometric excursion maximum tail for these exponential increments is \((1-\sqrt r)e^{-\sqrt r\,x}\) for x≥0 (source Eq5.9 or direct Cramér change of measure, tilted overshoot memoryless exactly at every x). Therefore by union over at most n+1 full excursions,
\[
 E R_n= E M_n^{\rm exp}\le \int_0^\infty \min(1,(n+1)e^{-\sqrt{r_n}x})dx
 =\frac{\log(n+1)+1}{\sqrt{r_n}}.
\]
Since a_n=n^{1/θ+o(1)} and β/2<1/θ, Markov yields R_n/a_n→0. Both hold jointly by Slutsky. For 2<θ<3, choose e.g. β=(2/3+2/θ)/2, which strictly lies between 2/3 and 2/θ. This obeys the printed broader r≪n^{-2/3}, yet the ratio M_n/(√D R_n) tends to infinity in probability (Fréchet limit positive a.s., denominator vanishes on same scale). An explicit density example \(\rho(x)=(\theta/2)(1+|x|)^{-1-\theta}\) is continuous symmetric, nondegenerate, finite variance and tail \(P(\xi>x)=\tfrac12(1+x)^{-\theta}\), so no delicate law selection.

This is a correction candidate to the exact printed §3.1 claim only. The fixed nr scaling regime remains true by Section 3. The heuristic problem is that the NUMBER of inter-reset record increments being small need not bound their total height: rare large increments dominate precisely in the counterexample regime. No claim about every r_n outside proven regimes or a sharp transition at β=2/θ.

## 5. Scope

Exact discrete resetting convention (reset consumes step) is essential for n(1−r) factor. Fixed-r results use classical extreme value/renewal mechanisms but determine previously unspecified amplitude and full laws; weak-reset trajectory limit strengthens source heuristic in its fixed nr regime. Moving heavy-tail counterexample is finite variance and rigorous full extreme-value limit. No arbitrary reset-time distribution, lattice Cramér law, local PMF/PDF convergence, uniform infinite u, accepted corrigendum or established priority claimed.
