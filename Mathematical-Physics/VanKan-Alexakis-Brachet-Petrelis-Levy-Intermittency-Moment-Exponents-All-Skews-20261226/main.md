# Exact critical moment exponents and intermediate logarithmic distribution for Lévy on-off intermittency

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `245f24c14fa3e5daded27824b230876c653ef617348baa624c462689f4cb1e07`. No external peer review or settled priority. The audited [endpoint companion](endpoint.md) supersedes all weaker positive-skew logarithmic-loss bounds below and proves exact Θ(μ^c) for all subcritical orders at every skew. We retain the original weaker argument for provenance. No normalized-moment limit.

Independently internally audited mathematics, 26 December 2026. Primary A. van Kan, A. Alexakis, M.-E. Brachet, *Lévy on-off intermittency*, Phys. Rev. E103 (2021)052115 DOI10.1103/PhysRevE.103.052115, arXiv:2102.08832v2 Eq1, Appendix A2, §IV–V explicit open intermediate exponents \(\nu,\lambda\) Eqs56,62 and nonrigorous moment predictions. Second primary A. van Kan, F. Pétrélis, *1/f noise and anomalous scaling in Lévy noise-driven on-off intermittency*, JSTAT 2023 DOI10.1088/1742-5468/acac71, arXiv:2210.10197, Eqs17,19 give heuristic explicit exponent for mixed skew, and §3 calls extension to higher order nonlinearities/moments a future problem. We prove the actual critical exponents rigorously from the soft-wall exponential functional; credit the 2023 formula explicitly, not first prediction. Also a precise intermediate cumulative asymptotic and weak limit; no density pointwise derivative claim or power-spectrum theorem. 

## 1. Exact source model and theorem

Fix \(1<\alpha<2,\ -1\le\beta\le1,\ \gamma>0,\ d>0\). Let L be the centered strictly α-stable Lévy noise in the source convention
\[
 \mathbb E e^{iuL_t}=\exp[-t |u|^\alpha(1-i\beta\,\operatorname{sgn}(u)\tan(\pi\alpha/2))]
\]
(up to a fixed positive scale that does not change exponents). Define positive amplitude X by \(d\log X=(\mu-\gamma X^d)dt+dL_t\), equivalently the source's ordinary-chain-rule Stratonovich/Marcus prescription for \(dX=(\mu X-\gamma X^{d+1})dt+X\circ dL_t\). We mean exactly the source Appendix A2 solution, not the alternative Itô or midpoint jump prescription. For \(\mu>0\) the positive stationary law is
\[
 X_\mu=(d\gamma I_\mu)^{-1/d},\quad
 I_\mu=\int_0^\infty e^{-d(\mu t+L_t)}dt,
\]
in distribution. Cubic case d=2. Put
\[
 \rho=\Pr(-L_1>0)=\tfrac12-\frac1{\pi\alpha}\arctan(\beta\tan(\pi\alpha/2)),
 \quad k=\alpha\rho\in[\alpha-1,1],\quad c=k/(\alpha-1).
\]
Then for every fixed moment order \(0<p<d\),
\[
 \lim_{\mu\downarrow0}\frac{\log\mathbb E X_\mu^p}{\log\mu}=c.
\]
The same holds for every p>0 if \(\beta=-1\). For \(\beta>-1\) the critical moment is exact \(\mathbb E X_\mu^d=\mu/\gamma\), and every p>d moment infinite for each μ>0. In the no-positive-jumps case that critical identity also holds. The proof gives upper and lower constants up to powers of \(\log(1/\mu)\); it does not assert pure power asymptotic with fixed prefactor for moments.

