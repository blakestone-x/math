# The minimum number of facets for bicyclic graphs

**12 December 2026 · AI-assisted proof proposal for review**

For a connected simple graph $G$ write $N(G)$ for the number of facets of its symmetric edge polytope

$$
P_G=\operatorname{conv}\{\pm(e_u-e_v):uv\in E(G)\}.
$$

Braun and Bruegge [1, Definition 1] ask for the extremal facet counts at fixed numbers of vertices and edges. We determine their $\operatorname{minf}(n,n+1)$, the cycle-rank-two column of [OEIS A360409](https://oeis.org/A360409), including every equality case. We also give a minimum formula for any number of parallel paths with arbitrary attached trees.

## Theorem 1

Let $n\ge5$ and $m=n+1$. Let $a,b,c$ be the unique unordered triple of positive integers of the same parity with sum $m$ and largest minus smallest at most two. Then

$$
\operatorname{minf}(n,n+1)
=\sum_{r\in\mathbb Z}
\binom a{(a+r)/2}\binom b{(b+r)/2}\binom c{(c+r)/2}.
$$

A binomial coefficient is zero unless its lower entry is an integer between zero and the upper entry. **The unique minimizer up to isomorphism is the theta graph** with three internally disjoint paths of lengths $a,b,c$ between two vertices.

For $n=4$ the only connected simple graph with five edges is $K_4$ minus one edge, with 12 facets. There is no smaller order in this family.

| Vertices | Path lengths | Minimum |
| ---: | :--- | ---: |
| 4 | 1, 2, 2 | 12 |
| 5 | 2, 2, 2 | 10 |
| 6 | 1, 3, 3 | 18 |
| 7 | 2, 2, 4 | 32 |
| 8 | 3, 3, 3 | 56 |
| 9 | 2, 4, 4 | 104 |

The main difficulty is that changing the total length by one switches the parity of all three optimal path lengths. We compare these consecutive minima by a one-step random walk identity.

## 1. Counting facets

We use the standard facet criterion reviewed in [1]. Fix one vertex label at zero. Count integer labelings of the remaining vertices such that every edge has absolute difference at most one and the edges of absolute difference one, called tight edges, form a connected spanning graph.

Indeed, modulo constant vectors the polar is given by the inequalities $|x_u-x_v|\le1$. Facets of $P_G$ correspond to vertices of this polar in the quotient. A feasible point with disconnected tight graph can be perturbed in both directions by shifting a component away from the root. If the tight graph is connected, the tight equations determine every label from the root, uniquely and integrally. This proves the criterion.

A bridge must be tight and either sign is possible. More generally, at a one-vertex join the counts multiply, since tight connectivity is required on each side and the shared label fixes the relative translation. We therefore work with the normalized count

$$
H(G)=2^{-|E(G)|}N(G),
$$

which is unchanged by adding trees at existing vertices.

For $h\ge0$ let

$$
p_h(r)=2^{-h}\binom h{(h+r)/2},\qquad
Q(l_1,\ldots,l_d)=\sum_{r\in\mathbb Z}\prod_{i=1}^d p_{l_i}(r).
$$

Thus $p_h$ is the distribution of the sum of $h$ independent fair signs, with $p_0$ concentrated at zero. On its parity lattice it is symmetric and decreases with absolute distance from zero, strictly out to the first zero.

Consider $d\ge3$ paths between two distinct terminals, with disjoint interiors and no repeated edge. Write $l_i$ for the lengths in edges. Each path has at most one slack edge of difference zero, since two would isolate a segment. At least one path is entirely tight, since the terminals must be connected. These conditions also suffice for tight connectivity. All paths must realize the same terminal difference $r$. A path is entirely tight if its length has the parity of $r$, and otherwise has one slack edge in any of its $l_i$ positions.

If all lengths have the same parity this gives $H=Q(l_1,\ldots,l_d)$. Otherwise let $O,E$ be the indices of odd and even lengths, respectively. For a set $S$ of indices, $l-\mathbf 1_S$ means decrement the lengths in $S$ by one. The two possible parities of $r$ give

$$
H=U+V,\qquad
U=\left(\prod_{i\in O}\frac{l_i}{2}\right)Q(l-\mathbf 1_O),\qquad
V=\left(\prod_{i\in E}\frac{l_i}{2}\right)Q(l-\mathbf 1_E).
\tag{1}
$$

The factors of two account for the missing sign at a slack edge. Zero lengths inside $Q$ are valid here even when the original graph is simple. In particular (1) gives $H=3/8$ for lengths $1,2,2$.

## 2. Strict balancing, including zero lengths

**Lemma 2.** For $d\ge3$ and nonnegative lengths of a common prescribed parity and fixed total, $Q$ is uniquely minimized up to reordering when the largest and smallest lengths differ by at most two.

**Proof.** Use the centered-row transfer method of [2]. Select two lengths $a\ge b+4$ and replace them by $a-2,b+2$. Put $w=p_a p_b$ and $w'=p_{a-2}p_{b+2}$, with pointwise multiplication. Both have the same positive sum $p_{a+b}(0)$ by convolution and symmetry. On the support of $w'$, which contains the support of $w$,

$$
\frac{w(r)}{w'(r)}
=\frac{a(a-1)}{(b+1)(b+2)}
\frac{(b+2)^2-r^2}{a^2-r^2}.
$$

This ratio strictly decreases with $|r|$. The product $W$ of all remaining rows is nonincreasing in $|r|$ on this parity lattice. Under the probability law proportional to $w'$, the ratio has mean one and positive covariance with $W$. Indeed the covariance is half the expected product of the two function differences at independent samples. The product is nonnegative, and positive at distances $0,2$ in the even case or $1,3$ in the odd case. Both distances have positive probability under $w'$, and $W$ strictly drops between them even if a remaining length is zero or one.

Consequently $\sum wW>\sum w'W$. Iterating strictly decreases the sum of squared lengths until the unique balanced multiset is reached. $\square$

## 3. Consecutive totals for three paths

For $m\ge3$ let $q_m$ be the minimum of $Q$ on triples of nonnegative common-parity lengths summing to $m$. Their parity is forced by $m$. Lemma 2 identifies the minimizing triple.

**Lemma 3.** We have $q_3=q_4=1/4$ and $q_m>q_{m+1}$ for every $m\ge4$.

**Proof.** The first two triples are $(1,1,1)$ and $(0,2,2)$. For $m\ge4$ take a minimizing triple $a,b,c$ with $c$ largest. The triple $a+1,b+1,c-1$ is admissible at total $m+1$. For the averaging operator $Tf(r)=(f(r-1)+f(r+1))/2$ we have $Tp_h=p_{h+1}$. Moving $T$ across a finite sum gives

$$
Q(a,b,c)-Q(a+1,b+1,c-1)
=\sum_r p_{c-1}(r)\big[T(p_ap_b)(r)-(Tp_a)(r)(Tp_b)(r)\big].
$$

The bracket equals

$$
\tfrac14[p_a(r-1)-p_a(r+1)][p_b(r-1)-p_b(r+1)].
$$

It is nonnegative by symmetry and unimodality. The weighted summand is positive at $r=1$ if $c$ is even, since $c\ge2$, and at $r=2$ if $c$ is odd, since then $c\ge3$. This proves strict decrease. $\square$

## 4. Proof of Theorem 1

Prune leaves. The connected core retains cycle rank two and minimum degree at least two. Its excess degree sum $\sum_v(\deg v-2)$ equals two. It therefore has one vertex of degree four or two vertices of degree three, and all others have degree two. Following the degree-two chains yields either two edge-disjoint cycles sharing a vertex or joined by a path, or a theta graph. In the two-degree-three case, a chain returning to one branch vertex leaves just one connecting chain and forces a returning chain at the other vertex. Without a returning chain there are three connecting chains.

Write $m=n+1\ge6$ for the original edge count.

* For a common-parity theta core with $L$ edges, $H\ge q_L\ge q_m$. Simplicity gives $L\ge5$, so equality requires $L=m$ and a balanced triple by Lemmas 2 and 3.
* For a mixed-parity theta core with lengths $a,b$ of one parity and $c$ of the other, put $L=a+b+c$. By (1),

$$
H=\tfrac c2 Q(a,b,c-1)+\tfrac{ab}{4}Q(a-1,b-1,c)
\ge (c/2+ab/4)q_m>q_m.
$$

Here $L-2\ge3$ and $ab\ge3$, since at most one length can be one.
* For a cycle of length $h$, tight connectivity permits at most one slack edge. Thus its normalized count is $p_h(0)$ for even $h$ and $(h/2)p_{h-1}(0)$ for odd $h$. For two edge-disjoint cycles let $u,v$ be their lengths rounded down to even integers. Their combined normalized count, including all bridges, is $Q(u,v,0)$ times a factor $h/2>1$ for each odd cycle. We have $Q(u,v,0)\ge q_{u+v}\ge q_m$. If both cycles are even, $u,v\ge4$ and the zero coordinate makes the first inequality strict by Lemma 2.

Finally the balanced triple at total $m$ gives a simple theta graph. For even $m\ge6$ all lengths are at least two. For odd $m\ge7$ at most one length is one. This graph has $m-1=n$ vertices and attains $2^m q_m$, proving existence and uniqueness. $\square$

## 5. Any number of parallel paths with attached trees

**Theorem 4.** Fix $d\ge3$. Consider simple graphs consisting of $d$ internally disjoint paths between two terminals and arbitrary trees attached at vertices, with $m$ edges in total. The smallest possible $m$ is $2d-1$, where the only path multiset is $1,2,\ldots,2$ with no attached trees. For $m\ge2d$, the following list gives all minimizers.

1. For each parity $\epsilon\in\{0,1\}$ let $S$ be the largest integer at most $m$ with $S\equiv d\epsilon\pmod 2$. Form the balanced multiset of $d$ lengths of parity $\epsilon$ summing to $S$.
2. Keep the even candidate. Keep the odd candidate only if $S\ge3d-2$ for that candidate, which is exactly the condition for at most one length to equal one.
3. Evaluate $Q$ for the retained multisets. Take every candidate giving the smaller value, or the sole candidate if there is only one. Attach $m-S$ leaves at arbitrary vertices. This number is zero or one.

The minimum facet count is $2^m$ times the selected value. For $d>3$ this assertion concerns the stated family of graphs.

**Proof.** At fixed common parity adding two to any one coordinate $a$ strictly decreases $Q$. With $W$ the product of the other rows, the two-step walk identity gives

$$
\sum_r (p_a(r)-p_{a+2}(r))W(r)
=\tfrac14\sum_r (p_a(r)-p_a(r+2))(W(r)-W(r+2))>0.
$$

All terms on the right are nonnegative, and the term at $r=0$ or $1$ according to parity is positive. Together with Lemma 2 this proves the candidate rule among common-parity paths, and bounds every even nonnegative vector of total at most $m$ below by the even candidate value $q^{\rm ev}$.

It remains to exclude mixed parities from equality. In (1), if $\prod_{i\in O}(l_i/2)\ge1$, then $U\ge q^{\rm ev}$ and $V>0$. Otherwise the multiset of odd lengths is either $(1)$ or $(1,3)$, since only one path can have length one. Now $U$ uses only $r=0$ and $V$ uses only $r=\pm1$. Using $p_{2k-1}(1)=p_{2k}(0)$ for $k\ge1$ and $p_h(1)=h p_{h-1}(0)/(h+1)$ for odd $h$ gives

$$
\frac VU=2\prod_{i\in E}\frac{l_i}{2}\prod_{i\in O}\frac{2}{l_i+1}.
$$

This is at least two in the first case and one in the second. Thus $U+V\ge(3/2)q^{\rm ev}$ in both cases. Mixed parities cannot minimize. $\square$

## Reproducible checks

The proofs do not depend on computation. Run the following in this directory.

```sh
g++ -std=c++17 -O3 direct_bicyclic.cpp -o direct_bicyclic
./direct_bicyclic
python3 check_paths.py
```

[direct_bicyclic.cpp](direct_bicyclic.cpp) enumerates connected simple graphs on 4 through 9 vertices with $n+1$ edges, retaining every labeling with nonincreasing degrees. Every isomorphism class has such a labeling. It counts facets directly by integral vertex labels, tests tight connectivity, and recognizes the minimizing graph. At order 9 it checks 162,384 degree-ordered graphs and finds 2,520 labelings of the unique minimizer. [check_paths.py](check_paths.py) checks 147,104 path multisets with bridge budgets across 156 parameter pairs, covering $3\le d\le8$ and $2d\le m\le36$. It enumerates sign and slack states by path length and compares all minimizers with the theorem. For three paths it checks the edge-disjoint cycle alternatives as well.

## Sources and scope

1. Benjamin Braun and Kaitlin Bruegge, [Facets of Symmetric Edge Polytopes for Graphs with Few Edges](https://cs.uwaterloo.ca/journals/JIS/VOL26/Braun/braun6.pdf), *Journal of Integer Sequences* **26** (2023), Article 23.7.2. See Definition 1, Table 2 and the facet, join, cycle and path formulas. The authors focus on the sparse maxima. Our target is the minimum at fixed cycle rank two.
2. [Braun–Bruegge Conjecture 5.1, trureturing](https://www.trureturing.org/research/braun-bruegge-2022-symmetric-edge-polytope-facet-sum-conjecture-5-1/). The earlier proof of journal Conjecture 31 uses equal row-product mass and a single crossing for common-parity transfers. Lemma 2 uses the same mechanism and supplies the strict comparison with zero lengths and arbitrary additional rows.
3. Cinna Davis, [bicyclic facet maxima](https://itsdavis.com/solved-conjectures/results/braun-bruegge-bicyclic-facets/proof/) and [minimum over all connected graphs of a given order](https://itsdavis.com/solved-conjectures/results/braun-bruegge-minimum-facets/proof/). These address different extremal problems. A targeted search did not locate an earlier proof of the fixed-edge minimum here. Priority and external review remain open.
