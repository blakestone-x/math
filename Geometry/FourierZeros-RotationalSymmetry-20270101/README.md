# A global Fourier-zero comparison under rotational symmetry

1 January 2027 · Blake Stone math repository · AI-assisted research with Codex

Use the [companion note's normalization](../FourierZeros-Dodecagon-LocalStability-20270101/README.md). Every convex body here is centered at the origin, invariant under $x\mapsto-x$, and has area $\pi$. Let $P$ be the regular dodecagon, $k=\kappa(P)$, and

$$
T_K(\phi)=\frac{1}{\pi}\int_K \cos(k e_\phi\cdot x)\,dx.
$$

**Theorem (computer-assisted).** Suppose $K$ is invariant under rotation by $2\pi/N$ for an even integer $N\ge8$. Then $\kappa(K)\le k$, with equality only for rotations of $P$. No restriction on distance to the disk, boundary regularity, number of sides or reflection symmetry is needed. In fact $\min_\phi T_K(\phi)<0$ except in the equality case.

The [original comparison](https://arxiv.org/abs/2609.10517v2) treats regular polygons. The [open problem](https://lefttosolve.com/p/isoperimetric-fourier-zeros-convex-bodies) allows general centrally symmetric bodies. The companion proof gives a neighborhood of the dodecagon without the extra rotation assumption. This note removes the neighborhood assumption under the stated symmetry. The cases of rotational symmetry groups of order 2, 4 and 6 remain outside this theorem.

## 1. A measure describing the competitor

Let $\rho(\theta)$ be the radial function. Normalize $g=1/\rho$ by dividing by its angular mean, and set $X=1-g$. Throughout, $E$ denotes uniform angular averaging. The reciprocal radial function is the support function of the polar body. For completeness it is the supremum of the linear functions $e_\theta\cdot y$ over all $y$ satisfying $y\cdot x\le1$ on $K$, by separation. For any supporting maximizer at $\theta$ this gives $g(\theta+h)+g(\theta-h)\ge2g(\theta)\cos h$. Testing against nonnegative smooth functions and letting $h\to0$ gives $g''+g\ge0$ in distributions. With angular integration normalized to mass one, $g''+g$ is therefore a probability measure $\nu$.

Let $\mu$ be its image under $\theta\mapsto N\theta\bmod 2\pi$, with $\mu_j=\int e^{-ij\psi}\,d\mu(\psi)$. By the rotation assumption only multiples of $N$ occur. Thus

$$
X(\theta)=\sum_{j\ne0} a_j\mu_j e^{ijN\theta},\qquad
a_j=\frac{1}{(Nj)^2-1},\qquad
Y=\rho^2=\frac{(1-X)^{-2}}{M},\qquad M=E(1-X)^{-2}.
\tag{1}
$$

The series converges absolutely and $EY=1$. The star denotes the reference case $\mu=\delta_0$, giving the regular $N$-gon with vertex at angle zero. Indeed with $\alpha=\pi/N$, on the sector $\theta=\alpha(1+v)$, $-1\le v\le1$, one has

$$
X_*=1-\frac{\alpha}{\sin\alpha}\cos(\alpha v),\qquad
q=\sum_{j\ne0}a_j=1-\alpha\cot\alpha,\qquad
M_*=\frac{(\sin\alpha/\alpha)^3}{\cos\alpha}.
$$

The formula follows either by taking the reciprocal radius on one side or by verifying unit mean for $g_*$ and that $g_*''+g_*$ is supported on the vertex rays with equal weights. In particular $|X|\le q$.

For $t=|\mu_1|$ let $S_l(t)$ denote the constant Fourier coefficient of the $l$-th power of the series in (1) with $\mu_{\pm1}=t$ and every other $\mu_j=1$. All coefficients of $S_l$ as a polynomial in $t$ are nonnegative. Hence

$$
|E X^l|\le S_l(t)\le S_l(1)=E X_*^l,\qquad 1\le M\le M_* .
\tag{2}
$$

The last assertion follows from Jensen's inequality and the power series for $(1-X)^{-2}$. The upper bounds $q,M_*$ decrease with $N$ by coefficient comparison. We have $q<0.052$, $M_*<1.0017$ and $0.89<(1-X)^{-2}/m<1.13$ for $1\le m\le M_*$.

## 2. Radial and angular estimates

Put $z=k^2/4$ and $J^{[p]}(y)=J_{2p}(k\sqrt y)$ where $J_{2p}$ is the Bessel function. Write $F_p(y)=\int_0^y J^{[p]}(s)\,ds$. The series and the angular expansion used here are

$$
J^{[p]}(y)=\sum_{r\ge0}\frac{(-1)^r(zy)^{r+p}}{r!(r+2p)!},\qquad
T_K(\phi)=E F_0(Y)+
2\sum_{p\ge1}(-1)^p\Re\!\left[e^{-2ip\phi}E(e^{2ip\theta} F_p(Y))\right].
\tag{3}
$$

Expand the exponential as the product of exponentials in $e^{i(\theta-\phi)}$ and its conjugate, take real parts, and integrate in polar coordinates using $y=r^2$. All series converge absolutely on the ranges used. Only $2p$ divisible by $N$ contribute.

Set $\lambda=J^{[0]}(1)-10^{-9}$. By [symmetric.py](symmetric.py), $0<(J^{[0]})'(1)<5\cdot10^{-6}$ and $(J^{[0]})''>1$ on $[0.89,1.13]$. Completing the square in the quadratic lower bound shows $J^{[0]}(y)\ge\lambda$ there. Define

$$
B_m(x)=F_0(y)-\lambda y=\sum_{l\ge0} b_l(m)x^l,\qquad y=\frac{1}{m(1-x)^2}.
$$

Since $EY=1$, the mean in (3) is $\lambda+E B_M(X)\le\lambda+E B_1(X)$. We use

$$
b_l(m)=\sum_{r\ge0}\frac{(-z)^r\binom{2r+1+l}{l}}{(r!)^2(r+1)m^{r+1}}
-\frac{\lambda(l+1)}m.
\tag{4}
$$

The checks give $\lambda+b_0(1)<-1.3188\cdot10^{-6}$, $|b_2(1)|<10^{-5}$, $|b_3(1)|<2$ and $\sum_{l\ge4}|b_l(1)|(0.052)^{l-4}<8$. Indeed $|b_l(m)|\le2000(2/5)^{-l}$ by Cauchy's inequality. On $|x|=2/5$, $|y|\le25/9$ and $|F_0(y)|\le|y|\exp(k\sqrt{|y|})$ by the series. This estimate suffices from degree 12. The fourth and higher moments are bounded by $q^{l-4}S_4(t)$. Therefore

$$
E F_0(Y)\le D(t)=-1.3188\cdot10^{-6}+10^{-5} S_2(t)+2S_3(t)+8S_4(t).
\tag{5}
$$

### Orders at least 14

The coefficient majorants decrease with $N$. At $N=14$ the upper bound $D(1)$ is below $-0.7\cdot10^{-6}$. There must be a negative direction for every even $N\ge14$.

### Orders 8 and 10

Use $p=N/2$, $y_+=(1-q)^{-2}$ and

$$
h=2J^{[p]}(1/M_*)/M_*,\qquad
L=6 y_+^2 J^{[p]}(y_+)+4y_+^3 (J^{[p]})'(y_+).
$$

$J^{[p]}$ and its first two derivatives are nonnegative up to $y_+$ by pairing alternating terms. The largest possible first ratio is at most $zy_+(p+1)/((p-1)(2p+1))<1$. Consequently $x\mapsto F_p((1-x)^{-2}/M)$ has derivative at zero at least $h$ and second derivative bounded in absolute value by $L$ on $[-q,q]$. The magnitude of its first surviving angular coefficient is at least $h a_1 t-LS_2(t)/2$ by Taylor's theorem. Choose $\phi$ making its real contribution negative or zero. The total remaining angular cost is at most

$$
U=\frac{4 y_+(zy_+)^N}{(N+1)(2N)!}.
$$

Indeed include all even orders $2j$ with $j\ge N$, bound each Bessel series by the first term and sum with successive ratios below $1/2$. Thus

$$
\min_\phi T_K(\phi)\le D(t)+L S_2(t)-2h a_1 t+U .
\tag{6}
$$

For $t\le1/25$ use (5) alone. On $[1/25,1]$ the right side of (6) is convex, so the endpoints suffice. The following are rounded upper bounds in units of $10^{-6}$.

| Order | (5) at $1/25$ | (6) at $1/25$ | (6) at 1 |
|---:|---:|---:|---:|
| 8 | −0.56 | −3.59 | −108.57 |
| 10 | −1.13 | −1.26 | −0.49 |

For reproducibility, with $R_l=E X_*^l$, $a=a_1$, $u=1-t$ and $d=2a-2\alpha\cot\alpha/(N^2-4)$, the endpoint formulas are

$$
S_2=R_2-2a^2(1-t^2),\qquad
S_3=R_3-6au d+6a^2u^2a_2,\qquad
S_4\le\min\{R_4,(q-2au)^2 S_2\}.
$$

Here $d$ is the first coefficient of $X_*^2$, obtained by integrating against $-\cos(\pi v)$ on the sector. The first two formulas follow by subtracting $2au\cos(N\theta)$ from $X_*$. The convexity argument applies to the exact $S_4(t)$. Its upper bounds are used only after reducing to the endpoints.

## 3. Order 12

Here the angular average at $P$ is itself positive. We need an estimate with zero error at equality. Use the test

$$
\mathcal T(K)=\int T_K((\psi+\pi)/12)\,d\mu(\psi).
$$

The choice of representative of $\psi$ does not matter by the symmetry. For the reference $\delta_0$ this is a side normal and $\mathcal T(P)=0$ by the [first-zero calculation](../FourierZeros-Dodecagon-LocalStability-20270101/README.md). We prove

$$
\mathcal T(K)\le-2.1\cdot10^{-7}\delta,\qquad \delta=1-|\mu_1|^2.
\tag{7}
$$

This will imply the result. Equality $\delta=0$ forces $\mu$ to be concentrated at one point and (1) then gives a rotation of $P$.

### Moment deficits

Let $a=1/143$, $Q=0.023>q$, and $\Delta_l=E X_*^l-E X^l$. For $l\ge2$,

$$
0\le\Delta_l\le (l-1)^2 a Q^{l-1}\delta=:D_l\delta,\qquad
\Delta_3\ge 6a^2 a_2\delta .
\tag{8}
$$

To prove this, take any tuple with $\sum_{i=1}^l j_i=0$ and independent angles $\Psi_i$ of law $\mu$. Then

$$
1-\Re\prod_i \mu_{j_i}
=\tfrac12\mathbb E\left|1-\exp\left(-i\sum_{r<l} j_r(\Psi_r-\Psi_l)\right)\right|^2
\le (l-1)\sum_{r<l} j_r^2\delta
$$

by telescoping, Cauchy–Schwarz and $\mathbb E|1-e^{i(\Psi_r-\Psi_l)}|^2=2\delta$. Expand the constant coefficients. In each term of the upper bound, $j_r^2a_{j_r}\le a$ and $j_r$ is determined by the other indices. Dropping their remaining restrictions gives (8). For the lower bound take the six ordered triples formed from $(1,1,-2)$ and its negative. Their phase losses are at least $\delta$.

Summing with weights $l+1$ gives $0\le M_*-M\le \delta\sum_{l\ge2}(l+1)D_l<0.00055\delta$. The same reasoning with one additional phase from the test measure gives, for every nonzero integer $j$ and $l\ge1$,

$$
0\le E(e^{-ijN\theta}X_*^l)
-\Re\left[\overline{\mu_j} E(e^{-ijN\theta}X^l)\right]
\le l^2 a Q^{l-1}\delta.
\tag{9}
$$

Indeed the $l$ indices now sum to $j$ and the last angle carries frequency $-j$. The $l=0$ coefficients in (9) vanish.

### First hold the area denominator fixed

For $M\le m\le M_*$ replace $Y$ in (3) by $y=(1-X)^{-2}/m$, and use $\lambda+E B_m(X)$ for the mean. Call the resulting test average $\mathcal A_m$. At $m=M$ this is exactly $\mathcal T(K)$. At $m=M_*$ all coefficients are shared with the reference case.

At $M_*$ the cubic term gives a gain $b_3(M_*)6a^2 a_2\delta>10^{-6}\delta$ in reference minus competitor. The terms of degrees 4 through 8 have positive coefficients. The other mean terms cost at most

$$
\left(|b_2(M_*)|D_2+\sum_{l=9}^{11}|b_l(M_*)|D_l
+\frac{4000 D_{12}}{(2/5)^{12}}\right)\delta
<0.152\cdot10^{-6}\delta .
$$

Here the Cauchy bound from (4) has successive weighted ratios below $1/2$ from degree 12 onward.

For the angular cost put

$$
d_r=\frac{2z^r}{(r+6)!(r-6)!}
+\mathbf 1_{r\ge12}\frac{k^{2r}}{(2r)!}\quad(r\ge6),\qquad
W=\sum_{r\ge6}\frac{d_r}{(1-Q)^{2r}}\left(1+\frac{(2r+3)Q}{1-Q}\right).
$$

The first term in $d_r$ accounts for the two frequencies $\pm12$ in the cosine expansion. The sum of absolute Fourier coefficients of $\cos^{2r}$ equals one. Hence all the modes with order at least 24 in absolute value are covered by the second term. Integration in $y$ gives the coefficient majorant $\sum_{r\ge6}d_r(1-x)^{-2r-2}/(r+1)$, since $m\ge1$. All surviving phases from the test shift are real signs $(-1)^j$ multiplying the moments in (9). Applying (9) to this majorant costs at most

$$
\frac{2 a W}{(1-Q)^3}\delta<0.372\cdot10^{-6}\delta ,
$$

as is seen by applying $\partial_x+x\partial_x^2$ at $x=Q$. The certificate sums through $r=19$ and adds twice term 20. Each of the two terms has successive ratio below $1/2$ from there, using $k<4$ and $1-Q>0.97$.

### Cost of changing the denominator

In the whole range $M\le m\le M_*$ one has $0.95<y<1.05$ and

$$
E(y-1)^2\le\frac{4 E X_*^2}{(1-Q)^6}+(M_*-1)^2<0.000488.
$$

For the variance use the Lipschitz constant of $x\mapsto(1-x)^{-2}/m$ and (2). The mean is $M/m$. On this shorter interval $(J^{[0]})''<1.72$ and the first derivative at 1 has absolute value below $5\cdot10^{-6}$. Differentiating $\mathcal A_m$ and bounding the angular derivatives by the same majorant gives

$$
|\partial_m\mathcal A_m|\le
1.05\left(10^{-9}+5\cdot10^{-6}/20+0.86 E(y-1)^2\right)
+\frac{W}{(1-Q)^2}<0.00047.
$$

In fact the differentiated mean is $-E[y(J^{[0]}(y)-\lambda)]/m$, and the angular terms of degree $r$ lose their factor $1/(r+1)$ on differentiation. The total denominator cost is below $0.00047\cdot0.00055\delta$. Combining these estimates proves (7). In every strict case a negative direction at $k$ gives a zero strictly before $k$ by continuity from the value one at radius zero.

## Reproducing the inequalities

Run `python -B symmetric.py` with Python 3.10 or later and assertions enabled. The only local imports are [intervals.py](../FourierZeros-Dodecagon-LocalStability-20270101/intervals.py) and [check.py](../FourierZeros-Dodecagon-LocalStability-20270101/check.py) from the companion result. First run `python -B check.py` in that directory to verify the full first-zero calculation. See the [inequality log](certificate.txt). It rounds outward for display. All tests use the full integer endpoints.

The Bessel series and (4) retain $r=0$ through 50. With $zy<5$ and $0.89\le y\le1.13$, two derivatives cost at most $4(r+p)^2$ in the tail relative to the undifferentiated term. The first omitted term times two is below $10^{-70}$ by the integer tests in the script. The analogous estimate for (4) uses $\binom{114}{11}$ at $r=51$. The code encloses the second derivative of $J^{[0]}$ on intervals of length $0.001$. Sector integrals of cosine powers use the binomial expansion into exponentials. No floating-point decision is used.

The optional command `python -B examples.py` runs 200 numerical tests from finite mixtures of shifted support functions. It constructs the polygons at their breakpoints, normalizes by the shoelace formula and uses direct edge integrals. These tests check the phases and normalization independently of the Bessel calculation. They play no role in proving the inequalities.

The argument is external to Lean. A direct angular-mean comparison at order 12 would fail at the regular polygon itself. Weighting the directions by the support measure makes the entire comparison vanish at equality. A remaining question is whether the low angular harmonics of a general competitor can be controlled strongly enough to substitute for exact rotational symmetry.

**Further result, 1 January 2027.** [Five vanishing coefficients suffice](../FourierZeros-FiveVanishingMoments-20270101/README.md) treats additional bodies, including some with no rotation symmetry beyond the initial half-turn.
