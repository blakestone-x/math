# Third-distance rarity with few sites outside the active and cut polygon

Let $S$ be a finite set of $n$ distinct planar sites, with its
three largest original distances normalized to $D>1>d$. Write
$p=D^2-1$, $\delta=1-d^2$ and $\rho=\mu(1)-n$, where $\mu$
counts original unordered pairs. Assume the original diameter
graph has $h\ge3$ edge-bearing components, all trees, and no
actual selected seam (no diameter isolate unit from both extreme
diameter mates of an original pivot). Let $A$ be the original
diameter endpoints, and $C$ all endpoints of actual unit pairs
between diameter isolates, called cuts. Put
$$
                  F=S\setminus(A\cup C),\qquad s_0=|F|.
$$
Cuts may be absent.

**Theorem.** In the band $\delta\le2p/3$,
$$
 \boxed{\displaystyle
 \mu(d)-n\le s_0+q-2g-2\beta+a_\star-2\rho-i-k-L-\Delta .}           \tag{1}
$$
Here $q$ is the number of occupied original component jumps,
$g$ is the number of cut-graph components on $C$ (zero without
cuts), $\beta$ is the number of multiedge diameter components,
and $a_\star$ the number of these which are original stars.
The nonnegative count $i$ is the number of pins (sites with
neither diameter nor unit partner), $k$ is the number of missing
original switch marks, vacant legs and occupied arms, $L$ counts
the terminal leaves of multiedge retained paths with at least
two actual singles, and $\Delta$ is the nonnegative hidden-fan
defect in [2678][transverse], defined in the proof.

If some diameter component is a nonstar, the conclusion of two
rare distances follows whenever
$$
                  s_0\le 2g-q+2\beta-a_\star+2.                   \tag{2}
$$
In particular $s_0\le g+\beta+3$ suffices. Thus five sites
outside $A\cup C$ suffice if there is a cut, and four suffice
if there are no cuts. These are sufficient conditions, not a
statement for all populations or all deficits.

The band assumption follows automatically if one vacant jump
has both its ordinary junctions present as actual noncut
doubles, regardless of whether its crossed legs are marked.
This last assertion uses only their original four terminal
ends, not an all-multiedge hypothesis.

**Order 25/26 corollary.** Consider a weak minimum
$m\ge\sqrt{D^2-1/4}-\sqrt3/2$, at least three edge-bearing diameter
components and a retained path on at least eight vertices.
The theorem excludes a failure in the low-deficit band if
there is a cut and $|A|+|C|\ge n-5$, or if there are no cuts
and $|A|\ge n-4$. It also excludes these same populations if
there are two actual noncut doubles at one vacant jump (no
leg hypothesis). In particular this covers the corresponding
low-deficit or double-vacancy sectors at $|A|+|C|=22$, and
at $h+q=8$ even without assuming that equality.

## 1. Original roles and three separate third-distance charges

Use the original half-period diameter word and cut gaps of
[1960][cuts] and [1964][word]. The $h$ simultaneous component
jumps include the coordinate exchange at wrap. Of these $q$
are occupied by actual cuts. Every cut belongs to just one
occupied jump, so $g\ge q$. Let $a=|A|$, $c=|C|$, and write
$t=a-u$ for the retained active count, suppressing exactly
the $u$ strictly intermediate original fan leaves only for
describing the order. The counts of missing switches and vacant
legs sum to $b$, and the missing occupied arms to $w$, so $k=b+w$.

Write $E$ for the sites of $F$ with an actual unit partner,
and $I$ for the pins, $i=|I|$. Within $E$ let $e$ be the
number of singles and $j$ the number of doubles, according
as they have one or two active unit supports. There are no
unit pairs inside $F$, or from $F$ to $C$: their endpoints
would otherwise be in $C$. The supports in $E$ are therefore
active. The strict interior and ordered arcs of the original
active unit lens give at most two supports, at consecutive
retained centers when there are two [2255 §2][arcs].
Indeed three disjoint diameters from three components give
$D\le2/\sqrt3$ by the projective head exchange, so a bounding-box
center lies strictly within one of the actives. By the seam
hypothesis the only possible noncut doubles are at ordinary
sides. No double can choose an occupied side, whose active
ends are on opposite sides of a cut, since both its disjoint
unit arms would have to cross that cut. There is at most one
per side; in particular
$$
                     s_0=e+j+i,\qquad j\le2(h-q).                 \tag{3}
