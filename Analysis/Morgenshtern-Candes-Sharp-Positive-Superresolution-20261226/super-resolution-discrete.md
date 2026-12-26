# Blind independent challenge to the super-resolution claims

26 December 2026. This is my assessment before reading the proposed solution. The lower bounds below have direct proofs in the normalization of Morgenshtern, arXiv:2005.06756v1 (Theorem 1 and §2.2.2–5). I make no claim of priority for their ingredients.

## Setup and conventions

Write \(f=f_{\rm lo}\), \(H=f_{\rm hi}\), \(R=H/f>12\), \(H\le N\), and take integer cutoffs, \(N\) even. The Fourier coefficients are sums \(\widehat\mu(k)=\sum_t\mu_t e^{-2\pi i kt}\) on \(t\in\mathbb T_N=N^{-1}\mathbb Z/\mathbb Z\). Inversion has a factor \(1/N\). The low operator \(Q\) keeps exactly \(|k|\le f\). The noise and output use unnormalized \(\ell^1\), and the high kernel is
\[
  K_H(t)=\frac{1}{N(H+1)}
          \bigg(\frac{\sin \pi(H+1)t}{\sin \pi t}\bigg)^2 .
\]
Its multiplier is the periodization
\[
  w_H(k)=\sum_{\ell\in\mathbb Z}(1-|k+\ell N|/(H+1))_+ .
\]
In particular \(w_H(0)=1\) for \(H\le N-1\), but \(w_N(0)=1+2/(N+1)\). The literal equation (8) of the source misses this allowed endpoint. Retaining aliases makes all estimates valid, or one may divide by this mass, changing absolute constants. A noninteger H requires a convention, since the displayed function would fail to be periodic and to be a trigonometric polynomial. The original proof further takes \(r\mid f\) in footnote 2 on page 17 and describes a density relaxation otherwise.

The truth class requires a partition of the support into \(r\) colors with same-color gaps at least \(d=\kappa r/f\) on the circle. I arrange strict inequalities to avoid endpoint disputes. The old Theorem 1 assumes \(\kappa=1.87,\ f\ge128r\), and additionally gaps of all sites at least \(2/H\). The latter is explicitly posed as removable or essential in §2.2.4. Both lower exponents below hold even with that gap on the truth, for the full bandwidth regime above.

## A uniform lower construction avoiding a logarithmic loss at the rectangle

Fix \(\kappa>1\). Suppose \(f\ge8(\kappa r+4)\), which includes the published range at \(\kappa=1.87\). Let \(a=2r\) or \(2r-1\), and let \(\Delta=\lceil N/H\rceil/N\), so \(1/H\le\Delta<2/H\). Choose \(J=\lceil\kappa r+1\rceil\) and \(b\) the nearest grid point to \((J+1/3)/f\). We have \(|fb-J-1/3|<1/24\), \(c=\cos(2\pi fb)<0\), \(d<b<1/4\), \(a\Delta<r/(3f)\). Define
\[
  A=\frac{-c}{1-c}\delta_0+\frac{\delta_b+\delta_{-b}}{2(1-c)},
  \qquad h=2^{1-a} A*(\delta_0-\delta_\Delta)^{*a}.
\]
The three blocks are disjoint. Both \(\mu=h_-\) and \(\nu=h_+\) are probability signals. There are exactly \(r\) odd positions per block for either a, and the three replicas of each odd position form one color of \(\mu\), with strict gaps \(>d\). The same applies to the even positions of \(\nu\) if \(a=2r-1\). In fact each sign individually has gaps at least \(2/H\), since this holds inside blocks and \(b-a\Delta\ge 2/H\). When \(a=2r\), \(\nu\) has \(r+1\) points in a block of length \(<d\), so lies outside the class.

