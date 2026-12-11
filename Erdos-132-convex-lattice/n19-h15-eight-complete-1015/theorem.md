# Nineteen points with eight distances: exclusion of h=15

**Theorem.** A set of nineteen distinct planar points determining exactly eight positive distances, with at most one distance occurring at most nineteen times, cannot have exactly 15 strict hull vertices.

## Population and inputs

Hopf–Pannwitz makes the diameter the rare distance, so each of the seven smaller distances occurs at least twenty times. The independently verified n19 cover-six theorem (packet `n19-eight-cover`) gives diameter vertex-cover number at least six. All diameter endpoints are strict hull sites, and their graph has at most 15 edges. Search all diameter multiplicities m=6,...,15, including both cyclic and acyclic graphs. No n18 population theorem is used.

The search retains the generic strict-convex cap, crossing, ear/wedge, quadrilateral diagonal-sum, and ordered-anchor SSS rules from the prior h15 rank-eight implementation. These are size-generic necessary conditions. Cocircularity pruning is disabled: `circleOK` returns true. Every missing hull rank is allowed by the interval search.

For a fixed diameter graph let C be the computed ear/wedge upper bound on a nonextreme site's number of second-distance neighbors. Every such neighbor is diameter-active: a diameter-inactive point contains the entire set in its closed radius-d disk, whose strict convexity puts every nonextreme point strictly inside. In particular there are no nonextreme–nonextreme d-pairs. With 19−15 nonextremes, at least 20−(19−15)C d-pairs must lie on the hull. This replaces the old n18 count; no old mask list is reused.

The only population changes to the prior complete source are (i) replacing the cover≤4 rejection with a recursive exact cover≤5 decision, and (ii) replacing 19−(18−h)C with 20−(19−h)C. The cover decision branches on the two endpoints of any remaining edge; every cover must choose one, so this is exact. The independent Python generator checks all five-element vertex subsets instead. Native array sizes and all cyclic indices use h=15, not a different hull size.

## Exhaustion and residual geometry

The fresh complete first-pass census has 3,946 diameter types, 155,247 full d-markings, and 27,312 grouped visits. Pure JavaScript and native first-pass output agree byte-for-byte for every m. There are 10 unresolved first-pass rows; these are NOT counted as exclusions. Each is then completely replayed in all ten top-gap chambers, with 244 total terminal visits and 15 distinct-within-row rank words. Pure/native terminal JSON receipts agree exactly. No exhausted search budget is accepted as proof.

Exact word checks derive cyclic quadrilaterals from equal diagonals and an equal opposite-side pair (the isosceles-trapezoid/SSS criterion), then merge circles sharing at least three distinct hull vertices. Nine of the ten terminal rows each have one word forcing all fifteen hull vertices onto one circle. The last row is a connected 2-regular diameter graph on all fifteen vertices, hence C15. The inherited C15 regularity theorem is explicitly population-free and applies to any such cycle with at most eight distances. It also makes this hull circular.

## Population-free saturation

For h≥14 cocircular points with at most eight distances, their angular difference set has at most seventeen elements. Kneser's theorem for its stabilizer H gives |S−S|≥2h−|H|, so |H|≥2h−17≥11. As S−S is a union of H-cosets of size at most17, it must be H itself. Consequently S lies in a regular polygon of order h through17.

The inherited exact modular saturation calculation is rerun here (`saturation.py`). For orders14 and15, fourteen selected sites use seven old distances; five anchors force either three assigned old distances or three equal new distances, yielding a Cramer candidate or the common center. For orders16 and17 the selected sites already use all eight distances; three anchors suffice. Every old value and zero is separated in the selected finite field, and all selected anchor determinants are nonzero. Thus actual candidates belong to the cyclotomic field and admit valid reduction. Removing a residue of a polygon vertex is safe: its three old distances lift uniquely, and the two Cramer equations identify that very vertex. The center cannot occur through three old assignments because its radius is not old. The omitted R15 vertex cannot arise through an equal-radius triple; this is checked explicitly. Repeated reduction residues therefore cannot hide additional actual points.

The only possible additions are omitted polygon vertices and, for orders14/15, possibly the center. For a complete R15 the separate population-free saturation in the C15 packet gives the same bound. Thus at most17 sites are available, fewer than19. This excludes every residual and proves the theorem.

## Replay and scope

`verify.py` restores the hash-checked terminal receipts and runs pure searches, compares saved first-pass receipts, checks all pure terminal receipts, reconstructs circle implications, replays saturation, and checks the independently generated input denominator ledger. The prior generic geometric rules, the n19 cover-six theorem, classical Kneser theorem, and population-free C15 regularity/saturation are explicit dependencies, not re-proved foundational results. No general n19 closure, Lean formalization, or unrestricted Erdős #132 solution is claimed.
