# Six connected faces: the only topology below 2.94 is the pentagonal wheel

Use [the finite-network conventions and graph-dependent bound](theorem.md). Every one of the six labels occupies exactly one open face of area $1/6$. Count internal length once.

**Theorem (computer-assisted).** If $L<147/50$, the interface graph is a pentagonal cycle with exactly five branches, each an unbranched path from its own cycle vertex to a wall. Up to a square symmetry, one wall has two tips and every other wall has one. Thus four exterior faces each contain one square corner in their wall interval, one exterior face touches a single side, and one is interior. No restriction on the shapes of the arcs, on pressure differences or on symmetry of the network is imposed.

This is the combinatorial type in [Cox and Flikkema, Fig. 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf) and of [the exact polygonal witness](upper.py), whose length is strictly below the cutoff. In particular this class is nonempty. The proof gives a strict exclusion for every other finite connected-face topology. It does not show that the numerical candidate minimizes length within the wheel class. It makes no connectedness or regularity assertion about an unrestricted minimizer. In this finite connected-face class the companion's $2.91$ lower bound for a single interior face now applies to every competitor below $2.94$, hence to the infimum.

## 1. Reduction to three contact types

Use §3 of [the companion](theorem.md) with zero perturbation and $p=\sqrt{\pi/6}>.7236$. The components here are of the internal interface graph, not the chambers.

* With at least four components the perimeter sum $2L$ is at least $9p$. With three components or two including a cyclic one the coarse count is at least $8p$. In either latter case some component cuts out at least three groups since $\sum(f_C-1)=5$. That component has a nonsingleton group containing another component; its complement has at least two cells too. Relative isoperimetry lets this group pay $1$ instead of $p$ (and if off-wall it can pay $2$ instead of $2p$). Thus $2L\ge7p+1>5.88$. Two trees cost at least $1.21+1.74$ or $2.27+p$ by the companion's exact certificates.
* For a single component with at least three interior groups we again have $2L\ge9p$. With exactly two interior groups, there are four wall groups, each with one boundary interval. If one interval contains no corner, reflection in its wall gives that face perimeter at least $\sqrt2 p$, so $2L\ge(7+\sqrt2)p>5.88$. The only profile left with two interior groups is therefore $(1,1,1,1)$.
* The other possibilities are a six-tip tree and a five-tip unicyclic graph with one interior group. We use the same completed contact graphs and corner words as the companion, now at exact masses only.

## 2. Additional graph certificates

For two interior groups draw the adjacency graph in the disk as in §4 of the companion. Write $0,1,2,3$ for the four boundary groups and $4,5$ for the two interior ones. Include the rim.

If there is a boundary diagonal, make it $02$ by symmetry. Either both interior sites are in one of its two triangles or one is in each. Add all spokes from each to the three vertices of its triangle, and allow the edge between the two sites if in the same triangle. These are supergraphs, not claims of realizability. Otherwise the interior vertices share at most two boundary neighbors: three common neighbors together with an outside vertex joined to those neighbors would give a planar drawing of $K_{3,3}$, contrary to Euler's bipartite planar bound. Enlarge the common-neighbor set to any two containing all existing common neighbors, give each other boundary vertex to one of the two interior sites compatibly with existing edges, and allow edge $45$. This lists supergraphs covering all cases. Their eight representatives after boundary symmetries are checked directly.

[topology.py](topology.py) takes the same canonical case lists and checks (6)–(7) of the companion using [the original polygons](polygons.json), with [22 supplemental polygon lists](additional.json) for new cases and those needing a tighter wall or area bound. From the two original lists it omits exactly these orbits (the rim edges are implicit):

1. **Star:** six-tip tree, corner counts $(0,1,0,1,1,1)$, diagonals $02,24,40$.
2. **Wheel:** five-tip unicyclic graph, counts $(0,1,1,1,1)$, no outer diagonals, interior site joined to all five boundary groups.

The minimum certified bounds among the other 163 tree, 155 one-interior and 8 two-interior representatives are respectively $2.940391$, $2.945167$ and $3.006532$. The [exact replay](topology_replay.txt) uses the verifier of the companion. The two exceptions require reading the actual graph from a completion.

In a trivalent six-tip tree, suppressing bends, each of its three internal edges produces a bipartition of the tips into two consecutive groups each of size at least two. Both sides branch, and distinct edges give distinct bipartitions: between them a third branch leads to a tip. The two face intervals at the ends of such a split are the faces incident to that edge, as is seen by following the edge on either side up to the wall in the planar tree. Equivalently an arc crossing the edge once and otherwise running through its two incident faces to their wall intervals realizes that split. These are distinct diagonals, so the actual graph already has every edge of its completion. For the star exception the three diagonals each cut off a pair of tips: pairs $(1,2),(3,4),(5,0)$, numbering the interval from tip $i$ to $i+1$ by $i$. Each pair has one common junction, linked to the remaining central junction. We exclude it below.

