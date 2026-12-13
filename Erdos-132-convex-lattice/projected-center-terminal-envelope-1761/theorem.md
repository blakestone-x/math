# A lower envelope for unions of partial isometric copies

Let $n\to\infty$ and let $P$ consist of $m=n^{1+o(1)}$ distinct planar points, $m\le n$, with at most $n$ distances including zero. Fix $0<A<1$, $G\ge0$ and $\beta>0$. Write $P_v(G)$ for the sites on positive-radius circles about $v$ containing more than $n^G$ sites of $P$ each. Assume
$$
\begin{gathered}
\max_{u\ne0}\#\{p\in P:p+u\in P\}\le m n^{-\beta},\\
0<d\le1,\qquad d=n^{-o(1)},\qquad \sup_{v\in\mathbb R^2}|P_v(G)|=o(dm).
\end{gathered}
\tag{1}
$$

**Theorem.** Suppose $r=n^{A+o(1)}$ distinct direct Euclidean isometries $h_i$ have sets $D_i\subseteq h_i(P)$ of total size at least $drm$. Then
$$
\liminf_{n\to\infty}\log_n\frac{|\bigcup_i D_i|}{m}
\ \ge\ \max\left(0,\min\left(A-G,\ \frac{3A-1}{8},\ \frac{11A-4}{26}\right)\right).
\tag{2}
$$

There is no order or owner assumption on the frames. As usual the limit may be along any sequence satisfying the hypotheses. This is a statement about images of planar sets; it does not by itself give a rare-distance exponent.

