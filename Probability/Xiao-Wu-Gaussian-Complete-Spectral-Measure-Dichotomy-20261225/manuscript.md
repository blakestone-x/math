# Complete first-order sample autocovariance norm classification for arbitrary stationary Gaussian spectral measures

Reviewed mathematical manuscript v3, 25 December 2026. Version 2 added Section 7 and full spectral classification, preserving the earlier bounded/unbounded-density proof. Two independent internal cold mathematical audits of the exact v2 source passed; this v3 changes only review status and bibliography. Historical priority remains provisional; no human peer review or formal verification is claimed. This extends the separate audited continuous-spectrum Gaussian theorem correcting Xiao–Wu's 2012 leading-coefficient conjecture. The major new steps are direct covariance domination for the upper bound, a deterministic positive-fraction *grid* at arbitrary measurable near-maximum spectral density, and a simultaneous covariance domination/Anderson comparison yielding stretched-exponentially small lower-tail failure. The latter gives full-sequence almost-sure divergence when the absolutely continuous spectral density is essentially unbounded. A further independent tapered-frequency argument using monotone Toeplitz submatrices proves the same divergence for every nonzero singular spectral component. This completes the first-order classification for arbitrary finite spectral measures, including the sample-centered statistic, for which the zero-frequency atom is removed exactly. No Gumbel or non-Gaussian classification is claimed.

## 1. Statements

Let \(X_t\), \(t\in\mathbb Z\), be a real mean-zero stationary Gaussian process, with finite symmetric spectral measure on the circle (identify −π and π) in the normalization
\[
 \mathbb E(X_0X_k)=\int_{-\pi}^{\pi}e^{ik\theta}\,d\nu(\theta),\qquad
 d\nu(\theta)=w(\theta)\frac{d\theta}{2\pi}+d\nu_s(\theta).
\]
Here \(w\ge 0\) is measurable integrable, even a.e., and \(\nu_s\) is the singular part. In Xiao–Wu's convention \(w=2\pi f\), where f is the spectral density. The uncentered statements assume the mean is zero; the centered statements remain valid for an arbitrary constant mean by subtracting it first. For a sample \(x=(X_1,\ldots,X_n)\), or its sample-centered version \(x^c=(X_t-\bar X_n)_{t=1}^n\), define
\[
 A_{m,n}(x)=\left(\frac1n\sum_{t=1}^{n-|i-j|} x_t x_{t+|i-j|}\right)_{0\le i,j<m},
\]
with an empty sum zero. The definition of x in the displayed formula is one-based; m may exceed n. Write \(L_{m,n}(x)=\lambda_{\max}(A_{m,n}(x))\). Define
\[
 C(\alpha)=\sup_{\|g\|_2,\|h\|_2\le1,\ \mathrm{supp}(g)\subset[0,1],\ \mathrm{supp}(h)\subset[0,\alpha]}\|g*h\|_2^2,\qquad \alpha>0.
\]
The same constant is used in the continuous-spectrum theorem. It is positive, nondecreasing and continuous (Lipschitz constant one), at most min(1,α), \(C(\alpha)=\alpha C(1/\alpha)\), and \(2/3\le C(1)<1\). For α=1 it is the fourth power of the classical sinc-projection norm from L² to L⁴. These deterministic facts and variational sine-kernel antecedents are not new claims.

**Theorem 1 (bounded measurable density).** Suppose \(\nu_s=0\) and \(M=\mathrm{ess\,sup}_{\theta}w(\theta)<\infty\). If M>0, on a common probability-one event, for every α>0 and *every* positive integer sequence \(m=m_n\) with \(m_n/n\to\alpha\), both
\[
 \frac{L_{m_n,n}(x)}{M\log n}\longrightarrow C(\alpha),
 \qquad
 \frac{L_{m_n,n}(x^c)}{M\log n}\longrightarrow C(\alpha).\tag{1}
\]
For each deterministic sequence the convergence holds in every finite positive absolute-error moment. The identically zero process M=0 is trivial without normalization. The common event permits pathwise sequences.

**Theorem 2 (complete spectral classification).** For any finite symmetric spectral measure \(\nu\), put
\[
 \mathfrak M(\nu)=
 \begin{cases}
 \mathrm{ess\,sup}\,w,&\nu_s=0,\ w\in L^\infty,\\
 +\infty,&\nu_s\ne0\ \text{or}\ w\notin L^\infty .
 \end{cases}
\]
Let \(\nu^c=\nu-\nu(\{0\})\delta_0\). On a common probability-one event, for all aspect sequences as in Theorem 1, in the extended nonnegative real line,
\[
 \frac{L_{m_n,n}(x)}{\log n}\longrightarrow C(\alpha)\mathfrak M(\nu),
 \qquad
 \frac{L_{m_n,n}(x^c)}{\log n}\longrightarrow C(\alpha)\mathfrak M(\nu^c).\tag{2}
\]
Thus raw logarithmic growth with a finite coefficient occurs precisely for a purely absolutely continuous bounded density, and centered logarithmic growth with a finite coefficient precisely when the remaining spectral measure after deleting its atom at frequency zero has that property. A pure zero-frequency atom gives zero centered matrices. For deterministic aspect sequences, finite-coefficient convergence holds in every positive absolute-error moment, and when a coefficient is infinite the positive normalized moments tend to infinity. These statements are for real Gaussian processes, with raw observations mean zero; centered observations allow any constant mean.

More precisely, in Theorem 1, for each deterministic aspect sequence and each fixed \(\delta\in(0,C(\alpha))\), there exist c,η>0 such that for both statistics and sufficiently large n,
\[
 \Pr\{L_{m,n}\le M(C(\alpha)-\delta)\log n\}\le \exp(-c n^\eta).\tag{3}
\]
The large n and constants depend on the spectral law, tolerance and aspect ratio; there is no uniform rate of the Lebesgue differentiation step over all measurable densities. This is stronger than merely polynomial lower-tail control. The upper tail will have polynomial control in a fixed tolerance, sufficient for almost-sure interpolation.

## 2. Fourier representation and deterministic local constant

