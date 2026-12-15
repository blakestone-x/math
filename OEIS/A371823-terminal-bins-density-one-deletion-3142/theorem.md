# A square-root logarithmic deletion window for greedy permutation rows (3142)

## 1. Result

Begin with any fixed nonempty permutation. At each step insert the next maximum into any linear slot and maximize the number $D$ of **distinct standardized subsequences of all lengths**, including the empty one. Either allow all cyclic shifts at each step, or disallow them throughout. Take arbitrary maximizing ties. Write $p_m$ for the **actual chosen linear word** of length $m$, $d_m=D(p_m)/2^m$, and $b_m$ for its minimum absolute position difference plus absolute value difference over distinct entries, with minimum of the empty set infinite. Write $\ell=\log_2$.

**Theorem.** Put
$$
 \epsilon_m=2(d_{m+1}-d_m)_+,\qquad E=\{m:\epsilon_m>m^{-7/8}\}.
$$
Then $\sum_{m\in E}m^{-7/8}<\infty$. For every interval $I$ of $N$ consecutive row indices and every integer $M\ge2$,
$$
 \#\{m\in I\setminus E:b_m\le M\}
      \ \ll\ \frac{N M^2}{\ell(2N)}.                                      \tag{1}
$$
For the prefix through row $N$ the same estimate holds **without removing $E$**. Constants can depend on the seed but not the shift convention, tie choices, starting index, $M$ or $N$.

Thus for **each** integer-valued $r(m)\ge0$ with $r(m)=o(\sqrt{\ell m})$, on a set of rows of natural density one, simultaneously for every $1\le k\le r(m)$, all $\binom mk$ masks deleting $k$ letters give different patterns. In fact use $M=1+\max_{m\le N}r(m)=o(\sqrt{\ell N})$ (increase to two if needed) and [Bevan, Homberger and Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25): for $1\le k<m$ the exact condition is $b_m\ge k+2$. For example $r(m)=\lfloor\sqrt{\ell m/\ell\ell m}\rfloor$ at sufficiently large $m$ leaves $O(N/\ell\ell N)$ exceptions through $N$.

This improves the $[M\ell(2M)]^6$ numerator factor in [2361](sources.md) for this purpose. It applies to the maximizing trajectory in [OEIS A371822](sources.md), not just arbitrary isolated parent circles. The tie issue in its displayed prefix does not matter: the result holds from any fixed seed and under any maximizing ties. This does **not** show eventual success, or all-row success after six for two deletions as asked in [A371823](sources.md). It does not prove that $d_m\to1$.

### Plan

First, in a good row whose breadth is of order $L$, all visible pairs of cost at most $L$ are near the last $O(L)$ labels, within **linear** radius $O(L)$. To prove this we work initially at the cruder scale of 2361. Guard gaps localize partial isomorphisms as in [2573](sources.md). One source cut per sparse image block makes the local decoder polynomial-sized at $O(L)$ omissions. This controls the cost of imposing $L$ prescribed bits **jointly**, and also bounds conflicts even when the comparison center is on the other side of the word.

Next divide time into blocks and space into bins on the **terminal** circle. A new label in an initially crowded bin cannot be the second such visit to its bin in the same ordinary time block. All pressure witnesses in crowded bins project near the first or last active clusters of the block, or near a split in an initially sparse bin. Such sparse-bin visits have a global budget. This replaces the separate history for every active endpoint in 2361.

## 2. Row inputs and discarded types

The inputs [1346, 1350 and 2361 §1](sources.md) give $\sum_m\epsilon_m=O(1)$ and $d_m\ge c>0$ for sufficiently late rows uniformly for a fixed seed. In particular the stated sum on $E$ is finite and its count through $N$ is $O(N^{7/8})$. We use the bound on negative increments independent of the trajectory and the finite-branching uniformity argument of 2361 §1, not a lower bound valid only on a selected tie path.

Fix a good row $m\notin E$, and a large integer $L$ with
$$
             L/2 < b_m\le L,\qquad L\le4\sqrt{\ell m}.                     \tag{2}
$$
All subsequent estimates in §§2–5 are uniform in this range. Write $P=p_m$, $U=2^m$, $B=L^2$, and $x,y$ for position and value orders. A mask is any subset of the $m$ sites. Its type is the standardized subsequence in position order. Write $B_g(X)$ for the count in mask $X$ through the position gap after $g$ sites, $0\le g\le m$, and $R_g(a)$ for the set of these counts among all witnesses of type $a$. An ambiguous type at $g$ has at least two counts. Let $S_a$ be the slots in which adding a maximum to $a$ produces a type already present. At an unrotated insertion into $P$ at $g$, erasure of the new maximum recovers the base type and slot of each fresh type. Consequently
$$
             \sum_{a\ \mathrm{present}} (|R_g(a)\setminus S_a|-1)
                       \le \epsilon_m U .                                  \tag{3}
