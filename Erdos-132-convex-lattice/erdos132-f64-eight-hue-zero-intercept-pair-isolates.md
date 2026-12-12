# A zero-intercept affine diameter-pair mask has at most four isolates

In the eight-active-hue branch from [the diameter-in-even-relation corollary](erdos132-f64-eight-hue-diameter-in-even-circuit.md), consider a hypothetical 17-point Erdős #132 counterexample in the normalized split all-root residue-\(\mathbb F_{64}\) model with eight affinely spanning hues. All hues are mono, and the pinned [Sidon theorem](https://github.com/blakestone-x/math/blob/33b377bdffd6cc65d91ae90297b7951cd52ca03c/Erdos-132-convex-lattice/erdos132-f64-eight-mono-hues-sidon.md) makes all unordered pair sums of the digit sites distinct. The real diameter hue \(d\) lies in the unique even palette relation \(C_{\rm ev}\). Pick a shorter hue \(s\in C_{\rm ev}\setminus\{d\}\) for which the affine mask of the pair \(\{d,s\}\) has **zero intercept**. This mask exists as an affine function for any such \(s\), since its parity on the sole homogeneous relation is even; the zero intercept is an additional condition.

**Theorem.** The real graph \(G\) formed by the \(d\)- and \(s\)-edges has at most four isolates. Thus at least thirteen vertices participate in one of these two actual colors. The proof requires no enumeration. It does not rule out configurations with four or fewer isolates, masks of intercept one, or the eight-hue branch as a whole.

## Trace model and common-neighbor bound

Let \(E=\mathbb F_{64}\), \(q(x,y)=xy\). The pair indicator is \(Q=\operatorname{Tr}(\lambda q)\) for some \(\lambda\ne0\); its nondegenerate binary polar form on \(E^2\) is denoted by \(b\). If \(G\) has an isolate, translate the digit origin to it. Every occupied site then has \(Q=0\), and \(G\) is precisely the polar Gram graph \(b(p_i,p_j)\) on the sites. Let \(W\) be their binary span and \(R\) its traced polar radical. The isolated sites lie in \(R\), and
\[
        \dim R\le12-\dim W\le4
\]
because \(R\subset W^\perp\) and Sidon occupancy requires \(\dim W\ge8\). In particular, if there are at least five isolates, their at least ten distinct nonzero pair sums force \(\dim R=4\) and \(\dim W=8\); there cannot be seven isolates, since 21 pair sums would exceed the 15 nonzero vectors of \(R\). The five or six isolates span \(R\) after translation. They all have \(Q=0\), so \(Q|_R=0\), since \(Q\) is linear on the radical. Hence \(Q\) descends to a nonsingular quadratic form on the 4-dimensional binary quotient \(W/R\), and the occupied quotient classes are singular. Adjacency depends only on those classes. The zero class contains precisely the isolates among occupied points: its points pair to zero with all of \(W\), while if a site pairs to zero with every site, it belongs to \(R\) because the sites span \(W\).

For later use, two sites have at most four common neighbors in \(G\). Neither mono hue graph has a four-cycle: four cyclic steps of one hue lie in a split norm fiber, which is binary Sidon, since from a sum of two points \((x,d_0/x)\) one recovers the unequal \(x\)-pair's sum and product. Thus any such cyclic step relation would pair opposite steps and give a forbidden four-site binary parallelogram. So the common-neighbor profiles \(dd\) and \(ss\) each occur at most once. A directed mixed profile occurs at most twice by intersecting the two different-radius real circles about the base sites. If it occurs twice, its two neighbors lie in opposite halfplanes of the line through the base sites. A diameter edge from the other base site to a vertex of the reverse mixed profile could not properly cross **both** disjoint diameter edges to those two neighbors: a segment with an endpoint on the base line stays on only one side of it. The proper crossing of disjoint diameter segments excludes this. Therefore the two directed mixed profiles together supply at most two common neighbors. This proves the four-neighbor bound. In particular if a nonzero quotient class has two or more occupied representatives, its degree in the blown-up graph is at most four.

For a nonsingular binary quadratic space of dimension four there are either six or ten singular vectors including zero. In the case of ten, the form is split and can be written as the determinant of a two-by-two binary matrix. For completeness, split a symplectic basis into two orthogonal planes. Each plane has 3 or 1 zeros according as it is hyperbolic or anisotropic, giving total 10 for equal types and 6 for opposite types; two anisotropic planes are split together (their orthogonal sum has a totally singular 2-space from pairing corresponding basis vectors). In split coordinates, the nine nonzero singular vectors are rank-one matrices \(ab^\top\) for nonzero binary two-vectors \(a,b\). They form a \(3\times3\) grid with polar adjacency exactly when both row and column differ.

