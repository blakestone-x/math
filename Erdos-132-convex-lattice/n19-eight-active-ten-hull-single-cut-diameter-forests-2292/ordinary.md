# No occupied seam: two opposing trapezoids

Use [the main note](theorem.md). The incidence screen leaves two words $XYBXY$ and $XYBYX$, both with the same chain order. The whole hull polygon is
$$
                         H=(1,2,3,4,x,5,6,7,8,y).
$$
It contains the eight actives and two endpoints of the unique cut $xy$. The diameters are $15,25,26,37,48$ and either $47$ or $38$ respectively. The marks are $16,27,36$ and the other one of $47,38$. The cut end $x$ has arms to 1 and 8, $y$ to 4 and 5. There are two ordinary doubles $J_{23},J_{67}$ in $E$ at the stated support pairs, and seven singles. No assumption on $m$ is made here, so this covers $m=w$ as well.

## 1. Necessary third-rank incidences

We adapt the local tests of [2276](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/n19-five-vertex-diameter-path-and-edge-with-cuts-2276/no-seam.md) (no-seam §§1–3) and [2210](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/two-diameter-stars-one-occupied-jump-2210/theorem.md) §§2–3 to this polygon. No population count or terminal mask from those results is used. We give the details because the two hinge components here have different incidences.

The four cross distances between the diameters $15,48$ are low, so $2D^2\le4d^2$ by the squared-distance midpoint identity. Hence $D^2<1+d^2$.

Each site of $H$ is visible at unit scale: it lies on a unit circle containing the entire set in its closed disk. Use the cut partner for a cut site. Each active is a center of one seam, from $12,56,34,78$. For the supports $U,V$ of such a seam take their geometric junction $J$ in $K$, not a selected site. In the frame with $U,V=(\pm l/2,0)$ and common diameter mate $P=(0,\sqrt{D^2-l^2/4})$, the disk at $P$ forces $J=(0,\sqrt{1-l^2/4})$. Every inactive site $T$ has height at most that of $J$, so $TJ<TP\le1$. All actives are within one of $J$ by definition of $K$. This proves visibility and gives a **controller** $P$ for the junction.

At each pin in $H$ the high targets in $H$ form one consecutive block, checked in the script. At an $E$ pin they are exactly its one or two supports. An $H$ target at length $d$ must immediately flank the block. Indeed start at a diameter if the pin is active, otherwise a unit. By [1899](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md) the scan on either side is acute up to any $d$ target, since $D^2<1+d^2$. A visible intervening subunit target forces the later target strictly closer. At a vertex of $H$ use the polygon angle, and at an interior pin use the cyclic order. A point on a side sees that side's ends at distances strictly below its low length, so scanning the other chain suffices. There are no outside pins since $H$ is the whole hull. Use both ends of each $H$–$H$ pair.

At an active $W$, list the unit neighbors from its $H$-successor ray toward its predecessor ray, omitting absences:

1. the unit extension immediately before the mate block in $H$;
2. the selected junction with the predecessor;
3. the singles at $W$ in order;
4. the selected junction with the successor;
5. the unit extension immediately after the mate block.

Distance on the unit circle to the predecessor strictly decreases and distance to the successor strictly increases in this order. A preceding active extension sees the predecessor at $D$, a preceding cut extension sees the corresponding cut predecessor at one, while the $E$ entries see the former at most at one and the latter strictly below one. Reverse for the following extensions. These incidences are checked in each word. The two extensions when both present are ordered by the polygon; the double positions follow by the same monotonicities.

For any proposed $d$ pair, in every list containing one end erase entries high to the other end. The tested entry must be first or last of those remaining: the $d$-disk about the partner clips the unit circle to a short arc since $d<1$, and strict interpolation excludes an intermediate position. There is no wrap since the list spans less than $\pi$. Against the predecessor the entry must be first, and against the successor last, by monotonicity. Only the extreme singles at a support can enter any $d$ pair, since every single there survives erasure against any possible partner other than the support itself. Retaining at most the first and last only weakens tests on other pairs.

### Bounding the unit arcs

An ordinary junction on $23$ has controllers $6,7$ and one on $67$ has controllers $2,3$. For a site $T$ distinct from and within one of both supports, the distance from $T$ to the junction is strictly smaller than the larger distance to its controllers. This is precisely comparison (3) of [2210](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/two-diameter-stars-one-occupied-jump-2210/theorem.md): the opposite pairs $26,37$ are diameters, both legs $27,36$ are unit, and the four vertices are in convex cyclic order. For clarity, write the four letters as $U,V,R,S$ with $UR=VS=D$ and $US=1$. On the unit circle at $U$, the step toward $R$ lies strictly inside the disk at $V$ by convexity, whereas $S$ is outside. The junction lies on the intervening arc by angular order toward $V,R,S$. All rays involved are acute to $UR$, including $UT$ by $UT\le1$ and $RT\le D$. The distance to $T$ is strictly smaller inside this arc than the larger endpoint distance, and extending the step to $R$ does not decrease that endpoint distance.

