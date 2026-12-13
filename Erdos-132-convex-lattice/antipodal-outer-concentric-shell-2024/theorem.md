# Antipodally symmetric outer shell: all orders and both population orderings

**Theorem.** Let $A,B$ be nonempty finite sets on concentric circles of radii $1,t$, respectively, where $0<t<1$. Assume $A=-A$ in coordinates about the common center. The center itself is optional. If $n=|A|+|B|+\epsilon\ge5$ ($\epsilon=1$ with the center, otherwise $0$), then at least two distinct distances occur on at most $n$ unordered pairs each.

There is no symmetry hypothesis on $B$, no requirement that $|A|\ge|B|$, and no angle-grid assumption on either shell. This is a case of [Erdős #132](https://www.erdosproblems.com/132), not a statement for an antipodal inner shell alone. The central argument is an empty-gap count at the shortest length, with a complementary long length in its equality case.

Write $a=|A|,\ b=|B|$. Call a length rare if its unordered count is at most $n$. The diameter $2$ occurs only at the $a/2$ antipodal pairs of $A$, so it suffices to find one more rare length. We use two all-order inputs at exceptional endpoints:

* If $a=2$, apply the [unique diameter theorem](https://github.com/blakestone-x/math/blob/2297e504fb6d66834513e1042749e4618afc2cfa/Erdos-132-convex-lattice/unique-diameter-two-rare-distances-1930/theorem.md).
* If either shell is regular and at least as numerous as the other, the [one regular shell theorem](https://github.com/blakestone-x/math/blob/0b042c934cedb4d8a4ade7c34504004defbeae2e/Erdos-132-convex-lattice/one-regular-concentric-shell-2016/theorem.md) applies.

## 1. From an outer chord to a short mixed pair

Suppose the diameter is the sole rare length. Assume $a\ge4$ and let $d$ be the shortest $A$-chord. Thus $d\le\sqrt2$ by angular spacing, with equality only for a square, and $d\le1$ if $a\ge6$. Write $m$ for the shortest length in the entire set.

By outer antipodal symmetry, the partner length
$$
                           y=\sqrt{4-d^2}
$$
occurs on $A$ and satisfies $\sqrt2\le y<2$. We do not need it to be the global second-largest length. It receives no center pairs, and at most $a+b$ within-shell pairs in total by circle intersection. It must therefore occur on a mixed pair. Replacing its $A$ endpoint by the opposite one gives a mixed length with square
$$
                   2(1+t^2)-y^2=d^2-2(1-t^2).
$$
This must be strictly positive because the radii differ. Consequently
$$
              m^2\le d^2-2(1-t^2)\le t^2d^2 ,
$$
the last inequality strict for $d<\sqrt2$. In the square case we need only consider $b>4$ by the regular-shell theorem; then two consecutive $B$ angles differ by at most $2\pi/b<\pi/2$, so $m<t\sqrt2$ as well. Hence in all cases left to consider
$$
                              m<td\le t\sqrt2.                 \tag{1}
$$
There are no shortest pairs on $A$. With the center present $m\le t$, strictly if $a\ge6$ by (1).

## 2. Shortest pairs not using the center

Suppose the center is absent or $m<t$. Let $\eta=2\arcsin(m/(2t))\in(0,\pi/2)$; every two $B$ directions have minor separation at least $\eta$. We may assume that some mixed pair has length $m$, since otherwise at most $b$ shortest pairs occur.

Every mixed shortest pair has the same minor angle $\gamma$ between its two radii; $0\le\gamma<\pi/2$ since
$$
                2t\cos\gamma=1+t^2-m^2>1-t^2>0 .
$$
All mixed angles are at least $\gamma$. Each $A$ site has at most two mixed shortest contacts. Let $c$ count the sites with two. If $c=0$, the mixed count at most $a$ and within-$B$ count at most $b$ suffice.

For such a double, the two $B$ directions are exactly at $\pm\gamma$ about the $A$ direction, with $\gamma>0$. Their minor gap has width $2\gamma\ge\eta$ and empty interior in the $B$ order, since an intervening site would be closer than $m$ to that $A$ site. The assignment to consecutive counterclockwise $B$ gaps is injective: each such gap has a unique midpoint ray and $A$ has only one site per ray. If $2\gamma>\eta$, we have identified $c$ gaps not realizing $m$. Every within-$B$ shortest pair uses a consecutive gap of size $\eta$ (an intervening point would contradict minimality); this also holds for $b=2$, using the shorter gap. Thus at most $b-c$ within-$B$ pairs and $a+c$ mixed pairs occur, as desired.

**Equality.** Suppose $2\gamma=\eta$. A double forms an equilateral triangle of side $m$. Its altitude towards the outer site gives
$$
  1-t\cos\gamma=\sqrt3\,m/2,\qquad t\sin\gamma=m/2 .
$$
In particular $m<2/\sqrt3$ even without the center. Squaring and adding gives $1-t^2=\sqrt3\,m-m^2$. No site of $B$ can itself have two mixed shortest contacts: the corresponding $A$-chord would be $2\sin\gamma=m/t<d$. Thus there are at most $b$ mixed shortest pairs. Reflecting their outer endpoints through the center gives **exactly** the same mixed multiplicity at the distinct length $h$ with
$$
             h^2=2(1+t^2)-m^2>2,\qquad
             h^2-4t^2=2\sqrt3\,m-3m^2>0 .
$$
The first inequality uses (1); also $h\le1+t<2$. This length has no center or within-$B$ occurrence, and at most $a$ within-$A$ occurrences. It is the desired second rare length.

## 3. Shortest pairs at the center

Only $a=4$, center present and $m=t$ remain. The four sites are two antipodal pairs, forming a rectangle. By (1) their least angular separation $\alpha$ satisfies
$$
              \pi/3<\alpha\le\pi/2.
$$
The four consecutive gaps alternate $\alpha,\pi-\alpha$. The $B$ sites have minimum angular separation at least $\pi/3$, so $b\le6$; if $b=6$ they form a regular hexagon and the regular-shell theorem applies. For $b\le5$, in the absence of a mixed pair of length $t$ the total at $t$ is at most $2b\le b+5=n$. We can therefore assume a mixed pair of length $t$. Now every $B$ direction is at least
$$
                         \gamma=\arccos(1/(2t))
$$
from each $A$ direction.

**Nonsquare.** Suppose first $t^2<2/3$. The long partner $h$ of a mixed shortest pair has $h^2=2+t^2>4t^2$, so no within-$B$ or center contact. Each nondiametral chord length of the nonsquare rectangle has multiplicity at most two. At most two $B$ sites can have two mixed shortest contacts: such a site is the midpoint direction of an empty $A$ gap of width $2\gamma<\pi$, and at most two of the rectangle's gaps have any one size. Hence the mixed count at $t$, and equally at $h$, is at most $b+2$. This gives at most $b+4<n$ pairs at $h<2$.

For $t^2\ge2/3$ one has $\gamma>\pi/4$. Only the two broad gaps can contain a $B$ direction. In each the allowed interval has length at most $\pi-\alpha-2\gamma<\pi/3$, so $b\le2$. At $t$ we count at most $b$ center pairs, $2b$ mixed pairs and one within-$B$ pair, summing to at most $3b+1\le b+5$.

**Square.** Here $b>4$. Every direction is within $\pi/4$ of the square, with equality only at its four gap midpoints. Hence $\gamma<\pi/4$, so $t<1/\sqrt2$. The four square sides of length $\sqrt2$ have no within-$B$ or center contributions. For this length to be nonrare we need more than $b+1$ mixed pairs. At least one $B$ site must have two such contacts. Their common angular separation from it is obtuse, since $1+t^2<2$. Thus the two square directions must be adjacent, and their obtuse common separation is $3\pi/4$. Consequently every contributing $B$ direction is a square-gap midpoint, supplying exactly two such pairs. To exceed $b+1\ge6$ all four midpoints must be occupied. No fifth direction can then be at least $\pi/3$ from them all, a contradiction.

This exhausts both population orderings and both choices concerning the center.
