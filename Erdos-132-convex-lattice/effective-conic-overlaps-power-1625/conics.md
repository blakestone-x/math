# Congruence from three-distance records and rotation-angle summation

We prove the obstruction used in the [prefix theorem](theorem.md). Suppose $A$ has $n$ distinct points, at most $n/128$ rare distances and $J\le n^{1/12}$. Let $P$ consist of $m\ge n/q$ owners in a union of at most $J$ strictly convex layers, each with its own ordered triple $(p,u_p,v_p)$ of distinct sites in $A$. Assume the usable-pair conditions just after (3) of the prefix theorem, with $m/J^2\to\infty$, $b,q\ge1$. We show that
$$
T=576 b^2 q^3,\qquad Tq=o(n^{1/6})
\tag{C1}
$$
is impossible. The two stages are independent: noncongruent triples have small overlaps, and a congruence class with too many normalized image coincidences forces a circle concentration.

## 1. Small support for the records

Let $\mathcal D$ consist of all distances including zero. Each nonrare distance consumes more than $n$ unordered pairs, whence $|\mathcal D|\le n/2+n/128+1\le n$. For each $p$ split the nonnegative axis into half-open intervals of length $s_p$ starting at zero. Call an interval heavy if it and its two neighbors (ignoring the missing neighbor at zero) together contain more than $24bq$ members of $\mathcal D$. At most $n/(8bq)$ intervals are heavy, since each distance can be counted at most three times.

Start with all $(p,z)\in P^2$ with $s_z\ge s_p$, at least $m^2/2$ pairs. Remove the at most $4J^2m$ unusable pairs and those remaining pairs with $|p-z|$ in a heavy interval for $p$, the latter costing at most $mn/(8q)\le m^2/8$ by radial sparsity. At least $m^2/4$ pairs survive eventually. For each $p$ record the distinct triples
$$
B_p=\{(|p-z|,|u_p-z|,|v_p-z|):(p,z)\text{ survives}\}.
$$
At most two sites give the same record for fixed $p$, by intersecting the first two circles, including the singleton case of radius zero. Thus $\sum_p |B_p|\ge m^2/8$.

For a fixed first distance among all records choose the **largest** scale $s_p$ used for that first distance. The two other distances of every record with this first distance lie within that scale of the first by the triangle inequality. The three intervals tested at the largest scale contain this entire nonnegative range, whether or not smaller partitions agree with it. Hence
$$
\left|\bigcup_p B_p\right|\le n(24bq)^2\le Tm.
\tag{C2}
$$

## 2. Different shapes have small intersection

