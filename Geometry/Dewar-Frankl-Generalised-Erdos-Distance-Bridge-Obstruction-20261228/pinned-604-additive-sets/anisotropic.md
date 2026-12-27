# Unequal side lengths and the scales that can lose a logarithm

This extension uses the perpendicular-direction argument and the quadratic polynomial in [the balanced-box proof](axes.md). No sieve or graph theorem is used.

Take $\mathbb Q$-independent $b_1,\ldots,b_d\in\mathbb C$ and positive integers $r_1\ge\cdots\ge r_d$. Let

$$
 B=\left\{\sum m_i b_i:m_i\in\mathbb Z,\ |m_i|\le r_i\right\},\qquad R_i=4r_i.
$$

Write $B(t)$ for the coefficient box with bounds $tR_i$, so $B(1/4)=B$. For $0\le j\le \lfloor\log_2 R_1\rfloor$ let $s_j=\#\{i:R_i\ge 2^j\}$ and $V_j=\sum_{i\le s_j}\mathbb Q b_i$. Let $q$ count indices $j$ for which $V_j$ is a scalar multiple of a nonreal number field stable under complex conjugation.

**Proposed bound.** For every $p\in\mathbb C$,

$$
 E_p(B)\le\left[1+2^d+24^d(12d+2q)\right]|B|.
 \tag{1}
$$

In particular the energy is $O_d(|B|\log(2r_1))$ for all these boxes, and $O_d(|B|)$ whenever none of the active spans is exceptional. More generally a bounded number of exceptional scales suffices. For example, when the longest side is much longer than all the others, the range with only one active coordinate costs a bounded amount regardless of its length.

**Proof.** As in (1) of the balanced-box proof,

$$
 E_p(B)\le |B|+|B(1/2)|+\sum_\ell N(\ell)N(\ell^\perp),
 \qquad N(\ell)=|\ell\cap B(1)|-1,
$$

where the sum is over real lines through zero. The first two terms are at most $(1+2^d)|B|$. Only pairs with both factors positive matter.

For each line write $a_\ell(t)=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}(\ell\cap B(t))$. We have the elementary inequality

$$
 |\ell\cap B(1)|\le \prod_{k\ge0}2^{a_\ell(2^{1-k})}.
 \tag{2}
$$

Indeed, sort the integer coefficient vectors on this line into residue classes modulo $2^k$. In each occupied class subtract one representative and divide by $2^k$. The resulting integer vectors have images in $\ell\cap B(2^{1-k})$. Their rank modulo two is at most their rational rank, by minors. Thus at most $2^{a_\ell(2^{1-k})}$ classes modulo $2^{k+1}$ lie over this class. For large $k$ all original vectors are distinguished, proving (2).

Assign an ordered pair $(\ell,\ell^\perp)$ to the largest $j$ for which at least one of its lines has a nonzero vector in $B(2^{-j})$. Put

$$
 M_j=\prod_i\max(1,2^{-j}R_i),\qquad
 D_j=\sum_{h=1}^j \left(s_h-a_\ell(2^{-h})-a_{\ell^\perp}(2^{-h})\right).
$$

All deficits are nonnegative since the two rational spans are disjoint subspaces of $V_h$. As $M_{h-1}/M_h\ge 2^{s_h}$, applying (2) to both lines gives

$$
 N(\ell)N(\ell^\perp)\le4^d(M_0/M_j)\,2^{-D_j}.
 \tag{3}
$$

Here the scales $2$ and $1$ together cost at most $4^d$. All scales below $2^{-j}$ have rank zero. There are at most $2|B(2^{-j})|\le2\cdot3^d M_j$ possible ordered pairs at $j$, using any nonzero witness on either line. In particular all exceptional indices together cost at most $2q\,12^d M_0$.

Group the other indices into consecutive intervals $[u,v]$ with the same active rank $s$. There are at most $d$ such intervals, since active spans are nested and determined by their dimensions. Within one interval put $W=V_u$. There are two cases.

