# Eighteen-point counterexamples have at most fifteen strict hull vertices

**Theorem.** Every set of eighteen distinct planar points with at least sixteen strict convex-hull vertices has two distinct positive distances, each occurring on at most eighteen unordered pairs.

This is a high-hull theorem, not a solution for all18-point sets. No n17 nine-core, no-three-cover, forest, or no-nine-circle theorem is imported. Hull-edge sites count as nonextreme. The eight-distance saturation subargument was independently obtained by the eight-distance-cover worker and audited here; the convex-position case is prior literature, not a new result.

## Sources and reductions

[Clemen–Dumitrescu–Liu, arXiv:2505.04283v5, Theorem1.2 and §2.1](https://arxiv.org/html/2505.04283v5#S2.SS1) proves the convex-position case, including h=18. Its proof uses Altman's convex distance bound and equality classification, and Fishburn's even equality classification. The latter says that an even convex h-gon, h≥8, with h/2 distances is regular or is a regular(h+1)-gon with one vertex deleted: [Fishburn, *Convex polygons with few intervertex distances*, 1995](https://doi.org/10.1016/0925-7721(94)00020-V). These are classical inputs, also stated as Theorem9 of [Amit–Claude v3](https://hexagonmath.org/pdf/2610.00534v3).

Suppose a counterexample exists and let D>d be its two largest distances. The diameter occurs at most18 times by Hopf–Pannwitz; every other occurring distance must occur at least19 times. Since there are153 pairs, there are at most9 distance labels. For h≥16 Altman's lower bound supplies at least8 labels. Thus only8 or9 labels are possible.

## Eight labels: saturation excludes h16 and h17

The hull must be a regular16-gon, a regular17-gon, or a regular17-gon with one vertex removed. Normalize circumradius1. Any nonvertex q in the closed hull polygon has |q|<1, including sites in hull-edge interiors. It cannot be the center if all its distances belong to the hull palette: neither16 nor17 is divisible by6, so radius1 is not a polygon chord length. For noncentral q every distance reaches at most two hull-circle vertices.

Seventeen anchors would require at least9 distances. For sixteen anchors, all8 permitted distances must occur exactly twice. In a regular16-gon the8 squared chord lengths sum18, requiring a squared-distance sum36, while the actual sum is16(1+|q|²)<32. For a regular17-gon missing the unit vertex v, the8 squared chord lengths sum17, requiring34, whereas the actual sum is16(1+|q|²)+2q·v<34. Both contradict saturation. No nonvertex can be added, so h16/17 is impossible with8 labels.

## Nine labels: unique diameter and the three hull types

Now eight nondiameter labels each occur at least19 times, using152 pairs. Therefore D occurs exactly once, and every nondiameter occurs exactly19 times. Write AB for the sole diameter. Its endpoints are strict hull vertices. Every other point is diameter-inactive.

We use the classical longest-side cap inequalities ([Altman1963, Lemmas1–2](https://doi.org/10.1080/00029890.1963.11990057)), as explicitly explained in the repository's [cap-descent manuscript803](https://github.com/blakestone-x/math/blob/e36cfcb0fcc98269cfb2e0d203b4842b22958b70/Erdos-132-convex-lattice/n17-diameter-cover/altman-isolated-chords-803.md). A convex cap of cyclic span s, with its closing chord a longest side, has at least s−1 distance labels. Every proper subchord of cyclic span r starts a decreasing chain of r lengths. Consequently a diameter cap has span at most10 with9 labels; at span10 its two near-full span9 subchords would both be D. Uniqueness excludes that. Both spans of AB are therefore at most9.

After rotating and reflecting, the ONLY possibilities are:

* h16: AB=(0,7) or(0,8);
* h17: AB=(0,8).

## Necessary full d-markings

For a diameter-inactive center P the full set lies in B(P,d). Strict convexity shows |PQ|<d whenever Q is nonextreme and distinct from P. Thus any d-neighbor of a nonextreme is A or B; the h16/h17 cases have at most4/2 nonextreme d-spokes and require at least15/17 hull d-edges, respectively.

The exhaustive marking generator applies only these necessary rules:

1. A d-edge nonincident to AB must cross AB. Otherwise the two diagonals of the resulting quadrilateral, each at most d, would have sum greater than D+d.
2. Two disjoint noncrossing d-edges require AB as one diagonal, since their diagonals must sum to more than2d.
3. Each proper span8 subchord of a D-cap is d; a proper span9 subchord would be an extra D and is forbidden.
4. An inactive–inactive d chord crosses AB. Each of its caps has no D and longest side d, hence span at most9. At span9, both near-full span8 subchords must be d.

Both generators enumerate **all** full edge sets satisfying these constraints and the15/17 lower threshold, not just maximal markings. `masks.py` uses bitsets and a clique-color bound; `independent.py` separately constructs edge sets and uses a different set-based recursion. The complete sets match, not merely counts.

## Rank certificate and the two remaining markings

The hull chord lengths have increasing ranks1 through9; D is9 and d is8. Lower ranks may be absent on the hull. The search uses only strict convex-quadrilateral diagonal-sum inequalities and ordered-anchor SSS-isometry consistency. The latter says that two matched triples with the same ordered side lengths and orientation determine one isometry, so corresponding interpoint lengths agree and matching is injective. The generic rule is recorded in [rank packet926](https://github.com/blakestone-x/math/blob/cd0337210df11a1efbe5d137525d3f919cff4ebf/Erdos-132-convex-lattice/n17-diameter-cover/h12-m10-complete-926/theorem.md); the present standalone source specializes it explicitly to9 ranks and16/17 hull sites. It does NOT use that packet's n17 counting or circle inputs.

All10 top-four gap chambers are checked. Strict diagonal inequalities permit perturbing a boundary palette into a neighboring open chamber without changing rank order/equalities; no omitted sum-equality chamber is assumed geometrically unrealizable. Each group encloses all its full masks: intersection edges force8 and edges outside the union have upper bound7. Filtering and splitting preserve every possible marking. No terminal rank enumeration or budget limit is used.

| h | D edge | Full masks | Group visits | Unresolved chamber/mask occurrences |
|---|---|---:|---:|---:|
|16|(0,7)|10,701|1,478|0|
|16|(0,8)|14,563|7,994|8|
|17|(0,8)|59|58|0|

The eight residual occurrences are precisely these two15-edge markings, each in chambers4,5,8,9 (zero-based):

```
(1,8) (1,9) (2,9) (2,10) (3,10) (3,11) (4,11) (4,12)
(5,12) (5,13) (6,13) (6,14) (7,14) (7,15) (8,15)

(0,7) (0,9) (1,9) (1,10) (2,10) (2,11) (3,11) (3,12)
(4,12) (4,13) (5,13) (5,14) (6,14) (6,15) (7,15)
```

Each contains13 inactive–inactive d-edges. They are excluded by the following direct geometric lemma.

## Midpoint-lens double-contact lemma

For a unique diameter AB, let M be its midpoint and put R²=d²−D²/4. Every inactive point P lies within distance d of both A and B. The parallelogram identity gives |P−M|²≤R². If there exists an inactive–inactive d pair, the triangle inequality implies2R≥d.

Any point at distance d from BOTH A and B is one of the two circle intersections; when distinct these intersections have separation2R. They cannot both be nonextreme, since any two nonextremes have distance strictly less than d. Therefore at most ONE nonextreme can have two d-neighbors. All remaining nonextremes have at most one. With two nonextremes there are at most3 d-spokes. Each residual marking has15 hull d-edges and therefore at most18 total d-pairs, contrary to the required19. This also handles the tangent-circle case, which has at most one common intersection from the outset.

All three nine-label hull types are excluded. Together with the8-label saturation and the inherited convex-position theorem this proves the stated high-hull result.

## Replay and scope

Run `python3 verify.py`. It regenerates all25,323 full markings, independently compares complete sets, runs the rank9 certificate, checks the exact two residual lists and chamber indices, and confirms the final population contradiction. Python3 and Node.js suffice; there are no external data or packages. This is a classical exact certificate plus a geometric lemma, not a Lean proof or unrestricted18-point theorem. Novelty beyond the stated direct corollaries and scoped computation is not asserted.
