# All resonances are inside the normalized unit circle

For the optimal profile of any scalar order $n\ge2$ with zero mean and $\sqrt3\sigma=1$, every zero of the spectral factor $\Delta$ has modulus strictly less than one. Moreover,

* The unique positive point of half transmission satisfies $x_{1/2}<1$.
* At matching indices from the positive edge, the inner perfect transmission point $a_j$ and the outer perfect rejection point $b_j$ obey $a_j b_j>1$.
* The phase obeys the strict reciprocal inequalities
$$
 t'(x)>x^{-2} t'(1/x),\qquad -t(x)>t(1/x),\qquad 0<x<1.
$$

Use the [pole map](pole-map.md) $G$, with $U=\operatorname{Im}G$. We prove that $U$ is negative on the exterior of the unit circle in the upper half-plane, including the semicircle itself. The location of the poles then follows from the exact indexing by real values of $G$.

## 1. A strict bound across the transition

Set $a=\sqrt{1-\kappa}$, $b=\sqrt{1+\kappa}$ and consider $a<x<b$. In this interval write
$$
 \xi=(x^2-1)/\kappa,\quad S=\kappa\Psi(x),\quad
 A(u)=K(1-u^2),\quad
 J(\xi)=\frac2\pi\int_0^1\frac{A(u)}{1+\xi u}\,du .
$$
We claim $S<J(\xi)$ strictly. The exact identity (10) of the [real-axis estimates](roots.md) reads
$$
 \frac\pi2(S-J(\xi))=
 -\int_0^\kappa\frac{A(u)}{1+\xi u}\,du
 +\frac\kappa x\left[(n-1)I(x)-
 \int_\kappa^1\frac{A(u)}{u(\chi(u)+x)}\,du\right],
$$
where $\chi(u)=\sqrt{1-\kappa/u}$ and
$$
 I(x)=\int_0^\infty\frac{v^2}{v^2+x^2}
   K\left(\frac{\kappa^2}{(1+v^2)^2}\right)\frac{dv}{1+v^2}.
$$
Let $\mathcal B$ be the same integral without $v^2/(v^2+x^2)$. The latter factor increases in $v$, while the elliptic factor decreases. Nonpositive covariance under the measure proportional to $dv/(1+v^2)$ therefore gives
$$
 I(x)\le\mathcal B\frac{2}{\pi}\int_0^\infty
 \frac{v^2\,dv}{(v^2+x^2)(1+v^2)}=\frac{\mathcal B}{1+x}.
$$
Use $(n-1)\mathcal B=\int_\kappa^1 A(u)\,du/(u\chi(u))$ and substitute $v=\chi(u)$, as in the real-axis estimates. We obtain
$$
 \begin{aligned}
 \frac\pi2(S-J(\xi))
 &\le -\int_0^\kappa\frac{A(u)}{1+\xi u}\,du
 +\frac{2\kappa}{1+x}\int_0^a
 \frac{A(\kappa/(1-v^2))}{(1+v)(v+x)}\,dv\\
 &\le \kappa A(\kappa)\left[
 -\frac{2\log x}{x^2-1}
 +\frac{2}{1+x}\int_0^1\frac{dv}{(1+v)(v+x)}\right]\\
 &=-2\kappa A(\kappa)\frac{\log((1+x)/2)}{x^2-1}<0.
 \end{aligned}
$$
The second inequality uses decrease of $A$. At $x=1$ take continuous limits. In particular $S<J(0)=\pi/2$ at $x=1$, so $Q(1)<P(1)$ and $x_{1/2}<1$ by the strictly increasing ratio $P/Q$ on the transition interval.

## 2. An odd majorant in the variable $x^2-1$

For $u>0$ define
$$
 H(u)=
 \begin{cases}
 \displaystyle\frac{K(1-r)[K(r)-J(\sqrt r)]}
 {2[K(r)^2+K(1-r)^2]},\quad r=u^2/\kappa^2, & 0<u<\kappa,\\
 0,& u=\kappa,\\
 \displaystyle\frac{K(1-\kappa^2/u^2)}{2K(\kappa^2/u^2)},&u>\kappa.
 \end{cases}
$$
For all positive $x\ne1$,
$$
 U(x)\le-\operatorname{sgn}(x^2-1)H(|x^2-1|).
 \tag{1}
