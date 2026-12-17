# Weighted linear projection bounds and extremizers for arbitrary affine configurations

**Abstract.** For every finite affinely spanning configuration over any field, we characterize all upper bounds on the rank of a vector output, plus a nonnegative multiple of the remaining conditional rank, in terms of weighted scalar-direction test ranks. The only necessary examples are one free coordinate and coordinates vanishing on chosen affine subspaces. These suffice even for arbitrary rectangular matrices with a common input. As consequences we obtain a partition formula for the sharp linear arithmetic Kakeya exponent, exact optimization under unequal rank budgets up to common scaling, and a normal form for every homogeneous extremizer when the maximizing partition is unique. The main ingredient is Mirandola–Zémor's Kneser theorem for coordinatewise products of codes.

## 1. The rank problem

Fix a field \(K\), an integer \(d\ge1\) and a finite set \(R\subseteq K^d\) affinely spanning \(K^d\). Write
\[
 u_r=(1,r),\quad \rho(S)=\dim\operatorname{span}\{u_r:r\in S\},\quad
 s(S)=\rho(S)-1=\dim\operatorname{aff}S
 \quad(\varnothing\ne S\subseteq R).
\]
In particular \(\rho(R)=d+1\). For arbitrary finite-dimensional \(K\)-spaces \(W,V\) take linear maps \(A_0,\ldots,A_d:W\to V\). Define
\[
 \begin{aligned}
 L_r&=A_0+\sum_{i=1}^d r_i A_i,\qquad h_r=\operatorname{rank}L_r,\qquad M=\max_{r\in R} h_r,\\
 U&=\operatorname{rank}(A_1,\ldots,A_d),\qquad
 J=\operatorname{rank}(A_0,A_1,\ldots,A_d),\qquad p=J-U .
 \end{aligned}
\]
The rank of a list is the rank of the stacked map with common input. Thus \(p\) is the dimension remaining in the first coordinate when the other coordinates are fixed. We use \(\mathcal S\subseteq V^{d+1}\) for the joint image of the full stacked map. No square shape, commutativity, independence or simultaneous diagonalization of the matrices is assumed.

**Theorem 1 (all nonnegative weighted bounds).** For real \(\alpha\ge0\) and weights \(w_r\ge0\), the inequality
\[
 \boxed{\displaystyle U+\alpha p\le\sum_{r\in R} w_r h_r} \tag{1}
\]
holds for every such pencil if and only if
\[
 \boxed{\displaystyle
 \sum_{r\in R}w_r\ge d+\alpha,\qquad
 \sum_{r\notin S}w_r\ge d-s(S)\quad
 (\varnothing\ne S\subseteq R).} \tag{2}
\]
It is enough to check the second condition on sets \(S=R\cap\operatorname{aff}S\).

Define a number from the affine ranks alone:
\[
 \lambda_R=\max_{\mathcal P}
 \frac{d-\sum_{B\in\mathcal P}s(B)}{|\mathcal P|-1}, \tag{3}
\]
where \(\mathcal P\) ranges over partitions of \(R\) into at least two nonempty blocks.

**Theorem 2 (sharp exponent).** One has \(d/(|R|-1)\le\lambda_R\le1\), and
\[
 \boxed{\displaystyle U+\lambda_R p\le(d+\lambda_R)M,\qquad
 \max_{M>0}\frac U M=d+\lambda_R .} \tag{4}
\]
The maximum is over pencils of arbitrary finite dimensions and is attained even with \((A_1,\ldots,A_d)\) injective.

Call one scalar coordinate \((x,y)\in K\times K^d\) **free** if it ranges over all of \(K^{d+1}\). For nonempty \(B\subseteq R\), a **block anchor** for \(B\) is the subspace
\[
 D_B=\{(x,y):x+r\cdot y=0\text{ for every }r\in B\}.
 \tag{5}
\]