$$

We apply only the **strip and column** bounds of [2678 §2,
including (4)][transverse]. Their input is exactly the full
original forest on at least three nontrivial components
and the numerical band $\delta\le2p/3$. Bare components,
cuts, pins, original hidden leaves, and either sign of the
unit surplus are allowed. More explicitly that band gives
the source's (2): $p\le1/3$, $d^2\ge7/9$,
$D^2<2d^2<1+d^2$, and $D+d>2$. The last follows from
$\delta\le2(D+1)(D-1)/3<(3-D)(D-1)$ for $D\le2/\sqrt3$.
This is not an application of a theorem to $A\cup C$ or to
another subset with changed scales.

For clarity the covered pairs are the following disjoint
classes, with every pair measured at the original $d$.

1. **Strip and column pairs.** First use the strip bound for
   pairs internal to the original occupied strips between
   opposed lists of retained active terminal ends and cut
   endpoints. Charge the union of these strip pairs at most
   $c-q+w$; if listed twice a pair can be assigned to the
   first strip. Among all other pairs, count those with
   at least one endpoint in $A\cup C$ and neither endpoint
   a pin, by the column bound
   $t+e+b-(2h-a_\star)-L+3u-\Delta$.
   This is precisely the scope of 2678 (4) when no seam is
   selected: original isolate-to-hidden contacts are included
   here and hidden leaves are not strip vertices. There are
   no restored-seam charges. To spell out the notation, for
   each original pivot $O$ with $h_O>0$ omitted leaves let
   $e_O$ count its nonleaf extreme mates, and let $H_\ast$
   count these pivots. Then
   $\Delta=2(u-H_\ast)+\sum_{O:h_O>0}(h_O-e_O)_+\ge0$,
   since a counted pivot accounts for at least one omitted
   leaf. Renaming the source's bare-component count to
   $h-\beta$ does not change $2h-a_\star$.
2. **Pin-to-polygon pairs.** Each original pin has at most
   two $d$-neighbors in the entire original $A\cup C$
   (including the hidden active leaves). The simultaneous
   pin-cap argument is below; its cost here is $2i$. These
   pairs have the unique endpoint in $F$ which is a pin,
   so none was charged in the columns.
3. **Pairs internal to $F=E\cup I$.** This includes all
   supported-isolate and pin combinations, with no pooling
   or supplementary vertex charges. There is no $D$ because
   $F$ contains no active sites, and no unit pair because a
   unit pair of isolates is a cut and its endpoints would
   be in $C$. Thus every such pair is at most $d$. If $d$
   occurs within $F$, it is its diameter and occurs at
   most $s_0$ times by the planar diameter bound, recalled
   in [1899][planar]. If it does not occur, the count is
   zero, including when $|F|\le1$.

For the simultaneous cap in item 2, all $d$-contact rays
from a pin span an interval of width at most $\pi/2$:
they lie on its $d$-circle and their mutual distances are
at most $D\le\sqrt2\,d$. Unwrap about one reference ray in
$[-\pi/2,\pi/2]$; the extreme pair's minor angle is then the
whole span, and is at most $\pi/2$.
An active interior target is impossible by [2169][pin]:
its exact conditions are $h\ge3$, $\delta\le p$ and
$D\le\sqrt2\,d$, all holding here. That result rules out
an active target between **any** actual $d$-targets, not
just between active ones.

For a cut target $P$ intermediate between two contact rays
to $X,T$, place the original pin at zero and let $U$ be the
actual cut mate of $P$. In this short sector write
$P=sX+tT$ with $0<s,t<1$, $s+t>1$ by the sine rule and
strict triangle inequality. If $UX\le d$, comparison of
squares gives $U\cdot X\ge |U|^2/2>0$ and
$U\cdot X>U\cdot P$ because $UP=1$ and $|X|=|P|=d$.
Also $U\cdot T\ge U\cdot P$ since $U$ is an isolate and
$UT\le1$. Dotting the displayed expression for $P$ gives
$(1-t)U\cdot P\ge s\,U\cdot X$, impossible: if its left
side is positive use $1-t<s$ and $U\cdot P<U\cdot X$,
and otherwise the right side is positive. By symmetry
$UT>d$ also. Thus $UX=UT=UP=1$, impossible for three
distinct sites on the circle of radius $d$ at the pin
and the unit circle at its distinct cut mate $U$ (here
$U\ne0$ because the pin has no unit partner). So neither
an active nor a cut target is interior to the list of
$d$-rays. These two types share the same two extreme
positions, not two separate allowances.

