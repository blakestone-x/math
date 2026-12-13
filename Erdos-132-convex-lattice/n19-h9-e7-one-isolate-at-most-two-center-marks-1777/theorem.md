# One isolate and seven hull marks: at most two center marks

**Theorem.** In a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances, suppose there are nine strict
hull vertices and exactly seven hull pairs at the second-largest
length. Suppose six hull vertices are centers (having a contact at
that length with a nonvertex), and the diameter graph induced by
the centers is either of the following in cyclic clockwise order:
```
 Type    Centers      Diameter edges
 I       BPEFQA        BE BF PQ
 II      BPEFAQ        BE BF PQ
```
Then the number of hull pairs at the second length with **both**
ends centers is either one or two. In the necessary labeled
selections below this leaves 217 of 870 for Type I and 648 of
2,542 for Type II. No assertion of realizability or exclusion
of these remaining selections is intended.

## Base and flank occupations

Normalize the diameter to one, denote the second length by d
and put p=1−d². A hull pair at d is a mark; lengths below d
are low. By [1743](../n19-h9-one-isolate-skew-marked-leg-excluded-1743/theorem.md)
and [1750](../n19-h9-one-isolate-reversed-skew-leg-excluded-1750/theorem.md),
d>5/6 and the seven low lengths followed by d have successive
ratios at most two. Index the junction of successive centers
by the first center, starting at zero. Occupied means occupied
by a nonvertex. The same two references show that at least
three slots among 0,3,4,5 for Type I or 1,3,4,5 for Type II
are occupied. This already accounts for a possible occupied
EF slot and resulting loss of support.

By [1760](../n19-h9-type-i-two-base-occupations-1760/theorem.md)
and [1768](../n19-h9-type-ii-two-base-occupations-1768/theorem.md)
we cannot occupy both bases BP,FQ in Type I or QB,PE in
Type II. Consequently the two slots incident to A and
**exactly one** base are occupied. We make no assumption
on the remaining EF slot or on the gap at the minimum.

The masks checker repeats the 1743 and 1750 ledgers:
fix B at 0, choose the other centers, extend the diameter
graph subject to crossing and activity tests, impose the
outside-fan vacancies, use the diagonal tests on the seven
marks and the nonintermediate marked-center condition,
and remove any slots occupied by hull sites. Select the
three indicated occupied junctions, excluding simultaneous
bases. All surviving center marks are among
```
 Type     legs        other two
 I        PF BQ       PA EA
 II       EQ BP       PA BA
```
in original letters. The counts of labels with zero
center marks vanish; we now exclude three and four.

## Chart letters

For Type I keep the labels. For Type II reflect, with the
following substitution throughout the rest of the proof:
```
 Chart letters              B P E F Q A
 Original letters Type II   B Q F E P A
```
The clockwise words now are BPEFQA for Type I and BPAEFQ for
Type II. In both, BE=BF=PQ=1. The legs are PF and BQ. The
other two possible marks, in order, are PA,EA for I and
QA,BA for II. Mode 0 uses the actual BP junction, mode 1
the actual FQ junction. The two occupied slots incident to
A are QA,AB in I and PA,AE in II. There are no skipped
centers on any of these slots.

The jobs to exclude are:
```
 job   marked legs   marked among other two     I: modes 0,1    II: modes 0,1
  0       both             first only                38,57          227,291
  1       both             second only               66,85          128,192
  2       both             both                      58,110         169,323
  3       one              both                      58,181         124,440
```
In replay, negative job codes −1 and −2 record survivors with
one and two center marks respectively. These counts ignore
whether EF is occupied. Every unspecified pair of distinct
centers is low. The three selected junction sites are distinct;
each is low to its nonsupport centers and to the other two
junctions. These are the same disk facts as in 1743.

## Base coordinates and squared lengths

