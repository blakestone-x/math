# The Ginibre typical Voronoi cell has strictly smaller area variance than the Poisson cell: Goldman's Problem 4

Blake Stone — January 1, 2027

## Abstract

We answer affirmatively the second-moment question posed by André Goldman in 2010 for the Palm-typical planar Ginibre–Voronoi and Poisson–Voronoi cells at equal intensity. The proof combines an identity for the Palm void probability of a disk tangent at the origin, the determinantal disjoint-void inequality, and a geometric reduction to elementary integrals with coordinate monotonicities. A short exact integer-arithmetic certificate rigorously bounds the resulting integral and its explicit tail; an elementary Gaussian overlap argument gives a strictly larger lower bound for the Poisson second moment. No floating-point numerical estimate is used.

## 1. Source and theorem

Goldman, *The Palm measure and the Voronoi tessellation for the Ginibre process*, Ann. Appl. Probab. 20 (2010), 90–128, DOI 10.1214/09-AAP620, arXiv:math/0610243, derives exact moment formulas for the typical Ginibre–Voronoi cell. His Problem 4 (arXiv PDF p. 32) asks whether \(\mathbb EV^2(C)\le\mathbb EV^2(C_p)\) at equal intensity. He notes the equal mean areas \(\mathbb EV(C)=\mathbb EV(C_p)=\pi\), cites Monte Carlo evidence and expressly requests a rigorous proof. His reduced Palm kernel (2) and void-moment identity (57) are the starting points here. Denote these true Palm-typical cells by \(Z_G,Z_P\), and their areas by \(A_G,A_P\). They are not the area-biased cells containing a uniformly sampled location.

**Theorem.** At common intensity \(1/\pi\),
\[
 \frac{\mathbb E A_G^2}{\pi^2}\ \le\
 \frac{1180646531928217947}{10^{18}}
 <1.181<1.198<
 \frac{1198195762545482877}{10^{18}}
 \ \le\ \frac{\mathbb E A_P^2}{\pi^2}.
 \tag{1}
\]
In particular Goldman's Problem 4 has a strict affirmative answer, and \(\operatorname{Var}A_P-\operatorname{Var}A_G>0.017\pi^2\) by equality of means. The comparison extends to every common positive intensity by common spatial dilation. The displayed numeric rationals are certified below by elementary integer interval arithmetic with a standalone replay script; no approximate integration or floating-point determinant evaluation is assumed.

## 2. Tangent disk Palm probability

Write \(D(z)=\{w:|w-z|<|z|\}\), a disk centered at \(z\) tangent at the origin. For a reduced Palm process \(Y\), membership \(z\in Z\) in the closed typical Voronoi cell means exactly that \(Y\) has no point in \(D(z)\). Tonelli yields
\[
 \mathbb E |Z|^2=\int_{\mathbb C^2}
 \Pr\{Y\cap(D(z)\cup D(w))=\varnothing\}\,dz\,dw.
 \tag{2}
\]
This is the second-moment case of Goldman's Eq. (57).

