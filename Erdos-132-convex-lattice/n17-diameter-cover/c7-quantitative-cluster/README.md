# A quantitative cluster obstruction near collapsed diameter cycles

**Proposition.** Let \(S\) be a planar set of 17 points with diameter 1, and assume every distance other than the diameter occurs on at least 18 unordered pairs. Let \(Q\) be a regular triangle or regular pentagon of diameter 1. Suppose each vertex of \(Q\) has a representative of \(S\) within \(\delta\), and every squared distance of \(S\) is within \(\eta\) of a squared distance in the nominal palette \(P\), including zero. For the triangle, \(P=\{0,1\}\); for the pentagon, \(P=\{0,\ell,1\}\) with \(\ell=(3-\sqrt5)/2\). If \(\eta+3\delta\le1/100\), then the triangle and the pentagon cases are both impossible when at most five actual positive levels are near zero.

This is a quantitative exclusion, including entire boxes satisfying its hypotheses. A sampled nearly collapsed geometry does not prove the hypotheses on a whole branch.

## Exact three-anchor reconstruction

Translate \(q_0\) to zero. Use \(q_1,q_2\) as a linear basis with Gram matrix \(G\). For the triangle take
\[
 G=\begin{pmatrix}1&1/2\\1/2&1\end{pmatrix}.
\]
For the pentagon take the first three vertices in diameter-star order, so
\[
 G=\begin{pmatrix}1&\ell/2\\\ell/2&\ell\end{pmatrix}.
\]
In this basis the two remaining pentagon coordinates are \(((\sqrt5-1)/2,(1-\sqrt5)/2)\) and \(((\sqrt5-1)/2,1)\). The exact sum of the entrywise absolute values of \(G^{-1}\) is less than 9 in both cases.

Write \(e=\eta+3\delta\). For \(z\in S\) and each nominal anchor \(q_j\), choose a nominal label \(r_j\in P\) for its squared distance to the actual representative. If \(z\) is that representative, choose zero. Since its distance to the representative is at most one, the error in \(|z-q_j|^2\) is at most
\[
 \eta+\delta(2+\delta)\le e .
\]
Solve for the hypothetical \(x\) of the nominal first three labels by linear reconstruction:
\[
 \langle x,q_i\rangle=(|q_i|^2+r_0-r_i)/2,\quad i=1,2.
\]
Both scalar products of \(x-z\) with the basis vectors have absolute value at most \(e\). The inverse Gram bound gives \(|x-z|\le3e\). For any nominal anchor the squared-distance change from \(z\) to \(x\) is at most \(3e(2+2\delta+3e)<7e\) when \(0<e\le1/100\). Therefore \(|x-q_j|^2\) is within \(8e\) of the chosen nominal value; the zero-error case follows directly.

The exact checker enumerates the \(2^3\) or \(3^3\) first-three choices in their Gram basis. Each yields either a nominal vertex or a discrepancy of at least \(1/3\) (triangle) or \(1-2\sqrt5/5\) (pentagon). For the first three anchors the discrepancy is measured from the prescribed value, and for any subsequent anchor it is measured from the nearest palette value. Both gaps exceed \(8/100\), so \(x\) must be a nominal vertex. This puts \(z\) within \(3e\) of that vertex, and the nominal neighborhoods are disjoint. All are nonempty because of the anchor representatives.

## Count the pairs that can use short distances

Two points in the same cluster have squared distance at most \(36e^2\). This is below any positive nominal level minus \(\eta\). Two points in different clusters have distance at least \(\sqrt{\min(P\setminus\{0\})}-6e\), whose square is more than \(\eta\). Thus exactly the near-zero levels occur within clusters; they cannot occur across clusters. Let their number be \(q\). If \(q=0\), every cluster is a singleton.

The exact small planar distance bounds used here are \(3,5,7,9,12\) points for at most one through five distances, respectively; for two through five see [Erdős–Fishburn, Theorem 1](https://doi.org/10.1016/0012-365X(95)00153-N). Each cluster therefore has at most \(2q+1\) points for \(q\le4\) and 12 for \(q=5\). With three nonempty clusters and \(q\le2\), or five and \(q=1\), these bounds already preclude 17 points. Otherwise, the maximum total within-cluster pair count is as follows.

| Nominal shape | \(q\) | Maximum within-cluster pairs | Required pairs |
| --- | ---: | ---: | ---: |
| Triangle | 3 | 45 | 54 |
| Triangle | 4 | 57 | 72 |
| Triangle | 5 | 72 | 90 |
| Pentagon | 2 | 30 | 36 |
| Pentagon | 3 | 42 | 54 |
| Pentagon | 4 | 46 | 72 |
| Pentagon | 5 | 67 | 90 |

For example the triangle with \(q=3\) has cluster sizes at most seven, so the convex sum of binomial pair counts is maximized at sizes 7, 7, 3. The checker enumerates all positive cluster sizes summing to 17. Since the diameter cannot be near zero, every one of the \(q\) short levels must occur at least 18 times by hypothesis. The inequalities give contradictions.

## Application to the five-deficit diameter seven-cycle

Use the [all-eight palette and maximal-multiplicity exclusion](../c7-five-deficit-all-eight/README.md). Assume the physical rank word and all chord labels match one of the following nominal patterns: a triangle with nominal turn deficits \(0,0,0,0,\pi/3,\pi/3,\pi/3\), in some order, or a pentagon with nominal turn deficits \(0,0,\pi/5,\pi/5,\pi/5,\pi/5,\pi/5\), in some order. The seven nominal cumulative edge positions must include every vertex of the corresponding regular polygon, and every physical palette level must have a nominal virtual angle corresponding to that polygon's zero-inclusive palette. This nominal geometry and consistency must be tested or proved, not assumed just from the multiset of turns.

If every old and novel virtual angle is within \(\theta=1/3500\) radians of its prescribed value, align the first edge exactly. The seven turn errors sum to zero, so the prefix of length \(j\) has magnitude at most \(\min(j,7-j)\theta\). The six edges used to reach the last vertex have prefix indices zero through five. The position error is therefore at most \(11\theta\), by \(|e^{ia}-e^{ib}|\le |a-b|\). The squared palette values \(2-2\cos t\) differ by at most \(2\theta\), so \(e\le35\theta=1/100\). An exact normalized tolerance of \(1/11000\) in units of \(\pi\) suffices. The initial interval integration uses the more conservative tolerance \(1/21000\).

For the triangle, the three nonzero nominal occurrences require at least two distinct old ranks, since the physical maximum occurs at most twice. There are at most three old ranks assigned to zero. The mandatory largest novel angle cannot be assigned to zero because it exceeds the largest old angle, leaving at most one further novel near-zero level. For the pentagon, the two zero nominal occurrences give at most two old short levels and again at most one novel short level. Thus the respective limits of four and three apply. None of these neighborhoods can support the required 17-point configuration. This does not rule out physical seven-cycles elsewhere or without the distance-frequency hypothesis.

**Replay:** run the accompanying Python checker with SymPy 1.14; all comparisons in the quadratic field use rational arithmetic and exact signs.
