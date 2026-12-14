# Six embedding planes at nineteen sites: excluding rational affine dimension nine

Let $P=\{p_1,\ldots,p_{19}\}$ consist of nineteen distinct planar sites realizing exactly nine positive distances. Let $\lambda$ be the row of the nine distinct **squared** lengths in any order. Write
$$
 L=\operatorname{span}_{\mathbb Q}\{\lambda_1,\ldots,\lambda_9\},\qquad
 V=\operatorname{span}_{\mathbb Q}(P-P).
$$

**Theorem.** If $\dim_{\mathbb Q} L=6$, then $\dim_{\mathbb Q}V\ne9$.

Thus in this setting, among the two low rational affine dimensions eight and nine permitted by [2520][mom], only eight remains. We make no multiplicity assumption. The proof does not exclude affine dimension eight or the higher dimensions ten through twelve, and does not resolve [Erdős–Pach #132](https://www.erdosproblems.com/132).

**Idea.** We use six field embeddings. On the nine-dimensional coordinate space the relations among their six two-dimensional supports form a three-space. Its projections have rank one everywhere or rank two everywhere. For closed fourth powers we deal with these alternatives separately. Otherwise we compare six Schur complements. The difficult rank-two moment case yields a single rational line supporting all residual restrictions. This improves a pairwise rank estimate from two to one. We use earlier rank and moment calculations, primarily [2499][seven], [2502][defect], [2519][circle] and [2520][mom]. No priority is claimed.

## 1. Setup and the rank-four obstruction

Suppose $\dim_{\mathbb Q}V=9$. By the degree-six conclusion of [2532][field], after a similarity $L$ is a real degree-six number field $K$. More specifically at dimension nine it suffices to apply [2524][tri] and [2527][real], since the quadratic alternative of 2524 would require dimension eight. We translate a site to the origin and use the same symbols after the similarity.

Let $H=\mathbf1^\perp$ be the space of zero-sum weights on the sites and put
$$
 W=\ker\left(H_{\mathbb Q}\longrightarrow V,\quad
                    w\longmapsto \sum_a w_a p_a\right).
$$
Thus $q=\dim W=9$. Extend rational spaces to $\mathbb C$ unless otherwise indicated. Work with symmetric **bilinear** forms. For any row $f$ of nine labels, let $D(f)$ be its zero-diagonal distance matrix, with entry $f[j]$ on a pair of label $j$; write $C(f)$ for this bilinear form restricted to $H$. A covector on $H$ can be represented by a vector of site values modulo constants. The subspace
$$
                  Y=W^\perp\subset H^*
$$
of covectors vanishing on $W$ is nine-dimensional. Put $X=H/W$ so $X^*=Y$.

Take two independent site differences as real coordinate basis: the sites are not collinear since nineteen collinear sites have at least eighteen positive distances. The basis Gram matrix $J$ is nonsingular with entries in $K$, and the site columns $s_a$ in this basis belong to $K^2$, by polarization and solving for the coordinates. Write $\sigma_1,\ldots,\sigma_6$ for the embeddings of $K$ into $\mathbb C$, with $\sigma_1$ physical. Use
$$
   f_i=\sigma_i(\lambda),\qquad h_i=f_i^{\circ2},\qquad
   G_i=C(f_i),\qquad H_i=C(h_i),
$$
where $\circ2$ denotes entrywise squaring. Thus $H_i$ uses fourth powers of distances, not squares.

The maps $\pi_i(w)=\sum_a w_a\sigma_i(s_a)$ together identify $X$ with a subspace $Z$ of $\bigoplus_{i=1}^6 B_i$, $B_i=\mathbb C^2$, of codimension three. Indeed the embeddings identify $K^2\otimes_{\mathbb Q}\mathbb C$ with the whole block sum by the Vandermonde matrix of a power basis, and $V$ had dimension nine over $\mathbb Q$. Each $\pi_i$ is onto its block because the two chosen basis differences project to the standard basis. For $w,w'\in H$,
$$
 G_i(w,w')=-2\pi_i(w)^{\mathsf T}\sigma_i(J)\pi_i(w').             \tag{1}
$$
Hence $G_i$ is a rank-two form on $X$ supported on the plane $U_i=\pi_i^*(B_i^*)\subset Y$. Write $\Delta_i=\ker\pi_i\subset X$ and $\widehat{\Delta}_i$ for its preimage in $H$. The $U_i$ span $Y$.

The six $f_i$ are independent by the same embedding matrix since the labels span $K$. They span the complexification $\mathcal F_{\mathbb C}$ of the rational space $\mathcal F$ of rows obtained by applying rational-linear functionals on $K$ to $\lambda$. In particular $C(\mathcal F_{\mathbb C})$ vanishes whenever either argument is in $W$. All the data in (1) may be taken over a splitting field of $K$. Galois automorphisms act semilinearly and transitively on the six blocks, respecting the formulas. In particular $Z$ is invariant under this action because the block tuples for rational weights are fixed under the combined index and coefficient action.

We use two rank facts:

* For each $i$, $H_i$ has rank at most three on $\widehat{\Delta}_i$. For $i=1$, in orthonormal real coordinates every weight $w$ there has zero constant and first moments. With $M_w=\sum_a w_a p_ap_a^{\mathsf T}$ the fourth-power expansion is
$$
                 H_1(w,w)=2(\operatorname{tr}M_w)^2+
                                         4\operatorname{tr}(M_w^2). \tag{2}
$$
  This factors through the three second moments. Transport the rank bound to the other embeddings by conjugating minors, not by assuming positivity there.
* For every real $c$,
$$
                         \operatorname{rank}(H_1-cG_1)>4.      \tag{3}
$$
  This is the rank-four circle argument of [2519, §2][circle], where an overall factor $-1/2$ in both forms does not affect rank. That argument needs nineteen sites, at most nine lengths and rational squared-length rank six, not its earlier large-affine-dimension assumption. A two-line cover would force a line of ten sites, necessarily equally spaced and admitting no off-line site. Outside that case rank at most four forces at least eighteen cocircular sites. Their angular differences give all chords of a regular polygon of order eighteen or nineteen, exhausting the nine lengths with rational squared-length rank at most three or exactly nine, respectively. This contradicts rank six.

## 2. Relations among the six planes

Let $E\subset\bigoplus_i B_i^*$ be the annihilator of $Z$. Its dimension is three. Its projections to the six blocks have a common rank $p\in\{1,2\}$ by transitivity and $E\ne0$. For any index set $I$ put
$$
          \delta(I)=\dim\{z\in E:z_j=0\text{ for all }j\notin I\}.
$$
Projection of $Z$ to blocks $I$ has dimension $2|I|-\delta(I)$, by duality. For disjoint $I,J'$ with $|J'|=k$, projection of $\bigcap_{i\in I}\Delta_i$ onto $J'$ therefore has codimension $\delta(I\cup J')-\delta(I)$ in the $2k$ target coordinates, by subtracting projection dimensions. For nonzero $d_j$ the rank of
$$
       \sum_{j\in J'}d_jG_j
        \quad\text{on }\bigcap_{i\in I}\Delta_i
        \quad\text{is at least}\quad
          2k-2\big(\delta(I\cup J')-\delta(I)\big).            \tag{4}
$$
Indeed the block form is nonsingular before restriction. A subspace of codimension $b$ loses at most $2b$ in rank.

**Projection rank one.** In each $B_i^*$ choose $x_i$ spanning the projection line of $E$. The image of $x_i$ in $Y$ is nonzero by surjectivity of $\pi_i$; keep the notation there. The line is nonisotropic for the inverse block metric: for the physical block it is a real line by conjugation invariance and the physical metric is definite, and nonvanishing transfers to all blocks. Complete each $x_i$ by an orthogonal covector $y_i$ for the inverse block metric. Then
$$
    G_i=\alpha_i x_i^2+\beta_i y_i^2,\qquad\alpha_i\beta_i\ne0,
    \qquad
    Y=\operatorname{span}\{x_i:1\le i\le6\}
                             \oplus\bigoplus_{i=1}^6\mathbb C y_i. \tag{5}
$$
Here squares mean symmetric rank-one forms. Indeed the relations in $E$ involve only the $x_i$, so the $x_i$ span dimension three. Both sets of lines are permuted by the Galois action; the normalizations of their generators are irrelevant. In particular choosing three independent $x_i$ gives a direct sum of three $U_i$.

**Projection rank two.** The kernels $N_i$ of $E\to B_i^*$ are lines in $E$. Every proper $I$ has $\delta(I)\le1$, with equality precisely when all $N_i$ outside $I$ coincide. The equivalence classes of indices with the same kernel have equal sizes by transitivity, and that size is $1,2$ or $3$ since the intersection of all kernels is zero. There is a direct sum of three $U_i$: take three indices whose omitted three kernels are not all equal. For this triple $\delta(I)=0$.

## 3. Closed fourth powers

Put $b_2=[h_1]$ in the three-dimensional quotient $\mathbb C^9/\mathcal F_{\mathbb C}$. Suppose first that $b_2=0$. Write $H_1=\sum_j c_jG_j$ by expanding $h_1$ on the independent $f_j$. Its coefficient $c_1$ is real by complex conjugation and uniqueness. Let $J'$ be the set of nonzero coefficients away from block one, $k=|J'|$. We have $k\ge3$ by (3).

If $p=2$, take $I=\{1\}$ in (4). For $k=3,4$ the block set is proper, giving rank at least $2k-2\ge4$; for $k=5$ the bound is $10-6=4$. All contradict the restriction rank of §1.

Suppose $p=1$. The $k$ separate $y_j$ terms of (5) on $\Delta_1$ already give rank $k$. Thus $k=3$, and
$$
                 \sum_{j\in J'} c_j\alpha_j x_j^2
                 \quad\text{vanishes on }x_1=0                 \tag{6}
$$
in the three-dimensional system of $x$ coordinates. The projection from this two-dimensional kernel to the three coordinates indexed by $J'$ has totally isotropic image for a nonsingular ternary form. Its dimension is at most one, because the image lies in its own orthogonal complement. Thus the four $x_i$ indexed by $\{1\}\cup J'$ span at most two dimensions.

The six projective directions $[x_i]$ are transitive and span a projective plane. If all are distinct, no line contains four: two such lines would use at least seven points, so one would have to be invariant and contain all six, impossible. Thus there are repetitions. The equality classes have equal size, and at least three distinct directions are needed. The only possibility is three independent directions each occurring twice. Our four indices must consist of two full classes. The class of $x_1$ contributes one term to (6), and the other two terms are proportional to the square of a direction independent of $x_1$, so their sum vanishes identically by (6). Hence the horizontal sum has rank at most one before restriction. With the three $y_j$ terms this contradicts (3).

## 4. Nonzero fourth-power class: a common line in the rank-two case

Assume henceforth $b_2\ne0$. We record precisely the inputs from [2520, §§1, 2, 4, 6][mom]. For positive integers $j$ write
$$
 T_j:W\to H^*,\quad T_j(w)=C(\lambda^{\circ j})(w,-).
$$
This is the full centered action, not only the compression to $W$. On real weights let $W_l$ annihilate all polynomials in the physical sites of degree less than $l$ inside $W$, and use its complexification when needed. In particular $W_2=W$. Formula (2) gives $W_3$ as the radical on $W$ of $H_1$, and
$$
       r=\operatorname{rank}(H_1|_W)\in\{2,3\},\qquad
       T_2(W_3)=0 .
$$
The class $b_2$ is a rational direction, so $T_2$ is rational up to scale. The claim on the full kernel above follows also directly as in 2520: on $W_3$, $T_2$ has image in the physical coordinate plane, and $W_3$ is rational. A nonzero rational vector of centered coordinate evaluations would give a nonconstant projection of $V$ with rational rank at most one. The kernel on a line has rational dimension at most six by pairing with one of its nonzero members, contradicting $v=9$.

For $r=3$ no further moment input will be needed. Suppose **$r=2$**. By the profile in 2520, §6, the successive jumps on $W$ are $2,2,5$ at degrees $2,3,4$. In particular $W_4$ has dimension five and its five fourth moments are independent. Also $W_4$ is rational and $T_3|_{W_4}$ is rational up to a single nonzero scalar. Indeed the class of $\lambda^{\circ3}$ modulo the line of $b_2$ in the label quotient is a rational direction as proved there; $W_4$ is the radical of its compression on the rational $W_3$, where $T_2$ is zero.

Use the rational complexified subspace
$$
                         B=T_2(W)+T_3(W_4)\subset H^* .
$$
In physical orthonormal coordinates $z_a=x_a+i y_a$ write $M_{a,b}(w)=\sum_t w_t z_t^a\bar z_t^{\,b}$. For $w\in W_4$, the sixth-power expansion of $T_3(w)$ is an evaluation of a polynomial of degree at most two, with quadratic part
$$
            3 M_{1,3}(w) z^2+
            9 M_{2,2}(w) z\bar z+
            3 M_{3,1}(w) \bar z^2 .                            \tag{7}
$$
Here the variables $x,y$ in the physical plane are unrelated to the covectors of (5). All three coefficients are independent over $\mathbb C$ because the five degree-four moments are independent after complexification. There is no nonzero polynomial of degree at most two vanishing on the sites: multiplying such a polynomial by a suitable monomial to make its degree four would impose a nonzero fourth-moment relation on $W_4$. The fourth-power expansion on $W$ likewise gives degree at most two for $T_2(W)$.

Consequently $B+U_1$ is precisely the five-dimensional centered quadratic evaluation space. Its restriction to $W$ has rank two: the affine part vanishes and the second moments have rank $r=2$. By rationality of $B$ and conjugation, for every $i$ the centered quadratic evaluation space in the two coordinates of block $i$ equals $B+U_i$. The physical statement is independent of the real coordinate basis, so conjugating the site-coordinate columns over $K$ suffices. If $l=\dim B$, then
$$
        3\le l\le5,\qquad \dim(B\cap Y)=l-2,\qquad
                        \dim(B\cap U_i)=l-3 .
$$
Since the $U_i$ span $Y$, passage to the quotient by $B\cap Y$ gives
$$
                          9\le(l-2)+6(5-l).
$$
This fails for $l=4,5$. Thus $l=3$, and **$B\cap Y$ is a rational line**, say $\mathbb C L_0$ for a nonzero rational covector $L_0$. No $U_i$ contains $L_0$ by the intersection formula. This line will suffice to control all six Schur restrictions at once.

## 5. Schur comparison

By the rational direction of $b_2$, take a rational row $b$ such that $h_1$ has class $\eta_1[b]$ with $\eta_1\ne0$. In rational quotient coordinates $\eta_1\in K$. Conjugating and expanding in the independent $f_j$ gives unique expressions
$$
          h_i/\eta_i=b+\sum_j c_{ij} f_j,\qquad
               \eta_i=\sigma_i(\eta_1)\ne0.                    \tag{8}
$$
The coefficients respect the Galois action on both indices. In particular all $H_i/\eta_i$ have the same full action on $W$, given by $C(b)$. Choose a rational complement $D$ of $W_3$ in $W$; the restriction of $C(b)$ to $D$ is nonsingular of rank $r$. Subtract the same rank-$r$ Schur correction
$$
            S=C(b)_{-,D}\big(C(b)_{D,D}\big)^{-1}C(b)_{D,-}
$$
from every form in (8). The notation uses a basis of $D$ for the indicated rows and columns. This correction kills the $D$ rows and columns upon subtraction and has every row in $T_2(W)$. The $W_3$ rows and columns were already zero on all of $H$. Hence the differences descend to forms on $X$:
$$
          A_i=H_i/\eta_i-S=A_0+\sum_j c_{ij}G_j,\qquad
                          A_0=C(b)-S .                         \tag{9}
$$
On $\widehat{\Delta}_i$ the same elimination removes $r$ units of rank, since $D\subset W\subset\widehat{\Delta}_i$. Thus $A_i|_{\Delta_i}$ has rank at most $3-r$.

For $r=3$ this restriction vanishes. For $r=2$ we have the stronger common description
$$
                         A_i|_{\Delta_i}
                    =\gamma_i L_0^2|_{\Delta_i}.               \tag{10}
$$
Indeed every row of $H_i$ on $\widehat{\Delta}_i\times\widehat{\Delta}_i$ is the restriction of a centered quadratic evaluation in block $i$ by (2) and its conjugates. Every row of $S$ is in $B$. So a row of the difference there is represented by a vector of $B+U_i$. Since it annihilates $W$, which lies in $\widehat{\Delta}_i$, this representative belongs to
$$
                (B+U_i)\cap Y=(B\cap Y)+U_i .
$$
On $\Delta_i$ only the $L_0$ term survives. Symmetry now gives (10), including the possibility of zero.

For distinct $i,k$, subtract (9) on $\Delta_i\cap\Delta_k$. The discrepancy
$$
             \sum_{j\notin\{i,k\}}(c_{ij}-c_{kj})G_j            \tag{11}
$$
on that subspace has rank zero when $r=3$, and is a multiple of $L_0^2$ there when $r=2$. In particular it always has rank at most one.

## 6. Agreement away from the diagonal

**Projection rank one.** The free $y_j$ directions of (5) for $j\ne i,k$ remain independent after the two block deletions: set all $x$ coordinates to zero and use any such $y$ coordinates. Thus at most one coefficient of (11) is nonzero. If exactly one is nonzero, say at $j$, then the restriction to these free directions has rank one, forcing $r=2$. The restriction of $L_0$ to the free directions would have nonzero coefficient at $y_j$ and zero at each of the other three surviving directions. This is impossible: $L_0$ is rational, and in (5) the one-dimensional $y$ summands are permuted transitively, preserving the $x$ summand. Thus the pattern of nonzero $y$ coefficients of $L_0$ is either empty or all six. Hence (11) always has zero coefficients.

**Projection rank two.** For $h=2,3,4$ nonzero terms in (11), inequality (4) gives lower ranks at least $2,4,2$ respectively. Indeed for $h=2,3$ the union of the two deleted indices and the nonzero terms is proper, and for $h=4$ its $\delta$ is three. All three bounds contradict rank at most one. With just one nonzero term $j$, the same inequality requires $\delta(\{i,k,j\})\ge1$. The three omitted indices must then have identical kernels $N_l$. By §2 there must be two kernel classes of size three, and $i,k,j$ all belong to the same class. So even in this exception (11) has all coefficients zero whenever $i,k$ are in different classes.

In either case all off-diagonal entries in any fixed column $j$ agree, say with $c_j$. In the two-triple exception this follows by comparing rows of the same class through any index in the other class distinct from the column $j$.

## 7. One global rank bound

Put
$$
            A=A_0+\sum_j c_jG_j,\qquad
                          A_i=A+(c_{ii}-c_i)G_i .
$$
By §2 take three indices with their $U_i$ in direct sum. For $r=3$ the form $A$ vanishes on each of the three $\Delta_i$. For $r=2$ it agrees with $\gamma_i L_0^2$ on each. Then the three coefficients $\gamma_i$ are equal: two agree by further restriction to the common deletion unless $L_0\in U_i+U_k$. Among the three pairs this exception can occur at most once, because the three planes are in direct sum and no one contains $L_0$. The other two comparisons give equality.

A quadratic form vanishing on all three deletions must be zero. Indeed extend bases of the three independent planes to one basis of $Y$; every nonzero quadratic monomial would have to contain a variable from each of the three disjoint pairs. Thus $A=0$ for $r=3$, and $A=\gamma L_0^2$ for $r=2$. Restoring the rank-$r$ correction $S$ shows
$$
                 \operatorname{rank}
             \big(H_1-\eta_1(c_{11}-c_1)G_1\big)\le3 .
$$
The coefficient is real: complex conjugation fixes the physical index and preserves (8) with its unique coefficients, permuting the entries off the diagonal in column one. This contradicts (3) and finishes the proof.

## Reproduction

Run **python3 -IB verify.py** with assertions enabled and compare [replay.txt](replay.txt). The tests concern the integer projection bounds, class patterns, the degree-four to degree-two moment expansion, and exact Schur elimination. They are auxiliary to the proof.

[seven]: https://github.com/blakestone-x/math/blob/aae2328998d5fb9aa6284e7233068786dcbbb440/Erdos-132-convex-lattice/seven-field-block-obstruction-2499/theorem.md
[defect]: https://github.com/blakestone-x/math/blob/4396ba4af2b45b015263dcf4e2f53837fe5ee51f/Erdos-132-convex-lattice/nineteen-site-seven-block-defect-exclusion-2502/theorem.md
[circle]: https://github.com/blakestone-x/math/blob/5971206cbe5e6aa94214337d70be9f846e9b18ac/Erdos-132-convex-lattice/rank-six-closed-fourth-power-2519/theorem.md
[mom]: https://github.com/blakestone-x/math/blob/24be5c4e9f614ed67d3e89bf6b05734e98ada2d5/Erdos-132-convex-lattice/nineteen-site-six-label-rank-nonfield-gate-2520/theorem.md
[tri]: https://github.com/blakestone-x/math/blob/123e4a38c83336d46cbbc03a10cc2c6c4db062ad/Erdos-132-convex-lattice/six-dimensional-length-span-stabilizer-trichotomy-2524/theorem.md
[real]: https://github.com/blakestone-x/math/blob/aeea18381a3b81126a5fc587a439c2173973ed32/Erdos-132-convex-lattice/nineteen-site-real-conjugates-and-cubic-exclusion-2527/theorem.md
[field]: https://github.com/blakestone-x/math/blob/28c7bbe4e252bfd8a406308928e3c5ad0a44b5a6/Erdos-132-convex-lattice/nineteen-site-quadratic-stabilizer-exclusion-2532/theorem.md
