# Gaussian Kac outer-root hole probabilities: sharp exponential order at all scales including unit-circle stability
Mathematical manuscript, 26 December 2026. Independently assigned cold mathematical audits passed; priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: 7c7b2a5e226d99f97c24e6aeb77ddbb054891ae4a38bb731f9360bb412a0d2ad.

## 1. Source and result
Take \(P_N(z)=\sum_{k=0}^N a_kz^k\), iid standard complex Gaussian coefficients (density \(\pi^{-1}e^{-|z|^2}\)), and \(M_N\) the largest root modulus. The primary motivating problem is Lacroix-A-Chez-Toine–Grabsch–Majumdar–Schehr arXiv:1710.06222 p.24, discussion of an intermediate-deviation regime for random Kac largest roots. Butez arXiv:1704.02761 Theorem1.1/Corollary1.2 provides the fixed-radius heavy-tailed limiting law, credited along with Peres–Virág 2005. Our separate exact relative manuscript establishes the q-product asymptotic at mesoscopic radii \(e^{s_N}\) when \(\liminf Ns_N^2>\pi^2/12\). The sharper-to-boundary question is not covered by that absolute coupling. Here we give the sharp exponential **order over every approaching radius from outside the unit circle, including exactly the unit circle**.

**Theorem.** There are absolute \(c,C,\ell_0>0\) such that, for all integers \(N\ge1\) and \(s\ge0\) with
\[
\ell=s+1/N\le\ell_0,
\]
\[
\boxed{\qquad
e^{-C/\ell}\ \le\ \mathbb P\{M_N\le e^s\}\ \le\ e^{-c/\ell}.
\qquad}
\tag{1}
\]
In particular, \(-\log\mathbb P(M_N\le1)=\Theta(N)\), and for every \(s_N\downarrow0\) with \(Ns_N\to\infty\), \(-\log\mathbb P(M_N\le e^{s_N})=\Theta(1/s_N)\), even if \(Ns_N^2\to0\). For \(s_N=O(1/N)\) the exponent is order \(N\). We give no exact limit of \(\ell[-\log \mathbb P]\) below the range of the exact relative companion, including at \(s=0\). The constants are independent of \(N,s\).

By reversal of the finite coefficient sequence, \(z^NP_N(1/z)\stackrel d=P_N(z)\), and reciprocal zeros, the event \(M_N\le e^s\) has exactly the probability of no zero of \(P_N\) in the open disk of radius \(r=e^{-s}\). This equivalence includes equality at the radius; for the lower bound we actually force no zeros on the closed disk. Thus it suffices to prove (1) for the hole probability of the true finite polynomial at \(r\le1\). No replacement by an infinite GAF at a shrinking radius is needed.

## 2. Lower bound by grouped Fourier samples and Gaussian correlation
Choose a positive integer block size \(m_b\) as follows:
- if \(Ns\le1\) (including \(s=0\)), set \(m_b=N\);
- if \(Ns>1\), set \(m_b=\lfloor1/s\rfloor\), taking \(\ell_0\le1/2\).
Then in both cases \(m_b\asymp 1/\ell\), with universal constants. In the second case \(s m_b\ge1/2\), and \(m_b<N\) since \(1/s<N\). In the first case just one block is needed.

Partition the nonconstant coefficients into consecutive disjoint blocks
\[
P_N(z)-a_0=\sum_{j=0}^{J-1}z^{1+jm_b}B_j(z),
\quad B_j(z)=\sum_{k=0}^{m_j-1}a_{1+jm_b+k}z^k,
\]
where \(J=\lceil N/m_b\rceil\), \(m_j=\min(m_b,N-jm_b)\), so \(1\le m_j\le m_b\). The block polynomials are independent and independent of \(a_0\).

