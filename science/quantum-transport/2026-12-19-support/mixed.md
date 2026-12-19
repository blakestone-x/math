# How much can switching operating points gain?

Use the [reciprocal model](../2026-12-19-jeffreys/frontier.md) with temperatures 2 and 1, one mode per lead, elastic scattering and unrestricted finite counts of individually balanced Fermi probes. A **time share** averages the heat and power of complete operating points, allowing the bias and the network to vary. We assume no switching losses. The heat cap applies to the average.

At average heat $1.066$, the [corner theorem](../2026-12-19-corner/corner.md) implies a benefit from time sharing. We obtain the following global bracket, valid both at exact average heat and under the cap:
$$
 \boxed{0.37300103504<P_{\rm mix}(1.066)\le0.37300104206304.}
$$
The gap is below $7.1\cdot10^{-9}$. This is a bound on the optimum over all operating points, without assuming which two are best. It improves on any single fixed-voltage design at that heat by more than $0.0002635$ in power, by the [fixed-voltage upper bound](../2026-12-19-corner/corner.md).

## 1. A global line and two near contacts

The proposed support inequality is
$$
 p-\lambda q\le I,\qquad
 \lambda=.18078200944,\qquad I=.180287420 .                       \tag{1}
$$
Here $I$ denotes a power intercept. It is valid even for negative heat since $p\le q/2$ by entropy. Every average therefore satisfies the same linear inequality. On the other side the following two points are feasible.

| Heat | Power | Bias |
|---:|---:|---|
| $1.029739673$ | $.36644582025$ | sufficiently large finite |
| $1.109972356$ | $.38095044595$ | $2.989218862$ |

Each point falls short of (1) by less than $7.1\cdot10^{-9}$, hence the same power tolerance holds throughout the entire heat interval between them. At heat $1.066$ use the second point for the fraction $36260327/80232683$ of the time, approximately $45.194\%$. The resulting average power is $.3730010350481\ldots$.

### Verifying the two points

The checker [mix.py](mix.py) uses the [certified contact quadrature](../2026-12-19-jeffreys/transition.md) with $10^{-14}$ tolerance per integral. At the first point take the supporting heat slopes $.189193690677080,-.274189712533277$. Both dimensionless heat errors are below $1.1\cdot10^{-11}$. The zero-charge reserve computed from these dual prices exceeds $3.5\cdot10^{-10}$. As in [the continuation proof](../2026-12-19-corner/continuation.md), if a trial slope $t$ is used instead of the exact maximizing slope $t_*$ for heat $u$, the cost correction is at most $(t_*-t)(u-A_t(t,0))$. All slopes lie in $[-.3,.2]$ by the finite-witness bounds. Hence the exact reserve is strictly positive. The [no-direct construction](../2026-12-19-jeffreys/change.md) then realizes this point at large finite bias.

At the second point use the [finite-witness recipe](../2026-12-19-jeffreys/transition.md) with $v=V$, $y=x_C-x_H$, direct interval
$$
 [.337483498834932,3.80429545474165]
$$
and separate optimizing contact prices $tx_H+d$ and $sx_C+e$ elsewhere, where
$$
 (t,d,s,e)=(.163831293742385,.117537201276556,
            -.267190269847944,-.186958063587205).
$$
The four dimensionless moment errors are each below $2\cdot10^{-13}$ including integration error. The uncorrected reserve exceeds $3.4\cdot10^{-10}$. Correcting on $[-1.5,-.5]$ and $[.5,1.5]$ as in the finite-witness proof costs less than $3\cdot10^{-11}$, retaining strict reserve. Exact finite completion follows there as well.

## 2. Verifying the global support

Use the [continuation notation](../2026-12-19-corner/continuation.md), in particular the single-contact support $H(x,B)$, its integral $A(t,d)$, and the direct excess
$$
 D(v)=2\int_\mathbb R \big[(b-ay)(F(v+y)-F(v+2y))-H_H-H_C\big]_+dy,
$$
where $H_H=H(v+y,t(v+y)+d)$, $H_C=H(v+2y,s(v+2y)+e)$, $b=(t-s)v+d-e$ and $a=1-t+2s$. Set $\beta=1+s+(d-e)/v$. The contact inequality gives
$$
 \beta p\le aq/2+2A(t,d)+A(s,e)+D(v).
$$
For $q\ge0$ it suffices to find prices at every $v>0$ such that
$$
 \beta>0,\qquad 0\le a\le2\lambda\beta,\qquad
 2A(t,d)+A(s,e)+D(v)\le I\beta.                                \tag{2}
$$

At $0<v\le.6$, the two incoming divergences imply $q/2-p\ge3(p/v)^2/4$. Completing the square gives $p-\lambda q\le(1-2\lambda)^2 v^2/(6\lambda)<I$. For clarity the divergence bound follows by summing directed Bernoulli divergences on all reciprocal transmissions, retaining those arriving at the two leads and applying convexity in the incoming occupation. Each integrated divergence is at least the squared particle current divided by twice that lead's temperature. This follows by inserting the Fermi return at the lead temperature shifted in chemical potential to match the incoming particle moment, since the log-odds difference is constant.