Use the skew chart from 1743, writing R for positive
quarter-turn. For successive centers L,N the right-hand
junction is
```
 J(L,N)=(L+N)/2+R(L−N)√(d²−f²/4)/f,   f=|N−L|.
```
Every job has at least one marked leg. With a=BP, b=FQ,
c=EF set
```
 B=(0,0),       P=(a,0),       F=(f₁,−L₁),     Q=(a−f₂,−L₂),
 f₁=(a+x)/2,    f₂=(a+y)/2,    Lᵢ=√(1−fᵢ²),
 PF²=1−ax,      BQ²=1−ay,      p=a min(x,y),
 x=g(1+s),      y=g(1−s),      H₀=L₁+L₂,      h=s(a+g)/H₀.
```
Thus x,y are positive, 0<g≤b<d, |s|<1 and s=0 in jobs 0–2.
In job 3 the low leg has square 1−a max(x,y). As in 1743
we have H₀>1/2: if a≤1/2 then a+min(x,y)<1.5, and
otherwise a+min(x,y)<1+2p<√3. In particular
```
 F−Q=(g,gh),    b²=g²(1+h²),    l=√(d²−a²/4),
 Z₁=√((d²−b²/4)/(1+h²)),
 X=J(B,P)=(a/2,−l),
 Y=J(F,Q)=(a/2+gs/2−h Z₁,−H₀/2+Z₁).
```
Use only H=X in mode 0 or H=Y in mode 1. Since B sees
E before F clockwise, with τ=c√(1−c²/4) we have
```
 E=(1−c²/2)F+τ R(F),
 EP²=1−ax+a(f₁c²−2L₁τ),
 EQ²=b²+(1−(ay+b²)/2)c²+2g(L₁+hf₁)τ.
```
The last expression uses Q·R(F)=−g(L₁+hf₁).

Here are the rationalizations for H. Given a base of length
t with an opposite site at distances 1 and √(1−tu) from
its two ends on the same side as the junction, the site's
squared distance to the junction is
```
 N(t,u) = u²/4 + ((p−tu/2−u²/4)/
            (√(1−(t+u)²/4)+√(d²−t²/4)))².
```
Indeed its projection from the first end is (t+u)/2; the
fraction is the difference of heights. Hence in mode 0,
```
 FX²=N(a,x), QX²=N(a,y),
 F−X=(x/2,(ax/2+x²/4−p)/(L₁+l)).
```
Use this last vector to compute E−X. In mode 1 let
f=√(1+h²), so b=gf. Then
```
 BY²=N(b,a(1−s)/f),   PY²=N(b,a(1+s)/f).
```
This is the same calculation since ay/b=a(1−s)/f and
ax/b=a(1+s)/f. With z=F·Y=(BY²+p)/2>0,
```
 EY²=d²+zc²−2τ√(BY²−z²).
```
Indeed FY=d and EY<d force Y·R(F)>0, fixing the root sign.

## The isolate and both flanks

In jobs 2 and 3, A is at distance d from two centers.
Take A=J(P,E) in Type I or J(Q,B) in Type II, since A
lies on the right of the directed line in the clockwise
hull order. This uses the two-circle formula only; A is
a hull vertex, not an additional nonvertex.

In jobs 0 and 1 let M be the one marked neighbor of A
and N its designated diameter partner:
```
             Type I    Type II             turn from MN to MA
 job 0        P,Q        Q,P                   clockwise
 job 1        E,B        B,E                   counterclockwise
```
These signs follow from the chart words at the pivot M.
Take the unit-circle chord r of that turn. Then
```
 A=M+d[(1−r²/2)(N−M) ± r√(1−r²/4)R(N−M)],
 NA²=(1−d)²+d r².
```
Since NA is low, 0<r<1.

Finally take U=J(Q,A), Z=J(A,B) for Type I or U=J(P,A),
Z=J(A,E) for Type II. Use all squared lows among the
six centers and H,U,Z: first those not involving A,U,Z,
then those involving A but not U,Z, and finally the rest.

## Exact replay

Run Python 3 and GCC C++20 with assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
(python3 -B masks.py && ./ranks) | diff -u replay.txt -
```

Use closed dyadic intervals with endpoints in units of
2^(−34), 128-bit products, outward reciprocals on positive
denominators and integer comparisons correcting the root
estimate. Starting with a,c in [1/256,1] and g in [0,1],
also take r in [0,1] in jobs 0–1 or s in [−1,1] in job 3.
Bisect all free parameters at once with shared boundaries
through depth 18. The clips p≤.31 and d²≥.69 have slack
since d>5/6. Distances in a junction denominator are
at least d/128>1/256. Each coordinate of any constructed
site may be clamped to [−1,1] by the diameter from B.

Use the squared-rank test of 1743: clip squared lows to
[d²/16384,d²] outward, also using the weaker lower bound
1/65536. Reject empty clips. Bound the first squared rank
by the least upper end; six times replace by the least of
the upper bound on d², four times the previous bound and
all upper ends of intervals starting above that bound, as
such intervals need a later rank. The final bound must
reach all lower ends and four times it must reach d²,
in each case testing outward.

The sixteen sweeps close with 280,820,173 primary leaves, none
unresolved. This excludes exactly the claimed high center-mark
part of the seven-hull-mark branch.
