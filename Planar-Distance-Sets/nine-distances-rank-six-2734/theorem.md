# Nine distances at nineteen or more sites: the last rank-six case

**2734.** Let $S$ consist of $n\ge19$ distinct points in the Euclidean plane realizing exactly nine distinct positive distances. Write $\lambda=(\lambda_l)_{l=1}^9$ for the row of their **squares**, in any order, and put $s=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}\{\lambda_l\}$.

**Theorem.** $s=6$ is impossible. In particular $s\ge6$ holds if and only if $S$ is a regular 19-gon, up to similarity. In that case $s=9$.

For the last assertion use [2691][2691] at $d=9$ for $s\ge7$, including the converse. Thus *any* set with nine distances at $n=20$ has $s\le5$, and the same restriction holds at $n=19$ outside the regular polygon. The $n\ge21$ restriction was already known from [2697][2697]. No multiplicity assumptions are made, and this is not a classification at lower ranks or a solution of [Erdős–Pach #132](https://www.erdosproblems.com/132).

## 1. Reduction to six independent coordinate planes

Suppose $s=6$. Choose one realizing pair for each label. Their union has at most eighteen sites; **pad to exactly nineteen** with arbitrary other sites of $S$. The nine squared labels, and hence $s$, have not changed. The rational affine dimension need not be preserved. In all that follows $P$ is this nineteen-site set, and
$$
                   v=\dim_{\mathbb Q}\operatorname{span}_{\mathbb Q}(P-P)
$$
is recomputed on $P$ alone. There are not eighteen lengths, so $P$ is not collinear. Taking dot products with two independent differences embeds this rational span into the square of the rational label span, by polarization. Thus $v\le12$.

Here is the exact earlier case split at $n=19,\ d=9,\ s=6$; none of these inputs requires any distance-multiplicity bound.

* [2520][2520] gives $v\ge8$: if $18-v\ge9$, then $18-v\le10$.
* At $v=8$, [2547][2547] says **some** rational relation on $\lambda$ fails on $\lambda^{\circ 2}$, whereas [2548][2548] says **every** such relation persists. Here and below powers of a row are entrywise; no restriction is imposed on the sum of coefficients of a relation.
* [2539][2539] excludes $v=9$, and [2565][2565] excludes $v=10,11$.

We therefore have $v=12$. As in [2496, §2][2496], since $v>3s/2=9$, a similarity makes the rational span of the squared lengths a real number field $K$ of degree six. This means it is a subfield of $\mathbb R$, not necessarily totally real. Translate a site to zero and take a basis of two independent differences. Their Gram matrix has entries in $K$, so polarization and inversion give site coordinates in $K^2$. Their rational span is **all** of $K^2$ by dimension.

On the zero-sum space $\mathcal H$ of weights on $P$, take the kernel $W$ of the weighted point sum **over the rationals**, then extend scalars to $\mathbb C$, so $\dim W=6$. Identify $Z=\mathcal H/W$ with the dot-orthogonal complement of $W$ in $\mathcal H$. This uses the usual bilinear dot product, nondegenerate on $W$ by its rational basis. Site functions modulo constants are covectors on $\mathcal H$, and $Z^*\subset\mathcal H^*$ is the annihilator of $W$. All forms here are symmetric bilinear, not Hermitian.

Number the embeddings $\sigma_i$ of $K$ with the physical one first. The two conjugate coordinate functions modulo constants at index $i$ span a plane $U_i$. Scalar extension of $K^2$, or the invertible embedding matrix on a power basis, gives
$$
                      Z^*=\bigoplus_{i=1}^6 U_i .
$$
The Galois group of a normal closure acts semilinearly on algebraic data, transitively permuting the six planes. We transfer identities, ranks and inclusions in algebraic bases, not inequalities, by this action.

For a label row $c$ let $C(c)$ be the restriction to $\mathcal H$ of the hollow matrix with entries $c_l$ on ordered pairs of label $l$. This map is injective by testing differences of unit weights. Define
$$
     f_i=\sigma_i(\lambda),\quad G_i=C(f_i),\quad H_i=C(f_i^{\circ2}),
     \qquad \mathcal F=\operatorname{span}_{\mathbb C}\{f_i\}.
$$
Here $\mathcal F$ is the six-dimensional complexification of the rational space of rows obtained by applying rational-linear functionals to $\lambda$. By the squared-distance expansion $G_i$ is minus twice the embedded metric in the two coordinate variables; its support (image in covectors) is $U_i$. In the three-dimensional label quotient $\mathbb C^9/\mathcal F$ let $B_i=[f_i^{\circ2}]$. Two inputs from [2519, theorem and §2][2519] are
$$
        B_i\ne0\quad\text{for all }i,\qquad
        \operatorname{rank}(H_1-cG_1)>4\quad(c\in\mathbb R).       \tag{1}
$$
Indeed $v>9$ gives the first for $i=1$, hence for every index. The second is the rank-four circle argument exactly at these parameters: rank at most four forces at least eighteen sites on one circle, already realizing all nine chords of a regular polygon of order eighteen or nineteen, with squared-distance rank at most three or exactly nine. In particular those eighteen cocircular sites are themselves impossible. For later use, if $t$ is the physical quadratic rank above affine evaluations and $u$ the added rank of the two radial cubics (coordinates times squared norm), then
$$
             \operatorname{rank}(H_1-cG_1)\ \ge\ t+2u .          \tag{2}
$$
Indeed on weights killing affine functions the quadratic block has rank $t$ by the positive second-moment formula below. Weights also killing quadratics pair with arbitrary weights by the radial cubic moments against the two linear coordinates, with rank $u$. Eliminate the nonsingular $t$-block, leaving a zero block with this rank-$u$ pairing, which costs at least $2u$ further ranks.

### The matched-pair input with zero defect

We record the following version of the [2565 matched-pair calculation, Appendix][2565]. For a Galois-equivariant perfect matching of the six indices with partner $j$ of $1$, we cannot have
$$
             H_1-\eta H_j=cG_1+c'G_j,\qquad
             \eta,c,c'\in\mathbb R,\quad\eta\ne0.                \tag{3}
$$

The **main theorem** of 2565 only treats $12-v=1,2$. For clarity, here is how its separate Appendix proof of (5) applies for $12-v=0$. The partner is fixed by conjugation, and a group element sending $1$ to $j$ interchanges them. The coordinate planes are independent. Thus the Appendix through “The surviving fourth power” applies verbatim: the linear space including constants has dimension five; the interpolation dimension is nineteen; and both metric tensors are nonsingular, the first positive definite. These steps use the pair identity and the interchange, not any dependencies among the six planes. In the notation there they yield two Euclidean coordinates $z,w$ after sign, scale and rigid motions, with $x=z+w,\ y=z-w$, in one of the following alternatives:
$$
          xy=0 \qquad\text{or}\qquad x(y-a)=0,\quad |x|^2+|y|^2=2k>|a|^2.
$$
The two compared squared lengths still depend only on the label.

In “Support under a defect and the two groups” the support lower bound is now **six**. In fact the independent real components of $x$ modulo constants belong to $U_1+U_j$ and to the rational space of functions modulo constants supported on its nonzero sites. Their intersection has dimension at least two, a rank condition in algebraic bases. Hence all three matched pair spaces have intersections there of dimension at least two. They are in direct sum, so the number of sites in that support is at least six. The same applies to $y$ or $y-a$ respectively. This replaces the only dependence on the affine deficiency in that proof. The rest of the same subsection gives either a circle or two concentric groups of total size at least eighteen: two squared lengths $s',t'$ agree within groups, and otherwise agree or have constant sum by the pair identity. The Appendix's “Angular count” applies unchanged with nine labels and the same group sizes: it forces equal radii. In either event at least eighteen sites are cocircular, excluded above. This proves (3) by the cited calculation.

## 2. Restricted forms and moments

We use the framework of [2565, §1][2565] and [2697, §1][2697], recording the necessary facts here. For a label class $[c]$ define its full action and compression
$$
      T([c])=C(c)|_{W\times\mathcal H},\qquad R([c])=C(c)|_{W\times W}.
$$
They are well defined because all $G_i$ kill $W$. The row $-\mathbf1$ gives the usual dot product, so its full action is inclusion under the dot-product identification. Write $T_i=T(B_i)$ and $R_i=R(B_i)$, with common compression rank $b$. Define
$$
      \widehat\Delta_i=\operatorname{ann}_{\mathcal H}U_i,\qquad
      \Delta_i=\operatorname{ann}_{Z}U_i,\qquad
      \Delta_{ik}=\Delta_i\cap\Delta_k .
$$

In physical orthonormal coordinates $p_a$ and on real weights killing affine functions, expansion gives
$$
 H_1(w,w)=2(\operatorname{tr}M)^2+4\operatorname{tr}(M^2),
                    \qquad M=\sum_a w_a p_a p_a^\top.
$$
When $M=0$ the remaining output modulo constants is the linear evaluation of $-4p\cdot\sum_a w_a |p_a|^2p_a$. Extending scalars and transferring algebraic rank and containment statements gives
$$
     b\le3,\qquad \operatorname{rank}(H_i|_{\widehat\Delta_i})\le3,
                \qquad T_i(\ker R_i)\subset U_i .                   \tag{4}
$$
In particular, if $B_i$ occurs projectively more than once then $T_i(\ker R_i)=0$: the possible image lies in two independent planes.

Let $h$ be the dimension of the span of the $B_i$, and $a$ the number of distinct projective directions. The classes in each direction have the same size $6/a$ by transitivity. In particular $a$ divides six.

**The common kernel when $h=2$.** Let $N=\bigcap_i\ker R_i$. It is rationally defined, since the system is Galois invariant (equivalently reduce its row space to echelon form). For any rational $w\in N$, the vectors $T_iw$ belong to $U_i$ and span at most two dimensions. If one were nonzero then all six would be nonzero conjugates, impossible by independence. Thus the full actions of the entire two-space kill $N$. All full actions on $N$ are therefore scalar multiples of inclusion: the label quotient has dimension three and contains the dot-product class.

Here are the detailed consequences. Suppose $N\ne0$. Take the first index $k$ for which $C(\lambda^{\circ k})$ pairs $N$ nontrivially with $\mathcal H$. It exists by Vandermonde on the distinct nonzero labels; $k\ge3$. Its compression to $N$ is a nonzero real scalar times the dot product. For real $w\in N$ write the physical sites as complex $z_a$ and put $M_{i,t}=\sum_a w_a z_a^i\bar z_a^t$. If all moments of degrees below $l$ vanish, then for $l/2<j\le l$ take $u_a=w_a|z_a|^{2(l-j)}$, of sum zero. Expansion gives
$$
 (-1)^l C(\lambda^{\circ j})(w,u)
       =\sum_{i+t=l,\ i,t\le j}\binom ji\binom jt |M_{i,t}|^2.
$$
Indeed both site degrees must reach $l$, so both are exactly $l$. Starting at $l=2$ with $j=l<k$ gives all moments of degrees below $k$ zero by induction. At $l=k$, use $j=k-1$ to kill every mixed moment of degree $k$. Equivalently the moments of the norm form times all degree-$(k-2)$ homogeneous polynomials vanish. Finally at $j=l=k$ only the pure moments survive, giving rank at most two. Hence
$$
                       \dim N\le2\quad\text{if }h=2.               \tag{5}
$$
These moment conclusions apply also at equality in (5).

## 3. The possible directions

When a linear combination with nonzero coefficients uses two forms of rank $b$ whose supports span dimension $D$, it has rank at least $2b-2(2b-D)$. Indeed take their formal direct sum and restrict to a subspace of codimension $2b-D$; each restricted tensor factor loses at most this many ranks. We will use this observation repeatedly.

**A pencil, $h=2$.** By (5) the two generating compression supports together span at least four dimensions, so $b\ge2$. If $b=2$ the supports are independent, and no third direction can have rank two; $a=2$. If $b=3$ and $a>2$, the support span has dimension exactly four: at dimension five or more a third direction has rank at least four. On $W/N$ of dimension four the determinant of this pencil is not identically zero. Indeed take the physical positive semidefinite form to $\operatorname{diag}(1,1,1,0)$ in a real basis. The span has a real basis by conjugation. A second real generator with last column $(u,c)$ has $(u,c)\ne0$ by the common-kernel quotient. For its scalar multiple added to the first form the linear determinant coefficient is $c$, and for $c=0$ the quadratic one is $-u^\top u\ne0$. Thus $a\le4$ by the degree of the determinant, and $a$ is two or three.

**A net, $h=3$.** The span contains the dot product, so $b\ge2$. At $b=2$ three generating supports are independent and the rank of a sum is twice the number of nonzero coefficients in that basis. Thus $a=3$. At $b=3$ only $a=3,6$ are possible. We exclude $a=6$ next.

There are no four of the six projective points on one line. Such a line would be unique, since two require seven distinct points. It would be preserved by the group, contradicting transitivity and spanning. Thus outside any two indices the remaining classes span, and outside any one index there is a quadrangle (four points, no three collinear). For the latter assertion choose a triangle among the five. Unless there is a quadrangle, every extra point lies on a side, and both must lie on the same side: points strictly off the vertices on different sides would give a quadrangle together with the two vertices off their common corner. This would put four points on a line.

For $z\in Z$ supported in the coordinate block dual to $U_j$, take a quadrangle outside $j$. On its four indices put $L_i=H_i(\,\cdot\,,z)|_W$. By (4), $L_i$ annihilates the radical of $R_i$, so belongs to the support $E_i$ of $R_i$. If $\sum\alpha_i B_i=0$ is the projective relation, then all four coefficients are nonzero and $\sum\alpha_i L_i=0$. The map
$$
            \bigoplus E_i\longrightarrow W^*,\qquad
                         (l_i)\longmapsto\sum\alpha_i l_i
$$
has rank six because the corresponding forms span a space containing the dot product. Its kernel has dimension $4\cdot3-6=6$, and contains the six-dimensional image $w\mapsto(R_iw)_i$. Thus $L_i=R_iw$ for a common $w$, extending by linearity to the full span of the classes. Evaluating at the dot-product class gives $w=0$ since $z\perp W$. Varying the block shows that all $H_i$ pair $W$ with $Z$ by zero.

Now $H_i|_Z$ vanishes on $\Delta_i$ by (4), since its $W$-block already has rank three. Each off-diagonal block of $H_i|_Z$, and each diagonal block modulo its $G_j$ line, varies linearly with $B_i$: relations among these classes give combinations of the $G_j$. For a block pair $j,k$ (possibly equal) such an entry vanishes at all $i$ outside $j,k$, hence everywhere by spanning. Thus $H_i|_Z$ is a multiple of $G_i$, by its vanishing on $\Delta_i$. The physical multiple is real, contradicting (1).

## 4. Repeated directions

Only repeated directions remain, including $h=1$. Let $I$ denote the class containing $1$, with $\eta_i B_i=B_1$ on $I$, $\eta_1=1$. Since $T_1$ kills $\ker R_1$, there is a common Schur correction $F$ of rank $b$ on $\mathcal H$ for the forms $\eta_iH_i$. Explicitly, take the pairings against a complement of $\ker R_1$ in $W$, multiplied through the inverse of the compression on that complement. This gives $F$ independent of the complement; for $b=0$ take $F=0$. It is real by the physical formula. Its support is $E=T_1(W)$, with $E\cap Z^*=0$ since the restriction to $W$ has dimension $b$. Subtracting gives forms descending to $Z$:
$$
 M_i=\eta_i H_i-F=M_1+\sum_j a_{ij}G_j,\qquad
              \operatorname{rank}(M_i|_{\Delta_i})\le p=3-b .       \tag{6}
$$
Indeed the correction removes rank $b$ on the full deletion in (4). The expansions of differences are unique, taking $a_{1j}=0$. The stabilizer of $I$ acts transitively on $I$, taking normalized forms to the corresponding ones up to a **common** scalar by uniqueness of normalization. This includes $F$ by its intrinsic definition. Thus equality patterns in columns of the coefficient array are preserved: differences transform by the same scalar and permutation of indices.

For rows $i,k\in I$ call a column $j\notin\{i,k\}$ an outside disagreement if $a_{ij}\ne a_{kj}$. If $l$ counts these then
$$
      2l=\operatorname{rank}\big((M_i-M_k)|_{\Delta_{ik}}\big)\le 2p,            \tag{7}
$$
since the remaining nonzero blocks are independent. When each column is constant away from its diagonal, absorb the common values into $A$, so $M_i=A+c_iG_i$. The coefficient $c_1$ is real by conjugation. In this situation if $|I|>p+2$, then $\operatorname{rank} A\le p$. Indeed if larger, a nonsingular principal submatrix of size $p+1$ or $p+2$ exists: pivot symmetrically on a nonzero diagonal or, if none, an invertible two-by-two principal block, and iterate on the Schur complement until first exceeding $p$. Such a witness uses at most $p+2$ coordinate planes, so it survives a deletion by some $i\in I$, contradicting (6). This completion would give $\operatorname{rank}(H_1-c_1G_1)\le b+p=3$, impossible.

Suppose $h\ge2$. By §3, $p\le1$ and $|I|=2$ or $3$. No column **outside $I$** varies among its rows. In fact at most one could vary by (7): two nonconstant functions distinguish some common pair, since a function constant across different fibers of a nonconstant one is constant. A unique varying outside column would be fixed by the stabilizer of $I$, and thus have orbit of size at most $a<6$, impossible.

* If $|I|=2$, its two rows differ only in their own columns. The classes give an equivariant matching. The two indices are real embeddings by conjugation fixing the physical index and hence its partner. All coefficients in the pair identity are real by uniqueness. This contradicts (3).
* If $|I|=3$ and $p=0$, (7) makes all columns constant off the diagonal, and completion applies.
* The remaining case $|I|=3,\ p=1$ has $h=a=2,\ b=2$. It is excluded in the [three-index argument](triple.md), part of this proof.

## 5. All six directions equal projectively

Here $I$ consists of all six indices. Unless completion already applies, each column has nonconstant off-diagonal values, with the same profile of multiplicities by transitivity. If there are $t$ unequal unordered pairs among the five off-diagonal values in a column, (7) gives
$$
                      6t\le15p,\qquad t\ge4 .
$$
Thus $p=2$ or $3$, and the only possible profiles are $(4,1)$, $(3,2)$ and $(3,1,1)$, with $t=4,6,7$ respectively. Call the largest part in each column its majority.

**One exception per column.** In the first profile, by transitivity there is one exception per row too, defining a fixed-point-free equivariant permutation $\pi$. Absorb majorities as in §4:
$$
                  M_i=A+c_iG_i+d_iG_{\pi(i)},\qquad d_i\ne0 .
$$
Again $c_1$ is real. The majority construction is canonical under the common scaling of normalized forms: equivalently in each block of $M_i$ remove the two indicated exceptions to get the same $A$. Thus $A$ is invariant up to scale, and its support $S_0$ is invariant. Write $r=\dim S_0$,
$$
     r_i=\dim(S_0\cap U_i),\qquad
     r_{i\pi}=\dim(S_0\cap(U_i+U_{\pi(i)})).
$$
Choose any $r$ scalar coordinates in the six planes giving an isomorphism on $S_0$. At least $r_{i\pi}$ chosen coordinates belong to the indicated pair. This intersection number is constant in $i$, and each block appears twice in the six indexed pairs, so $r_{i\pi}\le\lfloor r/3\rfloor$.

Restricting $A$ to $\Delta_i$ gives rank at least $r-2r_i$, by losing at most $r_i$ on each tensor factor. Its support meets the surviving $\pi(i)$-plane in dimension at most $r_{i\pi}-r_i$ by projection. Adding the rank-two exception therefore gives, by the direct-sum rank bound in §3,
$$
                    p\ge r+2-2\lfloor r/3\rfloor .                \tag{8}
$$
At $p=2$ this forces $r=0$; at $p=3$ it permits only $r=0,1,3$. For $r\le1$ the rank of $H_1-c_1G_1$ is at most $b+r+2\le4$, contrary to (1).

At $r=3,\ p=3$, the same calculation forces $r_{i\pi}=1$ for all $i$. Every scalar coordinate basis as above therefore uses exactly one coordinate in each indexed pair. It follows that the projection of $S_0$ onto each pair has dimension one: otherwise two independent scalar coordinates there could be extended to such a basis. This projection coincides with the intersection, so each pair projection preserves $S_0$. If two distinct pairs overlapped in one block, composing their projections would give a single-block projection preserving $S_0$. By transitivity all single-block projections would preserve it, with equal ranks; $r=3$ would then be divisible by six. Hence the pairs form a perfect matching, and subtracting the matched rows gives (3), again with real coefficients by conjugation and uniqueness.

**Two exceptions per column.** In the remaining profiles $p=3$, and each row also has two exceptions. Some pair $i,k$ has three outside disagreements because $6t>2\cdot15$. For this pair (7) has rank six, so both restricted forms have rank three and their supports lie in the sum of those three disagreement planes: the sum of the supports has dimension at most six and must contain the support of the difference. Going from $M_i|_{\Delta_i}$ to this double deletion loses no rank, so the support before the extra deletion can use only those planes and the $k$th plane modulo $U_i$. Indeed projection of the support contains the restricted support and both have dimension three. The analogous claim holds for row $k$.

Among the four outside columns there is one agreement, say at $j$. The value must be the majority for both: if both were exceptional at $j$, at most two more exceptions would be available across the two rows, short of three disagreements. By transitivity every column $j$ has such a pair agreeing in its majority. Absorb all majority values into a common $A$ as before, now with two exceptional terms per row besides the diagonal. To test any block $(j,l)$, including $j=l$, use such a pair at $j$ and choose one row avoiding $l$. Its $(j,l)$ block vanishes by the support test. The diagonal correction terms do not affect this block, since the row index differs from $j$ and the value at $j$ is the majority. Thus $A=0$. But then the two nonzero exceptions have rank four on the single deletion, contrary to (6).

This concludes the proof, including the linked three-index argument. $\square$

## Scope and sources

The proof is analytic. The [three-index argument](triple.md) is an integral part; [antecedents.sha256](antecedents.sha256) lists the exact versions used at [commit 09bdb0cb282a](https://github.com/blakestone-x/math/tree/09bdb0cb282a94dc2d9b0c34c42a108757b5018c), checked December 14, 2026. The predecessor results separately cover the smaller affine dimensions; we treat the independent six-plane case and the palette-preserving selection. No historical priority, formal verification or external peer review is claimed.

[2496]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md
[2519]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/rank-six-closed-fourth-power-2519/theorem.md
[2520]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/nineteen-site-six-label-rank-nonfield-gate-2520/theorem.md
[2539]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/nineteen-site-degree-six-field-affine-rank-nine-exclusion-2539/theorem.md
[2547]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/nineteen-site-closed-fourth-powers-two-triangles-2547/theorem.md
[2548]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/nineteen-site-nonzero-fourth-powers-common-plane-2548/theorem.md
[2565]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/nineteen-site-two-defective-dimensions-2565/theorem.md
[2691]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Planar-Distance-Sets/rational-defect-two-2691/theorem.md
[2697]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Planar-Distance-Sets/rational-defect-three-2697/theorem.md
