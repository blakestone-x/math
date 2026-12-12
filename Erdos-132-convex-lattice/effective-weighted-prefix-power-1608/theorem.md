# A prefix bound for the longest distances by weighted layer and block orientations

Let $A$ consist of $n$ distinct points of the Euclidean plane. Call a positive distance **rare** if it occurs on at most $n$ unordered pairs from $A$. Write $F_J$ for the graph of pairs at the $J$ largest distinct distances, when those values exist.

**Consequences.**
* For every integer $K\ge1$, if $n\ge2^{888}K^{72}$ then more than $K$ distances are rare. Thus the number of rare distances is $\Omega(n^{1/72})$.
* In any sequence of such sets with at most $n/128$ rare distances, if $J\to\infty$ and $J=o(n^{1/72})$, then
$$
e(F_J)\le(2-\sqrt2+o(1))Jn.
$$
In particular at least $(\sqrt2-1-o(1))J$ of the $J$ largest distances are rare.

The prefix estimate is the main point: it does not need rich short distances, a large convex layer, or a lower bound on a separate 2-core for each length. Its coefficient is an upper bound, not claimed sharp for Euclidean sets. This improves the general power in [batch 1596](../effective-normalized-frames-and-ring-energy-1596/theorem.md); [batch 1603](../effective-six-longest-two-layers-1603/theorem.md) is still better for $K=1$. It is not a solution for every $n\ge5$, a formal verification, or a claim of priority. The underlying sparse-anchor and long-arc methods come from [Dwij Mehta's Lean work](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean). See also [Cinna Davis's power bound and lifted-triples method](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/).

## 1. A finite transfer

**Theorem.** Suppose there are at most $K_0$ rare distances, where $1\le K_0\le n/128$. Let $J\ge1$ and $c\ge2$ be integers, $q\ge1$ a real number, and put
$$
R=\max\left(1,\frac{2^{11}J^9}{(c-1)c(c+1)}\right),\qquad
L_J=2J+1-\sqrt{2J(J+1)}.
$$
If
$$
n\ge\max\left(2^{96}(2J)^6,\ 2^{168}q^{18} R^6\right),
\tag{1}
$$
then
$$
e(F_J)\le\left(1+L_J+3c+\frac{192J^3}{q}\right)n+576J^4.
\tag{2}
$$

**Long arcs.** Write $\Lambda$ for the $J$ largest distances. They exist: $t$ positive distances allow at most $2t^2+2$ sites by intersecting circles about two fixed sites. Each member of $\Lambda$ is at least half the diameter. Otherwise the circles with these radii about the diameter endpoints would cover $A$ by the triangle inequality, contradicting the [circle estimate of batch 1596, §2](../effective-normalized-frames-and-ring-energy-1596/theorem.md) at $Q=2J$.

Peel successive layers, removing only extreme vertices of the current hull. If a pair at the $j$-th largest distance has endpoints in layers $i,k$, then
$$
i+k\le j+1. \tag{3}
$$
Indeed a point in layer $i>1$ is a nonvertex of the hull just before layer $i-1$ is removed. It is a strict convex combination of at least two distinct vertices of that layer. Strict convexity of squared distance to a fixed point implies some such vertex is strictly farther from the other endpoint. Replace the first endpoint successively up to layer 1, then do the same for the second. We get $i+k-2$ strictly increasing positive lengths above the original one. This also proves that all edges of $F_J$ lie within the first $J$ layers.

We use [batch 1603, layer construction §1](../effective-six-longest-two-layers-1603/layers.md). Mark one longest incident edge at each nonisolated vertex and discard the union of the marks, losing at most $n$ edges. Every remaining edge is protected: each endpoint has another neighbor in $F_J$ at least as far. In each of the first $J$ layers assign the vertices to 36 bins according to strictly inward supporting normals. An arc is one bin in one layer, in order of increasing tangent coordinate in its own frame. Remove the first and last $J$ sites of every arc as boundary; these deletions cost at most $576J^4$ further edges by the protected degree bound. Call the remaining graph $H$.

