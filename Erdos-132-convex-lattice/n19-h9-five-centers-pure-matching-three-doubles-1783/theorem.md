# A rank obstruction for four observers, and the five-center matching

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances and nine strict hull vertices,
suppose exactly five hull vertices have contacts at the
second-largest length with nonvertices. Suppose also that
the **entire** diameter graph on its endpoints consists of
four disjoint edges. Then exactly three nonvertices have
two contacts at the second length, all ten nonvertices are
supported, and there are exactly seven hull pairs at that
length.

Thus four occupied junctions are impossible here. No gap
assumption on the minimum is used. The proof does not
treat a matching with additional diameter edges, nor does
it assert realizability at three occupied junctions.

## Rank budget

Suppose four distinct observers each see the same five
targets at strictly increasing distances from a common
seven-length list. Suppose for every pair of observers,
the two observers and five targets are in strict convex
position, with the targets consecutive in the stated
order or its reverse in that seven-site polygon.

**This is impossible.** Two observers can agree at
most one position: agreement at two makes the sum of
the two diagonals on those four sites equal the sum
of two opposite sides, contrary to strict convexity.
In fact the observer-to-target distance differences
vary strictly monotonically by the same diagonal sum.

Write each observer's rank list, subtracting i from
position i=1,…,5. These are four nondecreasing words
on 0,1,2. Each column contributes at least one pair
agreement; all five columns together contribute at
most six. Thus at most one column omits a symbol, as
such a column contributes at least two. When the first
column has a 2 and the last a 0 there are constant rows
of 2 and 0, so both remaining rows are 1 in positions
2 through 4, impossible. If the first column lacks a
2, there is a row of 2 from position 2 onward and a
constant row of 0; both remaining rows are again 1
at positions 2 through 4. The last column lacking 0
is symmetric.

We also use two immediate budgets:
* For strictly convex targets, two distinct observers
  cannot agree at three positions, by the perpendicular
  bisector. Thus there cannot even be three observers
  seeing the same six targets in increasing order from
  seven lengths. Each list omits one rank; two such
  omissions must differ by at least four, since the
  number of disagreeing positions is the difference
  of the omitted ranks.
* If the two observers and six targets have the stronger
  convex order above, their omissions differ by at
  least five. In particular one list starts 1,2,3,4,5.

## The five arcs

Scale the second length to one. Shorter lengths are
called low; there are seven. The eight diameter endpoints
form a strict octagon, with opposite pairs joined by
diameters: disjoint diameters cross. Write C for the
five centers in the theorem, i.e. hull vertices having
unit contacts with nonvertices. Every center is a
diameter endpoint by strict convexity of squared distance.
Pairs of nonvertices and pairs from a noncenter to a
nonvertex are low.

Write e for the unit hull pair count, j for the number
of doubles (nonvertices with two unit contacts) and t
for the number of unsupported nonvertices. By
[1766](../n19-h9-five-centers-full-occupation-excluded-1766/theorem.md)
and its setup,
```
                  10−e+t ≤ j ≤ 4,     e ≤ 7.
```
Thus it suffices to exclude j=4, with t=0 or 1. Assume
this. In the intersection of the unit disks about all
eight diameter endpoints every disk has a positive arc:
its partner lies in the other seven disks and outside
it, and the intersection has interior since ten
nonvertices with at most seven low lengths cannot be
collinear. Joining the partner to an interior point
gives a circle crossing in the interior of the other
seven disks. As in [1778](../n19-h9-at-least-five-contact-centers-1778/theorem.md)
the arcs are short and ordered by the centers, with
just the two adjacent supports at each transition.
In particular each double occupies a distinct adjacent
pair of the octagon.

Four adjacent pairs on five of eight vertices require
one run. Number the octagon counterclockwise 0 through
7 so that C consists of 0,1,2,3,4 in order. List the
supported nonvertices counterclockwise as Y₁ through
Y_N, N=10−t, starting on the 0 arc. Let n_i be the
number of singles on arc i. We have the order
```
    n₀, J₀₁, n₁, J₁₂, n₂, J₂₃, n₃, J₃₄, n₄
```
with J denoting actual shared junctions. The listed
points are strictly convex, exposed by their unit
disks, and on each arc the ray order increases.

The following facts specify exactly the comparisons
used below. Both ray rules are proved in 1778.

* Observer 5 sees the list from J₁₂ through Y_N
  strictly increasing in distance, by diameter 51
  at centers 2,3,4 in cyclic orders P,5,1. Likewise
  observer 6 sees the list from J₂₃ through Y_N
  increasing by diameter 62 at centers 3,4.
