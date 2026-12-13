# Prescribing a rank in the limiting spectrum

Fix any sequence of integer ranks $j=j(n)\ge4$ with $j=o(n)$. There are three sequences of $n$-point sets satisfying the [theorem](theorem.md)'s hypotheses with $\Delta=O(\sqrt n)$, $\tau\to2$, for which the $j$-th multiplicity is respectively
$$
                   1,\qquad 3n/8+O(1),\qquad 3n/4+O(1).
$$
The example range need not be the range of the upper theorem.

Start with the [odd rings and triangular patch](https://github.com/blakestone-x/math/blob/41e6ab73883147e93622fff7005c5d31d6ded1ed/Erdos-132-convex-lattice/sharp-relative-gap-nine-eighths-1920/lower.md) on $n-b$ sites, where $0\le b\le3$ will be chosen below. Thus $k=3(n-b)/8+O(1)$ is odd, $\omega=\pi/k$, and on each of $k$ equally spaced rays there are two points of radii $R,r$ from the main proof. The shortest distance is $m=R-r\sim\omega^2$; the remaining sites lie within $o(1)$ of the center. In particular their pairs, including cross pairs with the rings, are bounded away from the first $j+1$ levels, which tend uniformly to one by $j\omega=o(1)$ and the outer lengths $A(h)$.

## Base ranks

Use the exact lists from (4) of the main proof. Each $A(h)$ or $B(h)$ in the range occurs on its ring $k$ times, and $T(h)$ on $2k$ mixed pairs, since for a given ray the minor angle $\pi-(2h+1)\omega$ gives two distinct target rays. Each list is strictly decreasing in $h$ for as long as these angles are positive; an additional mixed same-ray distance is just $m$. At ranks beyond the unit tie the lists have the following strict order through our prescribed ranks:
$$
  A(0),\quad A(1)=T(0),\quad T(1),\quad B(0),\quad B(1),\quad
  A(2),T(2),B(2),\quad A(3),T(3),B(3),\ \ldots .
$$
This follows from the fixed first comparisons and the consecutive-difference identity in the main proof, which require only $j\omega=o(1)$ on these rings. Taking one or more extra triples if needed is harmless, and no later entry can intervene by monotonicity. Thus for every $j\ge4$ in range, among the ranks
$$
                \max(3,j-3),\ldots,j
$$
there is both a $k$-level and a $2k$-level. For $j=4,5,6$ use ranks 3 and 4; for $j\ge7$ use consecutive triples or the indicated first block. This type pattern does not depend on $b$ for sufficiently large $n$.

## Raising a base rank by at most three

Select $s$ in the displayed window of the desired type and take $b=j-s$. In the base set let $z$ be the distance at rank $s$, $z^-$ the preceding (strictly larger) distance. Thus $z<1,\ z\to1$ and $z^-\le1$. If $b>0$, take $b$ consecutive outer rays with unit directions $v_i$, and add
$$
                    Z_i=-(z+\epsilon_i-R)v_i,
             \qquad 0<\epsilon_i<z^--z
$$
for distinct sufficiently small positive $\epsilon_i$. Each new point's unique farthest old point is $Rv_i$ at distance $z+\epsilon_i$; every other distance to an old point is strictly below $z$. Indeed, at $\epsilon_i=0$ the farthest outer point is unique by strict directional alignment; inner points are at distance at most $z-m$, and patch distances tend uniformly to $1/2$. The strict inequalities for all other old points persist by continuity for each finite $n$. No uniform choice of perturbation size is needed.

These insertions create no short-distance tie. Each new radius tends to $1/2$, and by oddness the angle from its ray to any ring ray is at least $\omega$; the resulting distance is at least $2\sqrt{r(z+\epsilon_i-R)}\sin(\omega/2)\gg m$. Patch distances stay away from zero. Distinct new sites are angularly $2\omega$ or $4\omega$ apart, so also have separation $\gg m$, and their mutual distances tend to zero. Thus exactly $b$ new distinct levels above $z$ are introduced, none coincides with any old level above or at $z$, and $z$ has the desired multiplicity at rank $j$.

## A single occurrence

Instead use $b=1$ and $s=j$ for the base distance $z$. The same insertion gives a unique pair in the open interval $(z,z^-)$, making that pair the new $j$-th level. This insertion works for rank three as well.

In every case no diameter, unit or shortest pair is gained or lost. Since $b$ is bounded, the base estimates on $n-b$ sites give the required $\Delta$ and $\tau$ for $n$ sites.
