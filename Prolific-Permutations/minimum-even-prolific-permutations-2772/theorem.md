# From a square to a torus: the exact number of minimum even-$k$ prolific permutations

## Abstract and statement

For $t\ge2$ put $N=2t^2$. A permutation plot in $[1,N-1]^2$ of taxicab breadth at least $2t$ automatically remains $2t$-separated after adjoining the origin and repeating with period $N$ in both directions. This is the extension assertion in [Hughes, Conjecture 6][H]. The issue is the boundary: separation in the original square gives no immediate bound across a seam. Half-open sections of a diamond packing first force a partition by boundary overhangs. Two perpendicular sections settle the ambiguous corners. Finally a first-moment equality locates the holes on the side opposite each overhang. We include a short window proof of the ensuing, previously known, strip classification.

**Theorem.** Let $t\ge2$ be an integer, $N=2t^2$, and let $p_1,\ldots,p_{N-1}$ be a permutation of $1,\ldots,N-1$ satisfying
$$
 |i-j|+|p_i-p_j|\ge 2t \qquad (1\le i<j<N).                 \tag{1}
$$
Set $p_0=0$. Then
$$
 \{(i,p_i):0\le i<N\}+N\mathbb Z^2
$$
has minimum $\ell^1$ distance at least $2t$. Precisely the following permutations satisfy (1):
$$
 p_i\equiv\varepsilon\big(i+2t\,\pi(i\bmod t)\big)\pmod N,\qquad
 \varepsilon\in\{-1,1\},                                   \tag{2}
$$
where $\pi$ permutes $0,\ldots,t-1$ and fixes $0$. All choices are distinct.

A permutation is $k$-prolific if all choices of $k$ deleted entries yield different standardized patterns. For $k=2t-2$, [Bevan, Homberger and Tenner, Theorem 2.25 and Corollary 4.3][B] identify this condition with breadth at least $2t$ and the minimum size with $N-1$. Consequently the exact number at that size is
$$
                         2(t-1)!=2(k/2)! .
$$
This counts permutations, not symmetry orbits. It answers the even-$k$ part of [Bevan–Homberger–Tenner, Question 5.2][BQ]. For comparison, [Hughes, Theorem 1][HO] gives the odd-$k$ answer: two permutations $p_i\equiv\pm(k+2)i$ modulo one more than the minimum size, with a single sign throughout. That prior odd result is not used below. The strip construction, its torus-separated converse and the small even counts through $k=8$ are prior work [H, Theorem 2 and Propositions 4–5][H]. Our target is automatic extension, not a new lower bound. The argument builds on the boundary-tent approach in [H, §2][H] for odd $k$, using continuous diamonds for even $k$.

## 1. A half-open count forces all overhang supports

Work first only with the $N-1$ original centers. Place a closed taxicab diamond of radius $t$ about each. Their interiors are disjoint by (1). Use the square $Q=[0,N]^2$, the central interval $C=[t,N-t]$, and write $z_+=\max(z,0)$.

For real $x$ the vertical sections of positive length are intervals centered at $p_i$ of half-length
$$
 h_i(x)=(t-|x-i|)_+.
$$
We ignore point sections when counting lengths. At every $x\in C$ the lengths sum to $N$: indeed extending the indices to all integers adds only zeros, and $\sum_{i\in\mathbb Z}(t-|x-i|)_+=t^2$ at integers and by linear interpolation between them.

Now take **integer** $x\in C$. Use the half-open sections $[p_i-h_i,p_i+h_i)$, with integer endpoints. They are disjoint, even at a tangency, and contain exactly $N$ integer ordinates altogether. At least one ordinate is outside $1,\ldots,N-1$. For a center with $p_i=j$ the bottom event is $p_i-h_i\le0$; its support on the entire integer line is $|x-i|\le t-j$, $1\le j\le t$. For a center with $p_i=N-j$ the top event is $p_i+h_i>N$; its support is $|x-i|<t-j$, $1\le j<t$. No other events are possible. Their total cardinality with repetitions is
$$
 \sum_{j=1}^t(2(t-j)+1)+\sum_{j=1}^{t-1}(2(t-j)-1)
 =t^2+(t-1)^2=N-2t+1=|C\cap\mathbb Z|.