For the intermediate logarithmic distribution, put \(A_\mu=\mu^{-1/(\alpha-1)}\), \(M=\sup_{t\ge0}(-L_t-t)\). There is explicit constant \(C_*>0\) from §2 such that for **every** moving \(u_\mu\) with \(\log(1/\mu)=o(u_\mu)\), \(u_\mu=o(A_\mu)\),
\[
 \Pr(-\log X_\mu\le u_\mu)\sim C_*\,\mu^c u_\mu^k.
\]
Hence log-amplitude bin \((u,bu]\), fixed b>1, has mass \(\sim C_*(b^k-1)\mu^c u^k\), and its mean density across this bin has exponent \(k-1=-(1-k)\). Thus in precise cumulative/bin sense the intermediate exponent is \(1-\alpha\rho\), including negative-skew \(\lambda=2-\alpha\) and mixed-skew \(\nu=1-\alpha\rho\), consistent with 2023 Eq19 heuristic. This does not by itself differentiate to a pointwise density. On full logarithmic scale
\[
 A_\mu^{-1}(-\log X_\mu)\Rightarrow M .
\]
At β=+1, c=1/(α−1), whereas the 2021 conclusion (i) p13 predicts a first-moment exponent α/[2(α−1)] based on an approximate mixture PDF. Our actual exponent is strictly larger for \(1<\alpha<2\). The 2023 formula Eq17 tends to c at this endpoint (its heuristic discussion emphasizes \(|\beta|<1\)); no claim against that mixed-skew formula. The separate p=d identity is not predicted by this common exponent unless c=1.

## 2. Stationary representation and drifted supremum exact small tail

Writing \(Z=X^{-d}\), ordinary-chain-rule integration gives
\[
 Z_t=e^{-d(\mu t+L_t)}Z_0+d\gamma\int_0^t e^{-d(\mu(t-s)+L_t-L_s)}ds .
\]
This is exactly source A2 for d=2. Construction from independent increments on the infinite past gives a strictly positive stationary solution: past integral finite because \((\mu t+L_t)/t\to\mu>0\) almost surely, by strong law (α>1 finite absolute first moment); reversed past increments have same finite-dimensional law. The initial term tends0 a.s.; finite-time integral in distribution equals \(\int_0^t e^{-d(\mu s+L_s)}ds\) by reversal of increments (Lebesgue time integral insensitive to left limits). Thus distribution from any strictly positive deterministic initial converges to claimed law. Stationary two-sided version is a measurable factor of increment shifts and hence ergodic, though only stationarity and truncation are needed for critical moment.

