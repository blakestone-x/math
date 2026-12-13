# An isometric-union bound from a center-pair telescope

Let $P$ consist of $m=n^{1+o(1)}$ distinct planar points, $m\le n$, as $n\to\infty$. Suppose at most $n$ distinct distances occur in $P$, including zero. For fixed $0<A<1$, take $r=n^{A+o(1)}$ distinct direct Euclidean isometries $h_i$ and sets $D_i\subseteq h_i(P)$ such that
$$
\sum_i |D_i|\ge d r m,\qquad 0<d\le1,\qquad d=n^{-o(1)}.
$$
For $u$ anywhere in the plane let $P_u(G)$ consist of points of $P$ on positive-radius circles centered at $u$ containing more than $n^G$ points of $P$ each.

**Theorem.** Assume, for fixed $G\ge0$ and $\beta>0$,
$$
\sup_{u\in\mathbb R^2}|P_u(G)|=o(dm),\qquad
\max_{v\ne0}|\{x\in P:x+v\in P\}|\le m n^{-\beta}.
\tag{1}
$$
Then
$$
\liminf\log_n\frac{|\bigcup_i D_i|}{m}
\ \ge\ \max\left(0,\min\left(A-G,\ \frac A4,\
 \frac{A-4/11}{2},\ \frac{6A-2}{15}\right)\right).
\tag{2}
$$
The assertion requires neither an order on $P$ nor any designated anchor. It is independent of any application to rare distances.

The [earlier projected-center estimate, 1761](../projected-center-terminal-envelope-1761/theorem.md) controlled the number of normalized centers or their multiplicity. Here we need neither upper bound after projection. If coincidences at the next pin would be expensive, the **current** centers have high enough multiplicity for a two-parameter incidence argument between each pair of centers. Otherwise pin again. When the union is sufficiently small, trim the high-multiplicity **distances between centers** instead.

## 1. An expansion lemma on one system of circles

Suppose
$$
\big|\bigcup_i D_i\big|\le mn^{E+o(1)},\qquad E\ge0,\qquad
\Lambda=A-2E .
$$
We first work with the following alternative to (1). Suppose there is a common point $u$ in the input plane and a list $\mathcal R$ of positive radii, with every preimage $h_i^{-1}(D_i)$ on these circles about $u$. Each listed circle contains between $H$ and $2H$ sites of $P$, where $H=n^{\tau+o(1)}$. The center, radii and shell size may vary with $n$; $\tau$ is a limiting exponent. In particular $k=|\mathcal R|\le m/H$. Write $z_i=h_i(u)$. Every $D_i$ is on circles of radii in $\mathcal R$ about its own $z_i$.

**Radial lemma.** Under these alternative hypotheses, the following strict conditions are impossible together:
$$
\tau<\Lambda+E,\qquad
3\Lambda>1+\tfrac32 E,\qquad
\Lambda+2\tau>1,\qquad
2\Lambda+9\tau>4,\qquad \tau>E .
\tag{3}
$$
This lemma uses only the common radial description and the standing site, distance-list, frame and density assumptions, not (1).

### 1.1 Stages and the invariant

At any fixed integer stage $l\ge0$ write $U=E/2^l$. Our current family has $f=n^{a+o(1)}$ frames, with possibly restricted sets still denoted $D_i$, and
$$
a\ge\Lambda+2U,\qquad
\sum_i|D_i|\ge fm n^{-o(1)},\qquad
\big|\bigcup_iD_i\big|\le mn^{U+o(1)}.
\tag{4}
$$
At stage zero this is the hypothesis. Split current normalized centers by dyadic multiplicity (number of frames with that center), and keep all indices in a bin carrying a fraction $\gg1/\log n$ of the mass. This preserves (4), since each set has size at most $m$. Pass to subsequences for the count and multiplicity exponents as needed. Each occurring center now has $n^{c+o(1)}$ frames, uniformly, and the number of distinct centers is $Z=n^{a-c+o(1)}$. We always retain whole bins before making any further restriction.

