# A weighted polarization inequality on the logarithmic circle

## 1. Statement

For $r\in\mathbb R$ set
$$
 f(r)=\log\coth\frac{|r|}{2},\qquad f(0)=+\infty,\qquad
 S(h)=\sum_{j\in\mathbb Z} f\big((j+1/2)h\big),\quad h>0 .
$$
Use the periodic sum $f_P(x)=\sum_{j\in\mathbb Z} f(x-jP)$ of period $P>0$.
The kernel decreases strictly on the positive axis, is strictly convex there, and decays exponentially. In particular $S$ is finite, continuous and strictly decreasing from infinity to zero.

**Theorem.** Let $x_1,\ldots,x_n$ be distinct points modulo $P$, with arbitrary positive weights $m_j$ of sum $M$. Then
$$
 \boxed{\displaystyle
  \min_{x\in\mathbb R}\sum_{j=1}^n m_j f_P(x-x_j)
        \ \le\ \frac{M}{n} S(P/n).}                              \tag{1}
$$
Equality holds precisely for equal weights at equally spaced points. In particular the optimal value is unchanged by allowing the weights to vary. For a required potential floor $A>0$ the minimum possible weight per unit length at density $\rho=n/P$ is
$$
               A\,G(\rho),\qquad G(\rho)=\frac{\rho}{S(1/\rho)}.
$$

