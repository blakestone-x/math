# Sharp terminal-anchor sensitivity for the nonlinear homogeneous transfer law

Let \(g\ge2\) be an integer, \(a,b>-1\), \(d=g+a\), \(I_0=1/(b+1)\), and
\[
 I_n=\int_{0<x_0<\cdots<x_n<1} x_n^b
       \prod_{i=0}^{n-1}\frac{x_i^a(x_{i+1}-x_i)^{g-1}}{(g-1)!}\,d\mathbf x
       \quad (n\ge1).
\]
Put \(U=(g/d)^g\) and \(R_n=(gn+1)!\, I_n/(I_0 U^n)\). Thus \(R_0=1\), and the question whether \(R\) is Stieltjes is equivalent to that for the unscaled factorial-normalized sequence. If \(a<0\) there is never a Stieltjes law. If \(a=0\), or if \(a>0\) and either \(g=2\) or \(a<g/(g-2)\), there is a Stieltjes law exactly when \(b\le a\). At the critical value \(a=g/(g-2)\) for \(g\ge3\), the exact threshold is instead \(b\le a+1\). For every \(a\ge0\), \(b\le a\) remains sufficient without an upper bound on \(a\); for \(g\ge3\) and \(a\ge g/(g-2)\), all \(b\le a+1\) are sufficient. The tied case \(b=a\) is a positive all-anchor transfer law for the pure nonlinear beta weight \(x^a\) on the full interval, for every \(a\ge0\) and every \(g\ge2\).

## Beta product on the tied ray

For the transfer \(T F(x)=x^a\int_0^x (x-y)^{g-1}F(y)\,dy/(g-1)!\), beta integration sends \(y^z\) to
\[
 \frac{x^{z+d}}{\prod_{j=1}^g(z+j)}.
\]
Start from \(x^a\); after \(n\) steps replace the terminal \(x^a\) by \(x^b\), then integrate up to 1. Thus, with \((u)_n=u(u+1)\cdots(u+n-1)\),
\[
 I_n=\frac{1}{(dn+b+1)d^{gn}\prod_{j=1}^g ((a+j)/d)_n}.
\]
The same expression also holds at \(n=0\). Set \(r_0=(a+1)/d\), \(r=(b+1)/d\). Multiplying by the factorial and cancelling the \(r_0\) denominator factor against \(1/(dn+a+1)\) in the tied case gives
\[
 R_n(a,a)=
 \frac{\prod_{j=2}^{g+1}(j/g)_n}
 { (1+r_0)_n\prod_{j=2}^g ((a+j)/d)_n},\qquad
 R_n(a,b)=\frac r{r_0}\frac{n+r_0}{n+r}R_n(a,a).
\]
The paired denominator parameters for numerator \(j/g\), \(2\le j\le g\), are \((a+j)/d\); for \((g+1)/g\) use \(1+r_0\). Every difference is nonnegative for \(a\ge0\), since \((a+j)/d-j/g=a(g-j)/(gd)\), and \(r_0-1/g=a(g-1)/(gd)\). Thus the tied law is the product of independent \(\operatorname{Beta}(A,B-A)\) variables with those paired shifts \(A,B\), with the convention a pair \(A=B\) gives the constant 1. Its support is contained in \([0,1]\), and for \(a>0\) its law charges every open subinterval of \((0,1)\). Each factor's density is positive in the interior if nondegenerate. For \(b\le a\), the multiplier is itself the moment transform of the probability measure
\[
 (r/r_0)\delta_1+(1-r/r_0)\operatorname{Beta}(r,1).
\]
Products of independent variables give the claimed law. If \(a<0\), the standard gamma ratio asymptotic gives \(R_n(a,b)\asymp n^{-(g-1)a/(2d)}\), since corresponding paired differences sum to \((g-1)a/(2d)\) and the multiplier tends to the positive constant \(r/r_0\). Thus \(R_n^{1/n}\to1\) but \(R_n\to\infty\); any Stieltjes law would be supported on \([0,1]\) by the root limit, impossible for a probability law there.