Every nonzero polynomial of degree at most two in planar coordinates has at most $O(n^{5/6})$ zeros in $P$. A line contains at most $2J$ owners. A polynomial containing a line in its zero set has that line as a factor, leaving at most one other line. A quadratic vanishing on a circle of positive radius is a multiple of its equation, as seen by translating to its center and comparing the Fourier coefficients there. Such a circle contains fewer than $2^{16}n^{5/6}$ sites by [batch 1596, §2](../effective-normalized-frames-and-ring-energy-1596/theorem.md) with $Q=n^{1/6}/2^{16}$ and $K=\lfloor n/128\rfloor$. For any remaining degree-two curve, [Pach and de Zeeuw, *Distinct distances on algebraic curves in the plane*, Theorem 1.1](https://arxiv.org/pdf/1308.0177#page=2) ([journal version](https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/distinct-distances-on-algebraic-curves-in-the-plane/0C7AC997A40A263E521284A61804CE46)) gives $\gg h^{4/3}$ distinct distances among $h$ sites on it, uniformly in the curve. Thus $h=O(n^{3/4})$. Empty and singleton zero sets are harmless.

Call two ordered triples the same shape if a Euclidean isometry, possibly reversing orientation, takes one to the other in order. We claim that
$$
|B_i\cap B_j|=O(n^{5/6})\quad\text{for different shapes}.
\tag{C3}
$$
Translate each triple so its first site is zero. Write $u,v$ for its two translated partners, and $x$ for a translated test point. A record determines
$$
|x|^2,\quad \delta_u=|u|^2-2u\cdot x,\quad
\delta_v=|v|^2-2v\cdot x
$$
by subtracting squares. If both triples are noncollinear, equality of the two differences determines the second test point from the first by an invertible affine map $x'=Mx+t$. Then $|Mx+t|^2-|x|^2=0$. This polynomial is not identically zero: otherwise $t=0$, $M$ is orthogonal and comparison of the linear coefficients in the differences gives $u'=Mu$, $v'=Mv$, the same shape. The quadratic zero bound proves the claim, since translations only change coordinates of the polynomial.

If a triple is collinear, put $v=ru$, $r\notin\{0,1\}$. Its records satisfy $\delta_v=r\delta_u+r(r-1)|u|^2$. For a noncollinear other triple this constraint pulls back to a proper line. For two collinear triples the two relations either coincide, which determines the same $r$ and $|u|$ and hence the same shape, or they have at most one common value of $\delta_u$, again restricting the first test point to at most one line. This proves (C3), including flexible collinear configurations.

## 3. Selecting congruent frames

For every record $\xi$ in the union let $s_\xi$ count its owners and $h_\xi$ the maximum number among them of one shape. Assign $\xi$ to one maximizing shape and erase it from the other shapes. At $\xi$ there are at least $s_\xi(s_\xi-h_\xi)$ ordered pairs of owners of different shapes. Hence by Cauchy–Schwarz, (C2) and (C3), the erased mass is at most
$$
\sqrt{Tm\cdot O(m^2 n^{5/6})}=o(m^2),
$$
using $T n^{5/6}/m\le Tq n^{-1/6}=o(1)$.

The surviving supports of the different shapes are disjoint. Discard any shape whose support exceeds $64T$ times its number of owners. By (C2) these shapes together have at most $m/64$ owners and cost at most $m^2/64$ further records counted with multiplicity. Some remaining shape on $r_0$ owners therefore retains at least $r_0 m/32$ records counted with multiplicity.

For every owner $i$ of this shape let $h_i$ be the direct isometry taking $i$ to zero and its first partner to the positive horizontal axis. The normalized second partner has at most two possible positions by congruence. Keep the choice carrying more records, with owner set $I$ of size $r\le r_0$. This keeps at least $r_0m/64$ records, so $r\ge r_0/64$. Let $D_i\subseteq h_i(P)$ be the normalized images of the retained test points. As each retained record determines at most two normalized vectors in the now common frame,
$$
\sum_{i\in I}|D_i|\ge rm/64,\qquad
\left|\bigcup_{i\in I}D_i\right|\le 128T r_0\le8192Tr.
\tag{C4}
$$
The distinction between the number $r$ of frames and the number $m$ of test sites is essential.

## 4. Translation energy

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

## 5. A rectangular frame estimate

Write $h_i(x)=A_i(x-i)$ for rotation matrices $A_i$. For $z\in P$, $k\in I$ let $N_{zk}$ count $i\in I$ with $h_i z\in D_i\cap D_k$. By (C4) and Cauchy–Schwarz twice,
$$
\sum_{z,k}N_{zk}=\sum_{i,k\in I}|D_i\cap D_k|\gg rm^2/T,\qquad
S:=\sum_{z,k}N_{zk}^2\gg rm^3/T^2.
\tag{C5}
$$
A contribution from $(i,j,z,k)$ takes the input $h_k^{-1}h_j z\in P$ into $P$ by $h_k^{-1}h_i h_j^{-1}h_k$. The input is injective in $z$ for fixed $i,j,k$.

For $A_i=A_j=A$ the isometry is translation by $A_k^{-1}A(j-i)$. For $I_A=\{i\in I:A_i=A\}$ and fixed $k$ the contribution is bounded by
$$
\sum_v r_{I_A}(v)r_P(A_k^{-1}Av)\le3J^2|I_A|m
$$
by (A), including the identity case. Summing over $A,k$ gives at most $3J^2r^2m$.

For the other pairs $i,j$ the map $h_i h_j^{-1}$ is a nonidentity rotation of center $w\ne0$; a zero center would give $i=j$. For each arising $w$ partition $I$ by $v=h_k^{-1}w$, writing
$$
C_{w,v}=\{k\in I:h_k^{-1}w=v\}.
$$
Each class lies on the circle of center $v$ and radius $|w|$, so its size is at most $R=O(n^{5/6})$ by §2. Ordered distinct pairs in one class are precisely those producing center $w$. Two different classes (including across different $w$) have at most one common index: two direct inverse frames agreeing at two distinct inputs would coincide. Call a class large if its size exceeds $2\sqrt r$, and let $W_w$ be the total mass of large classes at $w$. For $W=\sum W_w$ and $b_0$ large classes,
$$
W^2/r\le W+b_0^2,\qquad b_0\le W/(2\sqrt r),\qquad W\le2r .
\tag{C6}
$$
Here the first inequality counts pairwise class intersections by Cauchy–Schwarz on the $r$ indices.

Fix $i,j$ giving $w$. For each $k$, the conjugate rotation has the same angle and center $h_k^{-1}w$. Let $F_k$ be its domain of inputs in $P$ taken into $P$.

*First, $k$ in a small class.* Split $F_k$ by destination layer $l$ into $F_{k,l}$. For different centers two images of a common input differ by a fixed nonzero translation, so $|F_{k,l}\cap F_{k',l}|\le2$ by strict convexity of that layer. For equal centers the rotations agree. With $Z$ the sum of $|F_k|$ over these small-class $k$, Cauchy–Schwarz on input-layer combinations gives
$$
Z^2/(mJ)\le\sum_{k,k',l}|F_{k,l}\cap F_{k',l}|
\le 2\sqrt r\,Z+2Jr^2 .
$$
Thus $Z\ll Jm\sqrt r+Jr\sqrt m\ll Jm\sqrt r$. Over all $i,j$ this costs $O(Jmr^{5/2})$.

*Next, $k$ in a large class and $i,j$ in a small class.* For a given $w$ there are at most $2r^{3/2}$ such ordered pairs $i,j$, at most $W_w$ choices of $k$ and at most $m$ inputs for each. Summing by (C6) costs $O(mr^{5/2})$.

*Finally, all three indices in large classes at $w$.* Write $E_w$ for the number of ordered distinct pairs $i,j$ in the same large class at $w$, so $E_w\le R W_w$. For each such pair put $Z_{ij}=\sum_{k\text{ large at }w}|F_k|$. As before, but without splitting by destination layer,
$$
Z_{ij}^2/m\le R Z_{ij}+
\sum_{\substack{k,l\text{ large at }w\\v_k\ne v_l}}
r_P\big((1-A_{ij})(v_k-v_l)\big),
\tag{C7}
$$
where $v_k=h_k^{-1}w$, $A_{ij}=A_i A_j^{-1}$ and $1$ denotes the identity matrix. Indeed the displayed displacement is the difference of the images of a common input under the two same-angle rotations, and the first image is injective in the input. The term $R Z_{ij}$ pays for equal centers.

For fixed distinct $v_k,v_l$ the displayed displacement is **injective as a function of the rotation matrix** $A_{ij}$, since a planar rotation is determined by the image of one nonzero vector. Moreover each matrix occurs for at most $W_w$ of the pairs: for fixed $i$, specifying the rotation about $w$ determines the entire map $h_j$, hence $j$. Its angle multiplicities therefore have sum of squares at most $W_w E_w$. By (A) and Cauchy–Schwarz the sum of the displacement count in (C7) over those $i,j$ is $O(Jm\sqrt{W_w E_w})$ for each fixed $k,l$.

Put $Z_w=\sum_{i,j}Z_{ij}$ for these pairs. Summing (C7), then using Cauchy–Schwarz for the $E_w$ terms when $E_w>0$, gives
$$
Z_w^2/(m E_w)\le R Z_w+O(Jm W_w^{5/2}E_w^{1/2}),
$$
$$
Z_w\ll mR E_w+\sqrt J\,m W_w^{5/4}E_w^{3/4}
\le O\left(m R^2 W_w+\sqrt J\,m R^{3/4}W_w^2\right).
$$
Sum using (C6). Combining all four contributions and $r\le m$ with (C5) yields
$$
\frac1{T^2}\ll \frac{J^2}m+\frac{J}{\sqrt m}
+\frac{R^2}{m^2}+\frac{\sqrt J\,R^{3/4}}m .
\tag{C8}
$$
Each term is $O(q^2 n^{-1/3})$: use $m\ge n/q$, $q\ge1$, $J\le n^{1/12}$ and $R=O(n^{5/6})$. For the last term the exponent is $1/24+5/8-1=-1/3$. This contradicts (C1), as required.
