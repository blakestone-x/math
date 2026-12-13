# The exact fourth-rank spectrum for rich regular odd diameter cycles

Let the active sites (all diameter endpoints) of a finite planar set be
the vertices of a regular $h$-gon, $h=2m+1\ge7$ odd. Thus the diameter
graph is the $h$-cycle and isolates. Normalize the active circumradius
to one. For a realized length $s$, write $\mu(s)$ for its number of
unordered pairs; call it **rich** when $\mu(s)>n$, the number of sites.
Assume the **second and third largest distinct lengths are both rich**.
All isolates are arbitrary subject to these hypotheses.

The [four-rank theorem, 2099](https://github.com/blakestone-x/math/blob/4b93e10f0ab6994426fd862d763bc417204efe18/Erdos-132-convex-lattice/regular-odd-diameter-cycle-fourth-rank-2099/theorem.md)
shows the fourth rank is rare. Here we determine its possible lengths
and, at each such length, **every attainable multiplicity**, jointly
with the first three counts. We also classify the configurations of
maximum fourth multiplicity at fixed $(h,n)$. The richness assumption
is essential to the scope; no result for arbitrary odd cycles is asserted.

## 1. Parameters and spectrum

Set
$$
 \alpha=\pi/h,\quad c=\cos\alpha,\quad C=\cos3\alpha,\quad
 x=\cos2\alpha,\quad f(y)=1+y^2+2cy .
$$
Define positive lengths and radii by
$$
 D^2=2+2c,\quad L^2=2+2C,\quad f(r)=L^2,\quad
 B^2=1+r^2+2Cr,\quad f(q)=B^2,\quad M=Dr .
$$
Thus $D>L>B>M>1$. In the exceptional order $h=7$ put
$$
 E_*=\sqrt{B^2-2(B-1)(1-x)}\in(M,B).
$$
Write $e$ for the fourth largest distinct length. Integer intervals
below include both ends; an interval with lower end above upper end
is empty.

**Theorem 1.** The possible parameters are exactly
$$
 n=2h+t,\qquad 1\le t\le h-1,\qquad
 (h+t)/2<j\le h,\qquad 0\le w\le t-1,                      \tag{1}
$$
all integral. The first three lengths are $D,L,B$, with
$$
               \mu(D)=h,\qquad \mu(L)=h+2j,\qquad
               \mu(B)=2(h+t)-w .                            \tag{2}
$$

For **each** tuple in (1), the following rules are necessary and
sufficient.

* $e=M$ is attainable exactly when $h\ge9$ or $w$ is even.
  Its possible counts are all integers in
  $$
                 [\,2j-h,\ g_j+w\,],\qquad
           g_j=\begin{cases}j-1&j<h,\\ h&j=h.\end{cases}    \tag{3}
  $$
* A length $M<e<B$ is attainable exactly when $w>0$ and it
  is **not** the case that $h=7$, $w$ odd and $e<E_*$.
  At each attainable length in this open interval the possible
  counts are $1,\ldots,w$, with just one modification:
  for $h=7,\ e=E_*$ they are the positive integers in
  $$
       \bigcup_{\substack{0\le z\le w\\z\equiv w\pmod 2}}
                         [\,2z,\ w+z\,].                    \tag{4}
  $$
* There are no other fourth lengths.

**Theorem 2.** At every feasible $(h,n)$ the maximum fourth count is
$$
            n-h-1-\mathbf 1_{\{h=7,\ n\ {\rm even}\}}.         \tag{5}
$$
In particular $\mu(e)\le(2n-4)/3$, attained exactly at maximizers
with $h\ge9$ and $n=3h-1$. The complete equality sets for (5)
are given in §5.

## 2. The three upper layers

We use [2099, §§1–3](../regular-odd-diameter-cycle-fourth-rank-2099/theorem.md)
and the offset inequalities of [2098](../third-ring-fourth-and-fifth-ranks-2098/theorem.md).
Here $M$ is a length, not the squared length in 2098. Recall the disk
body for the outer polygon $A$:
$$
 K_s=\bigcap_{P\in A}\overline B(P,s),\qquad 1<s<D .
$$
Its points having two active contacts at $s$ are the $h$ aligned
junctions of radius $f^{-1}(s^2)$, using the positive inverse.
Its diameter is $Df^{-1}(s^2)$, attained only between junctions.

In the rich case 2099 gives $D,L,B$ as the first three lengths.
The isolates are precisely $j$ chosen junctions of $K_L$ (the
**middle** sites) and $i$ other sites in $K_B$ (the **inner**
sites). Here and throughout, “inner” includes the boundary of
$K_B$. Indeed 2099 excludes nonjunction boundary sites of $K_L$,
and all smaller active distances are at most $B$.
There are $h+2j$ pairs at $L$, and
$$
          \mu(B)=2j+u,\qquad
 u=\#\{(P,Y):P\in A,\ Y\text{ inner},\ |PY|=B\}.
$$
We have $i<j\le h$, $j+i>h$. Since $n=h+j+i$, setting
$t=j+i-h$ and $w=2i-u$ gives (1)–(2); in particular
$i=h+t-j\ge t>w$. Conversely (1) implies these strict
richness inequalities.

The chord class of length $M$ on the full middle polygon forms
a cycle on $h$ vertices. Among $j>h/2$ chosen vertices its edge
count can be any integer from $2j-h$ to $g_j$. Indeed when
$j<h$ the count is $j$ minus the number of cyclic runs, and all
run counts $1,\ldots,h-j$ are possible by compositions of the
two populations into positive runs. Consequently $M$ occurs
and $M\le e<B$.

By 2099 no other active-active or active-middle pair occurs
in $[M,B)$. The body $K_L$ ensures that **every pair of
isolates involving an inner site is strictly shorter than $M$**:
$K_B\subset\operatorname{int}K_L$, and equality in the body
diameter requires two junctions of $K_L$. Thus all choices of
distinct inner sites made below coexist without further tests,
regardless of the chosen middle vertices. The only remaining
pairs in $[M,B)$ are active-inner contacts.

## 3. A transition on the boundary of $K_B$

Call an inner site double, single or free according as it has
two, one or zero active contacts at $B$. If there are $z$
singles and $k$ free sites then
$$
                  z+2k=w,\qquad
                  \#\text{doubles}=i-z-k.                   \tag{6}
$$
In particular there is always a double since $w<i$.
Each double is an aligned junction of radius $q$, whose
remaining active distances are at most
$\sqrt{1+q^2+2Cq}<M$ by 2098. A free site can contribute at
most two active contacts at any fixed $s\ge M$ by circle
intersection (the center contributes none).

For a single let $\varepsilon\in[0,\alpha)$ be the angular error
of its unique farthest active vertex from its antipodal direction.
Its radius $y$ satisfies
$$
          1+y^2+2y\cos\varepsilon=B^2.
$$
It increases strictly from $B-1$ to $q$ as the error increases to
$\alpha$. The next largest active distance is
$$
        E(\varepsilon)=
          \sqrt{1+y^2+2y\cos(2\alpha-\varepsilon)} .         \tag{7}
$$
This occurs twice at $\varepsilon=0$ and once otherwise, by
the polygon's equal angular spacing. It is strictly increasing
and continuous since $x>0$, with limit $B$ at $\alpha$ and
$E(0)^2=B^2-2(B-1)(1-x)$. All smaller or tied subsequent
distances have angular error at least $2\alpha$ and squared
length at most
$$
                    1+q^2+2qx=B^2-2q(c-x).
$$

For $h\ge9$ this last bound is **strictly below** $M^2$;
in particular $E(0)<M$. Here are rational guards. Since
$C\ge1/2$, $c>.939$ by monotonicity of $4c^3-3c$ on this
range. The positive solution $r$ is increasing in $c$ since
$r'=(12c^2-3-r)/(r+c)>0$. At $c=.939$ one has
$f(.75)<2+2(4c^3-3c)$, so $r>.75$, $B>1.5$ and $q>B-1>.5$.
With $\lambda=1-r=8c(1-c^2)/(1+r+2c)$, we get
$$
 B^2-M^2=\lambda^2(1+r)
 <\frac{512(1-c)^2}{(1.75+2\cdot .939)^2}
 <39(1-c)^2
 <(1-c)(1+2c)=c-x<2q(c-x).
$$

For $h=7$, $E(0)=E_*>M$. Indeed
$.9009<c<.901$ by the signs of $8c^3-4c^2-4c+1$ at these
two endpoints and its increase for $c>\sqrt3/2$.
Substitution and the same monotonicity give $.6<r<.602$,
$B<1.28$ and $x>.62$. Therefore
$$
         B^2-M^2>.398^2\cdot1.6>2\cdot .28\cdot .38
                         >2(B-1)(1-x).
$$

## 4. Counting and realizing the spectrum

At a chosen length $s>1$ with $s<B$, any prescribed number
from zero to $2k$ of active contacts at $s$ can be supplied by
$k$ free sites with all active distances at most $s$. Use
junctions of $K_s$ for two contacts, the opposite rays to active
vertices at radius $s-1$ for one, and distinct points sufficiently
close to the center for zero. There are enough disjoint positions:
$k\le i<h$, and $K_s\subset\operatorname{int}K_B$. Similarly
every prescribed error for singles gives at least $h$ positions
by rotation.

**At $M$.** If $h=7$, no single is possible by (7), so $w$
must be even; take $k=w/2$ and the remaining sites doubles.
All contributions $0,\ldots,w$ beyond the middle cycle are
then possible. If $h\ge9$, each single contributes at most one
at $M$, so the total beyond the middle cycle is at most $w$.
Take $w$ singles, the rest doubles: for each single choose
either error zero for no contact at $M$, or the unique error
giving $E=M$ for one. These choices produce no length between
$M$ and $B$. Adding the independently chosen middle count
proves (3).

**Strictly above $M$.** If $w=0$ all inner sites are doubles,
so this case is impossible. Suppose $w>0$.
For $h\ge9$, or for $h=7$ and $e>E_*$, each single
contributes at most one at $e$, since $E\le e$ and the only
tie at the next distance is at error zero. Thus the bound is
$w$. Use $w$ singles, the rest doubles; choose any positive
number of the singles with $E=e$ and the others with error
zero. For $h=7$ and $M<e<E_*$, singles are impossible, so
$w$ must be even and the free-site prescription supplies all
counts $1,\ldots,w$.

Finally for $h=7,\ e=E_*$, every single must have error zero,
contributing two. The free sites independently contribute
$0,\ldots,2k$. Every $z$ in (4) is feasible using (6),
and a positive total is precisely what makes $e$ occur.
This proves the full spectrum.

## 5. Maximizers and equality sets

The maximum within (3) is bounded by $h+t-1=n-h-1$,
with a loss of one when $h=7$ and $t$ is even, because $w$
must then be even. For $e>M$ the count is at most
$2w\le2t-2$, strictly below even $h+t-2$ since $t<h$.
Therefore equality in (5) requires $e=M$, all $h$ middle
sites, and the largest permitted $w$ in (3). Each single
must contribute one at $M$ and each free site two, by the
sum bound. A free site contributing two must be a junction
of $K_M$: larger active distances below $B$ are forbidden.

Here is the resulting classification, after normalization of the
outer polygon. In each case take the **entire** middle polygon.
The following selections of a total of $t$ inner sites are
necessary and sufficient; within each row any subset of the
indicated size works independently.

* For $h\ge9$, choose an integer $0\le k\le\lfloor(t-1)/2\rfloor$.
  Take $k$ junctions of $K_M$, $k+1$ junctions of $K_B$, and
  $t-1-2k$ points among the $2h$ singles with $E=M$. The latter
  are the two reflected positions per active support from (7).
* For $h=7$, take $\lceil(t+1)/2\rceil$ junctions of $K_B$
  and the remaining inner points at junctions of $K_M$.

All these selections are feasible by §2 and §4. In particular
multiple singles having both $B$ and $M$ as active distances
do not create any additional lengths in $(M,B)$. Every maximizer
has $\mu(L)=3h$ and $\mu(B)=n+1+\mathbf 1_{\{h=7,\ n\ {\rm even}\}}$.
Finally $t\le h-1$ gives $n-h-1\le(2n-4)/3$, with equality
only when $t=h-1$, proving Theorem 2.

The [diagnostic](verify.py) uses rational interval comparisons,
finite joint multiplicity checks and simultaneous position tests;
the continuum and all-order claims above are analytic.
