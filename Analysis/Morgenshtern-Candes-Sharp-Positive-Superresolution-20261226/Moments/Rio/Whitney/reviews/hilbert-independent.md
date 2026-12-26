# Independent solution candidate for Johanis, Problem 18

26 December 2026. This argument was developed before seeing the proposed solution. I obtain a positive answer on the real Hilbert space \(H=\ell_2\), including realization of all prescribed jets and smoothness off the closed set. I also obtain uniform \(C^1\) approximation with a dimension-free Hessian bound. Priority is assessed separately below.

## 1. Smooth approximation at bounded Hessian cost

If \(F:H\to\mathbb R\) is Fréchet \(C^{1,1}\) with \(L=\operatorname{Lip} DF\), for every \(r>0\) there is a Fréchet \(C^\infty\) function \(G\) such that
\[
  \|G-F\|_\infty\le C Lr^2,\qquad
  \|DG-DF\|_\infty\le C Lr,\qquad
  \|D^2G\|_\infty\le C L .
 \tag{1}
\]
All constants here and below are absolute unless otherwise indicated. Taking \(r\) sufficiently small gives the requested uniform \(C^1\) error. There is no assumption of boundedness of \(F\) or its derivative. For \(L=0\), take \(G=F\).

**Finite-dimensional cutoffs.** For any subset \(A\) of any finite-dimensional Euclidean space and \(r>0\), take a smooth cutoff equal to one on \(A\), zero at distances at least \(r\) from it, with range in \([0,1]\), first derivative bounded by \(C/r\) and Hessian by \(C/r^2\). This follows by the elementary quadratic argument. Rescale to \(r=1\), write \(B=\{\operatorname{dist}(\cdot,A)\le1/4\}\), \(q=\min(1,16\operatorname{dist}(\cdot,B)^2)\), and
\[
 Q(x)=\sup_y[q(y)-32|x-y|^2].
\]
Then \(0\le Q\le1\), \(Q=0\) on \(B\), \(Q=1\) at distance at least \(1/2\) from \(A\), \(Q+32|\cdot|^2\) is convex and \(Q-32|\cdot|^2\) is concave. For the last assertion maximize the jointly concave expression \(q(y)-16|y|^2-16|y-2x|^2\) in \(y\). Convolve \(1-Q\) with any smooth probability supported on the ball of radius \(1/8\). The Hessian bound follows from the two quadratic inequalities, and the gradient bound from the value and Hessian along unit lines. Use constant cutoffs for the empty set and full space.

**Smoothing on finite-dimensional restrictions.** Let \(Y=(r2^{-j}\xi_j)_{j\ge1}\) with independent standard real Gaussians. Then \(\mathbb E Y=0\), \(\mathbb E|Y|^2\le r^2\), and \(Y\in H\) almost surely. Define \(F_0(x)=\mathbb E F(x+Y)\). Since \(F\) has at most quadratic growth, Taylor's inequality yields
\[
 |F_0-F|\le Lr^2/2,\qquad
 \nabla F_0(x)=\mathbb E\nabla F(x+Y),\qquad
 \|\nabla F_0-\nabla F\|_\infty\le Lr .
\]
For the derivative identity the Taylor error is uniformly \(L|h|^2/2\) inside the expectation. Thus \(\operatorname{Lip}\nabla F_0\le L\). Its restriction to the span of any finite initial segment of the coordinate basis is \(C^\infty\), since after averaging over the tail the remaining function has at most quadratic growth and is convolved with a nondegenerate finite-dimensional Gaussian. On any such subspace its Hessian has operator norm at most \(L\). No bound on higher derivatives or smoothness on the whole Hilbert space is being inferred at this step.

