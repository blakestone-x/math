# Optional finite bridge for four diameter endpoints

**Claim (with classification inputs).** For $5\le n\le18$, a set of $n$ distinct planar points with exactly four diameter endpoints has two different realized distances occurring at most $n$ times each. This small-order argument does not require the no-unit-cut assumption. Combined with the [analytic estimate](theorem.md) it settles the no-unit-cut case with four diameter endpoints at every order $n\ge5$.

The imports are [Erdős and Fishburn, *Maximum planar sets that determine k distances*, Theorem 1, pp. 116–117](https://doi.org/10.1016/0012-365X(95)00153-N) and the computer-assisted [Amit and Claude (Anthropic), *The Largest Planar Seven-Distance Sets*, version 3, December 6, 2026](https://hexagonmath.org/pdf/2610.00534v3), Theorems 1, 16, 22 and 28, including the descriptions on pp. 16–17. The latter is a preprint, not treated here as externally refereed. We use the indicated classifications of arbitrary planar sets up to similarity. Neither the checker here nor this note re-verifies those classifications. In particular, the cases $17,18$ below need no eighteen-site search or seventeen-site census. For comparison there are also the repository's general [14–16](../finite-n14-16/README.md), [17](../../notes/Fathom-proof-batch-2026-12-11-992utc.md), and [18](../n18-complete-1013/theorem.md) proofs.

Suppose only the diameter is rare. There are $h\ge2$ diametral pairs, so the number $k$ of distinct nondiameter lengths is
$$
 k\le\left\lfloor\frac{\binom n2-2}{n+1}\right\rfloor
   =\left\lfloor\frac{n-3}{2}\right\rfloor .
$$
We use triangular coordinates with squared norm $u^2+uv+v^2$. Write $R_t$ for a regular $t$-gon and $R_t^+$ for it with its center.

## Orders through 13

For $n=6,8,10$ the respective bounds of $2,3,4$ total lengths are impossible by Erdős–Fishburn Theorem 1 (maxima $5,7,9$). For $n=5,7,9$ the same theorem lists the maximizers for $2,3,4$ lengths: respectively $R_5$; $R_7$ and $R_6^+$; and $R_9$ plus three other types. The regular polygons have all multiplicities at most $n$; $R_6^+$ has counts $12,6,3$ in increasing order of lengths.

Here are exact representatives of the three other nine-site types, following the [small-order calculations, §4.2](https://erdosproblems.ai/wiki/research/erdos_132/independent/large_distance_graph_and_convex_extension). The first two are triangular-coordinate sets; the third uses the complex plane and a primitive cube root $\xi$.
$$
 \begin{split}
 T_1&=\{(0,0),(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1),(1,1),(-1,2)\},\\
 T_2&=\{(0,0),(1,0),(0,1),(-1,1),(1,-1),(1,1),(-1,0),(2,-1),(0,2)\},\\
 T_3&=\{z\xi^j:z\in\{1,1+\sqrt3,-2-\sqrt3\},\ j=0,1,2\}.
 \end{split}
$$
The multiplicities in increasing order are $(16,9,7,4),(15,9,6,6),(6,18,6,6)$ by direct pair counting. For $T_3$ the squared distances between different signed radii $x,y$ are $(x-y)^2$ and $x^2+xy+y^2$ with counts three and six; within one triangle the squared side is $3x^2$. The four spectra including the regular nonagon are distinct and so exhaust the list. Each has at least two rare distances.

For $n=11,12,13$ the bounds are $5,5,6$ total lengths. Amit–Claude Theorem 28 gives respectively four, one and three types. Put
$$
 U=\{(u,v):u,v\in\mathbb Z_{\ge0},\ u+v\le4\}
       \setminus\{(0,0),(4,0),(0,4)\},\qquad
 H=\{(u,v)\in\mathbb Z^2:u^2+uv+v^2\in\{0,1,3\}\}.
$$
For eleven sites take $R_{11}$ and the three deletions of $(0,1),(0,2),(1,1)$ respectively from $U$. These give four different spectra: all elevens, then
$$
 (21,13,10,9,2),\quad(20,12,10,10,3),\quad(18,12,10,12,3).
$$
For twelve sites $U$ has counts $(24,15,12,12,3)$. For thirteen sites take $R_{13},R_{12}^+$ and $H$; the augmented regular dodecagon has counts $(12,24,12,12,12,6)$ since its radius is the two-step chord, and $H$ has $(24,18,15,12,6,3)$. These exhaust the classifications and all give at least two rare distances.

## Orders 14 through 16

The global bound is at most seven lengths. By Amit–Claude Theorems 1, 16, 22 and the paragraph following the proof of Theorem 22, the lattice cases are subsets of
$$
 \begin{split}
 E_1&=H\cup\{(-2,0),(-2,2),(0,-2)\},\\
 E_2&=H\cup\{(-2,0),(0,2),(2,-2)\},\\
 F_0&=(H\setminus\{(-1,-1),(-2,1)\})\cup\{(2,0),(0,2),(-2,2),(2,1)\}.
 \end{split}
$$
They retain all seven squared lengths $1,3,4,7,9,12,13$ by Theorem 28, and the last three have respective multiplicities bounded by $9,6,6$ already in the parents. The nonlattice cases are $R_{14},R_{15}$, a one-vertex deletion of $R_{15}$, and $R_{13}^+$. The deletion has thirteen occurrences of each chord length; the radius in $R_{13}^+$ is distinct from every chord. Again there are at least two rare lengths.

## Orders 17 and 18

The diameter graph on four endpoints has a nonedge (four equidistant points in the plane are impossible). Delete the two other endpoints. The remaining $n-2$ sites have no diameter of the original set and determine at most seven distances. They have exactly seven by Theorem 28. Thus these distances are **all** the original nondiameter distances. Theorem 1(2) for sixteen residual sites gives $E_1,E_2$; Theorem 16 for fifteen gives $R_{15},F_0$ and the one-point deletions of $E_1,E_2$.

In the lattice cases any circle of radius $\sqrt{13}$ meets the residual set in at most three sites. In fact any triangle on such a circle with squared sides $x,y,z$ in the indicated list must satisfy
$$
 xyz=13(2xy+2xz+2yz-x^2-y^2-z^2)
$$
by the circumradius formula. Testing the 84 unordered triples with repetitions gives only $\{3,4,13\}$. Four residual sites on the circle would have pairwise angular separations at most $\pi/3$ and hence lie in one such arc (unwrap around one site). The first three would then have strictly smaller largest chord than the first and fourth, contradicting this triple test. The old length $\sqrt{13}$ therefore has at most $6+2\cdot3+1=13$ occurrences after restoring both sites, a contradiction.

Finally consider $R_{15}$ normalized to circumradius one. No new point can have all its distances to these fifteen vertices among the seven old lengths and a single larger length. The center fails because its radius is not a chord. For a noncentral point each length occurs at most twice, by circle intersection, so there must be seven equal pairs and one singleton. Reflection in the line joining the center to the point interchanges each pair and fixes the remaining vertex (the sum of the vertex vectors is zero). Place that vertex at $(1,0)$ and the new point at $(x,0)$. Write $c_j=\cos(2\pi j/15)$ for $0\le j\le7$. The squared distances are $1+x^2-2xc_j$.

If $x<0$, the singleton length is the largest, so the seven squared distances for $1\le j\le7$ are precisely the old squared chords $2-2c_j$ in some order. Comparing ranges gives $|x|=1$; comparing sums using $\sum_{j=1}^7c_j=-1/2$ gives $7(1+x^2)+x=15$, impossible. This is the singleton extension argument of [§4.3 of the small-order calculations](https://erdosproblems.ai/wiki/research/erdos_132/independent/large_distance_graph_and_convex_extension). If $x>0$, the order instead gives $1+x^2-2xc_j=2-2c_{j+1}$ for $0\le j\le6$. Consecutive differences would make $(c_0-c_1),(c_1-c_2),(c_2-c_3)$ a geometric progression. They are proportional to $\sin u,\sin 3u,\sin 5u$ with $u=\pi/15$, impossible since $\sin^2 3u-\sin u\sin 5u=\sin^2 2u>0$. This excludes the last case.

The finite checker tests the arithmetic here, not the upstream classifications.
