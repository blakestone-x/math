# Orienting segments to count three-arm stars

**Proposed incidence estimate for review.** This argument uses the geometric inputs in the [hinge paper, §2](../hinges.pdf). It does not use the arithmetic compression or sieve. It leaves a dependence on pinned multiplicities. The [abstract obstruction](obstruction.md) explains a limitation of estimates based solely on the ordinary comparison matrix.

Let $P$ be a planar set of $n\ge4$ points, $L=\log(2n)$, and $N_\star$ the number of ordered triples of lengths on injective drawings of the three-arm star in $P$. For any nonempty family $U$ of ordered nonzero segments set
$$
 \alpha=|U|/n^2,\qquad
 m_r=\#\{xy\in U:|x-y|=r\},\qquad q=n^{-3}\sum_r m_r^2.
$$
For $U^+=U\cup U^t$ let $a_r(x)$ count its outgoing segments of length $r$ at $x$. Put
$$
 R=\max_x\frac1n\sum_r a_r(x)^2 .
$$
A cap on each radial multiplicity suffices for the same cap on $R$, since $\sum_r a_r(x)\le n$. The mean square in this definition can be much smaller than the largest multiplicity.

## 1. Two estimates

We claim
$$
 \boxed{\displaystyle N_\star\gg
   \frac{n^3\alpha^6}{L^{4/3}q^{5/3}+Rq}.} \tag{1}
$$
There is a second estimate sensitive to geometry. Let $X$ be the set of endpoints in $U$. Fix any list of $e$ nonidentity plane isometries, of either orientation. Take $1\le B\le n$ such that

* every nonidentity isometry $g$ outside the list has at most $B$ matches $x,gx\in X$,
* every zero set of a nonzero real polynomial of degree at most two in the plane contains at most $B$ points of $X$.

Then
$$
 \boxed{\displaystyle
 N_\star\gg
 \frac{n^3\alpha^6}{
 L^{4/3}q^{5/3}
 +q RB/n+q^{3/2}\sqrt R
 +\sqrt{q(R^4+eR^5)/n}}.} \tag{2}
$$
The identity is always free of the match condition. The estimates count records on $P$. They permit arbitrary restrictions of $U$.

## 2. A fractional orientation

Passing to $U^+$ only increases $\alpha$ and multiplies $q$ by at most four. Work with this symmetric family, renaming its parameters. Choose weights $w_{xy}\in[0,2]$ with $w_{xy}+w_{yx}=2$ for each unoriented edge and zero elsewhere. The weighted length multiplicities $m_r$ are constant. Write
$$
 d_r(x)=\sum_{y:\,|x-y|=r}w_{xy},\qquad
 D(x,x')=\frac1n\sum_r d_r(x)d_r(x'),\qquad
 M=\mathbb E D^3.
$$
Expectations on $P^2$ use uniform probability, and powers inside expectations are entrywise. We have $\mathbb E D=q$ and $D\le4R$ by Cauchy–Schwarz. Choose weights minimizing $M$ on the compact feasible set.

Allow coincident leaves temporarily. Convexity gives total weighted star mass at least $\alpha^3 n^4$. The sum of squared weights of records, aggregating all realizations of each record before squaring, is $n^5M$ by expansion. At most $27N_\star$ records occur, since a list of its distinct lengths in order of appearance extends to an injective star and a map on three positions recovers the original triple. Thus
$$
 N_\star\gg n^3\alpha^6/M. \tag{3}
$$

Let $K(x,x')=D(x,x')^2$. This is a Gram matrix, say $K(x,x')=\langle V_x,V_{x'}\rangle$, using second tensor powers. At a fixed nonempty length put
$$
 p=d_r/m_r,\qquad g=Kp,\qquad \varepsilon_r=p^t Kp.
$$
All vectors in these matrix products use counting measure. If $w_{xy}>0$ at this length then
$$
 g(x)\le g(y).
$$
Indeed moving a small amount from $xy$ to $yx$ is feasible, and the directional derivative per unit moved is $6m_r(g(y)-g(x))/n^3$.

