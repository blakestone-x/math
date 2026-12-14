# A stabilizer trichotomy for six-dimensional squared-length spans

Let $S$ be any finite set of planar points. Put
$$
 V=\operatorname{span}_{\mathbb Q}(S-S),\qquad v=\dim_{\mathbb Q}V,\qquad
 L=\operatorname{span}_{\mathbb Q}\{|p-q|^2:p,q\in S\}.
$$
Assume $\dim_{\mathbb Q}L=6$ and $v\ge8$. Let $K=\{c\in\mathbb R:cL\subset L\}$, and let $E$ be the field generated over $\mathbb Q$ by the ratios of the nonzero squared distances. These two fields and the dimension $v$ do not change under similarities.

**Theorem.** One has $v\le12$. After a similarity, exactly one of the following applies.

1. **Field.** $L=K=E$ has degree six over $\mathbb Q$.
2. **Cubic stabilizer.** $[K:\mathbb Q]=3$, $v\in\{8,9\}$, and $L=K+Kt$ with $[K(t):K]=3$. Thus $E=K(t)$ has degree **nine** over $\mathbb Q$, although $L$ has rational dimension **six**. The $K$-span of $V$ has dimension three over $K$. On a suitable $K$-basis its Euclidean Gram matrix has the form $G(t)$ of (1) below. The three conjugate matrices over $K$ are real and have rank two; two are positive semidefinite and one is indefinite.
3. **Quadratic stabilizer.** $[K:\mathbb Q]=2$, $v=8$, $V$ is a four-dimensional $K$-space and $L$ is a three-dimensional $K$-space. No finiteness assertion about $E$ is made here.

