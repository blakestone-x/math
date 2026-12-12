# Exactly four factor types: the three fixed four-angle spectra are impossible

**Scope.** Let the diameter graph of a hypothetical 17-point Erdős–Pach #132 counterexample consist of five disjoint unit edges and seven isolates. Among the ten pairs of diameter edges suppose there are exactly four retained monic pair-factor types. The three fixed projective-angle spectra \(\{1,2,3,4\}/n\) for \(n=8,9,10\), in units of the projective circumference, are impossible. The previously classified continuous angular families and the two- and three-angle spectra are not part of this packet.

The proof uses only the ten endpoints, their at most seven nondiameter lengths, and the [eight-circle exclusion](../eight-circle-reductions.md). In fact it excludes all such endpoint sets having at least two distinct midpoints, independent of the other seven vertices.

## Retained factors distinguish the entire distance block

For unit segments \(AB,PQ\), write \(a=|A-P|^2,b=|B-P|^2,c=|A-Q|^2,d=|B-Q|^2\). The retained factor convention of the [four-diameter audit](../four-disjoint-diameters-four-parameter/README.md) comes from
\[
  -\frac12\det\begin{pmatrix}
     2&1+a-b&1+c-d\\
     1+a-b&2a&a+c-1\\
     1+c-d&a+c-1&2c
  \end{pmatrix}.
\]
After substituting labels, discard the affine factors of strict sign on the open unit box and make the unique remaining irreducible factor monic. Its variables are exactly the labels in the ordered block.

The eight node relabelings obtained by independently swapping the two endpoints of either segment and by exchanging segments act as the square's dihedral group \(D_4\) on the slots: they preserve the unordered opposite pairs \(\{\{a,d\},\{b,c\}\}\). The retained factor classes are **exactly** the \(D_4\)-orbits of ordered blocks with their actual named labels. To see this, for each support size \(s=1,2,3,4\), loop through all surjections of the four slots onto a fixed ordered support of size \(s\). Factor the determinant over the rationals. Discarding each affine factor with corner values of one weak sign and at least one strict sign is valid by multilinear interpolation on the unit cube. The audit confirms the remaining factor is unique, uses precisely that support, and yields one-to-one agreement with the dihedral orbits. The counts are \(1,4,6,3\), from 75 assignments total. Different supports never share their monic factor. This explicitly tests coefficient equality, not matching values at selected parameters.

Consequently, two blocks of the same factor type are congruent as two marked unit segments, up to swapping the ends or the segments: their six distances agree under the corresponding vertex matching. Equality of these distances gives an isometry of the endpoint sets, by the Gram reconstruction with a vertex as origin. In the present setting the two lines are nonparallel, so the joint affine span is the plane and this isometry has an orthogonal linear part. In particular a type has a single shorter projective angle, also when that angle is perpendicular.

## Exact finite atlas of linear midpoint subspaces

Write \(z=e^{\pi\mathrm i/n}\) and \(t=z+z^{-1}=2\cos(\pi/n)\). Rotate the direction of one diameter to zero. Since every shorter projective gap is a multiple of \(1/n\), the direction support is a five-subset of the residues modulo \(n\), represented by its sorted exponents \(q_0,\ldots,q_4\). Keep one subset under simultaneous translation and reversal of exponents; retain exactly those using all four stated angular classes. Since there are four factor types and four angular classes, their class partitions agree. Equivalently the checker implements the more general partition refinement of the angle colors into exactly four factors, which here yields a single partition per support.

Put midpoint \(m_0=0\). For each type choose its first index pair as representative. For each other pair \(e=(i,j)\) in that type and its representative \(f=(a,b)\), one of the following real-linear equations holds:
\[
  m_j-m_i \;=\; \epsilon z^k(m_b-m_a)
  \quad\hbox{or}\quad
  m_j-m_i \;=\; \epsilon z^k\overline{(m_b-m_a)},
  \qquad \epsilon\in\{-1,1\}.
\]
For construction, test source orders \((a,b)\) and \((b,a)\) and determinant signs \(d=1,-1\). If the currently tested order is \((a',b')\), set \(k=q_i-dq_{a'}\) modulo \(n\) and keep it if \(k+dq_{b'}=q_j\) modulo \(n\). Allow both signs. The reversal of the source midpoint difference when the source segments are exchanged is absorbed by the two signs. This lists all orthogonal linear parts from the preceding congruence: the image of the first unit direction fixes \(k\) up to sign, and the image of the second direction is the displayed test. The program confirms four choices per nonperpendicular equation and eight for a perpendicular equation, so it includes the latter geometry without an energy division.

