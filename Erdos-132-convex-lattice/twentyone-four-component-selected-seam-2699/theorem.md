# A selected shared seam cannot occur in four diameter components at twenty-one sites

**Theorem.** Let $S$ consist of 21 distinct points in the plane realizing exactly ten positive distances. Suppose its diameter graph has exactly four nontrivial components. Normalize the two largest distances to $D_0>1$ and one, and suppose the minimum satisfies $m<\sqrt{D_0^2-1/4}-\sqrt3/2$. If there are diameter pairs $UL,UR$ with $L\ne R$ and a diameter-isolate $Y$ such that $YL=YR=1$, then two different distances each occur on at most 21 unordered pairs.

These are the original sites and actual labels. The theorem does not exclude all twenty-one-site configurations, or selected seams with one, two or three diameter components. It is a new ten-label interval certificate using the geometric flank argument of [2420], not that paper's eleven-label conclusion.

## 1. Scale and radial records

If the theorem fails, the diameter graph is a forest and $d_0^2>1-p_0$ by [2199], where $d_0$ is the third largest original length and $p_0=D_0^2-1$. The diameter is rare and all smaller lengths rich, yielding the ratio bounds from [1319]: at most two, with the first at most $\sqrt{2+\sqrt3}<1.932$. Put $x_0=LR$ and $q=UY$. By [2695], $q>1/18$ and the seam is the near intersection of the two unit circles. In fact $x_0<1$: a diameter $AB$ in a different component crosses both $UL$ and $UR$, so $L,R$ lie on the same side of it. The diagonals of the resulting strict quadrilateral $A,B,L,R$ each have length at most one and their sum strictly exceeds $D_0+x_0$.

As in [2695, angular argument], the two seam spokes and the three other chosen diameters have a distinguished angular gap $2\arcsin(x_0/(2D_0))$. The four other gaps in a projective half-turn each have angle at least $2\arctan\sqrt{p_0}$. In particular
$$
 8\arctan\sqrt{p_0}+x_0/D_0\le\pi,\qquad
 p_0\le \tan^2(\pi/8)=3-2\sqrt2<.172,\qquad D_0<1.1 .
$$
We have $q<1/11$. Indeed $p_0=2q\sqrt{1-x_0^2/4}+q^2$. If $q\ge1/11$ and $x_0\le1/2$, this exceeds $2(.96)/11+1/121>.172$. If $q\ge1/11$ and $x_0>1/2$, then $p_0>2(.86)/11+1/121>.16$ and the angular lower bound $8(.4-.4^3/3)+.5/1.1>22/7$ is impossible.

**Divide every length by $q$ from now on.** Thus
$$
 M=1/q\in(11,18),\quad D=D_0/q,\quad X=x_0/q,\quad
 f=\sqrt{M^2-X^2/4},\ H=f+1,\ P=2f+1=D^2-M^2.
$$
We have $.86<D-M<1$. The ten actual increasing labels are $\lambda_0,\ldots,\lambda_7=d_0/q,\lambda_8=M,\lambda_9=D$. They include $1$ and $X$ at indices $q_i,x_i\in\{0,\ldots,7\}$, allowing $q_i=x_i$. Use the coordinates
$$ U=(0,0),\quad Y=(1,0),\quad L,R=(H,\pm X/2). $$
By contraction in [2695], every other site $T$ has $r=UT>s=YT$ and $r-s\le1$. A record $(i,j)$ means $(r,s)=(\lambda_i,\lambda_j)$. Put $e_i=\min\{j:\lambda_i-\lambda_j\le1\}$. Each record has $e_i\le j<i$ and at most two realizations. The word has $e_0=0$, $e_i$ nondecreasing, and $e_i\le\min(i,8)$. For $T=(a,\pm b)$ with $b\ge0$, its smaller and larger support contacts $\ell,g$ to $L,R$ satisfy
$$
 a=\frac{1+(r-s)(r+s)}2,\quad
 b^2=\frac{((r+s)^2-1)(1-(r-s)^2)}4,\quad
 \ell^2,g^2=D^2+r^2-2Ha\mp Xb.                        \tag{1}
