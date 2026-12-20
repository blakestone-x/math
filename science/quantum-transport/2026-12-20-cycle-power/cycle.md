# A certified oscillating current at negative voltage

## 1. The operating point

Take the six probe swaps of [case A](../2026-12-20-engine-cycle/engine.md), including the two flanks, at $T_H=2$, $T_C=1$ and exact lead potentials
$$
                 h=\mu_H=-.78,\qquad v=\mu_C=-1.98466264.
$$
The voltage $v-h$ is negative. Keep the same unit-density inventory law, one mode per terminal and static reciprocal swaps. Write $X_H,Q_H$ for the outgoing particle current and heat from $H$ on the two flanks. Other direct swaps between the leads may be added on disjoint energy bands. They affect neither these two observables nor any probe equation.

**Proposed computer-assisted theorem.** The probe dynamics admit a hyperbolic attracting periodic orbit satisfying
$$
 \begin{aligned}
  2824273877&<\text{fundamental period}<2824273878,\\
   102.6672321&<10^9\langle X_H\rangle<102.6672324,\\
   1274&<10^9\langle Q_H\rangle<1276 .
 \end{aligned}
$$
Here both means refer to the two flanks alone. Their power contribution $(v-h)\langle X_H\rangle$ is negative. Reducing their current can increase the total electrical output when a direct contact supplies power.

This proof uses the transverse-coordinate method of [the positive-voltage cycle proof](../2026-12-20-gate/cycle.md), with a separate [guide](guide.dat) and [verifier](cycle.py). The numerical construction of the guide is independent of the validation. The method uses the guide entries as exact rationals.

## 2. Enclosing the orbit and its frame

Scale time in units of $10^9$ of the original time. Let $X$ denote the vector $(\mu_A,T_A,\mu_B,T_B)$ after subtracting $(4.71,.47,11.26,.042)$ and dividing componentwise by $(.47,.47,.042,.042)$. Denote its field and derivative by $F,J$ as in Section 2 of the positive-voltage proof. The two scaled observables are $p=10^9 X_H$ and $q=10^9 Q_H$. The first is a particle rate here.