For low frequencies
\[
  \widehat h(k)=2^{1-a}\frac{\cos(2\pi k b)-c}{1-c}
                     (1-e^{-2\pi i k\Delta})^a .
\]
The multiplier vanishes at \(\pm f\). On the real interval \([-f,f]\), each derivative of order \(j=0,1,2\) of this formula is bounded by \(C_{r,\kappa}(f/H)^a f^{-j}\). Indeed, after setting \(k=fu\), each difference factor and its derivatives through order two in u are \(O(f/H)\), and the remaining factor has bounded derivatives since \(fb=O_{\kappa,r}(1)\). Extending the integer sequence by zero therefore gives \(\sum|c_k|\lesssim fR^{-a}\), \(\sum|\Delta^2 c_k|\lesssim R^{-a}/f\), writing \(c_k=\mathbf1_{|k|\le f}\widehat h(k)\). For the second estimate use the continuous second derivative in the interior and the first derivative at the two boundary terms, thanks to vanishing at both ends. Two discrete summations by parts now give
\[
  |(Qh)_t|\lesssim R^{-a}\frac{f/N}{1+(f\|t\|_{\mathbb T})^2},
 \qquad \|Qh\|_1\lesssim R^{-a}.
\]
A lone difference often loses \(\log f\) here if the rectangle is retained.

For the high estimate, choose an integer \(k\in[H/8,H/4]\) nearest some multiple of \(1/b\). Such a multiple exists in \([H/8+1,H/4-1]\) since \(Hb>12(\kappa r+1+1/3-1/24)>27\) and \(b<1/4\). Then \(\cos(2\pi kb)\ge\cos(\pi b)\ge1/2\), \(k\Delta\in[1/8,1/2]\), and \(w_H(k)\ge3/4\). Hence
\[
   \|K_H*h\|_1\ge w_H(k)|\widehat h(k)|\ge c_r>0.
\]

### The two statistical interpretations

For \(a=2r\), take data \(s=Q\nu=Q\mu+Qh\). Every unrestricted nonnegative residual minimizer is \(\nu\). In fact \(|\mathrm{supp}\,\nu|=3(r+1)\le f\), so the nonnegative polynomial \(\prod_{t\in\mathrm{supp}\,\nu}\sin^2(\pi(\cdot-t))\) has degree at most f. Integrating it against any positive exact fit forces that fit to live on this same support, and the first consecutive Fourier coefficients then force all weights by the Vandermonde determinant. Thus the amplification for CVX is at least \(c_{r,\kappa}R^{2r}\), regardless of tie breaking. Even imposing a known total mass of one is harmless. No assumption of pointwise nonnegative data s occurs for the rectangular operator.

For \(a=2r-1\), present the common midpoint \(s=Q(\mu+\nu)/2\), with errors \(\pm Qh/2\) for the two truths. Any estimator incurs high error at least \(\|K_H*h\|_1/2\) in one of these experiments by the triangle inequality. The same lower bound holds for expected error of randomized estimators. This proves a minimax exponent at least \(2r-1\), independent of whether the estimator output is itself admissible. The restricted least residual estimator, if it attains this exponent, is thus optimal among all procedures. The two constructions give arbitrary noise levels by scaling when no mass constraint is imposed. With unit mass these are Lipschitz lower bounds at the displayed perturbation size.

For continuous measures use b exactly \((J+1/3)/f\) and \(\Delta=1/H\), replace sampled kernels by Haar-normalized kernels and sums by integrals, and drop aliases. The same estimates and uniqueness argument apply.

## Density threshold, including a genuine instability at equality

If \(\kappa<1\), take \(M=r(\lfloor f/r\rfloor+1)>f\) and f large enough that \(r/M>\kappa r/f\). On an even grid with \(2M\mid N\), \(H=16f\le N\), the uniform M-comb and its shift by \(1/(2M)\) have identical low data, with full separation \(1/M>2/H\) and color spacing \(r/M\). At k=M their high difference has modulus at least \(2(1-M/(H+1))\). This already rules out noiseless recovery.

When \(\kappa=1\), zero-noise collision is impossible for positive signals in this class, since each truth then has at most f sites, and the polynomial argument above applies. This fact does not give a uniform Lipschitz bound. The following independent tangent construction proves an \(\Omega_r(\log f)\) loss at fixed \(R=16\), even on truths separated at high scale. It additionally forces a \(\gtrsim \log(1/(\kappa-1))\) divergence of any uniform stability constant as \(\kappa\downarrow1\) from above. Neither estimate is claimed optimal.

