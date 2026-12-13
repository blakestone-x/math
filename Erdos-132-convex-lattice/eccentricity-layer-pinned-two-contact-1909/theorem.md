# An unconditional third-rank degree bound for non-diameter sites

Let S consist of n distinct planar points with at least three distinct
positive distances. Write D>1>d for the three largest, after rescaling.
Count unordered pairs. Partition the sites as follows:

* A consists of the endpoints of pairs at D (the active sites).
* B consists of the remaining sites incident with at least one unit pair.
* I consists of all other sites. Their incident lengths are at most d.

**Theorem.** From **any** pin X in S, at most two sites of B lie at
distance d. More precisely, if at least three nonactive sites lie at
distance d from X, their directions fit in an open semicircle and only
the two extreme directions can belong to B.

There is no assumption on the two ratios between consecutive lengths,
the diameter graph, or the population of any layer. This result does
not bound the degree toward A by two, and does not assert that the
whole third length is rare.

## 1. Excluding a wrapping triple

Call a nonactive site at distance d from X a target. We show that
any three targets lie in an open semicircle about X.

An antipodal pair of targets cannot coexist with a third. Indeed
their mutual length 2d would have to be 1, as nonactive sites
have all incident lengths at most one. The third's two angular
separations from that pair would then sum to 180° and both be at
most 60°, since both chords are strictly below one and hence at
most d.

Suppose three targets do not fit in an open semicircle. Their
successive angular gaps are then all strictly below 180°, with
sum 360°. Each gap is at most 60° or subtends a unit chord,
and all gaps of the latter kind are equal. At least two must
give unit chords.

If all three give unit chords, every site lies in the intersection
of three unit disks at the vertices of an equilateral triangle of
side one. This intersection has diameter one. Indeed if a pair
longer than one realizes its diameter, neither endpoint can be a
vertex of the triangle. The only boundary points at more than one
tight disk are the vertices: the other intersection of two circles
is outside the third disk. A diametrical endpoint Y would therefore
be in an open unit arc at a vertex P. The other endpoint Z is not
P, so distance to Z has its local maximum there only if Y−P and
Z−P point in opposite directions. Both have strictly positive dot
product with the vector from P to another vertex, by the unit disk
there. This is impossible, and D>1 rules out the case.

It remains to treat a triple E,W,F with
```
                  |EW|=|WF|=1,       |EF|≤d.
```
The two equal gaps are at least 150° since the third gap is at most
60°. It follows that
```
            d≤1/(2 sin 75°),        d²≤2−√3<1/3.
```
The center X is strictly inside triangle EWF. For every site T,
strict convexity of squared distance and the three nonactive
constraints imply |TX|<1, hence |TX|≤d. Moreover only X can
be within d of all three vertices: if X is their positive convex
combination, the same weighted mean of their squared distances
to T is d²+|TX|². Thus every site T other than X is at unit
distance from at least one of E,W,F.

If |TE|=1 then, since the three target radii from X coincide,
```
       |TF|² ≥ |TE|²−2|TX|·|EF| ≥ 1−2d² > d².
```
So |TF|=1 as well. The unit circle intersections for E,F are
W and its reflection across EF; only W can be within d of X.
Indeed X lies strictly on W's side of EF and is already at
distance d from W. The same argument applies starting with
|TF|=1.

All sites other than X,W must therefore lie on the unit circle
about W and in the closed d-disk about X. That cut is a short
arc with endpoints E,F, since d<1 and the two points are distinct
intersections. Its diameter is |EF|≤d. Distances involving W
or X are at most one, leaving no diameter D>1. This contradiction
excludes the last wrapping triple.

Consequently any target list of size at least three fits in an
open semicircle. Otherwise the origin is in the convex hull of
the unit directions (by strict separation), and by the planar
Carathéodory theorem already in the convex hull of at most three.
The two-direction case would be an antipodal pair, also excluded.

## 2. The two extremes

Use the order on that semicircle and let E,W,F be any three targets
in order. The angular gaps EW and WF individually are at most 60°:
their chords are strictly shorter than EF, which is at most one.
Suppose W has a unit partner P.

Put X at the origin, p=P−X, and write e,w,f for the unit directions
to E,W,F. We have p≠0 since d<1. For a direction v among these,
```
            |p−dv|≤d  iff  p·v≥|p|²/(2d)>0.
```
This fails for w. Since w is a positive linear combination of e,f
with coefficient sum greater than one, it fails on one extreme
too. Say |PE|>d, reversing if needed. Thus |PE|=1=|PW|.

The vector p is parallel to e+w. Along its positive ray we would
have |PF|>1, because f is farther in angle from that bisector.
Along the negative ray we have p·f≤0: the angle between f and
e+w is at most 60°+30°=90°. Hence |PF|>d, so |PF|=1 again.
This is impossible because two circles with distinct radii
cannot have three common points. Thus W is not in B, proving
the theorem.

## 3. The induced graph and an incidence bound

Let I₁ be those sites in I with at least one neighbor in I at
distance d. Put I₀=I∖I₁. Write ℓ for the number of degree-one
vertices of the d-graph on I alone and write a,b,i₀,i₁ for
the sizes of the four parts A,B,I₀,I₁.

A middle target W in I₁ is possible only at the pin X which is
its sole I-neighbor at d. Indeed take any such neighbor P in I.
If P≠X the projection inequality in §2 holds at the two extremes
since every point is within d of P. Its strict form follows at w
by the positive combination, contradicting |PW|=d. This gives:

* Every X outside I₁ sees at most two d-neighbors in B∪I₁.
* The number of d-pairs induced on B∪I₁ is at most
  b+i₁+ℓ/2. In the sum of degrees over these pins there are at
  most two extreme targets per pin, plus at most ℓ middle
  exceptions, each charged to its own degree-one site.

Let e_A count d-pairs in A, and c₀ be any upper bound on the
number of d-neighbors in A from a site of I₀. Then the total
multiplicity satisfies
```
    μ(d) ≤ e_A + b+i₁+ℓ/2 + 2a + (2+c₀)i₀.                   (1)
```
Indeed each active pin adds at most two edges to B∪I₁; each
I₀ pin adds at most two to B∪I₁ and at most c₀ to A. No edges
join I₀ to I. Thus the incidence ledger needs no angular threshold
when the targets in the middle-contact test are nonactive.

One can always replace the term c₀i₀ in (1) by the smaller of
it and a+i₀. For i₀≤1 this is immediate. Otherwise the closed
d-disks around A have an intersection with interior by the
midpoint of two I₀ sites. On each circle the part in the
intersection is empty, a singleton, or one positive arc: each
other disk cuts out a short arc, and short arcs with a common
point have connected intersection. The positive arcs cover
the boundary since finitely many singletons cannot fill an
open boundary interval. Different positive arcs can meet only
at their ends, since the circles cross transversely whenever
they meet (the intersection has interior). The sum over I₀
sites of contacts with positive arcs is at most i₀ plus the
number of these arcs, counting the extra contact at each
transition. Each singleton constraint adds at most one more
contact. The stated replacement follows.

These degree and incidence bounds concern the third-largest
distinct distance, not the third most frequent distance. The
[Erdős–Pach rare-distance question](https://www.erdosproblems.com/132)
for arbitrary sets is not concluded from (1).
