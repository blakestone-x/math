# Large original fan omissions on a retained P7 without a cut (2882)

Let \(S\) consist of 21 distinct planar sites; a realized distance is rare if it occurs on at most 21 unordered pairs. Normalize the largest two distances to \(D>1\) and one. Suppose the original diameter graph apart from isolates is one tree. Suppress only strictly intermediate original fan mates (true leaves) to describe its retained extreme-mate path; suppose this path has seven vertices. A cut is an original unit pair of diameter-isolates. A pin is an original diameter-isolate without a unit partner. Write \(u\) for the suppressed leaf count and \(i\) for the original pin count.

**Theorem.** If there is no cut and either \(u\ge5\) or \(u=4,\ i\ge1\), the original set has two distinct rare distances.

**Separate short-minimum corollary.** Put \(m=\min_{X\ne Y}|XY|\) and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Under the same connected retained-seven/no-cut hypotheses, if \(m\le w/\sqrt2\) and \(i\le3\), then the original set has two distinct rare distances. In particular \(u\ge2\) suffices in this band, without a pin-count hypothesis.

The theorem makes no assertion about \(u=4,i=0\) outside the short-minimum band, other unlisted strong-minimum branches, a different retained order, or general order 21. All counts refer to the original set, not the retained set.

## 1. Original unit cap and the common-minimum band

Assume failure. The original diameter tree supplies an original rare length \(D\), by its edge count; hence every other original length occurs at least 22 times. Use the original order [2265 §§1–2][word] before its separate minimum hypothesis, or the original ledger in [2793 §1][normal]. Set \(e\) equal to the number of original active unit marks, \(B=14-u-i\) to the number of supported original isolates, and \(J\) to the number of actual doubles. There are \(7+u\) original actives, four possible original interior switches and two actual closing legs; an omitted leaf is strict in the inactive disk intersection and is never an additional unit support. Every double occurs at one of the five possible internal junctions or two ordinary junctions; each such junction carries at most one site, with only its two true supports. Thus \(e\le6,\ J\le7,\ J\le B\) for **every** minimum band. No cut means all isolate unit pairs go to actives, and the exact equation is
\[
                     22\le\mu(1)=e+B+J\le27-u-i .
\]
So \(u+i\le5\) and \(B\ge9\) in an original failure.

If \(m>w/\sqrt2\), use the original order-21 [2793][normal]. There are exactly ten actual labels, at least one selected seam, and all actual selected seams have common displacement \(q=m>1/13\). The full original palette and forest with these actual equal displacements are precisely the hypotheses of [2835][four] excluding four consecutive selected pivots at this order. At most four of the five internal junctions can therefore be selected. Even with both ordinary junctions, \(J\le6\), giving
\[
                     22\le6+(14-u-i)+6,\qquad u+i\le4 .
\]
This excludes both stated main sectors in the strong band. No bound on a possible pin's minimum degree is used here.

## 2. The short-minimum band

Assume \(m\le w/\sqrt2\), including equality at its upper endpoint, and write \(\sigma=D-1\). Since \(w^2+\sqrt3w=D^2-1=\sigma^2+2\sigma\) and \(2\sigma^2+\sqrt6\sigma>\sigma^2+2\sigma\), we have \(m<\sigma\). For a mixed pair \(XY\) with \(X\) active and \(Y\) inactive, a diameter mate \(T\) of \(X\) has \(TY\le1\). Thus \(|XY|\ge D-1>m\). No mixed pair is minimum.

We check the local normal scale without importing any cut bound. The original forward half-period has five positive retained full turns \(x_1,\ldots,x_5\); each includes all actual raw angles in its fan. The adjacent product and closing-gap arguments in [2849 §1][long] use only each three-edge retained subpath and the actual closing comparison, not the longer-path hypothesis of its separate mixed-matching theorem. Explicitly, the two outer retained edges properly cross; Ptolemy and the upper bound one for the nondiameter end chord give \(\sin(x_k/2)\sin(x_{k+1}/2)\ge(1-D^{-1})/4\). Concavity of \(\log\sin(e^t)\) gives \(x_kx_{k+1}\ge\tau^2\), where \(\tau=\arccos((D+1)/(2D))\). The two nondiameter closing legs give a wrap debit at least \(2\psi\), where \(\psi=\arccos(1/D)\). Using weights \(2/3,1/3,1/3,2/3\) for the four product bounds gives odd and even geometric means with product at least \(\tau^2\). Therefore
\[
                              \sqrt{24}\,\tau+2\psi\le\pi .
\]
This is also the purely local scale calculation in [2854 §1][seven]. At \(D=1.194\) the exact cosine comparisons give \(\tau>.4058\) and \(\psi>.578\); \(4.898<\sqrt{24}\) and their weighted total exceeds \(22/7\). Both angles increase in \(D\), hence \(D<1.194,\ w<.219\). In this band
\[
                    D+3m<1.194+3(.219)/1.414<1.659<\sqrt3 .
\]
All decimal guards in this proof are exact rationals, reproduced by [verify.py](verify.py).

By [2787 Theorem A][siblings], any active minimum pair here (\(m\le w\)) consists of two true leaves of a common pivot. Only consecutive true leaves on the mate arc can be minimum, since a skipped leaf makes the chord strictly larger. This uses the minimum itself, not the source's separate hypothesis \(w<\sqrt2m\) for counting **all** chords up to \(w\). At most one true leaf remains at any pivot of the retained path. Thus the sum of the original sibling minima is at most \(u\).

Use just the local supported-normal argument of [2249 §2][support]. For a supported isolate \(Z\) with original active support \(R_Z\), set \(N_Z=Z-R_Z\). Every original isolate \(W\) is within one of \(R_Z\); hence
\[
    N_Z\cdot(Z-W)\ge |Z-W|^2/2,\qquad
    |N_Z-N_{Z'}|\le D+|Z-Z'|.
\]
These are exactly the strict exposure and common-normal-arc hypotheses needed there. They put supported minima on the strict supported convex cycle, at most \(B\) of them. Normals of supports of two potentially adjacent pins' contacts lie in a common open \(120^\circ\) arc by the verified \(D+3m<\sqrt3\); each pin has at most three minimum contacts with supported sites, and pins with three such contacts are independent in the pin-minimum graph. These portions of the local proof do not use the earlier cut-specific estimates or the later cycle exclusions of that source.

With \(i\le3\), the safe respective upper bounds for all pin-related minima (including pin–pin) are \(G_i=0,3,6,10\). Indeed, the pins with fewer than three contacts form a vertex cover of their own minimum graph. For two pins a pin–pin edge costs at least one missing supported contact; for three pins, a graph with \(h=0,1,2,3\) edges has such a cover of size at least \(\max(0,h-1)\), giving at most \(9+h-\max(0,h-1)\le10\). Therefore
\[
                  \mu(m)\le u+B+G_i=14-i+G_i\le21 .
\]
This contradicts failure. Since \(u+i\le5\) by the original unit count, \(u\ge2\) implies \(i\le3\), proving the separate corollary and covering both main sectors in the short band.

The accompanying arithmetic table is only a reproduction of the rational endpoint inequalities and the finite contact-count arithmetic. The proof does not use an interval chart search.

    sha256sum -c 2882.sha256
    python3 -IB verify.py | diff -u replay.txt -

[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[four]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[long]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[seven]: https://github.com/blakestone-x/math/blob/c72fd2815176a9f6bae9c9adba82248e8411e675/Erdos-132-convex-lattice/retained-seven-mixed-matching-2854/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[support]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
