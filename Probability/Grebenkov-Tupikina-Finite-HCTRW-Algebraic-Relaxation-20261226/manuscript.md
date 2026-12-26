# Exact algebraic relaxation in finite heterogeneous continuous-time random walks

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source audits passed: [formal-audit.md](formal-audit.md), [independent-audit.md](independent-audit.md). Frozen pre-status SHA-256 ee009d0e53f3b605ba2903e0ae8120f8ff65091b362908073897298002dc78aa. The historical candidate wording below describes pre-audit state; internal audit is complete. Priority remains provisional; neither Lean formalization nor human peer review is claimed. See [priority review](priority-screen.md). 

Candidate 26 December 2026. Source: Denis S. Grebenkov and Liubov Tupikina, *Heterogeneous continuous time random walks*, arXiv:1712.01020, https://arxiv.org/pdf/1712.01020, Phys. Rev. E 97, 012148 (2018), DOI10.1103/PhysRevE.97.012148. Their exact finite graph Laplace propagator Eq(10) is prior and correct. Printed pp3–4 Eq(13) uses only finite means of edge travel times, then Eq(23) presents an exponential long-time approximation. Under that literal finite-mean assumption this purported asymptotic is not generally valid; a small-Laplace-s pole expansion can miss a branch singularity. Also Eq(24)–(27) gives formal single-slowest-mode Mittag–Leffler relaxation for common heavy-tail exponent α∈(0,1), but all modes have the same algebraic order, so even common waiting laws can have a nonzero correction at an entry where the slowest-mode term vanishes. We provide exact asymptotic replacements under explicit regularly varying waiting assumptions; not an accepted erratum, no claim the source meant an exponential asymptotic when additional light-tail assumptions are understood. Their general macroscopic problem p7 is not addressed here.

