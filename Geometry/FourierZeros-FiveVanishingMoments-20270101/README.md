# Five vanishing coefficients suffice for the dodecagon inequality

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

Use area $\pi$ and write $P$ for the centered regular dodecagon, $k=\kappa(P)$, and $T_K(\phi)=\pi^{-1}\int_K\cos(k e_\phi\cdot x)\,dx$. The [local note](../FourierZeros-Dodecagon-LocalStability-20270101/README.md) verifies $k$ and the contact directions. The [rotational comparison](../FourierZeros-RotationalSymmetry-20270101/README.md) supplies several explicit scalar inequalities.

**Theorem (computer-assisted).** Suppose $K$ is any origin-symmetric planar convex body of area $\pi$ with radial function $\rho$. If

$$
\int_0^{2\pi}\frac{e^{2ij\theta}}{\rho(\theta)}\,d\theta=0
\quad(1\le j\le5),
\tag{1}
$$

then $\kappa(K)\le\kappa(P)$, with strict inequality unless $K$ is a rotation of $P$.

The assumption allows bodies whose only nontrivial rotation is a half-turn. For instance take reciprocal radius proportional to $1-\cos(12\theta)/(4\cdot143)-\cos(14\theta)/(4\cdot195)$. Its value plus its second derivative is positive, so the degree-one homogeneous extension is convex (the tangential Hessian is this sum divided by the radius and the radial derivative of the gradient is zero). Its unit sublevel set gives the example after normalization. Condition (1) remains a restriction in the [global question](https://lefttosolve.com/p/isoperimetric-fourier-zeros-convex-bodies).

## 1. Three ingredients

Let $E$ denote angular mean, $g=(1/\rho)/E(1/\rho)$, $X=1-g$ and $M=E(1-X)^{-2}$. By the support-function argument in [Section 1 of the rotational comparison](../FourierZeros-RotationalSymmetry-20270101/README.md), $g+g''$ is a probability measure in normalized angular coordinates. Take its image under $\theta\mapsto 2\theta$ and denote that measure by $\mu$, with moments $\mu_j=\int e^{-ij\psi}\,d\mu(\psi)$. We have

$$
\mu_1=\cdots=\mu_5=0,\qquad
X(\theta)=2\Re A(e^{2i\theta}),\qquad
A(z)=\sum_{j\ge1}a_j\mu_j z^j,\qquad a_j=(4j^2-1)^{-1}.
$$

The reference $X_*$ has $\mu_j=\mathbf 1_{6\mid j}$. Put $\delta=1-|\mu_6|^2$. We prove three bounds.

1. For every continuous convex function $b$ on the range of $X_*$, we have $E b(X)\le E b(X_*)$. In particular $|X|\le\|X_*\|_\infty<0.023$ and $1\le M\le M_*$.
2. There is a quantitative cubic deficit $E X_*^3-E X^3$ from orthogonality in blocks of six consecutive frequencies.
3. At fixed area denominator, the angular test only needs a first-order comparison for the frequencies divisible by six. All other frequencies cost at most a constant times the variance removed by averaging.

The last two bounds use the same $\delta$. This is important near the equality case.

## 2. Convex order by analytic subordination

All analytic maps in this section are on the open unit disk. Write $D=z\,d/dz$ and set

$$
f=\sum_{j\ge1}\mu_j z^j,\quad h=(2D-1)A,\quad
p(z)=\frac{z}{1-z},\quad
F(z)=\sum_{j\ge1}\frac{z^j}{12j+1},\quad
G(z)=\sum_{j\ge1}\frac{z^j}{144j^2-1}.
$$

Then $(1+2D)h=f$, $(1+12D)F=p$ and $(12D-1)G=F$. Also $f$ is the average of $p(e^{-i\psi}z)$ with respect to $\mu$. Thus $\Re f>-1/2$ and $p^{-1}\circ f$ maps the disk into itself, vanishing to order at least six. Its modulus is bounded by $|z|^6$ by Schwarz's lemma.

We give details of the comparison since the operator $12D-1$ has a negative constant term. Write $b=1/12$ and

$$
U=1+zF''/F',\qquad V=1+zG''/G'.
$$

Both derivatives are zero-free. Indeed $12(1-z)F'=1-(1-z)F/z$ and $F/z=\int_0^1 t^{12}/(1-t^{12}z)\,dt$. The term subtracted has modulus at most $2/13$. Also

$$
G'(z)=\frac1{24}\int_0^1\frac{t^{10}+t^{12}}{1-t^{12}z}\,dt
$$

has positive real part. Logarithmic differentiation yields

$$
U+\frac{DU}{U+b}=\frac{1+z}{1-z},\qquad
V+\frac{DV}{V-b}=U .
\tag{2}
$$

The denominators do not vanish by the derivative identities.

Here is the boundary fact used below. If an analytic map $w$ vanishes to order at least $m$ and attains its maximum modulus on a closed disk centered at zero at $z_0$, with $w(z_0)\ne0$ and analytic continuation across that point, then $Dw(z_0)/w(z_0)$ is real and at least $m$. Differentiate the modulus tangentially at its maximum and use the maximum principle on $w(z)/z^m$ along the radius.

If $U$ first touched $\Re U=b$ at $U=b+i t$, apply the fact to $(1-U)/(1+U-2b)$. At contact $DU$ is real and at most $-((1-b)^2+t^2)/(2(1-b))$. Thus the real part on the left in the first identity of (2) is at most

$$
b-\frac{b}{1-b}\frac{(1-b)^2+t^2}{4b^2+t^2}<0,
$$

a contradiction. So $\Re U>b$. At a first contact $\Re V=b$, $DV$ is real by the same argument and $V-b$ is purely imaginary and nonzero. This contradicts the second equation. It follows that $\Re V>b$ as well.

Consequently $F,G$ are injective and map each concentric disk onto a convex domain. Indeed on a circle of radius $r<1$ the tangent angle has positive derivative $\Re U$ or $\Re V$ and turns once since the derivative has no zeros. Projection onto any fixed line has one maximum and one minimum, giving a strictly convex simple boundary. The argument principle gives the assertion for its interior. The outward normals at the boundary points have directions $zF'(z),zG'(z)$ respectively. The same statements hold for $p$ by its explicit formula.

We now show $h=F\circ w_1$ and $A=G\circ w_2$ with disk maps $|w_i(z)|\le |z|^6$. Fix $0<r<1$. If $h$ first reaches the boundary of $F(\{|w|<r\})$ at $|z_0|<r^{1/6}$, the boundary fact applied to $F^{-1}\circ h$ gives

$$
h(z_0)=F(w),\quad Dh(z_0)=s wF'(w),\quad |w|=r,\quad s\ge6 .
$$

Here the inverse extends locally across the contact because the derivative is nonzero. Then $f(z_0)=p(w)+2(s-6)wF'(w)$ is outside the open image of the radius-$r$ disk under $p$, since $\Re(F'/p')=\Re(1/(1+12U))>0$. This contradicts Schwarz's bound. Letting $r$ vary proves the first assertion. Repeat with $G^{-1}\circ A$ and use $h=(2D-1)A$. At contact $h=F(w)+2(s-6)wG'(w)$, impossible since $\Re(G'/F')=\Re(1/(12V-1))>0$. This proves the second assertion, also covering identically zero maps directly.

Finally $G$ is continuous on the closed disk by absolute convergence. The real part of $G$ is the Poisson extension of its boundary values. Hence $2\Re A$ takes values in the range of $2\Re G$ on the boundary, which is the range of $X_*$. For continuous convex $b_0$, its harmonic extension from the boundary data $b_0(2\Re G)$ dominates $b_0(2\Re G)$ inside by Jensen's inequality. Compose the extension with $w_2$, take its mean on concentric circles and let the radius tend to one. The mean value property and continuity of $A$ give the claimed convex order for continuous convex tests. These are the tests used below.

## 3. A strict cubic inequality from blocks of six

Define $d\omega(s)=(1-s)\,ds/(4s^{3/2})$ for $0<s<1$. This measure has moments $\int s^j\,d\omega(s)=a_j$ for $j\ge1$. The constant Fourier coefficient of $X^3$ is

$$
E X^3=6\Re\int_0^1\int A(s e^{i\psi})^2\,d\mu(\psi)\,d\omega(s).
\tag{3}
$$

Indeed the two positive indices $i,j$ of $A^2$ couple with $a_{i+j}\overline{\mu_{i+j}}$. All sums here are absolutely integrable by the summability of the $a_j$ and the vanishing constant term.

In $L^2(\mu)$ the six exponentials with indices $6r,\ldots,6r+5$ are orthonormal by (1). Bessel's inequality applied to the constant function gives $\sum_{j=6r}^{6r+5}|\mu_j|^2\le1$. The norm of the corresponding block of $A(s e^{i\psi})$ is therefore at most $a_{6r}s^{6r}$. In the first block it is at most

$$
v=\sqrt{(1-\delta)a_6^2 s^{12}+\delta a_7^2 s^{14}}.
$$

Let $U_s=\sum_{r\ge1}a_{6r}s^{6r}$ and $u=a_6 s^6$. By the triangle inequality the norm of the entire function is at most $U_s-u+v$. For the reference measure uniformly supported on the sixth roots of unity, the inner integral in (3) is $U_s^2$. Since $v\le u$,

$$
U_s^2-(U_s-u+v)^2=(u^2-v^2)\left(1+\frac{2(U_s-u)}{u+v}\right)
\ge (u^2-v^2)\frac{U_s}{u}.
$$

Integrate and retain just the first two nonnegative terms of $U_s/u$. With $\eta=a_7/a_6$ this yields

$$
E X_*^3-E X^3\ge
6a_6\delta\sum_{r=1}^2 a_{6r}(a_{6r+6}-\eta^2a_{6r+8}).
\tag{4}
$$

The first-block correction supplies a definite loss even when the coefficient at frequency seven is large.

## 4. The angular comparison

Use the notation $B_m,b_l(m),Q=0.023$ and the Bessel expansion from [the rotational note](../FourierZeros-RotationalSymmetry-20270101/README.md). Let $\bar X$ be the average of $X$ over the rotations $\theta\mapsto\theta+j\pi/6$, $0\le j<6$. It keeps exactly the indices in $6\mathbb Z$ in the variable $2\theta$. Set

$$
D_2=E X_*^2-E X^2,\qquad V_2=E(X-\bar X)^2 .
$$

Both are nonnegative by convex order and orthogonality. As $1-|\mu_{6r}|^2\le r^2\delta$ by taking two independent copies and telescoping powers of unit complex numbers,

$$
D_2+V_2=2\sum_{r\ge1}a_{6r}^2(1-|\mu_{6r}|^2)<0.000161\delta
\tag{5}
$$

for $\delta>0$, with both sides zero at $\delta=0$. If $\delta=0$, $\mu$ is supported on a rotated set of sixth roots of unity. Condition (1) and finite Fourier inversion make the weights uniform, giving a rotation of $P$. We henceforth assume $\delta>0$.

Average the transform over the directions

$$
\phi=(6\psi+\pi)/12+j\pi/6,\qquad \psi\sim\mu,\quad j\text{ uniform on }\{0,\ldots,5\}.
$$

The discrete average kills all angular modes except multiples of 12. The remaining weights are precisely those of the order-12 test in the rotational note with measure the image of $\mu$ under multiplication by six. The reference value is zero. As there, the test at denominator $m$ uses $\lambda+E B_m(X)$ for the mean and the nonconstant harmonics evaluated at $y=(1-X)^{-2}/m$. At $m=M$ it is the actual average of $T_K$.

### The mean at $m=M_*$

Write $b_l=b_l(M_*)$. The function $B_{M_*}(x)-\sum_{l=0}^3 b_lx^l$ is convex on $[-Q,Q]$. The certificate bounds its second derivative divided by $x^2$ below by 70, with the continuous value at zero. It uses terms through degree 11 and the previous Cauchy estimate $|b_l|\le2000(2/5)^{-l}$ afterwards. Thus the residual contributes a nonnegative reference-minus-competitor difference by Section 2. The linear term averages to zero. The quadratic cost is at most $0.000937D_2$ and by (4) the cubic gain exceeds $0.669\cdot10^{-6}\delta$.

### The angular terms at $m=M_*$

First replace $X$ by $\bar X$ in the nonconstant modes. The first-order term of this replacement integrates to zero, since each retained angular factor and each function of $\bar X$ has period $\pi/6$. Use the nonnegative power-series majorant $C(x)$ from the order-12 proof, namely $\sum_{r\ge6}d_r(1-x)^{-2r-2}/(r+1)$. It satisfies

$$
a_6\sum_{l\ge1}l^2 [x^l] C(x)\,Q^{l-1}<0.372\cdot10^{-6}.
$$

The absolute Taylor remainder is bounded by $\frac12 C''(Q)V_2<0.0012V_2$ when $V_2>0$, since the coefficient is at most $0.372\cdot10^{-6}/(2Qa_6)$. For $V_2=0$ this cost vanishes.

For $\bar X$ the phase estimate (9) of the rotational note applies directly. We sharpen the displayed majorant at degrees $1\le l\le4$. The terms $r=6,7$ of the pair of order-12 harmonics have opposite signs, with absolute coefficients

$$
m_{r,l}/M_*^{r+1},\qquad
m_{r,l}=\frac{2(k^2/4)^r}{(r+1)(r-6)!(r+6)!}\binom{2r+1+l}{l}.
$$

Since $m_{6,l}>m_{7,l}$ for these degrees and $M_*\ge1$, we may subtract $2m_{7,l}/M_*^8$ from the unsigned coefficient before applying the phase estimate. This reduces the angular cost for $\bar X$ below $0.222\cdot10^{-6}\delta$.

### The denominator

The convex function $(1-x)^{-2}$ has second derivative bounded by $6/(1-Q)^4$ on this interval. Apply convex order also to $3x^2/(1-Q)^4-(1-x)^{-2}$. It follows that $0\le M_*-M\le3D_2/(1-Q)^4$. The previous derivative bound $0.00047$ applies unchanged. Its proof uses only $|X|\le Q$, $E X^2\le E X_*^2$, $1\le M\le m\le M_*$ and the list of retained angular frequencies.

Combining the quadratic and denominator costs gives at most $(0.000937+0.00047\cdot3/(1-Q)^4)D_2<0.0025D_2$ when $D_2>0$. By (5) the total gain, reference minus competitor, is at least

$$
(0.669-0.222)\cdot10^{-6}\delta-0.0025(D_2+V_2)
>4\cdot10^{-8}\delta .
$$

The reference directions are all normals to $P$. Some direction of $K$ therefore has negative transform at $k$, and a zero strictly before $k$. This proves the theorem.

## Verification and limitations

Use Python 3.10 or later with assertions enabled. Run `python -B check.py` in the [local directory](../FourierZeros-Dodecagon-LocalStability-20270101/README.md), `python -B symmetric.py` in the [rotation directory](../FourierZeros-RotationalSymmetry-20270101/README.md), and `python -B gap.py` here. [gap.py](gap.py) verifies the additional inequalities with integer intervals. The [rounded log](certificate.txt) is provided for comparison. This is a mathematical argument with computer-assisted constants, external to Lean.

The optional [examples_gap.py](examples_gap.py) makes 130 separate floating-point checks using seven-atom measures. It tests their first six moments, constructs their fourteen-vertex polygons, and integrates on the edges. This calculation exercises asymmetric examples as well as examples close to equality. It is independent of the interval proof.

Merely bounding each Fourier coefficient by one forfeits the spacing in (1). The block norm estimate is what keeps the cubic term sharp enough. The obstacle to applying the proof to the entire board question is that a general polar curvature measure can have nonzero coefficients in the first five slots. The remaining issue is to quantify how positivity of the original body's Fourier transform could compensate for these terms.

**Further result, 1 January 2027.** [Global localization](../FourierZeros-GlobalLocalization-20270101/README.md) gives a universal upper bound less than 0.00000518 above the dodecagon and controls all five low harmonics for any potential competitor.
