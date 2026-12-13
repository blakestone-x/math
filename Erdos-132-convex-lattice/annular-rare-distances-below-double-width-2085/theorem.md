# A bisector obstruction for annuli of width less than twice the minimum distance

Let $S$ be a set of $n\ge5$ points in the plane, with minimum distance one. Fix $O$, possibly one of the sites. Assume all positive radii about $O$ lie in $[r,r+W]$, and write
$$
           0\le W<2,\qquad b=\sqrt{1-W^2/4},\qquad
           r\ge 10^5/b^2 .                                      \tag{1}
$$
Write $D$ for the diameter. A length is **rare** if realized by at most $n$ unordered pairs. Write
$$
            I=[80/b,br/8],\qquad J=[100/b,br/100].
$$

**Local theorem.** Suppose a realized length $L\in J$ has more than $n$ occurrences. Then there exist two distinct realized lengths in $I$ below the diameter differing by less than $.45b$, at least one of which is rare.

In particular if any length in $J$ strictly below the diameter is realized, then the set has two distinct rare distances. Indeed, if that length is itself rare use it, otherwise apply the theorem; in either case the diameter is rare as well. For completeness, as a supporting direction rotates through a generic half-turn, the unordered pair of opposite support vertices of a convex polygon of $h$ vertices changes at most $h$ times, once or less per edge normal modulo $\pi$. The parameter interval has its ends identified; every diameter pair is uniquely supported in opposite directions parallel to the pair and so occurs on an open interval. Hence there are at most $h$ diameter pairs; the collinear case is immediate.

**Population corollary.** With $0\le W<2$, $b=\sqrt{1-W^2/4}$, it suffices that the difference between largest and smallest positive radii is at most $W$ and
$
                             n\ge 2\,600\,000/b^2 .
