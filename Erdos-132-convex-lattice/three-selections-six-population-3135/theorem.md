# Three equal selected displacements on six path vertices: a population obstruction (3135)

**Abstract.** A diameter path with three equal selections determines two circular pieces meeting at a free pivot. The nine marked sites alone are not the entire test. A covering bound on possible additional sites rules out population nineteen under an eleven-distance bound and successive ratios at most two. No lower cutoff on the selected displacement is assumed.

Let a finite planar set have greatest two distinct distances \(D>1\) and one. Suppose \(P_0,\dots,P_5\) form an **induced diameter path**: consecutive pairs have length \(D\), all other pairs have length at most one. A selection at \(1\le j\le4\) is an actual diameter-isolate \(Y_j\) unit from \(P_{j-1},P_{j+1}\). Its displacement is \(P_jY_j\).

**Theorem.** Suppose three distinct internal pivots have selections of one common displacement \(q\). If the whole set has at most eleven distinct distances and every successive ratio of positive distances in increasing order is at most two, it has at most eighteen sites.

There is no restriction on a fourth selection, on whether \(q\) is minimum, on the remaining diameter graph, or on other sites' unit contacts.

**Rarity corollary.** With \(n\ge19\) and at most eleven distances, this geometry gives two distinct rare lengths, each realized by at most \(n\) unordered pairs. The diameter is rare; every rich length has next ratio below two by [1319][1319]. At \(19\le n\le24\), the distance-count hypothesis of this corollary is unnecessary: a failure with twelve or more lengths would require at least \(5+11(n+1)>\binom n2\) pairs. This statement does not dispose of other selections or other diameter graphs.

## 1. Two circular pieces and the free pivot

Use the induced six vertices with the selecting sites, not a conjectural reduction of the rest of the set. In this restriction the diameter graph is exactly the indicated bare path apart from isolates, and the second distance is one. The original geometric arguments of [2265, §§1–2 and first paragraph of §3][2265] apply before the minimum and saturation arguments there. The alternating diameter vectors \((-1)^j(P_{j+1}-P_j)\) rotate strictly in one sense through total angle below \(\pi\), and all four turns are below \(\pi/3\). The spans \(P_{j-1}P_{j+1}\) are strictly below one. Only path lags three and four can be unit. The disk intersection of the six path sites has no triple junction, so the three marked sites are distinct, each strictly below one from every path site except its indicated two supports.

At a selected span \(X\), the near intersection gives
\[
 q=\frac{D^2-1}{\sqrt{D^2-X^2/4}+\sqrt{1-X^2/4}}
 <\sqrt{D^2-1/4}-\sqrt3/2<2(D-1)/\sqrt3 .
\]
The far intersection is farther than one from its pivot. The last strict inequality follows by comparing the increments of \(s^2+\sqrt3s\) at \(s=2(D-1)/\sqrt3\) with \(D^2-1\). The near site lies strictly between the pivot and the mate midpoint. Its distance to any other diameter-isolate is therefore strictly below one by strict convexity of the unit disk at that isolate. In particular selector pairs are strictly subunit.

Write \(m\) for the true minimum. The assumed ratios give \(q\ge m\ge1/512\) by counting at most nine ranks below one. Thus \(D>1+1/600\). For adjacent turns \(u,v\), Ptolemy on three consecutive edges (the two outer edges cross) gives
\[
 (2D\sin(u/2))(2D\sin(v/2))\ge D(D-1).
\]
Hence \(u+v\ge2\sqrt{(D-1)/D}\). If \(H\) is the total turn then subtracting the first and last oriented diameter vectors and bounding by the two lag-four chords gives \(2D\sin(H/2)\le2\). Thus
\[
 (4+2\sqrt2)\sqrt{(D-1)/D}\le H+2\arccos(1/D)\le\pi ,
\]
using the two disjoint turn pairs and \(1-\cos s\le s^2/2\). This implies \(D<13/10\) (square at \(13/10\) and compare with \(\pi^2<10\)).