$$
This uses only the comparison with each unrotated insertion, so it holds under either convention.

We spell out two row-local inputs from [2361 §§2–3](sources.md). At parameter $B$ there are $O(B^3)$ unsafe gaps, and at any other gap
$$
        U^{-1}\#\{a:|R_g(a)|\ge2\}\ll \epsilon_m+2^{-B}.                     \tag{4}
$$
Also, if setting one specified bit to a specified value sends an input witness to a type in a family of at most $\alpha U$ types, the number of possible **input types** is at most
$$
       U(Q\alpha+\eta),\qquad
       Q=2P_0^2,\quad P_0=2^{\lceil16\ell B\rceil},\quad
       \eta\ll 2^{-B}+m^{-1/10}.                                            \tag{5}
$$
Indeed choose one such input witness per type. In the one-bit proof in 2361 §3, outside the discarded inputs the output type, the position and value counts before the changed site, and the old bit recover the input type; there are at most $2P_0^2$ choices per output type. The proof permits taking any subfamily with one witness per input type. It need not be the full family of preimages.

**Parameter check for these imports.** We use the inequalities before the bandwidth specialization in 2361, not its final profile with a changed scale. We have $B\le16\ell m$. For (4) take $t_*=2^{80}B^3$ in 2361 §2 (4), with $4096t_*\le m$ for all sufficiently large $L$. The unsafe neighborhoods have total size $O(B^3)$ there. The dyadic estimates of that section use $2^{80}B^3\le t\le m$, with the case $4096t>m$ handled there by the whole-word bound. In §3 the band test uses $t=\lfloor j^{4/5}\rfloor$ for $B^{10}\le j\le m+1$, so $t\ge2^{80}B^3$ and $4096t\le m$ for large $L,m$; its deleted $O((B+\ell j)^{3/2}j^{2/5})$ gaps are $o(j)$ uniformly. The further dyadic thresholds begin at $\sqrt{P_0}/2\ge B^8/2$ and need not exceed $O(B\sqrt m)<m$ for the position counts. The discarded fraction before its final substitution is
$$
 O\big(2^{-B}+B^{3/2}m^{3/4}(B+\ell m)^{3/2}\epsilon_m\big),
$$
giving (5) since $B\le16\ell m$ and $\epsilon_m\le m^{-7/8}$. None of these estimates uses 2361's later choice $B\asymp M\ell(2M)$ or the comparison of that quantity to the length of a time interval.

Iterating (5) **backwards** through at most $L$ specified bit settings bounds the fraction of original types that can end in a given type family by
$$
                         Q^L(\alpha+2\eta).                                 \tag{6}
$$
Take successive families of all types admitting a witness sent into the next family. This may include incompatible intermediate witnesses and is only used as an upper bound. If $\alpha\ll B^4(\epsilon_m+2^{-B})$, this is $o(1)$ uniformly: $\ell Q^L=O(L\ell L)$, $B=L^2$ and $\ell m\ge L^2/16$.

## 3. A source-cut decoder

A partial symmetry is a bijection $\phi:D\to J$ of subsets preserving both orders. Call it maximal if no pair can be added. Fix a known region $V$ with $|V|\ll L^8$. Consider maps with both omission sets inside $V$ and
$$
                       k=m-|D|=m-|J|.
$$
For fixed $k$ there is a list of at most $L^{Ck/L}$ codes, each decoding to **at most one target per source**, such that each map has a code containing all its pairs. Here and below $C$ denotes an absolute constant, allowed to increase. The list is for the given host, $V,L,k$ and does not depend on a mask. The assertion holds for the identity with $k=0$ using one code.

In each order let $A(i),C_J(i)$ be the numbers of domain and image sites through gap $i$. Put $l=\lfloor L/256\rfloor$, $T=\lfloor L/16\rfloor$. Record every $l$-th omitted site starting with the $l$-th, on both sides and in both orders. In any of the four lists approximate the true count through $i$ by $i$ minus $l$ times the number of records through $i$. Denote these approximations by tildes. Both errors, approximation minus truth, are in $[0,l)$. Thus in either order a true pair at indices $u,v$ satisfies
$$
                         |\widetilde A(u)-\widetilde C_J(v)|<l.             \tag{7}
