# Five unit diameter directions with five shorter projective distances

**Scope.** This atlas applies to the five-disjoint-diameter branch of Erdős–Pach #132 when the five diameter directions have exactly five distinct shorter projective distances, in particular to the requested five-factor, five-angle chart. It is an exact classification of possible *directions*, not of endpoint geometries. It makes no assertion about branches with fewer angular distances.

Write directions as five distinct points of \(\mathbb R/\mathbb Z\) (one unit is a half-turn of an oriented direction). The shorter distance is \(\min(g,1-g)\) for a positive directed gap \(g<1\). Up to translation and reflection in this projective circle, every shape with exactly five such distances is either in one of the following six families or is one of eleven fixed masks.

| Family | Five direction positions modulo one | Excluded finite orders of \(t\) | Affine cells |
|---|---|---|---:|
| 1 | \(0,t,2t,3t,5t\) | \(1,\ldots,9\) | 160 |
| 2 | \(0,t,3t,4t,5t\) | \(1,\ldots,9\) | 160 |
| 3 | \(0,2t,3t,4t,6t\) | \(1,\ldots,10\) | 90 |
| 4 | \(0,1/2,t,t+1/2,2t\) | \(1,2,3,4,6,8\) | 30 |
| 5 | \(0,1/2,t,2t,2t+1/2\) | \(1,2,3,4,6,8\) | 15 |
| 6 | \(-t,0,1/3,2/3,t\) | \(1,2,3,6,9\) | 35 |

An order means the order of \(t\bmod1\) in \(\mathbb R/\mathbb Z\), so an excluded order \(h\) removes the reduced rational residues with denominator \(h\). Irrational parameters are never removed. The cell counts refer to the disjoint affine charts below, not to disjoint parameter values across the families. In particular certain rank-five mask charts are specialized points of these families.

The **eleven fixed masks outside all six families** are below. A mask gives the five numerator indices in \(\mathbb Z/h\); then divide by \(h\).
\[
\begin{array}{c|l}
h&\text{masks}\\
10&01236,\ 01246,\ 01247,\ 01357\\
11&01236,\ 01246,\ 01247,\ 01248,\ 01358,\ 01367\\
12&01249
\end{array}
\]
Thus the angular shape space modulo circle translation and reflection consists of six explicit one-parameter families (with exact deletions), together with this finite residue.

## A disjoint affine census

Translate one of the five directions to 0. Let \(0<\alpha_1<\cdots<\alpha_5\le1/2\) be the ordered distinct shorter distances. The other four directions occupy a four-subset of the ordered slots
\[
 \alpha_1,\ldots,\alpha_5,\ 1-\alpha_5,\ldots,1-\alpha_1.
\]
Treat \(\alpha_5<1/2\) and \(\alpha_5=1/2\) as separate strata. At equality retain just the left one of the two middle slots and include the equation \(2\alpha_5=1\) at the start. With these conventions chosen slots never coincide. The four pairs to 0 already use their indicated angular labels. For each of the remaining six pairs, its strictly positive directed gap \(g\) satisfies either \(g=\alpha_j\) or \(g=1-\alpha_j\) for one \(j\). Try every such choice, track all labels used, and retain only full five-label uses. All computations maintain primitive-integer normalized reduced rows of the affine linear system. In the boundary chart choosing either sign at \(\alpha_j=1/2\) gives the same normalized system. A cell is recorded by its four slots and final normalized rows.

A partial row system can be discarded if it has no solution in the required stratum. For this test use its closed section of the ordered simplex \(0\le\alpha_1\le\cdots\le\alpha_5\le1/2\). Enumerate the vertices by adding every subset of simplex walls of size equal to the affine dimension of the system, solving the resulting full-rank equalities, and checking weak order. This is complete: at a vertex the active walls have rank equal to the dimension within the affine section. For a closed compact polytope, an inequality that is weakly satisfied throughout is strict somewhere if and only if some vertex witnesses strictness. There is a point satisfying all required strict inequalities simultaneously if and only if each has such a witness, by averaging one witness for each. The right-angle boundary has no strict upper wall, while the interior does. Thus all pruning is exact, and every retained cell is realizable as an abstract set of five projective directions.