## 2. Combining the signed original counts

Adding the disjoint charges, using $n=a+c+s_0$, $t=a-u$,
and $e=s_0-i-j$, gives
$$
 \begin{aligned}
 \mu(d)-n
 &\le (c-q+w)+(t+e+b-(2h-a_\star)-L+3u-\Delta)+2i+s_0-n\\
 &= -q+k+i-j+s_0-2h+a_\star+2u-L-\Delta .
 \end{aligned}                                                     \tag{4}
$$
The original unit identity, valid also when there are no
cuts, is
$$
                        \rho=j+2q-g-i-\beta-u-k .                 \tag{5}
$$
For instance the active unit count is $a-u-\beta-2q-b$,
the arms $4q-w$, the cuts $c-g$, and the remaining units
$e+2j$, by [1960][cuts] and [2678 §2 (3)][transverse];
subtract the original $n=a+c+e+j+i$. No unit edge was
deleted from either length or population counts.
Substitute $k+i-j=2q-g-\beta-u-\rho$ in (4).
Separately, (3) and (5) give
$$
                        u\le2h-g-\beta-\rho-i-k.
$$
This is an upper bound with the **positive** coefficient
of $u$ remaining in (4) after the first substitution. Using
it gives exactly (1), without any assumption on the sign
of $\rho$.

If $\rho\le0$ the unit and the forest diameter already
suffice. Otherwise $\rho\ge1$. Then (2) and the nonnegative
deficits in (1) imply $\mu(d)\le n$. If a nonstar exists,
$a_\star\le\beta-1$, so
$2g-q+2\beta-a_\star+2\ge g+\beta+3$.
With cuts $g\ge1$, without cuts $g=q=0$, and in both
cases $\beta\ge1$. These give the advertised thresholds.

## 3. A genuine double vacancy implies the band, without leg marks

This is the local four-end argument of [2602 §2][twodouble],
with its hypotheses verified here on the original jump.
Write its actual disjoint terminal diameters as $WR=NS=D$
and its ordinary sides as $WN=x$, $RS=y$, with $x\ge y$ by
exchange of the sides. The four active ends are distinct
and strictly convex, with cyclic order $W,N,R,S$. Both
ordinary sides are below one: this is the active-side test
in [2678 §1][transverse], using a third diameter component
and the strict diagonal-sum inequality. It uses no deficit
hypothesis. The crossed lengths $NR,WS$ are at most one
because they join distinct diameter components; we do not
require either to be unit. Both junctions are distinct
actual noncut isolates in the original active unit disks.
An exterior intersection at either base cannot be a unit
junction: apply the four-point comparison (1) in
[1963][exterior] with the two opposite active ends as
witnesses, their separation $<1$, matched spoke lengths
$D$ and crossed lengths $\le1$. This uses that elementary
comparison, not 1963's diameter-matching theorem. Thus the
actual junction at $WN$ is inward and so is the one at $RS$.

Put $G(z)=\sqrt{1-z^2/4}$. Take $W=(-x/2,0),N=(x/2,0)$,
$R=(u_1,v_1),S=(-u_2,v_2)$ with $v_1,v_2>0$. Subtracting
squares for the matched/crossed pairs gives
$u_1,u_2\ge b_0=p/(2x)>0$, hence $y\ge2b_0$.
Let $J=(0,G(x))$ and $Q$ denote the two actual inward
junctions. Reflect the coordinate frame in the vertical axis and
exchange $W,N$ and $R,S$ if needed so $Q_x\ge0$. At $R$, the ray to $W$ makes smaller angle
with $RS$ than the ray to $Q$:
$$
  \cos\angle SRW\ge\frac{y^2+p}{2Dy}>\frac{y}{2}
                                   =\cos\angle SRQ .
