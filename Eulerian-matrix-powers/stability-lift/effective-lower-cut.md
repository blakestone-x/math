# Effective lower winding and phase index, from Eulerian row 1121

For the ordinary Eulerian square, the lower annular boundary winding and nearest-pole phase index can be made explicit for **every** integer $n\ge1121$. This eliminates one asymptotic step from the eventual-real-rootedness proof. This note does not prove that the nearest poles dominate all the way to the chosen cut, certify the effective annular root production, or close the all-degree conjecture.

Write $A(n,k)$ for the Eulerian array in descent-plus-one indexing, $b_j=(n-j)!A(n,j+1)$, and $\mathcal H_n(z)=\sum_{j=0}^{n-1}b_jz^j$. The Eulerian square pole formula uses
$$
\Theta(u)=-(n+1)\arg(u+i\pi)+\arg\mathcal H_n\!\left(\frac{u+i\pi}{1+e^{-u}}\right)
$$
as the phase of its nearest upper pole. Use the continuous argument of the second term obtained by turning its input from positive real through the upper half-plane. It agrees with the sum over the negative-root factors of $\mathcal H_n$ used in the [eventual proof](eventual-real-rootedness.md): along the circular arc in this note the factor arguments start at zero, and no factor vanishes.

## Quantified selection and conclusion

Set $s=\sqrt{n/3}$. There exists $H\in[s-2,s]$ such that
$$
\{H\}\in[21/40,7/8],\qquad
v=(n+1-I)/H,\qquad \frac nI=v+\log H,\qquad
|j_0+1-I|\le 7/20
$$
for an integer $j_0$. In particular $v>569/10$, $N_I=\lfloor I-1/2\rfloor=j_0$, and $N_H=\lfloor H-1/2\rfloor=\lfloor H\rfloor$. With $T=v/(1+e^v)$ the conclusions are:

1. $\mathcal H_n$ has exactly $N_I$ roots, with multiplicity, of absolute modulus below $T$. It has none in $Te^{-3/25}\le |z|\le Te^{3/25}$.
2. The real unwrapped phase satisfies
   $$
   \left|-\Theta(-v)/\pi -(n+1-N_I-H)\right|<11/100,
   \qquad
   \left\lfloor-\Theta(-v)/\pi\right\rfloor=n-N_I-N_H.
   $$

For existence, consider the equation
$$
f_H(x)=n/x-(n+1-x)/H-\log H=0
$$
on $[24H/25,H]$. It is strictly decreasing there. The value at $H$ is $1-1/H-\log H<0$. Since $n\ge3H^2$, the value at $24H/25$ is at least $H/8+24/25-1/H-\log H>0$ for $H\ge17$: the latter is positive at 17 (use $\log17<3$) and increasing. The unique root $I$ is therefore in $(24H/25,H)$. Implicit differentiation yields
$$
\frac{dI}{dH}=
 \left(\frac I H\right)^2 \frac{n+1-I-H}{n-I^2/H}
 > (24/25)^2\left(1-\frac{2}{3s}\right)>22/25.
$$
The interval $[s-2,s]$ contains an entire integer interval, thus contains a closed subinterval with fractional parts exactly $[21/40,7/8]$. On that subinterval $I$ increases by more than $(22/25)(7/20)=77/250>3/10$, which is longer than any connected interval where the distance of $I-1$ from the integers exceeds $7/20$. This proves existence without any numerical choice of $H$. Also $v\ge 3s-1>569/10$, and $(n+1)/v^2<2/5$: for the latter use $s\ge19$, $3s^2+1\le(301/100)s^2$ and $3s-1\ge(56/19)s$.

## Absolute coefficient envelopes

Use upper comparison weights $w_j=(n-j)!(j+1)^nT^j$. The injection from permutations with $j+1$ increasing runs to assignments of the $n$ symbols to $j+1$ labeled runs gives $b_j T^j\le w_j$. The explicit Eulerian alternating formula gives
$$
\left|A(n,j_0+1)/(j_0+1)^n-1\right|\le
 (1+e^{-n/(j_0+1)})^{n+1}-1<10^{-4}.
$$
Indeed $j_0+1\le s+7/20$, so $(n+1)e^{-n/(j_0+1)}\le(3s^2+1)e^{-(3s-21/20)}$; the latter decreases for $s\ge19$ and is less than $10^{-5}$ at $19$. The final implication uses $(1+x)^N\le e^{Nx}$. In particular the ratio of the actual coefficient at $j_0+m$ to the central one is at most $w_{j_0+m}/((9999/10000)w_{j_0})$.

For the factorial weights, set $d=j_0+1-I$. For real $x\in[0,n/2]$ the continued log-ratio is
$$
\begin{split}
\ell(x)&=n\log\left(1+\frac1{x+1}\right)-v-\log((n-x)/v)-\log(1+e^{-v})\\
&=n\big(D(x+3/2)-1/I\big)+\log\frac{n+1-I}{n-x}-\log(1+e^{-v}),\\
D(y)&=\log\frac{y+1/2}{y-1/2}.
\end{split}
$$
The inequality $0<D(y)-1/y\le1/(11y^3)$ for $y\ge9$ is immediate by summing the odd geometric-log series: the leading term is $1/(12y^3)$ and the full bound is at most $1/[12y^3(1-1/(4y^2))]$. Also
$$
I>16,\quad 3\le n/I^2<41/10,\quad n-s-4>1090.
$$
The upper bound follows from $I\ge(24/25)(s-2)$ and $s\ge19$. The derivative $\ell'(x)=-n/((x+1)(x+2))+1/(n-x)$ is strictly negative on $[0,n/2]$ for $n\ge1121$.

