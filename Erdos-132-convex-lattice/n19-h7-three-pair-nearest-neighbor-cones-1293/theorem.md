# A single cone for hull and mixed minimum neighbors

**Theorem.** In the nineteen-point exactly-nine-distance counterexample
sector of the [seven-rank chains](../n19-h7-three-pair-seven-rank-chains-1290/theorem.md)
(seven strict hull vertices H, all diameter-active, exactly three hull
pairs at the second length), let S be the unique hull vertex with
two diameter partners A,F. **A and F have no common spoke contact.**
This excludes 112 of the 256 remaining labeled incidences. The
remaining 144 are not asserted realizable; this is not sector closure.

Use units in which the second length is one. Write D>1 for the
diameter, R<1 for the third length and diameter of the twelve sites
I off H, and μ for the global minimum. The sites of I are strictly
convex in I and each is supported (at distance one from some member
of H). Every hull-inner pair is at most one. Every distance except
the diameter must occur on at least twenty pairs.

We adapt the supporting-normal argument for the four-mark sector
and give all bounds here. The new cone counts mixed and hull neighbors
together. In particular it **does not** require μ<D−R.

## A lower bound with just one marked leg

As in the [two-sided fork proof](../n19-h7-three-pair-two-sided-fork-1286/theorem.md),
each row has distinct hull sites P,B,Q,L and inner sites X,Y with
```
 PQ=BL=D,    PX=BX=QY=LY=BQ=1,    PL<=1,    XY=R,
                  a=BP<=R,    b=LQ<=R.
```
Here BQ is the marked leg; PL may or may not be marked. These sites
need not be disjoint from S,A,F or their contacts. Put
```
 p=D²−1,    Δ=1−R²,    u=p/(ab).
```
Ptolemy's inequality gives p<=ab, so 0<u<=1 and D<sqrt(2).
We claim **Δ>p²/2**.

Take B=(0,0), Q=(1,0), with P,L below this axis (the diameters
cross, so BQ is a side of this quadrilateral). By the
[opposing-junction formulas](../n19-h7-three-pair-junction-incompatibility-1279/theorem.md)
in the unit-leg case,
```
 X=(cos δ,−sin δ),    Y=(1−cos γ,−sin γ),
 δ=asin(a/2)−asin((a−ub)/2),   γ=asin(b/2)−asin((b−ua)/2).
```
These use only BQ=1, not PL<1. Indeed the angle PBQ has cosine
(a−ub)/2 by the triangle BPQ, and PBX has cosine a/2. The other
intersection has negative horizontal component since the sum of
these angles is between 120 and 240 degrees; it would have QX>1.
The same choice applies at Q.

With x=sin(γ/2), y=sin(δ/2), the sine difference formula, with
all arcsines between −30 and 30 degrees, gives
```
 ua/4 <= x <= ua/(2sqrt(3)),    ub/4 <= y <= ub/(2sqrt(3)).
```
Hence cos((γ+δ)/2)>=1−u²/6. Expanding XY²,
```
 Δ = 8xy cos((γ+δ)/2) >= u²ab(1−u²/6)/2 >= (5/12)u²ab.
```
Since ab<=R²=1−Δ, we have
```
 ab <= 1/(1+5u²/12) < 1−u²/6
```
by multiplication for 0<u<=1. Substitution into the first lower
bound proves the claim.

## Minimum edges inside I

The perimeter of I is at least 12μ and at most πR by integrating
twice the width over a half turn. Thus
```
 D+μ < sqrt(2)+π/12 < sqrt(3).
```
For a minimum pair U,V in I take supporting unit disks centered at
hull sites B₁,B₂. The vector difference of the outward unit normals U−B₁ and V−B₂
has norm at most D+μ, so their angle
is less than 120 degrees. Place UV horizontal with V on the right.
The first normal has strictly negative horizontal component and
the second strictly positive, since the disks contain both points.
Reflect across UV as needed so that their angles α in (90°,270°)
and β in (−90°,90°) satisfy 0<α−β<120°.

If another inner site Z lay above UV, the supporting half-planes
would bound the base angles of UVZ by α−90° and 90°−β. The angle
at Z would exceed 60°, impossible since UV is a shortest side.
Thus UV is a side of I. There are at most twelve such pairs.

## One cone per center

The checker verifies that every hull vertex has diameter degree
one except S of degree two, and h=AF<=R. Suppose A,F have a common
inner contact J. Write m=sqrt(1−h²/4). On the perpendicular
bisector of AF, J and S have offsets m and sqrt(m²+p) on the same
side (the sum exceeds one while SJ<=1). Thus
```
 μ <= r = SJ = sqrt(m²+p)−m,    p=r(2m+r)>r².
```

At each hull vertex U fix **any** diameter neighbor V. For a
minimum neighbor T of U, whether hull or inner, VT<=1 unless
V has both U,T as diameter neighbors. The sole possible exceptional
unordered pair UT is AF. For every other such neighbor,
```
 cos angle VUT >= (p+μ²)/(2Dμ) >= (p+r²)/(2Dr) = (m+r)/D.
```
The second inequality uses decrease up to sqrt(p).
Since (m+r)²=D²−h²/4 and h<1<D, the half-angle is strictly less
than 30 degrees. Two distinct neighbors in this cone would have
separation strictly less than μ. Therefore at most seven minimum
pairs meeting H remain after setting aside AF, even if a hull pair
is counted twice.

## The possible exception costs a side

Unless h=μ, the total is already at most 19. When h=μ<=r,
```
 2m+r >= 2sqrt(1−μ²/4)+μ > 2,
```
so p>2μ and Δ>2μ².

At least one of A,F has a second contact, as checked on the rows
with J. Name that center A. The contact J is an endpoint of its
short contact arc. Let K be the next contact from J along that arc,
including any intermediate smooth sites in this choice. Then JK
is a side of I by the inherited cyclic contact order and full
support. F cannot also contact K by uniqueness of a shared
junction. Thus FK<=R and
```
 Δ <= FJ²−FK²−AJ²+AK² = 2(F−A)·(K−J) <= 2μ |K−J|.
```
Consequently JK>μ. There are at most eleven inner minimum sides
and at most eight minimum pairs meeting H, again a contradiction.

## Replay

Run with Python 3.10+ and assertions enabled, using the same
sibling directories as in batch 1290:
```sh
python3 ../n19-h7-three-pair-full-support-1249/verify.py --residual > base.txt
python3 ../n19-h7-three-pair-junction-incompatibility-1279/verify.py base.txt --residual > middle.txt
python3 ../n19-h7-three-pair-two-sided-fork-1286/verify.py middle.txt --residual > rows.txt
python3 ../n19-h7-three-pair-seven-rank-chains-1290/verify.py rows.txt --residual > matched.txt
python3 verify.py matched.txt
```
The checker pins the 256 data lines by digest. It selects one marked
tuple (P,B,Q,L,X,Y) per row and tests the common junction by
intersection of the two endpoint lists: every double contact occurs
in both lists. Add `--ledger` for the tuple, (S,A,F) and the shared
site if present, or `--residual` for surviving rows. The replay
in `receipt.txt` counts labels, not inequivalent geometries or
placements of smooth sites.
