# Evaluated three-distance frame inequality

This note gives the constants needed from the [frame argument of batch 1640](../rare-distance-quarter-power-growth-1640/conics.md). Use the assumptions at (5) in [the transfer proof](theorem.md), with $R=2^{16}n^{3/4}$, $q=n/m$ and $g=2B+2$. The test sites are exactly the $m$ owners in $P$.

## 1. Record supports

For an owner $i$, let $B_i$ be the **set** of ordered three-distance records kept there. Since the first two centers differ, each record has at most two preimages at that owner. We have
$$
\sum_i |B_i|\ge m^2/4,\qquad
\left|\bigcup_i B_i\right|\le Tm,\qquad T=2^{36}Bq^3 .
$$
The first distance has at most $n$ possible ranks and each other one at most $2^{18}q\sqrt B$ given the first, by the $2^{16}q\sqrt B$ rank width.

Ordered triples have the same shape if related by an isometry, possibly reversing orientation. Two different shapes have at most $R$ common records. Indeed, as in [batch 1640, conics §1](../rare-distance-quarter-power-growth-1640/conics.md), after translation a record at $(0,u,v)$ determines $|x|^2$ and the differences $\delta_u=|u|^2-2u\cdot x,\ \delta_v=|v|^2-2v\cdot x$. For two noncollinear triples the differences determine an invertible affine comparison $x'=Mx+t$ between tests. The polynomial $|Mx+t|^2-|x|^2$ is nonzero, since otherwise $t=0$ and the orthogonal $M$ carries both partners to their counterparts. For a collinear triple $v=su$ the relation $\delta_v=s\delta_u+s(s-1)|u|^2$, $s\notin\{0,1\}$, cuts out a line on a noncollinear other triple. For two collinear triples either their relations coincide, giving the same shape, or there is at most one common value of $\delta_u$, again a line constraint. The bound follows in every case by the zero-set cap on $P$.

For a record held at $s$ owners let $h$ be the largest number of them in one shape. Retain that record at just the owners of one maximizing shape. The number of ordered cross-shape owner pairs for it was at least $s(s-h)$. By Cauchy–Schwarz the total erased mass is therefore at most
$$
\sqrt{Tm\cdot m^2 R}\le m^2/16 ,
$$
since $TR/m=2^{52}Bq^4 n^{-1/4}\le2^{-55}$ by (5). The surviving supports are disjoint between shapes. Dropping shapes with support greater than $64T$ times their owner count costs at most $m/64$ owners and hence $m^2/64$ records with multiplicity. Some remaining shape on $r_0$ owners has retained at least $r_0m/32$ records with multiplicity.

Take direct isometries $h_i(x)=A_i(x-i)$ moving the owner to zero and its first partner onto the positive horizontal axis. The second partner then has at most two positions. Keep a choice carrying at least $r_0m/64$ records, with owner set $I$ of size $r\ge r_0/64$. Write $D_i\subseteq h_i(P)$ for the images of tests giving retained records, $\lambda=r/m$ and
$$
K_0=Bq^3\min\{1,1/(\lambda q\sqrt B)\}.
$$
Then
$$
\sum_{i\in I}|D_i|\ge rm/64,\qquad
\left|\bigcup_{i\in I}D_i\right|\le2^{49}K_0 r .
\tag{F1}
$$
Indeed each record gives at most two images in the common frame, so the support is at most $128T r_0\le2^{49}Bq^3r$. Also the first two distances alone determine at most two normalized images, giving at most $2^{19}nq\sqrt B=2^{19}rBq^3/(\lambda q\sqrt B)$. This second bound is used only after fixing the shape.

## 2. Inverse-frame classes

For each $w$ group $i\in I$ by $v=h_i^{-1}w$. A pair of different indices can share a class for at most one $w$, since two direct isometries agreeing on two inputs coincide. In particular distinct classes of size at least two, even across different $w$, intersect in at most one index. Each such class lies on the circle centered at $v$ of radius $|w|$, nonzero because $h_i^{-1}0=i$. Thus it has size at most $R$.

