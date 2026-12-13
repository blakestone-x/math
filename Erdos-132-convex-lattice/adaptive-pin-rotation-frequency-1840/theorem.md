# Frequency bounds for direct isometries without deleting anchors

We give a small-union obstruction for many direct planar isometries acting on a common set. The hypotheses concern displacements, concentric circles and rotation energy. All deletions are of **test incidences**, not of potential anchors. A first pin can impose a cap on every surviving class of maps agreeing at a point. A separate argument applies without this preliminary pin.

## 1. Inputs and statement

Let $n\to\infty$, $L=\log(2n)$, and let $P$ consist of $n/L\ll m\le n$ planar points determining at most $n$ distinct distances including zero. A power denotes an exponent up to $o(1)$, so a count of power $a$ is $n^{a+o(1)}$. Take subsequences for limits of bounded base-$n$ logarithms as needed. Assume:

1. Every fixed nonzero displacement occurs on at most $mn^{-\beta}$ ordered pairs of $P$, uniformly, with fixed $\beta>0$.
2. For $0<G<1$ let $P_v(G)$ consist of the sites on positive-radius circles about $v$ carrying more than $n^G$ sites of $P$ each. Uniformly in $v$, $|P_v(G)|=o(m/L^3)$.
3. A fixed subset $P^\sharp\subseteq P$ has complement $o(m/L^3)$. Let $F:[0,G]\to[0,\infty)$ be nondecreasing and $1$-Lipschitz. For every sequence of centers $u$, subsets $S\subseteq P^\sharp\setminus\{u\}$ and fixed $\tau\in[0,G]$ with at most $n^{\tau+o(1)}$ sites of $S$ per circle about $u$, assume
$$
 \sum_{Q\ {\rm about}\ u} r_S(Q)^2\le n^{2+F(\tau)+o(1)},
 \qquad r_S(Q)=|\{p\in S:Qp\in S\}|.
 \tag{1}
