# Continuous noisy SSR: exact lifetimes and a distinction between terminal size and weighted occupation

**AI-assisted companion dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional.** Same source program as the discrete Yadav 2017 correspondence result, no separate novelty count asserted.

Primary: Rahul Chhimpa and Avinash Chand Yadav, *Continuous sample space reducing stochastic process*, Eur. Phys. J. B98, 259 (2025), DOI10.1140/epjb/s10051-025-01112-z, arXiv:2507.18086v1, https://arxiv.org/pdf/2507.18086. The full preprint is directly readable; the published abstract retains lifetime and constrained-size power-law assertions. We formulate the explicit preprint model, not an assumed unpublished or different simulation algorithm. Section II Eq.(2), PDF p2, defines uniform multiplicative updates and stops on \(z(\tau)\le\epsilon\) with all previous sizes \(>\epsilon\). Section III Eqs.(3)–(4) already gives the exact shifted Poisson law of pure SSR; credit explicitly. Section II's claimed finite upper support \(\lfloor1/\epsilon\rfloor\) is inconsistent with this actual continuous law. Section IV Eqs.(7)–(9) gives the new reset mixture and numerical lifetime scaling. Section V Eqs.(10)–(12), PDF p4, literally calls its predicted power-law size distribution the probability distribution at the stopped state \(z(\tau)\le\epsilon\), while the plotted Figure6 sizes are above the cutoff, as specified in its caption and axes (PDF p5). These are distinct observables. We prove the exact laws of both the stopped size and the expected occupation measure, identify precisely where the power arises after the source Appendix's additional inverse-size weighting, and derive the full noisy lifetime law and all noise crossovers. No claim about unreported simulation code, or full physical recursive fragmentation ensembles.

## 1. The literal continuous chain

Fix threshold \(0<\delta<1\) (source \(\epsilon\)) and \(\lambda\in[0,1]\), \(q=1-\lambda\). At each step, independently choose fresh \(U\sim{\rm Uniform}(0,1)\). From \(x>\delta\), update to \(Ux\) with probability \(\lambda\), to \(U\) with probability \(q\). From initial \(X_0=1\) (or fixed \(x>\delta\)), stop at \(T=\inf\{n\ge1:X_n\le\delta\}\). If starting at \(x\le\delta\), use \(T=0\) for PGFs. Count all updates. At each step from any \(x>\delta\), the hit probability is \(\lambda\delta/x+q\delta\ge\delta\); consequently the lifetime is almost surely finite and has geometric stochastic upper bound with success parameter \(\delta\). This does not assert finite support.

Write \(L=\log(1/\delta)\). For pure contraction and fixed \(x>\delta\), \(-\log U\) increments are iid rate-one exponentials, so crossing \(\log(x/\delta)\) takes \(1+\operatorname{Pois}(\log(x/\delta))\) jumps. Thus the pure PGF
\[
 a_x(w)=
 \begin{cases}1,&0\le x\le\delta,\\
 w(x/\delta)^{w-1},&\delta<x\le1.
 \end{cases}
\]
For \(x=1,\lambda=1\), this is exactly source Eq.(4) with mean \(1+L\), variance \(L\), unbounded support, so the exact Equation (3) difference is 1. The pure distribution and Eq.(3) are prior and not claimed discoveries; the unjustified finite support from §II is a minor literal correction.

