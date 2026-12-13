# Angular rigidity from a long ordered list, and a general open-cut consequence

Let $S$ be a finite set of $n$ distinct points in the Euclidean plane
and let $L$ count its **global** distinct positive distances. Say an
ordered list $Y_0,\ldots,Y_{u-1}$ of its points is a monotone chain
if the points are distinct, in strictly convex position in the stated
cyclic order (either sense, cut at the indicated first point), and
\[
       |Y_a-Y_c|>\max\{|Y_a-Y_b|,\ |Y_b-Y_c|\}
                              \qquad (a<b<c).                   \tag{1}
\]

**Angular rigidity theorem.** Given such a chain, put $s=L-u+1$,
which is nonnegative. If
\[
                              u\ge56s+94,                       \tag{2}
\]
then every site of $S$ lies on one circle or is its center.
In particular there are at least two distinct distances, each
realized by at most $n$ unordered pairs.

**Open-cut theorem.** Suppose a second-largest distance exists.
Call its edges unit edges after normalizing it to one; write $D>1$
for the diameter. Let $A$ be the set of all diameter endpoints
and $B$ the set of sites outside $A$ with a unit neighbor. Put
$b=|B|$ and
\[
     W=n-b=|A|+\#\{X\notin A:\ X\text{ has no unit neighbor}\}.
\]
Suppose at least one unit edge has both ends outside $A$ (a **cut**).
If
\[
                             n\ge57W+301,                       \tag{3}
\]
then two distinct distances occur at most $n$ times each.
Equivalently any counterexample with a cut must have
$W>(n-301)/57$. There is **no regularity, symmetry or convexity
assumption** on $S$ or $A$ in this second theorem.

## 1. Concyclicity and controlled angular steps on the chain

We use [the planar antidiagonal rigidity and small-surplus theorem](../four-by-seven-antidiagonal-rigidity-1933/theorem.md).
For $p$ by $q$ cross-distance tables of two lists without collinear
triples, strictly increasing in rows and columns, its §§4–5 give
the following. If the number of different entries is $p+q-1+s'$
with $\min(p,q)>22s'+6$, all points of each list lie on one
circle, the two circles have a common center, and the lists follow
inverse rotations except at at most $3s'$ four-window starts in
each. A good window follows the stated rotation throughout its
three strides. The rotation angle is neither zero nor $\pi$ modulo
$2\pi$.

By (1) the $u-1$ positive distances from $Y_0$ to the other
members of the chain strictly increase, so $s\ge0$.
Split the chain after its first $\lfloor u/2\rfloor$ members.
Reverse the first block. The resulting cross table is strictly
increasing along both indices by (1); its surplus is at most $s$.
The same holds for the split one place later. Both dimensions in
both tests are at least $\lfloor u/2\rfloor-1>22s+6$ by (2).
Each test gives concentric circles for its two blocks. In the
second test the two circles are individually unchanged: three
noncollinear points in each block are retained. The point that
moves between blocks lies on both circles, forcing the two
concentric circles to coincide. Denote their center by $O$ and
their positive radius by $r$.

In the original order, the two blocks of the first split follow
the **same** rotation at their good windows, because the first block
was reversed. Let its angle be $\theta$ modulo $2\pi$. Write
$Y_j=O+r(\cos\alpha_j,\sin\alpha_j)$, where the angles can be
unwrapped once in cyclic order. Call a stride $j$ bad if
\[
                     \alpha_{j+1}-\alpha_j\not\equiv\theta
                                      \pmod {2\pi}.
\]
The number of bad strides in the full list is at most $6s+1$:
if a block has $v$ sites and $a$ good four-window starts, then
$a\ge v-3-3s>0$; their union covers at least $a+2$ strides.
Thus at most $3s$ strides in either block are bad, and we allow
the single interblock stride as well.

## 2. Recovering the radius of every noncentral point

Suppose $Z\in S$ is neither the center nor on the circle, and
write $Z=O+\rho(\cos\gamma,\sin\gamma)$, $\rho>0$.
Put
\[
             c_j=|Y_j-Y_0|\ (1\le j<u),\qquad
             z_i=|Y_i-Z|\ (0\le i<u).
\]
The $c_j$ strictly increase. They miss exactly $s$ of the $L$
global lengths. Each $z_i$ is positive, and each length appears
at most twice among the $z_i$ by intersection of two nonconcentric
circles. Hence at most $2s$ of the $z_i$ have no match among the
$c_j$. For a match, the corresponding index $j$ is unique.

We count adjacent strides $i$ with matches to $j,j+e$ for
$z_i,z_{i+1}$, respectively. Require $0<|e|\le5$, the stride
$i$ good, and every stride crossed between $j$ and $j+e$ good.
Here are all the exclusions.

