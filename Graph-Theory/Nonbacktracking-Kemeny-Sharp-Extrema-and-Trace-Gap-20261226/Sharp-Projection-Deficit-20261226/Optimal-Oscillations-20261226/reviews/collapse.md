# Replacing a nonterminal component by a tree of junctions

26 December 2026. This note uses the notation of the sharp projection deficit manuscript. A direct contraction to a single junction is too strong at high degrees. A second, two-level replacement removes this obstruction.

## Statement

Let $B$ be a nontrivial bridgeless component of the suppressed graph, with $t\ge2$ external bridge stubs. Write $d_i=D_i+t_i$ for full and internal degrees plus stub counts, $w_i=1/2-1/d_i$ and $t=\sum t_i$. The full degrees are at least three, and each internal degree is at least two. Give the spanning tree of the expanded component its usual conductance law. Suppose the root law is supported on the core vertices. In particular it can be the law of the entrance vertex from an external source. Write $V_B$ for the internal edge variance sum, $X_B^+$ for the sum of $2a_{i,e}a_{j,e}$ over the positive-resistance internal edges and
$$
 Y=V_B+X_B^+-\sum_iw_i+\frac{t-2}6,\qquad c=\frac{13}{1000}.
$$
Then
$$
 Y\ge\frac{t-3}6-ct.
$$
This estimate suffices even with the indicated restriction on root law. For a bounded component in a graph of order $n$, the cost for the true source law loses at most $O_B(1/n)$ by concavity of $2a(p-a)$ at fixed $p$, since the internal source mass is $O_B(1/n)$.

## Transfer from the suppressed graph

First use the suppressed component. On a link $e$ of resistance $r=w_i+w_j$, put $p=p_e$, $q=1-p$ and $X_e=2a_{i,e}a_{j,e}$ for its tree and orientation probabilities. Write $V_e=pq$. The metric inequality from Proposition 5 of the preceding paper, divided by two, gives
$$
 \sum_e r p/2\le\sum_e rV_e+\tfrac32\sum_e rX_e .
$$
Since $0\le X_e\le p^2/2$ this implies
$$
 \sum_e(V_e+X_e)\ \ge\ \sum_e\big[(1-r)V_e+rp/2+(1-3r/2)X_e\big]
 \ \ge\ \sum_e\big[p/6+G_r(p)\big],
$$
where
$$
 G_r(p)=(5/6-r/2)p-\max(1-r,1/2-r/4)p^2.
$$

Contract original zero-resistance edges inside $B$. Every subdivided link now has one extra vertex. The sum $V_B+X_B^+$ is the expected number of tree edges minus the sum of squared probabilities over the two directions of every edge. Splitting a link at a new vertex leaves the old inward probabilities unchanged up to renaming incidences. It adds $2u(1-u)$ from the new vertex, whose probability $u$ of a parent on the $i$ side satisfies
$$
 q\,w_j/r\le u\le 1-q\,w_i/r
$$
by the conditional omission rule. Thus a split adds at least
$2q w_iw_j/r^2\ge3q/8$. A loop gives $p=0$, $u=1/2$ and is always split. These comparisons also follow by orienting away from each fixed core root and then mixing the orientation probabilities.

## Endpoint inequality

Set $\alpha_i=w_i-1/6-ct_i$. Give each internal incidence at $i$ charge $\alpha_i y$, where $y=1/2$ if $D_i=2$. Otherwise $y$ is its share of the total internal conductance at $i$, counting loops twice. Allow negative charges. We show that $G_r(p)$ plus the gains from the splits covers all charges, summed by adjacent pairs. As $\sum p=|B|-1$ and the charges sum to $\sum_i\alpha_i$, this proves the stated bound.

**Caps.** At full degree $d$, internal degree $D$ and $w=1/2-1/d$,
$$
 \alpha y\le \min\big\{(w-1/6)/2,\ 1/24+1/(4d)\big\}\le1/12.
$$
Negative $\alpha$ is immediate. For $D\ge3$,
$$
 y\le Y_D=\frac{1-1/d}{1-1/d+(D-1)(2/3-1/d)}\le\frac{2}{D+1},
$$
so the first cap always holds. For the second write $H=1/24+1/(4d)$. At $D=2$,
$H-\alpha/2=0.0065d-0.138+0.75/d>0$ by AM–GM. For $D\ge3$ the product $\alpha Y_D$ is a ratio of affine functions in $D$ with positive denominator. It suffices to check $D=d$ and $D=3$. At $D=d$ use $2/(d+1)$ and $d^2-9d+54>0$. At $D=3$, degrees three and four are immediate. For $d\ge5$ use $Y_3\le6/13$ and
$$
 H-\tfrac6{13}\alpha
 =0.006d+(1/4+6/13)/d+1/24-\tfrac6{13}(1/3+0.039)>0
$$
by AM–GM. The two cap functions cross at $d=6$.

**Large inclusion probabilities.** For $1/2\le p\le1$, concavity and the endpoint values yield
$$
 G_r(p)\ge\min(r/2-1/6,\,1/3-r/4),
