# Separating-partition rarity at twenty-one sites

A realized length of a set of \(n\) distinct planar sites is **rare** if it occurs on at most \(n\) unordered pairs. Call a partition **separating** if it has at least two nonempty parts, some part has at least two sites, and no realized length occurs both within a part and across distinct parts.

**Theorem.** Every set of twenty-one distinct planar sites admitting a separating partition has two distinct rare lengths.

This resolves the separating-partition class at this order, not the unrestricted twenty-one-site problem or Erdős–Pach #132 in general.

## 1. Pair budget

Suppose there are fewer than two rare lengths. By the [diameter-forest reduction][forest], the graph of diametral pairs is a forest. In particular the diameter \(D\) is rare and every other realized length occurs on at least 22 pairs. Since \(1+10\cdot22>210\), there are at most ten lengths. The published [separating-partition reduction 2586][previous] gives exactly ten and a largest part of size \(t\in\{10,11,12,13\}\).

Let \(M\) be the number of within-part pairs; a length appearing inside contributes its whole multiplicity to \(M\). For \(t=10,11,12,13\), the respective absolute maxima of \(M\) are \(90,100,102,106\), attained by filling parts to the cap \(t\) plus any remainder. The cap maximum follows by moving a site from the smaller of two nonfull parts to the larger, thereby increasing the sum of the binomial pair counts. At \(t=13\), \(g(5)=12\) by [Amit–Claude v3, Theorem 28][ac], so at least six lengths occur inside a largest part, costing at least \(1+5\cdot22=111>106\) pairs even with \(D\) present. This excludes \(t=13\).

For \(10\le t\le12\), \(g(4)=9\) from the Erdős–Fishburn classification [as recorded in 2540, §1][middle] gives at least five lengths inside a largest part. Since \(M\le102<5\cdot22\), exactly five lengths occur within all parts, including \(D\), and each part of size at least ten realizes all five. In particular \(M\ge89\). The five across lengths are all different from \(D\), so \(210-M\ge5\cdot22\) also gives \(M\le100\). The resulting size profiles and counts are
\[
    (10,10,1):90,\quad (11,10):100,\quad (11,9,1):91,\quad (12,8,1):94.
\]
These are obtained by filling the remaining sites to maximize their pair count given their largest part. For \(t=10\), if the next part has size at most nine the maximum is \(45+36+1=82\). For \(t=11\), if the next part has size at most eight the maximum is \(55+28+1=84\). At \(t=12\) a next part of size nine gives \(102>100\); if it has size at most seven the maximum is \(66+21+1=88\). This proves the profile list.

## 2. Largest parts of size eleven or twelve

[Amit–Claude v3, Theorem 28 and the following paragraph][ac] verify the four eleven-site five-distance types (Wei's result), namely the regular eleven-gon and three triangular-lattice types, and the unique twelve-site five-distance type (Shinohara's result). The regular eleven-gon's diameter cycle would be in the global \(D\)-graph, since a largest part uses all five within-part lengths. It is excluded.

For a model of the remaining types, use the triangular-lattice coordinates with squared norm \(N(a,b)=a^2+ab+b^2\), and set
\[
 U=\{(a,b)\in\mathbb Z_{\ge0}^2:a+b\le4\}\setminus\{(0,0),(0,4),(4,0)\}.
\]
The twelve-point set \(U\) and the three eleven-point sets obtained by deleting \((0,1),(0,2),(1,1)\), respectively, all have squared palette \(1,3,4,7,9\). In that common increasing order the multiplicity vectors are
\[
 (24,15,12,12,3),\ (21,13,10,9,2),\ (20,12,10,10,3),\ (18,12,10,12,3).
\]
The last three multisets are pairwise different, so these exhaust the three eleven-site lattice types by the cited classification. Thus in one common scale the entire within-part squared palette is \(1,3,4,7,9\).

