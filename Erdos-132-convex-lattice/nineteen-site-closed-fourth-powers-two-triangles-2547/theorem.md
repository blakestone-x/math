# Two tensor triangles exclude closed fourth powers at rational affine dimension eight

Let $P=\{p_a:1\le a\le19\}$ be nineteen distinct planar sites realizing exactly nine distinct positive distances. Write $\lambda=(\lambda_j)_{j=1}^9$ for their **squares**, in any order. Assume
$$
     L=\operatorname{span}_{\mathbb Q}\{\lambda_j\},\quad
     \dim_{\mathbb Q}L=6,\qquad
     V=\operatorname{span}_{\mathbb Q}(P-P),\quad
     \dim_{\mathbb Q}V=8.
$$

**Theorem.** Some $c\in\mathbb Q^9$ satisfies
$$
             \sum_j c_j\lambda_j=0,\qquad
             \sum_j c_j\lambda_j^2\ne0 .
$$
In other words, the fourth powers cannot preserve all rational relations among the squared distances.

The result requires no multiplicity condition. For comparison, the larger affine dimensions ten through twelve were treated in [2519][large], and dimension nine was excluded in [2539][nine]. This file addresses dimension eight, **only the closed fourth-power case**. It does not exclude a nonzero fourth-power class or solve [Erdős–Pach #132](https://www.erdosproblems.com/132). The projection saturation method uses [2520][mom] and [2532][field]. No priority claim is made.

## 1. The six planes and mixed tensors

Suppose all rational relations are preserved by taking fourth powers. We use the following spaces over $\mathbb Q$, with extension to $\mathbb C$ for the proof:
$$
 H=\mathbf1^\perp,\quad W=\{w\in H:\textstyle\sum_a w_a p_a=0\},
                  \quad Y=\operatorname{ann}_{H^*}(W).
$$
Here $H$ has dimension eighteen and $W$ is formed over $\mathbb Q$ **before** scalar extension, so $\dim W=10$ and $\dim Y=8$. We identify a site-value vector modulo constants with a covector on $H$. The dot products used for compressions are the bilinear extensions of the usual ones on rational subspaces.

For a row $f$ of nine label weights let $D(f)$ be the zero-diagonal matrix assigning $f[j]$ to each pair of label $j$. Write $R(f)$ for its compression to $W$, as an operator on $W$, and $T(f)$ for its full action on $W$ with outputs centered by subtracting the mean. Let $\mathcal F$ consist of the rows $(h(\lambda_j))_j$ for rational-linear $h:L\to\mathbb Q$. All $D(f)$ with $f\in\mathcal F$ vanish in the pairing of $W$ with $H$: apply $h$ to
$$
 w^{\mathsf T}D(\lambda)u
     =-2\left(\sum_a w_a p_a\right)\cdot\left(\sum_a u_a p_a\right)=0
$$
for rational $w\in W$, $u\in H$. Thus $T$ and $R$ both act through the three-dimensional quotient by $\mathcal F$. Our supposition says precisely that $\lambda^{\circ2}\in\mathcal F_{\mathbb C}$, where $\circ$ denotes entrywise multiplication: the rational relations are the annihilator of $\mathcal F$.

By [2532][field] we may translate a site to the origin and use a similarity to have $L=K$, a real number field of degree six. These operations preserve all hypotheses and the supposition. Following [2539, §1][nine], take two independent site differences as coordinate basis. This is possible since nineteen collinear sites have at least eighteen distances. Their Gram matrix $J$ and all site coordinate columns $s_a$ in this basis have entries in $K$ by polarization and inversion.

With $\sigma_i$, $1\le i\le6$, the six embeddings, number the physical one first and write $f_i=\sigma_i(\lambda)$. The $f_i$ span $\mathcal F_{\mathbb C}$: the evaluation matrix on a power basis is invertible and the rational coefficient columns of the labels span the full six-dimensional space. Write $U_i\subset Y$ for the plane spanned by the two coordinate site vectors of $\sigma_i(s_a)$ modulo constants. Each is indeed a plane since the chosen basis differences still give the two standard coordinate vectors. The six planes span $Y$ by the same embedding matrix on the two copies of $K$, since the rational dimension of the coordinate image of $H$ is eight. The Galois group of a splitting field acts transitively and semilinearly on the indices, respecting all these equations.

For physical real coordinates $p_a$, every $w\in W$ kills all quadratic evaluations. For real weights this follows from
$$
 0=w^{\mathsf T}D(\lambda^{\circ2})w
     =2(\operatorname{tr}M)^2+4\operatorname{tr}(M^2),\qquad
                         M=\sum_a w_a p_ap_a^{\mathsf T}.
$$
The coordinates may be changed to the basis above, so the vanishings also hold after conjugation at each embedding, by first using rational weights. Moreover, $T(\lambda^{\circ2})=0$ says that $D(\lambda^{\circ2})w$ is constant. After the lower moments vanish, its only nonconstant term in the site $p$ is
$$
                            -4p\cdot\sum_a w_a |p_a|^2 p_a .
$$
Since the sites affinely span the plane, $W$ also annihilates the two circular cubics $x(x^2+y^2),y(x^2+y^2)$ in physical orthonormal coordinates.

For $w\in W$ let $M_w$ be the symmetric bilinear form on $Y$ given by
$$
                M_w(u,v)=\sum_a w_a u(a)v(a).
$$
Representatives modulo constants do not matter since $W$ annihilates both functions and the constants. We have $M_w|_{U_i\times U_i}=0$ for every $i$. For distinct $i,j$ use the tensor map
$$
     M_{ij}:W\to U_i^*\otimes U_j^*,\qquad
                       M_{ij}(w)=M_w|_{U_i\times U_j}.
$$
Expanding each squared label in its two coordinate variables shows
$$
      w^{\mathsf T}D(f_i\circ f_j)w'
         =4\big(\sigma_i(J)\otimes\sigma_j(J)\big)
                         (M_{ij}(w),M_{ij}(w')).              \tag{1}
$$
Indeed the constant, linear and same-block quadratic moments vanish, leaving only products of the two cross terms. The metric matrices in (1) use the coordinate bases in $U_i,U_j$. Hence every such compression has rank at most four. At rank four $M_{ij}$ must be onto and its kernel is exactly the radical of the compressed pairing, because the target pairing is nonsingular.

## 2. Three projection directions

We use two precise conclusions of [2520, §3][mom], valid here since $q=10$ and the fourth-power class vanishes:

* $\mathcal F$ together with all products of two of its rows spans the entire label space. Consequently $R(f_i\circ f_j)$ span the compression image, with the squares contributing zero.
* The first nonzero full centered radial action $T(\lambda^{\circ l})$ on $W$ has $l\ge3$ and nonzero compression of rank at most two. In particular compression is injective on the three-dimensional quotient.

For clarity about the second statement, the mixed-product rank bound already forces compression image dimension three since it contains identity (the negative all-ones label row), of rank ten. The first nonzero full radial action has nonzero compression by injectivity, and the weighted moment argument of 2520 bounds its rank by two using all earlier full actions, not just earlier compressions.

Complete this first radial compression to a basis of the compression image using two of the mixed products. Identity has rank ten, so all three coefficients in its expansion are nonzero and the bounds $2+4+4$ are attained. Multiply the basis members by those coefficients. The resulting operators $P_2,P_A,P_B$ sum to identity and have complementary ranges $E_2,E_A,E_B$ of dimensions $2,4,4$. Indeed the ranges span $W$ and their dimensions sum to ten; uniqueness of the direct sum decomposition now makes these operators the corresponding projections. In particular the rank of a combination is the sum of the dimensions for the nonzero coefficients.

Thus each mixed product has zero compression or lies on one of the three projection lines. Both rank-four directions occur. Mark an unordered pair $ij$ by $A$ or $B$ if its compression is nonzero on the respective line; leave all other pairs unmarked. At an $A$ edge, $M_{ij}$ maps $E_A$ onto the entire four-dimensional tensor space and kills $E_B+E_2$ by (1). The analogous statement holds at $B$ edges.

We also need
$$
                             E_A+E_B\subset W_4,               \tag{2}
$$
where $W_4$ consists of weights in $W$ annihilating all physical evaluations of degree at most three. On $W$ the radical of the compressed sixth-power matrix $D(\lambda^{\circ3})$ is $W_4$: in the real plane, writing $z=x+i y$, its negative quadratic form after the lower moments vanish is
$$
                \sum_{k=0}^3\binom3k^2
                  \left|\sum_a w_a z_a^k\bar z_a^{\,3-k}\right|^2 .
$$
Extend the kernel statement complex-linearly. If $l=3$ that compression is a multiple of $P_2$, and if $l>3$ it is zero. Both give (2).

The Galois action permutes the mixed-product compressions with their indices and preserves rank. It therefore permutes the two rank-four lines, possibly exchanging them: these are the only rank-four directions in the compression space. We use no positivity at complex embeddings.

## 3. A vertex cannot see both rank-four marks

Suppose one index has an $A$ neighbor and a $B$ neighbor. By transitivity (allowing the two marks to switch), take that index to be the physical one, $1$, with neighbors $j,k$ respectively.

Let $\mathcal P_l$ denote the complex space of all physical polynomial evaluations of degree at most $l$, including constants. Put $D_2=\mathcal P_2/\mathbb C\mathbf1\subset Y$, by the quadratic vanishings. Every product in $U_1 D_2$ vanishes as a functional on $E_A+E_B$ by (2); as before we use any representatives. Hence multiplication and evaluation on $E_A+E_B$ give a linear map
$$
      U_1\otimes(Y/D_2)\longrightarrow (E_A+E_B)^*.           \tag{3}
$$
Before passing to the quotient, its restriction to $U_1\otimes(U_j\oplus U_k)$, using an **external** direct sum, is an isomorphism: on the first summand (1) gives the transpose of the isomorphism from $E_A$ to the full tensor space, zero on $E_B$, and conversely on the second. Thus $U_j\oplus U_k$ maps injectively into $Y/D_2$. This requires $\dim D_2\le4$, and if equality holds (3) itself is an isomorphism.

We give details of the degree-two boundary to rule this out as well. There is no cover of the sites by two lines. Otherwise one line contains at least ten sites, hence exactly ten by the distance cap. With an extreme site at zero, its nine positive coordinates exhaust all lengths. Subtracting the smallest from each larger one repeatedly shows that these coordinates are the first nine positive multiples of one step. An off-line site has distances to adjacent positions differing strictly less than this step, so would be equidistant from all ten sites, impossible.

If $\dim D_2\le4$, some nonzero real quadratic $Q$ vanishes on all sites. It is irreducible over $\mathbb R$ by the two-line exclusion. We use the following elementary dimension count. Any polynomial of degree $m\le3$ vanishing on the sites is a multiple of $Q$. Otherwise, taking a real polynomial not divisible by $Q$ (use real or imaginary parts), these two coprime polynomials would give evaluation rank at degree eighteen at most
$$
 \binom{20}2-\binom{18}2-\binom{20-m}2+\binom{18-m}2=2m .
$$
Indeed the multiples of the two polynomials of degree at most eighteen have intersection consisting of multiples of their product. But products of eighteen affine linear factors interpolate arbitrary values at the nineteen sites. Hence
$$
               \dim\mathcal P_2=5,\quad
               \dim\mathcal P_3=7,\quad
               \dim\mathcal P_4\le 15-6=9 .
$$
The last bound uses the six degree-at-most-two multiples of $Q$.

If $Q$ is a circle, the sites cannot have squared-length rank six: nineteen angular parameters with at most nine chord lengths have at most nineteen differences including zero; each translate of the parameter set by a negative member already has size nineteen. These translates must coincide, so after translation the angular set is a subgroup, giving the regular nineteen-gon. Its nine squared chords are rationally independent by [2499, §6][seven].

Otherwise the leading quadratic part of $Q$ is coprime over $\mathbb R$ to $x^2+y^2$. The two circular cubics are therefore independent modulo $\mathcal P_2$: a nonzero combination reducing to a quadratic on the sites would give a cubic multiple of $Q$, impossible by the leading terms. Their evaluations complete $\mathcal P_2$ to $\mathcal P_3$. Thus all of $\mathcal P_3$ is annihilated by $W$, and the centered cubic space is a six-dimensional subspace of $Y$. Its quotient by $D_2$ has dimension two.

Now (3) is an isomorphism since $\dim D_2=4$. Applying it on $U_1$ tensored with the last two-dimensional quotient gives four independent functionals on $E_A+E_B$. But these products have degree at most four, and degree at most three already vanishes there. So their rank is at most $\dim\mathcal P_4-\dim\mathcal P_3\le2$. This contradiction proves the claim.

## 4. Two triangles cannot fit

The uncolored graph of marked pairs is transitive on its six vertices, so its degree is a common positive integer. As no vertex sees both marks, the vertices split into those incident only to $A$ and those incident only to $B$. Both parts are nonempty. A Galois element carrying a vertex of the first part to the second must switch the marks and therefore bijects the two parts. Each has size three. All marked edges are internal to their part. A simple regular graph on three vertices of positive degree must be a triangle, since the degree sum is even. This proves the asserted two-triangle pattern.

In either triangle, the three planes are in direct sum. For example let $i,j,k$ form the $A$ triangle. Suppose $u_i+u_j+u_k=0$ with $u_l\in U_l$. For every $w\in E_A$ the three diagonal restrictions of $M_w$ are zero, so
$$
            0=M_w(u_k,u_k)=M_w(u_i+u_j,u_i+u_j)
                                    =2 M_w(u_i,u_j).
$$
Since $M_{ij}(E_A)$ is the full tensor space, at least one of $u_i,u_j$ is zero. Applying this to every pair shows at most one component is nonzero, and then the relation forces it zero as well. The same proof holds for the $B$ triangle.

Let $Y_A,Y_B$ be the respective six-dimensional sums. Since the six planes span $Y$, the intersection $I=Y_A\cap Y_B$ has dimension four. For every $w\in E_A$, $M_w$ vanishes identically on $Y_B\times Y_B$: all diagonal restrictions vanish and all cross restrictions there come from $B$ edges, which kill $E_A$. Thus $I$ is totally isotropic for every such $M_w$.

For each of the three $A$ pairs $i,j$,
$$
           \dim\big(I\cap(U_i+U_j)\big)\ge4+4-6=2.
$$
Any vector $u_i+u_j$ in this intersection has $2M_w(u_i,u_j)=0$ for all $w\in E_A$, forcing $u_i=0$ or $u_j=0$ as above. Hence this intersection is a linear subspace contained in the union of the two planes. It lies in one plane: otherwise it would contain a nonzero vector of each, whose sum lies in neither since the planes are disjoint off zero. Its dimension lower bound therefore puts one **entire** plane of each pair inside $I$.

This requires two entire $A$ planes in $I$, as a single vertex cannot meet all three triangle edges. But their cross restriction ranges over all bilinear forms for $w\in E_A$, contradicting total isotropy of $I$. This completes the proof.

## Reproduction

Run **python3 -IB verify.py** with assertions enabled and compare [replay.txt](replay.txt). The checks test the rank pattern, colored graphs, conic arithmetic and exact mixed-tensor linear algebra. The proof is analytic.

[large]: https://github.com/blakestone-x/math/blob/5971206cbe5e6aa94214337d70be9f846e9b18ac/Erdos-132-convex-lattice/rank-six-closed-fourth-power-2519/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/0c9d0e257623902dc417f15419cafaacfbe76e4f/Erdos-132-convex-lattice/nineteen-site-degree-six-field-affine-rank-nine-exclusion-2539/theorem.md
[mom]: https://github.com/blakestone-x/math/blob/24be5c4e9f614ed67d3e89bf6b05734e98ada2d5/Erdos-132-convex-lattice/nineteen-site-six-label-rank-nonfield-gate-2520/theorem.md
[field]: https://github.com/blakestone-x/math/blob/28c7bbe4e252bfd8a406308928e3c5ad0a44b5a6/Erdos-132-convex-lattice/nineteen-site-quadratic-stabilizer-exclusion-2532/theorem.md
[seven]: https://github.com/blakestone-x/math/blob/aae2328998d5fb9aa6284e7233068786dcbbb440/Erdos-132-convex-lattice/seven-field-block-obstruction-2499/theorem.md
