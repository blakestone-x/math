# Linear global rarity in finitely many parallel strips

For a finite Euclidean planar set $S$ of $n$ distinct sites write $\Delta$ for its minimum separation, $D$ for its number of distinct positive distances, and $K$ for the number of these distances realized by at most $n$ **unordered pairs of $S$**. A realized distance at that threshold is rare. Here $D$ is not the diameter.

**Theorem A.** For every fixed positive integer $k$ and fixed $W\ge0$, there are $c,\delta>0$ and $n_0$ depending only on $k,W$ with the following property. If $n\ge n_0$ and at least $(1-\delta)n$ sites lie in the union of $k$ parallel strips of widths at most $W\Delta$, then
$$
                                K\ge c n.
$$
The direction, offsets and gaps of the strips are arbitrary. In particular the conclusion holds with $o(n)$ exterior sites. The constants here are existential. This is a **linear** count under near-total strip coverage, as opposed to the $n^{1-o(1)}$ count in [2451](https://github.com/blakestone-x/math/blob/b69332a12bd2c0216ce99b4413eb6f58f64f1dd8/Erdos-132-convex-lattice/compressed-frames-and-strip-rarity-2451/theorem.md) for a single strip containing any fixed positive fraction.

We also give a separate, non-strip application of the same counting principle.

**Theorem B.** Suppose $|S+S|\le Cn$ and for each pair of perpendicular axes at least one of the two orthogonal projections of $S$ onto those axes has at least $\rho n$ distinct values, with fixed $C,\rho>0$. Then $K\gg_{C,\rho}n$. In particular the projection condition holds, with a constant loss, if a fixed positive fraction of $S$ is a coordinatewise nondecreasing chain in some orthonormal coordinates. The additive-doubling hypothesis here is on the **full** set, not just the chain.

## 1. A harmonic bound that tolerates missing sites

Let $T\subseteq S$, $|S\setminus T|=b$. Use either the full list of distinct positive distances of $S$ or the corresponding list for $T$, in strictly decreasing order $r_1,\ldots,r_d$. At rank $j$ put
$$
 g_j=\#\{v\in T-T:|v|=r_j\},\qquad G_j=\sum_{i\le j}g_i,
 \qquad \mathcal E(T)=\sum_{j=1}^d g_j^2 .
$$
The vectors are oriented, distinct, and not weighted by the number of their occurrences. The energy does not change if zero-count ranks are inserted. Write $\mu_j^T$ for the unordered pair count in $T$ and $K_*$ for the number of ranks on this list that are rare in **$S$**, not in $T$.

For a displacement $v$ of length $r_j$ choose a start $a\in T$ with $a+v\in T$ minimizing $a\cdot v$. Every other such start $x$ gives a distinct vector $x+v-a\in T-T$ of strictly greater length, by
$$
                |x+v-a|^2-|v|^2=|x-a|^2+2(x-a)\cdot v>0.
$$
Thus there are at most $1+G_{j-1}$ starts per vector, with $G_0=0$. This is the [displacement switch of additive covers, §1](https://github.com/blakestone-x/math/blob/8957814d251b019cbee4fd84d3bef0ef4f71930c/Erdos-132-convex-lattice/additive-covers.tex). Consequently
$$
             2\mu_j^T\le g_j(1+G_{j-1})\le g_jG_j,
$$
also when $g_j=0$. Cauchy–Schwarz gives
$$
 G_j^2\le 2\sqrt j\sum_{i\le j}\sqrt i\,g_i^2,\qquad
 \sum_{j=1}^d(G_j/j)^2\le6\mathcal E(T),
$$
using $\sum_{i\le j}i^{-1/2}\le2\sqrt j$ and $\sum_{j\ge i}j^{-3/2}\le3/\sqrt i$. Thus the following Hardy-type estimate holds:
$$
                  \sum_{j=1}^d\frac{\mu_j^T}{j}
                            \le \frac{\sqrt6}{2}\mathcal E(T).     \tag{1}
$$
There are at most $bn$ pairs touching a discarded site, so at most $2b$ ranks can be nonrare in $S$ but have $\mu_j^T<n/2$. At each such rank more than $n/2$ discarded pairs are necessary. Outside these exceptions and the $K_*$ rare ranks we have $\mu_j^T\ge n/2$. Removing the earliest ranks minimizes the remaining harmonic sum. Therefore
$$
 \boxed{\qquad K_*+2b+1\ \ge\ (d+1)
                \exp\!\left(-\frac{\sqrt6\,\mathcal E(T)}n\right).\qquad}  \tag{2}
$$
Indeed for $a=K_*+2b<d$ the sum in (1) is at least $(n/2)\log((d+1)/(a+1))$; for $a\ge d$ (2) is immediate.

For nontrivial $T$, pinning a site gives $|T-T|\ge |T|$, and
$$
              (|T|-1)^2\le(\sum_j g_j)^2\le d\,\mathcal E(T).       \tag{3}
$$
In particular if $b=o(n)$ and $\mathcal E(T)=O(n)$, then $D\ge d\gg n$ and (2) gives $K\ge K_*\gg n$. Sparse, possibly arbitrarily many extra labels from discarded sites cause no problem.

## 2. Additive estimates and the separate projection theorem

We use the [Plünnecke–Ruzsa inequality, Petridis, Theorem 1.2](https://arxiv.org/pdf/1101.3507#page=2). If $|A-A|\le L|A|$ or $|A+A|\le L|A|$, then $|pA-qA|\le L^{p+q}|A|$ for nonnegative integers $p,q$ with $p+q>1$, taking respectively $-A$ or $A$ as the first set and $A$ as the second. Here $pA$ is an iterated sumset and $0A=\{0\}$.

For Theorem B put $Z=2S-2S$. Then $|Z|\le C^4 n$ and $|Z+S|\le C^5 n$. If a line direction has at least $\rho n$ different perpendicular projections of $S$, each line in that direction has at most $C^5/\rho$ sites of $Z$: translate its intersection with $Z$ by one site of $S$ per projected value, giving disjoint subsets of $Z+S$.

For two equal-length nonzero vectors $u,v\in S-S$, the vectors $h=u-v$ and $z=u+v$ lie in $Z$ and satisfy $h\cdot z=0$. The ordered pair $(h,z)$ determines $(u,v)$. If either new vector vanishes, there are at most $2|S-S|$ possibilities. Otherwise one of their line directions has the bounded fiber just proved, by the projection condition. Fix the **other** vector; at most $C^5/\rho$ choices remain on its perpendicular through zero. Summing in both orientations gives
$$
                     \mathcal E(S)\le 2|S-S|+2(C^5/\rho)|Z|=O_{C,\rho}(n).
$$
Equations (2) and (3) prove the result. For the asserted chain consequence, in chain coordinates one of two perpendicular axes has a direction with both components nonnegative, up to sign. If both components are positive, that projection strictly increases along the chain. For the two coordinate axes, the sum of their numbers of distinct chain values is at least the chain size plus one, since every step increases at least one coordinate. This proves the projection assertion.

## 3. What a putative strip counterexample forces

For Theorem A, suppose that the assertion fails for fixed $k,W$. By trying $c=\delta=1/j$ and $n_0=j$ we obtain a sequence with $n\to\infty$, $K=o(n)$ and all but $o(n)$ sites in the indicated strips. Rotate and scale to make them horizontal and $\Delta=1$. The full pair budget gives
$$
                     D\le K+\binom n2/(n+1)\le n/2+o(n).
$$
By [2437, the four-fifths line theorem](https://github.com/blakestone-x/math/blob/8957814d251b019cbee4fd84d3bef0ef4f71930c/Erdos-132-convex-lattice/four-fifths-heavy-line-threshold-2437/theorem.md), using $D\le3n/4$ eventually, every line contains $O(n^{4/5})$ sites. Likewise a circle with a fixed positive fraction is excluded by [1799, (1)](https://github.com/blakestone-x/math/blob/df9d88a8a33214390af2ccbf8f4ded2a843efb98/Erdos-132-convex-lattice/heavy-circle-shell-structure-1799/theorem.md) with $C=1,\delta=1/8$, since it would give $K\ge(n-1)/2-O(n^{2/3})$.

One strip contains at least $n/(2k)$ sites eventually. Apply [2451, §6 and the structural theorem, §§1–3](https://github.com/blakestone-x/math/blob/b69332a12bd2c0216ce99b4413eb6f58f64f1dd8/Erdos-132-convex-lattice/compressed-frames-and-strip-rarity-2451/theorem.md): the substrip extraction and rank argument produce compressed records, and the line and circle alternatives have just been ruled out. Hence some subset of $\gg n$ sites has bounded additive doubling. The **cover** in [2450, §§2–4 and its doubling corollary](https://github.com/blakestone-x/math/blob/926784c776c9f99998a0b685332ce69d1ca506e1/Erdos-132-convex-lattice/structured-core-global-rarity-2450/theorem.md) applies, not only its final bound on $K$. Indeed the bounded-doubling core gives fixed rank and polynomial side lengths there, and the alternative line with at least $s/2=n^{1-o(1)}$ sites is impossible here. All $S$ is covered by $n^{o(1)}$ progressions of bounded rank and polynomial side lengths. For each ordered part pair, §4 of that result bounds the distinct displacements per positive length by $n^{o(1)}$ uniformly. Since $D\le n$, including the zero vector gives
$$
                            |S-S|\le n^{1+o(1)}.                   \tag{4}
$$
This is not yet a constant doubling bound.

For any fixed signed sumset $Z=pS-qS$, $|Z+S|\le n^{1+o(1)}$ by (4) and §2 (trivial for zero or one summand). It follows uniformly that
$$
 \begin{aligned}
   \#(Z\cap\text{any disk of fixed radius})&\le n^{o(1)},\\
   \#(Z\cap\text{any line})&\le n^{4/5+o(1)} .                     \tag{5}
 \end{aligned}
$$
Indeed a disk of fixed radius $R$ can be translated disjointly by $\gg_R n$ sites of $S$: greedily choose shifts at distance strictly greater than $2R$, each deleting $O_R(1)$ sites by unit separation and the area bound for disjoint open radius-$1/2$ disks. For a line use one shift per occupied parallel line of $S$, at least $\gg n^{1/5}$ shifts by the line bound. In each case the translated intersections lie in $Z+S$.

## 4. From single strips to arbitrarily separated pairs

Assign each covered site to one strip containing it. Pass to a subsequence so the $k$ proportions converge, and let $T$ be the union of the classes of positive limiting proportion. We have $|S\setminus T|=o(n)$; each retained class has size $\gg n$. Constants below may depend on their finitely many positive limits. This is sufficient because a contradiction on the subsequence rules out the supposed counterexample sequence.

**One class.** For a retained class $A$ put $P=A-A$. Its vertical coordinates are bounded by $W$. Consider nonzero vectors of $P$ with nonnegative horizontal coordinate. If two distinct such vectors $u,v$ have the same length, then
$$
 |u_x-v_x|^2\le |u_x^2-v_x^2|=|v_y^2-u_y^2|\le W^2,\qquad
 |u_y-v_y|\le2W.
$$
Hence $h=u-v\ne0$ is in $2S-2S$ in a fixed disk about zero. For each $h$, $u$ lies on the line $2u\cdot h=|h|^2$. By (5) there are at most $n^{4/5+o(1)}=o(n)$ ordered collisions altogether. Counting one vector per length and charging each excess vector to a collision, then including the opposite horizontal sign and zero, gives
$$
                      |A-A|\le 2D+1+o(n)=O(n).                    \tag{6}
$$
Thus every retained class has bounded doubling in the difference form. The near-injectivity just used was for **one class**, not for differences between widely separated strips.

**Additive comparison.** For two retained classes $A,B$, possibly equal, write $V=A-B$. If $|A-A|\le L_A|A|$, $|B-B|\le L_B|B|$, then
$$
                       |V-V|\le (L_A L_B)^4 |V|.                 \tag{7}
$$
To see this, some fixed difference $a-b$ occurs on at least $|A||B|/|V|$ ordered pairs. Subtracting one such pair from the others, including itself, gives that many distinct common differences in $I=(A-A)\cap(B-B)$. For each $v\in V-V=(A-A)-(B-B)$ fix $v=x_v-y_v$ with $x_v\in A-A$ and $y_v\in B-B$. The map
$$
               (v,i)\longmapsto(x_v-i,y_v-i),\qquad i\in I,
$$
is injective into $(2A-2A)\times(2B-2B)$: recover $v$ by subtraction and then recover $i$. Use §2 on both factors and the lower bound for $|I|$ to get (7). The constants are uniform in all offsets of the strips.

**Two classes.** Include zero if present and count ordered equal-norm vector pairs
$$
                  E_V=\#\{(u,v)\in V^2:|u|=|v|\}.
$$
The diagonal costs $|V|$. For $h=u-v\ne0$ in $V-V$ we have $|h_y|\le2W$, and $u$ lies on $2u\cdot h=|h|^2$. If $|h_x|<1$ there are at most $n^{o(1)}$ choices for $h$ by the disk bound in (5), and at most $n^{4/5+o(1)}$ choices for $u$ per $h$ by the line bound.

For $|h_x|\ge1$ charge one solution per $h$ to $|V-V|$. Fix one such solution $u_0$ for each $h$ having any solutions. Each other solution $u$ gives $w=u-u_0\ne0$ perpendicular to $h$. Both $u,u_0$ belong to the **same** displaced band of vertical width at most $2W$, so
$$
                   |w_y|\le2W,\qquad
                   |w_x|=|h_y w_y/h_x|\le4W^2 .
$$
Thus $w\in V-V\subseteq 2S-2S$ has only $n^{o(1)}$ possibilities by (5). For each $w$, the possible $h$ lie on its perpendicular through zero and number at most $n^{4/5+o(1)}$ by (5). Each $(w,h)$ recovers at most one extra solution, since $u_0$ was fixed for this $h$. This counts the extras without any bound on the vertical position of $V$.

Together (6) and (7) give
$$
                    E_V\le |V|+|V-V|+o(n)\ll |V|,
$$
as $|V|\ge |A|\gg n$. By Cauchy–Schwarz, $|V|^2\le (D+1) E_V$, so **both** $|V|=O(n)$ and $E_V=O(n)$.

Finally $T-T$ is the union of at most $k^2$ such sets $V$. Thus $|T-T|=O(n)$, and summing their per-length vector counts and applying Cauchy–Schwarz gives $\mathcal E(T)\le k^2\sum_V E_V=O(n)$. Equations (2) and (3) now contradict $K=o(n)$. This completes the proof of Theorem A.

**Scope.** Neither theorem assumes a bound on the numerical sizes of the distances. We do not infer linear rarity from a single strip of arbitrary positive density, from an arbitrary curved tube, or without a structural hypothesis. The cited inputs were checked on 2026-12-13; no priority claim is made. See [Erdős problem 132](https://www.erdosproblems.com/132). Run `python3 verify.py` and compare with `replay.txt` for exact diagnostics, not a finite replacement for the proof.
