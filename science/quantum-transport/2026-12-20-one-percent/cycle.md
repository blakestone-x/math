# An attracting probe cycle with a certified mean particle rate

## 1. Exact model and orbit

Take the instantaneous flat-density probe model of [case A](../2026-12-20-engine-cycle/engine.md). The hot and cold lead temperatures are $2,1$ and their potentials are $h=-.78,\ v=-1.33$. The probe bands have exact centers and full widths

| Pair | Center | Full width |
|---|---:|---:|
| $A,B$ | $x=11.5790355$ | $7.84798\cdot10^{-8}$ |
| $A,B$ | $p=4.94734489$ | $3.96341\cdot10^{-11}$ |
| $A,C$ | $a=5.6047358$ | $2.07391\cdot10^{-10}$ |
| $B,C$ | $y=11.6537908$ | $.000760571$ |
| $H,B$ | two equal flanks at $x$ | $1.13318\cdot10^{-6}$ combined |

The flanks immediately adjoin the $A,B$ band at $x$. All these contacts are reciprocal swaps with one mode per terminal. Write $X_H,Q_H$ for the particle and heat currents leaving the hot lead through the flanks. They are independent of any additional disjoint direct swaps between the leads.

**Proposed computer-assisted theorem.** A hyperbolic attracting periodic orbit exists with
$$
\begin{aligned}
 129830565960 &<\text{fundamental period}<129830565961,\\
 2.26371 &<10^9\langle X_H\rangle<2.26373,\\
 27 &<10^9\langle Q_H\rangle<29 .
\end{aligned}
$$
The flank contribution to mean power is $-.55\langle X_H\rangle$. Reducing the mean particle rate here increases the net output when direct bands are included.

## 2. A periodic approximation and a moving frame

Use scaled state $X$ given by subtracting $(4.70,.56,11.04,.062)$ from $(\mu_A,T_A,\mu_B,T_B)$ and dividing by $(.56,.56,.062,.062)$ componentwise. Scale time in units of $10^9$. Write $F(X)$ for the field, $J=DF$, $p(X)=10^9 X_H$ and $q(X)=10^9 Q_H$. At each probe the physical rates before scaling are the incoming particle current and the incoming heat divided by $(\pi^2/3)T_i$. The Jacobian includes derivatives of the heat weight and temperature denominator.

Use the maximum norm and its induced row sums. With $u$ in turns and $\phi=2\pi u$, define the trigonometric polynomial
$$
  H_d(u)=\sum_{k=1}^n\big(d_{k,1}\cos k\phi+d_{k,2}\sin k\phi\big)
$$
for a list $d$ of $n$ coefficient pairs. Take
$$
\begin{aligned}
 d={}&\big((-.3574,.2594),(-.1165,.2276),(.0654,.1038)\big),\\
 s={}&\big((-2.8987,14.7666),(-2.2193,5.3678),(-1.2404,2.4193),\\
      &\hspace{1.7em}(-.4962,1.0111),(-.1064,.3836),(.0181,.0761)\big),\\
 w={}&1+H_d,\qquad \Theta(u)=\int_0^u w(r)\,dr,\qquad g=H_s'.
\end{aligned}
$$
This nonuniform phase coordinate resolves changes in state during a turn. The physical circuit has no prescribed clock or time dependence.

The [guide](guide.dat) gives a scaled period $T\in(129.83056596038,129.83056596039)$, constants $\alpha\in(-5.74,-5.73)$, $\beta\in(-73.55,-73.54)$ and real trigonometric polynomials $Y(u),B(u)$ of sizes $4$ and $4\times3$. The data lines after the first specify $Y$ and then the columns of $B$ using a degree, constant and successive cosine-sine pairs. Except for degrees the integers are in units of $10^{-50}$.

