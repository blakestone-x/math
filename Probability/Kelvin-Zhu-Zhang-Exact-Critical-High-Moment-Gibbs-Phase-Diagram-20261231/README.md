# Exact critical high-moment and Gibbs phase transitions for random multiplicative Fourier sums

This companion starts from Zhu and Zhang's recent results in [arXiv:2612.48421v1](https://arxiv.org/html/2612.48421v1). It gives exact critical-window laws for their Steinhaus multiplicative Fourier polynomials; it does not reprove their maximum theorem.

Set \(L=\log N\), \(X_N(\theta)=|F_N(\theta)|^2/N\).

* **Power critical window.** If \(k=L+a\sqrt L+o(\sqrt L)\), then \(\int X_N^k/k!\to\Phi(-a)\) in probability. The marked finite measure converges to uniform position times the normal density \(\phi(z-a)\) restricted to \(z\le0\), with \(z=(X_N-L)/\sqrt L\).
* **Power moving outer window.** If \(\delta=(k-L)/L>0\), \(\delta\sqrt L\to\infty\), \(\delta\log L\to0\), then the moment divided by \(k!\) is asymptotic in probability to \(\Pr(\Gamma(k,1)\le L)\sim g_k(L)/\delta\). The Gibbs deficit \(\delta(L-X_N)\) has a rate-one exponential limit independent of location.
* **Exponential critical window.** For \(\beta=1+a/L+o(1/L)\), the partition function \(\int e^{\beta X_N}\) divided by \(L\) converges in probability to \(\int_0^1e^{az}dz\). The corresponding finite marked measure is uniform location times \(e^{az}\,dz\) on \([0,1]\).
* **Exponential outer wings.** For small moving offsets \(\delta>0\) with \(\delta L\to\infty\), the subcritical normalized partition function \(\delta Z_N(1-\delta)\to1\); the supercritical one \(\delta e^{-\delta L}Z_N(1+\delta)\to1\) when additionally \(\delta\log L\to0\). Scaled height or deficit has the rate-one exponential limit.
* Fixed supercritical logarithmic rates, the approaching subcritical power law and the fixed subcritical exponential law complete the stated phase diagram. No exact fixed-supercritical prefactor or extreme point-process claim.

The proof uses the source's uniform high-point estimates below \(L-A\log L\), its major-arc maximum exclusion, and uniform one-point Gaussian tail probabilities on enlarged minor arcs. A shrinking boundary layer has small expected normalized mass, which replaces the deterministic remainder estimate that does not suffice in the critical window.

Benatar–Nishry–Rodgers' earlier results on small mean-square moments and large exceptional expected moments are explicitly credited. Zhu–Zhang already treat integer powers up to \((1-\epsilon)L\), and their proof already identifies the incomplete-gamma integral; the extension is to critical and moving windows and joint marked weighted laws. Convergence of the new critical ratios is **in probability**, not asserted almost surely along all integers. Rare major arcs can dominate expectations, so no full uncapped mean-square claim.

See paper.tex for the proof and VERIFICATION.md for scope and review notes.
