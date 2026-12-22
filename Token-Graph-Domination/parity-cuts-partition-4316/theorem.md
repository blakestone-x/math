# Overlapping sparse parity cuts collapse to a partition

Let \(H_n\subseteq\binom{[n]}4\) cover every five-set. Fix \(r\) and, for every \(n\), choose oriented cuts with designated sides \(A_1,\ldots,A_r\). Assume each side and its complement have \(\Omega(n)\) vertices, each has just \(o(n^4)\) selected four-edges with exactly three vertices in its designated side, and all but \(o(n^3)\) triples meet at least one designated side in odd cardinality. Then, up to \(o(n)\) vertices, the distinct designated sides are the classes of a partition. More precisely, for each \(n\) one can choose nonzero pairwise disjoint Boolean membership masks, partitioning the coordinate universe, which account for \(n-o(n)\) vertices. The masks may vary with \(n\); on each convergent-density subsequence they may be fixed. Changing the exceptional \(o(n)\) vertices changes membership of at most \(o(n^4)\) four-sets, preserving all the required layer sparsities. Every designated side differs from exactly one of these mask classes by \(o(n)\) vertices. This is not unconditional token compatibility and does not bound the number of partition classes.

Pass to a subsequence on which the density of every membership mask converges and let \(S\subseteq 2^{[r]}\) be the masks with positive limiting density. There is no zero mask in \(S\): triples of vertices of zero mask would have even intersection with every designated side and would number \(\Omega(n^3)\). The intersection of all masks in \(S\) is empty: a coordinate in that intersection would have complement \(o(n)\).

A multiset of five masks from \(S\) cannot have the property that each of its four-facets has some coordinate with exactly three ones. Indeed, the multiset has \(\Omega(n^5)\) realizations as five-sets, including if masks repeat, while altogether the sparse selected four-sets on all cuts number \(o(n^4)\). Each can cover at most \(n-4\) five-sets, an impossibility.

For \(x\in S\), take any \(y,z\in S\) that are not supersets of \(x\). Then
\[
x\cap y=x\cap z.
\]
Otherwise use the multiset \(x,x,x,y,z\). Removing \(y\) leaves a forbidden facet by a coordinate in \(x\setminus z\), and removing \(z\) is forbidden by \(x\setminus y\). Removing a copy of \(x\) is forbidden by a coordinate in \(x\cap(y\mathbin{\triangle}z)\). This contradicts the previous paragraph. In particular, equality of intersections holds for every pair of other masks incomparable with \(x\).

If there are at least two maximal masks, all pairs of distinct maximal masks have the same intersection \(K\). For three or more maxima this follows by applying the trace equality to each maximal mask and identifying the shared pairwise intersections; for two maxima take their intersection. If \(x\) is nonmaximal, let \(y\) be a maximal strict superset. Comparing \(x\) and any other maximal mask \(z\) in the trace identity for \(y\) gives \(x=y\cap x=y\cap z=K\). Thus every mask contains \(K\); the macroscopic-complement assumption forces \(K=\varnothing\); and parity coverage excludes a nonmaximal mask equal to \(\varnothing\). The remaining maximal masks are pairwise disjoint. If there is only one maximal mask \(y\), applying the trace identity to any two strict subsets of \(y\) would show they coincide. Thus \(S\) consists of \(y\) alone or \(y\) and a single proper subset \(x\). Either configuration has a nonempty common intersection (since the zero mask is excluded), a contradiction. Every coordinate appears in at least one positive mask by macroscopicity, so the disjoint positive masks fill the coordinate universe.

