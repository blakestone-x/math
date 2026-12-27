# Weighted neighborhoods for the pinned problem

**27 December 2026.** The first lemma is combinatorial. Its applications below assume [Zou v1, Corollary 1.2](https://www.proofforum.org/abs/PF:2026.000053), a proposed polylogarithmic pinned estimate, and specified steps of [Price v1](https://hexagonmath.org/pdf/2612.03581v1). Neither preprint is certified here. We separate the geometric argument from those inputs.

## 1. A weighted completion lemma

Let $A$ be a finite planar set. Write $D_x(A)$ for its positive distance count at $x$. Partition some undirected nonloop edges on $A$ into simple graphs $G_i$ called layers. Write $d_i(x)$ for the degree in one layer. For each positive degree take the following subset **of points**, including its center:
$$
 B_{ix}=\{x\}\cup\{y:xy\in G_i,\ d_i(y)\le d_i(x)\}.
$$
Let $C_i$ be the union of all ordered distinct pairs from within the $B_{ix}$ for this $i$. Suppose $|B_{ix}|\le M$. Allow a set of $E_0$ exceptional incidences $(i,y,z)$ with $(y,z)\in C_i$. Assume that for each pin $y$ and each positive distance $s$, at most $b$ indices $i$ occur among the nonexceptional incidences with $|y-z|=s$. Define
$$
 \Phi(M)=\inf_{2\le|B|\le M}
 \frac{\sum_{y\in B}D_y(B)}{|B|(|B|-1)}
$$
over planar sets. If $m=\sum_i\sum_x d_i(x)$ counts ordered retained edges, then
$$
 2b\sum_{y\in A}D_y(A)+2E_0 \ \ge\ \tfrac14 m\,\Phi(M).     \tag{1}
$$

Give $B_{ix}$ weight $1/d_i(x)$. Each $y$ belongs to sets in a given layer of total weight at most two. Its own center costs at most one. Each other center contributing at $y$ is a neighbor of degree at least $d_i(y)$, and there are at most $d_i(y)$ of them. Thus summing the weighted local pin counts is bounded above by the left side, charging any exceptional witnesses individually. Put $a_{ix}=|B_{ix}|-1$. Each edge contributes at least once to $\sum a_{ix}$. The lower bound is
$$
 \Phi(M)\sum_{i,x}\frac{a_{ix}^2}{d_i(x)}
 \ \ge\ \Phi(M)\frac{(\sum a_{ix})^2}{m}
 \ \ge\ \tfrac14 m\Phi(M)
$$
when $m>0$, proving (1). All sums with inverse degrees omit zeros. There is no need for the edges between neighbors to be retained edges. Controlling the *new* incidences in $C_i$ is essential.

We use $\Phi(M)\gg(\log(2M))^{-C_{\rm p}}$ only for these completed sets. It is the input from Zou. Using a lower bound for a whole planar set directly on an arbitrary subgraph of its pairs would be unjustified.

## 2. A scalar overlap estimate

Use the absolute log height **multiplied by the field degree** as in §22.1 of Price. Thus
$$
 h(u)=\log N\operatorname{den}_K(u)+\sum_\sigma\log^+|\sigma u|.
$$
For all nonzero scalars of $K$, $h(1/u)=h(u)$ by the product formula, $h(uv)\le h(u)+h(v)$ and $h(1-u)\le h(u)+d\log2$ for $u\ne1$, where $d=[K:\mathbb Q]$. A nonzero order forces $h(u)\ge\log N\mathfrak p$ at that prime. The number of elements of height at most $H$ in this fixed field is $\le\exp(O(d^2(H+1)))$, by clearing with the denominator norm and counting characteristic polynomials as in §22.2.

Equation (22.4) extends to **all nonzero scalars** in $K$. Specifically if $|V|=m$, $|V-V|\le m e^\kappa$, $\kappa\ge1$, and $2(V-V)$ contains a nonconstant progression of length $N$, then
$$
 |V\cap(uV+t)|\le m\exp(C\kappa-c\min(\log N,h(u))/d).         \tag{2}
$$
In the covering proof there, writing $D=V-V$ and $\eta=|V\cap(uV+t)|/m>0$, the triangle inequality through the overlap gives $|V-uV|\le m e^{2\kappa}/\eta$. Cover $2D+uD$ by at most $Q_0=(e^\kappa/\eta)^{O(1)}$ translates of $D$ by the usual sumset bound on $V\cup uV$ and disjoint translates of $V$. Iterating (starting with a translate cover of $2D$) covers $\sum_{i=0}^{j-1}u^i(2D)$ by $Q_0^j$ translates of $D$.

If $\log N\operatorname{den}_K(u)\ge h(u)/2$, the absolute **leading** coefficient $c_0$ of the primitive integer minimal polynomial is at least $\exp(h(u)/(2d))$ since $c_0u$ is integral. Choose $\min(N,c_0)$ consecutive values of the progression in each summand. A collision gives, after canceling offsets and dividing by the step, a nonzero integral polynomial vanishing at $u$ with absolute leading coefficient strictly below $c_0$. This contradicts Gauss's lemma. There is no need for a reciprocal minimal polynomial. Otherwise some $|\sigma u|\ge\exp(h(u)/(2d))$ and $\min(N,\lfloor|\sigma u|\rfloor)$ choices give uniqueness by leading term dominance. In either case let $j\to\infty$ in the count of these sums against $Q_0^j|D|$. This proves (2) up to absolute rounding constants.

## 3. Two devices for constructing the layers

Write $v$ for an oriented difference. Reversal changes no ideal orders. Suppose a layer fixes all the orders off a set $S_0$ above $\log p>Y$ (relative to a common fractional ideal if needed). Call this data $J$. Suppose every two oriented edge differences $v,w$ in the layer satisfy $h(w/v)\le H$ with $H+d\log 2<Y$.

* A star at one point has at most $\exp(O(d^2(H+1)))$ neighbors by dividing by any one incident displacement and counting scalars.
* The new difference between neighbors is $v(1-w/v)$. It has the same $J$ by the height bound. Consequently any passing conditions using only those orders are inherited.
* If the layer also fixes an affine line $x+vF$ over a subfield $F\subset K$, all new pairs determine this very line. Here the points are elements of $K$ and the line is a translate of a one-dimensional $F$-subspace.

For later use, suppose $F$ is proper. Let $p$ be unramified in $K$. Suppose two nonzero displacements in such a line have, individually, nonnegative relative orders above $p$, supported on at most one prime, of degree one. Then their relative order vectors agree. Indeed the ratio belongs to $F$. A nonzero order in $F$ shifts all primes above that place in the same direction. The vector on the larger side would have to be positive throughout that fiber. A single degree-one prime cannot be the whole fiber by the degree formula and lack of ramification. This proof permits the relative ideal itself to be defined only over $K$.

The comparison of different-length displacements in (2) and the bounded weight at each neighbor in (1) are what allow the applications to arbitrary numbers of branches.