$$
Indeed outside the transition these are the boundary values of the pole map. Inside it, (1) of the pole map gives
$$
 U(x)=\frac{K(1-\xi^2)[S-K(\xi^2)]}
 {2[K(\xi^2)^2+K(1-\xi^2)^2]} .
$$
Apply the strict bound just proved and $J(\xi)+J(-\xi)=2K(\xi^2)$ from the real-axis estimates. Since $J$ is decreasing, $0<H(u)\le1/4$ for $0<u<\kappa$, using $2AB\le A^2+B^2$ for positive $A,B$. Beyond $\kappa$ the function $H$ increases strictly. The height theorem gives $\kappa\le4\sqrt2/9<1/\sqrt2$, so $H(1)>1/2$. Consequently
$$
 H(u)<H(1)\quad(0<u<1),\qquad H(u)>H(1)\quad(u>1).
 \tag{2}
$$

## 3. Harmonic measure on the semicircle

Reflect the pole map across the imaginary axis using its constant real part there, so $U$ extends evenly under $z\mapsto-\bar z$ throughout the upper half-plane. The function is harmonic, continuous up to the real line and grows at most logarithmically by (2) of the pole map. Thus it is the Poisson integral of its boundary values. For completeness the Poisson integral has the same growth, by substituting the integration variable $x=\operatorname{Re}z+v\operatorname{Im}z$ and using integrability of $\log(2+|v|)/(1+v^2)$. The difference has zero boundary values and extends by odd reflection to an entire harmonic function of logarithmic growth. The interior gradient estimate makes it constant, hence zero.

Take $|z|=1$ and $y=\operatorname{Im}z>0$. Combining the two half-lines and substituting $t=x^2-1$ gives
$$
 \pi U(z)=\int_{-1}^\infty U(\sqrt{1+t})L_y(t)\,dt,
 \qquad
 L_y(t)=\frac{y(2+t)}{\sqrt{1+t}\,[t^2+4y^2(1+t)]}.
$$
The measure has equal masses on $(-1,0)$ and $(0,\infty)$. Indeed in $x>0$ the density is $2y(1+x^2)/[(x^2-1)^2+4y^2 x^2]$ and is preserved by $x\mapsto1/x$. Also $L_y(-u)>L_y(u)$ for $0<u<1$, since $(2-u)^2/(1-u)=4+u^2/(1-u)>4+u^2/(1+u)$ and the remaining denominator is smaller at $-u$.

Applying (1), then (2), proves
$$
 \begin{aligned}
 \pi U(z)&\le\int_0^1 H(u)[L_y(-u)-L_y(u)]\,du
             -\int_1^\infty H(u)L_y(u)\,du\\
 &<H(1)\left[\int_{-1}^0L_y(t)dt-\int_0^\infty L_y(t)dt\right]=0.
 \end{aligned}
$$
On the exterior real boundary $|x|>1$, (1) gives $U(x)\le0$. At infinity $U$ tends to minus infinity uniformly. By the maximum principle $U$ is strictly negative in the open exterior upper half-plane and the semicircle inequality is strict as well. All integer preimages in the pole map are therefore strictly inside the circle.

## 4. Comparison on reciprocal radii

For each upper root $z_j=c_j+i d_j$ of $\Delta^\#$ the Blaschke product phase derivative has the summand $2d_j/|x-z_j|^2$. In the difference between $t'(x)$ and $x^{-2}t'(1/x)$ its contribution is
$$
 \frac{2 d_j(1-x^2)(1-|z_j|^2)}{|x-z_j|^2|1-x z_j|^2}>0
 \qquad(0<x<1).
$$
Integrate from $x$ to one, using $t(1)=0$. This proves both reciprocal phase inequalities. At $t(a_j)=-j\pi$ it gives $t(1/a_j)<j\pi=t(b_j)$, whence $a_j b_j>1$ by strict increase.

Since $-t(0)-t(+\infty)=\pi$ and the derivative comparison is strict, we in fact have
$$
 0<-t(x)-t(1/x)<\pi\qquad(0<x<1).
$$
At $x=1/b_j$ this gives $j\pi<-t(1/b_j)<(j+1)\pi$. Thus the two lists strictly interlace after inversion,
$$
 1>a_1>1/b_1>a_2>1/b_2>\cdots>1/b_{m-1}>a_m>0,
 \qquad m=\lfloor n/2\rfloor .
$$

## 5. A tridiagonal representation

