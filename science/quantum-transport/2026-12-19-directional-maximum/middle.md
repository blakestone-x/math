# The directional interior at matched heat

Use the [reciprocal global proof](../2026-12-19-two-probe-optimum/optimum.md) for the model and arithmetic conventions, but allow all doubly stochastic probabilities on the four terminals. Put $x=E-2v$ and
$$
       z=(v+x/2,\ v+r+bx,\ v+t+ex,\ v+x),\qquad
       f_i=F(z_i)=1/(1+\exp z_i)
$$
in order $H,A,B,C$. Let $j_i=f_i-\sum_j T_{ij}f_j$ with row and column sums one. At each probe $\int(1,x)j_i=0$. The heat cap is $\int(2v+x)j_H\le Q_*$ and power is $P=v\int j_H$.

**Interior bound.** In
$$
 (v,r,b,t,e)\in [.75,2.70]\times[-1.6,.80]\times[.40,1.50]
                \times[-1,1.40]\times[.32,1.0],                     \tag{1}
$$
every device with $P\ge 0.374284242$ satisfies, after possibly interchanging the probes,
$$
 \left\|(v,v+r,b,v+t,e)-
 (1.533815848,1.228236773,.874634851,1.683161093,.528975237)
 \right\|_\infty<0.005999 .                                        \tag{2}
$$
This delegates the remaining states to the [local directional estimate](radius.md). It does not restrict the scatterer beyond the given pointwise sums. On a box we hold the prices fixed even when the bias varies. A positive bias-dependent factor in the comparison with power makes this possible.

## 1. Scaled price bound

Take $S=2^{55}$ and $T=\lfloor 0.374284242 S\rfloor/S$. Each price leaf supplies $A,B,C,D,\lambda$ with $0\le\lambda\le1/2$. Use
$$
   p=(\rho-\lambda x,\ A+Bx,\ C+Dx,\ 0),\qquad
   d(v)=\rho/v+2\lambda>0 .
$$
Here $\rho\ge0$ is chosen once per box. The precise value only affects tightness. Define
$$
  G=\max_{\sigma}\sum_i p_i(f_i-f_{\sigma(i)}),\qquad
  I=\int G\,dx,\qquad
  U=I+\lambda Q_*-(d(v)-1)T .
$$
The maximum is over all permutations. The Birkhoff theorem and probe balance give
$$
       U-T\ge d(v)(P-T).                                         \tag{3}
$$
Indeed the priced current integrates to $d(v) P-\lambda Q$. The maximizing permutation matches the rows in increasing price order to incoming columns in increasing logit order, since occupations decrease with logit. This rule is exact at ties as well.

## 2. One-sided interpolation

Write $h_i$ for full coordinate widths. We will prove that
$$
       \max_{\rm vertices}U+\tfrac18\sum_i K_i h_i^2<T             \tag{4}
$$
implies $U<T$ throughout a box. For each of $K_r,K_b,K_t,K_e$ we take the smaller of two charges. One is based on expressions (5)–(6) of the reciprocal global proof evaluated with the displayed prices. The other uses a moving occupation threshold. There is a new justification because a paying directional assignment need not consist of disjoint profitable exchanges. The bias charge with $v_-$ the left endpoint is
$$
               K_v=\frac{\rho T}{v_-}\left(\frac12+\frac{2}{v_-^2}\right).
                                                                    \tag{5}
$$

For probe coordinates the reasoning in Section 3 of the reciprocal proof uses the negative part of the active second derivative. At fixed energy the maximum of finitely many analytic functions has only upward first-derivative jumps, so the error above the chord is bounded after integrating a one-dimensional Green kernel against that negative part. Its total kernel mass is at most $h_i^2/8$. One may take the bound on the negative part after integrating it in energy at each fixed state, by Tonelli.

