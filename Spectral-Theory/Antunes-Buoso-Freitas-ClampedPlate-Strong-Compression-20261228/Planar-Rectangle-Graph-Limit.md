# Strong compression: exact optimal rectangle scaling and paraxial variational limit for the clamped plate

Independently internally audited mathematical theorem extending the same rectangle spectral program to a genuinely different negative-tension regime. No engineering design, experimental or physical performance claim.

## 1. Source and priority

P. R. S. Antunes, D. Buoso, P. Freitas, *On the behaviour of clamped plates under large compression*, SIAM J. Appl. Math.79(5) (2019) 1872–1891, DOI10.1137/19M1249606, current arXiv:1907.05052v1 (11 July 2019), https://arxiv.org/abs/1907.05052 and https://arxiv.org/pdf/1907.05052v1. Its exact problem (1.1) is Δ²u+αΔu=λu with u=∂νu=0, α>0 compression, and its (2.1) variational form is ∫|Δu|²−α∫|∇u|². Its Theorem3.3 ball analysis and (1.4) fixed-domain estimates already establish leading −α²/4 and order-α correction for the first eigenvalue on a fixed bounded domain via comparison with inscribed and circumscribed balls; its §4 translated-Laplacian-square observation explicitly credited. Their numerical investigation of varying domains under compression shows the ball may cease to be optimal. We do not claim novelty for leading −α²/4, the square identity, the fixed-domain order, or general shape instability. We instead determine the distinct exact optimized correction scale and limiting variational law over *all rectangles of fixed area*, and the necessary diverging aspect ratio, without numerical approximation.

This is separate from Buoso–Freitas's zero-compression square conjecture and the nonnegative-tension theorem in the parent program. Source exact ID 1907.05052 current repo search zero. Primary arXiv latest and direct PDF read. Focused exact source/topic, current author publications and indexed WRS/TrueTuring/Hexagon/Diderot/AIProofWatch/LeftToSolve queries found source and engineering approximate eigenfrequency calculations, not the exact rectangular optimized α^{2/3}/aspect α^{1/3} theorem or the specific graph-limit law. No guarantee of exhaustive prior; independent review and fresh direct registry checks needed. Uses classical Fourier analysis, Rellich dilation multiplier/virial, compactness, and rescaling; none of those methods claimed novel.

## 2. Model and results

Work with rectangles of area 1, centered, shorter side w∈(0,1], long side 1/w. Define
\[
 \lambda_\alpha(w)=\inf_{\substack{u\in H_0^2(R_w)\\\|u\|_2=1}}\left(\|\Delta u\|_2^2-\alpha\|\nabla u\|_2^2\right),
 \quad k=\sqrt{\alpha/2}.
\]
By integrating by parts,
\[
 \lambda_\alpha(w)+k^4=\inf_{\|u\|=1}\|(\Delta+k^2)u\|_2^2=:E_k(w).
\]
Zero extensions of H_0² functions lie in H²(R²); complex test functions give same infimum because real/imaginary parts split energy and norm.

Let s>0 and Q_s centered rectangle of lengths 1/s and s along X,Y. Introduce the closed graph space
\[
 \mathcal D_s=\{f\in L^2(\mathbb R^2):\operatorname{supp}f\subset\overline{Q_s},
  \ Pf=(2i\partial_X+\partial_Y^2)f\in L^2(\mathbb R^2)\text{ distributionally}\}
\]
and
\[
 \mathcal C(s)=\min_{\substack{f\in\mathcal D_s\\\|f\|_2=1}}\|Pf\|_2^2,\qquad
 \mathcal C_*=\min_{s>0}\mathcal C(s).
\]
We prove these minima exist, \(\mathcal C\) is continuous, tends to infinity at both ends, and 0<\mathcal C_*<∞. In particular for every sequence k→∞ and s_k→s∈(0,∞),
\[
 \boxed{ k^{-4/3}E_k(s_k k^{-1/3})\longrightarrow\mathcal C(s). }\tag{2.1}
\]
Hence the exact optimized law at strong compression:
\[
 \boxed{
 \inf_{0<w\le1}\lambda_\alpha(w)=-\frac{\alpha^2}{4}
 +\mathcal C_*(\alpha/2)^{2/3}+o(\alpha^{2/3}). }\tag{2.2}
\]
Every near-optimal family with E_k(w_k)/k^{4/3}→\mathcal C_* has s_k=k^{1/3}w_k staying in a fixed compact subset of (0,∞) and distance to argmin \mathcal C tending to zero. Conversely every minimizing s yields this asymptotic via w=s k^-1/3. Thus the optimal long/short aspect ratio is Θ(α^{1/3}), not bounded; in particular the square strictly fails to minimize for every sufficiently large α. We do not assert uniqueness of the limiting s or a closed elementary value of \mathcal C_*.