**Theorem 3 (rigidity).** Suppose the maximizing partition \(\mathcal P_*\) in (3) is unique and has \(m\) blocks. Equality in the first inequality of (4) holds if and only if, after a single change of coordinates in \(V\) applied to all \(d+1\) components, \(\mathcal S\) is a direct product of
* \(p\) free coordinates;
* \(a\) coordinates of type \(D_B\) for **each** block \(B\in\mathcal P_*\);
* \(\dim V-p-ma\) zero coordinates.

Here \(a=(M-p)/(m-1)\) must be a nonnegative integer. The description allows \(a=0\), including \(M=p=0\). It concerns the joint image, not any redundant kernel in its parametrization.

**Scope and references.** This is the linear-rank version of the arithmetic projection problem, not an entropy upper bound for arbitrary laws. With uniform input over a finite field the indicated ranks multiplied by \(\log |K|\) are exactly the corresponding entropies. For the general entropy formulation over the integers see [Pohoata–Zakharov (3)][PZ]. The previous [simplicial rank note][S] gives a sharp formula and a rigidity criterion for binary downsets using an upper-shadow argument. Here no order or binary coordinates are required. We use the split-algebra product inequality of [Mirandola–Zémor, Theorem 3.3][MZ], not their Theorem 3.2 concerning field extensions. The color projection method for equality is adapted from [the simplicial rank note, §5][S]. References checked December 17, 2026; no exhaustive priority claim is made.

## 2. Necessity and the scalar product-space estimate

A free coordinate has \(U=d,\ p=1\), and all tests of rank one. A coordinate \(D_B\) has \(U=J=d-s(B)\): fix \(r_0\in B\), take \(y\) in the annihilator of \(\operatorname{span}\{r-r_0:r\in B\}\), and set \(x=-r_0\cdot y\). Its tests have rank zero on \(\operatorname{aff} B\) and one elsewhere, by the double-annihilator identity. These examples prove necessity of (2), since the weights are nonnegative. Replacing \(S\) by \(R\cap\operatorname{aff}S\) can only strengthen its constraint.

We recall the precise product-space input. For nonzero linear subspaces \(L,A\subseteq K^S\) on a finite nonempty set \(S\), let \(LA\) denote the span of all coordinatewise products. Mirandola–Zémor [Theorem 3.3][MZ] gives, over any field,
\[
 \dim LA\ \ge\ \dim L+\dim A-\dim\operatorname{St}(LA),\qquad
 \operatorname{St}(D)=\{f\in K^S:fD\subseteq D\}. \tag{6}
\]
We use this on individual blocks. The stabilizer is a unital subalgebra and is exactly the functions constant on the blocks of a partition \(\mathcal P\) of \(S\). Indeed group the points at which every stabilizer function has the same value. For any fixed block, and for each other block, choose a separating function in the algebra and normalize it to be one on the fixed block and zero on that other block. Their product is the fixed block indicator. This also works over finite fields.

For this partition \(LA\) is a direct sum of its restrictions to blocks, since the block indicators preserve it. On each block \(B\) the restricted product \(L|_B\,A|_B=(LA)|_B\) has only scalar stabilizers: otherwise a nonconstant local stabilizer extended by zero would refine the partition. Assume \(L\) contains the constants and \(A\) has full support (at each point some member is nonzero). Then every restriction is nonzero. Writing \(t=|\mathcal P|\) and \(z=\dim A\), we obtain from (6)
\[
 \dim LA\ge \sum_{B\in\mathcal P}\big(\dim L|_B+\dim A|_B-1\big)
 \ge\sum_{B\in\mathcal P}\dim L|_B+\max(t,z)-t. \tag{7}
\]
The last inequality holds because every restriction of \(A\) has dimension at least one and the combined restriction map is injective.