For column $i$, let $j$ be its assigned row. The relevant smooth second derivative is $(p_i-p_j) F''(z_i)$ for an intercept or $x^2$ times that for a slope. Suppose $z_i>0$ and $p_i<p_j$, the adverse signs. In the rank matching let the rank of column $i$ be $k$, so row $j$ has rank $k$ in the sorted prices. Exactly $k-1$ rows precede $j$, one of which is $i$. Among the $k-1$ columns preceding $i$ there must therefore be some index $l$ whose price rank is at least $k$. Thus
$$
     z_l\le z_i,\qquad p_l\ge p_j>p_i.
$$
For $z_i<0$ and $p_i>p_j$ use the following columns instead and reverse both inequalities. If $z_i=0$ the second derivative vanishes. In all cases the adverse price gap is dominated by that of a single opponent passing the reciprocal tests, with equality allowed in logit order. This proves the validity of the same sign tests and envelopes in (5)–(6) of the reciprocal paper, which include all such opponents. Ties may be resolved in any rank order.

For $\eta_i\in[a,c]$ and $\beta_i\in[b,d]$ in the notation of the reciprocal proof, the range for $\eta_i/\beta_i$ is $[\min(a/b,a/d),\max(c/b,c/d)]$. This includes negative intercepts. When bounding the second half moment the code chooses the upper or lower enclosure of $2\log 2$ according to the sign of its multiplier, including for negative intercepts.

For the second probe charge, set $D_i=\max_j p'_j-p'_i\ge0$ using price slopes in energy. Let $o$ denote the variable $r$ or $t$ of probe $i$, and $\beta$ its slope $b$ or $e$. Use bounds $\beta_-\le\beta\le\beta_+$, $|v+o|\le M_i$. The alternative constants for $o,\beta$ are
$$
        D_i/\beta_-^2,\qquad
        \frac{D_i(M_i^2+\pi^2/3)}{\beta_-^2\beta_+^2}.              \tag{6}
$$
In particular both vanish for a probe with largest price slope.

To prove (6), write $f_i=\int g(s)\mathbf 1_{z_i\le s}\,ds$ with $g=-F'$. The rank assignment simultaneously maximizes the reward at every level $s$. Integrate the level reward in $x$. The occupations at this level are left-half-line indicators. Changing the location $X=(s-v-o)/\beta$ of the moving endpoint of probe $i$ changes this integral with derivative
$$
               p_i(X)-p_{(k+1)}(X),
$$
where $k$ counts other occupied columns at $X$, and $p_{(l)}$ is the $l$-th smallest price. Indeed at each $x$ the level reward is the sum of the originally occupied prices minus the sum of the same number of smallest prices. As $X$ increases, $k$ decreases at the other endpoints so the derivative can only jump up. Between jumps it is continuous piecewise affine with slopes at least $-D_i$. Ties cause no difficulty. Thus adding $D_i X^2/2$ yields a convex function. The level integrals are finite and their growth is at most quadratic in $s$.

For $o$ vary $X$ affinely with derivative $-1/\beta$. For $\beta$ interpolate instead in $1/\beta$, in which $X$ is affine with derivative $s-v-o$. Integrate the two chord bounds against $g$, using its unit mass, zero mean and variance $\pi^2/3$. The width in inverse slope is $h_\beta/(\beta_-\beta_+)$. This proves (6). The two choices of coordinate have the same vertices. Interpolation for the maximum only uses that the endpoint weights are nonnegative with sum one. Thus the smaller charge is valid separately for each coordinate.

For the bias derivative all logits shift together and the maximizing assignment remains fixed at each energy. In increasing logit order $z_{i_1},\ldots,z_{i_4}$ express $G$ as a nonnegative linear combination of the three adjacent occupation gaps. Indeed the coefficient for gap $k$ is the sum of the prices of $i_1,\ldots,i_k$ minus the sum of the $k$ smallest prices, by telescoping. Each gap is the integral of $g=-F'$ over a translated interval. Since $g''=g(1-6g)\ge-g/2$, it follows that $I''(v)\ge-I(v)/2$. Differentiation is justified by exponential tails on the compact box.

Suppose $M=\max_{\rm box}(U-T)\ge0$. The identity $I=U-T+\rho T/v+\lambda(2T-Q_*)$ gives $I\le M+\rho T/v_-$ since $Q_*>1>2T$. Hence
$$
               -U_{vv}\le K_v+M/2 .
