# A generic selected-seam radial band obstruction with ten allowed lengths

**Local theorem.** Let $S$ be a finite set of at least 21 distinct planar points whose diameter graph is a forest. Normalize the two largest actual lengths to $D_0>1$ and one. Suppose all lengths belong to an increasing list of ten allowed positive values $\lambda_0,\ldots,\lambda_9$, some possibly unused, with $\lambda_8=1$, $\lambda_9=D_0$, and $\lambda_7^2\ge1-(D_0^2-1)$. Assume every successive ratio of the allowed values is at most two, with first ratio at most $1.932$, and for every $i\ge1$ assume
$$
 \lambda_i^2\le
 \max\{3.7321\,\lambda_{i-1}^2,\ 4\lambda_{i-1}^2-\lambda_0^2\}.
 \tag{1}
$$
There do not exist distinct $U,L,R,Y$ with $UL=UR=D_0$ and $YL=YR=1$, where $Y$ is a diameter-isolate and $1/18<UY\le1/13$.

**Consequence.** A 21-site failure of Erdős–Pach #132 with exactly ten realized lengths and such a marked seam would have $UY>1/13$. Indeed [2199] supplies the forest and third-rank deficit, [1319] supplies the ratio premises, and [2695] provides the strict lower bound $UY>1/18$. This is not an exclusion of every seam or of all twenty-one-site cases. The local theorem uses no unit-cut, component-count, strict-minimum, or external flank hypothesis and no requirement of 22 pairs at any distance.

The possibility of virtual ranks in the local statement is literal: no asserted realization or multiplicity of an allowed placeholder is used. In particular a smaller actual palette satisfying the corresponding ratio bounds may be padded inside its first actual low gap when those inserted ranks preserve all assumptions. Such insertion preserves (1) because its right-hand side is increasing in the predecessor and preserves the first ratio bound; it leaves the actual minimum and actual top three fixed when a low gap is used.

## 1. Mandatory original sites and signed radial slots

Put $q=UY$ and $x_0=LR$. Since the diameter graph is a forest, $x_0$ is not diametral and $x_0\le1$. Since $Y$ is a diameter-isolate, all its contacts are at most one. The near-intersection calculation and radial contraction of [2695, §1] hold even when a shared-mate chord equals one. Scale by $1/q$ and put
$$
 M=1/q,\quad D=D_0/q,\quad X=x_0/q,\quad
 f=\sqrt{M^2-X^2/4},\ H=f+1,\ P=2f+1=D^2-M^2.
$$
We have $M\in[13,18)$, $D-M\in(.86,1)$ and
$$ U=(0,0),\quad Y=(1,0),\quad L,R=(H,\pm X/2). $$
Use $\ell_i=\lambda_i/q$ for the ten allowed scaled labels; $1$ is an actual low rank $q_i$ and $X$ is an actual rank $x_i\le8$, allowed to equal $M$. Every other site $T$ has radii $r=UT>s=YT$ and $r-s\le1$. For $T=(a,\pm b)$, $b\ge0$, the two support lengths $\ell,g$ in increasing order satisfy
$$ a=\frac{1+(r-s)(r+s)}2,\quad
 b^2=\frac{((r+s)^2-1)(1-(r-s)^2)}4,\quad
 \ell^2,g^2=D^2+r^2-2Ha\mp Xb.                           \tag{2} $$
The two support lengths cannot both be $D$, since besides $U$ the other intersection of the two radius-$D$ circles lies at $2H>D$ from $U$. If $g\ne D$ then $g\le M$, and (2) gives $a\ge1+(r^2-1+Xb)/(2H)$ and $r\ge1$.

All $U$-mates lie on the short $D$-circle arc between $L,R$, by intersecting the circle at $U$ with the radius-$M$ disk at $Y$. Therefore:
* The pair $(r,s)=(D,M)$ yields just $L,R$, the two given circle intersections. Reserve those mandatory original sites together with $U,Y$.
* For the other $U$-mates, $s<M$, $b\le X/2$, and both support distances are at most $X$. The distances to $L$ strictly increase along that short arc from zero to $X$, so at most $x_i+2$ sites are $U$-mates in all. Two such mates are never farther than $X$.
* Every other actual site gives a signed slot: its two radius-rank indices and the sign in (2). There is at most one site per sign; if both signs of a record occur, $b>0$ and $2b$ is an allowed distance. At tangency use either sign to represent the single site, not two. The interval test may retain both when the exact sign or separation is uncertain, which only adds alternatives and does not exclude any physical site.

We must realize at least 17 pairwise distinct optional sites besides the four anchors. Testing any 17 suffices; it is not required that all ranks still be realized on those chosen sites.

## 2. Coarse word and interval population

Put $e_i=\min\{j:\ell_i-\ell_j\le1\}$. The e-word constraints are $e_0=0$, $e_i$ nondecreasing and $e_i\le\min(i,8)$, since $D-M<1$. A radial record requires $e_i\le j<i$, with at most two sites, so at least ten viable record cells are needed for the 19 sites beyond $U,Y$ (including $L,R$). This is only a capacity condition.

Use the scaled envelopes and prefix bounds of [2695, §§2–3] with $R_0=13$ and lower seeds $C_0=\cdots=C_6=0,\ C_7=13-1.14,\ C_8=13,\ C_9=13+.86$. This $C_7$ is valid because $q\le1/13$, $D_0<1+q$, $\lambda_7>.91$ by the stated deficit inequality, and $(1-\lambda_7)/q<(D_0+1)/(1+\lambda_7)<1.14$. Upper envelopes $A_i$ start with $A_0=1$ in units of $q$; they are also valid unscaled upper bounds after division by 13. The descending lower envelopes are also unscaled lower bounds after division by 13 for the indices at most eight: the artificial $C_9/13$ seed affects only the valid lower bound for $\lambda_{e_9}\ge D_0-q>1-.14q$ and cannot raise $C_8$ by halving.

