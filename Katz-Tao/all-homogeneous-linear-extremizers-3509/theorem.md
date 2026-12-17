# Equality in the linear arithmetic Kakeya inequality with tied maximizing partitions

**Abstract.** We complete the classification of equality images in the homogeneous linear-rank bound for arbitrary finite affine configurations. When the partition parameter is less than one, every equality system is built from block-constant function spaces of maximizing partitions in individual color directions. These sums need not be direct. The classification is an explicit test using only subspaces and the list of maximizing partitions. At parameter one the answer instead uses the connected components of the augmented row matroid.

## 1. Setup and statement

We use [the weighted linear projection theorem][W]. Here are the notation and precise input. Let \(K\) be a field and \(R\subseteq K^d\) a finite affinely spanning set, \(d\ge1\), with augmented rows \(u_r=(1,r)\). Put
\[
 s(B)=\dim\operatorname{aff}B\quad(\varnothing\ne B\subseteq R),\qquad
 \lambda=\max_{\mathcal P}\frac{d-\sum_{B\in\mathcal P}s(B)}{|\mathcal P|-1},
\]
where \(\mathcal P\) ranges over partitions into at least two nonempty blocks. Let \(\Pi\) be the set of maximizing partitions and \(\mathcal C_{\mathcal P}\subseteq K^R\) the space of scalar functions constant on each block of \(\mathcal P\).

For a finite-dimensional \(K\)-space \(V\) of dimension \(n\), let \(\mathcal S\subseteq V^{d+1}\) be any linear subspace of tuples \((x,y_1,\ldots,y_d)=(x,y)\). Write \(L_r(x,y)=x+\sum_i r_i y_i\). Put
\[
 J=\dim\mathcal S,\qquad U=\dim\operatorname{pr}_y\mathcal S,\qquad
 p=J-U,\qquad M=\max_r\dim L_r(\mathcal S).
\]
By [W, Theorem 2][W], \(0<\lambda\le1\) and
\[
 U+\lambda p\le(d+\lambda)M. \tag{1}
\]
Every rectangular pencil is covered by taking its joint image as \(\mathcal S\). Only ranks are being considered; the results do not assert an entropy inequality for arbitrary probability laws.

**Theorem 1 (all maximizing partitions, \(0<\lambda<1\)).** Let \(q=n-M\). Choose any \(q\)-dimensional \(B_r\subseteq V^*\) annihilating \(L_r(\mathcal S)\) for each \(r\), and put \(E=\sum_r u_r\otimes B_r\subseteq(V^*)^{d+1}\). Over an algebraic closure choose bases \(b_{r,j}\), \(1\le j\le q\), of the \(B_r\), normalized by \(b_{r,j}(v_i)=\delta_{ij}\) for some common vectors \(v_1,\ldots,v_q\in V\). Form the space of vector-valued functions
\[
 \mathcal B=\{[r\mapsto (b_{r,j}(v))_{j=1}^q]:v\in V\}.
\]
Here and below the spaces in this calculation are extended together. For each \(\mathcal P\in\Pi\) compute the color space
\[
 T_{\mathcal P}=\{t\in K^q:f\,t\in\mathcal B\text{ for every }f\in\mathcal C_{\mathcal P}\},
\]
writing \(K\) temporarily for the extension. Then equality in (1) holds precisely when
\[
 \boxed{\quad
 \mathcal S=E^\perp,\qquad
 \mathcal B=\mathbf1\otimes K^q+\sum_{\mathcal P\in\Pi}
              \mathcal C_{\mathcal P}\otimes T_{\mathcal P} .
 \quad} \tag{2}
\]
All tensor products of function and color spaces denote spans of the products \(f\,t\). The criterion holds for any such choices. Equivalently, in the second condition one can ask for existence of some color spaces giving the displayed sum, since they are then contained in the computed ones. Only a finite extension for the normalization is needed over a finite base field (see §2). The empty list convention applies if \(q=0\).