Sample $xy$ with probability $w_{xy}/m_r$ at this length and sample $x'y'$ independently by the same law. The first endpoint has distribution $p$. By Cauchy–Schwarz against $(\mathbb E V_x)^{\otimes 2}$,
$$
 \mathbb E[K(x,x')K(y,y')]
 =\|\mathbb E[V_x\otimes V_y]\|^2
 \ge \frac{(\mathbb E[g(x)g(y)])^2}{\varepsilon_r^2}
 \ge \varepsilon_r^2.
$$
For the last step $g$ is nonnegative, $g(y)\ge g(x)$ on the support and $\mathbb E g(x)=\varepsilon_r$. When $\varepsilon_r=0$ only the final inequality is needed.

Define the weighted comparison operator
$$
 A_{(x,x'),(y,y')}=
 \frac1n w_{xy}w_{x'y'}\mathbf1_{|x-y|=|x'-y'|}.
$$
Its row sums are $D$ and its column sums are at most $4R$ by the same estimate for reversed weights. In the next formula $K$ is viewed as a function on $P^2$ with uniform inner product. Since $M=n^{-3}\sum_r m_r^2\varepsilon_r$, we get
$$
 \frac{M^2}{q}\le n^{-3}\sum_r m_r^2\varepsilon_r^2
 \le \langle K,AK\rangle. \tag{4}
$$
No symmetry of $A$ is required. The last inequality continues to hold if the equal-length indicator is replaced by a kernel on segments dominating it in positive semidefinite order. Indeed the test matrix on segments is the Gram matrix of $w_{xy} V_x\otimes V_y$. An upper bound on the new form would then be a separate requirement.

## 3. Upper bound for the form

Order $D$ decreasingly and use blocks of ranks $[2^j,2^{j+1})$, cutting off the last one. Write
$$
 s_j=2^j,\quad \gamma_j=s_j/n^2,\quad
 b_j=D^*(s_j),\quad v_j=\sqrt{\gamma_j}\,b_j^2 .
$$
The elementary estimates we use are
$$
 \sum_j v_j\gamma_j^{1/4}\ll M^{5/8}q^{1/8},\qquad
 \sum_j v_j\ll\sqrt{MR},\qquad
 \sum_j v_j\sqrt{\gamma_j}\ll\sqrt{qM}. \tag{5}
$$
In fact $b_j\le\min(q/\gamma_j,(M/\gamma_j)^{1/3},4R)$. In the first sum split where the first two bounds coincide, at $\gamma=(q^3/M)^{1/2}$. The powers of $\gamma$ on the two sides are $1/12$ and $-5/4$. In the second split at $\gamma=M/(4R)^3$, with powers $1/2$ and $-1/6$. Both are convergent geometric sums even when the split is outside the range. For the third, charge each rank maximum after the first to the previous block, then use $\mathbb E D^2\le\sqrt{qM}$.

On a pair of blocks of sizes at most $s=s_j\le m=s_k$, the restricted line-pair bound in [the hinge paper, §2](../hinges.pdf) gives at most
$$
 O\big(v_jv_k[L(\gamma_j\gamma_k)^{1/4}+1]\big)
$$
in the form, using $w\le2$ and normalization $n^{-3}$. The same holds with the roles exchanged. By (4) and (5),
$$
 M^2/q\ll L M^{5/4}q^{1/4}+MR.
$$
Using the larger term proves (1) by (3).

## 4. The geometric refinement