* The list of angles follows the circle in order and spans less
  than $2\pi$ in a continuous lift. The function
  $\rho^2+r^2-2\rho r\cos(\alpha-\gamma)$ has at most two
  interior turning angles there. Discard at most two strides
  with a turn in their open interval, and split also at any turn
  exactly at a listed point. The remaining strides form at most
  three strictly monotone runs; consecutive runs may share an
  endpoint but no stride. In particular the matched indices in
  a run are strictly monotone, so $e\ne0$.
* Discard at most $4s$ strides touching unmatched $z_i$, and
  at most $6s+1$ bad input strides.
* For adjacent matched pairs in any one run, the intervals of
  crossed chord-index strides are disjoint: for endpoints $j,j'$
  these are the integers from $\min(j,j')$ through
  $\max(j,j')-1$. Indeed even after skipping unmatched entries
  the matched indices in the run are strictly monotone.
  Thus $\sum|e|\le u-2$ in that run, and at most $6s+1$
  pairs in that run cross a bad stride. Over all runs this loses
  at most $3(6s+1)$ pairs to crossed bad strides, and at most
  $3(u-2)/6$ to $|e|\ge6$.

Consequently at least
\[
        (u-1)-2-4s-(6s+1)-3(6s+1)-(u-2)/2
                         =u/2-28s-6\ \ge41
\]
strides meet the requirements. Among the ten possible **signed**
values of $e$, some one occurs for at least five distinct input
indices. For that fixed $e$ write
$t=\alpha_i-\gamma$ and $v=\alpha_j-\alpha_0$ for each of the
chosen pairs. The five $t$ are distinct modulo $2\pi$.
The two matched squared-distance equations give
\[
       \cos v=a+b_0\cos t,\qquad
       \cos(v+e\theta)=a+b_0\cos(t+\theta),
       \quad a=\frac{r^2-\rho^2}{2r^2},\quad b_0=\frac{\rho}{r}>0.      \tag{4}
\]
Only congruences modulo $2\pi$ were used for the angle increments;
negative $e$ uses the crossed strides in reverse.

If $\sin(e\theta)=0$, then $e\theta$ cannot be zero modulo $2\pi$:
that would repeat the site $Y_j$ at $j+e$. Hence
$\cos(e\theta)=-1$, and (4) gives
\[
           2a+b_0(1+\cos\theta)\cos t-b_0\sin\theta\sin t=0.
\]
This nonconstant first harmonic plus a constant cannot vanish at
five angles since $\sin\theta\ne0$.

Otherwise (4) is equivalent to
\[
 \binom{\cos v}{\sin v}
     =d+M\binom{\cos t}{\sin t},\qquad
 d=\binom{a}{a(\cos(e\theta)-1)/\sin(e\theta)},\quad
 M=b_0\begin{pmatrix}
       1&0\\
       (\cos(e\theta)-\cos\theta)/\sin(e\theta)&
                                 \sin\theta/\sin(e\theta)
      \end{pmatrix}.
\]
The squared norm on the right minus one is a trigonometric
polynomial of degree at most two. It vanishes identically because
it vanishes at five distinct angles (multiply by $e^{2\mathrm i t}$
to obtain a polynomial of degree at most four in $e^{\mathrm i t}$).
Its two first-harmonic coefficients form $2M^{\mathsf T}d$:
the squared linear part contributes only constant and second
harmonics. Since $M$ is invertible, $d=0$, so $a=0$ and $\rho=r$,
contrary to the assumption on $Z$.

This proves the angular rigidity statement. Any fixed distance among
sites on a circle has degree at most two at each of those sites,
so at most as many edges as there are circle sites. The possible
additional center affects only one length, the radius. There are
at least $u-1$ distinct lengths, hence at least two others.

## 3. A cut supplies a long monotone chain

We now prove the open-cut theorem. We recall an elementary planar
diameter fact. A point set has at most as many diameter pairs as
points. Indeed, diameter endpoints are strictly exposed by disks
centered at their mates, and disjoint diameter edges cross by the
strict diagonal-sum inequality for a convex quadrilateral. For $m$
endpoints in cyclic order, lift the oriented edges to $(i,j)$ with
$i<j<i+m$ and include all simultaneous translates by $m$.
In lexicographic order $j$ cannot decrease: a decrease between
two rows would give nested disjoint edges. In one period the two
coordinates increase by $2m$ in total and each step increases at
least one coordinate, so there are at most $2m$ oriented edges.
The case of two endpoints is immediate.

For **any** cut $XP$, all sites of $S$ lie in the two closed
unit disks at $X,P$.
Place $X,P$ at $(-1/2,0),(1/2,0)$. All other sites have horizontal
coordinate strictly between $-1/2$ and $1/2$, and two of them on
the same closed side of $XP$ have mutual distance below one.
Indeed, after reflection if necessary, order them by $y_U\ge y_V\ge0$;
then $|UV|^2<(|x_U|+1/2)^2+y_U^2\le1$.
No other site of $B$ is on the line, since it would be at distance
below one from every site.

We can choose a cut with $X$ of cut degree **one**. Indeed every
cut crosses a fixed global diameter in both relative interiors:
the diameter endpoints are strictly on opposite sides of the cut
line by the preceding bound, and their horizontal coordinates put
the intersection strictly inside the cut. All cut endpoints are
strictly exposed by the disks centered at their unit mates. On
their convex hull they therefore form two contiguous lists on the
opposite sides of the diameter line, with no endpoints on that
line. In the two forward cyclic lists the index pairs of the cuts
are coordinatewise ordered: disjoint cuts cross by the same
half-lens bound. Thus there are at most $a+b'-1$ cuts for lists
of sizes $a,b'$, by the total index increments (also immediate
for just one cut). Since no cut endpoint is isolated, one has
degree one. Fix such an $X$ and its cut mate $P$.

Delete $P$ and consider the remaining $B$ sites other than $X$ on one
open side. Form a list starting at $X$ and continuing along
that side in hull order toward $P$, without including $P$.
Every pair within the list has distance below one. We check
(1) and the order rigorously; no active vertex is inserted.

For each list site $U$ choose a unit partner $T_U$, choosing $P$
at $X$. All chosen partners are either $P$ or on the opposite
open side. Indeed no partner can be on the same side by the
strict bound above; a retained site is not a unit neighbor of
$X$, and a non-endpoint on the line has no unit neighbor.
Thus any two chosen partners have distance at most one, even
if they are active. Each chosen unit disk about $T_U$ contains
the list and $X,P$ since they belong to $B$, and contains all
chosen partners. Its tangent at $U$ strictly exposes $U$.

Every chosen partner is also strictly exposed in the full hull:
a unit partner of a member of $B$ lies on its enclosing unit
circle. The same holds for $X,P$. Therefore adjoining any
chosen partner $T_U$ to the list and $P$ preserves all these
strict exposures. The listed points on the chosen side form one
hull arc from $X$ toward $P$. In either sense of traversal, if
$U,V,Z$ occur in list order, the four points $U,V,Z,T_U$ occur
in that cyclic order: $T_U$ is $P$ or on the opposite side of
the chord. In particular there are no collinear triples on the
list.

For the comparison translate $U$ to zero and let $p,v,z$ be
the vectors to $T_U,V,Z$. Then $z$ lies angularly strictly
between $p$ and $v$, and the angle between $p$ and $v$ is acute
since $|T_UV|\le1=|p|$. If $|v|\ge |z|$, write
$z=\alpha p+\beta v$ with $\alpha,\beta>0$. Projection
perpendicular to $p$ gives $\beta<1$, and exposure gives
$\alpha+\beta>1$. With $w=T_Z-U$ the enclosing unit disk
through $Z$ gives
\[
      w\cdot p\ge0,\qquad w\cdot p>w\cdot z,\qquad
      w\cdot v\ge w\cdot z,
\]
by subtraction of squares, using $|p|=1>|z|$ and $|v|\ge|z|$.
Thus $w\cdot z\ge(1-\beta)w\cdot p+\beta w\cdot v>w\cdot z$,
impossible. Reversal gives the second inequality in (1).

## 4. Counting global ranks

Use the larger open side, giving a chain of size
\[
          u\ge1+\lceil(b-2)/2\rceil=\lceil b/2\rceil .
\]
Suppose there are not two rare lengths. The diameter is rare by
the elementary fact above, so every other length occurs at least
$n+1$ times. Then $(L-1)(n+1)+1\le\binom n2$, giving
$L\le\lfloor n/2\rfloor$. In particular, using the **global**
length count, including the unit and diameter ranks,
\[
 s=L-u+1\le \lfloor n/2\rfloor-\lceil b/2\rceil+1
          \le\lfloor W/2\rfloor+1.
\]
For the last inequality put $n=b+W$: the floor-minus-ceiling
difference is $\lfloor W/2\rfloor$ for even $b$ and
$\lfloor(W-1)/2\rfloor$ for odd $b$. By (3),
\[
        u\ge\lceil(n-W)/2\rceil\ge28W+150
                                     \ge56s+94 .
\]
The angular rigidity theorem gives two rare distances after all,
a contradiction. This proves (3)'s assertion.

This is a sufficient condition, not a reduction of arbitrary sets
to the case of a cut with small $W$. In particular a large
population outside $B$, or the absence of cuts, requires other
arguments.
