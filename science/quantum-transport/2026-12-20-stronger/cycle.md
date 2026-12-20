# A nonuniform phase coordinate certifies a larger oscillation

## 1. The autonomous circuit

Use the six-band architecture of [case A](../2026-12-20-engine-cycle/engine.md), with the original centers
$$
 (x,p,a,y)=(11.63716255,4.94734489,5.565449505,11.70074541).
$$
The full widths on the $A,B$ swaps at $x,p$ are $9.6809\cdot10^{-7},1.2223\cdot10^{-9}$. On $A,C$ at $a$ the width is $4.7607\cdot10^{-9}$ and on $B,C$ at $y$ it is $.004$. The two hot flanks occupy the intervals immediately on either side of the $A,B$ swap at $x$, each of width $4.1127\cdot10^{-5}/2$. Keep $T_H=2,\ T_C=1$, with
$$
             h=\mu_H=-.78,\qquad v=\mu_C=-1.48.
$$
These decimals are exact. Each terminal has one mode and each probe has flat unit storage density. The particle current $X_H$ and heat $Q_H$ leaving the hot lead on the flanks do not depend on any disjoint direct swaps between leads.

**Proposed computer-assisted theorem.** There exists an attracting hyperbolic periodic orbit with
$$
\begin{aligned}
 5338542368 &<\text{fundamental period}<5338542369,\\
 78.824293 &<10^9\langle X_H\rangle<78.824295,\\
 978 &<10^9\langle Q_H\rangle<980.
\end{aligned}
$$
The bare power contribution of the flanks is $-.70\langle X_H\rangle$. A smaller current there means a smaller subtraction from the electrical output provided by direct contacts.

The [guide](guide.dat) uses a nonuniform phase variable to resolve rapid changes of probe state. No clock or time dependence enters the physical circuit. The [verifier](cycle.py) treats the guide coefficients as exact rational numbers and bounds the differential equation error over the whole turn.

## 2. The guide and its frame

Follow the state and time convention of [the earlier cycle proof](../2026-12-20-gate/cycle.md), now with origin $(4.70,.56,11.04,.062)$ and diagonal scales $(.56,.56,.062,.062)$. Thus $X$ denotes $(\mu_A,T_A,\mu_B,T_B)$ after subtracting the origin and dividing by these scales. Measure time in units of $10^9$. Write $F(X)$ for the field, $J=DF$, $p(X)=10^9 X_H$ and $q(X)=10^9 Q_H$. At each probe the physical rates before scaling are the incoming particle current and the incoming heat divided by $(\pi^2/3)T_i$. The Jacobian includes the derivatives of both heat weight and temperature denominator.

Use the maximum norm and its induced row sums. Let $u$ be phase in turns, $\phi=2\pi u$. Define
$$
 \Theta(u)=u-\frac{.46\sin\phi+.30(\cos\phi-1)}{2\pi},
 \qquad w(u)=\Theta'(u)=1-.46\cos\phi+.30\sin\phi .
$$
Then $.45<w<1.55$ and $\Theta(1)-\Theta(0)=1$. The guide gives a period $T\in(5.33854236895,5.33854236897)$, constants $a\in(-1.46,-1.45)$, $b\in(-36,-35)$ and real trigonometric polynomials $Y(u),B(u)$ of sizes $4$ and $4\times3$. The data lines after the first specify $Y$ and then the columns of $B$ using a degree, constant and successive cosine-sine pairs. Except for degrees the integers are in units of $10^{-50}$.

