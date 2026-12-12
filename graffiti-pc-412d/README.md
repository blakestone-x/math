# Total domination from maximum critical independent sets

**Result.** For every finite bipartite graph $G$ without isolated vertices, the union $H$ of its maximum critical independent sets satisfies

$$
\gamma_t(G)\le |H|.
$$

This proves [Graffiti.pc Conjecture 412d](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/) and includes disconnected graphs. The bound is attained whenever a nontrivial tree has each edge subdivided once.

Ermelinda DeLaViña's *Written on the Wall II* lists 412d in the June 2010 group on unions of maximum critical independent sets. The entry was marked open in the register dated December 2, 2026. It asks for connected bipartite graphs with more than two vertices.

## Definitions

Write $N(S)$ for the union of the open neighborhoods of vertices in $S$. An independent set $S$ is **critical** if it maximizes $|S|-|N(S)|$ among all independent sets. A **maximum critical independent set** is one of largest cardinality among the critical sets. The total domination number $\gamma_t(G)$ is the minimum size of $D$ such that $N(D)=V(G)$. In particular, every vertex of $D$ needs a neighbor in $D$.

## Proof

Fix a bipartition $L,R$ and a maximum matching $M$. Write $U$ for the set of unmatched vertices. Our aim is to find two maximum critical independent sets whose union is large enough to pay for a total dominating set.

### 1. Alternating paths give three vertex classes

Orient unmatched edges from $L$ to $R$ and matching edges from $R$ to $L$. Let $P$ consist of vertices reachable from $U\cap L$ in this orientation. Let $Q$ consist of vertices reachable from $U\cap R$ with all arrows reversed. Include the starting vertices in each search.

The two sets are disjoint. An intersection would give a directed walk, and hence a directed path, from an unmatched left vertex to an unmatched right vertex in the original orientation. The edges of that path alternate outside and inside $M$, starting and ending outside it. Exchanging the path edges would enlarge $M$.

Define

$$
A=(P\cap L)\cup(Q\cap R),\quad
B=(P\cap R)\cup(Q\cap L),\quad
C=V(G)\setminus(P\cup Q).
$$

In each search the even layers lie in $A$ and the odd layers in $B$. Thus $U\subseteq A$. Every vertex of $B$ is matched, since otherwise it belongs to both searches. Its mate is reached by taking the matching edge forward in that search. Conversely, a matched vertex in $A$ is first reached along its matching edge from $B$. It follows that $M$ pairs $B$ bijectively with $A\setminus U$ and matches all of $C$ internally. Every nonmatching edge from $A$ leads forward in one of the two searches to $B$, so $N(A)=B$.

### 2. Two maximum critical sets cover $A\cup C$

Both $I_L=A\cup(C\cap L)$ and $I_R=A\cup(C\cap R)$ are independent. Each contains all unmatched vertices and exactly one endpoint of each matching edge. Hence each has size $|U|+|M|$, the largest possible for an independent set.

For any independent $S$, the mates of its matched vertices are distinct members of $N(S)$. Therefore

$$
|S|-|N(S)|\le |S\cap U|\le |U|.
$$

For either of the two sets above the complement consists of exactly $|M|$ mates. All of these are neighbors and no member of the set is a neighbor of another member. Thus both sets attain the upper bound $|U|$ and are maximum critical independent sets. We have proved

$$
|H|\ge |I_L\cup I_R|=|A|+|C|.
$$

### 3. A forest yields a total dominating set

For each $b\in B$ choose a predecessor $p_b\in A$ on a shortest path in its search, and write $a_b\in A$ for its matching mate. The search distance of $a_b$ is exactly two more than that of $p_b$, since the only incoming edge at $a_b$ in that search is its matching edge.

Form an auxiliary graph $F$ on $A$ by adding the edge $p_b a_b$ with label $b$ for every $b\in B$. These two endpoints are both adjacent to the label in $G$. The auxiliary graph is a forest. Indeed each edge has a unique deeper endpoint $a_b$, and each vertex can be the deeper endpoint of at most one edge. This rules out repeated edges and also a cycle, whose deepest vertex would have two such edges.

A forest has a matching and a vertex cover of the same size $r$. To see this, take both empty if there are no edges. Otherwise remove a leaf and its neighbor, apply induction, then add the removed edge to the matching and the neighbor to the cover. All removed edges meet the neighbor.

Choose such a matching and cover in $F$. Construct $D$ from the following vertices in $G$.

- Include the $r$ vertices of the cover. Each $b\in B$ has a neighbor among them because its labeled edge meets the cover.
- Include the $r$ labels of matched forest edges. These dominate the $2r$ vertices of $A$ covered by that matching.
- For each of the remaining $|A|-2r$ vertices of $A$, include one of its neighbors in $B$. Such a neighbor exists because $G$ has no isolated vertices.
- Include all of $C$. Every vertex in $C$ has its original matching mate there.

Every vertex has a neighbor in $D$, and

$$
\gamma_t(G)\le |D|\le r+r+(|A|-2r)+|C|=|A|+|C|\le|H|.
$$

This completes the proof.

## Equality on subdivided trees

Let $T$ be a tree with $m\ge2$ vertices and replace every edge by a path of length two. The original vertices $X$ form the unique maximum independent set of the resulting graph. Indeed any nonempty selection of $s$ inserted vertices excludes at least $s+1$ original vertices, because $s$ edges of a tree span a forest on at least $s+1$ endpoints. By Step 2 some maximum independent set is maximum critical. Uniqueness now gives $H=X$.

For any total dominating set, the chosen original vertices must meet every edge of $T$ to dominate the inserted vertices. The chosen inserted vertices must correspond to edges covering all original vertices. If there are $q$ chosen original vertices, each chosen edge touches at most one of the $m-q$ unchosen originals. Thus at least $m-q$ inserted vertices are needed. The theorem gives the matching upper bound, so $\gamma_t=|H|=m$.

## Finite checks and status

The accompanying `verify.py` independently computes both sides from their definitions. It enumerates all bipartite edge sets on fixed labeled sides of sizes $p\le q$ with $3\le p+q\le8$, keeping only connected graphs. Every isomorphism type in that range occurs, with possible repetitions. Of 53,509 connected cases, 643 attained equality. Run `python3 verify.py` with Python 3.10 or later.

The general argument is independent of the computation. This is a proposed proof for review. The dated register entry does not establish priority or acceptance by the curator.
