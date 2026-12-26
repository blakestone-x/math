# A complete fixed-block-shape NP-completeness classification for optimal HOLAP normalization

**Current verification status (26 December 2026):** Two independent cold mathematical audits passed; see audit reports. Frozen original audited source SHA256 `91dcd92952642c365c7a27d1370f95fa083bf4ef7164f59d8e846edd6a2ff257`. This editorial copy updates status and minor wording only, not the proof or theorem. External expert review and comprehensive novelty remain provisional.

## Scope and primary source

Owen Kaser and Daniel Lemire, *Attribute value reordering for efficient hybrid OLAP*, Information Sciences 176(16) (2006), 2304–2336, DOI 10.1016/j.ins.2005.09.005, arXiv:cs/0702143v1 https://arxiv.org/pdf/cs/0702143. Section 2 cost model is dense block cost M, sparse cost (1+dα)D for d dimensions, block volume M=∏ m_i and D allocated cells. Their §4.1 Theorem 6 proves a polynomial weighted-matching algorithm for volume 2. Their §4.2 Theorem 8 proves NP-hardness for 1×3 blocks at α=1/4 and explicitly conjectures hardness for every fixed block size greater than 2 (arXiv p13). They explicitly note triviality in one dimension. We prove the natural multidimensional interpretation for every fixed shape of volume greater than 2, already for binary allocation masks and a valid fixed α depending only on shape. We do not assert hardness for every possible α: e.g. very small α can make all blocks sparse and the objective independent of normalization. Since the original theorem itself chooses α, this is the same cost-model quantification as that theorem.

The prior source's Conjecture 5 on Cube Similarity and its orbit formula are already handled in the repository's Dec25 packet Computer-Science/Kaser-Lemire-Cube-Similarity-GI-Orbit-Cardinality-Correction-20261225 (commit 43cf2f04507a00816ab5433a7833665068ec7bce); this is an explicitly distinct §4.2 hardness result and not a new count of that prior program. Direct repository search cs/0702143 found only the previous similarity/orbit packet. Conventional exact source, author, optimal normalization, 2×2 fixed full blocks, aiXiv/WRS queries on Dec26 returned primary source and neighboring consecutive-block minimization papers, not this fixed-grid full-block decision problem. Priority provisional; no first theorem claim or external accepted result.

## 1. Exact theorem and cost translation

Fix dimension d≥2 and positive integer shape m=(m_1,…,m_d) with M=∏m_i. The input is a finite explicitly represented binary allocation cube with axis sizes divisible by their block lengths. A normalization consists of independent permutations of each axis. Partition the resulting cube into consecutive axis-aligned blocks of the fixed shape. Storage cost of a block having D ones is min(M,(1+dα)D), and total cost sums over blocks. For nonempty input, minimizing source normalized cost per allocated cell is equivalent to minimizing total cost because #C is normalization-invariant.

**Theorem.** For every such fixed shape with M>2, the storage-bound decision problem is NP-complete at the fixed parameter
\[
\alpha=\frac1{d(M-1)}.
\]
This holds even for equal axis sizes (regular cubes) by zero padding and fixed d. The M=1 case is trivial; M=2 has the source's polynomial weighted-matching algorithm. In d=1 every shape has trivial optimum by sorting ones consecutively; no statement contradicts this exception.

Under the displayed parameter, let B(C,π) count completely full blocks and A(C) count allocated cells. For D≤M−1, sparse cost (1+dα)D=MD/(M−1)≤M. For D=M, dense cost M saves M/(M−1) relative to this sparse extrapolation. Consequently total cost is exactly
\[
H(\pi(C))=\frac M{M-1}\big(A(C)-B(C,\pi)\big).
\]
Thus the source decision is exactly whether a normalization achieves at least a prescribed integer K full blocks. Setting bound M(A−K)/(M−1) is rational with a fixed denominator. NP membership follows by listing each axis permutation and checking all blocks in polynomial time. The remaining proof establishes NP-hardness of the full-block count using explicit binary masks.

## 2. Any shape with an axis of length k≥3

Fix a column axis with block length k≥3 and a different row axis of length r≥1 (this is why d≥2). All other axes have input length equal to their respective block lengths and all entries of each matrix are copied identically over those other coordinates. The optimization reduces exactly to r×k full matrix blocks because the other axes each contain a single block.