Direct latest source-adjacent searches (including same authors' 2019 *Structural and temporal heterogeneities on networks*, DOI10.1007/s41109-019-0120-9; 2020 *Continuous limits of Heterogeneous Continuous Time Random Walk model* arXiv:2006.11570) did not find these exact two finite-graph formulas. Current repo exact source ID1712.01020 zero. Classical subexponential convolution and Kesten inequality are established prior (Foss–Korshunov–Zachary, *An Introduction to Heavy-Tailed and Subexponential Distributions*, Springer 2011, Ch3 §3.10; Denisov–Foss–Korshunov arXiv:0808.3697). Classical first two renewal-function terms due to Teugels/Mohan/Sgibnev are prior; see Doney arXiv:1909.11458 p2 Eq(3), explicitly known before his work; do not use the subsequently corrected third-order result. We give an elementary reconstruction of the needed regularly varying second term below. No priority of these classical principles, no settled external novelty or expert audit.

## 1. Model and statements

Finite directed transition matrix Q irreducible on state set E, stationary probability π (row); on a jump from i to j draw a positive random holding/travel time with law F_ij, independently of other waits conditional on full discrete path. A walker stays at source i during the wait, jumps to j at its end. Start at an entrance to a prescribed state x at time 0, no equilibrium residual initial wait. This is precisely source Eq(4) and Eq(10)'s convention. Let P_{xi}(t)=Pr_x(X(t)=i), Π=1π.

A. If Q also aperiodic and all waits have a common law F on (0,∞), with long-tail subexponential survival ̅F(t), then in any matrix norm
 P(t)=Π+̅F(t) (I−Q)^# + o(̅F(t)).
 Here group inverse (I−Q)^#=(I−Q+Π)^−1−Π=Σ_(n≥0)(Q^n−Π). This holds for every subexponential F, in particular all regularly varying indices −α, α>0, finite or infinite mean. No reversible/diagonalizable requirement. For |E|≥2 the coefficient matrix is nonzero, so matrix-norm relaxation is exactly order survival.

B. For arbitrary irreducible Q (periodicity allowed), suppose all edge waits have finite positive means m_ij and their tails satisfy
 ̅F_ij(t)/(t^−α L(t))→c_ij≥0, 1<α<2,
 for a common positive slowly varying L and at least one positive c_ij on an edge with Q_ij>0. Set h(t)=t^−α L(t), m_i=Σ_j Q_ij m_ij, c_i=Σ_j Q_ij c_ij, m=Σ_iπ_i m_i>0, C=Σ_iπ_i c_i>0, ρ_i=π_i m_i/m. Then for every starting state x and target i
 ∫_0^t P_{xi}(u)du = tρ_i + [(Cρ_i−π_i c_i)/(m(α−1)(2−α))] t² h(t)+o(t² h(t)).
 All coefficients independent of starting state. Equivalently the Cesàro occupation probability differs from equilibrium by that explicit coefficient times t h(t). No instantaneous asymptotic asserted for heterogeneous waits. If c_i/m_i not constant in i then at least one coefficient nonzero (indeed sum zero), contradicting exponential pointwise convergence to ρ for that entry: exponential decay would imply the integrated deviation bounded, whereas t²h(t)→∞. The equilibrium formula ρ_i is already source Eq22. The new correction can have either sign and vanishes at proportional rows. It does not promise the next term in cancellation cases.

For example two alternating states with waits F_12,F_21, common α∈(1,2) but distinct scales (Lomax survival (1+t/a)^−α vs (1+t/b)^−α, a≠b), have c_i=a_i^α, m_i=a_i/(α−1), so c_i/m_i differs; integrated deviation of order t^{2−α}. Continuous smooth densities meet literal source finite mean hypothesis, not only pathological distributions.

## 2. Common-wait exact all-mode formula

The discrete skeleton J_n with transition Q is independent of iid holding durations T_n with law F because conditional law of each T does not depend on edge. Let S_n=T_1+...+T_n, S_0=0, N_t=max{n:S_n≤t}. Since waits positive a.s., N_t finite by strong law on truncated positive waits. Exact P(t)=Σ_n Q^n Pr(N_t=n) (source Eq A2 equivalent transform). For any fixed n≥0,
 Pr(N_t=n)=Pr(S_{n+1}>t)−Pr(S_n>t) ∼ ̅F(t),
 by classical subexponential convolution tail Pr(S_n>t)∼n̅F(t) (n=0 tail identically zero). No local renewal density or Tauberian differentiation used.

Since Q finite irreducible aperiodic, there exist M<∞ and r∈(0,1) with ||Q^n−Π||≤Mr^n, including possible Jordan blocks (choose r above subdominant spectral radius). For any ε>0 with r(1+ε)<1, Kesten bound for positive subexponential F gives Pr(S_{n+1}>t)≤K_ε(1+ε)^{n+1}̅F(t). Hence
 ||(Q^n−Π)Pr(N_t=n)/̅F(t)||≤MK_ε(1+ε)[r(1+ε)]^n.
 This summable uniform bound and fixed n convergence justify dominated termwise summation of P(t)−Π, proving A. The geometric inverse identity follows QΠ=ΠQ=Π, and (I−Q+Π) is invertible on constants plus centered subspace. Subtraction of Π leaves the inverse of I−Q on centered vectors; it is nonzero whenever |E|≥2. Entry-specific coefficients can vanish, in which case only o(survival) follows.

For the regularly varying subclass one can avoid Kesten even in this application: union bound Pr(S_n>t)≤n̅F(t/n); Potter bound gives ratio ≤C n^{1+α+ε} if t/n≥t0 and t≥t0. If t/n<t0 then trivial probability≤1, while 1/̅F(t)≤C t^{α+ε}≤C' n^{α+ε}. Thus the summation domination follows with a polynomial instead of exponential factor. Classical subexponential fixed-n convolution still used; it follows directly for regularly varying positive tails by union lower bound and splitting into a largest term vs at least two terms exceeding εt/n.

## 3. Explicit source Eq23 and Eq27 failures

Finite mean: take Q=[[3/4,1/4],[1/4,3/4]], common Lomax survival (1+t)^−α with α>1. Then Π all entries 1/2, Q eigenvalues 1 and 1/2, T matrix in finite-mean source formula is mQ, so nontrivial eigenvalue correction is m/2>0 and the formal relaxation time finite. Instead A gives P_11(t)−1/2∼(1+t)^−α, strictly algebraic. This is not an objection to a short-time or parameter-limited pole approximation, only to universal long-time exponential interpretation of Eq23 under finite mean alone.

For common α∈(0,1), take Q=Π+(1/2)uu^T+(1/4)vv^T with Π all entries1/3, u=(1,−1,0)^T/√2, v=(1,1,−2)^T/√6. Explicit rows (5/8,1/8,1/4), (1/8,5/8,1/4), (1/4,1/4,1/2), positive doubly stochastic. Common Lomax waits tail (1+t)^−α. Source T=τ^α Q with τ^α=Γ(1−α), so two positive nontrivial relax times τ^α λ/(1−λ), largest at λ=1/2 (mode u). For matrix entry (3,3), u_3=0, hence the purported single-largest-time correction Eq27 is exactly zero. Actual A gives P_33(t)−1/3∼[v_3²/(1−1/4)] ̅F(t)=(8/9)̅F(t), with contribution from the faster Mittag–Leffler mode. More generally both nonzero eigenmode amplitudes are at the same t^-α order. Eq(24) is satisfied by smooth positive density; no possible degeneracy of source eigenvalues. Thus single-mode expression misses the leading correction generally. At common exact Mittag–Leffler waits all-mode identity P=Π+Σ_{k>0} E_α(−(1−q_k)t^α/τ^α) projections is familiar prior via transform; our proof handles arbitrary subexponential waits and directed defective matrices, not just convenient fractional transforms.

## 4. Regenerative cycle tail for arbitrary edge means

Fix target i. Let K≥1 be first return jump count to i starting at entrance i. Finite irreducibility gives exponential tail for K: from each state some path of bounded length reaches i with uniformly positive probability, so iterate fixed blocks. The sequence of edges is random but holding times are conditionally independent. Return duration Y_i equals sum of K waits. Conditional on any particular fixed finite edge path, tails are asymptotic to sum of c_e times h(t), even if some c_e=0: union lower bound gives Σ c_e h(t), while upper by maximum>(1−ε)t or ≥2 terms exceeding εt/K (independent) yields Σ c_e(1−ε)^−α h(t)+o(h(t)); send ε↓0. Use a dominating survival ̅F_*(t)=max_{Q_e>0}̅F_e(t), a legitimate survival on (0,∞), asymptotic c_*h(t), c_*>0. Independent samples with F_* stochastically dominate the conditional path waits. The Potter union estimate in §2 bounds conditional tail of K-sum divided by h(t) by C(1+K)^{1+α+ε}. Exponential K thus gives dominated convergence over all paths. By Markov chain Kac cycle formula expected number of (j\to k) edges in the return cycle is π_j Q_jk/π_i (occupation visit counts before first return). Hence
 E Y_i = m/π_i=:M_i,
 Pr(Y_i>t)∼(C/π_i) h(t).
 In particular C/π_i>0 for every i. The regenerative cycles at i are iid by Markov renewal independence. First-hit delay D_{xi} from any x (zero for x=i) has finite mean because its jump count has exponential tail and finitely many edge means. It is independent of future return cycles once hit. These facts do not require Q aperiodic, or aperiodicity of actual holding distribution for the integrated theorem.

## 5. Elementary known renewal second term and delayed transfer

For any positive iid renewal interarrival Y with mean M and tail ̅G(t)∼c h(t), define U(t)=Σ_n Pr(S_n≤t) including n=0. Classical elementary renewal theorem U(t)/t→1/M; all t≥0 finite. For all intervals (z,z+d] with z,d≥0 renewal mass ≤U(d), by conditioning on first renewal strictly after z; subsequent cycles iid. In particular U(t)≤K_0(1+t) and unit interval masses uniformly bounded. Let g(t)=∫_t∞̅G(y)dy; it is bounded nonincreasing, g(t)∼c/(α−1) t h(t). Exact renewal identity
 ∫_[0,t] ̅G(t−s) U(ds)=1
 from disjoint last renewal events S_n≤t<S_(n+1), including atoms. Fubini gives
 ∫_[0,t] g(t−s)U(ds)=M U(t)−t.
 Thus the classical second-order renewal estimate can be derived without assuming a renewal density: scale measure U(t dx)/t, which by the elementary renewal theorem converges weakly on [0,1] to dx/M. Away from x=1, uniform regular variation gives g(t(1−x))/g(t)→(1−x)^{1−α}; near x=1 restrict s∈[(1−ε)t,t], use uniform mass per unit interval and g decreasing to bound integral by C[g(0)+∫_0^(εt+1)g(u)du]. Divide by t g(t); using Karamata and t g(t)→∞, limsup ≤C ε^{2−α}. Hence ∫g(t−s)U(ds)∼(t g(t))/(M(2−α)). Rearranged,
 U(t)=t/M + c/[M²(α−1)(2−α)] t²h(t)+o(t²h(t)).
 This is the established second renewal function term (same as Doney Eq3's quotation of earlier Mohan/Sgibnev), reconstructed here to clarify all assumptions.

For target i and starting x, renewal count expected U_{xi}(t)=E[U_i(t−D_{xi}) 1_(D_{xi}≤t)] with U_i for Y_i and D as above. Since U_i(t)−U_i(t−d)≤C(1+d) for d≤t from mass bound, and U_i(t) Pr(D>t)≤C(1+t)Pr(D>t)≤C'(1+E D), delayed count differs by O(1) uniformly t≥0. Thus U_{xi}(t)= tπ_i/m + C π_i/[m²(α−1)(2−α)] t²h(t)+o(t²h(t)). All start dependence is negligible at that divergent scale.

## 6. Occupation reward convolution and exact coefficient

Define row holding survival H_i(u)=Σ_j Q_ij ̅F_ij(u), integrated mean ∫ H_i=m_i and H_i(u)/h(u)→c_i. At any arrival to i the next holding duration has this law, independent of the prearrival history. Arrival counting renewal measure U_{xi}(ds) gives exact P_{xi}(t)=∫_[0,t] H_i(t−s) U_{xi}(ds). Integrate in t, use Fubini and positivity:
 ∫_0^t P_{xi}(u)du=∫_0^t H_i(v) U_{xi}(t−v)dv.
 Substitute linear term tπ_i/m and exact correction above. For the linear term,
 ∫_0^t H_i(v)(t−v)dv=t m_i−∫_0^t v H_i(v)dv−t∫_t∞ H_i(v)dv
 =t m_i−c_i/[ (α−1)(2−α)] t²h(t)+o(t²h(t)).
 Karamata gives the two constants c_i/(2−α) and c_i/(α−1) also for c_i=0 by eventual ε dominance and finite prefix; their sum is c_i/[(α−1)(2−α)]. The correction term R(s):=U_{xi}(s)−sπ_i/m is asymptotic to a_i s²h(s), a_i=Cπ_i/[m²(α−1)(2−α)]>0. Here t²h(t) positive regularly varying with positive index 2−α. Uniform bound sup_{0≤s≤t}|R(s)|=O(t²h(t)) follows Potter with ε<2−α and bounded finite prefix. For fixed v, R(t−v)/(t²h(t))→a_i. Since H_i integrable, dominated convergence gives convolution correction a_i m_i t²h(t)+o(t²h(t)). Combining linear and residual terms yields exactly B:
 coefficient π_i(C m_i/m−c_i)/[m(α−1)(2−α)].
 Sum over i vanishes by definitions, as necessary since ∫Σ P=t. Nonconstant tail-to-mean ratio ensures nonzero coefficients. For sufficiently light or balanced edge laws this correction does not exclude exponential rates; no such converse asserted.

## 7. Scope and implications

A proves exact instantaneous all-mode matrix relaxation for common subexponential waits on finite irreducible aperiodic directed graphs, irrespective of finite mean and even without diagonalizability. B proves rigorous all-edge heterogeneous finite-mean regularly varying integrated occupation correction on all finite irreducible graphs, without claiming instantaneous signed asymptotic. Together they give explicit conditions where pure exponential or sole-slowest-mode formulas (source formal Eq23,27) cannot give the long-time asymptotic. Source's exact propagator and steady-state law, classic renewal and subexponential results all credited. Infinite graphs, microscopic thermal transport validation, periodic common-wait exact instantaneous coefficients, and arbitrary heterogeneous pointwise expansion remain outside these theorems. Internal candidate awaiting independent checks; no public release.