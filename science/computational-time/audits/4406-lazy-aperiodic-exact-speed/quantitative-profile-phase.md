# Quantitative ordinary smoothing and arithmetic phase for the lazy critical lattice model

December 22, 2026. Fixed \(\beta>1,0<\lambda<1\). Each parent has singleton zero child with probability \(1-\lambda\), otherwise an original bounded nonempty symmetric ±1 family with means \(1/(2\beta),\beta/2\). Different families iid. Put \(L=\log_\beta N,l=\log_\beta L,\kappa=\pi^2/2,K=\lambda\kappa\). Physical speed \(v_N=(\ln\beta)v_N^{int}\). Assume the stationary shape and bounded-width speed input \(v_N=-K/L^2+O(l/L^3)\) have been established separately. All estimates below for fixed \(\beta,\lambda,M\), no crossover uniformity at \(\lambda=0,1\).

## 1. Lazy kernel replacements (no parity fold)

The tilted one-step walk \(P_\lambda=(1-\lambda)I+\lambda P\) (SSRW \(P\)). For an integer interval of width \(D\), killed eigenvalues \(\rho_k=1-\lambda+\lambda\cos(k\pi/D)\), eigenvectors \(\sqrt{2/D}\sin(k\pi x/D)\), \(1\le k<D\). Principal \(\ln\rho_1=-K/D^2+O(D^{-4})\). At the negative edge the absolute eigenvalue is bounded below one by a fixed gap when \(\lambda<1\); all high frequency \(k>D/2\) terms exponentially small in \(t\). For small k, eigenvalue estimates as usual \(\rho_k^t\le e^{-c_\lambda t k^2/D^2}\), and relative gap exponent between k=1 and k=2 is \(3K t/D^2+O(t/D^4)\). Therefore fixed-diffusive semigroup and long-strip spectral estimates transfer with \(K\) in time exponents; single parity Riemann sums over every lattice site.

