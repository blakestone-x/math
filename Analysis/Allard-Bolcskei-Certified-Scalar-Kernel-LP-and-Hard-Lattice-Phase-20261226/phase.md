# Maximizing shifted generalized-Gaussian lattice sums: exact low- and high-scale phases

26 December 2026. Candidate mathematical companion to the explicit hard scalar information theorem, exact source qInfinity-Hard-Rate-Distortion-Explicit-Shifted-Lattice-Scalar-Partition-Function-Companion-20261226.md, 12981 bytes SHA256 271891e15cac18d71f7e23bfc37e96cc28f286b38be12df089e7698840ba2011. The classical Gaussian and stable-mixture maximization are not claims of novelty. The super-Gaussian shift phase analysis is under independent review and provisional priority. No separate named-problem count.

## 1. Statement

For fixed p≥1 and s>0 put
\[
P_{p,s}(a)=\sum_{k\in\mathbb Z} e^{-s|2k+a|^p},\qquad a\in\mathbb R.
\]
It is even and 2-periodic, so maximizing on [0,1] suffices. Its maximum gives the exact hard-distortion J(s) from the preceding companion. We prove:

1. **Classical positivity range.** If 1≤p≤2, then for every s>0 the maximizing shift is exactly \(a=0\bmod 2\). This is the standard Gaussian-mixture/positive Fourier property; no novelty claim.
2. **Small-s non-even super-Gaussian phases.** If p>2 is not an even integer, then for all sufficiently small s>0 the unique maximizer on [0,1] is 0 if \(\sin(\pi p/2)>0\), and 1 if \(\sin(\pi p/2)<0\). In fact P is strictly decreasing, respectively increasing, on (0,1). No small-s classification for even integers p≥4 asserted.
3. **Large-s super-Gaussian interior phase (every p>2).** For all sufficiently large s, there is a unique maximizer \(a_s\in(0,1)\) on [0,1]. Its asymptotic is
\[
\boxed{a_s\sim
\big[p\,2^{\,2p-1} s\,e^{-2^p s}\big]^{1/(p-2)}.} \tag{1}
\]
Thus on the circle modulo 2 there are exactly two maximizers ±a_s, neither centered nor halfway. The centered shift 0 is a strict local minimum for sufficiently large s, despite approaching the true maximum value. More precisely let \(B_s=2\sum_{k\ge1} f_s''(2k)\) with \(f_s(x)=e^{-s|x|^p}\). Then
\[
B_s\sim 2^{2p-1}p^2s^2e^{-2^p s},
\qquad
P_{p,s}(a_s)-P_{p,s}(0)\sim(1/2-1/p)\,B_s a_s^2.
\tag{2}
\]

These results give an explicit structural phase distinction for the whole non-Hilbertian hard-error scalar cost. For non-even p>2 the shift eventually changes from the exact boundary maximizer (0 or 1 depending on p) to the exponentially displaced interior maximizer. No assertion about uniqueness or the number of transitions at intermediate s. Formulas are real one-dimensional, not general lattice geometry in higher dimensions.

## 2. Classical p≤2

We give a direct Gaussian-mixture argument, closely related to Schoenberg and Bernstein's theorem. For p=2, \(e^{-s|x|^2}\) is itself a Gaussian kernel. For 1≤p<2 put β=p/2∈[1/2,1). The elementary Laplace identity
\[
u^\beta=c_\beta\int_0^\infty (1-e^{-tu})t^{-1-\beta}\,dt,\qquad u\ge0,
\]
holds with \(c_\beta>0\) by substitution; integrability follows from β∈(0,1). Thus \(e^{-s u^\beta}\) is the Laplace transform of a positive random variable V: truncate the integral to [1/N,N], making a finite compound Poisson jump measure \(s c_\beta t^{-1-\beta}dt\) there. Its sum of jumps V_N has Laplace transform the corresponding exponential. For rigorous tightness, for any u>0,
\[
P(V_N>M)(1-e^{-uM})\le E(1-e^{-uV_N})\le 1-e^{-s u^\beta},
\]
so choosing u small and M large yields uniform tightness. Extract a weak limit and pass in the bounded continuous transform, obtaining the untruncated Laplace transform. Its law has no mass at zero since the transform tends0 as u→∞; hence V>0 almost surely. This elementary construction is the standard positive stable mixing distribution. In particular \(e^{-s|x|^p}=E e^{-Vx^2}\).