This gives the following rank strata, where rank is the coefficient rank of the affine system in the five unknown shorter distances. No lower ranks occur:
\[
\begin{array}{c|r|r|r|r}
\text{stratum}&\text{rank four}&\text{rank five}&\text{total}&
 \text{distinct rank-four systems}\\ \hline
\alpha_5<1/2&445&70&515&41\\
\alpha_5=1/2&45&95&140&3
\end{array}
\]
There are two fixed spectra on the interior (listed as integer numerators over a common denominator) and four on the right-angle boundary:
\[
\begin{array}{c|c|r}
\text{stratum and denominator}&\text{numerators}&\text{cells}\\ \hline
<,\ 11&1,2,3,4,5&60\\
<,\ 12&1,2,3,4,5&10\\
=,\ 10&1,2,3,4,5&80\\
=,\ 12&1,2,3,4,6&5\\
=,\ 12&1,3,4,5,6&5\\
=,\ 12&2,3,4,5,6&5
\end{array}
\]
The disjoint boundary treatment is important: imposing \(\alpha_5=1/2\) can increase the rank of a system that was otherwise a line.

## Canonical directions and exact parameter exclusions

In a rank-four cell substitute the unique free distance variable in the row solution to express the five positions as affine functions of a parameter. Rescale the parameter so the integer slopes are primitive (gcd one). Subtract an anchor's entire affine position, which only translates the direction set at each parameter. Reverse parameter orientation or reflect the circle as needed; after such changes, use anchors for which the minimum slope is zero. With integer primitive slopes, parameter translations modulo one suffice. To normalize them, arrange one position of nonzero slope \(m\) and constant \(c\) to have constant zero. Its possible shifts are \((j-c)/m\), \(0\le j<|m|\). Try every such position and shift and take the lexicographically smallest sorted tuple of (slope, constant modulo one). All steps are affine reparametrizations and projective circle isometries; the result matches the corresponding normal form in the table. This symbolic equality of affine forms is stronger than agreement on a sampled set of parameters.

For each of the six normal forms, take the ten symbolic direction differences and quotient by both sign and integer constants. There are five distinct formal classes. For a given parameter \(t\) they give five distinct nonzero shorter distances precisely when no class is zero modulo one and no two classes agree up to sign. All exceptional values therefore come from equations \(m t+c=0\bmod 1\) with rational \(c\) and integer \(m\), obtained from one class or the sum/difference of two. For \(m\ne0\) check all \((j-c)/m\bmod1\), \(0\le j<|m|\); for \(m=0\) there is no solution, since the symbolic zero/duplicate classes were already excluded. The actual exceptional residue counts are \(28,28,32,12,12,12\) in order. Their rational denominator sets are exactly the whole order sets in the main table: the checker explicitly verifies all reduced residues of each listed order and no others. This also proves the converse, that every parameter outside the specified orders gives an admissible angular shape.

Rank-five shapes are normalized by trying every choice of anchor at zero and both reflections. This yields seven distinct shapes in the interior and eleven on the boundary before removing overlaps with the families. We remove the overlaps exactly: align each candidate family anchor to zero, choose a second direction of nonzero slope after alignment, and force it to one of the five fixed directions. This generates all possible rational phases modulo one by the same affine congruence. Compare entire direction sets exactly, not just angle spectra. The unrecovered shapes are precisely the eleven displayed fixed masks. The other seven fixed shapes are already in one of the six families.

The standalone checker uses exact integer and rational arithmetic in standard Python and prints a deterministic SHA-256 of the sorted normalized slot/row cells in each stratum. It neither enumerates planar endpoint configurations nor assumes that every allowable direction set has a realization by actual matched diameters.