For every block let \(K_j=j+3\), and choose a uniform grid of \(L_b=\lceil16m_b\rceil\) points of the unit circle. The standard Bernstein inequality for a trigonometric polynomial of degree at most \(m_b\) gives
\[
\|\partial_\theta B_j(e^{i\theta})\|_\infty\le m_b\|B_j\|_{\infty,|z|=1}.
\]
Therefore its supremum is at most twice its maximum grid value: choose a nearest grid point to a maximizer, whose angular difference is at most \(\pi/L_b<1/(2m_b)\), and bound the difference by the derivative supremum. This holds for every deterministic polynomial of this block size.

At each fixed grid point the value is a centered circular complex Gaussian of variance \(m_j\le m_b\). Thus the event that its absolute value is at most \(K_j\sqrt{m_b}/2\) has probability at least \(1-e^{-K_j^2/4}\). Each such event is a symmetric convex closed set in the real coefficient space of that block, being the inverse image of a centered disk under a real-linear map. The Gaussian correlation inequality (Royen) for centered Gaussian measures gives, iterated over the finitely many grid constraints, probability at least the product of these lower bounds. This does not assert independence of the grid evaluations. The Bernstein grid estimate hence implies
\[
\mathbb P(\|B_j\|_{\infty,|z|=1}\le K_j\sqrt{m_b})
\ge (1-e^{-K_j^2/4})^{L_b}.
\]
Independence of the disjoint coefficient blocks gives
\[
\mathbb P\{\forall j<J:\ \|B_j\|_{\infty,|z|=1}\le K_j\sqrt{m_b}\}
\ge \exp[-C_1m_b],
\tag{2}
\]
because \(\sum_{j\ge0}[-\log(1-e^{-(j+3)^2/4})]<\infty\) and \(L_b\le17m_b\).

On this event, maximum modulus on the unit disk and the radial powers of the blocks imply for \(|z|=r\le1\),
\[
|P_N(z)-a_0|\le \sqrt{m_b}\sum_{j<J}r^{1+jm_b}K_j
\le C_2\sqrt{m_b}
\tag{3}
\]
with an absolute \(C_2\). If \(Ns\le1\), there is only the block \(j=0\), so the bound is immediate irrespective of \(r\). If \(Ns>1\), use \(r^{jm_b}=e^{-s jm_b}\le e^{-j/2}\), and the universal convergent sum \(\sum_{j\ge0}(j+3)e^{-j/2}\). Independently of (2), the event \(\{|a_0|>(C_2+1)\sqrt{m_b}\}\) has probability \(e^{-(C_2+1)^2m_b}\). On both events, strict Rouché comparison with the constant polynomial \(a_0\) on \(|z|=r\) shows there are no zeros in the closed disk (none on the boundary because of strict inequality). Thus the hole probability is at least \(e^{-C_3m_b}\ge e^{-C/\ell}\) with a universal constant. This proves the lower bound including \(s=0\), without requiring an atypically huge leading coefficient of scale \(\sqrt{N\log N}\).

## 3. Local analytic witnesses for zeros
For the upper bound put \(m=\lfloor1/\ell\rfloor\), taking \(\ell_0\) sufficiently small so \(m\ge1\) and \(1/2\le m\ell\le1\). Let \(\theta_j=2\pi j/m\), \(0\le j<m\). Define the local random analytic fields
\[
F_{N,s,j}(w)=\sqrt{\ell}\,P_N\!\left(
e^{-s-2\ell} e^{i\theta_j} e^{\ell w}\right),\qquad w\in\mathbb C .
\tag{4}
\]
If \(|w|\le1/2\), the argument of \(P_N\) has modulus at most \(e^{-s-3\ell/2}<r\). A zero of any local field in this disk therefore certifies a zero of the actual polynomial strictly inside the target disk. Because the coefficients are independent circular Gaussians, \(F_{N,s,j}\) has the same distribution for every \(j\). No joint independence of local fields is assumed.

