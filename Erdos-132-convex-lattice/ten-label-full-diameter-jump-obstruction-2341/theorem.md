# A fully occupied diameter jump with eight low labels: auxiliary-site exclusion

Consider 21 distinct planar sites. Suppose the diameter is $D$,
$1<D\le2/\sqrt3$, and all lengths are contained in
$$
 0<\lambda_1<\cdots<\lambda_8<\lambda_9=1<D,\qquad
 \lambda_{j+1}\le2\lambda_j\quad(1\le j\le8).
$$
Call distances below one low. Let the minimum separation satisfy
$$
 m\ \ge\ w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$

**Theorem.** The following configuration is impossible. Five sites
$W,N,R,S,Z$ are in strictly convex position in this cyclic order
up to reflection. Two other sites $X,Y$ satisfy, together with them,
$$
 WR=NS=RZ=D,\qquad WS=NR=XW=XN=YR=YS=1,
$$
with **all other pairs among the seven low**, including $ZN,ZS$.
Each of the remaining fourteen sites has low distance to both
$X,Y$. Its distances to the five convex sites and to other
auxiliary sites are unrestricted within the stated palette
and minimum separation.

The same exclusion holds with more than 14 such auxiliaries:
choose any 14. The statement is local. In a rolling diameter list
it addresses the two marked crossed legs and two selected ordinary
sides at one jump ($F_2$), with the preceding diameter $RZ$.
It is not an exclusion without the low-contact and scale hypotheses,
or a general rare-distance theorem. Compared to
[2302 §1](../n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md)
it allows one more low label but uses two more auxiliaries, additional
low contacts, and the stated scale and minimum bounds.

## 1. Exact geometry

Put $x=WN,\ y=RS,\ z=WZ$. The palette gives $1/256\le x,y,z<1$.
Orient the first pair horizontally, with the other vertices above.
The projections of $R,S$ onto this axis are opposite by the swapped
distances $D,1$, and their heights are equal and positive. Thus for
$F(a)=\sqrt{1-a^2/4}$ and $f=F(x),g=F(y),h=F(x-y)$ we have
$$
 W=(-x/2,0),\quad N=(x/2,0),\quad
 R=(y/2,h),\quad S=(-y/2,h),\quad D^2=1+xy.
$$
The unit-circle choices are $X=(0,f),\,Y=(0,h-g)$: the other
choices have distance above one from the opposite row since
$f,g,h\ge\sqrt3/2$.
In particular $f+g-h\ge\sqrt3-1>0$.

Write $a=(x+y)/2$, $k_0=z^2/(2D^2)$ and $s=(z/D)F(z/D)$.
Then $Z=W+(u,v)$ with
$$
                (u,v)=(a k_0-hs,\ h k_0+a s).
$$
Indeed $RZ$ is obtained by turning the vector from $R$ to $W$
clockwise through $2\arcsin(z/(2D))$: in the prescribed order
the triple $R,Z,W$ is counterclockwise, fixing the sign.

The following ten squared low slots include every low contact
among the seven, omitting symmetry duplicates:
$$
 \begin{array}{c|l}
 WN,RS,XY & x^2,\ y^2,\ (f+g-h)^2\\
 WY=NY,\ RX=SX & x^2/4+(h-g)^2,\ y^2/4+(h-f)^2\\
 WZ,\ NZ & z^2,\ x^2+z^2-2xu\\
 SZ,\ XZ & 1+z^2-(x-y)u-2hv,\quad 1+z^2-xu-2fv\\
 YZ & |Z-Y|^2 .
 \end{array}
$$
Here a left entry names a distance, the right entry its square.
The chart exhausts closed parameter boxes and retains possible
endpoint coincidences between labels in all tests.

## 2. Ratio-constrained interval stabbing

The following necessary test is used on any list of squared
low slots, including those of an auxiliary not yet located.
Clip each enclosing interval to $[1/65536,1]$; reject an empty
intersection. Sort by nondecreasing upper endpoint (the order
before upper clipping is also valid). Maintain the last stab
$c$, initially zero. For each closed interval $[a,b]$:

* If $a\le c$, continue: $c\le b$ by the order.
* Otherwise insert the first stab at $b$ if none exists;
  after a previous stab, append $\min(4c,b)$ and update $c$.
  Repeat until $c\ge a$, rejecting if a ninth stab is needed.

After $j$ stabs reject if $4^{9-j} c < 1$. This last test
allows all $8-j$ unused low labels **and** one final step
to the required unit. Intermediate stabs inserted just to
bridge a ratio gap need not represent measured distances.

For soundness let $p_i=\lambda_i^2$. After the $j$-th stab
we have $p_j\le c$. This holds for the first stab since the
interval hit must contain some $p_i$. Whenever an interval
still needs a stab, its lower endpoint is strictly larger
than $c$, so it can be realized only by a label after $j$.
Hence $p_{j+1}\le b$ and $p_{j+1}\le4c$; the same induction
works inside a repeated bridge. Earlier intervals remain
covered. No rejection is possible for a feasible list,
including when intervals meet only at endpoints. The final
test follows by advancing from $p_j$ to $p_9$. Allowing an
upper endpoint one for a low slot only relaxes the problem.

