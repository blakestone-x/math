# Perimeter excludes the uncut nonminimum-selector connected eight-path

Let S have n=25 or 26 distinct original planar sites, with its two largest distinct distances normalized to D>1 and one. A distance is rare if it occurs on at most n original unordered pairs. Suppose there is one edge-bearing diameter tree, and its extreme-mate retained path has eight vertices. Retention suppresses only original true leaves strictly intermediate in a diameter fan. An actual selector is an original diameter-isolate unit from both retained extreme diameter mates of an internal pivot. A cut is a unit pair of original diameter-isolates. Write m for the original minimum and σ=D−1.

**Theorem.** If some actual selecting displacement is strictly above m and there is no cut, S has two distinct rare distances.

**Corollary.** Together with [3226][3226], this excludes every failure with a nonminimum actual selecting displacement on a connected retained eight-path at either order, with or without cuts. It does not exclude the original cases in which every actual selecting displacement equals m and there are pins. It does not settle other path orders or unrestricted Erdős–Pach #132.

## 1. Original roster and the minimum bound

Suppose a failure. The original high-band transfer of [3218][3218] and the geometric dichotomy of [2946][2946] give m<σ and q≥√2 m at every actual selected displacement q. For each genuine selected span ℓ the near-intersection formula is

    D²=1+q²+2q c,    c=√(1−ℓ²/4).

By [3226][3226], all six retained internal pivots are actually selected. There are exactly five original pins (isolates without a unit partner), and u∈{0,1} actual omitted leaves. Both ordinary actual junctions occur: there are eight original twice-supported isolates, namely the six selected junctions and the two ordinary junctions. The number N of original supported isolates is n−13−u≤13. A supported isolate has some original unit partner. None of these counts changes the original pair set.

The geometric part of [3103, §1][3103] gives D<1.143. The total of the six true full retained turns is less than π due to the positive original exchanged wrap. At a smallest turn t≤π/6 there is a genuine selector, whose mate span satisfies ℓ=2D sin(t/2)≤Dt<.6. Therefore c>√.91. The near identity gives D≥1+qc and hence

    m≤q/√2≤σ/(√2 c)<1.43/√182<.106.                    (1)

The last comparison holds by squaring: 1430²<182·106².

## 2. The five-pin contact bound

Let P be the original pins and B the original supported isolates. Choose an actual unit partner R_Z of each Z∈B. The normal N_Z=Z−R_Z is a unit vector and, for another isolate W, N_Z·(Z−W)≥|Z−W|²/2 because W lies in the closed unit disk about R_Z. This inequality is strict if W is a pin, which has no unit contact. For any supported pair Z,Z′ we also have |N_Z−N_Z′|≤D+|Z−Z′|. In particular the supported sites are strictly exposed among the isolates.

Put β=2asin(m/2) and T=2π/3+β. Within any component of the minimum contact graph on the five pins, two supported minimum neighbors of that component lie within 6m: use two supported end contacts and a simple pin path of at most four edges. Their normals thus have chords at most D+6m. By (1),

    D+(11/2)m < 1.726 < √3√(1−.106²/4)
                      ≤ √3√(1−m²/4).

It follows that their chord is strictly less than

    2 sin(T/2)=√3√(1−m²/4)+m/2,

so all their pairwise smaller angular separations are less than T. Here T<π since 0<m<1.

We show that these normals actually lie in a common arc of width less than T. If there are no supported contacts in the component there is nothing to show. Otherwise unwrap about a reference normal, so all directions lie in (−T,T). If the unwrapped extremes have spread at least T, their pairwise smaller angle being less than T forces spread greater than 2π−T. Then the reference and two extremes are three distinct normals whose successive circular gaps are each less than T, and hence each greater than 2π−2T>0. Each such gap is the smaller angle for its consecutive pair because T<π. Their three pairwise normal chords are therefore all strictly greater than

    2 sin(π/3−β)=√3 cos β−sin β
      ≥√3(1−m²/2)−m>1.61.                            (2)

For the last strict estimate one may use √3>1.732 and m<.106.

For each of these three normals choose a source pin of the component reached by its corresponding supported contact. Some pair of the three pins has graph distance at most two. If the pins are distinct, take any spanning tree of the component: their three pairwise distances in it sum to twice the edge count of their connecting subtree, at most eight. If a pin repeats the assertion is immediate. The corresponding supported contacts are at distance ≤4m, so their normal chord is at most D+4m<1.567, contradicting (2). This proves the common-arc claim.