* If $\dim_{\mathbb Q}(W\cap\ell)+\dim_{\mathbb Q}(W\cap\ell^\perp)<s$, then $D_j\ge j-u$. The witness count and (3) give at most $4\cdot12^d M_0$ over the interval, using $\sum_{j=u}^v2^{u-j}\le2$.
* If the dimension sum equals $s$, the reflection argument for $W$ in the balanced-box proof applies. Either there are at most two axes or all witnesses on either axis lie on a fixed nonzero quadratic in the $s$ active integer coordinates. The number of ordered pairs at $j$ is at most $4\cdot3^d M_j\,2^j/R_s$. Indeed the rectangular Schwartz–Zippel bound gives at most twice the grid cardinality divided by its shortest side, and the shortest cardinality is at least $2^{-j}R_s$. The same inequality covers the two-axis alternative. By (3) and $\sum_{j=u}^v2^j/R_s\le2$, the contribution is at most $8\cdot12^d M_0$.

Combining the bounds and using $M_0\le2^d|B|$ gives (1).

**Consequences.** Every pin sees $\gg_{d,\delta} n/(1+q)$ positive distances into any $P\subseteq B$ with $n=|P|\ge2$ and $n\ge\delta |B|$, by Cauchy–Schwarz. For a fixed connected graph on $v$ vertices and $n\ge2v$, the spanning-tree argument in the balanced-box proof gives $\gg_{d,\delta,v}(n/(1+q))^{v-1}$ injective length records at every prescribed pin in $P$. The translation upper bound is $O_{d,\delta,v}(n^{v-1})$. These orders agree when $q$ is bounded. The rational independence assumption is essential to this proof, even if the coefficient map happens to be injective just on the displayed box.