Define
$$
\begin{aligned}
 M&=[Y',B], & R&=Tw F(Y)-Y',\\
 L&=Tw J(Y)B-B', & E&=L-BD,\\
 D&=\operatorname{diag}(\alpha,\beta-g,L_{43}).
\end{aligned}
$$
The second transverse column uses a periodic scaling with logarithmic derivative $g$. The final column is assigned a variable rate. These choices let the frame remain well conditioned despite strong variation in transverse decay.


## 3. From a mesh to uniform estimates

The [verifier](cycle.py) checks the following strict bounds on the $4096$ points $u=j/4096$.

| Sampled quantity | Upper bound |
|---|---:|
| $\|M^{-1}\|$ | $185$ |
| $\|M^{-1}M'\|$ | $5400$ |
| $\|R\|$ | $10^{-31}$ |
| $\|E\|$ | $10^{-6}$ |
| $|L_{43}+775000|$ | $529000$ |
| $|p(Y)-2.1|,\ |q(Y)-26|$ | $.3,\ 4$ |
| $-g,\ |w-.76|$ | $67,\ .58$ |

The coefficient sums give $|g'|<4800$ and $|w'|<12$. Thus $\beta-g<-5.9$ and $.17<w<1.35$ everywhere. Also $\int_0^1 w=1$. Absolute sums with derivative factors $(2\pi k)^j$ give $\|B\|<8$, $\|B'\|<165$, $\|M''\|<57000$ on the real line. For the nearest mesh point $u_0$,
$$
 \|M(u_0)^{-1}(M(u)-M(u_0))\|
 <5400/8192+185\cdot28500/8192^2<.74 .
$$
This gives inverse norm below 720.

Consider the strip $|\operatorname{Im}\phi|\le .072$. Absolute coefficient sums with weights $(43/40)^k$ give $\|Y'\|<120$, $\|B\|<11$ and $\|B'\|<400$ there. Subtracting the unweighted sums bounds displacement of $Y$ from its value at the real part by $(.104,.137,1.23,.102)$ componentwise, since each sine or cosine changes by at most $e^{.072k}-1$.

Each sampled physical state lies in
$$
  (4.43,4.94)\times(.309,.83)\times(10.56,11.454)\times(.016,.09).
$$
Even allowing further complex displacement of norm $.006$ from the strip image in scaled coordinates, the componentwise errors in physical coordinates from the nearest sample are below $(.070,.089,.078,.0077)$. This adds $120/8192+.006$ to each displacement bound before rescaling. The temperature moduli are above $.0083$.


Probe logits take the form $(r-z)/(1+t)$ with $r$ the real sample logit and $z,t$ the changes of potential and temperature divided by the real sample temperature. At probe $A$ the low bands have $|r|<3.81,\ |z|<.227,\ |t|<.289$. The imaginary part is bounded by $(|z|+|r||t|)/(1-|t|)<1.88$, so the occupation $1/(1+e^{(r-z)/(1+t)})$ has modulus below two. The high band has real part above one. At probe $B$, $|t|<.482$ and all sample energy offsets have modulus above $.124$. The angle of $1+t$ has sine bounded by $|t|$ in modulus. Hence
$$
 \left|\operatorname{Re}\frac{r-z}{1+t}\right|
 \ge \left(|r|-\frac{|z|}{\sqrt{1-|t|^2}}\right)\operatorname{Re}\frac1{1+t}
 \ge \frac{.124-.078/\sqrt{1-.482^2}}{.09+.0077}>.3 .
$$
All occupations have modulus below four. With energy offsets below 13 in modulus on incident hot and probe energies, scaled widths adding to less than $770000$ and coordinate scales at least $.062$, a bound on $F,p,q$ is $10^{11}$. Cauchy estimates on lines of radius $.005$ and pairs of directions of radius $.0025$ bound first and second derivatives by $2\cdot10^{13},1.6\cdot10^{16}$ in the $.001$ neighborhood of the strip image.

On the strip, $|w|<2.4$, $|g|<400$ and $|\exp(2\pi i\Theta)|<2$ by integrating $w$ on the vertical segment. Every scalar entry of
$$
 R,E,L_{43}+775000,\quad p(Y)-2.1,\quad q(Y)-26,\quad
 wp(Y),\quad wq(Y),\quad wp(Y)e^{2\pi i\Theta}
$$
has strip bound $10^{18}$. In particular $\|L\|\le 320\cdot 2\cdot10^{13}\cdot11+400$, and $\|E\|\le\|L\|+11\max(500,\|L\|)$. Contour translation bounds each Fourier coefficient of order $k$ by $10^{18}e^{-.072|k|}$. Truncation through degree $n$ has uniform error at most
$$
    2\cdot10^{18}e^{-.072(n+1)}/(1-e^{-.072}).
$$
For $R$ use $n=1650$, giving an error below $7\cdot10^{-33}$. Elsewhere use $n=900$, giving an error below $2\cdot10^{-9}$. Each truncated polynomial has exactly its integral mean on the grid.


For a real retained polynomial, Bernstein's inequality twice in radians bounds the second derivative by $n^2$ times its uniform norm. Its first derivative vanishes where the largest modulus occurs. The uniform norm is therefore bounded by the largest sampled modulus divided by $1-(n\pi/4096)^2/2$, a denominator above $.199$ for degree 1650 and $.761$ for degree 900. Applying this entrywise with the stated tails and summing three bounds per row of $E$ gives
$$
 \begin{aligned}
  \|R\|&<6\cdot10^{-31},& \|E\|&<6\cdot10^{-6},\\
  -1500000&<L_{43}<-70000,&
  |p(Y)-2.1|&<.4,\qquad |q(Y)-26|<6 .
 \end{aligned}
$$

## 4. A contracting return map

Use $X=Y(u)+B(u)y$ on $\|y\|\le\delta=10^{-25}$. The derivative $M_y=[Y'+B'y,B]$ is invertible with inverse norm below 800. Write $t$ for scaled physical time and define a new time parameter $\tau$ by $dt/d\tau=T w(u)$. In local coordinates
$$
 \frac{du}{d\tau}=1+e_0,\qquad
 \frac{dy}{d\tau}=Dy+e_s,\qquad
 M_y\binom{e_0}{e_s}=R+Ey+Tw\big(F(X)-F(Y)-J(Y)By\big).
$$
Substitution gives $dX/d\tau=TwF(X)$ exactly. The last term on the right has norm at most $320\cdot1.6\cdot10^{16}\cdot64\delta^2/2$ and derivative in $y$ bounded by $320\cdot1.6\cdot10^{16}\cdot64\delta$. Including $\|B'\||e_0|$ in the derivative estimate before applying the inverse gives
$$
 \|(e_0,e_s)\|<3\cdot10^{-27},\qquad
 \|\partial_y(e_0,e_s)\|<.04 .
$$

Every transverse face points strictly inward since $D_{ii}<-5.7$. The phase increases. In the derivative of $(Dy+e_s)/(1+e_0)$ with respect to $y$, the error on $D$ before division has row norm below
$$
      .04+(1500000\delta+3\cdot10^{-27})\cdot .04/(1-3\cdot10^{-27}).
$$
The diagonal plus absolute off-diagonal sum is below $-5.6$ on each row. Integrating the derivative on line segments in the cube bounds the upper right derivative of the maximum distance between solutions by $-5.6$ times that distance. The one-turn map thus contracts the cube into itself. Its unique fixed point projects locally diffeomorphically to nonconstant periodic motion with all transverse multipliers inside the unit circle. The positive change of time leaves this return map unchanged.


## 5. Actual means and period

On the orbit,
$$
                 \frac{dt}{du}=\frac{T w(u)}{1+e_0}.
$$
Since $\int_0^1 w=1$, a turn in original time takes between $10^9T/(1+3\cdot10^{-27})$ and $10^9T/(1-3\cdot10^{-27})$. Its normalized time weight differs from $w$ by at most $10^{-26}w$. The fraction of actual elapsed time therefore differs from $\Theta(u)$ by at most $10^{-26}$, changing the first-harmonic phase factor by at most $7\cdot10^{-26}$.

At a fixed phase the exact orbit differs from $Y$ by at most $8\delta$ and each scaled observable changes by at most $2\cdot10^{13}\cdot8\delta$. With the observable bound 33, the time and phase errors above and twice the Fourier tails, $10^{-6}$ suffices to enclose the errors of the sampled weighted means and first harmonic in actual time. The sampled first harmonic of the particle rate, with weight $w$ and exponential factor $\exp(2\pi i\Theta)$, has modulus above $1/20$. A signal repeating an integer number of times greater than one within the turn would have zero first harmonic. This proves the fundamental-period claim.

## 6. Arithmetic and replay

Use Python 3 with assertions enabled in this directory. The number of workers controls only the scheduling of independent phase evaluations.

~~~sh
CYCLE_WORKERS=2 python3 -B cycle.py
~~~

The [transcript](cycle.txt) reports outward integer endpoints times the printed powers of ten. The verifier uses integer intervals on the $10^{-60}$ grid, Machin's formula for $\pi$, angle halving and addition and interval elimination as in [Section 7 of the first proof](../2026-12-20-gate/cycle.md). Reduce each Fermi evaluation by monotonicity to exponentials $e^{-x}$ for $0\le x\le500$, using the Taylor polynomial of degree 50 at $-x/1024$ and ten squarings. The pre-squaring remainder is at most $(500/1024)^{51}/51!<10^{-60}$. The first-harmonic factor uses the tabled sine and cosine multiplied by the exponential of an imaginary phase correction of modulus below one. The degree 35 Taylor remainder for this last factor is bounded by $1/36!<10^{-39}$ on the imaginary axis.


Each of the 21 Gauss–Legendre nodes is checked by a rational sign bracket of radius $10^{-52}$. Weights use the derivative error from $\|P_{21}''\|_\infty\le21^4$. For a band of center $e$ and full width $b$ write $E=e+bz/2$. At each sampled state all logit imaginary parts have modulus at most $24\cdot.000381/.016<.58$ on $|z|\le24$. Thus the occupations and their complements have modulus below one. Probe energy offsets have modulus below 13 and logits below 820. Each derivative of an occupation with respect to scaled state coordinates costs at most $.56\cdot820/.016$. Receiver factors are bounded by $1/.062$ or $13/(3\cdot.016\cdot.062)$ with additional derivatives from a heat weight or temperature denominator costing at most $.56$ or a factor $.56/.016$ respectively. Including the scaled total width gives a bound $10^{17}$ for the summed absolute integrands of any field, derivative or observable entry. By Cauchy on the indicated disk, positivity and exactness through degree 41, each integrated error fits its pad,
$$
              2\cdot10^{17}24^{-42}/(1-1/24)<10^{-36}.
$$

The optional [numerical guide builder](guide.py) and [refinement script](make.py) use 757 collocation phases with the displayed $w$. In a separate copy with NumPy, SciPy and mpmath installed, a candidate can be regenerated with

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B make.py
CYCLE_WORKERS=2 python3 -B cycle.py
~~~

This overwrites the local guide. Numerical libraries can affect its coefficients, so any replacement requires a fresh interval check.