We maintain
$$
\min(c,\tau)<\Lambda+U.
\tag{5}
$$
Initially this follows from (3). The sum of ordered overlaps, by Cauchy–Schwarz on the union, is at least
$$
\sum_{i,j}|D_i\cap D_j|\ge f^2 m n^{-U-o(1)}.
\tag{6}
$$
Those with $z_i=z_j$ contribute at most $fm n^{\min(c,\tau)+o(1)}$. Indeed at any fixed center $z$ and image $y\ne z$, the inverse images of $y$ are distinct among the frames at $z$: their inverses already agree at $z$ and cannot agree at two different points. The preimages lie on the same listed circle, so there are at most $2H$, and trivially at most the number of frames at $z$. No image at its own center occurs, by positivity of the radii. By (4)–(5) this same-center contribution is negligible.

### 1.2 When another pin could spoil (5)

Suppose
$$
\min(c,\tau)\ge\Lambda+U/2 .
\tag{7}
$$
Fix an ordered pair of different normalized centers $z,z'$. For each index $i$ at $z$ put $b_i=h_i^{-1}(z')$. These points are **distinct** since the inverses already agree at $z$, and they all lie on the circle of center $u$ and positive radius $|z-z'|$. If $j$ is at $z'$, each common image in $D_i\cap D_j$ gives an input point in $P$ on a circle of center $b_i$ and radius in $\mathcal R$, injectively for fixed $i,j$.

For the fixed center pair we have at most $n^{c+o(1)} k$ distinct circles. Any two points of $P$ lie on at most two of them: the center must lie on their perpendicular bisector, which meets the fixed circle of possible centers in at most two points, and a center fixes the radius. Two distinct circles meet at most twice. Consequently the incidence count between $m$ points and $b$ such circles is
$$
O\big((mb)^{2/3}+m+b\big)
\tag{8}
$$
uniformly in $u,z,z'$ and the list. This is the two-intersection argument of [1703, §6, (20)](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf), not an assumption that the circles have equal radii. Indeed joining cyclically consecutive incident points, deleting one arc per nonempty circle, gives at least $I-b$ edges of multiplicity at most two. Keeping one copy of each edge gives a simple graph of crossing number $O(b^2)$ by the pairwise intersection bound (separate arcs locally at vertices and perturb multiple crossings). The crossing lemma then gives (8), allowing $O(m)$ edges directly. All circles are nondegenerate and there is no shared component.

Multiply (8) by $n^{c+o(1)}$ for the possible $j$ and by at most $Z^2$ ordered center pairs. Since $b\le n^{c+1-\tau+o(1)}$, the three upper powers relative to (6), multiplying the first difference by three, are
$$
1+3U-c-2\tau,\qquad U-c,\qquad U-\tau .
$$
The first is at most $1+\tfrac32 U-3\Lambda<0$ by (7) and (3). The second is at most $U/2-\Lambda<0$ since $3\Lambda>1+\tfrac32 E$; the third is negative by (3). This contradicts (6). Thus (7) cannot hold.