$$

In each order partition the host indices into successive full blocks of $T$ sites, ignoring a short last block. Flag a block ending at $j$ if $\widetilde C_J(j)-\widetilde C_J(j-T)\le4l$. Its true image count is at most $5l$, so at most $k/(T-5l)$ blocks are flagged per order. For each flagged block record **one source cut** $c_j$ with
$$
                         A(c_j)=C_J(j).
$$
Choose the least such cut, including gap zero. It exists since counts increase by zero or one and finish at the same total. It lies within $k$ of $j$, since the true rank is in $[j-k,j]$ and a cut of that rank is between the rank and the rank plus $k$. Every true pair satisfies
$$
                          u\le c_j\ \Longleftrightarrow\ v\le j             \tag{8}
$$
by the matching of ranks. We store $c_j-j$, not an unrestricted host index.

Test all pairs by (7) and (8) in both orders. For an attainable code there cannot be two distinct candidate targets for one source. Otherwise in some order their indices $v<v'$ differ by at least $L/4$ by (2). Use any map realizing the code to evaluate the true image counts. Equation (7) at both targets gives $C_J(v')-C_J(v)<3l$ using the one-sided approximation errors, even if the candidates are not real pairs. The sites strictly between $v,v'$ contain a full block (their count is at least $2T$). Its true image count is less than $3l$, so that block is flagged. Its end $j$ separates $v,v'$, contradicting (8). This works also with adjacent sparse blocks. Codes not giving functional candidate lists may be discarded.

The four sampled lists cost at most $(1+|V|)^{4k/l}$ choices, and the cuts cost at most $(2k+1)^{2k/(T-5l)}$. Since $k\le |V|$, this proves the claimed count. Only a candidate list has been recovered, not the whole domain.

**Rare large maps.** The fraction of all masks lying in the domain of *some* such maximal map with $k>128L$ is $O(e^{-8L})$. For completeness, fix an attainable code and form the graph on sources having a candidate, joining two sources if their targets coincide or the pairs reverse either order. A true domain is a maximal independent set of size $m-k$, since any addable candidate would extend the map. As in 2573 §5, take a maximal matching. With at least $k/3$ edges a fair mask in such a domain cannot select both ends of any of them, giving probability at most $(3/4)^{k/3}$. Otherwise its endpoint cover has size less than $2k/3$. Each maximal independent set is determined by its intersection with this cover, since outside the cover it must include every vertex with no neighbor in the intersection. Union over at most $2^{2k/3}$ sets of size $m-k$ at cost $2^{-k}$ apiece, counting missing graph vertices as omissions too. The larger of the two bounds is $(3/4)^{k/3}$. Since $L^{Ck/L}\le e^{k/40}$ for sufficiently large $L$, the bound per $k$ is at most $e^{-k/16}$. Sum over $k>128L$.

## 4. Localization and simultaneous prescriptions

For any fixed collection of at most $L$ specified sites make $S$ their union with all sites incident to an unsafe gap in §2. Thus $|S|\ll B^3$. For each site of $S$, in each direction in **value** order, list the first $B$ sites outside $S$, taking all available if fewer. Let $W$ be the union of the lists, $V=S\cup W$. Then $|V|\ll B^4=L^8$. Guard the position gaps at the boundaries of the maximal consecutive position runs of $S$, and both position gaps adjacent to each site of $W$. They are safe or end gaps. By (4) at most $O(B^4(\epsilon_m+2^{-B}))U$ types are ambiguous at any guard, counting the union. Call them bad types.

Call a mask bad if it misses a full list, or lies in a large domain as in §3 for this $V$, meaning a domain of a maximal map with more than $128L$ omissions. The fraction of bad masks is
$$
                         O(B^3 2^{-B}+e^{-8L}).                              \tag{9}
$$
This uses fair-mask counting over **all** masks, not a conditional independence claim on representatives.

For witnesses $X,Y$ of the same nonbad type, with $X$ a nonbad mask, match by selected position rank, which also matches selected value ranks. Selected points inside $S$ match within their own runs by the guard counts, and every selected point of $W$ is fixed by its two guards. For $x\mapsto y$ in $S$, no selected point of $X$ outside $S$ can intervene in value: if at least $B$ exterior sites intervene, a full list from $x$ supplies a selected fixed point strictly between, impossible. Otherwise all intervening exterior sites are in $W$ and again none can be selected. Consequently we may keep the matches on $X\cap S$ and replace the others by the identity on $X\setminus S$. This preserves position comparisons by the runs and value comparisons by the preceding argument. Every site outside $V$ can be added by the identity if absent; none intervenes in a moved pair in either order. Extend maximally. Both omission sets are in $V$ and $k\le128L$, since $X$ is not bad. This localization uses the guard argument of 2573 §4.

