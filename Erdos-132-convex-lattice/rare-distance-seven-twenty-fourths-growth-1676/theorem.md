# Co-occurring normalized pairs and a seven-twenty-fourths rare-distance bound

For $n$ distinct points $A$ in the Euclidean plane, a positive distance is **rare** when it occurs on at most $n$ unordered pairs. Let $F_J$ be the graph of pairs at the $J$ largest distinct distances when they exist. Write $H=J\log(2J)$.

**Theorem.** Suppose at most $n/128$ distances are rare. For every $J\ge2$ with $F_J$ defined,
$$
e(F_J)\ll n+n^{89/96}H^{5/4}.
\tag{1}
$$
In particular, for $J\to\infty$ with $J=o(n^{7/24}/(\log n)^5)$ all but $o(J)$ of the $J$ largest distances are rare. At most $O(1)$ of the $\lfloor n^{7/120}/\log n\rfloor$ largest distances are nonrare.

**Corollary.** Without any hypothesis on the distances, every set of $n$ distinct points in the plane has
$$
\Omega\left(n^{7/24}/(\log n)^5\right)
\tag{2}
$$
rare distances.

The constants here are not evaluated. For existing explicit cutoffs see [batch 1656](../evaluated-quarter-power-rare-distances-1656/theorem.md) and its references. This is not a solution for all finite sizes, a formal verification, external review or a priority claim.

## 1. What changes

The [two-branch proof of batch 1670](../rare-distance-two-sevenths-growth-1670/theorem.md) already excludes a large concentration on the exceptional concentric shells at the power $7/24$. Its remaining bound used $2/7$ for the other sites. We use two additional ideas in the latter part:

* A separate concentration test at **every** center allows each frame to discard sites on the moderately rich circles about a bounded number of centers specific to it. A given frame need not be good simultaneously at every center. The sum of the exceptional site counts over centers, together with class sizes, pays for the rest.
* For normalized sets $D_i$, the number of common points is not the only useful statistic. Every pair of points occurring together in some $D_i$ realizes one of only $O(n)$ distances. Applying distance energy to the normalized **union** gives a lower bound on the **second moment** of $|D_i\cap D_k|$. A dyadic overlap graph then permits the small-class contribution to be counted in both directions around a four-cycle.

See [the weighted calculation](weighted.md) for the full second-moment argument.

## 2. The prepared pool