We give details of the argument, including the parts reused from the continuous-spectrum result. Put N=n+m, \(c_n=n/N\to c=(1+\alpha)^{-1}\), \(d_n=m/N\to d=1-c\). For \(j=0,\ldots,N-1\), let \(\theta_j=2\pi j/N\) modulo the circle, and
\[
 Z_j(x)=n^{-1/2}\sum_{r=0}^{n-1}x_{r+1}e^{ir\theta_j}.
\]
Let \(U_s\) be the first s columns of the unitary Fourier matrix with entries \(N^{-1/2}e^{ijr2\pi/N}\), and \(P_s=U_sU_s^*\). With \(D=\operatorname{diag}(|Z|^2)\),
\[
 A_{m,n}=U_m^*DU_m,\quad L_{m,n}=\|D^{1/2}P_mD^{1/2}\|= n^{-1}\|T(x,m)\|^2,\tag{4}
\]
where \(T(x,m)v=x*v\) is the full *linear* convolution, length \(n+m-1\). Expanding the discrete Fourier sum proves (4) because all signed lag differences in question have absolute value <N, so no cyclic aliasing. The norm of a real matrix agrees over real and complex scalars.

For circular integer distances \(r\ge1\), the geometric sum bounds \(|(P_s)_{ij}|\le(2r)^{-1}\); also \(P_s\) is an orthogonal projection. For fixed integer offsets, its entries converge to those of the infinite Fourier projection \(P_a^\infty\) on \(\ell^2(\mathbb Z)\) with frequency interval [0,a], if s/N→a. This has kernel \(\int_0^a e^{2\pi i(i-j)t}dt\). For fixed k, restrictions of \(P_n,P_m\) to any distinct sets of at most k indices have uniformly positive least eigenvalues, for all large n. Otherwise, use a subsequence with fixed cardinality on which every pair of circular distances stays bounded with fixed signed offset in a local lift, or diverges. Bounded-distance pairs group into equivalence classes; each class has an anchor and consistent finite offsets. The limiting restriction is block diagonal, with blocks equal to finite restrictions of \(P_c^\infty\) or \(P_d^\infty\). They are positive definite because a nonzero finite trigonometric polynomial cannot vanish on a positive-length interval. This contradicts vanishing least eigenvalue.

For finite positive semidefinite matrices A,B indexed by the same S let
\[
 \mathcal M(A,B)=\max_{\|u\|,\|v\|\le1}\sum_{i\in S}|(A^{1/2}u)_i|^2|(B^{1/2}v)_i|^2.
\]
It is continuous in A,B for fixed dimension. The image of the Hilbert unit ball under restriction \(R_S P_a^\infty\) equals the finite unit ball image under \(((P_a^\infty)_{SS})^{1/2}\), because the map times its adjoint equals that principal projection restriction (polar decomposition). Hence
\[
 \limsup_n\max_{1\le |S|\le k}
 \mathcal M((P_n)_{SS},(P_m)_{SS})\le
 \mathcal C(c,d):=\sup_{\|u\|,\|v\|\le1}\sum_{j\in\mathbb Z}|(P_c^\infty u)_j|^2|(P_d^\infty v)_j|^2.\tag{5}
\]
Indeed the same block-diagonal subsequence analysis applies to both restrictions with common grouping. Each finite block has product supremum at most the infinite one. In multiple blocks the total is at most \(\mathcal C(c,d)\sum_i a_i b_i\le\mathcal C(c,d)\), where a_i,b_i are the squared block norms of the two unit inputs. Conversely the infinite supremum can be approximated arbitrarily closely on a fixed finite set of offsets, by nonnegative truncation and the finite unit-ball image property.

Fourier transform on the unit torus turns the product of projected sequences into convolution of functions supported in [0,c] and [0,d]. Since c+d=1 this is ordinary line convolution modulo endpoints of measure zero. Changing variables t=cs with factors c^{-1/2} on both input functions shows
\[
 \mathcal C(c,d)=c C(\alpha).\tag{6}
\]
Thus the local input/output projection constant is normalized exactly. For completeness Young gives C≤min(1,α), and splitting h into interval α and its extension gives \(\sqrt{C(\alpha)}\|h_1\|+\sqrt{\beta-\alpha}\|h_2\|\le\sqrt{C(\alpha)+\beta-\alpha}\), proving Lipschitz continuity. For C(1)<1, approaching value 1 forces both L1 norms→1 by Young; the absolute input functions then converge in L2 to the indicator of [0,1], whose convolution has squared norm2/3, contradiction. Plancherel and Cauchy–Schwarz yield the asserted sinc norm.

## 3. Covariance-domination upper bound

Normalize M=1 until Section 6; equivalently divide the original process by \(\sqrt M\). Here assume no singular part and \(0\le w\le1\) a.e. For every finite real sample coefficient vector b,
\[
 \operatorname{Var}(\textstyle\sum b_tX_t)
 =\int w(\theta)|\sum b_te^{it\theta}|^2\frac{d\theta}{2\pi}\le\sum b_t^2.\tag{7}
\]
Thus the real covariance of x is dominated by the white-noise covariance I, and its image under any real-linear map is likewise dominated. This also holds for sample-centered x^c, since the centering projection J has \(J\operatorname{Cov}(x)J\preceq J\preceq I\).

Write \(Z^\circ\) for standard real white-noise Fourier samples. Their complex covariance and pseudo-covariance are
\[
 \mathbb E Z_j^\circ\overline{Z_k^\circ}=c_n^{-1}(P_n)_{jk},\qquad
 \mathbb E Z_j^\circ Z_k^\circ=\frac1n\sum_{r<n}e^{ir(\theta_j+\theta_k)}.
\]
In real coordinates, every restricted process Fourier vector, centered or not, has covariance bounded above by the corresponding white-noise real covariance. The entire white-noise real covariance norm is at most c_n^{-1}; the norm at a single site is at most its total second moment 1.

We record the upper localization argument explicitly. For fixed ε>0, let \(H=\{j:|Z_j|^2>\varepsilon\log n\}\) and link two H sites iff their circular integer distance is ≤\(L=(\log n)^3\). With polynomially small failure probability, every cluster has <k sites for a fixed k depending on ε and the aspect ratio. Indeed there are at most \(N(2k\lceil L\rceil)^{k-1}\) connected k-site sets; the real covariance on each is bounded by constant K, so its sum of squared moduli is dominated by K χ²_{2k}, and being all high has probability \(O((\log n)^{k-1}n^{-k\varepsilon/(2K)})\). Take kε/(2K)>3. Similarly max modulus squared ≤B log n except with polynomially small failure. Exclude sites within distance \(2n^\tau\) of 0 or N/2, with fixed \(0<\tau<\varepsilon/8,\tau<1/4\). Their high probability total is \(O(n^{\tau-\varepsilon/2})\) by single-site χ²_2 bound. On success all clusters unwrap into intervals of length ≤2kL, away from the excluded neighborhoods.