Apply the component-local Margin Lemma of [2956, §2][2956] with this strict width bound 2π/3+β. Its hypotheses concern the local normal interval and the strict unit-disk exposure against pins; it is not restricted to the later four-pin case in that paper. Thus the number of minimum edges incident to any of the five pins, counting a pin–pin edge once, is at most 3·5=15.

## 3. The mandatory junction polygon forces two missing sides

Let K be the intersection of the unit disks centered at the eight **retained** active sites. The original retained circle geometry of [2265, §§1–2][2265], before its separate minimum hypothesis, gives a positive arc for each retained center, in the cyclic order of the retained active polygon. Consecutive arcs meet at the unique junction of their successive active centers, and there is no triple junction. Its six seam corners and two ordinary corners are exactly the eight actual original twice-supported isolates from §1. In particular all these points belong to the support hull. The perimeter argument uses K for the retained disks only and does not delete any original site from the distance counts.

Let s_j be the eight consecutive side lengths of the retained active polygon. Every s_j≤1: each retained seam is strictly below one, and the two ordinary gaps are nondiameter pairs of original non-neighbors. At its corresponding corner of K the positive exterior angle between the unit outward normals is γ_j=2asin(s_j/2). By convexity of arcsine on [0,1/2], γ_j≤(π/3)s_j. The perimeter of the convex retained active polygon is at most πD by the width formula (each width is at most D). For completeness, the sum of absolute projections of the boundary edges onto a direction is twice the width by the monotone convex chains; integrating over a half-turn gives twice the perimeter on the other side of this identity.

Writing ω_j for the central angle of each positive unit-circle boundary arc of K between consecutive junctions, the total boundary turning is Σω_j+Σγ_j=2π. Thus

    Σω_j ≥ 2π−π²D/3.

Every such arc is short: a retained unit disk other than the center's own disk cuts out at most a semicircle of that unit circle, and two distinct center disks give a strict semicircle bound. Its endpoints are two actual original diameter-isolates, at mutual distance at most one. Their chord length 2sin(ω_j/2) therefore gives ω_j≤π/3. By sine concavity on this interval the chord is at least (3/π)ω_j. Hence the convex polygon of the eight actual junctions in their cyclic order has perimeter at least

    (3/π) Σω_j ≥ 6−πD > 6−(22/7)·1.143 > 2.40.             (3)

The hull of all original supported isolates contains this junction polygon, so its perimeter is at least as large by the same width formula. Each of those supported sites is strictly exposed by its chosen original unit partner, so there are exactly N sides, all of lengths at most one. If at most one side were not a minimum edge, this perimeter would be at most 1+(N−1)m<1+12·.106=2.272 by (1), contrary to (3). At least two supported hull sides are therefore missing from the minimum edge count. All supported-supported minima are hull sides by [2948, §2][2948] or [2956, §4][2956], using D+m<√3, so their number is at most N−2.

## 4. Original minimum tally

No active–isolate minimum is possible because m<σ makes the isolate more than unit from a diameter mate of the active endpoint. Active-active minima are consecutive true sibling contacts by [2787 A][2787] or [2956, §4][2956], giving at most u pairs (each original omitted leaf is in just one fan and at most one original true leaf per fan is retained). Therefore

    μ(m) ≤ u+(N−2)+15 = n.

The original diameter is also rare and distinct from m. This contradiction proves the theorem.

## Reproduction

Run `node verify.js | cmp - replay.txt` for the strict rational guards and original final-count check. The proof is analytical and the scalar diagnostic does not replay the public high-band native charts. [Antecedents](antecedents.tsv) are pinned at immutable GitHub commits.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2948]: https://github.com/blakestone-x/math/blob/e613c212c5d0cda4c2af345c7e331d8106933d95/Erdos-132-convex-lattice/component-oriented-pin-contacts-2948/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[3218]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[3226]: https://github.com/blakestone-x/math/blob/fd4d3e2229b5661b16af97ae4a07f771adb3bce5/Erdos-132-convex-lattice/connected-eight-nonminimum-selected-cut-3226/theorem.md
