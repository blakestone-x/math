# Total domination and complement edge neighborhoods

**Graffiti.pc 304 and 305 · 12 December 2026 · AI-assisted proofs for review**

Both inequalities hold for every connected simple graph on at least three vertices for which the maximum in the questions is defined. For 305 we can replace the ceiling by a floor except on a five-cycle and on graphs whose complements consist of a nonempty matching and possibly isolated vertices. These are exactly the exceptions.

## Statements and conventions

We use the formulas in Ermelinda DeLaViña's [*Written on the Wall II*, pp. 178–179](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=178), which display the complement bars. Both questions were announced March 1, 2007. The [curator's live list](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/) reports a candidate proof of 304 from Ji Qa on December 2, 2026, pending review. We make no priority claim for 304.

Let $G$ be a finite connected simple graph of order $n\ge3$. Write $N(v)$ for its open neighborhood. A total dominating set meets $N(v)$ for every vertex $v$, including its own members. Let $t=\gamma_t(G)$ be its minimum size.

Put $H=\overline G$. Let $f$ be the number of vertices maximizing $\lambda_H(v)=\alpha(H[N_H(v)])$, the independence number of their neighborhood in $H$. In terms of $G$ this is the largest size of a clique disjoint from the closed neighborhood $N[v]$. Put

$$
M=\max_{uv\in E(H)}|N_H(u)\cup N_H(v)|.
$$

Each edge neighborhood includes both endpoints. The assertions are

$$
\begin{aligned}
\text{304}\qquad & 2t\le M+f,\\
\text{305}\qquad & t\le \lceil 2M/3\rceil.
\end{aligned}
$$

**The complete-graph boundary matters.** If $G=K_n$, then $H$ has no edges, so there is no maximum in the displayed definition of $M$. The source statements do not specify a value on this empty family. If one instead defines the empty maximum to be zero, then $t=2$ and $f=n$, so 304 fails exactly for $K_3$ among complete graphs and 305 fails for every complete graph. The following proof covers all noncomplete graphs.

For nonadjacent vertices $u,v$ of $G$, the only vertices outside their complement edge neighborhood are their common neighbors in $G$. Thus, writing

$$
s=\min_{uv\in E(H)}|N(u)\cap N(v)|,
\qquad M=n-s,
$$

we can split the proof according to whether some nonedge has no common neighbor.

## 1. A pair at distance at least three

Suppose $s=0$. Then $M=n$. For 305 the Cockayne–Dawes–Hedetniemi bound [1] gives $t\le\lfloor 2n/3\rfloor$. Here is a short proof using the distance coloring argument in [2].

Take a spanning tree of $G$. For a star choose its center and one leaf. Otherwise color the tree by distance from a leaf modulo three and retain all vertices outside a largest color class. This retains at most $2n/3$ vertices. Every internal vertex has neighbors of both other colors. Whenever a retained leaf has an omitted neighbor, replace that leaf by its neighbor, taking the union if replacements coincide. Every originally retained internal vertex keeps a neighbor, since no leaf adjacent to it is replaced. Each originally omitted internal vertex has an internal neighbor because the tree is not a star, and that neighbor was retained and stays. Every leaf now has its neighbor in the set. This proves the bound.

For 304 choose a largest clique $Q$ of size $q$. Partition the outside vertices into $A$, with no neighbor in $Q$, and $B$, with a neighbor there. Write $a=|A|$ and $b=|B|$. Every vertex of $A$ attains local independence $q$ in $H$, which no vertex can exceed. Hence $f\ge a$.

We may arrange $q+b\ge4$. If $q\ge3$ then $b\ge1$ by connectedness and noncompleteness. If $q=2$, choose as $Q$ the middle edge of a four-vertex segment of a shortest path of length at least three. Its two exterior vertices lie in $B$.

Take one neighbor of each vertex of $A$. To dominate $Q\cup B$ we may take all of $Q$, or take one neighbor in $Q$ per vertex of $B$ and pad the selection inside $Q$ to at least two distinct vertices. Two such vertices dominate the entire clique, including one another. Thus