## A vanishing negative moment excludes upward terminal tilts

Suppose \(a\ge0,\ b>a\), and \(r_0<2/g\) (true in exactly the stated sufficient range of this necessity argument). Write \(X\) for the tied product above, \(Z\) for an independent \(\operatorname{Beta}(r,1)\), and \(\mathcal L\) for probability distribution. The *difference* of the same measures
\[
 \mu=(r/r_0)\mathcal L(X)+(1-r/r_0)\mathcal L(XZ)
\]
is a finite signed representing measure for \(R_n(a,b)\) on \([0,1]\). Here \(X,Z>0\) almost surely and \(\mathbb E X^{-r_0}<\infty\) because the least beta first parameter is \(2/g\), or all factors are constant when \(a=0\). Also \(\mathbb E Z^{-r_0}=r/(r-r_0)\). Both components are integrable against \(x^{-r_0}\); their signed total is
\[
 \int_{(0,1]}x^{-r_0}\,d\mu
 =\mathbb E X^{-r_0}\left[\frac r{r_0}
       +(1-r/r_0)\frac r{r-r_0}\right]=0.
\]
No probability measure on \((0,1]\) has zero integral of the strictly positive function \(x^{-r_0}\). On the other hand any positive Stieltjes law with these bounded moments has support in \([0,1]\), and equality of polynomial moments on that compact interval makes the finite signed representing measure unique by polynomial density. This rules out a Stieltjes law.

This argument also forces a finite elementary certificate: some \(k\ge1\) satisfies \(\sum_{j=0}^k(-1)^j\binom kj R_j(a,b)<0\). Otherwise all terms of the binomial series for \(x^{-r_0}=\sum_{k\ge0}(r_0)_k (1-x)^k/k!\) would have nonnegative signed integral and the zeroth term would contribute 1. Interchanging summation and signed integration is valid by integrability against the total variation measure proved above. For \(0<a<g/(g-2)\) (or any \(a>0\) at \(g=2\)), every fixed finite collection of ordinary and shifted Hankel forms remains positive definite for \(b>a\) sufficiently close to \(a\), since the tied law has interval support and the moments depend continuously on \(b\). For each such upward tilt some order fails, however. Thus finite-order continuity by itself cannot give an all-orders neighborhood in the exponent direction even for this homogeneous all-anchor model.

## At the first resonance the sharp threshold jumps

Let \(g\ge3\), \(a=g/(g-2)\), so \(r_0=A=2/g\). The first tied beta factor has denominator parameter \(D=(a+2)/d\) with \(A<D<3/g\), since \(D=(3g-4)/(g(g-1))\). With \(r\ge A\), combining the tilt and the first beta factor gives exactly
\[
 \frac{(A+1)_n(r)_n}{(D)_n(r+1)_n}.
\]
For \(A\le r\le D\), pair \(A+1\) with \(r+1\) and \(r\) with \(D\); both ratios are beta moments. This establishes positivity in the extra range \(a\le b\le a+1\).

For \(r>D\), consider the same signed representation but first combine the signed tilt with only that first beta factor. In the log coordinate \(y=-\log x>0\), its original beta density is
\[
 f(y)=C e^{-Ay}(1-e^{-y})^{D-A-1},
 \qquad C>0.
\]
Write it as \(C e^{-Ay}+g_1(y)\), where \(g_1\) is integrable near zero and \(g_1(y)=O(e^{-(A+1)y})\) for \(y\ge1\). The combined signed log-density is
\[
 (r/A) f(y)+(1-r/A)(f*(r e^{-r(\cdot)}))(y).
\]
The terms proportional to \(e^{-Ay}\) cancel exactly, by explicitly convolving \(Ce^{-Ay}\) with the exponential density. The remaining contribution of that exponential is \(O(e^{-ry})\); convolution of \(g_1\) with the other exponential is \(O((1+y)e^{-\min(r,A+1)y})\), by splitting at 1 and integrating the exponential bound thereafter. Thus the signed density is integrable against \(e^{Dy}\). All other tied beta factors have first parameters at least \(3/g>D\), or are degenerate at 1, so the full convolution is also integrable at \(D\) in total variation. Its Laplace transform agrees, for positive real \(s\), with a positive constant times
\[
 \frac{\Gamma(s+A+1)\Gamma(s+r)}
      {\Gamma(s+D)\Gamma(s+r+1)}
\]
times the transforms of the other factors. This identity continues up to \(s=-D\) by analyticity on an open neighborhood of that point: the proved exponential bounds give one for the density transform, and the gamma ratio has its only possible singularities strictly to the left there. At \(s=-D\) the first denominator gamma gives a zero, while \(A+1>D\) and \(r>D\) keep both numerator gamma factors finite. Hence the signed full law again has a finite negative moment equal to zero. Compact uniqueness rules out a positive law in this range; the same binomial argument gives a finite Hausdorff failure. This resonance alone does not settle larger \(a\).