The subsequence argument proves the claimed asymptotic structure for the original sequences: if a positive fraction of vertices could not be placed on any of the finitely many disjoint nonzero support patterns, take such a bad subsequence and a further subsequence with all mask densities convergent. Its positive support contradicts the bad subsequence. No optimizer hypothesis was used. Under the asymptotic-minimum hypothesis, a partition into two macroscopic classes lies in the two-way Giraud rigidity regime of [4312](https://github.com/blakestone-x/math/blob/ec2314027b7d077d81f303fdd0dfe252108fba61/Token-Graph-Domination/oriented-sparse-cuts-4312/theorem.md), and [4314](https://github.com/blakestone-x/math/blob/cd2a5d90e81d41155ffc69f3cf41309037dd2da7/Token-Graph-Domination/one-way-cut-rigidity-4314/theorem.md) excludes the three-class case. Thus overlapping cuts do not provide a route around those partition barriers. Possible partitions into at least four classes still require separate arguments.

Primary context: [Benítez-Bobadilla et al., §3.2](https://arxiv.org/html/2611.15124v1#S3.SS2) for token domination's compatible-cover construction. Scope checked against 4312's proposed odd-parity cut-family criterion and 4314's near-balanced and three-class barriers. No priority claim.


## No partitions with three to six macroscopic classes at optimum

For \(r\) macroscopic partition classes with sparse outgoing layers, of limiting fractions \(x_1,\dots,x_r\), the cut argument gives pure layers asymptotically full. For each class and each placement of an outside pair (same/different class), the missing link graphs on the class have collectively \(o(n^5)\) triangles. A triangle and its outside pair must be covered by a selected facet having three in the class; each such sparse facet accounts for at most \(n\) extensions. Thus the elementary aggregate supersaturation bound of 4312/4314 gives at least half of both the \(2+2\) and \(2+1+1\) layers. Ignoring \(1+1+1+1\), the density is at least
\[
\frac12+\sum_i \left(\frac52 x_i^4-2x_i^3\right)-12e_4(x).
\]
Here \(24e_4(x)\) is the fraction of all-distinct four-sets, and the formula takes half of each layer except \(3+1\) and all-distinct, then adds the remaining half of pure sets.

For \(3\le r\le6\), pad with zeros to six coordinates \(x_0\le\dots\le x_5\), and let \(x_i=y_0+\dots+y_i\) with nonnegative increments. Write \(S=\sum x_i\), \(l=y_5\). Homogenize 16 times the excess over \(5/16\) to
\[
P=3S^4+40\sum_i x_i^4-32S\sum_i x_i^3-192e_4(x).
\]
The exact exhaustive coefficient check only needs \(6^4\) input tuples, each expanded by the substitution; see the companion JS. The only negative terms are \(-56y_0 l^3-36y_1 l^3-16y_2 l^3-48y_0y_4l^2-24y_1y_4l^2\). In particular the positive coefficients of \(y_0^2l^2,y_1^2l^2,y_2^2l^2,y_4^2l^2,l^4\) are \(216,114,48,24,11\), respectively. Allocate \(150,80,48\) of the first three coefficients to absorb the three terms proportional to \(l^3\) by completing squares (use \(a u^2-buv\ge -b^2v^2/(4a)\)); the cost to the coefficient of \(l^4\) is
\[
56^2/600+36^2/320+16^2/192<11.
\]
The remaining coefficients \(66,34\) absorb the two \(y_4\) terms at a cost of \(48^2/264+24^2/136<24\) to \(y_4^2l^2\). This proves strict positivity for \(l>0\). If \(l=0\), all surviving coefficients are nonnegative, and the coefficient of \(y_i^4\) is strictly positive for \(i=0,1,2,3\). At least one such \(y_i>0\) when at least three \(x_i\) are positive, giving strictness again. Thus the lower density exceeds \(5/16\), contradicting the known Giraud upper construction for asymptotically minimum covers. For at least seven classes this polynomial bound alone can be below \(5/16\); the argument makes no claim there.

The partition reduction therefore implies any compatible parity-cut strategy on asymptotically minimum covers must fall into the two-class (Giraud) case or have at least seven macroscopic classes. In particular, no overlapping family of at most six cuts avoids Giraud rigidity. The first, qualitative partition reduction does not rely on this finite coefficient check.

The partition rigidity was cold-audited, and the six-class density bound was independently replayed. Run `node check-six-classes.js` for all 126 coefficients and both exact square bounds.