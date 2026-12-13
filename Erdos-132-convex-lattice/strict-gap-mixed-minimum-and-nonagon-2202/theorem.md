# Two five-vertex tree profiles on a strict nonagon: a small-minimum obstruction

Consider $19$ distinct planar sites with exactly nine strict convex-hull vertices. Suppose the entire diameter graph has three nontrivial components, two single edges and one of the following trees:

* a path on five vertices, or
* the five-vertex tree of degrees $3,2,1,1,1$ (a four-vertex path with an extra leaf at an internal vertex).

Scale the second-largest distance to one. Let $D>1$ be the diameter, $m$ the minimum, $p=D^2-1$, and $w=\sqrt{D^2-1/4}-\sqrt3/2$. A **mark** is a unit pair of strict hull vertices. A **center** is a strict hull vertex with a unit contact to a nonvertex. All multiplicities $\mu$ count unordered pairs of the original set.

**Theorem.** Suppose there are at most seven marks and **at least** seven centers. Under the strict gap
$$
                       m<w\quad\text{or equivalently}\quad
                            p>m^2+\sqrt3m ,
$$
we have $\mu(1)>19\Longrightarrow\mu(m)\le19$. In particular the diameter and one other distance are rare.

**Application to Erdős–Pach #132.** In a nineteen-point, exactly-nine-distance counterexample with nine strict hull vertices and one of these two diameter graphs, the mark bound follows from [1733](../n19-h9-nine-endpoints-at-most-seven-marks-1733/theorem.md) and the lower bound of seven centers from [1857](../n19-h9-seven-marks-weak-gap-excluded-1857/theorem.md). Thus the strict gap is impossible there. The proof does not settle $m\ge w$, other component counts, all nonagons or the unrestricted nineteen-point case. The general minimum-graph lemmas used here are proved separately in [mixed.md](mixed.md).

## 1. Scale and active minima

Write $A$ for the nine diameter endpoints. Each is strictly exposed by the tangent to its mate's diameter disk, so they are precisely the nine strict hull vertices. The other ten sites are the inactive sites. Select the two end edges in the five-vertex path, or the two end edges of a four-vertex path through the two internal vertices of the branching tree, and both single-edge components. We have four disjoint diameters.

Arrange their unoriented directions on a circle of length $\pi$. The directions are distinct: for two parallel diameters, oriented the same way, interchanging their heads would give a sum of two lengths at least $2D$, impossible by the bounds below. In general if the smaller projective angle is $\omega$, orient the vectors to make that angle; the norm of their sum is $2D\cos(\omega/2)$ and is at most the sum of the two lengths after exchanging heads. For two edges from different components this sum is at most two. For the selected pair in the same component it is at most $D+1$: on the five-vertex path all cross lengths are at most one and on the branching tree only the central edge could be a diameter.

At most one cyclic gap has ends in the same component. Each gap is at least the smaller projective angle of the corresponding pair. Thus
$$
            6\arccos(1/D)+2\arccos((1+1/D)/2)\le\pi.
$$
In particular $D<1.10$: at $1.10$ the two angles exceed $.425$ and $.30$ respectively by $\cos x\ge1-x^2/2$, whereas $6(.425)+2(.30)=3.15>\pi$. This bound and the strict gap permit the [mixed minimum theorem](mixed.md).

Let $\varepsilon=e_m(A)$ be the number of minimum edges inside $A$. The pairwise argument in [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md) shows that in a diameter forest with $D<5/4$ all active separations exceed $w$ except possibly between leaves with a common diameter mate. This is the local test **before** imposing the hypothesis on sibling distances in its Theorem 1: without a common mate the proof gives at least $p$ or $p/D$ for nondiametral pairs, and with a common mate and a nonleaf it gives the strict four-vertex-path comparison. Thus
$$
   \varepsilon=0\ \text{on the path},\qquad
   \varepsilon\le1\ \text{on the branching tree},
$$
since only the latter has a sibling pair. If $r$ counts active sites of diameter degree at least two, then $r=3,2$ respectively and $r+\varepsilon\le3$ in both cases.

## 2. Supported and unsupported sites

Every inactive site is within one of every other site. No two inactive sites are at one: a nonvertex cannot be farthest from any site, by strict convexity of squared distance on convex combinations of distinct vertices. Write $B$ for the inactive sites with a unit contact and $I$ for the others, $b=|B|$, $i=|I|$, so $b+i=10$. All unit supports of $B$ lie in $A$. By the [local degree lemma 1030](../second-distance-local-degree2-1030/README.md), each $B$ site has at most two active unit supports (a second inactive site exists). Let $j$ count those with two, and $e$ the number of marks.

Suppose $\mu(1)>19$. The unit count gives
$$
          20\le\mu(1)=e+b+j,\qquad
          3+i\le 10-e+i\le j\le10-i ,
$$
hence $i\le3$ and $7\le b\le10$.

Write $e_m(L)$ for the number of minimum edges within a class and $e_m(L,L')$ for the count across disjoint classes. By [mixed §§2–3](mixed.md), the minimum graph on $B$ has maximum degree two and no cycle of size at most ten. It is a union of paths, including one-vertex paths, with
$$
                        k=b-e_m(B)\ge1
$$
components. An $A$–$B$ minimum edge at a doubly supported site uses an active vertex of diameter degree at least two: both unit supports must be diameter mates of the same active vertex. No such active vertex or inactive site is used twice, by the matching assertion. Thus
$$
        e_m(A,B)\le b-j+r,\qquad
        L:=b-j+3-\varepsilon-e_m(A,B)\ge0.             \tag{1}
$$
This bound does not require classifying which support pairs are realized.

## 3. The deficit at the minimum

Let $\ell=e_m(I)$ and set
$$
                     M=3i-e_m(I,A\cup B).
$$
By [mixed §4](mixed.md), the sites of $I$ with three minimum neighbors in $A\cup B$ are independent in the minimum graph on $I$, and all other sites of $I$ have at most two such neighbors. Thus $M$ is at least the minimum vertex-cover size of that graph. In particular $M\ge\ell$ when $i\le2$ and $M\ge\ell-1$ when $i=3$: two edges require one vertex, three require two.

Counting unordered minimum edges by their classes gives
$$
 \begin{aligned}
 \mu(m)
   &=\varepsilon+e_m(A,B)+(b-k)+(3i-M)+\ell\\
   &=23+i-j-k-L-M+\ell\\
   &\le 20-k-L-M+\ell .
 \end{aligned}
$$
If $i\le2$ this is at most $19$. For $i=3$ it can reach $20$ only with $k=1$ and $L=0$.

In that last case $b=7$. All supported inactive sites are in the one connected minimum path on $B$. Any active site $P$ with a minimum neighbor in $B$ is at distance at most $7m<1$ from every site of $B$: use the incident edge and at most six path edges, with $m<.116$. But **every** center has a unit partner in $B$, since the ten nonvertices are precisely $B\cup I$ and sites in $I$ have no unit partner. Hence none of the at least seven centers can be such a $P$. By the matching assertion only the at most two noncenters remain, giving $e_m(A,B)+\varepsilon\le3$.

If $j=7$, the middle line in the count already gives at most $23+3-7-1+1=19$. Otherwise $j=6$ by the unit bound, and $L=0$ in (1) requires $e_m(A,B)+\varepsilon=7-6+3=4$, impossible. This proves the theorem. The diameter itself occurs on just six pairs. $\square$