**Prior baseline.** The coarser logarithmic estimate already follows for any finite $P$ with $|P+P|\le K n$ from [Guth and Katz, Proposition 2.2](https://arxiv.org/pdf/1011.4105#page=5). Put $A=(P+P)\cup(p+P)$. Each positive-radius collision $|x-p|=|y-p|$ produces $n^2$ ordered equal-distance quadruples $(x+z,p+z,y+w,p+w)$ in $A$ as $z,w\in P$ vary. The quadruple recovers all four original variables for fixed $p$. Thus $E_p(P)\le1+O((K+1)^3 n\log(2(K+1)n))$. The refinement in (1) locates the possible loss at the exceptional scales only.

## Fixed rank two and slowly growing aspect ratio

For **fixed** real-linearly independent $b_1,b_2$, put $A=r_1/r_2\ge1$. An elementary refinement valid for every external pin is

$$
 E_p(B)\ll_{b_1,b_2}|B|
 \left(1+\frac{\log(2r_2)\log(2A)}{A}\right).
 \tag{4}
$$

In particular positive-density subsets give a linear pinned bound for every pin once, for example, $A\ge \log(2r_2)\log(2+\log(2r_2))$. Constants here can depend on the fixed generators. Compare [Cilleruelo, Sharir and Sheffer, *A note on distinct distances in rectangular lattices*](https://doi.org/10.1016/j.disc.2014.07.021), which concerns ordinary distances.

In the nonexceptional case both possible prefix spans are nonexceptional, so (1) suffices. Otherwise $V$ is a scalar copy of an imaginary quadratic field. Its Gram matrix is proportional to an integral positive definite matrix with rows $(a,b),(b,c)$, since the real parts of products of field elements with conjugates are rational. Let $\Delta=ac-b^2>0$, $X=4r_1$, $Y=4r_2$, and let

$$
 f(x,y)=\min(X/|x|,Y/|y|),
$$

with a zero denominator giving infinity. A primitive integer vector $(x,y)$ along a contributing direction has $2\lfloor f(x,y)\rfloor$ nonzero multiples in $B(1)$. The perpendicular has primitive generator $(-bx-cy,ax+by)/g$, where $g=\gcd(bx+cy,ax+by)$ divides $\Delta$ by the adjugate identity and primitivity. Thus it gives at most $2\Delta f(-bx-cy,ax+by)$ vectors.

Put $u=y$, $v=ax+by$. The change is injective and contributions require $|u|\le Y$, $|v|\le\Delta Y$. The axes $u=0$ or $v=0$ give only two directions and together cost $O_{a,b,c}(XY)$, since in each pair one primitive vector has nonzero second coordinate. Otherwise the product of the two occupancies is bounded up to a fixed factor by

$$
 \min(X/|v|,Y/|u|)\min(X/|u|,Y/|v|).
$$

Indeed $|v|\le(a+|b|)\max(|x|,|y|)$, and $\Delta|u|\le(a+|b|)\max(|bx+cy|,|v|)$ by elimination. Absorb signs and ordering by symmetry and enlarge the domain to $1\le u\le v\le \Delta Y$. For each $v$, summing the first minimum over $u$ costs $O(Y\log(2A))$ by splitting at $v/A$. The second minimum is $Y/v$. Summing over $v$ and inserting the result into the perpendicular-pair bound proves (4).

The factor $\log(2A)$ can be removed **for the pinned distance count** by discarding a thin strip of target points. More precisely, for any $P\subset B$ of density at least $\delta$, and every external or internal pin $p$,

$$
 \#\{|z-p|:z\in P,\ z\ne p\}
 \gg_{b_1,b_2,\delta}
 \frac{n}{1+\log(2r_2)/A}
 \qquad(n=|P|\text{ sufficiently large}).
 \tag{5}
$$

In the exceptional case use real coordinates $(s,t)=(x+by/a,y)$ on the plane, writing $p=(s_0,t_0)$ in these coordinates. The quadratic metric is proportional to $s^2+(\Delta/a^2)t^2$. Discard targets with $|s-s_0|<c_\delta X$ for a sufficiently small positive $c_\delta$. This removes at most $(2c_\delta X+1)(2r_2+1)$ points by counting in each row, so at least $n/2$ remain for large $n$.

For any collision among distinct retained targets $z,z'$, at least one of $w=z-z'$ and $w'=z+z'-2p$ has absolute first coordinate at least $c_\delta X$, since their sum is $2(z-p)$. They are perpendicular for the displayed metric. In the first alternative the absolute slope of $w$ is $O_\delta(1/A)$. In the second alternative, if $|t_0|\le Y$, the same holds for $w'$. Otherwise the absolute slope of $w'$ lies between two fixed positive multiples of $|t_0|/(X+|s_0|)$. Indeed its second component has magnitude comparable to $|t_0|$, and its first has magnitude comparable to $X+|s_0|$ by the lower cutoff and the bound $|s(z)|,|s(z')|\ll_{a,b} X$.

For a primitive direction $(x,y)$ of $w$ the absolute slopes of the two perpendicular directions are $a|u/v|$ and $(a/\Delta)|v/u|$ in the notation above. Consequently, apart from the already bounded coordinate axes, after exchanging and taking absolute values to arrange $1\le u\le v$, only ratios $u/v\le C/A$ or ratios in a bounded number of intervals $[h,Ch]$ occur. The constants depend only on the basis and $\delta$, though $h>0$ may depend on the pin. For the first range sum $X/v$ over $u\le Cv/A$ at cost $O(Y)$. For each other interval sum $Y/u$ over $hv\le u\le Chv$ at cost $O_C(Y)$. Thus the restricted perpendicular-pair sum is $O_{b_1,b_2,\delta}(XY+Y^2\log(2Y))$. The affine-line subtraction used in the proof of (1) is still valid because only the direction is restricted. Cauchy–Schwarz on the retained targets gives (5). The nonexceptional case follows directly from (1).

In particular $A\ge\log(2r_2)$ suffices for linear counts at **every** pin and hence, by the same spanning-tree argument, for the full order of graph records at every pin. We make no claim this threshold is necessary.
