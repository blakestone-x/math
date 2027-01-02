# Strong operator-valued KMS determinants at absolutely continuous and Rajchman variation regularity: a sharp scalar all-phase criterion

Blake Stone — January 2, 2027.

## Abstract

We strengthen the operator-valued midpoint-sampled Kac–Murdock–Szegő strong Fredholm determinant formula from smooth to absolutely continuous trace-class band coefficients, with arbitrary integrable trace-norm derivatives. The same explicit aggregated trace-walk constant remains valid. An elementary periodic-mask argument obtains the exact first-order spatial correction without differentiability at the mesh sites, and the contraction-locality proof gives uniform summability using total variation rather than a Lipschitz bound. We also give a continuous bounded-variation scalar diagonal counterexample, with two explicit distinct subsequential correction limits, demonstrating that absolute-continuity cannot simply be replaced by continuity and bounded variation. This makes progress on the regularity question of Bourget–Alvarez Loya–McMillen (2016), Problem 5, in the uniformly positive finite-band regime. A sharper sufficient hypothesis allows even singular continuous coefficient variations: their total variation measure is Rajchman. For diagonal scalar continuous bounded-variation symbols, the corresponding phase-corrected limit at every mesh phase is equivalent to the Stieltjes derivative being Rajchman. No full necessary-and-sufficient condition for all symbols, or even one fixed phase, is claimed.

## 1. Statement and definitions

Use the setup, notation and exact coefficient formula of [S], our preceding paper *A strong Fredholm determinant formula for operator-valued locally Toeplitz band matrices*. Thus \(\mathcal H\) is a separable complex Hilbert space, \(b\) is a fixed finite bandwidth, \(F_j(x)\) are trace-class operators, and
\[
 F(x,t)=\sum_{|j|\le b}F_j(x)e^{ijt},\quad
 K_n=[F_{i-j}((i+j)/(2n))]_{0\le i,j<n}.
\]
Assume \(I+F(x,t)\) and \(I+K_n\) are Hermitian uniformly bounded below by \(\delta I>0\), as in [S]. The norm bounds on the coefficients are automatic from the regularity below, and finite sections are uniformly bounded above.

We assume only trace-norm absolute continuity in the explicit Bochner-integral sense:
\[
 F_j(x)=F_j(0)+\int_0^x D_j(t)\,dt,\qquad
                 D_j\in L^1([0,1];\mathfrak S_1(\mathcal H)).
 \tag{1}
\]
In particular each coefficient is continuous in trace norm and has the indicated derivative almost everywhere. The formulation (1) avoids any need to decide the Radon–Nikodym property of a general Banach-valued absolutely continuous function. All derivative symbols below refer to these Bochner-integrable trace-class derivatives.

