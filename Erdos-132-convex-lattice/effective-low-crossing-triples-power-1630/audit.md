# Independent internal audit: local low-crossing triples and the one-sixth bound

**PASS, at the scope and rates stated.** This is a mathematical review with separate finite diagnostics, not a formal proof, an all-size solution to the rare-distance conjecture, an external peer review or a priority claim.

Reviewed SHA-256 hashes:

```
a73df991633f2f36a6369e6d09d1338d685ba62e675c491c3313739fb78088ce  conics.md
8e77978cf1fdafaaa9d2a4f15ab3619d673b8276f61042341a6bcd5d16af3abc  replay.txt
887ff1d4af94facc2a5c8f812955b1f85e89806efa6db61e3935bf0d9a7778f2  selection.md
fa6b6107c1ca110ef401dddd6271615661dfc4b35f0f8a07298d2e7b968998c3  theorem.md
6a204e65225fe2e354fa4c2321d2a99b7ebb6b8a668feeabf3e8a1ff19b74903  verify.py
```

## 1. Heredity, quantifiers and degree selection

[**Mathialagan, Theorems 1.3 and 1.4**](https://arxiv.org/pdf/1912.01883#page=2) apply to general planar parts of sizes $2\le a\le b$, with a logarithmic loss for $a\ge b^{1/3}$ and a stronger estimate below that threshold. In a complete block, two fixed centers in either part bound the opposite part by $2J^2$ via two-circle intersections. Thus the logarithm is $O(\log(2J))$, proving (S1). The bound is not used when one part is a singleton.

[**Chan–Har-Peled, Lemma 3.12**, p. 9](https://arxiv.org/pdf/2112.14829#page=9) gives $O(k(n'+m'))$ incidences between $n'$ points and $m'$ halfspaces in dimension at most three when the incidence graph contains no $K_{k,k}$. In particular there is no further logarithmic cost and the dependence on $k$ is linear. On the lifted point $(x,|x|^2)$ the halfspace test is exactly $|x-y|^2\ge\min(\Lambda)^2$. The threshold is positive, so the diagonal is absent. The planar labels of any two parts of a complete incidence subgraph must therefore be disjoint. For $k=\lceil C J L\rceil$ sufficiently large in this sense, (S1) rules out a $K_{k,k}$. There are $|S|$ lifts and $|S|$ distinct upper halfspaces and the incidence count is twice $e(F[S])$. If needed one can lower the threshold slightly before applying the result: the finitely many strict nonincidences have positive slack, including the diagonal. The graph being restricted uses the **original** list of distances, not the longest distances recomputed in $S$.

Write $C_0$ for a constant in (S2). Taking $C_1\ge8C_0$ gives $e(F[U])\le2C_0e(F)/C_1$. Edges meeting the low-degree vertices cost at most $Dn/8$. Every remaining edge not internal to $U$ contributes at least one medium-degree incidence. The weights $\sqrt{d/(JL)}$ sum to at most $\sqrt{C_1}/(1-2^{-1/2})$; pigeonholing by these weights and dividing by $2d$ gives the claimed class size. Restricting to the most frequent chosen sector loses at most a factor 36. The class lower cutoff tends to infinity, so each chosen sector eventually has at least two neighbors.

The layer claim remains valid with collinear boundary sites: peel only extreme vertices. A site removed at stage $i$ is a convex combination of at least two distinct previous hull vertices immediately before stage $i-1$. For the fixed opposite endpoint the strictly convex squared-distance function gives a strict increase at some such vertex, even if the opposite endpoint has been peeled already. Iterating yields $i-1$ distinct larger lengths.

## 2. Why only boundedly many groups matter

For a steep pair the displacement to the lower site has negative dot product with every chosen upward neighbor vector of the higher one. All resulting distances are strictly longer and therefore still in $\Lambda$. The higher site's chosen neighbors are disjoint from its lower sites. The product estimate bounds this lower count by $O((JL)^2/d)$, including the singleton allowance since $d\ll JL$. Summing by higher endpoint and deleting vertices of more than twice the mean steep degree leaves at least half, with maximum steep degree at most the asserted $B$. Rounding up to a multiple of four preserves the order; $B$ may tend to infinity. The ratio of retained sites to $B$ tends to infinity since $n\ge J^6$ and $L=\log(2J)$, so ignoring the last incomplete block is harmless.

For a test site $z$, discard its at most $B$ steep neighbors **only for this test**. On one side of its group, write $0\le s\le s'$ and $|t|\le s/10$, $|t'|\le s'/10$ for the nonexcluded sites relative to $z$. Unless they are steeply related to each other,
$$
(s'^2+t'^2)-(s^2+t^2)\ge(99/100)(s'^2-s^2)\ge0.
$$
This also handles ties. A query disk with an outside site before an inside site entails a strict radial decrease, so the two sites must be steeply related. If the first outside site precedes the last inside site, every subsequent inside site in their span is steep to the first, and every preceding outside site in the span is steep to the last. With at most $B$ omissions, the span has at most $3B+2$ positions. No mixed block can lie strictly before or strictly after it. An interval of that length meets at most five blocks of size $B\ge4$. Without an inversion there is at most one mixed block. Reflecting handles the other side, and counting the block of $z$ gives at most eleven blocks total. A different site with the same horizontal coordinate as $z$ was necessarily excluded.

## 3. Matchings and rank transport

[**Csikós–Mustafa, Theorem A**, pp. 1–2](https://drops.dagstuhl.de/storage/00lipics/lipics-vol189-socg2021/LIPIcs.SoCG.2021.28/LIPIcs.SoCG.2021.28.pdf#page=2) states the classical perfect-matching existence bound in terms of the **dual** shatter function. Their definition of crossing is membership of exactly one endpoint. The finite set system here is all distinct disk traces on one group. Any $k$ traces can be represented with no boundary sites by slightly enlarging closed disks on the finite ground set. The number of membership classes is at most the number of complementary regions of the circles, at most $k(k-1)+2$ by adding circles one at a time. Thus the dual shatter bound is uniform of order $k^2$; the same holds after restriction to representatives. The theorem gives $O(\sqrt B)$ crossings simultaneously for every trace, not just a guarantee for an average trace.

Both $B$ and $B/2$ are even. If the two underlying matched pairs are monochromatic and their two representatives agree, the entire quadruple is monochromatic. Every split selected triple therefore charges a first- or second-matching crossing, and each charged edge belongs to only one quadruple. This does not require a fresh matching for each disk. Choosing one triple per quadruple and one owner per triple keeps a constant fraction of the sites. At fixed $z$, disjointness excludes at most $B$ owners from usable pairs. A split usable triple forces a mixed block of nonexcluded sites, so the eleven-block estimate suffices.

Rank the **global distinct** distances including zero. The span between the least and greatest ranks of a triple is precisely the number of cuts between successive ranks separating that triple, even for repeated distances or $z=p$. Unusable pairs are discarded independently of the threshold. Thus summation gives at most $Cmn\sqrt B$ total span. Since $q=n/m\ll JL$, $B\ll (JL)^2$ and $n\ge J^6$, we have $mB=o(m^2)$. At most $m^2/4$ pairs have usable span above $4Cq\sqrt B$. Hence at least $m^2/2$ pairs remain. Given the first of $O(n)$ ranks, each of the other two has $O(q\sqrt B)$ options, allowing either sign. This yields $T\ll Bq^3$, with no assumption that the first rank is extremal.

## 4. Conic overlap and the displacement-circle improvement

I rechecked the inherited argument and separately checked the new large-class estimate. Each record has at most two preimages per owner. For two noncollinear triples, subtracting first squared distances gives an invertible affine transition $x'=Mx+t$. If $|Mx+t|^2-|x|^2$ is identically zero then $t=0$, $M$ is orthogonal and the ordered bases are congruent, including possible reflection. Otherwise the test site lies on a proper quadratic or lower-degree locus. A collinear triple has a linear relation of slope $r\notin\{0,1\}$ and intercept $r(r-1)|u|^2$; coincidence fixes its shape and the mixed case pulls back to a proper line. A line has at most $2J$ owners, a contained line factors out, and a quadratic containing a positive-radius circle is proportional to its equation. Batch 1596 with $Q=n^{1/6}/2^{16}$ gives the $O(n^{5/6})$ circle cap. [**Pach–de Zeeuw, Theorem 1.1**](https://arxiv.org/pdf/1308.0177#page=2) gives $O(n^{3/4})$ sites on any remaining degree-two curve by the ambient distance count; the theorem is uniform in degree and excludes only curves containing a line or circle.

For each record the square of the number of owners outside a largest shape class is bounded by the number of ordered different-shape pairs there. Cauchy therefore bounds the erased mass relative to $m^2$ by $O(\sqrt{Tqn^{-1/6}})=o(1)$. Discarding oversized disjoint supports costs at most $m^2/64$ further records. The larger orientation by record mass retains at least $r_0m/64$ records and $r\ge r_0/64$ frames. This gives (C4), hence $S\gg rm^3/T^2$ in (C5). The layered displacement norm is at most $\sqrt3 J|S'|$ for each subset $S'$ by the cross-energy identity and the triangle inequality. Translations including the identity cost at most $3J^2r^2m$. Different inverse-frame concurrence classes share at most one index; thus the total mass above $2\sqrt r$ is at most $2r$. When the conjugating index is small-class, intersecting input sets **within each destination layer** costs at most two per distinct-center pair per layer. This gives $O(Jmr^{5/2})$ overall. For a large conjugating index but small-class rotation pair, summing the large masses gives $O(mr^{5/2})$.

For fixed distinct centers take $a=v_k-v_l\ne0$. Planar conjugation preserves the rotation matrix $A$, and the image displacement $(I-A)a$ distinguishes all such matrices and lies on the circle of center $a$ and radius $|a|$. Its unweighted displacement sum counts incidences with the $m$ **distinct** circles centered at $x+a$ for $x\in P$. If $s=\sum_y d_y$ is this count, then
$$
s^2\le m\sum_y d_y^2\le m\{2m(m-1)+s\},
$$
so $s=O(m^{3/2})$, even counting zero displacement. At fixed $w$ each angle has multiplicity at most $W_w$, since specifying the angle and $i$ determines $h_j$ and $j$. Summing over at most $W_w^2$ ordered choices of conjugating indices gives $O(W_w^3m^{3/2})$ in the summed (C7). Consequently
$$
Z_w\ll mR E_w+m^{5/4}W_w^{3/2}\sqrt{E_w}
\ll mR^2 W_w+m^{5/4}\sqrt R\,W_w^2.
$$
Use $\sum W_w\le2r$, $\sum W_w^2\le4r^2$ and $r\le m$ before dividing by $rm^3$. The four exponents of $n$ in (C8) at $J=n^{1/6}$ and $R=O(n^{5/6})$ are $-2/3,-1/3,-1/3,-1/3$, with powers of $q$ at most two. This contradicts $Tq=o(n^{1/6})$.

## 5. Rates and diagnostics

Substitution gives $Tq\ll Bq^4\ll d(JL)^4/D^4\ll (JL)^5/D^4$, which is $o(n^{1/6})$ under (2). Thus $e(F_J)\ll n+n^{23/24}(JL)^{5/4}$. Dividing by $nJ$ leaves a second term of order $n^{-1/24}J^{1/4}L^{5/4}$, small at a sufficiently small fixed multiple of $n^{1/6}/(\log n)^5$ and vanishing in the asserted little-oh range. Dividing instead by $n$ gives the bounded nonrare count at $J\le n^{1/30}/\log n$. More than $n/128$ rare distances already implies the unconditional lower bound.

The supplied replay matched. Independently run `python3 -B independent.py` and compare with `independent.out`. The diagnostics include 24,410 lifted threshold graphs with strict perturbation and extreme-only peeling, 171,948 admissible inversion words, all 256 quadruple implications, and a 120-site clustered example with repeated horizontal coordinates and genuine inversions. Two-level matchings there are chosen by exhaustive minimization on the finite test ranges. The sum of rank spans and the count of disk splits both equal 14,018. The example uses its actual number of ranks, not an artificial rarity hypothesis. There are also 864 displacement-circle checks and exact exponent calculations. These tests do not establish the asymptotic claims on their own.