The near displacement increases strictly with \(X\), so the three marked turns have a common value \(t\); call the fourth \(y\). By reversing the path the free pivot index \(M\) is 1 or 2, giving respectively marked sets \(234,134\) and their reversals \(123,124\). Put
\[
 R=\frac{D}{2\cos(t/2)},\quad R'=R-q>0,\quad Z_k=(-1)^k e^{i(kt+(y-t)/2)} .
\]
Here \(R>1/2\) and \(q<.35\). Put \(P_M=0\). On the right at offset \(k\ge1\) the path site has coordinate \(R Z_k-R Z_0\); its selector, when marked, has coordinate \(R'Z_k-R Z_0\). On the left use the complex conjugates at the positive offsets. Indeed with \(y=t\) this is a single circle, the alternating vectors turn by \(t\), and the inward displacements are radial by symmetry of the adjoining mates. Rotating the right and left pieces about 0 by opposite angles \(\pm(y-t)/2\) changes just the free turn. This is the two-piece construction of [3131, §1][3131], used here on a shorter path.

## 2. The lengths measured

Let \(A_k=2(1-(-1)^k\cos(kt))\). Same-piece squared lengths, beyond the fixed diameter and unit, are covered by
\[
 q^2,\qquad R^2A_k\ (2\le k\le5-M),\quad
 q^2+RR'A_k\ (2\le k\le4-M),\quad
 (R')^2A_k\ (1\le k\le3-M).
\]
Each occurs on the longer right piece. They come from path, mixed and selector pairs respectively, with the free pivot usable as a path site. Use \(X=2D\sin(t/2)\) for the path lag two. The crossing path lag two has length \(2D\sin(y/2)\); all other pairs across the free pivot are measured directly in the coordinates above, trying both roles where present. The only free unit options are path lags three or four. A squared interval with this option and containing one is omitted, a relaxation.

## 3. Rank capacity and additional sites

The exact checker [verify.cpp](verify.cpp) assumes for contradiction at least nineteen sites, so requires **ten further sites** beyond the nine marked ones. It tests all low squared lengths against at most nine ordered low ranks with first in \([1/512^2,q^2]\), consecutive growth at most four, and a last step to one with the same ratio bound. The interval upper endpoint of \(q^2\) is used. Low intervals may include one in this relaxation.

For clarity, sort the forced low intervals by upper endpoint and intersect with \([1/512^2,1]\). To stab the first interval, start as high as permitted by its upper endpoint and the first-rank cap. For each interval still above the current value, add ranks as high as permitted by fourfold growth and that interval's upper endpoint until its lower endpoint is reached. Reject if this needs more than nine low ranks, or if even fourfold growth at every remaining step cannot reach one by rank ten. This greedy test cannot reject a feasible list: compare its successive ranks with the true ranks, padded at the end of the low list by repeating the top low. Whenever a rank is needed, the current value dominates the true rank of that index so far, and is strictly below the next required interval. The true list must therefore hit that interval at a later rank, hence its very next rank is at most the interval's upper endpoint. The greedy added rank again dominates it. Previously met intervals retain their witnesses; an interval whose lower end is already reached contains the current value by sorting.

A disjoint sublist of \(s\) low intervals in increasing order gives another safe bound. The squared distance of the interval at zero-based index \(j\) has low rank at most \(9-s+j\) in zero-based notation. Its lower endpoint divided by \(4^{9-s+j}\), rounded down, is a lower bound on \(m^2\). Take the maximum of these bounds and \(1/512^2\), denoted \(b\).

For primary depth at least 15, cover all possible additional sites in \([-2,2]^2\) about \(P_M\) by successive closed quarter-squares. For each square, compare its distances to all nine marked sites. Reject if one square-distance interval lies below \(b\) or above the enclosing \(D^2\). Permit **any** contact meeting the unit or diameter interval at no cost, and test the other required low intervals together with the base list. No contacts among the additional sites themselves are needed beyond separation.

Each remaining square can be merged into an earlier rectangle if the rectangular hull has squared diagonal strictly below \(b\); otherwise a square of side squared below \(b/256\) is recorded as a new rectangle. Unmerged larger squares are subdivided. Hence every final rectangle contains at most one site. The test rejects only after covering all possibilities with fewer than ten rectangles. Reaching ten rectangles or exceeding 7,500 visits returns an inconclusive answer and subdivides the **primary** box. In particular the proof never mistakes exhaustion of an auxiliary budget for exclusion.

## 4. Exact cover and reproduction

Use coordinates \(D,\tan(t/2),\tan(y/2)\) with the bounds in §1 and tangent ranges \([0,.58]\). Both upper tangent grid endpoints round down but remain above \(1/\sqrt3\). The endpoint grid has spacing \(2^{-34}\). Products use all four corners, reciprocal endpoints round outwards, and every square root is corrected to its integer floor by exact integer comparisons before using the next grid point as an upper bound. Nonnegative radicands can be clipped at zero. Every elementary interval endpoint is checked or bounded in magnitude by \(2^{61}\) grid units, so products use signed 128-bit intermediates with room to spare. Retain assertions.

At tangent \(v\) the half-angle unit vector is \((1,v)/\sqrt{1+v^2}\), and the full-angle vector is \((1-v^2,2v)/(1+v^2)\). Evaluate the trigonometric endpoints by complex products. For positive indices, both \(kt\) and \(kt+(y-t)/2\) are monotone in their arguments and lie in \([0,4.64]\subset[0,3\pi/2)\) on the outer grid. Include the internal cosine minimum or sine maximum whenever the endpoint sine or cosine signs respectively permit it. For index zero use opposite endpoints for \((y-t)/2\in[-.58,.58]\), including cosine one for a possible zero crossing. The products in §1 for the two types of adjacent turns, \(X^2\) and \(X\cdot 2D\sin(y/2)\), must both meet the Ptolemy bound.

Bisect the widest parameter at its floor grid midpoint, taking the first widest on ties and retaining the common endpoint. An unresolved primary box at depth 40 fails the checker. The [replay](replay.txt) gives:

| Free pivot | Primary nodes | Maximum depth | Auxiliary visits | Open |
|---|---:|---:|---:|---:|
| 1 | 30,859 | 31 | 9,496,909 | 0 |
| 2 | 30,531 | 26 | 9,786,887 | 0 |

This exhausts both free-pivot cases. The population hypothesis is part of the obstruction, not a claim that the nine marked sites alone violate the rank bound. \(\square\)

Run with a C++20 compiler supporting signed 128-bit integers:

    sha256sum -c 3135.sha256
    g++ -std=c++20 -O3 verify.cpp -o verify
    ./verify | diff -u replay.txt -

The [source roster](sources.tsv) pins the three references.

[1319]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[3131]: https://github.com/blakestone-x/math/blob/fe91fda3145a75955ace8d71a31ff82082090cef/Erdos-132-convex-lattice/seven-four-common-selection-rank-gap-3131/theorem.md
