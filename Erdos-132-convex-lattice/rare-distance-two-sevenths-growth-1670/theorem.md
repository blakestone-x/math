# Separating concentric shells from the remaining planar sites

Let $A$ consist of $n$ distinct planar points. A positive distance is **rare** if it occurs on at most $n$ unordered pairs. Let $F_J$ be the graph of pairs at the $J$ largest distinct distances when these exist, and write $H=J\log(2J)$.

**Theorem.** Suppose at most $n/128$ distances are rare. For every $J\ge2$ with $F_J$ defined,
$$
e(F_J)\ll n+n^{13/14}H^{5/4}.
\tag{1}
$$
Consequently, for $J\to\infty$ with $J=o(n^{2/7}/(\log n)^5)$, all but $o(J)$ of the $J$ largest distances are rare. Among the $\lfloor n^{2/35}/\log n\rfloor$ largest distances at most $O(1)$ are nonrare.

**Corollary.** Every set of $n$ distinct planar points has
$$
\Omega\left(n^{2/7}/(\log n)^5\right)
\tag{2}
$$
rare distances.

This is an asymptotic lower bound with unevaluated constants, not a solution for every finite $n$, formal verification, external review or a novelty claim. For explicit numerical cutoffs see [batch 1656](../evaluated-quarter-power-rare-distances-1656/theorem.md) and its references.

## 1. The distinction that changes the estimate