Set \(\xi_\mu(t)=\mu t+L_t,\ M_\mu=\sup_{t\ge0}(-\xi_\mu(t))\). Stable selfsimilarity gives \(M_\mu\stackrel d=A_\mu M\). We need exact small-CDF asymptotic for M. Write \(U=-L_1\), bounded continuous density (integrable Fourier transform), finite first absolute moment; \(\Pr(U>0)=\rho\). For λ>0 Wiener–Hopf/Spitzer identity for all-time supremum of a Lévy process drifting down (standard prior; e.g. Bertoin, *Lévy Processes*, fluctuation theory or Kyprianou *Fluctuations of Lévy Processes*) gives
\[
 -\log\mathbb E e^{-\lambda M}
 =\int_0^\infty \frac{dt}{t}\mathbb E[1-e^{-\lambda (t^{1/\alpha}U-t)_+}].
\]
This identity follows also by exponential-time Wiener–Hopf and monotone q↓0. To obtain a constant rather than just exponent, let \(\phi(a)=\mathbb E(1-e^{-aU_+})\). For \(t<1\) compare shifted U−\(\delta_t\), \(\delta_t=t^{1-1/\alpha}\), to U. Uniformly a>0, the difference in expectations of \(1-e^{-a(\cdot)_+}\) is bounded by \(C\delta_t\) by integrating derivative \(ae^{-ax}\) over x≥0 against the difference of tail CDFs, bounded by density sup times shift. For each t the difference tends as λ→∞ to \(\Pr(U>\delta_t)-\rho\), integrable against dt/t. For t≥1 expectation bounded by \(\Pr(U>\delta_t)\le C t^{1-\alpha}\) (classical stable tail; just a fixed moment r∈(1,α) suffices), integrable dt/t, and limit equals that probability. Finally
\[
 \int_0^1\phi(\lambda t^{1/\alpha})dt/t=\alpha\int_0^\lambda \phi(a)da/a
 = k\log\lambda+D_0+o(1)
\]
where \(D_0=\alpha[\int_0^1\phi(a)da/a+\int_1^\infty(\phi(a)-\rho)da/a]\) finite since \(\phi(a)\le a\mathbb E U_+\) near0 and \(\rho-\phi(a)=\mathbb E[e^{-aU};U>0]\le C/a\) at infinity. Thus
\[
 D=D_0+\int_0^1[\Pr(U>t^{1-1/\alpha})-\rho]dt/t+
 \int_1^\infty \Pr(U>t^{1-1/\alpha})dt/t
\]
finite, and transform \(\mathbb E e^{-\lambda M}\sim e^{-D}\lambda^{-k}\). Karamata Tauberian theorem for nondecreasing distribution at zero gives
\[
 \Pr(M\le u)\sim C_*u^k,\quad C_*=e^{-D}/\Gamma(k+1).
\]
Consequently for all μ∈(0,1] and x≥0,
\[
 \Pr(M_\mu\le x)\le C \mu^c x^k, \qquad
 \Pr(M_\mu\le a)\sim C_* \mu^c a^k\quad(a>0\text{ fixed}).
\]
Global bound extends past small x/Aμ by increasing C, since CDF≤1. The finite-horizon stable supremum small-CDF bound used below is prior Doney–Savov, *The asymptotic behavior of densities related to the supremum of a stable process*, Ann Probab38(2010), arXiv:1001.4872 Eq(6): \(\Pr(\sup_{s\le1}L_s\le x)\le C x^{\alpha(1-\rho)}\), x≥0. For the spectrally negative endpoint omitted from their positive-jump density statements, the same CDF follows from stable first passage (Laplace transform \(\mathbb E e^{-q\tau_x}=e^{-\mathrm{const}xq^{1/\alpha}}\), Tauberian) as also discussed in their CDF section. All these are standard fluctuation priors.

## 3. Upper bounds on subcritical positive moments

First uniform finiteness of \(\mathbb E X_\mu^p\) for p<d. Let \(\tau=\inf\{t\ge0:\xi_\mu(t)>1\}\). Until \(\tau\wedge1\) the integrand in I ≥e^-d, so
\[
 X_\mu^p\le C (\tau\wedge1)^{-p/d}.
\]
For t≤1, uniformly 0<μ≤1, \(\Pr(\tau\le t)\le C t\), by separating Lévy jumps of magnitude >1/4 (Poisson probability O(t)) and the bounded-jump square-integrable centered martingale (Doob L² O(t)); deterministic compensated bounded drift shifts by O(t), harmless for sufficiently small t and extend constant to t≤1. Thus any p/d<1 expectation uniformly finite. If β=−1, no positive jumps; Laplace exponent \(\psi_\mu(\lambda)=\mu\lambda+C_\alpha\lambda^\alpha\), and exponential martingale maximal bound \(\Pr(\tau\le t)\le\exp[-\lambda+t\psi_\mu(\lambda)]\) (at first crossing, expectation supermartingale), optimizing \(\lambda=b t^{-1/(\alpha-1)}\) with small b gives \(\le \exp[-c_0t^{-1/(\alpha-1)}]\) for sufficiently small t uniformly in μ. Then all p>0 moments uniformly finite.

