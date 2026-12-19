# Forced signed contacts cut the six-mark quotient search from 32 types to 20

This refines [4025](../six-mark-contact-index-32-4025/theorem.md)'s six-mark critical determinant reduction (not its evaluation). For a candidate maximal-volume contact basis let \(c_0,\ldots,c_3\) denote its lifted columns in six coordinates with coordinate sum and weighted sum zero. The weights of the six coordinates are \(0,0,s,t,1,1\) up to ordering. The gauge is exactly one half of the lifted \(\ell^1\) norm.

For an index-\(j\) residue group \(Q\le(\mathbb Z/j)^4\), take each coordinatewise nearest integral lift \(q=(q_i)\) of a residue, retaining both choices in ties. If \(\sum|q_i|=j\), then \(z=\sum(q_i/j)c_i\) is a lattice point with norm at most one by convexity, so admissibility makes it exactly one. Equality in the \(\ell^1\) triangle inequality forces the signed participating columns to have no opposite nonzero entries in any of the six coordinates. For each pair of column positions, if some forced lift imposes the same sign and another imposes opposite signs, the two columns have disjoint supports.

Join column positions in a graph unless they are forced to be disjoint. Columns in different connected components have disjoint supports. A component with \(r\) columns must use at least \(r+1\) positions, because its columns are independent and their coordinate sums vanish. Thus three or more components are impossible. The exact checker identifies seven index-eight and one index-nine classes of this type.

For a split into components of sizes two and two, each must occupy exactly three lifted coordinates. Within each group the two columns span the full zero-sum space on its three coordinates (so the weights of those three coordinates must be identical). In the two quotient groups of this type, same-sign compatibility is forced for each pair in the displayed canonical orientation. Thus each pair shares an edge of the unit hexagon on its three-coordinate zero-sum space. Two independent lattice unit vectors on one edge must be its endpoints: the edge has norm-length one, so the difference of any two points on it has norm at most one, with equality only for the endpoints. In the pair coefficients \(a,b\) the resulting gauge is \(\max(|a|,|b|,|a+b|)\), and the two pairs add by disjoint supports.

- The index-eight class split \(\{0,1\},\{2,3\}\) contains residue \((1,1,3,3)\). Its signed lift \((1,1,-5,3)/8\) has norm \(7/8\), impossible.
- The index-ten class split \(\{0,3\},\{1,2\}\) contains residue \((2,4,6,8)\). Its signed lift \((2,4,-4,-2)/10\) has norm \(6/10\), impossible.

For the only split into one and three components, at index six, the last three columns are mutually same-sign compatible, span the zero-sum space on exactly four coordinates, and have group residue \((0,2,2,2)\). Their common unit facet has either one coordinate of one sign and three of the other, or two of each. The support really uses four coordinates since there are three independent columns. If one sign has size one, the facet is a triangle. For two distinct contacts their difference has norm at most one and reaches one only if the two probability distributions on the three-coordinate side have disjoint supports. Thus all three are the triangle vertices; each choice of \((-2,1,1)/3\) in the three group coefficients has norm \(2/3\), impossible. If both signs have size two, each column is represented by a point \(p_i=(a_i,b_i)\in[0,1]^2\) on the square facet by recording one coordinate of each sign (in magnitudes). The three coefficient vectors with one \(-2/3\) and two \(1/3\) have norms \(\|p_i-\bar p\|_1\). For any three numbers in \([0,1]\), the sum of their absolute deviations from their mean is at most \(4/3\): this convex function reaches its maximum at vertices of the cube, where the bound is direct. Hence \(\sum_i\|p_i-\bar p\|_1\le8/3<3\), so at least one of these nonzero lattice vectors has norm below one. Contradiction.

After these first eleven exclusions, the potential types by index 1–10 are \(1,3,2,7,2,3,1,1,1,0\) (21 total). This is not a claim that any surviving type realizes an optimum, nor is it a new numerical bound on the optimum. The checker extends the 4025 exact orbit census with signs and component connectivity, and verifies the explicit short witnesses in the two hexagon cases. The next section excludes the final index-eight type.

## Elimination of the last index-eight six-mark contact quotient type

This supplements the preceding 21-type reduction. Its sole surviving index-eight residue subgroup, in the same canonical signed orientation, is
\[
\{(0,0,0,0),(0,0,4,4),(0,4,2,2),(0,4,6,6),
 (4,2,1,5),(4,2,5,1),(4,6,3,7),(4,6,7,3)\}.
\]
The forced-sign argument certifies pairwise disjoint support for the last three contact columns \(c_1,c_2,c_3\): for each of the three pairs there are nearest lifts of norm \(\ell^1=8\) exhibiting both signs. Each contact column is nonzero and zero-sum. Thus the three disjoint supports must occupy exactly two of the six lifted positions each, and each \(c_i\) is the corresponding oriented root (entries \(1,-1\) on its support) because its lifted norm is \(2\). Let \(T_i\) and \(b_i\) be the sum and oriented difference of the entries of \(c_0\) on that pair. Then \(\sum_i T_i=0\), \(\sum_i |T_i|\le2\), so each \(|T_i|\le1\) because the total positive and total negative magnitudes of a zero-sum vector are equal; the \(T_i\) cannot all vanish because \(c_0\) is independent of the three roots.

Use the four residues with coefficient of \(c_0\) equal to \(4\bmod8\), with remaining coordinates \(r=(2,1,5),(2,5,1),(6,3,7),(6,7,3)\). Fix the \(c_0\) coefficient at \(1/2\); the \(i\)th root coefficient can be lifted by any integer independently. Its pair sum remains \(T_i/2\), and choose the lift giving absolute pair difference
\[
d_i(r)=\operatorname{dist}\!\left(b_i/2+r_i/4,\,2\mathbb Z\right).
\]
The gauge of the resulting nonzero lattice point is one half of \(\sum_i\max(|T_i|/2,d_i(r))\), since for a pair its \(\ell^1\) norm equals the maximum of the absolute sum and difference.

For each coordinate \(i\) the phases of the four residues form two antipodal pairs modulo \(2\), each giving distances \(d,1-d\). For \(0\le A\le1/2\), one has
\[
 \max(A,d)+\max(A,1-d)\le1+A;
\]
if \(A>0\) this is strict unless \(d=0\) or \(d=1\). In each of the second and third coordinates the four phases are four distinct quarters modulo \(2\). Thus at least one of its two antipodal pairs has both distances positive. At least one of \(T_2,T_3\) is nonzero (otherwise \(\sum T_i=0\) gives all zero), so for that coordinate at least one strict inequality occurs. Consequently the average over the four residues of **twice** the displayed gauge is strictly less than
\[
 \sum_{i=1}^3(1/2+|T_i|/4)\le2.
\]
One of the four nonzero lattice points has gauge below one, contradicting admissibility. This excludes the last index-eight type, leaving \(1,3,2,7,2,3,1,0,1,0\) by index \(1,\ldots,10\), totaling 20 potential types. It still does not determine the optimum or the realization status of any remaining type.

The exact signed-disjoint data can be checked directly, without orbit enumeration once the residue group is given: residue \((0,0,4,4)\) has nearest lifts with independent signs in coordinates 2 and 3, and \((0,4,2,2)\) has nearest lifts with either sign in coordinate 1 and positive entries in 2 and 3. All these lifts have \(\ell^1\) norm \(8\), forcing both signs for every pair among the three root columns.


A separate cold audit reproduced the exact orbit counts, verified the hexagon and simplex/square exclusions, and checked the last class's strict antipodal averaging. Run [`node check.cjs`](check.cjs) to replay the discrete census and verify the inputs to that last argument.
