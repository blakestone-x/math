# Review of general degree penalties

The statements hold for the reduced leaf problem, including both explicit examples. The critical result needs a sufficiently precise tail. All logarithms are base two except $\ln$. Assume $K\ge3$, independent uniform samples, $F(3)=0$, $F(d)\ge c>0$ for $d\ge4$, and no degree-two vertices or a nonnegative charge there.

## Envelope and count

Let $D$ be the largest internal degree, $k$ the count of internal vertices with degree at least four, and $R=\sum_{v\text{ internal}}(d_v-3)$. Root at a leaf centroid, necessarily internal. With $u_v$ the fraction of leaves below $v$, give each incoming edge length $1-u_v$ and write $L_v$ for root distance. Then $2\mathbb E L_{\rm leaf}=2\sum_{v\ne o}u_v(1-u_v)=2\,\mathrm{TW}/K^2$.

For $B_v=2^{-L_v}(1+2u_v)$, the children of fractions $t_i\le1/2$ satisfy
$$
\sum_i B_i\le 2^{-L_v}(a/2+3u_v/2+\sum_i t_i^2)
\le2^{-L_v}(a/2+2u_v),
$$
where $a$ is the child count. This uses $2^{t_i}\le1+t_i$ and $\sum t_i=u_v$. The root sends at most $d_o/2+2$, and each other internal vertex increases the total by at most $(d_v-3)/2$. Telescoping and Jensen give
$$
(K+2)2^{-\mathbb E L_{\rm leaf}}\le(7+R)/2.
$$
For $k\ge1$, $7+R\le kD+4\le2kD$. Thus with $M=\min_d[2\log(K/d)+F(d)]$ the objective is at least
$$
M+\sum_{v\ne v_{\max},\ d_v\ge4} F(d_v)-2\log k
\ge M+(k-1)c-2\log k.
$$
For $k=0$ it is at least $M+2\log(6/7)$. A degree-$d$ hub with evenly apportioned full binary arms has maximum leaf depth at most $1+\lceil\log(K/d)\rceil$, so $W_F\le M+4$. Consequently $k=O_c(1)$.

## Reduction under $F(d)\to\infty$

All high degrees except one have total charge at most $4+2\log k$. If $k\ge2$, the smallest high degree $b$ is therefore bounded. In a fixed-list Huffman representative the first high merge has $m\ge D$ groups and takes the lightest $b-1$ of total fraction at most $(b-1)/m$. Refine that center into cubic vertices. The existing cuts retain their masses and the $b-3$ new edges cost at most $2(b-3)(b-1)/m$ in total, saving $F(b)\ge c$. Thus $m$, hence $D$, is bounded. Every optimizing degree list either has bounded degrees or has just one high vertex, final in the Huffman representative. In the bounded case $m=2+\sum_{d_v\ge4}(d_v-2)$ is bounded as well. A fixed frontier at least this large and at least three suffices, including for all-cubic lists.

## One hub and logarithmic tails

For a single degree $d\ge4$ and cubic remainder put $h=\lfloor\log(K/d)\rfloor$, $y=K/2^h$, $z=d/y\in(1/2,1]$. Use $w_i\in[1,2]$ and $U$ from phase.tex. Adding the $d$ hub edges to the binary queue cost gives
$$
J_d=2h+4(1-z)+2+2/K+F(d)-E_d,\qquad
E_d=\frac{4\sum w_i^2+2U(y)}{y^2},\qquad
\frac4d\le E_d\le\frac8d+\frac2{3d^2}.
$$
These bounds use $\sum w_i=y$, Cauchy, $w_i^2\le2w_i$ and $0\le U\le1/3$. In particular $J_K=2-2/K+F(K)$.

Suppose $F(d)=\beta\log d+C$ eventually. Put $g_\beta(z)=4(1-z)+\beta\log z$.

