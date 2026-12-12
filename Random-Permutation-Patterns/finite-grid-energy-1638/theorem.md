# A finite-grid law for the number of occurrences of random rank patterns

## 1. Statement

Fix an integer $d\ge2$. Let $\mu$ be **any** probability measure on
$[0,1]^d$ with uniform one-coordinate marginals. It may be singular
and may vary with $n$. Take $n$ independent points with law $\mu$.
An occurrence is a subset of these points. Its pattern records the
$d$ coordinate orders up to simultaneous relabeling; equivalently,
sort by coordinate one and read the $d-1$ remaining relative rank
words. Almost surely no coordinates tie within an order. For $d=2$
these are classical permutation patterns.

Write $p_a$ for the mass of cell $a$ in the regular grid with
$n$ intervals per axis. Define
$$
 u_a=np_a,\qquad Q=Q_n(\mu)=\sum_a u_a^2 .
 \tag{1}
$$
Grid boundaries are null. In every coordinate slice of one cell's
width the weights $u_a$ sum to one. Thus $u_a\le1$,
$n^{2-d}\le Q\le n$ by Cauchy–Schwarz and $\sum_a u_a=n$.

Choose a mask uniformly among $k$-subsets independently of the
rank data, where $\alpha n\le k\le(1-\alpha)n$ for some fixed
$0<\alpha\le1/2$. Alternatively use independent inclusion with
fixed parameter $0<p<1$. Write $M$ for the number of occurrences
of the sampled pattern, including itself. Let $P_{n,j}$ count
the distinct patterns of size $j$, including $P_{n,0}=1$. Define
the normalized score $L$ in the two models by
$$
 L=\frac{P_{n,k}}{\binom nk}
 \quad\text{or}\quad
 L=\sum_{j=0}^n p^j(1-p)^{n-j}P_{n,j},
 \qquad\text{respectively}.
$$
In either case $L=\mathbb E(1/M\mid\text{host})$, since all masks
in each occurrence class have equal probability and their
reciprocal weights sum to one within the class, before multiplying
by their common mask probability.

**Theorem.** For every fixed real $r>0$ there are constants
$0<c<C<\infty$ such that for all sufficiently large $n$,
$$
 \begin{aligned}
 e^{cQ}&\le \mathbb E M^r,\ \mathbb E L^{-r}\le e^{CQ},\\
 e^{-CQ}&\le \mathbb E M^{-r},\ \mathbb E L^r\le e^{-cQ}.
 \end{aligned}
 \tag{2}
$$
Each bound applies to both listed expectations. The constants and
threshold depend only on $d,r,\alpha$ in the fixed-size model or
$d,r,p$ in the independent-bit model, not on $\mu$.