Discard low diagonal multipliers (operator norm error≤ε log n by (4)). On high sites discard intercluster projection entries in \(D_H^{1/2}P_mD_H^{1/2}\). Each row's absolute error is \(O(Bk\log n\log N/L)=o(\log n)\): in each side's distance bins of length ≤L there are <k nodes from at most one cluster, and distinct clusters lie distance>L. Sum kernel bound harmonically. The remaining positive blocks are principal restrictions on clusters.

For every predetermined set S of at most k sites in a common interval of length 2kL outside the excluded neighborhoods, let \(A_S=(P_n)_{SS}\), \(B_S=(P_m)_{SS}\), and \(C_S=c_n^{-1} A_S\). Every pair of offsets in S has circular distance of j+k from zero at least n^τ, because its diameter is polylogarithmic and it stays at distance >2n^τ from 0 and N/2. Its white-noise pseudo-covariance norm is \(O(n^{-\tau})\) by the geometric-sum bound, and the uniformly bounded inverse of C_S persists by Section 2. Thus white-noise \(C_S^{-1/2} Z_S^\circ\) has real covariance \((1/2)I+O(n^{-\tau})\): complex covariance I and vanishing pseudo-covariance. By (7), the real covariance of actual \(C_S^{-1/2}Z_S\) is dominated by this matrix. Consequently
\[
 Q_S=Z_S^*C_S^{-1}Z_S\preceq_{\rm st}\frac{1+O(n^{-\tau})}{2}\chi^2_{2|S|}.
\]
The Gaussian domination follows by diagonalizing the real covariance. There are at most \(O(N(4kL+1)^k)\) candidate sets. Hence for fixed η>0, simultaneously all their \(Q_S\le(1+\eta)\log n\) except with polynomially small failure, by union with chi-square tail exponent \(1+\eta-o(1)\). No conditioning on random clusters occurs.

On this event, the largest normalized block eigenvalue is at most
\[
 \frac{1+\eta}{c_n}\mathcal M(A_S,B_S),
\]
since \(Z_S/\sqrt{\log n}=\sqrt{(1+\eta)/c_n}\, A_S^{1/2}u\) for some \(\|u\|\le1\); the block norm equals \(\sup_{\|v\|\le1}\sum |Z_j|^2|(B_S^{1/2}v)_j|^2\). Apply (5)–(6) to conclude that for each fixed δ>0,
\[
 \Pr\{L_{m,n}/\log n>C(\alpha)+\delta\}\le K_\delta n^{-\kappa_\delta}\tag{8}
\]
for some κδ>0, after choosing ε,η sufficiently small. Both x and x^c satisfy this. The essential difference from the continuous-spectrum proof is that no approximation of w is needed for the upper estimate.

## 4. A positive fraction of good grid centers for measurable densities

Continue M=1 and purely absolutely continuous. Fix a finite set S of integer offsets. For any fixed small γ>0, there are a closed nonempty arc I strictly away from 0 and π, contained in one signed half-circle and of length <π/4, and a positive fraction of grid centers t with \(\theta_t\in I\), such that every site \(j=t+s, s\in S\), satisfies
\[
 \mathbb E |Z_j(x)|^2\ge 1-\gamma\tag{9}
\]
for all sufficiently large n. This assertion concerns the actual discrete grid, not almost-everywhere continuous evaluation.

To prove it let \(E=\{\theta:w(\theta)>1-\gamma/2\}\), positive measure by essential supremum one. Choose an interior closed arc I_0 of a slightly larger arc I as above, with \(E\cap I_0\) of positive measure; a countable arc cover of the non-exceptional circle ensures this. Almost all points in \(E\cap I_0\) are Lebesgue points of w. Let \(D_n(u)=\sum_{r=0}^{n-1}e^{iru}\). For the normalized process,
\[
 \mathbb E|Z_j|^2=\int w(u)\frac{|D_n(u-\theta_j)|^2}{n}\frac{du}{2\pi}.\tag{10}
\]
One may first derive u+θ_j rather than u−θ_j from the spectral convention; real even w changes it to (10).

For each Lebesgue point θ and its deterministic nearest grid center t=t(n,θ) (ties harmless), all shifted sites j=t+s have circular angular distance from θ at most \(K_S/n\), since N/n is bounded above and below. The geometric sum gives, for angular distance dist on the circle,
\[
 \frac{|D_n(u-\theta_j)|^2}{n}\le
 \frac{C_S n}{(1+n\operatorname{dist}(u,\theta))^2}.\tag{11}
\]
This follows from \(|D_n(v)|\le Cn/(1+n\operatorname{dist}(v,0))\) and the triangle inequality with the center shift. The kernels on the right concentrate at θ; their integrals against \(|w(u)-w(\theta)|\) tend to zero at each Lebesgue point. Explicitly choose a small fixed r0 so that the integral average of this absolute difference in every ball of radius ≤r0 is at most ε. The central ball of radius 1/n contributes O(ε); the successive dyadic shells of radius ~2^l/n≤r0 contribute O\(ε 2^{-l}\); the outside r0/2 contributes o(1) by boundedness. Send ε→0. By Parseval the ordinary Fejér kernel on the left has integral one. Therefore (10) tends to w(θ) uniformly over our finite shifts of its nearest grid point, as n→∞. In particular (9) eventually holds for every such θ with w(θ)>1−γ/2.

The property that the nearest center is good is measurable and constant on its grid cell, length 2π/N, apart from tie endpoints. By dominated convergence the measure of good points in \(E\cap I_0\) tends to its full positive measure. Every good θ in this inner arc has θ_t in I for all large n. Hence at least (a N) distinct good centers exist for all large n, for some a>0. This proves (9) without any rate assumption on w or the exceptional sets. A greedy thinning retains Θ\(n^{1−ξ}\) centers with ordered integer separations at least \(\lceil n^\xi\rceil\) for any fixed 0<ξ<1: each chosen center discards at most \(2\lceil n^\xi\rceil+1\) candidate grid points, and the resulting count is also bounded above by the length of the arc divided by that separation.

## 5. Simultaneous almost-independent lower profiles

We strengthen the continuous-spectrum proof here, using a single multidimensional Gaussian comparison rather than a second-moment estimate.

