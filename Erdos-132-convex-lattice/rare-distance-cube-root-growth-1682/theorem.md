# Pinning a normalized test gives cube-root growth up to logarithms

For a set $A$ of $n$ distinct planar points, call a positive distance **rare** if it occurs on at most $n$ unordered pairs. Let $F_J$ be the graph of all pairs at the $J$ largest distinct distances when these exist. Write
$$
H=J\log(2J),\qquad L=\log(2n).
$$

**Theorem.** Suppose that at most $n/128$ distances are rare. For every $J\ge2$ with $F_J$ defined,
$$
e(F_J)\ll n+n^{11/12}H^{5/4}+n^{9/10}H^{13/10} L^{1/5}.
\tag{1}
$$
In particular at most $O(1)$ of the $\lfloor n^{1/15}/\log n\rfloor$ largest distances are nonrare. For $J\to\infty$ with $J=o(n^{1/3}/(\log n)^5)$, all but $o(J)$ of the $J$ largest distances are rare.

**Corollary.** Every set of $n$ distinct planar points has
$$
\Omega\left(\frac{n^{1/3}}{(\log n)^5}\right)
\tag{2}
$$
rare distances.

All constants are absolute but not evaluated here. This is an asymptotic lower bound, not an all-finite-size solution to [Erdős–Pach #132](https://www.erdosproblems.com/132). See [batch 1656](../evaluated-quarter-power-rare-distances-1656/theorem.md) and its references for evaluated cutoffs. The qualitative growth problem is treated by [Dwij Mehta's Lean development](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean); see also [Davis's quantitative work](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/). No priority, formal verification or external review is asserted.

## 1. The method and its inputs

Our geometric starting point is [batch 1670](../rare-distance-two-sevenths-growth-1670/theorem.md), at [8ae94615](https://github.com/blakestone-x/math/commit/8ae94615bef8fcdb7b06fdd3179ef55165a8ff81), and the lemmas it cites. The new argument uses the following features.

* A [one-partner ellipse count](ellipses.md) applies on the heaviest circles and avoids the need for a common ordered triple there.
* On a union of $k$ concentric circles, **both** realized test loci of a noncongruent triple comparison matter. This gives a cross-shape cap $O(k)$, permitting a larger pool of possible partners.
* Off the heaviest circles, two successive concentration tests apply at **every** center. The first limits site counts on individual circles in a possible second band. The second uses the number of normalized point **pairs** occurring together in a frame, and a partner quota, to lower the threshold without paying a logarithm in the final result.
* We choose a single normalized image $x$ and work only with frames containing it. This simultaneously shrinks their support to points that co-occur with $x$ and caps all inverse-frame classes by the number of allowed preimages of $x$. The class cap requires a preliminary trimming, including the case $x$ is a rotation center. The [pinning argument](pinning.md) retains the normalized record mass needed by the rectangular estimate, with a geometrically summable scale selection.

We use 1670 §§2–4 and earlier inputs as specified below; no earlier proof is assumed at the new exponent. We include the co-occurrence and sampling arguments below.

## 2. Preparing the pool

Suppose (1) fails by an unbounded factor along a sequence. Put $D=e(F_J)/n$. Necessarily
$$
D\to\infty,\quad
H^5/D^4=o(n^{1/3}),\quad
H^{13/3}L^{2/3}/D^{10/3}=o(n^{1/3}).
\tag{3}
$$
The last two relations use powers $4$ and $10/3$, respectively. The hereditary bound [1640 (S2)](../rare-distance-quarter-power-growth-1640/selection.md) gives $D\ll H$, so $H=o(n^{1/3})$ and $H/D=o(n^{1/12})$. Also $H/n^{1/20}\to\infty$ by [1640 (1)](../rare-distance-quarter-power-growth-1640/theorem.md), since otherwise $D$ stays bounded on a subsequence.

By total rarity, at most $n$ different distances including zero occur for large $n$. By [1664, radii §1](../rare-distance-thirteen-forty-eighths-growth-1664/radii.md), any degree-two locus without a line or circle component contains at most $Cn^{2/3}$ sites, and all circles containing more than $Cn^{2/3}$ sites of $A$ are concentric, for a sufficiently large fixed $C$. Call these circles **heavy**. Their number is at most $n^{1/3}/C$. Write $O$ for their common center, arbitrary if none exist.

Take the ordered pool $Y$ of [1670 §2](../rare-distance-two-sevenths-growth-1670/theorem.md#2-a-common-pool-with-an-order). Here and below, we use its construction at the powers of (3), checking all size conditions anew. Specifically, there are $D/8\le d\ll H$ and an integer $B$ such that
$$
|Y|\gg nD/\sqrt{dH},\qquad B\asymp H^2/d .
\tag{4}
$$

* The common directional sector of long neighbors comes from the same weighted dyadic degree selection as in that section, using $D\to\infty$ and the hereditary bound. Deleting $O$ and the sites on circles with more than $R_1=C'n^{3/4}$ original sites costs $O(n^{11/12})=o(nD/H)$ by [1640, incidences §2](../rare-distance-quarter-power-growth-1640/incidences.md) since $H/D=o(n^{1/12})$. This higher cutoff is distinct from the heavy threshold.
* Median supporting slopes use all the original long witnesses. On either horizontal side, sites violating a support line have a common half of its witnesses, giving $O(H^2/d)$ violations by [1640 (S1)](../rare-distance-quarter-power-growth-1640/selection.md). Trimming high undirected violation degrees gives (4), with $B$ bounding the resulting maximum degree. This includes steep pairs as in 1670.
* We have $B\gg H\gg n^{1/20}$, $B\ll H^2=o(n^{2/3})$, $|Y|\gg nD/H$, hence $B=o(|Y|)$. In any subsequence of its horizontal lexicographic order, no line contains more than $O(B)$ sites, and a fixed displacement occurs only $O(B)$ times on ordered pairs of index gap at least $2B+2$, by [1640 (S3)](../rare-distance-quarter-power-growth-1640/selection.md).

## 3. The extraction used on restrictions of the pool

Let $Y'\subseteq Y$ have any fixed positive proportion of its sites. The order, violation bound and displacement property survive, and the distance ranks and long witnesses always refer to the **original** $A$. We will use either an unrestricted extraction with $s=16$, or an extraction on $k$ positive-radius circles about a chosen center $v$. In the latter case $Y'$ is supported on those circles, each with at most $R_0$ sites of $Y'$. The integer $s$ always satisfies
$$
16\le s\le 2^{-18}B .
$$
We use [1670 §§3–4](../rare-distance-two-sevenths-growth-1670/theorem.md#3-split-before-packing), with the following details and modifications.

Rebuild consecutive groups of size $B$ on $Y'$, losing fewer than $B$ sites. The active disk column estimate is unchanged. The Hamming packing parameter $\delta=256\sqrt{s/B}\le 1/2$ is admissible by [1664, selection §2](../rare-distance-thirteen-forty-eighths-growth-1664/selection.md); its use requires $342/\delta^2\le B/(100s)$, not $B/s\to\infty$. A group of zero active columns can use just one part. Discarding parts smaller than $s$ costs at most $B/100$ sites per full group. Reserve $\lfloor a/8\rfloor$ owners per part of size $a\ge s$. For the resulting owner set $P$ put
$$
m=|P|\asymp |Y'|,\qquad q=n/m,\qquad X=Bq^4 .
$$
In particular
$$
q\ll\sqrt{dH}/D\ll H/D\ll B,\quad
X\ll H^5/D^4=o(n^{1/3}),\quad
\frac{X^{3/2}L}{q\sqrt n}=o(1).
\tag{5}
$$
In particular $q\ll X^{1/5}=o(n^{1/15})$. For the last relation, $X/q^{2/3}=Bq^{10/3}\ll d^{2/3}H^{11/3}/D^{10/3}\ll H^{13/3}/D^{10/3}$; now use (3). The factor $1/q$ here is important.

Assign each owner $i$ two ordered partners $u_i,b_i$ in its part, keeping all triples disjoint. Write $h_i$ for the direct isometry sending $i$ to the origin and $u_i$ to the positive horizontal axis. In the concentric case impose capacity $\lceil 16R_0/s^2\rceil$ on each label
$$
\left(|u_i-i|,\ h_i(b_i),\ h_i(v)\right).
$$
Indeed $i\ne v$, so the label determines both partners at fixed $i$. At every assignment at least $5a/8$ choices remain for the first partner, yielding at least $a^2/4$ distinct ordered labels. At most $s^2/16$ are saturated on the current owner radius, since at most $R_0$ distinct owners lie there. This is the quota argument of [1664, selection §3](../rare-distance-thirteen-forty-eighths-growth-1664/selection.md#3-adaptive-quotas-on-the-normalized-center); it uses only the pool circle counts at $v$. In the unrestricted extraction use arbitrary available partners.

As in [1664, selection §4](../rare-distance-thirteen-forty-eighths-growth-1664/selection.md), at most $mB=o(m^2)$ owner-test pairs fail usability and the sum of usable rank widths is $O(mn\sqrt{Bs})$. Thus at least $m^2/2$ pairs $(i,z)\in P^2$ have width $O(q\sqrt{Bs})$. In the concentric case now retain a common weak order between $|i-v|$ and $|z-v|$, costing at most half. Record the three distances to the ordered triple, counting each record just once per owner. There are at least $m^2/8$ records with owner multiplicity and at most $Tm$ distinct records with $T\ll Bs q^3$, by the width bound and the at most $n$ possible first ranks.

**Shared records.** In the unrestricted extraction we use only pools with at most $Cn^{2/3}$ sites on every circle. Then two noncongruent ordered triples have $O(n^{2/3})$ shared records by the line and quadratic-locus argument of [1664, radii §2](../rare-distance-thirteen-forty-eighths-growth-1664/radii.md). No radial order is needed there since no realized test circle exceeds that cap and lines have $O(B)$ sites.

In the concentric extraction the cap is instead $O(k)$. To see this, if either triple is collinear, noncongruence restricts one test to a line, hence at most $2k$ possibilities. Otherwise the proof in the cited section relates the two tests by an affine isomorphism and restricts the first to a nonzero quadratic locus. A line pair or a quadratic not containing a supporting circle meets each of the $k$ circles at most four times (restrict the polynomial to that circle as a trigonometric polynomial of degree at most two). If the locus contains a circle, it is that circle, and the affine map is a similarity of ratio $\mu\ne1$. If more than $2k$ records are common, **each** test circle, including the image, has more than $2k$ distinct realized tests, as each test determines one record. Both therefore coincide with supporting circles about $v$. The similarity fixes $v$. The radial comparison of 1664, radii §2 now gives swapped owner-test radii $(\mu a,a)$ and $(a,\mu a)$ for some $a>0$, impossible under the chosen weak order, including ties. This argument does not require that $v=O$.

**Selection.** Write $C_*$ for the appropriate shared-record cap. Whenever
$$
Xs C_*/n=o(1),
\tag{6}
$$
assigning each record to a most frequent ordered shape and erasing other shapes loses $O(\sqrt{Tm\cdot m^2 C_*})=o(m^2)$ records by Cauchy–Schwarz, since $T/m\ll Xs/n$. As in 1670 §4, discard shapes of support greater than $64T$ times their owner count. Some remaining shape retains $\gg m$ records per owner on average. Keep the more frequent of its at most two normalized orientations, retaining a comparable number of owners because none contributes over $m$ records. We obtain $r$ indices $I\subseteq P$ and normalized test sets $D_i\subseteq h_i(P)$ with
$$
\sum_{i\in I}|D_i|\gg rm,\qquad
\eta=\max(1,|\bigcup_i D_i|/m)\ll
\min(Xs r/n,\sqrt{Xs}).
\tag{7}
$$
Indeed each retained record gives at most two images. Also, **after** fixing the oriented shape, the first two distances alone give at most two images, so the support is $O(nq\sqrt{Bs})$. Dividing these two support estimates by $m$ gives (7). The maximum with one is harmless by the mass bound. In the concentric extraction now at most $\lceil 16R_0/s^2\rceil$ indices have any one value of $h_i(v)$ since the other two label coordinates are fixed.

## 4. The two concentric estimates

In the concentric case write $R'$ for a cap on the number of indices with the same value of $h_i(v)$. Each $D_i$ is on at most $k$ circles around $h_i(v)$. Distinct centers give at most $2k^2$ common points by circle intersection, even with identical radii. Equal centers can give coincident circles, so allow $m$ common points for all $rR'$ ordered pairs of this type, including the diagonal. By (7) and Cauchy–Schwarz on the union,
$$
1\ll \eta\left(R'/r+k^2/m\right).
\tag{8}
$$
By the [co-occurrence inequality](pinning.md#1-normalized-pairs) on these same sets we also have
$$
1\ll \eta^{3/2}\sqrt{qL}\left(R'/r+k^4/m^2\right).
\tag{9}
$$

**Heavy circles.** If some fixed positive proportion of $Y$ lies on the heavy circles, pass to that part on a subsequence. Here use the [one-partner estimate (E)](ellipses.md) instead of assigning triples. The line bound is in §2 and the activity estimate for enlarged blocks is detailed in [the ellipse argument](ellipses.md). For this part of size $M$, put $Q=n/M$. As in (5), $BQ^4\ll H^5/D^4=o(n^{1/3})$ and $Q\ll B$, so $Q=o(n^{1/15})$. With $k\ll n^{1/3}$ and $R=R_1\ll n^{3/4}$, (E) gives
$$
1\ll Q^3 n^{-1/4}+BQ^3 n^{-1/3}=o(1).
$$
Delete the resulting $o(|Y|)$ sites on heavy circles. The remaining pool $Y_0$ has size $N\asymp |Y|$ and at most $Cn^{2/3}$ sites on any circle.

**First test at arbitrary centers.** Set $t_0=n^{1/12}\sqrt N$. At each planar center $v$ consider the union of sites of $Y_0$ on positive-radius circles about $v$ having more than $t_0$ sites of $Y_0$ each. We claim this union has size $o(N)$ uniformly in $v$. Otherwise choose violating centers along a subsequence and use the union for $Y'$. Then $k\le N/t_0$ and $k^2/m\ll n^{-1/6}$. Use $s=16$ and $R_0\ll n^{2/3}$; (6) holds since $k\le n^{5/12}$ and $X=o(n^{1/3})$. Equation (8) gives
$$
1\ll X n^{-1/3}+\sqrt X n^{-1/6}=o(1),
$$
a contradiction.

**Second test.** The same uniform conclusion holds at
$$
t=t_0/L .
\tag{10}
$$
Otherwise remove the preceding $o(N)$ exceptional sites at the chosen center, retaining a positive proportion on circles with counts in $(t,t_0]$. Now $R_0=t_0$, $k\le N/t$, $k^2/m\ll L^2 n^{-1/6}$. Choose $s=\lceil L^2\rceil$, admissible as $B\gg n^{1/20}$. Again (6) holds: $Xs k/n\ll n^{-1/4}L^3$. Use (9), with $R'\ll t_0/s^2$ because $t_0/s^2\to\infty$. Since $m\asymp N$, we have $t_0\ll n^{7/12}/\sqrt q$. The equal-center term is
$$
\ll (Xs)^{5/4}\sqrt{qL}\,\frac{t_0}{s^2n}
\ll X^{5/4} n^{-5/12} L^{1/2}s^{-3/4}=o(1)
$$
by $\eta^{3/2}/r\ll(Xs)^{5/4}/n$ from (7). The other term is
$$
\ll (Xs)^{3/4}\sqrt{qL}\,L^4 n^{-1/3}
\ll n^{-1/20}L^6=o(1)
$$
by (5). This proves (10)'s uniform conclusion.

## 5. Completing the proof

Finally take $Y'=Y_0$, $s=16$ in the unrestricted extraction. Here $Xs C_*/n\ll Xn^{-1/3}=o(1)$, so (7) holds. Now $m\asymp N$, and at each center the sites of $P$ on circles containing more than $t$ sites of $P$ each are a subset of those counted for $Y_0$ at (10). Their number is uniformly $o(m)$. Thus the [pinned frame estimate](pinning.md) applies, using the displacement bound, (5), (7) and (10) on this single extraction. It gives the final contradiction, proving (1).

Every nonrare distance contributes more than $n$ edges. At $J=\lfloor n^{1/15}/\log n\rfloor$ we have $H=O(n^{1/15})$; the last two terms of (1) after division by $n$ are $O(1)$ and $O(n^{-1/75}L^{1/5})$. This proves the short-prefix claim. For general $J\ge2$, dividing (1) by $Jn$ bounds the nonrare fraction by a constant times
$$
J^{-1}+
\left(JL^5/n^{1/3}\right)^{1/4}+
\left(JL^5/n^{1/3}\right)^{3/10}.
$$
Here $\log(2J)\ll L$ since $J\le\binom n2$. This proves the growing-prefix assertion. For (2) we may assume at most $n/128$ rare distances, as otherwise it is immediate. Take $J=\lfloor c n^{1/3}/L^5\rfloor$ with sufficiently small fixed $c>0$. This prefix exists eventually since $d'$ positive distances allow at most $2(d')^2+2$ points by fixing two centers. The displayed fraction is then smaller than $1/2$ for large $n$, proving (2).

**Reproduction.** Run `python3 verify.py` and `python3 ellipse-check.py` without optimization. The diagnostics check ellipse coincidences, finite dyadic pinning examples, simultaneous class trimming with a rotation-center exception, the two moment counts, and exact powers and logarithms. They are not a formal proof of the arguments or of the cited results.