The limiting operator P is a first-order longitudinal / second-order transverse constant-coefficient operator on a rectangular support graph domain. This is an exact mathematical limiting variational characterization, not an assumed physical envelope approximation.

## 3. Uniform coercivity and aspect localization

For f∈H_0²(−w/2,w/2) and any real a, let A_y f=y f'+f/2. Integrating by parts gives
\[
 -\operatorname{Re}\langle f''+a f,A_y f\rangle=\|f'\|_2^2,
\]
since real part of \langle f,A_yf\rangle=0; both boundary traces vanish. Density suffices. Also
\[
 \|A_y f\|\le (w/2)\|f'\|+(1/2)\|f\|
 \le\frac w2(1+1/\pi)\|f'\|,\qquad
 \|f'\|\ge\frac{\pi}{w}\|f\|.
\]
Therefore for every real a,
\[
 \|f''+a f\|\ge \frac{2\pi^2}{(\pi+1)w^2}\|f\|\ge\frac4{w^2}\|f\|.
\]
Partial Fourier transform in the long coordinate x, with a=k²−ξ², and Plancherel yields
\[
 \|(\Delta+k²)u\|\ge 4w^{-2}\|u\|. \tag{3.1}
\]
No boundary terms in x: zero extension. For the general H_0² function apply the argument on smooth compact approximants and pass by continuity.

There is a second, length-sensitive estimate. On centered R_w take the dilation multiplier A=x∂x+y∂y+1, skew in real part. For \|u\|=1, G=\|\nabla u\| and R=\|(\Delta+k²)u\|,
\[
 G^2=-\operatorname{Re}\langle(\Delta+k²)u,Au\rangle
 \le R\left(\frac{G}{\sqrt2w}+1\right),\quad
 |G^2-k²|\le R.
\]
The first identity follows by integration by parts on compact smooth functions (equivalently commutator [Δ,x·∇]=2Δ), extending by density; maximum coordinate radius ≤1/(√2 w). If R≥k²/2, then R≥kw/2 for k≥1. Otherwise G≥k/√2, and denominator ≤3G/w, giving R≥kw/(3√2)≥kw/5. Hence uniformly k≥1,
\[
 E_k(w)\ge \max(16w^{-4},k^2w^2/25). \tag{3.2}
\]
In particular E_k(w)≥c k^{4/3} uniformly, since setting s=wk^{1/3} gives lower max(16s^-4,s²/25) times k^{4/3}. For w=1 this gives E_k(1)≥k²/25.

For matching order upper choose w=k^-1/3, long L=k^1/3, and fixed normalized smooth compact product envelope f(x/L)g(y/w) times e^{ikx}; Jacobian Lw=1. The residual after canceling k² equals 2ik L^-1 f' g+L^-2 f''g+w^-2 f g'', so norm O(k^{2/3}). Thus inf E_k≤C k^{4/3} and any family at bounded normalized cost has s in compact positive range by (3.2). This already proves strong-compression square failure and exact exponent/aspect order.

## 4. Limiting graph domain: density and compactness

