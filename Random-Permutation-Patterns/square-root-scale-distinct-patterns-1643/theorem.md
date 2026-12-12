# Distinct permutation patterns above the square-root scale

## 1. Statement

Let $P_{n,k}$ count the distinct patterns, i.e. relative order types,
of arbitrary length-$k$ subsequences of a uniform random permutation
of length $n$. Write $m=n-k$ and
$$
 A_{n,k}=\mathbb E\left[P_{n,k}/\binom nk\right].
$$

**Theorem.** For some absolute constants $c,C>0$ and $k_0$, if
$k\ge k_0$ and $0\le m\le c k^2$, then
$$
 \left|\log A_{n,k}+\frac{2m}{k}\right|
    \le C\left(\frac{m}{k^2}+\frac{m^2}{k^3}\right).
 \tag{1}
$$
Thus throughout $\sqrt n\ll k$ in the sense $k/\sqrt n\to\infty$,
$$
 A_{n,k}=\exp\!\left(-(2+o(1))\frac{n-k}{k}\right).
$$
If $k/n^{2/3}\to\infty$, then
$A_{n,k}\sim\exp(-2(n-k)/k)$. This latter ratio conclusion is
not inferred from (1) closer to the square-root scale. The
theorem concerns the **mean**, not concentration over hosts.

The issue when $k/n\to0$ is that the target probability may be
exponentially small in $n/k$. An additive error from an
unconditional union bound is then inadequate. We count only
connected earlier alternatives and condition on the selected
points to apply a local avoidance argument.

Use $n$ labeled points with independent uniform coordinates on
the unit square. Sorting their second-coordinate ranks by first
coordinate gives a uniform permutation. A fixed set $X$ of $k$
labels has a uniform position set independent of the permutation
by exchangeability. Every occurrence of its pattern corresponds
to an injection from $X$ to the labels increasing in both
coordinate orders: the position matching is forced. Each pattern
has just one lexicographically first increasing list of positions,
so $A_{n,k}$ is precisely the probability that the sampled set
is this first occurrence.

## 2. Earlier single replacements and the upper bound

Write $u_1<\cdots<u_k$ for the selected first coordinates,
$v_1<\cdots<v_k$ for the sorted second coordinates, and $\sigma_i$
for the second-coordinate rank at $u_i$. Adjoin endpoints 0 and 1
in each order. An omitted point replaces just the selected point
at $u_i$ by an earlier position precisely in the rectangle
$$
 (u_{i-1},u_i)\times(v_{\sigma_i-1},v_{\sigma_i+1}).
$$
The rectangles have disjoint first-coordinate interiors. Let $Z$
be their total area. Given the selected points, the probability of
no earlier single replacement is $(1-Z)^m$.

Each vector of $k+1$ spacings is uniform on the simplex,
independently of the other and of $\sigma$, by sorting continuous
uniform samples. Equivalently take independent rate-one exponential
variables $X_1,\ldots,X_{k+1},Y_1,\ldots,Y_{k+1}$ and normalize
each vector by its sum $S,T$ respectively. Indeed changing
variables from either vector to its normalized coordinates and
sum $s$ gives joint density proportional to $s^ke^{-s}$, constant
in the simplex coordinates. Permute the first $k$ first-coordinate
spacings by rank $\sigma_i$, which preserves their law. We obtain
$$
 Z=\frac{\sum_{i=1}^k X_i(Y_i+Y_{i+1})}{S T}
$$
in this representation, independently of $S,T$. Write
$V_i=X_i(Y_i+Y_{i+1})$, so $\mathbb E V_i=2$ and
$\mathbb E V_i^2=12$. It follows that
$$
 \mathbb E Z=\frac{2k}{(k+1)^2},\qquad
 \mathbb E Z^2\le\frac{12k^2}{(k+1)^4},
 \tag{2}
$$
using $(\sum V_i)^2\le k\sum V_i^2$ and
$\mathbb E (S T)^2\ge(k+1)^4$.

Put $\theta=m/(k+1)^2$. Since $\mathbb E(S T\mid Z)=(k+1)^2$,
conditional Jensen gives
$$
 A_{n,k}\le\mathbb E(1-Z)^m
  \le\mathbb E e^{-m Z}
  \le \mathbb E e^{-\theta\sum_i V_i}.