For the unicyclic exception the actual graph has no boundary diagonal, whether or not all completed spokes were initially known to be present. Every branch leaving the unique cycle is a tree reaching the wall. If such a tree had a fork, a most distant fork in the rooted tree would have two terminal tips. They are consecutive on the boundary: their path cuts off a sector and all other branches are on the side of its incoming stem. The stem is between the two exterior faces flanking that sector, giving a boundary diagonal. Thus each branch is unbranched. Trivalence now gives one branch per cycle vertex and five distinct cycle vertices. The corner profile gives the required wall distribution. This proves the conclusion subject to the star exclusion.

## 3. Signed-area bound with a secant correction

This last case uses a refinement of [the earlier five-tip certificate, §§2–5](https://github.com/blakestone-x/math/blob/f4c164de8ec51327ea0df2be2e212ed376883b88/Square-Partitions/five-equal-areas-connected-faces-wheel-minimum-1479/theorem.md). On an edge of length $\ell$ let $b$ be endpoint distance, or the perpendicular distance of its interior endpoint to the wall for a wall arm. Orient an internal edge in the specified direction below and close it with the reverse chord to measure signed area $e$. Orient a wall arm from tip to junction, start its area loop at the perpendicular foot, follow the wall to the tip and the arm to the junction, then return directly to the foot. For either sign,
$$
 e^2\le \ell^2(\ell^2-b^2)/m\le 2\ell^3(\ell-b)/m,
 \quad m=12\ \text{internally},\quad m=3\ \text{at a wall}.
$$
Indeed in oriented coordinates with chord or inward perpendicular horizontal and with origin at the chord start or foot, parameterize the edge at speed $\ell$ on $[0,1]$. Then $e=\int x y'$, $\int(y')^2\le\ell^2-b^2$ and at a wall $\int x^2\le\ell^2/3$. For an internal edge one can subtract the mean of $x$ and use $\int(x-\bar x)^2=\frac12\int\!\int(x(t)-x(s))^2\,dt\,ds\le\ell^2/12$. No graph or monotonicity hypothesis on an arm is used.

Suppose $d\le\ell\le U$ and $b'\le b$. For any real $g$ and $0<\alpha\le1$, the preceding inequality and completing the square imply
$$
 \ell\ge \alpha b'+ge+
 \min_{y\in\{d,U\}}\left[(1-\alpha)y-\frac{g^2y^3}{2m\alpha}\right]. \tag{8}
$$
In fact $ge\le\alpha(\ell-b)+g^2\ell^3/(2m\alpha)$, and the bracketed function is concave for $y\ge0$, so its minimum on the length interval is at an endpoint. The choice of $\alpha$ is independent on each edge. Taking only $\alpha=1$ discards the benefit of the short endpoint; it led to an unnecessarily large exploratory search and is not used as a separate exclusion.

## 4. Geometry of the star

Number the three peripheral junctions $J_0,J_1,J_2$ and the center $C$. The inward arms from tips $0,\ldots,5$ have wall indices and incident peripheral indices
$$
 w=(0,0,1,1,2,3),\qquad j=(2,0,0,1,1,2).
$$
Sides are bottom, right, top, left, traversed counterclockwise. Orient spokes $6+k$ from $J_k$ to $C$. Around face $i=0,\ldots,4$, traverse the wall interval, enter on arm $i+1$, follow its spoke, return along the previous spoke in reverse, and exit on arm $i$ in reverse, cancelling a retraced spoke when the indices coincide. This gives the $5\times9$ matrix $B$ in [star.cpp](star.cpp): $+1$ on arm $i+1$ and spoke $6+j_{i+1}$, $-1$ on arm $i$ and spoke $6+j_i$, added with cancellation.

For a wall $s$ and $J=(x,y)$, the integral of $x\,dy-y\,dx$ along the positive square boundary from the origin to the foot and then directly to $J$ is, respectively,
$$
 F_s(J)=xy,\quad (2-x)y,\quad 2(1-x)+xy,\quad 2-xy.
$$
Set $f_i=F_{w_i}(J_{j_i})+\det(J_{j_i},C)$. The five signed area residuals are
$$
 r_i=1/6-(f_{i+1}-f_i)/2=(Be)_i. \tag{9}
$$
This is Green's formula: the chord baseline uses the feet rather than the true tips, and the signed wall-loop corrections include their entire difference. Foot order does not matter. The sixth area is redundant.

## 5. Integer box proof

[star.cpp](star.cpp) covers the eight coordinates of the four junctions by closed boxes starting with $[0,1]^8$. Assume for contradiction $L\le T/R$, where $Q=2048$, $D=2048$, $H=256$, $R=QD$, $T=\lceil2.94R\rceil$. Box endpoints have denominator $Q$.