Use an Exact Cover by k-Sets instance: universe S of size kq, distinct k-subsets T. For each fixed k≥3 this is NP-complete. A direct reduction from standard Exact 3-Cover is as follows: start with 3q elements, adjoin q disjoint sets D_j of k−3 fresh elements, and allow all T∪D_j with T an original triple and j=1,…,q. For k=3 use the original instance directly. If k>3, the padding groups are nonempty and are independent of original elements. Each k-cover must consist of q disjoint original triples; conversely assign the distinct padding groups to any original exact cover. Duplicate sets may be removed. This proves the claimed NP-hardness without any further assumption.

Construct a matrix with columns S and precisely r identical rows for every allowed k-set T, each with ones exactly in the columns T. Set target K=q full blocks. For a full r×k block, its column group of k elements is contained in the support of every selected row, each support has exactly k elements, so every row support equals that column group. Since each support occurs exactly r times, that column group can give at most one full block and only if itself an allowed k-set. There are precisely q column groups. Therefore reaching q full blocks is equivalent to partitioning S into q allowed disjoint sets. Conversely any exact cover can be achieved by grouping its elements contiguously and grouping all r copies of each set contiguously. The other rows can also be grouped by their own copies; no obstruction. This gives NP-hardness for every fixed shape having at least one block length≥3, including the source theorem as the r=1,k=3 special case whose basic incidence mechanism we credit.

## 3. The genuinely coupled 2×2 case

We prove NP-hardness of maximizing the number of full aligned 2×2 blocks under independent row and column permutations. Equivalently choose a perfect matching of the rows and a perfect matching of the columns; each product pair is a block, full if both selected columns belong to the common neighbor set of the selected row pair. We allow an all-zero extra row to fix parity.

Take a standard 3-Dimensional Matching instance with disjoint X,Y,Z, each of cardinality q≥1, and allowed triples T⊆X×Y×Z. Seek q mutually disjoint triples. Remove duplicate triples. Let P be the set of distinct pairs (y,z) appearing in at least one allowed triple. We introduce these rows:
- an X-row for each x∈X;
- a dummy row D_{yz} for each (y,z)∈P;
- optionally a zero row to make row number even.

The ordinary columns are all 2q elements of Y∪Z. Every X-row has ones in all ordinary columns. Dummy D_{yz} has ones in precisely y and z among ordinary columns.

Put R=q+|P| for the number of nonzero-type rows and choose the integer b=Rq+1. For each allowed triple (x,y,z), add 2b private columns. Each of these columns has ones in exactly the two rows x,D_{yz}, and zeros in all other rows. These private column sets are disjoint for distinct triples. There is only one dummy per pair (y,z), not one per triple. This is crucial because dummies have distinct ordinary 2-element supports. The number of columns is even, since both 2q and each private bundle are even. The binary matrix dimensions and its full dense representation are polynomial in input length.

Call a selected row pair eligible if it equals {x,D_{yz}} for an allowed triple. Its common neighbor set has exactly 2b+2 columns: its own private bundle and y,z. Thus for any column matching, each eligible pair contributes at most b+1 full blocks. Every ineligible row pair has no common private column, since a private column has exactly the two eligible endpoints needed to be common. It contributes at most q full blocks using ordinary columns. Every row pair involving a zero row contributes none. At most q selected row pairs are eligible, each consumes exactly one X-row.

Set threshold K=q(b+1). If fewer than q eligible pairs are chosen, the total number of full blocks is bounded by
\[
(q-1)(b+1)+Rq<q(b+1),
\]
using the loose bound R on all active row pairs. The strict inequality follows from b=Rq+1. Hence any solution meeting the threshold must match each of the q X-rows to a distinct eligible dummy. The remaining row pairs consist exclusively of dummies and perhaps zero row. Since distinct dummy supports are distinct ordinary two-element sets, their intersection has size at most 1, so such pairs cannot contribute any full block; no common private column exists for them. Consequently every selected eligible pair must attain its individual maximum b+1.