We also need weighted early-crossing estimate for k≤1<α (same proof works all k<α):
\[
 \mathbb E[(1+\xi_\mu(1)^+)^k;\tau\le t]\le Ct,\quad 0<t\le1,\ 0<\mu\le1.
\]
At crossing, preceding value≤1, hence \(\xi_\mu(\tau)^+\le 1+\Delta L_\tau^+\) (continuous crossing value1). For jumps≤1 contribution bounded by constant times crossing probability. Larger jumps contribution bounded by sum \(\sum_{s\le t}(\Delta L_s)^k1_{\Delta L_s>1}\), expectation O(t) via Lévy measure \(\int_1^\infty z^k\nu(dz)<\infty\). At crossing τ≤t, future increment to time1 has conditional absolute k-moment uniformly bounded (strong Markov, time 1−τ≤1 and stable scaling). The inequality \((1+x+y)^k\le C_k[(1+x)^k+|y|^k]\) for x≥0 completes bound. In no-positive-jumps case overshoot exactly1, so replace Ct by C exp(-c_0 t^-1/(α−1)). Integrating the tail-weighted bound, for p<d (or all p if β=−1),
\[
 \sup_{\mu\le1}\mathbb E[(\tau\wedge1)^{-p/d}(1+\xi_\mu(1)^+)^k]<\infty.
\]

Now fix v≥1. On \(M_\mu>v\), first hitting of \(\xi_\mu<-v\) at finite time T, post-hit integral gives \(I_\mu\ge e^{dv}I'_\mu\) with independent future copy, so \(X_\mu\le e^{-v}X'_\mu\). Consequently
\[
 E[X_\mu^p;M_\mu>v]\le e^{-pv} E X_\mu^p.
\]
No independence of X and M is assumed. On event \(M_\mu\le v\), condition history up to time1: future survival probability at most \(C\mu^c(v+\xi_\mu(1))_+^k\), since future independent supremum must ≤v+ξ1. Use local bound on X from τ∧1 (measurable first unit) to get
\[
 E[X_\mu^p;M_\mu\le v]\le C\mu^c(1+v)^k
\]
by weighted estimate. Thus \(E X_\mu^p\le C\mu^c(1+v)^k/(1-e^{-pv})\); taking v=1 **already yields exact O(μ^c)**. No logarithmic cutoff needed here because we absorb the same finite moment on both sides. This is stronger than initial log-scale argument.

## 4. Lower moment bound via killed potential

Fix a>0 and let \(\zeta(t)=a+\xi_\mu(t)\), started at a, killed upon exit from positive half-line. Let E_a be the event that its all-time infimum is nonnegative, i.e. \(M_\mu\le a\). For rigor one may use boundary strictly rather than weakly because the drifted supremum is continuous in level: for stable processes, regular upward passage implies no atom at positive deterministic level (or replace a by a nearby continuity point; the two-sided bounds only need comparable probabilities). Killing on negative half-line and using corresponding dual kernel is equally valid up to null deterministic endpoint hitting conventions. At t>0, Markov property gives
\[
 E[I_\mu;E_a]=e^{da}\int_0^\infty\!\int_0^\infty e^{-dy} p_t^{\mu,+}(a,y)
       \Pr(M_\mu\le y)\,dy\,dt .
\]
Tonelli, where \(p_t^{\mu,+}\) killed transition density. Thus ≤\(C\mu^c e^{da}\int dt\int e^{-dy}y^k p_t^{\mu,+}(a,y)dy\). For t≤1 integrand bounded using bounded \(e^{-dy}y^k\) and killed mass≤1. For t≥1, semigroup split in halves and free density sup ≤C t^-1/α, integration of second kernel over intermediate starting point equals dual survival probability from y over t/2 (duality for Lebesgue measure of killed Lévy and reflected increments). Dual has noise −L and negative drift −μ; under coupling its survival≤driftless survival \(\Pr(\sup_{s\le t/2}L_s\le y)\). By §2 finite-horizon prior and scaling,
\[
 p_t^{\mu,+}(a,y)\le C t^{-1/\alpha}\min(1,y^{\alpha(1-\rho)}t^{-(1-\rho)}).
\]
For \(\rho<1/\alpha\) exponent \(1/\alpha+1-\rho>1\), giving uniform integrated bound, hence \(E[I_\mu;E_a]\le C_a \mu^c\).

