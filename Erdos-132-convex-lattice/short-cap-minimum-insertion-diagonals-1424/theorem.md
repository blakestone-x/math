# Any number of insertions: a local minimum cannot escape a short cap

**Local theorem.** Let J be a strictly convex polygon. Two
vertices X,Y are at unit distance from P and satisfy 0<XY<1.
One boundary chain
```
                       X,T₁,...,T_r,Y
```
is in the closed unit disk at P, with all T_i on the open side
of XY opposite P. The number r of insertions is unrestricted.

Let T be an insertion and let S be a vertex of J different
from T. Set m=TS. Suppose every step on this chain has length
at least m. Then:

* If S is on the chain it must be adjacent to T.
* If S is off the chain and XS,YS≥m, then S lies **strictly
  inside** triangle PXY.

In particular a diagonal realizing the minimum distance among
all vertex pairs in J cannot join
such an insertion to another vertex that is extreme in the
full point set containing J and P. The local theorem does
not require P to be a vertex of J. It does not require T
to be globally extreme either.

## Proof

Place the chord horizontally with X on the left and P above,
and the given chain below. Write
```
 α=asin(XY/2) < 30°,
 X=(−sin α,0),  Y=(sin α,0),  P=(0,cos α).
```
Every insertion has horizontal coordinate strictly between
those of X and Y by the disk condition. Traverse the chain
from X to Y. Each edge has bearing in [−α,α] relative to
the positive horizontal. Indeed the first edge points right
and down between the tangent at X and the chord, and the
last points right and up between the chord and the tangent
at Y. The traversal is counterclockwise by strict convexity
and the chord side. The increasing bearings do not wrap:
total turn at these insertions is below 360°, and the last
principal bearing already exceeds the first.

Two or more consecutive steps have horizontal projection at
least 2m cos α>m, proving the first assertion. Now suppose S
is off the chain. Strict convexity places S strictly above XY.
We prove that S is strictly on the inner side of PY, and
similarly of PX. This suffices for strict containment.

An outward unit normal n at PY is (cos α,sin α). If there
are at least two steps from T to Y, then
```
           (Y−T)·n ≥ 2m cos(2α) > m ≥ (S−T)·n.
```
Otherwise Y immediately follows T. The bearing φ of TY is
in [0,α]. Write ψ=α−φ, let l=TY≥m, and let θ be the angle
counterclockwise from TY to TS. Then 0<θ<180° because S is
strictly to the left of the directed edge TY. We must show
```
             m cos(θ−ψ) < l cos ψ.
```
If θ≥60°, this holds because 0≤ψ<30° and
ψ<θ−ψ<180°. If θ<60°, use YS≥m in the cosine rule to get
m cos θ≤l/2. Consequently
```
    m cos(θ−ψ)/cos ψ = m cos θ + m sin θ tan ψ
                      < l/2 + m/2 ≤ l.
```
This proves the desired strict inequality in both ranges.
Reflect the picture across the vertical axis and reverse the
chain to get the corresponding inequality at PX. The proof
is complete.

## Application to occupied unit-disk arcs

Suppose I is a strictly convex polygon of supported sites
on the boundary of a convex intersection of unit disks,
in boundary order. Suppose for each
consecutive pair X,Y the intervening boundary segment with
no other I sites is a short circular arc centered at a
site P and XY<1.
Enlarge I by inserting any number of globally extreme
vertices inside the closed disk intersection, retaining a
strictly convex polygon J in which the order on I is unchanged.

For an occupied insertion slot XY all I vertices other than
X,Y are on the P side of XY: the intervening short arc is
on the opposite side, and the rest of the intersection
boundary is on the P side by convexity and strict convexity
of the disks. Hence intervening vertices of J are strictly
opposite P by polygon order. All steps on the resulting
chain are in P's closed disk. Applying the local theorem at
the minimum pair length of J, or at the global minimum for
any such pair in J, shows that **every minimum pair between
insertions is a side of J**. No bound on the number of slots,
the number of insertions per slot, or a diameter-gap
inequality is needed.

For example, in the full-support strict ledger of
[1418](../n19-h9-six-center-matching-or-two-stars-1418/theorem.md),
the inactive hull vertices are such insertions, all arc
junctions are occupied, and all pairs in I are below one.
The diagonal count d there is therefore zero, stronger
than the inequality L≥d needed in that proof. This use
requires the stated common-arc hypothesis; it is not a
claim about slots spanning a vacant junction.