Fix δ∈(0,C(α)). Let \(A=(P_c^\infty)_{SS}\) and \(B=(P_d^\infty)_{SS}\) on suitably chosen fixed finite S. By (5)'s finite approximation observation and (6), choose \(u=A^{1/2}a\), \(v=B^{1/2}b\), with \(\|a\|,\|b\|\le1\), such that
\[
 c^{-1}\sum_{s\in S}|u_s|^2|v_s|^2>C(\alpha)-\delta/4.
\]
Choose small β>0 and \(z_0=\sqrt{(1-\beta)/c}\,u\). With \(C_*=c^{-1}A\), its proper-complex covariance energy \(z_0^*C_*^{-1}z_0\le1-\beta\). For sufficiently small β the limiting block norm at this profile is >C(α)−δ/2. Thus there exists a fixed open ball \(\mathcal B\) about z0 such that all normalized profiles z in it yield local normalized block eigenvalue >C(α)−δ for large n. This follows from matrix continuity and \( (P_m)_{t+S,t+S}\to B\) uniformly over centers (translation-invariant kernel).

Let Γ_* denote the real covariance of a proper complex Gaussian on S with covariance C_*. It is positive definite. For arbitrary actual local uncentered Z from good (9)-centers, denote the real covariance Γ_t and the corresponding real white-noise covariance Γ°_t. By (7),
\[
 0\preceq \Gamma_t^\circ-\Gamma_t,\qquad
 \operatorname{tr}(\Gamma_t^\circ-\Gamma_t)\le |S|\gamma.
\]
Trace equals total squared-modulus deficit. Thus the entire local real covariance differs by norm ≤|S|γ from the actual white-noise covariance, which in the fixed signed arc tends uniformly to Γ_* by the pseudo-covariance estimate of Section 3. Choose γ>0 small enough and n large so all Γ_t lie in a fixed arbitrarily small neighborhood of Γ_* and have λ_min at least some b0>0. Now shrink the fixed ball \(\mathcal B\) if needed. Since the Gaussian real inverse-covariance density exponent is \(\frac12 z_{\mathbb R}^\top\Gamma_t^{-1}z_{\mathbb R}\log n\), on \(Z/\sqrt{\log n}\in\mathcal B\) it is ≤(1−β/2)log n for every covariance sufficiently close to Γ_*. This uses the proper-complex normalization identity \(\frac12 z_{\mathbb R}^\top\Gamma_*^{-1}z_{\mathbb R}=z^*C_*^{-1}z\). In particular we reserve a strict neighborhood margin for a further covariance perturbation \(o(1)\).

We next bound the off-block covariance of **all** thinned centers at once. For any two frequency angles a,b with circular distance δ0, the absolute covariance between corresponding Fourier samples is at most
\[
 \frac1n\int |D_n(u-a)D_n(u-b)|\frac{du}{2\pi}
 \le C\frac{\log(n+1)}{1+n\delta_0}.\tag{12}
\]
Use \(w\le1\) and the Dirichlet modulus bound above. In the product after factoring n, either dist(u,a) or dist(u,b) is at least δ0/2. Split into these two regions and integrate the remaining factor: \(\int du/(1+n\operatorname{dist}(u,a))=O(\log(n+1)/n)\). This proves (12). The same argument for the pseudo-covariance uses b reflected to −b. Boundedness of w is the only regularity used.

Select the good centers with ξ∈(0,β/4) as in Section 4. Denote their sorted list \(t_1,\ldots,t_B\), \(B=\Theta(n^{1-\xi})\) (here B is a count rather than the matrix in the preceding paragraph). Blocks \(t_i+S\) are disjoint for large n. Differences between frequencies in blocks i,j have angular distance at least a positive constant times \(|i-j|n^{\xi-1}\) (up to bounded offsets, absorb a factor two), because the arc I is short and selected separation is at least n^ξ in grid indices. Reflected frequencies are a fixed positive angular distance away, since I lies inside one signed half strictly away from endpoints. By (12) complex cross-block covariance and pseudo-covariance entries respectively have bounds \(O(\log n/(|i-j|n^\xi))\) and \(O(\log n/n)\). Each real covariance entry is bounded by their sum; there are O(B) blocks per row. Summing them and the harmonic series over all block distances, with fixed real dimension 2|S|, gives
\[
 \big\|\Gamma-\operatorname{diag}(\Gamma_t)\big\|
 \le C\,\frac{(\log n)^2}{n^\xi}=r_n\longrightarrow0.\tag{13}
\]
The symmetric matrix operator norm is bounded by absolute row sums. Thus
\[
 \Gamma\succeq \operatorname{diag}(\Gamma_t)-r_n I
 \succeq (1-r_n/b_0)\operatorname{diag}(\Gamma_t).\tag{14}
\]
This comparison controls increasing total dimension; a pairwise local density ratio alone would not imply (14).

For each selected block write \(B_t=(P_m)_{t+S,t+S}\). The square root of its positive compressed operator norm is
\[
 \sqrt{\|D_t^{1/2} B_t D_t^{1/2}\|}
 =\|\operatorname{diag}(Z_{t+S})B_t^{1/2}\|.
\]
The equality holds because both are norms of the same squared singular-value expression, and unit-modulus phases of Z do not change the norm. This is a convex symmetric homogeneous function of the real and imaginary coordinates of Z (real-linear map into matrices followed by operator norm). Therefore the event that all selected block eigenvalues are at most \((C(\alpha)-\delta)\log n\) is a convex centrally symmetric set in the entire real block-coordinate space: a product of the respective norm balls.

Use Anderson's classical Gaussian inequality: for centered Gaussian real vectors Y,X with \(\operatorname{Cov}(X)\succeq\operatorname{Cov}(Y)>0\), every convex centrally symmetric set K satisfies \(\Pr(X\in K)\le\Pr(Y\in K)\). Indeed write X in law as Y+independent Gaussian residual, and apply Anderson's shifted symmetric-convex-set inequality for the positive-density Gaussian Y before averaging the shifts. The residual may be singular. In (14) let Y consist of **independent** blocks with covariance \((1-r_n/b_0)\Gamma_t\), positive definite for large n. By our neighborhood margin each such covariance still gives density exponent ≤(1−β/2)log n on the scaled ball. Since fixed block dimension and its eigenvalues uniformly bounded above and below, each independent block has probability at least \(k_0n^{-1+\beta/2}\) of that profile (volume of the scaled fixed ball is \(\asymp (\log n)^{|S|}\), which only helps). On this profile the local eigenvalue >threshold. The full eigenvalue is at least that of every local PSD principal block. Consequently
\[
 \Pr\{L_{m,n}\le(C(\alpha)-\delta)\log n\}
 \le (1-k_0 n^{-1+\beta/2})^B
 \le\exp(-k_1 n^{\beta/2-\xi}).\tag{15}
\]
This gives (3).