To attain b+1 full blocks for a row pair, all 2b+2 common columns must be paired internally by the single global column matching: a matching has disjoint edges, and b+1 productive edges exhaust exactly those common columns. Consider two distinct selected eligible pairs. Their private column sets are disjoint. Their two ordinary sets {y,z} are distinct because selected dummy rows are distinct. If they shared an ordinary column, their entire common-neighbor sets would intersect in exactly that one column. For that column to be paired internally in both sets, its unique partner would have to belong to their intersection and be distinct from itself, impossible. Thus the selected eligible pairs have pairwise disjoint ordinary sets across Y and Z. They also have distinct X-rows. By eligibility they are q distinct triples of T with all coordinates disjoint, a perfect 3-dimensional matching.

Conversely, given such a matching of triples, match rows x to their selected D_{yz}. Pair remaining dummies arbitrarily, including any extra zero row, since total parity is even and the 2q selected rows were removed. Independently match each selected ordinary pair {y,z}; they partition the ordinary columns. Within each private bundle (selected or not) pair its columns arbitrarily. Each selected eligible row pair then has b full blocks from its private bundle and one from its ordinary pair. Therefore the total reaches q(b+1). This establishes the reduction.

Note that private columns may in an arbitrary proposed solution be paired with ordinary columns. The saturation argument above explicitly permits this and does not assume private columns are paired within their own bundles. The shared-one-column impossibility is valid for any such matching.

## 4. Remaining shapes, regular cubes, and edge cases

If M>2 but no axis length exceeds 2, at least two axes have length 2. Apply the 2×2 construction on any such two axes; for all other axes take input sizes exactly their prescribed block length and repeat each matrix entry over them. There is one block on each extra axis and it is all ones exactly if the matrix block is all ones, independent of permutations on extra axes. Therefore the same threshold and hardness hold in the complete higher-dimensional shape.

To require equal axis sizes, choose a common size n at least every constructed axis size and divisible by all fixed m_i. Add all-zero slices on every axis; equivalently outside the original active Cartesian box set all entries zero. Full blocks cannot contain any padded zero slice. In the k-cover reduction, a full column group still consumes k original columns; the number of such possible successful groups is at most q, even if many other padded groups exist. The same exact-cover saturation applies. In the 2×2 reduction, the count of row pairs contributing anything is still at most R, because each must use original active rows. Ordinary columns still number 2q and padded columns never belong to a common neighbor set. The threshold proof is unchanged and leftover zero rows/columns may be paired appropriately in a yes-instance: original total row and column counts were even after the parity adjustment, so differences to n are even. In the other fixed axes the active coordinates are exactly one block long; they must all lie in one full productive grouping. A yes-normalization places them contiguously, so the same equivalence holds. Since d,m are fixed, n^d is polynomial in the original input size. The construction is thus valid for both rectangular and n-regular explicit cubes.

Trivial negative instances with insufficient triples/sets or empty universes can be preprocessed in polynomial time and mapped to fixed no/yes instances, respectively; if storage bound is required nonnegative, this avoids any nonsensical negative threshold. For all nontrivial yes-capable instances, the total allocated-cell bound A≥MK follows from the existence of q selected distinct support blocks; in the other cases any negative H target may directly encode a no-instance or use that preprocessing. Cost translation remains exact.

For M=1 the objective is independent of normalization. If M=2 there is exactly one nontrivial axis, pairing coordinate values by minimum-weight perfect matching gives independent costs summed over pairs; minimum-weight perfect matching computes optimum as in source Theorem6 (this also holds at other fixed α). If d=1, order all ones consecutively so that as many full blocks as possible are achieved; more generally, for any cost min(M,cD) with c≥1, transferring ones from a less full to more full block never increases cost by discrete concavity, so this ordering is optimal. This completes the fixed-shape classification for the source's cost-model choices.

## 5. Status

This proves the source's open §4.2 conjecture in its natural multidimensional, shape-fixed, cost-parameter-allowed sense, including the genuinely coupled 2×2 block case. It does not claim hardness for arbitrary α (the cost can become trivial), for d=1, or for different consecutive-run minimization objectives. The standard X3C and 3DM NP-completeness results and the source's exact-cover 1×3 proof are prior; the private-column saturation reduction is the central distinct mechanism for the 2×2 case. Two independent internal mathematical reviews passed; comprehensive external priority remains provisional.