Since \(\int_\mathbb R e^{-s|x|^p}dx<\infty\), Fubini for its Fourier transform permits integrating the Gaussian mixture. The Fourier transform \(\widehat f_s(\xi)=\int_\mathbb R e^{-i\xi x}f_s(x)dx\) is strictly positive at every real ξ: each Gaussian transform \(\sqrt{\pi/V}e^{-\xi^2/(4V)}>0\), integrable in V because the integral of f_s is finite. The same holds p=2 directly. The Fourier coefficients of the continuous 2-periodic sum P are \(c_k=(1/2)\widehat f_s(\pi k)>0\) by termwise integration over one period, justified by absolute integrability; the series defining P converges uniformly by exponential tails. Its Fejér sums, periodic even, are
\[
\mathcal F_N(a)=c_0+2\sum_{k=1}^N(1-k/(N+1))c_k\cos(\pi k a).
\]
Each has maximum at a=0. More strongly \(\mathcal F_N(0)-\mathcal F_N(a)\ge2(1-1/(N+1))c_1(1-\cos(\pi a))\). Uniform convergence of Fejér sums for continuous periodic functions gives the same lower difference with the limiting coefficient positive. Thus P maximized only at a=0 modulo 2. This requires no assumptions about ordinary absolute Fourier convergence. Classical theta positivity is prior.

## 3. Fourier asymptotic for small-s non-even p>2

We supply a direct contour argument to avoid relying on a known transform asymptotic that might cover only p<2. Define \(f(x)=e^{-|x|^p}\) and for ξ>0
\[
I(\xi)=\int_0^\infty e^{-x^p+i\xi x}\,dx,\qquad \widehat f(\xi)=2\Re I(\xi).
\]
Use principal complex power \(z^p\) on sector \(0\le\arg z\le\theta\), where \(0<\theta<\pi/(2p)\) (also <π/2). Rotate the integration ray by θ. On the outer circular arc radius R, the modulus of integrand is at most \(e^{-c R^p}\) because \(\cos(p\arg z)\ge c=\cos(p\theta)>0\), and \(e^{-\xi R\sin(\arg z)}\le1\); arc integral tends zero. The inner arc radius r contributes O(r)→0 as branch origin is approached. Cauchy's theorem on annular sector gives
\[
I(\xi)=\frac{e^{i\theta}}{\xi}
\int_0^\infty e^{i e^{i\theta}u}
\exp[-e^{ip\theta}(u/\xi)^p]\,du.
\]
Expand the second exponential as 1−v plus remainder, \(v=e^{ip\theta}(u/\xi)^p\). Because \(\Re v\ge0\),
\(|e^{-v}-1+v|\le |v|^2/2\) by integral remainder along [0,1]. The modulus of the first exponential decays as \(e^{-u\sin\theta}\), so the integrated remainder is \(O_p(\xi^{-2p-1})\). The remaining Laplace integrals evaluate with \(\alpha=-i e^{i\theta}\) (Re α>0), using \(\int_0^\infty e^{-\alpha u}u^p du=\Gamma(p+1)\alpha^{-(p+1)}\), valid by analytic continuation from positive real α. Hence
\[
I(\xi)=\frac{i}{\xi}
-\Gamma(p+1)e^{i\pi(p+1)/2}\xi^{-p-1}
+O_p(\xi^{-2p-1}),
\]
and consequently
\[
\widehat f(\xi)=
2\Gamma(p+1)\sin(\pi p/2)\,\xi^{-p-1}
+O_p(\xi^{-2p-1}). \tag{3}
\]
This holds for each fixed p>2, including even p where the displayed coefficient zero and only remainder bound follows. The sign is positive for p∈(4,6),(8,10), etc., negative for p∈(2,4),(6,8), etc. The estimate is uniform for ξ≥1 by the remainder proof. Classical transform asymptotics via complex contours related; no first transform formula claim.

For f_s(x)=e^{-s|x|^p}, \(\widehat f_s(\xi)=s^{-1/p}\widehat f(\xi s^{-1/p})\). For k≥1 and s small, (3) gives
\[
\widehat f_s(\pi k)=\mathcal A_p\,s\, k^{-p-1}
+O_p(s^2 k^{-2p-1}),\qquad
\mathcal A_p=\frac{2\Gamma(p+1)\sin(\pi p/2)}{\pi^{p+1}}.
\]
The zeroth Fourier coefficient \(c_0=(1/2)\widehat f_s(0)=\Gamma(1+1/p)s^{-1/p}\). Absolute uniform convergence of the Fourier series and two derivatives follows by p>2 and the displayed coefficient bounds (sum \(k^{1-p}\) finite). Its equality to the periodized P follows e.g. uniqueness of Fourier coefficients for continuous periodic functions. Therefore
\[
P_{p,s}(a)=\Gamma(1+1/p)s^{-1/p}
+\mathcal A_p s\,L_p(a)+E_s(a),\qquad
L_p(a)=\sum_{k\ge1}\frac{\cos(\pi k a)}{k^{p+1}},
\quad \|E_s\|_{C^2([0,1])}=O_p(s^2). \tag{4}
\]

