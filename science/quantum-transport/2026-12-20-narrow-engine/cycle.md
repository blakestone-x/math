# The oscillating current for the narrower power comparison

## 1. The orbit

Use the [six modified probe bands](cap.md) with one mode per terminal, unit flat storage density, $T_H=2$, $T_C=1$ and exact chemical potentials
$$
                  h=\mu_H=-.78,\qquad v=\mu_C=-1.90000160.
$$
Let $X_H,Q_H$ denote the particle current and heat leaving the hot lead on its two flanks. Direct swaps between leads on disjoint energy intervals leave both quantities and the probe dynamics unchanged.

**Proposed computer-assisted theorem.** The autonomous dynamics admit a hyperbolic attracting periodic orbit satisfying
$$
\begin{aligned}
 4221654831&<\text{fundamental period}<4221654832,\\
  91.216392&<10^9\langle X_H\rangle<91.216394,\\
  1132&<10^9\langle Q_H\rangle<1134.
\end{aligned}
$$
These are the bare contributions. Their electrical power $(v-h)\langle X_H\rangle$ is negative. Reducing this current can raise the total power when direct contacts supply power.

The [guide](guide.dat) was obtained numerically. The [verifier](cycle.py) reads each coefficient as an exact rational, checks a differential-equation residual on the entire turn and proves contraction in all three transverse directions. It uses a periodic change of scale on one transverse column to control a large change of amplitude along the turn.

## 2. Phase, frame and mesh

As in [the first cycle proof](../2026-12-20-gate/cycle.md), measure time in units of $10^9$. Subtract $(4.71,.55,11.14,.053)$ from $(\mu_A,T_A,\mu_B,T_B)$ and divide componentwise by $(.55,.55,.053,.053)$ to obtain the state $X$. Let $F(X)$ be the field, $J=DF$, $p=10^9X_H$ and $q=10^9Q_H$. The field uses the net incoming particle and energy currents at each probe. At probe $i$ the rates of $\mu_i,T_i$ before rescaling are the incoming particle current and the incoming heat divided by $(\pi^2/3)T_i$ respectively. The derivative includes the dependence of both the heat weight $E-\mu_i$ and temperature denominator on the state.

Use maximum norms and induced row sums.