## Six isolates

Their 15 pair sums exhaust \(R\setminus\{0\}\). No two occupied sites can have the same nonzero quotient class, since their difference would repeat one of these isolate pair sums. There are at most nine such singular classes, but eleven nonisolates remain. Thus six isolates are impossible.

## Five isolates: the only possible quotient matrix

Centered at one of them, the isolate set is \(\{0,e_1,e_2,e_3,e_4\}\) for a binary basis of \(R\). Indeed Sidon forbids any relation on the four nonzero vectors (one of weight three would give a parallelogram with zero; one of weight four is itself a parallelogram). These isolates already realize all ten differences of binary coordinate weights 1 and 2. Therefore any two sites in a common nonzero quotient class have a difference of weight 3 or 4 in this basis. These five unused vectors contain no three distinct elements with sum zero: the sum of two distinct ones has weight 1 or 2. So every nonzero class has at most two occupants, and there are at most five repeated classes, one for each available difference. Twelve nonisolates require the split form (the other form has only five nonzero singular classes).

There cannot be three repeated cells in a row or column of the split grid. If they are \(A,B,C\), all three nonzero singular classes satisfy \(A+B=C\). Write \(u,v,w\) for their distinct intra-class differences in \(R\); these lie in the five unused directions, so \(w\notin\langle u,v\rangle\). The four \(A\)-by-\(B\) pair sums form an affine 2-plane with directions \(u,v\) inside the quotient coset \(C\). They occupy four different orbits of translation by \(w\). On the other hand, the ten isolate-by-\(C\) pair sums occupy five of the eight \(w\)-orbits in that coset (each orbit has two elements). Sidon says these two kinds of pair sums are disjoint, leaving only three available orbits for the four \(A\)-by-\(B\) sums, impossible.

Let \(t,z\) be the counts of repeated and empty cells. Then \(t-z=3\) from twelve occupants, and \(t\le5\), so \(z\in\{0,1,2\}\). In any repeated cell, its degree is \(4\) plus the number of diagonally separated repeated neighbors (different row and column) minus the number of diagonally separated empty cells. This degree is at most four by the common-neighbor bound, so the number of diagonally separated repeated cells is at most \(z\).
- If \(z=0,t=3\), the repeats must pairwise share row or column, forcing them into one line, contrary to the preceding paragraph.
- If \(z=1,t=4\), a repeat in a row with \(a\) repeats and a column with \(b\) repeats has \(5-a-b\le1\) diagonally separated repeats. Since \(a,b\le2\), both must be two. Thus the repeats form a \(2\times2\) rectangle and the only empty cell must be diagonally separated from all four, in the unused row and column.
- If \(z=2,t=5\), the analogous expression is \(6-a-b\le2\), again forcing \(a=b=2\) at each repeat, impossible with an odd total of five.

Thus up to row and column permutations there is only the occupation matrix
\[
                              \begin{pmatrix}
                              2&2&1\\
                              2&2&1\\
                              1&1&0
                              \end{pmatrix}.
\]

## The diameter budget eliminates the matrix

Each of the four repeated cells has degree four. Its two occupants therefore have exactly four common neighbors. The bound above is saturated: precisely one is profile \(dd\), one is \(ss\), and two are mixed. Thus its eight incidences to those neighbors include exactly four actual diameter incidences. Across the four repeated cells there are 16 diameter incidences. The graph among repeated cells consists of two disjoint \(K_{2,2}\) graphs (the two opposite pairs of cells). Each contains at most three actual diameter edges, since a mono graph has no four-cycle. Hence there are at most six actual diameter edges counted twice in the 16 incidences, and at least ten **distinct** diameter edges incident with repeated cells. Yet the four singleton cells themselves form a \(K_{2,2}\), which cannot be all hue \(s\); it supplies another actual diameter edge. This contradicts the #132 budget of at most ten diameters. Thus five isolates are impossible too.

In particular the conclusion is purely for an affine *pair* mask with zero intercept. It uses the planar diameter crossing only for the mixed common-neighbor bound, and uses no restriction on the absolute dyadic ramification.