We construct a single nonnegative bounded Lipschitz witness of the existence of a local zero whose expectation is bounded below uniformly in all parameters with \(\ell\) sufficiently small. Choose the analytic function
\[
g(w)=e^{w/2}-1 .
\]
It has exactly one zero (simple at 0) on \(|w|<1/2\), none on the boundary. Write \(q_0=\min_{|w|=1/2}|g(w)|>0\). For an analytic function \(f\) defined near this disk set
\[
\Phi(f)=\left(1-\frac{2}{q_0}\sup_{|w|=1/2}|f(w)-g(w)|\right)_+ .
\tag{5}
\]
This is between 0 and1 and Lipschitz with constant \(2/q_0\) in the indicated supremum norm. If \(\Phi(f)>0\), strict Rouché comparison to \(g\) gives a zero inside the disk. We claim the existence of \(p_0>0,\ell_1>0\) such that
\[
\inf_{N,s,j:\,0<\ell\le\ell_1}\mathbb E\Phi(F_{N,s,j})\ge p_0 .
\tag{6}
\]

### 3.1 Uniform local limits
It suffices to inspect every sequence with \(\ell\to0\); put \(\lambda=N\ell=1+Ns\ge1\), \(\alpha=s/\ell=1-1/\lambda\in[0,1)\). By subsequence \(\lambda\to L\in[1,\infty]\) in the extended compact interval, \(\alpha\to\alpha_*=1-1/L\), taking \(1/\infty=0\). Then the Gaussian local field in (4), independently of the site label, has covariance
\[
\mathbb E F_{N,s,j}(w)\overline{F_{N,s,j}(v)}
=\ell\sum_{k=0}^N e^{-2(\alpha+2)k\ell+(w+\bar v)k\ell}
\longrightarrow
\int_0^L e^{-2(\alpha_*+2)t+(w+\bar v)t}\,dt .
\tag{7}
\]
For finite \(L\) this follows by Riemann summation with endpoints \(0,N\ell\). For infinite \(L\), the integrands on \(|w|,|v|\le3/2\) are bounded by \(e^{-t}\) (since \(\alpha\ge0\)), so geometric tails are uniform and fixed compact Riemann sums give the claim. All pseudocovariances vanish by circular Gaussianity. Thus finite-dimensional distributions converge to those of
\[
F_L(w)=\int_0^L e^{-(\alpha_*+2)t} e^{tw}\,dW_t ,
\tag{8}
\]
where \(W\) denotes complex Gaussian white noise with \(\mathbb E| \int f\,dW|^2=\int|f|^2\) and vanishing pseudocovariance. For \(L=\infty\) it is analytic on \(\Re w<\alpha_*+2\), a domain containing our larger disk. One can construct an analytic version by expanding the kernel in an orthonormal basis of \(L^2(0,L)\) and using the following Cauchy argument for uniform convergence in mean square on smaller disks. For the finite fields, (7)'s envelope bounds \(\mathbb E|F(w)|^2\) uniformly on \(|w|=3/2\); Cauchy integral formula and Cauchy–Schwarz then bound the expected square of the supremum of both \(F\) and its derivative on \(|w|\le1\) uniformly. For example, the Cauchy kernels \(1/(\zeta-w)\) and \(1/(\zeta-w)^2\) are uniformly bounded for these two concentric radii, yielding the respective bounds after integration. This gives tightness in uniform topology on the closed disk \(|w|\le1\), by Markov and Arzelà–Ascoli. Joint Gaussian finite-dimensional convergence identifies the unique subsequential law as (8). In particular the fields converge in distribution uniformly on \(|w|\le1/2\) along each such subsequence.