For $m=1,2,3,4$ the two bounds needed in the replay are
$$
\begin{split}
-\ell(j_0-m)&\le -3(m-1/2-d)+3/500,\\
\ell(j_0+m-1)&\le \frac{-3(m-1/2+d)}{1+(m-1/2+d)/16}+3/100.
\end{split}
$$
To see the first, put $x+3/2=I-a$ with $a=m-1/2-d>0$. The reciprocal part gives at least $3a$ in $\ell$, the $D$ correction is positive, and the two logarithmic corrections to $-\ell$ total at most $(4+7/20)/(n+1-I)+e^{-v}<3/500$. For the second put $x+3/2=I+a$ with $a=m-1/2+d>0$. Then the reciprocal part is at most $-3a/(1+a/16)$, the $D$ correction is at most $(41/10)/(11\cdot16)$, and the positive part of the next logarithm is at most $(3+7/20)/(n-s-4)$. These last two bounds sum to less than $3/100$.

Sum these increments for the coefficient at distance $m$, and allow either multiplication by $r^m$ or by $r^{-m}$ for a complex variable with $e^{-h}\le r\le e^h$. The resulting exponential upper bounds, with the common factor $e^{hm}$, are convex in $d$. The left exponent is affine, and the right exponent is a sum of the convex functions $-3a/(1+a/16)$ of $a$ plus constants. Hence a nonnegative weighted sum of these envelopes is bounded by the larger of its values at $d=\pm7/20$.

For $h\le3/25$, the first four tilted increments are verified in [the replay](effective-lower-cut-verify.py) to sum to at most $-16$ on each side, with fourth increment at most $-7$. Monotonicity of $\ell$ extends the latter bound to all subsequent coefficients up to $j=\lfloor n/2\rfloor$ on the right and down to zero on the left. Thus, for either the ordinary sum or its first absolute moment, the two tails here total at most
$$
2e^{-16}\left(\frac{4e^{-7}}{1-e^{-7}}+\frac{e^{-7}}{(1-e^{-7})^2}\right).
$$
For $j>n/2$ use $L=\log(n/T)\ge v$ and the elementary factorial ratio bound
$$
w_j/w_{j_0}\le
\exp\left(n+n\log\frac{j+1}{j_0+1}-(j-j_0)L\right).
$$
The factorial ratio bound follows from $\log(n!/n^n)\ge-n$ by integration and bounding a contiguous sum of nonpositive terms $\log(1-a/n)$ by the full sum. Here $j-j_0>(12/25)n$, $\log((j+1)/(j_0+1))\le\log n$, and
$(12/25)(3s-1)-1-\log(3s^2)>18+3/25$: this holds at $s=19$ using $\log1083<7$ and the left side increases thereafter. Including the tilt, each of these far coefficients has normalized weight at most $e^{-18n}$ under the upper comparison, and their total first absolute moment is at most $n^2e^{-18n}<10^{-7}$. This function decreases for $n\ge1121$. Both kinds of tails before dividing by $9999/10000$ therefore total less than $10^{-6}$.

## Winding and phase

Define $G(w)=\mathcal H_n(Tw)/(b_{j_0}T^{j_0}w^{j_0})$. The bounds just proved and the exact rational replay give:
$$
\begin{array}{c|c|c}
\lvert\log |w|\rvert\le h & \sum_{m\ne0}|[w^m]G|\,|w|^m
 & \sum_{m\ne0}|m|\,|[w^m]G|\,|w|^m\\ \hline
3/25 & <87/100 & -\\
1/500 & <77/100 & <4/5
\end{array}
$$
The first row allows Rouché against the central monomial on each circle in the stated annulus. Since $\Re G>0$ there, it also fixes the absolute argument branch continuously without estimating the spacing of individual $\mathcal H_n$ roots.

For the pole input set $w=-1+i\pi/v$, whose argument is $\pi-\epsilon$ with $\epsilon=\arctan(\pi/v)>0$. Since $\log|w|\le\pi^2/(2v^2)<1/500$, the second row applies. All Laurent coefficients are real, so
$$
|\Im G(w)|\le \epsilon\sum_{m\ne0}|m|\,|[w^m]G|\,|w|^m < (4/5)\epsilon,
\qquad \Re G(w)>23/100.
$$
Consequently $|\arg G(w)|<(7/2)\epsilon$. Along the circular arc from positive real to this $w$, the same disk bound keeps its argument in $(-\pi/2,\pi/2)$. Hence there is no lost multiple of $2\pi$ in
$$
-\Theta(-v)/\pi=(n+1-j_0)(1-\epsilon/\pi)-\arg G(w)/\pi.
$$
Using $0\le x-\arctan x\le x^3/3$ and $(n+1-I)/v=H$, the difference from $n+1-j_0-H$ in absolute value is bounded by
$$
\frac{7/2+27/20}{v}+\frac{(n+1)\pi^2}{3v^3}
<
\frac{7/2+27/20+(2/5)(22/7)^2/3}{569/10}<11/100.
$$
The fractional part of $n+1-j_0-H$ lies in $[1/8,19/40]$, so no integer can be crossed. This gives the claimed floor.

The quantitative winding and phase index are independent of any finite-row verification. To convert them into a root count below $e^v$ requires an independent effective sign ladder: the nearest-pair error must be controlled up to this cut and on the positive-side overlap with its endpoint sign samples. Annular production also still needs a quantitative separation estimate. Neither assertion is claimed here.