$$
Within each parity of $i$ the $V_i$ are independent. Apply
Cauchy–Schwarz between the parities and use
$e^{-x}\le1-x+x^2/2$ for $x\ge0$ to get
$$
 \mathbb E e^{-\theta\sum_i V_i}
   \le(\mathbb E e^{-2\theta V_1})^{k/2}
   \le\exp(-2k\theta+12k\theta^2).
 \tag{3}
$$
This proves the upper side of (1).

## 3. Connected alternatives

For a nonidentity successful injection remove its $F=k-a$
fixed labels and all unused omitted labels. The remaining graph
consists of $s$ nontrivial directed paths of total length $a$,
with $s$ distinct terminal labels outside $X$ and $a$ moving
domain labels, so $1\le s\le a\le k$. Indeed nontrivial cycles
are impossible since all moves around a cycle would have the
same strict direction in one order. No arrow can cross a fixed
label in either order by comparison with that label. Therefore
each path lies in a single gap of the fixed labels in each order,
counting exterior gaps.

In each order call the occupied gaps **runs** and let their
counts be $v,w$ respectively. Use a bipartite multigraph with a
vertex for each run and an edge for each path, joining the two
runs containing that path. Call a map connected when this graph
is connected. In that case $v+w\le s+1$.

**Reduction.** If there is an earlier occurrence, there is a
connected earlier map. In fact keep only the paths in the graph
component containing the first changed position, restoring all
other domain points to fixed points. This still gives an injection,
since different paths have disjoint vertices. In both orders every
retained path lies in a different fixed-point gap from every
discarded path; all comparisons with newly restored points are
preserved. The first change still goes left. No retained run is
split by the restored points, so the remaining map is connected.

**Counting bound.** For $m>0$ let $N_{a,s}$ count all successful
connected maps of parameters $a,s$, whether earlier or later.
For an absolute constant $K$,
$$
 \mathbb E N_{a,s}
 \ \le\ K^a\frac{m}{k}
          \left(\frac{m}{k^2}\right)^{s-1}k^{s-a}.
 \tag{4}
$$

There are exactly
$(k)_{\underline a}\binom ms\binom{a-1}{s-1}$ candidate maps:
select and canonically order the terminals and attach to them
the nonempty pieces of an ordered list of $a$ distinct domain
labels. Here $(k)_{\underline a}=k(k-1)\cdots(k-a+1)$.
For a fixed map, the one-order success probability with exactly
$v$ occupied gaps is bounded by
$$
 3^{a+s}\frac{(F+s)!}{(k+s)!}\,\tau_v,\qquad
 \tau_v=\frac{\binom{F+1}v\binom{s-1}{v-1}}{\binom{F+s}s}.
 \tag{5}
$$
To see this, order the fixed labels in $F!$ ways and prescribe
counts $s_i$ of paths in their $F+1$ gaps, summing to $s$ with
exactly $v$ positive counts. There are
$\binom{F+1}v\binom{s-1}{v-1}$ choices. Assign the distinct
paths to gaps in $s!/\prod s_i!$ ways. A word on the ordered
path slots recording domain only, image only or both determines
the arrows by rank: the $j$-th domain slot must map to the
$j$-th image slot. For each word, the labeling within gap $i$
has at most $s_i!$ choices, since matching its directed paths
to the assigned paths determines all vertices. This gives at
most $3^{a+s}s!$ arrangements for any fixed count vector after
ordering the fixed labels. Divide by $(k+s)!$ for (5).

Now $\binom{F+1}v\le\binom{F+v}v$, so
$$
 \tau_v\le 2^s\frac{(s)_{\underline{s-v}}}{(F+s)_{\underline{s-v}}}
       \le 2^s\left(\frac{s}{F+s}\right)^{s-v}.
$$
The same bound holds for $w$. Summing the two independent order
bounds only over $v+w\le s+1$ gives the extra factor
$$
 \sum_{v+w\le s+1}\tau_v\tau_w
 \le s^2 4^s\left(\frac{s}{F+s}\right)^{s-1}
 \le K_0^a\left(\frac{s}{k}\right)^{s-1},