$$
t\le a+\min\{q,\max\{2,b\}\}
\le a+\frac{q+b}{2}=\frac{n+a}{2}\le\frac{M+f}{2}.
$$

The middle inequality uses $q+b\ge4$ if $b<2$, and the minimum of two numbers is at most their average otherwise.

## 2. Every nonedge has a common neighbor

Suppose $s\ge1$. If $t=2$ and $M\ge3$, both 304 and the floor version of 305 hold since $f\ge1$. If $M=2$ then $H$ consists of a nonempty matching and possibly isolated vertices. In this case $f$ counts the endpoints of the matching and is at least two. This proves 304 and the ceiling version of 305 for $t=2$. Conversely such a complement always gives $t=2$, since the endpoints of any edge of $G$ totally dominate $G$ when no vertex has two nonneighbors.

Now assume $t\ge3$. No vertex is universal, since a universal vertex and any neighbor would suffice. Let $\Delta$ and $\delta$ be the maximum and minimum degrees of $G$.

* Take a vertex $v$ of maximum degree and, for each nonneighbor outside $N[v]$, one common neighbor with $v$. This set includes $v$ and at least one of its neighbors. It totally dominates and gives $t\le n-\Delta$.
* Take a vertex of minimum degree and any $\delta-s+1$ of its neighbors. Since it has a nonneighbor we have $\delta\ge s$. The selected neighbors omit only $s-1$ of its neighbors, so every nonneighbor sees at least one selected vertex. This gives $t\le\delta-s+2$.

Adding yields

$$
2t\le n-s+2-(\Delta-\delta)\le M+2.
\tag{1}
$$

Whenever $M\ge2t-1$, this proves 304 since $f\ge1$. It also gives $2M\ge4t-2\ge3t$, proving the floor version of 305. It remains to handle equality $M=2t-2$.

## 3. The exceptional equality forces a five-cycle

Both constructions in Section 2 must then be optimal, and (1) forces regularity of degree $d=t+s-2$. Every vertex has $R=n-1-d=t-1\ge2$ nonneighbors outside its closed neighborhood.

Fix any vertex $v$. A vertex of $N(v)$ cannot see two vertices outside $N[v]$. Otherwise the first construction would save at least one vertex by choosing the same common neighbor twice. Counting edges between $N(v)$ and the $R$ nonneighbors gives

$$
sR\le d=R+s-1,
\qquad (s-1)(R-1)\le0.
$$

Thus $s=1$, $d=R$, and these edges form a perfect matching. This holds at every $v$. In particular every nonadjacent pair has exactly one common neighbor.

Each vertex of $N(v)$ has one neighbor outside $N[v]$ and is adjacent to $v$, so it has $d-2$ neighbors inside $N(v)$. The graph induced on $N(v)$ is a clique with a perfect matching removed. A missing pair has $v$ and the other $d-2$ vertices of $N(v)$ as common neighbors. Hence $d-1\le1$, forcing $d=2$. Since $n=1+d+R=5$ and $G$ is connected, $G=C_5$.

On $C_5$ we have $t=3$ since an adjacent pair misses a vertex and three consecutive vertices suffice. Also $M=4$ and $f=5$ by symmetry. Both original bounds hold, while $\lfloor 2M/3\rfloor=2$ fails. The matching case likewise needs its ceiling. This completes both proofs and identifies all exceptions to rounding down.

## Checks and references

Run `python3 verify.py` in this directory for an independent finite check on labeled connected graphs of orders three through six. The arguments above apply to all orders. The curator determines official status.

1. E. J. Cockayne, R. M. Dawes and S. T. Hedetniemi, [Total domination in graphs](https://doi.org/10.1002/net.3230100304), *Networks* **10** (1980), 211–219.
2. [AMS graph theory text, Theorem 7.52](https://www.ams.org/bookstore/pspdf/amstext-43-prev.pdf), attributing the spanning-tree distance coloring proof to Bickle (2013).