**Length intervals.** On each box the verifier computes lower bounds $d_k$ in units $1/R$ by distance to the given wall or between the two endpoint boxes, rounding down. For tips $i<j$ the interior path closes against a wall arc through $c=w_j-w_i$ corners, enclosing $b=j-i$ cells. If $c>2$, take the complementary side with $(4-c,6-b)$. With two corners the path joins opposite sides and costs at least 1. With zero or one corner, reflect in the one or two incident walls and use planar isoperimetry to obtain $\sqrt{(2-c)\pi b/6}$. These path bounds use the actual arcs. The checker rounds them down with $\pi>3.14159$, stores them by edge masks and adds bounds on disjoint masks only. For any stored mask $S$ with bound $b_S$ use
$$
 z_S=b_S+\sum_{k\notin S}d_k.
$$
Include the empty mask. In integer length units, $z_S>T$ excludes the box. Otherwise for $k\notin S$ an upper bound is $T-z_S+d_k$; use the minimum of all such bounds as $U_k$.

**Dual and scale.** On a surviving box use any fixed multipliers $p_i/H$ with $|p_i|\le8H$ for (9), giving $g_k=l_k/H$ in (8), $l=B^Tp$. Use the exact wall distance for $b'$ on arms. On a spoke take the dot product of the endpoint difference with a fixed support vector $u/D$ of checked norm at most one. The integer numerator of this lower support in length units $1/R$ is $b'_k R$. Let $\alpha_k=a_k/256$ with checked $128\le a_k\le256$. Put
$$
 X=24H^2R^2,\qquad Y=2HD^2R,\qquad
 v_i=2Q^2-6Q^2(f_{i+1}-f_i)=12Q^2 r_i.
$$
Multiplying the sum of (8) minus $T/R$ by $24H^2R^3$ gives the following score, rounded **down** only on the penalties:
$$
 -XT+Y\sum_i p_i v_i+
 \sum_k\left[ X\alpha_k(R b'_k)+
 \min_{y\in\{d_k,U_k\}}\left\{
 X(1-\alpha_k)y-\left\lceil\frac{(12/m_k)l_k^2 y^3}{\alpha_k}\right\rceil
 \right\}\right]. \tag{10}
$$
All $d_k,U_k$ in (10) are integer numerators. To evaluate the residual term, the code uses
$$
 \sum p_i v_i=2Q^2\sum p_i-6Q^2\left(
 \sum_{i<6}l_i F_{w_i}(J_{j_i})+\sum_{k<3}l_{6+k}\det(J_k,C)\right).
$$
Only the first five multipliers enter; the code pads them by a final zero. All bounds, weights, multipliers and supports in (10) are fixed for this box. Thus (10) is affine separately in each coordinate. For each of the four vertex choices for $C$ the three remaining junction contributions are independent, so one can sum the three minima over four choices each. This is exactly minimization over all $4^4$ vertices, not a sample. A strictly positive score at every vertex excludes the whole box by multilinear interpolation.

**Search and arithmetic.** The integer iteration in `suggest`, clipping, support selection and secant-weight search propose values only. The proof needs no accuracy claim for those choices. The code checks admissible ranges. Numerators of lengths satisfy $U_k\le T<2^{24}$; $|l_k|\le16H=2^{12}$ because each incidence column has at most two nonzero entries. Squared lengths and their three-term sums fit signed 64 bits. Each unscaled coordinate determinant is bounded by $Q^2$ in grid units and each flux by $2Q^2$. Thus the residual and suggestion calculations before wide-integer operations fit signed 64 bits: in particular the right-side numerator is below $2^{51}$, each matrix entry below $2^{25}$, and each of the five products added in a suggestion row below $2^{37}$. In 128-bit arithmetic the largest possible penalty numerator before division is bounded by $4(16H)^2(2^{24})^3 256+256<2^{107}$; both comparison products in the secant search, all scaled length and residual terms and their sums have magnitude below $2^{116}$. The initial sentinel $2^{120}$ exceeds any attainable branch score. All integer roots check the adjacent squares. The replay also uses an undefined-behavior sanitizer.

An unresolved box is bisected in the next cyclic coordinate. Both closed children are retained. Exhausting the grid without exclusion aborts. [Replay](star_replay.txt) visits 607,123 boxes with 86,470 path leaves and 217,092 dual leaves, maximum depth 41. This excludes the star at $L\le12331254/4194304\ge2.94$. Together with §§1–2 it proves the theorem.

## Reproduction

First run the three checks of [the companion](theorem.md). Then:

```sh
python3 -B topology.py > topology_actual.txt && diff -u topology_replay.txt topology_actual.txt
g++ -O3 -std=c++17 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all star.cpp -o star
./star > star_actual.txt && diff -u star_replay.txt star_actual.txt
```

Neither the numerical table in the cited paper nor the optimizer used to suggest polygons is an input to these checks.

