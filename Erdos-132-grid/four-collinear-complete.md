# Six-distinct anchor lengths: the remaining isolated event intersections

**Theorem (computer-assisted).** No planar set with at least 17 points and at most eight distinct distances can contain four collinear points whose six mutual distances are all distinct. The proof covers arbitrary real positions and does not assume rational coordinates or a lattice. This is the six-length anchor case, not the no-four-collinear case of Erdős–Pach #132.

Combine this with the [five-length elimination](four-five-line-geometry.md) and the already-classified [symmetric](https://github.com/blakestone-x/math/blob/1f30f1dda3d18e2f0de26bf0f476cb4a2d051fd9/Erdos-132-grid/symmetric-four-complete.md) and [0,1,2,4](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Erdos-132-grid/four-anchors-0124-obstruction.md) cases. Every planar set with at least 17 points, at most eight distances, and four collinear points is then a subset of the 19-point triangular hexagon up to similarity, and conversely; these sets all have four rare squared lengths (in lattice normalization) 9,12,13,16. There are exactly 22, 4 and 1 similarity classes at sizes 17, 18 and 19 respectively, and no larger examples. In particular, any 17-point counterexample to Erdős–Pach #132 has at most **three** points on every line.

## Reductions and exact geometric overcounts

The [finite-locus proof](six-line-finite-locus.md) introduces the 676 individual or pair event factors for normalized gaps 1:u:v. The [off-event check](six-line-off-event.md) excludes points on none of them by projecting isolated compatibility conditions. The same check provides two isolated-event ledgers:
- Old-only profiles that may become feasible at a root of an isolated residual resultant.
- Pairs of rank-two origins whose fixed palettes can agree at a root of an isolated residual resultant.

Both ledgers are complete when their two coprime residuals are used. Specifically, if H is the gcd of two raw residual equations, then their common zeros consist of H=0 plus the common zeros of the two quotients after dividing by H. Those latter zeros are exactly what the resultant projections overcount.

If five points were on the chosen anchor line, the earlier five-collinear classification would force them evenly spaced, contradicting six line lengths among four selected on that line. Thus all additional points are off-axis and must satisfy strict triangle inequalities with every pair of anchors. For two assigned old radii these are three strict **linear** inequalities in (u,v). The checker rejects any profile whose known-old-radii inequalities have no positive solution by exact Fourier–Motzkin elimination. It also rejects profiles with two distinct tied radius pairs, since two disjoint pairs of anchors have the same midpoint only if the outer gaps agree, which contradicts six distinct line lengths.

The latter observation and the two variable columns show that any remaining rank-one profile uses just one extra color. For a fixed (u,v), such a physical profile fixes the numeric value of that one extra color uniquely. Interchanging the X/Y labels is included in every candidate list, but distinct X,Y mean at most one of the two assignments can hold in a valid palette. Thus for *any* overcounted list invariant under swapping X,Y, half of the rank-one tuple count bounds their simultaneous contribution. Old-only profiles are counted in full. Any rank-two profile fixes both palette values. The possible simultaneous rank-two profiles form a clique in the projected graph of coincident palette origins.

## A. A single event without extra isolated compatibility

An event polynomial may be impossible for positive (u,v), or it may force two old colors to coincide. Removing those leaves 413 event factors. For each, sum its old-only count, half its one-unknown count, and the largest clique of its rank-two origin graph after the global triangle and two-tie tests. This cap is at most six on **all 413 events**. Hence a point on exactly one event needs some additional isolated compatibility from one of the old-only or origin-pair ledgers; no further rank-one-order guards on a lone event are required.

## B. Intersections of at least two event factors

Project all pairs of the 413 allowed event factors by eliminating v. Keep their possible u-factor/incident-event tags. Resultant roots may be extraneous; retaining them is safe. There are 41,809 distinct candidate u factors. At each u factor, pool all profiles and pair edges from the possibly incident events and also from the two isolated ledgers attached to that factor. The old count plus half the rank-one count plus possible clique size leaves 4,226 u factors.

For each remaining u factor, work in Q(u)[v]. Evaluate the projected event polynomials and make a coprime partition of their squarefree factors by repeated gcd splitting. Vertical event factors that vanish identically at this u are added to every block. Keep only blocks carrying at least two event factors. Refine these blocks by the v compatibilities from the isolated ledgers. Thus each retained block has a complete pool of active old-only and one-unknown profiles, and the relation of equality for fixed rank-two palettes. The complete pools may still overcount because triangle feasibility was tested only profile by profile and positivity of unknown colors can be ignored. This cannot destroy a real configuration.

Perform the exact palette cap on each block, factoring its v polynomial over Q(u) when needed. On an individual irreducible v factor, quotient arithmetic identifies equal numeric values forced by the one-unknown profiles. A palette containing no rank-two origin can use at most the two largest such value groups (and all old profiles), since it has only two extra colors. If a palette contains a rank-two origin, take its matching group and count the one-unknown groups with values equal to those two Cramer coordinates. Exclude palettes forcing equality or zero of colors. Any branch forcing an old-color coincidence, or giving no positive v, can be discarded as well. All 4,226 exact u fibers in this multiple-event branch fail the required seven radius profiles.

## C. Exactly one event plus genuinely isolated compatibility

The initial u index for this case is the 26,634-factor union of the two isolated ledgers. For each factor and possible event, combine the old-only cap and the one-unknown cap as above, plus the clique over the event's origin edges and the projected isolated-origin edges. The latter bound can be made cheaply: on a single fixed event its own graph is a disjoint union of complete equality classes. If its largest clique has size w and the isolated-edge graph has maximum degree d, then a clique in their union has size at most max(w,2d). Indeed, a clique using more than one event equality class has a class containing at most half its vertices, and each edge from one of those vertices to the rest must be an isolated edge. Every remaining direction is checked by exact clique counting, not just this bound.

This leaves 114 u factors and 4,804 possible (u,event) assignments. Over Q(u)[v] intersect the event with the actual isolated residue gcds, after dividing their original raw gcds away as in the off-event proof. Partition these with their active labels, then use the same exact palette checks as in B. No block survives. The final rejection counts in C were 836 simple profile caps, 186 old-color coincidences, 12 exact quotient caps and three nonpositive-v tests.

These cases exhaust all parameters: no event, at least two events, or exactly one event. The first was excluded separately, B treats the second, and A/C treat the third. At no point is an isolated zero discarded merely because residuals are coprime or because one irreducible event has poor generic behavior. Therefore no configuration with six anchor lengths and thirteen off-axis points exists. This proof does not rely on mutual distances of the off-axis points, except insofar as all their anchor radii share the same eight total colors.

## Consequence for four collinear points

If their six distances are not all distinct, the exact five-length branch rules out five. To classify at most four line lengths, let the three gaps be a,b,c. If a=c the tuple is symmetric, already classified. Otherwise a+b,b+c,a+b+c are three distinct distances. For at most four values one of a,b,c must equal one of these three; the only possibilities are a=b+c or c=a+b. The other two small gaps must then coincide, so the tuple is equivalent to 0,1,2,4. The known symmetric and 0,1,2,4 cases always yield four equally spaced anchors or five collinear points in the full set, and hence the known triangular-hexagon classification.

## Similarity classes and rarity counts

Use the lattice patch P={(a,b)∈ℤ²:max(|a|,|b|,|a+b|)≤2}, with squared distance Δa²+ΔaΔb+Δb². It has 19 points. Any subset with at most two omissions has a four-term progression, since the rows b=-1,0,1 contain three disjoint four-term progressions. The exact subset checker tests all 171 subsets of size 17, 19 of size 18, and the full patch. Each realizes the same eight squared lengths 1,3,4,7,9,12,13,16, and exactly the four listed are rare. For comparison the full patch multiplicities in that order are 42,30,27,36,12,9,12,3.

The dihedral group gives respectively 22, 4 and 1 orbits of deletions of size at most two. These orbits are exact similarity classes: an opposite pair of extremal vertices remains (three disjoint pairs), so the diameter is four and the smallest enclosing disk of radius two has unique center 0. Any similarity matching two subsets is therefore an isometry fixing 0, and carries a norm-two extremal vertex to another. The orthogonal maps doing this are just the dihedral symmetries. Thus no additional identifications occur.

## Replay

Use Python 3.11+ and SymPy 1.14. The complete pipeline can be run from the checker directory as `sh check_six_collinear_complete.sh`. First produce all four earlier event-factor ledgers and all four isolated-residue ledgers using the [finite-locus](six-line-finite-locus.md) and [off-event](six-line-off-event.md) commands. Then:

    for j in 0 1 2 3; do
      python verify_six_event_intersections.py "$j" 4 &
    done
    wait
    python verify_six_event_multi_projection.py
    python verify_six_event_single_projection.py
    for j in 0 1 2 3; do
      python verify_six_event_multi_fibers.py "$j" 4 &
    done
    wait
    for j in 0 1 2 3; do
      python verify_six_event_single_fibers.py "$j" 4 &
    done
    wait
    python verify_triangular_patch_subsets.py

Expected multiple-event shard counts are 1,057, 1,057, 1,056, 1,056; expected single-event counts are 29, 29, 28, 28. All have zero survivors. An optional start and end range on the multiple-event shard makes long exact replays resumable. Its coprime screen over Q(u)[v] reduces rational field coefficients at a prime and compatible residue of u, only when denominators are invertible and degrees are preserved; coprimeness of the images implies the exact resultant was nonzero. Otherwise the gcd is exact over the number field. All tests are exact; no numerical point sampling is used.