For this angular order, any point of $K$ at unit distance from an active support lies in its **active** polygon angle. At a seam edge of length $l$, exterior points in $K$ have squared norm at most $l^2/4$ in the earlier midpoint frame by comparison with the inner pivot disk, hence are closer to the endpoints than $l$. At each ordinary edge use [1963](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md), local comparison (1), with the opposite matching mates. They are on the inner side, at $D$ from their respective endpoints, and at most one from the opposite endpoints, one another and the point of $K$. Thus exterior points again have both endpoint distances below the side length.

Use the controllers as follows.

* A selected junction tying an $H$ target requires a support at diameter distance from the target or a controller high to it. Against an $E$ target a controller must support it.
* A single at $W$ tying $T\in E$ requires the pivot of its incident seam to support $T$. In fact on $W$'s unit arc the geometric seam junction bounds one side: it lies in the active polygon angle and is at one from the other seam center, farther from that center than any single. On the other side the selected ordinary junction or present cut arm gives an actual bound. The latter bound lies within $d$ of $T$ since no site of $E$ participates in a cut (and the bound might itself be $T$). Both bounds and the single are in the active polygon angle, shorter than $\pi$. By strict interpolation the geometric seam junction must be farther than $d$ from $T$, hence its pivot must be a support by the seam comparison.

Apply both tests in both directions to $E$–$E$ pairs.

## 2. The finite count

The final part of [verify.py](verify.py) uses one bit for each word of eight single counts truncated at two in active order. Its sum must be seven, or less than seven with some entry two, since the original number of singles is seven. Each of the 2,480 words in each orientation is tested together by bit operations. Each candidate has to be present, pass the flank or controller tests and survive the ordered erasures at both ends. In an erasure test, nonempty sets of blockers on both sides exclude the candidate. For a required first or last position impose an automatic blocker on the opposite side. A histogram adds a unit to precisely the words admitting that candidate. The resulting count is an upper bound; no simultaneous realization is assumed.

Only four codes per orientation reach twenty, all at exactly twenty (see [replay.txt](replay.txt)). The checker asserts that the candidates in **each** such code include
$$
                    14,\qquad58,\qquad J_{23}J_{67}.
$$
Therefore $\mu(d)\ge20$ forces all three lengths to equal $d$.

## 3. An incompatible pair of ratios

Put $\delta=1-d^2>0$. First consider the quadrilateral $1,8,5,4$ with opposite bases of lengths $a=18$ and $b'=45$, equal diagonals $15=48=D$, and legs $14=58=d$. It is an isosceles trapezoid: put the first base at $(\pm a/2,0)$ and subtract squared distances to the base ends. This puts the two opposite vertices at horizontal coordinates $\pm(D^2-d^2)/(2a)$ and equal positive heights (choose orientation), so $ab'=p+\delta$. Write $R(t)=\sqrt{1-t^2/4}$. The height $h$ satisfies
$$
 h^2=d^2-(a-b')^2/4,\qquad 1=R(a)+R(b')-h.
$$
The second equality uses the actual cut ends at the two facing unit intersections. Indeed $h>1/2$ by $d\ge D/\sqrt2>1/\sqrt2$ and $|a-b'|<1$, so the outward intersection is farther than one from the opposite vertices. Since $h\le1$ the displayed sign is fixed. Hence
$$
 p=h^2+(a+b')^2/4-1
  =ab'/2+2(1-R(a))(1-R(b'))=(ab'/2)(1+r_0),\qquad
 r_0=\frac{ab'}{4(1+R(a))(1+R(b'))}<.072 .
$$
Thus $\delta/p=(1-r_0)/(1+r_0)>.86$.

Now take $2,3,6,7$ with opposite bases $u_0=23,v_0=67$, interchanging the bases if necessary so $u_0\ge v_0$. The diagonals are $D$ and the legs one. The same calculation gives $u_0v_0=p$, height $h'=\sqrt{1-(u_0-v_0)^2/4}$ and, from the two actual ordinary doubles, $d=R(u_0)+R(v_0)-h'$. Consequently
$$
 1-d=
 \frac{u_0v_0}{2(h'+R(u_0))}
 +\frac{v_0^2}{4}
 \left(\frac1{1+R(v_0)}-\frac1{h'+R(u_0)}\right)
 \le\frac{p}{2\sqrt3},
$$
since $h'\le1$, $R(u_0)\le R(v_0)$ and $h',R(u_0)>\sqrt3/2$. This forces $\delta/p<1/\sqrt3$, contradicting the first trapezoid. $\square$
