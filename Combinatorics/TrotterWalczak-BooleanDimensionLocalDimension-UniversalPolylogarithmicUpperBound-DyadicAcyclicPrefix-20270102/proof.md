# A polylogarithmic bound on local dimension in terms of Boolean dimension

Blake Stone — January 2, 2027.

## Abstract

For a finite poset \(P\) of order \(N\ge2\) and Boolean dimension \(b\ge2\), we prove
\[
                    \operatorname{ldim}(P)
                   \le1+2^{b+1}\lceil\log_2 N\rceil^{b-1}.
\]
In particular every class of bounded Boolean dimension has a uniform polylogarithmic local-dimension bound in its order, and the same bound holds for relative dimension. The unboundedness of local dimension at fixed Boolean dimension is established prior work. The present theorem is a quantitative relationship rather than a boundedness assertion. The proof decomposes the first \(b-1\) comparison coordinates into dyadic rectangles, and handles the final coordinate through an acyclicity lemma for simultaneous reversals, avoiding the extra logarithmic factor of decomposing all coordinates. Together with our independent explicit dominance-complement families, it yields a polylogarithmic range for the largest possible local and relative dimension at each fixed Boolean dimension.

## 1. Definitions and statement

A Boolean realizer of a finite poset \(P\) is a tuple of linear orders \(L_1,\ldots,L_b\) on its ground set (not necessarily linear extensions), and a function \(\tau:\{0,1\}^b\to\{0,1\}\), such that for distinct elements \(x,y\), writing
\[
                   q_i(x,y)={\bf1}_{x<_{L_i}y},
\]
we have \(x<_{P}y\) exactly when \(\tau(q_1(x,y),\ldots,q_b(x,y))=1\). The Boolean dimension is the least \(b\) of such a representation. These are the conventions of Barrera-Cruz, Prag, Smith, Taylor and Trotter [BC] (actual arXiv:1710.09467 p.2). Under the original nonstrict/reflexive convention the same proof works, because it uses only distinct pairs.

A partial linear extension (PLE) is a linear extension of an induced subposet. A local realizer is a family of PLEs covering every pair, with both orders witnessed for every incomparable pair; comparable pairs occur only in their prescribed order. The local dimension is the minimum possible maximum vertex frequency in such a family, and the relative dimension is the minimum possible average vertex frequency. Since our construction bounds the maximum, it also bounds the average.

**Theorem.** If a poset \(P\) on \(N\ge2\) vertices has a Boolean realizer with \(b\ge2\) orders, then
\[
                    \operatorname{rdim}(P)
                   \le\operatorname{ldim}(P)
                   \le1+2^{b+1}\lceil\log_2N\rceil^{b-1}.
\tag{1}
\]
The Boolean dimension need not be minimal for this estimate. In the separate small-dimension regime, [TW, statement A] and [BC] imply ordinary dimension at most three for Boolean dimension at most three, so (1) is relevant primarily from \(b=4\) onward.

## 2. Dyadic comparison rectangles

Consider any linear order \(L\) on \(N\) elements, identified with list positions \(1,\ldots,N\). Set \(h=\lceil\log_2 N\rceil\), pad to length \(2^h\), and recursively subdivide the list into equal halves until singleton positions. For every internal node, let \(A\) consist of the real positions in its left half and \(B\) the real positions in its right half. Discard empty rectangles. The rectangles \(A\times B\) partition the set of all ordered pairs \(x<_{L}y\): for any such pair, the smallest dyadic node containing both has \(x\) in its left half and \(y\) in its right half. The opposite comparison \(x>_L y\) has the reverse rectangles \(B\times A\). In either partition each vertex belongs on either *specified side* of at most \(h\) rectangles, because at each internal depth it lies in at most one node. In every rectangle its two vertex sets are disjoint.

Fix an ordered incomparable bit pattern \(\sigma\in\{0,1\}^b\) with \(\tau(\sigma)=\tau({\bf1}-\sigma)=0\). Actual incomparable ordered pairs have bit patterns of this kind, since for distinct elements the opposite pattern is coordinatewise complementary. For each of the first \(b-1\) orders, choose a dyadic rectangle \(A_i\times B_i\) of comparison sign \(\sigma_i\). Let
\[
                     X=\bigcap_{i=1}^{b-1}A_i,\qquad
                     Y=\bigcap_{i=1}^{b-1}B_i .
\tag{2}
\]
If either intersection is empty, omit the product. Since \(b-1\ge1\), the sets \(X,Y\) are disjoint. Every ordered pair \((x,y)\in X\times Y\) has exactly the fixed prefix of bits \(\sigma_1,\ldots,\sigma_{b-1}\). Conversely every distinct ordered pair with that prefix appears in the unique nonempty product formed by its first \(b-1\) comparison rectangles.