At any site consider rays to its within-part neighbors at length 2. If three such neighbors exist, the pairwise cosines of their direction vectors are \(a/8,b/8,c/8\) for \(a,b,c\in\{7,5,4,1,-1\}\), by the cosine rule and the fixed within-part palette. The Gram matrix of three unit vectors in the plane has determinant zero. Multiplying this determinant by 512 gives
\[
 512+2abc-8(a^2+b^2+c^2).
\]
None of the \(5^3\) choices gives zero, as checked by [verify.py](verify.py). Thus the length 2 has degree at most two within every part. It is realized, and no across pair has that length. It is therefore a globally rare length distinct from \(D=3\), a contradiction.

## 3. Two ten-site parts

The only profile here is \((10,10,1)\), with \(M=90\). Since the four non-diameter within-part lengths cost at least \(88\) pairs, there are at most two \(D\)-pairs. Each ten-site part uses every within-part length, so there is precisely one \(D\)-pair in each. Delete an endpoint \(P\) of that pair in either part. The remaining nine sites have exactly four lengths by \(g(3)=7\), and these are precisely the four non-diameter within-part lengths. Write \(L\) for their largest. The Erdős–Fishburn classification, with the explicit palette and multiplicity descriptions in [2540, §1][middle], gives a regular nonagon and three nonregular types.

**Regular nonagon is impossible.** Normalize its circumcircle to unit radius. Exactly eight distances from \(P\) to the remaining nonagon vertices are in the four-length nonagon palette, and the ninth is \(D>L\). The point \(P\) cannot be the circle center, because then its nine distances would be equal. Every fixed distance from \(P\) hits at most two nonagon vertices, so the eight old-palette contacts form four reflected pairs across the line from the circle center through \(P\). Their sum has zero component perpendicular to this line. The sum of all nine nonagon vertices is zero, so the exceptional vertex also lies on the line. Rotate it to \((1,0)\) and put \(P=(x,0)\). For \(c_j=\cos(2\pi j/9)\), \(j=1,2,3,4\), the four squared old-palette contacts to \(P\) are \(x^2+1-2xc_j\), and the four old squared chords are \(2-2c_j\). The two sets are equal. Their ranges have ratio \(|x|\), hence \(|x|=1\). Their sums, using \(\sum_j c_j=-1/2\), then give \(8+x=9\), so \(x=1\). This would identify \(P\) with the exceptional vertex, impossible.

**Nonregular types cannot make \(L\) rich.** For each of the three nonregular nine-site types, the largest old length \(L\) occurs on at most six old pairs. Also its smallest old length \(\delta\) satisfies
\[
 \delta^2/L^2\ \in\ \{1/7,\,7-4\sqrt3\},\qquad
 \delta/L>1/\sqrt{14}>11/42>2\sin(\pi/24).
\]
The strict bounds follow from \(\sqrt3<97/56\), \(121/1764<1/14\), and \(2\sin(\pi/24)<\pi/12<11/42\). If at least five of the retained sites were at distance \(L\) from \(P\), they would be on a radius-\(L\) circle and every pair would have chord length at most \(L\). Their minor angular separations are therefore at most \(\pi/3\). Unwrap about any such ray into \([-\pi/3,\pi/3]\); the span is less than \(\pi\), so the two extremes improve it to at most \(\pi/3\). Five ordered rays within that arc force some consecutive gap to be at most \(\pi/12\). Its chord has length at most \(2L\sin(\pi/24)<\delta\), impossible. Thus at most four pairs at length \(L\) can have been added by \(P\), for at most ten \(L\)-pairs in each ten-site part. The two parts have the same \(L\), since each uses all five within-part lengths. By separation no across pair contributes to \(L\), so its total multiplicity is at most twenty, contradicting richness.

All separating profiles are excluded.

## Reproduction and scope

Run **`python3 -IB verify.py`** and compare [replay.txt](replay.txt). This checks the integer part-profile counts, explicit triangular-lattice multiplicities, the 125 Gram determinants, and the rational angular comparisons. The cited classifications and the earlier computer-assisted 2586 theorem are dependencies, not re-proved here. No priority or unrestricted #132 claim is made.

[forest]: https://github.com/blakestone-x/math/blob/e80d9bd73253161fc32b6d43a1a3beda772fa968/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[previous]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/twentyone-separating-partition-2586/theorem.md
[middle]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/nineteen-site-palette-primitivity-2540/theorem.md
[ac]: https://hexagonmath.org/pdf/2610.00534v3
