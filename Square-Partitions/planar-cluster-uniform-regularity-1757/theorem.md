# Uniform planar cluster regularity and the count of connected chambers

## 1. Results and conventions

A planar cluster is a finite list of pairwise essentially disjoint finite-perimeter sets $E_i\subset\mathbb R^2$ of prescribed finite positive areas $M_i$, $1\le i\le N$, with exterior $E_0$ the complement of their union. A **minimizer** means a global minimizer with exactly those areas of
$$
\mathcal P(E)=\tfrac12\sum_{i=0}^N P(E_i).
$$
Use the regular open representatives. A **chamber** means one entire prescribed label; a **face** is a connected open region of the complement of the interface graph. The same chamber may a priori have many faces. Include also the faces of label zero when discussing the graph. Write $\mu$ for length on the graph, counting each seam once.

**Theorem A (uniform estimates).** There are absolute constants $c,r_0>0$, $C<\infty$ such that for every planar minimizer with $M_i\ge1$, independently of $N$ and of the largest area:

1. For all $x$ and $0<r\le r_0$, $\mu(B_r(x))\le Cr$. For each face $f$ and each $x\in\partial f$, $|f\cap B_r(x)|\ge c r^2$ and $\mu(B_r(x))\ge c r$.
2. Every bounded face has area at least $c$ and perimeter at least $c$. Each prescribed chamber satisfies $P(E_i)\le C M_i$.
3. Every interface arc has absolute curvature at most $C$ and length at least $c$. For a single disk interpret its boundary as one arc.

For general prescribed areas, rescale lengths by the square root of the smallest area. These constants are not optimized. In particular no specific numerical component-area threshold such as $.01$ is asserted.

**Theorem B (unit areas).** When all $M_i=1$, at least $N-C\sqrt N$ chambers are simply connected with exactly six sides. The total number of components other than one largest component per prescribed chamber is at most $C\sqrt N$. Each chamber has at most a universal number of sides and components.