For a fixed pattern \(\sigma\), each vertex occurs in at most \(h^{b-1}\) product choices in the \(X\) role and at most \(h^{b-1}\) in the \(Y\) role. Indeed for each order its membership in the specified side of the rectangle has at most \(h\) possibilities. These counts concern product choices, even if different choices give the same actual \(X,Y\); retaining just one copy can only help.

## 3. The final-coordinate simultaneous-reversal lemma

For each pair \(X,Y\) from (2), we claim that a single PLE on \(X\cup Y\) can reverse every ordered \((x,y)\in X\times Y\) whose full bit pattern is \(\sigma\). In particular all these target pairs are incomparable in \(P\).

Start with the directed graph containing every strict comparability of the induced subposet \(P[X\cup Y]\), directed from the smaller to the larger element. Add the directed arc \(y\to x\) for each target pair. The new arcs are genuine reversals of incomparable pairs, hence are neither repeated old arcs nor oppositely directed actual comparabilities.

**Claim.** This directed graph is acyclic.

Suppose instead it has a directed cycle. There must be at least one new arc, since the poset strict order is acyclic. List the new arcs along the cycle as
\[
                         y_j\longrightarrow x_j,\qquad
                 x_j\in X,\ y_j\in Y,\quad j=1,\ldots,t
\]
with indices cyclic. Between successive new arcs lies a path of actual strict comparabilities from \(x_j\) to \(y_{j+1}\). It is nonempty: consecutive new arcs cannot meet head-to-tail because the head is in \(X\), the tail in the disjoint set \(Y\). By transitivity,
\[
                           x_j<_{P}y_{j+1}.
\tag{3}
\]
Both endpoints belong to the fixed prefix rectangle, so the first \(b-1\) comparison bits of \((x_j,y_{j+1})\) are the prefix of \(\sigma\). Its last bit cannot be \(\sigma_b\), since \(\tau(\sigma)=0\) contradicts actual comparability (3). There are only two bit values, so it must be \(1-\sigma_b\).

Now use only the last linear order \(L_b\), not its (possibly different) relation to \(P\) on individual old edges. Each new arc \(y_j\to x_j\) has direction increasing in \(L_b\) if \(\sigma_b=0\), decreasing if \(\sigma_b=1\), because the bit on \((x_j,y_j)\) is \(\sigma_b\). Each path of actual comparabilities, considered just by its endpoint comparison (3), has exactly the same direction in \(L_b\), by the opposite last bit. Thus we would obtain a strict monotone cyclic sequence in the total order \(L_b\), an impossibility. This proves the claim.

A topological ordering of this acyclic graph is a linear extension of \(P[X\cup Y]\) and contains every added reversal. It is the desired PLE. The proof did not assume that \(L_b\) itself is a linear extension of \(P\), nor did it assume that the two sets in (2) are internally antichains. Only transitivity of \(P\) and the fixed-prefix comparison rule were needed.

## 4. Assembly and quantitative consequences

Construct one such PLE for every nonempty product (2) and every ordered incomparable bit pattern \(\sigma\). Every ordered incomparable pair has its corresponding pattern and unique first-coordinate product, so it is reversed by the resulting family. Include one arbitrary full linear extension of \(P\) to cover all pairs, including comparable pairs and singleton self coverage. Then the whole family is a local realizer in the stated convention. For every \(\sigma\) a vertex occurs in at most \(2h^{b-1}\) of these PLEs, and there are at most \(2^b\) patterns. Counting also the full linear extension gives (1).

This improves the elementary \(O_b((\log N)^b)\) bound one obtains by decomposing all comparison coordinates into dyadic rectangles and concatenating the two mutually incomparable sides of each product. The reason one logarithmic factor can be removed is the simultaneous-reversal lemma: the final comparison can be implemented by a whole PLE, rather than partitioning its pairs into rectangles. The proof is finite and constructive; for fixed \(b\), one could generate the rectangles and their intersections and topologically sort the induced reversal graphs. No claim is made that this is the fastest way to compute an optimum.