The [balanced-frame argument of batch 1664](../rare-distance-thirteen-forty-eighths-growth-1664/theorem.md) treats all owners together. Its [two-majorant barrier](../rare-distance-thirteen-forty-eighths-growth-1664/frames.md#4-a-barrier-for-these-particular-estimates) is not overcome by changing one common partner-pool size. Here we split the **sites** before choosing triples. In the part off the large concentric circles there is no need to spread normalized labels. In the part on those circles we can afford more partner choices: instead of the rectangular frame estimate, an elementary circle-pair count gives the contradiction. In particular, the two formerly competing terms no longer need to be small for the same $s$.

Our input [batch 1664](../rare-distance-thirteen-forty-eighths-growth-1664/theorem.md) has frozen theorem SHA-256
`02214ccfbc5b04eba00699f29e368e06f29b3cf8f2db1354ac5f6e683cc3a1bb`.
We specify below which arguments are reused and recheck their parameter ranges.

## 2. A common pool with an order

Suppose (1) fails along a sequence by an unbounded factor. Write $D=e(F_J)/n$. Then
$$
D\to\infty,\qquad H^5/D^4=o(n^{2/7}).
\tag{3}
$$
Indeed the second relation raises $H^{5/4}/D=o(n^{1/14})$ to the fourth power. The hereditary estimate [1640 (S2)](../rare-distance-quarter-power-growth-1640/selection.md) gives $D\ll H$, hence $H=o(n^{2/7})$ and $H/D=o(n^{1/14})$. Also $H/n^{1/20}\to\infty$ by [1640 (1)](../rare-distance-quarter-power-growth-1640/theorem.md), since a subsequence with bounded ratio would give $D=O(1)$.

Use [1664, radii §1](../rare-distance-thirteen-forty-eighths-growth-1664/radii.md) to fix $C$ so that any nonzero quadratic with no line or circle component contains at most $Cn^{2/3}$ sites and the circles of positive radius with **more** than $Cn^{2/3}$ sites of $A$ have a common center $O$. Call these circles heavy. If none exist take $O$ arbitrary. Their number $k$ satisfies
$$
k\le n^{1/3}/C
\tag{4}
$$
because distinct such circles are disjoint. These facts use only the bound of at most $n$ distances including zero, automatic from total rarity. See also the [proximity proof](../rare-distance-thirteen-forty-eighths-growth-1664/proximity.md).

Form the common pool $Y$ of [1664, selection §1](../rare-distance-thirteen-forty-eighths-growth-1664/selection.md). We give the size checks explicitly, allowing the larger exponent here.

* The hereditary estimate and a dyadic degree selection give $D/8\le d\ll H$ and $\gg nD/\sqrt{dH}$ sites with $\gg d$ long neighbors in a common directional sector of angular width $\pi/18$. This uses only $D\to\infty$: high-high edges above a sufficiently large multiple of $H$ cost at most $Dn/4$, low endpoints below $D/8$ at most $Dn/8$, and the weights $\sqrt{d/H}$ sum to a constant over the remaining dyadic scales.
* Remove $O$ itself and sites on circles containing more than $R_1=C' n^{3/4}$ sites of $A$, with $C'$ as in [1640, incidences §2](../rare-distance-quarter-power-growth-1640/incidences.md). This costs $O(n^{11/12})=o(nD/H)$ as $1/14<1/12$. This larger cutoff is **not** the definition of heavy in (4).
* The median supporting slopes use all the original directional witnesses. Sites at or below a support line have a common half of the witnesses on each horizontal side; the top-$J$ biclique bound [1640 (S1)](../rare-distance-quarter-power-growth-1640/selection.md) limits their number to $O(H^2/d)$. Trimming high undirected violation degrees leaves
$$
|Y|\gg nD/\sqrt{dH},\qquad B\asymp H^2/d
\tag{5}
$$
for an integer maximum-degree upper bound $B$. The violation graph joins two sites if either is on or below the other's support line. It includes steep pairs (absolute vertical difference greater than one tenth the absolute horizontal difference). By the intervening-site argument of [1640 (S3)](../rare-distance-quarter-power-growth-1640/selection.md), in any subsequence of the horizontal lexicographic order each displacement occurs $O(B)$ times on pairs of gap at least $2B+2$, and no line contains more than $O(B)$ sites.

We will also use the following observation about the first branch separately. All the preceding pool estimates remain valid if $2/7$ in (3) is relaxed to $7/24$. Indeed for either exponent $\eta$ we have $H=o(n^\eta)$, $H/D=o(n^{\eta/4})$ with $\eta/4\le7/96<1/12$. Thus
$$
B\gg H,\quad B/n^{1/24}\to\infty,\quad
B\ll H^2=o(n^{7/12}),\quad
|Y|\gg nD/H,\quad |Y|/B\to\infty .
\tag{6}
$$
In particular the line cap is $o(n^{2/3})$.

## 3. Split before packing

Partition $Y$ into sites on the heavy circles and all other sites. Work with a part $Y'$ of size at least $|Y|/2$. In fact any fixed positive fraction works. The original distance ranks, $J$, long witnesses and supporting slopes are unchanged. We only restrict the undirected violation graph and pass to a subsequence, so its degree bound and the gap property survive. We form **new** consecutive groups in $Y'$, not arbitrary remnants of old groups.

Take
$$
s=\begin{cases}
\lceil n^{1/24}\rceil & \text{on the heavy circles},\\
16 & \text{off the heavy circles}.
\end{cases}
$$
Apply [1664, selection §§2–4](../rare-distance-thirteen-forty-eighths-growth-1664/selection.md) to $Y'$ with this $s$. Here are the relevant hypotheses and counts:

1. The size-$B$ groups cover all but $B-1$ sites, negligible by (6). For each disk column centered at a test in $Y'$ and cut at a rank gap, only boundedly many groups mix inside and outside among nonsteep partners of that test. This uses the inherited degree bound, not the density of $Y'$ along the original order. Hence the sum of the active column counts $c_b$ over groups is $O(n|Y'|)$.
2. The Hamming packing in each group uses $\delta=256\sqrt{s/B}<1$ eventually by (6), giving at most $B/(100s)$ parts with disagreement $O(\sqrt{s/B}\,c_b)$. Discarding parts smaller than $s$ costs at most $B/100$ sites per group. In each remaining part of size $a\ge s\ge16$, preassign $\lfloor a/8\rfloor\ge a/16$ owners. Thus the owner set $P$ has
$$
m=|P|\gg |Y'|\gg nD/\sqrt{dH},\qquad q=n/m\ll\sqrt{dH}/D,
\qquad X=Bq^4\ll H^5/D^4.
\tag{7}
$$
3. Choose disjoint triples from within their parts, with two ordered partners per owner. In the heavy part enforce the label capacity of [1664, selection §3](../rare-distance-thirteen-forty-eighths-growth-1664/selection.md#3-adaptive-quotas-on-the-normalized-center). For $(i,u,v)$, write $h_i$ for the direct isometry taking $i$ to zero and $u$ to the positive horizontal axis. The label $(|u-i|,h_i(v),h_i(O))$ determines both partners at a fixed $i\ne O$. At each assignment at least $5a/8$ partners remain, yielding at least $a^2/4$ different ordered labels. At most $s^2/16$ labels for that owner radius can already be saturated at capacity $\lceil16R_1/s^2\rceil$ because all previously assigned owners of that radius lie on a single circle with at most $R_1$ pool sites. This applies even under adaptive depletion; the cap is
$$
\lceil16R_1/s^2\rceil=O(n^{2/3})
\tag{8}
$$
since $3/4-2/24=2/3$. In the other part use arbitrary available ordered partners; no quota is needed.
4. As there are at most $B$ triples per group, summing the split counts of usable triples over active columns costs $O(mn\sqrt{Bs})$. At most $mB=o(m^2)$ owner-test pairs fail usability by disjointness and the steep-degree bound. Thus at least $m^2/2$ ordered pairs have rank width at most $O(q\sqrt{Bs})$, with zero included in the list of at most $n$ distances. Only now retain a common weak order between $|i-O|$ and $|z-O|$ for owner $i$ and test $z$, losing at most half the remaining pairs. This cannot increase a label count.

## 4. Reducing to a common oriented shape

Record the ordered three distances at every retained $(i,z)$. Each record has at most two preimages for a given $i$, and the rank-width bound gives union size at most $Tm$ with $T\ll Bs q^3$. There are at least $m^2/8$ records counted with owner multiplicity. By [1664, radius-order lemma](../rare-distance-thirteen-forty-eighths-growth-1664/radii.md) two noncongruent ordered shapes have $O(n^{2/3})$ shared records. Its line condition holds by (6), and both tests use the same weak radius order, including ties.

In the heavy branch use $\eta=7/24$ (we need only the weaker size hypothesis there); in the other use $\eta=2/7$. In both,
$$
Tq\ll Xs=o(n^{1/3}).
\tag{9}
$$
As in [1664, frames §1](../rare-distance-thirteen-forty-eighths-growth-1664/frames.md), assigning each record to one most frequent shape erases at most $\sqrt{Tm\cdot O(m^2n^{2/3})}=o(m^2)$ records by Cauchy–Schwarz. Indeed for multiplicity $a$ with largest shape count $b$ there are at least $a(a-b)$ ordered cross-shape pairs. Now shapes have disjoint supports; dropping those with support exceeding $64T$ times their owner number costs at most $m^2/64$ records. Some shape therefore retains $\gg m$ records per owner on average. Keep one of its at most two normalized orientations carrying at least half that mass. The resulting set $I$ has $r$ owners comparable in number to the original selected shape, since each contributes at most $m$.

Let $D_i\subseteq h_i(P)$ be the images of tests for the remaining records, $\lambda=r/m$. Then
$$
\sum_{i\in I}|D_i|\gg rm,\qquad
\left|\bigcup_{i\in I}D_i\right|\ll
\min(Tr,n q\sqrt{Bs}).
\tag{10}
$$
In this common oriented shape each record allows at most two normalized images, and the first two ranks alone also determine at most two. The latter count is used only after fixing the shape.

## 5. On the heavy circles: different centers have few common images

Every $D_i$ lies on the union of at most $k$ circles with common center $w_i=h_i(O)$ and radii from the heavy list. If $w_i\ne w_j$, no circle in one list coincides with a circle in the other, **even for identical radii**. Each radius pair gives at most two intersections, including tangencies and disjoint circles in this bound. Hence
$$
|D_i\cap D_j|\le2k^2=O(n^{2/3}).
$$
When $w_i=w_j$, different radii give disjoint circles but equal radii may give coincident circles. We allow the full $m$ images for the pair. Since the shape and orientation are fixed, the first two label coordinates in §3 are common. Thus at most $O(n^{2/3})$ indices have any given center by (8), and at most $O(rn^{2/3})$ ordered equal-center pairs occur **including the diagonal**.

Using (10) and $r\le m$, Cauchy–Schwarz therefore yields
$$
rm^2/T\ll \sum_{i,j\in I}|D_i\cap D_j|
\ll (r^2+rm)n^{2/3}\ll rm n^{2/3}.
$$
This contradicts (9) since $m=n/q$. In particular along any sequence with $D\to\infty$ and $H^5/D^4=o(n^{7/24})$, no fixed positive proportion of a pool as in §2 can lie on the heavy circles. This last structural assertion concerns that pool; it is not a $7/24$ bound for arbitrary configurations.

## 6. Off the heavy circles: smaller classes without a width penalty

Now no circle has more than $Cn^{2/3}$ sites of $P$. Indeed a circle exceeding that count would be heavy for $A$, while its entire intersection with $Y$ was excluded when forming $Y'$. Every inverse-frame class $\{i\in I:h_i^{-1}w=v\}$ lies on the circle about $v$ of radius $|w|$ (or has size at most one for $w=0$). Thus use $R=O(n^{2/3})$ for the class cap.

Apply [1664, frames §2, inequality (F4)](../rare-distance-thirteen-forty-eighths-growth-1664/frames.md#2-a-rectangular-estimate-with-a-class-cap-rather-than-a-circle-cap). Its proof uses only (10), the displacement and short-gap bounds of §2, direct frames with distinct preimages of zero, and the class cap $R$. It does not need that note's numerical powers in $s$ or $R$. With $s=16$ absorbed into an absolute constant, put $K_0=Bq^3\min(1,1/(\lambda q\sqrt B))$. We obtain
$$
K_0^{-2}\ll B\lambda/m+\sqrt B\,\lambda^{3/2}/\sqrt m+
R^2/m^2+\sqrt R\,\lambda/m^{5/6}.
$$
Since $K_0^2\lambda^t\le B^2q^6(q\sqrt B)^{-t}$ for $0\le t\le2$, multiply through and substitute $m=n/q$:
$$
1\ll
\frac{B^{5/2}q^6}{n}+
\frac{B^{7/4}q^5}{n^{1/2}}+
\frac{B^2q^8}{n^{2/3}}+
\frac{B^{3/2}q^{35/6}}{n^{1/2}}
\le
\frac{X^{5/2}}{n}+
\frac{X^{7/4}}{n^{1/2}}+
\frac{X^2}{n^{2/3}}+
\frac{X^{3/2}}{n^{1/2}}.
$$
The respective net powers at $X=o(n^{2/7})$ are $-2/7,0,-2/21,-1/14$. The second term also vanishes because of the little-oh. This contradicts (3) and (7).

## 7. Conclusion

One of the two branches has at least half the pool; restricting to a subsequence with fixed branch gives a contradiction either way. This proves (1). Each nonrare length contributes more than $n$ edges. Dividing by $n$ gives the prefix assertions since $(2/35)(5/4)=1/14$. For (2) we may assume total rarity at most $n/128$, as otherwise it is immediate. Set $J=\lfloor c n^{2/7}/(\log n)^5\rfloor$ with sufficiently small fixed $c>0$. This prefix exists for large $n$ since $t$ positive distances allow at most $2t^2+2$ sites by two-circle intersection. Equation (1) divided by $Jn$ gives $o(1)+O(c^{1/4})$, so fewer than $J/2$ of the prefix distances are nonrare eventually.

**Reproduction.** Run `python3 verify.py` without optimization. The tests cover restriction to subsequences, partner depletion, repeated-radius and equal-center exceptions, supports and both exponent ledgers. They are diagnostics, not proof certification.