Theorem B obtains the order of the connectedness conclusion discussed in [Caroccia–DeMason–Maggi, Remark 1.4](https://cvgmt.sns.it/media/doc/paper/7294/CarocciaDeMasonMaggi_revised.pdf#page=5), without assuming their cell-area cutoff. It does **not** establish connectedness of every chamber. The last step uses the separate [planar metric excess proof](../planar-honeycomb-metric-stability-1736/theorem.md); Theorem A does not depend on any quantitative honeycomb theorem or on any pressure concentration statement.

The main idea is to improve an arbitrarily poor **common spatial scale** $s$ to $\sqrt s$ without changing the constants in two coarse estimates. The repair field has an invertible volume derivative for all labels together. Its second-order cost is controlled despite possibly large pressures by a determinant identity. Relabeling an entire face gives a lower bound on *each* of its signed curvatures; this leaves a genuinely negative second variation for a small face with at most five edges. This combination permits a bootstrap independent of the number of constraints.

## 2. Qualitative input and the two estimates to improve

The case $N=1$ follows by planar isoperimetry. For $N\ge2$ use the classical qualitative structure of a planar minimizer: a finite compact graph of embedded circular arcs or straight lines with triple junctions at $120^\circ$, and constants $p_i$ with $p_0=0$ giving signed curvatures $\kappa=p_i-p_j$ when the region on the left is $i$ and the region on the right is $j$. The sign is positive for the boundary of a round disk traversed counterclockwise. See [Paolini–Tamagnini, Definitions 2.1–2.2 and Theorem 2.3](https://cvgmt.sns.it/media/doc/paper/3120/cluster.pdf#page=4) and [Caroccia–DeMason–Maggi, Remark 1.1](https://cvgmt.sns.it/media/doc/paper/7294/CarocciaDeMasonMaggi_revised.pdf#page=4). No positivity assertion on $p_i$ is used.

The graph is connected by the usual sliding argument: otherwise slide an innermost component with its filled-in contents through its surrounding label to first contact with another component. This preserves areas, since the outside collar label is unchanged until contact. Coinciding arcs would reduce length, and a contact without common arcs gives a minimizing graph with at least four incident half-arcs at contact, impossible by regularity. The graph has no bridge because opposite sides of every open edge have different labels. The three sectors at a vertex are pairwise different faces for the same reason. Hence no face walk revisits a vertex, and every bounded face is a Jordan disk. A loop at a trivalent vertex would force a bridge. In particular every bounded face has at least two sides. These facts do not require any chamber to be connected.

We will improve the pair of estimates
$$
\mu(B_s(x))\le Hs\quad\text{for all }x,\qquad
P(E_i)\le H M_i/s\quad (1\le i\le N)
\tag{1}
$$
for a sufficiently large **fixed** $H$. They hold at all sufficiently small initial scales depending on the cluster. For example each point of this finite graph has a neighborhood with at most three smooth branches, each a graph of slope at most one over a line of its own. Compactness gives a positive scale below which every ball meeting the graph sees only a subset of such a neighborhood. Projection bounds the length there by $6\sqrt2\,s$. Individual perimeters are finite.

Set $p=\sum_i p_i\mathbf1_{E_i}$, $T=\tau\otimes\tau\,\mu$ for a unit tangent $\tau$. Take $L=\log(e/s)$, $R=\sqrt s$. In what follows $s$ is sufficiently small in terms of $H$; constants subscripted by $H$ depend on that choice but not on the cluster. We use two auxiliary arguments:

* [Repair, (R2)–(R7)](repair.md). If labels change on area $a$ with $aL\le c_H$, there is an exact area correction $F=\operatorname{id}+Y$ with $\|DY\|_\infty\le C_H aL$, $1/2\le J_F=\det DF\le2$. If $d_-$ is the deleted seam length and $d_+$ the added length before correction, minimality gives
$$
\tfrac12 d_-\le 2d_++\int(p-\widetilde p)J_F+C_H(L/s)a^2, \tag{2}
$$
where $\widetilde p$ uses the old pressures on the changed labels.
* [Small faces, (S1)–(S5)](stability.md). For every fixed $A$, at sufficiently small $s$ in terms of $A,H$, no bounded face has perimeter at most $A R$. This lemma uses only (1), the qualitative structure, the repair argument and the second variation. It does not use the improved estimates below.

## 3. Improving the scale

**Clearing a disk.** Recolor all of $B_t(x)$ with a label of highest pressure, including zero among the choices. This is admissible as an intermediate step even when that label was absent there. For $t\le4R$ the changed area is at most $\pi t^2$, so the repair is available for small $s$. The pressure term in (2) is nonpositive. All interior seams disappear and the new circle costs at most $2\pi t$. Therefore
$$
\mu(B_t(x))\le 8\pi t+C_H (L/s)t^4\le Kt
\qquad (0<t\le4R),\qquad K=30.
\tag{3}
$$
Here $L(4R)^3/s\to0$. Use generic cuts first and then monotonicity and approximation from below for open balls. The constant $K$ does not depend on $H$.

**Forests.** Use the small-face lemma with $A=5K$. No closed cycle can be contained in a disk of radius at most $3R$: a simple cycle would enclose at least one bounded face, of perimeter at most the length in the disk of radius $4R$ with the same center. For a generic cut of radius $r\le 3R$ the part inside is thus a finite forest, with all interior vertices trivalent and all leaves on the circle. If there are $m$ crossings, the number of cut edges is at most $2m$, by the degree formula on each tree, including single paths.

**Area density of a specified face.** Fix $x\in\partial f$ for any face $f$, of label $i$, and write $v=|f\cap B_R(x)|$. For almost every $r\in[R/2,R]$ let $m(r)$ count the crossings. Coarea and (3) give
$$
\int_{R/2}^R m(r)\,dr\le KR,\qquad
\int_{R/2}^R\mathcal H^1(f\cap\partial B_r(x))\,dr\le v.
$$
Thus choose a transverse cut with no vertex on it, $m(r)\le8K$ and $\mathcal H^1(f\cap\partial B_r(x))\le8v/R$. The part of the boundary of $f$ in the disk has length at least $R/2$: starting from $x$ along the face boundary one must reach the circle, since a cycle cannot lie in the disk. This also applies to the unbounded face. Therefore one of at most $16K$ cut edges on this boundary has length $l\ge \beta R$, $\beta=1/(32K)$. Let $j$ be its other label. Embeddedness of the circular or straight edge gives $|p_i-p_j|\le2\pi/l$.

Recolor just $f\cap B_r(x)$ to $j$. This removes at least $l$ of seam, adds at most $8v/R$ on the circle, and costs at most $4\pi v/(\beta R)$ in the pressure term. Hence (2) implies
$$
\tfrac12\beta R\le(16+4\pi/\beta)v/R+C_H(L/s)v^2.
$$
Since $v\le\pi R^2$, the last term is at most $v/R$ for sufficiently small $s$ by $LR^3/s\to0$. Thus
$$
|f\cap B_R(x)|\ge b R^2,\qquad
b=\frac{\beta}{2(17+4\pi/\beta)}>0.
\tag{4}
$$
The same reasoning gave $\mu(B_R(x))\ge R/2$. In particular none of these constants depends on $H$.

**Perimeter per area.** For each prescribed label take a maximal disjoint set of open balls of radius $R$ centered on its boundary. Each contains at least $bR^2$ of that label by (4), so there are at most $M_i/(bR^2)$. The doubled balls cover the boundary. By (3),
$$
 P(E_i)\le (2K/b) M_i/R.
\tag{5}
$$

## 4. Uniformity and completion of Theorem A

Fix $H\ge\max(10,K,2K/b)$, using only the numerical $K,b$ above. Choose a single $0<s_*<1/4$ sufficiently small for all the preceding steps at every $s\le s_*$, including the small-face lemma with $A=5K$. The bounds (3), (5) imply (1) at scale $R=\sqrt s$ with the **same** $H$. Although the choices of the initial scales in §2 depended on the cluster, this implication does not.

For any $0<r\le s_*$ start at $s=r^{2^m}$, with $m$ large enough for the given cluster's initial estimates to hold. Apply the improvement $m$ times to reach $r$. The last step gives the density and length bounds at that radius. Taking $r=s_*$ yields the perimeter per area bound with an absolute constant, and each bounded face has area at least $b s_*^2$ and perimeter at least $s_*/2$. This proves the first two conclusions. [The edge argument](edges.md) proves the last one: the forest bounds control local pressure *differences*, and replacing a group of nearby junctions by a shorter tree excludes arbitrarily short edges.

## 5. From metric excess to Theorem B

Now assume $M_i=1$ for all $i$, and set $\rho=12^{1/4}$ and $D=\mathcal P(E)-\rho N$. A patch of $N$ unit regular hexagons in rows of length $\lceil\sqrt N\rceil$ in axial lattice coordinates, with one possibly shorter last row, gives $D\le C\sqrt N$. Indeed only $O(\sqrt N)$ cells miss neighbors, and the cluster perimeter is $\rho N$ plus half the outside perimeter. The [planar metric estimate, (3)](../planar-honeycomb-metric-stability-1736/theorem.md) bounds the total perimeter of all but one largest component in each prescribed chamber by $CD$. Perimeters are additive in these face decompositions: two different components of one label have no common edge. By Theorem A the total number of those extra components is therefore at most $CD$. Also the perimeter bound and minimum edge length in Theorem A bound the number of sides per unit chamber.

For completeness, to count original six-sided chambers use the finite-network proof in [§§2–5 of the same metric estimate](../planar-honeycomb-metric-stability-1736/theorem.md), which applies to the present piecewise circular networks. It deletes edges of summed length $S\le CD$ and leaves a graph having at most $CD$ bounded faces outside the selected six-sided list, by its (7) and the selection argument. Each deleted arc consists of whole original edges: deletion only joins or removes arcs at existing vertices, with any retained bend ignored in the junction count. By Theorem A, at most $CD$ original edges are deleted. Their two sides and endpoints are incident to at most $CD$ original faces. Any bounded original face not incident to these deletions persists with the same sides and the same trivalent junctions: there is no deleted side along which it could merge, and no incident vertex can be lost. Distinct such faces remain distinct. Therefore at most $CD$ bounded original faces fail to have six sides. Together with the extra-component count and the Jordan disk property this proves Theorem B.

[Area repair](repair.md) · [small-face stability](stability.md) · [edge estimates](edges.md) · [sources and scope](sources.md).
