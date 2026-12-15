# Rank-two cuts in the 20-site weak polygon and a low-deficit transfer (3221)

Use the original diameter forest and cut polygon notation throughout. Let $S$ be any finite planar set with weak minimum $m\ge\sqrt{D^2-1/4}-\sqrt3/2$, at least three edge-bearing diameter components, a retained path of order at least eight, a genuine cut, and a genuine vacant jump. Let $H=A\cup C$ be the original polygon of active endpoints and cut sites. Assume every original active–active polygon side has one of the first two lengths $m,\ell$. No shared-mate or matching type of the cuts is assumed.

**Low-deficit lemma.** If $s=|S\setminus H|\le7$ and $\delta=1-d^2\le 2p/3$ for $p=D^2-1$, then there are two distinct rare distances.

Indeed suppose failure. The diameter is rare, every other length is rich, and $\delta<p$ by [2199][forest]. The weak band forbids real selected seams by the local comparison of [3200 §1][population], independent of the order: an exterior diameter puts a pivot's two real mates on the same side and strictly below unit from each other; the inward unit-junction height at their span is strictly below the weak threshold, and the other junction lies beyond unit distance of the original pivot. In [3202 §1][smalloutside] use the literal signed bound
\[
 \mu(d)-n\le s+q-2g-2\beta+a_\star-2\rho-i-k-L-\Delta .
\]
Here $\rho=\mu(1)-n\ge1$, $\beta$ counts multiedge trees, $a_\star$ their original stars, $g\ge q\ge1$ is the actual cut-graph component count, and $k=b+w$ counts missing original active flags and occupied arms. All the displayed savings are nonnegative. The long component is not a star, so $2\beta-a_\star\ge2$. Since $\mu(d)-n\ge1$ the bound gives
\[
                              k\le s-q-5\le1 .
\]
In particular there is a real marked switch among the $R-3\ge5$ original switch positions of the long path. The following local implication is independent of sign or deficit and will be used again:
\[
   \text{real marked switch and a genuine vacancy}
       \quad\Longrightarrow\quad p<2m^2,\qquad w\ge2q.           \tag{1}
\]
The true vacant bases are actual active–active sides of $H$, so Ptolemy gives $p\le\ell^2$. Five induced original diameter edges (three in the long path and one in each of two companions) give $p/D^2<1/10$ by projective head exchange [3207 §2][vacancy]. A real switch has sides $z_1,z_2\in\{m,\ell\}$ and $p=2z_1z_2v$ with $v=\cos(\arcsin(z_1/(2D))+\arcsin(z_2/(2D)))>1/2$. An $\ell,\ell$ mark is impossible. If mixed, the rich minimum bound $\ell/m\le\sqrt{2+\sqrt3}$ [1319][gap] and sine addition yield $v(1-v^2)<9/160$, hence $v>97/100$ by concavity at $1/2,97/100$, forcing $p>\ell^2$. Thus the real mark has both sides $m$ and $p=2m^2-m^4/D^2<2m^2$.

In each occupied jump, its first–first and last–last cut cells are **actual**, even with shared endpoints: otherwise two real cut cells from the first or last sites would be strictly inverted in the two original advancing lists, impossible by [1960 §1][cuts]. At one of these true terminal cut cells, both real arms together with its true neighboring diameter would give [3207 §2][vacancy]'s centered expression
\[
 p=a_0^2b_0^2/2+2a_0b_0\sqrt{1-a_0^2/4}\sqrt{1-b_0^2/4}\ge2m^2
\]
for the real same-shore sides $a_0,b_0\in[m,1)$. The last bound follows from coordinatewise monotonicity, evaluating at $m,m$. Neither terminal can have both original arms. The four original arm slots are distinct actual pairs including at a singleton or a shared endpoint, and different jumps have different advancing gaps. This proves (1), contradicting $k\le1$. In particular this lemma does not require matching cuts, a marked vacancy at both legs, or an assumed selected double.

**Low-deficit corollary without a rank-side assumption.** At orders 25 and 26 with the weak minimum, $h\ge3$, $R\ge8$, a genuine cut and $s\le6$, the entire band $\delta\le2p/3$ has two rare distances, even without a vacancy. To see this, combine [3202 (4)–(5)][smalloutside] before its coarse substitution for $u$:
\[
 \mu(d)-n\le s+q-g-\beta-\rho-2h+a_\star+u-L-\Delta .
\]
Since $s+u=n-c-t$, where $t\ge R+2h-2$ is the actual retained active count, $g\ge q$, $\beta-a_\star\ge1$, and $\rho\ge1$, this is at most $n-c-R-4h$. For $h\ge4$ it is nonpositive (there are at least two cut sites).

