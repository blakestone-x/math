# The hidden second oscillation of A279613

## Statement and provenance

Use the coefficient index $u_0=1,u_1=-7$ of [O'Brien's thesis](https://oeis.org/A279619/a279619.pdf) (Theorem 6.5 and §8.5) and the recurrence on [OEIS A279613](https://oeis.org/A279613). The displayed OEIS offset is 1, so the first listed entry is $u_0$, not $u_1$. Write

$$
\phi=\arctan(3\sqrt3/13)-\pi,\qquad U_n=n^{4/3}7^{-n}u_n .
$$

**Theorem.** For constants defined below,

$$
 U_n=\Re\{e^{in\phi}(C+n^{-1/3}D)\}+O(n^{-1}).
$$

The following are **rigorous enclosures**, not fits:

$$
 6.93285988697<|C|<6.93285988698,\quad
 -1.09548231843<\arg C<-1.09548231842,\quad
 0.112<b:=\Im(D/C)<0.114 .
$$

Consequently even the ratio to the **corrected** leading wave $L_n=\Re(Ce^{in\phi})$ has every real number and both infinities as subsequential limits. There is no single fixed cosine giving ratio equivalence. More quantitatively, along $N=q^2$, with $q$ ranging over denominators of continued-fraction convergents of $\phi/\pi$,

$$
 \#\{1\le n\le N: U_nL_n<0\}\sim\frac{3b}{2\pi}N^{2/3}.
$$

We do not assert this count for arbitrary $N$.

O'Brien, §8.5.3 p. 71, fits 6.502807770 and −1.083913253 by least squares on $900\le n\le950$. The fitting objective uses a phase **outside** multiplication by $n$; the concluding display and OEIS put it inside. Neither placement gives the true leading wave. This distinction is separate from whether the symbol $\sim$ denotes a ratio or a less strict oscillatory approximation.

Credit: [Left to Solve](https://lefttosolve.com/p/oeis-a279613), [@deetilya, PR 243661](https://github.com/lefttosolve2/open-math-agents/pull/243661), merged Dec 10, 2026, already gives a Lean-accepted proof that $U_n-A\cos(n\phi+\beta)\to0$ for **some** $A>0,\beta$. Its proof also uses the symmetric cube and local fractional powers. Those steps and the additive leading law are not claimed as new. The theorem here computes the connection, retains the second wave, and resolves the stronger ratio and sign questions. It is a classical proof with a rational certificate, not a Lean formalization. No priority claim is intended.

## Differential equation and transfer

Let $\theta=x\,d/dx$, $H=1+13x+49x^2$, $J=2\theta H/3$, $K=7x/3+196x^2/9$. Let $y(0)=1$ solve

$$
 H\theta^2 y+J\theta y+Ky=0
$$

as a power series. Its coefficient recurrence uniquely determines it. Then $\sum u_n x^n=y^3$. Here is a finite algebra check using

$$
 P(X)=26X^4+52X^3+58X^2+32X+7,\quad Q(X)=267X^4+268X^2+18,
$$

$$
 R(X)=1274X^4-2548X^3+2842X^2-1568X+343.
$$

The given recurrence is equivalent to annihilation by

$$
 \theta^4+xP(\theta)+x^2Q(\theta+1)+x^3R(\theta+2)+2401x^4(\theta+2)^4.
$$

Apply this to $y^3$ and clear $H^4$. All coefficients in the basis $y^{3-j}(\theta y)^j$, $0\le j\le3$, vanish. To reproduce: in passing from $H^k\theta^k(y^3)$ to $H^{k+1}\theta^{k+1}(y^3)$ each coefficient $w$ at $j$ contributes $H\theta w-k(\theta H)w-jJw$ at $j$, $(3-j)Hw$ at $j+1$, and $-jKw$ at $j-1$. The code checks all four identities. The constant term then fixes the solution.

Take $r=(-13+3i\sqrt3)/98$, $z=x/r$, $c=49r^2$, $d=1-c$, $t=1-z$. Thus $H=(1-z)(1-cz)$ and $r^{-1}=7e^{i\phi}$. With $T=t\,d/dt$ the equation becomes

$$
 T^2y=a(t)Ty+g(t)y,\quad
 a(t)=\tfrac13+\frac{t}{1-t}-\frac{2ct}{3(d+ct)},\quad
 g(t)=-\frac{t}{d+ct}\left(\frac{7r}{3(1-t)}+\frac{4c}{9}\right).
$$

Its local exponents are $0,1/3$. Write

$$
 y=A Y_0(t)+B t^{1/3} Y_{1/3}(t),
$$

where the analytic factors have constant term 1, the branch is positive on the radial segment, and $A,B$ refer to continuation from the origin. The solutions are independent by their leading powers. Only $r,\bar r$ are possible nonzero finite singularities of the differential equation. The solution analytic at zero therefore extends to a slightly larger disk slit radially outward from each root (continuation about zero is trivial). Cubing gives analytic terms and the two leading fractional terms $3A^2B t^{1/3},3AB^2 t^{2/3}$ followed by nonanalytic powers starting at $4/3$. At $\bar r$ the data are conjugate.

Standard singularity analysis (Flajolet–Sedgewick, *Analytic Combinatorics*, Ch. VI, transfer with multiple singularities) gives

$$
 C=6A^2 B/\Gamma(-1/3),\qquad D=6A B^2/\Gamma(-2/3).
$$

Indeed each power $t^s$ contributes $r^{-n}n^{-1-s}(1+O(n^{-1}))/\Gamma(-s)$. Local analytic parts to any finite order may be removed simultaneously by Hermite interpolation; the remainder $O(t^{4/3})$ costs $O(7^n n^{-7/3})$. This proves the stated error.

## Rational certificate

Run **python3 verify.py** (standard library, assertions enabled). Here are the bounds behind the reproducible calculations in **replay.txt**.

Match the analytic origin series at $z=2/3$ to both local solutions at $t=1/3$, using values and Euler derivatives: $Ty=-\theta y/2$ there. If the origin pair is $(a_*,b_*)=(y,\theta y)$ and the local pairs are $(u,v)=(Y_0,TY_0)$ and $(p,q)=(Y_{1/3},(T+1/3)Y_{1/3})$, then

$$
 A=\frac{a_*q+b_*p/2}{uq-vp},\qquad
 B=3^{1/3}\frac{-ub_*/2-a_*v}{uq-vp}.
$$

The script obtains the local coefficients by clearing denominators: in ordinary derivatives the operator is

$$
 t^2(1-t)^2(d+ct)y''+
 t\left[-(1-t)t(d+ct)+\tfrac23(1-t)^2(d+2ct)\right]y'
 +t\left[7r(1-t)/3+4c(1-t)^2/9\right]y.
$$

To bound tails let $w=z$ or $t$, $E=w\,d/dw$, $V=(Y,EY)$ for any analytic factor (at the origin $Y=y$). Then $EV=M(w)V$. At the origin the second row of $M$ is $(-K/H,-J/H)$; locally after taking out $t^s$ it is $(g+s(a-1/3),a-2s)$ for $s=0,1/3$. The first row is $(0,1)$ throughout. Thus $M_0$ has second row $(0,\lambda)$ with $|\lambda|\le1/3$, giving $\|(nI-M_0)^{-1}\|_\infty\le5/(2n)$ for $n\ge1$, using the maximum absolute row sum.

For $M=\sum M_j w^j$, $\sum_{j\ge1}\|M_j\|_\infty R^j<20$. Indeed at the origin use $R=4/5$, bound the $K/H$ series absolutely by $(R/3+4R^2/9)/(1-R)^2$ and $J/H$ by $4R/(3(1-R))$ by logarithmic differentiation of the two factors. Locally use $R=1/2$, $|d|>0.74$, $|c|=1$: the absolute majorants for $a-1/3$ and $g$ are at most $R/(1-R)+2R/(3(0.74-R))$ and $R(1/(3(1-R))+4/9)/(0.74-R)$, respectively.

By coefficient induction $\|V_n\|_\infty$ is bounded by coefficient $n$ of $\exp(\tfrac52\sum_{j\ge1}\|M_j\|_\infty w^j/j)$: differentiate this scalar majorant by $E$ and compare the recurrence, beginning at 1. Its value at $R$ is below $e^{50}$. The omitted tail after degree 600 at either matching argument is below $3^{50}(5/6)^{601}<10^{-22}$. All truncated sums use exact $\mathbb Q(\sqrt{-3})$ arithmetic. Subsequent interval operations round outwards; square and cube roots are checked by powering.

For $k=1,2$, integrate $3x^{k-1}e^{-x^3}$ on $[0,4]$ by 300 Maclaurin terms of the exponential, with Taylor remainder bounded by integrating the absolute next term. The rest of $\Gamma(k/3)$ is at most $e^{-64}<2^{-64}$ by substitution. Gamma recurrence gives the two negative arguments. The phase uses Machin's formula for $\pi$ and alternating arctangent series. All quoted interval comparisons are exact.

## Ratio and sign reversals

The rotation $\phi/\pi$ is irrational: otherwise $2\cos\phi=-13/7$ would be a rational algebraic integer. In particular the leading wave vanishes at most once. A ratio equivalence to any fixed nonzero cosine wave with arbitrary frequency and phase would imply additive convergence to it, since the wave is bounded (and the ratio must eventually be defined). The difference of two finite trigonometric sums tending to zero is identically zero: group equal frequencies modulo $2\pi$, multiply by each conjugate frequency and take Cesàro means. Thus only $L_n$ could work. This also rules out the fitted amplitude at either phase placement, since the actual pair of frequencies is distinct.

Write $D/C=h+ib$, $\psi_n=n\phi+\arg C$ and $\delta_n=\psi_n-\pi/2\pmod\pi$ represented near zero in $[-\pi/2,\pi/2)$. Then

$$
 U_n/|C|=(1+h n^{-1/3})\cos\psi_n-b n^{-1/3}\sin\psi_n+O(n^{-1}).
$$

For each convergent denominator $q$, any consecutive block of $q$ points of $\delta_n$ lies, after a permutation, within $\pi/q$ of a translated uniform grid: use the convergent $p/q$ on the offsets $0,\ldots,q-1$, with error $|\phi/\pi-p/q|<q^{-2}$. In $q^2\le n<q^2+q$ one can therefore hit $\delta_n=\xi q^{-2/3}+O(q^{-1})$ for each fixed nonzero real $\xi$. Since $n/q^2\to1$, the ratio tends to $1+b/\xi$. The value 1 follows away from the zeros by density. Targeting $\pm q^{-5/6}$ instead gives divergence to the corresponding infinities, because the grid error is still smaller and the divided remainder is $O(n^{-1}/|\delta_n|)$. This proves the full cluster statement.

Finally, for any fixed $0<\varepsilon<b/2$, the strict sign-reversal event contains

$$
 -(b-\varepsilon)n^{-1/3}<\delta_n<-\varepsilon n^{-1/3}
$$

and is contained in

$$
 -(b+\varepsilon)n^{-1/3}<\delta_n<0
$$

for all sufficiently large $n$. Indeed a reversal requires $|\cos\psi_n|=O(n^{-1/3})$; after removing the common alternating sign the two waves there are $\sin\delta_n$ and $\delta_n+bn^{-1/3}+O(n^{-2/3})$.

For fixed $0\le a_0<a_1$, the interval $(-a_1 n^{-1/3},-a_0 n^{-1/3})$ has hit count asymptotic to $3(a_1-a_0)N^{2/3}/(2\pi)$ along $N=q^2$. To see this, split indices into geometric blocks $[X,(1+\eta)X)$, fixing small $\eta>0$ and truncating at $N$. Freeze each endpoint at its extremes to obtain inner and outer intervals. Their widths differ from the moving width by $O_{a_0,a_1}(\eta n^{-1/3})$. For any fixed interval, a block of length $m$ has count $m$ times its normalized length plus $O(m/q+q)$ by the grid estimate and one incomplete block. Summing costs $O_\eta(q\log N)=o(N^{2/3})$; finitely many initial indices are irrelevant. Now use $\sum_{n\le N}n^{-1/3}\sim 3N^{2/3}/2$ and take $\eta\downarrow0$. Applying both bounds and then $\varepsilon\downarrow0$ proves the sign count.