The standard infinite Ginibre process at intensity \(1/\pi\) has kernel
\[
 K(z,w)=\pi^{-1}e^{z\bar w-(|z|^2+|w|^2)/2}.
\]
Its reduced Palm process \(Y_G\) at zero has kernel (Goldman's Eq. (2))
\[
 K^0(z,w)=\pi^{-1}e^{-(|z|^2+|w|^2)/2}(e^{z\bar w}-1),
 \qquad K^0(z,z)=\pi^{-1}(1-e^{-|z|^2}).
 \tag{3}
\]
For bounded measurable sets \(E\), their determinantal void probabilities are the Fredholm determinants \(\det(I-K_E^0)\); the restricted kernel is a positive trace-class contraction. The full process has the analogous formulas. These standard facts are essential inputs and are used explicitly by Goldman.

For a disk of squared radius \(x\) in the full Ginibre process, its void probability is
\[
 Q_0(x)=\prod_{n=0}^{\infty}q_n(x),\qquad
 q_n(x)=e^{-x}S_n(x),\qquad S_n(x)=\sum_{j=0}^n x^j/j!.
 \tag{4}
\]
Indeed by stationarity center the disk at zero. The Ginibre projection is given by the whole-plane orthonormal functions \(f_n(z)=\pi^{-1/2}z^n e^{-|z|^2/2}/\sqrt{n!}\), whose restrictions to the disk are orthogonal with squared norms
\(\lambda_n(x)=1-e^{-x}S_n(x)\). These are the eigenvalues of the restricted kernel, and the void determinant gives (4).

Set \(h(x)=\Pr(Y_G\cap D(\sqrt x)=\varnothing)\), taking the positive real direction (isotropy makes the direction irrelevant). Then
\[
 h(x)=Q_0(x)\sum_{n=0}^\infty\frac{x^n}{n!S_n(x)}
     =-Q_0'(x).
 \tag{5}
\]
For verification, translate the tangent disk to be centered at zero, so the Palm point is \(z_0\) with \(|z_0|=\sqrt x\). The Ginibre kernel is translation covariant up to a gauge, which leaves these determinants invariant. In the disk \(E=B(0,\sqrt x)\) the Palm kernel is the rank-one correction at \(z_0\). The determinant lemma gives
\[
 h(x)=Q_0(x)\left(1+\langle(I-K_E)^{-1}k,k\rangle/K(z_0,z_0)\right),
 \qquad k(z)=K(z,z_0)|_E.
\]
The inverse exists because \(\sup_n\lambda_n(x)=1-e^{-x}<1\). In the normalized restricted monomial basis the squared coefficient of \(k\) is \(\lambda_n(x)|f_n(z_0)|^2\). Since their whole-plane squares sum to \(K(z_0,z_0)=1/\pi\), the factor in parentheses equals \(\sum_n e^{-x}x^n/(n!q_n(x))\). This proves the first equality in (5). Also \(q_n'(x)=-e^{-x}x^n/n!\); differentiating (4) gives the second. The product and logarithmic derivative series converge uniformly on compact \(x\)-intervals: the trace sum \(\sum_n(1-q_n(x))=x\) and the derivative ratios are bounded termwise by \(x^n/n!\). This justifies the differentiation. Formula (5) extends at zero. The function \(h\) is nonincreasing because the tangent disks \(D(\sqrt x)\) along a fixed ray are nested.

We also use the disjoint-void inequality for the reduced Palm kernel. For disjoint bounded measurable sets \(E,F\),
\[
 \Pr(Y_G\cap(E\cup F)=\varnothing)
 \le \Pr(Y_G\cap E=\varnothing)\Pr(Y_G\cap F=\varnothing)
 \le \Pr(Y_G\cap E=\varnothing)
   \exp\left(-\int_F K^0(z,z)\,dz\right).
 \tag{6}
\]
The first inequality is Fischer's block determinant inequality on the positive operator \(I-K^0_{E\cup F}\). To justify it for Fredholm determinants, compress the operator to increasing finite-dimensional subspaces respecting the decomposition into the two coordinate \(L^2\) spaces; trace-norm convergence of the kernel compressions and continuity of Fredholm determinants transfer the finite inequality. The second inequality follows from \(\det(I-K_F^0)\le e^{-\operatorname{tr}K_F^0}\), by \(\log(1-\lambda)\le-\lambda\) and the case of zero determinant. Neither comparison assumes Ginibre Palm void probabilities are pointwise less than Poisson's on the same region.

## 3. The cap and the Ginibre upper integral

Order the radii in (2) so \(r=|z|\ge s=|w|\). Put \(x=r^2\), \(y=s^2=xu\), \(0\le u\le1\); by symmetry the unsigned relative angle is \(\theta=\pi a\), \(0\le a\le1\). Use \(E=D(z)\), \(F=D(w)\setminus D(z)\) in (6), and write
\[
 I(x,u,\theta)=\frac1\pi\int_{D(w)\setminus D(z)}(1-e^{-|p|^2})\,dp.
\]
Then the normalized Ginibre upper bound is
\[
 \frac{\mathbb E A_G^2}{\pi^2}\le
 2\int_0^\infty xh(x)\int_0^1\int_0^1 e^{-I(x,u,\pi a)}\,du\,da\,dx .
 \tag{7}
\]
For the normalization: ordering radii gives factor 2, the first absolute angle \(2\pi\), relative unsigned angle factor 2, and \(r\,dr\,s\,ds=dx\,dy/4\). Dividing by \(\pi^2\), this gives \(2/\pi\) times the integral over \(x\ge y\) and \(0\le\theta\le\pi\); substituting \(dy=x\,du\), \(d\theta=\pi\,da\) proves (7).

At polar radius \(\rho\in[0,2s]\), the first disk occupies the angular interval of half-width \(A=\arccos(\rho/(2r))\) centered at direction 0, and the second one half-width \(B=\arccos(\rho/(2s))\) centered at direction \(\theta\). Since \(0\le B\le A\le\pi/2\) and \(0\le\theta\le\pi\), the length of the second interval outside the first is
\(\min(2B,\max(0,\theta+B-A))\). To see this, the smaller interval is contained when \(\theta\le A-B\), partially overlaps when \(A-B<\theta<A+B\), and is disjoint beyond. There is no additional overlap from a \(2\pi\) translate of the second interval: its extreme endpoint is at most \(3\pi/2\), while the first interval starts at least at \(-\pi/2\); only boundary contact is possible. Set \(q=\rho^2/(4s^2)\) so \(\rho\,d\rho=2y\,dq\). With
\(b(q)=\arccos\sqrt q/\pi\), the formula becomes
\[
 I(x,u,\pi a)=2xu\int_0^1 (1-e^{-4xu q})
      \min\{2b(q),\max(0,a+b(q)-b(uq))\}\,dq.
 \tag{8}
\]
For \(u=0\) this is zero. All factors are elementary functions, and the angular factor is nonnegative.

Here are the monotonicities required for one-sided integration:

* For fixed \(u,\theta\), increasing \(x\) dilates both disks and hence their cap by \(\sqrt x\). Its area element and radial intensity \(1-e^{-x|p|^2}\) are nondecreasing; therefore \(I\) increases.
* For fixed \(x,\theta\), increasing \(u\) enlarges the second tangent disk along its ray and increases the cap. For fixed \(x,u\), increasing \(\theta\in[0,\pi]\) increases the angular cap at each radius. Thus \(I\) is nondecreasing in both.
* The angular factor in (8) is nonincreasing in \(q\) at fixed \(u,a\). Both \(b(q)\) and \(b(q)-b(uq)\) are nonincreasing: for the latter the derivative is
\[
 \frac{1}{2\pi\sqrt q}\left(-\frac1{\sqrt{1-q}}+
                \frac{\sqrt u}{\sqrt{1-uq}}\right)\le0,
\]
using \(u(1-q)\le1-uq\). Endpoints follow by continuity. Taking positive part and minimum preserves monotonicity. The radial factor \(1-e^{-4xu q}\) is instead nondecreasing.

The outer tail of (7) is elementary. Discard its cap factor for \(x\ge4\); by (5) and integration by parts the contribution is at most
\(2\int_4^\infty x h(x)dx=2(4Q_0(4)+\int_4^\infty Q_0(x)dx)\).
The first three factors in (4) give
\(Q_0(x)\le e^{-3x}(1+x)(1+x+x^2/2)\).
For \(x\ge4\), a polynomial of degree \(n\) with nonnegative coefficients is at most its value at 4 times \((x/4)^n\); use \(x/4\le e^{(x-4)/4}\) and the product value 65 at 4. Hence
\[
 Q_0(x)\le65e^{-12}e^{-(9/4)(x-4)},\qquad
 2\int_4^\infty xh(x)dx\le \frac{5200}{9}e^{-12}.
 \tag{9}
\]
The exponential decay justifies integration by parts at infinity. This is less than 0.00355 by the certificate.

## 4. Poisson second moment: elementary lower bound

Under the reduced Palm law of the equal-intensity Poisson process, the other nuclei still form an independent Poisson process of intensity \(1/\pi\). Formula (2) and the Poisson void exponential thus give
\[
 \frac{\mathbb E A_P^2}{\pi^2}=\mathbb E e^{J/\pi},
 \quad J=|D(X)\cap D(Y)|,
 \tag{10}
\]
where \(X,Y\) are independent random points of density \(\pi^{-1}e^{-|z|^2}\); indeed the union area is \(\pi|X|^2+\pi|Y|^2-J\). For fixed \(z\ne0\), \(z\in D(X)\) means \(X\cdot z>|z|^2/2\). The projected Gaussian coordinate has density \(\pi^{-1/2}e^{-t^2}\), so
\[
 \mathbb E(J/\pi)=\frac1\pi\int_{\mathbb C}
 \left[\frac12\operatorname{erfc}(|z|/2)\right]^2 dz
 =2\int_0^\infty t\operatorname{erfc}(t)^2dt
 =\frac12-\frac1\pi=:\mu .
 \tag{11}
\]
The last integral follows from integration by parts: \(I_0=\int_0^\infty t\,\operatorname{erfc}(t)^2dt=(2/\sqrt\pi)\int_0^\infty t^2e^{-t^2}\operatorname{erfc}(t)dt\). Use \(t^2e^{-t^2}=\frac12e^{-t^2}-\frac12(t e^{-t^2})'\), \(\operatorname{erfc}'=-(2/\sqrt\pi)e^{-t^2}\), and \(\int_0^\infty e^{-t^2}\operatorname{erfc}(t)dt=\sqrt\pi/4\). This gives \(I_0=(2/\sqrt\pi)(\sqrt\pi/8-1/(4\sqrt\pi))=1/4-1/(2\pi)\). All boundary terms vanish by Gaussian decay. Jensen (or the elementary Taylor lower bound) gives
\[
 \frac{\mathbb E A_P^2}{\pi^2}\ge e^\mu\ge1+\mu+\mu^2/2.
 \tag{12}
\]
The certificate gives the rigorous lower rational on the right in (1).

## 5. Exact integer certificate for the compact Ginibre upper integral

The companion standalone script goldman.js implements the following one-sided bounds entirely in JavaScript BigInt integer arithmetic. It does not evaluate floating-point cosine, exponential, determinants or numerical integrals. Every sum has a certified direction. The arithmetic scale is \(Q=10^{18}\). A scaled integer lower bound \(L\) represents a value \(L/Q\) not exceeding the quantity; an upper bound is defined correspondingly. The elementary ceiling division is applied only to nonnegative numerators and positive denominators. Signed rational arithmetic is used for the exact Machin enclosure.

**Outer and inner Darboux sums.** Use \(m=32\) bins in each of \(u,a,q\in[0,1]\), and 256 bins of width \(1/64\) in \(x\in[0,4]\). The monotonicities of §3 and the decreasing \(h\) show that \(h(x)e^{-I(x,u,\pi a)}\) on an outer cell is bounded above by its value at all three lower endpoints. Integrate the remaining \(2x\) factor exactly, giving weight \((2i+1)/4096\) on the \(i\)-th bin. This bounds the compact part of (7) by
\[
 \sum_{i=0}^{255}\frac{2i+1}{4096}h(i/64)
 \frac1{m^2}\sum_{j,k=0}^{m-1}e^{-I(i/64,j/m,\pi k/m)}.
 \tag{13}
\]
At each sample use lower radial weight and lower angular length on each \(q\)-bin via their opposite monotonicities. For \(y=(i/64)(j/m)\) this gives lower bound
\[
 I_{\rm low}=\sum_{l=0}^{m-1}
 \frac{2y}{m}(1-e^{-4yl/m})
 \min\{2b((l+1)/m),
     \max(0,k/m+b((l+1)/m)-b(j(l+1)/m^2))\}.
 \tag{14}
\]
Each nonnegative summand is enclosed below in the script, then its negative exponential is enclosed above, exactly in the directions needed for (13).

**Elementary exponential and angular enclosures.** The script verifies the rational enclosure
\(\pi_-=3141592653589793238/Q\le\pi\le3141592653589793239/Q=\pi_+\)
using Machin's exact formula \(\pi=16\arctan(1/5)-4\arctan(1/239)\) and the alternating series through indices 18 and 19 as upper and lower endpoints. Signed rational additions and cross-products are exact.

The expU function is a scaled upper enclosure for \(e^{-a}\), given a nonnegative scaled lower enclosure \(A\le Qa\). It repeatedly halves \(A\) by floor until the resulting argument is at most \(Q\). With \(k\) halvings this is a lower bound for \(a/2^k\). Its positive Taylor sum through degree 18 for the exponential is accumulated with every term rounded downward, so it is a lower bound for \(\exp(a/2^k)\). The reciprocal rounded upward, then \(k\) upward-rounded squarings, give an upper bound for \(e^{-a}\), which can safely be capped at 1. No floating-point approximation or Taylor remainder size is assumed.

For angular factors the code brackets each \(b(r)=\arccos\sqrt r/\pi\) on the dyadic grid of denominator \(M=65536\). It computes integer enclosures of \(\cos^2(\pi k/M)\). The verified \(\pi\) enclosure gives bounds for the argument. The alternating cosine series through degrees 24 and 26 gives the upper and lower series bounds, respectively, obtained via outward recurrence for positive term magnitudes and interval summation. For the slightly enlarged rational argument enclosure the alternating remainder still decreases. The true cosine on this grid is nonnegative; clip interval to [0,1] and square outward. Comparing these intervals with the exact rational \(r\) gives lower and upper dyadic bounds for \(b(r)\) via binary searches: a midpoint whose cosine-squared lower bound is at least \(r\) is a valid lower angle bound, and a midpoint whose upper bound is at most \(r\) is a valid upper angle bound. The two searches retain only such valid bounds; no sign of a rounded ambiguous value is assumed. The endpoints \(r=0,1\) are exact. In (14), using the lower bracket for \(b((l+1)/m)\), upper bracket for \(b(j(l+1)/m^2)\), and exact \(k/m\), the minimum and positive part preserve a lower bound. The angular values are stored as integer numerators over \(M\). Radial weights use the expU upper exponential to form \(1-e^{-a}\) below. Combining the two factors with downward rounding computes a lower sum for \(I\), to which expU is applied once more.

**Tangent disk factor.** For each sample \(x=i/64\le4\), (5) gives
\[
 h(x)\le
 \left[\prod_{n=0}^{20}e^{-x}S_n(x)\right]
 \left[\sum_{n=0}^{20}\frac{x^n}{n!S_n(x)}
       +\frac{x^{21}}{21!}\frac1{1-x/22}\right].
 \tag{15}
\]
The omitted product factors are at most 1; the series tail is bounded by its first factorial term times the geometric bound, since \(S_n(x)\ge1\) and successive ratios for \(n\ge21\) are at most \(x/22<1\). The code builds positive terms \(x^n/n!\) and their partial sums downward and upward separately; expU gives the upper factor \(e^{-x}\). Each product is rounded upward, complementary eigenvalue upper factors can be capped at 1, and the finite ratios use numerator upper divided by denominator lower. The final factorial tail is rounded upward with the same geometric formula. This certifies the upper enclosure of \(h(x)\). The outer average and radial weights of (13) are rounded upward, then the explicit tail (9) is added using expU(12). For (12), the lower \(\pi_-\) gives a lower bound on \(\mu=1/2-1/\pi\), followed by the downward quadratic expression. This explains the direction of every nontrivial enclosure in the script.

**Replay output.** The exact script returns:
\[
\begin{array}{lr}
 \text{compact upper numerator}&1177096542568516747\\
 \text{tail upper numerator}&3549989359701200\\
 \text{total upper numerator}&1180646531928217947\\
 \text{Poisson lower numerator}&1198195762545482877
\end{array}
\]
with common denominator \(10^{18}\). It verifies the Machin enclosure and both strict comparisons against \(119/100\), and returns pass=true. The comparisons against 1.181 and 1.198 in (1) also follow immediately from the integers. Thus the exact certificate and the proved one-sided reductions establish the theorem. The source's numerical evidence is not part of the proof.

## References and scope

The exact kernel and void-moment formulas are prior work of Goldman. The present proof supplies a quantitative strict answer to his second-moment comparison by the tangent-disc Palm derivative, cap factor and rigorous one-sided integration. The result is for equal-intensity Ginibre and Poisson Palm-typical planar cells, not full area-distribution stochastic ordering, and not a claim of variance monotonicity along arbitrary thinning. The related small-area law of the thinned process does not imply this result.

- A. Goldman, *The Palm measure and the Voronoi tessellation for the Ginibre process*, Ann. Appl. Probab. 20 (2010), 90–128, DOI 10.1214/09-AAP620, https://arxiv.org/pdf/math/0610243 . Eq. (2), Eq. (57), Eqs. (58)–(59), and Problem 4 on arXiv PDF p. 32 are the direct primary antecedents.
- Standard Fischer block determinant inequality and trace-norm continuity of Fredholm determinants, used in (6).

Independent proof audit and exact certificate replay requested. The standalone script requires only exact integer arithmetic and no downloaded dependency.