**Mechanism.** We use the freezing and unmarked argument of [1752](https://github.com/blakestone-x/math/blob/3c5ccb8e7d91c9d4f63826524d9df4c7879f3fbf/Erdos-132-convex-lattice/terminal-rich-shell-class-overlaps-1752/theorem.md). The new step is to project the marked rows back to $P$. One common center then works for a large subcollection. Either each of its normalized images is taken by few frames, or the images take few distinct values. In the latter case the number of further pins is chosen from the shell occupancy, not fixed in advance.

## 1. Freezing and unmarked incidences

The lower bound zero follows from the average set size. If (2) fails we may therefore pass to a subsequence on which the union has size at most $mn^{E+o(1)}$ for a fixed $E\ge0$ with
$$
A-E>G,\qquad 3A>1+8E,\qquad 11A>4+26E .
$$
Put $\Lambda=A-2E$. Choose a fixed threshold power $T$ such that
$$
A/2<T<\Lambda,\qquad 3T>1+2E,\qquad 11T>4+4E.
\tag{3}
$$
Indeed $8E<3A-1<2A$ since $A<1$, and $3\Lambda>1+2E$, $11\Lambda>4+4E$. Define
$$
B=A-T=\Lambda-T+2E<\Lambda
$$
since $2E<A/2<T$.

A label $(w,v)$ specifies the class of all $i$ with $h_i(v)=w$. Freeze the labels whose classes have size greater than $n^T$. Different such classes have at most one index in common, since two different direct isometries cannot agree at two points. Their total membership is at most $2r$ for large $n$ by $A<2T$: if the membership sum is $M$ and there are $k$ classes, Cauchy–Schwarz gives $M^2/r\le M+k^2$, where $k\le M/n^T$. In particular
$$
k\le n^{B+o(1)}.
\tag{4}
$$

For each membership discard $\{w\}\cup h_i(P_v(G))$ from that index's set at total cost $o(drm)$. Mark an incidence $(i,y)$ if for some frozen class $(w,v)$ containing $i$, the circle about $v$ through $h_i^{-1}(y)$ contains more than $n^T$ points of $P$. It then contains at most $n^G$. All incidence assignments below are made after these deletions.

Here is the pin estimate and unmarked argument we use from [1752 §2](../terminal-rich-shell-class-overlaps-1752/theorem.md#2-unmarked-incidences-and-repeated-pinning). Any family of $n^{A+o(1)}$ of these frames and subsets of the corresponding sets, still of relative density $n^{-o(1)}$, can be restricted by $l$ successive pins for any fixed integer $l\ge0$. It retains density $n^{-o(1)}$ relative to the retained frames and $m$, while its new union and frame count satisfy
$$
U=E/2^l,\qquad
 |\text{union}|\le mn^{U+o(1)},\qquad
 f\ge n^{\Lambda+2U-o(1)}.
\tag{5}
$$
Each pin keeps a common normalized point at that step, loses at most the current union power in the frame-count exponent and halves the union power, up to $o(1)$. This uses only the bounded distance list and [Guth–Katz, Proposition 2.2](https://arxiv.org/pdf/1011.4105v3#page=5). The hypotheses $m=n^{1+o(1)}$ and $r\le n^2$ hold here. A zero pin count means no change.

If the unmarked incidences have mass at least $drm/4$, apply (5) to them with $l\ge1$ and $2U<\beta/2$. The first pin caps all inverse classes by $n^T$: a pin in a frozen class differs from $w$ and has distinct preimages on one unmarked circle about $v$. Other classes were already small. The elementary motion count of 1752 §2 using (1) gives
$$
n^{-2U-o(1)}\ll n^T/f+n^{-\beta/2},
$$
impossible since $T<\Lambda$. This argument uses neither the former marked-case inequalities nor a lower bound of $4/9$ on $T$. It also treats $G\le T$, when nothing is marked.

## 2. One common center by projecting the rows

There remain at least $drm/2$ marked incidences. Assign each to **one** witnessing frozen label. Keep a dyadic layer of the witnessing circle occupancy, in an interval $[H,2H)$, of mass $rm n^{-o(1)}$. There are $O(\log n)$ layers. Pass to a subsequence on which $H=n^{\tau+o(1)}$, so $T\le\tau\le G$.

For each membership $\lambda=(i,w,v)$ let $C_\lambda\subseteq P$ be the **preimages** under $h_i$ of its assigned points in this layer. The total size is $rm n^{-o(1)}$ and there are at most $2r$ rows. Cauchy–Schwarz on $P$ gives
$$
\sum_{\lambda,\mu}|C_\lambda\cap C_\mu|
 \ \ge\ \frac{(\sum_\lambda |C_\lambda|)^2}{m}
 \ \ge\ r^2m n^{-o(1)}.
$$
Fix one row $\mu$ such that replacing every $C_\lambda$ by $C_\lambda\cap C_\mu$ still leaves total size $rm n^{-o(1)}$. Let $u$ be the true center of $\mu$. Every retained preimage is now on one of the circles about $u$ of occupancy $[H,2H)$, with radii in a common list $\mathcal R$ of at most $m/H$ positive values.

Split these restricted rows by $v\ne u$ or $v=u$. Keep the larger mass, and, for each index, unite its remaining preimages and apply its own $h_i$ to them. The total mass is unchanged by this union at a given index because the original assignment of each incidence was unique. There are $n^{A+o(1)}$ nonempty frames by the mass bound, with relative density $n^{-o(1)}$. Every retained image of index $i$ lies on a circle centered at $z_i=h_i(u)$ with radius in $\mathcal R$. We have the following dichotomy, preserved under every further restriction:
* **Low multiplicity ($v\ne u$):** any one $z$ occurs as $z_i$ at most $k$ times. Indeed for any frozen label in use the equations $h_i(v)=w$, $h_i(u)=z$ determine at most one direct frame because $u\ne v$.
* **Few centers ($v=u$):** at most $k$ different $z_i$ occur, because each is a $w$ of a frozen label.

There is no assumption that the largest class originally came from the chosen true center $u$.

## 3. Incidence inputs

Use [1752, equation (6)](../terminal-rich-shell-class-overlaps-1752/theorem.md#3-marked-incidences-and-the-number-of-true-centers), the weighted form of [Sharir–Zahl, Theorem 1.3 and Definition 3.1](https://arxiv.org/pdf/1604.07877v1#page=13). For $p$ distinct points and positive-radius circles with total integer weight $W\le n^3$ and maximum weight $R$, the weighted incidence bound is
$$
O_\varepsilon\!\left(
p^{2/3}W^{2/3}R^{1/3}
+n^{3\varepsilon}p^{6/11}W^{9/11}R^{2/11}
+pR+W\right).
\tag{6}
$$
The family of all circles has dimension three and fixed complexity. Coincidences are combined in the weights before counting, so distinct curves have no common component. We also use the uniform $O((pb)^{2/3}+p+b)$ bound for $p$ distinct points and $b$ distinct circles of one positive radius, as in [1703 §6, (20)](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf). The constant there does not depend on the radius by scaling. Fix $\varepsilon>0$ with $33\varepsilon<11T-4-4E$.

## 4. Low multiplicity: count directly on the union

In this case apply (5) to the family from §2 with $l$ large enough that
$$
2U+33\varepsilon<11T-4-4E.
$$
After a subsequence the number of retained frames is $f=n^{a+o(1)}$ with $a\ge\Lambda+2U$. Count on their normalized union of at most $mn^{U+o(1)}$ points. Use all the circles at each $z_i$ of radii in $\mathcal R$, with multiplicity over the retained indices. Their total weight is at most $fm/H\le n^{a+1-\tau+o(1)}$, and the largest weight is at most $k\le n^{B+o(1)}$. The incidence count is at least $fm n^{-o(1)}$ by (5) and the preserved radius property.

The four powers in (6) relative to this lower bound, with the first difference multiplied by 3 and the second by 11, are bounded by
$$
\begin{aligned}
1+2U-a-2\tau+B&\le 1+2E-3T,\\
4+6U-2a-9\tau+2B+33\varepsilon
 &\le 4+2U+4E-11T+33\varepsilon,\\
U+B-a&\le B-\Lambda-U,\qquad -\tau<0 .
\end{aligned}
$$
All are strictly negative. This excludes the low-multiplicity case.

## 5. Few centers: choose the pin count from the shell occupancy

Choose $l\ge0$ in (5) so that
$$
\tau<\Lambda+U,\qquad
7U-9(\tau-T)\le 5E/2 .
\tag{7}
$$
If $E=0$, take $l=0$ since $\tau\le G<A-E=\Lambda$. If $E>0$ and $\tau<\Lambda$, take $l=2$. Otherwise $\Lambda\le\tau\le G<\Lambda+E$; choose the **smallest** $l\ge0$ with $U\le2(\tau-T)$, possible as $\tau\ge\Lambda>T$. If $l=0$, then $U=E>\tau-\Lambda$; if $l>0$, minimality gives $U>\tau-T>\tau-\Lambda$. For the second inequality use $\tau-T\ge U/2$ and $U\le E$. Thus (7) always holds. Only the limiting occupancy is used for this fixed choice on the subsequence.

After these pins dyadically restrict by the number of indices at each current normalized center $z_i$, keeping an incidence mass fraction $n^{-o(1)}$. This is possible with $O(\log n)$ bins. Since density before this split is $n^{-o(1)}$, the retained frame count is still $f=n^{a+o(1)}$, $a\ge\Lambda+2U$, on a further subsequence. Denote the common multiplicity scale by $n^{c+o(1)}$. Whole bins of centers are kept, so $n^{a-c+o(1)}$ centers occur and $a-c\le B$. Empty sets may be kept with their indices. The sum of ordered intersections of the retained image sets is at least
$$
f^2m n^{-U-o(1)}
\tag{8}
$$
by Cauchy–Schwarz on their union.

**Same center.** At fixed $z$ and normalized point $y$ in the image sets one has $y\ne z$. The inverse images of $y$ at indices with $z_i=z$ are distinct, since these inverses already agree at $z$. They lie on a single circle at $u$ of occupancy below $2H$. The equal-center part of (8) is therefore at most $2H f m$, negligible since $\tau<\Lambda+U\le a-U$.

**Opposite centers.** For each pair $i,j$ with $z_i\ne z_j$, pull the second list of circles back by $h_i^{-1}$. A common image yields a point of $P$ on a circle of radius in $\mathcal R$ centered at $b=h_i^{-1}(z_j)\ne u$. This map from common images is injective at each index pair. Total circle weight is at most $f^2 m/H\le n^{2a+1-\tau+o(1)}\le n^3$ eventually since $a\le A<1$.

For a fixed $b\ne u$, the ordered center pair $z_i,z_j$ must satisfy $|z_i-z_j|=|b-u|$. The equal-radius estimate on $n^{a-c+o(1)}$ distinct centers gives at most $n^{4(a-c)/3+o(1)}$ such ordered pairs. The pair fixes $i$ uniquely if it exists, since $h_i$ sends $u,b$ to $z_i,z_j$ respectively. There are at most $n^{c+o(1)}$ choices of $j$. Every prescribed radius appears at most once for that index pair. Hence the largest circle weight is at most
$$
n^{a+(a-c)/3+o(1)}\le n^{a+B/3+o(1)}.
$$

Apply (6) at the $m$ points of $P$. Relative to (8), the four upper powers with the first multiplied by 3 and second by 11 are
$$
\begin{aligned}
1+3U-a-2\tau+B/3
&\le 1+U-\Lambda-2\tau+B/3
 \le 1+5E/3-3T,\\
4+11U-2a-9\tau+2B/3+33\varepsilon
&\le 4+7U-2\Lambda-9\tau+2B/3+33\varepsilon\\
&\le 4+23E/6-11T+33\varepsilon,\\
U-a+B/3&\le -\Lambda-U+B/3,\qquad U-\tau\le E-T .
\end{aligned}
$$
Here $B=\Lambda-T+2E$, $\Lambda>T$, $\tau\ge T$, and we used (7). All powers are strictly negative by (3), the choice of $\varepsilon$, and $B<\Lambda$. This excludes the remaining case and proves (2).

**Replay.** Run `python3 -B verify.py` with assertions enabled. The rational checks and finite row experiments are diagnostics, not a formal verification or a claim of priority.
