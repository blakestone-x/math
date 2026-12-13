# The sharp angular profile of a diameter fan

This is a local geometric count. It strengthens the matching coefficient in
[2159](../minimum-sibling-run-matching-2159/theorem.md) in several regimes,
while also counting chords longer than the minimum. The bound holds at
the indicated **open** angular threshold; taking the threshold itself can
break it. We make no rank-richness assumption or conclusion.

## 1. Definitions and result

Take a finite planar set of distinct sites with diameter graph a forest
having h≥4 edge-bearing components. Normalize its three largest distinct
distances as D>1>d. Let m be the minimum distance and suppose

    m ≤ w = √(D²−1/4)−√3/2,        δ/m + m ≥ √3,       δ=1−d².     (1)

Use the notation of [2150](../sibling-minimum-overload-payment-2150/theorem.md).
A is the set of diameter endpoints, B the sites outside A with at
least one unit partner (support); a,b are their sizes. J_B counts
sites of B with multiple unit partners. A **single** means a site
of B with exactly one support, which need not itself be active.
E_A counts minimum pairs touching A. All pairs are unordered.

At a pivot v consider its diameter leaves, meaning its neighbors
of diameter degree one. Keep only those incident to minimum chords
between such leaves at v. Let g_v count the chords. They form r_v
disjoint paths (runs), of orders L≥2. The group of v consists of
the participating leaves and, only when g_v≥2, the pivot itself.
U_free counts sites of A outside all groups without a minimum
neighbor in B. All sums over v below are over g_v>0 only.

The following scales and counts are local to this note. Use

    σ=D−1,      α=2 asin(m/(2D)),       λ=2 asin(m/2),      l=λ/α.

At each support, measure angular differences in units of α. Write
e_T for the number of pairs of singles with the same support whose
shorter angular difference is **strictly less than Tα**.

When m≥σ define z by

    2D cos(zα)=D²+1−m²,       0≤z≤1/2,
    A₀=1+2z,       B₀=2−2z.

Here A₀,B₀ are numbers, not site classes. The table gives T and
the local run weight G(L). Brackets denote indicators.

| Regime | T | G(L) |
|---|---|---|
| A₀<l | 2l | floor((L−1)/2) |
| A₀≥l, z<1/4 | B₀ | floor(L/2)−[4 divides L] |
| z=1/4 | 3/2 | floor(L/4) |
| z>1/4, B₀≥l | A₀ | floor(L/3) |
| z<1/2, B₀<l | 2l | floor(L/2) |
| z=1/2 | 2 | floor(L/2) |

Put K_v=r_v−1+Σ G(L), summing over the runs at v. In the separate
regime **m<σ**, take T=2l and K_v=0; no tilt is defined or needed.

**Theorem.** With these definitions,

    E_A + e_T ≤ a+b−J_B−U_free + Σ_v (K_v−r_v−[g_v≥2]).           (2)

The slack is specified in §4. In particular the old weight floor(L/2)
is never increased, and T≥3/2. Every minimum pair inside B is counted
by e_T. More generally, if

    q=2 sin(Tα/2),                  δ/q+q ≥ √3,                    (3)

then e_T is exactly the number of **all** pairs of B at distance <q.

[Realizations](realization.md) show that (2) is sharp for any nonempty
prescription of the run profiles, even simultaneously at neighboring
nonleaf vertices on prescribed core paths, including their end pivots.
For each such finite prescription this holds at **every sufficiently
small admissible scale**, not just along a chosen sequence. In each
regime changing the test to ≤Tα can fail, even at arbitrarily small
scales. The realizations satisfy (3). The optimal uniform open threshold
in units of α, without conditioning on the tilt, is therefore 3/2.
Sharpness at a prescribed total population or under other multiplicity
hypotheses is not claimed.

## 2. Reduction to ordered lists

We use just [2150 §§1–3](../sibling-minimum-overload-payment-2150/theorem.md)
and [2159 §1](../minimum-sibling-run-matching-2159/theorem.md). In particular
D<1.084 and m<.102 give

    1<l≤D/√(1−m²/4)<1.09,                l<T≤2l.

Minimum pairs inside A are precisely the counted chords. Each active
site has at most one inactive minimum neighbor; that neighbor lies in B.
At diameter degree at least three there is none. A participating leaf
is called selected if it has such a neighbor. This witness is a single
supported at v. A support list lies in a unit-circle arc of span at most
π/3; distinct members are spaced at least λ. Therefore the edges counted
by e_T are among consecutive members and form paths, including isolated
singletons. The strict test is important at 2l. If C counts all these
paths then

    e_T=b−J_B−C.                                                   (4)

The minimum assertion follows from 2150 §3. To see the strengthening
under (3), consider a pair of B at distance x<q. We have q≤2 sin λ<.204.
Since x(√3−x) is increasing here, δ/x+x>√3. The same support test
in 2150 §3 applies at x: incomparable supports would have distance
at least δ/x>√3−x>D. In a strict containment choose an exclusive
support and a common one. Their squared separation is at least
2−√3 x/2−√(1−x²/4)>d², so their distance is at least one.
Together with the common supported vertex this contradicts the
three-disk bound of 2150 §1 using a diameter in a component avoiding
these three sites. Finally two distinct points with two common unit
supports would be separated by at least √(4−D²)>D. This proves (3)'s
assertion by the unit chord formula.

