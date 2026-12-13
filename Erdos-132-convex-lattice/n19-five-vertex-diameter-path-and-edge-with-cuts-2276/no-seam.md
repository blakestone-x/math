# No occupied seam: a third-rank count

Use [the main note](theorem.md), with $S=\varnothing$. A pair is **high** if its length is at least one. Here $E$ consists of singly supported isolates (singles) and the ordinary doubles in $O$.

At $q=1$, (1) gives $e_A+j\ge5+i+f_0+(g-1)$, with $e_A\le4,\ j\le2$. Thus $i+f_0+g-1\le1$; at least one vacant leg $46,57$ is marked. If $i=1$, all marks, both ordinary doubles and all arms are present. At $q=2$, $j=0$ and (1) forces $e_A=2$, $g=2$, $i=f_0=0$. No lower bound on $m$ is used.

We adapt the local ordered tests of [2210](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/two-diameter-stars-one-occupied-jump-2210/theorem.md) §§2–3 and [2225](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/two-components-hinge-star-one-jump-2225/theorem.md) §2. We do not transfer either global topology theorem. Here both jumps are represented by their actual lists when occupied; there is no compression of cut sites. The only population truncation is at singles with the same support.

## 1. Visible polygon and high blocks

Let $H$ denote the cyclic polygon of the seven active sites with all cut sites inserted. Every side is low, by the high-pair lists of the main note. A site is visible at scale one when a disk of radius at most one contains the entire set and has that site on its boundary.

All $H$ vertices are visible at scale one. A cut partner gives this immediately at cut sites. For 6 or 7 use the unit step from the tested vertex towards its mate: all other sites are within one of both endpoints of this diameter, and $D<2$. For a site of the five-vertex path use a seam junction for which it is one of the two supports; the junction need not be a site. Indeed for a seam $T,R$ with pivot $P$ put
$$
 T,R=(\mp l/2,0),\quad P=(0,h_D),\quad
 h_t=\sqrt{t^2-l^2/4},\quad l=TR .
$$
The junction is $J=(0,h_1)$ by membership in $K$ and the disk at $P$. It sees the actives within one, and every point $Z$ in the two support disks has height at most $h_1$, so $ZJ<ZP$. This handles every inactive site.

We also recall the exterior-side comparison. Any $E$ point on the closed exterior side of an edge of $H$ is strictly closer to both ends than the edge length. For a seam or consecutive cut sites sharing a partner, the inner equidistant witness is at radius at least one. Centering the base of length $l$ at zero, an exterior point in the witness disk has squared norm at most $l^2/4$, giving the strict comparisons for a distinct point. In the remaining cases use [1963](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md), local comparison (1) only. For a vacant side the witnesses are the opposite two diameter mates, for an active–cut side the facing diameter mate and opposite first or last cut partner, and for successive cuts separated by a simultaneous step the two corresponding cut partners. In every case these are distinct on the inner side, at least one from their own ends and within one of one another, the opposite ends and the tested point. The same check on the active polygon without the cuts uses opposite mates at every ordinary side. This latter comparison applies also to a point of $K$ since the witnesses are active. In particular any unit ray at an active support towards an $E$ site is inside its polygon angle in $H$, and the analogous statement holds in the active polygon for contact points of $K$.

For the rank-three scale, use the diameters $67,12$ at the occupied first jump. The four cross lengths are low: two are its spans and the other two its forbidden legs. The midpoint identity yields $2D^2\le4d^2$, hence $D^2<1+d^2$ and $D/d\le\sqrt2$.

At a pin in $H$ the high targets in $H$ form one consecutive block: a mate block with immediate extensions or a cut interval with possible arms. At an $E$ pin this block consists of its supports. Any $H$ target at distance $d$ must immediately flank that block. This uses the acute scan of [1899](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md): start at a diameter for an active pin and a unit otherwise. In either direction the first subunit visible site prevents a later tie at $d$ in the acute sector. Every $d$ ray is acute to the starting ray by the scale inequalities. For a pin in $H$ the order is its polygon angle. For an exterior $E$ pin, the facing chain including tangent sides loses the ends of all such sides even as $d$ targets, by the exterior comparison. The remaining far chain is in angular order, as in 2210 §2. A pin on a side uses this same order with its two side endpoints excluded. For an interior pin use the cyclic order directly. Test both ends of an $H$–$H$ pair.

## 2. Unit lists and erasures

At each active vertex $W$ take the following list, omitting absent items, in order from the successor ray to the predecessor ray inside the angle of $H$:

1. the unit extension before its diameter block in $H$;
2. the selected junction with its predecessor;
3. all singles at $W$, in angular order;
4. the selected junction with its successor;
5. the unit extension after the diameter block.