The average pure-success PGF over a uniform reset start is
\[
 A(w)=\int_0^1 a_x(w)\,dx
 =\delta+\int_\delta^1w(x/\delta)^{w-1}\,dx
 =\delta^{1-w}.
\]
This formula holds at \(w=0\) by continuity (even entire complex \(w\)). For a noisy attempt beginning at \(x\), success occurs by pure descent before any reset, hence its defective PGF is \(a_x(z\lambda)\). A failed segment ends on the first reset and has PGF
\[
 B_x(z)=zq\sum_{k\ge0}(z\lambda)^k\Pr(T_x^{\rm pure}>k)
 =\frac{zq(1-a_x(z\lambda))}{1-z\lambda}.
\]
This is entire (the pure lifetime has all exponential moments, and the apparent zero in denominator removable). The reset step itself is included; if it lands below threshold the new attempt has zero duration, as represented by \(a_x=1\) there. Conditioning on this iid uniform reset gives the renewal sum \(\mathbb E[z^{T_x}]=a_x+B_x A/(1-\bar B)\) with \(\bar B=\int_0^1 B_xdx\). For \(0\le z<1\) this is convergent; also at real \(z>1\) whenever \(\bar B(z)<1\). Therefore the exact PGF from any initial \(x\) is
\[
 \boxed{\displaystyle g_x(z)=
 \frac{zq\delta^{1-z\lambda}+(1-z)a_x(z\lambda)}
 {1-z+zq\delta^{1-z\lambda}}.}\tag{1}
\]
For initial 1, \(a_1(z\lambda)=z\lambda\delta^{1-z\lambda}\), which gives the concise
\[
 g_1(z)=\frac{z(1-z\lambda)\delta^{1-z\lambda}}{1-z+zq\delta^{1-z\lambda}}.\tag{2}
\]
Any removable zeros are evaluated by continuity; at \(q=0\) the quotient reduces to pure \(a_1(z)\). At \(q=1\) this is the geometric hitting PGF with parameter \(\delta\). For \(q>0\), differentiate at 1:
\[
 \boxed{\displaystyle \mathbb E T=\frac{\delta^{-q}-\lambda}{q}
 =1+\frac{e^{qL}-1}{q}.}\tag{3}
\]
The continuous extension \(q=0\) is \(1+L\).

## 2. All lifetime regimes as δ→0, including triangular noise

If \(qL\to\infty\), let \(M=e^{qL}/q\). Then \(T/M\Rightarrow {\rm Exp}(1)\) with convergence of every positive moment (hence \(\operatorname{Var}T/M^2\to1\)). In particular at fixed \(\lambda<1\), \(T\delta^q\) converges to exponential of rate \(q\), and not to one common rate independent of \(\lambda\). The exponent in Eqs.(8)–(9) is confirmed, but the stated universal raw shape is true only after dividing by its mean. The candidate claims weak convergence/all moments, not a local PMF equivalent at every microscopic time.

If \(qL\to a\in[0,\infty)\), then \(T/L\Rightarrow W_a\) with every positive moment, with
\[
 \mathbb E e^{-s W_a}=\frac{(a+s)e^{-(a+s)}}{s+a e^{-(a+s)}}.
\]
Here \(W_a\) is completion time of first unit-long no-arrival gap in the rate-\(a\) Poisson process started with a fresh gap at zero, with \(W_0=1\), atom \(e^{-a}\) at 1, and mean \((e^a-1)/a\) interpreted as 1 at a=0. If \(qL\to0\) the refined pure CLT also holds in distribution: \((T-L)/\sqrt{L}\Rightarrow N(0,1)\). No centered moment claim on that smaller scale.

Proof: these are the same renewal limits as the discrete parent, but we include the required checks. For \(qL\to\infty\), \(L/M=qL e^{-qL}\to0\). Put \(z=e^{-s/M}\); then \(A(z\lambda)=\delta^{1-z\lambda}=e^{-qL}(1+o(1))\), \(qMA\to1\), \(a_1=z\lambda A\to0\). Multiply (1) by \(M\) top and bottom, giving \(1/(1+s)\). At fixed \(s\in(-1/2,0)\), \(1-z\lambda>0\) eventually because \(qM\to\infty\), and denominator positive, so \(\bar B<1\). This ensures actual finite mgf and uniform exponential integrability, hence all positive moments.