## 3. Population tests

At depth at least eight of the primary subdivision, record
a disjoint sublist of the ten low intervals by taking the
earliest finishing interval and repeating on those with
lower endpoint **strictly** above its upper endpoint. Call
the number $k$. More than eight is impossible. This $k$
counts certified distinct values, not the number of ratio
stabs or the true number of distinct low distances. The
next tests may defer a box, never discarding it on a
failure to decide.

**All eight known.** For $k=8$ at depths 8 through 11 the
eight ordered disjoint intervals enclose the eight actual
low labels in squared form. For each ordered choice $p,q$
of squares from them for the distances to $X,Y$, respectively,
an auxiliary has coordinates
$$
   v_0=\frac{q-p}{2(X_y-Y_y)}+\frac{X_y+Y_y}{2},\qquad
   u_0=\pm\sqrt{p-(v_0-X_y)^2}.
$$
Each choice and sign permits at most one site in a fixed
realization. Defer if the denominator gap $X_y-Y_y$ has
lower bound less than $1/512$ and skip a choice only for
strictly negative upper bound on the radicand or failed
distance conditions. Require every squared distance to
$W,N,R,S,Z$ to meet a known interval or $1,D^2$.
The first four tests use the positive sign alone for
**both** signs: their centers form a reflection-symmetric
set, with exactly the same allowed palette. Test $Z$ on
each sign separately. Counting both signs at tangency is
safe. If fewer than fourteen possibilities survive, reject.

**Unspecified labels.** A different test avoids solving for
the missing radii. Use it for $k=7$ from depth ten, for
$k\le6$ from depth eleven, and also for $k=8$ from depth
twelve. The remaining cases defer to primary subdivision.
Use a lower bound $l$ on $m^2$, the maximum of $1/65536$ and
the lower endpoint for $w^2$. All auxiliaries lie in
$[-2,2]^2$ since they are within $D\le2/\sqrt3$ of $W$.

Subdivide this square into four equal closed squares as
needed. On any such square compute intervals for the seven
squared distances from an unknown site to the measured
ones. Reject a square if any upper bound is below $l$ or
any lower bound exceeds the diameter-square upper bound.
Append both slots for $X,Y$ to the original ten low slots.
Of the other five, append any whose interval cannot meet
either $1$ or the interval for $D^2$. Apply §2: failure
discards the square. This condition follows from one
common palette in any actual configuration. A different
palette may survive on each square, harmless for an upper
bound.

Maintain enclosing rectangles, each of diagonal squared
**strictly** below $l$. When a surviving square is itself
this small, merge it into an existing rectangle if the
coordinatewise enclosure still satisfies that strict
test. If not merged and its side squared is below
$l/256$, start a new rectangle. Otherwise subdivide.
Every visited part is therefore either impossible,
enclosed, or fully covered by the four children. Each
final rectangle accommodates at most one actual site,
whether or not rectangles overlap. Finding fourteen
rectangles or exceeding 50000 visits in one such search
merely defers the primary box. Only a completed cover
with fewer than fourteen rectangles rejects it.

## 4. Certificate and replay

The [C++20 verifier](verify.cpp) starts at $[1/256,1]^3$.
At each box it uses the scale $3xy\le1$, the minimum
test on the ten slots, §2 and, where scheduled, §3.
Unresolved boxes split in all three coordinates, keeping
both endpoints at every split. Depth thirteen unresolved
boxes count as open, never as exclusions.

Interval endpoints are signed integers in units of $2^{-34}$.
Sums and differences are exact before the checked bound;
products use all four endpoints and 128-bit intermediates,
rounding down and up via signed C++20 shifts. The positive
reciprocal uses integer division with a one-unit enlargement
above. Roots use a floating guess corrected on both sides
by exact integer squares, with a one-unit upper enlargement.
Square and root lower bounds clip at zero. Every square
root evaluated for a genuine point has a nonnegative
argument; the circle test handles uncertain signs by retaining
zero. Assertions guard divisors, the endpoint range below
$2^{61}$ in absolute value, and the root seed. Coordinate
differences for merging use at most four physical units
and diagonals use 128-bit squares. Square side halving is
exact, checked at each step. Run with assertions:
```sh
g++ -O3 -std=c++20 verify.cpp -o verify
./verify | diff -u replay.txt -
python3 -IB check.py | diff -u checks.txt -
```

The [replay](replay.txt) gives 11767 primary leaves by bounds,
1222499 by stabbing and 390015 by population, **zero open**.
The printed $k$ rows include internal nodes. For $k=4$ all
nine calls defer to primary splitting; for $k=5,6,7$ there
are respectively 601, 3318, 111722 completed population
covers, and for $k=8$ there are 274493 direct tests. This
proves the exclusion. $\square$

A supplementary [integer test](check.py) compares the greedy
rule to literal search over small closed integer intervals,
including duplicate slots, bridging and a prescribed last
label ([output](checks.txt)). It is not a discretization
of the geometric proof.
