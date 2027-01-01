# 1. The angular tests and the normalization

Use the [setup](README.md). Write $E$ for uniform angular mean, either in $\theta$ for $\pi$-periodic functions or in $\psi=2\theta$ for the corresponding $2\pi$-periodic functions. A subscript $j$ denotes the Fourier coefficient against $e^{-ij\psi}$. Put

$$
Y=\rho^2,\quad X=1-\frac{1/\rho}{E(1/\rho)},\quad M=E(1-X)^{-2},\quad Y=\frac1{M(1-X)^2}.
$$

Thus $E X=0,\ E Y=1$. Write $\mu$ for the probability measure obtained from the normalized support function $g=1-X$ of the polar by pushing $g+g''$ in the ordinary angle to the doubled angle. As in the [support function argument](../FourierZeros-RotationalSymmetry-20270101/README.md), this works distributionally for nonsmooth bodies. Then

$$
x_j=X_j=a_j\mu_j,\quad a_j=(4j^2-1)^{-1},\quad
\mu_j=\mathbb E_\mu e^{-ij\psi}\quad(j\ge1).
$$

Negative coefficients are conjugates. The series of $X$ is absolutely summable. We use a star for the regular dodecagon with vertices at angles $j\pi/6$. It has $\mu_j^*=\mathbf 1_{6\mid j}$ and

$$
-.011516\le X_*\le .022952,\quad
E X_*^2\le .000105768,\quad E X_*^3\le .000000690851,\quad E X_*^4\le24\cdot10^{-9}.
$$

Indeed $X_*$ has the distribution of $1-(\alpha/\sin\alpha)\cos(\alpha s)$ for $\alpha=\pi/12$ and $s$ uniform in $[-1,1]$. The extrema and moments are evaluated directly in [constants.py](constants.py). Rotate $K$ so that $u=\mu_6=|\mu_6|$. This aligns a coefficient, without requiring any geometric symmetry besides central symmetry.

### Inputs and notation

Here and below finite decimals are exact rationals. From the [preceding bound](../FourierZeros-SixthMoment-20270101/README.md),

$$
\begin{gathered}
.86\le u\le1,\quad |\mu_5|\le.066,\qquad
10^6(|x_1|,|x_2|,|x_3|,|x_4|)\le(24.5,102,148,197),\\
-l\le X\le h,\quad l=.0125,\quad h=.0247,\quad
E X^2\le W=.0001076,\qquad E X^3\le740\cdot10^{-9}.
\end{gathered}
$$

Consequently $E X^4\le(h-l)E X^3+hl E X^2\le4.225\cdot10^{-8}$, using $X^2(X+l)(h-X)\ge0$. Also $1\le M\le1.000335$ by the exact identity $M-1=E[X^2(3-2X)/(1-X)^2]$.

Define

$$
V(\psi)=\frac16\sum_{i=0}^5 X(\psi+2\pi i/6),\quad R=X-V,\qquad D^2=1-u^2.
$$

Here $i$ in the sum is an integer index. $V$ keeps only the multiples of six. It is an average of translates of $X_*$, namely $V(\psi)=\int X_*(\psi-z)\,d\mu(z)$. Thus it has the same range bounds as $X_*$, and $E b(V)\le E b(X_*)$ for convex $b$. Also $E b(V)R=0$ for every continuous $b$. For the moment let $s>0$ be any scale with $s\ge D$ and write $B$ for an upper bound on $E R^2/s^2$.

## 1.1 Angular expansion

At the fixed frequency $k$ put

$$
F_j(y)=\int_0^y J_{2j}(k\sqrt t)\,dt,\quad f_j=(F_j(Y))_j .
$$

The expansion of the cosine in polar coordinates gives, with $\xi=2\phi$,

$$
T_K(k,\phi)=T+2\Re\sum_{j\ge1}(-1)^j f_j e^{ij\xi},\qquad T=E F_0(Y).
$$

See the [derivation](../FourierZeros-RotationalSymmetry-20270101/README.md). We know $0\le T\le341\cdot10^{-9}$. At the six unoriented normals set

$$
S_0=T+2\Re\sum_{r\ge1}(-1)^r f_{6r}.
$$

This averages over $e^{6i\xi}=-1$. For $P$ it is exactly zero, and for a possible competitor it is nonnegative. In fact $S_0\le T$. The linear term of $f_6$ is positive real and dominates the nonlinear terms and all later multiples of six, as checked below.

For $1\le j\le6$ let $c_j$ be the positive linear coefficient of $F_j(1/(M(1-x)^2))$ at zero. Write the rest, apart from the constant, as $c_j(\beta_j x^2+\gamma_j x^3+e_j(x))$. The following bounds are verified in [constants.py](constants.py). $C_j$ is a lower bound on $c_j$, and $E_j$ bounds $|e_j'(x)|/(4|x|^3)$ by continuation on $[-l,h]$.

