# Fully effective exterior barriers for the separable prefactor: a finite termination certificate

Companion to 3663 and 3672, December 18, 2026. This gives an algorithm which, given rational \(\varepsilon>0\), terminates and produces a certified rational interval of width at most \(\varepsilon\) containing \(C_{\mathrm{sep}}\). Constants and radii may be impractically large. No particular numerical enclosure has been computed. The argument makes effective the proofs of critical occupation, the jump generator, and the exterior normalization, rather than interpreting an asymptotic O constant as a number.

## 1. Effective Fourier bounds

Use the notation of 3663 and of the review manuscript: \(\widehat\nu(t)=|1-Q(t)|^{-2}-1\), \(Q(t)=S(\rho e^{it})\), \(a=\sqrt{1-\rho^2}\), \(c_G=(a\sqrt{2\pi})^{-1}\), \(A_0=a/(2\sqrt{2\pi})\), \(b=2\pi A_0\). There is a terminating, certified algorithm for positive rational numbers \(g_-,g_+,g_1,K_1\) with
\[
g_-(1+|j|)^{-1/2}\le G(j)\le g_+(1+|j|)^{-1/2},\quad
|G(j)-c_G |j|^{-1/2}|\le g_1/|j|,\quad
|\nu(j)-A_0|j|^{-3/2}|\le K_1/j^2
\]
where the last two bounds are for \(j\ne0\).

Here are implementation details for all constants. On \((0,\pi]\), bound the integral of the absolute derivative of \(F(t)=(1-\widehat\nu(t))^{-1}-(a\sqrt t)^{-1}\), and the total variation of the periodic derivative of \(T(t)=\widehat\nu(t)+a\sqrt{|t|}\). On intervals away from zero use elementary interval arithmetic for \(e^{it}\), square roots, and rational expressions, splitting if a denominator enclosure contains zero. These subdivisions eventually work: the exact transform is smooth there and \(|\widehat\nu|<1\) by aperiodicity; the analytic square-root branches are those of \(S\), and their discriminants have no zero there. At zero let \(t=v^2\) and use analytic power series for
\[
(1-e^{\pm iv^2})/v^2,\qquad 1-\rho^2 e^{\pm iv^2}.
\]
The square roots of their product after extracting the factor \(v\) have nonzero constant terms; the branch agrees with the real-side expansion. Their convergent power series and remainder enclosures follow from the exponential series and the binomial series for \(\sqrt{1+z}\) on \(|z|\le1/2\). A dyadic radius search gives this condition and a nonzero lower bound for the absolute value of \((1-\widehat\nu(v^2))/v\), whose value at zero is \(a\); all residual analytic derivatives on a smaller disk are bounded by Cauchy's estimates on the larger disk. The apparent pole in \(F(v^2)\) has been canceled, so its first derivative in \(t\) is bounded by \(C/\sqrt t\). In \(T(v^2)\) the linear \(v\) term cancels; after its constant and \(v^2\) terms the remainder is \(v^3\) times an analytic function, so its second derivative in \(t\) is bounded by \(C/\sqrt t\). Add the finite derivative jumps at 0 and \(\pm\pi\) to the variation bound. This computes both required norms. With the symmetric cosine inversion normalized by \(1/\pi\), integrate the first residual once, the second twice. Comparing the unsubtracted cosine/sine transforms on \([0,\pi]\) to those on \([0,\infty)\) introduces errors bounded explicitly by an integration by parts on \([\pi,\infty)\) (the relevant tails have derivative of \(L^1\) norm \(\pi^{-1/2}\)). This gives the stated computable \(g_1,K_1\). The same procedure bounds \(G(0)\) via its integral. For all sufficiently large \(|j|\), the bound with \(g_1\) places \(G(j)\) between \(c_G/(2\sqrt{|j|})\) and \(2c_G/\sqrt{|j|}\); for the remaining nonzero \(j\) use \(G(j)\ge\nu(j)\ge p_2 \rho^{|j|}/s>0\) by the binary spine record. This finishes \(g_\pm\).

## 2. Effective two-sided rough occupation bounds

The Green second-moment proof in the review manuscript has computable constants from these \(g_\pm\). In detail, \(m_\pm\le2p_0 g_+(1+|j|)^{-1/2}\), and \(m_\pm\ge p_0 g_-(1+|j|)^{-1/2}\). The factorial moment is at most \(2\kappa(G*m_-^2)(j)\) by the negative-node disjointness and positive-node branching. The convolution of \((1+|j|)^{-1/2}\) and \((1+|j|)^{-1}\) is bounded by \(100\log(2+|j|)/\sqrt{1+|j|}\): for the second variable of absolute size at most \(|j|/2\) sum the reciprocal envelope, for sizes between \(|j|/2\) and \(2|j|\) bound that factor by \(2/(1+|j|)\) and sum the square-root envelope, and outside that range compare with the \(3/2\)-power integral. The case \(j=0\) is immediate by the same integral. Cauchy--Schwarz supplies a positive computable lower coefficient for \(h_\pm\).

