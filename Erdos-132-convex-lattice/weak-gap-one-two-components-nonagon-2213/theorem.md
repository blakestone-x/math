# Weak-gap nonagons with at most two diameter components: reduction to one marked hinge

A counterexample here means a set of $19$ distinct planar points with fewer than two distinct realized distances each occurring on at most $19$ unordered pairs. Assume **exactly nine distinct distances and nine strict convex-hull vertices**. Normalize the second-largest distance to one, call any distance below one low, and write
$$
 D>1\ \text{for the diameter},\quad p=D^2-1,\quad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\quad m\ \text{for the minimum}.
$$

**Reduction theorem.** Suppose the diameter graph is a forest with $g\le2$ nontrivial components and $m\ge w$, equivalently $p\le m^2+\sqrt3m$ including equality. Then $g=2$, $0<p<.16$, and necessarily the following configuration occurs, up to relabeling and reflection:

* There are eight diameter endpoints, in cyclic order $P,X,Q,A,B,U,V,Y$. Their diameter edges are $PU,XU,QU,QV,AY,BY$. The other strict vertex is diameter-inactive.
* The original five unit pairs among the eight endpoints are $QY,AV,UY,BP,XV$. The remaining hull unit pair uses the inactive vertex.
* There is a nonvertex at unit distance from each indicated pair $Q,A$; $Y,V$; $B,U$; $P,Y$, one distinct nonvertex per pair, with no other unit support at any of the four sites.
* Write $r=PY,\ s=YV,\ u=UB,\ t=QA$. Then $ru=st=p$ and all four lengths lie in $[\sqrt{p/2},\sqrt{2p}]$. Also the internal turn $\beta=\angle UQV$ satisfies $.45<\beta<\pi/3$ (radians).

This is a necessary profile only. We do not infer realizability, settle this profile here, or treat the strict gap or larger component counts.

## 1. Full-set inputs

The diameter is rare by acyclicity, so every other length occurs on at least twenty pairs. By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md) the low palette satisfies
$$
   0<m=\lambda_1<\cdots<\lambda_7<\lambda_8=1,\qquad
                      \lambda_{i+1}\le2\lambda_i .
$$
A diameter endpoint is called active. The active sites are strictly exposed by the tangents to their mates' diameter disks. A nonvertex is never a farthest site from any point, by strict convexity of squared distance on convex combinations. In particular nonvertices are inactive, within one of every site, and a unit neighbor of a nonvertex must be active. A **center** is a hull vertex with a unit contact to a nonvertex. The [1589 roll-up](../../notes/Fathom-proof-batch-2026-12-12-1589utc.md) and [1857](../n19-h9-seven-marks-weak-gap-excluded-1857/theorem.md) give exactly seven centers. Thus the active count $a$ is at least seven, and [1687](../n19-h9-seven-diameter-endpoints-excluded-1687/theorem.md) excludes seven, leaving $a=8$ or $9$. There is at most one inactive hull vertex, so no unit pair has two inactive ends.

Let $e$ count the **marks**, or unit hull pairs. Bounds [1756](../n19-h9-eight-endpoints-at-most-seven-marks-1756/theorem.md) and [1733](../n19-h9-nine-endpoints-at-most-seven-marks-1733/theorem.md) give $e\le7$. By 1857 the weak gap excludes seven, so $e\le6$. By [1030](../second-distance-local-degree2-1030/README.md) each inactive site has at most two active unit partners since there is another inactive site. Among the ten nonvertices let $j$ count those with two unit contacts (doubles), and $i$ those with none. Then
$$
                 20\le\mu(1)=e+10-i+j,\qquad j\ge4+i.      \tag{1}
$$

## 2. The reduced paths and all their arcs

Use [1867, The jump word and Where marks can occur](../second-distance-occupancy-defect-1867/theorem.md) and [1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md). We recall the precise structural and counting facts needed. Throughout, disjoint diameters cross strictly: otherwise the two diagonals of the strict quadrilateral have sum greater than $2D$ by the strict triangle inequalities. Likewise a noncrossing mark and disjoint diameter require **both** diagonals to be diameters.