The same proof applies to the centered sample Fourier vector. Indeed on I and fixed neighboring offsets, the difference from uncentered Z is \(D_n(\theta_j)\bar X_n/\sqrt n\), with harmless sign or indexing phase. Since I stays away from zero, geometric sum gives bounded \(|D_n(\theta_j)|\), and \(\operatorname{Var}(\bar X_n)\le 1/n\) by (7). Its L² modulus norm is therefore O(1/n). Because each original site has L² norm≤1, Cauchy–Schwarz bounds all changes of complex covariance, pseudo-covariance and real entries by O(1/n) uniformly across selected blocks, and each local covariance by O(1/n) in op norm. The joint entry changes incur row sum O(B/n)=O\(n^{-\xi}\), preserving (13)–(14) (with altered constants). The same ball and density exponent slack apply. Thus (15) holds for actual centered vector as well, not merely via a separate asymptotic sample-mean argument.

## 6. Full-sequence limits, moments, and unbounded spectral measure comparison

For bounded M, rescale (8),(15) back by M. We detail almost-sure upper interpolation for the uncentered process. Whenever the real covariance of every finite segment has norm≤M (by (7) with M), the sup polynomial of a segment of length l has tails controlled on a grid: at any angle real and imaginary parts have variance≤Ml; a grid O(q²) on circle controls degree≤q within factor two because \(\|p'\|_\infty\le q\sqrt{q+1}\|p\|_\infty\) by coefficient Cauchy–Schwarz and Parseval. For a fixed start n and all lengths \(0\le l\le q-n\), union over lengths and grid yields
\[
 \Pr\{\max_{l\le q-n}\sup_\theta|\sum_{r=1}^l X_{n+r}e^{ir\theta}|
 >K\sqrt{M(q-n)\log q}\}=O(q^{-2})
\]
for sufficiently large absolute K. No independence of the stationary Gaussian observations is needed.

For each rational α>0 and rational \(0<\rho<\alpha/2\), take \(n_j=\lfloor(1+\rho)^j\rfloor\). Reference m values at sample n_j may be the deterministic lower \(p_j=\lfloor(\alpha-\rho)n_j\rfloor\) and upper \(q_j=\lceil(\alpha+\rho)n_{j+1}\rceil\). Their limiting aspect ratios are α−ρ and (α+ρ)(1+ρ). Equations (8),(15) give convergence a.s. on the geometric grid by summability. For \(n_j\le n\le n_{j+1}\), the convolution operator from the length-n prefix differs from that of the zero-padded length-n_j prefix, at any input length, by at most the tail segment polynomial supremum, by Parseval. By the above bound this is \(O(\sqrt{M(n_{j+1}-n_j)\log n_{j+1}})\) eventually a.s., uniformly in n and input length. Input lengths monotonically increase the operator norm (zero-pad test inputs). Thus for any sequence with limiting ratio α, eventually between p_j,q_j on each grid interval, the sandwich of operator norms plus/minus this error gives limits bounded by the reference square-root C constants and \(O(\sqrt\rho)\), with the normalization \(\sqrt{n\log n}/\sqrt{n_j\log n_j}\) between 1 and \(\sqrt{1+\rho}+o(1)\). Send rational ρ↓0 by continuity of C. Intersect these countably many events and squeeze α between rationals and use dimension monotonicity to obtain full simultaneous aspect sequence convergence.

Sample-centering does not change that a.s. limit. For bounded M the partial sums satisfy \(\sum_{t\le n}X_t=o(\sqrt{Mn\log n})\) a.s.: on the same geometric grids, each sum has variance≤Mn and the tail at any fixed ε times the normalization is summable on the grid; interpolation with the preceding segment bound at frequency zero gives \(O(\sqrt\rho)\), then send ρ↓0. Since \(\|T(x^c,m)-T(x,m)\|\le n|\bar X_n|\) by Young/Parseval, normalized square-root difference tends to zero uniformly in input length. This is consistent with the direct centered stretched lower bound in Section 5. For every deterministic aspect sequence, uniform all-order moment control follows from \(L_{m,n}\le n^{-1}\sup_\theta|\sum_{t\le n}x_t e^{it\theta}|^2\). For either centered or uncentered finite vector the covariance norm≤M, and the same circle-grid Gaussian tail bound at normalized level u gives \(K n^2 e^{-k u\log n}\), bounded by \(K'e^{-k'u}\) uniformly n≥2 at large u. Thus all powers uniformly integrable; almost-sure convergence yields the stated absolute-error moments.

Finally consider arbitrary finite spectral measure, possibly with singular component. For K>0 define \(w_K=\min(w,K)\) and the purely absolutely continuous real Gaussian law with density \(w_K d\theta/(2\pi)\). Its finite real covariance matrix Σ_K is dominated by that of the original sample, since the difference spectral measure is nonnegative. If \(M_K=\mathrm{ess\,sup}w_K>0\), the matrix Σ_K is positive definite (nonzero finite trigonometric polynomial integrated against a nonnegative density positive on a set of positive measure). The set of real x with \(\|T(x,m)\|\le t\) is convex centrally symmetric; so is the set with \(\|T(Jx,m)\|\le t\), J the sample-centering projection. Apply Anderson's inequality to these sets. By the stretched lower-tail estimate (3) for the truncated law, for each deterministic aspect sequence and δ∈(0,C(α)),
\[
 \Pr\{L_{m,n}\le M_K(C(\alpha)-\delta)\log n\}
 \le \exp(-c_K n^{\eta_K})
\]
for both statistics, with positive constants depending on fixed K,δ. This bound is summable over all n, unlike merely polynomial lower-tail estimates. It is a comparison of distributions; no coupling across all n or stationarity of conditional samples is needed. Borel–Cantelli, then countable rational K tending to infinity and δ down to zero, prove liminf ≥M C(α) for each rational α using \(m_n=\lfloor\alpha n\rfloor\). Input dimension monotonicity and continuity/positivity of C give (2) simultaneously for arbitrary aspect sequences. M=0 trivial lower bound; M=∞ gives +∞. Since every finite-sample moment is finite for finite-valued covariance Gaussian vectors, Fatou shows each positive normalized moment diverges in the infinite-M case. No bounded-variance interpolation is used for the unbounded-spectrum process itself.

## 7. Every nonzero singular component: a tapered spectral-bin argument

We complement Section 6 by proving full-sequence almost-sure divergence for any nonzero singular component. Direct comparison to absolutely continuous measures would fail for a purely singular measure, so a different lower mechanism is necessary. In this section no boundedness assumption is made on w. If the ac part is already essentially unbounded, Section 6 suffices. The following proof works independently of its behavior.

### 7.1 Monotone Toeplitz tests and sharply localized taper