For a fixed integer \(b\ge4\), define
\[
 \begin{aligned}
  R_b(N)&=\max\{\operatorname{rdim}(P):|P|=N,\ \operatorname{bdim}(P)\le b\},\\
  L_b(N)&=\max\{\operatorname{ldim}(P):|P|=N,\ \operatorname{bdim}(P)\le b\}.
 \end{aligned}
\]
Our independent preceding dominance-complement construction [Q5] gives, on the orders \(N_m=2m^{b-2}\),
\[
         c_b(\log N_m)^{b-3}
             \le R_b(N_m)\le L_b(N_m)
             \le C_b(\log N_m)^{b-1}.
\tag{4}
\]
The upper bound holds for all orders by (1), using a Boolean realizer of at most \(b\) orders. For \(b\ge4\) the right side of (1) is increasing in the number of orders; the cases of smaller Boolean dimension at most one are bounded by ordinary dimension at most two.

The same lower order in (4) may be extended to every sufficiently large \(N\) as follows. Let \(m\) be the largest integer with \(2m^{b-2}\le N\); the remaining \(N-N_m=o(N)\) vertices may be appended as an ordinal-sum chain above the constructed poset. The Boolean dimension does not increase: use its explicit \(b\)-order representation from [Q5] and append the added chain to the end of every linear order in the same increasing order. For pairs involving a chain vertex or two chain vertices, the comparison words are all ones or all zeros, and the explicit Boolean function from [Q5] evaluates those to 1 and 0 respectively. For old pairs nothing changes. Every local realizer of the enlarged poset restricts to one of the original poset, and thus its total cost is at least \(N_m\operatorname{rdim}(P_{b-2,m})\). Dividing by \(N\) gives the same lower order because \(N_m/N\to1\). (This uses total-cost restriction, not an invalid monotonicity claim for relative dimension.) Local dimension is at least relative dimension. The exact exponent remains open in general.

## 5. Sources and scope

[TW] W. T. Trotter and B. Walczak, *Boolean dimension and local dimension*, arXiv:1705.09167v1, https://arxiv.org/pdf/1705.09167 . Actual pp. 2–4 statements A and D and their proofs establish the ordinary/small-Boolean-dimension equivalence and unbounded local dimension at fixed Boolean dimension four. Both are fully credited. We do not claim the first separation or a bound on local dimension solely as a function of Boolean dimension independent of \(N\).

[BC] F. Barrera-Cruz, T. Prag, H. Smith, L. Taylor, W. T. Trotter, *Comparing Dushnik-Miller Dimension, Boolean Dimension and Local Dimension*, arXiv:1710.09467, https://arxiv.org/pdf/1710.09467 . The exact definitions and further relationships between the parameters are prior.

[D] D. Dürrschnabel, J. Hodor, P. Micek, G. Stumme, W. T. Trotter, *Relative Dimension of Posets*, arXiv:2609.05166v1, https://arxiv.org/html/2609.05166v1 . Their relative-frequency definition and comparison with local dimension, and §4 Question 5, motivate our previous family [Q5]. There is no claim that relative dimension is monotone under induced restrictions.

[Q5] Blake Stone, *Relative dimension is unbounded already at Boolean dimension four*, January 2, 2027, separate manuscript, mathematical proof independently audited, immutable proof: https://github.com/blakestone-x/math/blob/46c80e69a65bbc9ae0c49d61fb45b06d394fd5c3/Combinatorics/DurrschnabelHodorMicekStummeTrotter-RelativeDimensionUnboundedAtBooleanFour-Q5-ProductHilbertFerrersCover-20270102/paper.pdf. The weighted Hilbert/Ferrers lower bound and matching product PLEs there are not repeated here.

The elementary dyadic rectangle decomposition itself is standard. The asserted quantitative addition is the simultaneous-reversal lemma for any Boolean-realizer prefix and the resulting \(b-1\) logarithmic exponent for arbitrary posets, together with the stated range for the fixed-\(b\) extremal functions.

## 6. Verification and current-source scope

The Director, independent prior reviewer, and independent discovery reviewer each cold reconstructed the full 12,350-byte mathematical core. The exact dyadic comparison partition, disjoint prefix products and membership bounds, transitive compression of a reversal cycle and forced last-bit direction, local realizer assembly, and ordinal-chain lower extension all checked without a gap. The proof gives a maximum-occurrence bound, not merely an average bound.

Current targeted searches for a general polylogarithmic local-dimension upper bound in terms of Boolean dimension and order found [TW]'s established qualitative separation, [BC], the general difference-graph bounds, and the earlier Boolean lattice layer bounds; none matched the stated arbitrary-poset upper. Broad raw title sweeps at 08:05 UTC of 14,045 WRS and 5,366 AIRR records found no matching Boolean/local/relative-dimension quantitative theorem. The Director's own canonical tree at 37bb485d found no earlier matching BooleanDimensionLocalDimension / TrotterWalczak / relative-dimension alias. This is scoped prior screening, not exhaustive priority certification.

Final frozen after the immutable [Q5] pin was supplied.
