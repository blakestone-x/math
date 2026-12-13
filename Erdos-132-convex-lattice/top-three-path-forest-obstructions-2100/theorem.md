# Deleting an odd ring to prescribe a diameter path forest

For a length x write μ(x) for its multiplicity on unordered pairs.
Call it rare on n sites if it occurs at least once and at most n times.

**Theorem.** Fix any list of h≥4 integers Lᵢ≥2 such that

    H=Σᵢ(Lᵢ+1) is odd.

Write e for the number of Lᵢ equal to two, and put

    M=Σᵢ max(0,Lᵢ−3) = H−4h+e.

For every integer 1≤t≤H−2h there are n=2H−h+t distinct planar
points whose whole diameter graph consists of h paths on the
prescribed numbers of vertices and H+t isolated sites. With the three
largest distinct distances written D>A>B one has

    μ(D)=H−2h,
    μ(A)=n+M−(t−h),
    μ(B)=n+(t−h).                                          (1)

There are **no A-pairs between isolated vertices**. The ratio
(A²−B²)/(D²−A²) is strictly between zero and one, and the minimum
distance occurs exactly t times.

In particular the sum of the multiplicities of ranks two and three
is 2n+M in this family. For M≥2 both can be greater than n: take
t=h+1, or balance with t=h+floor(M/2) for smaller multiplicity
n+floor(M/2). These choices satisfy t≤H−2h since H−3h=M+h−e≥M.
For M=0 or 1 simultaneous strict excess does not occur in (1).
This is an attained sum, **not** a universal upper bound for
path forests.

## Construction and proof

We start with the concentric layers of the
[three-rank construction](../top-three-rank-obstruction-2089/theorem.md)
(2089), based on K. Vesztergombi's regular two-layer example,
[*On large distances in planar sets*](https://doi.org/10.1016/0012-365X%2887%2990027-6),
Discrete Math. 67 (1987), 191–198. The step here is to prescribe
the outer deletions and choose the third layer compatibly with them.

Use the same H angular directions, equally spaced, on rings of
radii 1,r,q. With α=π/H, c=cos α, C=cos(3α), use

    D²=2+2c,     A²=2+2C=1+r²+2cr,
    B²=1+r²+2Cr=1+q²+2cq,

taking positive roots. We have H≥13 since H≥3h and is odd.
By the exact comparisons in 2089,
0<q<r<1, (A²−B²)/(D²−A²)=r, and the complete lists at
these three levels in polygon-direction order, m=(H−1)/2, are

| level | unordered pairs and circular offsets |
|---|---|
| D | outer–outer, m |
| A | outer–outer, m−1; outer–middle, m |
| B | outer–middle, m−1; outer–inner, m |

In particular smaller-ring pairs are strictly below B, since
B²−2r²(1+c)=(1−r)²(1+r)>0; the next outer chord is strictly
below B by 2cos(2α)>r. Restricting the layers can create no
new distances. We will retain all three displayed levels.

Index the H directions instead by **diameter traversal**, index j
meaning polygon-direction index mj modulo H. This is a bijection
since −2m≡1 mod H. Thus offset m becomes step ±1, and offset
m−1 becomes step ±3. In particular the A-chords on the outer
ring are the unordered edges of step three, **not** the edges
of step two. There are H of them even when 3 divides H, since
3 and −3 are distinct modulo H.

Delete one outer vertex, retain the next L₁ vertices, delete one,
retain the next L₂, and so on cyclically. Thus precisely h outer
vertices are deleted, separated by cyclic forward steps Lᵢ+1≥3.
The surviving D-edges are precisely the path edges inside the
retained runs, counting Σᵢ(Lᵢ−1)=H−2h, with no outer isolate.

Retain every middle vertex. Among inner indices exclude the two
step-one neighbors of every deleted index. These forbidden pairs
of indices are disjoint across deletions: coincidence would put two
deleted indices at step two. Thus there are **exactly H−2h eligible
indices**. Retain any t of them. This is the stated feasibility
condition for these deletions, not a claim that every t<H is possible.
All middle and inner vertices are isolates of the diameter graph.

The deleted outer vertices are incident with 2h occurrences of
step-three edges counted from their ends. A deleted–deleted edge
was counted twice. Its orientation by a forward step three is
unique, and this step must be one whole gap since each gap is
at least three. This includes the last-to-first gap. Thus there
are exactly e such edges. At A we have H−2h+e outer chords left
and 2(H−h) outer–middle pairs. At B each remaining outer vertex
still has both middle partners and each selected inner vertex
still has both outer partners. Consequently

    μ(A)=3H−4h+e,    μ(B)=2(H−h)+2t.

Together these prove (1), the continued occurrence of the three
ranks and the absence of A-pairs on the isolates.

## Minimum

The aligned radial distance r−q occurs on all t inner directions.
As in 2089, r>.54 and q>2r−1, by
B²−[1+(2r−1)²+2c(2r−1)]=(1−r)²(2c+r−1)>0.
Thus r−q<1−r. In fact it is even below the shortest
possible inner chord. Since H≥13, sin α<1/4 and c>.9, so

    1−r = 8c sin²α/(1+r+2c) < .5/3.34 < .15.

This gives q>2r−1>.70. Hence 4c sin α<1<q(1+r+2c),
showing 1−r<2q sin α. Same-ring pairs are therefore strictly
longer. Distances across rings are at least the radial differences,
with equality only at identical directions. Hence exactly t pairs
give the minimum. The construction always has the diameter and
the minimum rare.

## Examples

* One four-vertex path and h−1 ordinary edges, h odd ≥5:
  H=3h+2, M=1. Take t=h. Then μ(A)=n+1 and μ(B)=n,
  attaining 2n+1 even with the second rank rich.
* Two four-vertex paths and h−2 ordinary edges, h odd ≥5:
  H=3h+4, M=2. Take t=h+1. Then n=6h+9 and both
  multiplicities are n+1.
* One five-vertex path and h−1 ordinary edges, h even ≥4:
  H=3h+3, M=2. Again t=h+1 gives n+1 at both ranks.
  At h=4 this gives n=31 and multiplicities 7,32,32;
  the minimum occurs five times.

The last two families obstruct a proof requiring a second rare
length among the three largest in those classes. They do not
contradict [Erdős–Pach #132](https://www.erdosproblems.com/132).
The argument is analytic. The [diagnostic](verify.py) enumerates
small ordered run lists and checks the ranks by literal polygon
offsets; run python3 -IB verify.py for the [receipt](replay.txt).
