# Nineteen points, nine distances, seventeen hull vertices: four-diameter case excluded

**Theorem.** No nineteen-point Erdős–Pach counterexample with exactly nine positive distances and seventeen strict hull vertices has exactly four diameter pairs.

This packet is distinct from the completed one-through-three-diameter packet. Combined, their conclusions require at least five diameter pairs in this h=17 branch. Higher multiplicities are not asserted excluded here.

## Census and nonextreme count

Use the same generic rank-nine cap-descent and ear/wedge framework as the separate m_D≤3 packet. Diameter chords on seventeen hull vertices have cyclic step at least seven; a step-seven chord forces its two adjacent longer diameter chords. Disjoint diameters cross. Enumerate all four-edge graphs satisfying these necessary conditions and quotient by the full dihedral action. Independent Python and JavaScript generators give exactly91 graphs and match their per-site ear/wedge bounds C orbit-by-orbit. No diameter-cover, diameter-degree, forest or n18 population theorem is used.

There are two nonextreme points. A second-distance d-pair cannot join two nonextremes, and each nonextreme has at most C d-neighbors. These are all diameter-active hull sites, because the radius-d disk of any diameter-inactive center contains the whole set and strictly contains every nonextreme point. Thus at least20−2C d-pairs lie on the hull. Every nondiameter length has multiplicity at least20 by the counterexample hypothesis and Hopf–Pannwitz.

## Direct rank search, without enumerating d-masks

There are136 hull chord variables with ordered distance ranks1,...,9. The four diameter edges are fixed at9, every other upper bound is8. In each oriented diameter cap, every proper span-eight subchord has lower bound8 and every proper span-nine subchord has lower bound9. A lower bound exceeding an upper bound is a contradiction. This initializes all cap implications without assuming which remaining chords have rank8.

The exact engine repeatedly propagates strict quadrilateral diagonal sums in each of the ten top-four-gap chambers, and ordered-anchor SSS identifications. Unused global ranks on the hull are permitted. Chamber-wall completeness follows because all required inequalities are strict and admit a sufficiently small order-preserving perturbation into an open chamber; this is a necessary-condition device only.

After propagation, let Q be the set of chord variables whose current interval contains rank8. If |Q|<20−2C, the required second-distance multiplicity is impossible. If equality holds, every member of Q is forced to rank8. Otherwise the interval search continues, branching over every integer value of a non-singleton interval. At a fully assigned word not excluded by these checks, the engine reports unresolved rather than rejecting it.

## Precise circle-pruning dependency

This search also uses the separately proved theorem `n19-circle17`: a nineteen-point counterexample with at most nine distances cannot contain seventeen cocircular sites. This is a statement about counterexamples at nineteen points, NOT a claim that circular geometry itself is impossible.

Whenever a strict convex quadrilateral has known equal diagonals and a known equal pair of opposite sides, the SSS/isometry argument makes it an isosceles trapezoid, hence cyclic. The engine records its four sites as a circle block. Two blocks sharing three distinct hull vertices lie on the same circle, because strict hull vertices have no collinear triple. It repeatedly merges such blocks. Only when a block contains all seventeen hull sites does it apply the nineteen-point counterexample circle theorem and close that branch. No partial block or smaller circular subset is rejected.

## Exhaustion and budgets

The first exact pass gives each graph/chamber200 node visits. A budget hit is explicitly unresolved, never a proof. Eighty-four graphs close in all ten chambers. The remaining seven are rerun with20,000 nodes per chamber; all close completely, with no final unresolved chamber. The largest aggregate retry across a graph's ten chambers is6,878 visits, so every individual chamber is below the budget.

A second full pass on all91 graphs reverses the rank-value traversal, preserving the same sound propagation. Its exact receipts are saved separately. Both complete traversals close all910 graph/chamber cases. The reverse traversal is a search-order cross-check, not an independent implementation of the geometry rules. Independent implementation is provided for the diameter census and all ear/wedge caps.

No d-mask list is generated, and no floating-point feasibility test is used. Disk use is bounded by91 tiny graph inputs and small receipts. This removes the large explicit-marking expansion used in earlier low-diameter work.

## Replay

Run `python3 verify.py`. It regenerates the91 graphs in a temporary directory, independently cross-checks the census and caps, reproduces the initial pass, every necessary retry, and the alternate full pass, and verifies every final unresolved list is empty. Temporary files are cleaned automatically.

The explicit dependencies are generic strict-convex cap/ear/wedge/SSS geometry and the nineteen-point seventeen-circle exclusion. The n19 exactly-eight cover-six theorem is not used. Cases m_D≥5 remain separate.
