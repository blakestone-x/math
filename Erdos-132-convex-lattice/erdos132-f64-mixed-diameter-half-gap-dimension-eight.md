# The mixed-diameter half-valuation lane has site dimension at least eight

**Theorem.** Assume the [mixed-diameter setting and notation](https://github.com/blakestone-x/math/blob/6a1564542dca69fbf99acd47357f7a160e3fbdc4/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-distinct-step-gap-obstruction.md): 17 planar points, the split all-root \(E=\mathbb F_{64}\) residue model, seven active hues forming a binary affine basis, no four real points collinear and no seven real points concyclic. Actual diameter \(D\) and shorter distance \(S\) are the two colors of the mixed hue \(d\). Let \(A,B\) be their normalized squared values, \(e=v(2)\), and \(C\) the unique odd palette relation. Assume \(d\notin C\), \(v(A-B)=e/2\), and the #132 multiplicity premise: exactly eight actual squared colors, seven shorter ones each occurring at least 18 times. Then the 17 digit sites have binary affine direction span of dimension **at least eight**.

This result rules out dimension seven in the half-valuation exceptional lane. It does not rule out the lane in higher dimension, the full valuation \(v(A-B)=e\), or \(d\in C\).

## Kite blocks and their distinct diameter edges

Distinct diameter steps are automatic here. The pinned [mixed-diameter separation theorem](https://github.com/blakestone-x/math/blob/0fa95cef1114f2d59c56cff44cf757c6ca4a2eb4/Erdos-132-convex-lattice/erdos132-f64-seven-hue-diameter-step-separation.md) shows that a repeated diameter-step pair would give an anchor binary parallelogram with all six hues \(d\). Its odd anchor parity would be \(\{d\}\), contrary to the pinned [odd-circuit bound](https://github.com/blakestone-x/math/blob/0fa95cef1114f2d59c56cff44cf757c6ca4a2eb4/Erdos-132-convex-lattice/erdos132-f64-seven-hue-odd-circuit-parity.md) \(\lvert C\triangle\{d\}\rvert\le2\), since \(d\notin C\) and \(|C|\ge3\).

Every binary parallelogram is a two-split kite. Indeed, by the pinned gap proof the noncentral one-split case requires \(d\in C\), the central one-split case has \(v(A-B)=e\) when \(d\notin C\), and the three-split case also has valuation \(e\). Thus there are exactly two split opposite pairs, whose actual lengths are each \(D,S\); the other two opposite edges are the equal perpendicular kite diagonals. Their normalized squared color is \(H\) of hue \(h\in C\) by the pinned gap obstruction's four-cycle parity result, in particular \(h\ne d\). Each kite block uses two actual diameter edges.

Every digit step has multiplicity at most two. For a step of hue \(d\), any pair of equal-step edges is an opposite pair in a kite, hence must split \(D,S\). Three occurrences would include two equal actual lengths, impossible. For a step of any mono hue, any equal-step edge pair in a block must be the remaining opposite pair, the equal perpendicular real diagonals. Three occurrences would therefore give three pairwise perpendicular nonzero real vectors in a plane, also impossible. Equal-step edges cannot share an endpoint, because all digit sites are distinct.

Each block now has three doubled steps, and each doubled step comes from one block. Different blocks share at most one site; in particular they share no actual diameter edge, since a common edge would have two different opposite equal-step partners. Hence their number \(P\) satisfies
\[
                         P\le \lfloor m_D/2\rfloor\le5.
\]
There are exactly \(136-3P\ge121\) distinct nonzero steps, excluding dimensions at most six immediately. If \(P=0\), all 136 pair sums are distinct, already forcing dimension at least eight; below assume \(P>0\) so that a fixed kite hue can be chosen.

## Fixed mono outsider incidence

In every block the kite equation is
\[
                    \frac{(A-B)^2}{2}=H(A+B-H).
\]
The left side is integral of valuation zero because \(2v(A-B)=e\). Reduction gives \(h^2=\overline{(A-B)^2/2}\), so \(h\) is the same for all blocks by injectivity of squaring in \(E\). The internal opposite hue list is \(d,d,h\); hence \(|C|=3\), and the outside parity set is \(C\triangle\{h\}=C\setminus\{h\}\). Choose either of these two hues and call it \(\rho\). It is mono since \(d\notin C\). No block contains an edge of hue \(\rho\), and every outsider has an odd number of such edges to every block. Thus its adjacency matrix \(A_\rho\) over \(\mathbb F_2\) satisfies
\[
                           (I+A_\rho)\mathbf1_T=\mathbf1
\]
for every block \(T\). The frequency premise gives \(m_\rho\le28-m_D\).

## Transfer of the audited dimension-seven Fourier contradiction

The [incidence and Fourier theorem](https://github.com/blakestone-x/math/blob/52eb950fbdc6c449230be9e5f646db44304b80c0/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-gap-incidence-fourier.md) calculates dimension-seven moments using only step multiplicity at most two, the fact that three doubled steps correspond to each block, and the site count 17. These hypotheses hold here. Therefore its fourth-moment inequality again forces \(P\ge5\) in dimension seven. Thus only \(P=5,m_D=10\) would be possible here, and \(m_\rho\le18\).

For clarity, the pinned exclusion of \(P=5\) uses only the foregoing digit and graph properties, not the full-valuation geometry of that manuscript. After translating by the binary sum of occupied sites, the Walsh histogram yields either an occupied zero and all five blocks through it, or an unoccupied zero and ten unordered zero-sum triples. In the first case their five exclusive triples are disjoint; every pair requires at least three \(\rho\) edges between them because the shared center has no \(\rho\) edge into either block. That would require at least 30 edges. In the second case the triple-intersection graph is bipartite because \((I+A_\rho)\mathbf1_T=\mathbf1\) forces every dependency among block toggles to use an even number of blocks. Its maximum degree is three (no site in three triples), and it has no four-cycle: no four distinct block indicators sum to zero since blocks meet in at most one point, while alternating equal toggles in a square would contradict the distinct exclusive vertices of its four triples. Ten triples then force at least 13 intersections on at most 17 sites, but a bipartite degree-three graph on ten vertices without a four-cycle has at most 12 edges, by the unordered-neighbor-pair count on a \(5+5\) split. Both cases are impossible.

This excludes dimension seven and proves the result. Separately, any kite block requires \(\sqrt{-1}\) in the exact local field: normalize the integral split coordinates of one of its perpendicular equal diagonals to \((1,1)\), so the other has the form \((\iota,-\iota)\) with \(\iota^2=-1\).