Define P=2i∂X+∂Y² on distributions. The domain \mathcal D_s is closed in its graph norm since distributional differentiation is continuous into distributions from L², and support is a closed L² subspace. Smooth compact functions in the open Q_s are graph-norm dense: for 0<r<1 set
\[
 S_r f(X,Y)=r^{-3/2}f(X/r^2,Y/r).
\]
This preserves L² norm, shrinks support strictly inside Q_s, and PS_r f=r^{-2}S_r Pf. Dilations converge strongly to identity in L² as r↑1 (first smooth compact, then density), so S_r f→f in graph norm. Mollify S_r f with arbitrarily small compact smooth mollifiers staying inside Q_s; convolution commutes with P and converges strongly both for f and Pf. This graph choice automatically records boundary distributions; no unsupported replacement by a naive separate H^1_X H²_Y trace space.

For bounded s and support in bounded rectangle, graph-norm bounded sequence has uniformly bounded \|\partial_Y f\|² and Fourier first moment \(\int|\xi||\widehat f(\xi,Y)|²d\xi dY\) in X. For smooth compact test, partial Fourier gives P=-2ξ+∂Y². The same y-virial in §3 integrated in ξ yields
\[
 \|\partial_Y f\|²\le\|Pf\|\big((s/2)\|\partial_Y f\|+\tfrac12\|f\|\big).
\]
Taking partial Fourier inner product with f gives pointwise
\(2|\xi|\|\hat f(\xi)\|²\le\|\partial_Y\hat f(\xi)\|²+\|\widehat{Pf}(\xi)\|\|\hat f(\xi)\|\),
hence bounded first moment. For graph-domain elements approximate as above; weak derivatives and Fourier moments pass by lower semicontinuity. These estimates imply uniform L² translation continuity (in X by |e^{iξh}−1|²≤C|ξ h|, in Y by derivative norm), and bounded support gives tightness. Kolmogorov–Riesz compact embedding follows, with constants uniform for varying s in a compact positive range. Thus each \mathcal C(s) is attained by normalized minimizer via weak lower semicontinuity of graph term. Lower semicontinuity in s follows same way for s_n→s and near-minimizers, support limits in \overline{Q_s}; upper semicontinuity follows by graph-dense smooth compact near-optimal trial within Q_s which remains admissible for all sufficiently nearby s. This establishes continuity without positivity assumptions.

## 5. Exact paraxial limiting law

Take sequence s_k→s>0, use physical change x=k^{1/3}X, y=k^{-1/3}Y, determinant one. Supports in Q_{s_k}. For v(X,Y)=u(x,y) and N=k^{4/3}, write
\[
 k^{-2/3}(\Delta+k^2)u=L_Nv,\quad
 L_N=N^{-1}\partial_X^2+\partial_Y^2+N.
\]
Here and below all extended functions on full space. The left side represents unitary scaling, so normalized squared residual equals \|L_Nv\|².

**Upper.** For any f∈C_c^\infty(Q_s), \|f\|=1, support admissible in Q_{s_k} eventually. Test v=e^{i N X} f exactly. Then
\[
 e^{-iNX}L_Nv=(2i\partial_X+\partial_Y²)f+N^{-1}\partial_X²f\to Pf
\]
strongly in L². Infimum and graph density give limsup ≤\mathcal C(s). If physical trial required real, taking real/imaginary parts cannot increase infimum as before.

**Lower.** Assume normalized v_N with \|L_Nv_N\|≤C and support in Q_{s_k}, otherwise no lower bound issue. Partial Fourier in X gives real shift a_N(ξ)=N−ξ²/N. The y-virial exactly as in §4 yields uniform bound \|\partial_Yv_N\|, with s_k bounded. Using partial Fourier inner product,
\[
 \int |a_N(\xi)|\|\widehat v_N(\xi,\cdot)\|^2d\xi
 \le\|\partial_Yv_N\|^2+\|L_Nv_N\|\|v_N\|\le C.
\]
Since |a_N|=((|\xi|+N)/N)\,||\xi|-N|≥||\xi|-N|, this is a uniform first moment distance from the two Fourier carriers ±N. Split by the sign of ξ with orthogonal projections Π_+,Π_- (zero frequency null for L²). Define demodulated envelopes
\[
 f_N^+=e^{-iNX}\Pi_+v_N,\qquad f_N^-=e^{iNX}\Pi_-v_N.
\]
These satisfy \|f_N^+\|²+\|f_N^-\|²=1, uniformly bounded \|\partial_Y f_N^\pm\| and bounded first Fourier moments in X by the preceding distance estimate. Therefore their L² translations are uniformly continuous.