In particular the expected normalized score is bounded away from
zero on a sequence exactly when $Q_n$ is bounded, and it tends to
zero exactly when $Q_n\to\infty$. If $Q_n\to\infty$, both $\log M$
and $-\log L$ are between $c'Q_n$ and $C'Q_n$ outside a set of
probability $O(\exp(-c' Q_n))$, by Markov's inequality with the
two signs in (2). If $Q_n\to0$, as is possible for $d>2$, then
$1-\mathbb E L\asymp Q_n$.

The proof gives the moment bounds directly. A large number of
occurrences can come from exceptional samples; controlling their
probability without controlling their contributions to high
powers would not be enough.

## 2. The negative moments: many local choices

First work at fixed size. By exchangeability prescribe a particular
set $X$ of $k$ labels as selected. A selected point is **isolated**
if no other selected point is in any of its $d$ coordinate slices.
Let $A$ be the set of cells of isolated selected points and
$S=\sum_{a\in A}u_a$. Conditional on the selected points, the
other $n-k$ points remain independent with law $\mu$. Let $D$
count the cells in $A$ hit by at least one omitted point. In
each hit cell fix one such point. Replacing any subset of the
corresponding selected points by these witnesses preserves every
coordinate comparison: these cells share no coordinate slice with
another selected point. Therefore $M\ge 2^D$.

For any subset $T\subseteq A$ the probability that every cell of
$T$ is missed is
$$
 (1-\sum_{a\in T}p_a)^{n-k}\le \prod_{a\in T}(1-p_a)^{n-k}.
$$
Expand $2^{-rD}$ as a product of factors
$2^{-r}+(1-2^{-r}){\bf1}_{a\text{ missed}}$, using that all
coefficients are nonnegative. It follows that
$$
 \begin{aligned}
 \mathbb E(M^{-r}\mid X\text{ points})
 &\le\prod_{a\in A}
   \left[1-(1-2^{-r})(1-(1-p_a)^{n-k})\right]\\
 &\le e^{-\gamma S},\qquad
 \gamma=(1-2^{-r})(1-e^{-\alpha})>0 .
 \end{aligned}
 \tag{3}
$$
Indeed $1-(1-p_a)^{n-k}\ge1-e^{-\alpha u_a}\ge
(1-e^{-\alpha})u_a$ by concavity on $[0,1]$.

The mass of the union of the $d$ slices through any cell is
at most $d/n$. Hence, for $n\ge2d$,
$$
 \mathbb E S\ge k\sum_a p_a u_a(1-d/n)^{k-1}
        \ge \beta Q,\qquad \beta=\alpha e^{-2d}.
 \tag{4}
$$
To control a lower deviation of $S$, put
$b_{j,i}=\max_{a:a_j=i}u_a$, so $\sum_i b_{j,i}^2\le Q$ for
every coordinate $j$. Adding a new selected point in cell $a$
changes $S$ in absolute value by at most $B(a)=\sum_j b_{j,a_j}$.
It can either create a new isolated point or destroy previously
isolated points, at most one in each of its slices. Thus for a
fresh cell with probabilities $p_a$,
$$
 0\le B\le d,\qquad
 \mathbb E B^2\le \frac d n\sum_{j,i} b_{j,i}^2\le d^2 Q/n .
$$
Expose the $k$ selected points successively and let $Y_i$ be the
martingale differences for the conditional expectation of $S$.
Given the past, $Y_i$ is the centered version of the expected
change from adding point $i$ to the other $k-1$ points, averaging
over the future. Its uncentered version is bounded in absolute
value by $B$ at that point. Thus $|Y_i|\le 2d$ and the conditional
second moment is at most $d^2Q/n$. For $0<t\le1/(2d)$ the inequality
$e^x\le1+x+x^2$ for $|x|\le1$ gives, by successive conditioning,
$$
 \mathbb E\exp(-t(S-\mathbb E S))\le\exp(t^2d^2Q).
$$
Choosing $0<t\le \min(\gamma,1/(2d),\beta/(2d^2))$ and applying
(3) and (4) proves $\mathbb E M^{-r}\le e^{-t\beta Q/2}$.
There is no prefactor, even when $Q$ is small.

## 3. Counting tuples of occurrences

Fix a positive integer $h$. For a given set $X$ of selected labels,
$M^h$ counts ordered tuples of $h$ injections from $X$ to the $n$
labels that preserve all coordinate orders, with repetitions allowed.
Indeed each realization has exactly one matching to $X$ in the
first order. Use a different color for each injection and draw
its arrows, including loops. Remove the $F$ labels fixed in every
color and the unused labels outside $X$. A removed fixed label
has no other incoming edge in any color, by injectivity.

Write $m$ for the number of remaining, **active**, vertices and
$c$ for their number of connected components, ignoring directions
and colors for connectivity. We consider only tuples admitting
an increasing order. Each active component contains a domain
vertex and an outside vertex: without an outside vertex, each
color would be an increasing bijection of a finite ordered set to
itself, hence the identity. Thus $m\ge2c$ and $m\ge k-F$. The
all-identity tuple has $m=c=0$.

The number of candidate labeled tuples with $m,c$ fixed is at most
$$
 \frac{C_h^m n^m}{c!}.
 \tag{5}
$$
To see this, order the components and record their sizes in at
most $2^m$ ways. For each component, take one order realizing it
and record for each slot the membership bits in the domain and
in each of the $h$ images. These $h+1$ bits per slot determine
all arrows: within the component each color matches the domain
slots to its image slots by rank. This is valid upon restriction
since no edge connects different components. Assign the labels
in at most $n^m$ ways. All unused labels of $X$ are precisely
the common fixed labels. Each compatible tuple has at least $c!$
encodings, one for each ordering of its distinct labeled
components. This proves (5) without any factorial cost for the
internal component orders.

No arrow of a successful tuple can cross a common fixed label in
any coordinate, by comparison in its own color. Therefore an entire
component must lie in a single gap of the common fixed labels in
each order, counting exterior gaps.

## 4. Anchored weak orders on grid cells

For a fixed candidate tuple with $m>0$, prescribe the actual
coordinates of **one vertex per component**, called the anchors,
with distinct coordinates within each order. Give the $F$ common
fixed labels their original independent law $\mu$. Give each
of the remaining $b=m-c$ active vertices an independent uniform
grid cell (all $n^d$ choices equally likely), independently of
the fixed labels. Permit arbitrary behavior within each chosen
cell. Then the probability that the tuple can succeed is at most
$$
 C_{d,h,\alpha}^m n^{-db}.
 \tag{6}
$$
Here one may even allow a different tie resolution in each
coordinate. This is the key reason a bound in terms of the
finite grid works for singular measures.

Condition on the common fixed labels. For coordinate $j$, let
$V_j$ be the probability over the $b$ independent uniform cell
indices in that coordinate that **some** ordering respecting the
indices and the prescribed order of fixed labels and anchors makes
the tuple increasing. Thus indices need be only nondecreasing in
that ordering. This is a necessary condition and the index data
are independent across coordinates, giving the upper bound
$\mathbb E\prod_j V_j$. The fixed labels may be dependent across
coordinates; use Hölder to bound this by
$\prod_j(\mathbb E V_j^d)^{1/d}$.

After the fixed labels are removed, at most $C_h^m$ relative
orders of the active labels are possible in any one coordinate.
Indeed record the membership word of Section 3 on all active
slots and mark the anchor slots. The prescribed anchor order
identifies which anchor is in each marked slot. Since each
component contains an anchor, all remaining labels are forced
by the word: each color has at most one incoming and one outgoing
arrow at each vertex, so identity propagates through every
connected component. Terms whose words fail to give the required
graph can be ignored.

If $F<\alpha n/2$, then $m\ge k-F\ge\alpha n/2$. For any of
the candidate active orders, the $b$ random indices must be
nondecreasing in its prescribed sequence. There are
$\binom{n+b-1}b\le2^{n+b}\le C_\alpha^m$ such sequences.
Ignoring the fixed labels gives $V_j\le C_{h,\alpha}^m n^{-b}$
and establishes (6) in this case.

Now $F\ge\alpha n/2$. In a single coordinate realize
$\mathbb E V_j^d$ by $d$ independent copies of the random indices
against the **same** $F$ fixed labels and the **same** anchors.
There are at most $C_{d,h}^m$ choices of active orders for those
copies. Fix one such choice. In a successful order for a copy:

* Between consecutive anchors, the random active vertices can be
  split into an initial run attached to the left anchor and a
  final run attached to the right anchor. Each run has no common
  fixed label between any of its members and its attached anchor.
  Indeed every active vertex has an anchor in its fixed-point gap.
  Thus the fixed labels in the interval, if any, form one contiguous
  block, or else an active vertex between two such blocks would
  have no anchor in its gap. If there are no fixed labels, any
  split works. In the exterior intervals attach all random vertices
  to the only adjacent anchor.
* For a given copy this costs at most $2^b$ choices of splits,
  since each interval with $l$ random vertices allows at most
  $l+1\le2^l$ options. In a run of length $l\ge1$, list the
  absolute differences of the random cell indices from the
  anchor index, starting at that anchor. They form a weakly
  increasing sequence $0\le z_1\le\cdots\le z_l$. The run side
  determines the sign and hence the indices.
* The integer cell indices **strictly** between the anchor index
  and the farthest run index are forbidden to the fixed labels.
  This gives $(z_l-1)_+$ forbidden indices. The forbidden sets
  for runs in a single copy are disjoint: their real order
  intervals have disjoint interiors, and the open cell-index
  intervals can only shrink these. This includes coincident cell
  indices of different anchors, since equal-index runs require
  no strict interior there.

Across the $d$ copies the cardinality of the union is at least
$1/d$ times the sum of the individual forbidden cardinalities.
Since the $F$ fixed indices are independent uniforms in this
coordinate, for specified feasible copied index lists their
avoidance probability is at most
$$
 \exp\!\left(-\frac{F}{dn}
       \sum_{\text{nonempty runs}}(z_l-1)_+\right).
 \tag{7}
$$
Ignoring all other restrictions, sum this bound over the index
lists. A nonempty run of length $l$ contributes at most
$$
 e^{F/(dn)}
 \sum_{0\le z_1\le\cdots\le z_l} e^{-F z_l/(dn)}
 =e^{F/(dn)}(1-e^{-F/(dn)})^{-l}
 \le C_{d,\alpha}^{l}.
$$
The equality sums the independent nonnegative successive integer
increments, including $z_1$. Extending the sum to infeasible lists
only enlarges this product of nonnegative bounds; (7) is needed
only for feasible lists. The total run length is $db$. Multiplying
the uniform list probabilities $n^{-db}$ by this bound and the
numbers of orders and splits proves
$\mathbb E V_j^d\le C_{d,h,\alpha}^m n^{-db}$ in one coordinate.
Hölder proves (6).

## 5. Removing heavy cells without a moment loss

Take the reference probability measure $\nu$ which chooses a
uniform grid cell and then uses the true conditional distribution
of $\mu$ in that cell; use uniform volume there if the cell has
zero mass. Thus
$$
 \frac{d\mu}{d\nu}(z)=g(z)=n^{d-1}u_{a(z)},\qquad
 \int g^2\,d\nu=n^{d-2} Q .
 \tag{8}
$$
The reference cell indices are independent across coordinates.
No assumption about the conditional distributions inside cells
was used in (6).

Fix a small constant $0<\epsilon<1$ to be specified. Call a cell
heavy if $u_a>\epsilon$ and let $H$ count sample labels in heavy
cells, including selected and omitted labels. The damped factor
$$
 g_*(z)=g(z)\epsilon^{{\bf1}_{u_{a(z)}>\epsilon}}
$$
satisfies $g_*\le\epsilon n^{d-1}$ and
$\int g_*^2d\nu\le n^{d-2}Q$. We claim
$$
 \mathbb E[M^h\epsilon^H]\le e^{C_{d,h,\alpha}Q}.
 \tag{9}
$$

Fix a tuple as above. Its damped success mass is bounded by
integrating the success indicator against factors $g_*$ on the
$m$ active vertices with reference measure $\nu$, using the
original law $\mu$ on common fixed vertices. Indeed damping on
fixed and unused points can only reduce the integral. Choose
two disjoint sets $A,B$ of active vertices, each consisting of
one vertex per component, possible since every component has
size at least two. Bound the other $m-2c$ factors by
$\epsilon n^{d-1}$. Apply Cauchy–Schwarz to the products of
factors on $A$ and on $B$, retaining the success indicator in
both integrals. In the first integral the squared factors are
only on $A$. Condition on those anchors, apply (6) with $b=m-c$
to the remaining vertices, then integrate the squared factors
using (8). Reversing $A,B$ gives the same bound for the other
integral. Thus the original damped success mass is at most
$$
 (\epsilon n^{d-1})^{m-2c}
 C_{d,h,\alpha}^m n^{-d(m-c)}(n^{d-2}Q)^c
 =C_{d,h,\alpha}^m\epsilon^{m-2c} Q^c n^{-m}.
 \tag{10}
$$
Events of coordinate ties on the prescribed anchors are null
under these squared factors, since their laws are absolutely
continuous with respect to the original marginally continuous
sample law.

By (5), enlarging a constant $K$ depending only on $d,h,\alpha$,
the total contribution of nonidentity tuples is at most
$$
 \sum_{c\ge1}\frac{(K^2 Q)^c}{c!}
       \sum_{j\ge0}(K\epsilon)^j,\qquad j=m-2c.
$$
Choose $\epsilon$ with $K\epsilon\le1/2$. The identity tuple
contributes at most one, so the result is bounded by
$1+2(e^{K^2 Q}-1)\le e^{2K^2 Q}$, proving (9).

A single point falls in a heavy cell with probability
$$
 \frac1n\sum_{u_a>\epsilon}u_a
     \le\frac{Q}{n\epsilon}.
$$
As $H$ is binomial, $\mathbb E\epsilon^{-H}\le
\exp((\epsilon^{-1}-1)Q/\epsilon)$. For any fixed $r>0$ take
an integer $h\ge 2r$. By a final Cauchy–Schwarz inequality,
$$
 \mathbb E M^r\le \mathbb E M^{h/2}
 \le(\mathbb E[M^h\epsilon^H]\ \mathbb E\epsilon^{-H})^{1/2}
 \le e^{C_{d,r,\alpha}Q}.
 \tag{11}
$$
In particular the argument never conditions the whole sample on
avoiding heavy cells, which could be an event of very small or
even zero probability.

## 6. The second sampling model and remaining inequalities

For Bernoulli sampling condition on $K$, the number of selected
positions. The upper bound on $\mathbb E M^{-r}$ holds on
$\alpha n\le K\le(1-\alpha)n$ uniformly for fixed
$\alpha<\min(p,1-p)$. Off this range the contribution is at
most $e^{-b n}$ for some $b>0$ and all large $n$ by the
binomial tail. Thus
$\mathbb E M^{-r}\le e^{-aQ}+e^{-bn}$ for some $a>0$. Reduce
$a$ if necessary so $a<b/2$. Because
$n^{2-d}\le Q\le n$, for all sufficiently large $n$ this is
at most $e^{-aQ/2}$: the relative extra term
$e^{aQ-bn}\le e^{-bn/2}$ is at most $aQ/2$.

For the positive moments choose $\alpha$ small enough in terms of
$p,r$. Since $M\le\binom nK$, the contribution outside the middle
range is bounded by
$$
 (n+1)\exp\!\left(n
   \sup_{x\in[0,\alpha]\cup[1-\alpha,1]}
   \big((r+1)H_2(x)+x\log p+(1-x)\log(1-p)\big)\right),
$$
where $H_2(x)=-x\log x-(1-x)\log(1-x)$ with $0\log0=0$.
This follows from the binomial theorem with parameter $x=K/n$.
The supremum is negative by continuity at the two endpoints.
The middle-range bound (11) and $Q\ge n^{2-d}$ therefore give
$\mathbb E M^r\le e^{C Q}$ after increasing $C$.

For either sampling rule, Cauchy–Schwarz gives
$\mathbb E M^r\cdot\mathbb E M^{-r}\ge1$, completing the two
bounds for $M$. Conditional Jensen gives
$\mathbb E L^{-r}\le\mathbb E M^r$, and ordinary Jensen yields
$\mathbb E L^{-r}\ge(\mathbb E M^{-1})^{-r}$. Finally
$\mathbb E L^r\ge1/\mathbb E L^{-r}$; its upper bound follows
from $\mathbb E L^r\le(\mathbb E L)^{\min(r,1)}$ and the case
$r=1$ of the negative moment bound for $M$. This proves (2).

## 7. Fixed laws and scope

For a fixed planar permuton of density $f\in L^2$, cell averaging
gives $Q_n\le\int f^2$ by Cauchy–Schwarz. The theorem thus gives
uniform integrability of every fixed real power of multiplicity
and normalized score, using one higher absolute moment of the
appropriate sign. In particular the distributional limits in
the companion *Distinct patterns of permuton samples: an energy
dichotomy* imply convergence of **all real moments** in this
case. For example, for fixed real $s$,
$$
 \lim_{n\to\infty}\mathbb E M^s
    =\exp\!\left(4\|f\|_2^2\frac{1-p}{p}(2^s-1)\right).
$$
Here $k/n\to p$ or the inclusion probability is fixed at $p$.
This consequence uses the companion's weak limit, not conversely.

In any fixed dimension $d\ge3$, a fixed $L^2$ density satisfies
$n^{2-d}\le Q_n\le n^{2-d}\int f^2$. Consequently
$1-\mathbb E L\asymp n^{2-d}$. More generally, if the support
meets at most $C n^\sigma$ grid cells, then
$Q_n\ge n^{2-\sigma}/C$. Thus if $\sigma<2$ the normalized
mean decays at least as fast as $\exp(-c n^{2-\sigma})$.
Neither an exact leading constant nor a universal limit law for
measures varying with $n$ is asserted. The restrictions on mask
size are material; the theorem does not describe arbitrary sparse
layers, nor the number of patterns in a deterministic extremizer.

The common setting is described in [Borga and Lin, *High-dimensional
permutons*](https://arxiv.org/abs/2412.19730) and
[Borga, Féray and Winkler, *Permutons*](https://arxiv.org/abs/2611.12104).
The earlier [uniform-host theorem](https://github.com/blakestone-x/math/blob/e8d8dad777eb1eac69571bc30386680cc2876619/Random-Permutation-Patterns/mean-variance-and-limit-law-1619/theorem.md)
concerns dimension two with independent coordinates. This proof
uses ideas of the companion papers on weighted multiplicities
(colored partial maps) and permuton energy (anchored orders and
isolated cells); Sections 1–6 are self-contained. The weak cell
ordering, damping and weighted exposure arguments are needed
here to cover arbitrary within-cell dependence. No assertion in
the [withdrawn uniform-pattern preprint](https://arxiv.org/abs/2601.13194)
is used.

Literature check, 2026-12-12: searched for distinct classical
patterns, repeated patterns, multidimensional permutations,
permutons, sampling entropy and rank-pair distances. No equivalent
two-sided finite-grid estimate was located in this check. This
is not a priority claim.

Run `python3 -I -B verify.py` with assertions enabled and compare
[the output](replay.txt) for small exact diagnostics. None of
the asymptotic conclusions depend on the experiments.
