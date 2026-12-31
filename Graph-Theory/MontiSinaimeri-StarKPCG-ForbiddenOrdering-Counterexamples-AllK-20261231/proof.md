# A counterexample to the forbidden-pattern ordering test for every k≥2

Primary Angelo Monti and Blerina Sinaimeri, *On star-k-PCGs: exploring class boundaries for small k values*, Acta Informatica 62, article 17 (22 March 2025), https://doi.org/10.1007/s00236-025-00485-z, preprint arXiv:2209.11860v2, https://arxiv.org/pdf/2209.11860v2. The actual published and preprint Problem 2 asks whether, given a graph G and vertex ordering π in which no forbidden k-FP can be deduced, there must exist a k-witness whose weight order is that same π. We give an explicit negative answer for every k≥2, with 2k+2 vertices. This is a fixed-order obstruction, not a statement that these graphs fail to have some other successful order, and it does not settle the recognition complexity in Problem 3.

## Definitions and meaning of deduction

A star-k-PCG witness consists of positive (or nonnegative, with the same construction valid) real vertex weights w_i and k mutually disjoint intervals I_1,...,I_k such that distinct vertices i,j are adjacent exactly when w_i+w_j belongs to the union of those intervals. The witness's order π is a nondecreasing weight order. Source Definition 3 calls a sequence of 2k+1 vertex pairs c_1,...,c_{2k+1} a k-FP when odd pairs are edges, even pairs nonedges, and the pair sums are nondecreasing. Source Lemma 3 excludes a k-FP in every k-witness.

The test discussed in Problem 2 is whether a particular forbidden pair sequence can already be deduced from the vertex ordering, before assigning weights, as in the source's ordered vertex arguments. We formalize this as follows: for the given order 1,...,n, comparisons deducible from the ordering alone are those true for *every* sequence w_1≤...≤w_n of positive weights. For pairs (i,j) with i<j and (r,s) with r<s, the universal inequality w_i+w_j≤w_r+w_s is equivalent to i≤r and j≤s. Sufficiency is direct. For necessity, if j>s, choose weights with a very large single jump between s and j: then j contributes that jump and neither r nor s does, reversing the inequality. If i>r and j≤s, choose a large jump between r and i: then both i,j are above it and only s can be above it; this again reverses the inequality. These weights can be made strictly increasing by perturbing with a sufficiently small increasing sequence. Consequently a specific k-FP is deducible from the vertex order iff it is an odd-edge/even-nonedge alternating chain of length 2k+1 in the coordinatewise ordered triangular pair poset.

This interpretation concerns a fixed sequence of pairs, not the disjunctive assertion "for every possible set of weights there exists some (possibly different) k-FP", which is already exactly nonexistence of an interval witness and would make the source's proposed sufficient criterion tautological. Our example disproves the nontrivial order-only test of fixed forbidden sequences.

## Six-vertex counterexample for k=2

Use vertices 1<2<3<4<5<6 in the proposed order π, with edges
  12,13,14,16,26,34,35,36.
Assign artificial levels to ALL 15 pairs by the following triangular table (row i, column j, i<j):
             2  3  4  5  6
  i=1        1  1  1  2  3
  i=2           2  2  2  3
  i=3              3  3  3
  i=4                 4  4
  i=5                    4
Odd levels are edges and even levels nonedges. The table is nondecreasing along each row and each column (rows and columns ordered increasingly). Equivalently the levels are nondecreasing for every coordinatewise pair comparison: if (i,j)≤(r,s), first increase j to s and then i to r, always staying in the triangular domain. Thus any chain of pairs that alternates edge and nonedge must strictly increase levels at every step. No chain of length 5 with these alternating labels exists, because there are only the four levels 1,2,3,4. Consequently no 2-FP can be deduced from π alone.

Suppose nevertheless that positive nondecreasing weights w_1≤...≤w_6 and two intervals I_1<I_2 realize this graph in the proposed order. Here I_1<I_2 means every element of the first interval is smaller than every element of the second. Each comparable edge/nonedge/edge chain forces the two edges to lie in distinct intervals; equal adjacent pair sums of opposite status are impossible in any witness, and any nonedge between two values in a single interval is impossible by convexity of an interval.

