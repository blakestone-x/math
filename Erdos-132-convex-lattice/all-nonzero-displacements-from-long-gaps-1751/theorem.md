# From long-gap displacement bounds to all nonzero displacements

Let $P=(p_1,\ldots,p_m)$ be an **ordered** list of distinct points in the Euclidean plane, with $m\ge1$. Let $D$ be the number of distinct distances in $P$, including zero, and rank them increasingly from 0 to $D-1$. Write $R(i,k)$ for the rank of $|p_i-p_k|$ and $r_P(d)$ for the number of ordered pairs $(i,j)$ with $p_j-p_i=d$.

Fix integers $g,H\ge1$. Assume:

1. For $i<j<k$ with $j-i,k-j\ge g$,
   $$
   R(i,k)\ge\max(R(i,j),R(j,k)).
   \tag{1}
   $$
2. Every fixed nonzero vector occurs on at most $H$ ordered pairs with $|i-j|\ge g$.

**Theorem.** Uniformly in every nonzero vector $d$,
$$
r_P(d)\le H+8g+28D\sqrt{gH/m}.
\tag{2}
$$

This is a transfer for finite sets, not a rare-distance lower bound on its own. Unlike just counting long gaps, it rules out a positive density of even very short translates when $D\ll m$ and $g,H=o(\sqrt m)$.

## 1. A width sum for a fixed translation

Remove from the copies of $d$ the at most $H$ pairs with gap at least $g$. Let $r$ be the number left. There is at most one remaining pair starting at each $i$. For that start denote its other index by $j(i)$, so $0<|i-j(i)|<g$. With test $k$ use the pair only when $|k-i|\ge2g$. Then both its indices are on one side of $k$ and both are at distance at least $g$ from $k$ in the order.

We claim
$$
\sum_{i,k:\ \text{used}} |R(i,k)-R(j(i),k)|\le6gDm.
\tag{3}
$$
Fix $k$. Group starts separately on each side by their residue modulo $3g$, in $6g$ groups in all, and read each group outwards from $k$. In two successive pairs, every index of the nearer pair is separated from every index of the farther by at least $g$. Indeed the starts differ by at least $3g$, and each partner is displaced from its own start by less than $g$ places in either direction. By (1) all ranks of the nearer pair against $k$ are at most all ranks of the farther pair against $k$. The sum of their widths in each group is at most $D$.

## 2. Each narrow record has bounded multiplicity

If $m<8g$ use $r\le m$. Otherwise for $r>0$ there are at least $rm/2$ used incidences. With $W=24gD/r$, the width sum (3) shows that at least $rm/4$ used incidences have width at most $W$.

An ordered pair of ranks of a used incidence specifies
$$
|z|^2,\quad |z+d|^2,\qquad z=p_i-p_k .
$$
Subtracting fixes $z\cdot d$, so there are at most two vectors $z$ (including a possible tangency). They are nonzero, and for each vector there are at most $H$ choices of $(i,k)$ by the long gap hypothesis. The partner $j(i)$ is then fixed. Thus there are at most $2H$ used incidences per record.

The number of records of width at most $W$ is at most $D(2W+1)$. Consequently
$$
rm/4\le 2HD(48gD/r+1).
$$
For nonnegative variables, $u^2\le x u+y$ implies $u\le x+\sqrt y$. Thus $r\le 8HD/m+\sqrt{384}\,D\sqrt{gH/m}$. If $H\ge m$ the theorem is immediate; otherwise $HD/m\le D\sqrt{gH/m}$. Adding back the long pairs proves (2).

## 3. Application to the rare-distance pool

In [the ordered-pool construction of 1703, §2](../rare-distance-four-elevenths-manuscript-1703/rare-distances.pdf), one can take $g=2B+2$ and $H=O(B)$. For three sites at the prescribed gaps the two successive increments have positive horizontal coordinate and absolute slope at most $1/10$ by the supporting-line inequalities, so their inner product is positive. This gives (1) strictly. The second assumption is the long-gap displacement lemma there.

In particular whenever $m=n^{1+o(1)}$, $D\le n$ and $B\le n^{\alpha+o(1)}$ with fixed $\alpha<1/2$,
$$
\sup_{d\ne0}r_P(d)\le n^{1/2+\alpha+o(1)}.
$$
There is no claim for $d=0$, for which the full diagonal survives.

**Replay.** Run `python3 verify.py` with assertions enabled. The finite checks are diagnostic, not an exhaustive proof of the theorem. No claim of priority, external review or formal verification is intended.
