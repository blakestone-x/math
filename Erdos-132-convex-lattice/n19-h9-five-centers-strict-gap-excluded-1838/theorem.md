# Five centers require the weak gap: a noninduced three-diameter certificate

**Theorem.** Suppose a nineteen-point counterexample to Erdős–Pach
#132 has exactly nine distances and nine strict hull vertices.
If exactly five hull vertices have second-length contacts with
nonvertices, then in units of the second length,
```
                  D²−1 ≤ m²+√3 m,
```
where D is the diameter and m the minimum. Thus by
[1819](../n19-h9-five-centers-weak-gap-four-doubles-excluded-1819/theorem.md)
all ten nonvertices are supported, three have two contacts,
and seven hull pairs have unit length. This does not exclude
that case or treat other center counts.

## A local result without the induced matching condition

Let 1<D≤6/5 be the diameter of a finite planar configuration
with all smaller lengths at most one. Suppose the low lengths
(those below one) belong to a common list
```
              0 < λ₁ < ⋯ < λ₇ < λ₈=1,    λᵢ₊₁≤2λᵢ.
```
Take six distinct letters B,P,K,F,Q,O in cyclic order with
BF=PQ=KO=D. **Other diameters among these letters are
allowed.** Suppose BP,FQ,PK are low, and ten further sites
are mutually low and at most one from the six letters.
Require three of the ten, X,Y,W, to have as their exact unit
contacts among those six, respectively, BP, FQ and PK.

**Local claim.** Neither BQ nor PF can be unit. This differs
from [1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md)
in admitting extra diameters; in particular one of BQ,PF
might itself be a diameter. The local claim has no gap or
site-count assumptions beyond those displayed above.

We give the complete changes to the 1832 argument and a fresh
exhaustion. The six letters are strictly extreme since they
belong to diameter pairs. Orient them counterclockwise. If
BQ=1 keep the reading. If only PF=1, exchange B,P and F,Q,
then reflect; in this new reading BQ=1. This gives the modes
below; all lengths shown are in the new names.
```
mode    cyclic order   W supports     PF           u
 0      B P K F Q O       PK           1            1
 1      B P K F Q O       PK           low       [0,1]
 2      B P O F Q K       KB           low       [0,1]
 3      B P K F Q O       PK           D         [0,2]
 4      B P O F Q K       KB           D         [0,2]
```
The intersection of all six unit disks has interior by
taking the midpoint of two of the ten sites. We need not
assert every disk contributes a positive arc. At each of
X,Y,W the two supports meet transversely with all four
other inequalities strict. Both incident arcs therefore
have positive length. Contributing arcs occur in the cyclic
order of their letters: each arc is connected and short by
the other disks' short-arc cuts, and each outward normal
negated strictly exposes its own center among the six.
At a transition the outward normals turn counterclockwise
through less than π; thus the measured points are the left
intersections for their directed pairs. The shared X,W
arc is traversed in opposite directions in the two readings.

Let a=BP, b=FQ, w=XW, p=D²−1=abu. Here a,b,w are low,
0<p≤11/25. If PF≤1, then u≤1 by Ptolemy on B,P,F,Q,
with equality in mode 0 by the reflection exchanging F,Q
about the perpendicular bisector of BP. For all modes take
```
 Q=(0,0), B=(1,0),  i=(a−ub)/2,  j=(b−ua)/2,
 g=√(1−i²), k=√(1−j²),  P=(1−ai,ag), F=(bj,bk).
```
These follow by subtraction of squares and positive heights.
In particular
```
              PF² = 1−2ab(gk−ij−u).
```
If PF=D the identity and ab>0 give **u=2(gk−ij)**,
so u≤2 by Cauchy–Schwarz. In these modes the verifier
rejects disjoint intervals for the two sides of that
identity, not a box merely failing the old bound u≤1.