For a sufficiently large fixed \(C\), set \(r=1-C^{-1}\),
\(T_j=r\mathbf1_{j=0}I-C^{-1}F_j\), and \(T_n=I-(I+K_n)/C\), \(T(x,t)=I-(I+F(x,t))/C\), as in [S]. Their norms and \(|r|\) are at most a fixed \(0<\rho<1\). Note \(T'_j=-D_j/C\) in the sense of (1).

A closed path \(s=(s_0,\ldots,s_m)\), \(s_0=s_m=0\), has step indices \(h_l=s_l-s_{l+1}\), offsets \(d_l=(s_l+s_{l+1})/2\), extremal offsets \(u=\min s_l,\ v=\max s_l\), with \(|h_l|\le b\). Put
\[
 f_s(x)=\operatorname{Tr}\left(\prod_{l=0}^{m-1}T_{h_l}(x)
                                   -\mathbf1_{s=0}r^mI\right),
 \qquad
 g_s(x)=\sum_{l=0}^{m-1}d_l\operatorname{Tr}
       \left[T_{h_0}(x)\cdots T'_{h_l}(x)\cdots T_{h_{m-1}}(x)\right].
 \tag{2}
\]
In the first formula \(\mathbf1_{s=0}\) refers to the constant zero path only. All products are in their given order. The first trace is trace-class as in [S], and \(g_s\) is integrable by (1). Let
\[
 B_m=\sum_s\left[(1/2+u)f_s(0)-(1/2+v)f_s(1)
                                +\int_0^1 g_s(x)\,dx\right].
 \tag{3}
\]

**Theorem 1.** Under (1) and the uniform positivity assumptions, the exact strong limit is
\[
 \lim_{n\to\infty}
  \left(\log\det_F(I+K_n)
    -\frac{n}{2\pi}\int_0^1\int_{-\pi}^{\pi}
                          \log\det_F(I+F(x,t))\,dt\,dx\right)
        =-\sum_{m=1}^{\infty}B_m/m.
 \tag{4}
\]
The aggregated series is absolutely convergent, with
\[
          |B_m|\le C_0(1+m)^3\rho^{m-1},
 \tag{5}
\]
where the constant depends only on \(b,\delta,C\), the maximum trace norms of the coefficients, and their total variations \(\sum_j\int\|D_j\|_1\). It does not depend on the internal Hilbert-space dimension. The \(O(1/n)\) rate of [S] for trace-norm \(C^2\) coefficients is not claimed under (1).

**Theorem 2.** Even in scalar dimension and zero bandwidth, there exists a continuous bounded-variation coefficient, uniformly positive after adding \(I\), such that the strong correction in (4) does not converge. For every fixed \(p\in(0,1)\setminus\{1/2\}\) there is such an example with subsequential limits \(p-1\) and \(-1/2\).

Together these show that the previously asked \(C^1\) sufficient-regularity issue in [BAM, §4 Problem 5] has an affirmative answer in the positive finite-band case, indeed under (1), but continuity and bounded variation alone are insufficient. [BAM] also asks for necessary conditions in much greater scope. We do not claim its full necessary-and-sufficient classification.

## 2. The periodic-mask lemma

We use the following elementary averaging fact. If \(\varphi\) is a bounded measurable 1-periodic scalar function on \(\mathbb R\), then \(\varphi(nt)\) converges weak-* on \([0,1]\) to its mean \(\bar\varphi=\int_0^1\varphi\): for every \(w\in L^1([0,1])\),
\[
             \int_0^1 w(t)\varphi(nt)\,dt
                   \longrightarrow \bar\varphi\int_0^1w(t)\,dt .
 \tag{6}
\]
For the indicator of any interval, integrate over full periods of length \(1/n\) and bound the two remaining partial periods by \(2\|\varphi\|_\infty/n\). Finite step functions follow by linearity, and \(L^1\) functions by norm approximation and the uniform essential bound. This proof works equally for complex scalar tests.

For any fixed real \(d\), form the signed mask
\[
 M_d(y)=
 \begin{cases}
 \sum_{i\in\mathbb Z}\mathbf1_{[i,i+d)}(y),&d>0,\\
 -\sum_{i\in\mathbb Z}\mathbf1_{[i+d,i)}(y),&d<0,\\
 0,&d=0.
 \end{cases}
\]
It is 1-periodic, bounded by \(1+|d|\) in absolute value, and has mean \(d\) by translating the intervals and partitioning the real line into translates of \([0,1)\). Consequently (6) gives
\[
          \int_0^1 w(t) M_d(nt)\,dt\longrightarrow d\int_0^1w(t)\,dt.
 \tag{7}
\]
If only the path's permitted starting sites \(i=-u,\ldots,n-1-v\) are included in this sum instead of all integers, the difference from the full mask is supported in intervals of total length \(O_m(1/n)\) near 0 and 1, with the same uniform bound for each fixed \(m,d\). Indeed every omitted integer which could contribute an interval meeting \([0,n]\) lies within the fixed offsets of those boundaries. Such a difference integrates to zero in the limit against every \(L^1\) test, by absolute continuity of its integral. The exact sign convention for \(d<0\) corresponds to reversing integration limits.

A particularly useful consequence is the left Riemann-sum constant for any scalar absolutely continuous \(f\) with \(f'\in L^1\):
\[
 \begin{split}
 \sum_{i=0}^{n-1}f(i/n)-n\int_0^1 f(t)\,dt
       &=-\int_0^1 (1-\{nt\}) f'(t)\,dt\\
       &\longrightarrow \tfrac12(f(0)-f(1)).
 \end{split}                                                   \tag{8}
\]
For the equality integrate \(f(t)-f(i/n)=\int_{i/n}^t f'(u)du\) within each mesh cell and interchange the two integrals. The limit follows by (6), since the mean of \(1-\{y\}\) on a period is \(1/2\). Values at the grid points themselves do not matter in the Lebesgue integral. Removing any fixed number of grid sites from either endpoint has the evident additional constant by continuity of \(f\).

## 3. Exact fixed-power constant under (1)

For fixed \(m\), expand the trace of \(T_n^m-r^mI\) over the same permitted paths as in [S, Eq. (11)]. Each path has a finite product whose factors at site \(i\) are \(T_{h_l}(x_i+d_l/n)\), \(x_i=i/n\). The frozen product uses \(T_{h_l}(x_i)\); the difference in a factor is exactly
\[
       \Delta_{i,l}=T_{h_l}(x_i+d_l/n)-T_{h_l}(x_i)
                   =\int_{x_i}^{x_i+d_l/n} T'_{h_l}(t)\,dt.
 \tag{9}
\]
Trace-norm uniform continuity of the finitely many coefficients implies \(\sup_{i,l}\|\Delta_{i,l}\|_1=o(1)\) for this fixed path. Moreover
\[
 \sum_{i\ {\rm permitted}}\|\Delta_{i,l}\|_1
     \le (1+|d_l|)\int_0^1\|T'_{h_l}(t)\|_1\,dt .           \tag{10}
\]
Indeed take the norm inside the signed interval integral and use the bounded overlap of intervals with endpoints \(i/n\) and \((i+d_l)/n\). Every such interval lies within \([0,1]\) for a permitted path, since its midpoint arguments do.

For the path product difference, expand \(\prod(T+\Delta)\) algebraically in its ordered factors. The terms with at least two increments have, after taking trace norms and summing over permitted \(i\), total \(o(1)\): for each such term bound one increment by its trace norm and sum using (10), another by the uniform \(o(1)\) operator norm, and the remaining factors by fixed uniform bounds. There are only finitely many terms for this fixed \(m\). The nonzero paths and the zero-path cancellation are just as in [S]; their differences involve trace-class increments, regardless of trace of the scalar identity. Thus only terms linear in each \(\Delta_{i,l}\) matter in the fixed-power constant.

For such a linear term, insert the integral (9). Replace all the other frozen factors evaluated at \(x_i\) by their values at \(t\) inside this integral. The error summed over \(i\) is \(o(1)\): their operator norms have a common modulus of continuity tending to zero for \(|t-x_i|\le |d_l|/n\), and the integrated trace norm of the derivative, summed over the intervals, is bounded by (10). The remaining expression is exactly
\[
 \sum_{i\ {\rm permitted}}\int_{x_i}^{x_i+d_l/n} 
         \operatorname{Tr}[T_{h_0}(t)\cdots T'_{h_l}(t)
                                        \cdots T_{h_{m-1}}(t)]\,dt .
\]
Its scalar integrand is in \(L^1\) by (1); the restricted signed mask lemma (7) shows that its limit is \(d_l\) times the integral over \([0,1]\) of that integrand. Summing these limits over \(l\) gives precisely \(\int_0^1g_s\) in (2).

The frozen product trace \(f_s\) is scalar absolutely continuous: differences are bounded in trace norm by a fixed multiple of the sums of the factor variations, by ordered telescoping, and its weak derivative is the sum of single-factor derivative insertions by the Banach algebra product rule. Equivalently this rule follows by successive expansion of two factors with representation (1). Its derivative is integrable, so (8) applies. Removing the first \(-u\) and last \(v\) grid sites gives exactly the coefficients in (3). Summing over the finitely many paths of length \(m\) establishes the same fixed-power limit
\[
 R_{n,m}=\operatorname{Tr}(T_n^m-r^m I)
    -n\int_0^1\left(
       \frac1{2\pi}\int\operatorname{Tr}(T(x,t)^m-r^mI)\,dt
                 \right)dx\ \longrightarrow\ B_m .
 \tag{11}
\]
The leading term is again the zero Fourier coefficient of the frozen path expansion. No convergence of derivative samples at the mesh sites has been assumed.

## 4. Uniform summability from total variation

It remains to replace the fixed Lipschitz-coefficient comparison in [S, §4] by a bound depending on the total variation. This is important: a fixed-power argument without a uniform \(n\)-independent bound does not justify summing the trace logarithm.

As there, at each site \(i\) only the spatial interval \(J_i=[i-bm,i+bm]\cap\mathbb Z\) can affect the diagonal block of the \(m\)-th power. Compress the finite \(T_n\) padded by \(rI\) and the Laurent operator frozen at \(x_i\) to this interval. Denote the resulting two contractions by \(A_i,B_i\). Their norms are at most the same \(\rho\), and
\[
      \|A_i^m-B_i^m\|_1\le m\rho^{m-1}\|A_i-B_i\|_1        \tag{12}
\]
by telescoping. Compression to one diagonal block cannot increase trace norm. This comparison is on the whole Hilbert block space, not on finite-dimensional internal approximants.

Let \(V(t)=\sum_{|j|\le b}\|T'_j(t)\|_1\in L^1\). If \(J_i\subset[0,n-1]\), every midpoint in this compression differs from \(x_i\) by at most \(bm/n\). The trace norm of each differing block is at most the integral of \(V\) over the window \([x_i-bm/n,x_i+bm/n]\cap[0,1]\), by (1). There are at most \((2bm+1)(2b+1)=O_b(1+m)\) potentially nonzero blocks. Sum their trace norms, then sum over all interior sites. Each fixed \(t\) is in at most \(2bm+2=O_b(1+m)\) such windows. Therefore
\[
            \sum_{i\ {\rm interior}}\|A_i-B_i\|_1
                    \le C_b(1+m)^2\int_0^1 V(t)\,dt.       \tag{13}
\]
For a boundary site, the uniform bounded trace-class coefficient norms after canceling the common scalar diagonal \(rI\) give \(\|A_i-B_i\|_1\le C_b(1+m)\max_j\|F_j\|_{\infty,1}\). There are at most \(\min(n,2bm+2)\) boundary sites, so their summed error has the same \(O((1+m)^2)\) order. This also covers \(bm>n\), when there are no interior sites. For \(b=0\) the exact diagonals equal their frozen versions and there is no such error.

It follows from (12)–(13) and the corresponding boundary estimate that
\[
  \left|\operatorname{Tr}(T_n^m-r^mI)-\sum_{i=0}^{n-1}a_m(x_i)\right|
      \le C(1+m)^3\rho^{m-1},
 \tag{14}
\]
where \(a_m(x)\) is the frozen Laurent diagonal trace, i.e. the inner Fourier average in (11). Its total variation is at most \(m\rho^{m-1}\int V\): indeed differentiate \(T(x,t)^m-r^mI\) almost everywhere, obtaining \(m\) terms with one trace-class derivative, other factors of norm at most \(\rho\), and integrate. Or obtain the same estimate via telescoping increments and the absolute-continuity integral representation. Thus the mesh Riemann-sum error of \(a_m\) is bounded by its total variation, either directly by comparing mesh cells or by (8). This proves the desired \(n\)-independent bound on \(|R_{n,m}|\) with the same right-hand side as (14), and hence (5) by (11).

The identity subtraction trace-log series of [S, Eq. (7)–(10)] uses only bounded trace-class coefficients, uniform positivity and contraction, all of which hold here. For each \(n\) it converges in trace norm. In its difference of the two traces, (14) and the variation bound give an absolutely summable dominating sequence after division by \(m\). Dominated convergence and (11) prove (4).

## 5. Continuous bounded-variation counterexample

In the scalar case \(\mathcal H=\mathbb C\), bandwidth \(b=0\), fix \(p\in(0,1)\setminus\{1/2\}\). Let \(B_j\) be independent Bernoulli variables with probability \(p\) of 1, and let
\[
      X=\sum_{j=1}^{\infty} \frac{2B_j}{3^j},\qquad
      \mu=\mathcal L(X),\qquad f(x)=\mu([0,x]).
\]
Thus \(\mu\) is a biased Cantor measure on \([0,1]\). It is nonatomic: at level \(k\) each fixed ternary prefix has probability at most \(\max(p,1-p)^k\), and a point has at most two ternary representations. It follows that \(f\) is continuous and nondecreasing, hence of bounded variation. Its range lies in \([0,1]\). Put \(F_0(x)=e^{f(x)}-1\). This is also continuous bounded variation and \(I+F_0\ge1\), a strictly positive scalar diagonal symbol. The finite-section determinants are just products, so their correction is
\[
             C_n=\sum_{i=0}^{n-1} f(i/n)-n\int_0^1f(t)\,dt
                  =-\int_0^1(1-\{nx\})\,d\mu(x).           \tag{15}
\]
The equality is the Stieltjes version of the first identity in (8): within each mesh cell use \(f(t)-f(i/n)=\mu((i/n,t])\) and interchange the Lebesgue and finite positive measure integrals. Since \(\mu\) has no atoms, conventions at cell boundaries do not matter.

For \(n=3^k\), write
\[
        X=X_k+3^{-k}Y_k,\quad
        X_k=\sum_{j=1}^k2B_j/3^j,\quad
        Y_k=\sum_{\ell=1}^{\infty}2B_{k+\ell}/3^\ell.
\]
Here \(3^kX_k\) is an integer, \(Y_k\) is independent of \(X_k\) and has precisely the law \(\mu\); it belongs to \((0,1)\) almost surely. Thus \(\{3^kX\}=Y_k\) almost surely and \(\mathbb E Y_k=p\), since the weights \(2/3^j\) sum to one. Equation (15) gives \(C_{3^k}=p-1\) exactly.

For \(n=3^k-1\), we instead have
\[
       \{(3^k-1)X\}=\{\,Y_k-X\,\}.
\]
The pair \((Y_k,X_k)\) has product law \(\mu\otimes\mathcal L(X_k)\), and \(X_k\to X\) almost surely. Hence \((Y_k,X)\) converges weakly to two independent copies \((Y,X')\) of \(\mu\); the replacement error \(|X-X_k|\le3^{-k}\) is deterministic. The map \((y,x)\mapsto\{y-x\}\) is bounded and continuous except where \(y-x\) is an integer. On the product law those exceptional loci have measure zero: equality of two independent nonatomic variables has probability zero, and the endpoints have probability zero. Thus the expected fractional part converges to \(\mathbb E\{Y-X'\}\). By exchangeability, \(Y-X'\) and \(X'-Y\) have the same law, and their fractional parts sum to one whenever their difference is not an integer. Their expected fractional parts are therefore both \(1/2\). Equation (15) gives \(\lim_k C_{3^k-1}=-1/2\), different from \(p-1\). This proves Theorem 2.

The counterexample does not establish that every continuous non-absolutely-continuous symbol fails; for example special singular measures may have convergent fractional-part averages. Rather it shows that the absolute-continuity conclusion of Theorem 1 cannot be extended to the entire continuous bounded-variation class. This failure already occurs without noncommutativity, edges, varying internal dimension, or loss of positivity.

## 6. Rajchman variation: setup and statements

In the positive finite-band trace-class midpoint framework above, suppose each coefficient is trace-norm continuous and has bounded variation. Write \(\nu_j=dF_j\) for its vector-valued Stieltjes measure on \([0,1]\), with no endpoint atoms. Such a measure is constructed from increments \(F_j(v)-F_j(u)\) on half-open intervals, and extends countably additively in trace norm: the finite scalar variation measure dominates all increments, so the extension follows by approximation in variation-measure distance. Its total variation \(|\nu_j|\) is a finite nonatomic positive measure. Put \(\mu=\sum_{|j|\le b}|\nu_j|\). Call a finite measure on \([0,1]\) Rajchman if
\[
 \widehat\mu(k)=\int_0^1e^{-2\pi ikx}\,d\mu(x)\longrightarrow0
       \quad(|k|\to\infty,\quad k\in\mathbb Z).
\]
Suppose \(\mu\) is Rajchman. Then the strong correction (4) above holds, with exactly the same endpoint terms, and with its bulk integral interpreted as the sum of single-factor continuous Stieltjes insertions:
\[
 B_m=\sum_s\left[(1/2+u)f_s(0)-(1/2+v)f_s(1)
 +\sum_l d_l\int_{[0,1]}\operatorname{Tr}
     (T_{h_0}(x)\cdots dT_{h_l}(x)\cdots T_{h_{m-1}}(x))\right].
 \tag{R1}
\]
The elementary definition of this insertion integral uses Riemann sums of continuous left and right operator multipliers against vector increments, with uniform convergence of the multipliers and total variation controlling the error. In particular no Banach-valued Radon–Nikodym assumption is needed. The corresponding complex scalar measure is dominated in variation by a fixed constant times \(\mu\). The same absolutely summable bound (5) in this paper, §§1–5 holds with the coefficient total variations.

In scalar bandwidth zero we have a sharp all-phase criterion. Let \(f\) be a real continuous bounded-variation function on \([0,1]\), and put \(F_0(x)=e^{f(x)}-1\). For the shifted mesh \(x_{i,\gamma}=(i+\gamma)/n\), \(0\le i<n\), \(0\le\gamma\le1\), the following are equivalent:

(i) Its finite signed Stieltjes measure \(df\) is Rajchman.

(ii) For every fixed phase \(\gamma\in[0,1]\), the exact strong diagonal log determinant correction satisfies
\[
 \sum_{i=0}^{n-1}f(x_{i,\gamma})-n\int_0^1f(x)\,dx
 \longrightarrow(\gamma-1/2)(f(1)-f(0)).
 \tag{R2}
\]
No uniformity in \(\gamma\) need be assumed in (ii). This criterion is precisely for universal phase-corrected scalar mesh asymptotics; it is not a necessity claim at one fixed phase, nor a necessity claim for all operator-valued coefficient measures.

## 7. Weighted Rajchman averaging

Let \(\mu\) be a finite positive nonatomic Rajchman measure. For any \(w\in L^1(\mu)\), the complex measure \(w\,d\mu\) is again Rajchman. Indeed, approximate \(w\) in \(L^1(\mu)\) by continuous functions on the circle (endpoints have zero mass, so continuous circle functions are dense), then uniformly by trigonometric polynomials. Each trigonometric polynomial shifts finitely many Fourier indices, and the approximation error bounds every Fourier coefficient uniformly. This gives the usual ideal property directly in the setting needed here.

If \(\sigma\) is a finite complex measure dominated in variation by \(C\mu\), the scalar Radon–Nikodym theorem gives the same Rajchman property for \(\sigma\). Push \(\sigma\) to the circle by \(x\mapsto nx\bmod1\). Its Fourier coefficients at nonzero integer \(k\) equal \(\widehat\sigma(nk)\to0\); the zeroth equals \(\sigma([0,1])\). Uniform approximation by trigonometric polynomials implies weak convergence against continuous circle functions to \(\sigma([0,1])\) times normalized Haar measure. This also holds for any bounded periodic piecewise continuous test with finitely many discontinuities. Indeed the positive pushed variation is dominated by \(C\) times the pushforward of \(\mu\), which tends to Haar times \(\mu([0,1])\). Approximate the test by continuous functions outside a small neighborhood of its finitely many discontinuities; bound the integral error by the pushed \(\mu\)-mass of this neighborhood, whose limsup is at most its Haar length times \(\mu([0,1])\) (choose endpoints and continuous majorants). Let that length decrease to zero.

The same assertion holds for \(\sigma\) merely absolutely continuous with respect to \(\mu\) by truncating its scalar \(L^1(\mu)\) density. In particular, if \(\sigma=df\) is itself Rajchman as a signed measure, its variation \(|\sigma|\) is Rajchman: for a finite real signed measure, \(|\sigma|=\operatorname{sgn}(\sigma)\sigma\), and the same trigonometric approximation in \(L^1(|\sigma|)\) applied directly to the signed Rajchman \(\sigma\) proves its Fourier coefficients vanish. The argument also works with a conjugate polar derivative for complex \(\sigma\).

## 8. Operator-valued Stieltjes proof

Every use of the derivative integral in §§3–4 may now be replaced by a Stieltjes increment and its dominating variation measure. For each fixed path, the linear factor increment \(\Delta_{i,l}\) is the signed \(dT_{h_l}\)-measure of its interval, with
\[
 \sum_i\|\Delta_{i,l}\|_1\le C(1+|d_l|)\mu([0,1]).
\]
Their maximum norms tend to zero by trace-norm continuity. The terms of the product expansion with at least two increments are therefore \(o(1)\) by exactly the product estimate above. For a linear term, replace the other factors by their values at the integration variable; the error is bounded by a uniform continuity modulus times the summed variation bound and is again \(o(1)\). Then its sum is the integral of the signed periodic mask \(M_{d_l}(nx)\) against the scalar insertion measure from (R1). The mask is piecewise constant with finitely many discontinuities and mean \(d_l\); §7 gives the desired limit. The restriction to permitted starting sites changes only endpoint intervals of lengths \(O_m(1/n)\), whose \(\mu\)-mass tends to zero since \(\mu\) is nonatomic.

The scalar path trace \(f_s\) is continuous BV with variation dominated by a constant times \(\mu\): ordered telescoping bounds its increments, including zero-path identity subtraction, by a fixed multiple of the summed coefficient variations. Therefore the Stieltjes cell identity (15) above and the same weighted averaging with sawtooth \(1-\{nx\}\) produce
\[
 \sum_i f_s(i/n)-n\int_0^1f_s(x)\,dx\longrightarrow
                      (f_s(0)-f_s(1))/2.
\]
Endpoint site removal and the fixed-power constant follow exactly as in this paper, §§1–5. For the uniform estimate over powers, replace \(\int V\) in (13) by \(C^{-1}\mu([0,1])\), since each window increment is bounded by its variation measure and each integration point belongs to at most \(2bm+2\) windows. The frozen trace variation bound follows directly from telescoping between arbitrary partition points and summing their variation. Boundary estimates and the trace-log dominated convergence are unchanged. This proves (R1), including all summability.

## 9. Scalar exact necessity for phase-corrected limits

Set \(\sigma=df\), a finite nonatomic real signed measure, and \(f(1)-f(0)=\sigma([0,1])\). Except at mesh sites (which carry zero \(\sigma\)-mass), the number of sample points \(x_{i,\gamma}\) at or above \(x\) is \(n-\lceil nx-\gamma\rceil\). Write \(f(x)=f(0)+\sigma([0,x])\). Integrate in \(x\) for the bulk, and sum these counts for the discrete expression. Their difference gives the exact Stieltjes identity
\[
 \begin{split}
 E_n(\gamma)&=\sum_i f((i+\gamma)/n)-n\int_0^1f(x)\,dx\\
 &=\int_{[0,1]}(\gamma+\{nx-\gamma\}-1)\,d\sigma(x).
 \end{split} \tag{R3}
\]
This includes \(\gamma=0,1\): possible endpoints are null. Subtracting the proposed limit yields
\[
 H_n(\gamma)=E_n(\gamma)-(\gamma-\tfrac12)\sigma([0,1])
      =\int(\{nx-\gamma\}-\tfrac12)\,d\sigma(x).
 \tag{R4}
\]
If \(\sigma\) is Rajchman then \(|\sigma|\) is too by §7, and its piecewise continuous shifted sawtooth test gives \(H_n(\gamma)\to0\) for every fixed \(\gamma\).

Conversely assume (ii). Equation (R4) implies \(|H_n(\gamma)|\le|\sigma|([0,1])/2\) for all phases. Dominated convergence in \(\gamma\) thus gives
\[
 \int_0^1 H_n(\gamma)e^{-2\pi i\gamma}\,d\gamma\to0.
\]
But Fubini and periodicity show exactly
\[
 \int_0^1 H_n(\gamma)e^{-2\pi i\gamma}\,d\gamma
 =\frac1{2\pi i}\int e^{-2\pi inx}\,d\sigma(x)
 =\frac{\widehat\sigma(n)}{2\pi i};
\]
indeed the first Fourier integral after substituting \(s=nx-\gamma\) is \(e^{-2\pi inx}\int_0^1(s-\tfrac12)e^{2\pi is}\,ds=e^{-2\pi inx}/(2\pi i)\). Hence \(\widehat\sigma(n)\to0\); reality of \(\sigma\) gives the negative integers by conjugation. This proves the precise equivalence.


## References and scope

[S] Blake Stone, *A strong Fredholm determinant formula for operator-valued locally Toeplitz band matrices*, January 2, 2027. Exact finite-band positive trace-class midpoint theorem, closed-walk constant, uniform local comparison and quantitative \(C^2\) result. Immutable parent: https://github.com/blakestone-x/math/blob/52ad5959d2eb67935d6d6858612e15cedf180c55/Numerical-Analysis/SerraCapizzano-BourgetAlvarezLoyaMcMillen-OperatorValuedLocallyToeplitz-StrongFredholmDeterminantExactCorrection-SP58-20270102/proof.md ; the present separate proof extends its regularity scope and retains the same coefficient.

[BAM] A. Bourget, A. Alvarez Loya and T. McMillen, *Spectral asymptotics for Kac-Murdock-Szegő matrices*, arXiv:1610.00084v1, https://arxiv.org/html/1610.00084v1, actual §4 Problem 5, necessary and sufficient conditions for the second theorem, preceding discussion of finite-band \(C^{1+\epsilon}\) formulas and numerical uncertainty about \(C^1\) itself. Theorem 1 shows \(C^1\) suffices and indeed extends to all trace-norm AC coefficients in our uniformly positive finite-band subclass. Theorem 2 is an explicit counterexample to a blanket continuous BV extension even for scalar diagonal symbols. The broader necessary-and-sufficient problem for arbitrary nonnormal or singular-symbol families remains outside this scope. We make no first scalar strong determinant, first periodic-averaging lemma or first Cantor measure claim.



The Rajchman ideal property and the Fourier equidistribution criterion are classical; see R. Lyons, *Seventy years of Rajchman measures*, J. Fourier Anal. Appl., Kahane Special Issue (1995). We included elementary proofs in §§7–9. The distinction is their direct KMS operator-valued strong determinant consequence and the exact scalar shifted determinant criterion, not a claim for the first Rajchman or generic quadrature theorem.

Independent verification: the 18,498-byte absolute-continuity and continuous BV core and the separate 9,411-byte Rajchman extension received independent cold HARD reconstructions from both the prior-art and combinatorics lanes. The reviewers verified the signed periodic masks, Stieltjes increment and variation summability, biased Cantor subsequences, weighted Rajchman ideal and Haar pushforwards, phase counting, and the exact signed Fourier coefficient extracting the necessary Rajchman condition. No gap reported. Director integrated audit and final scope gate pending.

Director cold integrated HARD on the 28,592-byte mathematical and peer-receipt version: exact AC and Stieltjes masks, summable local variation, biased Cantor subsequences, vector measure without vector Radon–Nikodym step, signed Rajchman ideal and inverse Fourier phase extraction. No gap, necessity for all fixed phases only. Direct current source search returned Lyons's classical Rajchman survey (actual author PDF https://rdlyons.pages.iu.edu/pdf/seventy.pdf), already credited, and adjacent Szegő probabilistic theory, not a strong locally Toeplitz determinant Rajchman condition. Fresh direct 08:31 UTC WRS 14,045 / AIRR 5,366 broad Rajchman/Kac–Murdock/locally Toeplitz title scan had no exact matching result; one finite-matrix KMS condition geometry record was unrelated. Own full-tree gate at 46c80e69a65bbc9ae0c49d61fb45b06d394fd5c3 and subsequent exact Rajchman aliases found no duplicate. Scope remains the positive finite-band class and the scalar all-phase diagonal criterion. This is a scoped literature audit, not universal priority.
