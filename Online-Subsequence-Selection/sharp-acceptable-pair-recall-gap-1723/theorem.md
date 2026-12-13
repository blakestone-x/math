# The sharp cost of no recall when selecting an acceptable pair

## 1. Result

Let $U_1,U_2,\ldots$ be iid uniform on $(0,1)$. A pair of values is acceptable if it lies in a given measurable symmetric set $\mathcal A\subset(0,1)^2$ of positive area, closed under coordinatewise decreases within the square. Smaller values are better. The goal is to obtain an acceptable pair in the fewest observations in expectation.

* Write $V$ for the optimal online mean time, with two irrevocable choices made at observation. The rule can use the past and independent randomness, not future observations. The pair must be acceptable almost surely; failure to finish costs infinity.
* Write $M$ for the mean first time an acceptable pair exists in the observed prefix. This comparison allows recall.

The assumptions cover two items with iid costs and a fixed budget for their sum. For costs with quantile function $Q$, take $\mathcal A=\{(x,y):Q(x)+Q(y)\le b\}$. This reduction preserves both problems, including at atoms: one can generate independent uniform ranks conditional on observations, using the intervals between the left and right distribution values, with a point mass at the common value if these agree. Conversely an algorithm on costs can simply use $Q(U_i)$. More generally the same reduction applies to any symmetric monotone acceptability condition on iid scalar costs that gives a positive pair probability.

**Theorem.** With $\varphi=(1+\sqrt5)/2$,
$$
 1\le\frac{V}{M}\le \frac{13+5\sqrt5}{22}
                =1.0991063585\ldots .                           \tag{1}
$$
The upper bound is attained. Up to null sets and independent thinning by unusable items, there is only one extremal acceptability rule. Precisely, there must be $v\ge\varphi^3$ such that, on the rescaled ranks $x=vU_i,\ y=vU_j$, the pair is acceptable exactly when
$$
 \max(x,y)\le\varphi
 \quad\text{or}\quad
 \big(\min(x,y)\le1\ \text{and}\ \max(x,y)\le\varphi^3\big).     \tag{2}
$$
There is no restriction on which null boundaries are included. In (2) one has $V=v$. The upper bound is sharp even with a sum constraint and an absolutely continuous cost law. A quadratic stability estimate, sharp in order for the normalized profile metric below, is given in §4.