If a further stage is needed, use [the pin estimate, 1752 §2](../terminal-rich-shell-class-overlaps-1752/theorem.md#2-unmarked-incidences-and-repeated-pinning), equivalently [1731 (3)](../three-dimensional-two-pin-motion-1731/theorem.md#1-pinning). For the family in (4) it retains at least $f n^{-U-o(1)}$ frames, preserving density $n^{-o(1)}$ relative to the new count times $m$, and gives a union of size at most $mn^{U/2+o(1)}$. This uses the distance list of size at most $n$, $n/m=n^{o(1)}$, and $f\le n^2$; it needs no owner, order or inverse-class cap. Hence the new frame exponent is at least $\Lambda+U$, as required by (4) for the next stage. No center acquires indices, and $u,\mathcal R,H$ are unchanged. Since (7) fails, the next $c'$ obeys $\min(c',\tau)\le\min(c,\tau)<\Lambda+U/2$. This propagates (5). All these restrictions preserve the radial description.

### 1.3 Terminal stage: remove overrepresented center distances

Fix a sufficiently small $\delta>0$, a sufficiently small $\varepsilon>0$, and a finite stage $l$ sufficiently large that
$$
\begin{aligned}
&1-\Lambda-2\tau+2U+\delta<0,\\
&4-2\Lambda-9\tau+9U+2\delta+33\varepsilon<0,\\
&\delta<\Lambda,\qquad U<\tau .
\end{aligned}
\tag{9}
$$
They exist by (3), including when $E=0$. Use §§1.1–1.2 up to this stage, with the final binning as in §1.1. Only finitely many pins, subsequences and dyadic mass losses occur, depending on the fixed exponents.

Let $N(t)$ count ordered pairs of distinct normalized centers at distance $t>0$. By [Guth–Katz, Proposition 2.2](https://arxiv.org/pdf/1011.4105v3#page=5),
$$
\sum_{t>0}N(t)^2\ll Z^3\log(2Z)
$$
with a trivial assertion for one center. Discard ordered center pairs at distances with $N(t)>Z n^{U+\delta}$. Their count is at most $Z^2 n^{-U-\delta+o(1)}$. Each discarded pair contributes at most $m n^{2c+o(1)}$ overlaps; this is why we took a common multiplicity bin. In total their contribution is negligible in (6).

For the remaining index pairs with $z_i\ne z_j$, take the $k$ circles of radii in $\mathcal R$ centered at $b_{ij}=h_i^{-1}(z_j)$. Again a common image gives an incidence with $P$. Combine coincident circles, using their multiplicities as weights. The total weight is at most
$$
W=f^2 k\le n^{2a+1-\tau+o(1)}\le n^3
$$
eventually, since $a\le A<1$. For a fixed center $b\ne u$, only ordered center pairs at distance $|b-u|$ contribute. There are at most $Z n^{U+\delta}$ such remaining pairs. Each determines at most one $i$ since $h_i$ sends $u,b$ to the specified two distinct centers. Each then allows at most $n^{c+o(1)}$ choices for $j$, each with the given radius at most once. Thus the maximum weight is bounded by
$$
R=n^{a+U+\delta+o(1)}.
$$

Apply the weighted circle bound of [1761 (6)](../projected-center-terminal-envelope-1761/theorem.md#3-incidence-inputs), from [Sharir–Zahl, Theorem 1.3 and Definition 3.1](https://arxiv.org/pdf/1604.07877v1#page=13). We have positive-radius circles in the three-dimensional family, distinct after combining and therefore with no common component. Their incidence count with $P$, including weights, is at most a constant depending on $\varepsilon$ times
$$
m^{2/3}W^{2/3}R^{1/3}
+n^{3\varepsilon}m^{6/11}W^{9/11}R^{2/11}
+mR+W.
$$
The four upper powers relative to (6), multiplying the first by three and the second by eleven, are
$$
\begin{aligned}
1-a-2\tau+4U+\delta
  &\le1-\Lambda-2\tau+2U+\delta,\\
4-2a-9\tau+13U+2\delta+33\varepsilon
  &\le4-2\Lambda-9\tau+9U+2\delta+33\varepsilon,\\
2U+\delta-a&\le\delta-\Lambda,\qquad U-\tau .
\end{aligned}
$$
They are all negative by (9). This excludes the final stage, completing the radial lemma.

## 2. From arbitrary frames to one radial list

Return to (1). The zero lower bound in (2) follows by the average set size. If (2) fails we may pass to a sequence with union of size at most $mn^{E+o(1)}$ for fixed $E\ge0$ satisfying
$$
A-E>G,\qquad E<A/4,\qquad
\Lambda=A-2E>4/11,\qquad
3\Lambda>1+\tfrac32 E .
$$
Choose $T$ slightly below $\Lambda$ with
$$
A/2<T<\Lambda,\qquad T>E,\qquad
\Lambda+2T>1,\qquad 2\Lambda+9T>4.
\tag{10}
$$
This is possible by the strict assumptions.

For clarity we recall the freezing and unmarked steps of [1761 §1](../projected-center-terminal-envelope-1761/theorem.md#1-freezing-and-unmarked-incidences). Freeze each label $(w,v)$ for which more than $n^T$ frames send $v$ to $w$. Distinct such classes intersect in at most one frame, so their total membership is at most $2r$ eventually: if the total is $I$, there are at most $I/n^T$ classes, and $I^2/r\le I+(I/n^T)^2$ with $r=o(n^{2T})$. There are finitely many labels because the images of two distinct direct isometries can agree on at most one input point. For each membership delete $\{w\}\cup h_i(P_v(G))$ from its frame's set. This costs $o(drm)$ in total. Mark a remaining incidence $(i,y)$ when some frozen class containing $i$ has more than $n^T$ points of $P$ on the circle about $v$ through $h_i^{-1}(y)$.

If unmarked incidences have mass at least $drm/4$, keep them and apply the pin estimate a fixed positive number $l$ of times with $2U<\beta/2$ for $U=E/2^l$. The first pin caps all frozen classes by $n^T$: the preimages of the pinned point are distinct within the class (the pin is not $w$) and lie on a single unmarked circle. Other classes were already small. Later restrictions preserve the cap. The resulting count is $f\ge n^{\Lambda+2U-o(1)}$, the density is $n^{-o(1)}$ and the union has size at most $mn^{U+o(1)}$. The elementary motion estimate of [1752 §2](../terminal-rich-shell-class-overlaps-1752/theorem.md#2-unmarked-incidences-and-repeated-pinning) using (1) gives
$$
n^{-2U-o(1)}\ll n^T/f+n^{-\beta/2},
$$
impossible since $T<\Lambda$. This use does not invoke that paper's separate marked-case hypotheses.

At least $drm/2$ marked incidences therefore remain. Assign each to **one** witnessing label. Keep a dyadic occupancy layer $[H,2H)$ of the witnessing circles with mass $rm n^{-o(1)}$. There are only $O(\log n)$ layers. Pass to a subsequence with $H=n^{\tau+o(1)}$; then $T\le\tau\le G$ since the heavier sites were removed from each associated frame. If $G<T$ there are no marked incidences to start with.

For each membership let $C_j\subseteq P$ be the preimages of its assigned layer incidences. These rows number at most $2r$ and have total size $rm n^{-o(1)}$. Cauchy–Schwarz on $P$ gives
$$
\sum_{j,k}|C_j\cap C_k|\ge(\sum_j |C_j|)^2/m\ge r^2m n^{-o(1)} .
$$
Fix one row $C_k$ for which replacing each $C_j$ by $C_j\cap C_k$ preserves mass at least $rm n^{-o(1)}$. Now unite the restricted rows separately for each frame and apply its own $h_i$ to obtain restricted image sets. Their total mass is preserved, since the assignment within a frame was disjoint. All retained preimages belong to $C_k$, hence to one common system of circles of occupancies $[H,2H)$ about the input center $u$ of this row. The count $r$ can include empty sets or those can be removed since the mass bound retains $n^{A+o(1)}$ nonempty sets.

We have reached the radial lemma. Its conditions (3) hold by $\tau\ge T$, (10), the inequality for $3\Lambda$, and $\tau\le G<A-E=\Lambda+E$. The contradiction proves (2).

**Checks.** Run `python3 -B verify.py` with assertions enabled for finite incidence accounting and an exact power ledger. No priority, external review or formal verification claim is intended.
