# Eight mixed-diameter blocks cannot omit the origin after centering

Keep the hypotheses of the [pinned mixed-diameter gap-incidence theorem](https://github.com/blakestone-x/math/blob/52eb950fbdc6c449230be9e5f646db44304b80c0/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-gap-incidence-fourier.md): all pairs are root at a split residue-\(\mathbb F_{64}\) place, the seven hues form a binary affine basis, the mixed diameter hue is outside their odd relation, its two actual squared values have gap valuation \(e=v(2)\), the binary affine site-span dimension is seven, and all seven actual shorter colors occur at least 18 times. **At \(P=8\) binary parallelogram blocks, the centered site set contains zero.** Equivalently, the \(P=8\), zero-absent case is impossible. No claim about higher dimensions or different palette regimes is made here.

From the pinned theorem, all blocks have size four, distinct blocks intersect in at most one site, each site is in at most three blocks, and the common monochromatic hue \(\rho\) has no edges inside any block and an odd number of edges from each outsider to each block. The multiplicity bound is now \(m_\rho\le28-P=20\). In the zero-absent branch, the intersection graph of the \(N\) distinct zero-sum triples is bipartite, of degree at most three, has no four-cycle, and has at least \(3N-17\) edges. Intersecting triples toggle a block by symmetric difference.

## 1. The only possible shape comes from seven triples

In the centered dimension-seven Walsh transform, \(F(0)=17\), \(F\equiv1\pmod4\), and the first, second, and fourth moments off zero frequency are \(-17,1887,23103+3072P\). As at \(P=7\), the polynomial moment sum \(3072P-12480=12096\) bounds possible absolute values, now at most 11 since \((13^2-9)(13^2-25)>12096\). Absolute values 1, 7, 9, 11 have polynomial costs \(192,960,4032,10752\); absolute values 3, 5 have zero cost. Enumerate the four nonzero-cost counts from this integer sum and solve for the remaining two counts by the total 127 and the second moment. Keep just signed first moment \(-17\), where the signs in increasing absolute value are \(+,-,+,-,+,-\). The third moment over all frequencies divided by \(6\cdot128\) is \(N\): character orthogonality first counts ordered triples and, since zero is absent, all entries are distinct.

| Counts ordered by absolute value \(1,3,5,7,9,11\) | \(N\) |
|---|---:|
| (7,76,43,0,0,1) | 9 |
| (11,74,38,2,2,0) | 11 |
| (17,66,38,5,1,0) | 9 |
| (23,58,38,8,0,0) | 7 |

As in the [seven-block zero-absent argument](erdos132-f64-mixed-diameter-p7-absent-tree.md), a six-cycle would be chordless with twelve distinct cyclic-intersection and private sites. Its six distinct toggles contain each of those sites twice. The five outside sites need at least 15 total crossing \(\rho\) edges, so the maximum incidence count across the six blocks is \(4m_\rho-2\cdot15\le50<78\). Thus the graph has girth at least eight. Eleven triples require at least 16 edges, but one bipartition class has at most five vertices, giving at most 15. Nine triples require at least ten edges; a graph of girth at least eight on nine vertices has at most nine edges by the [pinned bicyclic argument](https://github.com/blakestone-x/math/blob/52eb950fbdc6c449230be9e5f646db44304b80c0/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-gap-incidence-fourier.md) in its \(P=6\) proof. Indeed two cycles meeting in at most one vertex already need 15 vertices, and otherwise a theta subgraph has three path lengths whose pairwise sums are each at least eight, which needs at least 11 vertices. Hence \(N=7\).

The graph on the seven triples is thus a forest of maximum degree three with \(4\le m\le6\) edges. There is a shared site at each edge, \(3-\deg(v)\) private sites at a triple vertex, and \(m-4\) other sites outside all triples. In total the triple union has \(21-m\) sites. No edge can join two degree-three vertices: their shared atom would be in \(\deg(u)+\deg(v)-2=4\) forest-edge toggles, exceeding the maximum of three memberships. To justify distinct toggles even with multiple components, triple indicators are independent. A selection that is proper and nonempty in a component has a boundary edge with odd shared-atom incidence. A selection of a whole component has a private atom of odd incidence (use a leaf, or any site of an isolated triple). Thus each forest edge gives a distinct fixed block.

## 2. Enumerate the other blocks by exact binary dependency constraints

For any additional true block, intersection of size three with a zero triple would XOR to a one-site zero-sum set, impossible. Intersection of size two would XOR to a different zero-sum triple intersecting the first one in a single vertex, so the block would be their fixed edge toggle. Therefore all extra blocks meet each of the seven triples at most once. They also meet any other block at most once.

In \(\mathbb F_2^{17}\), all seven triple indicators, all block indicators and the all-sites vector are binary dependencies of the centered digit sites. The complete dependency space has dimension ten because the centered site span has dimension seven (translation by the sum of an odd number of sites stays in the original affine hull, which then contains zero). Its nonzero words of weight at most four are **exactly** the seven weight-three triples and eight weight-four blocks: weight one would give the omitted zero site, weight two would identify two distinct sites, and each weight-four word is a binary parallelogram. The absence of any further weight-three word uses the Walsh count just proved. Every weight-four word discovered in a partial dependency span is **forced into the block family**, not excluded merely for being a new block.

The exact enumerator first visits every \(m\)-subset of the 21 edges on seven labeled vertices, for \(m=4,5,6\), rejecting cycles, degrees above three, and adjacent degree-three vertices. Isomorphic forests are safely identified by sorting their component canonical tree encodings. For an unrooted tree take the minimum over root choices of the rooted bracket encoding with children sorted; equal rooted encodings are recursively equivalent to a rooted isomorphism. Permuting atoms within a triple site pattern does not affect any constraints. This leaves respectively \(6,7,5\) forest shapes. Generate the site's labels from shared atoms, then private atoms, then unused indices outside the triples.

For a given shape, initialize the partial dependency span with the seven triples and the all-sites vector (they already generate the fixed edge toggles). At each state reject an illegal word of weight one, two or three or a rank above ten, and force every weight-four word. Reject more than eight blocks, any inadmissible extra block, any pair sharing more than one site, or any site belonging to more than three blocks. If fewer than eight blocks are known, branch over all remaining compatible four-subsets meeting every triple at most once. When a new block vector \(b\) is added, compute the new span as the union of the old span \(S\) and \(b+S\); an unselected candidate is not already in \(S\), or it would already have been forced. Memoization by the sorted forced-and-selected block set is valid: its span together with the initial vectors determines the whole current generated dependency span. A true completion survives every necessary test, since each forced word then really is a block. Conversely a completed eight-block family in this search is only a **candidate**.

## 3. Every remaining candidate fails a rho-edge lower bound

For each candidate with eight blocks, again let \(M_x\) be the block-membership bitmask of site \(x\). Only \(M_x\mathbin{\&}M_y=0\) allows a \(\rho\) edge, and the prescribed parity of a row is
\[
                          \bigoplus_{y\sim_\rho x} M_y=255\mathbin{\mathrm{XOR}}M_x.
\]
Compute the smallest neighbor subset realizing that XOR, independently for each site; this relaxes symmetry and all other graph restrictions. Run the \(0/1\) recurrence from the seven-block proof with 256 states, and independently confirm each resulting row minimum by enumerating the allowed neighbor subsets. Thus the sum of row minima is no greater than twice the actual \(\rho\)-edge count. Of the 18 forest shapes only four survive to this step:

| Forest edge count | Candidate families | Sum of minimum row degrees |
|---:|---:|---:|
| 5 | 16 | 55 |
| 6 | 8 | 56 |
| 6 | 40 | 54 for 32 families; 56 for eight families |
| 6 | 12 | 56 |

All 76 families exceed the cap \(2m_\rho\le40\). This rules out the claimed branch.

Run \(\texttt{node verify_f64_mixed_diameter_p8_absent_forest.js}\), with no input, downloaded data, or nonstandard package. It asserts the Walsh histogram, full per-shape search counts, all row checks and the degree-cap contradiction; the prefix cap aborts if exceeded. A typical replay is a few seconds.
