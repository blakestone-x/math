# Simultaneous realization of every prescribed fan profile

Use the [theorem's notation](theorem.md). Fix h≥4. Give any
nonempty subset of the h components prescribed run profiles
L₁,…,L_r (each L_j≥2), one profile per component. All other
components will be single diameter edges.

Take m>0 sufficiently small for this finite prescription.
Put D²=1+√3 m+m², so m=w. Use the angles

    α=2 asin(m/(2D)),        λ=2 asin(m/2).

In particular α<λ<3α/2 for small m. A leaf at radius D and
a singleton at radius one are at distance m precisely at
angular difference α/2 in our short intervals. This follows
from 2D cos(α/2)=D²+1−m². We use outward angles from the
pivot in the following instructions.

## One fan

For a run of L leaves choose a starting angle b for a singleton.
Put the leaves at radius D and angles

    b−α/2 + jα,                  j=0,…,L−1.

Put the singleton sites at radius one and angles

    b + 2jα,                    j=0,…,ceil(L/2)−1.

In this run every leaf is at distance m from exactly one
singleton. The first two share one, the next two share
another, and so on, with an unpaired last leaf using the
last singleton if L is odd. All other mixed distances in
the run exceed m. Successive singleton gaps are 2α>λ.

Starting with b=0, proceed to the next run as follows.
If a is the last singleton angle of the preceding run,
use b=a+2λ next, inserting one additional singleton at
a+λ. The last leaf of the preceding run has angle at most
a+α/2, and the next first leaf has angle a+2λ−α/2.
Their gap is at least 2λ−α>α. The inserted point is at
angular distance at least λ−α/2>α/2 from every leaf.
Thus the only new minimum edges are the two singleton
edges bridging the runs. The entire finite prescription
uses an angular interval tending to zero with m, so no
long-arc alternative affects the comparisons.

For this component, writing k=ΣL_j and M=Σ floor(L_j/2),
the k leaf incidences go to the singleton list, the pivot
has no minimum neighbor, there are g=k−r sibling chords
and there are

    k−M+r−1  singleton sites,           2(r−1)  minimum pairs among them.

In particular C_v=k−M−r+1 and S_v=k, giving equality in
(4) of the theorem.

## All components together

Choose h fixed unit directions u on distinct lines through
the origin. For each, place the pivot at −Du/2 and measure
the angles in the preceding construction from the direction u.
At a single-edge component simply use the two endpoints ±Du/2.
As m tends to zero each fan away from its pivot collapses to
u/2. Points from distinct components (including their associated
singletons) therefore have limiting distances strictly between
zero and one: the limiting directions come from distinct
unoriented lines. There are finitely many comparisons. For
all sufficiently small m these distances are >m and uniformly
below one. Within one cluster away from its pivot all distances
tend to zero; the comparisons above ensure they are at least m.
The only distances from the pivot to its cluster are D and one.
Thus the three largest distinct lengths are D,1,d with d bounded
away from one. In particular s+m>√3. The full diameter graph
consists of exactly the indicated stars and single edges with
the singleton sites isolated. Every singleton has only its own
pivot as unit support, and I is empty. The equality in (4) for
all pivots and C_other=0 now give equality in both claimed bounds.

For example, take h=4 and just one fan. Its population together
with the three single edges is n=2k−M+r+6, and μ(m)=2k+r−2,
so μ(m)−n=M−8. Large M can make the minimum rich, but the
second rank has only k−M+r−1 pairs. This is sharpness of
the local profile bound, not a counterexample to rarity.

## Reproduction

Run `python3 -IB verify.py` and compare with `replay.txt`.
The exact examples use coordinates in ℚ(√3), binary words for
the packing test and independent reconstruction of the
pair counts. Only the proof gives all profiles and sizes.