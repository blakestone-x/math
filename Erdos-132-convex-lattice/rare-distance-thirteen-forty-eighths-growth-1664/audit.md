# Independent internal audit: reciprocal radii and adaptive frame quotas

**PASS**, including the edge bound, prefix statements in the low-rarity regime, unconditional growth estimate, and the stated limitation of the two chosen majorants. This is an internal mathematical check, not an external review, a formal verification, a priority determination or a conclusion at every finite size.

Reviewed input SHA-256:

* theorem.md: 02214ccfbc5b04eba00699f29e368e06f29b3cf8f2db1354ac5f6e683cc3a1bb
* radii.md: 7d525ebdf8be50d2e2d528ede8e4452481a5af35648ba00e215af08c38578db9
* proximity.md: d867933f78899769c6a972eb700669fa53981f36f4c9e3ba3f5abe571b3682b3
* selection.md: faa780851cd02b2624768469c53565bf99c45c52d9d37f8e8279f4cb6b5abb40
* frames.md: 8e4c6ba884943851e7f1f0a56bf82efb96aa6cc6cc14ac7a82ebd678196be122
* verify.py: 6b29c949f4a59ab11f5c6170cef3a5c113ea4db25055fc03c3fed366b18697c6
* replay.txt: a5d8519778c4011f0b70cad02587dea619c89a50c2bcf27a7339d57708fcc1b8

The supplied isolated Python 3 replay matched exactly. [independent.py](independent.py) and [independent.out](independent.out) give separate exact diagnostics using only the Python standard library. These are finite stress checks; the proof audit is below.

## 1. Conic exceptions