Call a class large if its size exceeds $2\sqrt r$. For each $w$ put $W_w$ equal to the sum of its large class sizes, and $W=\sum W_w$. With $b$ large classes, Cauchy–Schwarz on the $r$ indices gives
$$
W^2/r\le W+b^2,\qquad b\le W/(2\sqrt r),\qquad W\le2r.
\tag{F2}
$$

For the small classes of sizes $a$ at $w$, let $E_w^s=\sum a(a-1)$. We need
$$
\sum_w E_w^s\le r^2,\qquad \sum_w(E_w^s)^{3/2}\le 2^{25}r^{5/2}.
\tag{F3}
$$
For the second inequality, use the real-line projection of [batch 1640, incidences §3](../rare-distance-quarter-power-growth-1640/incidences.md). In complex coordinates the lines $v=\beta_i w+\gamma_i$ have $|\beta_i|=1$. Rotate the $v$-plane by one phase avoiding slope $-1$, then take coordinates $v+w,-\mathrm i(v-w)$ so all slopes become real. Apply the same generic real-linear functional to both complex coordinates. Distinct parallel intercepts and the finitely many distinct intersection points stay distinct by avoiding finitely many forbidden directions. All original incidences persist.

For integers $t\ge2$, at most $2^{18}(r^2/t^3+r/t)$ real points lie on at least $t$ of the resulting lines: use line pairs if $t<32$, otherwise absorb the point term of [the crossing bound (A1)](occupancy.md#1-crossings) and take twice the larger remaining term. By the power mean inequality,
$$
(E_w^s)^{3/2}\le \sqrt r\sum_{2\le a\le2\sqrt r}a^{5/2}
$$
summing over its small classes (with weights $a$). For dyadic $2\le t\le2\sqrt r$ the latter powers in $[t,2t)$ summed across $w$ are at most $2^{21}(r^2t^{-1/2}+rt^{3/2})$. The geometric sums of $t^{-1/2}$ and $t^{3/2}$ are at most $3$ and $5r^{3/4}$ respectively. This gives (F3).

## 3. Rectangular frame count

Let $N_{zk}$ count $i\in I$ with $h_i z\in D_i\cap D_k$ for $z\in P,\ k\in I$. By two applications of Cauchy–Schwarz and (F1),
$$
\sum_{z,k}N_{zk}=\sum_{i,k}|D_i\cap D_k|\ge 2^{-61}rm^2/K_0,\qquad
S:=\sum_{z,k}N_{zk}^2\ge 2^{-122}rm^3/K_0^2 .
\tag{F4}
$$
A contribution from $i,j,z,k$ maps $h_k^{-1}h_j z\in P$ to another site of $P$ under $h_k^{-1}h_i h_j^{-1}h_k$. For fixed $i,j,k$ those inputs are injective in $z$.

**Translations.** For $U\subseteq P$ let $r_U(v)$ count ordered pairs with displacement $v$. Pairs with index gap at least $g$ have multiplicity at most $4B$ for each vector; there are at most $2g|U|$ other pairs of multiplicity at most $|U|$. Thus $\sum_v r_U(v)^2\le 2^5 B|U|^2$ by squaring the sum of the two parts. For $I_A=\{i\in I:A_i=A\}$, pairs $i,j$ from $I_A$ give translations by $A_k^{-1}A(j-i)$. At fixed $A,k$ Cauchy–Schwarz gives
$$
\sum_v r_{I_A}(v)r_P(A_k^{-1}Av)\le2^5B|I_A|m .
$$
Summing contributes at most $2^5Br^2m$, identities included.

**Rotations.** Each pair with different rotation matrices gives a nonidentity rotation $h_i h_j^{-1}$ about a unique $w$; these are exactly distinct pairs in a single inverse-frame class at $w$. Its conjugate by $h_k$ as above has the same angle and center $v_k=h_k^{-1}w$. Write $F_k$ for the set of its inputs from $P$ whose images lie in $P$.

First let $i,j$ be in one small class. Sum $Z=\sum_{k\ \mathrm{small}}|F_k|$ over $k$ in small classes at this $w$. Cauchy–Schwarz on inputs bounds $Z^2/m$ by the sum over $k,l$ of $|F_k\cap F_l|$. For common inputs whose images have index gap at least $g$, there are at most $4B$ per $k,l$ because image displacement is fixed and the first image is injective. For the smaller gaps, at each input weight each output by the number of $k$ giving it. Different centers give different outputs for the common nonzero angle, so the sum of squared weights is at most $r+E_w^s$. Each site has at most $2g\le8B$ outputs at a short index gap including itself. Using $2xy\le x^2+y^2$ gives
$$
Z^2/m\le 4Br^2+8Bm(r+E_w^s),\qquad
Z\le4m\sqrt B\sqrt{r+E_w^s}.
$$
Summing over $E_w^s$ pairs at every $w$ costs at most $2^{28}m\sqrt B\,r^{5/2}$ by (F3). The terms for $k$ in large classes cost at most $4mr^{5/2}$ separately, since $E_w^s\le2r^{3/2}$ and (F2) holds.

Finally let $i,j$ belong to one large class and allow **all** $k$. At $w$ write $E_w$ for the number of these ordered distinct pairs, so $E_w\le R W_w$. Write $A_{ij}=A_i A_j^{-1}$ and $Z_{ij}=\sum_{k\in I}|F_k|$. As above, but charging equal centers using the class cap $R$,
$$
Z_{ij}^2/m\le R Z_{ij}+\sum_{v_k\ne v_l} r_P\big((1-A_{ij})(v_k-v_l)\big),
\tag{F5}
$$
where the sum counts ordered $k,l$ and $1$ is the identity matrix. For fixed $v_k-v_l=a\ne0$ the vector $(1-A)a$ varies injectively with the rotation $A$ on the circle of center $a$ and radius $|a|$. The sum of $r_P$ there is at most $48m^{4/3}$ by (A1) on the $m$ distinct circles about $x+a$, $x\in P$. Each rotation at $w$ occurs for at most $W_w$ of these pairs, since specifying $i$, center and angle determines $h_j$. Thus with $Z_w=\sum_{i,j}Z_{ij}$ over these pairs, (F5) and Cauchy–Schwarz yield for $E_w>0$
$$
Z_w^2/(m E_w)\le R Z_w+48 r^2 W_w m^{4/3},
\qquad
Z_w\le m R^2 W_w+8m^{7/6}r\sqrt R\,W_w .
$$
Here we used $z^2\le az+b\Rightarrow z\le a+\sqrt b$ for nonnegative quantities, then $E_w\le R W_w$. Summing with (F2) finishes the rotation bound.

## 4. Contradiction

Dividing the upper bounds and (F4) by $rm^3$ gives
$$
\frac{2^{-122}}{K_0^2}
\le 2^5\frac{B\lambda}{m}
+2^{29}\frac{\sqrt B\,\lambda^{3/2}}{\sqrt m}
+2\frac{R^2}{m^2}
+2^4\frac{\sqrt R\,\lambda}{m^{5/6}} .
$$
Set $X=B^2q^8n^{-1/2}\le2^{-214}$ by (5). For $0\le t\le2$ we have $K_0^2\lambda^t\le B^2q^6(q\sqrt B)^{-t}$ from the minimum in $K_0$. Multiply the inequality by $K_0^2$ and use $m=n/q$ and $R=2^{16}n^{3/4}$. The resulting terms are at most
$$
2^5 B^{5/2}q^6/n,\quad
2^{29} B^{7/4}q^5/n^{1/2},\quad
2^{33}X,\quad
2^{12}B^{3/2}q^{35/6}/n^{11/24}.
$$
Without the numerical powers of two, the first two are at most $X$ by $1\le B\le n,\ q\ge1$, the last at most $X^{3/4}$. Thus $2^{-122}\le 2^{34}X^{3/4}\le2^{34-214\cdot3/4}$, impossible.
