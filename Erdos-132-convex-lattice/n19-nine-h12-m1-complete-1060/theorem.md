# Complete balanced h12 unique-diameter exclusion

**Theorem.** There is no nineteen-point exactly-nine-distance counterexample with twelve strict hull vertices and a unique diameter joining cyclic hull positions0 and6. A counterexample here means all eight nondiameter lengths occur on at least20 unordered pairs. This is the balanced unique-diameter sector, not an exclusion of multiple-diameter h12 configurations.

## Scope and full necessary mask census

The population-free unique-diameter midpoint-disk argument gives every nonextreme site at most one second-distance neighbor: a common d-neighbor of both diameter endpoints would be a strict extreme point. With seven nonextremes, at most seven d-pairs lie off the hull; at least13 lie on it. The generator and exact full-mask conditions are inherited from1043 at50acbfbf42b788b7c373fa4258a0931eb25fcdfd, `../n19-nine-h12-m1-steps34-1043/theorem.md`. All full masks of size at least13 are included, not just maximal masks. For diameter06 the fresh count is767.

The unchanged grouped engine processes every mask in each of the ten top-four-gap chambers. Its exact strict-diagonal, ordered-anchor SSS and original circle rules take5650 group visits, leaving1780 mask/chamber rows and408 distinct terminal masks. This is a fresh full raw-to-terminal computation, not an inference from an exploratory cutoff list.

## Thirty-two analytic terminal masks

`c9-cases.json` supplies thirty exact full masks. Deleting one diameter endpoint leaves eleven strict hull sites with at most eight distances and a diameter C9. They are excluded by the population-free strict-C9 size≤10 theorem, pinned at90381e2ae5ea033bc0e41b9614c964284d0fbe79, [`../n19-nine-h12-m1-c9-complete-1058/theorem.md`](../n19-nine-h12-m1-c9-complete-1058/theorem.md). That theorem includes regular, finite and continuous core cases and does not assume a contact pattern for the two additional sites.

`c11-cases.json` supplies two further, disjoint exact full masks. Deleting the indicated endpoint leaves eleven strict hull sites with at most eight distances and a diameter C11. The population-free C11 regularity theorem1006 forces these eleven sites onto one circle; the n19 exactly-nine circle cap9 excludes them. The C11 theorem is pinned in immutable treeb43c10571132b56bee1bfb4ba75b43a527375414, `../n18-eight-c11-1006/theorem.md`. Only its rank-only regularity statement is used, not any n18 population argument or extension theorem. Circle cap9 is pinned atc0c62c26449a55f7cdfccd157c848d67cd617e17, `../n19-nine-circle10-1022/theorem.md`.

Every analytic mask is matched literally to the fresh767-census and to one of the408 grouped terminals. The supplied verifier checks deletions, exact cycle edges, convex cyclic order, and disjointness. Thus32 distinct terminals are analytically excluded.

## Exact rank completion of the other376 terminals

Every other grouped terminal is replayed with all ten chambers, even if only some appeared in the grouped residual list. Ranks are D=9,d=8,all other pairs≤7; unused lower ranks are allowed. The source outside `circle(L,H)` is byte-identical to the audited n12 terminal engine, included as `base-rank-terminal.cjs`. The verifier checks that equality literally.

The strengthened circle predicate uses only exact necessary facts: three fixed equal-radius neighbors of a site seed a circle (not including their center); blocks sharing three distinct hull sites merge; a site on a circle cannot have three other circle sites at the same positive distance; three equidistant block sites determine their unique circumcenter; distinct certified centers, or a center with two different radii for the same circle, are impossible. All hull triples are noncollinear. Blocks of size at least ten violate the explicitly scoped n19 circle cap9. These are the independently audited C5-pilot rules, copied unchanged.

All3760 terminal/chamber searches finish under the fixed20000-node budget per chamber, with no open branch. The complete receipts are `rank.txt` and `reverse.txt`; reversing rank-value traversal is a robustness check with the same proof rules, not a second independent implementation. A budget exit or complete unresolved rank word would remain open and would fail verification. No budget was increased to obtain this result.

## Portable replay and boundary

Run `python3 verify.py` with Python3 and Node. It regenerates the767 masks; verifies all32 analytic witnesses; freshly runs the full grouped search; compares every residual row and the complete raw-to-terminal coverage ledger; regenerates all376 nonanalytic input files in a temporary directory; and freshly runs both exhaustive rank traversals, requiring exact receipt equality,3760 closed chambers and zero opens each.

`coverage.json` is the complete408-row crosswalk, with raw indices, full masks and explicit analytic flags. Neither old terminal numbering nor the exploratory initial-cutoff list is needed to prove completeness. The linked classification/analytic source proofs are explicit dependencies, not rerun by this wrapper. This is a classical exact proof, not Lean formalization. The complete unique-diameter h12 conclusion is indexed separately in `scope-index.md`.

GitHub transport: the five large exact ledgers are chunked gzip/base64 text. The published verifier reconstructs each ledger with the original SHA-256, uses the original replay comparisons, and explicitly checks the total terminal visit count. The unmodified wrapper and source hashes are preserved as source-verify.py and source-manifest.json.