The function L_p strictly decreases on (0,1). A convenient proof gives strict derivative as well. Using \(k^{-p-1}=(1/\Gamma(p+1))\int_0^\infty u^p e^{-ku}du\), interchange series and integrals absolutely both for L and its first derivative (sum \(k^{-p}\) finite). Write r=e^{-u}. Summing geometric cosine series yields
\[
L_p(a)=\frac1{\Gamma(p+1)}\int_0^\infty
u^p\frac{r\cos(\pi a)-r^2}{1-2r\cos(\pi a)+r^2}\,du.
\]
The rational function has derivative with respect to \(c=\cos(\pi a)\) equal to \(r(1-r^2)/(1-2rc+r^2)^2>0\) for u>0. Since \(dc/da=-\pi\sin(\pi a)<0\) for 0<a<1, its integrated derivative is strictly negative (differentiation under integral follows also from the summable absolute derivative series as stated). At endpoints,
\[
L_p''(0)=-\pi^2\sum_{k\ge1} k^{1-p}<0,\qquad
L_p''(1)=-\pi^2\sum_{k\ge1}(-1)^k k^{1-p}>0
\]
by absolute convergence and alternating-series positivity of its negative. Both L and P have first derivatives zero at endpoints by evenness plus period2 (or direct Fourier series).

Assume p not even, so \(\mathcal A_p\ne0\). Choose fixed δ∈(0,1/2) sufficiently small for L'' negative on [0,δ] and positive on [1−δ,1]. On compact interior [δ,1−δ] strictly negative continuous L' is bounded away from zero. The C² error in (4), after dividing by \(\mathcal A_p s\), tends zero. Thus for small s, the normalized function \([P_{p,s}-\Gamma(...)]/(\mathcal A_p s)\) retains the same sign of first derivative on the middle and second derivatives in those endpoint neighborhoods. Its first derivatives vanish exactly at endpoints, so integration gives strictly negative first derivative on both endpoint interiors as well. It is strictly decreasing throughout (0,1). Multiplying by \(\mathcal A_p s\) proves the stated small-s maximizing shift for both signs. No conclusion from the vanishing coefficient when p even.

## 4. Large-s interior maxima and exact displacement

Fix any real p>2. On a∈[0,1], write
\[
P_{p,s}(a)=f_s(a)+R_s(a),\qquad
R_s(a)=\sum_{k\ge1}[f_s(2k-a)+f_s(2k+a)].
\]
All derivatives of R_s up to order four converge uniformly on |a|≤1/2 for each s≥1 because the arguments bounded away from zero and exponential tails. For x>0,
\[
f_s''(x)= e^{-sx^p}[s^2p^2 x^{2p-2}-sp(p-1)x^{p-2}].
\]
For all large s this is positive on x≥2. At a=0, f_s''(0)=0 for p>2, so \(P_{p,s}''(0)=B_s=R_s''(0)=2\sum_{k\ge1}f_s''(2k)>0\): the centered shift is a strict local minimum. The k=1 term dominates exponentially, giving
\[
B_s\sim 2s^2p^2\,2^{2p-2}e^{-s2^p}.
\tag{5}
\]
For example bound k≥2 by \(C_p s^2\sum_{k\ge2}(2k)^{2p-2}e^{-s(2k)^p}=O_p(s^2e^{-s4^p})\) for s≥1, by extracting the first exponential factor and summing at s−1 or bounding the remaining factor at unit s.

**Localization of all global maximizers.** Uniformly for a∈[1/2,1], every point |2k+a| is away from zero and the nearest two terms at distance≥1/2, others have greater fixed lower bounds; hence P→0 uniformly there. But P(0)≥1. So each global maximizer on [0,1] eventually lies in [0,1/2). Moreover for a∈[0,1/2], \(R_s(a)\le C_p e^{-s(3/2)^p}\), as 2k−a≥2k−1/2 and the rest increasing, and sum at s≥1 bounded by constant after extracting the first exponential. Thus at a maximizing shift, P≥1 implies
\[
1-e^{-s a^p}\le C_p e^{-s(3/2)^p}.
\]
For large s the RHS→0, and \(-\log(1-y)\le2y\) for 0≤y≤1/2 gives
\[
0<a\le A_s:=\left(2 C_p s^{-1}e^{-s(3/2)^p}\right)^{1/p},
\tag{6}
\]
where strict positivity follows from the strict local minimum at 0. In particular s A_s→0. Thus every global maximizer is an interior critical point in (0,A_s].