The guide contains a period $T\in(4.22165483159,4.22165483160)$, constants $a\in(-.80,-.78),b\in(-32,-31)$ and real trigonometric polynomials $Y(u),B(u)$ of sizes $4$ and $4\times3$. Phase $u$ is measured in turns. The data lines after the first give the components of $Y$, then columns of $B$, with degree, constant and cosine-sine pairs in increasing frequency. All entries except degrees are integers in units of $10^{-50}$. Define
$$
\begin{aligned}
 M&=[Y',B], & R&=T F(Y)-Y',\\
 L&=T J(Y)B-B', & E&=L-BD,\\
 g(u)&=2\pi[1.6\sin(2\pi u)+4.29\cos(2\pi u)], &
 D&=\operatorname{diag}(a,b-g(u),L_{43}).
\end{aligned}
$$
The term $g$ is the logarithmic derivative of the factor $\exp(5.3-1.6\cos(2\pi u)+4.29\sin(2\pi u))$ used when constructing the second transverse direction. Only the displayed residual tests matter for verification. In particular $|g|<29$ on the real axis, so $b-g<-2$.

The following strict bounds hold on all $4096$ mesh points $u=j/4096$.

| Sampled quantity | Upper bound |
|---|---:|
| $\|M^{-1}\|$ | $260$ |
| $\|M^{-1}M'\|$ | $1300$ |
| $\|R\|$ | $10^{-35}$ |
| $\|E\|$ | $5\cdot10^{-8}$ |
| $|L_{43}+370000|$ | $190000$ |
| $|p(Y)-89|,\ |q(Y)-1110|$ | $5,\ 60$ |

The verifier sums absolute coefficients with factors $(2\pi k)^j$ for the $j$th derivative at frequency $k$. Everywhere on the real line,
$$
                \|B\|<7,\qquad \|B'\|<105,\qquad \|M''\|<56000 .
$$
Taylor expansion at the nearest mesh point $u_0$ gives
$$
 \|M(u_0)^{-1}(M(u)-M(u_0))\|
   <1300/8192+260\cdot28000/8192^2<.27 .
$$
The frame is thus invertible with inverse norm below 357.

## 3. From samples to the entire turn

Set $\phi=2\pi u$. On $|\operatorname{Im}\phi|\le.115$ weight each absolute coefficient by $(9/8)^k$, using $e^{.115}<9/8$. These bounds give $\|Y'\|<125$, $\|B\|<10$, $\|B'\|<300$. For the displacement of $Y$ from its value at the real part use the weighted sums minus the unweighted sums. Indeed the displacement of a sine or cosine of order $k$ is bounded by $e^{k|\operatorname{Im}\phi|}-1$. The resulting componentwise displacement bounds are $(.06,.09,1.82,.18)$.

At each mesh point the verifier encloses the physical state in
$$
    (4.61,4.83)\times(.436,.668)\times(10.91,11.42)\times(.0265,.074).
$$
Allow any additional complex displacement of norm at most $.012$ in the scaled coordinates. The distance from the nearest real mesh value in each component is bounded by adding $125/8192+.012$ to the preceding displacement bounds. Thus in physical coordinates the respective errors are below $.05,.065,.098,.0111$. The temperature moduli exceed $.015$.

For a probe logit write $(r-s)/(1+t)$, where $r$ is the real logit at that mesh point, $s$ the chemical-potential displacement divided by the real temperature and $t$ the relative temperature displacement. At probe $A$ on the low bands, $|r|<2.2$, $|s|<.115$, $|t|<.15$, giving imaginary part below $(.115+2.2\cdot.15)/.85<1$ in modulus. Its high-band logit has real part greater than one. At probe $B$, $|t|<.42$ and the absolute real energy offset at the mesh point exceeds $.217$. Since the angle of $1+t$ has sine of modulus at most $|t|$,
$$
 \left|\operatorname{Re}\frac{r-s}{1+t}\right|
 \ge\left(|r|-\frac{|s|}{\sqrt{1-|t|^2}}\right)
                \operatorname{Re}\frac1{1+t}
 \ge \frac{.217-.098/\sqrt{1-.42^2}}{.074+.0111}>1 .
$$
Consequently all occupations have modulus below two. The scaled total width is below $4.1\cdot10^6$, the state scales are at least $.053$ and $|E-\mu_i|<13$ on incident probe and hot energies. These estimates give a bound $10^{11}$ on $F,p,q$ throughout this neighborhood.

Cauchy estimates on lines of radius $.01$, and on two independent directions each of radius $.005$ for the second derivative, give derivative bounds $10^{13},4\cdot10^{15}$ in the $.001$ neighborhood of the strip image. In particular the entries of $R,E,L_{43}+370000,p(Y)-89,q(Y)-1110$ have modulus below $10^{17}$ in the strip. For $g$ one may use the strip bound 45.

Moving the integration contour bounds each corresponding Fourier coefficient of index $j$ by $10^{17}e^{-.115|j|}$. The uniform error after retaining terms through degree 1210 is below $10^{-41}$ by the geometric series. For the retained real trigonometric polynomial, Bernstein's inequality in radians bounds its second derivative by $1210^2$ times its uniform norm. At a point of largest absolute value its first derivative vanishes. Thus the uniform norm is at most the largest sampled modulus divided by $1-(1210\pi/4096)^2/2>.56$. Applying this to each entry and summing three bounds in each row of $E$ gives
$$
\begin{aligned}
 \|R\|&<2\cdot10^{-35}, & \|E\|&<3\cdot10^{-7},\\
 -710000&<L_{43}<-30000, &
 |p(Y)-89|&<10,\quad |q(Y)-1110|<110.
\end{aligned}
$$
Each retained polynomial has its exact integral mean on the mesh. This also holds after multiplication by $e^{2\pi i u}$.

## 4. Contracting transverse dynamics

For $\delta=10^{-23}$ use $X=Y(u)+B(u)y$, $\|y\|\le\delta$. Its derivative $M_y=[Y'+B'y,B]$ is invertible with inverse norm below 370. With field $TF$ the local equations are
$$
 \dot u=1+e_0,\qquad \dot y=Dy+e_s,\qquad
 M_y\binom{e_0}{e_s}
       =R+Ey+T\big(F(X)-F(Y)-J(Y)By\big).
$$
These follow by substitution and the chain rule. The final term is bounded by $5\cdot4\cdot10^{15}\cdot49\delta^2/2$ and its derivative in $y$ by $5\cdot4\cdot10^{15}\cdot49\delta$. Including $\|B'\||e_0|$ in the derivative estimate before applying the inverse gives
$$
        \|(e_0,e_s)\|<2\cdot10^{-26},\qquad
        \|\partial_y(e_0,e_s)\|<.004 .
$$
All transverse faces point strictly inward, since $D_{ii}<-.78$. The phase speed is positive. In the derivative in $y$ of $(Dy+e_s)/(1+e_0)$ the row norm of the error on $D$ before division is at most
$$
 .004+(710000\delta+2\cdot10^{-26})\cdot.004/(1-2\cdot10^{-26}).
$$
The diagonal plus absolute off-diagonal row sum is thus below $-.77$. Integrating the derivative on line segments in the cube gives the upper right derivative of the maximum distance between two solutions bounded by $-.77$ times that distance. The one-turn map is a strict contraction of the cube into itself. Its unique fixed point projects locally diffeomorphically to a periodic solution with nonzero velocity and all transverse multipliers strictly inside the unit disk.

At equal phase the orbit differs from $Y$ by at most $7\delta$ and each scaled observable by at most $10^{13}\cdot7\delta$. The time weight $(1+e_0)^{-1}$ normalized to have integral one differs from one by less than $5\cdot10^{-26}$. Thus the fraction of elapsed physical time differs from $u$ by less than $5\cdot10^{-26}$ and the complex first-harmonic factor by less than $4\cdot10^{-25}$. With observable bound 1300 these errors and the Fourier tails fit the verifier's $10^{-7}$ pad on the means and first harmonic. The first-harmonic magnitude of the sampled $p(Y)$ exceeds $1/2$. An integer multiple cover would force that harmonic to vanish in actual time, so the turn gives the fundamental period. It lies between $10^9T/(1+2\cdot10^{-26})$ and $10^9T/(1-2\cdot10^{-26})$.

## 5. Arithmetic and replay

Run Python 3 with assertions enabled in this directory. The worker count changes only the scheduling of independent sample evaluations.

~~~sh
CYCLE_WORKERS=3 python3 -B cycle.py
~~~

The [transcript](cycle.txt) gives outward integer endpoints times the printed power of ten. The checker uses integer interval endpoints on the $10^{-60}$ grid, the Machin formula for $\pi$, half angles and angle addition, and interval matrix inversion as in [Section 7 of the earlier proof](../2026-12-20-gate/cycle.md). The exponential enclosure uses monotonicity to reduce to $e^{-x}$ with $0\le x\le300$, followed by the Taylor polynomial of degree 45 for $e^{-x/1024}$ and ten squarings. The Taylor remainder is at most $(300/1024)^{46}/46!<10^{-60}$ before squaring.

The 24 Gauss–Legendre nodes are verified by distinct rational sign brackets of radius $10^{-52}$. The weights use the derivative error bound from $\|P_{24}''\|_\infty\le24^4$. For center $e$ and full width $w$ write $E=e+wt/2$. At real sampled states the largest incident logit imaginary part on $|t|\le20$ is bounded in modulus by $20\cdot.002/.0265<\pi/2$. Thus occupations and complements have modulus at most one there. The probe energy offsets have modulus below 13, giving logits of modulus below 500. Each occupation derivative with respect to scaled state coordinates costs at most $.55\cdot500/.0265$. The receiver factors are bounded by $1/.053$ or $13/(3\cdot.0265\cdot.053)$, with additional derivatives from a heat weight or temperature denominator costing at most $.55$ or a factor $.55/.0265$, respectively. Including the total scaled width gives a common bound below $10^{17}$ for the summed absolute integrands of any scalar field, derivative or readout entry. The quadrature is positive and exact through degree 47. Cauchy estimates therefore bound the combined error per scalar by
$$
            2\cdot10^{17}20^{-48}/(1-1/20)<10^{-36},
$$
the radius added in the verifier.

The optional [collocation routine](guide.py) and [high-precision refinement](make.py) use 641 phases. To regenerate a guide with NumPy, SciPy and mpmath in a separate copy, run

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B make.py
CYCLE_WORKERS=3 python3 -B cycle.py
~~~

This overwrites the local guide. Its coefficients may depend on the numerical libraries. Any replacement requires a fresh interval check.
