# A certified voltage excess near equal temperatures

Consider the two-terminal problem of the [temperature threshold](../2026-12-20-optimal-bias/voltage.md) with freely optimized lead potentials, a fixed spectrum and no heat constraint. Denote by $w_0$ the normalized voltage at maximum power of a single line. We give two lower bounds on the excess above $w_0$ achievable at **global** maximum power. They use only two equal lines.

* At $r=T_C/T_H=0.999$, spacing $13.013$ in hot temperature units gives
$$
          3.658545227418\cdot10^{-8}<w-w_0<3.658545227420\cdot10^{-8}.
$$
* With spacing $13.019279$ in the same units, as $r\uparrow1$,
$$
          3.6593409348\cdot10^{-8}
                 <\lim(w-w_0)<3.6593409350\cdot10^{-8}.
$$

In particular the supremum of $W_{\rm global}(r)-w_0(r)$ over temperature ratios is at least $3.6593409348\cdot10^{-8}$, even when using only two disjoint full intervals with a unique maximizing setting. These are absolute changes of normalized voltage. They do not measure an increase in the power of a device of fixed total transmission mass.

## 1. Localization and curvature

Take the left line at hot offset $x$ and the right at $x+D$. Reflection about the midpoint reverses polarity, so optimize with $w>0$ and $V=(1-r)w$. Write $F(x)=1/(1+e^x)$, $g=F(1-F)$ and $t=(1-r)/r$. Divide power by $(1-r)^2$. Per unit mass a line at hot offset $X$ then gives
$$
   p(X,w)=\frac{w(X-w)}r\int_0^1 g\left(X+s t(X-w)\right)\,ds .
$$
This follows by integrating the derivative of $F$. At $r=1$ we always mean the limiting divided power $w(X-w)g(X)$. The normalized voltage and optimum at $r=1$ below concern this limiting problem.

At $X>w$ a line has positive power bounded by
$$
      \frac1r\left[\frac{X^2g(X)}4-(w-X/2)^2g(X)\right].
$$
At $X\le w$ the power is nonpositive. A positive maximum exists by the resulting tail bound since $0<w<X$ on positive contributions. In particular every maximizing pair must have $x>w$. Indeed at the isolated positive optimum of the left line the right contributes strictly positively. If $x\le w$, the pair could earn at most one isolated optimum.

For both the single line and the pair the normalized power exceeds $.10978$ at the computed points below. In the limiting problem it also exceeds this value at $x=2.4,w=1.2$ for the first line alone, so the same holds for $r<1$ sufficiently close to one. In all these cases the maximizing controls must satisfy
$$
                   2<x<3,\qquad |w-x/2|<.1 .                    \tag{1}
$$
Indeed $X^2g(X)/4$ on $X>0$ has a unique maximum where $X\tanh(X/2)=2$, bounded above in value by $.10982$. Its values at $2,3,13$ are less than $.1051,.102,.000096$ respectively. The second line therefore contributes at most $.000096$ in the upper bound before division by $r$. Since $r\ge.999$, the primary cannot lie outside $(2,3)$, and then $g(x)\ge g(3)>.045$ gives the bound on $w$. All numerical comparisons here are checked below.

On the closed strip (1) the Hessian of the divided power in $(x,w)$ is strictly below $-.001$ times the identity for the single line and for the pair, uniformly for $.999\le r\le1$, $13\le D\le13.1$. The [checker](pair.py) proves this by differentiating the integral formula twice. For $a=s t$ put $z=X+a(X-w)$, $G=g(z)/r$, $D_1=g'(z)/r$, $D_2=g''(z)/r$. The second derivatives before integration are
$$
 \begin{aligned}
 xx&=w[2(1+a)D_1+(X-w)(1+a)^2D_2],\\
 xw&=G+[(1+a)(X-2w)-aw]D_1-a(1+a)w(X-w)D_2,\\
 ww&=-2G-2a(X-2w)D_1+a^2w(X-w)D_2 .
 \end{aligned}
$$
We use $g'=-\tanh(z/2)g$ and $g''=(3\tanh^2(z/2)-1)g/2$. Split $x$ and $w-x/2$ into intervals of length $.01$. On each box interval evaluation includes the whole $a$ range, so it also encloses the integrated Hessian. After adding $.001$ to both diagonal entries the checker verifies a negative first diagonal and positive determinant.

Thus each optimum for positive polarity is unique. The limiting optima give the limits as $r\uparrow1$ by compactness and uniform convergence of the divided powers on (1).

## 2. Verification and realization

For each of the four decimal control pairs in the script the gradient has sum of absolute components less than $10^{-37}$. The gradient is computed directly from $w[F(X)-F((X-V)/r)]/(1-r)$ at $.999$ and from the limiting expression at one. By integrating the Hessian along the segment to the unique maximum, the control error is less than $10^{-34}$ in Euclidean norm. The [transcript](pair.txt) reports the resulting voltage enclosures. The decimal controls are merely input data and need no assumed accuracy.

Run with Python 3 and assertions enabled.

~~~sh
python3 -B pair.py
~~~

The arithmetic uses outward integer bounds on the $10^{-54}$ grid. To enclose $\exp(x)$ at each endpoint in $[0,20]$, divide the argument by $32$, take the Taylor polynomial of degree $55$, add the error interval $[0,10^{-54}]$, then square five times. The positive omitted tail is at most $3(20/32)^{56}/56!<10^{-54}$. The bracket for the maximum of $X^2g(X)/4$ follows by opposite derivative signs at $2.39935728,2.39935729$.

For any fixed ratio under consideration below one, the equal pair has two global peaks related by reflection. Increasing just the left mass infinitesimally selects the positive one since at its settings the left contribution strictly exceeds the right by the bounds in Section 1, while reflection exchanges them. Both peaks are nondegenerate and there are no other global competitors. Approximating the adjusted masses by sufficiently narrow full intervals of proportional lengths preserves the strict selection by the compactness and local convergence argument of Section 4 of the threshold proof. Taking the mass perturbation and widths sufficiently small therefore gives the stated lower bounds for suprema in the interval class too.
