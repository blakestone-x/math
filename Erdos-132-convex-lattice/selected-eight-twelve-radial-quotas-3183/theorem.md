# A finite scale and pair quotas for the 25-point selected eight-path (3183)

Let $S$ consist of 25 distinct planar sites with exactly twelve realized distances, in increasing order $\lambda_0<\cdots<\lambda_9<\lambda_{10}=1<\lambda_{11}=D_0$. Assume the eleven nondiameter lengths each occur on at least 26 original pairs. Suppose the original diameter graph is a forest containing a **selected eight-path**: eight successive diameter vertices with an actual diameter isolate $Y$ at unit distance from the two neighbors $L,R$ of an internal pivot $U$. Put $q=UY$.

**Proposition.** We have $2/67<q<2/13$. In units of $q$, every realized length is strictly below $34.5$. This supplies an initial scale only. It is not an exclusion of twelve labels or an order-25 proof.

## 1. Initial radial cover

The successive distance ratio bounds of [1319][1319] and the third-distance deficit in [2199, §3][2199] use the richness hypothesis, not a limit of eleven labels. In particular the first ratio is at most $1.932$, all ratios at most two, and $\lambda_9^2\ge1-(D_0^2-1)$. The six-turn and near-selector proof of [3103, §1][3103] concerns the induced diameter path and the actual selector only. It gives $D_0<1.143$ and $q<2/13$ here too. In units of $q$ write $M=1/q$, $D=D_0/q$ and $\ell_i=\lambda_i/q$. The radial frame of [3103, §2][3103] gives $M>6.5$ and $.86<D-M<1$.

Set $e_i=\min\{j:\ell_j\ge\ell_i-1\}$. It is a nondecreasing word with $e_0=0$, $e_i\le\min(i,10)$ (use $D-M<1$). For each site other than $U,Y$, the two radial distances $r,s$ from $U,Y$ have $0<r-s\le1$ and a maximum of two signed realizations for a fixed record. Thus $r=\ell_i,s=\ell_j$ needs $e_i\le j<i$, and at least 23 sites must be supplied. Skip words with $2\sum_i(i-e_i)<23$.

For a proposed lower bound $R$ on $M$, reuse the [3103, §2][3103] exact envelopes. The upper envelope starts at $A_0=1$; use the first factor $1.932$ and subsequent factor two, and take the minimum with $1+A_{e_i}$ when $e_i<i$. Lower seeds at the third, second and largest ranks are $R-1.19,R,R+.86$; at lower ranks seed zero. Propagate by taking maxima in descending order with the halved successor and subtracting one at $e_i$ when $e_i<i$, then take prefix maxima. The normalized lower-bound proof also propagates exactly as in 3103, since it uses $q\le1/R$ and the top seed with $D-M>.86$. These estimates are functions of the top distances, the selector and the gap ratio, with no rank-count restriction. Seed indices are now 9, 10 and 11.

For each prefix use the least of three upper bounds established in [3103, §2][3103]. First append two sites per incoming record, excluding records entirely within $e_{11},\ldots,10$: this high narrow block has labels above $.8D$ and mutual differences below $.14$, whereas high record gaps exceed $.39$. Second, when $5C_j\ge4(R+1)$ at the start $j$ of a terminal block, use the prefix before $j$, at most two per crossing record and $\lfloor k^2/2\rfloor$ in the block of $k$ high labels. The latter bound uses the weighted record graph: doubles need gap above $.69$ versus single gaps above $.39$, so in each triangle a double is its longest edge; the two ends of a doubled edge have combined weight to every other vertex at most two. Finally, for $A_i<.85R$ use $h^2-2$ with $h$ labels satisfying $A_j+A_i\ge R+.86$, since the sites are strictly on the pivot side of $LR$ and the ordered pair of distances to $L,R$ is injective there, excluding the two reserved anchor pairs. None of the three bounds depends on the number of labels.

Round lower halves down on the grid $1/1{,}024{,}000$. Exclude a word when the envelopes clash or the last prefix cannot supply 23. The verifier first reproduces the two published 11-label counts (41,990 words, 11,873 survivors at $R=6.5$ and zero at 26 for 21 required sites). For 12 labels it enumerates 149,226 words, of which 137,034 meet the immediate record-count condition. Its surviving counts for $R=6.5,26,30,32,33,33.5$ are respectively $54125,44,26,21,5,0$. At $R=33.5$ none survives, proving $q>2/67$ and hence $D<M+1<34.5$. This proof does not reinterpret the earlier eleven-label signed-slot or path-search certificate as a twelve-label certificate.

## 2. Pair-bin quotas and optional classes

The eleven nondiameter quotas leave at most $300-11\cdot26=14$ diameter pairs. In a connected diameter tree the eight-path uses seven of these and eight active sites. Its selector is an isolate. Consequently at most seven of the 16 sites outside those nine anchors are active and at least nine are diameter isolates. The active-site statement requires connectedness.

For an already justified signed-slot cover of the residual sites, take a proper coloring of the compatibility graph. The actual clique uses 16 distinct classes. Make bins for the fixed pairs, each fixed-site/class pair, and each unordered pair of distinct classes. Give each bin the union of all its compatible rank masks. An actual pair consumes its bin only once. For any nonempty subset $W$ of the eleven nondiameter ranks there must be at least $26|W|$ bins whose mask intersects $W$. Compute all 2,047 tests from the 4,096 mask frequencies by summing over submasks of the complement. Correlations within union masks and inclusion of optional classes only make this supply an upper bound.

There is a second upper bound when only $k=16$ classes may be occupied. For each class $j$ let $a_j$ count its fixed-site bins intersecting $W$ and $g_j$ count its other classes with an intersecting bin. Let $F_W$ be the number of intersecting fixed pairs. Then eligible supply is at most
$$
          F_W+\left\lfloor \frac12\sum_{\text{largest }k\text{ scores}}
                        (2a_j+\min(k-1,g_j))\right\rfloor .
$$
Indeed, on the occupied classes each internal pair counts twice in the degree sum, and each fixed-site pair counts once. Each occupied class can have at most $k-1$ occupied neighbors and $g_j$ eligible neighbors. Taking the $k$ largest scores can only increase the true sum. Either upper bound can reject, but neither certifies a geometry.

If exactly 16 classes remain, a required empty bin or more than 14 forced-diameter bins rejects. If there are optional classes, do not charge all of their forced-diameter bins. A safe separate lower bound is the fixed forced-diameter count plus the sum of the 16 smallest per-class minima, where each minimum counts forced diameters to the nine fixed sites for each candidate in that class.

## 3. Reproduction and scope

Run the supplied verify.js with Node and compare its JSON output with replay.json. Arithmetic on grid integers stays below $2^{53}$. The last three diagnostics are purely combinatorial: a pair of ranks fails $51<52$ despite passing all singleton quotas; the adjusted case passes all subset quotas; and a star of optional bins passes the raw quota but can supply only 15 pairs of its special rank once 16 classes are chosen. These are not geometrical configurations. We did not find a ready-to-replay twelve-label signed chart; the scale and filters are inputs to such a chart, not its completion.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[3103]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md

[3103-scale]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/verify_scale.py
[3103-opt]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/opt.cpp