$$
Use $r+s\ge1$ and $r-s\in[0,1]$. If $g\le M$, then
$$ a\ge1+(r^2-1+Xb)/(2H),\qquad r\ge1 .               \tag{2} $$
The inequality on $a$ is (1) with $g^2\le M^2$, and for $r<1$ it contradicts $a\le r$ as $2Hr-r^2<2H-1$. If $g=D$ there is no such conclusion.

## 2. Two ordered flanks

Choose one diameter from each of the components outside that of $U$. The endpoints are strictly convex. Each of the three chosen edges crosses both spokes inside them and therefore has one endpoint on each of the polygonal flanks from $U$ toward $L$ and from $U$ toward $R$, respectively, not containing the opposite spoke. The endpoint toward $L$ is strictly above $UY$, the one toward $R$ strictly below: the edge contains both spoke crossings, of opposite vertical sign, and the flank order puts its endpoints beyond the corresponding spokes. As the three chosen edges also cross each other, the pairing of their endpoints reverses the two orders when both flanks are read starting at $U$. Thus middle entries are matched, as well as the first of one flank with the last of the other.

Let $V,W$ be successive entries of either chosen flank in that order and $V',W'$ their chosen mates. The four-vertex ordering $U,V,W,W'$ gives $UW+VW'>UV+D$ by the strict diagonal-sum inequality. For $Q=L,R$ the ordering $V,W,Q,V'$ gives $QV+WV'>QW+D$; both cross-component leg lengths are at most $M$. Hence $UW-UV>.86$ and $QV-QW>.86$ for both $Q$. By (1), $2H(a_W-a_V)>.86(r_W+r_V+(LV+RV+LW+RW)/2)\ge2(.86)D$. Thus $a,\ r$ increase by more than $.86$, and $\ell,g$ decrease by more than $.86$. The $s$ order also increases strictly: using (2), $a_W\le r_W$, and $r_W>r_V+.86\ge1.86$ gives
$$
 s_W^2-s_V^2>
   (r_V+.86)^2-r_V^2-2(r_V+.86)+2+(r_V^2-1)/H
   \ge(H-1)(1/H-.14^2)>0.
$$
Here the minimum of the quadratic was taken over all real $r_V$, and $1<H\le19$.

A necessary realization therefore has two three-entry chains of records, increasing strictly in $i,j$ and satisfying these four flank gaps. Neighbors in a chain are distinct-component sites on the **same** sign of (1), at a rank at most $M$. Every flank entry has $g\le M$ and $\ell<g$ since its $b$ is strictly positive. Opposite-flank matched entries are on opposite signs, and their distance is $D$. To test necessary conditions it suffices to ask separately for a pair of feasible middle entries each having a predecessor and successor, and an opposing pair having two predecessors on one side and two successors on the other. The relaxed tests need not use globally consistent choices or reconstruct all six sites.

## 3. Exact finite coverage

**Coarse word rejection.** There are at least 19 realizations among records, so $\sum_i(i-e_i)\ge10$. Use the scaled upper-envelope recursion of [2695] at rank indices $0,\dots,9$, and lower seeds
$$ C_0=\cdots=C_6=0,\quad C_7=11-1.11,\quad C_8=11,\quad C_9=11+.86.$$
The new seed follows since originally $p_0\le 2/11+1/121$, $d_0>.89$, and $(1-d_0)/q<(2+q)/(1+d_0)<1.11$. The same descending propagation bounds the scaled ranks, and its first propagation from the $C_9$ seed makes $C_j/11$ an original lower bound for $j\le8$, exactly as in [2695]. Let $A_i$ be the scale-$q$ upper bounds (starting with $A_0=1$). They also give original upper bounds $A_i/11$.

Use the incoming, high-record, and small-site prefix caps of [2695], now with $R_0=11$. These are still valid: for labels at least $.8D_0$, each realized gap $r_0-s_0$ exceeds $.39q$, and each doubled gap exceeds
$$ q(\sqrt{39}/8-q/(1.6D_0))>.71q, $$
so the same no-two-short-sides rule for double edges holds. In addition, put $t=e_9$. All actual original ranks $t,\ldots,8$ exceed $1-.14q$ and are at most one, hence at least $.8D_0$. No record can therefore join two of them (their separation is less than $.14q$). Use only indices below $t$ for incoming edges to these ranks, also when counting crossing records into a high-index interval. An ordered pair of small-radius contacts still has at most one site on the $U$ side and excludes the two reserved pairs when both high ranks are included, as in [2695]. This leaves 82 words.

