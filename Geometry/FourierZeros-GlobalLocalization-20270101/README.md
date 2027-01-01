# A global bound within 0.00000518 of the regular dodecagon

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

For an origin-symmetric planar convex body $K$ of area $\pi$, let $\kappa(K)$ be the distance from zero to the first real zero of $\int_K\cos(\xi\cdot x)\,dx$. Write $P$ for the regular dodecagon of area $\pi$ and $k=\kappa(P)=3.831712243963647954\ldots$.

**Theorem (computer-assisted).** With no additional symmetry or regularity assumptions,

$$
k\ \le\ \sup_K\kappa(K)\ <\ k+0.00000518\ <\ 3.831717424.
$$

Moreover any body with $\kappa(K)\ge k$ has radial function $\rho$ satisfying

$$
0.984<\rho(\theta)<1.032,\qquad E(\rho^2-1)^2<0.00061,
$$

where $E$ denotes uniform angular mean. Its normalized angular mean transform at $k$ is below $1.082\cdot 10^{-6}$. Additional Fourier coefficient bounds are given below. The interval estimates have strict uniform margins.

This narrows the [open problem](https://lefttosolve.com/p/isoperimetric-fourier-zeros-convex-bodies) of [Georgiev, Gómez-Serrano, Levitin, Platt and Polterovich](https://arxiv.org/abs/2609.10517v2). The upper error is smaller than the dodecagon's advantage over the disk, about $0.00000627$. A gap remains to optimality and uniqueness. For area one with the $2\pi$ Fourier convention, divide the $\kappa$ bounds by $2\sqrt\pi$.

The argument uses the [first-zero certificate](../FourierZeros-Dodecagon-LocalStability-20270101/README.md), the angular expansion of the [rotational comparison](../FourierZeros-RotationalSymmetry-20270101/README.md) and an extension of the [six-frequency block argument](../FourierZeros-FiveVanishingMoments-20270101/README.md). The difference here is that the low frequencies can be nonzero. Throughout, a potential competitor satisfies $\kappa(K)\ge k$, so its transform is nonnegative throughout the closed frequency disk of radius $k$, by continuity and positivity at zero.

## 1. Bringing an arbitrary body into a controlled annulus

Let $\Sigma$ be the covariance matrix of the uniform probability distribution on $K$, with eigenvalues $\lambda_+\ge\lambda_-$. Let $h$ denote the support of $K$ in a unit direction $e$. We need

$$
3 e^\top\Sigma e\le h^2\le6 e^\top\Sigma e,\qquad
\frac14\le\sqrt{\det\Sigma}\le\frac{\pi}{12}.
\tag{1}
$$

The lengths of sections perpendicular to $e$ form an even concave function on $[-h,h]$. On $[0,h]$ the density is decreasing and its ratio to $h-x$ is increasing. By comparison of the normalized second moments with the constant and triangular densities we get the first pair of inequalities. For the comparison, the difference of either pair of normalized densities changes sign at most once, so subtracting the square of their crossing point from $x^2$ gives the stated signs.

For the determinant bounds, apply a determinant-one linear map making the covariance scalar. Its trace is at least that of the disk, by comparing the integrals of $|x|^2$ inside and outside the unit circle. This gives the lower bound. For the upper bound it suffices by polygonal approximation to consider centrally symmetric polygons. With at least six genuine vertices, choose a vertex and its opposite. Rotate so the chords between their respective neighbors are horizontal. Slide the vertices horizontally by opposite amounts, keeping all others fixed. The two triangular caps are disjoint and horizontal chord lengths are unchanged. The admissible shifts form a bounded interval containing zero in its interior. At its endpoints consecutive edges align and a pair of vertices can be removed. Indeed the turns at the neighbors impose linear inequalities, and convexity cannot persist for unbounded shifts with fixed area and a fixed inner polygon of positive area.

For a uniform point $(x,y)$, this motion is $(x+\tau f(y),y)$ where $f$ is zero between the caps and linear on each cap, reaching $\pm1$ at the moving vertices. The determinant is quadratic in $\tau$ with nonnegative leading coefficient $\mathbb E f^2\,\mathbb E y^2-(\mathbb E yf)^2$. One endpoint therefore preserves or increases it. Iterate to a parallelogram. An area-$\pi$ parallelogram is a determinant-one image of the square of side $\sqrt\pi$, proving (1).

Also $h\le2\pi/k$. Indeed the section integral against $\cos(2\pi x/h)$ is nonpositive. Integrate by parts on $[0,h]$ and pair $x$ with $h-x$ using monotonicity of the negative derivative of the section length. Endpoints can be treated by limits or concave piecewise linear approximation. There is a zero at or before $2\pi/h$.

### A two-direction test

Use principal axes and write $K=\operatorname{diag}(s,1/s)K_0$ with $s\ge1$ and $\Sigma_0=\sqrt{\det\Sigma}\,I$. By (1) and the support bound, $s\le4\pi/(k\sqrt3)<1.9$. We show $s<1.2$.

Suppose $1.2\le s\le1.9$. Put $t=17/4$, $c=\cos^2(\pi/8)$. The two frequency vectors of length $t$ making angles $\pm\pi/8$ with the first axis, when pulled back to frequencies for $K$, have squared length $t^2(c/s^2+(1-c)s^2)<k^2$. Check the endpoints by convexity in $s^2$. Thus both tests on $K_0$ must be nonnegative.

Write $Y_0=\rho_0^2$. By polar integration $E Y_0=1$, $E Y_0^2 e^{2i\theta}=0$, $v_0=E(Y_0-1)^2=4\sqrt{\det\Sigma}-1\le\pi/3-1$. Put

$$
A(y,\theta)=\tfrac12\sum_{\pm}\int_0^y\cos(t\sqrt u\cos(\theta\pm\pi/8))\,du.
$$

The mean $E A(Y_0,\theta)$ is the average of the two normalized transforms. Add $J_2(t)y^2\cos(2\theta)/\sqrt2$ to $A$ without changing this mean. At $y=1$ the resulting function has angular mean $2J_1(t)/t$. Its first derivative in $y$ has mean $J_0(t)$ and its centered part has squared norm

$$
H^2=\frac{1+J_0(2t)+J_0(t\sqrt{2+\sqrt2})+J_0(t\sqrt{2-\sqrt2})}{4}
-J_0(t)^2-J_2(t)^2.
$$

This follows by multiplying cosines and removing the second angular harmonic. The added term cancels that harmonic in the derivative. The second derivative divided by two is bounded above by $t^2c/16+J_2(t)/\sqrt2$. In fact $\sin z/z\ge-1/4$ follows from the sign up to $\pi$, $\sin z\ge-(z-\pi)$ up to 4 and $|\sin z|\le1$ thereafter. The average of the two squared directional cosines is at most $c$. Taylor's theorem and Cauchy–Schwarz therefore bound the two-direction mean by

$$
2J_1(t)/t+H\sqrt{v_0}+(t^2 c/16+J_2(t)/\sqrt2)v_0<-0.003 .
$$

This contradiction proves the bound on $s$. Return now to $K$ in the original metric. Write

$$
Y=\rho^2,\quad D=Y-1,\quad v=E D^2,\quad d=|E Y^2 e^{2i\theta}|.
$$

Then $1+v=2\operatorname{tr}\Sigma$, $d=2(\lambda_+-\lambda_-)$, so by (1) and $s<1.2$,

$$
0.52\le Y\le2.27,\quad v\le0.118,\quad
(1+v)^2-d^2\le(\pi/3)^2,\qquad
\tfrac34(1+v-d)\le Y\le\tfrac32(1+v+d).
\tag{2}
$$

For the last pair, bound the inradius and circumradius by the extrema of the support function. In particular no change of metric is retained in the subsequent Fourier tests.

## 2. Bounding the first few coefficients

Use the functions

$$
J^{[j]}(y)=J_{2j}(k\sqrt y),\qquad F_j(y)=\int_0^y J^{[j]}(s)\,ds,\qquad c_j=J^{[j]}(1).
$$

The normalized angular transform at $k$ has mean $T=E F_0(Y)$ and coefficients $(-1)^j E[F_j(Y)e^{-2ij\theta}]$ at the positive frequencies $2j$. This follows by expanding the cosine as in [the angular formula](../FourierZeros-RotationalSymmetry-20270101/README.md). Nonnegativity bounds every coefficient in absolute value by $T$. The disk value $F_0(1)=2J_1(k)/k$ is strictly negative.

Put $P_j(y)=(F_j(y)-F_j(1)-c_j(y-1))/(y-1)^2$ by continuation. Define

$$
H=Y^{-1/2},\quad A=E H,\quad
q(y)=\frac1{\sqrt y(1+\sqrt y)},\quad
r(y)=\frac{\sqrt y+2}{2\sqrt y(1+\sqrt y)^2}.
$$

Then $H=1-q(Y)D=1-D/2+r(Y)D^2$ and $A\ge1$. Let $\widehat H_j=E H e^{-2ij\theta}$. With suprema over the current interval for $Y$, put

$$
d_0=2\sup_y\left(\left|\tfrac12-P_1(y)/c_1\right|+P_0(y)/c_1\right),\quad
C_j=\sup_y\left(\left|r(y)+P_j(y)/(2c_j)\right|+P_0(y)/(2c_j)\right).
$$

Then

$$
d\le d_0 v,\qquad |\widehat H_j|\le C_j v\quad(1\le j\le5).
\tag{3}
$$

Indeed $T\le E P_0(Y)D^2$. Expand $Y^2$ and $H$ and eliminate the coefficients of $D$ using the formula for $F_j$. All $c_j$ used as divisors are positive. Keeping $P_0$ inside each supremum retains the benefit of negative values when $Y<1$.

### How low frequencies control the rest

Use $X=1-H/A$. As in [the support measure argument](../FourierZeros-FiveVanishingMoments-20270101/README.md), there is a probability measure $\mu$ on the circle with

$$
X(\theta)=\sum_{j\ne0} x_j e^{2ij\theta},\quad
x_j=a_j\mu_j,\quad a_j=\frac1{4j^2-1},\quad
\mu_j=\int e^{-ij\psi}\,d\mu(\psi).
$$

Equivalently $H/A=(\pi/2)\int|\sin(\theta-\psi/2)|\,d\mu(\psi)$ by the Fourier series of the absolute sine. Thus (3) gives $A|\mu_j|\le B_jv$ with $B_j=C_j/a_j$.

Fix $m\in\{2,\ldots,6\}$. The Gram matrix of any $m$ consecutive exponentials in $L^2(\mu)$ is $\Gamma=(\mu_{i-j})_{0\le i,j<m}$. Its norm is at most $1+\gamma v/A$ with $\gamma=\max_i\sum_{j\ne i} B_{|i-j|}$. By applying the adjoint of the synthesis map to the constant function, the sum of the squared absolute moments in each block is at most the same bound. Parseval gives

$$
\operatorname{Var} H\le
2v^2\sum_{j=1}^{m-1}C_j^2+
L_m(1+r_+v)(1+(r_++\gamma)v),\qquad
L_m=2\sum_{i\ge1}a_{mi}^2,
\tag{4}
$$

where $r_+=\sup r$. In the tail, start consecutive blocks at $m,2m,\ldots$ and use the largest weight in each. On the other hand for $v\le V$,

$$
\operatorname{Var}H=E q(Y)^2D^2-(E r(Y)D^2)^2
\ge v\inf_y(q(y)^2-Vr(y)^2)
\tag{5}
$$

by Cauchy–Schwarz. The lower bound minus (4) is a concave quadratic in $v$. Strict positivity at $v=V'$ and $V$ implies $v<V'$. The same endpoint test applies to $(1+v)^2-d_0^2v^2-(\pi/3)^2$ when $d_0>1$, using (2).

### Range bounds and the finite iteration

For $p\in\{2,\ldots,7\}$ interpolate $(\pi/2)|\sin(t/2)|$ by a cosine polynomial of degree at most $p-1$ at the $p$-th roots of unity for a lower bound, and at the $p$-th roots of $-1$ for an upper bound. On $0\le t\le\pi$ impose equal derivatives at the interior nodes. In $x=\cos t$ this is Hermite interpolation of $(\pi/2)\sqrt{(1-x)/2}$. Every derivative of positive order is negative. Interior nodes are double. The factor $x-1$ occurs only for the lower bound and $x+1$ is nonnegative if present. The remainder formula gives the asserted signs, justified at the singular endpoint by replacing $1-x$ by $1+\epsilon-x$ and passing to the limit.

For a polynomial with coefficients $b_j$, its convolution with $A\mu$ differs from $b_0 A$ by at most $v\sum_{j=1}^{p-1}|b_j|B_j$. Use $1+v\inf r\le A\le1+v\sup r$ and $Y=H^{-2}$. The same polynomial bounds convolved with $\mu$ give bounds on $X$ from estimates on $|x_j|$.

[localize.py](localize.py) iterates these operations. It first uses the determinant test four times, then (4)–(5) with blocks of length three and four. At each step it updates both radius bounds by (2) and all the available interpolation polynomials. The [log](all-checks.txt) gives every endpoint in millionths. The resulting enclosure is

$$
0.927\le Y\le1.153,\qquad v\le0.0037.
\tag{6}
$$

This first stage already excludes every competitor outside a fixed annulus. The remaining [refinement](refinement.md) is part of the proof and reduces the error further.

## 3. Consequences of the refinement

The estimates in [refinement.md](refinement.md) give

$$
T<1.082\cdot10^{-6},\quad W=E X^2<0.00012625,\quad
-0.016<X<0.03068,
$$

$$
10^6(|x_1|,|x_2|,|x_3|,|x_4|,|x_5|)<(72,353,485,618,2625)
$$

componentwise. Let $M=A^2=E(1-X)^{-2}$ and $h=0.03068$. Then

$$
M\le 1+\frac{3-2h}{(1-h)^2}W,\qquad
Y=\frac1{M(1-X)^2},\qquad
v\le\frac{4W}{(1-h)^6}.
$$

The first inequality uses the exact remainder after $1+2X$ and the last uses the Lipschitz constant of $(1-X)^{-2}/M$. This gives the asserted radius and variance bounds.

Finally write $T(t)$ for the mean at a variable frequency, so $T(k)=T$. The derivative for the disk at $k$ equals $-2J_2(k)/k$. The disk's second derivative has absolute value at most one by differentiating under the integral. The derivative difference between the body and disk is

$$
-E\int_1^Y \sqrt y\,J_1(t\sqrt y)\,dy .
$$

We may subtract $J_1(t)$ inside this integral. The derivative of the integrand in $y$ is $(t/2)J_0(t\sqrt y)$ by the series, and $|J_0|\le1$ by angular averaging. Hence the absolute difference is at most $tv/4$. For $k\le t\le k+0.00000518$ the negative mean slope exceeds 0.209. Thus the mean is uniformly negative at the stated upper endpoint. More precisely the mean bound and slope already give a zero at or before $k+(1.082\cdot10^{-6})/0.209$, strictly below that endpoint. A nonpositive mean implies a nonpositive directional transform, and a zero follows by continuity from frequency zero. This completes the proof.

## Reproduction and scope

Keep the other three linked geometry directories alongside this one. With Python 3.10 or later and assertions enabled run

    python -B audit.py

The [driver](audit.py) checks the root bracket, every localization and refinement step, the transitions between stages and the final conversion to a frequency bound. [all-checks.txt](all-checks.txt) records the output. For the proof that the reference root is the first zero, also run `python -B check.py` in the [local directory](../FourierZeros-Dodecagon-LocalStability-20270101/README.md). Only integer and outward-rounded interval arithmetic is used in the assertions. The imported [interval arithmetic](../FourierZeros-Dodecagon-LocalStability-20270101/intervals.py) has integer endpoints in units of $10^{-70}$. The checks are external to Lean.

For $J_n(t)$ at $t\le9$, $n\le2$, the series is retained through index 65 and twice the next absolute majorant is less than one endpoint unit. For $P_j$ the integrated Bessel series is expanded in $y-1$ through Bessel summation index 50. The coefficient of $(y-1)^l$ coming from the monomial $g y^b/b$ in $F_j$ is $g\binom{b}{l+2}/b$ in $P_j$. For the tail use the second derivative bound for that monomial with $k^2\max(1,y)/4<10$. Twice the first omitted bound is at most $2\cdot56^2\,10^{56}/(51!)^2<10^{-70}$. Subsequent ratios are below $1/2$. Suprema are enclosed on subintervals of width at most $0.0005$. The trigonometric interpolation systems are solved with interval elimination. For $L_m$ the part beyond 100 uses $a_{mr}\le a_m/r^2$ and the integral of $x^{-4}$ from 100 to infinity.

The angular mean alone cannot prove optimality, since at the dodecagon the mean at $k$ is positive. The next question is how strongly the fifth and sixth coefficients can coexist under the positivity and support constraints. The earlier local theorem has no explicit neighborhood radius, so (6) and the sharper bounds above do not by themselves finish the global comparison.

**Further result, 1 January 2027.** [The sixth-moment test](../FourierZeros-SixthMoment-20270101/README.md) reduces the universal upper error to less than 0.00000075 and forces a large sixth coefficient.
