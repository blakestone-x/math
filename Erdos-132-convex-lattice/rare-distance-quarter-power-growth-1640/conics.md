# Three-distance records and a refined rectangular frame bound

Use the notation of [the prefix theorem](theorem.md) and [the selection argument](selection.md). The $m\ge n/q$ owners $P$ lie on no circle in more than $R=O(n^{3/4})$ sites, and on no line in more than $O(B)$ sites. We have $B\ll (JL)^2\ll n^{1/2}$, and a displacement vector occurs only $O(B)$ times on pairs of index gap at least $g=2B+2$ in the owners' order.

For at least $m^2/2$ ordered pairs $(p,z)\in P^2$, suppose we record the three distances from $z$ to the ordered triple at $p$. Let $B_p$ be the set of distinct records at $p$. Assume additionally that the widest rank difference of the three recorded distances on each pair is $O(q\sqrt B)$ in the ordered list of all realized distances including zero. At most two test sites give any one record there, by intersecting the first two circles, including the case of zero radius. Assume
$$
\sum_p |B_p|\ge m^2/4,\qquad
\left|\bigcup_p B_p\right|\le Tm,\qquad T\ll Bq^3,\qquad Bq^4=o(n^{1/4}).
\tag{C2}
$$
We show these assumptions contradict the necessary bound (C8) below. Noncongruent triples have small overlaps; coincidences inside a single congruence class then force many input-image matches under rigid motions. This extends the [normalized frame argument in batch 1596](../effective-normalized-frames-and-ring-energy-1596/theorem.md).

## 1. Different shapes have small intersection