The coordinatewise chains 12≤23≤34 and 14≤15≤16, both edge/nonedge/edge, force sums for 12 and 14 into I_1 and sums for 34 and 16 into I_2. As 34≤36 and 36 is an edge, sum 36 also lies in I_2. Nonedge 23 is between I_1 and I_2 by its chain. Nonedge 25 is likewise between I_1 and I_2 by the coordinatewise chain 12≤25≤36. Nonedge 45 lies strictly above the end of I_2, because 34≤45, 34 is in I_2, and 45 is outside the two intervals. The same conclusions hold if endpoints are open or closed, and if some like-status sums tie; only opposite-status inequalities used next must be strict.

We deduce three strict numerical inequalities:
  w_1+w_4 < w_2+w_3    (14 in I_1; 23 in the gap),
  w_3+w_6 < w_4+w_5    (36 in I_2; 45 above I_2),
  w_2+w_5 < w_1+w_6    (25 in the gap; 16 in I_2).
Rearranged, these assert
  w_4−w_3 < w_2−w_1,
  w_6−w_5 < w_4−w_3,
  w_2−w_1 < w_6−w_5,
a strict cyclic contradiction. Equivalently summing the three inequalities gives an identical expression strictly smaller than itself. Hence the prescribed order has no 2-witness, despite passing the forbidden pair sequence test.

## Extension to every k≥2

For k>2 take n=6+2(k−2)=2k+2 vertices in increasing order. Keep the six-vertex induced graph above. For each pair (i,j), i<j, whose largest index j≥7, assign level j−3. Declare it an edge iff this level is odd, or equivalently iff j is even. This gives levels 4 for j=7, 5 for j=8, ..., 2k−1 for j=2k+2. Together with the original table the level function remains coordinatewise nondecreasing: the old maximum level is 4 and all new pairs have level determined monotonically by j alone. All levels lie in 1,...,2k−1 except the existing level 4 (which is also in this range for k≥3); thus at most 2k distinct levels are used, and certainly no alternating chain of length 2k+1 can be deduced. For k=2 the original four levels already prove this separately.

Suppose now that a k-witness in this prescribed order exists. Every old pair (i,j), 1≤i<j≤6, is coordinatewise ≤ (6,7). The appended chain
  (6,7) nonedge, (6,8) edge, (6,9) nonedge, (6,10) edge, ..., (6,2k+2) edge
is coordinatewise nondecreasing, and consecutive opposite statuses force strict numerical inequalities in any witness. Its k−2 edge sums must belong to distinct intervals, since each two consecutive ones are separated by a nonedge. Each of those intervals is also disjoint from every interval containing an old edge sum, since the nonedge (6,7) lies numerically between every old edge and any appended edge. Therefore the old graph's edge sums occupy at most two of the k intervals. Removing all other intervals leaves a witness of at most two intervals for the old induced graph in the same order. One interval is already excluded by the chain 12,23,34, and two were proved impossible. Contradiction.

The construction therefore gives the negative answer to the intended fixed-order forbidden-sequence sufficiency in Problem 2 at every k≥2. It also exhibits the structural reason the test fails: the vertex order controls all universally valid comparisons of individual pair sums but cannot encode compatibility between the comparisons across different interval bands. The three cyclic gap inequalities constitute a short additive obstruction invisible to the pair-poset chain criterion.

## Scope and prior

Direct actual arXiv2209.11860v2 Definition 3, Lemmas 3–4, and concluding Problems 2–3 checked; the published Acta Informatica full page at DOI above has the same exact question. Source explicitly treats k=1 with a related known sufficiency and seeks a generalization; no k=1 novelty or counterexample claimed. General PCG (arbitrary witness tree) and k-interval-PCG recognition were established NP-complete in arXiv:2510.19763, SODA 2026; that is not the ordered star witness question or star-k recognition. Later star graph operations work arXiv:2410.16023 is adjacent. Exact targeted historical/current Monti–Sinaimeri Problem 2, star-k-PCG forbidden ordering counterexample and recognition returned the original and adjacent results, no direct answer. Own exact DOI and arXiv ID zero; raw WRS 14,045 and AIRR 5,021 title/summary terms star-k-PCG, multithreshold graph, exact DOI, pairwise compatibility graph zero. Independent final priority and cold requested. No upload/outreach.