Write J for positive quarter-turn and
`T(v,x)=(1−x²/2)v+x√(1−x²/4)Jv`. Use X,Y of 1832:
the left unit intersections at BP,FQ, with the same
rationalization (the denominator √(1−a²/4)+g stays
positive also for u≤2, and similarly for b). Put
(U,V,ε)=(P,B,1) normally and (B,P,−1) in modes 2 and 4.
With r=UK we have as before
```
   W=U+T(X−U,εw),   K=W+T(U−W,εr),
   O=K+D T(W−K,z),    −1≤z≤1.
```
The first two signs use the short arc and ordered normals
above, the last range follows from OW²=(D−1)²+D z²<1.
No missing-support or minimum-bound assumption is used.

Use the same squared slots as 1832. In particular the
obligatory lows in the primary test are
```
           BP FQ QX FX BY PY XY QW VW FW XW YW,
```
also PF in modes 1,2 only (duplicate BP otherwise). At K
use UK,KX,KY, and at O use OW,OX,OY. The remaining
KV,KF,KQ and OU,OV,OF,OQ **may be high**. For each of
these whose squared interval meets the envelope from one
through the upper squared diameter, duplicate BP at K or
skip at O. Otherwise require it low; an interval wholly
above the squared diameter fails the bound. K recursion
always starts from the primary comparisons; O recursion
from the fixed K comparisons. No conditional slot from
an ancestor trial is transferred to a different role.

Use the rank walks, factor-two jumps and terminal extension
cells of 1832 unchanged. The seven unmeasured sites require
low distances to X,W,Y and low or unit distances to the six
letters, exactly as there. The cell count uses the measured
ranks, and with six known lows permits a missing value and
an extra circumcenter. Its coordinate envelopes merge only
below the squared separation bound 1/16384 from the list.
The arithmetic and subdivisions are those of 1832 (closed
outward intervals in units 2⁻³⁴, primary depth 19, extension
from depth 7). Only the u domains in modes 3,4, the p clip,
the PF test and the optional high envelopes change, as
described above. All five modes close independently.

## Applying the claim

Assume a strict gap in the theorem. By
[1834](../n19-h9-five-centers-strict-gap-49-labels-1834/theorem.md)
and [1828](../n19-h9-five-centers-strict-gap-108-labels-1828/theorem.md)
there are eight diameter endpoints and 49 possible labels.
We have D<6/5 by the direction check in 1828. The seven
low lengths have the indicated factor-two property by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
The occupied list V from 1828 comprises four actual
nonvertex double contacts and possibly the two mark
neighbors of the inactive hull vertex, in which case this
vertex is itself the fifth measured junction available.
Every indicated junction is low to every active vertex
other than its two supports; each pair of junctions is low.

Read the 49 labels from the previous verifier. Try each
six-subset of the eight active letters in every cyclic
reading and reversal. Require BF,PQ,KO diameters, BP,FQ,PK
in V and neither diameter nor marked, and at least one
of BQ,PF marked. For each label take one witness, preferring
the following stages in order:
```
    0    induced three diameters                         30
    1    four diameters, BQ=PF=1                        16
    2    just BF,PQ,KO,BQ diameters, PF=1                3
```
There is no unassigned label. Stage 0 already fits 1832;
stage 1 uses mode 0 with extra diameters, and stage 2 uses
mode 4 after exchanging and reflecting. All yield the local
contradiction. Indeed take the ten nonvertices as the
further sites if the inactive vertex is not used; otherwise
take that vertex, the two selected nonvertex doubles and
any seven other nonvertices. All required low and unit
conditions hold, since the inactive hull vertex has no
unit contact to a nonvertex and no diameter. No virtual
junctions count towards the claim.

## Replay

Keep sibling directories 1834 and 1828 with their Python
checkers. Use Python 3 and GCC C++20 with assertions:
```sh
g++ -std=c++20 -O3 turns.cpp -o turns
(python3 -B verify.py && ./turns) | diff -u replay.txt -
```
With `--ledger`, verify.py prints the original diameter list,
mark list, center run and occupied pairs, followed by stage,
the BPKFQO reading **before any exchange**, and the induced
diameters, marks and occupied pairs indexed from zero in
that reading. Thus all high lengths can be checked directly.