For coarse prefix capacity the same incoming bounds, doubled high-record triangle deletion, and small-radius ordered support-pair count apply. With original radii at least $.8D_0$, contraction gives a gap exceeding $.39q$ for any record, and for a doubled record gives a gap at least
$$q\left(\sqrt{39}/8-q/(1.6D_0)\right)>.72q.$$
Thus in an occupied triangle of high-rank records any doubled edge is the long edge, and a block of $k$ high-rank labels has internal weight at most $\lfloor k^2/2\rfloor$ by deleting the endpoints of a double or by the simple graph bound if none exist. For $t=e_9$, original ranks $t,\ldots,8$ exceed $1-.14q$, are all high, and cannot record pairs among themselves. Omit those cells also from the crossing counts in the coarse prefix. The small-radius prefix bound in [2695] uses injective ordered $(TL,TR)$ pairs on the $U$ side of $LR$; if $A_i<.85R_0$, this applies since $Hq>\sqrt3/2>.85$. The unit and diameter support labels are always among the coarse eligible overcount, so both reserved pairs can be removed. There are 30 coarse words left out of 11,934.

At each interval node use four passes of order, ratios (including (1) in both directions), the e-word inequalities, the metric enclosure $D^2=M^2+P$, the $D-M$ interval and $\ell_7^2\ge M^2-P$. Restore monotone order bounds, including the necessity that each earlier lower endpoint be strictly below the next upper endpoint. The extra squared-ratio test takes square roots of the larger of the two right-hand-side upper bounds for a successor; to raise a predecessor's lower bound, invert each allowed right-hand alternative and use the smaller of the resulting lower bounds. All tests thus relax the disjunction rather than requiring both alternatives.

Using (2) obtain each valid record's weight, allow a double only when $2b$ can fit a rank, and tighten prefix population using the actual interval record weights. Its high-label block cap is the same triangle argument. For a prefix definitely on the $U$ side of $LR$, exclude the diameter as a support contact if $2Xr<P$ throughout the prefix: one (but not both) contact being $D$ would require $2Xb=g^2-\ell^2\ge P$. The checker only removes the reserved pair $(M,M)$ from a small-prefix label count when that prefix's upper $r$ is at least one; then $M$ is included in the eligible overcount since $D-M<1$. For the final row use the smaller of its radial pair-cap and the $x_i+2$ bound on mates.

## 3. Compatibility graph, not a rank-by-rank quota

At each surviving box form all optional signed slots. A site not at diameter radius from $U$ must admit $\ell$ in ranks at most $M$, and either $g=D$ or the necessary $g\le M,r\ge1,a\ge1$ tests. The other mates are enumerated separately inside the short arc and require both support contacts at most $X$. For each sign retain all possible ranks for the contact to each of $L,R$ (swapping the two when the sign reverses). Make two different slots adjacent if the interval for the square of their separation overlaps any allowed squared label, using difference of ordinates for equal signs and sum of their magnitudes for opposite signs. Omit the edge if they are the two signs of one record and that record cannot double. For two $U$-mates use only labels at most $X$.

There is one additional harmless restriction: if **each** of two optional slots is forced to have a diameter to one of $U,L,R$, they are already joined through the mandatory $L-U-R$ tree, so their own distance cannot be $D$ in a forest. Having $r=D$, or a support mask consisting of $D$ alone at $L$ or $R$, suffices for that forced attachment. Allow all other physically possible labels, even if their choices cannot be consistently attained across different pairs. The actual optional 17 sites would give a 17-clique in this supergraph. No per-label multiplicity, relative palette occupancy, minimum-angle degree, or global active-count quota is used by the checker.

Remove repeatedly any vertex of current degree below 16; a 17-clique could not use it. A proper greedy coloring of the remaining graph gives an upper bound on clique size; each color class is explicitly independent. The checker discards the box only if this coloring uses fewer than 17 classes. There is no exact clique search or graph-search cutoff.

## 4. Finite replay

For each of the 30 allowed words enumerate all allowed proposed indices of $1$ and $X$, including equality of indices where possible. Initial normalized rank intervals come from the outward envelopes, $M\in[13,18]$ and $D\in[13,19]$. At each unresolved box bisect a widest splittable independent rank using weight three for $M$, two for the $X$ coordinate when distinct from $M$, and one otherwise. Each child includes the shared boundary. Only width at most one grid unit in every independent rank or depth 100 is a possible open leaf, not a rejection. The [replay](replay.txt) has no open leaves across 486 roots and 294,253 splits, with maximum depth 33.

The [checker](verify.js) uses intervals on a $2^{-16}$ integer grid and exact integer-envelope arithmetic. Scaled multiplication uses exact safe products where possible and a BigInt fallback. Directed division and square roots use untrusted numerical starting values followed by integer correction; the square-root upper endpoint adds one grid unit. All box and graph comparisons are outward.

Run `node verify.js | diff -u replay.txt -` using Node 20 or later, with no dependencies. This is a reproducible local finite certificate related to the older [2399] method but distinct from its eleven-rank theorem.

[1319]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2399]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eleven-length-selected-seam-contraction-2399/theorem.md
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2695, §1]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md#1-rank-and-seam-geometry
[2695, §§2–3]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md#2-a-ten-rank-radial-population-bound
