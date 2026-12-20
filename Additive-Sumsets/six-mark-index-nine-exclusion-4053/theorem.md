# Six-mark index-nine contact quotient is inadmissible

**Theorem.** Let C have four linearly independent columns \(c_0,x,y,z\) in the zero-sum hyperplane of \(\mathbb R^6\), each of gauge one for the gauge \(\|v\|_*=\frac12\|v\|_1\). If a lattice contains their integer span and the vectors \(Cg/9,Ch/9\), with \(g=(0,3,3,3)\) and \(h=(3,1,4,7)\), it is not admissible for the gauge (it contains a nonzero vector of gauge less than one). This excludes the sole index-nine quotient type of [4032](../six-mark-forced-contact-20-types-4032/theorem.md) independently of compressed body shape. With the [index-seven exclusion](../six-mark-index-seven-exclusion-4050/theorem.md), sixteen potential optimal contact types remain, counts by index 1 to 10: \(1,3,2,5,2,3,0,0,0,0\). It neither computes the minimum covolume nor identifies a minimizing shape.

**Proof.** Suppose admissibility. The combination \((x+y+z)/3\) is nonzero and in the lattice, and its gauge is at most one by the triangle inequality. Equality forces \(x,y,z\) to have a common sign in each coordinate (zeros allowed). Assign each physical row this sign \(\sigma\in\{-1,+1\}\), arbitrarily where all three entries vanish. Each of these three columns has sum of absolute entries one on each sign group, by its unit gauge and zero sum. The independent column \(c_0\) likewise has positive and negative mass one each, but its signs need not align with \(\sigma\).

Three nonzero lattice vectors have coefficient numerators
\[
  (3,1,4,-2),\quad(3,4,-2,1),\quad(3,-2,1,4)
\]
and denominator nine. Indeed the numerators reduce to \(h,h+g,h+2g\) modulo nine. For each numerator, add its signed column contributions within each physical row, first multiplying the whole row by \(\sigma\). Let \(P,N\) be the sums of the positive and absolute negative contributions there. The total gauge of the unscaled vector is \(10-\sum \min(P,N)\), because the coefficient absolute sum is ten and \(|P-N|=P+N-2\min(P,N)\). Admissibility therefore requires total cancellation at most one for each numerator, or at most three summed over the three numerators.

In each row choose the smaller FULL side for each numerator, recording in a 3-bit category \(t\) a one for a positive side and zero for a negative side; ties are arbitrary. The total of these chosen sides is exactly the sum of all cancellations. For a unit of magnitude in one of \(x,y,z\), its contribution to the three choices combined, given category \(t\), is as follows. The table is obtained by summing the corresponding positive or negative parts of the three vectors \((1,4,-2),(4,-2,1),(-2,1,4)\).

| \(t\) | \(x\) cost | \(y\) cost | \(z\) cost |
|---:|---:|---:|---:|
|0|2|2|2|
|1|3|6|0|
|2|6|0|3|
|3|7|4|1|
|4|0|3|6|
|5|1|7|4|
|6|4|1|7|
|7|5|5|5|

For a row of sign \(+1\), let its effective category be \(t'=t\); for a row of sign \(-1\), let \(t'=7-t\). Since \(c_0\) has coefficient \(+3\) in all three vectors, a positive unit of \(c_0\) in that row costs \(3\) times the number of one bits of \(t'\), and a negative unit costs \(3\) times its number of zero bits.

* If effective categories 0 and 7 are both absent, each sign of \(c_0\) costs at least three per unit; its two units already cost at least six.
* If just one of 0 and 7 occurs, one sign of \(c_0\) costs at least three per unit. All other contributions would have to vanish. The six sign-column pairs (one unit each of \(x,y,z\) on each sign group) then need categories \(4,2,1\) on each sign group, respectively, by the zero entries in the table. These consume all six physical rows, with no effective extreme: indeed complements of \(4,2,1\) are \(3,5,6\). Contradiction.
* If effective categories 0 and 7 both occur, at least two physical rows already have raw category 0 or 7. Neither category offers any \(x,y,z\) cost below two. The remaining at most four rows each offer a cost of at most one to at most ONE of the six sign-column pairs, by the table. At least two pairs therefore pay at least two for their unit mass each, totaling at least four.

Each case contradicts the aggregate budget three. The proof makes no enumeration assumption and allows zero entries, zero triple rows, category ties, and arbitrary \(c_0\) signs. \(\square\)

**Status.** This resolves the pending index-nine branch from the earlier projected-cost analysis. Primary context: [Shin](https://arxiv.org/abs/2609.01690) and the contact quotient reduction cited above. Targeted searches on December 20 found no matching six-mark index-nine exclusion; do not assert priority. A separate cold reconstruction checked the three congruences, the cancellation identity, the full row cost table independently, and all three extreme-category cases. The argument requires no combinatorial census or numerical approximation. Internal audit is not external peer review.