Take f a large multiple of r, \(M=f-e\), where \(e\) is the smallest positive multiple of r strictly larger than \(f(1-1/\kappa)\). Then \(r/M>\kappa r/f\). We take \(\kappa=1\) or sufficiently close to 1 so \(m=\lfloor M/4\rfloor>4e\). Write \(T_a(k)=(1-|k|/a)_+\) on the integers and
\[
    g(k)=T_m(k)\left[1-\{2T_{2e}(k)-T_e(k)\}\right].
\]
It vanishes on \(|k|\le e\) and \(|k|\ge m\), and is at least \(1/2\) for \(2e<|k|\le m/2\). Its low inverse DFT has \(\ell^1\) norm at most 4 on all \(N\ge H\), since each triangle is the transform of a positive sampled Fejér kernel of unit mass and multiplication corresponds to convolution.

For \(1\le s<M\) put
\[
    A_s=(1-s/M)g(s)+(s/M)g(s-M),\qquad
    B_s=-(g(s)-g(s-M))/(2\pi i),
    \qquad A_0=B_0=0.
\]
Take real inverse length-M DFTs \(a_j,b_j\) of \(A_s,B_s\), respectively, which are conjugate symmetric since g is even. Then
\[
   F(k)=A_{k\bmod M}-2\pi i(k/M)B_{k\bmod M}
\]
agrees with g on \(|k|\le f=M+e\): this follows by interpolation at \(s,s-M\), and the extra residues \(0,\pm1,\ldots,\pm e\bmod M\) have both data zero. But for \(2e<s\le m/2\) we have \(F(M+s)=2g(s)\ge1\) and \(F(M-s)=0\).

Let \(w=1/M\). These are the Fourier coefficients of the first variation at zero of the probabilities
\[
  \nu_\epsilon=\sum_{j=0}^{M-1}(w+\epsilon a_j)
           \delta_{j/M+\epsilon b_j/(Mw)},\qquad
  \mu=\nu_0.
\]
Indeed their total masses are one, and direct differentiation gives F. At each fixed f, all sufficiently small positive \(\epsilon\) preserve positive weights, full gaps \(>2/H\), and within-color gaps \(>\kappa r/f\), coloring by \(j\bmod r\). Take \(\epsilon\to0\) and even N through multiples of \(2M\) with \(1/N=o_f(\epsilon)\), rounding moved sites to the nearest grid point. All inequalities persist and all Fourier differences divided by \(\epsilon\) converge to F on \(|k|\le H\). Writing \(h=\nu_\epsilon-\mu\) for the rounded difference gives \(\|Qh\|_1/\epsilon\le4+o_f(1)\), since each error Fourier mode costs its modulus in \(\ell^1\).

For the high norm use the test function
\[
   e^{-2\pi i Mt}\sum_{s=2e+1}^{\lfloor m/2\rfloor}
             \frac{\sin(2\pi st)}{s}.
\]
It is bounded by an absolute constant via splitting the sine series at \(\|t\|_{\mathbb T}^{-1}\), using the sine bound for the first part and Dirichlet summation for the rest. The absolute pairing with \(K_H*h/\epsilon\) tends to
\[
   \frac12\sum_{s=2e+1}^{\lfloor m/2\rfloor}
       \frac{(1-(M+s)/(H+1))F(M+s)}s
       \ \gtrsim\ \log(M/e)-O(1),
\]
because the lower side \(M-s\) contributes zero. The same estimates hold on the circle before rounding. Taking sufficiently small \(\epsilon\) for each f proves the asserted divergence at \(\kappa=1\) where \(e=r\), and taking arbitrarily large f at fixed \(\kappa>1\) gives \(M/e\to1/(\kappa-1)\). This applies to minimax stability via midpoints and to CVX via uniqueness of \(\nu_\epsilon\). It works even when the required minimum f depends arbitrarily on \(\kappa\).

## Prior work and independent assessment of the proposed upper bound