**Adaptive truncation.** Write \(P_j\) for projection onto indices \(<j\), \(Q_j=I-P_j\). On the finite-dimensional space \(P_jH\) take the preceding cutoff \(\theta_j\) at width \(r\) for the set
\[
            A_j=\{z\in P_jH: |Q_j\nabla F(z)|\le Lr\}.
\]
For \(j=1\) use the constant on the zero-dimensional space. Let \(\eta\) be a fixed smooth cutoff equal to one on \([0,1]\), zero on \([4,\infty)\), valued in \([0,1]\). Put
\[
 b_j(x)=\eta(|Q_j x|^2/r^2)\theta_j(P_jx),\quad
 D(x)=(b_j(x)x_j)_j,\quad T(x)=x-D(x).
\]
For every \(x\) there is a neighborhood on which \(T\) takes values in a fixed finite coordinate subspace. Indeed \(Q_j x\to0\) and \(Q_j\nabla F(x)\to0\). For all sufficiently large \(j\) and all \(y\) in a sufficiently small neighborhood of \(x\), \(|Q_j y|\le r\) and
\[
       |Q_j\nabla F(P_j y)|\le |Q_j\nabla F(x)|+
                                  L(|y-x|+|Q_j x|)<Lr .
\]
Then \(b_j(y)=1\). Each surviving coordinate is smooth, so \(T\) is Fréchet \(C^\infty\).

At any \(x\), take the smallest index \(j_0\) for which \(x\in\operatorname{supp} b_j\). Such indices exist since \(b_j=1\) eventually. Every coordinate of \(D\) and its first and second derivatives with index below \(j_0\) is zero at \(x\). At \(j_0\) the cutoff support ensures
\[
      |Q_{j_0}x|\le2r,\qquad
      |Q_{j_0}\nabla F(x)|\le4Lr .
\]
Indeed \(P_{j_0}x\) is at distance at most \(r\) from \(A_{j_0}\), so the corresponding tail of the gradient there is at most \(2Lr\), and the remaining displacement is at most \(2r\). Each scalar cutoff satisfies \(\|Db_j\|\le C/r,\ \|D^2b_j\|\le C/r^2\). By coordinate differentiation and the bound on \(|Q_{j_0}x|\),
\[
       |D(x)|\le2r,\qquad
       \|D'(x)\|\le C,\qquad
       \|D''(x)\|\le C/r .
\]
For example the vectors with coordinates \(x_j D^2 b_j[h,k]\) and \(h_j D b_j[k]\) have norms bounded by \(C|Q_{j_0}x||h||k|/r^2\) and \(C|h||k|/r\). This step does not sum a count of active cutoffs.