Represent a complex coordinate as \(x+yz\) for real \(x,y\), with squared norm \(x^2+txy+y^2\). Multiplication by \(z\) takes \((x,y)\) to \((-y,x+ty)\); conjugation takes it to \((x+ty,-y)\). Thus each choice gives two homogeneous rows in the eight real midpoint coordinates with coefficients in \(\mathbb Z[t]\). Each root-to-leaf branch assigns one such choice to each of the six nonrepresentative pairs.

The computation uses \(K=\mathbb Q[t]\) modulo the following irreducible coefficient polynomial, with the largest real root as the physical embedding. For each \(n\) this is the minimal polynomial of \(z+z^{-1}\); its conjugates are cosines from primitive powers of \(z\), so the specified embedding is exact.

| \(n\) | Modulus over \(\mathbb Q\) | Modular screen \((p,t\bmod p)\) |
| ---: | --- | ---: |
| 8 | \(t^4-4t^2+2\) | \((2017,583)\) |
| 9 | \(t^3-3t-1\) | \((2017,60)\) |
| 10 | \(t^4-5t^2+5\) | \((2081,1117)\) |

The finite-field screen is only a **one-way rank test**. For a root \(g\) of multiplicative order \(2n\) in the indicated prime field, the residue is \(g+g^{-1}\). The checker verifies the residue annihilates the actual minimal polynomial and that the successive rotation matrices have the stated order. Since the original rows have coefficients in the integral order \(\mathbb Z[t]\), a nonzero minor after reduction modulo this specialization was also nonzero before reduction. A full-rank branch therefore forces all midpoints zero; it can be omitted, along with every descendant. Any rank loss in the prime field remains in the overcover. The remaining branches are solved over the exact algebraic field, not replaced by their modular kernels. For caching, an existing exact basis can be reused only if every vector in it satisfies every new exact row and its dimension equals the modular nullity, which is an upper bound on the true nullity. Otherwise the system is solved again by field row reduction. This includes all rank-deficient and repeated-midpoint possibilities.

All-zero midpoints would put the ten endpoints on the same circle of radius \(1/2\), forbidden in N17. The table gives the complete list counts for the remaining subspaces, with midpoint translation already fixed. Zero-kernel supports are included in the first column.

| \(n\) | Dihedral supports | Modular leaf branches | Exact lines | Exact planes |
| ---: | ---: | ---: | ---: | ---: |
| 8 | 5 | 1,532 | 10 | 4 |
| 9 | 10 | 2,002 | 40 | 16 |
| 10 | 3 | 1,148 | 18 | 6 |

## Exact palette closure on each subspace

The endpoints are \(m_j\pm z^{q_j}/2\). On an exact line or plane write the free parameters as \(h\) or \((h,k)\). All 40 nonmatching endpoint squared distances are explicit quadratic polynomials over \(K\). At any realizable parameter all of them are strictly between 0 and 1 and together use at most seven values, since the five matched pairs already give the diameter value one.

Start with the zero ideal in the parameter ring. At each node reduce the 40 polynomials by an exact Gröbner basis over \(K\). A unit ideal is empty, and a forced all-zero midpoint or a forced cross value 0 or 1 is excluded as above. Otherwise, if there are at least eight distinct remainder polynomials, choose any eight. At any qualifying real point at least two of the eight must coincide. Therefore branch on every one of their 28 possible equalities, ignoring nonzero constant differences; add the difference to the ideal and compute its Gröbner basis. Duplicate ideals are identified by their exact bases. Every proposed equality has nonzero remainder, so every branch strictly increases the ideal; in particular no infinite path is possible. Residue equality is used only as a sound sufficient assertion that distances agree on the locus, never as an assumption that distinct residue polynomials cannot take the same value at a point.

For \(n=9,10\), the recursion finds no terminal with seven or fewer formal values after the unit, origin and boundary guards. For \(n=8\) it finds 18 terminals, each an isolated \(K\)-rational parameter tuple given by a linear basis. Exact substitution in the original lengths finds a nonmatching squared length greater than 1 at every one. Signs in \(K\) are determined by rational real-root isolation of the largest root of the stated coefficient polynomial and rational interval Horner evaluation; no floating-point comparison or nonphysical coefficient embedding is used. Equality to one was already detected at the boundary guard. The parameter origin and tuple-by-tuple checks are not suppressed by using an open numerical interval.

| \(n\) | Exact palette-ideal nodes | Terminals before real check | Final survivors |
| ---: | ---: | ---: | ---: |
| 8 | 1,443 | 18 | 0 |
| 9 | 6,684 | 0 | 0 |
| 10 | 2,516 | 0 | 0 |

This excludes all fixed four-angle spectra in the exactly-four-type matching branch. It is not an exclusion of every four-type geometry or of every diameter forest.

## Replay

Run the companion Python file with SymPy 1.14 and no arguments to reproduce the receipt. Independent shards use the arguments '--audit', '8', '9', and '10'; concatenating their standard outputs in that order gives the same receipt.