On the active polygon the lifted oriented diameter list advances one or both endpoints by one place, switching the two coordinates after one half-period. In that half-period there are $a-g$ entries and the total coordinate increment is $a$, so there are $g$ simultaneous jumps. The runs separated by these jumps give the components, in two opposite blocks each. Within a run each next edge shares one endpoint with the last. Each simultaneous jump supplies two ordinary gaps, one per block row; its two candidate marks are the cross legs between the two facing diameters. All other gaps are single-step gaps, called seams, with their two bounding letters having a common diameter mate.

Delete the strictly intermediate mates in each fan of diameter neighbors. They are leaves; both extreme mates survive. This leaves an induced union of $g$ paths on $a'$ vertices. Each component originally of at least three vertices still has at least three. Neither endpoint of an ordinary gap is deleted, since a deleted letter is bracketed in its changing coordinate by two single steps. Thus the same ordinary gaps remain. Each reduced seam still joins two mates at the same pivot, possibly spanning deleted leaves. In the reduced paths the single steps alternate coordinates within each run. Their first and last diameter edges are the terminal edges of their path: each has a leaf at the end not shared with the next edge of the run. For a one-edge path use this same edge at both ends. Hence a path of at least four vertices has at least two letters in each of its opposite blocks, a path of order three has one singleton block (the pivot), and an edge has two singleton blocks.

For $\beta_0$ the number of components of at least three vertices, the count of unit pairs on the **original** active vertices satisfies
$$
                e_A\le a'-\beta_0 .                       \tag{2}
$$
More precisely, besides the $2g$ ordinary-leg candidates, at most $a'-2g-\beta_0$ candidates are possible. Indeed, by the cited jump count these are the unlike consecutive single-step pairs, one possible mark each. Equal successive changes count the $a-a'$ removed leaves; the first single step on each nontrivial run gives no unlike pair. An unlike pair uses the two free ends of the three-edge subpath described by its consecutive entries. This accounting does not delete the possible marks at intermediate leaves.

Let $K$ be the intersection of the unit disks at the retained vertices. The disks at removed leaves strictly contain $K$. At a pivot, the radius-$D$ circle through the fan extremes meets the unit disk about any point of $K$ in a short arc containing the two extremes, since $D>1$. The intermediate mates are strictly inside that disk. In particular no inactive site has a unit contact with a removed leaf, including the possible inactive hull vertex. All seven centers are retained, so $a'\ge7$.

There are at least three disjoint diameters by taking matchings on the one or two paths. For two disjoint diameters, orient their vectors through the smaller projective angle; exchanging heads bounds the norm of the sum by $D+1$, since two additional diameters on the four vertices would make a cycle. Some two of the three directions on the circle of length $\pi$ have gap at most $\pi/3$. Thus $\sqrt3 D\le D+1$ and $D<1.367<\sqrt3$.

### Every reduced seam gives a genuine but unoccupied junction

For a reduced seam $L,M$ with common mate $O$, write $z=LM$. We have $z<1$. Take a diameter disjoint from $L,O,M$: in another component if possible, otherwise outside this consecutive triple of the path of order at least seven (some remaining subpath has at least two vertices). It crosses $OL,OM$ and so has $L,M$ strictly on the same side. A unit $LM$ would require both diagonals to be diameters, giving a cycle with the chosen edge and $LO,OM$. The length $D$ itself would give a triangle.

Put $L,M=(\mp z/2,0),\ O=(0,h_D)$ with $h_D=\sqrt{D^2-z^2/4}$ and $J=(0,h)$ with $h=\sqrt{1-z^2/4}$. This common unit point is strict at the pivot since
$$
                     OJ=h_D-h<w<1 .
$$
For another retained center $W$ within one of $L,M$, the same holds at $W$ since $J$ is strictly inside triangle $LMO$ and $WO\le1$ (the pivot has retained degree two). If $W$ is at $D$ from one of $L,M$, it is at most one from the other by acyclicity. Writing $W=(x,y)$ gives
$$
 |x|\ge p/(2z)>(h_D-h)/2,\quad
 y^2=h_D^2-z|x|-x^2<(h_D+h)^2/4 .
$$
Here $h_D+h>z$. Hence $WJ<WO\le1$. Thus $J$ is a transverse transition between positive arcs of the two circles. It cannot be an actual site since $OJ<w\le m$; the other intersection has distance at least $\sqrt3>D$ from $O$.