Indeed on the unit circle distance to the predecessor strictly decreases, and distance to the successor strictly increases, in this order. A preceding active extension sees the predecessor at $D$, a preceding cut extension sees its cut predecessor at one, whereas an $E$ site sees that cut site below one. These alternatives, and their reverses for the following extension, follow from the jump and mark lists; the checker also asserts these comparisons of high entries. The two extensions when both present are ordered by the polygon. A junction with the predecessor has distance one to it and comes before the singles; reverse for the successor.

For a proposed $d$ pair, in every list containing one end erase entries high to the other. The candidate must be first or last among the surviving entries: the $d$-disk at the other end clips the unit circle to a short arc and every strictly intermediate position is strictly inside. The circle order used here is inside a sector shorter than $\pi$. If the other end is the predecessor the occurrence must be first, and for the successor it must be last, by the strict monotonicities just noted.

Only the first and last singles at any support can therefore contribute a $d$ pair with $H$ or $E$: all singles there survive against any potential partner other than the support itself. Keep both extremes when present, one if there is just one single. Removing other singles only weakens the erasure tests. Retain their original number when accounting for the nineteen sites.

## 3. Bounding positions and the unsupported site

A seam junction has its pivot as **controller**. At the vacant jump let the controllers for a junction on $56$ be $4,7$, and those for $47$ be $5,6$. For any actual $T$ distinct from and within one of the two supports, the distance to their junction is strictly smaller than the maximum distance to its controllers. This is the height comparison above or [2210](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/two-diameter-stars-one-occupied-jump-2210/theorem.md) (3): the opposite pairs are diameters, at least one of the two legs is unit, and the four points are in the stated convex order. To recall the latter argument, write the four vertices cyclically as $X,Y,Z,W$ with $XZ=YW=D$ and $XW=1$ after reflection if needed. The unit step from $X$ towards $Z$ is inside the disk at $Y$, whereas $W$ is outside. The junction on $XY$ lies strictly between these rays on the unit arc at $X$ (use the angular order towards $Y,Z,W$). All these rays and $XT$ are acute to $XZ$. Thus the junction is strictly closer to $T$ than the larger endpoint distance, and extending the step to $Z$ does not decrease that endpoint distance since $XT\le1$.

Apply this as follows.

* An ordinary double tying a target in $H$ needs a support at diameter distance from that target or a controller high to it. For a target in $E$ the latter is necessary: a controller must support the target.
* If a single at $W$ ties a target in $E$, one of its two bounding positions on the unit arc must be farther than $d$ from the target, by strict interpolation. At a side without intervening cuts the bound is the geometric junction, selected or not, by the active polygon angle and the two incident disks. A selected junction cannot supply the excess, because all sites in $E$ are mutually low. An unselected junction can do so only if a controller supports the target. At an intervening cut list a present arm bounds this end instead, and is within $d$ of the target. Allow a free end for a missing arm. Test both ends of an $E$–$E$ pair.

If $i=1$, let $Z$ be the unsupported site. All arms are present. Every junction, selected or not, is strictly within $d$ of $Z$ by control; every arm endpoint in $C$ is within $d$. Thus all $E$ sites are strictly within $d$, using the same bounding positions for singles. Put $b_0$ equal to the number of active sites with no inactive unit witness. The number of $H$ targets of $Z$ at $d$ is at most $2+b_0$: among any three such targets with inactive unit witnesses the middle one contradicts [1908](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/golden-ratio-middle-contact-1908/theorem.md) since its witness cannot be at diameter distance from either extreme, and $D/d\le\sqrt2$. Every cut endpoint has such a witness. The truncation of positive single counts preserves $b_0$.

## 4. Exact count and both raw terminals

[no_seam.py](no_seam.py) uses only the tests above until the last local check. It enumerates each mark subset and ordinary-junction subset, each permissible $i$, the missing arm if any, and the number of simultaneous steps under (1). With $c$ cut endpoints the words have total step length $c-2q-(g-q)$, each jump starting with one cell. Every two-word split, including empty step words, is included. We take $2q\le c\le12-i-j$. Singles are encoded by a word in $0,1,2$ in order $1356247$, where 2 means at least two. Its truncated sum must equal $12-c-i-j$ or be smaller with some 2 present. The checker uses one bit per code to add the numbers of allowable pairs in $H$ and $E$ and the allowance for $I$. This is an upper bound, not a claim of simultaneous realization.

There are 277,477 codes over all one-jump rows and 84,551 over all two-jump rows. Only two reach twenty. Both have just one cut, all four arms, both ordinary doubles, $i=0$, and single code 1211111. The marks are $14,46,57$ or $25,46,57$.

For both, use the main note's local [1838](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/n19-h9-five-centers-strict-gap-excluded-1838/theorem.md) test with reading $562473$: the diameters are $54,67,23$. Take the doubles on $56,47$ and the endpoint $Y$ in the gap $7\to1$ of the unique cut. Its active contacts are exactly $6,2$ by the two arms there. The spans $56,47,62$ are low. Use these three and seven more inactive sites omitting the other cut endpoint; there are eleven available, mutually low and within one of every letter. The test forbids $57,64$ as marks. Both are present, a contradiction.
