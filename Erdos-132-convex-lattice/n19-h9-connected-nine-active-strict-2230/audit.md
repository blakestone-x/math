# Internal audit: connected strict-gap tree on nine active hull vertices (2230)

**PASS on the exact four files listed below.** I previously audited the separate high-occupancy result 2226 and did not author this extension. This is internal mathematical and computational review, not external peer review, formal verification or a claim of originality.

## Hypotheses and preliminary geometry

I compared the public 2226 theorem with its audited text and checked the invoked parts of 2218, 2106 and the local hinge identity. The retained list is a geometric tool only; original ranks, counts and leaves are preserved in the ledger. The seven centers, occupied-turn rigidity, single short level, diameter cap and no-common-mate comparison are used with their strict-gap hypotheses. The 2226 bound applies to nonvertex doubles, here exactly the occupied transitions among the ten isolates.

I rederived the turn-product bound from logarithmic concavity and checked the extra fan split at r=7, including the singleton term and the cross terms of the five-turn expression. The sharper scale gives m<.1962. The support-transfer calculation excludes a nonmate by the gap between the two angle bounds at the attached site. The shared-mate chord estimate is now strict at m rather than w. For two adjacent supported sites the weighted height deficit on the line through the diameter midpoint has the stated two terms; the case of zero total horizontal displacement would force coincidence. This legitimately invokes the cap for a convex combination of inactive sites.

In the graph on B, the inward normal at a degree-three vertex and outward normal at its middle neighbor would differ in angle by at most 60 degrees, incompatible with their distance bound after negating one. On a minimum cycle, no chords can cross. Normal turns are bounded first by the adjacent exterior cones and then by the support separation, so the large wrap alternative is impossible. Repeated support letters form cyclic blocks. Integrating absolute projected lengths over a half-circle gives the required perimeter upper bound even with repetitions, below the strict lower bound for at most eleven sites.

## Saturated contacts and attachments

* For a supported neighbor, projection onto the unit difference of two minimum rays is at least m/2. This gives the stated margin on the angular bisectors. A mixed normal has length D, not one: the two mixed directions use the bound (D+3m)/D, while mixed versus pure uses (1−6Dm−9m²)/(2D). The latter decreases in D and m on the specified interval. At a mixed site the normal lift cannot wrap: a direction opposite zero would already violate the strict two-angle bound. Only the first ray on either side can be supported. At a pure saturated site the other inactive ray is in the complementary gap; otherwise the short arc of normals traverses two complete cells. The extreme normals straddle the midpoint of the supported-ray span by at least 30 degrees plus the bisector margin on each side.
* I checked the three neighbor contradictions separately. Opposing reverse-ray cones force an angle above 100 degrees for two mixed normals. In the mixed/pure case 79+40 is strictly below 120. For two pure clusters the unwrapped common span is shorter than both 124 degrees and 120 degrees plus twice the margin. The same midpoint direction cannot make obtuse angles with both directions of an edge. This pays the internal I edges for i≤2 and, with a strict vertex paying its incident edges, the stated local i=3 alternative.
* Without a common mate, both Ptolemy products use distinct endpoints and both support separations are at most one by the one-step cap. In the equal-sign rotation comparison the second normal gap has exactly the two forms given. Addition contradicts the bound on the first gap. For subtraction the squared-distance difference costs at most 4m sin ζ in its cross term, leaving strictly more than sin² ζ. This violates the second Ptolemy bound.
* At a common mate U the sine law gives D sin κ=m sin ζ. The bound on the half-angle uses h≥D−m and the factor (1+m−D)(D−m−m²)≥0. If both pivots are nonleaves their two outward mates are distinct and all three stated cross distances are at most one by acyclicity. Projection along the pivot chord gives a separation exceeding one already using .80(√7−1)/2+√3/4. Hence the other pivot must be a leaf. Its attachment can only use support U, and only one position at chord m from the seam is available on the clipped short arc.

## Ledger and terminal cases

The slots count incidences, not distinct attachment sites. A terminal fan supplies only the nonleaf on its inner side, and an interior split at most its two nonleaf neighbors. Active minimum edges can only run between consecutive siblings, giving ε+v≤u. Counting the two ends at each seam yields the displayed inequality, with equality forcing two distinct seam neighbors at each unattached site. In particular an ordinary double is unattached, since its supports cannot share a diameter mate.

I checked both terminal tests. Equal marked adjacent turns give z²=D(D−1), incompatible with the used-slot bound at separation at least z. At a bisected split the matching forces one common neighbor, and the bisector puts it at one of the two forbidden radial distances from the leaf. The seven-letter case uses P₂P₆ as an ordinary **mark**, not as one of the ordinary double transitions. Its two-step vector decomposition gives 1=2z cos((λ+ρ)/2). Combining with the marked interior hinge gives the terminal subturn chord p; this is the minimum separation from the nonleaf to any leaf in that fan. The two resulting bounds z>.82 and z<.68 contradict one another.

The author checker reproduced its stdout byte for byte. Independently I enumerated from the original minimum and unit multiplicity bounds, obtaining the same 14 coarse profiles. Expanding all pruned-leaf distributions, ordinary-transition choices and selected-turn subsets generated 740 labeled cases. Applying, in order, the ordinary test, center bound, four-run obstruction and available-slot count leaves 86; 14 are bisected splits, 40 use alternation, two use the equal terminal test and 30 use terminal geometry. I also checked the critical normal and shared-mate scalar bounds with rational Taylor estimates. None of these counts asserts realizability.

Scope: the nineteen-site, nine-length strict-gap case with a single tree on all nine strict hull vertices. The result does not settle eight active vertices, arbitrary diameter forests, or the full conjecture.

SHA-256, UTF-8 including final LF:

- mixed.md: 7ba00b3c9a2abfeacaca7725e61bf4166fc91e1ab65dc15d60800a3ebd30ab17
- theorem.md: 4f6f38d39b748810f330be1947bc9977b68ec530267430a6ac4f1ff1e83591c5
- verify.py: 5785e7eb9a994a5023fb1f4e617c0094abaad775c0c56e66b187711dca0e513e
- replay.txt: 758475dd99afa1211e7df4982c2cf70fe3945b0fa74cd7e19aa281e7ddae8d0b
- Concatenated in the above order: c8d653163dad447366aa232bd44b046228442bac11edafef2402bcc8a4e6877a
- Alphabetical concatenation: 017c2c844e407d93dd4cd951aaf1855ab4202e2885bac85441145f662756d027