**Uniform derivative estimates.** For |a|≤A_s, we claim
\[
\sup_{|a|\le A_s}|R_s^{(4)}(a)|=O_p(s^2B_s). \tag{7}
\]
Indeed on x≥3/2 and s≥1 each fourth derivative term bounded by \(C_p s^4 x^{4p-4}e^{-s x^p}\), by differentiating the exponential four times (powers \(jp-4\) for j=1..4, all ≤4p−4 and lower x bounded away from zero). For k=1 the exponential at 2±a is asymptotic to \(e^{-s2^p}\) uniformly because sA_s→0 and derivative of x^p bounded near2. For k≥2 we have 2k±a≥2k−1/2≥(7/8)2k. Therefore their total derivative sum is \(O_p(s^4e^{-s(7/2)^p})\), bounding remaining polynomial-exponential sum at unit s after extracting first exponent. Since (7/2)^p>2^p this is negligible relative to \(s^4e^{-s2^p}\). Combine with (5) to obtain (7).

R_s is even, so Taylor with (7) gives uniformly on |a|≤A_s
\[
R_s'(a)=B_s a+O_p(s^2B_s|a|^3),\qquad
R_s''(a)=B_s+O_p(s^2B_s a^2).
\tag{8}
\]
At a positive critical point a in (0,A_s], central derivative \(f_s'(a)=-sp a^{p-1}e^{-sa^p}\) and (8) give
\[
sp a^{p-2}e^{-sa^p}=B_s[1+O_p(s^2a^2)].
\]
All errors o(1) uniform in this region by (6). Hence every such critical point satisfies \(a^{p-2}=(B_s/(sp))(1+o(1))\), uniformly. Substitution of (5) gives (1) including the factor \(p\,2^{2p-1}\).

**Uniqueness.** Define Q_s(a)=P_{p,s}'(a)/a on (0,A_s]. It is continuously differentiable there. At any zero (i.e. positive critical point), the derivative of its central term \(-sp a^{p-2}e^{-sa^p}\) is
\[
-sp(p-2)a^{p-3}e^{-sa^p}
+s^2 p^2 a^{2p-3}e^{-sa^p}
=-(p-2)(B_s/a)(1+o(1)),
\]
using the critical equation and s a^p=o(1). Meanwhile derivative of tail quotient is
\((aR_s''(a)-R_s'(a))/a^2=O_p(s^2B_s a)=o(B_s/a)\) by (6),(8). Thus at **every** zero in the region, uniformly for large s, \(Q_s'(a)<0\). There is at least one zero because all global maxima interior in this region. There cannot be two zeros: a differentiable continuous function with strictly negative slope at each zero crosses from positive to negative locally there; between two such downward crossings it would have to cross from negative back to positive, at a zero with derivative nonnegative. To formalize the last point, between a negative-value point after the first and a positive-value point before the second, take the first time the continuous function reaches zero; left difference quotients force nonnegative derivative. This contradicts the uniform strict negative result. Hence a unique critical point in the localized region and a unique maximum on [0,1]. Evenness and period2 give exactly two symmetric maxima modulo 2.

Finally for this a_s, Taylor of R_s and \(f_s(a_s)=1-sa_s^p+O(s^2 a_s^{2p})\) give
\[
P_{p,s}(a_s)-P_{p,s}(0)=\tfrac12 B_s a_s^2 -sa_s^p
+O_p(s^2B_s a_s^4+s^2a_s^{2p}).
\]
The critical equation implies \(sa_s^p=(B_s/p)a_s^2(1+o(1))\). Both displayed errors are o(B_s a_s²) by (6) and that relation. This proves (2).

## 5. Prior context and limits

Classical Gaussian shifted-lattice maximum follows from Poisson summation and nonnegative Gaussian Fourier transform; completely monotone radial Gaussian mixtures give the same for p≤2 (Schoenberg/Bernstein theory). The above self-contained proof is credited as standard, not novelty. Dytso et al., *Analytical properties of generalized Gaussian distributions*, J Stat Distrib Appl 5 (2018), article6 DOI10.1186/s40488-018-0088-5, studies Fourier signs and characteristic-function zeros; their Proposition12 exact tail concerns p∈(0,2) via stable mixtures. Our p>2 ray estimate is separately shown, not inferred from that proposition. Classical contour methods and periodic Fourier arguments are credited. Focused current conventional queries on periodized generalized-Gaussian maxima, shifted non-completely-monotone/super-Gaussian theta lattice maximization, and phase/asymptotic shift located standard Gaussian lattice-sum and unrelated higher-dimensional lattice-shape results but no matching high-s interior-displacement plus low-s sign-phase theorem. No comprehensive priority conclusion; source-specific usefulness is the exact hard-RDF scalar cost (previous companion). Even-integer p≥4 small-s oscillatory Fourier saddle analysis and intermediate unique/phase-transition classification are not claimed. No arbitrary-dimensional non-Gaussian lattice optimality.
