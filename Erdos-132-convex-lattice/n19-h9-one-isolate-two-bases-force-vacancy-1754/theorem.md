# One isolate: two occupied bases force a vacancy

Consider a nineteen-point counterexample to Erdős–Pach
#132 with exactly nine distances, nine strict hull vertices
and six centers (hull vertices with contacts to nonvertices
at the second-largest distance). Normalize the diameter to
one; write d for that second length, p=1−d² and m for the
minimum. A junction is occupied here only by a nonvertex.

**Theorem.** Assume one of these two hypotheses; in each
the clockwise labels start at index 0, the induced diameter
graph on the centers consists of BE,BF,PQ, and both listed
base junctions are occupied.
```
 Type      Centers    Bases     Indices
 I         BPEFQA     BP,FQ     0,3
 II        BPEFAQ     QB,EP     5,1
```
Then **the EF junction is vacant**. The number e of hull
pairs at d is six or seven. Every nonvertex has a d-contact
and p≤m²+√3 dm, except possibly for three Type II labels at
e=7 with occupied set 1345. In that exception at most one
nonvertex is unsupported. In particular full support and
the weak inequality are necessary in either type at e=6,
where the two base occupations are automatic.

## Shared chart

Use [1743](../n19-h9-one-isolate-skew-marked-leg-excluded-1743/theorem.md)
for Type I, and the exact reflected substitution of
[1750](../n19-h9-one-isolate-reversed-skew-leg-excluded-1750/theorem.md)
for Type II: B,P,E,F,Q in this chart mean B,Q,F,E,P in
Type II after reflection. All subsequent chart labels use
the first convention, omitting A. In particular EF still
denotes the same pair. Distances below d are low. Both
legs PF and BQ are now known low, as are BP,FQ,EF,EP,EQ.
Suppose the junctions X,Y,U at BP,FQ,EF are occupied.
They are distinct, and each supports exactly its indicated
two centers. Thus all their mutual distances and distances
to the other measured centers are low.

The basic coordinate identities are those in 1743, except
that p is an **independent fifth parameter**, satisfying
p<a min(x,y). Explicitly a=BP, b=FQ, c=EF, and
```
  B=(0,0), P=(a,0), F=((a+x)/2,−L₁), Q=((a−y)/2,−L₂),
  L₁=√(1−(a+x)²/4),          L₂=√(1−(a+y)²/4),
  PF²=1−ax,  BQ²=1−ay,   x=g(1+s), y=g(1−s).
```
Again 0<g≤b<d, |s|<1. With H=L₁+L₂, put
```
  h=s(a+g)/H=(L₂−L₁)/g,    b²=g²(1+h²),
  l=√(d²−a²/4),             Z=√((d²−b²/4)/(1+h²)),
  X=(a/2,−l),               Y=(a/2+gs/2−hZ, −H/2+Z).
```
For these right-hand junctions **H>1/2** also without a
marked leg. Otherwise each Lᵢ≤1/2 gives a+x,a+y≥√3,
so g≥√3−a>7/10 and |h|≤(1/2)/g<5/7. Since d>5/6
by 1743 and 1750, we get l>7/10, Z>7/12 (square
using b<d). Hence the vertical difference l+Z−H/2
exceeds one, impossible.

For R the positive quarter-turn use
```
  E=(1−c²/2)F+c√(1−c²/4)R(F),
  w=p/(√(1−c²/4)+√(d²−c²/4)),
  U=(E+F)w/(2√(1−c²/4)).
```
This is exactly the near d-intersection of E and F
as in mode 0 of 1743. Test these squared lows:
```
  BP FQ FX QX BY PY XY PF BQ EF EP EQ EX EY
  BU UP UQ UX UY
```
The code lists the two legs in sorted order without
assuming which is smaller, uses BU=w and rationalizes FX,
QX as in 1743.

There are only seven low ranks with successive ratios
through d at most two. Run the same interval rank test:
clip squared lows to [d²/16384,d²], using also the weaker
floor 1/65536. Bound the first squared rank by the least
upper endpoint. Each next rank is bounded above by four
times the previous bound, by d², and by the upper end of
every interval starting above the previous bound. Indeed
any such interval must use a later rank. Reject empty clips,
a listed lower end above the seventh bound, or d² strictly
above four times that bound, always comparing outward.

The checker uses the same integer enclosures in units of
2^(−34) as in 1743. The upper cutoff .31 (rounded down)
for p and lower cutoff .69 for d² follow with slack from
d>5/6. Start a,c in [1/256,1], g in [0,1], s in [−1,1]
and p in [0,.31]. Bisect each coordinate retaining endpoints
through depth 14 from zero. All 6,611,309 leaves reject;
this proves the vacancy.

## Exact occupied sets

Return to each original labeling. By 1743 and 1750 the
junction opposite the isolate's hull diameter partner
(slot 1 for I, 0 for II) is vacant. Also 6≤e≤8. Write
j for the number of occupied junctions and t for the
number of unsupported nonvertices. We have e+10−t+j≥20.
Repeat the same hull tests as those two ledgers: cyclic
placement, crossing diameter extensions, at least eight
active vertices and active nonintermediate centers, forced
vacancies by the outside-fan lemma, diagonal tests for
marks, no intermediate marked center in a combined fan,
and distinct hull-occupied junctions unavailable to
nonvertices. Here enumerate the **whole** occupied set
of size j≥10−e, omitting EF, requiring both bases and
excluding either marked leg.
```
        e=6        e=7                       e=8
 I     0345:17    034:4                       —
 II    1345:80    135:5, 145:4, 1345:3        —
```
These are necessary labeled choices, not realizations.
The 1345 choices at e=7 are not extra underlying graphs
beyond the smaller selected sets in 1750. In every row
except that one e+j=10, forcing t=0; there e+j=11.
When t=0, [1725](../n19-h9-six-centers-strict-gap-needs-unsupported-1725/theorem.md)
gives p≤m²+√3 dm after rescaling. This proves the claims.
Cases without both bases are not excluded by this argument.

## Replay

Use Python 3 and GCC C++20 with assertions enabled:
```sh
g++ -std=c++20 -O3 ranks.cpp -o ranks
(python3 -B masks.py && ./ranks) | diff -u replay.txt -
```
