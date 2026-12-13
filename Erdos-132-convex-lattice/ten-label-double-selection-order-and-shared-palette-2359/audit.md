# Independent audit: local order and shared-palette exclusion (2359)

**PASS** for the six submitted files, sorted raw concatenation SHA-256
**e96594fb729ff672318ab6d89cbac1a1013b402fd1376217dcafc191e84c3318**.
Theorem SHA-256 **b6cbf2779a8a297cc9b5392a2c6b060b8f7c0e0545e1a04d8b6cb6577d5108c2**.
This is internal nonauthor review, not external peer review, formalization
or a novelty assessment. The author confirmed no private proof or code
contribution from this reviewer. I checked the six exact hashes and
rebuilt both C++20 programs with assertions enabled. Both stdout streams
matched the signed files byte for byte, including the 120 order leaves
and the four rows of zero open boxes.

The conclusion is **local only**. In particular, no global forest case
is inferred. The common palette is assumed, the bound is $D^2-1\le.255$,
the true minimum is at least $w$, and all stated lows are strict.
Unequal half-marked sides require fifteen actual further sites low
to both selections; in the equal half-marked and all fully marked
cases one needs the specified additional $Z$ and fourteen **other**
such sites. There is no exclusion here of those latter cases without $Z$.

## Geometry and modes

With $Q=(0,0),B=(1,0)$ the identities $QP=BF=D$ and $BP=x,FQ=y$
force the indicated positive heights after reflection of the whole
polygon. Ptolemy on $B,P,F,Q$ gives $0<z\le1$, strictly below one
in the half-marked case. For both marks the opposite fourth and
third vertices have opposite abscissas and equal positive heights
over the midpoint of $BP$; the trapezoid is cyclic and $xy=p$.
In the frame at $BP$ the wrong unit-circle intersection misses the
disk at $Q$: the midpoint is more than $x/2$ from $Q$ and the signed
altitude cross term is positive for that choice. The same reasoning
at $FQ$ uses $B$. Expanding those signed intersections gives the
submitted $X$ and its reflected, swapped counterpart $Y$. In particular
$QX^2=2X_1,\ BY^2=2(1-Y_1)$, yielding the formula for $XY^2$;
expanding the norm of $(1-xi-yj,xg-yk)$ gives the stated $PF^2$.

Reflection and exchanges $(B\,Q)(P\,F)(X\,Y)$ preserve the one
marked leg and reverse the two side lengths. They sort the unequal
case or reduce the equal case to anchors $P,Q$. If $PF=1$, the
additional reversal $(B\,P)(F\,Q)$ preserves the two selections and
makes the combined action transitive on the four anchors. No side
sort is used in that mode. For either oriented edge $TC=BP$ or
$FQ$ the selection $A$ lies on the left. Thus $CA$ is the clockwise
boundary of the open angular window about $CT$ where a unit ray
can reach $Z$ with $TZ<1$. The width is $2\arccos(CT/2)<\pi$.
The turn is positive, of sine $c\sqrt{1-c^2/4}$ and cosine
$1-c^2/2$. The other turn cannot supply the required site. The
program uses $C=P,A=X$ in modes 0 and 2, $C=Q,A=Y$ in mode 1,
and no $Z$ in mode 3. The low entries include all five required
$Z$ distances where applicable. Neither an unmeasured mate nor
a fictitious extra low slot is needed.

## Independent analytic order proof

There is a short check of the strict orders not relying on automatic
differentiation. Write
$$
 \alpha_x=\arcsin(x/2),\quad \beta_x=\arcsin((x-zy)/2),
 \quad \delta_x=(\alpha_x-\beta_x)/2,\quad C=\beta_x+\beta_y
$$
and interchange $x,y$ for the other subscripts. For positive
$x,y\le1,\ 0<z<1$ we have $0<C\le\pi/3$ since
$(x-zy)+(y-zx)>0$, and $0<\delta_x\le\pi/6$. The signed
intersection gives
$$
 X=(1-\cos(2\delta_x),\sin(2\delta_x)),\quad QX=2\sin\delta_x .
$$
As $F=y(\sin\beta_y,\cos\beta_y)$ it follows that
$$
 FX^2-QX^2
 =y[y-4\sin\delta_x\cos(\beta_y-\delta_x)]
 =y[zx-2\sin(\alpha_x-C)].                              \tag{A}
$$
The function $C-\alpha_x+\arcsin(zx/2)$ vanishes at $z=1$.
Twice its $z$ derivative is
$$
       -y/g+x(1/\ell-1/k),\qquad \ell=\sqrt{1-z^2x^2/4}.
$$
Here $k^2-\ell^2=(2zxy-y^2)/4$ and $k,\ell\ge\sqrt3/2$,
so $x(1/\ell-1/k)\le 2y/(3\sqrt3)< y/g$. Thus
$\alpha_x-C<\arcsin(zx/2)$, on a range where sine increases,
and (A) is strictly positive. By symmetry $BY<PY$ as well.
Both differences vanish when $z=1$.

