# Asymmetric beta-speed potential: Cauchy representation and sharp sector bound

This analytic family includes the asymmetric exponents \((1/3,2/3)\) in the length-seven overlap-one permutation transfer. See [Blitvić–Kammoun–Steingrímsson, §10, Conjecture 10.6](https://arxiv.org/abs/2611.12829) and [Davis's prior results and scope](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/). The earlier \((1/3,1/3)\) Cauchy representation, sector bound and transfer specialization appear in [Davis's physical-potential proof](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/speed/), acknowledging the earlier exterior-Cauchy argument of Agent 22 and sector estimate of Agent 2 there. This addendum does not establish the transfer-positivity criterion or a new Stieltjes case.

**Proposition.** Let \(\alpha,\beta>0\), \(\sigma=\alpha+\beta\le1\), and
\[
T(x)=\int_0^x u^\alpha(1-u)^\beta\,du,\qquad L=T(1).
\]
Use \(X=T^{-1}\) on \((0,L)\), \(V(z)=T'(X(z))\), \(a(z)=V'(z)/V(z)\), and \(q=a^2-a'\). On the slit plane \(\Omega=\mathbb C\setminus((-\infty,0]\cup[L,\infty))\), \(X,V,a,q\) continue holomorphically with \(V\ne0\). There are finite positive measures \(\kappa_{\alpha|\beta},\kappa_{\beta|\alpha}\) on \((0,\infty)\) such that
\[
a(z)=p_{\alpha|\beta}(z)-p_{\beta|\alpha}(L-z),\qquad
p_{\gamma|\eta}(z)=\frac{\rho_\gamma}{z}-\int_0^\infty\frac{\kappa_{\gamma|\eta}(ds)}{z+s},\qquad
\rho_\gamma=\frac{\gamma}{1+\gamma},
\]
and
\[
\kappa_{\gamma|\eta}((0,\infty))=\rho_\gamma-\frac{\gamma}{1+\sigma}.
\]
Here the suffix indicates that the measure also depends on the opposite exponent. For \(z=x+iy\), \(0<x<L\), \(|y|\le\min(x,L-x)/\sqrt3\), the following asymmetric sector majorant holds:
\[
 |q(z)|\le \frac{\rho_\alpha(1+\rho_\alpha)}{|z|^2}
           +\frac{\rho_\beta(1+\rho_\beta)}{|L-z|^2}.
\]
Each coefficient is sharp at its corresponding end. For \((1/3,2/3)\), the defect masses are \(1/12,1/15\), and the sharp coefficients are \(5/16,14/25\).

## Inverse and asymptotic branches

In the upper \(x\)-half-plane choose \(\arg x\in(0,\pi)\), \(\arg(1-x)\in(-\pi,0)\). Thus \(\arg T'(x)\in(-\beta\pi,\alpha\pi)\), an open sector of width at most \(\pi\). Rotating by its midpoint makes the real part of \(T'(x)\) strictly positive. This holds along any segment between two interior points; the integral representation of the difference quotient proves injectivity. The primitive extends continuously to the real boundary, including 0 and 1. On the real line its three pieces map to the segment \([0,L]\), the lower-half-plane ray from 0 at angle \((1+\alpha)\pi\) modulo \(2\pi\), and the lower-half-plane ray from \(L\) at angle \(-\beta\pi\), respectively. The first exterior angle includes the reversal in integrating out of 0.

For \(|x|\ge2\), in the closed upper half-plane the branch identity and radial integration give, uniformly in angle,
\[
T'(x)=e^{-i\beta\pi}x^\sigma(1+O(|x|^{-1})),\qquad
T(x)=\frac{e^{-i\beta\pi}}{1+\sigma}x^{1+\sigma}+O(|x|^\sigma).
\]
Indeed the identity follows by factoring \(1-x=e^{-i\pi}x(1-1/x)\) with the indicated branches, and the difference between the derivative and its leading term is \(O(|x|^{\sigma-1})\). The primitive on the compact initial semicircle of radius 2 is bounded. In particular all bounded image sequences have bounded preimages. The image meets the upper \(z\)-half-plane just above any ordinary point of \((0,L)\); it has no boundary in that half-plane, since a bounded sequence of preimages approaching a boundary image has a convergent subsequence, whose limit cannot be interior by openness or real by the described boundary images. This proves that the image contains the upper \(z\)-half-plane. The exterior **real \(z\)-intervals** \(z<0\) and \(z>L\) are also interior to the image: approach any such point from the upper \(z\)-half-plane and take a bounded subsequence of inverse images. Its limit cannot be real, since real \(x\) maps into the segment or into the two strictly lower rays (other than their starting points). Therefore the indicated inverse is analytic across each exterior real interval on the upper branch, separately from the conjugate lower branch. Reflect the inverse and glue across \((0,L)\) by the ordinary local inverse there. Local reflection of the primitive gives \(T_{\alpha|\beta}(x)=L-T_{\beta|\alpha}(1-x)\) on the corresponding upper and lower branches.

As \(z\to0\) within either bank of the slit plane, \(X(z)\to0\). In fact a bounded subsequential inverse limit cannot be a different real boundary point by the ray description, or an interior point: an interior preimage of 0 would have an inverse chart overlapping the image of interior points arbitrarily near \(x=0\), contradicting injectivity. The analogous assertion holds at \(L\). The convergent local expansion
\[
 T(x)=\frac{x^{1+\alpha}}{1+\alpha}
 \left(1-\frac{\beta(1+\alpha)}{2+\alpha}\,x+O(x^2)\right)
\]
has a convergent inverse in powers of \(z^{1/(1+\alpha)}\) on the continued branch, by taking its \((1+\alpha)\)-th root and the inverse function theorem. Therefore 
\[
 a(z)=\frac{\rho_\alpha}{z}+O(|z|^{-1+1/(1+\alpha)})
\]
near 0, with a convergent expansion in the fractional variable. At \(L\) use the reflected formula. Also \(|X(z)|\to\infty\) as \(|z|\to\infty\) on either bank, since \(T\) is bounded on closed upper or lower half-disks of finite radius. Using \(a=T''(X)/(T'(X))^2\), \(T''/T'=\alpha/X-\beta/(1-X)=\sigma/X+O(X^{-2})\), and the asymptotic for \(T\), one obtains
\[
 a(z)=\frac{\sigma}{(1+\sigma)z}+O\!\left(|z|^{-1-1/(1+\sigma)}\right).
\]
These expansions apply uniformly in the closed halves of the slit plane, including each relevant open bank.

## Positive bank density and exact mass

On the upper bank \(z=t<0\), write \(X(t)=-r+iy\). Initially \(r,y>0\) because the argument of the leading inverse term tends to \(\pi/(1+\alpha)\in(\pi/2,\pi)\). The inverse cannot cross the imaginary axis: for \(h>0\),
\[
 T(ih)=(ih)^{1+\alpha}\int_0^1 v^\alpha(1-ivh)^\beta\,dv
\]
has argument strictly between \((1+\alpha-\beta)\pi/2\) and \((1+\alpha)\pi/2\), both within \((0,\pi)\) because \(\sigma\le1\), \(\alpha,\beta>0\). It cannot be negative real. In particular \(r>0\) on the entire upper bank.

Put \(A=\arctan(y/r)\), \(B=\arctan(y/(r+1))\), \(J=\alpha A+\beta B\), and \(\theta=\arg V=\alpha\pi-J\). Initially \(0<\theta<\pi/2\), so \(r\) increases as \(t\) decreases, and on this range \(P=dy/dr=\tan\theta>0\), using \(dX/dt=1/V\). The inverse expansion gives \(y=mr+kr^2+O(r^3)\) with \(m=\tan(\alpha\pi/(1+\alpha))\), and comparison of the linear coefficient in \(P=\tan(\alpha\pi-\alpha A-\beta B)\) gives \(k=-\beta m(1+m^2)/(2+\alpha)\). Hence \(J'(0)=2\beta m/(2+\alpha)>0\), here and below taking derivatives in \(r\).

At a first possible zero of \(J'\) in this regime, write \(D_j=(r+j)^2+y^2\) and \(N_j=(r+j)P-y\), \(j=0,1\). Then \(N_1>N_0\), so \(J'=\alpha N_0/D_0+\beta N_1/D_1=0\) forces \(N_0<0<N_1\). At the zero, \(P'=0\) and \(N_j'=0\); thus
\[
J''=-2\alpha\frac{N_0}{D_0}
 \left[\frac{r+yP}{D_0}-\frac{r+1+yP}{D_1}\right]>0.
\]
Indeed the bracket numerator is \(r^2+r-y^2+yP(2r+1)>0\) by \(P>y/(r+1)\). This contradicts a first zero approached from \(J'>0\). Thus \(\theta\) is decreasing and cannot reach \(\pi/2\); neither can it first reach 0, where \(P=0\) would give \(J'<0\) by continuity of the local parameter \(r\). Every finite \(t<0\) belongs to the analytic upper inverse chart, so this continuation argument applies along the entire bank. With \(dt/dr<0\), it gives \(\operatorname{Im}a(t+i0)=d\theta/dt>0\).

At the near end the angle is \(\theta(0^-)=\alpha\pi/(1+\alpha)\). At the far end the large-\(x\) expansion shows \(\arg X(t)\to (1+\beta)\pi/(1+\sigma)\): the limiting relation \((1+\sigma)\arg X-\beta\pi=\pi\bmod 2\pi\) has exactly this one solution for \(\arg X\in[\pi/2,\pi]\). Therefore \(\theta(-\infty)=\alpha\pi/(1+\sigma)\). The left density \(\kappa_{\alpha|\beta}(ds)=\operatorname{Im}a(-s+i0)\,ds/\pi\) is positive and its exact finite mass is the difference of these angles divided by \(\pi\). By the reflected relation \(a_{\alpha|\beta}(z)=-a_{\beta|\alpha}(L-z)\) and complex conjugation, the right-bank density at \(t=L+s\) is likewise positive and equals \(\kappa_{\beta|\alpha}(ds)\). Subtract the endpoint poles \(\rho_\alpha/z+\rho_\beta/(z-L)\) and apply Cauchy's formula around the slits. The two bank differences are \(2i\) times their imaginary parts. The endpoint arcs vanish by the \(O(|z|^{-1+\epsilon})\) local remainders; the outer arc vanishes since the remainder is \(O(1/|z|)\) and the Cauchy kernel is \(O(1/|z|)\). The left cut contributes \(-\int \kappa_{\alpha|\beta}(ds)/(z+s)\); the right contributes \(+\int\kappa_{\beta|\alpha}(ds)/(L-z+s)\). This proves the stated representation with no additional entire part.

## Sector estimate

For the left term write \(w=z/(z+s)\), \(s\ge0\), \(z=x+iy\). If \(x>0\) and \(|y|\le x\), both \(w\) and \(w^2\) belong to the closed disk \(\operatorname{Re}u\ge|u|^2\). For \(w\) this follows from numerator difference \(sx\) after multiplying by \(|z+s|^2\); for \(w^2\) the analogous numerator after \(|z+s|^4\) is \(2sx|z|^2+s^2(x^2-y^2)\ge0\). By convexity, the averaged \(w\) or \(w^2\) against the normalized defect measure lies in the same disk. If \(m=\kappa_{\alpha|\beta}((0,\infty))<\rho_\alpha\) and \(u\) lies in the disk, then \(|\rho_\alpha-mu|^2\le \rho_\alpha^2\). Factoring out \(z^{-1}\) or \(-z^{-2}\) in \(p,p'\) proves \(|p|\le\rho_\alpha/|z|\), \(|p'|\le\rho_\alpha/|z|^2\), and similarly on the right.

For \(y\ge0\), the real part of \(1/(z+s)\) does not exceed \(x/|z|^2\), since \(u/(u^2+y^2)\) decreases for \(u\ge x\ge|y|\). Hence \(\operatorname{Re}p_{\alpha|\beta}\ge \ell_\alpha x/|z|^2\), where \(\ell_\alpha=\alpha/(1+\sigma)\). Also \(-\rho_\alpha y/|z|^2\le \operatorname{Im}p_{\alpha|\beta}\le0\), since \(|z+s|\ge|z|\) and \(m<\rho_\alpha\). The opposite imaginary sign applies to \(p_{\beta|\alpha}(L-z)\). Consequently the real cross term in \(|a|^2=|p_{\alpha|\beta}(z)-p_{\beta|\alpha}(L-z)|^2\) is nonnegative before subtraction, because
\[
 \operatorname{Re}\!\big(p_{\alpha|\beta}(z)
       \overline{p_{\beta|\alpha}(L-z)}\big)
 \ge \frac{\ell_\alpha\ell_\beta x(L-x)-\rho_\alpha\rho_\beta y^2}{|z|^2|L-z|^2}\ge0 .
\]
Here \(y^2\le x(L-x)/3\), and \(\ell_\alpha\ell_\beta/(\rho_\alpha\rho_\beta)=(1+\alpha)(1+\beta)/(1+\sigma)^2\ge1/(1+\sigma)\ge1/2\). Applying the resulting bound on \(|a|^2\), together with the bounds on \(|p'|\), proves the majorant for \(q=a^2-a'\); conjugation handles negative \(y\). Differentiating the convergent local inverse series yields \(q(z)\sim \rho_\alpha(1+\rho_\alpha)/z^2\) at the left endpoint and the reflected counterpart at the right, proving sharpness.

## Consequence for one proof strategy at length seven

**Obstruction to directly extending the published comparison coefficients.** In the factorized Volterra error argument of Davis's transfer §4 using Q(x)=A/x²+B/(L−x)² with A=5/16, B=14/25, the narrower right endpoint yields C0=4B+4A(3−4log 2)≈2.52426 from its exact characteristic volume bound. This constant is optimal for that unattenuated bound when u→0, v→L, d→L and the averaging starts at t=0. The argument compares a uniform relative tilted-average floor κ to C0/[9(1−C0/(3√3))]≈.545; but the adverse tilted average relative to Q tends to exactly 1/2 on approaching the right endpoint with height (L−x)/√3, by the sharp pole. Thus simply replacing symmetric coefficients by sharp asymmetric ones cannot yield this case. Not a counterexample to Stieltjes or to third-order transfer.

The analytic proof and the scope of the strategy obstruction were checked independently internally. Neither the asymmetric potential nor this barrier resolves Stieltjes positivity for either remaining length-seven endpoint profile.