For the rest of the proof \(L\) on a subset \(S\) is the space of restrictions of affine functions on \(K^d\), so \(\dim L|_B=\rho(B)\). Suppose the weights satisfy (2), set \(\lambda=\sum_{r\in R}w_r-d\ge\alpha\), and let \(w(B)=\sum_{r\in B}w_r\). Then
\[
 w(B)\le s(B)+\lambda=\rho(B)-1+\lambda
 \quad(\varnothing\ne B\subseteq R).
\]
We claim that for each nonempty \(S\subseteq R\) and full-support \(A\subseteq K^S\),
\[
 \dim LA\ge (1-\lambda)\dim A+w(S). \tag{8}
\]
If \(0\le\lambda\le1\), substitute the block bounds in (7) and use
\(\max(t,z)\ge\lambda t+(1-\lambda)z\).
If \(\lambda>1\), the right side of (8) is at most \(\rho(S)-(\lambda-1)(z-1)\le\rho(S)\). Also \(\dim LA\ge\rho(S)\): choose a basis of augmented rows at positions in \(S\). On these positions \(L\) is onto the full function space, so its products with full-support \(A\) span that space.

## 3. Unequal-dimensional tensor expansion

For any family of subspaces \(B_r\subseteq V^*\), possibly zero and of unequal dimensions, put
\[
 h=\dim\sum_r B_r,\qquad E=\sum_r u_r\otimes B_r
 \ \subseteq (V^*)^{d+1}.
\]
Here \(u_r\otimes b=(b,r_1b,\ldots,r_db)\). Then
\[
 \boxed{\displaystyle\dim E\ge(1-\lambda)h+\sum_r w_r\dim B_r .} \tag{9}
\]

First consider a family of lines on its nonempty active set \(S=\{r:B_r\ne0\}\). Choose nonzero \(b_r\in B_r\) there. The space
\[
 A=\{(b_r(v))_{r\in S}:v\in V\}\subseteq K^S
\]
has dimension \(h\) and full support. The map from \(V^{d+1}\) with scalar rows \(u_r\otimes b_r\) has image \(LA\): varying the coordinates of \(V^{d+1}\) independently gives precisely sums of elements of \(A\) multiplied by the constant and coordinate functions. Thus \(\dim E=\dim LA\) and (8) proves (9). This line argument works with any finite-dimensional ambient space for the \(B_r\), by using its dual for evaluation.

