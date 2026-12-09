# Ordered diameter forests and a finite completion over fixed endpoints

## Scope and result

Let \(X\) be a hypothetical 17-point counterexample to the first question in [Erdős–Pach #132](https://www.erdosproblems.com/132): at most one realized distance has multiplicity at most 17. Normalize the diameter to 1. Assume the diameter graph is a forest, with maximum degree at most three for the numerical ledger below. The [diameter-cover obstruction](../README.md) gives \(\tau\ge4\) and exactly seven common distances, each occurring at least 18 times, besides diameter 1. Hence the number \(m\) of diameter edges lies in \([4,10]\). Let \(E\) be the set of their endpoints. Then \(s=|E|=m+k\), where \(k\) is the number of nontrivial components, and \(s\ge8\) by bipartite matching–cover duality.

Every such configuration has an ordered diameter word, with successive steps advancing the first endpoint, the second endpoint, or both. A finite ledger gives **1,482 necessary word orbits** after the elementary degree, order, and cover filters. A gap in a component is the angularization of a common distance, with all component gaps together summing to strictly less than \(\pi\). The same angularization gives further strict inequalities between same-chain chords and prescribed gaps. Moreover, once the coordinates of \(E\) are fixed, a finite construction recovers a superset of all possible remaining points **without first knowing the seven common lengths**. The word count is not a geometric classification, and this does not exclude the forest branch.

## 1. A projective seam

If \(vw\) is a diameter and \(u=v-w\), then \(v\) is the unique maximum of \(u\cdot p\) on \(X\), and \(w\) the unique minimum. Indeed \(u\cdot(p-w)\le |p-w|\le1\); equality forces \(p=v\). In particular every point of \(E\) is a strict hull vertex, any three of them are noncollinear, and there is at most one diameter in a specified unoriented direction.

At \(v\in E\), take the shorter closed outward arc joining the most extreme incident directions \(v-w\). All these directions are within an arc of length at most \(\pi/3\). In fact their shorter pairwise angular separations are at most \(\pi/3\), because the corresponding neighbors lie on the unit circle about \(v\) and have pairwise distances at most 1. With one of the incident directions as zero, all direction angles lie in \([-\pi/3,\pi/3]\); the shortest separation of the least and greatest representatives is their difference, which must therefore itself be at most \(\pi/3\). For a leaf this arc is a singleton. Every vector throughout the arc is a direction of unique maximum at \(v\): in the interior it is a positive linear combination of the two extreme normals. Write \(I_v\) for the projection of this arc to the projective direction circle \(\mathbb R/\pi\mathbb Z\).

If distinct projected arcs intersect at an endpoint of either, that direction is a diameter direction incident to each of their vertices: the endpoint is an actual diameter direction, and its two unique support vertices are exactly the endpoints of that diameter. The positive-length arcs have disjoint interiors. Otherwise two arcs, each of length at most \(\pi/3\) on a circle of circumference \(\pi\), would intersect in an interval of positive length, whose two distinct boundary positions are arc endpoints. This would give two different directions for one diameter edge. If the positive-length arcs covered the whole direction circle, they would consequently tile it by successive touching endpoints. There would be at least three arcs, hence the successive diameters would make a cycle, contrary to the forest hypothesis. The finitely many leaf singleton arcs cannot fill an open gap in a finite closed union. Choose a seam outside all \(I_v\).

Orient each diameter direction inside the open semicircle \((\theta,\theta+\pi)\) beginning at the seam. Each vertex always has the same role in every incident diameter (minimum or maximum along that orientation), as its whole outward arc is on one of the two sides of the seam before projection. Denote the minimum endpoint by \(A\), maximum by \(B\), and sort all edges by increasing oriented angle. The two endpoint lists evolve monotonically and have no repeats except consecutive ones. For example, in the \(B\)-list a vertex can only occur while the oriented direction is in its outer arc, and anywhere between two occurrences a diameter has that same unique support vertex. The same reasoning with the opposite directions applies to the \(A\)-list. Equivalently the two lists follow two contiguous chains in the cyclic convex hull order restricted to diameter endpoints; this also follows directly by sweeping the normal fan, since the used \(A\)-normals and \(B\)-normals belong to disjoint semicircles.

## 2. The exact word ledger

Between consecutive edges write \(L\) if only \(A\) changes, \(R\) if only \(B\) changes, and \(B\) if both change. Each changed endpoint is a fresh vertex. A \(B\)-step therefore breaks between two components, whereas each \(L\)- or \(R\)-step joins the previous edge within a component. Each word of length \(m-1\) conversely builds an abstract forest, starting with a single edge and creating the fresh endpoints as indicated. Its nontrivial components are the \(L,R\)-words cut at the \(B\)'s, including empty blocks for isolated edges. Its endpoint count is \(m+k\).

Changing the seam into the angular interval between two successive component blocks is always possible. If some \(I_v\) met the open interval between the two consecutive edge directions there, then its endpoints, which are themselves actual edge directions, would force it to contain both bounding directions. This would put \(v\) on both edges, which are in different components. Moving the seam by one block sends
\[
(w_1,w_2,\ldots,w_k)\longmapsto (w_2,\ldots,w_k,\overline w_1),
\]
where the bar swaps \(L,R\), since the relocated block has its edge directions translated by \(\pi\) and both endpoint roles exchanged. After \(k\) moves this swaps all \(L,R\); after \(2k\) it restores the word. Reversing the word via a reflection is also allowed. The verifier uses the lexicographically least word among these shifts and their reversals.

The verifier traverses the \(3^{m-1}\) strings, rejects endpoint count above 17 or degree above three, and computes maximum matching size by greedy leaf deletion (a maximum matching can be adjusted to contain the leaf's edge, then remove both endpoints). Remove words with maximum matching below four, equivalently cover below four by König's theorem. This gives:

| \(m\) | Ordered words | Word orbits |
|---:|---:|---:|
|4|1|1|
|5|15|3|
|6|105|14|
|7|463|51|
|8|1,545|145|
|9|4,542|373|
|10|12,750|895|
|Total|19,421|1,482|

No realizability assertion is used or made by this verifier. Run `node verify.js` to reproduce the finer split of these counts by component count, matching number, and number of degree-three vertices.

## 3. Angular and algebraic parametrization

Use complex plane coordinates, and write the ordered unit edge vectors as \(u_i=e^{it_i}\) from \(A\) to \(B\). A step \(L\) moves \(A\) by \(u_i-u_{i+1}\); a step \(R\) moves \(B\) by \(u_{i+1}-u_i\). Since the same-side endpoints are distinct, are at distance at most 1, and cannot be a diameter (they have the same role in all diameters), the angular gap is exactly the angularized common distance
\[
t_{i+1}-t_i=\alpha_j:=2\arcsin(\ell_j/2)\in(0,\pi/3),
\]
where \(\ell_j\) is their distance. Here the ordered angles lie in a single interval of length \(\pi\), where \(2\sin(x/2)\) is strictly increasing for a positive gap. The sum of the \(m-k\) gap angles at the \(L,R\)-steps is less than \(\pi\).

For two \(A\)-endpoints in the same component, let \(D\) consist of the gap intervals of the selected \(L\)-steps between them. Then their displacement is, up to sign, \(\int_D i e^{it}\,dt\); use \(R\) instead for two \(B\)-endpoints. Put \(\Omega=|D|\). The norm of the integral is at most \(2\sin(\Omega/2)\), with equality if and only if \(D\) is a single contiguous arc up to endpoints. In fact project in the direction of the integral if it is nonzero. Among all subsets of the circle with measure \(\Omega\), the integral of this cosine projection is maximized on the centered arc of measure \(\Omega\): values inside the arc are at least \(\cos(\Omega/2)\), and outside at most this value, with equality only at boundary points. The zero integral has strict inequality for \(\Omega>0\). This proves
\[
2\arcsin(|P-Q|/2)\ \le\ \sum_{i\text{ selected}} (t_{i+1}-t_i),
\]
with strict inequality when an opposite-letter gap separates two selected intervals. In particular \(LL\) and \(RR\) force exact additive angular relations between common labels, whereas an interleaved same-chain chord gives a strict inequality. These are linear constraints on angularized distances once labels are assigned.

For each component choose a translation and an initial unit vector; then the word and its assigned gap labels determine all endpoints of that component. The relative order and diameter inequalities must still be imposed. Alternatively put \(z_j=e^{i\alpha_j}\), \(|z_j|=1\); the later unit vectors are the initial vector times the corresponding products of \(z_j\). All endpoint positions are then sums and differences of these products and initial translations. This gives a real algebraic parametrization after writing complex numbers in real and imaginary parts, with the unit-circle equations and angular-order guards. It does not assert finiteness of the endpoint parameters.

## 4. Finite recovery of all isolated vertices over a fixed endpoint geometry

Write \(\Lambda\subset(0,1)\) for the common **squared** lengths already occurring between endpoints in \(E\). Call a common squared length hidden if it is not in \(\Lambda\), and let their number be \(q\). Since all hidden lengths occur at least 18 times and every realizing pair touches \(X\setminus E\),
\[
q\le \left\lfloor\frac{136-\binom{s}{2}}{18}\right\rfloor,\qquad q\le4.
\]
The latter inequality follows from [Erdős–Fishburn, Theorem 1](https://doi.org/10.1016/0012-365x(95)00153-n): at most seven planar points determine at most three distances. Thus \(E\) has at least four distances, including diameter, and \(|\Lambda|\ge3\). No pair joining an isolated vertex to any endpoint can have length 1.

Construct a pool \(F\) over the fixed \(E\) from:
* intersections of two circles whose centers are distinct points of \(E\) and whose squared radii lie in \(\Lambda\);
* intersections of a circle of this kind with a perpendicular bisector of two distinct points of \(E\);
* circumcenters of triples of \(E\), and point intersections of two distinct nonparallel perpendicular bisectors of pairs of \(E\).

These are finite sets. An isolated vertex with two known radii lies in \(F\). One with exactly one known radius lies on the corresponding circle and also a hidden bisector by pigeonhole (\(s-1>q\)). One with no known radii belongs to a circumcenter whenever three of its hidden radii agree. In particular \(F\) suffices when \(s\ge9>2q\). When \(s\ge11\) a different pool can be used, since \(s>2+2q\): from three anchors one can use either three known radii (two subtracted circle equations with an invertible matrix) or three equal hidden radii. At \(s\ge16\) there are fewer than 18 pairs touching the complement, hence no hidden radius at all; a single noncollinear triple gives at most \(7^3\) candidate positions.

The only remaining possibility is \(s=8,q=4\) with zero known radii and each hidden radius realized exactly twice from the point to \(E\). Four disjoint pairs of endpoints then give four bisectors through the point. Unless these bisectors coincide, two are distinct and nonparallel, so the point is already in \(F\). If they do coincide, the common line is a reflection symmetry axis of \(E\).

There is at most one reflection axis in the present application. Every axis of \(E\) passes through its centroid, which is not in \(E\) since the points are extreme. Two distinct axes would give a nonidentity rotation preserving \(E\). Every point orbit then has its full order, so this order divides eight and is even. A power of the rotation is central inversion. For a centrally symmetric diameter-one set \(E\), the greatest centered radius is \(1/2\) (take the diametral upper bound and a most distant antipodal pair). All its diameter endpoints lie at that radius by the equality case of the triangle inequality. Here every point of \(E\) is a diameter endpoint, so \(E\) would place eight points on one circle, excluded by the [eight-cocircular theorem](../eight-circle-reductions.md).

On a single possible axis the exceptional added points have one fixed common value of \(\sum_{v\in E}|P-v|^2\), namely twice the sum of the four hidden squared lengths. The sum is a quadratic in the coordinate along the axis with leading coefficient 8, so any actual completion has at most two exceptional points. At most \(16+15=31\) unordered pairs of \(X\) touch them, whereas all four hidden lengths together require at least 72 pairs. Thus at least one true hidden squared length occurs between distinct points of \(E\cup F\). Compute the finite superset of these lengths by taking all squared distances in \((0,1)\setminus\Lambda\) amongst \(E\cup F\). Each exceptional point has this true hidden radius to some anchor, so is obtained by intersecting the single axis with a circle centered at a point of \(E\) of one of these finite squared radii. Adding those intersections to \(F\) completes the construction. This argument does not numerically specify any hidden radii and does not substitute a sample for the full extension.

As further exact filters, endpoint multiplicities \(h_j\) of the seven common squared lengths (zero for a hidden label) must satisfy
\[
\sum_{j=1}^7\max(0,18-h_j)\le136-\binom{s}{2}.
\]
Every complete common multiplicity lies between 18 and \(28-m\), since the diameter uses \(m\) pairs and six other common distances use at least 108. In particular all seven common multiplicities must be exactly 18 when \(m=10\).

## Scope of the residual

The continuous geometry of the ordered diameter endpoints is still unresolved. Fixing it makes the extension completely finite; the uncolored word ledger and angular relations do not solve its remaining parameter regions. The cited eight-cocircular result is only used to handle the possible second reflection axis in the \(s=8\) completion. The ordered direction argument and angular bounds apply to arbitrary planar diameter forests, regardless of maximum degree.
