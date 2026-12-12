# Two missing third-step marks still force a regular nonagon

**Rigidity.** Let H₀,…,H₈ be the nine counterclockwise
vertices of a strictly convex nonagon, with all nine step-four
chords of diameter D. Normalize the second-largest distance
to one (it may come from a larger containing configuration,
provided the diameter is unchanged). If at least seven of
the nine step-three chords have length one, the nonagon is
regular.

Consequently, in an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 with nine strict hull
vertices and at most thirteen spokes, the diameter graph
cannot be a nine-cycle. In particular this rules out that
graph in the eight-center thirteen-spoke setting of
[1538](../n19-h9-eight-centers-weak-gap-at-most-three-junctions-1538/theorem.md),
including both gap regimes. It does not exclude other
diameter graphs.

## Reduction to two missing chords

Disjoint diameters on a strictly convex polygon must cross,
since for disjoint noncrossing sides of a quadrilateral the
sum of the diagonals would be strictly greater. A diameter
cycle on all nine vertices therefore uses step-four chords:
for any edge, the other seven vertices alternate on the two
open hull chains cut by this edge, when listed along the
opposite path of the cycle. The chains thus have sizes
three and four. The same crossing argument shows directly
that no other diameter is possible: a chord from 0 to k
with 1≤k≤3 misses a disjoint diameter (4,8).

No step-one or step-two chord can be a mark (unit pair).
For (0,k), k=1,2, use the diameter (3,7): the diagonals
(0,3),(k,7) would both have to be diameters to exceed the
sum 1+D, impossible. Thus every hull mark is a step-three
chord. The required seven marks follow in the application
since the unit length needs at least twenty pairs, at most
thirteen are spokes (hull to nonvertex), and no two
nonvertices are at unit distance. For the latter fact, if
two nonvertices were at unit distance then, fixing one,
strict convexity of squared distance would put some hull
vertex at distance greater than one from that nonvertex,
impossible for a diameter endpoint.

If eight or nine step-three chords are marked, use the
alternating-turn argument of
[1485](../n19-h9-nine-centers-twelve-spokes-noncyclic-1485/theorem.md),
section “Rigidity even with one missing mark”. It uses
only these chords and the step-four diameters, not center
counts. Suppose exactly seven are marked.

## The two alternating blocks

Work in complex coordinates; write i for the imaginary unit.
Traverse the diameter cycle Vⱼ=H_(4j mod 9), setting
Eⱼ=(Vⱼ₊₁−Vⱼ)/D with indices taken cyclically. Write aⱼ
for the angle between the two incident diameter rays at Vⱼ.
Each lies strictly between zero and π/3 since the opposite
chord is shorter than D. Consecutive triples of this walk
are counterclockwise, so

    Eⱼ = −exp(−i aⱼ) Eⱼ₋₁.

The sum of the nine aⱼ is an odd multiple of π strictly
between zero and 3π, hence π. The normalized squared
third-step chord Vⱼ₋₁Vⱼ₊₂ (also a step-three hull chord)
is

    F(aⱼ,aⱼ₊₁) = 3−2 cos aⱼ−2 cos aⱼ₊₁+2 cos(aⱼ+aⱼ₊₁).

This is symmetric and strictly decreasing in each variable
on the open square (0,π/3)², since
sin(a+b)−sin a=2 sin(b/2) cos(a+b/2)>0.

Each mark imposes F=1/D² on the corresponding neighboring
angles. The two missing marks break the cyclic list into
two paths, of orders n=2r+1 and 2s with r≥0, s≥1 and
r+s=4. By strict monotonicity each path alternates.
Relabel cyclically so a₁,…,a₉ are

    A,B,A,…,B,A    |    C,E,C,…,C,E.

The first list is just A if r=0, when B can be assigned
arbitrarily in (0,π/3). The letter E without a subscript
denotes an angle, not an edge vector. Set

    α=A/2,    β=B/2,    x=α+β,    y=(C+E)/2.

The angle sum becomes α+rx+sy=π/2. Rotate so E₀=1.
In particular Eₙ=−exp(−2i(α+rx))=exp(2isy).

Sum the first n+1 edge vectors, *including both end
vectors*. Pairing consecutive terms gives

    exp(−isy) ∑_{j=0}^n Eⱼ
      = exp(−isy)(1−exp(−iA)) ∑_{k=0}^r exp(−2ikx)
      = 2 sin α · sin((r+1)x)/sin x.

For the remaining 2s−1 terms use
Eₙ₊₂ₖ=exp(2i(s−k)y) and
Eₙ₊₂ₖ₊₁=−exp(2i(s−k)y−iC). The even offsets range
from 2 to 2s−2 and the odd from 1 to 2s−1. Hence

    exp(−isy) ∑_{j=n+1}^8 Eⱼ
      = sin((s−1)y)/sin y − exp(i(y−C)) sin(sy)/sin y.

Closure requires these two displayed sums to cancel.
The first is real and 0<sy<π/2. Therefore sin(y−C)=0,
so C=E=y. Put γ=C/2. If r=0 take β=γ henceforth.

## The real equation cannot close

The two missing chords are strictly shorter than one,
so F(A,C)<F(C,C). This forces A>C. If r>0 we also
have F(A,B)=F(C,C), forcing B<C. Thus

    α>γ≥β>0.

The real closure equation now reads

    2 sin α · sin((r+1)x)/sin x
      = cos((s−1/2)y)/cos γ
      = sin((r+1)x+γ−β)/cos γ,

using α+rx+sy=π/2 and y=2γ. But for
b=γ−β≥0 the ratio sin(t+b)/sin t=cos b+cot t sin b
is nonincreasing on (0,π). Here
0<x≤(r+1)x=α+rx+β<π/2+π/6. Consequently

    sin((r+1)x+b)/sin((r+1)x)
       ≤ sin(x+b)/sin x
       = sin(α+γ)/sin x
       < 2 sin α cos γ /sin x,

where the strict difference in the numerators is
sin(α−γ)>0. This contradicts closure and proves rigidity.

Finally the regular hull is impossible by 1485's section
“The remaining points need too many levels”. The required
eleven or more spokes there hold because the regular hull
has only nine marks and the unit length occurs at least
twenty times. Its symmetry-axis and low-distance table
use no assumption that every hull vertex has a spoke.