If \(qL\to a\), \(z=e^{-s/L}\) gives \(A\to e^{-(a+s)}\), \(a_1\to e^{-(a+s)}\). Multiply numerator/denominator by L to obtain the displayed transform for positive s. To recognize it, first Poisson attempt succeeds by no arrival for time1 with transform \(e^{-(a+s)}\), or fails by an arrival at \(t<1\), total failed transform \(\int_0^1 a e^{-(a+s)t}dt\); sum the independent renewal series. For a>0, a sufficiently small fixed \(t>0\) obeys \(t<a/2\), \(-t+a e^{-(a-t)}>0\); at \(z=e^{t/L}\) the denominator and \(1-z\lambda\) are positive, giving bounded actual mgf. For a=0 and fixed \(t>0\), use the failure series directly. Pure starting-state lifetime is stochastically bounded by \(1+\operatorname{Pois}(L)\); with \(w=z\lambda=1+O(1/L)\) and \(v=\max(1,w)\),
\[
 \bar B(z)\le zq\,\mathbb E[(1+\operatorname{Pois}(L))v^{1+\operatorname{Pois}(L)}]
 =zq\,v e^{L(v-1)}(1+vL)=O(qL)=o(1).
\]
Thus renewal mgf finite at \(z=e^{t/L}\), (1) gives limit e^t, and all positive moments follow. For the refined CLT, couple pure and noisy chains up to first reset; probability of any reset before pure absorption is bounded by \(q(1+L)\to0\). Standard Poisson CLT gives the stated distributional limit.

## 3. Exact stopped size independent of time

For every \(\delta,\lambda\) and initial \(x>\delta\), the terminal size \(X_T\) is exactly uniform on \((0,\delta)\) and independent of \(T\), even independent of the preterminal path and the final update-type conditional on absorption.

Indeed given the history just before step n on \(\{T>n-1\}\) and the selected update, the new value is uniform on \((0,b)\), with \(b=X_{n-1}>\delta\) for contraction or \(b=1\) for reset. For any Borel \(D\subset(0,\delta)\), conditional probability of \(X_n\in D\) is \(|D|/b\); conditional probability of hit is \(\delta/b\). Their ratio is \(|D|/\delta\), independent of the history and branch. Multiplying by any bounded history test and summing the events \(T=n\) proves joint independence, including
\[
 \Pr(T=n,X_T\in D)=\Pr(T=n)|D|/\delta.
\]
Equivalently \(X_T/\delta\sim{\rm Uniform}(0,1)\), \(-\log(X_T/\delta)\sim{\rm Exp}(1)\). This is not a statement only at large N or small noise.

Accordingly the actual chain's literal terminal probability density in preprint Sec.V Eq.(10)–(12) is \(1/\delta\) on \((0,\delta)\), not a power law with \(\alpha=1+\lambda\). Such a nonintegrable density down to zero would not be normalized in any case. Figure6 appears to plot above cutoff, which is a different observable. We do not infer how the author's simulations were implemented; a relevant alternative observable with the reported exponent is derived next.

## 4. Exact preterminal occupation and the inverse-size power law