$$
since $(k/(F+s))^{s-1}\le e^{a-s}$. This saving of $s-1$
powers is why we count connected maps rather than arbitrary
collections of independent alternatives.

Multiply by the candidate count. Using
$(k+s)_{\underline a}\ge(k)_{\underline a}\ge(k/e)^a$
and absorbing exponential factors in $K_1^a$ gives
$$
 \mathbb E N_{a,s}
  \le K_1^a\frac{m^s}{s!\,k^a}\left(\frac{s}{k}\right)^{s-1}.
$$
As $s^{s-1}/s!\le e^s$, this is (4). The factorial inequalities
follow from the geometric mean of the largest $a$ factors of $k!$
being at least $(k!)^{1/k}\ge k/e$.

For $k$ sufficiently large and $m/k^2$ sufficiently small, (4)
implies
$$
 \sum_{\substack{a\ge s\ge1\\(a,s)\ne(1,1)}}
     s2^s\,\mathbb E N_{a,s}
   \le C\left(\frac{m}{k^2}+\frac{m^2}{k^3}\right)=:C E_0 .
 \tag{6}
$$
Indeed, put $j=a-s$; after factoring out $m/k$ the two ratios
in the summation are $K/k$ for $j$ and $2Km/k^2$ for $s-1$,
with only a factor proportional to $s$ left. Both can be
taken below $1/2$, and the constant term $j=0,s=1$ is omitted.

## 4. A conditional avoidance estimate

The case $m=0$ is immediate. Given the selected point locations,
for each nonempty subset $Y$ of the $m$ omitted labels let $B_Y$
be the event that some **earlier connected** map uses exactly
$Y$ as its outside labels. Write $p_s$ for its conditional
probability when $|Y|=s$, the same for all $Y$ of that size.
The only remaining independent random variables on which $B_Y$
depends are the coordinates of the labels of $Y$. In particular
it is independent of the family of events indexed by sets disjoint
from $Y$, jointly. The reduction in Section 3 says the desired
event is exactly avoidance of all $B_Y$.

Write $a_s=\binom ms p_s$, taking impossible sizes to have
probability zero. Here $p_1\ge Z$ because every earlier single
replacement is connected. Define
$$
 B=m(p_1-Z)+\sum_{s\ge2}s2^s a_s,\qquad
 R=\frac{2a_1+\sum_{s\ge2}s2^s a_s}{m}.
$$
By (6), $\mathbb E B\le C E_0$: every witness to $p_1-Z$
requires more than one arrow, and every other event counted
has at least two outside labels. Also $B/m\le R\le2Z+2B/m$,
so $\mathbb E R=O(1/k)$ in the range of the theorem by (2).
All these expectations average over the selected points.

We first treat $m\ge k$. Let $G$ be the event $R\le1/4$; then
$\Pr(G)\ge1-O(1/k)$. On $G$ assign weights
$$
 t_Y=
 \begin{cases}
  (1+4R)p_1,&|Y|=1,\\
  2^{|Y|}p_{|Y|},&|Y|\ge2.
 \end{cases}
$$
The sum of weights of sets containing any given omitted label is
at most $R$, since $1+4R\le2$ and
$\binom{m-1}{s-1}=(s/m)\binom ms$. In particular every weight
is at most $1/4$. Calling two different sets neighbors when they
intersect, we have
$$
 t_Y\prod_{Z'\sim Y}(1-t_{Z'})
 \ge t_Y e^{-2|Y|R}\ge p_{|Y|}.
 \tag{7}
$$
The first inequality uses $\log(1-t)\ge-2t$ here. For a singleton
the second follows from $\log(1+4R)\ge2R$ on $[0,1/4]$; for
the other sizes use $\log2>1/2$.

