# Independent scope-only referee, 2199

**PASS** for theorem.md SHA-256 35bd353d85de4340a40aa34e16ff03ece6af737db19cdc122cb0d00374e51411. This nonauthor review checks the cited antecedents as published results and their interfaces, not a new review of every underlying proof. It makes no publication, priority, external review, or full-conjecture assertion.

1. Nonisolated vertices of a finite Euclidean diameter graph are strictly exposed using their mates' disks. Any two independent diameter edges cross in their relative interiors since opposite sides of a strict convex quadrilateral have sum strictly less than its diagonals. Shared endpoints give no overlap. Thus we have an actual straight-line thrackle after deleting isolates. If a drawing convention excludes triple crossings, a generic small perturbation of strictly convex positions preserves the cyclic order and all pairwise crossings; the abstract graph is unaffected. I checked Woodall (1971), Theorem 2 as explicitly stated in the proof of Theorem 10, Cambie et al., https://arxiv.org/html/2603.07088v1 : the disjoint union of caterpillars / odd cycle with extra leaves classification precedes their maximizer-only connectedness step. The candidate uses just that classification, not a false connectedness assumption on forests. Restored isolates do not change any diameter incidences.
2. I read the seven linked theorem statements at blakestone-x/math commit fd85bbe21f8afb0ea839666fd9ea68dcb51cf4de. Each relative link resolves to its intended file. Git blobs:
- all-simple-odd-diameter-cycles-2173/theorem.md : 9bb5cea90df68b2e1f2d7be498afe2ce0ef4cbed
- equilateral-diameter-triangle-classification-1985/theorem.md : ce90abc7c2773fb547779a760ebe45d35280d52d
- pentagonal-diameter-cores-with-pendants-2190/theorem.md : 28ea613efff151fa7b3630b52381bd0c9ecc3cb1
- seven-nine-diameter-cycles-with-pendants-2187/theorem.md : 744a32c4075aae0090d523f3d0f0203b67781f8f
- eleven-diameter-cycle-with-pendants-2184/theorem.md : d56e998f798baae92950253016dee28ae0937437
- large-odd-diameter-cycles-with-pendants-2176/theorem.md : a9551b6cb211fe68f55a777ee8fd49136f205ac8
- all-high-deficit-diameter-forests-2160/theorem.md : 0ef68ddde48cb0b164da68a24ec20d1bef4168c3

The pure cycle is 2173 for every odd h≥3; all leaf cases are exhausted by 1985 (h=3), 2190 (h=5), 2187 (h=7 or 9), 2184 (h=11), 2176 (all odd h≥13). These include arbitrary isolates. The published 2190 theorem matches the independently signed exact bytes. In its rich case, μ₂≥n+1 and μ₂+μ₃≤2n+1 give μ₃≤n, not necessarily ≤n−1. For 2184/2176 the conditional minimum witness need only differ from the diameter, not be at a specified rank. Each cyclic graph has exactly one diameter edge per nonisolated vertex in the total count.
3. Erdős–Fishburn, Maximum planar sets that determine k distances, Discrete Mathematics 160 (1996), 115–125, Theorem 1 p.116, https://doi.org/10.1016/0012-365X(95)00153-N (proof text checked via https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf#page=2): g(2)=5 and the five-point maximizer is uniquely the regular pentagon up to similarity. One-distance planar sets have at most three points. Thus n≥6 permits three distinct ranks, including all leaf cases with h≥5. At n=5 a two-distance set has cyclic, not forest, diameter graph; 1985 handles triangles without requiring three ranks.
4. Public 2160 includes every n≥5 forest with at least three realized distances, units among isolates permitted, and δ≥p including equality. Multiplying the complementary strict inequality δ<p by b²>0 gives D²−b²>b²−c². No other class has been excluded by this synthesis.

Signed as an internal mathematical scope and reference check, 2026-12-13.