I checked the published [Natarajan–Sheffer, Theorem 1.2 and Corollary 1.3](https://link.springer.com/article/10.1007/s00454-026-00872-4). The two polynomials can use the same constant Pfaffian chain, with bounded complexity independent of the coefficients. A noncircular irreducible conic contains neither a line arc nor a circular arc. Two distinct nonconcentric circles have none of the exceptional paired arcs. Thus for $h$ points on one such conic or $h$ on each of two such circles the number of distances is $\gg h^{3/2}$ uniformly, removing the at most two intersection points if desired. Since the full rank list has size at most $n$, this gives the asserted $O(n^{2/3})$ bounds. It does **not** control a single circle.

I also checked the alternative proximity proof. The degree-two intersection and swapped two-site codegree bounds from the independently reviewed transfer do not require the old size threshold once the directional pruning is in place. Restricting to at most $a$ labels and $a$ product sites retains the $32\cdot11+156=508$ coefficient. Clearing the two rational parametrizations gives bidegree at most $(4,4)$ and total degree at most eight, not the zero polynomial since an opposite pinned distance is nonconstant. Generic cuts avoid zero-line components. The boundary count is at most $64(k+1)$. In an occupied cell with no boundary root, the real zero set in the closure is compact. Removing repeated factors and vertical factors does not change it there. Each remaining irreducible factor involves $u$, so it cannot divide its own $u$-derivative or the derivative of the squarefree product. An extremum of $t$ therefore contributes one of at most $8\cdot7$ common zeros by [plane Bézout, Mathialagan Theorem 5.5](https://arxiv.org/pdf/1912.01883#page=14). Thus $64(k+1)+56\le256k$ suffices. The chosen floor for $k$ has argument at least two under the contradiction hypothesis. Same-cell energy is at least $16h^2$, off-diagonal at least $8h^2$, and the two lists each have size at most $2h^2/k\le2^{14}n$. The resulting $h\le2^{37/3}n^{2/3}$ contradicts the pruned lower bound.

## 2. Radius ordering, including ties

For noncollinear triples subtract the first squared distance from each of the next two. The affine map obtained by matching these two independent affine coordinates makes **all three** translated squared-distance differences the same polynomial on the entire plane. Identical vanishing would imply an isometry carrying each anchor to its counterpart. A quadratic with positive-radius circular locus has nonzero scalar quadratic part. Invertibility makes the comparison a similarity of ratio $\mu>0$, with $\mu\ne1$, possibly reversing orientation.

If the number of distinct shared records exceeds the heavy-circle threshold, the same is true of the realized tests on each side since each test at one triple gives only one record. Both circles must have center $O$, so the similarity fixes $O$. In those coordinates the linear and constant terms on a test circle of radius $a$ give $p_j=\mu U^Tp'_j$ and $(\mu^2-1)(|p'_j|^2-a^2)=0$. Hence the two ordered owner-test radii are $(\mu a,a)$ and $(a,\mu a)$. Neither common weak order can hold. An equality tie would require $\mu=1$; then an affine difference vanishing on the entire circle vanishes identically and the shapes are congruent. A singleton locus causes no problem. For collinear triples the signed ratio $s$ and intercept $s(s-1)|u|^2$ determine the ordered shape; in noncongruent cases one obtains a line restriction on tests, including mixed triples.

The order is chosen globally only after the width cut. Counting ties in both candidate totals merely ensures that the larger total is at least half; the selected set counts each ordered pair once. At a fixed owner each record has at most two preimages by the first two distinct anchors. These steps leave at least $m^2/8$ records with multiplicity. I separately generated 103,680 strict reciprocal and 34,560 tie examples, with rotations and reflections; the tests include 8,640 records with zero entries.

## 3. Range and cardinality

The hereditary bound of batch 1640 is input at all scales, not only on its former contradiction sequence: the point-halfspace graph has precisely the directed long edges, no loops, and its forbidden complete bipartite subgraph follows from the bipartite product bound. Thus $D\ll H$. Together with $H^5/D^4=o(n^{13/48})$ this gives $H=o(n^{13/48})$ and $H/D=o(n^{13/192})$. The already established quarter-power edge bound excludes a bounded subsequence of $H/n^{1/20}$, since $D\to\infty$. This last use concerns the earlier theorem, not the desired stronger one.

The initial pool has size $\gg nD/H$, which dominates $n^{11/12}$ because $13/192<1/12$. The shell deletion at the larger cutoff and removal of $O$ are therefore affordable; the long-distance witnesses need not remain in the pool. This leaves the two separate facts: the pool has at most $R_1=O(n^{3/4})$ sites on **any** circle, and circles centered away from $O$ have the stronger $O(n^{2/3})$ bound. No mass estimate for the union at the smaller threshold is needed. The median and violation steps give $B\asymp H^2/d$, with $B/s\to\infty$, $B=o(n^{13/24})$ and $|Y|/B\to\infty$. The lexicographic displacement and line bounds use the gap $2B+2$, even after passing to a subsequence. In particular $13/24<2/3$ controls the line case above.

The disk columns are fixed for all tests in $Y$. The bounded active-group count also covers tests in the discarded remainder: they have only one side of full groups. The packing argument retains the bits of every site of an active column, so the circle trace dimension bound applies without site-dependent masks. At separation $256\sqrt{s/B}$ the number of parts is at most $342B/(256^2s)<B/(100s)$. Smaller parts cost at most one hundredth of a full group. Fixing $\lfloor a/8\rfloor$ owners in each surviving part preserves a constant fraction of $Y$ because $a\ge s\to\infty$.

For a fixed owner $i\ne O$, the image of $O-i$ determines a **direct** rotation. Thus the full label determines the ordered partners; if $O$ had not been deleted this inference would fail there. Even after all previous assignments, at least $5a/8$ partner sites remain unreserved and unused in that part. Their ordered-pair count exceeds $s^2/4$ eventually. Every saturated candidate costs $L_*$ distinct earlier owners on the **same** centered shell, since the last label entry has norm $\rho(i)$. Thus at most $R_1/L_*\le s^2/16$ candidates are saturated globally on that shell. No reserved owner is lost. Within an oriented shape, specifying $h_i(O)=w$ now fixes the entire label, so the quota survives all subsequent selections. For a class based at $z_0\ne O$ use concentricity instead; $w=0$ gives at most one. The resulting class cap is $O(n^{17/24})$ since $3/4-2/48=17/24>2/3$.

I stress-tested interlaced assignment on 256 rotated copies of a 32-site configuration, with all 32 shells distinct. Off-center circles meet at most 64 sites, giving a genuine all-circle bound of 256. A cap of four and deliberate preference for repeated labels produced 63 saturated labels at one shell, close to the allowed 64, and 21,224 unavailable candidate choices. All 1,024 reserved owners still received disjoint partners; a later orientation-preserving restriction respected the quotas.

Each usable split is counted on an active column. The total width is $O(B\sqrt{s/B}\,n|Y|)=O(mn\sqrt{Bs})$ before the radius filter, since $|Y|=O(m)$. Disjointness gives at most $B$ unusable triples per test. These are exactly the hypotheses needed for the stated width cut, without reselecting owners.

## 4. Rectangular frame count

With $X=Bq^4$ we have $Tq\ll Xs=o(n^{14/48})$, so the squared relative record loss across shapes is $O(Tq n^{-1/3})=o(1)$. Overlarge supports cost at most $m/64$ owners, as supports are now disjoint. A retained shape has mass $\gg r_0m$; passing to one of at most two orientations keeps $r\asymp r_0$ owners because each owner carries at most $m$ records. The two support estimates are $O(Bs q^3r)$ and $O(nq\sqrt{Bs})$; only at this stage can the latter be used for normalized images.

In the former (C8), now (F4), the class cap is needed both for the number $E_w\le RW_w$ of large-class pairs and for the equal-center term $RZ_{ij}$ of (F3). The quota covers **all** classes of the chosen oriented shape, including the $k,l$ in that second count. The unequal-center estimate uses incidences with distinct equal-radius circles centered at $x+a$, not an occupancy bound on those circles. For $a\ne0$ the displacement $(1-A)a$ distinguishes rotations, and fixing the angle, center and initial frame fixes the second frame. This gives the multiplicity $W_w$. The incidence estimate on small classes is unchanged: the direct isometries still have distinct preimages of zero, and the projection argument uses no site circle cap. The long-gap output count still uses $B$, not $Bs$.

Before division by $rm^3$ the four upper terms are
$$
Br^2m,\qquad \sqrt B\,mr^{5/2},\qquad mR^2r,\qquad m^{7/6}r^2\sqrt R.
$$
I substituted $r=\lambda m$, $m=n/q$, $R=O(n^{17/24})$ directly into these raw terms and applied the two support bounds for $K_0^2\lambda^t$. The resulting powers of $(B,s,q,n)$ are
$$
(5/2,3/2,6,-1),\quad(7/4,5/4,5,-1/2),\quad
(2,2,8,-7/12),\quad(3/2,3/2,35/6,-23/48).
$$
In each row the $q$ exponent is at most four times the $B$ exponent. Substituting $X=o(n^{13/48})$ and $s\asymp n^{1/48}$ therefore gives powers $-7/24,0,0,-1/24$ and a positive little-oh factor in every row. This contradicts the Cauchy–Schwarz lower bound. The majorant identity $U^8V^5=X^{24}n^{-13/2}$ applies to the two stated upper envelopes, not to the actual counts.

Finally $1-(13/48)/4=179/192$ and $(13/240)(5/4)=13/192$. Dividing the edge bound by $n$ bounds the number of nonrare distances in the indicated prefixes. For the unconditional lower bound, if the rarity assumption holds, choose the small constant in $J$ **after** fixing the absolute edge constant. Division by $Jn$ then makes the nonrare fraction less than half eventually. The prefix exists by the two-center bound. Otherwise the number of rare distances already exceeds $n/128$. No effective constant for the improved rate is asserted.

