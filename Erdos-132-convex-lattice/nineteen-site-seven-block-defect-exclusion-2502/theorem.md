# Excluding squared-distance rank seven at nineteen sites with a deficient coordinate image

**Theorem.** There is no set of nineteen distinct planar points with at most nine positive distances and rational rank exactly seven for the set of squared distances.

**Consequence for [Erdős–Pach #132](https://www.erdosproblems.com/132).** Together with [2493](https://github.com/blakestone-x/math/blob/87a262cb999481aace92545498dd5171b95ac811/Erdos-132-convex-lattice/nineteen-point-squared-distance-rank-seven-2493/theorem.md), any nineteen-point failure has squared-distance rank at most six and hence at least six independent rational affine dependencies among its sites by [2488, §1](https://github.com/blakestone-x/math/blob/ad1a0a4421033530ce3e755367daac66ef63b9cd/Erdos-132-convex-lattice/rational-affine-squared-distance-rigidity-2488/theorem.md). Neither assertion excludes the smaller ranks.

The new step concerns rational affine dimensions eleven through thirteen. We use the field and dimension conclusions of [2496](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/rational-defect-convex-layers-2496/theorem.md) and the rank and circle arguments in [2499](https://github.com/blakestone-x/math/blob/aae2328998d5fb9aa6284e7233068786dcbbb440/Erdos-132-convex-lattice/seven-field-block-obstruction-2499/theorem.md). We do **not** assume that all fourteen coordinate directions occur in the deficient case.

## 1. Reduction and notation

Let $d$ count positive lengths, let $L$ be the rational span of their squares, and let $V$ be the rational span of site differences. Write $s=\dim_{\mathbb Q}L=7$ and $q=18-\dim_{\mathbb Q}V$. Thus $q\ge4$ by 2488. If $d\le8$, there must be a squared-label relation with nonzero coefficient sum, as otherwise the rank bound under (A) in 2488 would give $18\le14$. This leaves $d=8$ and exactly one relation up to scaling. The scalar identity (2) and §3 of 2493 apply verbatim: the argument needs only the unique relation normalized to coefficient sum one and nineteen sites, not any diameter multiplicity. With eight instead of nine labels the first nonzero moment index is at most eight by the same Vandermonde argument. This would give $q\le3$. Hence $d=9$.

Now 2496 gives $4\le q\le7$ and, after a similarity, the squared labels $\ell_1,\ldots,\ell_9$ span a degree-seven real number field $K$. The case $q=4$ is 2499. Suppose $q=5,6,7$, and set $e=q-4\in\{1,2,3\}$. Then $\dim_{\mathbb Q}V=14-e$.

Choose a real basis of two site differences. Their Gram matrix has entries in $K$ by polarization and is nonsingular. Taking dot products with these two vectors injects $V$ into $K^2$ with the Euclidean pairing given by the inverse Gram matrix. In particular we need not choose orthonormal coordinates in $K$.

Let $H=\mathbf1^\perp\subset\mathbb Q^{19}$ and let $W$ be the kernel in $H$ of the map $x\mapsto \sum_a x_a p_a$ for sites $p_a$. For nine label weights $v$ use the symmetric bilinear form on $H$
$$
 C(v)(x,y)=-\tfrac12 x^\top\Big(\sum_l v_l A_l\Big)y,
$$
where $A_l$ is the adjacency of label $\ell_l$. Use a splitting field $F\subset\mathbb C$ for $K$ and index the seven embeddings by $i$, with $1$ the physical real embedding. Write
$$
 f_i=\sigma_i(\ell),\qquad h_i=\sigma_i(\ell^{\circ 2}),\qquad
 G_i=C(f_i),\qquad H_i=C(h_i).
$$
Here $\ell$ lists the squared distances, so $\ell^{\circ2}$ lists the fourth powers. As in 2499, the $f_i$ form a basis for a seven-dimensional row space $\mathcal F$ defined over $\mathbb Q$, by the Vandermonde matrix on a power basis.

After extending scalars to $F$, the embedding coordinates identify $H_F/W_F$ with a subspace
$$
 Z\subset \bigoplus_{i=1}^7 U_i,\qquad U_i=F^2,\qquad \operatorname{codim}Z=e.
$$
Indeed the seven embeddings on both coordinates identify $K^2\otimes_{\mathbb Q}F$ with the full sum, and our rational injection has dimension $14-e$. Choose any linear lift of $Z$ to $H_F$, so that $H_F=W_F\oplus Z$. On the ambient direct sum the form for block $i$ is the nonsingular embedded inverse Gram pairing on $U_i$ alone. Its restriction to $Z$, extended by zero on $W_F$, is $G_i$.

The Galois group acts semilinearly on the blocks by applying its field automorphism and permuting the embedding indices. It preserves $Z$: the embedded coordinate tuple of each rational input is fixed under this action, and these tuples span $Z$ over $F$. We do not require the chosen lift to be Galois invariant.

## 2. How many independent block coordinates can be lost?

Let $E$ be the annihilator of $Z$ in the dual of the block sum, so $\dim_F E=e$. This space is stable under the induced semilinear action. For a subset $J$ of the seven indices define
$$
 \delta(J)=\dim_F\{w\in E:\ w \text{ is supported on }J\}.
$$
We claim the following upper bounds:
$$
\begin{array}{c|rrrrrrrr}
 |J|&0&1&2&3&4&5&6&7\\ \hline
 \delta(J)&0&0&0&0&1&1&2&3.
\end{array} \tag{1}
$$

The seven coordinate projections of $E$ have the same nonzero rank, one or two, by transitivity on the embeddings. Write $N_i$ for their kernels in $E$. If $e=1$ all are zero. In general their intersection is zero, and if two kernels coincide, the invariant equality relation on the seven indices has equal-sized classes by transitivity. Primality forces all kernels to coincide, hence be zero. Thus unless the assertion is immediate from zero kernels, all seven kernels are distinct. If they are lines then any two meet only at zero; a nonzero vector has at most one zero block. This also gives (1).

The only remaining case is $e=3$ with rank-one projections. Each kernel is the kernel of a nonzero linear functional on $E$, unique up to scalar. These seven distinct projective points in the projective plane of $E^*$ span it since the kernels have zero intersection. The semilinear action preserves incidence. The Galois permutation group contains a seven-cycle: its order is divisible by seven by transitivity, so Cauchy's group theorem supplies an element of order seven. The action is faithful on the embeddings because their images generate the splitting field. Thus this is an order-seven semilinear action on our configuration. If four of the points lay on a line, its orbit would have size one or seven. A fixed line through one of the points contains them all, impossible. Seven distinct lines each containing at least four points would use at least $7\binom42=42$ unordered pairs, exceeding $\binom72=21$ since two points specify a unique line. Therefore no four are collinear.

In particular no nonzero member of $E$ vanishes on four blocks: the functionals annihilating such a member would be collinear. Vanishing on at least two blocks leaves at most one dimension because the two functionals are nonproportional. These statements give (1), including the trivial bounds for six and seven indices.

For use below, the projection of $Z$ onto blocks $J$ has codimension $\delta(J)$ there, by duality. For disjoint index sets $I,J$, projecting $Z\cap\{z_i=0:i\in I\}$ onto the blocks $J$ has codimension $\delta(I\cup J)-\delta(I)$: subtract the projected dimensions on $I\cup J$ and $I$. Hence for $|I|\le2$ and $|J|=k$, the rank of any combination of the $G_j$, $j\in J$, with all $k$ coefficients nonzero, on that restriction is at least
$$
                      2k-2\delta(I\cup J). \tag{2}
$$
The original form on $k$ blocks is nonsingular and a restriction of codimension $b$ loses at most $2b$ in rank, by deleting $b$ rows and columns in an adapted basis. Pullback by a surjection to the projected subspace preserves the restricted rank.

## 3. Zero normalization

By (1) the individual block projections are onto. Thus $\ker G_i=\Delta_i=W_F\oplus\{z\in Z:z_i=0\}$. As in 2499, §2, $H_i$ restricted to $\Delta_i$ has rank at most three. This uses the real fourth-moment calculation at the physical embedding, then conjugation of the vanishing minors. No positivity over $F$ is needed.

If $h_1\in\mathcal F$, expand $H_1$ in the $G_j$. Let $k$ count nonzero coefficients away from the first block. Taking $I=\{1\}$ in (2), for $k=2,3,4,5,6$ the respective lower bounds are $4,4,6,6,6$, all greater than three. Hence at most one other block occurs, and subtracting a real multiple of $G_1$ leaves rank at most two. The coefficient of $G_1$ is real by uniqueness of the label expansion under complex conjugation. This is impossible by 2499, §§5–6: for these nineteen sites, rank at most three for $H_1-aG_1$ forces at least eighteen cocircular sites, whose nine squared labels cannot have rank seven. Those sections do not require a full embedding image.

## 4. Nonzero normalization

Suppose $h_1\notin\mathcal F$. Use the rational quotient coordinates in 2499, §2: the all-ones vector lies outside $\mathcal F$ since its form is nonsingular on $W$. Choose $v\in\mathbb Q^9$ so that
$$
 h_1=\alpha\mathbf1+\beta v+\sum_j b_j f_j,\qquad
                   \alpha,\beta\in K.
$$
Here $\mathbf1,v$ are complementary to $\mathcal F$ and the quotient coordinates are rational-linear functions of the label row. The restriction to $W$ has rank at most three, so $\beta\ne0$ as $q\ge5$.

Put $\tau=\alpha/\beta$. In a rational basis of $W$ the pencil $C(v)|_W+X C(\mathbf1)|_W$ has determinant of degree $q$ over $\mathbb Q$ and has nullity at least $q-3$ at $X=\tau$. Hence that root has multiplicity at least $q-3$ (expand the determinant after choosing a basis beginning with null vectors at the root). If $\tau$ were irrational its degree would be seven, so all seven conjugates would have multiplicity at least $q-3$, impossible since $7(q-3)>q$. Consequently $\tau$ is rational. As before, all conjugates take the form
$$
 H_i/\sigma_i(\beta)=B+\sum_j c_{ij}G_j,\qquad
                       B=C(v+\tau\mathbf1). \tag{3}
$$

Let $r=\operatorname{rank}(B|_W)\le3$. The radical $W_0$ of this restriction has rational dimension $q-r$, and lies in the radical of $B$ on all of $H$. To check the latter statement, take rational $w\in W_0$. By the positive real fourth-moment identity of 2499, §2, its second moments vanish. As in §3 there, $B(w,-)$ is represented by a rational vector in the span of the centered coordinate vectors. Any nonzero real projection of $V$ has rational rank at least $(14-e)-7\ge4$, since dotting with a nonzero member of the kernel on a line injects that kernel into $L$. A nonzero rational vector in the centered coordinate span would give a projection of rank at most one. Thus $B(w,-)=0$ on all $H$.

All centered label matrices now act by scalars on $W_0$, because among the basis forms of (3) and $C(\mathbf1)$ only the last can act nontrivially there. The mixed-moment argument of 2499, §3, gives $\dim W_0\le2$: the first nonzero scalar power has index at least three, lower moments vanish, and weighting the preceding constant power by $|z|^2 w$ kills all mixed leading moments. Hence $q-r\le2$. We must have $q=5$, $e=1$, $r=3$.

## 5. Comparison on the one-defect hyperplane

Now $Z$ is a single hyperplane with equation $\sum_i \phi_i(z_i)=0$, where every block functional $\phi_i$ is nonzero by transitivity. Let $Y$ complement $(W_0)_F$ in $W_F$, so $B|_Y$ is nonsingular of rank three. For $i\ne k$ restrict both sides of (3), for rows $i$ and $k$, to
$$
 Y\oplus\{z\in Z:z_i=z_k=0\}.
$$
Both forms have rank at most three, and their rows and columns on $Y$ agree. Eliminate that common rank-three block. Both Schur complements are zero, so the combination $\sum_{j\ne i,k}(c_{ij}-c_{kj})G_j$ vanishes on the remaining subspace. This forces all its coefficients zero. Indeed a single nonzero coefficient gives rank two by projection onto the corresponding block, and for $k'\ge2$ nonzero coefficients the rank is at least $2k'-2>0$ by the one-defect version of (2).

Thus all off-diagonal entries in column $j$ agree, say with $c_j$. The form $B'=B+\sum_j c_jG_j$ has $(W_0)_F$ in its radical and rank at most three on $\Delta_i$ for every $i$. After eliminating $Y$ its Schur form on $Z$ therefore vanishes on every $\{z\in Z:z_i=0\}$. This implies it vanishes globally. Fix one block $p$ and $v_p$ there with $\phi_p(v_p)=1$. The hyperplane $Z$ is spanned by $\ker\phi_p$ in that block and vectors $x_j-\phi_j(x_j)v_p$ for $j\ne p$, $x_j\in U_j$. Any two of these generators together occupy at most three blocks, and hence belong to a common one-block deletion. Their Schur pairing is zero.

We conclude that $B'$ has rank three. Equation (3) gives
$$
 H_1-\beta(c_{11}-c_1)G_1=\beta B'.
$$
The coefficient of $G_1$ is real since complex conjugation fixes embedding one, permutes the other embeddings, and respects the unique label expansions. This is again impossible by the low-rank circle argument of 2499, §§5–6. All cases are excluded.

## Reproduction

The proof is analytic. Run **python3 verify.py** with assertions enabled for auxiliary integer checks of the orbit count, the deleted-block rank thresholds, and an explicit one-defect hyperplane example. The expected output is in **replay.txt**.