**Theorem 2 (parameter one).** Suppose \(\lambda=1\). Fix any basis of augmented rows within \(R\), indexed by \(I\). Join two indices in \(I\) if some augmented row has nonzero coefficients at both in this basis. Equality holds precisely when the image of \(\mathcal S\) in the basis-test coordinates \((L_i)_{i\in I}\) is a direct product \(\prod_{i\in I}V_i\) of \(M\)-dimensional subspaces of \(V\) with \(V_i=V_j\) on each connected component.

Indeed \(U+p=J\), and the basis-test map is invertible on the ambient tuple space. Equality \(J=(d+1)M\) forces a full product of the test images, each of dimension \(M\). For any further row its image is then the sum of the \(V_i\) on its coefficient support, so the bound by \(M\) forces equality of the spaces on that support. Conversely such a product has dimension \((d+1)M\) and every test has rank \(M\). This proves Theorem 2. The basis graph gives the usual augmented row matroid components by assigning each further row to the component of its nonzero support.

## 2. Reduction to multiplication by affine functions

Assume \(0<\lambda<1\) for the rest of the proof and put \(\mu=1-\lambda\). Let \(L\subseteq K^R\) be the space of affine functions restricted to \(R\); it has dimension \(d+1\). For scalar or vector-valued \(A\), use \(LA\) for the span of pointwise products of members of \(L\) and \(A\). For any scalar subspace \(A\) containing \(\mathbf1\), [W, §6, (12) and its proof][W] gives
\[
 \dim LA-(d+1)\ge\mu(\dim A-1). \tag{3}
\]
Equality holds exactly for the constants and the spaces \(\mathcal C_{\mathcal P}\) with \(\mathcal P\in\Pi\). To recall why uniqueness is unnecessary for this last statement, apply the product-space estimate [W, (7)][W] using the stabilizer partition of \(LA\). With \(z=\dim A\) and \(t\) blocks it gives
\[
 \dim LA\ge\sum_B s(B)+\max(t,z)
   \ge d-\lambda(t-1)+\max(t,z)
   \ge d+\lambda+\mu z .
\]
At equality \(t=z\), each block restriction of \(A\) has dimension one and the partition is trivial or maximizing. The converse follows from \(\dim L\mathcal C_{\mathcal P}=\sum_{B\in\mathcal P}(s(B)+1)\).

The simultaneous normalization in Theorem 1 exists: in fixed bases the product of the \(q\)-by-\(q\) evaluation determinants over \(r\) is a nonzero polynomial, since each factor is a nonzero polynomial. Avoid its zero set over the infinite algebraic closure, then take the dual bases. The finitely many entries chosen over an algebraic closure lie in a finite extension. All affine ranks, hence the maximizing partitions, are unchanged under field extension. Dimensions of all fixed spans and kernels are also unchanged. The equations testing \(T_{\mathcal P}\) are linear, checked on block indicators, so one may compute (2) over any field of normalization and pass to the closure for the proof.

Write \(h=\dim\mathcal B=\dim\sum B_r\). By normalization \(\mathcal B\) contains all constant functions. The evaluation map on \((x,y)\) with scalar rows \(u_r\otimes b_{r,j}\) has image \(L\mathcal B\); hence \(\dim E=\dim L\mathcal B\). Applying (3) to successive color images after forcing previous colors to zero, as in [W, §7][W], gives
\[
 \dim L\mathcal B-(d+1)q\ \ge\ \mu(h-q). \tag{4}
\]
Indeed the successive scalar dimensions sum to \(h\), and the products of the successive scalar spaces are included in the corresponding projected product spaces.

We have \(\mathcal S\subseteq E^\perp\), and the subspace of \(E^\perp\) with \(y=0\) has dimension \(n-h\), of which \(p\) dimensions belong to \(\mathcal S\). Thus
\[
 U+\lambda p\le dn-\dim E+h+\lambda p
 \le dn-(d+\lambda)q+\lambda(h+p)
 \le(d+\lambda)M .
\]
Equality holds exactly when \(\mathcal S=E^\perp\) and (4) is an equality: the final step needs \(h+p=n\), and with this condition the first step needs full dimension in \(E^\perp\). Conversely \(\mathcal S=E^\perp\) implies \(h+p=n\).

