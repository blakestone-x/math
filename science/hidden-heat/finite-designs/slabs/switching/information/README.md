# How many measurements determine a peak-temperature curve?

**27 December 2026 · Proposed theorem.** A lower bound against every continuous finite-dimensional measurement scheme meets an upper bound using only stepped heaters and a single end meter. For a specified family of binary layers, the optimal worst error scales as the inverse square of the number of readings. This holds both for maximum error and for error integrated across the resistance sweep.

**[Noise extension](noise.md)** — For bounded end-current errors of size $\epsilon$ and exact controls, the best rate becomes $D^{-2}+\epsilon$. [Illustrated report](Hidden-hot-spots.pdf) · [All layer results](../README.md).

## 1. The recovery problem

Use a unit bar of conductivity 1 or 2, alternating at its $n\ge1$ internal joins. Normalize the common per-join resistance to $r=\rho/n$, where $0\le\rho\le1$ is the total. Under uniform unit generation and zero end temperatures, let $M(\rho)$ be the largest temperature, taking both traces at joins. In the notation of the [steady integration formulas](../matched.md), put

$$
 \psi=dx/k,\quad \lambda=n^{-1}\sum_q\delta_q,\quad
 \nu_\rho=\psi+\rho\lambda,\quad
 C_\rho=\frac{\int x\,d\nu_\rho}{\int d\nu_\rho},\qquad
 M(\rho)=\int(C_\rho-x)_+d\nu_\rho .
$$

A measurement scheme returns $D$ real numbers depending **continuously** on the ordered widths at fixed $n$ and fixed starting material. Reconstruction from those numbers need not be continuous. The join count may be known for free. Errors are absolute errors in the dimensionless peak rise. There is no noise or rounding. We take the worst error over all admissible bars of all finite sizes, then the infimum over schemes. With fixed known $n$ and sufficiently many readings the error can instead be zero.

**Theorem.** Suppose every layer width is at least $1/(500n)$. For every $D\ge1$, in both $L^1[0,1]$ and $L^\infty[0,1]$ the optimal worst error is

$$
 \boxed{\displaystyle \asymp D^{-2}} .
$$

* The upper bound uses $D$ or fewer predetermined scalar steady current measurements, with nonnegative heaters. The probes use just two total resistance settings, 0 and 1.
* The lower bound applies even to nonlinear continuous summaries of the entire geometry. The two conflicting bars have the very same pieces, identical terminal pieces and identical separate end currents and means under uniform heating for every $\rho$. Thus even giving that information to the decoder for free does not help. The encoder itself must remain continuous in the widths.
* If arbitrarily thin layers are allowed, the same order holds for general continuous summaries by §6. There the upper bound uses geometric information. We do not assert the same fixed-probe upper bound without a spacing condition.

Sections 2–4 give a quantitative impossibility result. Section 5 supplies a measurement protocol. Section 7 extends the obstruction to **any preassigned finite list of integrable spatial heater and averaging profiles**, tested over the full common-resistance range, together with fixed point sensors. Time-dependent tests, discontinuous encodings of infinite precision and an unbounded number of profiles are outside the conclusion.

## 2. A family with many independent peak differences

Fix $B\ge1$ and write

$$
 d=1/(4096B),\quad x_j=1/2+10jd\quad(0\le j\le B),\quad
 \sigma=(1,-1,-1,1,-1,1,1,-1).
$$

For each vector $z\in[-1,1]^B$ start with material 1. Place material 2 on the following intervals.

1. At every $x_j$ put a guard interval of radius $d/8$.
2. In each block $0\le j<B$ and at each $c_{ji}=x_j+(i+3/2)d$ for $0\le i<8$, put a centered interval of radius $(3+z_j\sigma_i)d/16$.
3. Divide $[3/4,1]$ into $16B$ equal parts and use material 2 on the first, third and subsequent odd parts, leaving material 1 on the even parts.

