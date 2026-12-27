# Direct constructive upper bounds for every cylinder injective chromatic classification

This note records the independent elementary upper-bound proof developed during formal verification of the already dual-audited Wehrmann–Koster Section 6 cylinder injective coloring classification. This is an alternative to invoking the established torus theorem and Brooks’ theorem, not a claim of external priority. The complete exact cylinder classification and these constructions are kernel-checked in the seven-module archive, with independent integrated replay pending at author freeze.

For n≥5 let r=n mod 5 and define, for integers 0≤j≤n,

  A(j)=j−min(r, floor((j+1)/2)).

Its increments A(j+1)−A(j) are 0 at j=0,2,…,2(r−1), and 1 otherwise. Since n≥5 and 0≤r≤4, n≥2r+1 (write n=5q+r, q≥1), so the zero steps are isolated even across the cyclic seam. Moreover A(n)=n−r is divisible by5, and A(0)=0. Thus A defines a well-defined closed cyclic word modulo 5. Color row i, column j by C(i,j)=2i+A(j) modulo 5. At an interior center, relative to its own color, the right and left horizontal neighbor colors have offsets d_j∈{0,1} and −d_{j−1}∈{0,−1}; the vertical neighbor offsets are ±2. The two horizontal offsets are different because consecutive increments cannot both vanish, and neither equals either vertical offset modulo5. The vertical offsets are distinct. All actual open-neighborhood colors are therefore pairwise distinct. At boundary rows one simply removes a vertical neighbor.

For n=3, use the following period-six row table, repeated (indices modulo 6 in the vertical extension):

| row | j=0 | j=1 | j=2 |
|---|---:|---:|---:|
|0|0|1|2|
|1|0|1|3|
|2|2|4|3|
|3|1|4|0|
|4|1|3|0|
|5|4|3|2|

Every one of its 18 positions has distinct colors on the four neighbors of its doubly periodic extension, as checked directly by ordinary kernel decide. Restrict to any number of consecutive rows. Circumference n=4 is covered by the proved four-color construction (the period p=2 is even).

For height m=2 and 3 not dividing n, its four-color upper bound can be obtained by restriction of a four-coloring of height3: p=n/gcd(n,2) is either even or p>3 in that phase (p=3 would give n=3 or6, both divisible by3). The actual path-by-cycle graph of height2 embeds in height3 by the first two rows; any common-neighbor pair in the smaller graph remains one in the larger graph. For 3 dividing n, the common row pattern j modulo3 is a three-coupon coloring, and because the actual height2 graph is cubic each neighborhood coloring is injective. Conversely any injective three-coloring is a coupon coloring and the previously proved ETD classification forces 3 dividing n.

For m≥3 the four-color iff was established by the periodic king-strip criterion. The explicit five-color construction above closes the phase in which four colors fail, without needing any external graph-coloring theorem. This proof does not concern ordinary proper colorings nor graph squares.

Exact checked Lean statements: `CylinderInjective.col5_step`, `CylinderInjective.no_adjacent_zero`, `CylinderInjective.f5_quad`, `CylinderInjective.restrict_torus_pattern`, `CylinderInjective.table3_quad`, `CylinderInjective.five_large`, `CylinderInjective.five_three`, `CylinderInjective.five_all`, `CylinderInjective.four_height2`, `CylinderInjective.height2_inj_coupon`, `CylinderInjective.height2_three`, and final `CylinderInjective.injective_chromatic_exact`. Author session45642 passed all 23 new axiom reports, no warnings/errors, combined with exact preceding source and objects. See the seven-module reproduction README for exact pins and file hashes.