Physical support compactness despite nonlocal Fourier projections: fix smooth χ supported in (−1/2,1/2), equal1 near0, 0≤χ≤1. Replace Π_+ by χ((ξ−N)/N), and Π_- by χ((ξ+N)/N). The L² error tends to zero, because the replacement differences occur only where distance from the corresponding shell exceeds a fixed positive multiple of N, and the moment distance bound gives squared error O(1/N). After demodulation the replacement is convolution in X of e^{∓iNX}v_N with inverse Fourier transform of χ(ξ/N), a kernel N K(NX) with K Schwartz (usual Fourier normalization). For any fixed ε>0, outside the X interval of Q_{s_k} expanded by ε, use the portion of the kernel with |X|≥ε, whose L¹ norm →0, and Young's inequality. Y support unchanged by these X operations. Thus the envelopes are tight in physical space and any L² limit supported in \overline{Q_s}. Kolmogorov–Riesz and subsequence give strong L² limits f^+,f^- with norm squares summing1.

Define residuals g_N^\pm=e^{\mp iNX}\Pi_\pm L_Nv_N. Their squared norms sum \|L_Nv_N\|², hence weak subsequential L² limits. By commutation of L_N with projections, distributionally
\[
 g_N^\pm=(\pm2i\partial_X+\partial_Y²+N^{-1}\partial_X²)f_N^\pm.
\]
The N^-1 term tends to zero distributionally by bounded L² of envelopes, so weak limits are P_+ f^+ and P_- f^- with P_±=±2i∂X+∂Y². Thus f^+∈\mathcal D_s, conjugate f^- also in \mathcal D_s. Lower semicontinuity gives
\[
 \liminf_N\|L_Nv_N\|²\ge\|P_+f^+\|²+\|P_-f^-\|²
 \ge\mathcal C(s)(\|f^+\|²+\|f^-\|²)=\mathcal C(s).
\]
Apply to near-minimizing v_N and select liminf subsequence. This proves (2.1) for arbitrary converging s_k, not only fixed geometry. At equality each nonzero limiting envelope normalized is a minimizer of the corresponding graph problem; no uniqueness claimed.

## 6. Optimization

By passing (3.2) to limit at each fixed s in (2.1),
\[
 \mathcal C(s)\ge\max(16s^{-4},s^2/25),
\]
so continuous \mathcal C tends to infinity at endpoints and has a nonempty compact minimizing set with positive finite \mathcal C_*. For the upper in (2.2) choose any minimizing s, admissible w=s k^-1/3≤1 eventually. For lower take nearly minimizing rectangles w_k with cost within o(k^{4/3}) of infimum; §3 gives s_k in compact positive range, take subsequential limit and apply (2.1). This establishes the limit and all near-opt aspect assertions, including that every cluster point lies in argmin. Conversely any fixed minimizing s gives near-optimal family. Since square correction ≥k²/25 whereas optimal O(k^{4/3}), strict square failure for all large compression follows immediately.

For fixed arbitrary area m>0, scaling by √m changes compression to mα and eigenvalue by m^-2. Thus result equivalently optimized λ=−α²/4+\mathcal C_* m^{-4/3} (α/2)^{2/3}+o(α^{2/3}) at fixed m (m^-2·(mα/2)^{2/3}=m^-4/3·(α/2)^{2/3}), and aspect Θ((mα)^{1/3}). No simultaneous varying area/compression extrapolation is needed. This does not determine transitional finite compression where square stops minimizing, global nonrectangular domain optimization, or an explicit closed formula for graph minimum.