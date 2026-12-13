# The minimum maximum matching and minimum cover to within an additive constant

For $n$ distinct sites in the plane take the graph of two different distances, each realized by more than $n$ unordered pairs. Write $m$ for the size of a **maximum** matching and $T$ for the minimum vertex cover size. As in [2125](../two-rich-distance-union-matching-2125/theorem.md), we minimize these parameters over choices of the set and the two distances.

**Theorem.** Every such graph with $m\ge11$ satisfies
$$
                          n\le4m^2-6m-4 .                      \tag{1}
$$
For every integer $n\ge16\,000\,000$ there is such a graph with
$$
                     m\le T\le\left\lceil\sqrt n/2+64\right\rceil .
                                                                    \tag{2}
$$
In particular both minima are $\sqrt n/2+\Theta(1)$, with the additive terms positive and bounded for all sufficiently large $n$. This does not identify the exact optimum. The matching here is not an arbitrary inclusion-maximal matching.

The upper construction uses only bounded-size rigid blocks; unlike detached auxiliary panels with a growing number of sites, the blocks supply the needed extra incidences **among the very pins that cover all edges**.

## 1. Lower bound

For any vertex cover $V$ of size $t$ let $U$ be its independent complement, and write $d(X)$ for the number of neighbors of $X$ in $V$. Every pair of pins in $V$ has at most eight common neighbors anywhere by the four radius assignments and circle intersection. Hence
$$
           \sum_{X\in U\cup V}\binom{d(X)}2\le 8\binom t2 .
$$
For integers $d\ge0$, $\binom d2\ge2d-3$ since the difference is $(d-2)(d-3)/2$, and also $\binom d2\ge d-1$. Apply the first on $U$ and the second on $V$. Writing $E$ for the total number of edges, this gives
$$
          4t(t-1)\ge 2E-3(n-t)-t\ge n+4+2t,
          \quad\text{so}\quad n\le4t^2-6t-4.                 \tag{3}
$$

For a maximum matching choose one pin per edge, the endpoint with more neighbors in the unmatched set $U$, breaking ties arbitrarily. Let $V$ be the $m$ pins and $W$ their matched partners. If $B$ pins have at most one neighbor in $U$, then the partners of the other pins have no neighbors in $U$ and are independent: otherwise either one matched edge could be replaced by two disjoint edges, or two matched edges by an edge between the partners and two edges to distinct unmatched neighbors. Thus for $B=0$ the pins form a cover, and (3) suffices.

For $1\le B\le m$ use the slack estimate of [2128 §1](../two-rich-distance-matching-stability-2128/theorem.md), (3) and the first inequality in (4) there. In its notation $D$ is the total deficit from eight common neighbors in $U$ per pin pair, and $Q\ge0$. Consequently
$$
 \begin{aligned}
 4m(m-1)-n-2
   &\ge D/2+Q-mB\\
   &\ge \tfrac72 B\left(m-\tfrac{B+1}{2}\right)-mB .
 \end{aligned}
$$
This concave quadratic in $B$ has minimum at an endpoint. There it is either $(5m-7)/2$ or $m(3m-7)/4$, both at least $2m+2$ for $m\ge11$. This gives (1). The general lower bounds in 2125 already ensure $m\to\infty$ as $n\to\infty$; in particular (1) gives $m\ge\sqrt n/2+3/4$ by completing the square.

## 2. Dense blocks

For the upper bound set
$$
      t=\lceil\sqrt n/2+64\rceil,\qquad t=126k+l,\quad 0\le l<126.
$$
There will be $t$ pins distributed across $k$ rigid blocks of size 126 and $l$ singleton blocks. The two lengths are $1$ and $1+\epsilon$ for a sufficiently small $\epsilon>0$ to be chosen.

First work at $\epsilon=0$. Choose eight unit vectors within $.001$ of $e=(1,0)$ with all subset sums distinct. This is possible by adding vectors one at a time: at each step just finitely many differences of old sums are forbidden. Mark four vectors with each of two colors. Take the subset sums of sizes three and four, translating by $-3e$. Thus one block consists of $56+70=126$ distinct sites in two small disks near $0,e$. For positive $\epsilon$ multiply the four second-color vectors by $1+\epsilon$ before taking the sums. Each block then supplies at least
$$
                           4\binom73=140