| $j$ | $10^9 C_j$ | interval for $\beta_j$ | bound on $\lvert\gamma_j\rvert$ | $E_j$ |
|---|---:|---:|---:|---:|
| 1 | 805500000 | [.499,.502] | 2.114 | 8 |
| 2 | 510800000 | [2.649,2.654] | 4.910 | 7 |
| 3 | 79710000 | [3.932,3.942] | 11.252 | 28 |
| 4 | 5926000 | [5.066,5.082] | 18.588 | 60 |
| 5 | 261250 | [6.144,6.169] | 27.137 | 106 |
| 6 | 7659 | [7.195,7.228] | 36.964 | 168 |

For example at $j=6$,

$$
\Re(f_6)/c_6\ge a_6u-7.228 W-36.964\sqrt{W\cdot4.225\cdot10^{-8}}-168\cdot4.225\cdot10^{-8}>.005.
$$

The sum $2\sum_{r\ge2}r^2|f_{6r}|$ is less than $10^{-12}$ by the integrated series bound in [the verification section](verification.md). This proves $S_0\le T$. We also use $2|f_6|\le113\cdot10^{-9}$ from the sharper square-coefficient calculation there.

For $j\le5$, let $r_j$ bound the nonlinear remainder after the quadratic term, divided by $c_js$. One may take

$$
r_j=(.000540\,|\gamma_j|+4E_j h\cdot.000206)\sqrt B,\qquad
\frac{|f_j/c_j-x_j-\beta_j(X^2)_j|}{s}\le r_j . \tag{1}
$$

Indeed subtract the terms at $V$, whose coefficients at $j$ vanish. Apply Cauchy–Schwarz to $R(X^2+XV+V^2)$ using
$\sqrt{E X^4}\le.000206,\sqrt{EV^4}\le.000155$ and the geometric mean of these bounds for $\|XV\|_2$. For $e_j$ integrate the derivative along the segment between $V$ and $X$. The $L^4$ norm along it is bounded by the larger endpoint norm, and $|x|^3\le h x^2$.

## 1.2 Varying the normal test

Set $L=114\cdot10^{-9}$, and take $Y_7\ge|x_7|/s$. Define

$$
\eta=10^{-9}(392Y_7+112\sqrt B).
$$

For $j=4,5$ put $g_j=1$ and for $j=1,2,3$ put $g_j=2$. Then for $0\le \alpha\le1/g_j^2$,

$$
S_0\ \ge\ 2\alpha |f_j|-g_j^2 L\alpha^2-2g_j \eta\,s\alpha . \tag{2}
$$

To prove this choose a probability measure in the variable $\xi$ with moments $\nu_n=\mathbb E e^{in\xi}$. Among indices $1,\ldots,6$ its only prescribed nonzero candidates are $\nu_j$ of magnitude $\alpha$, with phase giving $(-1)^j f_j\nu_j=-\alpha |f_j|$, and $\nu_6=-(1-g_j^2\alpha^2)$.

The Toeplitz matrix of these moments indexed by $0,\ldots,6$ is positive semidefinite. For $j=4,5$ the middle block on $1,\ldots,5$ requires a little care. When $j=4$ it can include an off-diagonal entry between 1 and 5, but the two endpoints attach to 4 and 2, which are isolated in the middle block. When $j=5$ it is the identity. Thus eliminating just the two attached entries subtracts $\alpha^2 I$ on the endpoint pair, leaving a positive semidefinite matrix, also at $\alpha=1$. For $j\le3$ the middle block is at least $(1-2\alpha)I\succeq I/2$. The endpoint-to-middle matrix has squared norm at most $2\alpha^2$. The Schur complement is positive semidefinite since the endpoint block is at least $4\alpha^2 I$. To realize the moments, take Gram vectors for the matrix. The shift of the first six vectors onto the last six is an isometry of their spans, which extends to a unitary on the full finite-dimensional space. Its spectral measure at the first vector gives the required distribution, conjugated if necessary to use the stated convention.

Average the nonnegative transform against this distribution. With $Z=e^{6i\xi}$ we have $\mathbb E|Z+1|^2=2g_j^2\alpha^2$. By telescoping and using the real first moment,

$$
|\nu_{6r}-(-1)^r|\le r^2 g_j^2\alpha^2,\qquad
|\nu_{6r+i}|\le(\mathbf 1_{i=j}+\sqrt2\,r g_j)\alpha \quad(1\le i\le5).
$$

For the first bound use the linear term of $Z^r$ at $-1$ and bound its quadratic remainder by $r(r-1)|Z+1|^2/2$. The multiples of six therefore cost at most $g_j^2L\alpha^2$. At index seven, subtracting the term at $V$ gives

$$
|f_7|/s\le10^{-9}(162Y_7+35\sqrt B).
$$

For indices $n\ge8$ that are not multiples of six use
$\mathbf1_{i=j}+\sqrt2\,r g_j\le0.4n g_j$ when $n=6r+i$. The sum of $n$ times the corresponding uniform derivative bounds for $F_n(1/(M(1-x)^2))$ is below $66\cdot10^{-9}$. After subtraction at $V$ these contributions and the index-seven bound give $2g_j\alpha s\eta$. This proves (2).