**Interval roots and contractor.** Start from the outward envelope intervals $[C_i,A_i]$, additionally $M\in[11,18]$, $D\in[11,19]$ and $\lambda_0\le1$. Enumerate every possible $q_i,x_i$; select $\lambda_{q_i}=1$ if its box admits one. The $1,008$ roots thus cover every allowed word and pair of actual indices. At each node intersect four times with rank order, the outward ratio bounds, the word constraints, the formulas for $P,D$, $D-M\in[.86,1]$, and $\lambda_7^2\ge M^2-P$; then enforce monotone endpoints again. Reject if the lower angular bound from
$$ u=\sqrt P/M,\qquad 8(u-u^3/3+u^5/5-u^7/7)+X/D\le22/7 $$
is impossible. Its necessity uses the alternating arctangent lower bound for $0<u<1$. Closed endpoints relax strict conditions.

**Record population and flank tests.** The number of $U$-mates is at most $\min\{2(9-e_9),x_i+2\}$: all lie on the short arc between $L,R$ by the unit disk at $Y$, and their distances to $L$ are distinct and at most $X$ (including zero for $L$). For the other records use (1) and require $\ell$ a rank at most $M$ and $g$ a rank at most $D$. Both contacts cannot be $D$ except at $U$ because the other circle intersection has distance $2H>D$ from $U$. When $r=M$, $g$ cannot be $D$: two mates of one pivot always have chord strictly smaller than $M$ by the other-component test of §1. For the non-$D$ option of $g$ also require (2), using it to tighten the $a$ and $b$ intervals when testing flank entries. A record contributes at most one site unless its reflected pair separation $2b$ could be a rank, then allow two. Use the prefix caps again with these interval weights. When the entire prefix has $r<H$ the ordered contact pairs are injective, and $D$ may be discarded as a possible contact when $2Xr<P$. As an overestimate, remove the pair $(M,M)$ from the small prefix count only if the interval's maximum $r$ is at least one; in that case the eligible-label overcount certainly includes $M$ because $D-M<1$.

From every interval record admitting a flank entry, test same-sign distances and the four gaps for predecessor/successor links. Dynamic programming in increasing/decreasing record order gives maximal chain lengths in the two directions. For the opposite-sign middle and extreme tests use $(a-a')^2+(b+b')^2=D^2$ with interval overlap; for the same record allow this only when doubled. These are exactly the necessary tests of §2.

**Arithmetic and search.** The independent JavaScript implementation [verify.js](verify.js) uses closed intervals at integer units $2^{-16}$. Products, division, squares and square roots are rounded outward. Integer products in the safe range are exact, with a BigInt fallback for the scaled multiplication; integer division bounds are checked by corrective multiplication, and root floors are seeded by the floating root then corrected on both sides by integer squares. Square-root upper endpoints add one grid unit. Coarse word arithmetic uses exact integers on the $1/1{,}024{,}000$ grid; integer halving downward is used for the lower bound. Every unresolved node is split at a midpoint of the widest independent rank coordinate, covering both boundaries. Width $\le1$ grid unit or depth 100 would be a reported open node, not a rejection. The recorded [replay](replay.txt) has zero open nodes, with maximum depth 19. This contradicts the hypothetical failure.

Run `node verify.js | diff -u replay.txt -` with Node 20 or later; no packages are required. The independent refinements over the old [2420] C++ checker include scanning all rank intervals for overlap rather than relying on a transient endpoint order, explicitly restoring monotone endpoints after the metric contraction, and enumerating actual ten-rank coarse words and actual 19 radial sites.

[1319]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2420]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eleven-length-four-components-selected-seam-2420/theorem.md
[2695]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[2695, angular argument]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md#3-an-angular-contradiction-for-five-or-more-components