Every edge of $H$ joins exactly opposite bins. Every triple in a single arc is strictly obtuse, by strict convexity and the slope bound $1/10$ in its frame. If arcs $X,Y$ have an edge of $H$ between them, the full arcs satisfy the separation hypothesis of [Mehta's no-cross lemma based on Morić and Pritchard](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxPoly.lean#L109-L118). In the **full original orders**, two edges cannot have their sources in increasing order in $X$ and their targets in decreasing order in $Y$ with both index gaps at least $2J-1$.

**Compressed catalogue.** For each ordered $3\times3$ matrix of cross distances from $\Lambda$, record all possible lengths between the first two bases in nonoverlapping realizations with a strictly obtuse triangle of bases. There are at most $2^{11}$ recorded lengths per matrix by [batch 1603, rigid triples §1](../effective-six-longest-two-layers-1603/triples.md), using [Kovalev and Orevkov, Theorem 1](https://arxiv.org/pdf/2212.11231#page=1). Keep only lengths recorded for at least $(c-1)c(c+1)$ different matrices. The resulting list has size at most $R$.

If an ordered triple of bases on an arc has more than $c$ common neighbors in $F_J$, each choice of three distinct such neighbors in order gives a different matrix. Indeed a point is determined by its three distances to noncollinear bases by subtraction of squared distances. Thus the length of the first base pair is on the compressed list.

As in [batch 1603, layer construction §2](../effective-six-longest-two-layers-1603/layers.md), cut each full arc greedily into maximal segments avoiding all listed lengths: the first site that would create a forbidden pair with a site in the current segment starts the next one. The witness intervals for successive cuts have disjoint interiors in index space. Grouping each layer into six runs of six bins and using the [ordered-interval bound of batch 1603](../effective-six-longest-two-layers-1603/variable.md) with $b=1$ gives a total number of cuts
$$
C\le 6Jn/q. \tag{4}
$$
By construction no triple in a segment has more than $c$ common neighbors, even in $F_J$.

## 2. Charging oriented edges

We shall distribute one unit of each edge of $H$ between its two directions. For a given direction the first endpoint is called the source. All interior sites are partitioned, as potential sources, into pieces $P$ each contained in a single segment. For a target $y$ set $w(P,y)$ equal to the maximum weight sent to $y$ by a single site of $P$, or zero if none. Call a positive such entry a visit.

The total charge satisfies
$$
e(H)\le3cn+2\sum_{P,y}w(P,y). \tag{5}
$$
Indeed, if $d_P(y)$ counts all neighbors in $P$ in $F_J$, the charge from $P$ to $y$ is at most $2w(P,y)+(d_P(y)-2)_+$, since each edge has weight at most one. The proof of [batch 1603, order-three bound (T)](../effective-six-longest-two-layers-1603/triples.md) gives $\sum_{y\in A}(d_P(y)-2)_+\le3c|P|$ by strict convex position and the common-neighbor cap. Sum over disjoint pieces. A piece will be used simultaneously for all its targets; this pays the source term just once.

Call an interior site **buffered** if it is among the first $2J-2$ sites of a noninitial segment of its arc, counting in the full order. The other interior sites are **ordinary**. The buffered count $B$ is at most $(2J-2)C$. Write $n_i$ for the number of ordinary sites in layer $i$.

### Ordinary sources

For each segment make all its ordinary sites one piece, omitting empty pieces. Direct edges between ordinary sites of different layers toward the layer with fewer ordinary sites, using a fixed order of layers for ties. Split same-layer ordinary edges equally between their two directions. Direct every mixed edge from ordinary to buffered.

For a target $y$ and each source layer $i$, there is only one possible opposite source arc. Count the first visit in arc order separately from any repeated visits. For ordinary targets the first visits contribute to **twice** the sum of weights at most
$$
\sum_{\substack{1\le i,j\le J\\ i+j\le J+1}}\min(n_i,n_j)\le L_J n. \tag{6}
$$
For distinct layers this counts the permitted target size twice; for equal layers the half weights give just $n_i$ when that pair is allowed. Condition (3) excludes all other pairs.

To prove the last inequality, decompose the minimum by positive integer levels $h$: count ordered allowed pairs among indices with $n_i\ge h$. For $k$ active indices their pair count is maximized by indices $1,\dots,k$, by moving each index down to its rank. The maximum is
$$
N(k)=k^2-\binom{\max(0,2k-J)}2.
$$
The subtracted corner counts the ordered pairs with sum at least $J+2$. For $1\le k\le J/2$, $N(k)/k=k\le L_J$, since $(3J/2+1)^2\ge2J(J+1)$. For $k>J/2$,
$$
N(k)/k=2J+1-k-\frac{J(J+1)}{2k}\le L_J
$$
by AM–GM. Summing over levels gives $L_J\sum_i n_i\le L_J n$.

For buffered targets the first visits cost at most $2JB\le4J^2 C$ in twice the weight sum. For either type of target, charge each repeated visit to the cut immediately preceding the newly visited segment. There are ordinary sources visiting the target on both sides of the cut; any such two sources are separated by at least $2J-1$ in the full arc order. In each of at most $J$ opposite arcs there are at most $2J-1$ such targets. Otherwise the first and last such targets would be separated by at least $2J-1$, and taking a left source for the last and a right source for the first violates no-cross. Thus twice the repeated weight sum costs at most $2J(2J-1)C\le4J^2 C$.

### Buffered sources

Only buffered-to-buffered edges remain. Partition each full arc into consecutive blocks of $2J$ sites, with a possibly shorter final block. Retain blocks containing a buffered site. A buffer due to one cut meets at most two blocks, so there are at most $2C$ retained blocks. Give each such block $U$ the integer weight
$$
a_U=1+\#\{\text{cuts strictly inside }U\},
\qquad \sum_U a_U\le3C.
$$
Partition the buffered sites of each block by their segments. There are at most $a_U$ such source pieces.

For each unordered pair of opposite arcs $X,Y$, consider the occupied pairs $(U,V)$ of their blocks, meaning that some buffered-to-buffered edge of $H$ joins them. For **any** choice of subsets of retained blocks in the two arcs, the number of occupied pairs between the subsets is at most twice their combined size. Indeed, split the array by the two parities of the original block indices, giving four classes. Distinct row indices in the same class differ by at least two blocks, so their sites are separated by at least $2J-1$; the same holds for columns. A strict inversion within a class contradicts no-cross. Each class is therefore a chain in product order, with size bounded by its number of rows plus its number of columns. Each row or column contributes to at most two classes.

Apply this fact to the blocks with $a_U\ge t$ and $a_V\ge t$ and sum over integers $t\ge1$. We obtain
$$
\sum_{\text{occupied in }X,Y}\min(a_U,a_V)
\le2\left(\sum_{U\text{ in } X}a_U+\sum_{V\text{ in } Y}a_V\right).
$$
Each arc has at most $J$ partner arcs. Thus across **all unordered arc pairs** the left sides sum to at most $6JC$.

For each occupied pair independently, direct all its buffered-to-buffered edges from the block of smaller weight to the other (choose either block consistently in a tie). It has at most $\min(a_U,a_V)$ source pieces and at most $2J$ target sites. Consequently twice the sum of visit weights here is at most $4J\cdot6JC=24J^2 C$.

Adding both kinds of sources gives
$$
e(H)\le (3c+L_J)n+(4+4+24)J^2C.
$$
Restore the marked edges and boundary costs, and use (4). This proves (2).

## 3. Consequences

Take $J=32K$, $c=2K=J/16$, $q=2^{12}J^2$. If at most $K$ distances are rare, use $K_0=K$. As $(c-1)c(c+1)\ge3c^3/4$, we have $R\le2^{24}J^6$. Both terms in (1) and $128K$ are at most
$$
2^{528}J^{72}=2^{888}K^{72},
\qquad 528=168+18\cdot12+6\cdot24.
$$
Now $L_J\le(2J+1)/3$, by squaring the equivalent inequality $\sqrt{2J(J+1)}\ge 2(2J+1)/3$ for $J\ge1$. From (2),
$$
e(F_J)/n\le \frac43+\frac{173}{192}J+\frac{576J^4}{n}
<\frac{186}{192}J=J-K.
$$
Indeed $\frac{13}{192}J-\frac43\ge\frac5{192}J$ for $J\ge32$, and $n\ge36864J^3$ gives $576J^4/n\le J/64$. But at least $J-K$ of these distances occur more than $n$ times, a contradiction. Taking integers $K$ of order $n^{1/72}$ below the threshold yields the claimed power.

For the asymptotic prefix assertion take fixed $0<\varepsilon<1$, $c=\lceil\varepsilon J\rceil$ and $q=J^2/\varepsilon$. Eventually $c\ge2$ and $R=O_\varepsilon(J^6)$, so (1) holds whenever $J=o(n^{1/72})$. Divide (2) by $Jn$ and let $J\to\infty$. The upper limit is at most $2-\sqrt2+195\varepsilon$. Let $\varepsilon$ decrease to zero. Each nonrare distance in the prefix contributes more than $n$ edges, giving the stated rarity fraction.

**Reproduction.** Run `python3 verify.py` for exact arithmetic and small exhaustive checks of the two discrete orientation bounds. These are diagnostics, not substitutes for the proof or verification of its geometric inputs.