**Prescription lemma.** For any fixed set $F$ of $s\le L$ sites and any vector of $s$ prescribed bits, the masks respecting the vector realize at least
$$
                         (c/2) 2^{-s} L^{-C} U                               \tag{10}
$$
different types, for an absolute $C$. Take $F$ as the specified sites above. Start from one witness per type, at least $cU$ witnesses, and impose all the bits. By (6) the fraction of input types reaching bad output types is $o(1)$. For bad output **masks** the discarded fraction is at most $2^s$ times (9), since only bits in $F$ were changed. This too is $o(1)$, uniformly in the specific $F$ and vector. Hence at least $(c/2)U$ input types remain. We need not take a union over different vectors.

For each remaining output type $a$ fix one remaining output witness $X$. For any other such output witness $Y$, use the map just constructed **from $X$ to $Y$ on $S$**. Given $a$ and its fixed $X$, a code in §3 determines the images of $X\cap S$, hence the entire $Y\cap S$. This costs at most $\sum_{0\le k\le128L} L^{Ck/L}\le L^{C'}$ choices. There is no need to distinguish domains with the same code: all sources being read belong to the actual domain. The mask estimate in (9) was applied on the source side, not inferred by reversing a noninjective encoding.

These data determine every required insertion rank simultaneously. In position order the selected counts before all sites of $F$ follow from the run boundaries and $Y\cap S$. For $z\in F$, find the greatest selected exterior site below $z$ in value order. It is on the downward list of $z$ if it exists, since a full list is hit by $Y$ and a shorter one is exhaustive. Its membership and selected position rank are known by the two guards, so its selected value rank is known from $a$. Add the number of selected sites of $S$ between that proxy and $z$ in value order to obtain the count below $z$. Without a selected exterior predecessor this count is just the number selected in $S$ below $z$. Thus all ranks are recovered without knowing the rest of $Y$. Delete the prescribed selected sites from $a$, adjusting both ranks by the known deleted sites preceding them in the respective orders. The original $s$ bits then restore the input type by reinserting its selected sites of $F$ using the known two orders on $F$ and these counts relative to the unchanged exterior of $F$. Each output type therefore accounts for at most $2^s L^{C'}$ input types, proving (10).

## 5. Linear pressure radius

At a fixed gap $g$ suppose the gap preceding each of the top $q=16L$ labels has distance at least $T_*=4096L$ from $g$, in **linear** gap distance. End gaps never have ambiguous types, so assume $0<g<m$. Apply §4 with the site at position $g$ specified. Discard the following types:

* bad guard types, and types having **any** bad mask in (9);
* bases $a$ having an old extension witnessed without a top-$q$ label;
* types having any witness selecting at most $128L$ sites in either of the two $T_*$-site intervals immediately left and right of $g$, testing a side only when it fits.

The normalized number discarded is
$$
        O\big(B^4(\epsilon_m+2^{-B})+e^{-8L}+2^{-16L}
                                     +e^{-T_*/8}\big)=O(2^{-8L}).          \tag{11}
$$
A bad mask gives one type, an extension mask one base by maximum erasure. For the last test use the fair lower-tail bound $\Pr(\operatorname{Bin}(T_*,1/2)\le T_*/4)\le e^{-T_*/8}$ by the exponential moment. For the equality in (11) use (2) and sufficiently large $L$.

No remaining type $a$ has a conflict at $g$. Otherwise choose witnesses $X,Y$ of $a$ with
$$
                         B_g(X)=B_i(Y)
$$
where $i$ precedes a top-$q$ label: erase the largest entry of an old extension realizing a rank in $R_g(a)\cap S_a$. The intervening interval contains one of the two tested intervals, so $|B_g(X)-B_g(Y)|>128L$. The sign may go either way. But the map of §4 based at $X$ sends it to $(X\setminus S)\cup(Y\cap S)$ with the same count through $g$ as $Y$, by the guard before the run containing the specified site. The excess of selected sources over selected targets through a gap, or its negative, is at most $k$ for such a restriction of the map. Indeed all crossing matched pairs go in one direction by order preservation; the full crossing count is the absolute difference of domain and image counts there, at most $k$ since each side omits $k$ sites. Restriction can only decrease it. This contradicts $k\le128L$. Only this one map from the nonbad source is needed.

In (3), undiscarded types contribute nonnegatively and each ambiguous one contributes at least one. Each discarded type loses at most one. Thus the ambiguous type fraction at $g$ is $O(2^{-8L})$ by (11).

A pair in linear order at positions $i<j$ with total distance at most $L$ prescribes at most $L$ bits: retain the first endpoint, omit the second and omit everything strictly between them in either order. Interchanging which endpoint is retained preserves the type but changes its rank through gap $i$. By (10) this gives at least $(c/2)2^{-L}L^{-C}U$ ambiguous types at $i$, greater than the preceding upper bound for all sufficiently large $L$. Hence some top-$q$ center lies within $T_*$ gaps of $i$.

On the oriented circle call an arc short when its clockwise length in edges plus absolute endpoint-label difference is at most $L$. Its newer endpoint is the larger label. For
$$
                            R=5000L
$$
we have proved the following at each row satisfying (2) outside $E$:

1. Every short arc not crossing the cut has its newer endpoint within circular distance $R$ of a top-$q$ label.
2. Every short arc at all has its newer endpoint within $R$ of one of the top $q$ labels or of the first letter. Indeed an arc crossing the cut has both endpoints within $L$ of that first letter.

The allowance in $R$ covers moving from the center gap to its label and from the first endpoint to the newer one. No assertion about a different cut being maximizing was needed.

## 6. Time blocks and terminal bins

We count rows in an interval $I$ of length $N$ with largest index $n$. Assume $N$ sufficiently large and $L\le2\sqrt{\ell N}$. Fix a scale $L$ large enough for §§2–5. Call a row **selected** if it belongs to $I$, is at least $\sqrt N$, is outside $E$, and has $L/2<b_m\le L$. In particular it meets (2). The two conclusions of §5 apply at every selected row, and there is some short arc not crossing its cut because $b_m\le L$.

Every insertion subdivides one directed edge of the current circle; recuts do not change the induced circular order on old labels. We give the counting details since it matters that the starting index of $I$ need not be comparable to $N$.

Set
$$
                          H=\lfloor(\ell N)/16\rfloor.
$$
Then $H>10R$ for all sufficiently large $N$ uniformly over these $L$. Split time $I$ into successive blocks of $H$ rows, shortening the last as necessary. In the **terminal** circle of all $n$ letters use its displayed linear order to form bins of $H$ consecutive letters, with at most one shorter bin. These bins are fixed across time blocks.

### Exceptional blocks

In any sufficiently late terminal row the number of directed arcs of total cost at most $a$ is $O((1+a)^3 2^a)$, uniformly in $a$, by [2361 §4 (12)](sources.md). Briefly, at most $a^2$ cross the cut. For visible arcs first take a matching of endpoints at a loss of at most $4a$ by label distance, then choose disjoint supports at a loss of at most $2a(a+1)$: a site lies in at most $a+1$ support intervals per order in the matching, and each support has at most $a$ sites. On each disjoint support the two singleton endpoint choices have the same effect in every exterior context, so $s$ disjoint supports imply $c\le d_n\le(1-2^{-a})^s$.

Discard any time block containing the **larger** label of a terminal pair of circular distance at most $H$ and label difference at most $2H$. Each gives a directed arc of cost at most $3H$. Thus at most $O(H(1+3H)^3 2^{3H})=O(\sqrt N)$ rows are discarded. Within any remaining block, distinct labels born in it are more than $H$ apart on the terminal circle. Also any label born in it is that far from every smaller label differing by at most $2H$, even one born before the block.

### Sparse entries

Consider a remaining block $[u,v]$ containing a selected row. Its old set $A$ consists of the labels $1,\ldots,u-1$; it is present throughout the block. A terminal bin is sparse at the start of this block if it contains at most $6R$ letters of $A$, crowded otherwise. An entry is a label born in the block; it is called sparse or crowded according to its bin. Let $P_{u}$ count sparse entries in this block.

Over all such blocks
$$
                         \sum_u P_u\ll RN/H.                               \tag{12}
$$
Indeed any full bin ever sparse in this count contains at least $H-6R$ labels born during $I$, so there are at most $N/(H-6R)$ such bins, even if $n\gg N$. Add one for the shortened bin. Every remaining block has at most one entry in a given bin by the terminal separation. Each sparse entry increases that bin's occupancy in the old set of all later blocks by one, so a bin contributes at most $6R+1$ sparse entries. Skipped blocks can only increase occupancy.

### A metric on the old set

On the terminal circle give an edge half a unit for each of its endpoints in $A$ and zero for each other endpoint. Let $\delta$ denote shortest path distance with these nonnegative lengths, a pseudometric. The length of a nontrivial arc is the number of old interior letters plus half the number of old endpoints. Thus $\delta$ between any two labels already present in a row in this block is at most their circular distance in that row: all old labels are already present. This works with arbitrary changes of cut. Equality of labels gives distance zero.

For any one anchor, **at most two crowded entries of this block** can have $\delta$-distance at most $2R$ from it. There is at most one entry per bin. If there were three, choose for each a path from the anchor along a shortest arc of length at most $2R$. Their endpoints lie along a single arc of length at most $4R$ by taking the furthest reach on each side (for a zero distance choose a shortest simple arc). The whole circumference is $|A|>4R$ since three crowded bins would already give this. Ordering the three entries on that arc, the entire bin of the middle one lies strictly between the two outer entries, as the bins are disjoint consecutive sets. Its more than $6R$ old sites contradict the length bound. This also handles a bin containing the anchor, a path wrapping past the terminal cut, and degenerate zero edge lengths.

### Anchors and charges

Let $f,l$ be the first and last selected rows of this block. Pay directly for the at most $q$ selected rows with $m<f+q$. At every other selected $m$ choose one visible short arc, with newer endpoint $x$ and older endpoint $y$, and a top-$q$ label $z$ given by §5. Then $z>f$, so it is an entry of this block, and $\delta(z,x)\le R$. A specified $z$ serves at most $q$ rows, since $z\le m\le z+q-1$.

* If $x\le f$, the same directed arc was short at $f$ because directed lengths only increase. It may have been hidden. Hence $x$ is within $\delta$-distance $R$ of one of the $q+1$ anchors at $f$ from §5.
* If $x>f$ and the arc is still short at $l$, use the $q+1$ anchors at $l$ instead.
* Otherwise $x>f$ and the arc ceases to be short by $l$. At the first internal split after $m$, say at $t$, the two directed parts from the old endpoints to the new point lie along the same arc of length at most $L+1$ just after insertion. Thus $\delta(x,t)\le L+1\le R$. Both $t-x$ and $t-y$ are at most $H+L\le2H$, because $x$ was born in this block and $x-y\le L$. Therefore the terminal distances from $t$ to **both** endpoints exceed $H$ by the exceptional-block exclusion. Its whole terminal bin is strictly inside the directed arc between the old endpoints. That arc has at most $L$ old interior letters since all of $A$ was present already at the split. Consequently $t$ is a sparse entry. Use $t$ itself as an anchor.

The charge concerns the entry $z$, not the number of arcs, splits or endpoints it might witness. By the triangle inequality every crowded $z$ is within $2R$ of an anchor in a set of size at most $2(q+1)+P_u$. Thus this block has at most
$$
                q+q\big(P_u+2[2(q+1)+P_u]\big)                            \tag{13}
$$
selected rows. The argument includes $z=x$ and makes no assumption on which intervening rows are selected. Sum (13) over at most $\lceil N/H\rceil$ blocks and use (12). As $q,R=O(L)$ the bound at this scale, including discarded blocks, is $O(N L^2/\ell(2N))$.

## 7. Uniform conclusion and scope

If $M^2\ge\ell N$ the claimed bound is trivial (and bounded $N$ is harmless). Otherwise partition breadths by $L/2<b_m\le L$ for dyadic $L$ up to the first power of two at least $M$, at most $2\sqrt{\ell N}$. For $m\ge\sqrt N$ the hypothesis $L\le4\sqrt{\ell m}$ holds. Sum the scale estimates geometrically; the finitely many smaller $L$ below the fixed starting threshold are covered together by the fixed-threshold version of [2361 (1)](sources.md) for $I\setminus E$. Pay for at most $\sqrt N$ earlier rows. This proves (1). Adding $O(N^{7/8})$ rows in prefixes gives the unconditional prefix assertion.

Nothing in the time argument presumes a last bad row, a terminal circle of bounded size relative to $N$, or a choice of tie dictated by the proof. The role of maximizing the actual score is in the uniform density and comparison inputs. The density-one conclusion for growing deletions is not an arbitrary-circle induction or a statement about all late rows. No priority, formal verification or external review is claimed. See [sources and reproduction](sources.md) for frozen inputs and finite diagnostics.
