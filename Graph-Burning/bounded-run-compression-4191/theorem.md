# Bounded-run certificates for arithmetic-progression packing

**Theorem.** Start with \(m\) ordered terms of one arithmetic progression with integer starting term and common difference. Delete \(h\) positions. Color each surviving position with one of \(d\ge1\) colors. Prescribe both the size and the sum of the progression terms for each color, and suppose these statistics are feasible. Then the lexicographically smallest feasible color word on the surviving positions is a union of at most
\[
   d\bigl(h+1+3d(d-1)\bigr)
\]
nonempty monochromatic intervals of original positions. A hole always breaks an interval. Empty inputs have no intervals.

This is an exact certificate theorem for arbitrary shifts, counts, and target sums. In particular, it applies to the shifted odd capacities left by any number of zero-weight isolates in ordinary Graph Burning. It does not prove fixed-parameter tractability.

## 1. Balanced adjacent transpositions

Label the colors \(1,\ldots,d\) and order the words lexicographically by the smallest surviving position on which they differ. Fix the lexicographically smallest word realizing the given statistics. An edge occurrence is a pair of physically consecutive surviving positions with different colors, directed from its left color to its right color. Swapping the colors in an occurrence \(u\to v\) keeps all counts and adds one common difference to the total of \(u\), subtracting it from the total of \(v\). Consequently, disjoint occurrence swaps whose directed colors form a cycle preserve all prescribed statistics.

For an original index \(i\), the future transition digraph \(D_i\) has the colors as vertices, with arc \(u\to v\) if at least three occurrences of that ordered pair have left index strictly greater than \(i\). Suppose a descent \(u\to v\), with \(u>v\), occurs at index \(i\). If \(D_i\) has a directed path from \(v\) back to \(u\), take a simple such path. We can choose disjoint future occurrences of the path arcs in path order, avoiding the original descending occurrence. To see this, on a simple path a new arc can share colors with at most its predecessor among earlier path arcs. It can also share a color with the original descending arc. For two directed arcs sharing exactly one color, a specified occurrence of one rules out at most one occurrence of the other by sharing the position of that color; along the ordered line the other arc has a specified side for its shared color. Hence at most two candidate occurrences are forbidden. In the special case of a return path of length one, the reversed arc shares both colors with the original, but at most one future occurrence can overlap because its left index must be strictly greater than \(i\). Thus three candidates always suffice. The path order here is merely the order in which occurrences are chosen, not an assumption on their positions.

Swap the original descent and these occurrences. The color statistics do not change. The first changed color is the one at \(i\); it decreases from \(u\) to \(v\), which contradicts lexicographic minimality. Thus a descent with a future return path is impossible.

## 2. Count the intervals

For each ordered distinct-color pair cut between the positions of its last three occurrences, or at all its occurrences if there are fewer than three. Also separate the pieces at every hole. The total number of nonempty resulting blocks of positions is at most \(h+1+3d(d-1)\).

Within any one resulting block, \(D_i\) is constant for the left indices \(i\) of internal adjacencies. In fact, as the scan passes an index \(i\), an arc can leave \(D_i\) only at the left index of its third-from-last occurrence, which was cut. Every different-color internal adjacency is an arc of this constant digraph: it is not among its own last three occurrences, so it has three or more strictly later occurrences. Ignore the equal-color steps. The resulting color walk traverses strongly connected components in the condensation digraph, and cannot return to one after leaving it. Inside a single component every transition must ascend, since a descent there has a return path in \(D_i\). Thus within a block each color occurs in at most one run, and there are at most \(d\) runs. Summing gives the bound. Notice that the cut rule depends only on the ordered word, not on the progression weights or target sizes.

For two colors one can alternatively bound each hole-free block by five runs: after its first descent any later ascent must overlap it, or the two reversed swaps would preserve the statistics and improve the word. After that possible overlapping ascent at most one further descent occurs. The five-run example \(01010\) is lexicographically minimum for three zeroes with position sum \(9\) on \([1,5]\). In general at least \(2d-1\) runs can be necessary with no holes: on \([1,2d]\), require each color to have size two and sum \(2d+1\), forcing the reflected pairs. Only the central pair lies in a single run.

## 3. Exact numerical and graph encodings

For gap cover, use one color per gap and one extra color for unused capacities. Any feasible cover fixes the counts and totals of all colors, so the theorem yields a feasible bounded-run cover of the same demands. Conversely any such cover is a valid gap packing. For a fixed hole list, guess the ordered run colors and how the run boundaries interleave with the holes. In Graph Burning the marked radii creating these holes may themselves be variables; their strict ordering is already among the marked-geometry branches. Write \(x_j\) for run endpoints. For shifted odd capacities the mass of a run of relative indices \(u+1,\ldots,v\) is
\[
  v(2t+v)-u(2t+u) .
\]
For a general progression whose \(i\)-th term is \(a+(i-1)s\), twice the mass is
\[
  2a(v-u)+s\bigl(v(v-1)-u(u-1)\bigr).
\]
Run endpoints and holes are interleaved by linear constraints; at each hole one can use a singleton piece with a reserved hole label and no contribution to a demand. Guessing positive lengths or omitting runs covers empty pieces. The sum of the run masses assigned to each gap must meet its demand; those demands are affine in marked positions and radii in the [maximum-leaf compiler](../max-leaf-fpt-4182/theorem.md). This gives an exact bounded-dimensional integer **quadratic** formulation for all shifted cases, independent of the scale of the shifts, capacities and gap sizes. Run endpoint certificates use \(O(d(h+1+d^2)\log(m+1))\) bits besides the input. The quadratic constraints need not be convex. Lenstra's linear integer programming theorem does not apply, and this formulation alone proves neither an FPT algorithm nor a small-bit numerical kernel.

## Prior art and reproduction

[Hsiao–Liu–Wang, Partition of a Set of Integers into Subsets with Prescribed Sums](https://projecteuclid.org/journals/taiwanese-journal-of-mathematics/volume-9/issue-4/PARTITION-OF-A-SET-OF-INTEGERS-INTO-SUBSETS-WITH-PRESCRIBED/10.11650/twjm/1500407887.full) study prescribed sums for initial intervals. [Constant Sum Partition of \(\{1,\ldots,n\}\) Into Subsets With Prescribed Orders](https://arxiv.org/abs/2312.00089) treats prescribed cardinalities in the equal-sum setting. Their problem formulations supply context, not the bounded-run reduction proved here. A targeted literature search using prescribed sums/cardinalities, interval runs, and discrete necklace splitting did not identify an equivalent run normal form; no priority or novelty beyond that search is asserted.

Run the companion checker for exact small lexicographic classes and deterministic longer instances via explicit descent-cycle transpositions. These are checks, not proof dependencies.


**Independent internal audit and replay.** A separate referee checked the three-copy non-overlap argument, constant transition digraph and component order, the sharp binary example, the reflected-pair lower-bound family and exact quadratic compilation. The checker reproduced 241,688 words, 147,615 lex minima, 33,808 balanced swaps and 100 lower-bound instances. No external peer review.
