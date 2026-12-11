# A diameter nine-cycle with at most eight distances allows at most twelve points, sharply

**Theorem.** Let $S$ be a finite planar point set determining at most eight positive distances. If the graph of its diameter pairs contains a simple cycle of length nine, then $|S|\le 12$. There is such a set of twelve points with just seven distinct distances. No convexity condition is imposed on the entire set.

This complements [the ten-site theorem when every site is strict extreme](https://github.com/blakestone-x/math/blob/90381e2ae5ea033bc0e41b9614c964284d0fbe79/Erdos-132-convex-lattice/n19-nine-h12-m1-c9-complete-1058/theorem.md). The sharp twelve-site example below has three interior points.

## Upper bound by the complete classified core

Every endpoint of a diameter edge is a strict extreme site of $S$: otherwise it is a nontrivial convex combination of vertices in the radius-diameter disk centered at its partner, so strict convexity of the disk puts it strictly inside. The nine cycle sites therefore form a strictly convex core, with the same diameter as $S$. The [complete population-free core classification](https://github.com/blakestone-x/math/blob/6fb1edd5fb879b4cff532349da3170b4e3c05abb/Erdos-132-convex-lattice/n18-eight-c9-rank-1007/theorem.md) reduces to the regular nonagon and canonical classes 59, 134, 291, 293, 325, 343, 344, and 361. It allows the core to use fewer than eight lengths. Consider all possible additions to the core:

- **Regular:** the [global regular nonagon saturation theorem](https://github.com/blakestone-x/math/blob/6fb1edd5fb879b4cff532349da3170b4e3c05abb/Erdos-132-convex-lattice/n18-eight-regular9-1007/theorem.md) allows at most three additions, with no strictness condition on them.
- **59 and 291a:** the [exact complete candidate-pair computations](https://github.com/blakestone-x/math/blob/45471cb817f308aaff4b9c7a430ba0e8c677c3a8/Erdos-132-convex-lattice/diameter-c9-finite-twoadd-1055/theorem.md) show that in class 59 every compatible pair of additions violates the core diameter. In class 291a (equation 304q²−296q+1), there are exactly three unordered candidate pairs compatible with the eight-distance palette. Four added sites would already require six distinct compatible pairs, so at most three additions can coexist. Neither deduction uses the additional strict-hull conclusion of that source.
- **291b:** the [ordered-rank contradiction](https://github.com/blakestone-x/math/blob/382a782bdf9eb1a055ade9b616bf94e28fc565f7/Erdos-132-convex-lattice/diameter-c9-291b-order-1054/theorem.md) excludes both embeddings of the 208q²−128q+1 branch.
- **134/293 and 343/344:** [family A](https://github.com/blakestone-x/math/blob/90381e2ae5ea033bc0e41b9614c964284d0fbe79/Erdos-132-convex-lattice/diameter-c9-family-a-twoadd-1058/theorem.md) and [family B](https://github.com/blakestone-x/math/blob/bd4bcf2821056628d7ba88ef5afb0513ee51f762/Erdos-132-convex-lattice/diameter-c9-family-b-twoadd-1056/theorem.md) each allow at most one added point, with no convexity assumption on the additions.
- **325 and 361:** the [class 325 exact finite-model saturation](https://github.com/blakestone-x/math/blob/ad460f1d05a45f2a8ed204fb45d991509afc16b6/Erdos-132-convex-lattice/n18-eight-c9-finite-1008/finite-models.md) and [class 361 exact saturation theorem](https://github.com/blakestone-x/math/blob/6fb1edd5fb879b4cff532349da3170b4e3c05abb/Erdos-132-convex-lattice/n18-eight-c9-word361-1007/theorem.md) allow no addition at all.

These exhaust the classified core. In every case there are at most three added sites, so the set has at most twelve points.

## Exact sharp twelve-site witness

Set $q=(37+15\sqrt6)/76$, the larger root of $304q^2-296q+1=0$. The displayed coordinates $(a,b)$ denote physical points $(a,\sqrt3 b)$, so squared lengths are evaluated using the form $a^2+3b^2$. Take the three sites

    (1,0), (2q−1, (1+2q)/15), (13/30−2q/15, −1/6+2q/3)

and their two successive 120-degree rotations $R(a,b)=((-a-3b)/2,(a-b)/2)$. In the order of the three listed sites, followed by their first and second rotations, these are the nine vertices $V_0,\ldots,V_8$. Append the three points

    (−31/30+14q/15, −3/10+2q/5),
    ((1+2q)/15, 2/3−2q/3),
    (29/30−16q/15, −11/30+4q/15).

The six distinct squared core lengths, in increasing order, are

    4−4q, 11/5−8q/5, 2/5+4q/5, 4/5+8q/5, 3, 6/5+12q/5.

The only additional squared length in the twelve-point set is $22/5-16q/5$, positive and strictly below the largest old length. All chords $V_iV_{i+4\bmod9}$ realize that largest old length, and since 4 is coprime to 9 they form a simple diameter nine-cycle. The extra points are strictly interior, as certified by core triangles with vertex triples (0,2,5), (0,1,5), and (0,2,6) respectively. The coordinates and witness are exactly the simultaneous three compatible additions from model 291a, not independent pairs that might fail to coexist.

Run `python3 check.py` and compare `replay.txt`. The standard-library checker verifies all 66 pair lengths, the ordered core word and diameter-cycle edges, and exact triangle signs, using rational arithmetic modulo the quadratic and exact signs in $\mathbb{Q}(\sqrt6)$. It checks the sharp example, not the earlier classification or the upper-bound dependency programs.

## Scope

The diameter of the containing set must equal the core diameter, as guaranteed by the term “diameter graph”. The result does not claim an upper bound of ten without strict convexity or that all diameter-nine-loop realizations have size twelve. In particular, deleting a vertex cover of the diameter graph of a nineteen-point nine-distance set leaves seventeen sites when the cover has size two; if those sites still have a diameter nine-cycle at the second-largest original distance, the theorem rules out that pattern. This final implication does not assume that the seventeen sites are all extreme.