For clarity, (7) implies that the conditional avoidance probability
is at least $\prod_Y(1-t_Y)$ by the asymmetric local lemma. Indeed,
induct on the size of a list of other events already avoided to
bound the conditional chance of $B_Y$ by $t_Y$. Split the list
into nonneighbors and neighbors of $Y$. Given avoidance of the
nonneighbors alone the probability is still $p_{|Y|}$. If there
are any neighbors in the list, divide this upper bound by the
conditional chance of avoiding those neighbors given avoidance
of the nonneighbors. Successively applying the induction hypothesis
bounds that denominator below by the product of their $1-t$
factors, which suffices by (7). All conditioning events are positive
by the same induction, starting with the empty list. Multiplication
of the successive avoidance bounds proves the claim.

The singleton weights are chosen close to their probabilities to
preserve the leading constant. In detail,
$$
 \sum_Y t_Y\le mZ+B+4R a_1\le mZ+B+2mR^2,\qquad
 \sum_Y t_Y^2\le R\sum_Y t_Y\le mR^2.
$$
Since $\log(1-t)\ge-t-t^2$ for $0\le t\le1/4$, the conditional
probability of being first on $G$ is at least
$\exp(-mZ-B-3mR^2)$. Moreover on $G$,
$$
 mR^2\le8mZ^2+8B^2/m\le8mZ^2+2B.
$$
By (2) and (6), $\mathbb E[{\bf1}_G mR^2]=O(E_0)$.
Jensen conditional on $G$ now gives
$$
 \log A_{n,k}
 \ge\log\Pr(G)-\frac{m\,\mathbb E Z+O(E_0)}{\Pr(G)}
 \ge -2m/k-O(E_0).
$$
Here $\log\Pr(G)\ge-O(1/k)$ and $1/\Pr(G)=1+O(1/k)$;
$m\ge k$ ensures $1/k\le E_0$.

For $0<m<k$, the probability of any nonsingle connected witness
is at most $O(E_0)$ by (6). Subtracting from the single-replacement
avoidance probability and using Jensen,
$$
 A_{n,k}\ge(1-\mathbb E Z)^m-O(E_0).
$$
The first term is bounded away from zero for large $k$ and
equals $\exp(-2m/k+O(m/k^2))$ by (2). Taking logarithms gives
the same lower bound, finishing (1). $\square$

## 5. Interpretation and scope

For example, if $k\sim n^\beta$ with $1/2<\beta<1$, the
expected fraction of distinct patterns has logarithm
$-(2+o(1))n^{1-\beta}$. The result need not make the absolute
number of patterns small: the denominator is $\binom nk$,
not $k!$. In particular
$$
 \Pr\{\text{an independent uniform length-}k
       \text{ pattern occurs in the host}\}
   =\frac{\binom nk}{k!}A_{n,k}.
$$
This is not the probability that **every** pattern occurs.
For the universality problem in the quadratic regime see
[He and Kwan](https://arxiv.org/abs/1911.12878) and the
[Chen and Wang preprint](https://arxiv.org/abs/2610.13530).
We have not determined the rate function for fixed positive
$n/k^2$, nor the typical normalized count on a given host.

The method combines the representative and path encodings of
[the uniform-host theorem](https://github.com/blakestone-x/math/blob/e8d8dad777eb1eac69571bc30386680cc2876619/Random-Permutation-Patterns/mean-variance-and-limit-law-1619/theorem.md)
with the connected run idea of the companion *Rare multiplicities
and the first correction to the number of distinct permutation
patterns*. Proportional-mask expansions, including the sharper
first correction there, do not by themselves give (1) uniformly
as $k/n\to0$. The argument above is self-contained, including
the standard local lemma step. For related work see
[Fokuoh's thesis](https://dc.etsu.edu/etd/3461/),
[Blackburn, Homberger and Winkler](https://arxiv.org/abs/1706.01557)
and the questions of [Borrás-Serrano et al., v1 §4](https://arxiv.org/pdf/2601.13194v1#page=20).
The latter [was withdrawn](https://arxiv.org/abs/2601.13194);
none of its bounds are used.

Literature check, 2026-12-12: searches covered random pattern
containment, distinct nonconsecutive patterns, expected numbers
of length-$k$ subpermutations, square-root thresholds and random
universality. No equivalent sparse-layer estimate was located in
this search. No claim of priority is made.

Run `python3 -I -B verify.py` and compare [the exact diagnostics](replay.txt).
No numerical extrapolation enters the proof.