Use maximum norms and induced row-sum matrix norms. The guide supplies a period $T\in(2.8242,2.8243)$, two transverse rates $d_1\in(-.123,-.121)$ and $d_2\in(-26,-25)$ and periodic trigonometric polynomials $Y(u),B(u)$ of sizes $4$ and $4\times3$ respectively. The argument $u$ is phase in turns. As in the earlier proof the rows in the data file give $Y$ then the columns of $B$, with a degree, a constant and cosine-sine pairs by ascending frequency. All quantities except degrees are integers in units of $10^{-50}$. Define
$$
 \begin{aligned}
 M&=[Y',B],\qquad R=TF(Y)-Y',\\
 L&=TJ(Y)B-B',\qquad D=\operatorname{diag}(d_1,d_2,L_{43}),\qquad E=L-BD .
 \end{aligned}
$$

The verifier checks these bounds on the $2048$ equally spaced phases $u=j/2048$.

| Sampled quantity | Strict upper bound |
|---|---:|
| $\|M^{-1}\|$ | $580$ |
| $\|M^{-1}M'\|$ | $560$ |
| $\|R\|$ | $10^{-35}$ |
| $\|E\|$ | $4\cdot10^{-8}$ |
| $|L_{43}+270000|$ | $70000$ |
| $|p(Y)-102|,\ |q(Y)-1265|$ | $3,\ 35$ |

Absolute sums of coefficients with factors $(2\pi k)^j$ for derivative order $j$ give $\|B\|<4$, $\|B'\|<24$ and $\|M''\|<3200$ everywhere. Taylor expansion relative to the nearest sample $u_0$ gives
$$
 \|M(u_0)^{-1}(M(u)-M(u_0))\|
 <560/4096+580\cdot1600/4096^2<.20 .
$$
Thus $M$ is invertible with inverse norm below 725.

## 3. Controlling the whole phase interval

On $|\operatorname{Im}(2\pi u)|\le.22$ use coefficient weights $(5/4)^k$ since $e^{.22}<5/4$. The verifier gives
$$
 |Y_i|<(.20,.17,4.8,.46)_i,\qquad
 \|Y'\|<37,\quad\|B\|<5,\quad\|B'\|<41.
$$
Allow any additional complex displacement of $Y$ of norm at most $.012$. Every probe logit then has form $(r-a)/(1+b)$ with $r$ the real logit at zero state coordinates. For probe $A$, $|a|<.22,\ |b|<.19$. On the low bands $|r|<1.83$, giving an imaginary part of modulus below $(.22+1.83\cdot.19)/.81<1$. On the high band $r>14$ and the real part exceeds one.

For probe $B$, $|a|<4.82,\ |b|<.48$ and $|r|>8.9$. The angle of $1+b$ has sine of modulus at most $|b|$, by the distance from 1 to the line through 0 and $1+b$. Consequently
$$
 \left|\operatorname{Re}\frac{r-a}{1+b}\right|
 \ge \left(|r|-\frac{|a|}{\sqrt{1-|b|^2}}\right)
          \operatorname{Re}\frac1{1+b}
 \ge\frac{8.9-4.82/\sqrt{1-.48^2}}{1+.48}>1.
$$
All occupations thus have modulus below two. The temperature moduli exceed $.022$, scaled widths sum to less than $4.1\cdot10^6$, the coordinate scales are at least $.042$ and $|E-\mu_i|<13$ for incident probe and hot energies. It follows that $F,p,q$ have norm below $10^{11}$.

Cauchy estimates on lines of radius $.01$ and, for mixed derivatives, two independent directions of radius $.005$ give derivative bounds $10^{13},4\cdot10^{15}$ on the $.001$ neighborhood of the strip image. Thus each entry of $R,E,L_{43}+270000,p(Y)-102,q(Y)-1265$ is bounded by $10^{16}$ on the strip. The Fourier coefficient of index $j$ has modulus at most $10^{16}e^{-.22|j|}$ by contour translation. The sum beyond degree 620 is below $10^{-41}$.

For a real trigonometric polynomial of that degree Bernstein's inequality in radians gives second derivative bounded by $620^2$ times the uniform norm. At a point of largest absolute value the first derivative vanishes. Thus the nearest sample bounds the uniform norm by the largest sample modulus divided by $1-(620\pi/2048)^2/2>1/2$. Applying this to the retained polynomial of each entry, adding the tails and summing three bounds per row for $E$ gives
$$
 \begin{aligned}
 \|R\|&<10^{-34}, &\quad \|E\|&<3\cdot10^{-7},\\
 -420000&<L_{43}<-120000,\quad
 &|p(Y)-102|&<7,\qquad |q(Y)-1265|<71 .
 \end{aligned}
$$
The retained polynomials also have exactly their integral mean on the sampling grid, including after multiplication by $e^{2\pi i u}$.

## 4. A contracting return

Use the local coordinates $X=Y(u)+B(u)y$ with $\|y\|\le\delta=10^{-23}$. The derivative $M_y=[Y'+B'y,B]$ has inverse norm below 730 by the preceding bounds. With field $TF$, the chain rule gives
$$
 \dot u=1+e_0,\qquad \dot y=Dy+e_s,\qquad
 M_y\binom{e_0}{e_s}
 =R+Ey+T\big(F(X)-F(Y)-J(Y)By\big).
$$
The last term is bounded by $3\cdot4\cdot10^{15}\cdot16\delta^2/2$, and its $y$ derivative by $3\cdot4\cdot10^{15}\cdot16\delta$. Including the term $\|B'\||e_0|$ in the derivative estimate before applying the inverse gives
$$
           \|(e_0,e_s)\|<2\cdot10^{-26},\qquad
           \|\partial_y(e_0,e_s)\|<.002.
$$
All transverse faces point strictly inward since $D_{ii}<-.121$. The phase increases. In the derivative of $(Dy+e_s)/(1+e_0)$ the row norm of the error on $D$ before division is below
$$
 .002+(420000\delta+2\cdot10^{-26})\cdot .002/(1-2\cdot10^{-26}).
$$
Hence on each row the diagonal entry plus absolute off-diagonal sum is below $-.11$. Integrating that derivative on line segments in the cube shows that the upper right derivative of the maximum distance of two solutions is bounded by $-.11$ times the distance. Thus the one-turn return contracts the cube into itself. Its unique fixed point has strictly contracting transverse multipliers. The local diffeomorphism projects the solution to the physical dynamics with nonzero velocity and the same transverse stability after a turn.

## 5. Period and means

At equal phase the orbit differs from $Y$ by at most $4\delta$ and each scaled observable differs by at most $10^{13}\cdot4\delta$. The time weight $(1+e_0)^{-1}$ normalized to integral one differs from one by at most $5\cdot10^{-26}$. Thus the phase fraction in actual elapsed time and $u$ differ by at most $5\cdot10^{-26}$, giving an error below $4\cdot10^{-25}$ in the complex first-harmonic factor. Even allowing both errors with observable bound 1400 and adding both Fourier tails leaves an error below $10^{-8}$ in the mean of each observable and in the complex first harmonic of $p$. The computed discrete first-harmonic modulus exceeds $1/2$. A signal repeated an integer number of times greater than one during a turn would have zero first harmonic. Therefore a turn gives the fundamental period, bounded between $10^9 T/(1+2\cdot10^{-26})$ and $10^9 T/(1-2\cdot10^{-26})$. The [transcript](cycle.txt) encloses $T$ by outward integer rounding and checks the padded means.

## 6. Arithmetic and reproduction

Use Python 3 with assertions enabled in this directory.

~~~sh
python3 -B cycle.py
~~~

The interval arithmetic and Fourier sampling follow [Section 7 of the earlier proof](../2026-12-20-gate/cycle.md) on the same $10^{-60}$ grid. The present checker uses 20 Gauss–Legendre nodes with rational sign brackets for the roots of $P_{20}$ and the derivative error bound from $\|P_{20}''\|_\infty\le20^4$. It checks $T_A>.41$, $T_B>.032$ at all samples. For center $e$ and full width $w$ write $E=e+wt/2$. On $|t|\le24$ each logit on its incident bands has imaginary part of modulus at most $24\cdot.002/.032=1.5<\pi/2$. The occupations and their complements have modulus at most one. Probe offsets $|E-\mu_i|$ are below 13, so the logits have modulus below 410. Each occupation derivative in scaled coordinates costs at most $.47\cdot410/.032$. The receiver factors are bounded by $1/.042$ or $13/(3\cdot.032\cdot.042)$, with the additional derivatives from a heat weight or temperature denominator costing at most $.47$ or a factor $.47/.032$, respectively. Including the scaled total width gives a common bound below $10^{17}$ for the summed absolute integrands of any scalar field, derivative or readout entry. By Cauchy on this disk, positivity and exactness through degree 39 the error fits the checker's pad,
$$
          2\cdot10^{17}24^{-40}/(1-1/24)<10^{-36}.
$$

The optional [collocation routine](guide.py) and [refinement script](make.py) use 257 collocation phases. To regenerate a candidate with NumPy, SciPy and mpmath on a separate copy, run

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B make.py
python3 -B cycle.py
~~~

This overwrites the candidate guide. Its coefficients can depend on numerical details, so any replacement requires a fresh interval check.
