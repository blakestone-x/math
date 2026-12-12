# The matching at six centers: all mark counts

**Theorem.** Consider the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 with nine strict hull
vertices, six spoke centers and sixteen spokes at the second
length. The matching alternative of
[1418](../n19-h9-six-center-matching-or-two-stars-1418/theorem.md)
is impossible, without any additional assumption on the number
of second-length hull pairs.

Together with 1418 and the
[strict two-star exclusion](../n19-h9-six-full-centers-strict-stars-excluded-1421/theorem.md),
this rules out six centers and sixteen spokes entirely.

## Transfer except for the full step-two cycle

Normalize the second length to one, write D for the diameter,
and call the seven lengths below one low. A mark is a unit
pair within the strict hull. All pairs within the ten other
sites are low, and all six junctions of the centers' unit
disks are occupied with their two indicated spokes, by 1418.
Every length except D occurs at least twenty times, so there
are **at least** four marks.

In the matching alternative, the six centers in cyclic order
0,...,5 have diameters 03,14,25; each active vertex has just
one center partner. The noncenter and packing arguments of
[1420](../n19-h9-four-second-pairs-six-center-matching-excluded-1420/theorem.md)
apply as follows.

* Each noncenter's open unit disk contains the full center
  disk intersection by strict containment of occupied junctions
  and interpolation over the short arcs. The projection from
  a center partner onto a unit radius in 1420 therefore rules
  out any active noncenter: it uses only the matching, that
  containment and D≤2/sqrt(3) by three-direction packing.
  Hence no two noncenters are marked together, and each has
  at most one center mark, since all junctions are occupied.
  At least one center mark is necessary.
* The bound D²<133/100 in 1420 uses only the matching and
  the presence of a noncenter in the disk intersection outside
  the center hexagon. No total mark count enters.
* A center side cannot be marked by the disjoint diameter
  and strict diagonal sum test in 1420. Thus the center marks
  belong to the six pairs e_i={i,i+2} modulo six. If they
  form any nonempty proper subset, choose a marked e_i with
  e_(i−1) unmarked. The same labels
  A=i+1, B=i, P=i−1, F=i+3, Q=i+2, T=i−2 as in 1420
  give BQ marked and AP low. BF,PQ are diameters. Only
  AF,PF among the other pairs on A,B,P,F,Q can be marked,
  and all four junctions AB,BP,FQ,PT are occupied. The
  single-leg and widened opposed certificates there cover
  both choices of PF with AF optional; PT is used through
  its junction, not through a mark assumption about T.
  Thus the exclusion in 1420 still applies with five center
  marks as well as one to four.

## The exceptional cycle

It remains to exclude all six e_i marked. The even and odd
triples are then equilateral triangles of side one. The
orientation-preserving isometry sending each even vertex to
its matched odd vertex cannot be a translation, because then
the three disjoint diameter segments would be parallel,
contrary to crossing. It is therefore a rotation. The three
equal displacements D put its center at equal distances from
the even vertices. Thus the triangles share the same center,
and have common circumradius r=1/sqrt(3).

Use this center as origin and angles in degrees. Starting
at a vertex followed by a smaller angular step (interchange
the two triangles if needed), the six angles are
```
                    0, 2x, 120, 120+2x, 240, 240+2x,
                    0 < x ≤ 30.
```
Put y=60−x. The diameter is D=2r sin(60+x).
For a consecutive center pair subtending 2θ with θ=x or y,
the occupied junction lies on the ray opposite their midpoint,
at radius
```
             w(θ)=sqrt(1−r² sin²θ)−r cos θ.
```
Indeed the junction is on the left of the directed side in
counterclockwise order: the two outward normals turn positively
through less than 180 degrees in cyclic center order. The
chord midpoint has radius r cos θ, strictly less than the
unit-circle intersection height. Put u=w(x), v=w(y).

Here are ten squared lengths, all low (coincidences allowed).
For each θ=x,y, with w=w(θ), include
```
           3w²,      4r² sin²θ,
           r²+w²−rw(cos θ ± sqrt(3) sin θ).
```
The first is between junctions separated by 120 degrees on
one ring, the second is a center side. The two remaining
expressions are nonincident center-junction squares: the
other center rays make angles 120±θ, up to sign, with the
outward midpoint radius of the given side; the junction lies
on its opposite ray. Finally include
```
                    (u+v)²,      u²+v²−uv,
```
since the two rings have angular offset x+y=60 degrees and
include opposite rays.

## Replay

The rich factor-two bound used in 1420 gives minimum at least
1/128. Thus t=sin x lies in [1/256,1/2] by 2rt≥1/128
and r<1. Compute cos x by the nonnegative square root and
sin y,cos y by subtraction from 60 degrees. The checker uses
integer interval endpoints in units of 2^(−40), outward
products and integer square roots, bisecting the closed t
interval to depth at most 24. Reject by the strict upper
bound on D², by a low square entirely below 1/16384, or by
eight disjoint intervals of low squares (select in order of
increasing upper endpoint, requiring strict separation).
The last test needs no converse.

Run with assertions on:
```sh
python3 verify.py | diff -u replay.txt -
```
The 229 terminal intervals include none unresolved. This
excludes the full cycle and proves the theorem.