Define the expected preterminal **occupation measure**
\[
 \mathcal O_\delta(D)=\mathbb E_1\sum_{n=0}^{T-1}\mathbf1_{\{X_n\in D\}}.
\]
It has finite mass \(\mathbb E T\). Its atom at1 is exactly1 (subsequent continuous draws hit1 with prob0); its density above cutoff is
\[
 \boxed{\displaystyle f_\delta(x)=\delta^{-q}x^{-\lambda},\qquad \delta<x<1.}\tag{4}
\]
Proof: by counting each visit after initial, use Tonelli and one-step transition densities from preterminal states. On \(\delta<x<1\) the expected density is
\[
 f(x)=\lambda\left[1+\int_x^1 f(y)\frac{dy}{y}\right]+q\mathbb E T.
\]
This follows because each step draws reset uniformly with probability q, and contraction from y contributes \(1/y\) for x<y; the initial atom contributes λ. Since f integrable and y≥δ, RHS has an absolutely continuous representative, \(f'(x)=-\lambda f(x)/x\). Boundary value \(f(1)=\lambda+q\mathbb E T=\delta^{-q}\) by (3), valid also at q=0. Solution (4) follows. Its integral over (\(\delta,1\)) is \((\delta^{-q}-1)/q\) for q>0, or L for q=0, matching (3) minus the initial atom. The terminal law equals the single final visit density \(1/\delta\) below cutoff, and is not included in (4).

As a separate, precisely defined weighted occupation measure, weight above-threshold visits by inverse size:
\[
 \mathcal W_\delta(dx)=x^{-1}\mathcal O_\delta(dx)
 =\delta_1(dx)+\delta^{-q}x^{-1-\lambda}\mathbf1_{\delta<x<1}\,dx.
\]
Its finite total mass is \(1+\delta^{-q}(\delta^{-\lambda}-1)/\lambda\) when \(\lambda>0\), with logarithmic value \(1+\delta^{-1}L\) at zero. After normalizing its density (and optionally including its atom), it is the exact truncated power-law form with exponent \(1+\lambda\) on the interval plotted by the source. It is a weighted measure of all visible preterminal visits, not the distribution of the stopped size. The inverse weight in source Appendix A.2/A.3 motivates this distinction: dividing a probability density by x is not another probability density without specified normalization and selection. If applied to the actual terminal law, this division gives \(1/(\delta x)\) on \((0,\delta)\), of infinite mass, and cannot be normalized.

For pure contraction λ=1, the corresponding uncut expected occupation density is \(1/x\) (standard exponential renewal), and its inverse-size weight is \(1/x^2\), exactly the formal Appendix Eq.(A.6) prior. Equation (4) extends this identity to all noise and exact finite cutoff. The unweighted no-killing stationary density with resets is \(q x^{-\lambda}\) for q>0, the usual earlier continuous SSR law; our identity is the finite killed occupation including source-specified initial state and terminal law. The matching weighted exponent is not claimed as a first exponent observation or as proof of any physical fragment-ensemble sampling law.

An optional exact extension handles the type \(p(u)=b u^{b-1}\), \(b>0\), mentioned in the source (their b=1+γ). If the fresh multiplier **and** reset draw have that same law, transform \(Y=X^b\); then \(U^b\) is uniform, threshold becomes \(\delta^b\), and all results above apply. The terminal density becomes \(b x^{b-1}/\delta^b\), independent of T; the actual visible visit density becomes \(b\delta^{-bq}x^{bq-1}\), and inverse-size weighted density \(b\delta^{-bq}x^{bq-2}\). At pure contraction q=0 the latter exponent is exactly −2 regardless of b, the robustness noted by the source for formal size weighting; the true terminal density does not share it. No general arbitrary multiplier or independent different reset law claimed.

## 5. Prior and scope

Chhimpa–Yadav 2025 direct source and published abstract as above. Pure shifted Poisson Eq3–4, qualitative noisy exponential profile and lifetime power exponent, inverse-size pure occupation exponent EqA6, and conjectured mixed size exponent are all prior. Corominas-Murtra, Hanel and Thurner, *Extreme robustness of scaling in sample space reducing processes explains Zipf's law in diffusion on directed networks*, New J. Phys.18,093010 (2016), is source ref35 and earlier continuous visitation scaling; not claimed novel. The renewal PGF and elementary conditional uniform law mechanism are standard probabilistic reasoning, not a new general technique. Companion to discrete Yadav 2017 exact lifetime/record disproof, DOI10.1103/PhysRevE.96.032134; same regenerative framework but distinct continuous source result. The actual live repository exact arXiv2507.18086 search returned zero before freeze. Conventional exact source and author searches found 2025 paper and its published abstract, but no later exact noisy PGF or clarification of terminal observable; specialty direct screening incomplete. No first priority or external validation asserted.