$$
These are rotations including the identity. One source of this hypothesis is [1835, (1)–(2)](https://github.com/blakestone-x/math/blob/555da9d691062e9887c2e9ea64b8e1f726c7610a/Erdos-132-convex-lattice/large-core-rotation-energy-1835/theorem.md) with $H=L^8$. Here only the stated energy hypothesis is needed.

A frame is an orientation-preserving Euclidean isometry $g_i$. All frames in a family are distinct. Each has a set of test images $D_i\subseteq g_i(P)$. Density for $f$ frames means $\sum_i |D_i|/(fm)$. A pencil consists of the frames sending a given point $v$ to a given $w$; neither need be a site.

For positive $A$, $E\ge0$ and a pencil exponent cap $C_0\ge0$, put $\Lambda=A-2E$. Use the following guards, with some fixed $T$:
$$
\begin{gathered}
 0<A<1,\qquad A/2<T<\Lambda,\qquad E<T,\qquad \Lambda+2T>1,\\
 C_0+F(G)<2(A-E),\qquad F(G)<2\Lambda,\\
 2\Lambda+2\tau-F(\tau)>1+2E
 \quad\text{for all }\tau\in[T,G]\text{ with }F(\tau)\ge\Lambda.
\end{gathered}
\tag{2}
$$
The last guard is vacuous if there are no such $\tau$.

**Theorem.** Take fixed $h\ge0$ and $Q_0$ with
$$
 Q_0\ge F(G),\qquad Q_0>\max(1/3,3h/2),\qquad
 Q_0+5h/2<\min(1,2G).
 \tag{3}
$$
Suppose $r_0=n^{\rho+o(1)}$ frames have density $\gg L^{-2}$ and relative union size
$$
 \eta=\max(1,|\bigcup_i D_i|/m)=n^{e+o(1)},\qquad 0\le e\le h.
$$
Then
$$
 \rho-\tfrac52 e\le Q_0 .
 \tag{4}
$$
Also for every fixed $\kappa$ such that (2) holds at $A=\kappa$, $E=h/2$, $C_0=G$,
$$
 \rho-e<\kappa .
 \tag{5}
$$

We use [1809](../rare-distance-beyond-square-root-manuscript-1809/beyond-square-root.pdf), [pinned source](https://github.com/blakestone-x/math/blob/b67f8e775f611e5686ab1f57890fa9df47b75574/Erdos-132-convex-lattice/rare-distance-beyond-square-root-manuscript-1809/beyond-square-root.tex), specifically its elementary crossing bound (10) and one-pin Lemma 7, and the [common-image pencil lemma, 1837](../common-image-pencil-obstruction-1837/theorem.md) (theorem SHA-256 `6e954fb6b339808cbaa00cb61dfa9774b6f653edac7c8e312bbce2533e9dce9a`). The shell projection builds on 1809 §8. We prove the modified intermediate and terminal steps below; we do **not** invoke 1809 Lemma 8 outside its hypotheses.

## 2. Projection to one shell list

**Obstruction.** Under (2) there is no family of $r=n^{A+o(1)}$ frames of density $\gg L^{-3}$, with union size at most $mn^{E+o(1)}$, pencil sizes at most $n^{C_0+o(1)}$ uniformly, and $D_i\subseteq g_i(P^\sharp)$.

Recall the one-pin operation of 1809 Lemma 7. For $f\le n^2$ frames with density at least $d=n^{-o(1)}$ and union at most $mn^{U+o(1)}$, it restricts to at least $f n^{-U-o(1)}$ frames and subsets of their tests containing a common point. The resulting density is $\gg d/L$ and union size at most $mn^{U/2+o(1)}$. It suffices to keep the reduction in count and union at each step; subsequent deletions need not retain an earlier pin. The maps themselves never change.

**Large pencils.** In the proposed obstruction family freeze all pencils with more than $n^T$ frames. There are finitely many: two distinct direct isometries agree at most at one point. Two different pencils share at most one frame. With $I$ memberships and $p$ frozen pencils, counting pairs of pencils through each frame gives
$$
 I^2/r\le I+p^2,\qquad p\le I/n^T,\qquad I\le 2r
$$
eventually, since $A<2T$. For each membership $g_i(v)=w$ delete $\{w\}\cup g_i(P_v(G))$ from $D_i$. The loss, even counting overlaps repeatedly, is $o(rm/L^3)$. Call a remaining incidence $(i,y)$ marked if for at least one frozen membership of $i$, the circle about its input $v$ through $g_i^{-1}(y)$ carries more than $n^T$ sites of $P$. The radius is positive and occupancy is at most $n^G$.

**Unmarked option.** Suppose unmarked mass is $\gg rm/L^3$ on a subsequence. Keep only unmarked incidences and pin once. In every frozen pencil the pin differs from $w$ and its preimages are distinct since the inverses agree at $w$. These preimages lie on one circle of occupancy at most $n^T$ by the unmarked condition. Thus after pinning every pencil has size at most $n^T$, including those originally small.

Apply a fixed total number $l\ge1$ of pins so $U=E/2^l$ satisfies $4U<\beta$. The count is at least $n^{\Lambda+2U-o(1)}$, using the total loss $E+E/2+\cdots+E/2^{l-1}=2E-2U$; density is still $n^{-o(1)}$. The pencil cap persists. By 1837 (2) some pencil has at least $n^{\Lambda-o(1)}$ frames, impossible since $T<\Lambda$.

**Marked option.** We therefore have marked mass $\gg rm/L^3$. If $T\ge G$ this is already impossible. Assign each marked incidence to one witnessing pencil membership, then choose a dyadic occupancy band $[H_1,2H_1)$ carrying mass at least $rm n^{-o(1)}$. On a subsequence $H_1=n^{\tau+o(1)}$ for $T\le\tau\le G$. For each membership take a row of its assigned input sites in this band, denoted $C_j$. There are at most $2r$ rows. Cauchy–Schwarz gives
$$
 \sum_{j,k}|C_j\cap C_k|\ge (\sum_j|C_j|)^2/m\ge r^2m n^{-o(1)} .
$$
Choose a row $C_k$ so intersecting all rows with it leaves total mass at least $rm n^{-o(1)}$. Unite each frame's surviving rows and take their images. These unions lose no mass by the original single assignment. Keep the nonempty frames, still $n^{A+o(1)}$ with density $n^{-o(1)}$. All input sites now lie in $S=C_k\subseteq P^\sharp$ on one list of at most $m/H_1$ positive-radius circles around the input point $u$ of that row. Each circle has at most $2H_1$ sites of $P$. Fix $S,u,\tau$ and the list for the remaining argument. All restrictions preserve these containment statements and the original cap $n^{C_0+o(1)}$ on pencil sizes.

## 3. Keeping the distinct-center overlap through successive pins

At stage $l\ge0$ of the marked option let $U=E/2^l$. Pass to a subsequence and write the current frame count as $f=n^{a+o(1)}$. We maintain
$$
 a\ge\Lambda+2U,\qquad
 \text{density}\ge n^{-o(1)},\qquad
 |\bigcup_i D_i|\le mn^{U+o(1)} .
 \tag{6}
$$
Initially $a=A$. Split the normalized centers $z_i=g_i(u)$ into dyadic classes by their number of frames. Keep the frames of a class carrying at least a constant times $1/L$ of the mass, then remove sets of size below half their new average. This preserves (6) and the count exponent, since every set has size at most $m$. For clarity, let $c$ be the exponent of the chosen center multiplicity **before** the individual size trim. The trimmed family has at most $n^{a-c+o(1)}$ centers, each with at most $n^{c+o(1)}$ frames; the trim costs at most half the class mass. Each surviving set has size at least $mn^{-o(1)}$. We continue to denote the trimmed frame count by $f$. The next pin can only decrease the number at a given center, so the next chosen multiplicity exponent is at most $c$.

By Cauchy–Schwarz total ordered overlap is at least $f^2m n^{-U-o(1)}$. For $z_i=z_j$ the motion $Q=g_j^{-1}g_i$ is a rotation about $u$, with identity allowed, and $|D_i\cap D_j|\le r_S(Q)$. Each $Q$ has multiplicity at most $f$ (one index fixes the other), with sum of multiplicities at most $f n^{c+o(1)}$. By (1) and Cauchy–Schwarz, using $m=n^{1+o(1)}$,
$$
 \sum_{i,j:z_i=z_j}|D_i\cap D_j|
 \le fm n^{(c+F(\tau))/2+o(1)} .
 \tag{7}
$$

We maintain the strict inequality
$$
 c+F(\tau)<2(a-U).
 \tag{8}
$$
At stage zero it follows from $c\le C_0$ and (2). Thus (7) is negligible and distinct centers account for at least $f^2m n^{-U-o(1)}$ overlap.

For two distinct normalized centers $z,z'$, the points $g_i^{-1}(z')$ for frames at $z$ are distinct, since the inverse maps agree at $z$. They lie on the circle of radius $|z-z'|>0$ about $u$. Take the fixed radius list at each such point, forming at most $b=n^{c+1-\tau+o(1)}$ circles. Any two sites lie together on at most two, since their perpendicular bisector meets the circle of possible centers in at most two points. Each common image pulls back through the first frame to an incidence. The crossing estimate 1809 (10), with at most $n^{c+o(1)}$ choices of second frame, bounds the overlap for this center pair by
$$
 O\big(n^{c+o(1)}[(mb)^{2/3}+m+b]\big).
$$
After summing over at most $n^{2(a-c)+o(1)}$ center pairs, the excesses relative to the distinct-center lower bound, multiplying the first by three, are
$$
 1+3U-c-2\tau,\qquad U-c,\qquad U-\tau .
$$
The last is negative by $U\le E<T$. Therefore
$$
 c\le U\qquad\text{or}\qquad c+2\tau\le 1+3U .
 \tag{9}
$$

Pin once, using the current family. At the next stage $U'=U/2$ and $a'\ge a-U\ge\Lambda+2U'$, while $c'\le c$ after the next binning. The density and union bounds in (6) follow by the one-pin lemma. To check (8):

* If $F(\tau)<\Lambda$, then $c'\le a'$ gives $c'+F(\tau)<a'+\Lambda\le 2(a'-U')$.
* If $F(\tau)\ge\Lambda$ and $c\le U$, then $c'+F(\tau)\le U+F(G)<U+2\Lambda\le2(a'-U')$.
* Otherwise (9) and the last guard of (2) give
$$
 c'+F(\tau)\le1+3U-2\tau+F(\tau)
 < 2\Lambda+3U-2E\le 2\Lambda+U\le 2(a'-U') .
$$

Thus the inequality persists without making a new choice of input center or shell list.

**Terminal contradiction.** Choose a fixed $l$ large enough that $4U<\beta$, $\Lambda>4U$, $T>U$ and $\Lambda+2T>1+6U$. This is possible by (2), also for $E=0$. Only finitely many pins, dyadic selections and subsequences are involved. At this stage (6), $\tau\ge T$ and the individual size trim give all hypotheses of [1837 §3](../common-image-pencil-obstruction-1837/theorem.md). That theorem makes the distinct-center overlap smaller than $f^2m n^{-U}$ by a fixed power, contradicting (8) and the overlap lower bound. The obstruction is proved.

## 4. The two uses of the obstruction

Start with the theorem family and first replace each $D_i$ by $D_i\cap g_i(P^\sharp)$. This costs $o(r_0m/L^3)$ in all, preserving density $\gg L^{-2}$. Throughout this section $e$ refers to the **original** union exponent; later restrictions may reduce it. Cropping to a given count means keeping the largest sets up to that many, or all if fewer. It cannot decrease density or increase the union.

**Without a preliminary pin.** Choose a fixed $A_*$ with $Q_0+5h/2<A_*<\min(1,2G)$. If $\rho-5e/2>Q_0$, take $A=\min(\rho,A_*)$, $E=e$, crop to $\lfloor n^A\rfloor$, and use the trivial pencil cap $C_0=A$. The count still has power $A$ and $A-5E/2>Q_0$. Consequently
$$
 \Lambda>Q_0+E/2>\max(1/3,2E,F(G)),
$$
by (3). This gives $\Lambda>A/2$, $C_0+F(G)<2(A-E)$, $F(G)<2\Lambda$ and an empty last guard in (2). Choose $T$ slightly below $\Lambda$ so that $T>A/2$, $T>E$, $\Lambda+2T>1$. All hypotheses of the obstruction hold, a contradiction. This proves (4). In particular $\rho\le Q_0+5h/2<\min(1,2G)$ for the original family.

**With a preliminary pin.** Now suppose $\rho-e\ge\kappa$. Return to the whole family just after its first restriction to $P^\sharp$; we do not use any crop from the preceding contradiction. Freeze every pencil larger than $n^G$. Because $\rho<2G$, the same membership count as in §2 gives at most $2r_0$ memberships. For each such membership $g_i(v)=w$ delete $\{w\}\cup g_i(P_v(G))$ from that frame's tests. This costs $o(r_0m/L^3)$ in all. Pin once, using the bound $e$ on the current relative union power. Since $\rho<1$, the one-pin count restriction is met. The result has at least $n^{\rho-e-o(1)}\ge n^{\kappa-o(1)}$ frames, density $\gg L^{-3}$ and union at most $mn^{h/2+o(1)}$.

In any frozen pencil with a surviving frame the common pin differs from $w$. Its distinct preimages in that pencil are on a single positive-radius circle about $v$ of occupancy at most $n^G$, since the tests were pruned before choosing the pin. Thus **every** surviving pencil has size at most $n^G$. Crop to $\lfloor n^\kappa\rfloor$, preserving the count exponent $\kappa$, pencil cap, lower density and upper union bound. The obstruction applies at $A=\kappa,E=h/2,C_0=G$, a contradiction. This proves (5).

**Using the bounds.** In an application where the family arises from a shape in a larger incidence layer, (4)–(5) constrain the initial frame and union exponents. None of the test restrictions changes the full layer, and no preimage of an anchor is required to belong to a surviving test set. To check the continuum guard of (2), $2\tau-F(\tau)$ is strictly increasing by the Lipschitz assumption, so only the smallest eligible $\tau$ matters.

**Reproduction and scope.** Run `python3 -B verify.py` with assertions enabled and compare with [replay.txt](replay.txt). The exact diagnostics exercise the two density trims, class-based deletions, injectivity of pin preimages, marked-row accounting and the intermediate power comparisons. They are not a formal proof. This is a frequency lemma, not by itself a rare-distance exponent, and carries no priority or external review claim.
