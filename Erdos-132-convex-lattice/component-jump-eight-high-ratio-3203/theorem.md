# The high-ratio obstruction at total component and occupied-jump count eight

Let $S$ be a set of distinct planar sites. Normalize the three
largest realized distances to $D>1>d$, and write
$$
 p=D^2-1,\qquad \delta=1-d^2,\qquad
 m=\min_{X\ne Y}|XY|,\qquad w_*=\sqrt{D^2-1/4}-\sqrt3/2.
$$
Let $h$ be the number of edge-bearing components of its original
diameter graph. An active site is an original diameter endpoint,
and a cut is an actual unit pair of diameter isolates. Let $A$
be the actives and $C$ the cut endpoints. A simultaneous
component jump of the original diameter word is occupied when
a cut joins its two ordinary gaps; write $q$ for their number.

**Theorem.** Suppose $h+q=8$ and some original diameter component
has a retained path on at least eight vertices, suppressing
only strictly intermediate true diameter leaves for the path
description. Suppose there are at most four original sites
outside $A\cup C$, and
$$
                  m\ge w_*,\qquad \delta>2p/3,\qquad
                            \delta/m+m\ge\sqrt3 .
$$
Then at least two distinct realized lengths each occur on at
most $|S|$ unordered pairs. If the unit is rich and
$\delta<p$, then the minimum is a second rare length besides
the diameter, both for $m>w_*$ and at equality $m=w_*$.

**Order-25/26 corollary.** The same conclusion holds for
$|S|\in\{25,26\}$ without separately assuming at most four
sites outside $A\cup C$. There is no palette cap or bound on
the number of bare components. This handles the high-ratio
part of the high-deficit band in the stated roster. It does
not treat $\delta\le2p/3$ or the high-deficit low-ratio region
$\delta/m+m<\sqrt3$, and is not a full weak-band closure.

## 1. Exact original counts and the pin limit

Write $n=|S|$, and call a multiplicity rich if it exceeds $n$.
By [2199][forest], if there is a diameter cycle or
$\delta\ge p$, the conclusion already holds. Otherwise the
original diameter graph is a forest and its diameter is rare.
If the unit is rare there is nothing more to prove. Assume
henceforth $2p/3<\delta<p$ and $\mu(1)>n$.

Since $0\le q\le h$, the hypothesis $h+q=8$ gives
$4\le h\le8$. Let $\beta$ be the number of original bare
(single-edge) diameter components. The retained long path
belongs to a nonstar and $\beta\le h-1$.

In the weak band there is no actual selected seam by the
geometric comparison in [2738 §1][high] (including $m=w_*$).
A vacancy cannot have two selected ordinary sides:
the actual two-junction estimate of [2602 §2][twodouble]
would give $\delta<p/\sqrt3<2p/3$, using no leg hypothesis.
This is the local four-terminal comparison as used in
[2738 §1][high], not the global all-multiedge theorem of 2602.
For clarity, a vacant ordinary jump has two original
diameter cells in distinct components, four distinct
strictly convex terminal ends, two subunit ordinary
sides, crossed lengths at most one and, in this prohibited
case, two original noncut isolates at the inward junctions.
The ordinary sides are strictly below one by the original
mark or third-component crossing test. Thus bare components
at the ends do not change the hypotheses of that comparison.

Use the original counts of [2738, (3)][high]:
$z$ empty vacancies (no ordinary double), $b$ missing
original active marks, $u$ hidden true diameter leaves, $i$
pins (sites with neither an actual diameter nor a unit
partner), $w$ missing occupied arms, and $\ell$ simultaneous
steps in the cut lists. All six are nonnegative. Since
each vacancy has at most one actual double, their number is
$j=h-q-z$. The original identity is
$$
                 \mu(1)-n=\beta-(z+b+u+i+w+\ell).
$$
The active switches and legs and the original cut arms and
cuts are the actual incidence slots of [1960][cuts] and
[1964][word]; none of these counts ignores pairs to hidden
leaves. Richness, integrality, and $\beta\le h-1$ give
$$
                           z+u+i+w\le h-2.                        \tag{1}
$$
The $j$ doubles and $i$ pins are distinct members of
$S\setminus(A\cup C)$, so $j+i\le4$. In particular
$$
                     z=h-q-j\ge 2h-12+i.
$$
Combine this with (1) and $z\ge0$ to get both
$i\le h-2$ and $2i\le10-h$. At $h=4,5,6,7,8$ the
resulting respective pin bounds are $2,2,2,1,1$.
In all cases $i\le2$ and $h-2+i\le7$.

## 2. The palette-free minimum argument in both bands

Let $P$ denote the number of actual minimum pairs with at
least one endpoint a pin (an internal pin pair is counted
only once). We apply the **pin paragraph of [2738 §4][high]**,
before its particular three-bare corollary: for $h\ge4$, the
same original high-ratio scale yields $D+3m<\sqrt3$ and no
pin can meet an active at $m$. The local normal-cell
comparison there permits each pin at most three supported
isolate minimum neighbors, and prohibits two adjacent pins
from both attaining three. It uses the scale $D+3m<\sqrt3$,
actual unit supports (including an actual cut mate as
support), and no palette or bare count. Since $i\le2$,
it gives
$$
                                P-i\le2i .
$$
With two nonadjacent pins the contribution is at most six;
with adjacent pins at most five supported incidences plus
their own pair gives the same bound. The cases zero and
one pin are immediate. This invokes the local paragraph,
not the source's later eight-low or factor-two corollary.

For every retained path $B$ with at least four vertices
as in 2738, put $A_r=\sum_B(|B|-r)$ for $r=1,2$. The retained long path gives $A_1\ge7$ and
$A_2\ge6$. Also let $C_{\rm nb}\ge0$ be the count of
occupied incidences at original nonbare components. Thus
[2738]'s general palette-free inequality (1) gives, for
$m>w_*$,
$$
                  \mu(m)-n
   \le z+u+\lfloor w/2\rfloor+(P-i)-A_1-\lceil C_{\rm nb}/2\rceil .
$$
By (1) and $P-i\le2i$, the sum before the two subtractions
is at most $h-2+i\le7$, so $\mu(m)\le n$.
At the boundary $m=w_*$ we use the distinct general
inequality (2) of that source:
$$
                  \mu(m)-n
    \le z+u+\lfloor w/2\rfloor+(P-i)-A_2-h-q
    \le 7-6-8=-7 .
$$
No strict inward-minimum statement from the first band was
imported at equality. In both cases the minimum is distinct
from the diameter and is rare on the original set.

To verify the order-25/26 corollary directly, the long
component retains at least eight vertices, and each other
component retains at least two, plus one more if multiedge.
At least one multiedge component exists. Thus
$|A|\ge 8+2(h-1)$ before adding any original omitted leaves.
Distinct occupied jumps have disjoint ordinary gap pairs
by the original half-period in [1960 §1][cuts]; every
occupied jump contributes at least two cut endpoints.
Consequently $|A|+|C|\ge8+2(h-1)+2q=22$.
At order 25 or 26 there are at most four outside sites,
as used above. No separate rank or equality roster theorem
is needed. $\square$

**Reproduction.** Run sha256sum -c 3203.sha256 and
python3 -IB verify.py | diff -u replay.txt -. The integer
checker verifies the two pin limits and both distinct
boundary deductions.

[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[twodouble]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[high]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/three-bare-high-ratio-hidden-slot-2738/theorem.md