### 3.2 Positivity of the witness for every limiting field
For each \(L\in[1,\infty]\), the Cameron–Martin functions of (8) include all transforms
\[
w\mapsto \int_0^L e^{-(\alpha_*+2)t}e^{tw}\,h(t)\,dt,\qquad h\in L^2(0,L).
\]
We give the support argument explicitly. By using two narrow disjoint intervals contained in \([0,1]\), one next to 0 and one next to \(1/2\), and choosing \(h\) to cancel the weight \(e^{-(\alpha_*+2)t}\) and take signed normalized interval averages, such transforms approximate \(e^{w/2}-1\) arbitrarily closely in the supremum norm on \(|w|\le1/2\). For example let \(I_0=[0,\eta]\), \(I_1=[1/2,1/2+\eta]\) with \(0<\eta<1/4\). Put \(h(t)=\eta^{-1} e^{(\alpha_*+2)t}({\bf1}_{I_1}(t)-{\bf1}_{I_0}(t))\). It is square-integrable, and its transform tends uniformly on the disk to \(g\) as \(\eta\downarrow0\).

For completeness the white noise series gives positive probability of lying in every fixed supremum neighborhood of such a transform. Take an orthonormal basis of the complex \(L^2\) space beginning with the normalized real function \(h\) just constructed (or any fixed nonzero real multiple), and complete with a real orthonormal basis, interpreted complex-linearly. Expand white noise into iid standard complex Gaussian coordinates \(a_i'\) on this basis. The resulting finite-dimensional analytic partial sums have independent Gaussian coefficients; choosing finitely many in small neighborhoods of the desired first coefficient and zero for the others has positive probability, and approximates the transform uniformly. The remainder is independent of these coefficients. Its expected squared supremum on \(|w|\le1/2\) tends to zero as the truncation grows: integrate its pointwise variance on the circle \(|w|=1\) and use the Cauchy bound, then dominated convergence since the integrand kernels have uniformly bounded \(L^2\) norm there and their residual orthogonal projection norms tend pointwise to zero. Thus sufficiently far remainder has small supremum with positive probability by Markov, independently of prescribed finite coefficients. This simultaneously justifies an analytic version of the series on compact disks and the asserted support property. Approximating \(g\) within \(q_0/8\), then requiring a uniform neighborhood of radius \(q_0/8\), gives \(\Phi>1/2\) with positive probability. Therefore \(\mathbb E\Phi(F_L)>0\) for every \(L\in[1,\infty]\).

If (6) failed, there would be a sequence \(\ell\to0\) with expectation tending to zero. Along a subsequence \(\lambda\to L\), the uniform convergence in law just proved and bounded continuous \(\Phi\) give expectation tending to \(\mathbb E\Phi(F_L)>0\), contradiction. Thus the strictly positive constant in (6) exists uniformly for all \(\ell\) sufficiently small. This argument does not require explicit numerical optimization of that constant or a uniform estimate in the limiting \(L\) beyond sequential compactness and pointwise positivity.

## 4. Fourier frame bound and collective concentration
Set
\[
S(a_0,\ldots,a_N)=\sum_{j=0}^{m-1}\Phi(F_{N,s,j}).
\]
By (6), \(\mathbb ES\ge p_0m\). We show it is Lipschitz in the Euclidean norm of the entire real Gaussian coefficient vector with constant \(C\sqrt m\), despite strong correlations among nearby local fields.

For any two coefficient vectors let \(\Delta a_k\) be their difference, and let \(D_j(w)\) be the corresponding difference of their local fields in (4). For a fixed \(w\) on the circle \(|w|=1\), discrete Fourier orthogonality on the grid \(\theta_j\) gives the exact identity
\[
\sum_{j=0}^{m-1}|D_j(w)|^2
=\ell m\sum_{r'=0}^{m-1}
\left|\sum_{\substack{0\le k\le N\\ k\equiv r'\,(\mathrm{mod}\,m)}}
\Delta a_k\, e^{-k(s+2\ell-\ell w)}\right|^2 .
\tag{9}
\]
(The index \(r'\) here is a residue, not the disk radius.) Apply Cauchy–Schwarz within each residue class. Since \(\Re w\le1\), the exponential weights have squared moduli at most \(e^{-2k(s+\ell)}\), and
\[
\sum_{k\equiv r'\,(\mathrm{mod}\,m),\,k\ge0} e^{-2k(s+\ell)}
\le \frac1{1-e^{-2m(s+\ell)}}\le \frac1{1-e^{-1}},
\]
using \(m\ell\ge1/2\). As \(m\ell\le1\), (9) implies
\[
\sup_{|w|=1}\sum_j|D_j(w)|^2\le C\sum_{k=0}^N|\Delta a_k|^2 .
\tag{10}
\]
Cauchy's formula for analytic \(D_j\) on \(|w|\le1/2\), with outer circle \(|w|=1\), yields
\[
\sup_{|w|\le1/2}|D_j(w)|^2\le
C\int_0^{2\pi}|D_j(e^{i\varphi})|^2\,\frac{d\varphi}{2\pi}.
\]
Sum in \(j\), apply (10), and use the Lipschitz property of (5) followed by Cauchy–Schwarz:
\[
|S(a)-S(a')|
\le C\sum_j\sup_{|w|\le1/2}|D_j(w)|
\le C\sqrt m\left(\sum_j\sup_{|w|\le1/2}|D_j(w)|^2\right)^{1/2}
\le C'\sqrt m\,\|a-a'\|_2 .
\tag{11}
\]
All constants are universal and independent of \(N,s\).

Gaussian concentration for Lipschitz functions of the real and imaginary coefficient parts (independent real Gaussians with variance \(1/2\)) now gives
\[
\mathbb P(S=0)
\le\mathbb P(S-\mathbb ES\le -p_0m)
\le\exp(-c_1 m).
\tag{12}
\]
On the event that \(P_N\) has no zero in \(|z|<r\), each local field is zero-free in \(|w|<1/2\) by (4). Hence each \(\Phi=0\), and this hole event is contained in \(\{S=0\}\). Since \(m\asymp1/\ell\), (12) proves the upper bound of (1). Importantly, the proof uses only the single-window Gaussian law and collective Lipschitz concentration; it does not approximate the actual finite point process by independent local zero events.

## 5. Relation to exact mesoscopic asymptotic and prior
The estimate is uniform in the transition parameter \(Ns\) and so fills the entire gap in sharp order left by the relative Butez/Peres–Virág transfer. When \(Ns^2>\pi^2/12\) in the liminf sense, the separate candidate supplies the stronger exact q-product asymptotic and coefficient. When \(Ns=O(1)\), the present result demonstrates exponential degree-order decay but does not identify the coefficient or a putative rate function of \(Ns\). In particular no exact probability of Schur stability, only its exponential order, is claimed.

Primary motivating LGMS arXiv:1710.06222 p24 and Butez arXiv:1704.02761 checked directly in the earlier mesoscopic companion. Standard Bernstein polynomial inequality, Gaussian correlation inequality (Royen), Gaussian Lipschitz concentration and Gaussian analytic support are classical tools; no novelty claimed for them. The explicit local Gaussian limiting analytic covariance (7) is the direct finite-Kac Fourier rescaling and is not asserted independently novel; related local root universality near the unit circle by Do, Nguyen and others, Cook et al. near-circle moduli and recent root separation results are relevant prior. The original 2023 *A Probabilistic Version of Eneström–Kakeya Theorem for Certain Random Polynomials* (Mathematics 11(19),4061) considers stability probability with real/positive ensembles and elementary bounds, not the all-scale complex Gaussian result above. Current targeted ordinary searches for Gaussian Kac all roots inside unit circle, Schur stability probability and finite-hole exponential bounds returned these, Butez and local hole radii results, not exact uniform \(\Theta((s+1/N)^{-1})\) exponent. The live repository exact Butez ID search in the mesoscopic companion returned zero. No first-priority assertion; two cold mathematical audits passed and complete priority certification remains outstanding.

The theorem is for circular complex Gaussian coefficients and approach from outside the unit circle (s≥0). It does not cover real coefficients, non-Gaussian universality, or fixed inward thresholds \(s<0\). No exact rate for \(s\ll N^{-1/2}\), or novel infinite-GAF hole law, claimed.
