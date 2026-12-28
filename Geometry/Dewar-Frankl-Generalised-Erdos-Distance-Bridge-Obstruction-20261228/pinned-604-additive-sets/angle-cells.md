# Counting rotations of low degree under an average pin bound

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Complex circles](complex-circles.md) · [Rotations at sampled pins](sampled-rotations.md) · [Checks](check_angle_cells.py) · [Output](angle-cells-results.txt)

## 1. A field for the low-distance pins

Use $n\ge3$ distinct sites $P\subset\mathbb C$. Let $D_x$ count the positive distances from $x$ into $P$ and put
$$
           \rho=n^{-2}\sum_{x\in P}D_x,\qquad B=\{x:D_x\le n/10\}.
$$
Assume $\rho$ is smaller than a sufficiently small absolute constant, so $|P\setminus B|\le10\rho n$. Normalize by any two distinct $p,q\in B$ and write
$$
   w_a=\frac{a-p}{q-p},\qquad K_B=\mathbb Q(w_a,\overline{w_a}:a\in B).
$$
The field is unchanged by choosing a different normalizing pair in $B$.

Choose a uniform ordered pair $x,y$ of distinct sites of the **whole** $P$, and then $z$ uniformly on the circle about $x$ through $y$ in $P$, allowing $z=y$. Let $u=(z-x)/(y-x)$. Fix any subfield $F\subseteq\mathbb C$. For $0<t\le1$ put
$$
                 f(t)=t^{4/5},
$$
and put $f(t)=1$ for $t>1$. We propose that for integers $d\ge1$,
$$
       \boxed{\quad [F(K_B):F]>d\quad\Longrightarrow\quad
                  \Pr([F(u):F]\le d)\ll f(d\rho).\quad}                   \tag{1}
$$
This includes infinite extensions and arbitrary transcendental sites. The implied constant is absolute. In particular for finite $r=[F(K_B):F]$ we have
$$
                        \Pr(F(u)\ne F(K_B))\ll f(r\rho).                   \tag{2}
$$
Indeed the probability of a site outside $B$ in the three draws is $O(\rho)$, since each marginal is uniform. On triples within $B$ apply (1) at $d=r-1$ if $r>1$.

