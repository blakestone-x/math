# Effective negative-coordinate nearest-pole window from row 1121

For the ordinary Eulerian square, write $u=-\log(-x)$ and $u=-v$. For every integer $n\ge1121$ and **every real** $12\le v\le2\sqrt n$, the sum of the positive remote pole magnitudes divided by the nearest positive pole magnitude is less than $101/200$. In particular the nearest-pair sign at each integer phase holds on this continuous interval. It includes the [selected lower cut](effective-lower-cut.md). This does not assert dominance for $0\le v<12$, an effective positive-side sign ladder, or an effective annular root count.

Put $\omega=\sqrt n$, $T=v/(1+e^v)$, $L=\log(n/T)$ and $b_j=(n-j)!A(n,j+1)$ as in the [factorial Eulerian pole setup](https://github.com/blakestone-x/math/blob/67666328eed1961f72931e4b22afc6e710ab423d/Eulerian-matrix-powers/negative-log-window.md). The exact rational replay verifies all constants and the compact fractional-lattice ranges; it does not sample $n$ or $v$.

## An effective tilt variance of $3\sigma^2$

Consider the comparison weights $w_j=(n-j)!(j+1)^n T^j$ and their continued log-ratio
$$
\ell(x)=n\log(1+1/(x+1))-L+\log(n/(n-x)).
$$
The actual tilted weights $b_jT^j$ are at most $w_j$ by the injection into labeled increasing runs. The exact range bounds are
$$
L>16.5,\qquad L/\omega<2.1,\qquad (L-v)/\omega<.22.
$$
For the first, $L\ge v+\log(1121/v)$, increasing for $v\ge12$, and $\log(1121/12)>4.5$. For the second, $L=v+\log(n/v)+\log(1+e^{-v})$ is increasing for $v\ge12$, so bound at $v=2\omega$ and use that $\log(\omega/2)/\omega$ decreases for $\omega\ge33$ and $\log(33/2)<3$. The third follows from $\log n/\sqrt n<7/33$ for $\sqrt n\ge33$.

The function $\ell$ is strictly decreasing on $[0,n/2]$ since $n(n-x)>(x+1)(x+2)$ there. It is positive at zero and negative at $n/15$ (use $\log(n/(n-n/15))<.2$ and $L>16.5$). Write $r\in(0,n/15)$ for its unique zero, $R=r+1$, $\sigma=R/\omega$, $m=r+1/2$, and $j_0$ for a nearest integer to $m$. The elementary reciprocal log bounds give
$$
n/L-1\le R\le n/(L-.2),\qquad \sigma>11/25,\qquad
j_0+1\ge R,\qquad j_0\le R.
$$
Indeed $n/(R+1)\le n\log(1+1/R)=L-\log(n/(n-r))\le n/R$, and the log correction lies in $[0,.2)$. The lower bound on $\sigma$ follows from $1/2.1-1/33>11/25$.

Write $A=\sigma^{-2}$ (not an Eulerian array entry). On $|x-r|\le 5\sigma+.5$ one has $-\ell'(x)\ge .6 A$, and on $|x-r|\le3\sigma+.5$ one has $-\ell'(x)\le1.35 A$. For the former, $x+1<1.19R$, $x+2<1.26R$, and $1/(n-x)\le2/n\le.008 A$ because $R/n\le1/16.3$. For the latter both $x+1,x+2>.874R$ by $\omega\ge33$, $\sigma>.44$. Both intervals lie inside $[0,n/2]$ by the above bounds.

Set $z=(j-m)/\sigma$ and $d=(j_0-m)/\sigma$. Summing $\ell$ from $j_0$ to $j$ gives
$$
w_j/w_{j_0}\le e^{-.3(z^2-d^2)} \quad(|z|\le5),\qquad
w_j/w_{j_0}\ge e^{-.675(z^2-d^2)} \quad(|z|\le3).
$$
For each such sum the integrated linear slopes use $\sum_{k=j_0}^{j-1}(k-r)=((j-m)^2-(j_0-m)^2)/2$, or its reversed version for $j<j_0$. Each intermediate $k-r$ has the appropriate single sign since $r\le j_0\le r+1$. The upper inequality also holds for the first lattice point $|z|>5$ on either side, since the farthest log-ratio input is still within $5\sigma+.5$ of $r$.

For $|z|\le3$ the lower estimate carries over to actual coefficients with an extra factor $499/500$. Indeed $j+1\le R+3\sigma+.5$, so with $\rho=(3\sigma+.5)/R<4.14/\omega$,
$$
n/(j+1)\ge (L-.2)(1-\rho)\ge L-1.12-.126v.
$$
Here $\rho L\le4.14(v/\omega+.22)<.126v+.92$. The first omitted Eulerian alternating term divided by $(j+1)^n$ is at most $(n+1)e^{-n/(j+1)}\le1.001v e^{1.12-.874v}<1/500$: its maximum for $v\ge12$ occurs at 12. Successive absolute term ratios in the Eulerian alternating formula are bounded by this same quantity, since binomial coefficient ratios are at most $n+1$ and each power ratio at most $e^{-n/(j+1)}$. Thus retaining only the first two terms is a valid lower bound.

The upper second-moment cost for $|z|>5$ is less than $.12\sigma$ in units of $w_{j_0}$, when measuring the moment in $z^2$. For each first point $z_1\ge5$ in absolute value, monotonicity of $\ell$ beyond it gives a ratio at most $e^{-3/\sigma}$ per step up to $n/2$ on the right and down to zero on the left. For example, the first subsequent right increment is at an input at least $5\sigma$ above $r$ and hence has log-ratio at most $-3/\sigma$. Each tail is then bounded by
$$
e^{-.3(z_1^2-d^2)}
\left(z_1^2+\sigma(z_1^2/3+2z_1/9+2/27)\right).
$$
This is a sum-versus-integral bound for the decreasing $(z_1+x)^2e^{-3x}$ on $x\ge0$. The displayed expression decreases beyond $z_1=5$ (differentiate its polynomial pieces multiplied by $e^{-.3z_1^2}$). Evaluating at 5 and using $\sigma\ge.44$ and $|d|\le1/(2\sigma)$ bounds the combined tails by $.119\sigma$. For $j>n/2$, the factorial-ratio estimate in the [winding proof](effective-lower-cut.md) gives
$$
w_j/w_{j_0}\le
\exp[n+n\log((j+1)/(j_0+1))-(j-j_0)L]\le e^{-2n}.
$$
Here $(j+1)/(j_0+1)\le2L$ by $R\ge n/L-1$ and $L/n\le2.1/33$, and $j-j_0>.43n$. The exponent upper bound $n(1+\log(2L)-.43L)$ decreases for $L\ge16.5$ and is less than $-2n$ at 16.5. Even the weighted far tail thus costs less than $.001\sigma$.

To combine these bounds, if $.44\le\sigma\le1$, use the rational rectangle replay. It covers $\sigma\in[22/50,50/50]$ and the offset $m-j_0\in[0,1/2]$ by closed rectangles of side $1/50$ (the envelopes are symmetric under reversal of the sign of the offset). The numerator sums an upper limit on all $|j-j_0|\le5$ terms plus $.12\sigma$; all $|z|\le5$ points lie within these indices. The denominator sums only those terms guaranteed to have $|z|\le3$ throughout the rectangle, using their lower estimate with factor $499/500$. The ratio is uniformly below $3$. The interval proof works because $(j-j_0-(m-j_0))^2-(m-j_0)^2$ is affine in the offset and nonnegative over the whole range. It encloses every exponential by rational Taylor bounds, not floating point.

For $\sigma\ge1$, Poisson summation bounds $\sigma^{-1}\sum z^2e^{-.3z^2}<5.41$ and $\sigma^{-1}\sum_{|z|\le3}e^{-.675z^2}>2.15$ on any shifted lattice $z\in(\mathbb Z-\delta)/\sigma$. In the upper sum the Fourier term ratio to the integral is $(1-2ak^2)e^{-ak^2}$ with $a=2\pi^2\sigma^2/.6>30$. Thus its total error in absolute value is at most a relative $2\sum_{k\ge1}(1+60k^2)e^{-30k^2}$. In the lower sum the ratio is $e^{-a'k^2}$ with $a'=2\pi^2\sigma^2/1.35>14$, and the lost $|z|>3$ integral-plus-endpoint bound is at most $2e^{-6.075}(1+1/(1.35\cdot3))$ after normalization. The replay checks these constants. Every $|z|\le3$ point is a legitimate coefficient index, since $m=R-.5$, $\sigma=R/\omega$. After including the upper factor $e^{.3d^2}\le e^{.075}$, the lower factor $499/500$, and the numerator tail $.12\sigma$, the ratio is again below 3.

Thus for the actual positive tilt, $\mathbb E[(J-m)^2]<3\sigma^2$. Consequently the tilt variance $V$ and mean $\eta$ satisfy
$$
V<3 n/(L-.2)^2,\qquad
\eta\le m+\sqrt3\sigma <(53/50)\,n/(L-.2).
$$

## Sum of the relative poles

Use the [relative pole product](effective-cut-pole-overlap.md). For odd $b\ge3$, with $D=(b^2-1)\pi^2$, at least $M=n-1-5\eta$ factors have $\alpha_i/T\ge4$ and contribute a log loss of at least $(11/25)D/(v^2+b^2\pi^2)$ each. The bracket in that proof is at least $22/25$ for $v\ge12$, since $(v^2+\pi^2)/(9v^2+\pi^2)<3/25$. The entire positive log cost is at most
$$
\frac92 V\min\{\log b,\tfrac12\log(1+v^2/\pi^2)\}
\le \frac{27n/2}{(L-.2)^2}\min\{\log b,\tfrac12\log(1+v^2/\pi^2)\}.
$$
In particular $M>(2/3)n$ using $L-.2>16.3$. Also $L-.2\ge v$ since $n/v\ge\sqrt n/2$. For $b\pi\le v/2$, the total log-product is therefore strictly below
$$
-\frac9{20}(b^2-1)n/v^2
$$
using $\pi>3.14$ and $\log b/(b^2-1)\le\log3/8<11/80$. The resulting near-pole sum is less than $1/2$ by the geometric bound starting at $b=3$, with ratio at most $e^{-9/5}$ since $n/v^2\ge1/4$.

For $b\pi>v/2$, first take $v\ge20$. Then $L-.2>v+2.6$ since $n/v\ge\sqrt{1121}/2>e^{2.8}$, and $M>(19/25)n$. The negative loss is at least
$$
(11/25)(19/25)\,\frac{1/4-1/40}{5/4}\,n,
$$
while the positive cost is at most $(27/4)n\log(1+v^2/9)/(v+2.6)^2$. The latter ratio decreases for $v\ge20$ (differentiate), and $\log(1+400/9)<3.82$. Their difference exceeds $.009n$. For $12\le v\le20$ and $b\ge5$ the negative loss is at least $(11/25)(2/3)n\cdot24(3.14)^2/(400+25(3.14)^2)$ and the positive cost is at most $(27/4)n\cdot3.82/(16.3)^2$, with difference over $.01n$. For $b=3$ split $v\in[12,16]$ and $[16,20]$, using upper endpoints for the negative-loss denominator and respective lower bounds $16.3,20$ for $L-.2$ (the latter uses $\log(1121/16)>4.2$). The gain uses $\log3<1.1$. Both differences again exceed $.01n$. These rational comparisons are in the replay.

Including the pole prefactor and the integral bound from the local overlap proof, all far poles sum to at most
$$
e^{-.009n}\sum_b\frac{v^2+\pi^2}{v^2+b^2\pi^2}
\le (2\sqrt n+1)e^{-.009n}<1/200
$$
for $n\ge1121$. This and the near-pole bound prove the strict claimed ratio. Conjugation gives the same relative bound for both members of each pair.