$$
which covers both charges by the caps. Every nonloop link at an endpoint of internal degree two has $p\ge1/2$, by the alternative transfer estimate in Section 4 of the preceding manuscript.

**Parallel links and loops.** If $m\ge2$ copies join a pair then $p\le1/m\le1/2$ on each. At least $m-1$ are split by simplicity. For $p\le1/2$ the function $G_r(p)$ is nonincreasing in $r$. Hence the average benefit per copy is at least
$$
 p/3-p^2/4+3(1-p)/16\ge3/16>1/6.
$$
A loop is covered by its split alone.

**Small inclusion probabilities on single links.** Let both internal degrees be at least three and write $y,z$ for the conductance shares. By applying Cauchy–Schwarz to the two disjoint endpoint stars after deletion,
$$
 p\ge P=(y+z-2yz)/(1-yz)\ge\max(y,z).
$$
Assume $p\le1/2$. If $r\le2/3$ then $G_r(p)\ge p/2-p^2/3\ge p/3$, whereas the two charges sum to at most $p(r-1/3)\le p/3$.

For $r\ge2/3$ let $a=1/d_i$, $b=1/d_j$, so $r=1-a-b$. Now $G_r(p)$ is increasing up to $1/2$ and
$$
 G_r(P)=P/3-P^2/4+(a+b)P(2-P)/4.
$$
Since $P(2-P)\ge(3/2)\max(y,z)$ and $y+z-P=(2-P)yz$, it suffices to prove
$$
 \left(\frac56-\frac34 y\right)y \le \frac{11}{8d}+c(d-D)
 \tag{1}
$$
at each endpoint, and
$$
 L=\frac56(y^2+z^2)-\frac34(y^3+z^3)-\frac{2-P}3 yz-\frac{P^2}4\ge0 .
 \tag{2}
$$
For (1), $y\le 3/(2D+1)$ by $r\ge2/3$ and the other internal resistances being at most one. The left side is increasing up to $1/2$. For $3\le D\le10$ the right side is at least
$2\sqrt{11c/8}-cD>0.267-0.013D$.
Substitution of $3/(2D+1)$ for $y$ gives a slack of at least $211/24500$ in those eight comparisons against the latter bound. For $D\ge11$ the right side is at least $11/(8D)$ by monotonicity in $d\ge D$, which exceeds $5/[2(2D+1)]$.

For (2), put $u=yz$ and $v=1-(2-P)^2u/P^2$. Then $v\ge0$, since
$(1-\sqrt{u})(P-(2-P)\sqrt u)=y+z-2\sqrt{u}\ge0$.
Substituting $y+z=P+(2-P)u$ gives the identity
$$
 \frac{12(2-P)^3 L}{P^2}
 =P(3P^2-22P+14)+(4-5P)(14-25P)v
   +P^2(47-64P)v^2+9P^4v^3.
$$
Every term is nonnegative on $0<P\le1/2$. This completes the estimate.

## Strict replacement

A degree-$d$ singleton with $d\ge2$ has charge $A(d)=(d-2)(d-3)/(6d)$. Let the $t$ exterior masses be nonnegative with sum one. For $t=2,3$, the previous component baseline gives $Y\ge1/6>A(t)$. For $4\le t\le21$, use one junction, since
$$
 Y-A(t)\ge1/3-1/t-0.013t>0
$$
by concavity and the endpoint checks.

For $t\ge22$, write $t=3m+r$, $0\le r\le2$. Use a hub with $m$ neighbors each supporting three external stubs and $r$ individual stubs directly at the hub. Randomly permute the stubs. The mass on the far side of each of the $m$ new edges has expectation $3/t$, so Jensen's inequality gives an assignment with total vertex and new edge cost at most
$$
 A(m+r)+m/12+6m(t-3)/t^2 .
$$
This is strictly below $(t-3)/6-ct$. For explicit algebra write $m=v+8$ for $r=0$, $m=v+7$ otherwise. The difference of this last lower bound and the displayed cost has the following denominators and numerator coefficients in descending powers of $v$.

| $r$ | Denominator | Coefficients |
|---|---|---|
| 0 | $3000(v+8)$ | $633,5128,3512$ |
| 1 | $3000(v+8)(3v+22)^2$ | $5697,123660,895788,2204656,273824$ |
| 2 | $3000(v+9)(3v+23)^2$ | $5697,132804,1042350,2917876,1218633$ |

All entries are positive and $v\ge0$. The local comparison persists with $o(1)$ perturbations of the masses at bounded $t$.

## Why not just contract?

Take a $k$-cycle with each vertex of full degree $d$ and all exterior mass entering one vertex. The spanning tree omits one edge uniformly. The internal sum $V+X$ is $\sum_{j=1}^{k-1}2(j/k)(1-j/k)=(k-1/k)/3$. Thus $V+X-\sum w_i$ tends to $-k/6-1/(3k)$ as $d$ grows, below $-w_{k(d-2)}$ for fixed $k\ge4$ and all sufficiently large $d$. This refutes the stronger single-junction comparison on the variance bound. The two-level replacement avoids that comparison.