Now set \(G=F_0\circ T\). It is smooth by local finite-dimensionality. Taylor's estimate for \(F\) between \(x\) and \(T(x)\), the small gradient tail at \(x\), and \(\|F_0-F\|_\infty\) yield the first estimate in (1). Also
\[
       |\nabla F_0(Tx)-\nabla F(x)|\le3Lr,\qquad
       |Q_{j_0}\nabla F_0(Tx)|\le7Lr.
\]
In the first derivative formula \(DG=DF_0(Tx)(I-D')\), the subtracted term only sees this small tail. In the second derivative formula the term with \(D^2F_0\) is computed entirely on a fixed finite coordinate space, with bound \(L\|DT\|^2\). The remaining term is \(-DF_0(Tx)D''\), again using only the small tail, hence bounded by \(CL\). This proves (1). Keeping the gradient in the truncation criterion is essential when \(F\) contains a large affine term.

## 2. Two consequences of (1)

The same cutoffs used above now exist on the whole Hilbert space with two derivative bounds \(C/r,C/r^2\). In fact the quadratic construction through \(1-Q\) is valid in \(H\). A continuous function convex and concave up to a quadratic is \(C^{1,1}\) with a numerical multiple of the curvature bound for its derivative. To see this, apply the supporting-linear-functional theorem to the two convex compensations at each point. The resulting upper and lower affine slopes must agree by taking small displacements of both signs, giving a quadratic Taylor bound. To compare two slopes, compare their affine Taylor polynomials at \(y\) and at \(y+|x-y|v\) for any unit \(v\). This gives the Lipschitz gradient bound. The value bound also gives a gradient bound after restriction to lines. Approximate \(1-Q\) by (1) at fixed small absolute radius with uniform value error less than \(1/8\). Compose with a fixed smooth scalar cutoff equal to zero for values at most \(1/4\) and one for values at least \(3/4\). Rescale. These cutoffs have genuine neighborhoods of the prescribed plateaus.

For any nonempty closed \(E\) put \(\rho(x)=\operatorname{dist}(x,E)\). There is a smooth partition on \(H\setminus E\) indexed by dyadic scales \(t\), of bounded overlap, with
\[
 w_t\ge0,\quad\sum w_t=1,\quad
 \operatorname{supp}w_t\subset\{3t/4\le \rho\le2t\},\quad
 \|D^j w_t\|\le C t^{-j}\quad(j=1,2).
\]
Use the preceding cutoff \(H_t\) for \(\{\rho\ge t\}\) of width \(t/4\), and \(w_t=H_t-H_{2t}\). Nonnegativity follows since \(H_t=1\) wherever \(H_{2t}\ne0\). Empty sets use the zero cutoff.

Consequently for a \(C^{1,1}\) scalar function \(R\) with \(L=\operatorname{Lip}DR\), a smooth function \(\widetilde R\) off \(E\) can be found with
\[
 |\widetilde R-R|\le CL\rho^2,\qquad
 |D\widetilde R-DR|\le CL\rho,\qquad
 \|D^2\widetilde R\|\le CL.
 \tag{2}
\]
Use \(\widetilde R=\sum_t w_t G_t\) with \(G_t\) from (1). For the Hessian, replace \(G_t\) by \(G_t-R\) when both derivatives hit the weights and \(DG_t\) by \(DG_t-DR\) when one derivative does, using cancellation after differentiation. No Hessian of \(R\) is required.

## 3. Local approximation to the prescribed jets

Use precisely the \(W_2\) condition of Johanis, Definition 1. Write \(P_a\) for the polynomial with prescribed value, derivative and symmetric Hessian at \(a\). For every \(\epsilon>0\) there is an open cover of \(E\) by patches on each of which
\[
 \|D^j(P_b-P_a)(a)\|\le \epsilon|a-b|^{2-j}
       \quad(a,b\in E\text{ on the patch},\ 0\le j\le2).
 \tag{3}
\]
The \(j=2\) inequality at distinct points means oscillation at most \(\epsilon\). It is important that this assertion is local near each point of \(E\), without a uniform modulus on \(E\).

On a patch \(O_i\) choose an anchor \(a_i\in E\cap O_i\), subtract its polynomial \(P_{a_i}\), and consider the residual jets on \(E\cap O_i\). Their Hessians have norm at most \(\epsilon\). By (3) their prescribed values \(r_a\) and gradients \(u_a\) satisfy
\[
 |r_b-r_a-u_a(b-a)|\le2\epsilon|a-b|^2,\qquad
 |u_b-u_a|\le2\epsilon|a-b|.
\]
There is a \(C^{1,1}\) extension \(R_i\) of those values and gradients to all \(H\) with \(\operatorname{Lip}DR_i\le C\epsilon\). This is the classical first-jet result and follows quickly here. Denote the residual affine jets by \(p_a\). The lower envelope \(L=\sup_a(p_a-K\epsilon|\cdot-a|^2)\) is at most the upper envelope \(U=\inf_b(p_b+K\epsilon|\cdot-b|^2)\) by the two estimates for a sufficiently large absolute \(K\). Both are finite and locally bounded by comparison to any fixed jet. Take the largest minorant of \(U\) that is convex after adding \(K\epsilon|\cdot|^2\). This function \(R_i\) lies above \(L\) and is continuous by local boundedness. Its translate-average \((R_i(x+h)+R_i(x-h))/2-K\epsilon |h|^2\) is another such minorant since \(U-K\epsilon|\cdot|^2\) is concave. Thus \(R_i-K\epsilon|\cdot|^2\) is concave as well. The preceding quadratic argument proves the claim and the sandwich enforces the prescribed values and gradients.

Apply (2) with the **original** closed \(E\) to \(R_i\), then put \(F_i=P_{a_i}+\widetilde R_i\) off \(E\). For any \(b\in E\cap O_i\) with \(|x-b|\le2\rho(x)\), we get
\[
    \|D^j(F_i-P_b)(x)\|\le C\epsilon\rho(x)^{2-j},
                          \qquad j=0,1,2.
 \tag{4}
\]
This uses just Taylor to first order for the residual extension at \(b\), \(\|D^2(P_b-P_{a_i})\|\le\epsilon\) and (2).

Choose a locally finite smooth partition of unity \(\chi_i\) subordinate to these patches and the complement of \(E\), refining if needed. Separable Hilbert space admits such partitions, or take a countable collection of open balls covering the space, smooth radial bumps supported strictly inside corresponding original patches and equal to one on smaller balls still covering the space. Replace the \(i\)-th bump \(b_i\) by \(b_i\prod_{j<i}(1-b_j)\). The plateau interiors give local finiteness and the supports are subordinate. Terms supported in \(H\setminus E\) may use \(F_i=0\).

Define \(F_\epsilon=\sum\chi_i F_i\) off \(E\). There is an open neighborhood \(U_\epsilon\) of \(E\) where (4) holds for \(F_\epsilon\) and **every** \(b\in E\) with \(|x-b|\le2\rho(x)\). For each \(a\in E\), only finitely many supports meet a small neighborhood of \(a\), and one can shrink so every remaining support contains \(a\), by closedness. Their patches each contain a neighborhood of \(a\). After further shrinking, any such \(b\) lies in every relevant patch since \(|b-a|\le3|x-a|\). Shrink also to ensure
\(\rho(x)^j\sum_i\|D^j\chi_i(x)\|\le1\) for \(j=1,2\), by continuity and local finiteness. Apply the product rule after subtracting the common \(P_b\), and union these neighborhoods over \(a\). Only the neighborhood depends on \(\epsilon\) or the partition. The constant in (4) remains absolute. No nearest point to \(E\) is assumed.

## 4. Diagonal gluing without a uniform modulus

For every open neighborhood \(U\supset E\) there is a smooth \(\Lambda:H\setminus E\to[0,1]\) with
\[
 \Lambda=1\ \text{near } E,\qquad
 \operatorname{supp}_{H\setminus E}\Lambda\subset U,\qquad
 \|D^j\Lambda(x)\|\le C\rho(x)^{-j},\quad j=1,2 .
 \tag{5}
\]
For \(U=H\) use one. Otherwise put \(s=\operatorname{dist}(\cdot,H\setminus U)\) and let \(B_t\) be a smooth cutoff equal to one on \(\{s\ge4t\}\) with width \(t\), so zero on \(\{s\le3t\}\). Set \(\Lambda=\sum_t w_t B_t\). If \(\rho<s/8\), every active \(t\) has \(4t\le (16/3)\rho<s\), so \(\Lambda=1\). If \(\Lambda\ne0\), then \(s>3t\ge 3\rho/2\), giving the support inclusion also on taking closures off \(E\). Bounded overlap proves (5).

Choose \(\epsilon_n=2^{-n}\), \(F_n=F_{\epsilon_n}\) with neighborhoods \(U_n\) as above. Recursively apply (5) to
\[
 V_n=U_n\cap\{\rho<2^{-n}\}\cap W_{n-1},\qquad W_0=H ,
\]
where \(W_n\) is an open neighborhood of \(E\) contained in \(V_n\) on which \(\Lambda_n=1\) off \(E\). Then \(\Lambda_{n+1}\le\Lambda_n\), with \(\Lambda_n=1\) on an open neighborhood of the support of \(\Lambda_{n+1}\) off \(E\). Put
\[
 G(x)=\sum_{n\ge1}(\Lambda_n(x)-\Lambda_{n+1}(x))F_n(x)
                                  \quad(x\notin E).
\]
This is smooth by local finiteness. The sum of the coefficients is one on \(W_1\setminus E\). At most two adjacent supports can occur at any point, since the support of \(\Lambda_{n+2}\) is inside \(W_{n+1}\) where the \(n\)-th difference is identically zero. Each active \(F_n\) is used inside its good neighborhood. If \(x\in W_N\setminus E\), every active \(n\ge N\). The derivative bounds (5) and (4) therefore imply
\[
 \|D^j(G-P_b)(x)\|\le C2^{-N}\rho(x)^{2-j}
\]
for \(j=0,1,2\), \(|x-b|\le2\rho(x),\ b\in E\).

Finally prescribe the original value, gradient and Hessian on \(E\). Fix \(a\in E\). As \(x\to a\) off \(E\), take any \(b\in E\) with \(|x-b|\le2\rho(x)\). Then \(|b-a|\le3|x-a|\). By (3) and Taylor's formula for \(P_b-P_a\) about \(b\), for each prescribed \(\delta>0\) and \(x\) sufficiently near \(a\),
\[
 \|D^j(P_b-P_a)(x)\|\le C\delta|x-a|^{2-j},\qquad j=0,1,2 .
\]
Together with the preceding estimate and arbitrary \(N\), the assigned derivative tensors \(J_j\) satisfy
\(\|J_j(x)-D^jP_a(x)\|=o(|x-a|^{2-j})\). This also holds on \(E\) itself by (3). It gives the two successive Fréchet derivatives at \(a\) and continuity of the Hessian in operator norm. Thus \(G\) realizes all the jets, is \(C^2\) on \(H\) and is \(C^\infty\) off \(E\).

The result is compatible with Johanis's negative theorems for uniformly continuous Hessian. The construction only gives local continuity at individual points. In particular a closed bounded set in \(\ell_2\) need not be compact, and there is no uniform neighborhood size in the diagonal argument.

## 5. Further consequence, fine scalar \(C^2\) approximation by \(C^\infty\)

The same argument has a direct approximation consequence beyond extension. If \(\Omega\subset\ell_2\) is open, \(f:\Omega\to\mathbb R\) is Fréchet \(C^2\) and \(\delta:\Omega\to(0,\infty)\) is continuous, then there is \(g\in C^\infty(\Omega)\) with
\[
    |g(x)-f(x)|+\|Dg(x)-Df(x)\|+\|D^2g(x)-D^2f(x)\|<\delta(x)
                       \qquad(x\in\Omega).
\]
Choose a countable covering by open balls \(B_i\) on each of which \(\delta\ge\delta_i>0\) and the oscillation of \(D^2f\) is less than \(c\delta_i\) for a small absolute \(c\). The balls can be chosen with smaller concentric balls still covering. Take the smooth partition \(\chi_i\) constructed in Section 3, supported inside \(B_i\), using smooth radial bumps. For each fixed \(i\), its first two derivatives have finite global bounds, since that partition function is a finite product. No uniform bound over \(i\) is needed.

On \(B_i\) subtract the quadratic Taylor polynomial \(P_i\) at its center. Then \(f-P_i\) has derivative Lipschitz constant at most \(c\delta_i\) on this convex ball. Extend this first jet to all of \(H\) with gradient Lipschitz constant at most \(Cc\delta_i\), as above. Apply (1) and add \(P_i\) back to obtain a smooth \(g_i\). On \(B_i\), the Hessian error is at most \((C'+1)c\delta_i\), which can be made \(\le\delta_i/4\) by the initial choice of \(c\), independently of the approximation scale. The value and gradient errors can simultaneously be made at most
\(2^{-i-6}\delta_i/(1+\|D\chi_i\|_\infty+\|D^2\chi_i\|_\infty)\)
by an individual choice of the scale. Set \(g=\sum_i\chi_i g_i\). In differentiating \(g-f=\sum_i\chi_i(g_i-f)\), the Hessian errors occur with weights summing to one. All terms containing a differentiated partition function have summable geometric bounds from the value and gradient errors. This proves the strict estimate, even on noncompact domains. It does not assert approximation with a uniformly continuous Hessian.

## 6. Prior work and checks

* M. Johanis, [On Whitney-type extension theorems for smooth mappings between Banach spaces](https://arxiv.org/abs/2507.09384v1), Definition 1, Corollaries 14 and 15, Proposition 16 and **Problem 18**, asks exactly whether the \(C^2\) Whitney extension theorem holds on \(\ell_2\). Definition 1 is the local, pairwise little-o condition (3), with all derivatives measured in continuous multilinear operator norms. The problem is in the scalar section. The negative results rule out uniform continuity of the second derivative, even locally in the stronger uniform-on-a-neighborhood sense, for general data. Proposition 16 identifies a smooth renorming restriction met by Hilbert space.
* N. Moulis, [Approximation de fonctions différentiables sur certains espaces de Banach](https://doi.org/10.5802/aif.400), [full text](https://www.numdam.org/item/AIF_1971__21_4_293_0.pdf), *Ann. Inst. Fourier* 21(4) (1971), 293–345. Section I.A, Theorem 1, p. 295, gives fine \(C^1\) approximation. The truncation whose image is locally finite dimensional on pp. 297–299 is a direct antecedent. Section I.B, Theorem 2, p. 306, gives fine \(C^k\) approximation of \(C^{2k-1}\) mappings on separable Hilbert spaces. For \(k=2\) this assumes \(C^3\) input. Moulis's result allows general Banach-valued targets. The scalar gradient cutoff above uses the tail of one Hilbert vector. The corresponding tail of a general operator need not vanish.
* P. Hájek and M. Johanis, [Smooth approximations](https://doi.org/10.1016/j.jfa.2010.04.020), [author text](https://www.karlin.mff.cuni.cz/~johanis/papers/08-smoothapprox.pdf), *J. Funct. Anal.* 259 (2010), 561–582, Lemma 5 and Section 6 including Theorem 19, discuss Moulis's method and the passage from Lipschitz approximation to fine \(C^1\) approximation. The proof in Section 5 here is a related local patching argument one derivative higher.
* D. Azagra, R. Fry and L. Keener, [Approximation of functions and their derivatives by analytic maps on certain Banach spaces](https://arxiv.org/abs/1011.4613), Theorem 1, and [Real analytic approximation of Lipschitz functions on Hilbert space and other Banach spaces](https://arxiv.org/abs/1005.1050), Theorems 4 and 5, are worth distinguishing carefully. The latter Theorem 5 gives uniform \(C^1\) approximation of bounded \(C^{1,1}\) functions with a controlled holomorphic neighborhood. The neighborhood can depend on the input value bound, derivative Lipschitz constant and tolerance. I found no uniform Hessian estimate independent of the tolerance in these statements. Theorem 4 concerns preserving the Lipschitz constant of the function.
* Z. Wang, [Whitney-Type Real-Analytic Approximation on Banach Spaces I](https://arxiv.org/abs/2611.12181v1), Section 1.1 and Theorem 1.3, Corollary 1.4, give recent context. These results include fine real-analytic approximation of \(C^1\) maps on Hilbert spaces, in some cases without separability. The topology there controls values and first derivatives. Section 5 above asserts smooth approximants and concerns the full second derivative.
* D. Azagra and C. Mudarra, [\(C^{1,\omega}\) extension formulas for 1-jets on Hilbert spaces](https://arxiv.org/abs/1912.13317), and the older Wells and Le Gruyer results give the required \(C^{1,1}\) scalar first-jet extension. See also M. Johanis, V. Kryštof and L. Zajíček, [On Whitney-type extension theorems on Banach spaces](https://arxiv.org/abs/2305.19995), and M. Johanis and L. Zajíček, [On \(C^1\) Whitney extension theorem in Banach spaces](https://arxiv.org/abs/2403.14317).

I searched arXiv and Crossref under Whitney extension on Banach and Hilbert spaces, \(C^2\) and \(C^{1,1}\) approximation, smooth approximation with bounded derivatives, Moulis, derivative-Lipschitz regularization, and later papers of Johanis. I did not locate a prior solution of Problem 18, a theorem giving precisely (1) for arbitrary globally Lipschitz gradient or a prior proof of the scalar fine \(C^2\) consequence. The search does not settle priority, in particular for approximation results buried as lemmas, unindexed work and recent preprints.