At $v\ge11$, take $s=-.27418971239$. Round $t_0=1+2s-2\lambda(1+s)$ upward to the nearest $10^{-13}$. Use $t=t_0-2\lambda(.25)/v^2$, $d=.10/v$ and $e=-.15/v$. Then $0<t<t_0<.2$ and the first two conditions of (2) hold. Convexity gives $A(t,0)\le A(t_0,0)$, and [the susceptibility bound](../2026-12-19-jeffreys/bypass.md) gives $A_{dd}(t,d)\le1/(1+t)$. Thus the two offset costs are at most $(.1^2+.15^2/1.4)/v^2$. The direct excess is at most $(.5v+.25/v)e^{-v}$ by dropping the contacts and bounding the occupation difference by $e^{-v}(e^{-y}-e^{-2y})$ on $y>0$. The checker verifies
$$
 2A(t_0,0)+A(s,0)<I(1+s),\qquad
 .1^2+.15^2/1.4+11^2(5.5+.25/11)e^{-11}<.25 I .
$$
The scaled exponential term decreases on this range, proving (2).

### Compact voltage range

The [price table](support_prices.txt) gives rational intervals $[L_0,U_0]$ covering $[.6,11]$ with corresponding $h,k,s$. Keep
$$
 d=hv,\qquad e=-kv,\qquad \beta=1+s+h+k
$$
throughout each interval and round $t=1+2s-2\lambda\beta$ upward to a multiple of $10^{-13}$. The checker verifies the algebraic conditions in (2), $0<t\le.2$, $-.3\le s<0$, $0<d,-e\le.2$, $d-e\ge.1$ and $s-k\ge-1/2$. The sum of the two separate contact supports is **convex in voltage**, hence bounded by the chord of its two endpoint evaluations.

To bound the remaining integral $D(v)$, evaluate it on a finer voltage grid within this interval. At any sample $w$ round $d,e$ upward to multiples of $10^{-13}$ for this integral only. The positive part before and after rounding is supported in $0\le y\le40$ by $a\ge.2$ and the checked upper limit $b/a<40$ before rounding (in fact the price bounds give $b/a\le29.5$ for both). Each contact is 1-Lipschitz in its price. Including the direct term and the factor two, the rounding costs at most $2\cdot40\cdot4\cdot10^{-13}$. The script adds $10^{-10}$. The remaining endpoint computation reuses the rational positive-part integration in [the continuation proof](../2026-12-19-corner/continuation.md). Its price assertions are repeated at the rounded endpoints.

Here is the interpolation bound for moving prices. On $[L,U]\subseteq[L_0,U_0]$ put
$$
 \alpha=t+h,\quad \sigma=s-k,\quad J=\alpha-\sigma,\quad W=J U .
$$
Differentiating in voltage with $y$ fixed makes the two prices affine in their respective lead logits with **effective slopes** $\alpha,\sigma$. Thus the same contact curvature formula as in Section 3 of [the continuation proof](../2026-12-19-corner/continuation.md) applies with those slopes for differentiation, retaining the actual price values. At $x_H=v+y$, $x_C=v+2y$ it gives
$$
 \partial_v^2 H_H\le[\alpha(1+\alpha)+t(U+y)+hU]e^{-L-y},
 \qquad \partial_v^2 H_C\le(1+\sigma)e^{kU-(1+s)(L+2y)}.
$$
Indeed $1+\sigma\ge1/2$, the hot displacement is positive and the cold displacement negative. More generally for $-1\le\sigma<0$ add $[-1-2\sigma]_+e^{-L-2y}$ to the cold bound, retaining the coefficient of $g(x_C)$ in that curvature formula.

The factor $b-ay$ in the direct term has voltage derivative $J$ and lies between 0 and $W$ wherever the unclipped excess is positive. The negative second derivative of the direct term there is at most $(2J+W)(e^{-L-y}+e^{-L-2y})$. Add both contact bounds and integrate in $y\ge0$ to get the majorant integral
$$
 \mathcal M=\left[3J+3W/2+\alpha(1+\alpha)+t(U+1)+hU+[-1-2\sigma]_+/2\right]e^{-L}
 +\frac{1+\sigma}{2(1+s)}e^{kU-(1+s)L}.
$$
The positive-part interpolant error is therefore bounded above by $(U-L)^2\mathcal M/4$, including the factor two in $D$. Indeed at each $y$ compare the unclipped excess on each positive component to the chord between the two full interval endpoints after clipping. At a component endpoint the latter chord dominates the excess. Subtract the standard quadratic curvature allowance on that component to obtain a convex function bounded above by the chord. This version only needs the curvature bound where the excess is positive.

The [checker](support.py) combines the two linear interpolants with this allowance and subdivides until it verifies (2) on the entire compact voltage range. It used 138 certified voltage cells. No assumption on uniqueness or location of a maximizing voltage enters the proof.

## 3. Replay

Keep the sibling directories containing [continuation.py](../2026-12-19-corner/continuation.py) and [transition.py](../2026-12-19-jeffreys/transition.py), with [the price table](support_prices.txt) beside these scripts. Use Python with assertions enabled. The standard library suffices.

~~~sh
export PYTHONPATH=../2026-12-19-corner:../2026-12-19-jeffreys
python3 -B support.py
python3 -B mix.py
~~~

The transcripts are [support.txt](support.txt) and [mix.txt](mix.txt). The [additional support lines](high.md) use the same interpolation argument with a larger price range.