Every vertex belonging to one of these seam pairs has a positive arc. The others are endpoints of single edges or the pivot of a three-vertex path. For each such center, take a unit step toward a leaf mate. At every center distinct from the two ends and within one of both, strictness follows by convexity on the diameter. At the possible other mate of the pivot the squared distance is bounded by $(D-1)^2+1/D<1$ by the mate spacing $z<1$ and $D<1.367$. The chosen leaf is at distance $D-1<1$. Thus all retained circles have positive arcs.

The arcs are connected and in cyclic order, as in 1867: each disk cuts a short arc on another circle, and an outward direction at a unit support has its negative strictly exposing the corresponding center. The intersection has interior by taking the midpoint of two distinct inactive sites. Each actual double has just two tight circles and gives a transition between consecutive positive arcs. Distinct doubles give distinct transitions. These facts also hold for a doubly supported inactive hull vertex.

## 3. Occupied ordinary gaps and three induced diameters

Only the $2g$ ordinary transitions can be occupied. Together with (1) this gives
$$
            g=2,\qquad e=6,\qquad j=4,\qquad i=0.
$$
Each ordinary gap carries one double nonvertex; no transition remains for any further double. The possible inactive hull vertex thus has at most one mark. If both paths have order at least four, all four blocks have distinct ends, so the four ordinary gaps use eight distinct centers, impossible. The shorter path has order two or three.

Suppose the longer path has order at least five. Write the four cyclic blocks as $L_0,S_0,L_1,S_1$, long and short alternating, with $S_0$ a singleton $C$. Use first and last letters $u',u$ of $L_0$, $v',v$ of $L_1$, and $B,B'$ of $S_1$ (possibly $B=B'$). The long terminal edges are $uv,u'v'$; they induce exactly those two diameters on their four endpoints because the path has order at least five. The short terminal edges are $CB,CB'$. The four realized double supports are
$$
                       uC,\quad vB,\quad Cv',\quad B'u'.
$$
The four pairs of centers just displayed have low lengths. For either of the first two use the disjoint diameter $u'v'$: the pair is consecutive on the reduced polygon, hence does not cross this diameter, and one diagonal is cross-component. For the other two use $uv$.

