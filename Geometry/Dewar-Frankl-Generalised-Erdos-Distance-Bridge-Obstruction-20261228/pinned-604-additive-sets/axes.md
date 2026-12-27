# Perpendicular directions and pinned distances in additive boxes

Research draft, 27 December 2026. The argument below is elementary and self-contained. Priority is provisional.

Let $b_1,\ldots,b_d\in\mathbb C$ be linearly independent over $\mathbb Q$, $d\ge1$. Write $V=\sum_i\mathbb Q b_i$, $\Gamma=\sum_i\mathbb Z b_i$, and

$$
 B_R=\left\{\sum_i m_i b_i:m_i\in\mathbb Z,\ \max_i |m_i|\le R\right\}
$$

for integers $R\ge1$. We allow a common translation of the box by translating the pin as well. The generators may vary with $R$. We call $V$ exceptional if $V=cK$ for some $c\in\mathbb C^\times$ and some number field $K\subset\mathbb C$ with $\overline K=K$ and $K\not\subset\mathbb R$. The condition refers to the given embedding. In particular **odd rank is never exceptional**, since complex conjugation would give an extension of degree two over its fixed field.

## Theorem

For **every** $p\in\mathbb C$, put

$$
 E_p(B_R)=\#\{(x,y)\in B_R^2:|x-p|=|y-p|\}.
$$

Define $J=\lfloor\log_2(4R)\rfloor$, let $L=1$ when $V$ is nonexceptional and $L=J+1$ otherwise, and take $C_d=3^d+5^d+8d^2\,60^d$. Then

$$
 E_p(B_R)\le C_d R^d L.
$$

Consequently if $P\subset B_R$ has $n\ge2$ points and $n\ge\delta |B_R|$, every point of the plane sees at least $\delta n/(4C_d L)$ distinct positive distances into $P$. Neither the pin nor the box generators enter the constant. The logarithm in the exceptional energy estimate by itself gives only $n/\log n$ at fixed density.

## Proof

For a real line $\ell$ through zero let $\ell^\perp$ be its perpendicular through zero. Put

$$
 a=a(\ell)=\dim_{\mathbb Q}(V\cap\ell),\qquad
 b=a(\ell^\perp).
$$

These two subspaces intersect trivially, so $a+b\le d$. We write $H(\ell)$ for the least nonzero coefficient sup norm of a point of $\Gamma\cap\ell$, or infinity if none exists. Put $N(\ell)=|B_{4R}\cap\ell|-1$.

For $x\ne y$ write $u=x-y$ and $t=x+y$. Equality of the two radii says $t\in 2p+\ell^\perp$ where $\ell=\mathbb R u$. For fixed $u$, if an admissible $t_0$ exists, all $t-t_0$ belong to $B_{4R}\cap\ell^\perp$. A pair $(u,t)$ recovers $x,y$ uniquely. Including the diagonal, we obtain

$$
 E_p(B_R)\le |B_R|+|B_{2R}|+\sum_\ell N(\ell)N(\ell^\perp).
 \tag{1}
$$

In particular the external pin contributes no extra factor. The sum counts only lines with both heights finite and at most $4R$.

For a contributing line, if $2^j\le H(\ell)<2^{j+1}$ with $0\le j\le J$, then

$$
 N(\ell)\le (1+8R/2^j)^a\le(12R/2^j)^a.
 \tag{2}
$$

Indeed, in coefficient space the integral vectors on $\ell$ span a real subspace of dimension $a$, since ranks of rational matrices over $\mathbb Q$ and $\mathbb R$ agree. Balls of radius $H(\ell)/2$ in the induced sup norm around distinct such vectors have disjoint interiors. Compare their $a$-dimensional volumes inside the ball of radius $4R+H(\ell)/2$. This uses coefficient space even when $\Gamma$ is dense in the plane.

There are at most $(5\cdot2^j)^d$ lines with $H(\ell)<2^{j+1}$, since each has a nonzero integer witness of that height. We improve this count by a power when $a+b=d$ and $V$ is nonexceptional.

### The directions with $a+b=d$

Suppose at least one such direction exists. For each one, the reflection $S_\ell$ in $\ell$ preserves $V$, since it acts by $+1$ and $-1$ on the two summands of $V$. Fix one such reflection $S$. The set

$$
 F=\{\alpha\in\mathbb C:\alpha V\subseteq V\}
$$

is a field of degree at most $d$ over $\mathbb Q$. In fact the ring embeds as a rational vector space in $V$ by evaluation at any nonzero vector, and multiplication by a nonzero element maps $V$ bijectively onto itself. Because $S(\alpha z)=\bar\alpha S(z)$, we have $\bar F=F$.

