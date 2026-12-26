# Perfect pebblability on square rook graphs and the sparse graphs of Csernák and Soukup

Research checkpoint · 26 December 2026 · Proposed proofs

## Results

In graph pebbling a move spends two pebbles at one vertex to put one pebble at a neighbor. Clearing means finishing with a single pebble anywhere. On a graph with $n$ vertices, one pebble at each vertex prevents even the first move. What makes just **one more pebble** enough to clear every possible configuration?

We prove two results without the Almost Stacked Hypothesis (ASH).

* For $k\ge 2$, the graphs $G_k$ of Csernák and Soukup are perfectly pebblable. The same conclusion holds when each five-vertex block is replaced by a clique of any common size $s\ge 2$.
* For $k\ge 3$, the square rook graph $R_k=K_k\square K_k$ is perfectly pebblable. This gives a regular family with $n=k^2$ vertices, $k^2(k-1)$ edges and degree $2k-2$. It also gives the conclusion for $G_k$ with one vertex per block in this range, since then $G_k$ contains $R_k$ as a spanning subgraph. At $k=2$ the one-vertex block graph is $K_4$, whereas $R_2=C_4$ is bipartite and outside the definition.

The idea is to put one pebble aside wherever the count is odd. The rest of the pebbles form pairs. A pair walking along a path of set-aside pebbles picks them up one after another, arriving at the end still as a pair. The difficulty is getting a pair to the beginning. On the rook graph, enough pairs in the same row solve that problem anywhere. If pairs avoid sharing rows and columns, most possible starting points are accessible. We exploit both alternatives by building a long path with a choice of starting points.

### Context and scope