In particular given $S_0/s^2\le S$, any $0<A\le1/(g_j^2s)$ gives

$$
|f_j|/s\le S/(2A)+g_j^2 LA/2+g_j\eta . \tag{3}
$$

One may also use $|f_j|\le341\cdot10^{-9}$ by nonnegativity, improved to $172\cdot10^{-9}$ for $j=4,5$ by averaging over the $j$th roots in $\xi$ as in the [preceding refinement](../FourierZeros-GlobalLocalization-20270101/refinement.md).

## 1.3 Starting scale, including the endpoint

We prove

$$
|x_j|\le b_jD\quad(j=1,\ldots,5),\qquad
(b_1,b_2,b_3,b_4,b_5)=(.0005,.002,.003,.005,.0106). \tag{4}
$$

This is the only part in which the scale can exceed $D$. Let

$$
s=\max(D,|x_1|/b_1,\ldots,|x_4|/b_4).
$$

For all $s\ge D$ the phase estimate
$|\mu_5|\le|\mu_1|+\sqrt{2(1-u)}$ follows by subtracting $e^{i\psi}$ from $e^{-5i\psi}$ under $\mu$. In particular

$$
|\mu_5|\le (3b_1+\sqrt{2/1.86})s<1.05s,\qquad |x_5|\le b_5s
$$

for this choice of $s$. If $s>D$, the four absolute bounds above give $s<.052$. We derive a contradiction. Put $U_j=b_j/a_j$, $J=\sqrt{\sum_{j=1}^5 U_j^2}$. In $L^2(\mu)$ the Gram matrix of any five consecutive exponentials has norm at most $1.02$, by the absolute moment bounds at indices $1,\ldots,4$ and the row-sum test. Apply its analysis map to $e^{-6ir\psi}-\mu_{6r}$. Its squared norm before applying the map is at most $r^2 D^2$ by the independent-copy variance formula. Hence

$$
\frac{ER^2}{s^2}\le 2\sum_{j=1}^5 b_j^2+
2\sum_{r\ge1}a_{6r+1}^2(J+\sqrt{1.02}\,r)^2<.0007 .
$$

Take $B=.0007$. The crude estimate we need for the normal average is

$$
0\le S_0/s^2\le.17B+5\cdot10^{-7} . \tag{5}
$$

Here are details to specify the logical order. In [Section 3.1](comparison.md) the estimates for the denominator, the quadratic term, the angular error and the convex residual hold for arbitrary $s\ge D$ with $E R^2\le B s^2$. They use only the absolute input bounds of this section. Use $E X_*^2-E V^2\le.000161D^2$, proved by summing the independent-copy estimate. For the cubic, $E V^3\le E X_*^3$ term by term, since every reference Fourier coefficient is nonnegative and dominates the magnitude of the corresponding coefficient of $V$. As $E V^2 R=0$,

$$
E X^3-E V^3=E R^2(X+2V)\le(h+2\cdot.022952)B s^2.
$$

For the convex residual keep just its upper cost $7.52\cdot6h^2 B s^2$ and discard its nonnegative reference gain. Inequality (5) follows from

$$
.002112\cdot.000161+84\cdot10^{-9}<5\cdot10^{-7},\qquad
1.9677(h+2\cdot.022952)+7.52\cdot6h^2+.000163<.17 .
$$

This argument uses neither (4) nor the interval cover. In (3) now take $A=4$ for $j\le3$ and $A=18$ for $j=4$. The choices are feasible since $s<.052$. Take $Y_7=a_7(J+\sqrt{1.02})$. Using $|(X^2)_j|/s\le2\sqrt{WB}$ by subtraction at $V$, (1) yields

$$
|x_j|/s\le |f_j|/(s C_j)+r_j+2\beta_j\sqrt{WB}< b_j,\qquad 1\le j\le4.
$$

The four strict tests are recorded in [constants.py](constants.py), function `scaling`. This contradicts the definition of $s>D$. Hence $s=D$, proving (4).

If $D=0$, we have $\mu_6=1$ and $e^{-6i\psi}=1$ almost surely. The other first five moments vanish by (4). On the six roots of unity the inverse discrete Fourier transform therefore gives mass $1/6$ at each root. Thus $X=X_*$ and $M=M_*$ by the area normalization, giving $K=P$ in the chosen coordinates.

## 1.4 Remaining parameter space

Now take $D>0$ and set $s=D$ throughout. Put $d=D^2$, $t=|\mu_5|/D$ and $q=(1-\Re\mu_{12})/d$. Since $\Re\mu_6=u$, we have $\mathbb E_\mu\cos^2(6\psi)\ge u^2$. We obtain

$$
0<D\le\sqrt{.2604}<.511,\quad 0\le t\le1.05,\quad Dt\le.066,\quad 0\le q\le2.
$$

The box calculation may use $D=0$ as a closed endpoint when evaluating bounds uniform for strictly positive $D$. The endpoint itself has already been settled. Continue to [the block estimates](blocks.md).
