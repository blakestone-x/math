# Finite C9 models59 and291a admit no two strict-hull additions

**Theorem.** Let C be a diameter nine-cycle core in canonical ordered model59, or the304q²−296q+1 branch of canonical ordered model291. There are no two distinct additional points P,Q such that C∪{P,Q} has at most eight positive distances, has the same diameter as C, and consists of eleven strict extreme vertices.

This is population-free and does not assume any diameter contact or singleton-parent condition for the added points. It does not exclude all nonconvex extensions, other C9 classes, or the remaining balanced h12 branch.

## Dependencies and complete model enumeration

The ordered diameter-C9 classification is pinned at6fb1edd5fb879b4cff532349da3170b4e3c05abb, `Erdos-132-convex-lattice/n18-eight-c9-rank-1007/theorem.md`. The finite coordinate models are pinned atad460f1d05a45f2a8ed204fb45d991509afc16b6, `Erdos-132-convex-lattice/n18-eight-c9-finite-1008/finite-models.md`.

The included `sat59.py`, `sat291.py`, `finite-classes.json` are byte-for-byte copies of the exact point-extension inputs from1048 at1c9340858527c3d15c9c8a2d1de58de63e747f33, `Erdos-132-convex-lattice/n19-nine-h13-m1-complete-1048/theorem.md`. Their candidate enumeration is population-free conditional on those core models. It uses coordinates(a,b) with squared norm a²+3b² and checks the complete36-pair canonical distance word, with six distinct positive distance values.

For any added point, its distances to seven fixed core anchors have at most two values outside the core palette. If at least three are old, three old radius assignments determine the point by a linear solve followed by an original squared-radius check. If at most two are old, among at least five new distances at least three are equal, making the point the circumcenter of three anchors. All35 triples are noncollinear and all6³ old assignments are tested per triple:7560 assignments, plus circumcenters. Filtering against all nine core sites retains every possible point. No geometric inequalities are used to discard a potentially admissible extension at this stage.

Both real embeddings of each quadratic field are replayed. The exact canonical consecutive-rank differences reject the negative-square-root embedding of59 and the lower root of304q²−296q+1. The other embedding in each case satisfies all five strict rank inequalities. The polynomial in291a is irreducible and has two real roots; these exhaust its embeddings. Canonical ranks are never replaced by numerical sorting of the palette.

## Model59

The valid embedding has four possible noncore additions. All six unordered pairs have a union of exactly two new squared lengths beyond the six core lengths. However every pair includes a point whose squared distance to a core vertex exceeds the prescribed squared diameter by

    14−6√5 > 0.

Positivity follows already from14²>36·5. Thus every pair violates the diameter condition. The replay records an explicit offending pair of site indices for every case. No convexity test is needed here.

## Model291a

The valid embedding has ten possible noncore additions. Among their45 unordered pairs, the numbers of pairs introducing respectively1,3,4,5 new lengths are3,18,15,9. Thus exactly three pairs can obey the at-most-eight-distance requirement.

Each of these three pairs preserves the diameter, but both added points lie in the convex hull of the nine original points. The replay exhibits, for each added point, a triangle of three original core vertices containing it strictly. It checks signed cross products exactly in the quadratic field. Therefore neither added point can be a strict extreme vertex of the eleven-point union.

The test is collinear-safe: degenerate witness triangles are skipped; for a nondegenerate triangle the three oriented edge signs must all be nonnegative. Boundary containment would still suffice to disprove strict extremality of a distinct added point. In the actual three pairs all recorded signs are strictly positive. The proof does not infer extremality from an edge-support count that might mishandle collinear triples.

## Replay and application scope

Run `python3 verify.py` with Python3 and SymPy. Every algebraic sign must resolve exactly to negative, zero or positive; an unresolved sign raises an assertion. No floating-point approximation is used. The script freshly enumerates both conjugate models, verifies the canonical order, filters all candidate pairs by their complete length palette, and checks every surviving pair's exact diameter or triangle certificate. Fixed counts are asserted, and stable coordinate sorting makes the saved receipt reproducible.

The inherited full core classification and coordinate derivations are explicit dependencies, not rerun here. This is a classical exact certificate, not a Lean formalization.

For balanced h12 unique-diameter applications, deleting a diameter endpoint leaves eleven strict hull sites with at most eight distances. Whenever nine of those form a diameter C9 in either of these two models, this theorem excludes the two remaining sites regardless of their contact pattern. Other C9 models, notably the regular and continuous families, still require their own arguments. Consequently this packet alone asserts no newly excluded exact h12 mask and no complete h12 closure.
