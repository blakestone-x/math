# Two occupied jumps force a small selected seam in two nonstar diameter trees

**Geometric theorem.** Let a finite planar point set have a forest as its diameter graph, with exactly two nontrivial components and neither component a star. Normalize the largest two lengths to $D>1$ and one. A *cut* is a unit pair of diameter isolates. Assume both ordinary jumps between the two diameter components are occupied by cuts, in the sense of [1960]. If $UL=UR=D$ for distinct $L,R$ and a diameter-isolate $Y$ has $YL=YR=1$, then
$$ UY<1/13 . $$

**Consequence for twenty-one sites.** Under these graph and cut conditions, a 21-site set realizing exactly ten positive distances and having the indicated selected seam determines two different distances each occurring on at most 21 pairs. Otherwise the exact generic band [2715], together with [2695], forces $UY>1/13$.

The geometric bound does not require a minimum gap or a palette size. Neither a star component nor the one-occupied or no-cut case is included. No claim of an unrestricted twenty-one-site result is made.

## 1. Actual angular charges

Every diameter endpoint and every cut endpoint is strictly exposed in the full set, by using the tangent to the diameter disk centered at its mate, or to the unit disk centered at its cut mate. That unit disk contains the full set because the mate is a diameter-isolate. Consequently all these endpoints form a strict convex polygon. Disjoint diameters cross: if they were opposing sides of the quadrilateral on their endpoints, the diagonals would have larger total length. An actual cut crosses each diameter by the same argument, since the exchanged diagonals are at most one while the two given lengths sum to $D+1>2$.

Use the rolling order of [1964, §§1–3] and [1960, §§1–2], with one projective half-turn of oriented diameters. Each nontrivial component occupies a block; consecutive diameters inside it keep one endpoint while advancing the other, and the two jumps advance both. The total directed turn of this half-period is $\pi$. The diameters incident to any one pivot occur consecutively within its fan. Charges between consecutive fans, as well as from different components, are measured on the original diameter word, without deleting any leaves or cuts.

At an occupied jump let the facing diameters be $AR,BS$, and choose one **actual** cut $XY$ with endpoints in its open opposed gaps $AB,RS$. Thus the six endpoints have cyclic order $A,X,B,R,Y,S$. Orient the chords as $A\to R,\ X\to Y,\ B\to S$. Each of the three ordered pairs of these chords crosses with its two direction vectors turning positively by less than $\pi$: at the intersection, the terminal rays occur in the convex cyclic order. The two turns from the first direction to the cut direction and thence to the last together equal the ordinary direction gap. Indeed their sum is in $(0,2\pi)$ and the determinant for the first and last directions is positive, so this sum is less than $\pi$. This establishes the insertion in the actual gap, including a gap straddling the half-period boundary (reverse the orientation after the endpoint swap).

For either turn of angle $\theta$ between a diameter and this cut, exchanging heads expresses the sum of the oriented vectors as the sum of two vectors each of length at most one. Hence
$$ D^2+1+2D\cos\theta\le4,\qquad
 \theta\ge\gamma(D):=\arccos\!\left(\frac{3-D^2}{2D}\right). $$
There are two such charges in each of the two disjoint occupied jump gaps, giving total at least $4\gamma(D)$. Any one cut also ensures $D\le2$ by comparing each diameter through either cut endpoint. Thus the arccosine is well-defined.

## 2. Two disjoint internal path charges

Let $x=LR$ and $q=UY$. We have $0<x\le1$ since a diametral $LR$ would form a triangle. The radial seam calculation of [2695, §1] gives
$$
 f=\sqrt{1-x^2/4},\qquad q=\sqrt{D^2-x^2/4}-f,\qquad
 D^2-1=2qf+q^2.                                          \tag{1}
$$
Since $Y$ is diameter-inactive, its unit disk contains all other diameter mates of $U$. These mates lie on the short $D$-circle arc from $L$ to $R$. Every strict intermediate mate is a leaf: in the convex cyclic order it is on the open arc from $L$ to $R$ avoiding $U$, so an edge through it disjoint from both spokes would have to put its other endpoint simultaneously in the disjoint open arcs $U$ to $L$ and $R$ to $U$ to cross both spokes. An additional connection to $L$ or $R$ would fail to cross the opposite spoke. If both $L,R$ were leaves then the component of $U$ would be a star, which is excluded. Reflect to take an additional diameter $LT$. The four distinct vertices $R,U,L,T$ form an actual three-edge path in the seam component.

For a three-edge diameter path $A-B-C-E$, its end diameters cross and Ptolemy gives
$$ AC\cdot BE\ge D^2-D\,AE\ge D(D-1). $$
Here $AE\le1$ because an extra diametral edge between the path ends would form a cycle. The turns of the fans from $AB$ to $CB$ and from $BC$ to $EC$ are at least $AC/D$ and $BE/D$: each chord $z$ at common radius $D$ subtends $2\arcsin(z/(2D))\ge z/D$ in its short fan. The two fan subintervals share only the central edge direction and do not overlap in their interiors. Indeed each pivot's incidences form a consecutive interval in rolling order; if the two distinct fans extended in the same direction from the central edge, the earlier next diameter of one would lie within the other interval but fail to share its pivot. These subintervals do not enter the ordinary jump gaps.

On $R-U-L-T$ one chord is $x$ and the other is at least $D(D-1)/x$. Its internal angular cost is therefore at least $x/D+(D-1)/x$. The second component is a nonstar and hence contains a three-edge diameter path; its internal cost is at least $2\sqrt{1-1/D}$ by the same product bound and AM-GM. The two path contributions lie in different component blocks. Together with the two actual cut insertions,
$$
 G(D,x):=4\gamma(D)+\frac{x}{D}+\frac{D-1}{x}
               +2\sqrt{1-1/D}\le\pi.                    \tag{2}
$$

## 3. Exact endpoints

For fixed $x\in(0,1]$, $G(D,x)$ increases with $D$. The derivative of the two middle terms together is $1/x-x/D^2>0$; both $\gamma(D)$ and $\sqrt{1-1/D}$ increase. This accounts for the negative derivative of the seam term $x/D$.

Suppose $q\ge1/13$.
* If $x\le1/2$, then $f\ge\sqrt{15}/4>.968$. Equation (1) gives $D>1.0745$. By AM-GM the middle two terms of (2) sum to at least $2\sqrt{1-1/D}$. At $D=1.0745$ we have $\gamma>.537$ and $\sqrt{1-1/D}>.263$, so $G>4(.537+.263)=3.2>\pi$.
* If $x\ge1/2$, then $f\ge\sqrt3/2>.866$ and (1) gives $D>D_*:=1.0673$. At that fixed $D_*$, the middle terms are increasing on $[1/2,1]$ since $x^2\ge1/4>D_*(D_*-1)$. At the left endpoint they sum to $1/(2D_*)+2(D_*-1)>.603$. Also $\gamma(D_*)>.511$ and $\sqrt{1-1/D_*}>.251$. By monotonicity in $D$ this yields $G>4(.511)+.603+2(.251)=3.149>22/7>\pi$.

The numerical bounds are rational comparisons: use $\cos z\ge1-z^2/2+z^4/24-z^6/720$ at the displayed $z<1$, square the positive square-root guards, and square the two lower trial values of $D$ in (1). The independent short [Python diagnostic](verify.py) prints the bounds reproduced in [replay.txt](replay.txt). This contradicts (2), proving the geometric theorem.

[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1960, §§1–2]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[1964, §§1–3]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2695, §1]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md#1-rank-and-seam-geometry
[2715]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