The interlacing gives a real positive representation of the optimal polynomial pair. Put $X=x^2$, $\delta=n-2m$ and $C=Q(0)>0$. There is a unique real symmetric tridiagonal $m\times m$ matrix $J_0$ with positive subdiagonal such that
$$
 P(x)=x^\delta\det(XI-J_0),\qquad
 Q(x)=C\det(I-XJ_1),
$$
where $J_1$ deletes the first row and column of $J_0$, using the empty determinant one at $m=1$. Moreover
$$
 0\prec J_0\prec I,\qquad J_0+C e_1 e_1^{\mathsf T}\prec I.
$$

Indeed set $p(X)=\prod_{j=1}^m(X-a_j^2)$ and $q(X)=\prod_{j=1}^{m-1}(X-b_j^{-2})$. Then $q/p$ is a sum of simple fractions $c_j/(X-a_j^2)$ with $c_j=q(a_j^2)/p'(a_j^2)>0$ by interlacing and $\sum_j c_j=1$ by the leading terms. In the space of functions on $\{a_j^2\}$ with these weights, orthonormalize $1,X,\ldots,X^{m-1}$ with positive leading coefficients. Multiplication by $X$ has the stated tridiagonal form in this basis, by symmetry and degrees. Its first diagonal resolvent entry is $q/p$, so the characteristic polynomials of the whole matrix and the stated minor are $p,q$ by Cramer's rule. Conversely the positive subdiagonal forces precisely this basis by orthonormalization of the powers applied to $e_1$, proving uniqueness. The determinant formulas follow by reversing $q$ and using the normalization at zero. The eigenvalues of $J_0$ lie in $(0,1)$, and $Q(1)<P(1)$ gives $C e_1^{\mathsf T}(I-J_0)^{-1}e_1<1$, equivalent to the last inequality by a rank-one congruence. This gives an algebraic parametrization. No assertion of a particular hardware realization is needed.

## 6. The limiting Jacobi coefficients

For each fixed position the entries of $J_0$ converge as $n\to\infty$. One power series specifies all these limits. Write $h_k=\sum_{j=0}^{k-1}(2j+1)^{-1}$. For $|z|<1$,
$$
 \boxed{\displaystyle
 e_1^{\mathsf T}(I-zJ_0)^{-1} e_1\longrightarrow
 \exp\!\left(\frac4{\pi^2}\sum_{k\ge1}\frac{h_k z^k}{k^2}\right).}
 \tag{3}
$$
The convergence is locally uniform. In particular the first diagonal entry tends to $4/\pi^2$ and the first off-diagonal to $\sqrt{4/(3\pi^2)-8/\pi^4}$.

To prove this, put
$$
 D_n(x)=\#\{j:a_j>x\}-\#\{j:1/b_j>x\}\in\{0,1\},\qquad 0<x<1.
$$
Except at the listed roots this equals $\lfloor-t(x)/\pi\rfloor-\lfloor t(1/x)/\pi\rfloor$. Use (6) of the real-axis estimates on any compact subinterval of $(0,1)$. The phase difference before flooring tends uniformly to
$$
 D(x)=\frac4{\pi^2}\left(\operatorname{Re}\operatorname{Li}_2(1+r)
              -\operatorname{Li}_2(1-r)\right),
 \qquad r=(1-x)/(1+x).
$$
Under any continuous integration weight on that subinterval both fractional parts approach their uniform average $1/2$ in the integral. Indeed the approximating phases divided by $\pi$ have the form $s^2/\pi^2+(2s/\pi^2)\log r+g(x)$ for fixed smooth $g$, with $s=\pi\sqrt{n/2}$. For each nonzero Fourier mode, substitute $\log r$ and use the Riemann–Lebesgue lemma. The uniform phase errors tend to zero, preserving these limits. Trigonometric approximation proves the average formula for continuous periodic functions, and continuous upper and lower approximations to the fractional part give the result at its jump. The bound on $D_n$ lets us take the full interval for bounded continuous weights.

Now $D(1)=0$ by continuity and $D'(x)=(4/\pi^2)(\log r)/x$. Thus
$$
 \begin{aligned}
 \operatorname{tr}(J_0^k)-\operatorname{tr}(J_1^k)
 &=\int_0^1 2k x^{2k-1} D_n(x)\,dx\\
 &\longrightarrow \frac4{\pi^2}\int_0^1 x^{2k-1}\log\frac{1+x}{1-x}\,dx
 =\frac{4 h_k}{\pi^2 k},
 \end{aligned}