* For $\beta>2$, the bound using the actual $D$ gives $W_F\ge2\log K+(\beta-2)\log D+C-O_c(1)$ for $D$ in the tail. The cubic competitor bounds $D$.
* For $0<\beta<2$ the star forces $D\to\infty$ uniformly since bounded $D$ costs $2\log K+O(1)$. Thus only one high vertex is possible eventually. The difference from the star is $(2-\beta)h+g_\beta(z)+4/K-E_d$. Concavity yields $g_\beta(z)\ge2(2-\beta)(1-z)$, excluding $h\ge1$ as $d=D\to\infty$. For $h=0$, $U(K)=0$ and $\sum w_i^2=3K-2d$, giving
$$
J_d-J_K=g_\beta(d/K)-8(1-d/K)/K\ge[2(2-\beta)-8/K] (1-d/K).
$$
This proves uniqueness of the star for large $K$ without a marginal estimate.
* For $\beta=2$, subtracting $2\log K+C+2+2/K$ leaves $g_2(z)-E_d\ge-8/d-2/(3d^2)$. Fix an integer $B\ge4$ in the exact tail and take $h=\lfloor\log(K/B)\rfloor$, $y=K/2^h\in[B,2B)$, $d_0=\lfloor y\rfloor$. This exponent is correct since $d_0\le y<2d_0$. By $\ln z\le z-1$,
$$
g_2(d_0/y)-E_{d_0}
\le(4-2/\ln 2)(1-d_0/y)-4/d_0
\le-2/(d_0\ln2)<-1/(B\ln2).
$$
This uniform gap excludes diverging degrees by the reduction above. It also survives an additive $o(1/d)$ tail error.

## Exact examples with $\lambda=4,5$

Take $K\ge64$, $F(d)=2\log d$ for $4\le d<64$ and $F(d)=2\log d-8+\lambda/d$ above. Here $c=4$. Subtract $2\log K$ throughout. The star residual is $-6+(\lambda-2)/K$. For $k=0$, Jensen gives at least $2\log(2/7)$. If $D<64$ and $k\ge1$, it gives at least $2-2\log(k+4/D)+4(k-1)\ge0$, since $\log(k+1)\le k$. For $D\ge64$ and $k\ge2$, the residual exceeds or equals
$$
-6+4(k-1)-2\log(k+4/D)\ge-6+2(k-1)-2\log(9/8),
$$
which exceeds the star residual. This uses $7+R\le kD+4$, $k+4/D\le9k/8$, and $\log k\le k-1$.

For a single high vertex let $b=\{y\}(1-\{y\})$. The queue gives $\sum w_i^2=3y-2d-b$. The series satisfies $U(y)\le b$ by $\tau^2\le\tau/2$ and $b(y)=\tau(y)/2+b(2y)/4$. Thus
$$
J_d-[2\log K-6+2/K+(\lambda-4)/d]
=g_2(z)-4(2z-1)(1-z)/d+(4b-2U(y))/y^2
\ge(1-8/d)(z-1/2)(1-z).
$$
Indeed $g_2(z)-(z-1/2)(1-z)$ is concave with both endpoints zero. Since $z>1/2$, equality in the comparison to the bracket holds exactly at $z=1$, where $b=U=0$. Hence $\lambda=5$ gives only the star. For $\lambda=4$ precisely the lists $d=K/2^h\ge64$ for integral $h\ge0$ attain the minimum. These examples show why an additive $O(1/d)$ error can change the critical conclusion.

## Equality of shapes for $\lambda=4$

The zero-internal-weight limit alone establishes existence of a Huffman representative. To exclude extra tied shapes at $K=d2^h$, root at the hub. If an edge has $m$ descendant leaves it has $m-1$ descendant cubic vertices. Give every internal vertex weight $\epsilon>0$ and write $a=1+\epsilon$. The unnormalized weighted cut product is
$$
(am-\epsilon)(a(K-m)-(d-2)\epsilon)
=a^2m(K-m)-a\epsilon[(d-3)m+K]+(d-2)\epsilon^2.
$$
The perfect arms remain Huffman for these weights, since equal powers of two can be merged level by level. If a different tree tied the perfect arms at zero, its larger $\sum_e m_e$ would strictly improve the perturbed sum since $d>3$, contradicting positive-weight Huffman optimality. Indeed $\sum_e m_e$ is total leaf depth. For depths $l_i$, Kraft gives $\sum_i2^{-(l_i-1)}=d$. Strict Jensen gives average depth at least $1+h$, with equality only for equal depths. A full binary forest with all leaves at that depth has exactly the perfect arms, up to isomorphism.