The equal-weight conclusion follows from [Hardin, Kendall and Saff, Theorem 1](https://arxiv.org/abs/1208.5261). Indeed $f_P$ is strictly convex on $(0,P)$ by summation and symmetric under $x\mapsto P-x$, hence strictly decreasing up to $P/2$. Rescale to geodesic distance on the unit circle. Their problem sums one term per point. Replacing variable masses by repeated equal masses changes the point count entering the bound and does not imply (1) at the original $n$. Here we need the fixed-site-count inequality for arbitrary weights. The following proof is self-contained. It uses this specific kernel and makes no priority claim for the radial capacity comparison or the weighted inequality.

We prove the result by mapping a cylinder to a disk cut along radial segments. The following argument includes the needed capacity comparison for unequal angles and unequal lengths.

## 2. From a weighted set of points to a radial star

Put $H=\pi/2$. In the open strip $0<\operatorname{Im} z<H$ use the analytic function
$$
 F(z)=\exp\left[
  \frac2M\sum_{j=1}^n m_j\sum_{\ell\in\mathbb Z}
  \left(\log\tanh\frac{z-x_j-\ell P}{2}
                     -i\pi\mathbf1_{\{\ell>0\}}\right)\right].
$$
Use real representatives of the points. The logarithm has argument between $0$ and $\pi$ since the hyperbolic tangent here lies in the upper half of the unit disk. The constants make the sums locally uniformly convergent, by exponential decay at both ends. The exponent changes by $-2\pi i$ under $z\mapsto z+P$, so $F$ is single-valued on the cylinder. It takes values of modulus strictly between zero and one there. It extends continuously to both boundary circles, with zeros at the $x_j$ on the lower one.

The upper circle maps into the unit circle with winding number $-1$ as the real part increases. On the lower circle write $U(x)=\sum_j m_j f_P(x-x_j)$. Then $|F(x)|=\exp(-2U(x)/M)$. The argument is constant in each gap. Across $x_j$ it decreases by $2\pi m_j/M$. Thus the lower image is a star $K$ of $n$ radial segments, each traversed out and back. Their successive angular gaps are $2\pi m_j/M$ in cyclic order. The longest length is
$$
                    R=\exp(-2\min U/M)\in(0,1).
$$

The map $F$ is a conformal bijection of the open cylinder onto $\mathbb D\setminus K$, where $\mathbb D$ denotes the unit disk. Indeed for a point in this latter set the argument principle gives exactly one preimage, counted with multiplicity. The upper edge traversed backwards contributes one and the lower edge contributes zero. One can apply the principle on slightly smaller cylinders by uniform boundary continuity. No point of $K$ can be an interior image. Otherwise the open mapping theorem would supply a fixed compact interior neighborhood whose image contains a neighborhood of that point. Interior points approaching a lower preimage could be perturbed to have images off the star within this same neighborhood, contradicting the count of one.

## 3. The equal star and its angular energy

Consider $n$ equally spaced segments of length $R$, starting with one along the positive real axis. A harmonic function $u$ on the cut disk, continuous on the closed disk, equal to zero on the star and one on the circle, has
$$
 |\nabla u(z)|^2
 =\frac{C |z|^{n-2}}{|z^n-R^n|\,|z^n-R^{-n}|},\qquad C>0.     \tag{2}
$$
For a direct derivation put $r=R^n$. On the disk slit along $[0,r]$ take the real part of a primitive of
$$
       \frac{i\,dw}{\sqrt{w(w-r)(w-1/r)}} .
$$
The square root has a single-valued branch there since a loop around the slit encloses two simple zeros. Choose it so the differential is positive on $(r,1)$. It is purely imaginary along the slit on either side and along the unit circle, using
$w(w-r)(w-1/r)=w^2(2\cos\theta-r-1/r)$ there for $w=e^{i\theta}$. The period around the slit is purely imaginary by shrinking a contour to its two sides. Both endpoint singularities are integrable. The real primitive therefore extends continuously with one constant on the slit and another on the unit circle. Subtract the former and divide by the positive difference. Composition with $w=z^n$ gives $u$ and (2). The energy is finite, including at zero and the tips. The maximum principle gives uniqueness, hence reflection and rotation symmetry.

Let $P_0>0$ be uniquely determined by
$$
                 R=\exp\big(-2 S(P_0/n)/n\big).
$$
The equal-weight lattice of period $P_0$ maps under Section 2 to this equal star up to rotation. Indeed its potential is $(M/n) f_{P_0/n}$ and strict convexity and symmetry give the gap minima at the midpoints. Pulling $u$ back to that cylinder gives the harmonic function $\operatorname{Im} z/H$ by its boundary values. Conformal invariance of the Dirichlet integral, or simply the chain rule and change of variables, gives
$$
                     \int_{\mathbb D}|\nabla u|^2=P_0/H.        \tag{3}
$$
All area integrals here ignore curves of area zero.

For each fixed radius $0<t<1$, $t\ne R$, the energy density
$E_t(\theta)=|\nabla u(t e^{i\theta})|^2$ is strictly decreasing for $0<\theta<\pi/n$ by (2), since both denominator factors increase there. Its angular derivative contribution vanishes at the midpoint $\pi/n$ by symmetry, so $E_t(\pi/n)$ is just the squared radial derivative there.

## 4. Folding the harmonic function

Return to the actual star $K$ of Section 2 and let $d(\theta)$ be circular distance to its nearest ray direction. Put
$$
             v(t e^{i\theta})
                 =u\big(t e^{i\min\{d(\theta),\pi/n\}}\big).
$$
This is continuous, equals one on the unit circle and vanishes on all rays through length $R$, including $K$. In an angular gap of length $\beta$ its angular integral of squared gradient at radius $t$ is
$$
          B_t(\beta)=2\int_0^{\beta/2} E_t(\min\{s,\pi/n\})\,ds .
$$
Indeed the angle map has slope $\pm1$ where it is not truncated and is constant elsewhere. At the truncation value the entire gradient energy of $u$ is radial. The preceding monotonicity shows $B_t$ is concave and strictly concave up to $2\pi/n$. Since the $n$ gaps sum to $2\pi$, Jensen's inequality and radial integration give
$$
               \int_{\mathbb D}|\nabla v|^2
                 \ \le\ \int_{\mathbb D}|\nabla u|^2=P_0/H,     \tag{4}
$$
strictly unless all gaps are equal.

On the original cylinder $v\circ F$ runs from zero to one on every vertical line. Cauchy–Schwarz in the vertical direction therefore yields
$$
                 P/H\le\int_{\mathbb D\setminus K}|\nabla v|^2.
$$
For precision one may first apply this on closed substrips away from the two boundaries and then pass to the limit by continuity. The folded function is piecewise smooth and locally Lipschitz off zero and the finite set of extended tips. The finitely many vertical lines meeting preimages of those tips may be ignored. Change of variables is valid away from the finitely many fold curves and their preimages. Equality requires $v\circ F=\operatorname{Im} z/H$, by the equality condition for vertical derivatives and continuity. Equivalently, on almost every full vertical line the derivative has finite squared integral, so integrating it to the boundary is justified by Cauchy–Schwarz.

Thus $P\le P_0$ and
$$
                 \min U=\frac{M}{n} S(P_0/n)
                           \le \frac{M}{n} S(P/n),
$$
proving (1). In equality all angular gaps coincide, so all weights are equal. No shortened segment can occur since its extension would give an interior zero of $v\circ F$. After a rotation the star is then the equal star and $v=u$. Composing $F$ with the inverse of the equal-lattice map of period $P=P_0$ preserves the strip height by the formula for $u$ in Section 3. A holomorphic map preserving the imaginary coordinate is a real translation in local strip coordinates. Hence the points, given by the lower boundary zeros, form a translate of the lattice. Conversely the lattice attains the bound.

## 5. Strict convexity of the density cost

The function $G(\rho)=\rho/S(1/\rho)$ is smooth, strictly decreasing and strictly convex for positive densities. Its endpoint behavior is
$$
 \begin{aligned}
   G(\rho)&\sim \tfrac14\rho\,e^{1/(2\rho)}
                         &&(\rho\downarrow0),\\
   G(\rho)&=\frac{2}{\pi^2}+\frac{4\log2}{\pi^4\rho}
                  +o(1/\rho) &&(\rho\to\infty).
 \end{aligned}                                                   \tag{5}
$$
The first follows by retaining the two nearest terms of $S$.

For a self-contained derivation of the curvature use a single point per period $h$. Put
$$
 R=e^{-2S(h)},\qquad m=1-R^2,\qquad
 \mathcal K(m)=\int_0^{\pi/2}\frac{d\theta}{\sqrt{1-m\sin^2\theta}} .
$$
The map of Section 2 and the differential of Section 3 give
$$
                       h=2\pi\,\frac{\mathcal K(1-m)}{\mathcal K(m)}.       \tag{6}
$$
Indeed the real change from the tip $R$ to the circle for the unnormalized primitive is
$$
 J=\int_R^1\frac{dw}{\sqrt{w(w-R)(R^{-1}-w)}}=\sqrt R\,\mathcal K(m).
$$
Inversion $w\mapsto1/w$ doubles the integral on extending to $R^{-1}$, then set $w=R^{-1}(1-m\sin^2\theta)$. The absolute imaginary period around the slit is
$$
 T=2\int_0^R\frac{dw}{\sqrt{w(R-w)(R^{-1}-w)}}=4\sqrt R\,\mathcal K(1-m)
$$
by $w=R\sin^2\theta$. Pulled back to the strip the real part is $J\operatorname{Im} z/H$ up to a constant. The absolute period of its conjugate is therefore $Jh/H$, giving (6).

For $s\downarrow0$ one has
$$
                    \mathcal K(1-s)=\log(4/\sqrt{s})+o(1).
$$
To see the constant put $x=\cos\theta$. Subtract the integral of $(s+x^2)^{-1/2}$ on $[0,1]$. Replacing $s+(1-s)x^2$ by $s+x^2$ in the original denominator costs $O(s\log(1/s))$ by relative comparison, since the integral is $O(\log(1/s))$ by splitting at $1/2$. The remaining difference tends by domination to $\int_0^1((1-x^2)^{-1/2}-1)\,dx/x=\log 2$. As $m\uparrow1$, (6) now gives
$S(h)=\pi^2/(2h)-\log2+o(1)$, proving the second part of (5).

Binomial expansion gives
$$
       \mathcal K(m)=\frac{\pi}{2}\sum_{j\ge0} a_j m^j,\qquad
       a_j=\left(\binom{2j}{j}4^{-j}\right)^2.
$$
By the coefficient recurrence it solves
$m(1-m)y''+(1-2m)y'-y/4=0$, as does $\mathcal K(1-m)$. Their Wronskian is a constant divided by $m(1-m)$. The asymptotic $h\sim-2\log m$ as $m\downarrow0$ in (6) fixes the constant in the derivative of the ratio. Explicitly,
$$
       \frac{dh}{dm}=-\frac{\pi^2}{2m(1-m)\mathcal K(m)^2},
       \qquad \frac{d}{dh}\frac1{S(h)}
          =\frac{m\mathcal K(m)^2}{2\pi^2 S(h)^2}.                \tag{7}
$$
The rightmost expression is strictly decreasing in $m$. Indeed with $4S(h)=-\log(1-m)$ the quantity $\sqrt m\,\mathcal K(m)/S(h)$ is $4/\sqrt m$ times the ratio of $\mathcal K(m)$ to $\sum_{j\ge0}m^j/(j+1)$. The coefficient ratios are proportional to $(j+1)a_j$, strictly decreasing since $(j+2)(j+1/2)^2<(j+1)^3$. A ratio of positive series with decreasing coefficient ratios is decreasing on the positive convergence interval, by cross multiplication of the derivative and pairing terms of opposite index order.

Thus $D(h)=1/S(h)$ has $D''(h)>0$. Since $G(\rho)=\rho D(1/\rho)$ we have $G''(\rho)=D''(1/\rho)/\rho^3>0$. The finite limit in (5) forces $G'(\rho)<0$ everywhere. In particular $-G'$ decreases continuously from infinity to zero.

This is an AI-assisted mathematical derivation for independent review.