$$
Thus these integer supports are disjoint and partition $C\cap\mathbb Z$. Using $(p_i-h_i,p_i+h_i]$ instead gives the same conclusion with top and bottom interchanged. In particular **every closed support** $[i-(t-j),i+(t-j)]$ for either side, $1\le j\le t$, lies in $C$, since its integer endpoints do. Applying this also after transposing the plot shows that every center is at distance at least $2t$ from every corner of $Q$: at $(0,0)$ use $i\ge 2t-j$ if $p_i=j\le t$, transpose if $i\le t$, and otherwise both coordinates exceed $t$.

A positive real overhang past the bottom or top occurs on the open interval
$$
 |x-i|<t-j,\qquad 1\le j<t,
$$
and has height $t-j-|x-i|$. These open intervals are pairwise disjoint. On one side the center separation is $|i-i'|\ge 2t-|j-j'|>(t-j)+(t-j')$. For opposite sides, two intersecting open intervals with integer endpoints and positive integer radii would put an integer of the **closed** bottom interval in the **open** top interval: clamp the top center to the closed bottom interval. This contradicts the first half-open count. The total length is $4\sum_{j=1}^{t-1}(t-j)=N-2t$. The open intervals therefore cover $C$ except for finitely many endpoints. In particular no positive overhang occurs at $x=t,N-t$ or outside $C$.

For $x\in C$ let $g(x)$ be the positive overhang height, or zero if absent. Before clipping, section lengths sum to $N$ and have no positive-length overlap. Thus within $[0,N]$ the total length of the uncovered portion, or **holes**, of this column is $g(x)$. In particular the sections at $x=t,N-t$ cover $[0,N]$ fully, since a finite union of closed intervals leaving zero length uncovered cannot miss a point of that interval. All these assertions hold also with rows and columns exchanged.

## 2. Two sections settle the corners

In the corner square $[0,t]^2$ the holes, up to sets of area zero, are exactly the triangle
$$
                           x+y<t.                          \tag{3}
$$
All four versions follow by reflecting coordinates in the midlines of $Q$.

Every center has coordinate sum at least $2t$, so this triangle is uncovered. If $(t,t)$ is a center, its diamond covers the rest. Suppose it is not. The full section at $x=t$ covers $(t,0)$, and a center $(i,j)$ doing so must satisfy $|i-t|+j\le t$ and $i+j\ge2t$. Thus it is $A=(t+a,t-a)$ for $1\le a<t$. The full section at $y=t$ similarly gives a center $B=(t-b,t+b)$ with $1\le b<t$. By (1), $a+b\ge t$.

These are the only centers in $(0,2t)^2$. Indeed the southwest closed quadrant relative to $(t,t)$ there is excluded by the sum bound and the absent center. Any other point there with $i\ge t,\ j\le t$ would be at distance strictly less than $2t$ from $A$; likewise for $i\le t,\ j\ge t$ and $B$. In the remaining case write $(i,j)=(t+c,t+d)$ with $0<c,d<t$. If $c\ge a$ its distance to $A$ is $c+d<2t$, and if $d\ge b$ the same is true for $B$. Otherwise separation from both gives
$$
 d-c\ge2(t-a),\qquad c-d\ge2(t-b),
$$
an impossibility.

At $x=t$, on $0<y<t$, no outside center can cover an interval of positive length: $i=2t$ can only touch at a point, $i>2t$ is too far, and $j\ge2t$ cannot reach. Here $A$ covers up to $2(t-a)$ and $B$ starts at $2b$ (intersect these ranges with the section). If $a+b>t$ and $a>t/2$, this leaves an open interval of positive length unfilled apart from possible point contacts. If $a+b>t$ and $a\le t/2$, then $b>t/2$ and the same contradiction follows at $y=t$. Thus $a+b=t$, including the smallest case $t=2$.

Inside $[0,t]^2$ above $x+y=t$, the diamond of $A$ covers precisely the side $x-y\ge2a-t$ and that of $B$ the side $x-y\le t-2b$. These thresholds agree. This proves (3).

## 3. The opposite-side moment identity

Write $H$ for the holes in $Q$, and $H_x$ for their vertical section in a central column $x\in C$. We have $|H_x|=g(x)$, using length for one-dimensional sets. We claim that for almost every such $x$ with $g(x)>0$, all the holes are concentrated at the edge **opposite** the overhang, to depth exactly $g(x)$, up to a null set.

First compute the hole lengths in a side row $0<y<t$. There is no horizontal overhang there by §1. Compared with the full horizontal section sum $N$ for hypothetical centers on every integer row, the missing rows $0,-1,-2,\ldots$ give precisely
$$
                 2\sum_{a=0}^{t-1}(t-y-a)_+
$$
of holes; the missing rows $N,N+1,\ldots$ give none. By (3) the two corners use $2(t-y)$ of this length. Hence the part of the row in central columns has hole length
$$
                   2\sum_{b=1}^{t-1}(b-y)_+.              \tag{4}
$$
The same holds at row $N-y$. On the other hand, among central columns the set $\{x:g(x)>y\}$ has length $4\sum_{b=1}^{t-1}(b-y)_+$, from the two tents of each height $b$.

Let $w(z)=\min(z,N-z)$ and put $F_x(y)=|\{z\in H_x:w(z)<y\}|$. For $0<y<t$ we have
$$
                         F_x(y)\le\min(y,g(x)).
$$
Indeed if $y\le g(x)$ the boundary strip of depth $y$ on the overhanging side is covered by that very diamond (its center lies inside $Q$ and its section reaches $g(x)$ beyond the edge). Only the opposite strip can contribute. If $y>g(x)$ use the total hole length. Yet (4), its reflection, and integration in the two orders give
$$
 \int_C F_x(y)\,dx
 =\int_0^y4\sum_{b=1}^{t-1}(b-u)_+\,du
 =\int_C\min(y,g(x))\,dx.                                  \tag{5}
$$
Thus the bound is saturated almost everywhere for each fixed $y$. Take all rational $y\in(0,t)$ simultaneously outside a single null set of columns. For any remaining $x$ with $g(x)>0$, let these rational depths increase to $g(x)$. The entire opposite strip of depth $g(x)$ consists of holes up to length zero, accounting for all of $H_x$. If $g(x)=0$ there are no positive-length holes to locate. This proves the claim. Equation (5) is a family of truncated first-moment equalities; there is no assumption of a priori alignment of the two seams.

## 4. Periodization

For almost every central column, translate its overhanging diamond by $(0,-N)$ for a top overhang or $(0,N)$ for a bottom one. The translated section covers the opposite strip just identified. This is a statement about available translates: we include *all* period translates of each diamond. It follows by integration that the central columns are covered up to area zero. The central rows are covered in exactly the same manner by horizontal translates. The four corner triangles are covered by the origin diamond and its translates. Hence the periodic family from the $N$ centers, including $(0,0)$, covers $Q$ almost everywhere.

The integral over $Q$ of its covering multiplicity is $N\cdot 2t^2=N^2$, the area of $Q$, by summing translates of each diamond over a fundamental square. Multiplicity is therefore one almost everywhere. Two distinct centers of the periodic family at distance below $2t$ would give an open overlap, of positive area modulo the period, impossible. This proves the asserted automatic torus separation.

## 5. Counting by consecutive windows

For completeness we derive (2) directly, without using a tiling-classification theorem. Write $\|z\|_N$ for cyclic distance to zero modulo $N$. The preceding result implies
$$
                   |i-j|+\|p_i-p_j\|_N\ge2t
                   \qquad(0\le i<j<N).
$$
Take any $2t$ consecutive indices and relabel them $0,\ldots,2t-1$ locally. Read them in cyclic order of their positions $p_i$. A directed gap for adjacent labels $a,b$ is at least $2t-|a-b|$. The cyclic total variation of the labels is at most $\sum_{j=1}^{2t-1}2\min(j,2t-j)=2t^2$, by counting crossings of each cut after the $j$ smallest labels. Thus the sum of the gap lower bounds is at least $(2t)^2-2t^2=N$. Since the gaps sum to $N$, every gap and every cut bound is sharp. In particular the two halves alternate.

The neighbors $a,b$ of label $0$ are both at least $t$. Their directed gap via $0$ has length $4t-a-b\ge2t-|a-b|$, so $\min(a,b)\le t$. Thus one neighbor is $t$, with gap $t$. Reversing labels also pairs the largest label with the label $t$ below it. Sliding the window gives
$$
                       p_{i+t}=p_i\pm t\pmod N
                       \qquad(0\le i<N-t).
$$
Indeed the smallest-end argument covers $0\le i\le N-2t$ and the largest-end argument covers $t-1\le i<N-t$.

Along a residue chain modulo $t$ the sign cannot change, by injectivity. If two residues $0\le i<j<t$ have opposite signs, the $t$ differences $p_{j+at}-p_{i+at}$ for $0\le a<t$ are equally spaced by $2t$ on the circle. One has cyclic norm at most $t$, although all must have norm at least $2t-(j-i)>t$. Reflect positions if necessary so all steps are positive.

For $0\le i<j<t$ let $\delta=j-i$ and take $q=p_j-p_i\bmod N$ in $[0,N)$. We have $2t-\delta\le q\le N-2t+\delta$, so $q>t$. Comparing $j$ with $i+t$ gives $\|q-t\|_N\ge t+\delta$. Hence $2t\le q-\delta\le N-2t$. The $t$ residues $p_j-j$, $0\le j<t$, are pairwise separated by at least $2t$ on a circle of length $2t^2$. They are therefore equally spaced and include zero. Extending along the chains proves (2).

Conversely the right side of (2) is a permutation: for positive sign it fills each residue class modulo $t$ exactly once as a chain of step $t$, and reflection preserves bijectivity. Compare two indices with a forward cyclic difference $0<\delta<2t$. If $\delta=t$ their cyclic position distance is $t$. Otherwise the change of the $\pi$ term is a nonzero multiple of $2t$ modulo $N$, of cyclic norm at least $2t$ before adding $\delta$. Thus the cyclic position distance is at least $2t-\delta$. This proves the converse even for cyclic differences on both axes. The sign is read from $p_t$, then $\pi$ from the first $t$ positions, giving the stated count. $\square$

## Scope and checks

This is an analytic argument, not a finite inference or a formal proof. The accompanying [checker](verify.py) tests the formulas and boundary mechanisms; [sources and reproduction](sources.md) record the comparison with earlier work. This concerns the minimum-size even-$k$ problem, not the number of all longer prolific permutations or a greedy insertion trajectory.

[H]: https://mathdiscoveries.org/static/papers/minimal-prolific-permutations/2026-12-07-v5/minimal-prolific-permutations-2026-12-07-v5-paper.pdf#page=5
[B]: https://arxiv.org/pdf/1608.06931
[BQ]: https://arxiv.org/pdf/1608.06931#page=18
[HO]: https://mathdiscoveries.org/static/papers/minimal-prolific-permutations/2026-12-07-v5/minimal-prolific-permutations-2026-12-07-v5-paper.pdf#page=2