Endpoint \(\rho=1/\alpha\) (β=+1) yields t^-1, enough up to \(T_\mu=\mu^{-K}\) with log loss. For t>Tμ use free density bound \(p_t^{\mu,+}(a,y)\le t^{-1/\alpha} f_L((y-a-\mu t)/t^{1/\alpha})\). In fact \(f_L(x)\le C(1+|x|)^{-2}\), adequate here: Fourier density has two integrable derivatives of characteristic function because α>1 and singularity O(|u|^{α-2}) integrable at0, first derivative continuous there, all tails decaying exponentially. Integration by parts twice gives this bound. For y≤μt/2, |y−a−μt|≥μt/2 gives \(p_t\le C\mu^{-2}t^{1/\alpha-2}\). Integral t>Tμ is O(1) if \(K>2/(1-1/\alpha)\). For y>μt/2 simply integrate e^-dy y^k against transition probability, bounded by C exp(-dμt/4) for all y>μt/2 by absorbing power into exponential. Integral t>Tμ is exponentially small in μTμ (times 1/μ), since K>1. Thus at endpoint \(E[I_\mu;E_a]\le C_a \mu^c(1+\log(1/\mu))\).

Since \(\Pr(E_a)\sim C_*a^k\mu^c\), conditional expectation I on E_a is bounded in mixed and negative skew, O(log) at positive endpoint. Markov inequality ensures at least half of E_a has \(I_\mu\le 2E[I_\mu|E_a]\). On that event \(X_\mu^p\) at least positive constant in former cases, \(C(1+\log(1/\mu))^{-p/d}\) at β=+1. Hence
\[
 c_p\mu^c\le E X_\mu^p\le C_p\mu^c\quad(\beta<1,\ 0<p<d;\ \text{all }p>0\text{ if }\beta=-1),
\]
and at positive endpoint lower \(c_p\mu^c(1+\log(1/\mu))^{-p/d}\), upper \(C_p\mu^c\) for p<d. Exact log exponent all cases. In particular no pure power constant claimed at any β, but exact Θ order for β<1. For β=−1, c=1 consistent with prior Bertoin–Yor exact integer negative moments of exponential functional (arXiv:math/0511265 Theorem3) and source heuristic all finite moments.

## 5. Critical and supercritical moment

Stationary actual log dynamics integrates to
\[
 \gamma t^{-1}\int_0^t X_s^d ds=\mu+L_t/t-(\log X_t-\log X_0)/t .
\]
Because X stationary and positive finite a.s., last difference/t→0 in probability without any log integrability requirement; L_t/t→0. For bounded truncations \(X^d\wedge B\), ergodic theorem gives time averages converge to expectation (stationary realization is ergodic), and inequality with full average convergence in probability implies expectations ≤μ/γ. Monotone convergence gives integrability, then Birkhoff on full moment yields equality. This independently justifies source prior critical identity despite possible infinite log moments. 

If β>−1 positive jumps of tail constant times z^-α exist. For fixed μ>0 choose small t, split jumps >1 positive (compound Poisson) from rest independent. Event exactly one such jump in [0,t] with size ≥\(d^{-1}\log(1/t)+C_0\) has probability ≥c t(log1/t)^−α. With independent probability tending1 the rest process remains within say ±1 on [0,t] by càdlàg continuity at0; drift μt negligible. Then integral to t≤C t before jump, after jump even smaller; \(\xi_\mu(t)\ge d^{-1}\log(1/t)+C_0-1-o(1)\). Post-t integral \(e^{-d\xi_\mu(t)}I'_\mu\le C' t\) on independent event \(I'_\mu\le K_0\) of fixed positive probability. Thus \(\Pr(I_\mu\le C''t)\ge c't(\log(1/t))^{-\alpha}\), proving \(E I_\mu^{-p/d}=\infty\) whenever p>d (tail probability integral), as claimed.

## 6. Logarithmic stationary distribution: weak limit and sharp moving intermediate bins

