# Independent review: one selected side on a marked run (2352)

**PASS** on the submitted three files, sorted raw SHA-256
**271ddd2523f9690bff7d5de9cc4bb302b66b0e76e97cb5dab4cd12c1058c73db**.
Theorem SHA-256 **cf15f65ea5ddb12f2718efff792ba17c08746feac5962a02499da60654b4912f**.
I had no private proof or code contribution to this result. This
is internal nonauthor review, not external peer review or formalization.
The GNU C++20 replay compiled with assertions enabled and agreed
byte for byte in both modes, including every auxiliary counter and
zero unresolved leaves.

## Reconstruction of the seven sites

The specified cyclic order can be made counterclockwise by reflection.
In the base frame, subtraction of the squared distances from $R$
and $S$ to $W,N$ puts their projections at $(D^2-1)/(2x)$ and
its negative. The heights agree in magnitude and have the same
positive sign by strict convexity. The span $y$ therefore gives
$D^2=1+xy$ and the common height $h$. The wrong intersections
for $X$ give a vertical separation of at least $\sqrt3$ to the
opposite base; they cannot give the required lows. The remaining
two modes are exactly the proposed ones.

Independently put $d=1+xy$, $t=\sqrt{4d-z^2}$,
$u=z^2-xy$, $v=\sqrt{4z^2-u^2}$, $a=(x+y)/2$.
In the orthogonal frame of the vector $(a,h)$ and its positive
quarter-turn, the unit direction $e$ of $WZ$ has coefficients
$z/(2d),t/(2d)$. The sign of the latter follows from the
positive determinant of $R,Z,W$. The unit vector $WV$ is
$(u e-vJe)/(2z)$, with the minus sign forced by $W,V,Z$.
The two oriented determinants are $zt/2,v/2$, respectively.
A zero radical in the second one need not be rejected; retaining
such a boundary only enlarges the domain. This verifies the signed
branches without supposing equality or inequality of $x,y$.

Each mode has four diameters and five measured unit distances,
leaving twelve lows. The remaining two distances from $X$ to
the opposite row agree, giving eleven slots. The code's T is
$V$, S0 is $S$ and the seven-point array starts with $X,W,N$.
I checked each slot, including the sign in
$ZS^2=1+z^2-(x-y)ze_x-2hze_y$. There is no hidden second
selection or missing-label order assertion in this test.

## Interval and capacity checks

The ratio bound to one gives $\lambda_1\ge1/256$ and hence
the squared floor $1/65536$. On a true instance the projection
$q$ lies in $[-1,1]$, with positive denominator $2z$. Clipping
is sound, as is testing $3D^2>4$ by a strict lower bound.
In the palette test, sorting by upper endpoints before clipping
cannot reverse their clipped order. If the previous stab does
not reach the next interval then no earlier true rank can do
so by induction; the next rank is bounded above both by the
interval end and by the allowed factor-four step, when such a
step has a predecessor. After $j$ stabs there are $9-j$ possible
steps to one. Endpoint contact is never treated as a strict
separation when extracting disjoint intervals.

Eight disjoint lows exhaust all eight low ranks. Each ordered
choice of two of the ten squared ranks at $W,N$ locates at most
one auxiliary per ordinate sign in a fixed realization:
$l-r=2xa_0$, and the squared ordinate is $l-(a_0+x/2)^2$.
The code retains both signs and any uncertain tangency. Its
allowance of high ranks to $X$ in this filter can only relax the
test. In the spatial cover, distance to $X$ is always forced low;
other contacts are forced low only if neither upper rank can meet
them. The cover requires no low contacts between auxiliaries.
Its lower separation bound cannot exceed the true minimum. Both
the diagonal and merge tests are strict, so even overlapping
retained rectangles allow at most one true site per rectangle.
Reaching fourteen rectangles or the visit cap defers. The
algorithm never discards a primary box for lack of progress.

The fixed scale permits all primary splits: the initial numerator
width is $255\cdot2^{26}$ at scale $2^{34}$ and the depth is
fourteen. Spatial side below $1/4096$ suffices to start a rectangle.
There are at most eighteen slots in a spatial test. Endpoint
sums fit before the range checks, products and squared diagonals
fit signed 128 bits, and the square-root seed is adjusted against
exact integer squares on both sides. The replay has no derivative
or rank-gradient premise.

## Tree consequence and scope

For at least three components each pair of consecutive blocks
meets only once. The original last two steps toward an end with
no insertion at its pivot are unlike. After exchange this gives
$(Z,V),(Z,R),(W,R)$, followed by $(N,S)$; opposite ends are
handled by reversing the read. $V$ is the **actual** earlier
mate at $Z$, possibly intermediate, not a deleted substitute.
The active mark rule leaves only $WV$ inside this three-edge
subpath and the two crossed legs between the blocks. In particular
$VN,VS,ZN,ZS$ are neither diameters nor other cross-block marks.
The diameter cells fix the cyclic order. At the two possible selected
sides, the unit-disk argument gives exactly two supports and
the no-cut condition makes all remaining isolate contacts low.
There are at least $n-7\ge14$ actual sites outside the seven,
all low to $X$. These facts meet the local theorem without any
requirement of rarity on an induced subset.

The terminal single-step run either has a repeated step, consuming
a distinct inserted leaf at that pivot, or its bordering switch
must be absent as a mark. A component of graph diameter $t\ge3$
has $t-2$ switches. Its two end switches can coincide precisely
when $t=3$; the minimum with one in the first sum prices this
correctly. Different blocks use separate resources. The inequality
does not price a two-edge star or a one-leg, twice-selected jump,
and is not a theorem excluding arbitrary single-edge runs.

## Additional checks

Run **python3 -IB independent.py** with SymPy installed and compare
[the output](independent.txt). It reconstructs the coordinates
in the frame above, checks both determinants, and checks that the
full pair assignment in each mode matches the symbolic squared
identities or literal direct norms. It also enumerates the original
binary single-step words of lengths 2 through 10 with graph diameter
at least three, including the two end reads and all missing-turn
masks. Those finite tests supplement the argument; the charge
proof itself does not impose a path-length cutoff.