In particular $v=9$ permits only the first two alternatives, and $v\ge10$ requires the first. At nineteen sites these are rational affine dimensions of the **actual** sites, not the dimension of their ordinary real affine hull. There is no hypothesis on the number or multiplicities of the distances, and no claim of settling [Erdős–Pach #132](https://www.erdosproblems.com/132).

The ingredient is a finite-dimensional product argument in the spirit of [Eliahou–Lecouvey's linear Kemperman transforms](https://arxiv.org/pdf/0802.3523#page=7) and [2496, §2](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md). The latter gives the field conclusion above the strict $v>9$ gate. Here we give the entire argument, including the boundary cases. In particular no finite-extension hypothesis on the ambient real numbers or on the coordinates is needed. No historical priority is asserted.

## 1. Projections and products

Translate one site to the origin. Polarization shows that $L$ is exactly the rational span of $p\cdot q$ with $p,q\in V$: pairing original sites uses squared distances, and every squared distance is itself a self-pairing. On a line, pairing against a nonzero vector would inject $V$ into $L$, contrary to $v\ge8$. Thus the real span of $V$ is the plane. Dotting against a real basis from $V$ gives a rational injection into $L^2$ (a Cartesian product), so $v\le12$.

For any nonzero $a\in V$ the map $w\mapsto a\cdot w$ has rational rank at most six. Its kernel has dimension at least two, so a perpendicular nonzero vector in $V$ can always be chosen. Some $a$ gives rank at least five. To see this, suppose all ranks were at most four. In orthogonal coordinates along two perpendicular members of $V$, scaled to make $(1,0)\in V$, let $X,Y$ denote the coordinate projections. Both have rational dimension at most four, so $v=8$ and $V=X\times Y$. For each nonzero $y\in Y$, pairing with $(1,y)$ gives $X+yY$ of dimension at most four, hence $yY=X$. Pairing with $(x,y)$ for $0\ne x\in X$ gives $xX+yY$ and forces $xX=X$. All dot products would then lie in $X$, impossible.

Now choose orthogonal axes along such an $a$ and a perpendicular member, interchanging axes so that the projection dimensions satisfy $x=\dim_{\mathbb Q}X\ge y=\dim_{\mathbb Q}Y$, $x\ge5$. Scale to have $(1,0)\in V$. Thus $1\in L$ and $X\subset L$. Let $U\subset X$ and $Z\subset Y$ be the coordinates realized on the respective axes alone. Then
$$
 \dim_{\mathbb Q}U=v-y,\quad \dim_{\mathbb Q}Z=v-x,\qquad
 UX\subset L,\quad ZY\subset L ,
$$
where products are pointwise. In particular $\dim U+\dim X\ge v$.

Choose rational spaces $0\ne A\subset U$, $B\supset X$ with $AB\subset L$, $\dim A+\dim B=\dim U+\dim X$, maximizing $\dim B$. The initial pair $(U,X)$ is available; the maximum exists since multiplication by a nonzero member of $A$ injects $B$ into $L$. For $0\ne a\in A$, $0\ne b\in B$, set $z=b/a$. Replace the pair by
$$
                   A'=A\cap z^{-1}B,\qquad B'=B+zA .
$$
The sum of dimensions is unchanged by the dimension formula for sums. Also $a\in A'$ and $A'B'\subset L$, since $(zA')A\subset BA$. Thus $zA\subset B$ by maximality. Fixing $a$ and varying $b$ shows that $A/a$ lies in the stabilizer $K_B=\{c:cB\subset B\}$.

The stabilizer of any nonzero finite-dimensional rational subspace of $\mathbb R$ is a field: it is a ring containing $\mathbb Q$, and multiplication by any nonzero member is injective and hence onto that space. Its degree divides the dimension of the space by viewing the latter over the stabilizer. In particular
$$
      [K_B:\mathbb Q]\ge\dim A\ge v-\dim B,\qquad
                         \dim B\in\{5,6\}.
$$

If $\dim B=5$, the stabilizer degree is at least three and divides five, hence is five. Since $1\in B$, we have $X=B=K_B\subset L$. For any two nonzero $b,b'\in Y$, choose $0\ne z\in Z$ with $zb,zb'\in K_B$. This is possible since each condition costs at most one dimension inside $Z$ by $ZY\subset L$ and $\dim Z=v-5\ge3$. Then $b'/b\in K_B$. Hence $Y\subset bK_B$ for any fixed $0\ne b\in Y$, and $b^2\in K_B$ by taking such a $z\in Y$ with $zb\in K_B$. All dot products would lie in $K_B$, a contradiction.

Consequently $\dim B=6$, so $L=aB$ for nonzero $a\in A$, giving $K=K_B$. Its degree is at least $v-6\ge2$ and divides six. If it is six then $L=K$ since $1\in L$. In particular this must hold whenever $v\ge10$.

In this normalization $E$ equals the field generated by $L$: for any fixed nonzero squared length $\lambda$, its ratios with the others give $L/\lambda\subset E$, which contains $1/\lambda$. Thus $E$ contains $L$. The reverse field inclusion is immediate.

## 2. Passing to the stabilizer span

Let $\widetilde V=K V$ denote the $K$-linear span. All its pairings still lie in $L$, and they span $L$ rationally since the old ones already did. The preceding argument therefore applies unchanged to $\widetilde V$; equivalently take the origin and a rational basis of $\widetilde V$ as the finite set. If $[K:\mathbb Q]<6$ this forces $\dim_{\mathbb Q}\widetilde V\le9$, since the stabilizer is still the same. This dimension is at least $v\ge8$ and is divisible by $[K:\mathbb Q]$.

If $[K:\mathbb Q]=2$, we must have $\dim_{\mathbb Q}\widetilde V=v=8$, proving the quadratic-stabilizer statement. If $[K:\mathbb Q]=3$, we have $\dim_{\mathbb Q}\widetilde V=9$ and $L$ has dimension two over $K$. It remains to analyze the Gram matrix in this latter case.

## 3. The cubic pencil

Use the axes of §1, so $(1,0),(0,b)\in\widetilde V$ for some real $b\ne0$. The first-coordinate projection of $\widetilde V$ contains $X$ of rational dimension at least five. Since it is a $K$-space contained in $L$, it is all of $L$. Pick $(t,z)\in\widetilde V$ with $t\notin K$. Then $L=K+Kt$, and $1,t,t^2$ are independent over $K$: otherwise $L$ would be closed under multiplication and itself a field, contradicting its stabilizer degree. The three displayed vectors form a $K$-basis of $\widetilde V$, by the first coordinates and $b\ne0$.

The three elements $b^2,bz,t^2+z^2\in L$ can be written as $B(t),D(t),J(t)$ for linear polynomials (possibly constant) over $K$. Form
$$
 G(T)=\begin{pmatrix}
       1&0&T\\
       0&B(T)&D(T)\\
       T&D(T)&J(T)
      \end{pmatrix},\qquad
 f(T)=\det G(T)=B(T)J(T)-D(T)^2-B(T)T^2.                 \tag{1}
$$
At $t$ this is the planar Gram matrix, so $f(t)=0$. If $B$ were constant, the coefficient of $T^2$ in $f$ would be $-B(t)-D_1^2<0$, where $D_1$ is the linear coefficient of $D$. That would contradict the independence just proved. Thus $B$ is nonconstant and $f$ has degree three with leading coefficient the negative of the linear coefficient of $B$. The minimal degree of $t$ over $K$ is exactly three; in particular $f$ is irreducible over $K$. We have $E=K(t)$, of degree nine over $\mathbb Q$.

The root $t$ is simple by characteristic zero. The first two leading principal minors at $t$ are $1,B(t)>0$. Taking $T_0$ sufficiently close on the side with $f(T_0)>0$ gives a positive-definite $G(T_0)$. A fixed real congruence now puts the pencil in the form $I+(T-T_0)C$ with $C$ symmetric. Its eigenvalues are all nonzero by the cubic degree and distinct by simplicity of the roots. They include both signs: the fixed first diagonal entry in (1) means the linear coefficient has a nonzero isotropic vector, and congruence preserves this property.

Thus all three roots are real and give rank two. Two eigenvalues of $C$ have the same sign. On the corresponding side of $T_0$, the nearer root gives a positive-semidefinite matrix and the farther gives one positive and one negative nonzero eigenvalue. On the opposite side the sole root is positive semidefinite. These are precisely the three conjugate Gram matrices over the chosen real copy of $K$.

## 4. Realization of the degree-nine alternative

Take $K=\mathbb Q(\sqrt[3]{2})$, let $t\in(0,1)$ solve $t^3-3t+1=0$, and take
$$
        (1,0),\qquad(0,\sqrt t),\qquad (t,1/\sqrt t).
$$
The cubic has no rational root and has three real roots, one in each of $(-2,-1),(0,1),(1,2)$. It has no root in $K$, since a root would generate the same cubic field but its three embeddings are real, whereas $K$ has only one real embedding. Hence it is irreducible over $K$. The vectors are $K$-independent by their first coordinates and form a rational basis of nine vectors after multiplying each by $1,\sqrt[3]2,\sqrt[3]4$. Use these nine vectors and the origin as sites; one may also omit just $\sqrt[3]4$ times the last vector for $v=8$.

In both versions the first two $K$-axes give all of $K+Kt$ in the rational pairing span, and the remaining pairings belong to it since $t^2+1/t=3$. Its stabilizer is exactly $K$, since it contains $K$ and degree six would make it a field containing $K(t)$. This realizes both stated dimensions in the cubic case, **without** imposing nineteen sites or nine lengths. The unscaled three-vector pattern is related to the boundary example in 2496, §2.

## Reproduction

Run **python3 -IB verify.py** with assertions enabled. [replay.txt](replay.txt) records the checks of the dimension alternatives and the exact example pairing spans, determinant and root-sign data. The proof is analytic.