* A site X on arc 1 before J₁₂ sees all subsequent
  sites strictly increasing. On its own arc this
  follows by chords; for P=2,3,4 apply the second ray
  rule with B=1 and diameter partner V=P+4 modulo
  eight, in cyclic order B,P,V. Indeed PX<1 and
  PB≤1, so PB²<1+PX. The same assertion holds for X
  on arc 2 before J₂₃ with P=3,4 and B=2.
* For two sites on arc 1, their distances to a fixed
  site strictly after J₁₂ decrease in their order.
  Indeed that fixed site has some support B=2,3,4
  and has distance below one to P=1. Use the reflected
  second rule with V=5 in order P,B,V, again PB≤1.
  Likewise distances along arc 2 to a site strictly
  after J₂₃ decrease, with P=2, V=6, B=3 or 4.

## Only two layouts could survive

Put L=n₀+n₁. The list from J₁₂ has N−L−1 members.
If it has at least seven then its first seven entries
must exhaust the low ranks when seen from 5; more than
seven is impossible. But the site just before J₁₂ lies
on arc 1 (possibly J₀₁), and sees the same seven
increasing, which violates the bisector bound.
Thus L≥N−7, and symmetrically n₃+n₄≥N−7.

If L=N−7, the list from J₁₂ has six members. If n₁>0,
the last two sites before J₁₂ both lie on arc 1.
Together with 5 this would give three increasing rows
of length six, impossible. Hence n₁=0 in equality.
The symmetric assertion holds at the other end.

Since the number of singles is N−4, for N=10 we have
L=n₃+n₄=3 and n₂=0. For N=9 we may reflect to take
L=2; then n₂≤1. In either case arc 1 contains only
its two endpoint contacts among the listed sites.

## No middle single

Suppose n₂=0. Put S=J₀₁ and T=J₁₂. The five targets
from J₂₃ through Y_N have strictly increasing distances
from each of
```
                         S, 5, T, 6.
```
All are low. To check the pairwise convex condition,
each target is exposed by a disk at 3 or 4, and both
5 and 6 belong to those disks. S remains exposed by
the disk at 0, and T by at least one of 1 or 2 when
at most one of 5,6 is added. Vertices 5,6 are globally
strict. Here and below, exposure by a disk means the
tangent at its boundary point exposes that point alone.

Moreover each successive target pair lies on a common
arc at 3 or 4. The cap cut off in its disk by their
chord, towards the minor arc, lies in every octagon
disk. Indeed the minor arc lies in the intersection,
and so does its convex hull. No other listed site is
in this cap by boundary order, and neither 5 nor 6
is in the intersection. Thus every such chord is
an edge of the selected polygon: all other selected
sites are in the same disk and strictly outside the
cap. The four-observer obstruction applies.

## One middle single

This leaves N=9, n₀=n₄=2 and n₁=n₃=0, with
```
       Y₃=J₀₁, Y₄=J₁₂, Y₅ a single on arc 2,
       Y₆=J₂₃, Y₇=J₃₄.
```
Let U,V be the six increasing ranks from Y₃ and
5, respectively, to Y₄,…,Y₉. Both the pair of
observers and these targets are in the required
convex order by the same cap argument: now the
target arcs are 2,3,4 and all those disks contain
5, while 0 still exposes Y₃. Thus one list starts
1,2,3,4,5.

Let W be the five increasing ranks from Y₄ to
Y₅,…,Y₉. We have W_i<U_{i+1}, by the decreasing
comparison along arc 1. As U_{i+1}≤i+2, W_i≤i+1.
In fact W starts 1,2,3. Otherwise W₃=4 and W₄=5.
Then U₄≥5, U₅≥6, so it is V that starts 1,2,3,4,5.
But W₃=V₄ and W₄=V₅ give two agreements on the
same targets Y₇,Y₈. The convex order of Y₄,5 and
Y₅,…,Y₉ follows as before, with Y₄ exposed by 2.
This is impossible.

Writing m for the minimum and λ₂,λ₃ for the next
two ranks, we now have
```
        Y₄Y₅=m,       Y₄Y₆=λ₂,       Y₄Y₇=λ₃.
```
By reflection Y₆Y₅=m and Y₆Y₃=λ₃. Distances
along arc 2 to Y₇ strictly decrease; therefore
m≤Y₆Y₇<Y₅Y₇<Y₄Y₇=λ₃. Thus Y₅Y₇=λ₂, and
Y₆Y₇=m. The two triangles on Y₄,Y₅,Y₆ and
Y₅,Y₆,Y₇ are congruent with successive sides m,m
and base λ₂. Consequently Y₇ continues the same
unit circle about 2: the ordered triples have the
same orientation by strict convexity, and the
rotation about 2 taking Y₄ to Y₅ also takes Y₅
to Y₆ by their equal consecutive chords on a short
arc. This rotation must then take Y₆ to Y₇ by
oriented congruence. But Y₇=J₃₄ cannot have a
third support. This contradiction proves the theorem.