Use the projective Elekes–Sharir lines in [the operator paper, §2](../../beyond-bridgeless/operator.pdf). In an affine chart a line indexed by $(p,p')$ has parameterization
$$
 (a+zc,z),\qquad a=(p+p')/2,\qquad c=J(p'-p)/2,
$$
where $J$ is a right-angle rotation. Two distinct lines meet exactly at an equal-length comparison. We can make another projective chart change at the end to keep all pair intersections finite.

Only indices in $X^2$ can have nonzero $K$. First remove the indices $(x,x')$ on graphs of the $e$ listed isometries. There are at most $en$ of them. The cost of all form entries incident to any such index is $O(eR^5/n)$ by the row and column caps and $K\le16R^2$. The identity gives one exceptional point at infinity in the displayed chart, with just the lines $(x,x)$ through it. Omit intersections there, costing $O(R^4/n)$ by the at most $n^2$ ordered pairs of such lines.

For the remaining family the following caps hold.

* Every other point has at most $B$ lines through it. For a finite point $(u,z)$ the relation is $(I+zJ)p'=2u-(I-zJ)p$, a direct isometry. At infinity the slope fixes a translation. A listed isometry has lost all its lines.
* Every plane contains at most $B$ lines. In a plane $h\cdot u+bz=d$ with $h\ne0$, the conditions are $h\cdot(p+p')=2d$ and $h\cdot J(p'-p)=-2b$. These specify an indirect isometry, reflecting one coordinate and translating. The other planes contain no such lines.
* Every regulus contains at most $4B$ lines. Here is a parametrization check. A smooth split projective quadric has, after an invertible real linear change of homogeneous coordinates, equation $X_1 X_4=X_2 X_3$. Its points are rank-one matrices, and in either ruling a line is spanned by two vectors linear in a common pair of homogeneous parameters. This remains true after changing coordinates back. Thus the six minors $P_{ij}$ of the two spanning vectors are homogeneous quadratics in those parameters. For the displayed affine lines one may compute them from $(a_1,a_2,0,1)$ and $(c_1,c_2,1,0)$. Then $P_{34}=-1$, $P_{i3}=a_i$ and $P_{i4}=-c_i$ for $i=1,2$, up to a common scale. In particular each of $p=a+Jc$ and $p'=a-Jc$ is given in projective coordinates by three homogeneous quadratics. If the ruling contains any indexed line, $P_{34}$ is nonzero there. At least one endpoint map is nonconstant on $P_{34}\ne0$ since the two endpoints determine the line. Its image is contained in a line or a conic, by linear dependence of the three quadratics or by taking a change of basis from $s^2,st,t^2$. Each fiber has at most two parameters by a nonzero quadratic equation. This gives $2B$ lines per ruling.

For clarity, the following restricted count is sufficient when the block sizes satisfy $1\le s\le m\le n^2$. Let $N=B+\sqrt{2m}$. Counting pairs meeting away from the identity point, the bound is
$$
 O\big(L(sm)^{3/4}+N\sqrt{sm}\big). \tag{6}
$$
We give the dependence on $N$ because the two sizes can be very different. Enlarge the larger family by the smaller, making its size $m'\le2m\le N^2$. One may use actual sizes after deletions, ordering them before enlargement. All final bounds are increasing in the two sizes. For the set of distinct intersections between these nested families, [Rudnev, Theorem 3](https://arxiv.org/pdf/1902.05791) gives $O(m'\sqrt s+Ns)$ points using only the plane and regulus bounds on the larger family. The nested incidence lemma of [the operator paper, §2](../../beyond-bridgeless/operator.pdf) gives the same bound for incidences with the larger family. Its proof uses this point bound and the plane cap $O(N)$ in the real-plane contribution $\sum_i m_i s_i\ll Ns$. All remaining costs there are $O(m'\sqrt s+Ns)$ by $s\le m'$. Neither step requires a concurrence cap. This handles intersections with fewer than a sufficiently large constant $t_0$ smaller-family lines, since $m'\sqrt s+Ns\ll N\sqrt{sm}$.

At the other intersections omit the identity point. For either family of size $b=s,m'$, [Rudnev, Theorem 2](https://arxiv.org/pdf/1902.05791) gives at most $O(b^{3/2}/t^2+Nb/t^3+b/t)$ points of multiplicity at least $t\ge t_0$. The plane cap suffices here. Consequently the set being summed over has size $O(Ns)$, and the multiplicity at rank $j$ is
$$
 \ll b^{3/4}j^{-1/2}+(Nb/j)^{1/3}+\min(N,b/j).
$$
Only the last summand needs the concurrence cap, which now holds. Multiply the two bounds in decreasing order. The product of the first summands costs $O(L(sm)^{3/4})$. For either $b$, the second and third summands have squared sums over $j\ll Ns$ of size $O(Nb)$, since $s\le b$ and $\sum_{j\ge1}\min(N,b/j)^2\ll Nb$. The cross terms with one first summand also cost $O(N\sqrt{sm})$. Indeed for $\{b,c\}=\{s,m'\}$ their sums are at most constant multiples of
$$
 b^{3/4}(Nc)^{1/3}(Ns)^{1/6},
 \qquad b^{3/4} N^{1/2} c^{1/2}.
$$
Dividing by $N\sqrt{bc}$ gives at most $(b/N^2)^{1/4}$ in each case, since $s\le c$. This proves (6).

Apply (6) on each pair of blocks in §3. The part $B$ of $N$ gives $O((B/n)MR)$ by (5). For $j\le k$ the part $\sqrt{2m}$ costs $O(v_j v_k\sqrt{\gamma_k})$, hence in total $O(\sqrt{MR}\sqrt{qM})$. Including the omitted entries gives
$$
 M^2/q\ll L M^{5/4}q^{1/4}+(B/n)MR
            +M\sqrt{qR}+(R^4+eR^5)/n.
$$
Taking the largest term and using (3) proves (2).

## 5. Implications and scope

Suppose $N_\star\le C n^3/L^{3/2}$. If $R\ll L^{4/3}$, (1) gives
$$
 \alpha\ll_C L^{-1/36}\max(1,q)^{5/18}. \tag{7}
$$
The same follows from (2) when $R\ll L^{8/3}$, $BR/n\ll L^{4/3}$ and $R^4+eR^5\ll n L^{8/3}$. In fact then every denominator term is $O(L^{4/3}\max(1,q)^{5/3})$. Constants may depend on the fixed constants in these assumptions.

For example, under the star hypothesis every conic or line contains $O_C(n/\sqrt L)$ points. Choose a pin on it. Each positive-radius circle about the pin meets it in at most four points by Bézout, since a polynomial of degree at most two vanishing on such a circle would be proportional to its equation and could not vanish at the pin. Cubing the number of available radii, with at most the factor $27$ for repeated leaves, proves the claim. Thus $R\ll L^{11/6}$ suffices in (2) if all but at most $n/L^7$ nonidentity isometries have $O(n/\sqrt L)$ matches.

If either sufficient set of conditions holds on one reversal-stable family containing all except $O(n^2L^{-1/26})$ segments, the corresponding bounds persist on its subfamilies, using the same exceptions and upper bounds. Intersect any $U$ with that family and restore the discarded area to obtain (7) for every $U$. This supplies the area bound (A) in [the three-edge path reduction](../next/pathcompression.md). For (B) invert (7) when $\alpha L^{1/36}\to\infty$.

Classes of multiplicity $\le nK$ with $K\ge1$ and total area $\beta$ have $q\le\beta K$ on their union. Thus (7) gives
$$
 \beta\ll_C L^{-1/36}+L^{-1/26}K^{5/13}.
$$
This is weaker than (C) at small $K$. It suffices for the reference bound (D) by splitting at $K=L^{1/36}t^{13/18}$, $t=\max(1,N/n^3)$ for $N$ forbidden comparisons, and adding $N/(n^3K)$ from the larger classes.

To recover the simplified (C) at every $K$, namely $\beta\ll_C L^{-1/26}K^{5/13}$, the following slightly stronger assumptions suffice. Use $R\ll L^{17/13}$ in (1), or in (2) use
$$
 R\ll L^{69/26},\qquad BR/n\ll L^{17/13},\qquad
 (R^4+eR^5)/n\ll L^{67/26}.
$$
Indeed, writing $b$ for the area left in the low classes after the initial segment deletion, their remaining energy is at most $bK$. Substitute directly into (1) or (2) to get
$$
 b^6\ll_C L^{-1/6}(bK)^{5/3}
       +L^{-5/26}bK
       +L^{-9/52}(bK)^{3/2}
       +L^{-11/52}(bK)^{1/2}.
$$
Each term on its own gives $b\ll_C L^{-1/26}K^{5/13}$ since $K\ge1$. Restoring the initial deletion preserves that bound.

These are sufficient conditions on the initial comparison step. There is no proof here that all small-star sets meet them, or that the subsequent sieve retains enough segments.