Apply the [local theorem 1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md) twice. Its six labels in cyclic order $(B_0,P_0,K_0,F_0,Q_0,O_0)$ and the three occupied pairs $B_0P_0,F_0Q_0,P_0K_0$ are:
$$
\begin{array}{c|c|c}
 &\text{six cyclic letters}&\text{three support pairs}\\ \hline
 1&(u,C,v',v,B,u')& uC,\ vB,\ Cv'\\
 2&(v',C,u,u',B',v)& v'C,\ u'B',\ Cu .
\end{array}
$$
The second order is reversed. Each six-set induces exactly $B_0F_0,P_0Q_0,K_0O_0$ as diameters. In each reading the ten nonvertices are mutually low and within one of all six letters; the three indicated doubles are actual distinct sites with just the indicated supports, and §1 provides the common ratio palette. Thus the pairs $B_0Q_0,P_0F_0$ are low in both readings. This removes all four ordinary marks, leaving by (2) at most $a'-\beta_0-4\le4$ active marks plus at most one further hull mark, a contradiction.

The reduced path orders are therefore exactly four and three, with $a'=7$, $\beta_0=2$. Equation (2) gives $e_A\le5$. Thus $a=8$, the inactive hull vertex $T$ has exactly one mark, and $e_A=5$. There was exactly one removed intermediate leaf. The four ordinary legs and the sole unlike-pair candidate are **all unit**.

## 4. Two full trapezoids force a long seam

Name the retained cyclic order
$$
                            P,Q,A,B,U,V,Y
$$
with long terminal diameters $PU,QV$, short fork $A-Y-B$, and the remaining long diameter either $QU$ or $PV$. The two active blocks of each path determine this spelling; both choices of the central hinge edge must be treated. The original tree pair is either a bare four-vertex path with a three-leaf star, or the degree-$3,2,1,1,1$ tree with a two-leaf star. The removed leaf lies between same-pivot mates, not in an ordinary gap.

The ordinary legs are $QY,AV,UY,BP$, all unit. The ordinary gaps $QA,VY,BU,YP$ all have selected double contacts. Consider the crossed trapezoid $Q,A,V,Y$: reflection across the perpendicular bisector of $QA$ exchanges $V,Y$ by their interchanged distances to $Q,A$ on the same side. In coordinates with $Y,V=(\mp s/2,0)$, we thus have $Q,A=(\mp t/2,k)$ where
$$
 s=YV,\quad t=QA,\quad k=\sqrt{1-(s-t)^2/4},\quad st=p
$$
by subtracting squared leg from squared diagonal. Write similarly $r=YP,\ u=UB$, so $ru=p$.

The double at $Q,A$ is the lower intersection $E=(0,k-\sqrt{1-t^2/4})$. Indeed $s,t\le1$ as neither gap is a diameter; the upper intersection is at height at least $\sqrt3>D$ above $Y,V$. The lower intersection is the **unique** point of minimum height in the two unit disks at $Q,A$. All inactive sites belong to both, and all active sites other than $Y,V$ lie strictly above the base line, because $Y,V$ are consecutive active vertices. If $E$ had negative height it would itself be a strictly exposed site, impossible for a nonvertex. Thus
$$
          k\ge\sqrt{1-t^2/4},\qquad s\le2t .
$$
Every inactive site has nonnegative height, so $T$ cannot be on this gap, where a strict hull vertex would have negative height. The argument with the bases exchanged uses the actual double at $Y,V$. Applying the same test to both gaps of the other jump gives
$$
    \sqrt{p/2}\le r,s,u,t\le\sqrt{2p}.                       \tag{3}
$$
Boundary equality is allowed.

Consequently $T$ lies between two **original** successive active letters of a seam. Say their separation is $z$ and their common pivot $O$. Its only possible unit support is $O$ by 1867 (the opposite interval of a single step is just the pivot). In any case $TO\le1$. Since $T$ is strictly across the seam line from $O$,
$$
         1\ge TO>\sqrt{D^2-z^2/4},\qquad z>2\sqrt p.           \tag{4}
$$
The original gap lies in one reduced seam; splitting a short fan arc can only shorten its chord. Thus **at least one** of $PQ,UV,AB$ exceeds $2\sqrt p$. All three are below one by §2, so $p<1/4$.

## 5. The two angular orders

All angles below are in radians. For a base $l\in\{r,s\}$ and its opposite base $b=p/l$ write
$$
     \phi(l)=\arccos\frac{D^2+1-l^2}{2D},\qquad
     \rho_l=\phi(b).
$$
They are the angles opposite these lengths in triangles with other sides $D,1$. In particular $\rho_r=\angle UYB,\ \rho_s=\angle QYA$. From the order $P,Q,A,B,U,V$ of the rays at $Y$,
$$
            \gamma:=\angle QYU=\rho_s+\angle AYB+\rho_r .
                                                               \tag{5}
$$
By (3),
$$
  \rho_l,\phi(l)\ \ge\ \arccos\frac{D^2+3}{4D}.
$$
This lower bound increases for $D<\sqrt3$ and exceeds $.24$ at $p=1/7$ and $.26$ at $p=.16$. Also
$$
  \angle AYB\ge AB/D\ge m/D\ge w/D
$$
exceeds $.07$ for $p\in[1/7,.16]$ and $.078$ for $p\in[.16,1/4)$; use respectively $w(1/7)>.078,\ D<1.078$ and $w(.16)>.0878,\ D<1.119$, viewing $w=\sqrt{3/4+p}-\sqrt{3/4}$ as a function of $p$.

The numerical trigonometric comparisons in §§5–6 can, for example, all be made by bounding cosine between its alternating Taylor polynomials through degrees ten and twelve on $[0,2.41]$, and sine between its polynomials through degrees seven and nine on $[0,.6]$. Decimal endpoints are rational.

### Central diameter PV

In this orientation $QU\le1$, not necessarily one. From $D=PV\le r+s\le2\sqrt{2p}$ we obtain $p\ge1/7$. Set
$$
   \theta_r=\angle UYP=\arccos((r-u)/2),\qquad
   \theta_s=\angle QYV=\arccos((s-t)/2).
$$
These formulas use $UP=QV=D$ and $YU=YQ=1$. The same ray order as in (5) gives $\angle PYV=\theta_r+\theta_s-\gamma$.

If $p\le.16$, then $r,s\ge D-\sqrt{2p}>.51$, since $\sqrt{1+p}-\sqrt{2p}$ decreases. Thus $u,t<.314$ and $\theta_r,\theta_s<1.48$ by $\cos(1.48)<.098$. Equation (5) gives $\gamma>.55$, so $\angle PYV<2.41$. As $\cos(2.41)>-.76$, we get $D^2=r^2+s^2-2rs\cos\angle PYV<7.04p$, impossible since $1+p\ge7.25p$.

For $.16<p<1/4$ use
$$
             \cos(\theta_r-\rho_r)=\frac{r+u}{2D}
                         \ge\frac{\sqrt p}{D}.
$$
Indeed the area formula in triangle $UYB$ gives $\sin\rho_r=u\sin\theta_r/D$, since $UB$ is parallel to $PY$ by the trapezoid reflection. Expand the cosine using $ru=p$. By the ray order $\theta_r-\rho_r>0$, and the bound yields $\theta_r-\rho_r<1.20$ since $\cos(1.20)<\sqrt{.16/1.16}$. Hence
$$
         \angle QYP=\theta_r-\rho_r-\rho_s-\angle AYB
                     <1.20-.26-.078=.862 .
$$
Here $.410<r<.708$ by $r\ge D-\sqrt{2p}$ and (3). Since $\cos(.862)>.65$,
$$
              PQ^2<1+r^2-1.30r<.64<4p ,
$$
checking the convex quadratic at both endpoints. Reflect for $UV$. Finally $\gamma\le\pi/3$ by $QU\le1$ and $QY=UY=1$, so $AB\le D\angle AYB<D(\pi/3-.52)<.8$. This contradicts (4) and excludes this orientation.

### Central diameter QU

Set $\theta=\arccos(D/2)$, the two base angles in the isosceles triangle $QUY$. Now $\gamma=2\arcsin(D/2)$ and the hinge turns are
$$
           \alpha=\angle QUP=\theta-\phi(r),\qquad
           \beta=\angle UQV=\theta-\phi(s).
$$
Indeed the ray $UP$ lies strictly between $UQ,UY$, and $QV$ between $QU,QY$. If $p\ge.16$, then $\theta<1.01$ and $\gamma<1.20$, using $D\ge\sqrt{1.16}$ and $D<\sqrt{1.25}$. Hence $\alpha,\beta<.75$, whereas $\angle AYB<1.20-.52=.68$. It follows that
$$
  \max(PQ,UV,AB)/D < 2\sin(.375)<.74
                            <2\sqrt{.16/1.16}\le 2\sqrt p/D ,
$$
again contradicting (4). Thus $0<p<.16$. We have $\theta>1$ and
$$
 \cos\phi(l)\ge (2-p)/(2D) > 1.84/(2\sqrt{1.16})>\cos(.55)
$$
by (3). Therefore $.45<\alpha,\beta<\theta<\pi/3$.

## 6. The extra leaf must be in the hinge

If the removed leaf was at $Y$, the only unlike-pair candidate is $PV$, so $PV=1$. Write $x=PQ=2D\sin(\alpha/2)$ and $y=UV=2D\sin(\beta/2)$. In the hinge frame $Q=(0,0)$, $U=(D,0)$, $P=D(1-\cos\alpha,\sin\alpha)$, $V=D(\cos\beta,\sin\beta)$ up to reflection. Thus
$$
          p=D^2-PV^2=2xy\cos((\alpha+\beta)/2).
$$
But $x,y>2\sin(.225)>.44$ and $\cos((\alpha+\beta)/2)>1/2$, so the right side exceeds $.1936$, impossible.

It remains that the deleted leaf was in the long component, attached to one of its two internal vertices. Reflect, exchanging $P,V$ and $Q,U$ and $A,B$ if necessary, so this is $X$ at $U$ between $P,Q$. The diameter list of that component now passes through $PU,XU,QU,QV$. Its sole unlike pair of consecutive single steps is the one in $XU,QU,QV$; the free ends give $XV=1$. Thus all the stated data are forced. $\square$
