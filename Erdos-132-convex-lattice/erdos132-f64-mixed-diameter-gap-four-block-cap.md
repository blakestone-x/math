# The mixed-diameter gap branch has at most four binary parallelogram blocks

Keep the hypotheses of the [pinned mixed-diameter gap-incidence theorem](https://github.com/blakestone-x/math/blob/52eb950fbdc6c449230be9e5f646db44304b80c0/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-gap-incidence-fourier.md): 17 sites, eight actual squared colors with each shorter color occurring at least 18 times, split all-root residue-\(\mathbb F_{64}\) completion, seven hues forming a binary affine basis, mixed diameter hue outside their odd relation, and the gap valuation equal to \(e=v(2)\). Use its geometry inputs, including at most six real points on a circle. The [five-block cap](erdos132-f64-mixed-diameter-gap-five-block-cap.md) already proves \(P\le5\), with no binary affine span dimension assumption. **In fact \(P\le4\)**, again dimension-free within those hypotheses.

Assume \(P=5\). The monochromatic \(\rho\)-graph from the pinned theorem is four-cycle-free, has \(m_\rho\le28-P=23\) edges, and in each block of size four has no internal edge and odd incidence from each outsider. Distinct blocks meet in at most one site. Let \(w_x\) and \(d_x\) denote the number of block memberships and the \(\rho\)-degree at \(x\); \(d_x\le6\) by the real circle bound (all neighbors of that color are on one circle). The incidence number \(I=\sum_x w_xd_x\) is at least \(13P=65\).

## 1. A fourfold common center is impossible even with one spare edge

Suppose four blocks have common center \(v\). Their exclusive triples require at least 18 \(\rho\) edges between different triples, as in the earlier weighted argument; their four outside sites \(O\) require at least four direct edges into the union. There is thus at most one spare edge beyond these 22. An outside site without an edge to the center would need four different crossing edges into the exclusive triples (each exclusive vertex belongs to just one of those four blocks), whereas each outside site can have at most two crossing edges by the budget. Thus all four outside sites have the center as a neighbor.

The fifth block cannot contain \(v\): it would need three other sites from \(O\), producing internal \(\rho\) edges. If it contained all four sites of \(O\), the center would have an even number of edges into it. Thus at least one outside site is omitted, and each omitted site needs an edge into the fifth block other than its edge to the center. The single spare edge can serve at most one omitted site (an edge joining two omitted sites serves neither). So exactly one outside site is omitted; the fifth block consists of the other three and an exclusive site \(u\). Now the other two sites of \(u\)'s exclusive triple cannot use \(u\) as \(\rho\) neighbor, and neither can use an outside site in the fifth block: the unique spare edge out of the mandatory edges is incident with the omitted site. They have no \(\rho\) neighbor in the fifth block, contradiction. Thus \(w_x\le3\) everywhere.

## 2. Only four incidence profiles remain

Let \(n_w\) be the number of sites of membership weight \(w\). Two different weights-three masks intersect in at most one bit, else the two corresponding blocks share two sites. On five block coordinates two such masks meet exactly once and cover all five coordinates, preventing a third mask of size three. Thus \(n_3\le2\). Since \(w=0,1\) sites lie outside at least four blocks and one neighbor covers at most three, their degree is at least two. Also \(2n_0+n_1=14+n_3\), by the site count 17 and total block incidence \(4P=20\). Rewrite the weighted count as
\[
 I=4m_\rho+\sum_{w_x=3}d_x-\sum_{w_x\le1}(2-w_x)d_x .
\]
If \(n_3=0\) this is at most \(92-28=64<65\).

If \(n_3=1\), let \(h\) be the unique weight-three site. A zero-weight site of degree two must have \(h\) and a weight-two neighbor whose mask is complementary to that of \(h\): only such a pair of masks can XOR to the five-bit full mask. That complementary site, if it exists, is unique, since its two blocks intersect at most once. Four-cycle-freeness then permits at most one degree-two zero-weight site. The excess beyond the baseline deficit term is at least \(2\max(0,n_0-1)\); thus \(65\le I\le68-2\max(0,n_0-1)\) forces \(n_0\le2\). The weight counts give \(n_2=n_0+1\) and \(n_1=15-2n_0\). A weight-one site of degree two not joined to \(h\) needs two distinct weight-two neighbors. Any pair can serve at most one such site, else a four-cycle occurs. At most six degree-two weight-one sites can instead be joined to \(h\). Thus the number of weight-one sites of degree at least three is at least \(n_1-\binom{n_2}2-6\), respectively \(9,6,2\) for \(n_0=0,1,2\). Subtracting this further excess in the upper bound gives \(I\le59,62,64\), respectively. All contradict \(I\ge65\).

Hence \(n_3=2\), and up to relabeling the masks are \(\{1,2,3\},\{1,4,5\}\). The possible weight-two masks are only the four cross pairs between \(\{2,3\}\) and \(\{4,5\}\). Any pair internal to either weight-three mask is already used by that site, and no two blocks can meet at two sites. In particular neither high mask has a complementary weight-two site. A weight-zero site cannot have degree two: two low masks cover at most four bits, the two high masks XOR to just four bits, and a high and low mask cannot be complementary. So each weight-zero site has degree at least three. If \(D\) is the sum of the two high degrees, the weighted count now gives \(65\le I\le60+D-2n_0\). This forces \(D\ge5+2n_0\), hence \(n_0\le3\) since \(D\le12\). The weight counts give \(n_2=n_0-1\), so \(1\le n_0\le3\). The possibilities up to relabeling are: no weight-two masks, one cross pair, two cross pairs sharing a bit, or two disjoint cross pairs. Each singleton multiplicity is forced by requiring that every block contains four sites.

## 3. Local row and degree compatibility rule out all four profiles

The exact standalone checker enumerates every possible neighborhood of size at most six for each high site. For a site of mask \(M\), a neighboring mask is disjoint from \(M\), and all neighbor masks must XOR to the five-bit complement of \(M\). Keep high neighborhood pairs only if their degree sum is at least \(5+2n_0\) and they share at most one neighbor. There is no edge between the two high sites because their masks share a block. Two choices are equivalent if they have the same multiset of \((\text{low site membership},\text{adjacent to high 1},\text{adjacent to high 2})\) triples, since permuting sites of equal membership preserves all tests being performed. This is only a symmetry of the finite necessary conditions, not a claim about physical coordinate symmetries.

For each retained neighborhood pair, generate each low site's possible neighborhoods by exact subset enumeration with the same mask-XOR and degree-cap conditions. A low row must agree with both prescribed high rows on its two high incidences and must share at most one neighbor with each high vertex. Reject if any low row is impossible, or if the sum of independent minimum low row degrees plus the two high degrees exceeds 46. No compatibility among low rows is assumed, so these are necessary conditions only.

| \((n_0,n_2)\) and type | Canonical high pairs | Rejected by an empty low row | Rejected by degree sum |
|---|---:|---:|---:|
| (1,0) | 41 | 13 | 28 |
| (2,1) | 12 | 0 | 12 |
| (3,2), sharing | 0 | 0 | 0 |
| (3,2), disjoint | 0 | 0 | 0 |

Thus no profile satisfies the \(\rho\) requirements with \(m_\rho\le23\). The new bound is \(P\le4\). It does not exclude this gap branch in larger site-span dimensions; those dimensions now require at most four blocks.

Run \(\texttt{node verify_f64_mixed_diameter_p5_incidence_cap.js}\), with no input, downloaded data, or nonstandard package. It exactly asserts the four profile counts and all rejection totals and takes under a second in the reference replay.


For an independent literal orbit audit, pass `--literal` to the same checker. It disables the neighborhood quotient and checks all 529 labeled high pairs in the first profile (61 empty-row, 468 degree-sum rejections) and all 152 labeled pairs in the second profile (all degree-sum rejections); the third and fourth profiles still have zero. This mode also asserts those counts exactly.