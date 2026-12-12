# Layered normalized frames with two kinds of anchors

We give the frame estimate used in the [prefix proof](theorem.md), extending the [one-layer frame argument of batch 1596, §3](../effective-normalized-frames-and-ring-energy-1596/theorem.md) and [variable-length anchors of batch 1603](../effective-six-longest-two-layers-1603/variable.md). The owners may come from several convex layers, and in the exceptional case the length of an anchor need not be known in advance.

## 1. Obtaining a small set of normalized vectors

Use the notation of the prefix proof. There are $m\ge n/q$ owners $p\in P$, a union of at most $J$ sets in strictly convex position. Each owner comes with distinct sites $u,v$ different from $p$, with $0<|p-v|\le |p-u|=s_p$. Either $s_p$ is on the ordinary list of size at most $R_1$, or $p,u,v$ are collinear and a line perpendicular to them has a constant pair of squared-distance differences on the exceptional list of size at most $R_2$, as specified in [the catalogue](profiles.md#3-counting-anchor-data). Take $R_1,R_2,b,q\ge1$. At most $4J^2m$ ordered pairs of owners are unusable. For each $p$, every half-open distance interval of width $s_p$ contains at most $b$ sites $z\in P$ with $(p,z)$ usable and $s_z\ge s_p$, as measured from $p$.

Let $\mathcal D$ be the realized distances together with zero. Counting pairs at distances occurring more than $n$ times gives $|\mathcal D|\le n/2+n/128+1\le n$. For each $p$ split the nonnegative axis into half-open intervals of length $s_p$ starting at zero. Call an interval heavy if it and its two neighbors (ignoring a missing neighbor at zero) together contain more than $24bq$ entries of $\mathcal D$. There are at most $n/(8bq)$ heavy intervals, since each entry can be counted at most three times.

Start with all ordered pairs $(p,z)$ with $s_z\ge s_p$, at least $m^2/2$ pairs. Remove the unusable pairs and, for an exceptional owner, pairs with $z$ on its designated perpendicular line; this last step discards at most $2Jm$ since a line meets each strictly convex layer in at most two sites. Next discard pairs with $|p-z|$ in a heavy interval for $p$, costing at most $mn/(8q)\le m^2/8$. Provided $m\ge 2^{26}J^2T^4$ for $T\ge1$ as used below, the surviving count is at least $m^2/4$.

Let $h_p$ be the direct isometry taking $p$ to $0$ and $u$ to $(s_p,0)$, and let $D_p$ consist of $h_p z$ for the surviving pairs. For a given first distance $|p-z|$ the distances $|u-z|,|v-z|$ are in the three tested intervals by the triangle inequality. Although the tested intervals depend on $s_p$, the union of possibilities at a **fixed** first distance across owners with different scales still contains only $O(bq)$ entries: among the surviving pairs at that first distance choose the **largest** scale $s$; the three intervals tested for it contain the full nonnegative portion of the closed interval of radius $s$ about the first distance. This nesting by radius does not require the partitions at different scales to agree.

For an ordinary owner use the first two distances and the list entry $s_p$. They give at most two possible normalized vectors by intersecting circles. For an exceptional owner use all three distances and the designated pair $(D_1,D_2)$ of squared-distance differences. In normalized coordinates let $u=(a,0)$ and $v=(b',0)$. For the test point set
$$
\delta_1=|u-z|^2-|p-z|^2,\qquad
\delta_2=|v-z|^2-|p-z|^2.
$$
Because the test point is off the designated line, $D_1\ne\delta_1$. As in the collinear calculation of the catalogue,
$$
r=\frac{D_2-\delta_2}{D_1-\delta_1}=\frac{b'}{a}\notin\{0,1\},\qquad
a^2=\frac{D_2-rD_1}{r(r-1)} .
$$
The positive $a$ and the first two distances now determine at most two normalized vectors. Therefore
$$
\sum_p |D_p|\ge m^2/4,\qquad
\left|\bigcup_p D_p\right|\le 2n\big(24R_1 bq+24^2 R_2 b^2q^2\big)\le Tm,
$$
where we take
$$
T=2^{11}\big(R_1 b q^2+R_2 b^2q^3\big).
\tag{F}
$$
We next prove that these inequalities and $m\ge 2^{26}J^2T^4$ force at least $m/(32\sqrt J\,T)$ owners on one circle.

## 2. Translation energy for several layers

For any finite $U$ let $r_U(v)$ count ordered pairs of its sites with displacement $v$. If $U$ is in strictly convex position, $r_U(v)\le2$ for $v\ne0$ by [batch 1596, §3](../effective-normalized-frames-and-ring-energy-1596/theorem.md), so $\sum_v r_U(v)^2\le3|U|^2$. For two such sets $U,V$, let $r_{UV}$ count displacements from $U$ to $V$. Then
$$
\sum_v r_{UV}(v)^2=\sum_v r_U(v)r_V(v)\le3|U|\,|V|
$$
by counting equal displacements and Cauchy–Schwarz. Partition any $S\subseteq P$ into its strictly convex layers $S_i$, allowing empty sets. The triangle inequality for the Euclidean norm gives
$$
\|r_S\|_2\le\sum_{i,j}\|r_{S_i S_j}\|_2
\le\sqrt3\left(\sum_i\sqrt{|S_i|}\right)^2\le\sqrt3\,J|S|.
\tag{A}
$$

## 3. Summing coincidence classes

Write $h_i(x)=A_i(x-i)$ with $A_i$ a rotation matrix, using $i,j,k$ now as owner labels. For $z,k\in P$ let $N_{zk}$ count the indices $i$ such that $h_i z\in D_i\cap D_k$. Cauchy–Schwarz twice gives
$$
\sum_{z,k}N_{zk}=\sum_{i,k}|D_i\cap D_k|\ge m^3/(16T),\qquad
S=\sum_{z,k}N_{zk}^2\ge m^4/(256T^2).
\tag{B}
$$
A contribution from $(i,j,z,k)$ maps $h_k^{-1}h_j z\in P$ into $P$ by the isometry $h_k^{-1}h_i h_j^{-1}h_k$. For fixed $i,j,k$ the input is injective in $z$.

When $A_i=A_j=A$, the isometry is translation by $A_k^{-1}A(j-i)$. For $P_A=\{i:A_i=A\}$ and fixed $k$ the contribution is at most
$$
\sum_v r_{P_A}(v)r_P(A_k^{-1}Av)\le 3J^2|P_A|m
$$
by (A). This includes the identity. Summing over $A,k$ costs at most $3J^2m^3$.

For the remaining ordered pairs $i,j$, $h_i h_j^{-1}$ is a nonidentity rotation of center $w\ne0$ (otherwise $i=j$). This means $h_i^{-1}w=h_j^{-1}w$. For each arising $w$ group all owners by the value $v=h_k^{-1}w$. Write
$$
C_{w,v}=\{k:h_k^{-1}w=v\},\quad
r_{w,v}=|C_{w,v}|,\quad f_w=\max_v r_{w,v},\quad
E_w=\sum_v r_{w,v}(r_{w,v}-1).
$$
Each class lies on the circle of center $v$ and radius $|w|$. If $R$ is the largest number of owners on any circle, then $f_w\le R$. Also $E_w$ counts the ordered distinct pairs giving center $w$, so $\sum_w E_w\le m^2$.

Fix such $i,j$. For each $k$ let $F_k$ be the subset of $P$ taken into $P$ by $h_k^{-1}h_i h_j^{-1}h_k$. The rotations have the same angle and centers $h_k^{-1}w$. Split each $F_k$ into $F_{k,l}$ according to the **destination layer** $l$ of its image. For different centers the two images of a common input differ by a fixed nonzero translation, so $|F_{k,l}\cap F_{k',l}|\le2$ by strict convexity of layer $l$. For equal centers the rotations agree. Hence for $Z=\sum_k |F_k|$,
$$
Z^2/(mJ)\le \sum_{k,k',l}|F_{k,l}\cap F_{k',l}|
\le f_w Z + 2Jm^2,\qquad
Z\le mJ f_w+\sqrt2\,Jm^{3/2}.
$$
The initial Cauchy inequality counts at most $mJ$ input-layer combinations.

For clarity, the summation estimate from batch 1596 is unchanged by layering. Different classes $C_{w,v}$ intersect in at most one index, since two different inverse frames cannot agree at two distinct points. If $W$ is the total mass of classes larger than $2\sqrt m$ and $b_0$ their count, then
$$
W^2/m\le W+b_0^2,\qquad b_0\le W/(2\sqrt m),\qquad W\le2m.
$$
For centers with $f_w\le2\sqrt m$ the sum $\sum f_w E_w$ costs at most $2m^{5/2}$. For each other center let $W_w$ count the mass of its large classes. Then $E_w\le2m^{3/2}+R W_w$ and $\sum f_w\le\sum W_w\le2m$ over these other centers. In total,
$$
\sum_w f_w E_w\le6m^{5/2}+2m R^2 .
$$
Combining the translation and rotation contributions, since $m\ge J^2$,
$$
S\le 3J^2m^3+\sqrt2\,Jm^{7/2}+mJ\sum_w f_w E_w
\le16Jm^{7/2}+2Jm^2R^2.
$$
The size condition $m\ge2^{26}J^2T^4$ makes the first term at most $m^4/(512T^2)$. Comparing with (B) gives $R\ge m/(32\sqrt J\,T)\ge n/Q$, where $Q=32q\sqrt J\,T$. This is the promised circle bound.