$$
where the last integral uses the positive series for the logarithm and telescoping. These trace differences lie between zero and one. Expanding the logarithm of the determinant quotient $\det(I-zJ_1)/\det(I-zJ_0)$ proves (3) by dominated convergence.

The probability measures with weights $c_j$ at $a_j^2$ from section 5 have a unique weak limit by compactness and convergence of all their moments from (3). The limit has infinite support. Indeed the right side of (3) stays finite at $z=1$ while its derivative diverges there, since $h_k=O(1+\log k)$ and $h_k\ge1$. This is impossible for a finite support measure with rational generating function. Each fixed step of orthonormalization therefore has a nonzero limiting norm and the entries converge. The displayed first two limits use the first two moments and the identity $e_1^{\mathsf T}J_0^2 e_1=(J_0)_{11}^2+(J_0)_{12}^2$.

**An explicit limiting measure.** Put $d(u)=D(\sqrt u)$ and let $\nu$ denote the limiting probability measure. For $\lambda$ outside $[0,1]$ its Stieltjes transform is
$$
 \int_0^1\frac{d\nu(x)}{\lambda-x}
 =\frac1\lambda\exp\left(\int_0^1\frac{d(u)}{\lambda-u}\,du\right).
$$
Indeed the limiting trace difference equals $k\int_0^1u^{k-1}d(u)\,du$. Substitute into the logarithm of (3) at $z=1/\lambda$ and use analytic continuation. The upper boundary values yield the density
$$
 \frac{d\nu}{dx}=
 \frac{\sin(\pi d(x))}{\pi x}
 \exp\left(\operatorname{PV}\int_0^1\frac{d(u)}{x-u}\,du\right)>0
 \qquad(0<x<1).
$$
In fact $d$ decreases from one to zero and is smooth locally in the open interval. The boundary values follow by subtracting $d(x)$ from the numerator inside the integral. They are locally uniform, so Stieltjes inversion excludes singular mass in the interior. As $\lambda\uparrow0$ along negative values, the product of the transform with $\lambda$ tends to zero since $d(0)=1$. Thus there is no atom at zero. Finiteness of (3) at one similarly excludes an atom there.

In particular the limiting Jacobi matrix has diagonal entries approaching $1/2$ and off-diagonal entries approaching $1/4$ as the position tends to infinity, by the standard Denisov–Rakhmanov theorem after affine transformation to $[-2,2]$. Its hypotheses hold because the spectral measure has support $[0,1]$ with strictly positive density on its interior. This is an iterated limit with $n\to\infty$ first. It makes no assertion for positions growing simultaneously with $n$.

## 7. A sharp complex stability range

In fact **every normalized resonance has modulus strictly below $x_{1/2}$**. For $a_1<r\le1$, the largest open disk centered at zero in the parameter $t$ such that every polynomial $P+tQ$ has all roots in $|z|<r$ has radius $P(r)/Q(r)$.

To see this let $X=z^2=R e^{i\theta}$ with $R=r^2$ and match $\alpha=a_j^2$ with $\beta=b_j^{-2}$. As $\alpha>\beta$, the derivative of
$$
 \left|\frac{1-\beta X}{X-\alpha}\right|^2
 =\frac{1+\beta^2R^2-2\beta R\cos\theta}{R^2+\alpha^2-2\alpha R\cos\theta}
$$
in $\cos\theta$ has the sign of $(\alpha-\beta R^2)(1-\alpha\beta)>0$. The unmatched factor $1/|X-a_m^2|^2$ is also strictly increasing in $\cos\theta$. The possible extra factor $1/|z|$ is constant on this circle. Thus
$$
 \max_{|z|=r}\left|\frac{Q(z)}{P(z)}\right|=\frac{Q(r)}{P(r)},
$$
with equality only at $z=\pm r$. Apply Rouché's theorem to $P+tQ$ for $|t|<P(r)/Q(r)$ using the interior zeros of $P$. At $t=-P(r)/Q(r)$ there is a root at $r$, proving sharpness. Continuity puts all roots in the closed disk at equality in the parameter modulus. A boundary root requires $z=\pm r$, hence $t$ real. Taking $r=x_{1/2}$ and $t=\pm i$ proves the strict resonance bound since the two polynomials then multiply to $P^2+Q^2$.