$$
The strict inequality uses $p>(D-1)y^2$. Both rays are on
the same inner side of $RS$. Thus $Q$ is on the side of
$WR$ toward $N$, by the strict ray order. Point
$R_0=(b_0,G(x-2b_0))$ is at distance $D$ from $W$,
and is on a ray at least as steep as $WR$ since $u_1\ge b_0$.
The ray to $Q$ is below $WR$ with signed angle greater
than $-\pi/2$ as $Q_x\ge0$; the upper rays considered
are in the first quadrant. Their differences are less
than $\pi$, so $QR_0\ge QR=1$ by the cosine law.

Set $y_0=2b_0$, so $xy_0=p$ and $0<y_0\le x<1$.
Put $H_0=G(x-y_0)$ and $z_0=G(x)+G(y_0)-H_0>0$.
The two coordinates of $R_0-J$ are nonnegative. In the
closed right half-disk centered at $J$ with radius $z_0$,
the point farthest from $R_0$ can be taken to be its bottom
point $J-(0,z_0)$: expand the square and use those two
signs. Its distance from $R_0$ is one since the coordinate
differences have magnitudes $b_0,G(y_0)$. All points in that
right half-disk with radius strictly less than $z_0$ are
strictly closer than one, also when the vertical coordinate
of $R_0-J$ is zero. Consequently $JQ\ge z_0$.
The two original noncut doubles cannot be at one or $D$,
so $d\ge JQ\ge z_0$.

For the scalar comparison expand
$$
 1-z_0^2=xy_0/2-2\bigl(H_0-G(y_0)\bigr)
                    \bigl(H_0-G(x)\bigr).
$$
Since
$H_0-G(y_0)=x(2y_0-x)/(4(H_0+G(y_0)))$ and the other
factor is its exchanged form, their product has absolute
value strictly less than $xy_0/12$: each sum in the
denominators exceeds $\sqrt3$ and both linear factors
have absolute value less than two. Thus
$\delta\le1-z_0^2<2p/3$, as required. This derivation
uses no hypothesis on marks, bare blocks, number of cuts
outside the jump, minimum distance, or rational distances.

## 4. The weak order-25/26 applications

For the weak minimum in the corollary a selected seam cannot
occur. A diameter of another component crosses both spokes
to its putative support mates. The mates lie on the same
side of that exterior diameter and within one of both ends.
With those ends at $(\pm D/2,0)$ their abscissas are strictly
between the end abscissas. Comparing from the higher mate
to the other and to the farther end shows their span $z$
is strictly below one, by strict horizontal and weak vertical
comparison. The feasible junction is the one on the pivot's
side of the support line, whose displacement is
$\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<\sqrt{D^2-1/4}-\sqrt3/2$.
The other intersection misses the pivot's unit disk.
The strict gap rules out equality at the weak minimum as well.
The long retained path is in a nonstar. Thus the indicated
population bounds are exactly $s_0\le5$ with cuts and
$s_0\le4$ without cuts, and the theorem applies.

The component jumps of [1964 §3][word] also ensure the
original diameter graph is a forest in this disconnected
application. For $h+q=8$, the original long component retains
at least
eight vertices; each other component retains at least two,
one more if multiedge, and every omitted leaf was original.
Hence $a\ge8+2h+\beta+u-3$ and $c\ge2q$ because in the half-period each active gap
belongs to exactly one advancing step [1960 §1][cuts], so
the occupied gap pairs have disjoint original cut endpoints. Therefore $a+c\ge22$ without needing
a separate cut-polygon cap or an equality assumption.
At orders 25 and 26 this is within the claimed population
thresholds. The result is restricted to the specified deficit
or double-vacancy condition; no full weak-band closure at
either order is asserted. $\square$

**Reproduction.** Run sha256sum -c 3202.sha256 and
python3 -IB verify.py | diff -u replay.txt -. The checker
verifies the exact signed bookkeeping and finite threshold
implications, not geometric realizability.

[planar]: https://github.com/blakestone-x/math/blob/9593a6a90dead263daab180e1e53cb13263cc9df/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[exterior]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[pin]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/no-active-third-distance-mark-2169/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[twodouble]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[transverse]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