Every nonzero polynomial of degree at most two in planar coordinates has at most $O(n^{3/4})$ zeros in $P$. A polynomial vanishing on a line has that line as a factor, leaving at most one other line. A quadratic vanishing on a circle of positive radius is a multiple of its equation by translating to its center and comparing Fourier coefficients. These cases are covered by the preceding occupancy bounds. For any remaining degree-two curve, [Pach and de Zeeuw, *Distinct distances on algebraic curves in the plane*, Theorem 1.1](https://arxiv.org/pdf/1308.0177#page=2) ([journal version](https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/abs/distinct-distances-on-algebraic-curves-in-the-plane/0C7AC997A40A263E521284A61804CE46)) gives $\gg h^{4/3}$ distinct distances among $h$ sites on it, uniformly in the curve. Thus $h=O(n^{3/4})$. Empty and singleton zero sets are harmless.

Call two ordered triples the same shape if a Euclidean isometry, possibly reversing orientation, takes one to the other in order. We claim that
$$
|B_i\cap B_j|=O(n^{3/4})\quad\text{for different shapes}.
\tag{C3}
$$
Translate each triple so its first site is zero. Write $u,v$ for its two translated partners, and $x$ for a translated test point. A record determines
$$
|x|^2,\quad \delta_u=|u|^2-2u\cdot x,\quad
\delta_v=|v|^2-2v\cdot x
$$
by subtracting squares. If both triples are noncollinear, equality of the two differences determines the second test point from the first by an invertible affine map $x'=Mx+t$. Then $|Mx+t|^2-|x|^2=0$. This polynomial is not identically zero: otherwise $t=0$, $M$ is orthogonal and comparison of the linear coefficients in the differences gives $u'=Mu$, $v'=Mv$, the same shape. The quadratic zero bound proves the claim, since translations only change coordinates of the polynomial.

If a triple is collinear, put $v=ru$, $r\notin\{0,1\}$. Its records satisfy $\delta_v=r\delta_u+r(r-1)|u|^2$. For a noncollinear other triple this constraint pulls back to a proper line. For two collinear triples the two relations either coincide, which determines the same $r$ and $|u|$ and hence the same shape, or they have at most one common value of $\delta_u$, again restricting the first test point to at most one line. This proves (C3), including flexible collinear configurations.

## 2. Selecting congruent frames

For every record $\xi$ in the union let $s_\xi$ count its owners and $h_\xi$ the maximum number among them of one shape. Assign $\xi$ to one maximizing shape and erase it from the other shapes. At $\xi$ there are at least $s_\xi(s_\xi-h_\xi)$ ordered pairs of owners of different shapes. Hence by Cauchy–Schwarz, (C2) and (C3), the erased mass is at most
$$
\sqrt{Tm\cdot O(m^2 n^{3/4})}=o(m^2),
$$
using $T n^{3/4}/m\le Tq n^{-1/4}=o(1)$.

The surviving supports of the different shapes are disjoint. Discard any shape whose support exceeds $64T$ times its number of owners. By (C2) these shapes together have at most $m/64$ owners and cost at most $m^2/64$ further records counted with multiplicity. Some remaining shape on $r_0$ owners therefore retains at least $r_0 m/32$ records counted with multiplicity.

For every owner $i$ of this shape let $h_i$ be the direct isometry taking $i$ to zero and its first partner to the positive horizontal axis. The normalized second partner has at most two possible positions by congruence. Keep the choice carrying more records, with owner set $I$ of size $r\le r_0$. This keeps at least $r_0m/64$ records, so $r\ge r_0/64$. Let $D_i\subseteq h_i(P)$ be the normalized images of the retained test points. As each retained record determines at most two normalized vectors in the now common frame,
$$
\sum_{i\in I}|D_i|\ge rm/64,\qquad
\left|\bigcup_{i\in I}D_i\right|\le 128T r_0\le8192Tr.
\tag{C4}
$$
There is a second support bound. The first two recorded distances alone specify at most two normalized vectors, since all owners now have the same distance to their first partner. The first distance has at most $n$ possible ranks, the second only $O(q\sqrt B)$ ranks given the first. Thus the support in (C4) is also $O(n q\sqrt B)$. Keep the ratio $\lambda=r/m$, and put
$$
K=Bq^3\min\left(1,\frac{1}{\lambda q\sqrt B}\right).
$$
Together these bounds give
$$
\left|\bigcup_{i\in I}D_i\right|\ll Kr.
\tag{C4'}
$$
Here the initial three-distance records were used to select the shape, not to bound the support after the shape is known.

## 3. Translation energy

For $U\subseteq P$ let $r_U(v)$ count ordered pairs of sites of $U$ with displacement $v$. Then
$$
\|r_U\|_2\ll \sqrt B\,|U|.
\tag{A}
$$
Indeed, split into pairs with index gap at least $g$ in $P$ and the remaining pairs. In the first part the maximum multiplicity is $O(B)$, and there are at most $|U|^2$ pairs. In the other part there are $O(B|U|)$ pairs with multiplicity at most $|U|$. Each squared norm is therefore $O(B|U|^2)$ and (A) follows.

## 4. A rectangular frame estimate

Write $h_i(x)=A_i(x-i)$ for rotation matrices $A_i$. For $z\in P$, $k\in I$ let $N_{zk}$ count $i\in I$ with $h_i z\in D_i\cap D_k$. By (C4), (C4') and Cauchy–Schwarz twice,
$$
\sum_{z,k}N_{zk}=\sum_{i,k\in I}|D_i\cap D_k|\gg rm^2/K,\qquad
S:=\sum_{z,k}N_{zk}^2\gg rm^3/K^2.
\tag{C5}
$$
A contribution from $(i,j,z,k)$ takes the input $h_k^{-1}h_j z\in P$ into $P$ by $h_k^{-1}h_i h_j^{-1}h_k$. The input is injective in $z$ for fixed $i,j,k$.

For $A_i=A_j=A$ the isometry is translation by $A_k^{-1}A(j-i)$. For $I_A=\{i\in I:A_i=A\}$ and fixed $k$ the contribution is bounded by
$$
\sum_v r_{I_A}(v)r_P(A_k^{-1}Av)\ll B|I_A|m
$$
by (A), including the identity case. Summing over $A,k$ gives $O(Br^2m)$.

For the other pairs $i,j$ the map $h_i h_j^{-1}$ is a nonidentity rotation of center $w\ne0$; a zero center would give $i=j$. For each arising $w$ partition $I$ by $v=h_k^{-1}w$, writing
$$
C_{w,v}=\{k\in I:h_k^{-1}w=v\}.
$$
Each class lies on the circle of center $v$ and radius $|w|$, so its size is at most $R=O(n^{3/4})$ by §1. Ordered distinct pairs in one class are precisely those producing center $w$. Two different classes (including across different $w$) have at most one common index: two direct inverse frames agreeing at two distinct inputs would coincide. Call a class large if its size exceeds $2\sqrt r$, and let $W_w$ be the total mass of large classes at $w$. For $W=\sum W_w$ and $b_0$ large classes,
$$
W^2/r\le W+b_0^2,\qquad b_0\le W/(2\sqrt r),\qquad W\le2r .
\tag{C6}
$$
Here the first inequality counts pairwise class intersections by Cauchy–Schwarz on the $r$ indices.

Fix $i,j$ giving $w$. For each $k$, the conjugate rotation has the same angle and center $h_k^{-1}w$. Let $F_k$ be its domain of inputs in $P$ taken into $P$.

*First, $k$ in a small class.* Write $E_w^s$ for the number of ordered distinct pairs of indices in the same small class at $w$. Then $\sum_w E_w^s\le r^2$ and, by [the real-line projection bound (I3)](incidences.md#3-a-bound-on-small-inverse-frame-classes),
$$
\sum_w (E_w^s)^{3/2}\ll r^{5/2}.
$$
For fixed $i,j$ giving $w$, write $Z=\sum_{k\text{ small at }w}|F_k|$. By Cauchy–Schwarz, $Z^2/m$ is at most the number of ordered triples $(x,k,l)$ with $x$ in both domains, $k,l$ small.

If the two images of $x$ have index gap at least $g$, each fixed $k,l$ gives only $O(B)$ inputs. Indeed the two rotations have the same angle, so the displacement between their images is fixed, and the first image is injective. These terms cost $O(Br^2)$. For smaller gaps fix $x$ and weight each output site by the number of these $k$ giving that output. Different centers give different outputs under a common nonzero rotation angle. Thus the sum of squares of the weights is at most the sum of squares of small class sizes, at most $r+E_w^s$. Each site has $O(B)$ sites within the short index gap, including itself. Summing products of weights over those ordered pairs costs $O(B(r+E_w^s))$ by twice the product being at most the sum of squares. Consequently
$$
Z^2/m\ll Br^2+Bm(r+E_w^s),\qquad
Z\ll m\sqrt B\sqrt{r+E_w^s}.
$$
Summing over the $E_w^s$ pairs $i,j$ in small classes and then over $w$ costs $O(m\sqrt B\,r^{5/2})$ by (I3).

*Next, $k$ in a large class and $i,j$ in a small class.* For a given $w$ there are at most $2r^{3/2}$ such ordered pairs $i,j$, at most $W_w$ choices of $k$ and at most $m$ inputs for each. Summing by (C6) costs $O(mr^{5/2})$.

*Finally, $i,j$ in one large class at $w$ and $k$ arbitrary.* Write $E_w$ for the number of ordered distinct pairs $i,j$ in the same large class at $w$, so $E_w\le R W_w$. For each such pair put $Z_{ij}=\sum_{k\in I}|F_k|$. Cauchy–Schwarz over the inputs and a split according to whether the centers coincide give
$$
Z_{ij}^2/m\le R Z_{ij}+
\sum_{\substack{k,l\in I\\v_k\ne v_l}}
r_P\big((1-A_{ij})(v_k-v_l)\big),
\tag{C7}
$$
where $v_k=h_k^{-1}w$, $A_{ij}=A_i A_j^{-1}$ and $1$ denotes the identity matrix. Indeed the displayed displacement is the difference of the images of a common input under the two same-angle rotations, and the first image is injective in the input. The term $R Z_{ij}$ pays for equal centers.

For fixed distinct $v_k,v_l$, set $a=v_k-v_l$. As a planar rotation $A$ varies the displacement $(1-A)a$ is injective in $A$ and lies on the circle of center $a$ and radius $|a|$. We have
$$
\sum_{v:\,|v-a|=|a|} r_P(v)\ll m^{4/3}.
$$
Indeed, this counts pairs $x,y\in P$ with $y$ on the circle centered at $x+a$ of radius $|a|$. These are $m$ distinct circles of a common positive radius; apply [the crossing bound (I1)](incidences.md#1-crossing-bounds).

Moreover each rotation matrix occurs for at most $W_w$ of the pairs $i,j$: for fixed $i$, specifying the rotation about $w$ determines the entire map $h_j$, hence $j$. So for fixed $k,l$ the sum of the corresponding displacement count in (C7) over all these $i,j$ is $O(W_w m^{4/3})$.

Put $Z_w=\sum_{i,j}Z_{ij}$ for these pairs. Summing (C7) over them, then using Cauchy–Schwarz when $E_w>0$, yields
$$
Z_w^2/(m E_w)\le R Z_w+O(r^2 W_w m^{4/3}),
$$
$$
Z_w\ll mR E_w+m^{7/6}r\sqrt{W_w E_w}
\ll mR^2 W_w+m^{7/6}r\sqrt R\,W_w.
$$
Sum using (C6). Combining all the contributions with (C5) and retaining $\lambda=r/m$ gives
$$
\frac{1}{K^2}\ll \frac{B\lambda}m+
\frac{\sqrt B\,\lambda^{3/2}}{\sqrt m}+
\frac{R^2}{m^2}+\frac{\sqrt R\,\lambda}{m^{5/6}}.
\tag{C8}
$$
For example the term $m\sqrt B\,r^{5/2}$ from the small classes divided by $rm^3$ is $\sqrt B\,\lambda^{3/2}/\sqrt m$.

## 5. Using both support bounds

Put $X=B^2q^8 n^{-1/2}=o(1)$ by (C2). For $0\le t\le2$,
$$
K^2\lambda^t\le B^2q^6(q\sqrt B)^{-t}
$$
by the minimum in (C4'). Multiply (C8) by $K^2$, use $m\ge n/q$ and $R\ll n^{3/4}$. In order the four terms are then at most constant multiples of
$$
\frac{B^{5/2}q^6}{n},\qquad
\frac{B^{7/4}q^5}{n^{1/2}},\qquad
X,\qquad
\frac{B^{3/2}q^{35/6}}{n^{11/24}}.
$$
The first two are at most $X$ eventually, using $B\le n$, $B,q\ge1$. The last is at most $X^{3/4}$. This contradicts (C8).