In a sequence failing the sum version of the sharp bound in [Erdős 604](https://www.erdosproblems.com/604), suppose a fixed positive fraction in this experiment have degree at most $d=O(\sqrt{\log(2n)})$ over $\mathbb Q$. Then for large $n$ the entire normalized $B$ and its conjugates lie in **one** number field of degree at most $d$, and almost every draw generates this same field. One can take $B=P$ for a maximum-pin failure. The average formulation allows unrelated exceptional sites to have arbitrarily large degree. For example one can add a single transcendental site to a rational configuration at a cost of at most $2n$ in the pin sum.

The proof refines the comparison of embeddings in [Rotations at sampled pins §5](sampled-rotations.md) (SR). Instead of counting only triples, we count the number of targets having many matching partners on one circle, for a fixed pair of embeddings. The key additional input is a [four-dimensional circle estimate](complex-circles.md).

## 2. Two incidence bounds

We have $\rho\gg n^{-1/4}$. Indeed the $m=\sum_xD_x$ distinct positive circles about the pins give $n(n-1)$ incidences with $P$. By [Pach–Sharir](https://math.nyu.edu/~pach/publications/incidences.pdf), any three points on at most one circle and two circles meeting at most twice give
$$
                     n(n-1)\ll n^{3/5}m^{4/5}+n+m ,
$$
which implies the claim.

For $N$ distinct points $V$ of $\mathbb C^3$ of which at most $M$ lie on any complex line, [Complex circles (1)](complex-circles.md) gives
$$
 \#\{(v,w)\in V^2:v\ne w,\ |\{v+\zeta(w-v):|\zeta|=1\}\cap V|\ge b\}
                    \ll N^2/b^4+N^{7/4}+NM .                             \tag{3}
$$
The power four uses real partitioning after a generic complex-linear projection to $\mathbb C^2$. Centers and targets both belong to $V$.

## 3. Agreement cells on a pinned circle

Write $E=F(K_B)$ and compare the identity with any distinct embedding $\nu:E\to\mathbb C$ fixing $F$. For each $a\in B$ put
$$
                      v_a=(w_a,\nu(w_a),\overline{\nu(\overline{w_a})}).
$$
Each coordinate is injective on the labels. It matters that we keep the third coordinate, since $\nu$ need not commute with conjugation. For distinct $x,y\in B$ let $S_{xy}$ consist of labels $a\in B$ whose $v_a$ lie on the complex line through $v_x,v_y$.

Intersect $S_{xy}$ with the original circle about $x$ through $y$. Write $b_{xy}$ for the size of this cell. Its members are precisely the targets $z\in B$ on the circle for which $\nu(u)=u$. Indeed the three ratios of coordinate differences with origin $x$ and unit $y$ are
$$
                     u,\qquad \nu(u),\qquad\overline{\nu(\bar u)} .
$$
Since $\bar u=1/u$, equality of the first two implies equality of all three. Thus these are cells in the partition by agreement at a fixed pin and radius, always including $y$ itself. Equivalently $b_{xy}$ counts exactly the $v_z$ on the complex circle of (3) with $v=v_x$ and $w=v_y$.

We have
$$
                            |S_{xy}|\le 8\rho n+2 .                   \tag{4}
$$
Otherwise normalize anew at $x,y$. The embeddings agree on every renormalized site and conjugate in $S_{xy}$ by taking ratios of differences in the three coordinates on the line. At most $n/4$ sites have $D_a>4\rho n$ by the sum bound. Every $a\in B$ with $D_a\le4\rho n$ sees three members of $S_{xy}$ on the same positive circle, since $|S_{xy}|-1>2D_a$. These three are noncollinear, so the circumcenter equations SR (9) give agreement of the embeddings on the renormalized $a$ and its conjugate. The determinant remains nonzero under both embeddings. We now have agreement on at least $|B|-n/4>n/2$ labels. Repeat for every remaining $a\in B$, using $D_a\le n/10$. This forces agreement on generators of $E$ over $F$, a contradiction.

Apply (3) with $V=\{v_a:a\in B\}$. Any line with at least two sites is accounted for by (4). Since $n^{7/4}\ll\rho n^2$, for $b\ge1$ we have
$$
             \#\{(x,y): b_{xy}\ge b\}\ll n^2(b^{-4}+\rho).                  \tag{5}
$$
All arms here have both labels in $B$. Discard as exceptional the arms with $b_{xy}>\rho^{-1/4}$, at cost $O(\rho n^2)$ arms. For the rest dyadic summation gives
$$
             \sum_{L<b_{xy}\le\rho^{-1/4}} b_{xy}\ll n^2/L^3
                                      \qquad (L\ge1).                      \tag{6}
$$

## 4. Probability of small degree

Let $h=h(x,y)$ count the targets of the circle in the **whole** set. Then
$$
                  \mathbb E(1/h)=\frac{\sum_xD_x}{n(n-1)}\le 2\rho .    \tag{7}
$$
For $H,L\ge1$,
$$
    \Pr(x,y,z\in B,\ h\ge H,\ u=\nu(u))
                   \ll \rho+L\rho+\frac1{HL^3}.                            \tag{8}
$$
Indeed the discarded arms cost $O(\rho)$ in probability. On the remaining arms in $B$ use the conditional probability $b_{xy}/h$. For $b_{xy}\le L$ use (7), and for $b_{xy}>L$ use (6) and $h\ge H$. Keeping the term $L/h$ on small cells is the gain over applying a single bound on the number of triples.

Now suppose $r=[E:F]>d$. As in SR (13), if $r$ is finite keep the identity as the first embedding and draw $\nu$ uniformly from the other embeddings over $F$, independently of the sites. At any fixed triple within $B$ of degree $e=[F(u):F]\le d$, the probability of agreement is
$$
                   (r/e-1)/(r-1)\ge 1/(2d)
$$
because each embedding of $F(u)$ extends in exactly $r/e\ge2$ ways by separability. If $r$ is infinite, the finitely generated extension has positive transcendence degree. Fix the subfield of elements of $E$ algebraic over $F$, translate one element of a transcendence basis by $1$, fix the others and extend the resulting embedding to $E$ into $\mathbb C$. This embedding and the identity agree on all $u$ of finite degree.

Average (8) over these choices. The costs of a site outside $B$ and of $h<H$ can be paid once, before comparing embeddings. By (7) this yields
$$
             \Pr([F(u):F]\le d)\ll \rho + H\rho
                                      +d(\rho+L\rho+1/(HL^3)).
$$
If $d\rho\le1$ take $L=(d\rho)^{-1/5}$ and $H=dL$. This proves (1). For $d\rho>1$ the bound is automatic.

For the **next counterclockwise target** in place of the uniform target, the $O(\sqrt{d\rho})$ bound in SR §5 extends to the present $B$ and average $\rho$. Discard triples outside $B$ at cost $O(\rho)$ since each marginal is again uniform, retaining the cyclic order in the original circles. Use (4) in place of SR (10) to get $O(n^2/T+\rho n^2)$ ordered arms on joint lines larger than $T$, by SR (8) on the generic projection of $V$ from (3), which preserves line memberships. The classification by probability of agreement there now gives
$$
                   O\big(\rho+d/T+d\rho+dT/n+(dT\rho^2)^{1/3}\big)
$$
from [the consecutive chord bound](arcs.md). Again set $T=\sqrt{d/\rho}$ when $d\rho\le1/4$. To see $dT/n\ll\sqrt{d\rho}$, choose two distinct pins with at most $2\rho n$ distances each, possible by averaging. Their positive circles intersect in at most two sites per pair, so $n-2\le 8\rho^2n^2$.


## 5. Checks and scope

[The diagnostic](check_angle_cells.py) uses the degree-six example from [Sampled rotations](sampled-rotations.md) with two sites outside a marked subset. It checks uniform marginals, the inverse occupancy identity, agreement within the marked subset and the embedding average exactly. There are 246 instances in which the first two coordinates alone would give a collinearity removed by the third. See [the output](angle-cells-results.txt). The example has large $\rho$ and tests the identities only.

There are two distinct field tests here and in [Length fields](length-fields.md). The latter concerns an individual scaled squared distance, sampled without finding another target on its circle. The rotation uses two matched targets and cancels the scale. Neither test controls the input heights, and both allow a configuration where almost every input has high degree. A remaining question is whether the many coincidences of radii in a hypothetical failure can force low degree for either sample, or yield enough information on the heights in a common field to apply a sieve.
