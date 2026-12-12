# With three isolated centers and a P₃, an occupied low flank costs two units of slack

**Theorem.** Use the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132 with nine strict hull
vertices, six second-length spoke centers and induced **diameter**
graph on the centers consisting of a three-vertex path and three
isolates. Normalize the second length to one. Suppose some hull
vertex has two center diameter partners at mutual distance below
one and their junction is occupied. Then
```
              b = e+j−10 ≥ 2,
```
where e counts unit hull pairs (marks) and j counts occupied
junctions. Of the 911 labels of
[1559](../n19-h9-three-isolates-p3-cycle-obstruction-1559/theorem.md),
the 140 witnessed labels at b=1 are excluded. The other 771
remain untested here. We do not infer that there are two
unsupported sites: b is an **upper** bound on their number.

## Saturation fixes the scale

Use the notation of 1559. Write D for the diameter, m for the
minimum, H for the strict hull, I for the ten nonvertices,
C for the centers, F for the three isolated centers. Write A
for the diameter-active hull vertices and Z for the others.
Write Y for nonvertices with spokes and J=Y∪Z. Let S(i)
be all diameter partners of i and N(i)=S(i)∩C. Call a minimum
from A−F to I∪Z a mixed pair here. A side of the hull whose
ends have identical singleton diameter neighborhoods belongs
to M₀.

The witness gives D²−1>m²+sqrt(3)m, and b≥1 by 1559.
Assume b=1. There is exactly one unsupported site in I.
Every M₀ side has length m; if Z={z}, z has a minimum neighbor
in F. Moreover exactly one unit is missing from the combined
bounds of |J| minima within J and |A−F| mixed pairs. If the
J bound is attained, no active vertex has a minimum to the
unsupported site, and not all three vertices of the center
path can have mixed pairs: this is exactly the antipode argument
of 1559, requiring only those three vertices.

For a vertex with two diameter partners separated by x,
its minimum distance into the two closed unit disks about
the partners is
```
               w(x)=sqrt(D²−x²/4)−sqrt(1−x²/4).
```
It is attained uniquely at the nearer intersection, by projection
on their perpendicular bisector. In particular it bounds below
the distance to I∪Z, and an occupied junction of the two
partners attains it, since the other intersection is farther
than one. Here x≤1 as the hull diameter graph has no triangles.

For every retained label at issue the checker confirms:

* Some occupied flank is in M₀.
* Exactly two vertices in A−F have at least two diameter partners:
  the center path hub and one noncenter. Call them the two pivots
  in this proof.

Thus w(m)≥m by the first fact. At least one pivot has a mixed
pair by saturation, giving w(m)≤m by monotonicity. Consequently
```
     w(m)=m,     d=sqrt(1−m²/4),     p=D²−1=m²+2md.
```
As in [1541](../n19-h9-four-isolates-low-flank-saturation-1541/theorem.md)
we have m<1/6: m<.18, p>2m and p≤1/3.

### Two forced misses

If a pivot has a mixed pair, the pair cannot run to z in Z.
Indeed z already has a minimum to F, and the shared-neighbor
partner test of
[1434](../mixed-minimum-projection-vacant-junctions-1434/theorem.md)
forces both active neighbors to be leaves, since z is within
one of all hull vertices and there is no diameter four-cycle.
This is the same local partner test used in 1559; no global
chain hypothesis is needed. Thus the pivot's minimum would be
to I. Every pair of diameter partners must be at mutual
distance m by strict increase of w, hence in M₀ by 1559.
The I-site must be at unit distance to each such partner by
uniqueness in the two disks. Hence there are exactly two partners,
both centers, and their junction is occupied.

Call a pivot bad when it lacks exactly two partners forming
an occupied M₀ flank. If a bad pivot exists, the J bound must
be attained. When Z={z}, this is impossible by 1541, An exposed
inactive vertex: that local argument uses only fz=m for an
active f, D²−1=m²+2md, D²≤4/3, m<1/6 and two minimum neighbors
of z in Y. All hold here, the last by the J cycle. This removes
20 labels. With Z empty, if the noncenter pivot is bad then
the entire center path has mixed pairs, already impossible
on the J cycle. This removes three more.