For an integer \(q\ge1\), let \(a_r=\#\{(i,j)\in\{0,\ldots,q-1\}^2:i+j=r\}\), \(0\le r\le 2q-2\), and define
\[
 V_q(\theta)=q^{-3/2}\sum_{r=0}^{2q-2} a_r X_{r+1}e^{-ir\theta},
 \qquad F_q(u)=\frac{D_q(u)^2}{q^{3/2}},\quad D_q(u)=\sum_{r<q}e^{iru}.
 \tag{16}
\]
If \(2q-1\le n\) and \(q\le m\), the convolution operator \(T(x,m)\) contains the \(q\)-by-\(q\) submatrix with zero-based output rows \(i=q-1,\ldots,2q-2\) and input columns \(j=0,\ldots,q-1\). The entry is \(x_{i-j+1}\). Testing with unit plane-wave vectors \(e^{ii\theta}/\sqrt q\) on these outputs and \(e^{ij\theta}/\sqrt q\) on these inputs gives the bilinear value
\[
 q^{-1}\sum_{r=0}^{2q-2}a_r X_{r+1}e^{-ir\theta}=\sqrt q\,V_q(\theta).
\]
Indeed \(i-j=(i-q+1)+(q-1-j)\) is the sum of two indices in \(\{0,\ldots,q-1\}\). Hence by (4)
\[
 L_{m,n}(x)\ge\frac qn\,|V_q(\theta)|^2
 \quad\text{for every }\theta.\tag{17}
\]
Crucially this test only uses the first \(2q-1\) observations and the same submatrix remains in every larger sample n and input dimension m satisfying the two inequalities. In contrast the full convolution operator need not be monotonic in sample length, and we do not use such a claim.

By the geometric-sum formula, there are absolute constants \(k_0,K_0>0\) such that for \(q\ge2\),
\[
 |F_q(u)|\le \frac{K_0\sqrt q}{(1+q\operatorname{dist}(u,0))^2},
 \qquad
 |F_q(u)|\ge k_0\sqrt q\quad
 \text{if }\operatorname{dist}(u,0)\le\frac{1}{2q}.
 \tag{18}
\]
For the lower bound choose the local lift \(|u|\le1/(2q)\); all phases \(e^{iru}\) for \(0\le r<q\) lie within an arc of length at most 1/2 radian, so \(|D_q(u)|\ge q\cos(1/2)\). This proves (18) including zero. We use the spectral variance identity
\[
 \mathbb E|V_q(\theta)|^2=\int |F_q(u-\theta)|^2\,d\nu(u),
 \tag{19}
\]
with the one-based phase \(e^{iu}\) dropping in squared modulus. All tests are centered Gaussian, potentially nonproper complex variables because data are real.

If the singular measure has an atom at \(\theta_0\), then (19) at \(\theta_0\) is at least \(q\nu(\{\theta_0\})\). The largest eigenvalue of the two-dimensional real covariance of \(V_q\) is at least half its total second moment. For every fixed A>0 the probability \(|V_q(\theta_0)|^2\le A\log q\) is at most \(K_A\sqrt{\log q/q}\), by the one-dimensional centered normal small-ball bound in that eigenvector direction. This holds even for singular covariance (including the special frequencies 0 and π). For the raw statistic any atom can use this argument; for the sample-centered statistic we shall only use atoms away from zero. The next argument handles nonatomic singular components and in fact any positive singular mass strictly inside a signed half-circle.

### 7.2 High-mass bins: deterministic dichotomy

Suppose the singular measure gives positive mass to \((0,\pi)\). By evenness this includes any singular mass away from \(\{0,\pi\}\), choosing the positive signed half. Choose a closed arc \(I_0\subset(0,\pi)\) of length less than π/4 with positive singular mass, inside a slightly larger closed arc \(I\subset(0,\pi)\) still shorter than π/4. Singularity and inner regularity give a compact Lebesgue-null set \(F\subset I_0\) of positive singular measure p. Set \(\mu=\nu_s|_F\), so \(\mu(F)=p\). Fix a large constant K to be specified in terms of a desired lower level A; no q dependence of K will be required. Because F is compact null and inside I, cover it by a finite union of open intervals \(U\subset I\) of total angular length less than \(p/(8K)\). This choice can be made independently of q. Intervals can be merged so they are disjoint up to endpoint conventions.

Partition the circle into grid cells of length \(2\pi/N_q\) centered at \(\theta_j=2\pi j/N_q\), where \(N_q=\lceil2\pi q\rceil\). Make them half-open to assign atoms at boundaries uniquely. Each has radius at most \(1/(2q)\), and their lengths are bounded below by \(1/(2q)\) for large q. Call a bin high if its \(\mu\)-mass \(\mu_j\) is at least K/q. There are at most \(2q|U|+O_U(1)\) grid cells meeting U and hence containing \(\mu\)-mass; cells containing F have centers in I for all sufficiently large q. The total \(\mu\)-mass of low bins is at most \(2K|U|+o(1)<p/2\). Therefore high bins carry at least p/2 mass. The use of the fixed finite union prevents an unwarranted rate of neighborhood volume shrinkage of an arbitrary singular set.

Fix \(\eta_0=1/2\) for concreteness. There are two possibilities at every sufficiently large q.

* If fewer than \(q^{\eta_0}\) high bins exist, one bin has mass at least \(p/(2q^{\eta_0})\). At its center, by (18)–(19), \(\mathbb E|V_q|^2\ge c p q^{1-\eta_0}\). The real Gaussian maximal variance bound used for atoms gives
\[
 \Pr\{\max_{\theta_j\in I}|V_q(\theta_j)|^2\le A\log q\}
 \le K_A\sqrt{\log q}\,q^{-(1-\eta_0)/2}.\tag{20}
\]
No independence or density assumption on the remaining spectrum is needed.

* Otherwise at least \(q^{\eta_0}\) high bins exist. Thin these to a sorted collection of B bin centers whose integer grid indices are separated by at least an integer R≥2 (choose the smallest remaining, discard all within R indices, and iterate). For fixed R, \(B\ge c_R q^{\eta_0}\), and \(B=O(q)\). Each selected bin \(J_i\) has mass \(\mu_i\ge K/q\). Restrict \(\mu\) on it and multiply by \(K/(q\mu_i)\le1\); denote the resulting positive measure \(\mu'_i\) of mass exactly K/q, supported in that bin. Let \(\mu'=\sum_i\mu'_i\). The symmetric full measure \(\nu'=\mu'+\check\mu'\), where \(\check\mu'\) is the reflection at zero, is dominated by \(\nu\): its positive and negative arcs are disjoint, and original singular measure is even. Scaling the restriction works for atoms as well as continuous singular measures; no splitting into subsets of exact masses is assumed.

We now handle the many-bin case by simultaneous real covariance domination for all selected tapered Fourier tests.

### 7.3 Covariance lower bound for the many-bin case

For selected centers \(\theta_i\) and arbitrary coefficients \(\zeta_i\in\mathbb C\), write the real-linear form
\[
 Y=\operatorname{Re}\sum_{i=1}^B\overline{\zeta_i}\,V_q(\theta_i).
\]
The squared Euclidean norm of its real coefficient vector in block real/imag coordinates is \(\sum_i|\zeta_i|^2\). By the spectral variance formula for real coefficients and symmetry, under the dominated spectral measure \(\nu'\),
\[
 \operatorname{Var}_{\nu'}Y
 =\frac12\int\Big|\sum_i
  [\overline{\zeta_i}F_q(u-\theta_i)+\zeta_i F_q(u+\theta_i)]\Big|^2\,d\mu'(u).
 \tag{21}
\]
To verify the factor exactly, the time coefficients are \(b_{r+1}=a_r q^{-3/2}\operatorname{Re}\sum_i\bar\zeta_i e^{-ir\theta_i}\). Their Fourier polynomial equals \(e^{iu}/2\) times the bracket in (21). Absolute squaring gives 1/4, integration over equal reflected measures doubles it because b is real. This gives 1/2. The original variance is at least \(\operatorname{Var}_{\nu'}Y\) as \(\nu'\le\nu\).

In the \(L^2(\mu')\) norm of the bracket, decompose the first kernel sum into diagonal-on-bin \(G_0(u)=\overline{\zeta_i}F_q(u-\theta_i)\) for \(u\in J_i\), and all remaining positive-center contributions \(G_1(u)\). The bins are disjoint and each \(\mu'_i\) has mass K/q. By (18),
\[
 \|G_0\|_{L^2(\mu')}\ge k_0\sqrt K\,\|\zeta\|_2.
\]
For \(u\in J_i\), the distance to \(\theta_j\), \(j\ne i\), is at least a constant times \(R|i-j|/q\). Here the actual ordered grid gap is at least R at each consecutive pair, the offset within own cell is at most \(1/(2q)\), and the arc I is shorter than π/4 so circular distance equals its local difference. Consequently by (18),
\[
 \|G_1\|_{L^2(\mu'_i)}
 \le \frac{C\sqrt K}{R^2}\sum_{j\ne i}\frac{|\zeta_j|}{|i-j|^2}.
\]
Taking the square-root sum over bins and discrete convolution Young inequality with the summable kernel \(1/l^2\), \(l\ne0\), gives
\[
 \|G_1\|_{L^2(\mu')}\le \frac{C'\sqrt K}{R^2}\|\zeta\|_2.\tag{22}
\]
For the reflected-center sum \(G_2(u)=\sum_j\zeta_j F_q(u+\theta_j)\), distinct or same j, all \(u,\theta_j\in I\) are bounded away from 0 and π. Thus their sums stay a fixed positive circle distance away from zero. Bound each reflected kernel by \(C_I q^{-3/2}\) from (18). Its per-bin L² norm is at most \(C_I\sqrt K q^{-2}\sum_j|\zeta_j|\). Summing squared norms over B bins and using Cauchy–Schwarz gives
\[
 \|G_2\|_{L^2(\mu')}\le C_I\sqrt K\,Bq^{-2}\|\zeta\|_2
 \le C_I'\sqrt K q^{-1}\|\zeta\|_2.
 \tag{23}
\]
Choose R once so that \(C'/R^2\le k_0/4\), and q large so that the last constant \(C_I'/q\le k_0/4\). Triangle inequality in \(L^2(\mu')\) in (21) then yields
\[
 \operatorname{Var}_{\nu}Y\ge\operatorname{Var}_{\nu'}Y
 \ge \frac{k_0^2 K}{8}\sum_i|\zeta_i|^2.
 \tag{24}
\]
Every real coefficient vector of the real and imaginary coordinates appears as such a complex \(\zeta\). Thus their joint real covariance is at least \(s_0 K I_{2B}\) with absolute \(s_0=k_0^2/8>0\). This is a full covariance lower bound in growing dimension, not only individual marginal variances.

The event \(\max_i |V_q(\theta_i)|^2\le A\log q\) is a product of closed symmetric convex discs in the real coordinates. Anderson's inequality with independent real N(0,s0 K) coordinates and (24) bounds its probability by
\[
 (1-q^{-A/(2s_0K)})^B.
\]
Here a sum of two independently squared standard normal coordinates is exactly χ²_2. Choose the originally fixed K so large that \(A/(2s_0K)<\eta_0/2\). With \(B\ge c_R q^{\eta_0}\), the failure probability is bounded by \(\exp(-c_R q^{\eta_0/2})\). In conjunction with (20) this proves, for every fixed A>0, the polynomial estimate
\[
 \Pr\big\{\max_{\theta_j\in I}|V_q(\theta_j)|^2\le A\log q\big\}
 \le C_A q^{-\kappa},\qquad q\text{ sufficiently large},
 \tag{25}
\]
for some \(\kappa>0\) (for instance any fixed \(\kappa<1/4\) with our \(\eta_0\)). The arc I may be chosen independently of A from the positive singular mass in \(I_0\); only U,K and thresholds of sufficiently large q depend on A. This argument does not require an absolutely continuous residual, any rate of its density, nor an independent spectral-bin approximation in time.

### 7.4 From tapered tests to all sample lengths, and the zero-frequency exception

For every positive rational \(b<1/4\), use \(n_k=2^k\), \(q_k=\lfloor b n_k\rfloor\). If the singular part gives mass away from \(\{0,\pi\}\), apply (25), Borel–Cantelli, and integer A→∞. On one event for this b and all A, the maximum tapered statistic over the grid in I divided by \(\log q_k\) tends to infinity. If the singular part has a relevant atom at 0 or π, use the single-frequency bound following (19) instead, with the same conclusion at that fixed frequency. These alternatives cover every nonzero singular part for raw data, because symmetric measure supported only at 0,π has an atom at one of them. Intersect over countably many b.

For any aspect sequence \(m_n/n\to\alpha>0\), on this event choose rational \(0<b<\min(\alpha/4,1/4)\). For all large k and \(n_k\le n\le n_{k+1}\), we have \(2q_k-1\le n\), \(q_k\le m_n\), \(q_k/n\ge b/3\), and \(\log q_k/\log n\to1\) uniformly in the interval. Thus (17) with this same tapered test based solely on the prefix \(2q_k-1\) proves \(L_{m_n,n}/\log n\to+\infty\) along every full sequence, including pathwise varying dimensions. This is why the nonsummable-in-n small-ball bound in (20) is sufficient: no estimate for changes of an unbounded-covariance process is needed, since the tested submatrix is contained in each enlarged sample.

For the sample-centered statistic, suppose first there is singular mass away from zero. If any of that mass lies in the open signed halves, choose I as above; otherwise the remaining mass has an atom at π. In both cases the used frequencies stay fixed positive distance from zero. With \(x_t^c=X_t-\bar X_n\) in the same submatrix test, its normalized tapered Fourier value is
\[
 V_{q_k}(\theta)-\bar X_n F_{q_k}(-\theta).
\]
The second term has absolute value at most \(C|\bar X_n|q_k^{-3/2}\) by (18), uniformly across these frequencies. The sequence of sample means is bounded almost surely by the stationary ergodic theorem for integrable observations (ergodicity is not required: conditional expectation onto invariant sigma-algebra is finite a.s.). Thus this difference tends uniformly to zero even for all n in the geometric interval, and does not affect the diverging lower bound. One could also bound the sample means by \(O(\sqrt{\log n})\) via Gaussian marginal tails and Borel–Cantelli, without invoking the ergodic theorem. No sample-centering argument is used at zero.

If the only singular component is an atom at zero of size \(\sigma_0^2\), the Gaussian process has the same law as \(X_t=G+Y_t\), where \(G\) is one independent normal with mean zero and variance \(\sigma_0^2\), and \(Y\) is stationary Gaussian with spectral measure \(\nu^c\). This follows from adding the covariances of independent Gaussian processes, or the positive definite spectral construction, and equality of Gaussian finite-dimensional laws. Subtracting the sample mean removes G exactly, for every n and path; any deterministic constant mean is also removed. Thus the centered behavior is that of Y, already covered by Sections 1–6 when the remaining density is bounded/essentially unbounded, and zero if the remaining spectral measure vanishes. The same decomposition is valid with other remaining singular mass, although our previous away-from-zero tests already suffice.

Combining this section with the bounded and unbounded density results in Sections 1–6 proves the entire extended-limit statement (2) for all spectra, including arbitrary mixtures and both raw and centered samples. Whenever the limit is +∞, Fatou gives moment divergence for every fixed positive moment along deterministic aspect sequences.

## 8. Prior and scope

- H. Xiao and W.B. Wu, *Covariance matrix estimation for stationary time series*, Ann. Statist. 40 (2012), DOI10.1214/11-AOS967, arXiv:1105.4563v2, §2 immediately after (9), explicit conjectured ratio one a.s. for full biased autocovariance estimate; separate Gumbel conjecture remains open here. https://arxiv.org/abs/1105.4563.
- A. Sen and B. Virág, *The top eigenvalue of the random Toeplitz matrix and the sine kernel*, Ann. Probab. 41 (2013), 4050–4079, DOI10.1214/13-AOP863; A. Onatski, *Precise asymptotics for the norm of large random rectangular Toeplitz matrices*, arXiv:2509.04349v1. These give essential adjacent sine-kernel variational constants and sparse-frequency localization in ordinary Toeplitz ensembles with independent diagonal coefficients. Neither is the zero-padded full convolution Gram considered here. The deterministic constants themselves are prior. 
- The separate internally audited 25 December 2026 candidate *The sharp Gaussian sample-autocovariance spectral norm: a correction of the 2012 Xiao–Wu conjecture* proves continuous-spectrum result via local Gaussian covariance whitening and rare-profile second moment, then finite-filter uniform approximation. Sections 2–3 here restate/reuse its deterministic and localization ingredients. The current extension replaces filters/smoothness by direct covariance and measurable-grid arguments and replaces pairwise second moments with joint Loewner/Anderson comparison; a distinct tapered-submatrix argument handles singular measures. Two independent internal cold mathematical audits of the exact v2 extension passed (Recovery4 and Taranenko3, 25 December 2026). The source and both audit receipts are preserved; neither is human peer review or machine formalization. The singular-spectrum test of Section 7 is an additional mechanism, not a claimed consequence of the continuous-spectrum proof.
- T.W. Anderson, *The integral of a symmetric unimodal function over a symmetric convex set and some probability inequalities*, Proc. Amer. Math. Soc. 6 (1955), 170–176, DOI10.1090/S0002-9939-1955-0069229-1. Classical Gaussian covariance domination for convex symmetric events is prior and explicitly used, not newly claimed.
- Direct WRS catalog search of 12,447 works: supplemental exact phrases `sample autocovariance bounded measurable spectral density`, `autocovariance sine kernel unbounded spectral density`, `Xiao Wu covariance matrix spectral norm essential supremum` all zero; independent EvidencePress direct complete release snapshot also zero autocovariance/Xiao–Wu/sine-kernel/random Toeplitz. Original arXiv ID 1105.4563 direct WRS and conventional exact source checks previously clear for the predecessor scope. Supplemental full singular scope WRS queries `sample autocovariance singular spectral measure divergence Gaussian`, `Xiao Wu singular spectrum logarithmic spectral norm`, `Toeplitz Gaussian singular spectral measure autocovariance essential support` all zero. Additional indexed searches for measurable/unbounded density normalization, singular spectral measure autocovariance operator norm, exact autocovariance conjecture and sine kernel found no matching extension. Historical priority is provisional.

### Internal audit record

Review4: `Xiao-Wu-All-Spectral-Measure-Dichotomy-Recovery4-Cold-Audit-20261225.md` (10,791 bytes), and Taranenko3: `Xiao-Wu-All-Spectral-Measure-Gaussian-v2-Taranenko3-Independent-Cold-Audit-20261225.md` (10,777 bytes), independently passed exact v2 (47,008 bytes; SHA-256 `0d1aba598d8ebe416de33a799bfeb6eb869e96ec66926a6df549a3ca2f17ca64`). The mathematical text is unchanged in this reviewed version.

The first-order finite coefficient is the same as in the continuous Gaussian theorem, now under exactly bounded measurable absolutely continuous spectrum. All other spectral measures give infinite normalized limit in raw observations; centered observations obey exactly the same dichotomy after deleting the atom at zero. Unknown constant means may be eliminated by the sample-centered version, not asserted for raw uncentered nonzero-mean data. No proof of the original Gumbel conjecture or any non-Gaussian result is claimed. 
