# Matched centers with two marks: four nonvertex doubles and seven labels

**Theorem.** Suppose a nineteen-point counterexample to Erdős–Pach
#132 has exactly nine distances, nine strict hull vertices, and
exactly six centers (hull vertices realizing the second-largest
distance with nonvertices). Suppose their induced diameter graph
consists of exactly three disjoint edges and exactly two center
pairs realize the second-largest distance. Then there are **four
nonvertex doubles**, **six hull pairs** at the second distance,
and the three noncenters on the hull have cyclic gap multiset
{2,3,4}. Only the seven raw labels in the replay remain; this
does not assert realizability.

## From 29 to the common chart

Use [1689](../n19-h9-matching-two-marks-eight-endpoints-1689/theorem.md)
and its notation: a mark is a hull pair at the second-largest
length; a double is a nonvertex at this length from two hull
vertices. The 29 labels all have eight diameter endpoints and
four occupied junctions of the center disks. Five count a
hull occupant among the four. Repeat its census in `masks.py`,
taking the 22 remaining labels with step-two start separation 1
and normalized actual-slot word 1345. On removing the unique
inactive hull vertex T (not a diameter endpoint), we can letter
the other eight in counterclockwise order
```
 Q A L B P U F R
```
where L and R are the other hull noncenters. The four occupied
junctions are QA, BP, PU, UF (slot indexed by its defining centers).
These are assertions on actual occupants, not virtual insertions.
For the eight listed vertices the high pairs are exactly as follows:

* Diameters BF, FL, BR, PQ, AU.
* Marks AF, BQ, LU.
* In addition, use this table:
```
 mode  LR         PR         labels   with hull occupant
   0   mark       mark         18             5
   1   low        mark          1             0
   2   mark       diameter      1             0
   3   mark       low           2             0
```
Here and below low means strictly below the second-largest length.
The ledger tests both cyclic orientations, naming centers QABPUF
in this order; in that indexing the step-two starts are 0 and 5,
the occupied slots 0,2,3,4. It checks the two possible assignments
of L,R. The remaining seven labels all have six marks, only
nonvertex doubles in the four slots and noncenters 025 on hull
indices 0 to 8. Their exact diameter, mark and occupied-slot
lists (digit pairs) are printed.

Each occupant has a low distance to all eight core vertices
except its supports. For nonvertex doubles this follows from
1689, and the only possible hull occupant is T: when occupied
it has exactly its two supporting center marks by the census
and no mark to L or R, checked explicitly. Occupants are
mutually low by
[1663](../n19-h9-matching-two-marks-low-junctions-1663/theorem.md).
The positive arcs turn in center order by the same inputs, so
a slot GH in this counterclockwise listing uses the intersection
**left** of GH: the outward normals from G and H to the junction
make a positive turn smaller than a half-turn.

## Normalize the diameter to one

Let d be the second-largest length, p=1−d². By 1689, after
changing scale, 0<p≤1/4 and all seven low ranks have successive
ratios through d at most two. Their least μ satisfies μ≥d/128
and μ>p/2: by
[1657](../n19-h9-matching-two-marks-full-support-1657/theorem.md)
we have p≤μ²+√3 d μ, whereas μ≤p/2 would give
p≤p(1/16+√3/2)<p.

Write J for positive quarter-turn, c(x)=√(1−x²/4). With a=BL,
b=FR, v=BP and w=FU, take
```
 B=(0,0), F=(1,0), L=(a²/2,a c(a)), R=(1−b²/2,b c(b)).
```
Indeed L and R both lie left of BF by hull order, and FL=BR=1.
Thus
```
 1−LR²=2ab(c(a)c(b)−ab/4).
```
This gives p except in mode 1, where p is free. In modes 0 and 1
we may take a≤b, interchanging B,F; L,R; P,U; Q,A by reflection
if necessary. This preserves every constraint used on the eight
vertices and four occupied slots, without prescribing the position
of T.

### First wing

Write t=p/v. By Ptolemy's inequality in B,P,F,Q we have
1=BF·PQ≤v·FQ+BQ·PF<vd+d² so t<d.
Set e=(P−B)/v and N=Je. Since B,P,Q and B,P,R have positive
orientation and BQ=d, PQ=1, BR=1, we have
```
 P=B+v e,     Q=B+h e+K N,      h=(v−t)/2, K=√(d²−h²),
 R=B+j e+k N,                    k=√(1−j²).
```
When PR=d, projection gives j=(v+t)/2, so K=k and Q=R−t e.
This is an isosceles trapezoid with RQ=t. For PR=1 we have
j=v/2. For PR low use a free z, the chord between unit vectors
R−B and e. Then
```
 j=1−z²/2 > (v+t)/2,      k=z c(z),      0≤z≤3/2,
```
by expanding PR²<d². In all cases
```
 e=j(R−B)−k J(R−B).
```
The BP occupant X equals B+(v/2)e+H N, H=√(d²−v²/4).
For stability use
```
 XQ²=t²(1/4+((t−2v)/(4(H+K)))²)
```
by H²−K²=t(t−2v)/4.

### Second wing and remaining junctions

Substitute F,L,U,A,w,s=p/w for B,R,P,Q,v,t respectively.
Here UL=d, so always use the trapezoid, LA=s. Reverse orientation:
the new e has **plus** k J(L−F) instead of a minus term, and
the new N is −Je, since FU is reversed from the slot UF.
This gives the UF occupant Z and ZA².

Use all squared lows among the eight vertices: BL FR BP FU RQ LA,
then BU BA FP FQ LP LQ RU RA PU PA QU QA, and LR or PR if low.
For X and Z include the six lows each to these vertices and XZ.
Finally try each remaining slot GH=PU, QA with
```
 W=(G+H)/2+√(d²−r/4) J(H−G)/√r,     r=GH².
```
Append its eight lows to the other six vertices and X,Z. Each
slot is required separately; no test between the two W's is needed.

## Exact check

The intervals in `ranks.cpp` use units 2^−34, signed 128-bit
products, C++20 signed shifts, upward and downward positive
reciprocals and integer-corrected square roots enclosing the
nonnegative part. Narrowing checks magnitude below 2^61, leaving
room for sums. Start a,b,v,w in [1/256,1], and in mode 1 add p
in [0,1/4], in mode 3 z in [0,3/2]. Use closed simultaneous
halves to depth 9. Clip t,s to at most the upper bound on d.
In modes 2,3 the t² entry is replaced by RQ² **before** the
first low-rank test. Slots PU and QA index the zero-based low
array at 14 and 17. At most 40 of 48 entries are used.

Clip squared lows using 1/65536, d²/16384 and p²/4 as lower
bounds and d² as upper bound. As in 1689, take the least upper
endpoint for the first rank bound. From rank bound H use the
minimum of 4H, the upper bound of d² and all listed upper
endpoints whose lower endpoints exceed H. This bounds the
next squared rank, since any interval starting above H must
come from at least that rank. The seventh bound must reach
every listed lower endpoint and four times it must reach the
lower bound of d².

With assertions enabled:
```
python3 -B masks.py > actual.txt
g++ -std=c++20 -O3 ranks.cpp -o ranks
./ranks >> actual.txt
diff -u replay.txt actual.txt
```
All 13,891,429 leaves close, proving the restriction, not
a complete exclusion of two center marks.
