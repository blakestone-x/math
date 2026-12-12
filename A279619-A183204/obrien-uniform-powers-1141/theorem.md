# A279619: O'Brien's asymptotic series and a uniform formula for all powers

## What is being proved

Take $c_{-1}=0,c_0=1$ and

$$
(n+1)^2c_{n+1}=(26n^2+13n+2)c_n+3(3n-1)(3n-2)c_{n-1}.
$$

Write $F(x)=\sum c_n x^n$ and put

$$
 Z=\sum_{m,l\in\mathbb Z}\exp\left(-\frac{2\pi}{\sqrt7}(m^2+ml+2l^2)\right),\qquad
 C=\frac{\sqrt{27}}{8\pi^{3/2}Z}.
$$

Then **Conjecture 8.1 of [O'Brien's thesis](https://oeis.org/A279619/a279619.pdf)** holds, with a full expansion in integral powers of $1/n$:

$$
 c_n\sim C\,27^n n^{-3/2}\left(
 1-\frac{215}{1008n}-\frac{1265}{290304n^2}
 +\frac{4683055}{877879296n^3}+\cdots\right).
$$

The thesis gives $C\approx0.09552$. All 70 decimal places in [OEIS A279619](https://oeis.org/A279619) are certified below, not extrapolated.

There is also a **single relative asymptotic valid uniformly in every integer $k\ge1$**, with no restriction on its rate of growth. Define $P(z)=F(z/27)/Z$, $\mu(r)=rP'(r)/P(r)$ and $v(r)=r\mu'(r)$. Choose $0<r<1$ by $\mu(r)=n/k$. Then

$$
 [x^n]F(x)^k=(1+o(1))\,27^n Z^k\frac{P(r)^k r^{-n}}{\sqrt{2\pi k v(r)}}.
 \tag{1}
$$

More explicitly, let $a=\sqrt{27}/(4\pi Z^2)$ and $B=10/63-a^2/2$. Whenever $1\le k=o(n^{3/4})$,

$$
 [x^n]F(x)^k\sim
 27^n Z^k\frac{ak}{2\sqrt{\pi}\,n^{3/2}}
 \exp\left(-\frac{a^2 k^2}{4n}+\frac{B a^2 k^3}{4n^2}\right).
 \tag{2}
$$

Thus the first exponential factor matters already for $k$ of order $\sqrt n$, and the second for $k$ of order $n^{2/3}$. The surprising feature of (1) is that its Gaussian-looking prefactor works even at fixed $k$, where the saddle is **not** Gaussian. We prove this range separately.

**Scope and credits.** The $k=2$ series is [A183204](https://oeis.org/A183204); its leading equivalent $\sqrt{27}\,27^n/(4(\pi n)^{3/2})$ is already listed there by Václav Kotešovec (2015). Its relation to the square is also known (O'Brien, Theorems 3.7, 6.1 and 6.3; the OEIS A183204 square-root identification is also credited to Peter Bala, Aug 3, 2026). The recurrence, three displayed corrections and OEIS digits are prior statements, not discoveries here. The method uses classical transfer and saddle analysis (compare Flajolet–Sedgewick, *Analytic Combinatorics*, Chapters VI and VIII). This concerns O'Brien’s **asymptotic** Conjecture 8.1, not the separate Chan–Cooper–Sica Conjecture 5.4 or the Lucas congruence entry. No priority assertion and no Lean formalization.

## The theta value and the square-root singularity

Let $q=e^{2\pi i\tau}$ in the upper half-plane, $w=(\eta(7\tau)/\eta(\tau))^4$, $H=1+13w+49w^2$, $X=w/H$, and $f(\tau)=\sum_{m,l} q^{m^2+ml+2l^2}$. Use O'Brien, equations (3.12)–(3.13), Theorems 3.10, 4.6 and 6.1:

$$
 F(X)=f(\tau),\qquad \frac{d}{d\tau}\log w=2\pi i f(\tau)^2 .
$$

The first holds initially near $q=0$. For $W\tau=-1/(7\tau)$, the eta transformation gives $w(W\tau)=1/(49w(\tau))$. Also $f(W\tau)=-i\sqrt7\,\tau f(\tau)$ by Poisson summation: the Gram matrix $\left(\begin{smallmatrix}2&1\\1&4\end{smallmatrix}\right)$ has determinant 7 and seven times its inverse is integrally equivalent to it by swapping the coordinates and changing one sign. At $\tau_*=i/\sqrt7$, positivity on the imaginary axis and $W'(\tau_*)=-1$ give

$$
 w_*=\frac17,\quad H_*=\frac{27}{7},\quad f_*=Z,\qquad f'_*=\frac{i\sqrt7}{2}Z.
$$

The recurrence gives, for $\theta=x\,d/dx$,

$$
 (1-26x-27x^2)\theta^2 F-(13x+27x^2)\theta F-(2x+6x^2)F=0.
$$

The germ has positive radius by the recurrence, and only $1/27,-1$ can be nonzero finite singularities. It continues to a disk of radius strictly between those moduli slit outwards from $1/27$. Along the imaginary axis from $i\infty$ to $\tau_*$, $w$ increases from zero to $1/7$ by the logarithmic derivative identity, so $X$ increases to $1/27$ and the identity $F(X)=f$ continues all along this path. Now

$$
 u=\sqrt{1-27X}=\frac{1-7w}{\sqrt H},\qquad u'_*=-2\pi i Z^2/\sqrt{H_*}\ne0 .
$$

Thus $F((1-u^2)/27)$ is analytic in $u$ at zero with constant $Z$ and linear coefficient $f'_*/u'_*=-a Z$. In particular $F(1/27)=Z$ by positivity. The constant term of the differential equation in $u$ yields the next coefficient: for $P(1-u^2)=1-au+d u^2+\cdots$ it gives $(14/27)d=2/27+6/729$, hence $d=10/63$. In the variable $s$ near zero, taking the square root positive for $s>0$,

$$
 g(s):=\log P(e^{-s})=-a\sqrt s+B s+O(s^{3/2}).
 \tag{3}
$$

This is a convergent expansion in $\sqrt s$; it may be differentiated term by term.

Transfer of the half-integral powers proves the full inverse-power expansion of $c_n$ since $\Gamma(-1/2)=-2\sqrt{\pi}$. To reproduce its coefficients $A_j$, put $A_0=1$ and

$$
 M_j(t)=27(1+t)^{1/2-j}-(26+13t+2t^2)
 -\frac{27-27t+6t^2}{27}(1-t)^{-3/2-j}.
$$

Substituting the expansion into the recurrence and dividing by $C27^n n^{1/2}$ gives the formal identity $\sum_{j\ge0}A_j t^j M_j(t)=0$ with $t=1/n$. Since $M_j(0)=0$ and $M_j'(0)=-28j$,

$$
 A_m=\frac1{28m}\sum_{j<m}A_j[t^{m+1-j}]M_j(t)\qquad(m\ge1).
$$

This gives the three stated fractions and determines every subsequent one. Transfer, not substitution alone, ensures the expansion exists.

## Small and transition powers

The coefficients of $P$ are positive and sum to one. The tilted distribution with masses $[z^j]P(z)\,r^j/P(r)$ has mean $\mu(r)$ and strictly positive variance $v(r)$. The mean increases from zero to infinity by (3), proving existence and uniqueness of $r$.

First take $1\le k\le M\sqrt n$ for fixed $M$. Deform the Cauchy contour for $[z^n]P(z)^k$ to the two banks of the slit $[1,1+\epsilon]$ and the circle of radius $1+\epsilon$, with $\epsilon$ small and fixed. The latter contributes $O(K^k(1+\epsilon)^{-n})$ for a fixed $K$ by bounded continuation; the vanishing detour at 1 costs nothing. The bank contribution is

$$
 \frac1\pi\int_0^\epsilon (1+t)^{-n-1}
 \Im\{P(1+t+i0)^k\}\,dt.
$$

On the upper bank $\log P(1+t+i0)=i a\sqrt t+O(t)$, so replacing the imaginary part by $\sin(ak\sqrt t)$ incurs integrated error $O(k/n^2)$: the pointwise error is bounded by a constant times $kt e^{O(kt)}$, absorbed by the kernel. Replacing the kernel by $e^{-nt}$ and extending to infinity costs $O(k n^{-5/2})$ plus exponentially small terms, by the bounds $|\sin(ak\sqrt t)|\le ak\sqrt t$ and $|(1+t)^{-n-1}-e^{-nt}|\le C_1(t+nt^2)e^{-nt/2}$ for small $t$. The resulting Gaussian sine integral (substitute $\sqrt t$ and differentiate the Gaussian cosine transform) gives

$$
 [z^n]P(z)^k\sim\frac{ak}{2\sqrt\pi\,n^{3/2}}\exp(-a^2 k^2/(4n)).
 \tag{4}
$$

The errors are relative $o(1)$ uniformly here because the exponential is bounded below for fixed $M$.

For any $k=o(n)$ let $s=-\log r$, so $n/k=-g'(s)$. With $y=\sqrt s$ and $y_0=ak/(2n)$, (3) implies $y=y_0+O(y_0^2)$ and $v(r)=g''(s)\sim a/(4y^3)$. Consequently

$$
 ns+kg(s)=-\frac{a^2k^2}{4n}+B k y_0^2+O(k^4/n^3),\qquad
 \frac1{\sqrt{2\pi k v(r)}}\sim\frac{ak}{2\sqrt\pi\,n^{3/2}}.
$$

The first estimate follows by completing the square in $ny^2-kay$. This identifies (4) with (1) in the bounded $k/\sqrt n$ range, and gives (2) from (1) for all $k=o(n^{3/4})$.

## Large powers, including both ends of the radius range

It remains to show (1) for $k/\sqrt n\to\infty$. The required statement is that

$$
 \frac1{2\pi}\int_{-\pi}^{\pi}
  \left(\frac{P(re^{i\theta})}{P(r)}\right)^k e^{-in\theta}\,d\theta
 \sim (2\pi k v(r))^{-1/2}.
$$

It suffices by subsequences to consider a limit of $r$ in $[0,1]$.

If $r$ stays in a compact subinterval of $(0,1)$, analyticity and positivity give the Gaussian limit after $\theta=w/\sqrt{k v(r)}$: the linear term cancels by the mean equation, the quadratic term is $-w^2/2$, and the remainder is $O(k|\theta|^3)$ locally. The tilted probabilities $p_0,p_1$ of 0 and 1 are bounded below. The squared modulus of the characteristic function is at most $1-2p_0 p_1(1-\cos\theta)$, giving Gaussian domination. If $r\to0$, write $P(z)/P(0)=1+\lambda z+O(z^2)$ with $\lambda>0$. Then $\mu,v,p_0p_1\sim\lambda r$, $kr\to\infty$, and the local Taylor remainder improves to $O(kr|\theta|^3)$ by analyticity of the logarithm at zero. The same domination applies.

If $r\to1$, use (3). Here $k\sqrt s\sim ak^2/(2n)\to\infty$ and $v\sim a/(4s^{3/2})$. For $|\theta|\le s$, Taylor expansion of $g(s-i\theta)$ has third-order remainder $O(|\theta|^3 s^{-5/2})$. At fixed $w$ in the same scaling, multiplying by $k$ gives $O(|w|^3/\sqrt{k\sqrt s})=o(1)$. For domination on this interval,

$$
 \Re\sqrt{s-i\theta}-\sqrt s\ \ge\ c_1 \theta^2/s^{3/2}
$$

for a constant $c_1>0$ by scaling to $|\theta|/s\le1$. The real part of the linear $Bs$ term has zero difference, and the $O(s^{3/2})$ remainder in (3) gives real difference $O(\theta^2 s^{-1/2})$ by two derivatives and reality on the positive axis. Hence there is Gaussian domination on an expanding scaled interval.

For $s\le|\theta|\le\epsilon$, the same square-root difference is at least $c_2\sqrt{|\theta|}$ by scaling and continuity, and the remaining nonlinear terms cost $O(|\theta|^{3/2})$. For small fixed $\epsilon$ the integral on these arcs is bounded by

$$
 2\int_s^\infty e^{-c_3 k\sqrt t}\,dt
 =O\big(k^{-2}(1+k\sqrt s)e^{-c_3 k\sqrt s}\big)
 =o((kv)^{-1/2}).
$$

For $|\theta|\ge\epsilon$ the two masses at zero and one stay bounded below and give exponential decay in $k$, sufficient since $(kv)^{-1/2}$ is of order $(k\sqrt s)^{3/2}/k^2$. This proves the Gaussian integral estimate. Combining subsequences of bounded or divergent $k/\sqrt n$ proves (1) uniformly.

## Exact checks

Run **python3 verify.py**, using only the standard library. It bounds $\pi$ by Machin's formula and alternating series; bounds the exponential via positive Taylor terms and a geometric tail; and sums the theta series on $[-15,15]^2$ by outward integer rounding. On the shell $\max(|m|,|l|)=j$ the exponent is at least $j^2/2$, so for $j\ge16$ the omitted shell is at most $8j\,10^{-8j}$ since $q_*<1/10$. Summing that bound costs less than $10^{-100}$. Comparing squared constants certifies the printed 70 digits. The script also checks the corrections and initial recurrence; these finite checks are not the asymptotic proof.