For $h=3$ the original [3202 (1)][smalloutside] failing bound with $s\le6$ implies exact equality in the chain $1\le\mu(d)-n\le s-q-5\le1$. Thus $s=6$, $q=g=1$, $\beta=1$, $a_\star=0$, $\rho=1$, and $i=k=L=\Delta=0$. In particular all original arms and flags are present, $w=0$. Apply [2678 (1)][pins] to the original set in its exact deficit band (here the two bare companions are denoted by that source's $\beta=2$, not our $\beta$). It has $r'=1$ because no seam is selected, no simultaneous cut step since $g-q=0$, $\gamma=0$ since no leg is missing, and $C_1=Z=0$. Its lone occupied correction is $-|w-2|=-2$. Thus its right side for $\mu(d)-n$ is at most $-2-3+6-2=-1$, a contradiction. This argument never changes the unit count by passing to a subset, and does not use the rank-two side assumption.

**Finite theorem.** At order 25 or 26 in the opening weak, genuine-cut and vacant-jump scope, if $|H|=20$ and every original active–active polygon side is $m$ or $\ell$, then two distinct lengths are rare. The two cut-arc corollaries at the end give additional original configurations where the side premise is automatic.

Suppose failure with $n=25$ or $26$ and $|H|=20$. The preceding lemma excludes the low deficit. The local two-junction comparison [3202][smalloutside] gives $j\le h-q$ for the original ordinary doubles. In the exact ledger
\[
                 1\le\rho=j+2q-g-\beta-u-b-w-i
\]
we first get $b\le h-2\le4$: [3200][population] gives $h+q\le7$ since equality eight with cuts needs 22 sites, and $q\ge1$. Thus a real switch exists and (1) holds, as does the strict common-support ratio $\delta/m+m<3m<1$, since $m^2<p<1/9$. Hence $j\ge q+2$, $h\ge2q+2$, and therefore $q=1,\ 4\le h\le6$. The original population and ledger are
\[
 \begin{split}
   a+c&=20,\quad s=n-20\in\{5,6\},\\
   a&\ge R+2h+\beta+u-3,\quad
   g+\beta+u+b+w+i\le h,\quad w\ge2,\\
   j&\ge g+\beta+u+b+w+i-1,\quad j\le h-1,\quad j+i\le s .
 \end{split}
\]
Consequently $u\le1$; there is exactly one multiedge path possibly with one original hidden fan mate, or two with $u=0$. If $h=4$, exact equality gives $g=\beta=1$, $u=b=i=0$, $w=2$, $j=3$, and $R=14-c$. If $h=5$, $c\le4$. If $h=6$, we necessarily have $a=18,c=2,R=8,\beta=1,u=0$. These constraints concern original role counts, not any deleted point problem.


### Finite original exposures and the strip cost

There are only these original retained profiles, where $T=0$ means no second multiedge path:
\[
\begin{array}{c|l}
h&(R,T,u,c)\\ \hline
4&(14-c,0,0,c),\quad 2\le c\le6;\\
5&(8,0,0,4),(9,0,0,3),(10,0,0,2),\\
 & (8,0,1,3),(9,0,1,2),(8,3,0,3),(8,4,0,2),(9,3,0,2);\\
6&(8,0,0,2).
\end{array}
\]
They follow by counting the original actives $R+T+2(h-\beta)+u=20-c$ and the preceding inequalities. All remaining components are true bare edges. At each genuine occupied terminal (1) permits at most one of its two real arms. The exact unit inequalities above check all original missing marks, actual arms, doubles, pins and singles; no original unit is withheld or added by descriptive retention.

At the one occupied jump the cut cells are an ordered staircase. An individual one-coordinate step joins the existing cut component; a simultaneous step separates two cut components (any later cell has both coordinates beyond those of that earlier component). Thus there are $g-1$ simultaneous steps, and if the two lists have lengths $c_0,c_1$ all possible steps are obtainable from a word of $c-2$ total coordinate advances in the two lists. For counting **outside** candidates only the list sizes, $g$, and the filled first/last arms matter. An internal cut-to-cut unit edge has neither active endpoint and cannot be a unit-from-active-support relation in any outside comparison. The counts can therefore use one actual staircase word per $(c_0,c_1,g)$ without identifying distinct outside active/cut role positions. Within the strip use the following uniform bound, which does not depend on that representative.

For $c=2$ its cost is at most $1+w$: at most the $w$ missing arms and one active crossed leg. A leg at $d$ needs both actual arms on its scan, and both cannot be available to both legs since $w\ge2$ [3207 §4][vacancy]. For $c=4,g=2$ there are two matching cuts; its cost is at most $2+w$, as only the two internal cross-cut cells and the missing arms can remain after the actual flanks block all secondary ends [3207 §4][vacancy]. In the remaining $c\ge3$ cases $g=1$ and the cost is at most $c-1+w$. Here the singleton exception in [2594 §2][bracket] does not occur: there is at least one single advance. Both active crossed legs are blocked by at least one intervening low cut site. Beyond the missing arms, the possible secondary pairs at each end give at most one charge (their alternative flanks require incompatible first or last staircase steps). An internal low cross-cut pair flanks both coordinate lists and the comparable neighboring cut cells make it an actual turn completion or a side of a simultaneous step. Since there are no simultaneous steps in this $g=1$ case, at most $c-3$ turning charges and two end charges give $c-1$. This is just the local strip clause of the cited proof; its low-deficit or global column theorem is not applied.

A cut source's outside contact with a retained polygon vertex must leave its strip through an actual filled arm and can only reach the next retained polygon neighbor there. This is the original angular scan from its genuine cut mate and arm, since all intervening lower visible targets are below the contact. Charge such a candidate to the real arm center and that neighboring target, the same ordered slot as a possible supported-isolate flank. In particular there are at most $4-w$ cut-exit nominations, and we do **not** pay them all separately when a supported isolate also nominates the slot.

Enumerate original active–active candidates separately, using the active-only polygon with every original hidden vertex present. For each profile and every true occupied jump, take all possible positions of the sole hidden fan leaf (if any) and both actual shore orientations and all cycle positions of the second path (if any). Choose every set of $b$ original missing switch and vacant-leg flags in the original ordered cells and lifted half-period, with neither occupied crossed leg marked. The actual geometry and complete mask method of [3215 §2][ranktwo21] apply literally to this original word (the changed population enters only the list of profiles above): test the two true high-block flanks at both ends, use the true mate comparison at each inward unit flag, and remove both occupied crossed legs already allowed in the strip. In high sum the mate distances must be diameters; in low sum use only the literal original full-bare reciprocal, full-vacancy marked terminal, and fully marked alternating five-cell charts. Their local proof hypotheses are unchanged; no assumption of 21 active-or-cut sites is used for those local tests. This produces the two exact active upper counts for each original mask, combined by taking their maximum.

For a hidden mate $M$, add at most two original isolate contacts as in [3215 §3][ranktwo21]: a $d$-disk covering both true extremes of its original fan strictly covers $M$ on its short diameter arc, so an isolate tying it must be unit to one extreme. Each of the two corresponding unit-circle/hidden $d$-circle intersections has at most one allowable strict inner branch by the original same-fan exterior comparison; charge all original isolates, including cut sites and pins, at once. This bound has no mark-completeness hypothesis. Such pairs do not belong to the occupied strip or retained outside columns.

### Joint supported-flank and outside-pair upper bound

Here $H'$ means the retained active polygon with the original cut sites inserted; only the possible hidden point is absent as a target. Every vertex of $H'$ has a unit covering witness of the whole original set, using the actual cut mate, the actual inward virtual junction at a retained seam, or the unit step toward a true leaf mate. The original active-lens comparisons [2594 §2][bracket], [2255 §2][arcs] and [3207 §4][vacancy] justify these witnesses, the acute scan, and the harmless distinction between the active-only polygon and the cut-inserted target polygon. Since $\delta<p<1/9$, all the angular conditions $D^2<2d^2<1+d^2$ hold. Each pin is allowed at most two $d$-targets in the entire retained polygon by the simultaneous original pin cap [3202 §1 item 2][smalloutside] (the ray argument depends on those scales and the original active obstruction, not on reclassifying a unit or target). No virtual support is assigned to a pin.

**Pins do not take internal $F$ pairs in this roster.** The exact original ledger gives $j\ge3+i$, so $j+i\le s\le6$ implies $i\le1$. If $i=1$, then $b+w\le h-3\le3$, whence $b\le1$. The local pin-insertion comparison of [2678 §5][pins] can be used without that paper's global low-deficit sum: a supported $d$ target of a pin is strictly exposed by the pin's original $d$-disk, inserts outside exactly one retained active side, and a radial common witness excludes insertion past a seam. At an ordinary side its active supports are on the opposite shore by the original crossing comparison. At a vacant jump either real crossed leg supplies a radial virtual-junction witness, so both legs must be absent. In detail the unit step from the active toward its true diameter mate and the active at the marked opposite leg are both on its unit circle; their ordered intervening short inner arc contains the ordinary junction and stays within one of the inserting target, so the radial test precludes the insertion. This is the actual two-leg requirement, not a claim of a general high-deficit pin ledger. It rules out a vacant nomination here since $b\le1$.

At an occupied jump no actual ordinary double is available. A supported single insertion requires the two distinct failed arms of one actual first or last cut cell: a filled opposite arm gives the radial witness at the actual cut site, and a filled own arm lies beyond the single along its support arc, where the candidate pin's $d$-disk would exclude all farther actual sites, a contradiction. This is the genuine occupied first/last chart of [2678 §5][pins]; it needs the true unit arm, the exterior supporting disk, and original angular order, all valid at our original scales. If $w=2$, (1) made exactly one arm missing at each end, so neither end permits such a target. If $w=3$ and a pin exists, the ledger gives $j=5$, $s=6$, $b=0$ and there are no singles. Thus all candidate graphs among $F$ can omit edges incident to the pin. Pins retain their separately allowed at most two $d$-contacts into $H'$.

Every other original member of $F$ is a single on a retained center's true unit arc, or a double at the inward junction of a genuine vacant ordinary side. No hidden active can be unit to an isolate by [2255 §2][arcs], and the weak band forbids selected seams. At most one side per vacancy has a real double, as proved above. Enumerate actual sets of $j$ vacant positions and their two choices of selected side, and single support multisets for the $s-j-i$ singles from the true retained actives. The cyclic order is the unit arc order of those retained centers along the strictly convex original active lens: each double lies between its two supporting arcs and singles of one support occur consecutively. No assertion about the internal order of distinct singles at one center is needed; label them in their actual order, which is the arbitrary repeated-role order of the checker.

For a supported source $X$, potential $d$ contacts into $H'$ are the two true flanks of its unit-support block. A single nominates each neighboring target of its support $U$; a double nominates the outward neighbor at each of its two actual supports. Each nomination is an ordered slot $(U,Q)$ with real unit center $U$ and immediate retained polygon target $Q$. Its capacity is one across **all** nominated sources, including any actual cut exit using this slot: the circle at $U$ of radius one and the circle at $Q$ of radius $d$ have at most one eligible intersection on the strict inner half-plane of the side $UQ$. A cut source is interior to that side by strict convexity of the original vertices. For a supported isolate, the local original side exterior comparison [2594 §2][bracket] puts the source strictly inside, since it is unit to $U$ and the original consecutive side $UQ$ is low. This includes actual active–cut sides; their inner witnesses are their true diameter and cut mates, not an assumed filled arm.

For an original pair among supported sites, use the original virtual-bracket nominations [2594 §4][bracket], verified on the same true side geometry as [3215 §3][ranktwo21]. A double needs a genuine support of its partner at either actual opposite ordinary end. A single needs at least one bad bound of its arc. Its fan bound can be bad only if the partner is unit to its true pivot. Its ordinary bound can be bad only if the partner is supported at an actual opposite ordinary end. A selected ordinary double at that bound is good for every $F$ partner; and at an occupied jump a real filled arm at the single's support in the relevant direction is a good replacement bound. Specifically the neighboring cut site of that arm is on the single's unit arc beyond the entire single list toward its original ordinary bound: it is unit to its actual first or last cut partner, while all $F$ singles see that same cut site below one. The angular order of the same-shore active–cut and ordinary rays gives the replacement, as in the local clause of [2594 §4][bracket]; the arm itself sees all $F$ below one. This uses only a *particular* original arm, not whether the other arm at that terminal or the other extremity of the staircase is filled. The $d$-disk clip on a single's actual shorter arc makes an interior tie impossible if both its actual, virtual or substituted bounds are good. We allow all pairs satisfying these necessary endpoint nominations, whether or not another comparison would exclude them.

When two eligible proposed $d$ edges between supported sites are disjoint, require them to cross in that known cyclic order, by strict convexity and the fact all distances within $F$ are at most $d$. For edges touching a pin do not impose this order test. There can be at most $s$ within-$F$ $d$ edges, by the planar diameter bound [1899][scan]. For each proposed graph of such pairs update every supported flank list: if $XY=d$ and a potential target $Q$ of $X$ is unit to a real support $V$ of $Y$, drop $Q$ from that particular source's flank list. Indeed $X$ cannot be at $d$ from two distinct points $Y,Q$ each unit to $V$: (1) gives the strict original ratio $\delta/m+m<1$. With $m\le XV\le1$, concavity gives $\delta<XV(\sqrt3-XV)$; the common chord of a unit circle about $V$ and the $d$ circle about $X$ would have length greater than one, contrary to $YQ\le1$. This uses only a specified original unit of $Y$ and the computed actual active/cut unit incidence of $Q$; it does not presume $Y$ also fills either of its own retained flanks. If another source can still occupy the same slot, the slot remains available. For each proposed graph the outside cost is therefore
\[
    \#\{\text{its within-}F\text{ edges}\}
       +2i+\#\{\text{remaining distinct slots from supported flanks or real cut exits}\}.
\]
The branch search may prune by adding all remaining possible edges to this value: further selected edges only remove possible flank slots. Thus every actual outside graph is included, while each directed slot is paid at most once. Pair categories are disjoint from the interior strip, original active-only counts, and hidden-to-isolate pairs.

### Exact finite tally

The checker [verify.py](verify.py) enumerates the displayed original profiles, cut-list size representatives, and actual flag and occupied-arm masks. For every original population row it first may use the simple outside allowance $3s+(4-w)$ (cut exits separate only in that conservative case). In rows not settled by that allowance it performs the joint role count with the actual slots, arm protection, supported-site boundary order and pin exclusion just proved. The signed limiting test is
\[
  \text{interior strip upper}+\text{original active upper}
      +2u+\text{outside upper}\ \le\ n.
\]
The exact transcript [replay.txt](replay.txt) records the profiles, separate order populations, how many boards reached the joint count, and the search nodes. There are 14,708 signed boards, 8,052 invoke the joint outside calculation, 12,476,416 supported-role layouts are checked, and 931,956 graph-search nodes are visited. No open row remains. Thus $\mu(d)\le n$ in the purported failure, and the acyclic diameter is a distinct rare length. This proves the finite theorem. $\square$


### Two original cut-arc corollaries at $|H|=20$

Here the order, long path and genuine vacancy hypotheses of the finite theorem remain in force. These implications do not use a result for 21-site polygons.

1. **Two matching cuts in one jump.** If all cuts form a matching and an occupied jump contains two or more of them, the rank-two side condition above is automatic in a putative failure. Under failure [3200][population] gives exactly ten lengths below one, and [2444 §1][arc] gives open arc bounds at most ten, with total 18. If an open arc has ten sites, its span-$k$ chords have ranks $k$ or $k+1$. A rank-tight arc would be a regular chain with $\ell/m>2\cos(\pi/12)$ by the same calculation as [3215 §1][ranktwo21], impossible for a rich minimum. Thus its full open chord is $d$. For a cut $UV$ and that open arc $X_1,\ldots,X_{10}$, strict diagonal sums immediately give $UX_{10}>X_1X_{10}$ and $VX_1>X_1X_{10}$ (both cut endpoints see all sites within one); hence both endpoint extensions are unit. This elementary extension conclusion does **not** need matching.

   Consecutive actual matching cells within one jump are consecutive in both lists, and translate both cyclic positions by one, including at the wrap. They have equal oriented cut span. If it is 9 or 11, one of the actual next cut vertices is the first vertex of the ten-site open arc of the earlier cut. The forced far extension from the other endpoint would be an extra cut to that vertex, impossible. Thus both are antipodal (span ten). The earlier cut has two nine-site open arcs, each beginning (in the same cyclic direction from its own endpoint) with a different actual cut vertex of the next matching cell. An active–active side above $\ell$ in one open arc must be exactly the third-smallest length, because a one-step side in a nine-site open arc has at most rank three. It then saturates that open arc's full span to rank ten, i.e. to $d$. The same strict endpoint extension comparison would again give an extra cut to that first vertex. Thus no original active–active side exceeds $\ell$.
2. **Shared mates at distance two in cyclic labels.** If some cut site has actual mates at both spans 9 and 11 from it in the forward orientation, its two ten-site open arcs are $1,\ldots,10$ and $10,\ldots,19$ when the shared cut site is 0. Every original active–active polygon side lies in one of those intervals, so its rank is at most two by the open-arc bound. This includes a cut endpoint with three distinct actual mates (then their forward spans must be 9, 10 and 11). No claim about shared mates at only two consecutive positions is made.

**Reproduction.** Run sha256sum -c 3221.sha256 and python3 -IB verify.py | diff -u replay.txt -. The count is an exact original role upper certificate, not a test of geometric realizability.

## Immutable references

[gap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[scan]: https://github.com/blakestone-x/math/blob/9593a6a90dead263daab180e1e53cb13263cc9df/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[bracket]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[pins]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[smalloutside]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[ranktwo21]: https://github.com/blakestone-x/math/blob/4c0e68d7724daf263a8b8f811d2b6ec561256baf/Erdos-132-convex-lattice/single-cut-rank-two-weak-polygon-21-orders25-and26-3215/theorem.md