* Morgenshtern and Candès, arXiv:1504.00717, Definition 1 and §§2.1, 2.3, Theorem 3 and Appendix A use the Nyquist interval \(1/(2f)\) to express Rayleigh parameters. Their \(d=3.74r\) corresponds to \(\kappa=1.87\). The <2r nonuniqueness discussion establishes an obstruction below our \(\kappa=1\), with no derivation of a stability loss at equality in that section. Theorem 3 uses *triangular low* and unfiltered discrete high norm. Its \(2r-1\) cancellation is exactly the signed binomial difference idea. The text following (20) explicitly asks whether this exponent is sharp for the full class. The extra replica cancellation above lets the low norm instead use the rectangular filter uniformly and the high use Fejér smoothing on a possibly much finer grid. Their converse alone does not transfer by simply replacing the low triangle by the rectangle in spatial \(\ell^1\).
* Morgenshtern, arXiv:2005.06756, §2.2.2 describes \(2r-1\) as the converse in his setting by reference to the earlier work. §2.2.4 allows \(1/(\beta H)\) separation for fixed \(\beta\) at cost \(\beta^{2r}\), hence no bound uniform over arbitrarily close spikes at fixed H by taking limits in that estimate. §2.2.5 describes a likely improvement to 1.26 in the density constant and identifies the expected limit. §2.2.6 already mentions gridless transfer. A proof needing high-kernel derivative bounds beyond second order should avoid claiming as a corollary all kernels satisfying (106), (107) alone.
* Some related exponents already apply to more specialized or different losses. Liu and Ammari, arXiv:2212.00536, and Batenkov, Goldman, Yomdin, arXiv:1904.09186, treat cluster location and amplitude errors under geometric constraints. Their resolution factor reflects minimum separation. Batenkov, Demanet, Goldman, Yomdin, arXiv:1809.00658, study conditioning with clustered nodes. Fei and Zhang, arXiv:2407.19480v2, impose model parameter separation. Zhang, arXiv:2607.10501v2, controls extrapolation of arbitrary sparse sums through the **total** number of frequencies, which could grow like f in the present problem. None of those estimates immediately yields uniform interpolation in local r with rectangular physical \(\ell^1\) low and Fejér physical \(\ell^1\) high and arbitrary positive output. This is a targeted comparison, not an exhaustive priority search.

### Independent feasibility check before seeing the draft

I found no obstruction above critical density. One route is to construct localized interpolation in each color using the sharp finite Ingham inequality with some slack in the frequency budget. For signed comparison, one has at most \(2r\) separated colors and needs value interpolation on their union. For unrestricted positive comparison, repeat each of the r truth colors twice to interpolate both value and derivative, then add a nonnegative gap polynomial. Frequencies \(f/(2r)\) per color correspond to \(f/r\) consecutive complex exponentials, enough for interpolation with slack since \(1/d=f/(\kappa r)\). The gap polynomial for one color can be the squared distance of a normalized Fourier vector from the span of the color vectors at this bandwidth. To lower-bound that distance at t, omit sites within d of t (at most two), interpolate 1 at t and zero at all remaining sites by Ingham, then multiply by low-bandwidth sine factors vanishing at the omitted sites. Frequencies chosen a small fixed fraction of f avoid second zeros within distance d. This gives a lower bound proportional to the squared capped nearest distance in units \(1/f\); all but the closest omitted factor are bounded away from zero. Product over colors gives the positivity majorant scaffold.

For interpolation, split the ordered union at gaps \(\ge\eta/f\) with \(\eta\) tiny so each component is short with at most one site per color. Center each component and perform the same omission at the center in each color, this time restoring zeros only for omitted sites outside the component. Each restoring factor then stays nonzero on the entire component due to separation from other components and a sufficiently low frequency. The Ingham cardinal itself is near 1 on the short component by Bernstein's inequality. Multiply these factors across colors and by a spare localized window, divide the target by the result on that component, and perform interpolation in a local sine coordinate using divided differences (including repeated sites if needed). This controls growth by \(R^{2r-1}\) and avoids inverse powers of internal gaps. The residual for the positive case vanishes doubly and should be dominated by \(O(R^{2r})\) times the scaffold by the divided-difference remainder and global Bernstein. One should verify the bandwidth and norm accounting in that last step, summability of windows, behavior across the cut on the circle and Hermite repetitions on coincident sites. An exact trigonometric square root of a nonnegative high kernel is unnecessary. The dual datum is the smoothing of a bounded sign test, which has sup norm bounded using the periodized mass and derivatives by Bernstein.
