# Exact geometry on the cubic four-sum radius guards

**Scope.** Consider a planar 17-point set with at most eight distances, no five collinear points, and four collinear anchors with successive gaps \(a,b,a\). Put \(t=b/a\). This verifier covers the genuinely nongeneric full-rank branch with four independent sum rows at a cubic \(t\), apart from the already excluded low-color exceptions. It is not a search among arbitrary four collinear anchors.

## Canonical four-dimensional adjusted-sum spaces

Use the notation and low-color exclusions in the [independent-sum lemma](symmetric-sum-row-degree12.md). Write \(K=2V+e_{t^2}-e_{(t+2)^2}\) for an adjusted sum row, where the coefficient vector \(V\) has a \(+1\) on the two outer radius slots and \(-1\) on the two inner slots. Positions refer to palette labels, so repeated slots add their coefficients. Every \(K\) vanishes on the actual squared-color vector and has coordinate sum zero.

The full vectors \(K\) have the same rank as their projections to the four unknown colors at a cubic \(t\). A rational dependence among their projections leaves a known-color polynomial of degree at most two, hence the polynomial vanishes identically. The known colors have no nonzero rational coefficient relation of coefficient sum zero: their two independent nonconstant coefficients and their constant coefficient, together with coefficient sum, separate the four labels. Thus every dependence among projections lifts to the full adjusted rows.

For either order of the four known colors, enumerate the 70 interleavings with the four distinct unknown colors. Use the right-half radius patterns, ordered-gap obstructions and orbit bounds of the [quartic radius proof](symmetric-four-degree3.md). A noncentral profile has at most four slots by the two independent sign/reflection choices; all centered profiles together contain at most four points because there are no five collinear. A 13-point off-line completion therefore contains at least three noncentral profile types.

Group eligible adjusted rows by nonzero proportional direction, and put all directions supporting any noncentral profile before center-only directions. In a fixed candidate four-space, take the first independent directions in this order. Its canonical first three directions span a three-space supporting at least three noncentral types. If the noncentral directions have rank at least three, those first three directions are themselves noncentral. If their rank is at most two, all noncentral directions of the four-space lie in its canonical three-space.

The three-space enumeration uses two projective quotients as in the quartic checker. From each retained three-space group all remaining directions by their projective image modulo it. Every group supplies one four-space; reject groups whose earliest original direction would precede the canonical third direction or whose total profile capacity falls short of 13. This preserves the actual four-space and all its profiles, even if the enumeration retains additional spurious four-spaces. The modular quotient operations only compare spans of at most five raw vectors. Each raw entry has magnitude at most 5, so every relevant nonzero integer minor has absolute value at most \(5!\,5^5=375000<524287\); the prime \(524287\) preserves those ranks and all incidence/grouping decisions. No real sign or positivity condition is transferred through this prime.

## Exact cubic guards

Four independent variable sum equations have constant nonzero determinant and old-color right sides of degree at most two, so their palette numerators have degree at most two. A fourth row appended to a three-space's Cramer pencil \(Y+Vz\) yields the same palette directly by solving the fourth sum for \(z\); a zero \(z\) coefficient is rejected because this does not give variable rank four.

All compatible sum equations hold identically on this palette. For each allowed profile, its remaining difference residual has degree at most three. If it is not zero identically and vanishes at a cubic \(t\), its primitive normalization is the irreducible minimal polynomial. Accumulate the support of each such cubic together with the generic profiles. Test irreducibility by the rational-root theorem, exact necessary real-order signs for the palette gaps, and a necessary real-root sign condition for the cubic in the relevant side interval. These discard only impossible branches. The retained cubic roots are necessary radius guards, not feasible points or configurations.

All integer arithmetic in the small-coefficient polynomial projection is exact. The \(3\times3\) variable and direction determinants are bounded by \(6\cdot2^3=48\), and each pencil numerator coefficient is bounded by \(6\cdot2^2\cdot40=960\). The implementation evaluates the unhalved adjusted fourth row, so solving it with the pencil gives denominator at most \(48\cdot384\) in magnitude and numerator coefficients at most \(384\cdot960+48\cdot7872=746496\). The difference-residual and fractional-linear interval-test coefficients fit signed 64-bit integers. Evaluation of the rational-root equation uses signed 128-bit intermediates; the coefficient and candidate numerator/denominator bounds are each less than six million, so the absolute terms and their sum fit.

Finally pass each cubic to the [exact origin-aware algebraic geometry checker](symmetric-cubic-three-sum-fibers.md) together with its palette and all candidate radius tuples in its originating space. The checker isolates every real root on the tested side, restores and checks the real metric data, and searches for the required 13-clique. Neither a matching cubic nor order/height compatibility constitutes a feasible configuration.

## Results and replay

| Side | Candidate extensions | Variable rank four | Origin records | Cubic factors with a root on the tested side | Distinct root-and-origin tests | Palette order fails | Too few positive-height slots | No 13-clique |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Above 1 | 77,015,665 | 57,841,302 | 1,806 | 126 | 1,934 | 1,633 | 30 | 271 |
| Below 1 | 101,099,565 | 76,337,190 | 578 | 57 | 625 | 306 | 36 | 283 |

There are 1,959 and 625 supported origin-factor records before exact root isolation on the two sides. Some cubics have more than one relevant real root; some entire records have none. There are also 20 duplicate upper-side root-and-origin keys. These differences explain why the table's three measures of work do not agree. No examined root produces a 13-clique.

Replay with a C++17 compiler supporting signed 128-bit integers and Python with SymPy:

```sh
set -o pipefail
g++ -std=c++17 -O3 verify_symmetric_cubic_four_sum_projection.cpp -o /tmp/e132-cubic-four-sum
/tmp/e132-cubic-four-sum | python verify_symmetric_cubic_four_sum_fibers.py
```

The default run covers all 140 interleavings and the Python checker requires both terminal summaries. An optional command-line tuple `side first last` runs just a one-based inclusive subset of one side for profiling or independent checks; such a partial run must not be mistaken for the full certificate.