The model for online pair selection and its optimality equation are not new. In particular [Preater (2006), Theorem 3.1, equation (3.5)](https://doi.org/10.1239/jap/1158784942) analyzes the expected-time objective in the opposite quality convention. His Theorem 4.2 compares a heuristic with the optimal online policy; the comparison in (1) is instead between that optimum and the first feasible prefix with recall.

## 2. Two exact functionals on the same boundary

Let $p(u)$ be the length of the partner section at $u$. The expected future time after taking $u$ is minimized by accepting the first suitable partner, with mean $1/p(u)$, interpreted as infinity if the section is null. The optimal mean before the first acceptance is the unique root of
$$
 \int_0^1 (V-1/p(u))_+\,du=1.                                  \tag{3}
$$
For completeness, the integral is continuous, strictly increasing once positive, and unbounded since a square of positive side is acceptable. The expected positive gain at each trial up to and including the first acceptance is one conditional on the past before that trial. Hence its sum through acceptance has expectation equal to the first waiting time in mean, by nonnegative summation. It dominates the actual drop $V-1/p(u)$ there. This proves the lower bound for arbitrary finite-mean policies. Accepting the first strictly improving offer, then the first suitable partner, attains it.

Use rank coordinates enlarged by $V$. In $(0,V)^2$ let $g(x)=V p(x/V)$ be the section length and $a$ the supremum of sides of acceptable open squares at the origin. By monotonicity and symmetry, $g$ is nonincreasing,
$$
 g(x)\ge a\quad(0<x<a),\qquad g(x)\le a\quad(a<x<V).
$$
Boundaries of sections may be ignored by absolute continuity. From (3),
$$
 \int_0^V (1-1/g(x))_+\,dx=1.                                  \tag{4}
$$
Therefore $a>1$: otherwise the integrand vanishes beyond $a$ and is at most $1-1/V$ before $a$. Also $a\le2$, by taking the first two values below $a$, at cost $2V/a$ in expectation.

For $k\ge1$ the probability of no acceptable pair by $k$ is
$$
 (1-a/V)^k+\frac{k}{V}\int_0^a(1-g(x)/V)^{k-1}\,dx.
$$
Indeed either all ranks are above $a$, or the minimum is $x<a$ and all other ranks exceed $g(x)$. The two smallest values are the only candidates that need testing. Summing the tails, including the initial probability one at $k=0$, gives, with $h=1/g$ on $(0,a)$,
$$
 \frac{M}{V}=\frac1a+\int_0^a h(x)^2\,dx.                      \tag{5}
$$

On the other hand,
$$
 \int_a^V(1-1/g(x))_+dx
 =\int_1^a\frac{g(y)-a}{y^2}\,dy.
$$
To see this write the positive part as an integral of $y^{-2}$ over $1<y<g(x)$ and reverse the integration. By symmetry the available $x>a$ at almost every such $y$ have length $g(y)-a$. Equation (4) is therefore exactly
$$
 \int_0^a h(x)\,dx=\int_1^a\frac{dy}{y^2 h(y)}.                 \tag{6}
$$
Here $1/V\le h\le1/a$ and $h$ is nondecreasing.

## 3. Optimization and equality

Put $d=a-1$ and let $u,w$ be the averages of $h$ over $(0,1)$ and $(1,a)$ respectively. Both $1/y^2$ and $1/h(y)$ are nonincreasing on $(1,a)$. The integral of their product is at least the product of the averages times $d$, by integrating the product of the two same-sign differences over pairs of points. By (6) and Jensen's inequality for the reciprocal,
$$
 u+dw\ge\frac{d}{a w},\qquad
 u\ge b_0:=\frac{d}{a w}-dw>0.                                \tag{7}
$$
The strict inequality uses $w\le1/a$ and $a>1$. Thus (5) gives
$$
 \begin{aligned}
 \frac{M}{V}
 &\ge\frac1a+u^2+d w^2\ge\frac1a+b_0^2+d w^2\\
 &=\frac1a-\frac{2d^2}{a}+\frac{2d^{3/2}}{\sqrt a}
      +\left(\sqrt{da}\,w-\frac{d}{aw}\right)^2.
 \end{aligned}                                                   \tag{8}
$$
Set $t=\sqrt{d/a}$ and $r=1/\varphi$. The first three terms on the last line of (8) sum to
$$
 F(t)=\frac{t^3-t^2+t+1}{1+t},\qquad
 F(t)-F(r)=(t-r)^2\frac{t+2r-1}{t+1}\ge(2r-1)(t-r)^2.           \tag{9}
$$
Here $r^2+r=1$ and $F(r)=(13-5\sqrt5)/2$. This proves the upper bound in (1); the lower bound follows from the pathwise advantage of recall.

Equality in (9) forces $t=r$, hence $a=\varphi$ and $d=r$. For the last square in (8) to vanish we must have $w^2=t/a$, so $w=r$. Then equality in (7) gives $u=b_0=r^3$, and equality in the mean-square inequalities forces $h$ to equal its two averages almost everywhere on the respective intervals. Thus $g=\varphi^3$ on $(0,1)$ and $g=\varphi$ on $(1,\varphi)$ almost everywhere. Necessarily $V\ge\varphi^3$. Symmetry gives the rest of (2), since the square above $\varphi$ in both coordinates is excluded. Conversely (2), with scaling parameter $v$, has precisely these sections on $(0,\varphi)$; they satisfy (6) and therefore (4) with $v$ in place of $V$. Uniqueness in (3) gives $V=v$, and all the comparison inequalities are equalities.

For example set $v=\varphi^3$ and take a mixture of uniforms on $(0.05,0.10)$, $(0.40,0.45)$, $(0.70,0.75)$ with probabilities $1/v,(\varphi-1)/v,(v-\varphi)/v$. With budget one, any pair containing the first type fits, as does any pair of the second type, and no other pair fits. This realizes (2). The uniforms can also be replaced by smooth bump densities on the same intervals.

## 4. A quantitative certificate

Define the gap $\Delta=M/V-F(r)\ge0$. Equations (5), (7)–(9) give
$$
 \begin{aligned}
 \Delta\ \ge{}&
 (2r-1)(t-r)^2+\left(\sqrt{da}\,w-\frac{d}{aw}\right)^2
 +(u-b_0)^2\\
 &+\int_0^1(h-u)^2\,dx+\int_1^a(h-w)^2\,dx .                  \tag{10}
 \end{aligned}
$$
We used $u^2-b_0^2\ge(u-b_0)^2$. In particular, for an absolute constant $C$,
$$
 (a-\varphi)^2+\int_0^1 |h(y)-r^3|^2\,dy+
 \int_0^1 |h(1+d\,y)-r|^2\,dy \le C\Delta.                       \tag{11}
$$
For details, $a=1/(1-t^2)$ has bounded derivative on $0\le t\le1/\sqrt2$. It suffices to consider $\Delta$ small since the left side is bounded. Then $a$ is near $\varphi$ and $d$ bounded away from zero. The function $w\mapsto\sqrt{da}\,w-d/(aw)$ has derivative at least $\sqrt{da}$ and vanishes at $w=\sqrt{t/a}$. So $w=r+O(\sqrt\Delta)$ by (10), and $b_0=r^3+O(\sqrt\Delta)$ by smoothness near the equality values. The third term in (10) gives the same estimate for $u$. The last two terms now prove (11) after the indicated rescaling. This controls the reciprocal section lengths on their natural scale; it is not a claim about unweighted area on arbitrarily enlarged squares.

The square-root rate for the distance given by the square root of the left side of (11) cannot be improved in order. For $a$ near $\varphi$ let $d=a-1$ and $v=a/d^2$. On the square $(0,v)^2$ accept a pair if its minimum is at most 1 or its maximum is at most $a$. Then $h$ takes values $d^2/a,1/a$ on the two intervals, satisfying (6), so the online mean is $v$. Equation (5) gives
$$
 M/V=\frac{1+2d+d^4}{(1+d)^2}.
$$
This smooth expression takes its minimum at $d=r$, so $\Delta=O((a-\varphi)^2)$ while the distance is at least $|a-\varphi|$.

## 5. Scope and checks

The bound compares the unrestricted optimal online mean with the ability to recall past observations. Neither a fixed observation horizon nor an asymmetric ordered pair condition is covered. For the distinction between observation count and selection count under sum constraints see also [Coffman, Flatto and Weber (1987), §6](https://doi.org/10.2307/1427427). A 13 December 2026 search of acceptable-pair, multiple stopping, prophet, and quickest-selection work did not locate this sharp ratio and stability result. That search is not proof of priority.

The argument is analytic, including the equality classification. The companion exact computations check finite symmetric monotone rules by independent dynamic programs and verify the algebra and example. They are diagnostics, not an exhaustion of continuous laws.