$
Then there are two distinct rare lengths, without any separate radius hypothesis. This is a restricted family for [Erdős #132](https://www.erdosproblems.com/132), not a solution for unrestricted sets.

The proof uses only elementary Euclidean geometry. All angles are in radians; decimals are exact. No assumptions on the number of occupied circles or the presence of the center are required.

## 1. A spacing restriction

Orient each edge of length in $I$ counterclockwise on the minor arc about $O$. Such lengths are less than $r$ and greater than $W$, so cannot involve the center, coincident rays or antipodal rays. Other pairs need not have distinct rays.

At a pin of radius $x$, a vector of length $H\in I$ to a target of radius $y$ has outward radial component
$$
           P=\frac{y^2-x^2-H^2}{2x}
            =y-x-\frac{H^2-(y-x)^2}{2x}.
$$
Hence $|P|/H\le W/H+H/(2r)\le .0875b$. Its angle from the appropriate forward or backward tangent is less than $.09b$, by $\arcsin v\le v/\sqrt{1-v^2}$ for $0\le v<1$.

Consider all outgoing targets with lengths in a subinterval of $I$ of width at most $.45b$. Their radial components have span at most
$$
          W(1+W/(2r))+.45 b^2/8 < W+.057 b^2\le 2 .
$$
Here $W=2\sqrt{1-b^2}\le2-b^2$. Their tangential components $\sqrt{H^2-P^2}$ have span below $.64b$: on the convex region $|P|\le .09 bH$, $H>0$, the absolute partial derivatives with respect to $H,P$ are at most $1.005,.091b$, respectively, and $1.005\cdot.45+2\cdot.091<.64$. If three such targets existed, each pair would differ in radial component by at least $\sqrt{1-.64^2 b^2}$. The required span would exceed the available one since
$$
       2\sqrt{1-.64^2b^2}-W\ \ge\ (1-.64^2)b^2>.057b^2 .
$$
Thus there are at most two targets, equally for the incoming direction.

In particular each individual length in $I$ has outdegree and indegree at most two. **Two distinct lengths in $I$ differing by at most $.45b$ cannot both be nonrare**, since the number of their combined outgoing edges is at most $2n$.

## 2. Equal neighbors and a forced line

Fix a nonrare $L\in J$ and assume for contradiction there is no pair of distinct realized lengths in $I$ below $D$ differing by less than $.45b$. Call the directed edges of length $L$ arrows. Each arrow advances by a polar angle $\omega$ with
$$
              .999 L/r<\omega<1.01 L/r\le .0101b .             \tag{2}
$$
Indeed the bounds follow from $\sqrt{L^2-W^2}\le(r+W)\omega$ and $\omega\le2\arcsin(L/(2r))$, using (1). Each arrow is within $.026b$ of the forward tangent at either end, since $W/L+L/(2r)\le.025b$. In particular
$$
                                  D>1.9L .                      \tag{3}
$$
For if no vertex has both incoming and outgoing arrows, the number of arrows is at most $n$ by summing degrees, all at most two. Two successive arrows have vector directions within $.052b$ of each other, proving (3).

If two arrows have a common start or a common end, their other endpoints $Y,Z$ satisfy
$$
          |YZ|<2.01,\qquad YZ\text{ is within } .037b
                 \text{ of the radial line at }Y .              \tag{4}
$$
At the common vertex the two equal vectors to $Y,Z$ are both within $.026b$ of one tangent direction. Their difference is perpendicular to their sum. Its radial component has magnitude at most $W(1+W/(2r))$, so its length is at most $2(1+1/r)/\cos(.026b)<2.01$. Transport to $Y$ costs at most $.0101b$ more in angle. Both claims are insensitive to the order of $Y,Z$.

A useful consequence: whenever $VY,VZ$ have lengths in $I$ below $D$ for a pair as in (4), they are equal. In fact the angle of $YV$ to a tangent at $Y$ is below $.09b$. By projection or the difference of squares,
$$
 \big|\,|VY|-|VZ|\,\big|
 \le 2.01\sin(.127 b)+\frac{2.01^2}{2\cdot80/b}<.45b .
$$
For the inequality, subtract the two squared lengths and divide by their sum, taking the *shorter* vector as the one based at $Y$ (interchange $Y,Z$ if necessary). Now apply the assumed absence of close labels.

Let $X$ have two arrows to $Y,Z$, called a fork. If any arrow enters or leaves $Y$, its other endpoint $V$ is also at distance $L$ from $Z$. Indeed $L\pm2.01$ are strictly in $I$ and below $D$ by (1), (3), so the preceding observation applies. The same holds with $Y,Z$ interchanged. Consequently **the sole predecessor of either target is $X$**, and either both are sinks or both have exactly one successor, the same point $U$. To see the direction assertion, the two equal-radius circles around $Y,Z$ already have intersection $X$, and the other possible intersection is its reflection across the line $YZ$. The vector $YX$ is within $.026b$ of the backward tangent, so (4) puts the reflected vector within $(.026+2\cdot.037)b$ of the forward tangent at $Y$, and likewise at $Z$.

Now take *any* noncentral $V$ at forward angle from $Y$ in
$$
                         [90/(rb),.08b].                        \tag{5}
$$
Then both $VY,VZ$ have lengths in $I$ strictly below $D$. Indeed
$$
   |VY|\ge 2r\sin(45/(rb))>89/b,\qquad
   |VY|\le W+(r+W).08b<.081 rb
$$
by (1) and $\sin t\ge t-t^3/6$ at the lower endpoint. Allowing $2.01$ on either side still stays inside $I$. And the vector $XY$ differs from $YV$ by less than $.116b$, so projection along $YV$ gives
$$
              D\ge |XV|\ge |YV|+L\cos(.116b)>|YV|+.9L .
$$
Hence the consequence of (4) applies, and every site in (5) lies on the **same perpendicular bisector** of $YZ$.

## 3. Injecting forks into sinks

For each fork choose either target $Y$. If it is a sink, charge that sink. Otherwise proceed to the common successor $U$, which lies in (5) by (2). Follow outgoing arrows from $U$ as long as possible, using forward angle measured from $Y$ without wrapping (that is, unwrapped cumulative advance).

No such path can reach advance $.064b$. Otherwise take its first vertices reaching $.010b,.037b,.064b$, respectively. By (2) they are all inside (5), since $90/(rb)\le.0009b$, and their pairwise angular separations exceed $.016b$ and are below $.08b$. Each pair is thus separated by distance at least
$$
               2r\sin(.008b)>.015rb>4.01\sqrt r .
$$
But the intersection of a line with our closed annulus consists of at most two segments of length at most $2\sqrt{(r+W)^2-r^2}<4.01\sqrt r$. Indeed for a line meeting the inner disk in a nontrivial chord, each of the two segments is even shorter; for a tangent or disjoint line use the outer chord directly. By §2 all three sites lie on one such line, an impossibility.

Thus the path stays below $.064b$ advance and terminates at a sink by finiteness and strict angular advance. At $U$ and thereafter all possible successors are in (5) since one advance is less than $.011b$. There is at most one outgoing arrow at any of these vertices: all candidates are collinear with the vertex and at most one is forward. Furthermore every vertex **strictly after** $U$ has just one predecessor. In fact its advance is at least $2\cdot.999L/r$, and subtracting any incoming step leaves at least $.988L/r>90/(rb)$. Thus all candidates lie in (5) on the same line, with at most one in the backward half-plane.

Finally each fork is recovered from its charged sink. A sink directly chosen as $Y$ has exactly one predecessor and this predecessor is a fork. Otherwise trace predecessors back through the unique-predecessor tail until $U$, which has precisely two incoming arrows from $Y,Z$ by §1. The two predecessors of $U$ themselves have a common unique predecessor $X$. These two descriptions cannot conflict: a sink directly chosen as $Y$ is entered by a two-outgoing vertex, whereas a sink strictly after $U$ is entered by a one-outgoing vertex, and $U$ itself if a sink has two incoming arrows. This proves injectivity for arbitrary overlap, including possible reuse of a target.

The number of forks is therefore at most the number of sinks, so the sum of outdegrees is at most the number of noncentral sites. This contradicts nonrarity of $L$, completing the proof. $\square$

## 4. The population lift

Take $r$ equal to the least positive radius and $R=r+W$. Split the noncentral sites into three radial bands of width at most $2/3$, assigning any endpoints once. At least one has population $k$ with $3k\ge n-1$. In this band any two rays have minor angular separation at least $\sqrt5/(3R)>.74/R$, since the square of the distance is at most $4/9+R^2\theta^2$ at separation $\theta$. Therefore
$$
  R\ \ge\ \frac{(n-1)\cdot .74}{6\pi}
    \ >\ \frac{100\,002}{b^2} .
$$
This gives (1) even with the center present.

By averaging, some angular window of width $.009b$ contains at least $.009bk/(2\pi)>501/b$ sites in this band. Every pair in the window has length at most
$$
                2+.009b(r+2)<.01br .
$$
Take the first, a middle, and the last site in forward order, so each successive selected pair spans at least $249/b$ gaps. Its length is at least
$$
             2r\sin\big(249\cdot .74/(2bR)\big)>100/b
$$
by (1). These two successive vectors have lengths in $J$, and their directions differ by less than $.052b$ as in §2. Thus their sum has length greater than either one. Either successive length is therefore realized strictly below the diameter; apply the local theorem and its consequence. $\square$

**Reproduction.** The optional checker `verify.py` tests the scalar margins with rational arithmetic, using $1/(rb^2)\le10^{-5}$, $\sin t\ge t-t^3/6$ and $\cos t\ge1-t^2/2$ for the small nonnegative angles, and $\pi<22/7$. Run `python3 -IB verify.py` with assertions enabled and compare with `replay.txt`. No incidence search is needed.