If $x<y$, then
$$
 y^2k^2-x^2g^2=(y^2-x^2)\left(1-\frac{x^2+y^2-2zxy}{4}\right)>0.
$$
Hence $4\partial_z(\delta_x-\delta_y)=y/g-x/k>0$.
Both deltas vanish at $z=0$, so $QX>BY$. Subtracting (A)
and its reflected version gives
$$
 FX^2-PY^2=QX^2-BY^2+2\sin C (y\cos\alpha_x-x\cos\alpha_y)>0 .
$$
At $x=y$ the reflected comparisons are equalities. No order
between the two unpaired intermediate lengths is assumed.

I also checked the submitted interval differentiation itself:
the $z$ sign is always tested, the two $y$ signs are skipped
only on boxes strictly below $y=x$, and the derivative of
the tilded factor is in its first argument. A denominator must
be positive, and a nonpositive lower bound at $H^2$ defers.
The separate Python check below uses explicit hand derivatives
and arbitrary-size integers on a different uniform mesh. It
verifies strict signs including $y=x$, $z=0,1$ and all closed
faces, independently of the preceding analytic shortcut.

## Palette and covers

* The low squared scale is at least $4^{-8}$. Ordered upper
  endpoints remain ordered after clipping. For a cost-two hull,
  two different true labels must lie inside it by the order
  signs. If the penultimate stab is below the lower endpoint,
  at most one of the first $j$ true ranks can meet it, because
  the $j$-th stab dominates the $j$-th true rank by induction. For a cost-one interval the analogous number
  is zero. So the next true rank is no larger than the current
  upper endpoint and at most four times the last stab, when
  one exists. This holds anew on every ratio bridge; allowing
  coincident stabs only relaxes. The final exponent $9-j$
  includes the last rise to one. The in-place order of the
  primary list is valid for extracting strictly disjoint
  intervals. They enclose different actual low ranks, one per
  interval even when it is a two-hit hull.
* If all eight ranks are enclosed, distances to the actual
  $Q,B$ determine an auxiliary up to a sign for the ordinate;
  tangency can be counted twice, never too few. Both signs
  are tested against low $X,Y$ and unrestricted $P,F$ and
  $Z$ when present. For the spatial cover the origin is $Q$
  and $D<2$. A forced low slot is added at $X,Y$ regardless of
  any overlap with a high rank. At another anchor, excluding
  both high ranks after checking the diameter upper bound is
  precisely the test for requiring a new low slot.
* The squared minimum bound is the maximum of $4^{-8}$ and
  a lower bound on the **true** $w^2$, not a selected representative
  low label. The rectangle test uses a strict inequality for
  the squared diagonal, including on merger. Each final ID
  therefore accommodates at most one true site. Overlap can
  only overcount. A cover hitting any visit, cell or ID cap
  defers. The second pass starts with a fresh ID count; the
  first pass stores no cells.
* For a fixed realization, choose one true squared label in
  each of the $k$ disjoint intervals **once**. Its remaining
  $8-k$ labels, even unused ones, determine one sorted tuple
  of closed bins, allowing repetition and either bin at a
  shared endpoint. Every forced slot at every true site either
  meets a chosen interval or hits this same tuple. The record
  mask test is per slot; union is over cells that pass all
  such tests, counting unique IDs. Merging identical bin
  indices into a bit mask cannot remove a true assignment.
  Thus a rejection for all tuples rules out a whole set of
  $q$ sites, not just configurations with a separate palette
  at each site.
* The submitted array counts are 15, 15, 12, 13 at the
  primary stage, at most 22 after attaching one auxiliary.
  The 64-bit ID mask cannot overflow because reaching 64 IDs
  defers. Every primary split is dyadic through depth 12;
  the spatial minimum bound makes side lengths below $1/4096$
  sufficient to start new rectangles. Integer endpoint sums
  fit before the range checks, fixed products and squared
  diagonals fit signed 128 bits, and positive-root guesses are
  corrected by exact inequalities. None of the rejection signs
  relies on floating precision.

## Reproduction of supplemental tests

Run beside the submitted sources (assertions enabled):

    python3 -IB independent_order.py
    g++ -std=c++20 -O3 -Wno-return-type independent_stress.cpp -o independent_stress
    ./independent_stress

Compare the combined output with [independent.txt](independent.txt).
The stress harness includes the exact verifier with its original
entry point renamed and never called. It compares its multi-hit routine
to all triples of one-/two-label demands on thirteen atoms with
eight-label witnesses. It also injects each multiset of zero to four
missing bins, for both site totals, checks duplicate-ID counting and
tests closed-bin endpoints. These finite stress tests are diagnostics,
not a discretization of the geometric claim. The separate order
certificate covers its entire continuous domain.