For the upper bound use the even probability \(w_R(e)=c_R/(|e|\log^2|e|)\) for \(|e|\ge R\), otherwise zero. Integral comparison gives \(\tfrac12\log(R-1)\le c_R\le\tfrac12\log R\). Put \(F_0=G-G*w_R\). For \(r=|j|<R/4\),
\[
(G*w_R)(j)\le 8g_+ c_R/(\sqrt R\log^2 R).
\]
Indeed \(|j-e|>3|e|/4\) and the tail sums are bounded by the \(3/2\)-integral. For \(r\ge R/4\ge4\), the main term \(G(j)\sum_{|e|>2r}w_R(e)\) is at least \(c_R g_-/(2\sqrt r\log r)\). The absolute error bound is
\[
|F_0(j)-G(j)\!\sum_{|e|>2r} w_R(e)|
\le (100g_++30c_G)c_R/(\sqrt r\log^2r)+3g_1/r.
\]
Here the tail convolution costs at most \(4g_+c_R/(\sqrt r\log^2r)\) by \(|j-e|\ge |e|/2\). In the middle range \(r/2<|e|\le2r\), use \(w_R(e)\le8c_R/(r\log^2r)\), at most \(4r\) terms, and \(\sum_{|f|\le3r}(1+|f|)^{-1/2}\le 8\sqrt r\); this costs at most \(96g_+c_R/(\sqrt r\log^2r)\). In the inner range pair \(e,-e\): the leading Green second difference is bounded by \(3c_G e^2r^{-5/2}\) and the remainder by \(3g_1/r\); splitting the weighted square sum at \(\sqrt r\) gives \(\sum e^2w_R(e)\le10c_R r^2/\log^2r\).

Choose \(R\ge e^8\) by increasing dyadic search until (i) the small-\(r\) bound is at most half of \(g_-/\sqrt{1+R/4}\), and (ii) for \(r\ge R/4\) the sum of the two error/main ratios just displayed is at most \(1/2\), using \(r=R/4\) in their decreasing factors \(1/\log r\), \(\log r/\sqrt r\) and the lower bound for \(c_R\). Thus \(F_0\ge G/2\) on the small region and \(F_0(j)\ge c_Rg_-/(4\sqrt r\log r)\) on the large one. Also \(F_0(j)\le 4g_+c_R/(\sqrt r\log r)\) for \(r\ge R\), by the matching upper integral comparison and the chosen error constraint.

Choose \(M\ge\max(2/g_-,16/(p_2c_Rg_-^2))\). Then \(MF_0(0)\ge1\) and \(w_R\le p_2M F_0^2\) pointwise. The supersolution \(\min(1,MF_0)\) works by \((I-\nu*)F_0=\delta_0-w_R\) and \(\psi(u)\le u-p_2u^2\), exactly as in the review manuscript. It bounds \(h_+\), and \(h_-\le2h_+\) once \(\kappa h_-\le1/2\), ensured by the explicit first moment bound. We now have explicit positive \(\eta_-,\eta_+\) and integer \(r_1\ge16\) with \(\eta_-/(\sqrt r\log r)\le h_\pm(r)\le\eta_+/(\sqrt r\log r)\) throughout \(r\ge r_1\).

## 3. Effective quantitative sharp occupation and killing

Write \(w_-=p_2\eta_-^2,\ w_+=\kappa\eta_+^2,\ A(r)=\sum_{|e|>r}W(e)\). For \(r\ge r_1\),
\[
w_-/\log r\le A(r)\le2w_+/\log r.
\]
The normalization \(\sum_e W(e)=2p_0\) is already proved in 3663/3674. The same three-range convolution estimate from Section 2, now with \(W\) in place of \(w_R\) and \(r\ge2r_1\), gives
\[
|h_+(r)-G(r)A(r)|\le E_1/(\sqrt r\log^2r)+E_2/r
\]
with \(E_1=(100g_++30c_G)w_+\) and \(E_2=2p_0(3g_1+3c_G r_1^2)\). In the inner weighted square sum separate the finite region \(|e|<r_1\), of mass at most \(2p_0\), before applying the tail square estimate. On the middle and outer ranges nothing else changes. Since \(\log^2 r/\sqrt r\le3\), the relative error in replacing \(h_\pm(r)\) by \(c_G A(r)/\sqrt r\) is at most \(E/\log r\), with
\[
E=(E_1+3E_2)/(c_G w_-)+g_1/c_G+w_+/(c_Gw_-).
\]
The last term handles \(h_--h_+=W\).

