# Separating partitions whose largest part has ten or eleven sites

For a finite set of \(n\) distinct planar sites, a realized length is **rare** if it occurs on at most \(n\) unordered pairs. A **separating** partition has at least two nonempty parts, at least one nonsingleton part, and disjoint palettes of realized within-part and across-part lengths. The parts need not be geometrically separated.

**Theorem.** At any order, if a separating partition has largest part size ten or eleven, the set has two distinct rare lengths.

The assertion concerns these two largest-part sizes only. It is not a proof for nonseparating sets, nor an unrestricted result at any ambient order.

## 1. Pair budgets

Suppose there are fewer than two rare lengths. The [diameter-forest theorem 2199][forest] makes the global diameter \(D\) rare, and every other length then has at least \(n+1\) pairs. If \(D\) occurred only across parts, the largest within-part length would be distinct from \(D\) and a diameter in every part where it occurs. The planar diameter bound (also from [2199, §1][forest]) would make it rare, contradiction. Thus \(D\) is internal. Each within-part length contributes its whole multiplicity internally, by separation.

Let \(u\) be the largest part size and \(M\) the number of within-part pairs. Then \(M\le (u-1)n/2\le5n\). Since a set of more than nine sites requires at least five lengths by Erdős–Fishburn (see [2540, §1][middle]), there are exactly five internal lengths: six would require at least \(1+5(n+1)>5n\) pairs. Every largest part realizes all five, including the global \(D\).

For \(u=10\), the four non-diameter internal lengths jointly require more than \(4n\) pairs. A part of size \(v\le9\) contributes at most \(\binom v2\le4v\). Every ten-site part with at least five \(D\)-pairs would likewise contribute at most \(\binom{10}{2}-5=40\). Therefore some ten-site part has at most four \(D\)-pairs.

## 2. Ten and eleven

For ten sites use the primary [Amit–Claude catalog, Propositions 5–6][ac] of ten-site patterns and solutions at at most six distances, specifically its [pattern file][patterns] and [solution file][sols] at immutable commit \(\texttt{c2b14bc8c617fbcb1ef8eea993b1185acc4d5642}\). Their Git-blob SHA-1 values are \(\texttt{b49a49d183e5d6a8187af99674c472ea651765d8}\) and \(\texttt{1846a0723a220a7f1db69ff42a62055ca57402cb}\), respectively. Exactly 19 of the 228 patterns use five labels. Four have at least five pairs in **every** color, so they cannot describe the ten-site part above, independently of the ordering of their lengths or the choice of algebraic root. Every solution in each of the fifteen remaining rows has the same rational squared palette, rescaled to
\[
 1,\quad 3,\quad 4,\quad 7,\quad 9.
\]
The verifier [checks all 19 records](verify.py), and its upstream mode independently authenticates both source files and extracts every one of those records. The use of the catalog is as a classification input; no prior classification is claimed here.

For eleven sites use [Amit–Claude, Theorem 28 and the following paragraph][ac], which verify Wei's four eleven-site five-distance types: the regular eleven-gon and three triangular-lattice types. The regular eleven-gon's diameter cycle would also be a cycle of the global diameter graph, since its size-eleven part realizes every internal length. It is therefore excluded. The three other types all have exactly the displayed squared palette, by the explicit [2591, §2 models][prior]. This local palette use does not invoke the twenty-one-site theorem at any other order.

Thus in both cases the **entire** internal squared palette is \(1,3,4,7,9\), with one common scale across parts and \(D=3\). The realized length 2 is distinct from \(D\). At any site, three rays of length 2 to neighbors in its part would have their pairwise cosines \(a/8,b/8,c/8\) for \(a,b,c\in\{7,5,4,1,-1\}\). The planar Gram determinant would vanish, requiring
\[
 512+2abc-8(a^2+b^2+c^2)=0.
\]
The exact 125 integer tests reject all triples. Length 2 thus has degree at most two in every part; with no across pair at that length by separation, it is globally rare. This is the second rare length, a contradiction.

Run **`python3 -IB verify.py`** and compare [replay.txt](replay.txt). To reextract the 19 embedded records, download the pinned JSON files and run **`python3 -IB verify.py L10.json solutions.json`**; it also checks both Git-blob hashes. The cited classifications are used, not re-proved; no claim of mathematical priority or external peer review is made.

[forest]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[middle]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/nineteen-site-palette-primitivity-2540/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/5556394e5691ad9a95387971e5182cd1bd596e84/Erdos-132-convex-lattice/twentyone-separating-exclusion-2591/theorem.md
[ac]: https://hexagonmath.org/pdf/2610.00534v3
[patterns]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/L10.json
[sols]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/solutions.json
