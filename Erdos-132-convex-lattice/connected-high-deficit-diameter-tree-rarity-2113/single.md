# Separate gate: the unique diameter at high deficit

**Theorem B.** In the [same setting](theorem.md), if there is exactly one diameter pair, $\delta\ge p$ and $N>n$, then
\[
                           N=n+1,\qquad\mu(d)\le n.
\]
The previously established [1930](../unique-diameter-two-rare-distances-1930/theorem.md) gives two rare lengths for every unique-diameter configuration with $n\ge5$, **without** the gap assumption. Here the object is the **literal third length** under the stated gap and richness assumptions. We need only the initial saturation argument of 1930. In particular [Theorem A](theorem.md) is not used.

Let $P,Q$ be the unique diameter endpoints. Write $X_1,\ldots,X_s$ and $Y_1,\ldots,Y_r$ for the cut sites in cyclic order
\[
                       P,X_1,\ldots,X_s,Q,Y_1,\ldots,Y_r .
\]
By 1930 §1 there is a cut, $r,s\ge1$, and $N=n+1$. The cut cells are exactly a staircase from $(1,1)$ to $(s,r)$ with steps $(1,0),(0,1)$, and
\[
                        QX_1=PX_s=PY_1=QY_r=1.                 \tag{1}
\]
Every other inactive site is a single with unit partner $P$ or $Q$. Recall why these are forced: without cuts the two circles allow at most two doubles; in the presence of a cut, which crosses the diameter and every disjoint unit, singles cannot be double. Disjoint cuts cross and give the monotone order. The four positions (1) are the only possible contacts to the active endpoints by crossing. Hence the budget $N\le(s+r-1)+4+(n-2-s-r)=n+1$ must be attained.

**No singles.** Put $P=(0,0),Q=(D,0)$. A single at $P$ and an endpoint from $\{X_1,Y_r\}$ at $Q$ have coordinates
\[
                  (\cos\lambda,\sin\lambda),\qquad
                  (D-\cos\kappa,\sin\kappa),
\]
with both angles in $[-\arccos(D/2),\arccos(D/2)]$. The two choices of endpoint have opposite strict signs: the cut sites are strictly exposed by unit disks, so the two chains lie on opposite sides of the diameter line. Choose one with sign opposite to or zero against that of the single. As $1-\cos(\lambda+\kappa)\le(1-\cos\lambda)+(1-\cos\kappa)$ for opposite weak signs, their squared distance is
\[
         D^2+2+2\cos(\lambda+\kappa)-2D(\cos\lambda+\cos\kappa)
                  \ \ge (2-D)^2=1-p+2(D-1)^2>d^2 .
\]
But they are distinct and cannot realize a unit or a diameter. Reflect at $Q$ to exclude the other singles. Thus $n=2+s+r$ and every site is a vertex of the strictly convex polygon displayed above. Each endpoint of a diameter or cut is strictly exposed by its partner's enclosing disk, so in particular there are no three collinear sites.

**The flank test here.** Each vertex is on a disk of radius at most one enclosing the set. For a cut vertex this is automatic. For $P$ use the point one unit from $P$ towards $Q$; any other site besides $P,Q$ sees both endpoints within one, so is within one of this point, and $D-1<1$. Reflect at $Q$. From an active pin use the [1899 scan](../exposed-targets-pinned-distance-degree-1899/theorem.md) at scale $D$. From a cut pin use its **cut partner** as the initial ray at scale one. Every other target is within one of this partner, so the tested ray to a $d$-target is acute to that ray, by the cosine law. This is the only use of the angle condition in the scan: we do not require $D^2<1+d^2$ at this point. Reading the strictly convex polygon in angular order, a target at $d$ cannot occur past an intervening vertex at distance at most $d$. Thus it is immediately outside the consecutive block of larger distances: the cut row or column extended by (1), or at $P,Q$ the diameter contact with both flanking units.

Consequently the $P,Q$ pins contribute at most four $d$-pairs in total, with candidates
\[
                 PX_{s-1},\ PY_2,\ QX_2,\ QY_{r-1}               \tag{2}
\]
only when the corresponding indices are in range. A $d$-pair within one list can only join its first and last members: the entire larger-distance block at a cut pin lies in the opposite list with its two bounding active sites, so either adjacent location outside the block and in the pin's own list must be an extreme of that list. Apply this at both ends. A $d$-pair between lists requires a turn: a nonunit cell immediately after its row block and before its column block must have the two neighboring staircase cells connected by a turn, with the reflected case identical. At most one candidate per turn occurs.

If one list is a singleton there is no turn and at most one same-list pair, with at most two candidates from (2), so $\mu(d)\le n$. Now $s,r\ge2$ and $c=s+r\ge4$. There are $c-2$ steps and at most $c-3$ turns. Therefore
\[
                        \mu(d)\le4+2+(c-3)=n+1.
\]
To exceed $n$ every term is necessary, including **all** of (2), a turn at every pair of successive steps, and the missing cell at every turn at length $d$.

In particular, if the start is $(1,1),(1,2),(2,2)$, then $X_1Q=X_1Y_1=1$ and $X_2Q=X_2Y_1=d$. Both $X$ sites are strictly on the same side of $QY_1$, an edge of the polygon. They lie on its perpendicular bisector, with $X_2$ strictly nearer the base than $X_1$ since $d<1$. Neither can be the base midpoint by strict exposure. Thus $X_2$ lies strictly inside the triangle $QY_1X_1$, a contradiction. With start $(1,1),(2,1),(2,2)$, we have $Y_1P=Y_1X_1=1$ and $Y_2P=Y_2X_1=d$ on the same side of edge $PX_1$, equally impossible. These are the only two starts attaining the bound, even when $s=r=2$. This proves Theorem B. $\square$