For \(r\ge T\), choose integer \(T\ge2r_1+2\) with \(\log T\ge2E\). The explicit Taylor inequality \(|W-\kappa h_-^2|\le\kappa_3 h_-^3\) holds with \(\kappa_3=\sum_k p_k\binom{k}{3}=s^2/(1-s)^4\). It gives \(W(r)=\kappa c_G^2 A(r)^2/r\) with relative error at most \((3E+4\kappa_3\eta_+/\kappa)/\log r\). Also \(1-A(r)/A(r-1)\le2w_+/(w_-r\log r)\). Hence, putting \(c=2\kappa c_G^2\), the difference \(1/A(r)-1/A(r-1)\) equals \(c/r\) with relative error at most \(D_0/\log r\) where \(D_0=3E+4\kappa_3\eta_+/\kappa+2w_+/w_-\). Sum, using the integral bounds for the harmonic sum and \(\sum 1/(j\log j)\); the effective result is
\[
|1/A(r)-c\log r|\le c D_1 \log\log r,\qquad
D_1=2(1+D_0+\log T+\log T/(c w_-)).
\]
Enlarge the cutoff until \(D_1\log\log r/\log r\le1/2\) throughout, which is checked at the cutoff by monotonicity. Inversion and the relative \(h_\pm\) bound now give the exact leading coefficient of the occupation with error at most \((2D_1+2E)\log\log r/\log r\).

Finally \(P=p(h_-)\) with the rational function in 3672. On the explicit range \(0\le h_-\le1/2\), a rational interval bound on the second derivative of \(h\mapsto p(h)^{-1}-1\) supplies \(M_2\) with error at most \(M_2h^2\) when subtracting \(2\kappa h\). This is elementary since \(p\) is positive and bounded away from zero there. Combine the preceding estimates and \(\ell(r)=\log(2+r)=\log r+O(2/r)\) to get the explicit killing error \(c_3\log\ell(r)/\ell(r)\) relative to \(2b/(\sqrt r\ell(r))\), for instance with \(c_3=8(1+D_1+E+ M_2\eta_+/\kappa)\) after enlarging the cutoff to \(r\ge e^4\).

## 4. Effective generator and completion

The known logarithmic jump-generator proof can use \(10^6(1+A_0+K_1)\) for each of its two errors \(c_1,c_2\), with \(\gamma=1/32\) and \(x\ge2^{16}\). One way to verify the liberal constant is as follows. Pair \(k,-k\), and let \(u=k/x\), \(\delta=x^{-1/8}\le1/4\). The error from \(K_1/k^2\) is at most \(100K_1/x\): in \(k\le x/2\) the paired log is bounded by \(4(k/x)^2\), in \(x/2<k\le2x\) sum the bound \(4+\log^+(x/(2+|x-k|))\) using its elementary reciprocal-log integral, and beyond use \(4+2\log(k/x)\). Squaring individual logs in the same ranges, using \(2k/x\) for the small increment rather than paired cancellation, bounds the second moment by \(10^4(A_0+K_1)/\sqrt x\); the only needed middle estimate is \(\sum_{j=0}^{x}\log^2(x/(j+2))\mathbf1_{j+2<x}\le2x\), by integral comparison. For the leading kernel the scaled Riemann sum has paired log product \((1+u+2/x)(|1-u|+2/x)/(1+2/x)^2\). Omitting \(u<\delta\), \(|u-1|<\delta\) and \(u>\delta^{-1}\) in both sum and integral costs at most \(10^3\delta^{1/2}(1+\log x)\), by the same small quadratic bound, counting the near-one lattice terms (each at most \(4+\log x\)), and integrating \(u^{-3/2}(4+2\log u)\) on the upper tail. On the retained intervals replacing \(2/x\) by zero costs at most \(100x^{-1}\delta^{-3/2}\); the limiting function and derivative are at most \(100\delta^{-5/2}(1+\log x)\); integration over length at most \(\delta^{-1}\) bounds the mesh error (including partial end cells) by \(10^3 x^{-1}\delta^{-7/2}(1+\log x)\). Using \((1+\log x)x^{-1/32}\le 13\), all are within the stated liberal generator coefficient. The main integral is \(2\pi\) as in 3663.

Thus effective \(c_1,c_2,c_3\) and cutoff are available for the recipe §C of 3672. Choose \(D\ge\max(1,8c_3)\); the explicit inequalities there certify both signs above a further computable cutoff by checking decreasing elementary tail envelopes. On the finite core use the explicit kill lower bound from 3672 and directed interval arithmetic for the finite residuals plus their jump tails to fix a common shift \(C\). This gives global barriers and their exterior relative error \(\varepsilon_R=D\log\ell(R)/\ell(R)+C/\ell(R)^2\). Since \(\varepsilon_R\to0\), finite Dirichlet error can be made arbitrarily small for each chosen \(R\), and the computed enclosure of \(P(0)\) likewise shrinks arbitrarily, all interval widths can be made arbitrarily small by a dovetail search with exact stopping test on their final product interval. This supplies a numerical enclosure algorithm rather than an evaluated decimal.