All intervals are disjoint. There are $n=34B+2$ joins, including the join at $3/4$. All piece widths are at least $d/4\ge1/(500n)$. At fixed $B$, the ordered widths vary continuously with $z$.

Compare $z$ with $-z$. In every block the two radii have equal multiplicities and exchange roles. A gap between opposite signs is unchanged. The one $++$ gap and the one $--$ gap exchange, as do the two gaps to the guards. Thus all pieces agree as a multiset, with the ends unchanged.

The moments of $\psi$ and $\lambda$ through degree two agree for each opposite pair. Indeed $\sum_{i=0}^7\sigma_i i^a=0$ for $a=0,1,2$. The local change for a monomial of degree $a$ is $\sigma_i$ times a polynomial of degree at most $a$ in $c_{ji}$ by translation of the centered intervals or their endpoints. This is the eight-term instance of [Prouhet cancellation](../matched.md). Furthermore, the masses and first moments are independent of $z$, by the same identities and the linear dependence of bulk mass and first moment on radius. Consequently all bars have the very same $C_\rho$ and the same mapping between peak coordinate and total resistance.

## 3. Peak separation on intervals of positive length

Write $m=\int d\psi$, $\beta=\int x\,d\lambda$ and $H(y)=\int(y-x)d\psi$. For $x_0\le y\le x_B$,

$$
 1/64\le H(y)<0.034,\qquad 0.10<\beta-y\le1/2.
$$

Indeed at $1/2$ the tail contributes between $1/64$ and $1/32$ relative to a homogeneous unit bar. The cluster contribution is nonnegative by symmetry of the leftmost guard and the position of the remaining intervals. It is bounded by $(10Bd+d)^2/2$. Moving to $y$ adds at most $10Bd$. For the second estimate, a fraction at least $16/36$ of the joins lie at or beyond $3/4$ and the others are no farther left than $1/2-d/8$.

It follows that
$$
 \rho(y)=\frac{H(y)}{\beta-y}\in[1/32,0.34],\qquad
 \rho'(y)=\frac{m+\rho(y)}{\beta-y}\ge1 .
$$
At this setting $C_\rho=y$. Use the eight disjoint intervals $|y-c_{ji}|\le d/8$ per block. They each map to a resistance interval of length at least $d/4$.

Call a block active if $|z_j|=1$. On each of its eight intervals we claim

$$
 z_j\sigma_i\big(M_z(\rho(y))-M_{-z}(\rho(y))\big)>2d^2/5. \tag{1}
$$

All other blocks cancel by equality of mass and first moment, since the hinge is affine there. Among contacts only the local pair matters. Its signed contribution is $rd/8\ge4d^2/9$ by $n\le36B$. At the center $y=c_{ji}$, the earlier bulk intervals of this block contribute
$$
 -\frac{z_jd^2}{8}\sum_{\ell<i}(i-\ell)\sigma_\ell .
$$
The eight sums in order are $0,1,1,0,0,-1,-1,0$. After multiplication by $z_j\sigma_i$ the contribution is nonnegative. The local bulk change after the same multiplication is $-3d^2/256$, by integrating the left halves of the two differing shells with density change $1/2$. Moving by at most $d/8$ leaves the contact difference unchanged at a given $r$ and changes the bulk difference by at most $(d/8)(d/8+d/16)$. Here every sign prefix has absolute sum at most one and only the left shell of the current interval enters. The resulting lower bound is $(4/9-3/256-3/128)d^2>2d^2/5$. This proves (1).

## 4. The lower bound against arbitrary continuous summaries

Let $B>D$. There is a continuous odd map from $S^D$ into $[-1,1]^B$ with at least $B-D$ active coordinates everywhere. To see this, view a point on the sphere as the coefficients of a polynomial of degree at most $D$. Evaluate it at $B$ distinct real nodes. At most $D$ results can vanish. By compactness, the $(D+1)$-st smallest absolute value has a positive minimum. Divide all values by this minimum and clip to $[-1,1]$.