Within one run at v use consecutive integer coordinates 0,…,L−1
on the radius-D circle. Its leaf directions lift in increasing order.
No witness is possible if m<σ. Otherwise (1) and the cosine formula
give exactly the two possible offsets +z and −z (one if z=0).
Indeed p=D²−1 satisfies p≥m²+√3 m, so

    (D²+1−m²)²−4D² cos²(α/2)=(p−m²)²−3m²≥0.

The offsets are real since m≥σ, and z=1/2 exactly when m=w.
In the same lift **no** member of the support list can be at angular
distance less than z from a leaf, by the minimum separation. The
witnesses occur in nondecreasing order over the successive runs:
distinct leaf directions have spacing at least 1 in these units.
The singleton lift is compatible, since the whole leaf interval with
the two tilt extensions still has length <π in unscaled angles, so
the short signed differences between witnesses agree. Distinct runs
are separated by >1. A witness may occur twice at a shared endpoint
only for z=1/2.

## 3. The per-run cost

With m≥σ let H be the number of selected leaves in this run and j
the number of distinct support-list paths used by their witnesses.
We prove

    H−j ≤ G(L).                                                   (5)

The abstract ordered-list argument uses no minimum component count.
Records on a given path in one run occupy an interval from the first
record to the last, possibly with holes. These intervals for different
used paths are disjoint. In all cases j=0 is immediate.

**Small tilt with A₀<l.** Two adjacent leaves cannot both be selected:
even their largest possible witness spacing is too short, and they
cannot share a witness. Hence H≤ceil(L/2), giving the first row.

**A₀≥l, z<1/4.** In one such path two adjacent selected indices must
have signs −,+; all other offsets give spacing ≤1. Two indices
at difference two **cannot** use that same path. The possible
spacings B₀ and 2 are at least T=B₀ and strictly less than 2l, so
are neither one edge nor a sum of two or more. For outward signs the
spacing is 2+2z>T. An intervening singleton would have to lie in
[l−z,2+z−l] measured from the first leaf. This is strictly inside
the forbidden neighborhood (1−z,1+z) of the middle leaf when nonempty.

For a path recording H′ successes, successive index gaps are therefore
1 or at least 3, and two gaps of 1 cannot be consecutive. Its interval
has length at least 2H′−2 for even H′, at least 2H′−1 for odd H′.
This follows by maximizing the number of nonadjacent unit gaps among
H′−1 gaps. Thus H−j≤floor(L/2). Equality at an even L needs the
intervals to cover the run with equality in length ≥2H′−2 at each.
Each then has even H′, and the gaps are exactly 1,3,…,3,1 (or just 1).
It begins with a minus and ends with a plus. Two such intervals cannot
touch: this would put two distinct witnesses at distance 1−2z<l.
A single interval has length 2 modulo 4. Thus equality fails for 4|L.

**z≥1/4, B₀≥l.** Here T=A₀ and z<1/2. After a negative witness
at index i<L−1 a next step in the path would land at a coordinate
strictly between i+1−z and i+1+z, since the step is in [l,1+2z).
This is impossible. Reflect for a positive witness with a predecessor.
Consequently a path in the run can record at most two successes,
necessarily + then − for a pair. Their index gap is at least 2.
At z=1/4 an index gap of 2 would give exactly T<2l, also impossible.
Thus each two-record path uses an interval of at least 3 positions,
or at least 4 for z=1/4. This gives the two middle rows.

**B₀<l, z<1/2.** Again a spacing-one success pair must have
outward signs. Between successive index gaps of 1 in the entire
selected sequence there must be a gap of at least 3: otherwise
a plus must switch to a minus on a gap of 2 (or there would be two
unit gaps in succession), requiring spacing B₀<l. Thus H successes
need at least 2H−2 positions. Indeed compared with gaps of 2,
all but at most one unit gap are compensated. This proves (5).

**Shared tilt z=1/2.** Inside the interval of the run extended by half
a step at each end, the only possible members of the support list
are half-integer midpoints. Distinct ones are spaced at least 2 by
l>1. Since T=2, a path can include at most one such midpoint: any
intervening list points would be in the same interval. A midpoint
accounts for at most two leaves. Thus H−j≤floor(H/2)≤floor(L/2).

## 4. Overlay and exact slack

Let S_v count selected leaves at v and C_v the number of all paths
of singles supported by v. For m≥σ order all selected leaves at v.
Both their run and their witness path indices are nondecreasing.
Each new run-path pair increases one or both indices, so

    Σ_runs j ≤ r_v+C_v−1.

This holds also for the empty word since r_v≥1. A path crossing a
gap is not credited anew: its two records on opposite sides already
use a run increase. By (5), S_v−C_v≤K_v. The same inequality holds
when m<σ by S_v=0.

Write k_v for the number of participating leaves. There are k_v−r_v
minimum chords at v, and exactly k_v−S_v+[g_v≥2] active vertices
missing a B-neighbor within this group. The groups are disjoint;
when g_v≥2 the pivot has at least three mates. Summing and using
(4), the right side minus the left side of (2) equals

    C_other + Σ_v (K_v−S_v+C_v),                                  (6)

where C_other counts the support-list paths at all other supports.
For m≥σ each summand is the sum of the nonnegative quantities
r_v+C_v−1−Σ j and Σ(G(L)−H+j). For m<σ the summand is simply C_v.
This proves the bound and describes all equality cases in terms of
the ordered incidences. See [the constructions](realization.md) for
attainment, failure at each closed threshold, and reproducibility.