The same positivity extension \(a\le b\le a+1\) holds **above** resonance, though necessity is not proved there. For \(a\ge g/(g-2)\), put \(A=2/g\), \(D=(a+2)/d\). Then \(r_0\ge A\), and split the multiplier, ignoring its positive constant prefactor, as
\[
 \frac{n+r_0}{n+r}=\frac{n+A}{n+r}+\frac{r_0-A}{n+r}.
\]
The first summand times the first beta ratio is
\[
 \frac{A}{r}\frac{(A+1)_n(r)_n}{(r+1)_n(D)_n},
\]
positive since \(A\le r\le D\). The second summand times the first beta ratio is also a positive transform, using the positive transform of \(1/(n+r)\) and the original beta factor. The prefactor restores mass one. Thus \(g/(g-2)\) is the exact shared exponent threshold for the existence of a one-sided open interval of positive upward terminal tilts. At \(g=2\) the preceding necessity argument excludes every upward tilt.

## For sufficiently large shared exponent, every terminal exponent is allowed

If \(g\ge5\) and
\[
 a\ge\max\left\{g(g-2),\,\frac{2g^2}{g^2-5g+2}\right\},
\]
then every \(b>-1\) gives a positive law. This says \(a\ge25\) for gap five and \(a\ge g(g-2)\) for gaps at least six. These are sufficient thresholds, not asserted optimal.

Use the tied factors with indices \(j=2,\ldots,g-1\). Their first beta parameters are \(p_j=j/g\le r_0\), and their second parameters \(\beta_j=a(g-j)/(g(g+a))\) are in \((0,1)\). Their sum \(S=a(g-2)(g-1)/(2g(g+a))\) is at least one by the second bound on \(a\). Let \(f\) be the density of the sum of their negative logarithms. The density of each summand at \(y>0\) is a positive constant times \(e^{-p_jy}(1-e^{-y})^{\beta_j-1}\). In the convolution put \(y_j=y\,t_j\) with \(\sum_j t_j=1\). Then \(e^{r_0 y}f(y)\), up to a constant, is \(y^{S-1}\) times the simplex integral of
\[
 \prod_j t_j^{\beta_j-1}
 \exp\!\left(y\sum_j(r_0-p_j)t_j\right)
 \prod_j\left(\frac{1-e^{-yt_j}}{yt_j}\right)^{\beta_j-1}.
\]
For fixed interior \((t_j)\) every factor depending on \(y\) is nondecreasing: \(S\ge1\), \(r_0\ge p_j\), and \(z\mapsto (1-e^{-z})/z\) is decreasing. The integrals are finite for each positive \(y\) since all \(\beta_j>0\). Therefore \(f(y-z)\le e^{r_0z} f(y)\) for \(0<z<y\).

For \(r>r_0\) the signed terminal tilt applied to this subproduct has log density
\[
 \frac r{r_0}\left[f(y)-(r-r_0)\int_0^y f(y-z)e^{-rz}\,dz\right]
 \ \ge\ \frac r{r_0} f(y)e^{-(r-r_0)y}\ \ge0.
\]
Its total mass is one by the normalization of the two signed terms. Independently multiply by the remaining tied beta factors. For \(r\le r_0\) the earlier positive tilt already applies. Nothing here settles arbitrary terminal exponents for gap four or the two-sided beta law.