Compose with the $D$ measurements. The [Borsuk–Ulam theorem](https://mtaylor.web.unc.edu/wp-content/uploads/sites/16915/2021/11/borsuk.pdf) gives two antipodal points with identical readings. Thus we obtain $z,-z$ with at least $B-D$ active blocks. The signs in (1) alternate five times within each active block. At least $5(B-D)$ changes of ranking are witnessed at increasing resistance settings. This argument counts strict signs, without requiring simple roots.

Take $B=2D$. The two curves differ by more than $2d^2/5$ on resistance intervals of combined length at least $8D(d/4)=1/4096$. The decoder returns the same curve for both. The triangle inequality forces worst error at least $d^2/5$ in maximum norm and $d^2/(5\cdot4096)$ in integrated absolute error. Since $d=1/(8192D)$, this proves both lower rates. The constants are conservative.

## 5. Matching upper bound from fixed heater tests

Choose an integer $L\ge1$ and use mesh width $h=1/L$. At **each** of $\rho=0,1$ do the following.

* With no source and a unit difference between the end temperatures, recover the mass $P_\rho=\int d\nu_\rho$ as the reciprocal of the signed left gradient flux.
* With end temperatures zero, heat $[0,y]$ uniformly at unit intensity for each grid point $y=h,2h,\ldots,1$. Multiply the signed left flux by $P_\rho$ to obtain $\int\min(x,y)d\nu_\rho$. Subtract this from $yP_\rho$ to obtain $J_\rho(y)=\int(y-x)_+d\nu_\rho$. Set $J_\rho(0)=0$.

These $2L+2$ scalar readings are continuous in the ordered layer widths. The mass, first moment $P_\rho-J_\rho(1)$ and all grid values interpolate **exactly** in $\rho$ by affinity, so $C_\rho$ is known.

If $n\ge L/2000$, interpolate $J_\rho$ linearly in $y$ and evaluate at $C_\rho$. Outside the relevant grid cell the hinge as a function of $y$ is affine or zero. The error from each mass inside is at most $h$ times that mass. A cell has bulk mass at most $h$ and at most $1+500nh$ joins by the spacing assumption. Its total mass is at most $501h+1/n\le2501h$. The resulting peak error is at most $2501h^2$.

If $n<L/2000$, consecutive joins and both endpoints are separated by more than $4h$. Set $W=J_1-J_0$ on the grid. At each interior grid index $a$ compute
$$
 \frac{W((a+1)h)-2W(ah)+W((a-1)h)}{h}
 =\frac1n\sum_q(1-|q-ah|/h)_+.
$$
Each join produces one or two consecutive positive entries separated from the next group by zeros. The weighted average of the grid coordinates within a group is exactly the join position, by linear interpolation. The starting conductivity is $h^2/(2J_0(h))$, since there is no join in the first cell. Alternation now determines the entire bar and hence the curve exactly. This uses exact arithmetic and makes no noise-stability assertion.

Choose $L=\lfloor(D-2)/2\rfloor$ for $D\ge4$. For smaller $D$ even the zero curve gives bounded error since the total mass is at most two. This proves the upper rate with a nonadaptive physical protocol. It uses dimensionless ideal heaters and controllable joint resistance.

## 6. Removing the spacing hypothesis for geometric summaries

For completeness the unrestricted class also admits a continuous $O(L)$-number description reaching error $O(L^{-2})$. Describe bulk mass and first moment on each of the $L$ uniform grid cells. This controls the bulk hinge to error $h^2$ by the same cell argument. To describe the contact measure $\lambda$, let $Q(u)$ be its increasing quantile function, equal to the $i$th ordered join on $((i-1)/n,i/n]$. Use the strictly increasing function $u+Q(u)$ with range in $[0,2]$.

Group the quantile axis by the $L$ consecutive bins of width $2/L$ in **that range**. Store each group's length in $u$ and integral of $Q$ there. Both are continuous in join positions, since on each quantile step the preimage is an interval cut by translating the bin edges. Within each group both the length in $u$ and the spread of join positions are at most $2/L$. Replace each nonempty group by its mass at its mean position. The hinge integral is exact unless the group straddles its corner, and at most one group straddles it strictly by monotonicity. The error is at most $4/L^2$. The stored moments give $C_\rho$ exactly. These $4L$ summaries therefore give uniform error at most $5/L^2$ with no minimum width. The geometric summaries presume access to the layer positions.

## 7. Finite heater and sensor families across every resistance

Fix $s$ integrable spatial heaters $f_i$ and $t$ integrable spatial weights $v_a$ in advance. Include the uniform heater and the unweighted mean if desired. All linear combinations in the respective spans are allowed. Also fix $P$ point thermometers, any end temperatures and a requested number $J$ of peak ranking reversals.

There are two bars satisfying the spacing assumption, with identical pieces and ends, on which **every** such steady test agrees at both end meters, all weighted means and all prescribed points, for **every** common resistance $r\ge0$. Yet at least $J$ reversals occur under unit generation and zero ends within $1/32\le nr\le0.34$.

To prove this, put $F_i(x)=\int_0^x f_i$ and $V_a(x)=\int_x^1v_a$. All are continuous. Against both $\psi$ and $\lambda$, record the integrals of
$$
 1,\qquad F_i,\qquad V_a,\qquad F_i V_a .
$$
This requires at most $D_0=2(s+1)(t+1)$ continuous scalars. Equality suffices by the [integration formulas](../matched.md) for all the stated current and weighted readings, including at arbitrary end temperatures. For each thermometer $p$ also record against both measures the integrals of $1,F_i$ restricted to $[0,p)$ and $[0,p]$. These additional $4P(s+1)$ numbers determine both traces. To ensure continuity, freeze $z_j=0$ on any block whose open interval $(x_j,x_{j+1})$ contains a thermometer. This loses at most $P$ coordinates. A thermometer on a block boundary is inside a fixed guard. All moving joins now avoid the thermometers.

Apply §4 to the unfrozen coordinates with $D=D_0+4P(s+1)$ and $B\ge D+P+\lceil J/5\rceil+1$. At least $\lceil J/5\rceil$ blocks are active. This proves the claim. The dependence on the number of heater-weight pairs is an upper estimate on the construction size, with no claim of minimality. The placement of probes is fixed before the pair is selected. It is possible to resolve particular pairs with probes chosen after seeing their differences.

## 8. Verification and scope

Run **python3 -B verify.py** here and compare [the log](checks.txt). The [rational checks](verify.py) integrate the layers, test full and partial block amplitudes, recover well-separated joins from grid currents and compare peak predictions at selected resistances. They illustrate the inequalities. The existence argument for arbitrary continuous measurements is topological and does not rely on sampling.

The antipodal principle is classical, as is piecewise linear approximation of convex functions. The substantive claims for review are the realization by binary rearrangements, the quantitative separation and the matching rates in this measurement model. The [noise extension](noise.md) addresses bounded end-current errors with exact controls. No priority, formal verification or experimental validation is claimed.

For context see DeVore, Howard and Micchelli, [Optimal nonlinear approximation](https://doi.org/10.1007/BF01171759) (1989), on nonlinear widths and free knots. Our lower bound requires continuity only of measurement as a function of the widths. It allows an arbitrary decoder returning an integrable curve and uses a physical family that depends on the number of measurements.

With Python 3.10 or later and assertions enabled, reproduce both test logs with

~~~sh
python3 -B verify.py | diff - checks.txt
python3 -B noisy.py | diff - noise.txt
~~~

To rebuild [the report](Hidden-hot-spots.tex), run **python3 -B charts.py** with Matplotlib installed, then **pdflatex Hidden-hot-spots.tex** twice. The plot script imports the adjacent bar examples. [Profile plot](profiles.pdf) · [Peak difference](reversals.pdf) · [Plot code](charts.py).

