# Critical one-dimensional range-controlled random walk is not asymptotically deterministic: exact log-Gaussian, large-deviation and moment laws

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit source SHA256: 3df9b53f8bd1bcdd848d77fff8268565ba79e95aa51d85ed4c9f1430bf6c814d. Priority remains provisional; no external peer review, accepted erratum or complete Lean formalization is claimed. Primary L. Régnier, O. Bénichou, P. L. Krapivsky, *Range-Controlled Random Walks*, Phys. Rev. Lett. 130, 227101 (2023), DOI10.1103/PhysRevLett.130.227101, arXiv:2301.10760v2. Primary preprint physical pp2–3 Eq(4),(5) and critical case paragraph following Eq(11), supplement physical p7 Eq(S7), directly verified: for \(d=1,a=2\) they explicitly give \(\widehat\Pi_n(s)=1/(s n^s)\), state \(P_n(t)\sim\delta(n-e^t)\) (indeed equality in supplement's approximation), and claim average exponential growth rate \(\lambda_1=1\). This is not correct for their actual model. We prove almost-sure log-growth rate one (the part that survives), a nondegenerate Gaussian fluctuation at log scale, full large-deviation rate, and a different exact exponential rate AND prefactor for every positive moment, including the mean. Distinguish source \(N(t)=E\mathcal N(t)\) from random range \(\mathcal N(t)\) as primary defines them. We retain the source's transition at \(a=2\); no claim source accepted an erratum. No claim about 2d/3d or two-forager competition in this manuscript. Source's exact independent inter-discovery decomposition (7),(8) and Brownian approximation (9),(10) are prior and credited; the problematic approximation is extension of small-s expansion to a full inverse transform in the critical regime.

Conventional direct searches source DOI, exact title/critical deterministic/range moment growth/tanh correction returned original and reproductions, no matching critical correction. Indexed aiXiv/Hexagon/WRS exact-title searches no matching independent result, comprehensive specialist archive not established, direct unavailable routes not bypassed. Actual live repo exact 2301.10760 returned zero before work. This is distinct from 2012 molecular-spider first-departure memory (rate controlled by total accumulated range here, not local visited state). Classical gambler's-ruin transforms, independent triangular sum CLT, hyperbolic product, Wiener–Ikehara and exponential tilting credited as standard tools. Priority provisional, no external peer review.

## 1. Exact model and statements

Let \(R_t=\mathcal N(t)\) count distinct sites visited up to time t by the symmetric one-dimensional nearest-neighbor walk started at 0, initial \(R_0=1\). At current range k, its total jump rate is \(h(k)=k^2\), each direction equally likely. This is exactly primary's \(a=2\) and rate convention: their (9) sets diffusion constant \(D_k=k^a/2\), i.e. total rate \(k^a\). Let \(T_n\) be the first time range reaches n (\(T_1=0\)). Set
\[
 \psi(s)=\sqrt{2s}\tanh\sqrt{s/2},\qquad s\ge0,
\]
and for negative s in \([-1,0]\) use the real analytic continuation \(\psi(-u)=-\sqrt{2u}\tan\sqrt{u/2}\). Define \(K(\theta)=-\psi(-\theta)\) for all \(\theta<1\), with \(K(1),K'(1)\) by analytic limit. Throughout rates are for this total-rate-one baseline normalization.

Then:
1. \(T_n/\log n\to1\) almost surely and \(\log R_t/t\to1\) almost surely. The process is nonexplosive at criticality.
2. The exact fluctuation law is
\[
 \boxed{ \frac{T_n-\log n}{\sqrt{(\log n)/3}}\Rightarrow \mathcal N(0,1),
       \qquad
       \frac{\log R_t-t}{\sqrt{t/3}}\Rightarrow \mathcal N(0,1). }
\]
In particular \(R_t/e^t\) does not converge to 1 in probability. For each fixed \(x>0\), \(\Pr(R_t/e^t\le x)\to1/2\); the e^t normalization is not even tight.
3. For each real \(p>0\), let \(\lambda_p>0\) be the unique solution of \(\psi(\lambda_p)=p\). Define the positive analytic product for real \(s>0\)
\[
 C(s)=e^{-\gamma\psi(s)}\prod_{k\ge1}\left(e^{\psi(s)/k}F_k(s)\right),
 \quad F_k(s)=\frac{\cosh((k-1)q_k(s)/2)}{\cosh((k+1)q_k(s)/2)},\
 q_k(s)=\operatorname{arcosh}(1+s/k^2).
\]
Then
\[
 \boxed{\displaystyle E R_t^p\sim
       \frac{p\,C(\lambda_p)}{\lambda_p\,\psi'(\lambda_p)}
           e^{\lambda_p t}. }
\]
The product converges, prefactor finite strictly positive. Since \(\tanh z<z\) for z>0, \(\psi(s)<s\) and hence \(\lambda_p>p\). In particular \(\lambda_1\approx1.1910489389\), \(\lambda_2\approx2.8784576798\) (illustrative numerical roots, exact characterization is the equation). Mean exponential rate is NOT one, and \(\log E R_t/t\to\lambda_1\ne\lim\log R_t/t\). Higher moments have genuinely nonlinear exponential growth rates.
4. Full LDP: \(T_n/\log n\) has speed \(\log n\) and good rate
\[
 I(y)=\sup_{\theta<1}\{\theta y-K(\theta)\}.
\]
For \(y\le0\), \(I(y)=+\infty\); for \(0<y<y_*:=K'(1)>1\), the unique optimizer solves \(K'(\theta)=y\); for \(y\ge y_*\), \(I(y)=y-K(1)\). The threshold is caused by the very first unit-rate exponential holding time, not by the asymptotic log-clock Laplace exponent alone. Inverse range \(\log R_t/t\) has speed t and good rate
\[
 J(x)=\begin{cases} x I(1/x),&x>0,\\ 1,&x=0,\\+\infty,&x<0.\end{cases}
\]
Thus \(J(1)=0\), decreasing on [0,1], increasing on [1,∞), and linear branch \(J(x)=1-xK(1)\) for \(0\le x\le1/y_*\). Illustrative \(K(1)\approx1.20846,y_*\approx1.46932\).

## 2. Exact discrete exit transforms

At the instant of visiting kth site, the visited set is a contiguous interval of k sites, the walk at one of its endpoints. Until next discovery all jumps have total rate k², and the discovery time increment \(\tau_k=T_{k+1}-T_k\) is exit time from k-site interval, starting at an endpoint. The two endpoints give the same exit-time law by reflection; the strong Markov property therefore makes the sequence \(\tau_k\) independent, even though discovery sides may depend on earlier history. This is source's (7),(8) prior, restated rigorously.

Label interior vertices 1,...,k and absorbing 0,k+1. For \(s\ge0\), \(f(i)=E_i e^{-s\tau_k}\) solves
\[
 (1+s/k^2) f(i)=(f(i-1)+f(i+1))/2,\qquad f(0)=f(k+1)=1 .
\]
Set \(q=q_k(s)\) with \(\cosh q=1+s/k^2\), real nonnegative for s≥0. Solution is \(\cosh(q(i-(k+1)/2))/\cosh(q(k+1)/2)\). At endpoint i=1 this gives exactly the \(F_k(s)\) above. At s=0 take F=1; k=1 gives F_1(s)=1/(1+s), indeed \(\tau_1\sim {\rm Exp}(1)\). The primary's continuum approximation (9) replaces discrete q by \(\sqrt{2s}/k\); at fixed s as k large this is valid, but the full tanh factor must be retained.

For any compact set of complex s in a sufficiently small neighborhood of a positive real point, or in \(\Re s>0\), large k expansion is uniform:
\[
 q_k(s)=\frac{\sqrt{2s}}k+O(k^{-3}),\qquad
 \log F_k(s)=-q_k(s)\tanh(k q_k(s)/2)+O(k^{-2})
            =-\frac{\psi(s)}k+O(k^{-2}). \tag{1}
\]
Choose analytic branches locally (upper sqrt on positive real, continuation in right half plane); the apparent singular at s=0 is removable in the even functions. A more direct expansion in powers of s near zero gives the same locally uniform estimate there. The log-cosh Taylor is uniform because in the relevant compact \(kq_k/2\) stays near \(\sqrt{s/2}\), not a zero of cosh; symmetric ±q/2 Taylor gives in fact O(k^-3) in the log but O(k^-2) suffices. For \(-1<s<0\), the same identity with \(q=i\arccos(1+s/k^2)\) and cosine gives uniform analytic expansion in a small complex neighborhood of each such real s, also at s=-1 for k≥2. Explanation of mgf domains: the killed symmetric interval generator has least positive Dirichlet eigenvalue
\[
 \mu_k=k^2(1-\cos(\pi/(k+1))).
\]
This follows immediately from sine modes. Exit time tails are finite linear combinations of exponentials with these eigenvalues or can be bounded by spectral norm, so mgf finite for real \(\theta<\mu_k\). For k=1, \(\mu_1=1\); k=2, \(\mu_2=2\); for k≥3, \(\mu_k=2k^2\sin^2(\pi/(2(k+1)))\ge 2k^2/(k+1)^2\ge9/8>1\) by \(\sin x\ge2x/\pi\) on [0,π/2]. Thus for all k≥2 mgf analytic at least in \(\Re\theta<9/8\), and for all k in \(\Re\theta<1\). The large-k limit cosh denominator has no zero in these local sets. Positive real mgfs ensure a local analytic logarithm around real points considered. For general \(\Re s>0\), the principal q has positive real part and each cosh denominator/numerator in F nonzero (numerator k=1 is 1); thus logs can be taken consistently in this simply connected half plane, normalized at real positive s. More explicitly, \(\cosh q=1+s/k^2\) has \(\Re(\cosh q)>1\), and q chosen with positive real part and imaginary part in (-π/2,π/2); analytic arcosh there. Nonzero cosh of real-positive-real-part arguments follows since its zeros purely imaginary. This establishes the claimed locally uniform analytic use of (1).

Summing (1) and using \(\sum_{k<n}1/k=\log n+\gamma+O(n^{-1})\), we find
\[
 Z_n(s):=E e^{-s T_n}=\prod_{k=1}^{n-1} F_k(s)
        =C(s)n^{-\psi(s)}(1+O(n^{-1})),\tag{2}
\]
locally uniformly for \(\Re s>0\), with C analytic and nonzero there given in Section1. Around zero and any real \(s>-1\) the same logarithmic form holds analytically, with local C (for \(-1<s\le0\) use the real-normalized branches). For the product with the first interval removed, \(Z_n^*(s)=\prod_{k=2}^{n-1}F_k(s)\), it also holds locally near s=-1, with its own positive analytic constant. All derivative error bounds at each real s follow by shrinking the analytic neighborhood and Cauchy estimates. The source's \(-s/k\) is only the leading small-\(s\) coefficient of \(-\psi(s)/k\); for fixed s, the difference accumulates on the order \(\log n\). This explains the error in using \(n^{-s}\) for critical transform inversion.

## 3. Almost-sure log growth and exact Gaussian fluctuations

Expand:
\[
 \psi(s)=s-\frac{s^2}{6}+O(s^3).
\]
By (1) and locally uniform derivative estimates, \(E\tau_k=1/k+O(k^{-2})\), \(\operatorname{Var}\tau_k=1/(3k)+O(k^{-2})\), and \(E\tau_k^3=O(1/k)\). In fact mean exactly 1/k, by ordinary gambler's ruin expected number of steps k divided by rate k². The displayed variance and third raw moment also follow differentiating the finite F; Cauchy bounds on \(F_k-1=O(1/k)\) uniform near zero control third derivative. Centered absolute third moment is \(O(1/k)\) by positivity and \(E\tau_k^3\) bound. Thus
\[
 E T_n=\log n+O(1),\qquad
 \operatorname{Var}T_n=\tfrac13\log n+O(1).
\]
Lyapunov CLT for independent nonidentical summands holds since sum centered third absolute moments \(O(\log n)=o((\log n)^{3/2})\). This yields the stated \(T_n\) Gaussian fluctuation. For almost-sure growth, \(\sum_{k\ge2}\operatorname{Var}\tau_k/(\log k)^2<\infty\); the weighted centered independent sum converges almost surely, and Kronecker's lemma gives \((T_n-E T_n)/\log n\to0\). Hence \(T_n\to\infty\), critical nonexplosion; inversion gives \(\log R_t/t\to1\) almost surely.

For inverse CLT, fix x real and \(n_t=\lfloor e^{t+x\sqrt{t/3}}\rfloor\). The event \(R_t\le n_t\) is \(T_{n_t+1}>t\). Apply first CLT at this deterministic sequence \(n_t+1\), since \(\log(n_t+1)=t+x\sqrt{t/3}+o(1)\); the centered threshold \((t-\log(n_t+1))/\sqrt{\log(n_t+1)/3}\to-x\). Thus probability tends to \(\Pr(G>-x)=\Phi(x)\), proving inverse CLT. In particular for fixed x>0, replace exponent offset by \(\log x\), whose Gaussian normalization goes to zero, and obtain \(\Pr(R_t/e^t\le x)\to1/2\). This precludes convergence to deterministic ratio and tightness (for any fixed bound asymptotic probability above it is 1/2). Almost-sure log law does not imply the claimed mean exponent.

## 4. Moment asymptotics and exact prefactors

For real s>0, \(\psi(s)\) is strictly increasing, from 0 to ∞ (product derivative below or elementary derivative), so \(\lambda_p\) unique. Nonnegative summation over range-tail events gives for any p>0
\[
 E R_t^p=\sum_{n\ge1}[n^p-(n-1)^p]\,\Pr(T_n\le t). \tag{3}
\]
For \(s>\lambda_p\), Chernoff and (2) give \(\Pr(T_n\le t)\le e^{st}Z_n(s)\le C_s e^{st} n^{-\psi(s)}\), hence the moment is finite for all finite t. This already bounds its exponential rate above by \(\lambda_p\).

An elementary matching rate lower bound uses exponential tilting, useful independent of the Tauberian refinement. For \(s=\lambda_p\) let a tilted measure on first n−1 independent increments have density \(e^{-s T_n}/Z_n(s)\). Differentiating (2) gives tilted mean \(\psi'(s)\log n+O(1)\) and tilted variance \(-\psi''(s)\log n+O(1)\); in particular variance O(log n). Here \(\psi'(s)>0\). Fix small ε>0 and \(n=\lfloor e^{(1-\epsilon)t/\psi'(s)}\rfloor\). Under tilt, \(T_n/t\to1-\epsilon\) in probability. Hence
\[
 \Pr(T_n\le t)\ge Z_n(s)e^{s(1-2\epsilon)t}
       \Pr_s((1-2\epsilon)t\le T_n\le t).
\]
Multiply by \(n^p\), use \(n^pZ_n(s)\to C(s)>0\), since \(\psi(s)=p\). This lower-bounds \(ER_t^p\) by a quantity of exponential rate at least \(s(1-2\epsilon)\); send ε↓0. Gives all moment exponents without any analytic Tauberian conditions.

For the exact moment prefactor, define \(U_p(t)=ER_t^p\) for t≥0, set \(U_p(t)=0\) for t<0. It is nondecreasing, right-continuous; can justify right-continuity using (3) and uniform Chernoff summability over compact t-intervals. Its Laplace–Stieltjes transform (including initial atom one at t=0), for \(\Re s>\lambda_p\), is
\[
 H_p(s)=\int_{[0,\infty)}e^{-st}\,dU_p(t)
       =\sum_{n\ge1} (n^p-(n-1)^p)Z_n(s). \tag{4}
\]
Absolute convergence follows from \(|Z_n(s)|\le Z_n(\Re s)\) and \(\psi(\Re s)>p\); interchange integration from positive measure for real s, then extension by absolute convergence. This is equivalently s times the ordinary Laplace transform of U, with initial atom correctly included.

We verify standard Wiener–Ikehara boundary hypotheses. The elementary infinite product for cosh is
\[
 \cosh z=\prod_{k\ge1}(1+z^2/a_k^2),\qquad a_k=(k-\tfrac12)\pi.
\]
Taking logarithmic derivative and setting \(z=\sqrt{s/2}\) yields
\[
 \psi(s)=2z\tanh z=\sum_{k\ge1}\frac{4s}{s+2a_k^2}.\tag{5}
\]
The series converges locally uniformly away from its negative poles, and proves for \(\sigma>0,\omega\ne0\)
\[
 \Re\psi(\sigma+i\omega)-\psi(\sigma)
 =4\sum_k\frac{(2a_k^2)\omega^2}
   {(\sigma+2a_k^2)[(\sigma+2a_k^2)^2+\omega^2]}>0. \tag{6}
\]
Also \(\psi'(s)=\sum_k 8 a_k^2/(s+2a_k^2)^2>0\) on real \(s>0\). Thus at every nonreal boundary point \(\Re s=\lambda_p\), one has \(\Re\psi(s)>p\). The uniform complex product estimate (2) implies absolute locally uniformly convergent extension of (4) to a neighborhood of each such point in \(\Re s>0\). At the real point \(s=\lambda_p\), expand
\[
 (n^p-(n-1)^p)Z_n(s)
   =p C(s)\,n^{p-1-\psi(s)}
       +O\left(n^{p-2-\Re\psi(s)}\right)
\]
locally uniformly, for all n≥2. The remainder series analytic in a sufficiently small neighborhood with \(\Re\psi(s)>p-1\), since exponent <−1 on compact subsets. Consequently there
\[
 H_p(s)=pC(s)\zeta(1+\psi(s)-p)+\text{analytic term}.
\]
The zeta function has simple pole at 1 of residue one, so \(H_p\) has exactly a simple pole at \(s=\lambda_p\) in a still smaller neighborhood, of residue
\[
 A_p=p C(\lambda_p)/\psi'(\lambda_p)>0 .
\]
Therefore \(H_p(s)-A_p/(s-\lambda_p)\) has analytic continuation to a neighborhood of every point on the line \(\Re s=\lambda_p\), in particular continuous boundary values there. Apply the continuous Laplace-Stieltjes Wiener–Ikehara theorem: for a nondecreasing right-continuous U supported on [0,∞) in this sense, whose Laplace-Stieltjes transform converges on \(\Re s>\alpha>0\), if subtracting \(A/(s-\alpha)\) extends continuously to the boundary line locally (or analytically across it), then \(U(t)\sim (A/\alpha)e^{\alpha t}\). This is standard Wiener–Ikehara (equivalently apply the \(\alpha=1\) version after deterministic rescaling t); stronger analytic continuation here meets its hypothesis. Gives the exact prefactor in Section1. No heuristic exchange of s→0 and large n, and no assumption the moments grow at the typical exponential rate.

## 5. Full log-clock LDP including early holding branch

The function \(\psi\) has real analytic continuation through negative real s up to first pole at \(-\pi^2/2<-1\) in (5); nevertheless \(E e^{\theta T_n}\) is infinite for \(\theta\ge1\) when n≥2, since \(T_n\ge\tau_1\sim{\rm Exp}(1)\). For \(\theta<1\), (2) gives logarithmic mgf limit
\[
 \lim_{n\to\infty}\frac{\log E e^{\theta T_n}}{\log n}=K(\theta)=-\psi(-\theta).
\]
The limiting function is strictly convex and \(K'(\theta)>0\). From (5), \(K'(\theta)=4\sum_k (2a_k^2)/(2a_k^2-\theta)^2>0\), \(K''(\theta)=8\sum_k(2a_k^2)/(2a_k^2-\theta)^3>0\) for \(\theta\le1\). It has derivative tending to zero as \(\theta\to-\infty\), by the explicit \(\psi'(s)\sim1/\sqrt{2s}\) as s→∞; \(K'(0)=1\). Finite \(K'(1)>1\) is not steep: naive Gärtner–Ellis lower bound beyond this derivative would miss the first holding-time effect.

We give direct LDP argument with \(u_n=\log n\). For each real y, Chernoff bound with any θ<1 gives on \(\{T_n/u_n\in[y-\epsilon,y+\epsilon]\}\)
\[
 \limsup u_n^{-1}\log\Pr(\cdot)\le K(\theta)-\theta y+|\theta|\epsilon .
\]
Optimizing θ and covering compact sets by finitely many such intervals yields upper bound with rate \(I(y)=\sup_{\theta<1}(\theta y-K(\theta))\). More explicitly for any finite target lower bound on \(\inf_F I\) in a compact closed F, each y∈F choose θ_y with \(\theta_y y-K(\theta_y)\) above that bound, then choose interval small enough to keep it above the bound minus ε; finite subcover and logarithmic union bound prove upper compact bound, then send bound to \(\inf_F I\). Exponential tightness follows by any fixed \(\theta_0\in(0,1)\) on \(T_n/u_n>M\), upper exponent \(\le K(\theta_0)-\theta_0 M\to-\infty\); negative values impossible. Thus closed-set upper bound full. I is lower semicontinuous convex, \(I(y)=+\infty\) for y≤0 (as θ→−∞, K(θ)∼−√{-2θ}; for y=0 this alone diverges), and \(I(y)\to\infty\) as y→∞ (fixed positive θ argument). Thus good.

For \(0<y<y_*=K'(1)\), strict convexity and derivative range give unique \(\theta<1\) with \(K'(\theta)=y\), which attains the sup. Under the independent tilt with Radon–Nikodym derivative \(e^{\theta T_n}/E e^{\theta T_n}\), local analytic derivatives of (2) give mean \(y u_n+O(1)\), variance \(K''(\theta)u_n+O(1)\), hence concentration at y. On \(|T_n/u_n-y|<\epsilon\), reversing tilt gives original probability at least exponential \(\exp(u_n[K(\theta)-\theta y-|\theta|\epsilon+o(1)])\) times tilted probability tending one. Send ε↓0 to obtain open-set lower bound at y.

For \(y\ge y_*\), write \(T_n=\tau_1+T_n^*\), \(\tau_1\) independent Exp(1). For the remaining sum k≥2, mgf finite in a neighborhood of θ=1 uniformly as verified in Section2, and (2)'s logarithmic exponent still \(K(\theta)\) near 1 by omitting single factor. Tilt only \(T_n^*\) with θ=1 to concentrate at \(y_*u_n\), cost \(I_*:=y_*-K(1)\) by previous tilt proof. Independently choose \(\tau_1/u_n\) in a small neighborhood of \(y-y_*\ge0\); its exponential cost is \(y-y_*\), including zero where bounded \(\tau_1\) has positive probability. Combining intervals of arbitrarily small width gives lower cost \(I_*+(y-y_*)=y-K(1)\). This equals the supremum since for \(y\ge y_*\) the concave objective \(\theta y-K(\theta)\) increases up to boundary θ=1. Hence full LDP and stated branch, including change of curvature at y*. The supremum is smooth through joining first derivative but linear beyond, no claim of discontinuity. At y=1 (\(\theta=0\)), I=0 uniquely.

## 6. Inverse range LDP

Let \(Y_t=\log R_t/t\ge0\). For any x>1, its upper tail corresponds exactly, up to rounding, to \(T_{\lceil e^{xt}\rceil}\le t\). The LDP of Section5, \(u_n/t\to x\), yields
\[
 \lim_{t\to\infty}t^{-1}\log\Pr(Y_t\ge x)=-x I(1/x) .
\]
Use upper bound on \([0,1/x+\epsilon]\), lower bound on a small open interval just below \(1/x\), and continuity/monotonicity of I on (0,1) to handle rounding. Similarly for \(0<x<1\), lower tail corresponds \(T_{\lfloor e^{xt}\rfloor+1}>t\); by neighborhoods just above \(1/x>1\) and I increasing there, same exponent for \(\Pr(Y_t\le x)\). At x=0 the exact probability \(R_t=1\) is \(e^{-t}\), initial Exp(1) hold.

Define \(J(x)=xI(1/x)\) for x>0; in the linear branch for 1/x≥y*, \(J(x)=1-K(1)x\), yielding continuous extension J(0)=1. For 1/x<y*, differentiating with unique optimizer θ gives \(J'(x)=I(1/x)-(1/x)\theta=-K(\theta)\). For 0<x<1, θ>0 (or linear branch) so J strictly decreasing; x>1 θ<0, so J strictly increasing. Continuity at x=1 and y* follows from continuity of I on positive axis. As x→∞, J(x)→∞; e.g. fixing any θ<0 in the supremum gives \(J(x)\ge\theta-xK(\theta)\to\infty\). Thus good. The displayed tail limits, taken on either side of 1, yield local lower bounds for any open interval by subtracting two tails whose rate values are strictly ordered (the larger-exponent contribution is negligible), and local upper bounds by a single encompassing tail on each side. At x=0 use the exact initial hold for lower bound and \(\Pr(Y_t\le\epsilon)\) upper bound with J(ε)→1; at x=1 use almost-sure convergence to one. Exponential tightness follows from x→∞ tail exponent, negative values impossible. A finite compact cover gives the full LDP. No other nontrivial branch needed.

This completes the exact critical 1d program: log-law one, nontrivial √t fluctuations, full speed-t inverse rate function, and all moment exponent/prefactor separation. The source's highlighted deterministic distribution and mean critical exponent are false under its literal model; its typical logarithmic exponent is correct and our theorem explicitly preserves that part. 
