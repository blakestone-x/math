# Field variants of the isometric image theorem

The proposed thresholds hold for every $r\ge1$, $d\ge2$. Take right quaternionic modules and pair matrices by $\Re\operatorname{tr} X^*Y$, which allows cyclic permutation. The graph equivalence works in the order written in star.tex, including $Z=XH-M$, $F_i=G_iH^{-1}$. The operator ball is the convex hull of the isometries by singular value decomposition and real sign averaging.

## Two forms

After killing the ranges of $G_2,\ldots,G_r$, retain $d$ dimensions over $\mathbb C,\mathbb H$ for $K\ge rd$. Every real combination has a nonnegative subspace of dimension $d$ on one or the other diagonal block. This gives the common neutral plane by [Li–Sze, Theorem 3.1](https://arxiv.org/abs/0706.1536) or [Rodman, Theorem 2.2](https://doi.org/10.13001/1081-3810.1280). Rodman's $i_+$ counts nonnegative eigenvalues and hypothesis (A) applies only over $\mathbb R$.

Over $\mathbb R$ retain $d+1$ dimensions of the first summand when $K\ge rd+1$. Call the forms $A,B$ in displayed order. $A$ has inertia $(d+1,d)$ by Schur complement. For $T=A^{-1}B$, no nonzero real eigenvalue is possible since $A-tB$ remains invertible for every real $t$. The spectrum is generically simple by $M=0$ and $G$ obtained from $\mathrm{diag}(1,\ldots,d)$ by appending a zero row. Approximate at fixed $b>0$ and pass to the compact Grassmannian. In the simple case take conjugation-compatible eigenvectors $u_\lambda$, pairwise $A$-orthogonal for the complex bilinear pairing by $T^\top A=AT$. Then $\alpha_\lambda=u_\lambda^\top A u_\lambda\ne0$. For the characteristic polynomial $\chi$, choose real $\eta=\pm1$ giving positive right side at zero in
$$c_\lambda^2=\eta/(\chi'(\lambda)\alpha_\lambda).$$
Choose conjugate roots on conjugate pairs. The real vector $v=\sum c_\lambda u_\lambda$ has $v^\top AT^jv=0$ for $0\le j<2d$ by Lagrange interpolation. Thus $v,\ldots,T^{d-1}v$ span a common neutral $d$-plane, with independence by Vandermonde.

## Rotation over the complex numbers and quaternions

At a fiber extreme point with positive defect dimension $a$, injectivity on the free rectangular block gives
$$\beta a(K-d+a)\le r\{\beta a(d-a)+a+\beta a(a-1)/2\}.$$
Thus $K\le(r+1)(d-1)+r/\beta-(r/2+1)(a-1)$. At or above the second threshold only equality with $a=1$, $\beta\mid r$ survives. In complex-rotation.tex the last-column equations now number $\beta(d-1)+r[\beta(d-1)+1]=\beta K$. The space $L$ has field dimension at least $d-1+r/\beta\ge d$, leaving real dimension at least $\beta(d-1)>0$ after the $r$ diagonal conditions. A path in the connected quaternionic unitary group moves the projected frame range into the orthogonal complement of the chosen vector. At first singularity either norm one was reached or a bounded subsequence yields an affine solution, and a real multiple of a null vector suffices. All products in complex-rotation.tex have the required order.

The second-variation alternative in an early draft of star.tex has a dimension error. For a linear map $P$ and allowed subspace $V$, the codimension of $V\cap\ker P$ inside $\ker P$ equals $\operatorname{codim}V-\operatorname{rank}P+\operatorname{rank}(P|_V)$. A lower bound on the final term does not give the upper bound used there. The final paper omits this alternative.

## Sharpness

For every real $d\le K\le rd$ use coordinate isometries $F_i$ with ranges spanning the target. Pin the first $d-1$ columns to those of $F_1$ by matching diagonal values one and take zero last column for the midpoint. A matching contraction has last column $w$ with every $F_i^\top w e_d^\top$ skew of rank at most one, hence zero. Over any field the same argument works for $K\le r(d-1)$ using spanning first $d-1$ columns across the list.

Otherwise below both complex or quaternionic bounds put $p=K-r(d-1)$, so $1\le p\le r-1$ and $\beta\max(0,p-d+1)\le r-1$. Take a maximal rank map $T:\mathbb F^p\to\mathbb F^{d-1}$. Choose unit vectors $f_1,\ldots,f_{r-1}$ spanning $\mathbb F^p$ over the field with projections onto $\ker T$ spanning it over the reals. Each condition separately holds on an open dense set by maximal minors in real coordinates and normalization preserves both. Factor $T=\sum a_i f_i^*$ through the injective stacked analysis map. Rescale $T$ and all $a_i$ together so $\sum\|a_i\|^2=1$. Use complex-lower.tex with $E_i$ disjoint and the $f_i$ for $i<r$ in the residual summand. Then $E_r^*H=I$. The matching last column lies in the residual space and in $\ker T$ and is real orthogonal to all $f_i$, hence vanishes.

## Prior comparison

[Ji–Suzuki, JEP 12 (2025), Lemma 5.6(1)](https://doi.org/10.5802/jep.308) already implies existence in the generic reduced real pencil. Simple pencil roots give a smooth complete intersection in $\mathbb P^{2d}$. Their minimum negative index is $d$, height one, giving a real projective $(d-1)$-plane. Rodman's real hypothesis fails for simple nonreal roots. [Song–Xia, Theorem 4.8](https://arxiv.org/abs/2301.06918) gives convexity for arbitrary real linear images with scalar output dimension at most $K-d$, and uses the fiber extreme point method. Here the output dimension is $rd(d+1)/2$ over $\mathbb R$. [Chen–Huang–Song–Xia](https://doi.org/10.1016/j.laa.2025.01.031) addresses real-valued mappings on complex Stiefel manifolds. A targeted arXiv, OpenAlex and Crossref search found no identical structured thresholds. I checked the Ji–Suzuki journal PDF, the Rodman paper, and the Song–Xia preprint. The Chen et al. comparison is bibliographic only.