$$
edges of each length, by adding a vector of that color to a triple not already containing it. All these Boolean edges are distinct since the sites remain distinct for small $\epsilon$.

Start with copies of this block and singletons initially at $0$. At $\epsilon=0$ translate each by less than $.001$ so all pins are distinct, avoiding finitely many forbidden translations at each step. Every pin pair is then less than $1.1$ apart.

## 3. All inter-block intersections and no satellite edges

For **each pin pair in different blocks**, use all four assignments of the two radii and both intersections under each assignment. Call these new sites satellites. We verify that one can have all these sites distinct and disjoint from the pin set, with no pair of satellites realizing either length.

At $\epsilon=0$ all defining circles meet transversely, since each defining separation $d$ is strictly between zero and $1.1$. For each ordered choice of the two pins (fix their order once), continue the two intersections by their signs relative to the directed line of centers. For that same pair the branches of like sign agree at zero, and the opposite signs are separated by $\sqrt{4-d^2}>1.5$. Thus by continuity for sufficiently small $\epsilon>0$ all intersections exist transversely and within each defining pair the like-sign distances are below one and opposite-sign distances above $1+\epsilon$. At positive $\epsilon$ the different assignments on one pair necessarily give distinct sites because distances determine the assignment. Take one such $\epsilon$ valid for the finitely many pin pairs, keeping all pins distinct. We can now independently translate and rotate each whole block in sufficiently small open neighborhoods of the identity while preserving these strict conditions. No uniform size for these neighborhoods or for $\epsilon$ is required.

It remains to avoid certain closed exceptional sets of motions. We give the nonidentity argument explicitly. An excluded equality varying continuously has complement open; if every open product neighborhood admits a perturbation avoiding it, this complement is dense. Finitely many such open dense conditions can be imposed in succession.

* No satellite can equal a defining pin. To exclude equality with a third pin, vary by translation a defining block not containing the third pin, keeping that pin fixed. Equality would force the moving defining pin onto a fixed circle. Thus first impose that no satellite equals **any** pin.
* Fix two different defining pairs, an intersection $Y$ from the first and $Z$ from the second, with the assignments and signs fixed. Let $P$ be a pin of the second pair not in the first pair and let $Q$ be its mate in the second pair. The block of $P$ does not contain $Q$ and contains at most one pin of the first pair. If none, translate this block slightly. If it contains a first-pair pin $A$, rotate the whole block slightly about $A$. These motions keep $Y,Q$ fixed and allow $P$ to move in an open disk or on an open arc of positive radius about $A$, respectively.
* Equality $Z=Y$ would require $P$ on the circle about $Y$ at its assigned radius. This excludes no open disk or arc since $Y\ne A$ in the rotation case. For a prescribed contact $|ZY|\in\{1,1+\epsilon\}$, $Z$ must be one of at most two intersections of circles centered at $Y$ and $Q$, which are distinct. In the rotation case ignore any candidate $Z=A$ since the earlier open conditions already forbid it. For each remaining candidate the required distance from $P$ to that candidate again excludes no open disk or arc: in the arc case the two centers differ, giving at most two forbidden positions. This treats shared pins, shared blocks, and either intersection sign without moving the first pair.

These finite avoidance steps give the asserted assembly. No restriction on excess pin-pin or pin-satellite edges is needed. Every edge meets a pin.

## 4. Padding to the exact order by deletion

For block sizes $s_i$ the number of satellites is
$$
               S=8\sum_{i<j}s_i s_j
                =4(t^2-\sum_i s_i^2)\ge4t^2-504t .
$$
Hence the assembly has at least $4t^2-503t$ sites. This is at least $n$: writing $z=\sqrt n/2\ge2000$ and substituting $z+64$ gives $4z^2+9z-15808\ge n$, and the quadratic increases here. Also $t\le n$, so only satellites need be deleted.

A packet of eight satellites on one pin pair supplies eight pin incidences **per length**: four from the equal assignment at that length and two from each unequal one. Delete full packets and then at most seven further satellites until exactly $n$ sites remain. Ignoring all bonus contacts, the surviving defining incidences at either length are at least $n-t-14$ since the last partial deletion costs at most 14 incidences per length. Internal blocks add $140k$ per length. As $k\ge16$ and $l\le125$,
$$
                    140k-t-14=14k-l-14>0 .
$$
Both lengths are therefore rich, and the $t$ pins still cover the union graph. This proves (2). $\square$