$$
Interpolate in the five variables successively. At a maximizing point (4) implies $M<M h_v^2/16$, impossible since $h_v<2$. This proves the criterion without a state-independent bound on $I$.

## 3. Integer verification

Run `python3 -B middle.py` with assertions enabled, Python 3.11+, GNU C++17 and the sibling contact enclosures. The [Python stage](middle.py) verifies the heat, the half-moment constants and a grid of 86,017 values of the Fermi function and two primitives. The [integer stage](middle.cpp) reads the [tree and prices](choices.txt) in preorder. The tree subdivides the outward enclosure of (1) on the $2^{-32}$ grid at exact midpoints, using labels 0 to 4 for the split coordinate. A leaf **S** must lie entirely in $b<e$ and return to the root enclosure after the probe labels are exchanged. The verifier checks these conditions by endpoint comparisons. After that exchange $b>e$, so an **S** leaf can never be used again for that point. Any **L** box must satisfy (2) at the two opposite corners, enough by coordinate monotonicity. Each **P** box supplies the five price coefficients in units of $2^{-40}$. The verifier chooses $\rho$ by rounding the box midpoint in bias downward to the $1/S$ grid and then rounding its product with $1-2\lambda$ downward. It checks positivity of $d$. The charges including (5) round upward. The vertex evaluation rounds $\rho/v$ downward and the subtraction in $U$ in the upper-bound direction.

The grid, quartics, integer half-lines and primitive arithmetic are those of Sections 3–5 of the reciprocal proof. The only changes in vertex integration are the simpler sorting rule, the scaled prices and counting four column terms instead of two swaps. For explicit error accounting, $A,C\in[-3,5]$, $B,D\in[-1,1.5]$ and $\rho\in[0,3]$. Each coefficient $p_j-p_i$ has constant and linear parts of magnitude at most 8 and 2.5. Column $j$ contributes $(p_j-p_i)F(z_j)$ when assigned to row $i$. A common step $\mathbf1_{x<0}$ may be subtracted from every occupation since the coefficients sum to zero. The expanded domain has $.319\le\beta\le1.5$ and absolute logit intercept at most 4.2. For $|x|\ge112$ each centered occupation has magnitude at most $\exp[-31-.319(|x|-112)]$. The two tails together therefore cost at most $26(8+290)e^{-31}<11{,}000{,}000/S$ for the four columns. In $[-112,112]$ the verifier encloses each affine price or logit tie by adjacent grid points. Every such unit sliver costs at most $1200/S$, since each of four terms has absolute size at most 288. Elsewhere sorting at the exact midpoint suffices throughout the interval, with persistent ties allowed.

For a column on such an interval its integrated centered occupation and first moment use two endpoint primitive pairs. Here $1/\beta\le 3.14$. The absolute error of $A/\beta$ in the primitive notation is at most $8\cdot3.14+1<27$ units and the centered mass primitive has error at most 28. For the first moment the $x$ multiple costs at most $112\cdot27+1$, two divisions for $B$ cost at most $8(3.14)^2+3.14+1$, the intercept-square and $B(0)$ correction costs at most $4(3.14)^2+3.14+1$, and the remaining half-square costs at most two. Thus 3,200 units suffice. The program adds 20,000 units per nonzero column contribution, more than $2(8\cdot28+2.5\cdot3200)$, with final products rounded upward. The verifier contains no floating-point inequalities. Assertions check midpoint divisibility, sign restrictions, input bounds and integer narrowing. The driver enables undefined-behavior sanitization.

The [run log](middle.log) records 93,239 priced boxes, 497 local boxes and 2,206 relabeled boxes with maximum depth 64. Across 2,983,648 vertex tests the largest integer upper bound in (4) is
$$
       13485010892155514 < 13485010982414788=ST .
$$
This proves the interior bound by (3). The checked numbers bound a **scaled** price functional. The stopping threshold gives the stated power exclusion via (3).