For any killed region, binomial subordination \(P_{\lambda,\rm kill}^t=\sum_{n=0}^t\binom tn\lambda^n(1-\lambda)^{t-n}P_{\rm kill}^n\). Binomial lower-tail \(P(n<\lambda t/2)\le e^{-c_\lambda t}\) and the usual SSRW reflection bounds imply every all-time Gaussian upper and near-wall heat bound used in the symmetric two-level proof with constants depending \(\lambda\). To account for the rare binomial lower tail: killed kernel is zero unless displacement ≤t; its trivial ≤1 contributes \(e^{-ct}\), which is bounded by \(C(t+1)^{-3/2}\exp(-c'(x-y)^2/(t+1))\) with smaller c'. For upper first exit at time t use last step factor \(\lambda/2\) and near-upper-wall point kernel; the same polynomial powers in t result. Green operator on finite strips or killed half-line satisfies \(\sum_tP_\lambda^t=\lambda^{-1}\sum_nP^n\) by summing binomial subordination over t (each fixed embedded step contributes mean hold duration \(1/\lambda\)). In particular upper-wall killed Green from any x to y<H is ≤\(2(H-y)/\lambda\). MRCA second moments multiply constants only. Independent child weight pairs bounded; selected/raw label leakage still charged \(N\beta^b(t+1)\) at lower wall b.

For semicircular continuum sine limit use upper exit time \(H_t(j)=(\lambda/2)p_{t-1}^{kill}(-j,u-1)\), upper seam u, strip width L+O(l). Uniform at t=bL²−n, n=o(L²),
\[
 L^2 H_t(j)=\lambda\mathcal J_{\lambda b}(j/L)+O_{\lambda,b}(l/L+(n+1)/L^2),\quad
 \mathcal J_b(y)=\pi\sum_{k\ge1}k e^{-\kappa b k^2}\sin(k\pi y).
\]
No factor 2 from parity. Weighted ordinary density \((\pi/2)\sin(\pi y)\) integrates this to \(K e^{-Kb}/2\). If \(D_*\) is full (all n) normalized terminal occupation limit, entrance intensity is \(KD_*/2\); exact height multiplies \(1-\beta^{-1}\), Haar mesh step 1 gives \(c_*=(1-\beta^{-1})KD_*/(2\ln\beta)\). This is consistent with \(c_*\E H(P)=K/2\) because the ordinary entropy telescope yields \((1-\beta^{-1})D_*\E H=\ln\beta\).

## 2. Polynomial ordinary stationary profile rate

The precise prior padded Jensen and compact smoothing proof transfers without using preliminary inverse-projection weighted estimates. See [unconditional stationary smoothing (4367)](../4367-unconditional-stationary-shape-rate/theorem.md) §§1,2,3,5 and [quantitative shape smoothing (4366)](../4366-quantitative-shape-smoothing/theorem.md). Here are all rate-relevant replacements and resulting estimates.

Use pad \(P=\sqrt L\), integer walls near \(\log_\beta W-L-P,\log_\beta W+P\), width D, normalized clipped sine J(C). Deterministic weighted mass below lower pad by P/4 is ≤\(\beta^{-P/4}\), hence J≥c P/L. Let T=floor(bL²), raw ratio R=W_T/W_0, \(\Delta=\log_\beta R\). Selected raw supermartingale gives \(P(\ln R>u)\le e^{-u}\), stationary bounded-width speed gives \(E\ln R=-Kb+O(l/L)\), hence \(E|\Delta|\le C_b\). If |\Delta|≤P/4, old and new clipped sine J_old,J_T remain ≥cP/L and \(|\ln J_old-\ln J_T|\le C(|\Delta|+1)/P\). Event good additionally excludes upper hit (prob≤\(\beta^{-P}\)). Wide killed label upper plus low-crossing leakage has normalized expected error ≤\((T+1)\beta^{-P}\). Define \(Z=RJ_{\rm old}/J_0\) on good, otherwise \(e^{-Kb}\). Principal exact killed expectation \(J_0\rho_1^T\) yields
 \(EZ\le e^{-Kb}+O(P/L+1/P)\) and \(E\ln Z\ge -Kb-O(l/L+1/P)\).
The log lower uses stationarity of \(\ln J\); replacing bad negative \(\Delta\) increases it, positive large \(\Delta\) costs exponentially small by Ville, and moderate \(\Delta\) with upper contact costs O(P \(\beta^{-P}\)). Thus Jensen defect ≤C L^-1/2 and \(P(Z<e^{-Kb}/2)\le C L^{-1/2}\).
On good with Z≥e^-Kb/2, \(R/J_0\ge c/J_T\); wide killed survival ≤C J_0 by spectral envelope, so \(E[(R/J_0)1_{\rm good}]\le C\). This proves \(P(J<\epsilon)\le C(\epsilon+L^{-1/2})\). Ordinary sine J0 centered at \(\log_\beta(W/(NL^2))\) differs uniformly O(P/L) from J, giving the same lower-tail bound above cutoff e0=C sqrt(1/L). In particular \(E[J_0^{-1}1_{J_0\ge e0}]\le C\ln L\).

For actual ordinary profile smoothing choose T=(1/(5K))L² ln L, upper wall H=log_\beta W+.6l, lower narrow/wide walls log_\beta W−L±A l with fixed A large. Exact means for either strip after dividing off principal sine projection: terminal mass \(\asymp W L^{-1/5}J_0\), spectral relative error O(L^-3/5), amplitude mismatch \(O(l\ln L/(LJ_0))\), low leakage \(O(L^{2-A+1/5}\ln L/J_0)\), upper hit O(L^-3/5). On J0≥e0 the compact smoothing variance bound is \(W\beta^H \rho_1^T L^{-2}\ln L\), hence relative variance \(V\le V_0/J_0^2,\ V_0=C L^{-6/5}\ln L\). This variance estimate follows by the same split at T−L², using all-time Green ≤2(H-y)/λ and the near-top survival factor for remaining time; binomial subordination and spectral estimates above give identical factors L^-2 and \(\rho_1^T\). No parity restriction enters pair charge. Actual rank comparison via no upper hit and no narrow forest overflow; all errors bounded by the two-strip difference and leakage. Current frame shift O(l) on surviving denominator event as before. With \(\|f\|_\infty,\operatorname{Lip}f\le1\), conditional terminal normalized profile absolute error ≤C[L^-3/5+(l ln L/L+L^{2-A+1/5}\ln L)/J0+sqrt(V0)/J0] on J0≥e0; truncate variance contribution by bounded test. Averaging and excluding P(J0<e0)=O(L^-1/2) proves
 \[
 E|G(f)-(\pi/2)\int_0^1f(y)\sin(\pi y)dy|=O(L^{-1/2}).
 \]
This is enough for any fixed inverse-polylog adaptive-window test. Sharper O(L^-3/5 polylog) requires broad near-wall inverse bound, not necessary here.

## 3. Fourier Haar bound assuming broad one-step order estimates

Assume the actual broad pad P=A0 l projected one-step bounds (to be transferred separately): \(ED_P,E|Q_P|,E|E(M_P|\mathcal F)|=O(a/L^2)\), \(a=l/L\), conditional centered log-ratio variance O(D_P), \(E M_P^2=O(a/(l^2L^2))\). The exact old-frame expectation is now \(\rho=1-\lambda+\lambda\cos\theta_P\), with \(\theta_P=\pi/(L+2P)\). The same two martingale plus finite variation decomposition gives
\[
 E|\ln(S_t/S_0)-t\ln\rho|\le C[\sqrt{t l/L^3}+t l/L^3]
\]
uniformly t≤CL²; \(\ln\rho=-K/L²+O(l/L³)\). By §2 the broad G_P has mean absolute deviation O(L^-1/2) from π/4, and deterministic G_P≥ca, so \(E|\ln G_P-\ln(\pi/4)|=O(L^{-1/2}\ln L)\). Hence \(E|\ln R_t+Kt/L²|\le C[\sqrt{t l/L³}+t l/L³+L^{-1/2}\ln L]\).

In lazy model the arithmetic phase is \(\Theta=\log_\beta(Wrel/L²)\bmod1\), with exact increment log_\beta R_t mod1, since integer front shifts contribute any integer (not only even). Fourier character \(e^{2\pi i k\Theta}\) is rotated by −1 at the reference \(T_k\) nearest \((\ln\beta)/(2Kk)L²\). Therefore
 \[
 |\E e^{2\pi i k\Theta}|\le C[\sqrt{k l/L}+l/L+k L^{-1/2}\ln L+k/L²].
 \]
With Fejér order \(K_F=\lfloor L^{1/5}\rfloor\), the same Lipschitz approximation and Fourier sum imply discrepancy O(L^-1/5 ln L) for unit-Lipschitz tests, and interval discrepancy O(L^-1/10 sqrt ln L) by ramps; deterministic shifts uniform. This is using the broad one-step estimates in the companion proof, not on an unproved rate of microscopic convergence. 