Define
$$
\begin{aligned}
 M&=[Y',B], & R&=Tw F(Y)-Y',\\
 L&=Tw J(Y)B-B', & E&=L-BD,\\
 D&=\operatorname{diag}(a,b-g,L_{43}),\\
 g&=2\pi(2.15\sin\phi+3.38\cos\phi+1.68\sin2\phi+1.88\cos2\phi).
\end{aligned}
$$
The term $g$ is the logarithmic derivative of a periodic scaling on the second transverse column. The final column has fourth component one and is assigned a variable rate. These choices control large amplitude changes along the turn.

## 3. Uniform estimates

The following strict bounds are checked at all $4096$ grid points $u=j/4096$.

| Sampled quantity | Upper bound |
|---|---:|
| $\|M^{-1}\|$ | $300$ |
| $\|M^{-1}M'\|$ | $1400$ |
| $\|R\|$ | $10^{-33}$ |
| $\|E\|$ | $5\cdot10^{-8}$ |
| $|L_{43}+360000|$ | $190000$ |
| $|p(Y)-76|,\ |q(Y)-945|$ | $5,\ 65$ |
| $-g$ | $27$ |

The bound $|g'|<510$ implies $b-g<-7$ everywhere. Absolute coefficient sums with derivative factors $(2\pi k)^j$ give $\|B\|<10$, $\|B'\|<200$ and $\|M''\|<30000$ on the real line. Thus for the nearest mesh point $u_0$,
$$
 \|M(u_0)^{-1}(M(u)-M(u_0))\|
 <1400/8192+300\cdot15000/8192^2<.24 .
$$
This gives inverse norm below 395.

To bound the residuals between samples, consider $|\operatorname{Im}\phi|\le.115$. Absolute coefficient sums with weights $(9/8)^k$ give $\|Y'\|<75$, $\|B\|<15$, $\|B'\|<450$ there. The displacement of $Y$ from its value at the real part is bounded componentwise by $(.07,.08,1.22,.12)$. For this last estimate subtract the unweighted sums, since the change of each cosine and sine is at most $e^{.115k}-1$.

The verifier encloses each sampled physical state in
$$
   (4.57,4.86)\times(.41,.72)\times(10.75,11.441)\times(.024,.089).
$$
Even allowing a further complex displacement of norm $.012$ from the strip image in scaled coordinates, the componentwise errors in physical coordinates from the nearest sample are below $(.052,.057,.077,.009)$. This adds $75/8192+.012$ to each displacement bound before rescaling. The temperature moduli are above $.015$.

The probe logits are $(r-s)/(1+t)$ with $r$ the real sample logit and $s,t$ the changes in potential and temperature divided by the real sample temperature. At probe $A$ the low bands have $|r|<2.44$, $|s|<.127$ and $|t|<.14$, giving an imaginary part below one in modulus. The high band has real part above one. At probe $B$, $|t|<.375$ and all real sample offsets have modulus above $.196$. The angle of $1+t$ has sine bounded by $|t|$ in modulus. Hence
$$
 \left|\operatorname{Re}\frac{r-s}{1+t}\right|
 \ge \left(|r|-\frac{|s|}{\sqrt{1-|t|^2}}\right)\operatorname{Re}\frac1{1+t}
 \ge \frac{.196-.077/\sqrt{1-.375^2}}{.089+.009}>1 .
$$
All occupations have modulus below two. With $|E-\mu_i|<13$ on incident hot and probe energies, scaled widths adding to less than $4.1\cdot10^6$ and coordinate scales at least $.062$, this gives $10^{11}$ as a bound on $F,p,q$. Cauchy estimates on lines of radius $.01$ and pairs of directions of radius $.005$ bound the first and second derivatives by $10^{13},4\cdot10^{15}$ in the $.001$ neighborhood of the strip image.

Since $|w|<2$, $|g|<80$ and $|\exp(2\pi i\Theta)|<2$ on that strip, every scalar entry of
$$
        R,E,L_{43}+360000,\quad
        p(Y)-76,\quad q(Y)-945,\quad
        wp(Y),\quad wq(Y),\quad wp(Y)e^{2\pi i\Theta}
$$
has strip bound $10^{17}$. Contour translation bounds each Fourier coefficient of order $k$ by $10^{17}e^{-.115|k|}$. Hence the uniform error after retaining terms through degree 1210 is below $10^{-41}$. Every retained polynomial has exactly its integral mean on the grid.

For a real retained polynomial, Bernstein's inequality twice in radians gives the second derivative bounded by $1210^2$ times its uniform norm. At a point of largest absolute value the first derivative vanishes. Thus the norm is bounded by the largest sampled modulus divided by $1-(1210\pi/4096)^2/2>.56$. Applying this entrywise and summing three bounds per row for $E$ gives
$$
 \begin{aligned}
  \|R\|&<2\cdot10^{-33},& \|E\|&<3\cdot10^{-7},\\
  -700000&<L_{43}<-20000,&
  |p(Y)-76|&<9,\quad |q(Y)-945|<117 .
 \end{aligned}
$$

## 4. Contraction and the time change

Define $X=Y(u)+B(u)y$ on $\|y\|\le\delta=10^{-23}$. The derivative $M_y=[Y'+B'y,B]$ is invertible with inverse norm below 400. Use a new time parameter $\tau$ that satisfies $dt/d\tau=T w(u)$, where $t$ is the scaled physical time. In these local coordinates,
$$
 \frac{du}{d\tau}=1+e_0,\qquad
 \frac{dy}{d\tau}=Dy+e_s,\qquad
 M_y\binom{e_0}{e_s}=R+Ey+Tw\big(F(X)-F(Y)-J(Y)By\big).
$$
Indeed substitution gives $dX/d\tau=Tw F(X)$ exactly. The last term on the right has norm bounded by $10\cdot4\cdot10^{15}\cdot100\delta^2/2$ and derivative in $y$ bounded by $10\cdot4\cdot10^{15}\cdot100\delta$. Including $\|B'\||e_0|$ in the derivative estimate before applying the inverse gives
$$
       \|(e_0,e_s)\|<10^{-25},\qquad
       \|\partial_y(e_0,e_s)\|<.02 .
$$
Every transverse face points strictly inward since $D_{ii}<-1.45$. The phase increases. In the derivative of $(Dy+e_s)/(1+e_0)$ with respect to $y$, the error on $D$ before division has row norm below
$$
       .02+(700000\delta+10^{-25})\cdot .02/(1-10^{-25}).
$$
The diagonal plus absolute off-diagonal sum is below $-1.4$ on each row. Integrating the derivative on line segments in the cube gives an upper right derivative of the maximum distance between solutions of at most $-1.4$ times that distance. Thus the one-turn map contracts the cube into itself. Its unique fixed point projects locally diffeomorphically to a nonconstant periodic motion with all transverse multipliers inside the unit circle. The positive change of time leaves this return map unchanged.

## 5. The actual means and period

On the orbit
$$
    \frac{dt}{du}=\frac{T w(u)}{1+e_0}.
$$
Since $\int_0^1 w=1$, a turn in original time takes between $10^9T/(1+10^{-25})$ and $10^9T/(1-10^{-25})$. Its normalized time weight differs from $w$ by at most $3\cdot10^{-25}w$. The fraction of actual elapsed time therefore differs from $\Theta(u)$ by at most $3\cdot10^{-25}$. This changes the first-harmonic phase factor by at most $2\cdot10^{-24}$.

At the same phase the exact orbit differs from $Y$ by at most $10\delta$ and each scaled observable by at most $10^{13}\cdot10\delta$. Using the observable bound 1100, the time and phase errors above and the Fourier tails, $10^{-7}$ suffices to enclose the errors of the sampled weighted means and first harmonic in actual time. The sampled first harmonic of the particle rate, with weight $w$ and exponential factor $\exp(2\pi i\Theta)$, has modulus above $1/2$. A signal repeating an integer number of times greater than one within the turn would have zero first harmonic. Thus this turn gives the fundamental period.

## 6. Arithmetic and replay

Use Python 3 with assertions enabled in this directory. The number of workers controls only the scheduling of independent phase evaluations.

~~~sh
CYCLE_WORKERS=3 python3 -B cycle.py
~~~

The [transcript](cycle.txt) reports outward integer endpoints times each printed power of ten. The verifier uses integer intervals on the $10^{-60}$ grid, Machin's formula for $\pi$, angle halving and addition and interval elimination as in [Section 7 of the first proof](../2026-12-20-gate/cycle.md). Reduce each Fermi evaluation by monotonicity to exponentials $e^{-x}$ for $0\le x\le300$, using the Taylor polynomial of degree 45 at $-x/1024$ and ten squarings. The pre-squaring remainder is at most $(300/1024)^{46}/46!<10^{-60}$. The first-harmonic factor uses the tabled sine and cosine multiplied by the exponential of an imaginary phase correction of modulus below $.86$. The degree 32 Taylor remainder for this last factor is bounded by $.86^{33}/33!<10^{-34}$ on the imaginary axis.

Each of the 25 Gauss–Legendre nodes is checked by a rational sign bracket of radius $10^{-52}$. Weights use the derivative error from $\|P_{25}''\|_\infty\le25^4$. For a band of center $e$ and full width $b$ write $E=e+bz/2$. At each sampled physical state the logit imaginary parts have modulus at most $18\cdot.002/.024=1.5$ on $|z|\le18$. Thus the occupations and their complements have modulus at most one. Probe energy offsets have modulus below 13 and logits below 550. Each derivative of an occupation with respect to scaled state coordinates costs at most $.56\cdot550/.024$. Receiver factors are bounded by $1/.062$ or $13/(3\cdot.024\cdot.062)$ with additional derivatives from a heat weight or temperature denominator costing at most $.56$ or a factor $.56/.024$ respectively. Including the scaled total width gives a bound $10^{17}$ for the summed absolute integrands of any field, derivative or observable entry. By Cauchy on the indicated disk, positivity and exactness through degree 49, each integrated error fits its pad,
$$
              2\cdot10^{17}18^{-50}/(1-1/18)<10^{-36}.
$$

The optional [numerical guide builder](guide.py) and [refinement script](make.py) use 513 collocation phases with the displayed $w$. In a separate copy with NumPy, SciPy and mpmath installed, a candidate can be regenerated with

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B make.py
CYCLE_WORKERS=3 python3 -B cycle.py
~~~

This overwrites the local guide. Numerical libraries can affect its coefficients, so any replacement requires a fresh interval check.