For general subspaces one may first extend the field to an algebraic closure. Ranks of all given matrices, including the augmented rows on each subset, are unchanged by extension. Thus (2) is preserved and it suffices to prove (9) over the extension. Over this infinite field induct on the maximum subspace dimension, with the all-zero family immediate. Choose a linear functional \(\phi\) on \(H=\sum_r B_r\) nonzero on each nonzero \(B_r\); one can avoid the finitely many proper annihilator subspaces. Put
\[
 B'_r=B_r\cap\ker\phi,\quad H'=\sum_r B'_r,\quad E'=\sum_r u_r\otimes B'_r .
\]
Project \(H\) onto \(H/H'\), **not** merely onto \(H/\ker\phi\). The image of each active \(B_r\) is a nonzero line, since \(B'_r\subseteq H'\subseteq\ker\phi\) and \(\phi|_{B_r}\ne0\). These lines span a space of dimension \(h-\dim H'\). The induced projection of \(E\) onto its image in \((H/H')^{d+1}\) has kernel containing \(E'\). Apply the line estimate to its image and the induction hypothesis to \(E'\), obtaining
\[
 \dim E\ge(1-\lambda)(h-\dim H')+w(S)
             +(1-\lambda)\dim H'+\sum_r w_r\dim B'_r .
\]
Each active dimension dropped by exactly one, which proves (9).

## 4. Proof of the weighted theorem and a rank-budget consequence

Set \(n=\dim V\) and take \(B_r=(\operatorname{im}L_r)^\perp\), so \(\dim B_r=n-h_r\). Then \(\mathcal S\subseteq E^\perp\). The space of \(v\) with \((v,0,\ldots,0)\in E^\perp\) is \((\sum B_r)^\perp\), of dimension \(n-h\); its part in \(\mathcal S\) has dimension \(p\). Consequently \(p\le n-h\) and
\[
 J+n-h-p\le(d+1)n-\dim E.
\]
Using (9) and \(\sum w_r=d+\lambda\), we have
\[
 U\le dn-\dim E+h
 \le\sum_r w_r h_r-\lambda(n-h)
 \le\sum_r w_r h_r-\alpha p .
\]
This proves Theorem 1.

**Unequal budgets.** For rational nonnegative rank budgets \(c_r\) and real \(\alpha\ge0\), the largest value of \((U+\alpha p)/N\) over positive integers \(N\) and pencils with \(h_r\le N c_r\) is
\[
 \min\Big\{\sum_r c_r w_r:w_r\ge0,\ (2)\text{ holds}\Big\}. \tag{10}
\]
Indeed (1) gives the upper bound. The finite linear-program dual has a variable \(t_0\ge0\) for the first constraint in (2) and \(t_S\ge0\) for each nonempty proper subset constraint. Its objective and constraints are
\[
 (d+\alpha)t_0+\sum_S (d-s(S))t_S,\qquad
 t_0+\sum_{S:r\notin S}t_S\le c_r\quad(r\in R).
\]
The primal is feasible by choosing large weights. The dual is nonempty and bounded because each variable appears in at least one constraint. Linear programming duality gives an optimal dual vertex, rational since the constraint polytope is rational. Clear denominators by \(N\) and take a direct product of \(Nt_0\) free slots and \(Nt_S\) anchors for each \(S\). Each anchor costs at most one unit outside its set and zero on it. This realizes the optimum, proving (10) including attainment.

## 5. The partition formula

The singleton partition gives \(\lambda_R\ge d/(|R|-1)>0\). Since \(\sum_B\rho(B)\ge\rho(R)=d+1\), each partition ratio is at most one.

**Upper bound.** Write \(\lambda=\lambda_R\). There exist nonnegative weights of total \(d+\lambda\) with
\[
 w(S)\le f(S):=s(S)+\lambda \qquad(\varnothing\ne S\subseteq R).
 \tag{11}
\]
To see this, maximize the total subject to (11) and nonnegativity. The feasible set contains zero and is compact by the singleton constraints. In a maximizer every element lies in some tight set, since otherwise its weight could increase. For intersecting nonempty subsets the function \(f\) is submodular, by submodularity of linear rank and cancellation of constants. Thus the union of two intersecting tight sets is tight: add the equalities and compare with (11) on the union and intersection. The maximal tight sets form a partition. If it is the one-block partition the total is \(f(R)=d+\lambda\); otherwise its sum of \(f\)-values is at least \(d+\lambda\) by (3). The constraint for \(R\) gives equality in either case. These weights satisfy (2) with \(\alpha=\lambda\), so (1) gives the upper bound in (4).

**Attainment.** In any maximizing partition the affine hulls of distinct blocks are disjoint. If two intersect, merging them makes their combined affine dimension at most the sum of the two dimensions, so the positive numerator in (3) cannot decrease. With three or more blocks the denominator decreases strictly, impossible. With two blocks the intersection would imply \(d\le\sum_B s(B)\), also impossible.

Take the direct product of one block anchor (5) for each of the \(m\) blocks of a maximizing partition, using the product itself as parameter space. The \(Y\)-map is injective. Every test has rank exactly \(m-1\) since it vanishes on its own anchor and no others. Hence
\[
 \frac U M=\frac{md-\sum_B s(B)}{m-1}=d+\lambda_R.
\]
This proves Theorem 2. The construction uses only linear annihilators, so it is valid also in characteristic two and when points are negatives of one another.

## 6. The scalar equality alternative

Continue to write \(\lambda=\lambda_R\) and now assume that the maximizing partition \(\mathcal P_*\) is unique, of size \(m\). When \(\lambda=1\) this implies \(m=2\). Indeed, equality for a partition in \(\sum_B\rho(B)\ge\rho(R)\) means that the augmented block spans form a direct sum. Every coarsening with at least two blocks also gives a direct sum and therefore also attains one.

For affine functions \(L\) on all of \(R\) and any subspace \(A\subseteq K^R\) containing the constants, (8) with the weights in §5 gives
\[
 \dim LA\ge d+\lambda+(1-\lambda)\dim A . \tag{12}
\]
If equality holds, then
\[
 A=K\mathbf1\quad\text{or}\quad
 A=\mathcal C_*:=\{f:f\text{ is constant on each block of }\mathcal P_*\}.
 \tag{13}
\]

In fact, put \(z=\dim A\) and use the stabilizer partition \(\mathcal P\) of \(LA\), of size \(t\). By (7) and (3),
\[
 \dim LA\ge \sum_{B\in\mathcal P}s(B)+\max(t,z)
 \ge d-\lambda(t-1)+\max(t,z)
 \ge d+\lambda+(1-\lambda)z .
\]
The middle inequality is equality for the one-block partition as well. If \(t=1\), equality in the last step forces \(z=1\) since \(\lambda>0\). If \(t>1\), equality forces \(\mathcal P=\mathcal P_*\). For \(0<\lambda<1\) it also forces \(z=t\). For \(\lambda=1\) it gives \(z\le t=2\), so a nonconstant \(A\) again has \(z=t\). When \(z=t\), equality in (7) forces \(\sum_B\dim A|_B=t\). Each block restriction consists only of constants, and dimension \(t=m\) gives (13).

## 7. The vector equality argument

Assume equality in the first inequality of (4). This time put \(q=n-M\) and choose **any** \(q\)-dimensional \(B_r\subseteq(\operatorname{im}L_r)^\perp\) for each \(r\). Write \(h=\dim\sum_r B_r\), \(E=\sum_r u_r\otimes B_r\) for this choice. The same dimension count as in §4 and (9) yield
\[
 \begin{aligned}
 U+\lambda p&\le dn-\dim E+h+\lambda p\\
 &\le dn-(d+\lambda)q+\lambda(h+p)\\
 &\le(d+\lambda)(n-q).
 \end{aligned}
\]
All steps are equalities. Hence \(h+p=n\), since \(\lambda>0\), and the first dimension count now gives \(J=(d+1)n-\dim E\). Together with containment this implies
\[
 \mathcal S=E^\perp,\qquad \dim E=(d+\lambda)q+(1-\lambda)h. \tag{14}
\]

**Common normalization.** Work temporarily over an algebraic closure of \(K\), still denoting it by \(K\). Affine ranks and uniqueness of the maximizing partition are unchanged. Choose \(v_1,\ldots,v_q\in V\) such that evaluation on these vectors maps every \(B_r\) isomorphically onto \(K^q\). For each \(r\) this is nonvanishing of a determinant polynomial in the \(v_j\); none is identically zero, since each single list of independent covectors admits a dual list. Their product is nonzero over an infinite field. Choose the basis \(b_{r,1},\ldots,b_{r,q}\) of each \(B_r\) dual to the same \(v_j\).

Let \(\mathcal B\) be the space of \(K^q\)-valued functions on \(R\) of the form
\(r\mapsto (b_{r,j}(v))_{j=1}^q\) with \(v\in V\). It contains all constants, has dimension \(h\), and \(L\mathcal B\) has dimension \(\dim E\), by the row-span calculation of §3 now with \(q\) colors per point.

**Projecting colors.** In any common basis of the color space, take the colors in any order. For \(1\le j\le q\) let \(A_j\) be the possible scalar functions in color \(j\) among members of \(\mathcal B\) whose earlier colors vanish. Each \(A_j\) contains the constants. The dimensions of these projected spaces sum to \(h\) by successive kernel dimensions. The corresponding spaces for \(L\mathcal B\) contain \(L A_j\), since multiplying by an affine function preserves all earlier zeros. Therefore
\[
 \dim E\ge\sum_j\dim L A_j\ge(d+\lambda)q+(1-\lambda)h
\]
by (12). Equality in (14) forces (13) for every \(A_j\) and for **every** choice and ordering of color basis. Taking each color first shows that all components of \(\mathcal B\) are constant within the blocks of \(\mathcal P_*\).

Set \(D_0=\mathcal C_*/K\mathbf1\), of dimension \(m-1>0\), and let \(P\subseteq D_0^q\) be the image of \(\mathcal B\) modulo the constant functions. For any independent scalar color functionals \(\ell_1,\ldots,\ell_t\), the image of
\[
 \ell_t:\{z\in P:\ell_1(z)=\cdots=\ell_{t-1}(z)=0\}\longrightarrow D_0
\]
is either zero or all of \(D_0\). Indeed complete these functionals to a basis in the indicated order and use (13). Earlier components that are constant can be made identically zero by subtracting a constant vector function.

In a fixed order keep the coordinates with surjective successive image on \(P\). A zero-image coordinate imposes no further restriction on the kernel. Thus, relabeling the \(a\) kept coordinates first,
\[
 h-q=(m-1)a,\qquad P\longrightarrow D_0^a
\]
by projection onto the kept coordinates is an isomorphism: the kernel is zero and the dimensions agree. Every remaining coordinate has the form \(z_j=\sum_{i=1}^a T_{ji}z_i\) with \(T_{ji}:D_0\to D_0\) linear. Fix \(i,j\), set the other kept coordinates to zero and project by \(z_j-\theta z_i\). This functional is independent of those other coordinate functionals. Therefore \(T_{ji}-\theta I\) is zero or surjective for every \(\theta\in K\). Choosing an eigenvalue forces the difference to be zero. Thus every \(T_{ji}\) is scalar.

Subtract the corresponding scalar combinations of the first \(a\) colors from the others. This common color change makes \(P=D_0^a\times0\). Since all constants belong to \(\mathcal B\), the first \(a\) colors are now arbitrary block-constant functions and the other \(q-a\) are arbitrary constants. These descriptions include \(a=0\) and \(a=q\), when no eigenvalue argument is needed. Empty lists also cover \(q=0\).

## 8. Descent and the normal form

The common color changes are basis changes inside the \(B_r\). The last \(q-a\) covectors are now identical at all points, and the first \(a\) covectors are identical within each block: every evaluation by \(v\) has those equalities. The common list together with one first-\(a\) list from each block is linearly independent, because the values of those evaluations can be prescribed arbitrarily. Thus \(B_r\) is constant within each block, and \(\bigcap_r B_r\) has dimension \(q-a\), since there are at least two blocks.

These conclusions hold over the original field: dimensions of sums and intersections are unchanged by extension, so equal spaces over the extension that came from the original field are equal there as well. Set \(B_*=\bigcap_r B_r\), and take any complement of \(B_*\) inside the common space \(B_r\) of each block. The complements have dimension \(a\), and their sum together with \(B_*\) has dimension \(h=q+(m-1)a=(q-a)+ma\), hence is direct. Complete bases of these spaces to a basis of \(V^*\) with \(n-h=p\) further covectors, all over the original field.

Use those covectors as coordinate functionals on \(V\). By (14) each coordinate belonging to \(B_*\) has every test zero, hence is zero in all \(d+1\) entries by affine spanning. Each coordinate from a block complement has precisely the constraints (5) for that block. The final \(p\) coordinates are unrestricted. There are no other constraints, since the indicated equations span \(E\) and \(\mathcal S=E^\perp\). This proves the claimed form, including \(M-p=h-q=(m-1)a\).

Conversely, in that form disjointness of the affine block hulls gives \(M=p+(m-1)a\), and
\[
 U=dp+a\Big(md-\sum_{B\in\mathcal P_*}s(B)\Big)
   =dp+(d+\lambda)(m-1)a.
\]
Thus (4) is sharp, completing Theorem 3. \(\square\)

**Interpretation.** The possibility that a general, coupled linear model might outperform affine anchors is ruled out by (10), not just for a single common test budget but for every rational list of budgets up to scaling. Nothing in the proof says that nonuniform or nonlinear probability laws must have the same optimum.

[MZ]: https://arxiv.org/pdf/1501.06419v2#page=7
[PZ]: https://arxiv.org/pdf/2411.13395v1#page=2
[S]: https://github.com/blakestone-x/math/blob/ec251c0ae75ae714e7d652c508b1c71a6dca1ffa/Katz-Tao/simplicial-linear-ranks-rigidity-3500/theorem.md
