# Nine hull vertices and eight diameters are impossible at 17 points

**Theorem.** Every planar set of 17 points with nine strict hull vertices and exactly eight diameter pairs has two distinct distances each occurring on at most 17 unordered pairs.

In a counterexample, every non-diameter distance occurs at least 18 times, so there are at most eight distance ranks, and the [pinned finite classification](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-diameter-cover/README.md) excludes seven or fewer. [Batch 955](https://github.com/blakestone-x/math/blob/8a3cfcb424a24b7022a21b2619aba93f697db620/notes/Fathom-proof-batch-2026-12-10-955utc.md) excluded every branched diameter tree under these hypotheses. [Batch 957](https://github.com/blakestone-x/math/blob/b2e95142b4cec46839f28c6aa0d16ddc12b7d3ae/notes/Fathom-proof-batch-2026-12-10-957utc.md) left only the displayed nine-vertex path with exactly five or six doubly supported nonextreme vertices. Its cited boundary and support results give eight nonextreme vertices, each with one or two second-distance hull neighbors; doubles use consecutive hull vertices. There are no nonextreme–nonextreme pairs at the second distance.

## Enumerating only the hull

Write $k$ for the number of doubles and $h$ for the number of second-distance hull chords. Then the second distance occurs on $8+k+h$ pairs. This is at least 18 and at most $136-8-6\cdot18=20$, using the eight-distance reduction in the pinned notes. For $k=5$ or $6$, $4\le h\le7$. Thus only those sizes of second-distance hull masks need checking.

The nine hull vertices are labeled 0 through 8 anticlockwise. The diameter edge set is
$\{04,05,15,16,26,27,37,38\}$. A second-distance chord disjoint from and not crossing a diameter would make the sum of the diagonals strictly greater than the sum of those two sides; therefore both diagonals must be diameters. Apply this to every diameter. The resulting eight possible second-distance chords are $03,06,14,17,25,28,36,48$, in that bit order. Of the 162 masks with four through seven marks, 90 represent their orbits under the reflection $x\mapsto3-x\pmod9$, which preserves the diameter path and permutes the second-distance pool.

For each hull mask initialize the two upper ranks exactly and the other ranks to the interval $[1,6]$. Propagate the necessary quadrilateral sum, equal-anchor SSS, trapezoid/product and no-nine-cocircular rules of [batch 953](https://github.com/blakestone-x/math/blob/342bfd2d32c41cf85a7490d59e1b81e3c2a3abb1/notes/Fathom-proof-batch-2026-12-10-953utc.md), then branch exhaustively on a remaining rank interval. The two top-three sum chambers suffice: in any actual length assignment, a simultaneous arbitrarily small perturbation of the rank lengths can avoid the single gap wall while preserving every strict inequality that holds. These perturbations select a comparison chamber, not a new point configuration. The finite checker records budget or a nonempty leaf without interpreting it as a contradiction.

All 16 nonempty mask representatives together yield 167 chamber-labeled leaves and 109 distinct complete hull rank words. Only the chord ranks of the hull are assigned; the eighteen-or-more count or the remaining two-layer mixed geometry is not guessed at this stage.

## Exact planar certificates for 108 hull words

For each word let $x_1<\cdots<x_r$ be the **distinct squared lengths actually used on the hull**, already sorted by its ranks. Let $y_1=x_1$ and $y_j=x_j-x_{j-1}$ for $j>1$, all strictly positive. Anchor at vertex 0. The twice-Gram matrix of the other eight vertices has entries
$$
G_{ij}=\|P_i-P_0\|^2+\|P_j-P_0\|^2-\|P_i-P_j\|^2.
$$
Each entry is linear in the gaps and every mixed $3\times3$ minor vanishes in the plane. Expand the selected minors in the cubic monomial basis in the gaps.

For 61 words, the integer minor coefficient matrix has full rank modulo the prime 1009. Thus its rank over the rationals is full too, contradicting positivity of the monomials. For 47 other words, exact rational row reduction gives a coefficient vector with all entries nonnegative and some strictly positive, either as an individual reduced row or via the supplied rational combination. It cannot vanish at positive gaps. A numerical solver was used to *find* a few combinations, never to validate them. The replay performs exact modular or rational checks only. No real coordinates are reduced modulo a prime.

## The remaining hull word cannot have a double support

The residual word is `257887652578876267887567881234123121`. The [three-equality uniqueness proof](uniqueness.md) and its exact Laurent-polynomial checker reduce any realization of this word to a single alternating-turn diameter path, up to similarity and reflection. All eight length ranks already occur in the word.

For each consecutive hull pair, exactly the two intersections of their radius-second-distance circles could supply a double-supported nonextreme point. The interval certificate reconstructs the unique normalized hull and checks all 18 candidate intersections. For one intersection of each pair some squared distance to a hull vertex is above the squared diameter, and for the other some squared distance is strictly positive and below the least of the eight hull ranks. The latter would give a ninth distinct distance. Both are impossible. The residual word therefore has no double-supported point, whereas at least five are required.

This closes the entire eight-diameter branch at nine hull vertices. The seven-diameter branch and the general Erdős–Pach problem are not claimed here.

## Independent mixed-support verification

The same hull census also gives all allowed third-distance hull projections, without invoking the Gram or uniqueness arguments. The separately run contact checker exhausted the 26 remaining (double count, second-distance mask) pairs. In 14 rows it used the exact third-distance projection; in the other 12 it permitted every third-distance marking that passed its necessary tests. These yielded 4,450 mixed inputs, 1,242 hull-mark iterations, 22,841 coupled instances, and 4,744,653 visits with 65,614 spoke leaves. All 26 runs exited successfully with zero unresolved terminals, including all five projections of the hard mask. This is a second finish to the same exact hull census, not an independent computation of the earlier 955 or 957 reductions.

## Replay

For hull-mask coverage and the attached receipts, run `python3 verify-receipts.py`. To repeat the staged rank census, run `node coarse.cjs` (all 162 masks, early exits only as unknowns), then `node rank-representatives.cjs` (all 19 retained reflection representatives). The equivalent one-pass complete enumeration is `node enumerate.cjs`, or `node enumerate.cjs SHARD COUNT` with every shard index for a chosen count; place its logs under `logs/shard*.out` and use `python3 verify-enumeration.py` to compare the complete leaf list.

For the algebraic route run `python3 verify-gram.py`, `python3 unique-hard.py`, and `python3 hard-double-certificate.py`. The first two use SymPy; the last uses only the standard library and outward rounding of rational intervals. For the independent mixed-support route run `python3 verify-receipts.py --replay-middle`. No numerical solver, near-zero sign test, or geometric visualization is used as an exclusion certificate.