It remains to classify the vector spaces \(\mathcal B\) giving equality in (4).

## 3. Tight pairs of spaces

We give an elementary argument using pairs of vector spaces and labelled linear maps; all splitting steps will be proved. Work over the algebraic closure. Put
\[
 D=K^R/K\mathbf1,\qquad Z=K^R/L,\qquad
 m_\ell:D\longrightarrow Z,\quad [f]\longmapsto [\ell f]\qquad(\ell\in L).
\]
The maps are well defined since \(\ell\) times a constant belongs to \(L\). Call this system \(\mathscr R\). In general a system consists of two vector spaces, called source and target, with a map from the former to the latter for each label \(\ell\in L\). A subsystem consists of subspaces of the source and target respected by all the maps. A morphism consists of a pair of linear maps on sources and targets which intertwine the maps at every label. Kernels, images, quotients, sums, intersections and direct sums are taken on the two spaces separately with their induced maps.

Define the excess of a system by
\[
 e=\dim(\text{target})-\mu\dim(\text{source}).
\]
It is additive in exact sequences. All subsystems of \(\mathscr R\) have nonnegative excess by (3): lift the source to a scalar space \(A\) containing constants; the target contains \(LA/L\). Call a subsystem **tight** if it has excess zero. In particular its target must be generated by the maps from its source. The tight subsystems of \(\mathscr R\) are precisely the zero system, corresponding to the one-block partition, and
\[
 C(\mathcal P)=(\mathcal C_{\mathcal P}/K\mathbf1,\ L\mathcal C_{\mathcal P}/L)
 \quad(\mathcal P\in\Pi),
\]
with the induced maps. Inclusion corresponds exactly to refinement, with the finer partition giving the larger system.

Here are the elementary properties we need.

* Nonnegativity of all subsystem excesses passes to a direct sum: project a subsystem onto one summand and add the excesses of the image and kernel. It also passes to a quotient by a tight subsystem, by taking preimages.
* In a system with this nonnegativity property, sums and intersections of tight subsystems are tight. Indeed the sum of their two excesses equals the sum of the excesses of their sum and intersection.
* In a morphism of tight systems having the nonnegativity property, both image and kernel are tight by additivity and nonnegativity. A nonzero tight system with this property and no proper nonzero tight subsystem will be called **simple** here. A nonzero morphism between simple systems is an isomorphism. Every endomorphism of a simple system over the algebraic closure is scalar: its source is nonzero, so take an eigenvalue on the source and subtract that scalar times the identity. The resulting kernel is nonzero, forcing the difference to vanish.

A vector space \(\mathcal B\) as in §2 gives a subsystem
\[
 N=\big(\mathcal B/(\mathbf1\otimes K^q),\
             L\mathcal B/(L\otimes K^q)\big)
       \ \subseteq\ \mathscr R^{\,q}.
\]
It is tight exactly when (4) is an equality. We next analyze all tight subsystems of this direct sum.

## 4. Distinguishing the factors of a scalar chain

There are finitely many tight scalar subsystems and their sum is tight, so choose a maximal chain
\[
 0=C_0\subsetneq C_1\subsetneq\cdots\subsetneq C_b
\]
ending with their sum. Each \(Q_i=C_i/C_{i-1}\) is simple: an intermediate tight subsystem would lift to a refinement of the chain. We claim these factors are pairwise nonisomorphic.