Tamás Csernák and Lajos Soukup introduced stacking and clearing numbers in [*Stacking and clearing in graph pebbling*](https://arxiv.org/abs/2604.22341). See their [*The Almost Stacked Hypothesis*](https://arxiv.org/abs/2610.09650v1) (October 2026), Definition 2.1 and §6, for the following conventions and conditional results. For a connected graph, $\operatorname{stack}$ is the least $t\ge2$ such that every configuration of size $t$ can be reduced to one occupied vertex. For a connected non-bipartite graph, $\operatorname{clear}$ is defined analogously with the goal of a single pebble. A graph is perfectly pebblable if $\operatorname{clear}=n+1$. In that case $\operatorname{stack}=n+1$ too, since for each $2\le t\le n$ the configuration with one pebble on each of $t$ vertices is terminal. Our graphs are connected and contain triangles.

Their Theorem 6.11 proves the $s=5$ assertion assuming ASH. Theorem 6.13 gives a second family $W_k$ under the same assumption. We include a short independent verification for $W_k$ below. We make no priority claim for unconditional sparse examples or for $W_k$. Ximing Wang proved the unconditional $W_k$ assertion explicitly in [Theorem 1.3](https://doi.org/10.5281/zenodo.24648755) and gave a universal-hub criterion. See also John Fairfax-Ball's [S014 proof audit](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/main/research/S014_LOCAL_PROOF_AUDIT.md) on joins and Lluis Eriksson's [cone construction](https://doi.org/10.5281/zenodo.24731571), which already gives linear size. Compare the path-clearing operation in Csernák and Soukup's Lemma 6.8 and the use of odd residues and path sweeps in Eriksson's §§2–3. Our argument keeps pairs at many different vertices and uses row and column incidences to control their access to path endpoints. It does not establish the full assertion of Theorem 6.9 with ASH removed.

## 1. How to start a sweep

Write a configuration of size $n+1$ uniquely as
$$
 c=\mathbf 1_S+2p,\qquad P=\sum_v p(v),\qquad z=n-|S|=2P-1.
$$
Thus $P\ge1$. Call the units in $p$ source pairs. They may coincide with each other or with the set-aside pebbles on $S$. A legal sequence on a subconfiguration is legal with the rest added throughout. This follows by induction since each move adds the same signed vector to the two configurations.

Suppose any two distinct vertices have a common neighbor. Two source pairs at $u,v$ can be replaced by one pair at a common neighbor $w$ by the moves $u\to w,v\to w$. If $u=v$, take any neighbor. Hence a nonempty collection of pairs alone always clears by successive mergers and one final move.

For a path $x=x_1,\ldots,x_\ell$ in $S$, if a source pair is adjacent to $x$, move it to $x$, then make the moves $x_i\to x_{i+1}$ in order. This consumes every set-aside pebble on the path and returns a pair at $x_\ell$. Alternatively, first merge two pairs at a common neighbor adjacent to $x$. Either sweep costs **at most one pair net**. In particular if $x$ itself holds a pair and there is a second pair, the two can merge at a common neighbor and start the sweep.

In both grid constructions each row and each column is a clique, every row meets every column and any two distinct vertices have a common neighbor. In the block case this last fact follows by choosing a third vertex in the row if they share it, in the column if they share it, and in a cross-intersection otherwise. The same holds on the rook graph for $k\ge3$.

**Row observation.** Two source pairs in one row suffice to start a sweep at any prescribed $x$. If neither is adjacent to $x$ and neither is at $x$, take $w$ in their row and the column of $x$. It is distinct from both sources and from $x$, and is adjacent to all three. The direct and coincident cases were handled above. The observation also holds with rows and columns exchanged.

With $k$ rows, **$P\ge k$ suffices for any prescribed start**. Either two pairs share a row or every row has a pair, including the row of $x$. Consequently any cover of $S$ by $m\ge1$ disjoint paths can be swept when $P\ge k+m-1$. At least one pair remains for the final clearing operation. Empty $S$ needs no sweeps.

## 2. The cyclic block family

For $k,s\ge2$, use $k^2$ disjoint cliques $B_i$ of size $s$ indexed modulo $k^2$. Completely join two distinct blocks if their cyclic distance is at most $k-1$ or their indices agree modulo $k$. At $s=5$ this is Definition 6.10 of Csernák and Soukup. Write $i=kr+c$ with $0\le r,c<k$ to get the required cliques of rows and columns.

Assume $S$ is nonempty. Call a block empty if it misses $S$, regardless of the source pairs. Read the nonempty blocks cyclically, listing their vertices in $S$ contiguously in any order.

If every run of empty blocks has length at most $k-2$, consecutive entries of the cyclic list are adjacent, including across its end. Every source sees an entry. Indeed a source in an empty block sees the next nonempty block, and a source in a nonempty block sees the next distinct nonempty block. There are at least two nonempty blocks in this case. Start at an entry adjacent to a source and sweep the whole list.

Otherwise cut the list at each of the $g\ge1$ maximal runs of at least $k-1$ empty blocks. This gives $g$ paths. Now
$$
  2P-1=z\ge s(k-1)g\ge 2(k-1)g,\qquad
  P\ge (k-1)g+1\ge k+g-1,
$$
where the last difference is $(k-2)(g-1)$. The row observation finishes the proof.

For comparison, in Definition 6.12 the graph $W_k$, $k\ge3$, has a cycle of $k$ five-vertex clique blocks, with consecutive blocks completely joined, and an additional five-vertex clique adjacent to the whole rim. Insert that extra block between any two consecutive rim blocks in the cyclic list. Any three vertices have a common neighbor in the extra block. For $P=1$ every block meets $S$, so the cyclic sweep applies. For $P\ge2$ the number of disjoint paths needed is at most $\max(1,\lfloor z/5\rfloor)\le P-1$ by cutting at empty blocks. Any two pairs can start a prescribed path using a common neighbor of their sources and its first vertex. Thus every path can be swept.

## 3. Finding a large flexible cycle of cells

In the rest of the proof let $k\ge3$ and let $S$ be the odd cells of the square rook graph. Form a bipartite graph $H$ on the $k$ rows and $k$ columns with the cells of $S$ as edges. Two distinct cells sharing an endpoint in $H$ are adjacent in $R_k$. There are $z$ missing edges. The deficit of a row or column is the number of missing cells in it.

Omit $a$ rows and $a$ columns and let $H'$ be the remaining balanced graph of side $h=k-a$. Its vertices will be called the core vertices. The cells of $S$ incident with at least one core vertex are called ordinary. The exceptional cells lie in the omitted $a$ by $a$ square. The exceptional cells can be covered by at most $a$ paths, one per nonempty omitted row.

**Cycle lemma.** For $P<2k-3$ we can choose the omissions so that $H'$ has a Hamiltonian cycle and $h\ge2$, with the following additional properties.

* If $P\le k-2$, then $a\le1$ and there are no exceptional cells. For $P=1$ we can take $a=0$.
* If $k-1\le P\le2k-4$, then $a\le P-k+3$.

*Proof.* We include the standard bipartite degree-sum argument. Add any missing edge whose endpoint degrees sum to more than $h$, and repeat while possible. Each such addition preserves Hamiltonicity in both directions. If a Hamiltonian cycle uses the added edge, remove it to obtain a spanning path
$$
 r_1,c_1,r_2,c_2,\ldots,r_h,c_h
$$
with the added edge $r_1c_h$. In the graph before the addition, the index sets of the neighbors of $r_1$ and of $c_h$ have sizes summing to more than $h$. For a common index $i$, remove $r_ic_i$ from the path and join the two pieces by $r_1c_i$ and $r_ic_h$. The result is a spanning cycle.

Start with all $k$ rows and $k$ columns. If the degree-sum procedure stops short of a complete graph, omit the row and column of any remaining missing edge. Restart from the **original induced graph** on the surviving lines, discarding the temporary edge additions. The two endpoint deficits at side $h$ sum to at least $h$, so the omitted lines together remove at least $h-1$ missing cells. After $t$ such steps we must have
$$
 2z\ge 2\sum_{i=1}^t(k-i)=t(2k-t-1).
$$
Consequently, whenever $1\le t\le k-1$ violates this inequality, the process must reach a complete graph with $a<t$. Undoing its temporary edge additions gives the required cycle.

For $P\le k-2$, we have $z\le2k-5$, too few for two steps, which would cost $2k-3$. If one step was taken, the sole intersection of the omitted lines is a missing cell. Hence there are no exceptional cells. When $P=1$, even one step is impossible since $z=1<k-1$.

Otherwise put $t=P-k+4\ge3$. If $t\le k-2$ then $k\ge5$. Substituting $z=2P-1$ gives
$$
 t(2k-t-1)-2z=2kt-t^2-5t-4k+18>0.
$$
Indeed this concave quadratic in $t$ is $2k-6$ at $t=3$ and $(k-4)(k-5)+4$ at $t=k-2$. Thus $a<t$ as required.

Finally if $t>k-2$, any cycle of $H$ suffices. Its vertices give a core with $a\le k-2<t$. Such a cycle exists since $z\le4k-9$, so the number of edges is at least $k^2-4k+9=(2k-1)+(k-3)^2+1$, more than a forest on $2k$ vertices can have. This proves the lemma.

**Using the cycle.** A Hamiltonian cycle in $H'$ gives a cyclic ordering of all ordinary cells with consecutive entries adjacent in $R_k$. List the edges of the cycle. Assign each other ordinary cell to one of its core endpoints $p$, and insert the cells assigned to $p$ between the two cycle edges meeting there. We can break this cyclic ordering to start anywhere.

There is also a useful choice of the last cell. Let $y$ be an ordinary cell with one omitted endpoint and one core endpoint $p$. For any other cell $x\in S$ incident to $p$, we can start at $x$ and end at $y$. Assign $y$ to $p$, assign $x$ there too if it is off the cycle, and arrange them consecutively in the cyclic ordering. If $x$ is on the cycle, put $y$ next to it at that end of the insertion. Choose direction and cut between them.

## 4. Clearing the rook graph

Use $P$ for the initial number of pairs and $Q$ for the current number. Each sweep decreases $Q$ by at most one.

**Access to starting cells.** A repeated source row or column permits any start. Otherwise the current pairs occupy distinct rows and distinct columns. When $Q\ge2$, every cell on a source line permits a start, including the source cell itself by §1. Thus with $Q\ge k-1$, **at most one cell on the whole board** can fail to permit a start. In particular any path with two distinct endpoints can be swept by choosing its orientation.

**Many pairs.** Suppose $P\ge2k-3$. We can cover $S$ with at most $k-1$ paths. Indeed, use one path per nonempty row. If every row is nonempty and some column meets two of the paths, put the two cells in that column at the ends of those paths and join them. The remaining possibility of one cell in each row and column would give the even value $z=k^2-k$, which is impossible. For $P\ge2k-2$ use the row observation. At $P=2k-3$ we have $|S|=k^2-4k+7>k$, so save a path with two distinct endpoints until last. We still have $Q\ge k-1$ before it and may orient it as needed.

**Few pairs.** For $P\le k-2$ apply the first part of the cycle lemma. We have $P>a$, so some pair lies on a core row unless two pairs share a row. A core row contains two cycle cells, at least one of which is adjacent to the pair. Hence the cyclic order of ordinary cells can be swept, and there are no exceptions.

**Intermediate case.** Suppose $k-1\le P\le2k-4$ and apply the second part of the cycle lemma. Write $b=P-k+1\ge0$. Then $a\le b+2$. We give two observations before organizing the exceptional cells.

1. With $Q\ge k-2$ the ordinary cells can be swept in cyclic order. Indeed we can start anywhere if two sources share a line, and a source on a core line gives an adjacent cycle cell. Otherwise all sources occupy distinct omitted rows and distinct omitted columns, forcing $Q=a=k-2$. Some ordinary cell has one omitted endpoint, since otherwise all $2a(k-a)=4k-8$ cells between omitted and core lines would be missing, whereas $z\le4k-9$. Such a cell is adjacent to the source on its omitted line.
2. Suppose just one exceptional cell $e$ remains, adjacent to an ordinary cell $y$, and $Q\ge\max(2,k-2)$. If we can sweep $e$ directly or by merging two pairs, the resulting pair at $e$ can start the ordinary cycle at $y$. Otherwise the source rows and columns are distinct and the two lines through $e$ have no source. Let $p$ be the core line of $y$. It contains two cycle cells in addition to $y$. If $p$ has a source, choose a cycle cell $x$ on $p$ different from the source. If $p$ lacks a source, at most $k-Q\le2$ perpendicular lines lack sources, including the line of $y$ through $e$. Thus one of the two cycle cells $x$ is on a perpendicular source line. In either case start at $x$, sweep through the ordinary cells to $y$ as in §3, and continue to $e$.

Cover the exceptional cells with $m\le a$ disjoint paths. We can ensure that if they do not form a matching of cells in distinct rows and columns, then $m\le a-1$ and at least one path has two distinct endpoints. Indeed take paths along lines, choosing as rows a direction containing two cells on a line. If every row is occupied, some perpendicular line then meets at least two rows by counting the cells. Join the corresponding paths as in the many-pairs case.

In a matching of exceptional cells all contacts within $S$ are with ordinary cells. At most one exceptional cell in such a matching can have no contact, since isolating two would cost $4k-6>z$ missing cells. When $P=k-1$, not even one can lack a contact, since isolation would cost $2k-2>z$.

* For $m\le b$, sweep the exceptional paths first. We have $Q\ge k$ before each one and $Q\ge k-1$ afterwards. Finish by observation 1.
* For $m=b+1$, sweep $b$ paths, saving a path with two distinct endpoints if one exists. We have $Q\ge k-1$ before the last path. Orient it as needed, then finish by observation 1. If instead the exceptions form a matching, save a cell with an ordinary contact and apply observation 2. Such a cell exists even for $m=1$, which forces $P=k-1$.
* For $m=b+2$ the exceptions form a matching. Save two cells with ordinary contacts and sweep the other $b$ cells. This choice is possible even at $m=2$, when $P=k-1$. With $Q\ge k-1$, at least one of the two permits a start. Sweep that cell. Now $Q\ge k-2\ge2$, since $a\ge m\ge2$ forces $k\ge4$. Apply observation 2 to the last cell.

In all cases we are left with a nonempty collection of pairs. Merging and making one final move proves the result.

## Verification and limits

The proof is constructive. The companion program `verify_rook.py` implements the sweeps, reverses edge additions in the bipartite argument, and replays the resulting move lists directly on the original counts. Its finite runs check the implementation on selected cases. A [separate certificate audit](certificates.md) covers every possible odd set at sides three through five. The proofs above carry the universal quantifiers. No priority claim or formal verification of the full argument is made.

The [rectangular supplement](rectangular-rooks.md) classifies all non-bipartite rectangular boards. The set of odd cells can be disconnected, even when there are many of them. For instance, isolating one cell requires just $2k-2$ omissions. A proof demanding one path through all odd cells would therefore lose precisely the cases for which extra sweeps are useful.