## Two occupied junctions

The checker repeats the witnessed b=1 selection and the above
tests. In each of the remaining 117 labels select the two
pivots and their four center partners. Number these six sites
counterclockwise after a possible reflection, with the pivots
first. Their full diameter list is 02,03,14,15. Junctions 23
and 45 are occupied. The latter flank has length m. The former
also has length m except in two labels, called triple: pivot
0 then has another diameter partner between 2 and 3, with
both successive sides in M₀. Thus angle 203 in these labels
is twice the angle subtended by length m on the radius-D
circle at 0. These conditions and the exact marks on the six
sites are checked for each chosen numbering.
```
     mode       marks       triple      labels
       0        04 13         no          38
       1        01 25         no          57
       2        01            no           6
       3        25            no           6
       4        04            no           8
       5        04 13         yes          1
       6        01 25         yes          1
```

Let P_i be the positions, R the positive quarter-turn.
Use the cosine and sine
```
         c=1−m²/(2D²),        s=m(d+m)/D²
```
for the ordinary angle θ, since sqrt(D²−m²/4)=d+m.
Write γ=θ or 2θ according as the label is ordinary or
triple. We have P₃−P₀ obtained by turning P₂−P₀ through
γ, and P₅−P₁ obtained by turning P₄−P₁ through θ.
For example the positive rotation of V through θ is cV+sRV.

In modes 0,4,5 place
```
  P₀=(0,0),   P₁=(r,0),   x=(r²−p)/(2r),   h=sqrt(1−x²),
  P₄=(x,h).
```
Use P₃=(r−x,h) for modes 0,5 by reflection. In mode 4
put P₃=(a,sqrt(D²−a²)) with a≥r−x by 13≤1.
Recover P₂ and P₅ by the turns above.

In modes 1,2,6 use
```
  P₀=(0,0), P₁=(1,0), P₂=(r,sqrt(D²−r²)), P₅=(1−a,sqrt(D²−a²)).
```
Require 25=1 in modes 1,6. In mode 3 use
```
  P₂=(1,0), P₅=(0,0), P₀=(1−r,−sqrt(D²−r²)), P₁=(a,−sqrt(D²−a²)).
```
In all four modes r,a≥D²/2 by 12,05≤1. The signs follow
from cyclic order. Recover P₃ and P₄ by the stated turns.

Use slots 6 and 8 for the occupied junctions 23 and 45.
On an ordinary flank with pivot P and partner midpoint B
the junction is P+(B−P)m/(d+m). In the triple case for
23 use
```
         H₀=Dc,   h₀=sqrt(1−D²s²),
         P₆=P₀+(B−P₀)p/(H₀(H₀+h₀)).
```
Indeed H₀=|B−P₀|, the half-flank is Ds, and the nearer
intersection is at distance H₀−h₀ from the pivot.

## Replay

As in [1548](../n19-h9-four-isolates-full-support-1548/theorem.md),
test the low squares (length below one) on these eight sites.
All nonincident junction-to-hull pairs and the pair of
junctions are low. Use m² once for the known minima. Clip low
squares to the lower endpoint of m² and to one. Start at the
least upper endpoint and six times take the minimum of one,
four times the current bound and each upper endpoint whose
interval starts above the bound. These bound successive squared
ranks by the factor-two length ratios. The final bound must
reach 1/4 and every listed lower endpoint.

Use dyadic step 2^(−34), signed 128-bit products, positive
divisors and integer-corrected square roots on the nonnegative
part. Take m in [1/128,1/6], by the same ratios and the scale
above, requiring p≤1/3. In modes 0,4,5 take r in [1/128,1]
and in mode 4 also a in [0,1.2]. Else take r,a in [1/2,1.2].
The upper bound 1/6 is rounded up and 1.2 down but still above
D. Bisect all used parameters simultaneously with closed
children to depth 14. With assertions enabled:
```sh
g++ -std=c++20 -O3 verify.cpp -o verify
(python3 -B masks.py && ./verify) | diff -u replay.txt -
```
All 115,795 leaves close.
