# A five-center diameter path forces eight hull marks

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distinct distances, suppose the strict
hull H has nine vertices. Exactly six are centers, having a
contact at the second-largest distance with a nonvertex. If
the diameter graph induced on the centers is a path on five
vertices and one isolate, the second-largest length occurs
on exactly **eight hull pairs and twelve spokes** (pairs from
H to the ten nonvertices I). In clockwise center order
B,P,E,F,Q,A with diameters BE,BF,PF,PQ:

* The junctions QA and AB are occupied by nonvertices, PE is
  not. At most one of BP,EF,FQ is occupied.
* With no such additional junction, all ten nonvertices are
  supported (have a spoke). With one, exactly nine are supported.

This does not exclude the path itself.

## Incidence and normalization

The center order, up to reflection, follows from
[1720](../n19-h9-six-centers-one-or-two-isolates-1720/theorem.md).
Every center is a diameter endpoint and there are at least
eight endpoints altogether. Normalize the diameter to one,
write d for the second length, p=1−d² and m for the minimum.
Call lengths below d low. A hull pair at d is a mark. By
[1610](../n19-h9-nine-marks-at-most-six-diameter-endpoints-1610/theorem.md)
the mark count e is at most eight. The seven low lengths
followed by d have successive ratios at most two by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md);
in particular m≥d/128. The direction count in
[1725](../n19-h9-six-centers-strict-gap-needs-unsupported-1725/theorem.md),
before assuming its strict gap, gives 1/d<6/5.

Use [1430](../n19-h9-six-centers-full-junctions-excluded-1430/theorem.md).
The radius-d disks at the centers intersect in a body with
positive short arcs in center order. Write X_i for the
junction of centers i,i+1, numbering B through A from 0 to
5 cyclically. When occupied by a member of I this gives
exactly the indicated two spokes. All pairs in I are low;
distances from I to H are at most d and low to noncenters.

A has a diameter partner W, necessarily a hull noncenter.
The diameter AW must cross BE and PF, so W is on the open
chain P to E avoiding the other centers. This makes X₁
vacant by the [outside-fan lemma of 1644](../n19-h9-matching-outside-fan-1644/theorem.md),
not its matching application. Indeed A has an empty fan of
center diameter partners; each center arc including endpoints
has a nonvertex witness, every hull noncenter is low to all of I
and 1/d<√2.

The lengths BP,EF,FQ,EQ are low. Each pair is disjoint
and noncrossing with AW. If marked, both diagonals of
the four endpoints would be diameters by strict diagonal
sum, impossible since A has no center diameter partner.
Similarly AB,AF,AQ are low, using respectively PF,BE,BE
as disjoint noncrossing diameters. Allow either status
(low or marked) at PE,BQ,PA,EA.

## Excluding two occupied path flanks

Test every pair of occupied flanks among X₀,X₂,X₃.
The omitted index indicates only which junction is unused.
First omit 2, then 3, in each case with no other occupancy
requirement. If both searches close, when omitting 0
we may assume X₀ vacant. As X₁ is also vacant, P has
a spoke to some U supported only by P. The last search
uses this additional site.

Write R for counterclockwise quarter-turn and
l(r)=√(1−r²/4). Use v=BP, u=EF, t=FQ. The four primary
parameters are v,u,t,p. Set
```
 B=(0,0),      F=(1,0),
 P=(v²/2,v l(v)),      E=(1−u²/2,u l(u)),
 Q=F−(F−P)t²/2−R(F−P)t l(t).
```
Indeed P,E lie above BF and the ray from P to Q is obtained
by a clockwise turn of PF with chord t. For each retained
flank with endpoints L,M, length r, and pivot V (respectively
F,B,P for indices 0,2,3), put
```
 w=p/(l(r)+√(d²−r²/4)),      X=V+(L+M−2V) w/(2l(r)).
```
The bisector gives this nearer d-intersection: the other
is farther than d from V. Hence VX=w. Since r<d,
the denominator exceeds √3(1+d)/2. From w≥d/128 and
d>5/6 we get p>1/128; also p<11/36<.31.

Extend the chart by A=(x,y) in [0,1]×[−1,0] since it is
below BF and within one of both ends. Require det(Q,A)≤0
by clockwise order. For the noncenter W try
```
 W=A+(r l(r),1−r²/2),        −3/2≤r≤3/2.
```
This includes every upward unit vector, using r twice the
signed half-angle sine from vertical. W lies above BF and
det(E−P,W−P)≥0 by its open chain. In the last search try
also
```
 U=P+d ((F−P)(1−r²/2)+R(F−P)r l(r)),        −1≤r≤1.
```
This covers the required angle: UF≤d and PF=1 imply
cos FPU≥1/(2d)>1/2. These two extensions use independent
parameters. The distance UW is not tested.

## Exact rejection rules

Test low squared lengths for BP,EF,FQ,EQ and later
AB,AF,AQ, and for all measured pairs involving a nonvertex
except its specified contacts. At each optional pair require
the square at most d², adding it to the low list only when
certified below d². From W to the five path centers permit
either a square at most d² or a diameter, again adding
only certified lows. The two extensions each use the shared
low list up to A but not the other's added intervals.

Each low interval is clipped to [d²/16384,d²] using outward
endpoints (also floor it by 1/65536). Start the upper bound
on the least squared rank at the minimum of their upper
endpoints and the upper endpoint of d². Repeat six times:
the next upper bound is at most four times the previous,
the upper endpoint of d², and each upper endpoint whose
lower endpoint is strictly above the previous bound.
Such an interval must need a higher rank. Reject if the
last bound is below any lower endpoint or four times that
bound is below d². Empty clips are impossible.

Use closed intervals with integer endpoints in units of
2^(−34), signed 128-bit products, outward rounding and
integer-corrected square roots. Start v,u,t in [1/256,1],
p in [1/128,.31] (the rounded-down upper bound exceeds
11/36). Bisect all four primary variables at once to depth
12 from zero. At depths h≥8 test A by alternating the x,y
splits for h+1 bisections each. At terminal A depth test
U where required, then W, each by h+2 bisections. Both
children are closed. Any unexcluded extension permits
further subdivision; every terminal primary box rejects.

With assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks | diff -u replay.txt -
```

## Consequence

Write j for occupied junctions and b for unsupported members
of I. The second length needs at least twenty pairs, hence
e+10−b+j≥20. Thus j≥2. If any path flank is occupied, its
length r<d gives
```
 m≤w<√(1−d²/4)−√3 d/2,
```
by strict increase of the bisector difference. Thus p>m²+√3 dm, exactly the strict gap of 1725
after scaling. Thus b≥1 and j≥3. As at most one path
flank is occupied and X₁ vacant, this forces j=3, b=1,
e=8 with X₄,X₅ occupied. Without a path flank only X₄,X₅
remain, forcing j=2, b=0 and e=8. Both alternatives give
exactly twelve spokes, as asserted.