With time scaling \(t=A_\mu^\alpha s\), \(\xi_\mu(t)\stackrel{\rm process}{=}A_\mu(s+L_s)\), where \(A_\mu=\mu^{-1/(\alpha-1)}\). Coupled along one path,
\[
 -\log X_\mu\stackrel d=\frac1d\log\big(d\gamma A_\mu^\alpha\int_0^\infty e^{-dA_\mu(s+L_s)}ds\big).
\]
Pathwise Laplace principle: \(s+L_s\to+\infty\) with asymptotically linear slope1; infimum finite; for any ε>0 the sublevel within ε of infimum has positive Lebesgue measure by right continuity (pick time near infimum); on compact interval upper integral ≤length times maximum; beyond large random radius drift≥s/2, integrate exponential. Therefore scaled log tends to −inf(s+L_s)=M almost surely under coupling. Deterministic log(Aμ)/Aμ negligible. Weak limit follows.

For relative moving-bin asymptotic use sharper elementary bounds. Let \(Z_\mu=-\log X_\mu\) and \(u=u_\mu\gg\log(1/\mu),\ u=o(A_\mu)\). For fixed δ∈(0,1),
\[
 I_\mu\le e^{d M_{(1-\delta)\mu}}\int_0^\infty e^{-d\delta\mu t}dt
 =e^{d M_{(1-\delta)\mu}}/(d\delta\mu).
\]
Thus \(Z_\mu\le M_{(1-\delta)\mu}+d^{-1}\log(\gamma/(\delta\mu))\) (same path), giving lower CDF \(\ge C_*(1-\delta)^c\mu^c u^k(1+o(1))\). Send δ↓0. For upper, choose \(v=u+B\log(1/\mu)\), B>0 fixed large. On \(M_\mu>v\), post-first hit \(Z_\mu\ge v+Z'_\mu\). Then
\[
 \Pr(Z_\mu\le u)\le\Pr(M_\mu\le v)+\Pr(X'_\mu\ge e^{v-u})
 \le\Pr(M_\mu\le v)+(\mu/\gamma)e^{-d(v-u)}
\]
by critical identity. Choose \(1+dB>c\), so error negligible relative μ^c u^k. Since v/u→1 and v/Aμ→0, §2 asympt gives matching upper. Difference across u,bu gives exact bin masses with fixed b>1, no density derivative. All moving sequences satisfying stated assumptions are covered.

## 7. Attribution, scope and remaining questions

Original source exact Eq1 Appendix A2 and critical 2021 §V intermediate exponent open directly checked. The 2023 sequel explicitly computed heuristic mixed-skew exponent \(c_1=\alpha[m+2]/(\alpha-1)\), \(m=-3/2-(\alpha\pi)^{-1}\arctan(\beta\tan(\pi\alpha/2))\), Eq17, hence our c exactly same in mixed case; Eq19 intermediate exponent 1−k also prior predicted. We credit these formulas. §3 sequel explicitly leaves extension to higher nonlinearities/moments open; our d>0 result covers these rigorously and fractional moments, separates p=d. Section6 gives precise cumulative windows rather than unqualified pointwise PDF. Prior stable positivity parameter formula, selfsimilarity, Wiener–Hopf, Doney–Savov finite-time supremum CDF, stationary exponential functional and Bertoin–Yor negative moments are explicitly credited. Conventional exact source/author/small-drift exponential functional searches found original and 2023 heuristic plus general exponential-functional literature (e.g. *Asymptotic results for exponential functionals of Lévy processes*, SPA128(2018)108–131 fixed-horizon, no same vanishing-drift all-skew moment theorem identified). Exact source ID2102.08832 internal repo search zero before investment; verify sequel ID and current direct archive gates independently. Priority provisional. No exact limiting moment constant (except p=d), no fully pointwise intermediate density, no physical/experimental prediction of infinite moments for finite cutoff, and no PSD theorem. The 2021 β=+1 exponent correction is on the exact source idealized equation/noise, not any finite-cutoff simulation.