## Comparison with fixed and one-free anchoring

With both endpoints fixed at \(0,1\), internal weights \(x^a\), and the same gap kernels, write \(K_n(1)\) for the chain integral over \(n\) internal variables and \(K_0(y)=y^{g-1}/(g-1)!\). The recursion is \(K_n(y)=\int_0^y (y-x)^{g-1}x^a K_{n-1}(x)\,dx/(g-1)!\), so
\[
 K_n(y)=\frac{y^{dn+g-1}}{(g-1)!d^{gn}\prod_{i=0}^{g-1}(1+i/d)_n}.
\]
At scale \(U\), the natural normalized fixed-endpoint moments are therefore
\[
 \frac{(gn+g-1)!\,K_n(1)}{U^n}
 =\prod_{i=0}^{g-1}\frac{(1+i/g)_n}{(1+i/d)_n}.
\]
This is a beta-product law for \(-1<a\le0\); for \(a>0\) the ratio grows like a positive constant times \(n^{(g-1)a/(2d)}\), so the same support argument rules out a law. If instead the right endpoint is integrated against \(y^B\) with \(B>-g\), the normalization that is constant for homogeneous \(a=B=0\) uses \((gn+g)!\) and divides by its value at \(n=0\). Relative to the fixed version its normalized ratio is multiplied by \((gn+g)/g\) times \((g+B)/(dn+g+B)\). That factor tends to the positive constant \((g+B)/d\). Hence the one-free-anchor normalization also never has a Stieltjes law for \(a>0\), regardless of \(B\). This last obstruction is a statement about the singular pure-power interval; it is not a claim about arbitrary interior physical windows.

## Prior art and scope

[BKS Part II, Proposition 5.2](https://arxiv.org/html/2611.12829v1) already gives the raw law for genuine overlap-one patterns with an extreme endpoint. No raw counting result or factorial normalization is inferred from the present all-anchor theorem. [Davis](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/from-zero/) uses a different fixed-boundary kernel and proves raw positivity in a range of long patterns. Repository [4185](../free-anchor-normalizations-4185/two-free-homogeneous.md) treats the **two-free physical anchor** homogeneous normalization with \(n+2\) anchors, terminal weight one, factorial \((g(n+1)+1)!\), and a sharp left-weight threshold; its separate one-free note supplies the positive-\(a\) kernel recursion and particular interior counterexamples. Our \(n+1\) all-anchor model uses \((gn+1)!\), consistent with the normalized transfer in [4197](../variable-cone-4197/theorem.md). [4173](../fixed-anchor-compact-obstruction-4173/theorem.md) rules out the fixed-anchor law for certain strictly positive concave weights on interior intervals; the present exact singular-power formula gives both signs and independent beta laws in the opposite sign. Ordinary beta law and gamma asymptotics are classical. No claim is made for the general two-sided nonlinear beta weight \(x^a(1-x)^b\), all interior intervals, or BKS Conjecture 10.6.

## Reproduction

Run `node check.cjs` after saving the companion checker there: 4,680 exact all-anchor comparisons of iterated beta integration against the normalized product formula; 780 fixed-anchor comparisons; 5,525 exact near/above-resonance decompositions; seven finite Hausdorff witnesses. In particular for g=4, (a,b)=(1,3/2) and (2,4) both first fail the zeroth-index Hausdorff difference at k=11 in the replay. These checks support the analytic proof but are not proof dependencies.

**Independent internal audit.** The beta factorization, subcritical negative moment, critical exponential cancellation and fixed-anchor scaling were reconstructed independently. A separate referee audited the large-shape convolution monotonicity and density domination; the checker also exercises 18 high-shape configurations and 8,640 exact finite differences. Finite checks do not establish positivity at all orders. No external peer review.