The product $S_\ell S$ is multiplication by a scalar $\lambda\in F$ of modulus one. If $F\subseteq\mathbb R$ then $\lambda=\pm1$, giving at most two possible axes. Otherwise choose $0\ne\tau\in F$ with $\bar\tau=-\tau$. There is an $F$-basis $e_1,\ldots,e_m$ of $V$ fixed by $S$, since

$$
 z=\frac{z+Sz}{2}+\tau\frac{z-Sz}{2\tau}
$$

writes every element as an $F$-linear combination of fixed vectors. If $m=1$ then $V=e_1F$ is exceptional. Thus for nonexceptional $V$ we have $m\ge2$ in this case.

Write $z=\sum_i\alpha_i e_i$ with $\alpha_i\in F$. For $z$ on either $\ell$ or $\ell^\perp$, we have $\lambda Sz=\pm z$. It follows that

$$
 \alpha_1\bar\alpha_2-\bar\alpha_1\alpha_2=0.
 \tag{3}
$$

The left side is one fixed quadratic polynomial in the original $d$ rational coefficients of $z$, because each coordinate and its conjugate are rational-linear functions of those coefficients. It is nonzero as a polynomial, by evaluation at $e_1+\tau e_2$. By the elementary Schwartz–Zippel grid bound it has at most $2(5\cdot2^j)^{d-1}$ integral zeros of height below $2^{j+1}$. The grid bound follows by induction on the number of variables, separating the exceptional fibers where the leading coefficient vanishes and applying the univariate root bound to all other fibers. Counting witnesses now gives at most $5^d 2^{(d-1)j}$ possible axes, including the earlier real-field case. The polynomial can depend on the generators. Its degree and the bound do not.

### Summation

In (1) orient each pair with the smaller height scale $j$ first and the larger $k$ second, paying a factor at most two for interchanging perpendicular lines. For fixed $a,b\ge1$ the contribution is at most

$$
 2\cdot 5^d(12R)^{a+b}
 \sum_{j=0}^J2^{(s-a)j}\sum_{k=j}^J 2^{-bk}
 \le 4\cdot 5^d(12R)^{a+b}
 \sum_{j=0}^J 2^{(s-a-b)j},
$$

where $s=d-1$ if $a+b=d$ and $V$ is nonexceptional, and $s=d$ otherwise. For $a+b<d$ the last sum is at most $2(4R)^{d-a-b}$. For $a+b=d$ it is at most two in the nonexceptional case and at most $J+1$ in general. Summing at most $d^2$ choices of $a,b$ and adding the first two terms of (1) proves the stated estimate.

For any $A\subset B_R$ the number of positive radii from $p$ to $A$ is at least

$$
 \frac{(\max\{|A|-1,0\})^2}{C_d R^d L}
 \tag{4}
$$

by Cauchy–Schwarz applied to the positive radial multiplicities. This proves the pinned conclusion.

## Graph consequences

Let $G$ be a fixed connected simple graph on $v$ vertices. Record the ordered lengths of its labeled edges on injective assignments to $P$. If $n\ge 2v$, then for every root vertex and **every prescribed image in $P$**, the number of records is at least

$$
 \left(\frac{\delta n}{4 C_d L}\right)^{v-1}.
$$

Grow a rooted spanning tree one new vertex at a time. For each retained partial drawing the unused points give at least this base number of lengths from the parent by (4), since at least $n-v+1$ points remain. Choose one extension per distinct length. Distinct earlier records persist. The other edges of $G$ preserve these distinctions.

Even without a pin the number is at most $|B_{2R}|^{v-1}\le(2^d n/\delta)^{v-1}$ by subtracting the root position. Thus for nonexceptional $V$ the order is exactly $\Theta_{d,\delta,G}(n^{v-1})$ for all such graphs, including trees. This conclusion is independent of the separate bridgeless graph draft. The argument here does not prove the sharp logarithmic power in exceptional boxes.

## Scope and related work

The rank-two nonarithmetic lattice case has stronger known multiplicity bounds for displacement vectors. See Kühnlein's criterion as recorded in [Moree and Osburn, *Two-dimensional lattices with few distances*](https://maths.ucd.ie/~osburn/lattices.pdf#page=4) and [Lu and Meng, Lemma 5.1 and Corollary 5.2](https://cdm.ucalgary.ca/article/download/76744/58629/272969#page=6). The graph question comes from [Dewar et al., §6.4](https://arxiv.org/html/2505.06590v1#S6.SS4). Recent manuscripts on sets with few ordinary distances include [Goel](https://hexagonmath.org/2612.04101v2) and [*Arithmetic rigidity of planar sets with few distinct distances*](https://hexagonmath.org/2612.04304v3). Neither is used in this proof.

The theorem concerns positive-density subsets of balanced coefficient boxes. Arbitrary planar sets need not admit such a description at bounded rank and density. No proof for unrestricted planar sets or claim of settled novelty is made here.