Suppose along a sequence the ratio of the left side of (1) to the right tends to infinity. Put $D=e(F_J)/n$. Then
$$
D\to\infty,\qquad H^5/D^4=o(n^{7/24}).
\tag{3}
$$
There are at most $n$ distance values including zero by total rarity. Use [1670, §§2–5](../rare-distance-two-sevenths-growth-1670/theorem.md), at commit [8ae94615](https://github.com/blakestone-x/math/commit/8ae94615bef8fcdb7b06fdd3179ef55165a8ff81). We spell out the parameters for this application: those sections explicitly allow (3) for the preparation and their heavy-circle branch, and we do **not** use §6 at the new exponent.

A circle is heavy if it contains more than $C n^{2/3}$ original sites, with $C$ as in [batch 1664, radii §1](../rare-distance-thirteen-forty-eighths-growth-1664/radii.md); all such circles are concentric. The construction in 1670 §2 gives a pool $Y$ and $D/8\le d_0\ll H$ satisfying
$$
|Y|\gg nD/\sqrt{d_0 H},\qquad B\asymp H^2/d_0,\qquad
n^{1/24}=o(B),\quad B=o(n^{7/12}),\quad B=o(|Y|).
$$
Here $B$ bounds the undirected support-line violation degree. Indeed $D\ll H$, $H/D=o(n^{7/96})$ and $H=o(n^{7/24})$ by (3) and the hereditary bound. The loss of $O(n^{11/12})$ sites in constructing $Y$ is negligible since $7/96<1/12$. The lower bound on $B$ also uses $H/n^{1/20}\to\infty$ by [1640 (1)](../rare-distance-quarter-power-growth-1640/theorem.md). Any subsequence in the inherited order has $O(B)$ points per line and any displacement occurs on only $O(B)$ ordered pairs with index gap at least $2B+2$.

By the **structural conclusion of 1670 §5**, under (3) the sites of $Y$ lying on heavy circles have size $o(|Y|)$. Delete them to obtain $Y_0$. No circle contains more than $Cn^{2/3}$ sites of $Y_0$. Long-edge witnesses and ranks always refer to $A$, not to any of these restrictions.

We will apply the following consequences of [1670, §§3–4](../rare-distance-two-sevenths-growth-1670/theorem.md) to any fixed-positive-fraction subset $Y'\subseteq Y_0$ with **constant** packing parameter $s=16$. The order and violation bound persist on $Y'$. Consecutive groups are rebuilt there; the Hamming parameter $256\sqrt{s/B}$ is less than one eventually and $B=o(|Y'|)$. With bounded $s$, widths are $O(q\sqrt B)$, and the support condition needed at shape selection is $Xs=o(n^{1/3})$, which follows below with (3). No partner quota is needed. Thus there are $m\gg |Y'|$ owners $P\subseteq Y'$, $q=n/m$, satisfying
$$
q\ll \sqrt{d_0 H}/D,\qquad X=Bq^4\ll H^5/D^4=o(n^{7/24}),\qquad q\ll X^{1/5}.
\tag{4}
$$
For the last inequality, $q\ll H/D\ll H\ll B$. The argument in 1670 §4 chooses an oriented congruence class, yielding $r$ owners $i\in I\subseteq P$, direct isometries $h_i(x)=A_i(x-i)$, and $D_i\subseteq h_i(P)$ with
$$
\sum_{i\in I}|D_i|\gg rm,\qquad
|\bigcup_i D_i|\ll\min(Bq^3r,nq\sqrt B).
\tag{5}
$$
To check this use at the larger exponent, the three-rank support has size $O(Bq^3 m)$ and different shapes share $O(n^{2/3})$ records by the cited radius-order lemma (here the test set even has the improved circle cap). Hence the erased mass divided by $m^2$ is $O(\sqrt{Xn^{-1/3}})=o(1)$. The second support in (5) uses the first two ranks only after fixing the oriented shape. No other $2/7$-specific step is required.

## 3. A second circle test

Set $t=n^{29/48}$. For a planar center $v$ consider the subset of $Y_0$ on circles centered at $v$ with more than $t$ points of $Y_0$ each. We claim its size is $o(|Y_0|)$ **uniformly in $v$**. Otherwise, pass to a subsequence with a choice of center $v$ at each size carrying at least a fixed positive fraction. Take this subset as $Y'$ and apply (4)–(5). It is supported on at most $k=n/t=n^{19/48}$ concentric circles.

Each $D_i$ is supported on at most $k$ circles with common center $w_i=h_i(v)$. If $w_i\ne w_j$, each radius pair gives at most two intersections even for equal radii, so $|D_i\cap D_j|\le2k^2$. For a fixed value $w_i=w$, all those owners $i$ lie on the circle $|i-v|=|w|$, hence there are at most $R=O(n^{2/3})$ such owners (at most one for $w=0$). Allow $m$ common images for each ordered equal-center pair, including the diagonal. Different radii at a given center cannot intersect, but identical radii can give coincident circles.

Write $L_*=|\bigcup_i D_i|$. Cauchy–Schwarz yields
$$
r^2m^2\ll L_*\sum_{i,j}|D_i\cap D_j|
\ll L_* (rRm+r^2 k^2).
$$
Use **different** bounds for the same $L_*$ in the two terms: $Bq^3 r$ up to constants in the first, and $nq\sqrt B$ up to constants in the second. Thus
$$
1\ll Xn^{-1/3}+k^2 q\sqrt X/n
\ll Xn^{-1/3}+X^{7/10} n^{-5/24}.
$$
The respective net powers under (4) are $-1/24$ and $-1/240$, proving the uniform claim.

## 4. The residual configuration

Now take $Y'=Y_0$ and obtain (4)–(5) again. For every $v$ the sites $P_v$ of $P$ lying on circles about $v$ with more than $t$ sites of $P$ each form a subset of the corresponding exceptional sites for $Y_0$. Since $m\gg |Y_0|$, the preceding uniform conclusion gives $\sup_v |P_v|=o(m)$. The gap bound, cap $R=O(n^{2/3})$, (4), (5) and this concentration bound are exactly the simultaneous hypotheses of [the weighted overlap argument](weighted.md). Its contradiction proves (1).

Each nonrare distance contributes more than $n$ edges. Divide (1) by $n$ for the prefix assertions, using $(7/120)(5/4)=7/96$. For (2) assume total rarity at most $n/128$, since otherwise the conclusion is immediate. Take $J=\lfloor c n^{7/24}/(\log n)^5\rfloor$ with sufficiently small fixed $c>0$. The prefix exists for large $n$ since $t_0$ positive distances allow at most $2t_0^2+2$ points by fixing two centers. Dividing (1) by $Jn$ gives $o(1)+O(c^{1/4})$, so fewer than $J/2$ of this prefix's distances are nonrare eventually.

**Reproduction.** Run `python3 verify.py` without optimization. The exact diagnostics include graph reversal with repeated class sizes, trimming and co-occurrence counts, both support uses, and the five power and logarithm ledgers. They are not a formal verification of this proof or its cited inputs.