For any tight partition (one-block or maximizing), write \(U_B=\operatorname{span}\{u_r:r\in B\}\subseteq K^{d+1}\) for its block spaces. At a maximizing partition, distinct block spaces have zero intersection. Indeed, nonzero intersection would give
\(s(B\cup B')\le s(B)+s(B')\). Merging those blocks would strictly improve the positive ratio defining \(\lambda\) if there were more than two blocks, and with two it would imply \(d\le s(B)+s(B')\), also impossible. We use only pairwise zero intersection, not a direct-sum assertion for three or more spaces.

Each consecutive refinement in the chain splits a single block. For any partition \(\mathcal P\), including the one-block partition, its cost
\[
 \sum_{B\in\mathcal P}s(B)+\lambda(|\mathcal P|-1)-d
\]
is nonnegative, with zero precisely for tight partitions. In a refinement from one tight partition to another, the cost changes from splitting the old blocks separately are nonnegative and sum to zero. Each individual split therefore gives a tight intermediate partition, proving the claim by maximality.

Suppose the step at \(i\) splits \(B\) into \(B_1,\ldots,B_t\). The source and target of \(Q_i\) identify respectively with
\[
 K^t/K\mathbf1,\qquad
 \left(\bigoplus_{j=1}^t U_{B_j}^*\right)\Big/U_B^* ,
\]
where \(U_B^*\) is included by simultaneous restriction. Indeed products with the block indicators give arbitrary separate affine functions on the blocks, and the unaffected blocks cancel in the quotient. Under \(L=(K^{d+1})^*\) by row evaluation, the map labelled \(\ell\) sends the class of \((x_j)\) to the class of \((x_j\ell|_{U_{B_j}})\).

Let \(D_i\subseteq K^{d+1}\) be the annihilator of the label subspace on which this factor's map is zero. An isomorphism preserves this invariant. Explicitly,
\[
 D_i=\sum_{j=1}^t \left(U_{B_j}\cap\sum_{\nu\ne j}U_{B_\nu}\right).
 \tag{5}
\]
In fact, the image of the \(j\)-th coordinate vector is zero exactly when the functional on \(U_{B_j}\) extends over \(U_B\) by zero on every other child space. This is equivalent to its vanishing on the indicated intersection; the coordinate vectors span the source.

The target dimension is \(\mu(t-1)>0\), so \(\sum_j\dim U_{B_j}>\dim U_B\). Take a nontrivial relation among child vectors summing to zero. At least two terms are nonzero, and every term belongs to \(D_i\) by (5). Since the child spaces have pairwise zero intersection, \(D_i\) is nonzero and lies in no individual child space. In a later step the split block is contained either in one such child or in a block of the earlier partition different from \(B\). Thus the later invariant is contained either in a child space or in a space intersecting \(U_B\) trivially. As \(D_i\subseteq U_B\), the invariants are different. This proves the claim.

## 5. Lifting one color direction at a time

For \(C\subseteq\mathscr R\) and \(0\ne t\in K^q\), write \(C\otimes t\) for its copy in the color direction \(t\), in both source and target. We prove every tight \(N\subseteq\mathscr R^{\,q}\) is a sum of such copies of tight scalar subsystems. The point is not that extensions of different simple systems must split; we will use a minimal lift **inside the given direct sum**.

All coordinate projections of \(N\) are tight, so \(N\subseteq C_b^{\,q}\). Put \(N_i=N\cap C_i^{\,q}\). These are tight, and
\(N_i/N_{i-1}\) is a tight subsystem of \(Q_i^{\,q}\).

First, every tight subsystem \(P\) of \(Q_i^{\,q}\) is a sum of copies \(Q_i\otimes t\). If \(P\ne0\), take a minimal nonzero tight subsystem of it. This simple subsystem maps isomorphically to \(Q_i\) by some coordinate projection. All its other projections, composed with the inverse, are scalar endomorphisms, hence the subsystem is \(Q_i\otimes t\). This copy splits off inside \(P\): subtract its unique element with any given value of the chosen coordinate, in source and target. The remaining kernel is tight. Induction on dimension proves the assertion.

Second, **no tight subsystem \(H\) of \(C_{i-1}\) admits a nonzero morphism to \(Q_i\)**. Otherwise take the first \(j<i\) for which \(H\cap C_j\) has nonzero image. The quotient
\((H\cap C_j)/(H\cap C_{j-1})\) injects into \(Q_j\) and is nonzero and tight, hence is all of \(Q_j\) under that injection. The morphism induces a nonzero map \(Q_j\to Q_i\), impossible by §4 and simplicity.

Now fix one of the copies \(Q_i\otimes t\) inside \(N_i/N_{i-1}\). Its preimage in \(N_i\) is tight. Among tight subsystems of this preimage surjecting onto the copy, choose \(H_t\) of smallest total dimension. For any linear functional \(\phi\) on colors satisfying \(\phi(t)=0\), the color projection of \(H_t\) by \(\phi\) lies in \(C_{i-1}\). If this projection were nonzero, its kernel on \(H_t\) would be a proper tight subsystem. The kernel's image in \(Q_i\otimes t\) would be tight and could not be the whole copy by minimality, so would be zero by simplicity. Consequently the surjection would factor through the tight projection \(\phi H_t\subseteq C_{i-1}\), contradicting the preceding paragraph.

Every such functional therefore annihilates \(H_t\), so in both source and target it is supported in the color line \(Kt\). Applying a functional sending \(t\) to \(1\) identifies \(H_t=C'\otimes t\) for a tight scalar subsystem \(C'\). Taking lifts for copies spanning \(N_i/N_{i-1}\) gives \(N_i\) as the sum of \(N_{i-1}\) and these lifts. Induction from \(N_0=0\) proves the asserted decomposition. Conversely all sums of these scalar copies are tight by §3.

Returning to source spaces and reinstating the constants gives exactly the second condition of (2). Conversely, for a sum as in (2), the subsystem generated by its source is the sum of the corresponding scalar copies, since applying the labelled maps and taking spans commutes with sums. Its target is \(L\mathcal B/(L\otimes K^q)\), so it is tight. Together with §2 this proves Theorem 1, including \(q=0\) when the zero system is the only subsystem.

## 6. Building equality examples, and the field of the criterion

The sum description gives a construction as well as a test. Over any base field choose \(q,p\ge0\) and arbitrary color subspaces in (2), form the indicated sum \(\mathcal B\), and set
\[
 V^*=\mathcal B^*\oplus K^p .
\]
Use for \(b_{r,j}\) evaluation at \(r\) of component \(j\) on \(\mathcal B\), extended by zero in the extra summand. They are independent for fixed \(r\) by the constants, and these functionals over all \(r,j\) span \(\mathcal B^*\). Set \(B_r=\operatorname{span}_j b_{r,j}\) and \(\mathcal S=E^\perp\). The normalized function space is then the original \(\mathcal B\), with the constant coordinate functions as normalizing vectors. Equality in (4) follows by the proved sum criterion for tight systems, and \(\dim\mathcal S-\dim\operatorname{pr}_y\mathcal S=p\). The dimension calculation in §2 gives \(U+\lambda p=(d+\lambda)(n-q)\); since all test ranks are at most \(n-q\), (1) forces \(M=n-q\). Conversely every equality image has this construction after the normalization extension: evaluation identifies the dual of its function space with \(\sum B_r\) inside \(V^*\), and the latter has codimension \(p\).

The criterion (2) decides equality over the original field; ranks are unchanged by extension. We need not assert that a simultaneous normalizing list exists over every small finite field. If \(M=0\), the augmented rows span, so all tests zero imply \(\mathcal S=0\). This case also fits both descriptions (only zero subspaces in Theorem 2).

**Scope.** This is an equality classification for the homogeneous inequality (1), not for arbitrary unequal weights and not for general nonlinear entropy. The only external mathematical input to the classification is the linear product-space bound and rank theorem as given in [W][W]; the argument with labelled maps is included in full.

[W]: https://github.com/blakestone-x/math/blob/7efb47e2edddb28f26c8b4b2f4a95f3ec2b6e564/Katz-Tao/all-configurations-linear-kakeya-3507/theorem.md
