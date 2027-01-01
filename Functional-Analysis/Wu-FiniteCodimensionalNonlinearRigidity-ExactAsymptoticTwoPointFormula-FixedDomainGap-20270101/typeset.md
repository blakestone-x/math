# Asymptotic two-point geometry of compact displacements: an exact slice formula and a strict full-domain gap

Blake Stone — January 1, 2027

## Abstract

The recent work of Jian Wu obtains a sharp two-point formula for locally compact Lipschitz perturbations of the identity on Bochner \(L^p\) spaces and asks about a general finite-codimensional orthogonality constant. We give an exact formula for arbitrary two-point increments when the finite-codimensional domain can be refined, on every Banach space of nontrivial Rademacher type. For a fixed domain the same expression is a universal lower bound, but need not equal the infimum. In fact an explicit real superreflexive renorming of \(\mathbb R\oplus L^4[0,1]\) has a direction with asymptotic projection constant one while every compact-displacement map identifying a pair in that direction on any full-dimensional open convex domain has Lipschitz constant bounded strictly above one. Thus the distinction between a variable finite-codimensional slice and a fixed full domain is essential even in superreflexive spaces. The obstruction is a nonlinear finite-dimensional norm-minimization rule which no linear projection can obey. More generally, on reflexive nontrivial-type spaces, a finite-dimensional averaging and weak compactness argument extracts a linear two-point relaxation from every such nonlinear map; at Lipschitz constant one its displacement range is contained in the locus of asymptotically orthogonal directions. When that locus has finite-dimensional span, existence of a nonexpansive two-point map is equivalent to existence of a contractive finite-rank linear perturbation.

## 1. Source, definitions and statements

Jian Wu, *Finite-Codimensional Geometry and Nonlinear Rigidity in Banach Spaces*, [arXiv:2612.43981v1](https://arxiv.org/html/2612.43981v1), December 27, 2026, Section 4.4, last paragraph immediately after Theorem 4.8, asks whether the asymptotic finite-codimensional orthogonality constant \(\kappa_\infty(e)\) is the least Lipschitz constant of a map identifying two points in direction \(e\) and having locally compact displacement. In Theorems 1.3 and 5.4, the source establishes the sharp answer for Bochner \(L^p([0,1];E)\) spaces, even with prescribed general increments and a fixed finite-codimensional domain.

We resolve two different general interpretations. For variable finite-codimensional slices, the exact formula extends to all spaces of nontrivial Rademacher type, using the source's type-selection and finite-coloring lemmas. For a fixed full-dimensional domain it fails, even as an infimum in a real superreflexive space. The source's positive Bochner result and its nonlinear rigidity estimate under asymptotic transitivity are not contradicted: our counterexample is neither assumed asymptotically transitive nor equipped with a Bochner norm. This paper uses Wu's Lemmas 2.11, 4.2, 4.5, and the norming-functional idea of Lemma 4.6, as explicitly restated below. We do not claim to resolve Mazur's rotation problem or the separate open linear-codimension-growth question in the source's introduction.

Let \(X\) be an infinite-dimensional real or complex Banach space. The letter \(\mathbb F\) denotes its scalar field. If \(Z\subset X\) is a closed finite-codimensional linear subspace, let \(J_Z:Z\to X\) be the inclusion. On a relatively open convex subset \(\Omega\subset Z\), a map \(F\) has locally compact displacement if \(K=F-J_Z\) is locally compact: each point has a relative neighborhood on which the values of \(K\) have relatively compact closure. We assume \(F\) is Lipschitz. For distinct \(a,b\in\Omega\), put
\[
D=\|a-b\|,\qquad u=(a-b)/D,\qquad v=(F(a)-F(b))/D.
\tag{1}
\]
For \(u\ne0\) and any \(v\in X\), define
\[
\beta_X(u,v)=
\inf_{\substack{Y\subset X\text{ closed, finite-codimensional}\\u\notin Y}}
\ \sup_{h\in Y}\frac{\|v+h\|}{\|u+h\|}.
\tag{2}
\]
We write \(\beta\) when the ambient norm is fixed. Restricting the infimum to subspaces contained in the kernel of any fixed norming functional \(f_u\), \(\|f_u\|=1\) and \(f_u(u)=\|u\|\), does not change it: intersect each subspace with \(\ker f_u\). This also makes the denominator at least \(\|u\|\). In particular
\[
1\leq\beta(u,v)\leq1+\frac{\|v-u\|}{\|u\|},
\qquad\beta(cu,cv)=\beta(u,v)\quad(c\in\mathbb F\setminus\{0\}).
\tag{3}
\]
The lower bound follows from large multiples of a nonzero vector in \(Y\), and the upper bound follows by the triangle inequality on \(\ker f_u\). For unit \(u\), \(\beta(u,0)\) is exactly Wu's \(\kappa_\infty(u)\). Define the homogeneous direction locus
\[
H_\infty(X)=\{0\}\cup\{e\ne0:\beta(e,0)=1\}.
\tag{4}
\]
We make no claim that this set is a linear subspace in general.

**Theorem A (sharp variable-slice formula).** Suppose \(X\) has nontrivial Rademacher type, i.e. type \(p>1\). Then:

(a) For every fixed \(Z,\Omega,a,b,F\) as above,
\[
\operatorname{Lip}(F)\geq\beta_X(u,v).
\tag{5}
\]
This uses the ambient space \(X\) in (2), regardless of the choice of \(Z\).

(b) For every \(u\in S_X\), \(v\in X\), and closed finite-codimensional subspace \(Z\subset X\) containing \(u\),
\[
\inf_{substack{Z'\subset Z\text{ closed, finite-codimensional in }X,\ u\in Z'}}
\ \inf_{\substack{F:\Omega'\subset Z'\to X\text{ Lipschitz},\
\Omega'\text{ relatively open convex},\
a,b\in\Omega',\ a-b=D u,\ F(a)-F(b)=D v,\
F-J_{Z'}\text{ locally compact}}}
\operatorname{Lip}(F)
=\beta_X(u,v).
\tag{6}
\]
Here one may take \(D=1\), \(a=u,b=0\), and \(\Omega'=Z'\) for the upper bound. More precisely, for every \(\epsilon>0\) one can choose a refinement \(Z'\subset Z\) containing \(u\) and a bounded linear map \(A:Z'\to X\) satisfying \(Au=v\), \(\operatorname{rank}(A-J_{Z'})\leq1\), and \(\|A\|\leq\beta_X(u,v)+\epsilon\). The same statement applies to prescribed endpoints on an affine slice through their segment, after translation.

(c) The least Lipschitz constant for identifying two points in a direction \(u\), when one is permitted arbitrarily fine finite-codimensional slices through that direction, is therefore precisely \(\kappa_\infty(u)\) as an infimum. This is not asserted to be attained in general. Nontrivial type is a hypothesis on the ambient norm; no transitivity assumption is used.

**Theorem B (fixed-domain linear relaxation).** Suppose \(X\) is reflexive and has nontrivial type. Every admissible \(F\) on a fixed \(\Omega\subset Z\) and prescribed pair (1), of Lipschitz constant \(L\), yields a bounded \(\mathbb R\)-linear operator \(A:Z_{\mathbb R}\to X_{\mathbb R}\) satisfying
\[
Au=v,\qquad\|A\|\leq L,\qquad
\beta_X(w,Aw)\leq L\quad(w\in Z\setminus\{0\}).
\tag{7}
\]
Here the definition of \(\beta_X\) still uses the original scalar field (even when \(A\) is only real-linear). If \(X\) is real, \(A\) is an ordinary bounded linear operator.

If \(L=1\), (7) implies
\[
(A-J_Z)(Z)\subset H_\infty(X).
\tag{8}
\]
If the real linear span of \(H_\infty(X)\) is finite-dimensional, existence of such a nonexpansive locally compact-displacement two-point map on a fixed relatively open convex domain is equivalent to existence of a contractive real-linear perturbation of \(J_Z\) with finite rank displacement and the same prescribed increment. This does not assert that a complex-linear perturbation suffices in general.

**Theorem C (strict full-domain gap).** There is an explicit real superreflexive Banach space \(X\) and a unit vector \(u\) with \(\kappa_\infty(u)=1\), but
\[
\inf_{\substack{\Omega\subset X\text{ nonempty open convex},\
a,b\in\Omega,\ a-b=D u,\ D>0,\
F:\Omega\to X\text{ Lipschitz},\
F-I\text{ locally compact},F(a)=F(b)}}
\operatorname{Lip}(F)>1.
\tag{9}
\]
Thus the general fixed-full-domain interpretation of Wu's question is false even for an infimum, even in real superreflexive spaces. The variable-slice constant in this same example equals 1 and is attained by a rank-one displacement on a specific finite-codimensional slice.

## 2. Properties of the asymptotic increment expression

For fixed \(u\ne0\), \(v\mapsto\beta(u,v)\) is convex and \(1/\|u\|\)-Lipschitz. To see this, for each finite-codimensional \(Y\subset\ker f_u\), the function
\[
b_Y(v)=\sup_{h\in Y}\frac{\|v+h\|}{\|u+h\|}
\tag{10}
\]
is convex and \(1/\|u\|\)-Lipschitz. The family is decreasing when the subspace is refined. Given subspaces which approximate the infimum for two values \(v_1,v_2\), intersect them to get one subspace whose two values are simultaneously as close to the infima as desired. Applying convexity on this common subspace and then taking the infimum proves convexity of \(\beta\). The uniform Lipschitz bound passes to the infimum. Hence the map is norm-continuous and weakly lower semicontinuous (a continuous convex function has weakly closed convex sublevel sets). These facts also justify Jensen's inequality for its finite-dimensional parameter Bochner averages used in Section 4.

There is a simple but useful principle:
\[
\beta(u,v)=1\quad\Longrightarrow\quad v-u\in H_\infty(X).
\tag{11}
\]
This holds on every Banach space, without a type hypothesis. It is an asymptotic version of the source's Lemma 4.6. By (3) we may normalize \(\|u\|=1\), and if \(v=u\) the claim is immediate. Write \(v=u+t e\), where \(t>0\) and \(\|e\|=1\). Suppose \(\kappa_\infty(e)>1\), and choose \(1<c<\kappa_\infty(e)\). Put \(d=1-1/c>0\) and \(s=d/4\). On **every** finite-codimensional subspace \(Y\) contained in the kernel of a norming functional for \(e\), there exists \(h\in Y\) with \(\|h\|=1\) and a real \(\tau\in[d,2]\) such that
\[
\|h-\tau e\|<1-d .
\tag{12}
\]
Indeed failure of the ratio bound \(c\) supplies a nonzero \(h_0\in Y\) with \(\|h_0\|/\|h_0+e\|>c\); replace it by \(-h_0/\|h_0\|\) and take \(\tau=1/\|h_0\|\). The reverse triangle inequality gives the asserted bounds on \(\tau\). This construction is valid over the complex field as well, and uses only a real positive scalar.

Since \(\beta(u,v)=1\), for any \(\eta>0\) one may choose a finite-codimensional \(Y\) such that \(\|v+k\|\leq(1+\eta)\|u+k\|\) for every \(k\in Y\). Intersect with both norming-functional kernels so that (12) is available as well. Take \(k=h/s\). After multiplication by \(s\),
\[
\|h+s v\|\leq(1+\eta)\|h+s u\|.
\tag{13}
\]
For \(q=h+su\), the triangle inequality and (12) give \(\|q\|-\|q-\tau e\|\geq d-2s=d/2\). A real norming functional \(g\) for \(q\) therefore has \(g(e)\geq d/(2\tau)\); for complex spaces take a real norming functional of the realification. Thus
\[
(1+\eta)\|q\|\geq\|q+s t e\|
\geq\|q\|+s t\frac{d}{2\tau}.
\tag{14}
\]
Since \(\|q\|\leq1+s\), \(\tau\leq2\), this forces \(\eta(1+s)\geq std/4>0\), independently of \(\eta\). Contradiction as \(\eta\downarrow0\), proving (11).

## 3. Proof of Theorem A

We use three precise inputs from the actual Wu source, keeping their roles separate.

1. **Type selection (Wu Lemma 2.11, equation (2.9)).** If \((y_\alpha)\) is a bounded weakly null net with \(\|y_\alpha\|\leq B\) in a Banach space of Rademacher type \(p>1\), with constant \(T_p\) and \(p\leq2\), then for every \(N\) one can choose \(y_1,\ldots,y_N\) from the net such that for every subset \(J\) of their indices,
\[
\left\|\sum_{i\in J}y_i\right\|\leq4BT_p |J|^{1/p}.
\tag{15}
\]
This is just the indicator-vector part of the source's lemma. Its proof uses iterated ultralimits of the norms of sums from the weakly null net. These limit seminorms have contractive coordinate deletions, hence real sign changes of norm at most 2; the type bound then passes through the finite Rademacher average. A finite net in the coefficient space selects a single tuple for the whole finite-dimensional norm inequality. No sequential weak compactness or separability assumption is needed.

2. **Ramsey difference lemma (Wu Lemma 4.2).** Given \(B,\epsilon>0\) and \(M\geq2\), set \(R=(M+1)B/2\). For every finite coloring of \(RB_X\), some \(N\geq M+1\) has the following property: if \(y_1,\dots,y_N\) have norms at most \(B\), and each average of \(M\) distinct indices has norm at most \(\epsilon\), then two same-colored points have difference \(h\) satisfying \(\|h-y_i\|\leq\epsilon\) for some \(i\). Explicitly, color increasing \(M\)-tuples by the color of \(\sum_{j=1}^M(M+1-j)y_{i_j}/M\in RB_X\). A Ramsey-homogeneous \((M+1)\)-tuple gives the difference between its first and last \(M\)-tuples equal to \(y_{i_1}-M^{-1}\sum_{j=2}^{M+1}y_{i_j}\). This proves the assertion.

3. **Increment coloring (Wu Lemma 4.5, equation (4.5)).** For an admissible map \(F\) with pair (1) and Lipschitz constant \(L\), for every \(R,\eta>0\) there is a finite coloring of \(RB_X\) such that every same-colored difference \(h\) satisfies
\[
\|v+h\|\leq L\|u+h\|+\eta.
\tag{16}
\]
This lemma in the source holds for arbitrary Banach spaces and fixed finite-codimensional domains. Briefly, project onto \(Z\) along a finite-dimensional complement, subdivide the segment from \(b\) to \(a\) into many small subsegments, and color a translated copy of that segment by the values of the locally compact displacement at its subdividing vertices using finite meshes. Color also the finite-dimensional complement. Comparing opposite translated endpoints on each subsegment and summing by the triangle inequality gives (16); the size of the subdivision can absorb the projection norm and the mesh error. The source gives the exact estimates in the proof of Lemma 4.5. All its hypotheses coincide with ours.

First note that \(L\geq1\) for every map under consideration. On a sufficiently small relative ball in the infinite-dimensional \(Z\), the image of \(K\) has relatively compact closure. Riesz's lemma supplies infinitely many uniformly separated points in that ball; a subsequence has convergent \(K\)-values. On distinct pairs of points far enough along that subsequence, the quotient \(\|F(x)-F(y)\|/\|x-y\|\) is at least \(1-o(1)\) by the reverse triangle inequality.

Suppose, for contradiction, \(L<\beta_X(u,v)\), with \(\|u\|=1\) as in (1). Choose
\[
1<\lambda<\beta_X(u,v),\qquad L<\lambda.
\tag{17}
\]
Fix a norming functional \(f_u\), and direct the finite-codimensional closed subspaces \(Y\subset\ker f_u\) by reverse inclusion. In each \(Y\) select \(y_Y\) with \(\|v+y_Y\|>\lambda\|u+y_Y\|\). This is possible by the definition of the infimum; no supremum or infimum attainment is used. Since \(\|u+y_Y\|\geq1\), we have the uniform strict margin
\[
\|v+y_Y\|-L\|u+y_Y\|>\lambda-L>0 .
\tag{18}
\]
Furthermore, the ratio inequality and the triangle inequality imply
\[
(\lambda-1)\|y_Y\|<\lambda+\|v\|,
\tag{19}
\]
so the net has a common norm bound \(B>0\). It is weakly null, because it eventually lies in the kernel of any prescribed continuous linear functional. This applies to complex spaces with their complex dual as well.

Choose \(\epsilon,\eta>0\) with \((1+L)\epsilon+\eta<\lambda-L\), and choose \(M\geq2\) with \(4BT_p M^{1/p-1}\leq\epsilon\). Put \(R=(M+1)B/2\) and use (16) to obtain its finite coloring. The Ramsey lemma determines \(N\); the type-selection lemma (15) then selects \(N\) vectors from the weakly null net with all the required \(M\)-averages small. There is consequently a same-colored difference \(h\) within \(\epsilon\) of one selected vector \(y_i\). From (16) and the triangle inequality,
\[
\|v+y_i\|\leq L\|u+y_i\|+(1+L)\epsilon+\eta,
\tag{20}
\]
contradicting (18). This proves (5), including its independence from the original finite codimension.

For the upper direction, choose \(Y\subset\ker f_u\) realizing the ratio bound \(\beta(u,v)+\epsilon\) as an upper estimate on its supremum. Intersect with the given \(Z\) and keep the name \(Y\); this does not increase the ratio. Define
\[
Z'=Y\oplus\mathbb F u,\qquad A(h+t u)=h+t v .
\tag{21}
\]
The directness follows from the norming-functional kernel. The domain is closed and finite-codimensional in \(X\), contained in \(Z\), and contains \(u\). When \(t\ne0\), homogeneity and the bound on the supremum give
\[
\|A(h+t u)\|/\|h+t u\|=
\|h/t+v\|/\|h/t+u\|\leq\beta(u,v)+\epsilon.
\tag{22}
\]
For \(t=0\) the ratio is 1, except at the zero vector where no ratio is needed. Therefore \(\|A\|\leq\beta(u,v)+\epsilon\), and \(A-J_{Z'}\) has rank at most one. This is an admissible map on the whole of \(Z'\). Constant terms permit an affine slice and manufacture any specified value at its base point. Taking \(\epsilon\downarrow0\) proves (6), as well as the more precise approximation statement. When \(v=0\) this is a projection along \(u\) onto \(Y\), considered on the refined domain \(Z'\); there is no claim that it extends with the same norm to all of the original \(Z\).

## 4. Linear extraction on a fixed domain

This section proves Theorem B. It also isolates exactly the finite-dimensional obstruction exploited in Theorem C.

Fix \(F,\Omega,Z,a,b,u,v,L\) as in (1). By translating and rescaling the domain and subtracting a constant from the output, we may assume \(b=0,a=u,D=1,F(0)=0,F(u)=v\). These operations preserve the Lipschitz constant and the local compactness of the displacement (the new displacement is a scaled translate of the original one, plus a constant).

Let \(E\subset Z_{\mathbb R}\) be any finite-dimensional **real** subspace containing \(u\). The compact segment \([0,u]\) lies in the relatively open set \(\Omega\cap E\), and has a positive-distance neighborhood there in the finite-dimensional norm. Choose a nonnegative smooth compactly supported probability mollifier on \(E\), supported in a ball of radius \(\rho\), for \(\rho\) small enough that convolution is defined throughout a neighborhood of the segment; denote the smoothed restriction by \(F_\rho\). This is a smooth \(X\)-valued function (Bochner convolution over a finite-dimensional parameter), with directional derivative operator norms at most \(L\), because every finite difference is the weighted average of finite differences of the same Lipschitz map. No Banach-space differentiability theorem is required.

For every \(w\in E\setminus\{0\}\), each original finite difference between points in this neighborhood obeys, by (5) and (3),
\[
\beta_X\left(w,\frac{F(x+t w)-F(x)}{t}\right)\leq L
\quad(t>0)
\tag{23}
\]
whenever both endpoints are in \(\Omega\). In detail, the normalized pair direction is \(w/\|w\|\); multiply both arguments of \(\beta\) by \(\|w\|\) using (3). The same holds for differences of \(F_\rho\) by convexity and continuity in the second argument of \(\beta_X\), proved in Section 2, and Jensen's inequality on the mollifier. Letting \(t\downarrow0\) gives
\[
\beta_X(w,DF_\rho(x)w)\leq L.
\tag{24}
\]
The differential is real-linear, even when the ambient space is complex. Integration along the segment defines a bounded real-linear operator
\[
A_{E,\rho}=\int_0^1 DF_\rho(su)\,ds:E\longrightarrow X_{\mathbb R}.
\tag{25}
\]
Its norm is at most \(L\); a second application of convexity yields \(\beta_X(w,A_{E,\rho}w)\leq L\) for every \(w\ne0\) in \(E\). The fundamental theorem of calculus gives
\[
A_{E,\rho}u=F_\rho(u)-F_\rho(0)\longrightarrow v
\tag{26}
\]
as \(\rho\downarrow0\), since the smoothing error at either endpoint is at most \(L\rho\).

Because \(X\) is reflexive, the images of a finite real basis of \(E\) under \(A_{E,\rho}\) lie in weakly compact balls; extract a subnet simultaneously convergent in each such component. The limit defines a real-linear operator \(A_E:E\to X_{\mathbb R}\). By weak lower semicontinuity of the norm and of \(\beta_X(w,\cdot)\), and (26), it has the three properties (7) on \(E\). This includes simultaneous bounds for all \(w\) in \(E\), not just the basis, because weak convergence of the basis images gives weak convergence of every fixed linear combination.

To obtain a single operator on \(Z_{\mathbb R}\), consider the compact product
\[
\prod_{x\in Z} \{z\in X:\|z\|\leq L\|x\|\},
\tag{27}
\]
each factor with the weak topology. Reflexivity and Tychonoff compactness justify the product. Impose the closed conditions on a candidate assignment \(x\mapsto a_x\):
\[
a_u=v,\qquad a_{x+y}=a_x+a_y,\qquad
a_{t x}=t a_x\ (t\in\mathbb R),\qquad
\beta_X(w,a_w)\leq L\ (w\ne0).
\tag{28}
\]
All are weakly closed by linearity of the weak topology and Section 2. Each finite list of these conditions involves only finitely many vectors; let \(E\) be their real span together with \(u\). The operator \(A_E\) satisfies them all, and its assignment outside \(E\) can be extended arbitrarily to points of the individual balls in (27) for the purpose of this finite list. Thus the whole family has the finite intersection property. The intersection supplies the single bounded real-linear \(A\) satisfying (7).

If \(L=1\), (3) makes each ratio in (7) equal to 1. Principle (11) applied to \((w,Aw)\) gives (8). If the real span of \(H_\infty(X)\) is finite-dimensional, (8) makes \(A-J_Z\) finite rank. Conversely such a contractive real-linear map with finite rank displacement can be restricted to any prescribed relatively open convex domain and adjusted by a constant to realize the same endpoint increment. It is a nonexpansive map with locally compact displacement. This proves the asserted equivalence; over complex spaces the relaxation and converse are explicitly real-linear.

## 5. A superreflexive explicit gap in the fixed-domain question

Let \(Y_0=L^4([0,1];\mathbb R)\) with its usual norm. Fix two linearly independent real continuous functionals \(\ell_1,\ell_2\) on \(Y_0\), for example \(\ell_1(y)=2\int_0^{1/2}y(s)\,ds\) and \(\ell_2(y)=2\int_{1/2}^1y(s)\,ds\). Let
\[
\Phi(a,z_1,z_2)=\max\{|a|,|a-z_1|,|a-z_2|\}
\tag{29}
\]
and equip \(X=\mathbb R\oplus Y_0\) with the norm
\[
\|(a,y)\|_X=
\left(\|y\|_4^2+a^2+\tfrac12\Phi(a,\ell_1 y,\ell_2 y)^2\right)^{1/2}.
\tag{30}
\]
This is a norm: it is the Euclidean sum of the three seminorms displayed inside the squares, with trivial common kernel, and its triangle inequality follows from the Euclidean triangle inequality and those for the individual seminorms. It is equivalent to the usual Euclidean sum norm of \(\mathbb R\) and \(L^4\), because the finite-dimensional functionals are bounded. The space is reflexive, superreflexive, and of nontrivial Rademacher type (indeed type 2), properties invariant under equivalent norms, and possessed by \(\mathbb R\oplus_2 L^4\).

Let \(e_0=(1,0)\), and \(u=e_0/\|e_0\|_X=\sqrt{2/3}\,e_0\). On the finite-codimensional subspace
\[
V_0=\{(0,y):\ell_1 y=\ell_2 y=0\}
\tag{31}
\]
we have
\[
\|(0,y)+a e_0\|_X^2=\|y\|_4^2+\tfrac32 a^2\geq\|(0,y)\|_X^2.
\tag{32}
\]
Thus \(\kappa_\infty(u)=1\), and on \(V_0+\mathbb R u\) the rank-one projection killing \(u\) is contractive and attains the variable-slice value.

We now establish the key exact locus
\[
H_\infty(X)=\mathbb R e_0.
\tag{33}
\]
A scaled nonzero axis direction has constant 1 by (32). To handle any other direction, we first recall the scalar Bochner case of Wu's Theorem 5.4. On \(Y_0=L^4\), each unit direction \(y_0\) has \(\kappa_\infty^{Y_0}(y_0)=B_4(y_0,0)\), and this is uniformly strictly above 1. The strict inequality follows even by testing the centered random variable \(\xi=\zeta y_0\), where \(\zeta=2\) with probability \(2/3\) and \(\zeta=-4\) with probability \(1/3\). The ratio of its fourth-power moments is \(96/81=32/27\), since \(1+\zeta\) has values \(3,-3\). Therefore
\[
\kappa_\infty^{Y_0}(y_0)\geq(32/27)^{1/4}>1.
\tag{34}
\]
Fix once and for all \(1<c<(32/27)^{1/4}\), \(d=1-1/c>0\). For every closed finite-codimensional \(V\subset Y_0\), failure of the ratio bound \(c\) supplies \(z\in V\) with \(\|z\|_4=1\) and \(\tau\in[d,2]\) satisfying
\[
\|z+\tau y_0\|_4<1-d .
\tag{35}
\]
Indeed select a violating vector for \(\|w\|_4/\|w+y_0\|_4>c\), normalize it as in the derivation of (12) with the sign now unchanged, and use the reverse triangle inequality on \(z+\tau y_0\). Since \(\tau\geq d\) and \(\tau\leq2\), convexity along the segment gives
\[
\|z+s y_0\|_4\leq1-(d/2)s\qquad(0\leq s\leq d).
\tag{36}
\]

Now fix an arbitrary direction \(e=(a,y)\in X\) with \(y\ne0\), and let \(W\) be any closed finite-codimensional subspace of \(X\). The subspace of \(Y_0\) defined by
\[
V=\{z:(0,z)\in W,\ \ell_1 z=\ell_2 z=0\}
\tag{37}
\]
is closed and finite-codimensional. Apply (35)–(36) to \(V\) with \(y_0=y/\|y\|_4\). We have \(\|(0,z)\|_X=1\) and, for \(0<s\leq d\) and \(t=s/\|y\|_4\), the explicit norm formula gives
\[
\begin{aligned}
\|(0,z)+t e\|_X^2
&=\|z+s y_0\|_4^2+t^2\bigl[a^2+\tfrac12\Phi(a,\ell_1 y,\ell_2 y)^2\bigr]\\
&\leq(1-(d/2)s)^2+C_e s^2,
\end{aligned}
\tag{38}
\]
where \(C_e=[a^2+\tfrac12\Phi(a,\ell_1 y,\ell_2 y)^2]/\|y\|_4^2\) is finite and independent of \(W\). Choose a sufficiently small fixed positive \(s\leq d\), depending only on \(e\), such that the right-hand side is strictly less than 1 by a positive margin. For instance take \(s\leq d/[2((d/2)^2+C_e)]\) when this denominator is nonzero; then the right side is at most \(1-ds/2\). By homogeneity, \((0,z)/t\in W\) violates the ratio bound 1 in the fixed direction \(e\) by a positive margin independent of \(W\). Restricting if desired to subspaces avoiding \(e\) cannot remove that conclusion. Therefore \(\beta_X(e,0)>1\) whenever \(y\ne0\), proving (33). The role of the quadratic finite-dimensional perturbation in (30) is important: for a shortening tail direction, its additional terms in (38) are quadratic in the step, whereas the norm decrease in (36) is linear.

The finite-dimensional obstruction is the following. There cannot exist a contractive real-linear operator \(A:E\to X\) on
\[
E=\operatorname{span}\{e_0,(0,y_1),(0,y_2)\},
\tag{39}
\]
where \(\ell_1 y_1=1,\ell_2 y_1=0,\ell_1 y_2=0,\ell_2 y_2=1\), with \(Ae_0=0\) and \((A-I)(E)\subset\mathbb R e_0\). Such \(y_1,y_2\) exist by the independence of the two functionals. If such an operator existed, it would have
\[
A(a,y)=(f(y),y)\qquad(y\in\operatorname{span}\{y_1,y_2\})
\tag{40}
\]
for a linear functional \(f\) on that two-dimensional span. Its contractivity for **every** \(a\in\mathbb R\) would force \(f(y)\) to minimize the function
\[
a\longmapsto a^2+\tfrac12\max\{|a|,|a-\ell_1 y|,|a-\ell_2 y|\}^2 .
\tag{41}
\]
For each of \(y=y_1,y_2,y_1+y_2\), this is the identical scalar function
\[
g(a)=a^2+\tfrac12\max\{|a|,|a-1|\}^2.
\tag{42}
\]
On \(( -\infty,1/2]\) it is \(a^2+(a-1)^2/2\), whose unique minimum is at \(a=1/3\); on \([1/2,\infty)\) it is \(3a^2/2\), increasing on that interval. Its value at 1/3 is strictly less than at 1/2. The unique global minimizer is consequently 1/3. Thus contractivity would imply
\[
f(y_1)=f(y_2)=f(y_1+y_2)=1/3,
\tag{43}
\]
contrary to the linearity of \(f\). This proves the obstruction.

To prove the strict gap (9), suppose otherwise. The infimum is at least 1 by the local compactness argument in Section 3, and the class is nonempty since the bounded projection \((a,y)\mapsto(0,y)\) has rank-one displacement and identifies every pair on the scalar axis. If the infimum were 1, there would be admissible maps \(F_j\) on possibly different full-dimensional open convex sets, identifying possibly different pairs in direction \(u\), with \(L_j=\operatorname{Lip}(F_j)\to1\). Translate and rescale each pair to \((0,u)\) as at the start of Section 4. Apply Theorem B, or just its finite-dimensional step on the fixed subspace (39), to obtain linear \(A_j:E\to X\) with
\[
A_j u=0,\qquad\|A_j\|\leq L_j,\qquad
\beta_X(w,A_jw)\leq L_j\quad(w\in E\setminus\{0\}).
\tag{44}
\]
The variable domains cause no difficulty: the segment of each map has a positive-radius neighborhood in its own full-dimensional open domain, and its mollifier radius in the finite-dimensional averaging argument can be chosen separately for that map.

By reflexivity of \(X\) and finite-dimensionality of \(E\), the images of a basis under \(A_j\) have a simultaneously weakly convergent subnet. Its limit defines a real-linear \(A:E\to X\). By weak lower semicontinuity,
\[
Au=0,\qquad\|A\|\leq1,\qquad
\beta_X(w,Aw)\leq1\quad(w\in E\setminus\{0\}).
\tag{45}
\]
Apply (11) and (33) to each \(w\) to conclude \((A-I)(E)\subset\mathbb R e_0\). This is precisely the impossible operator (39)–(43). The contradiction shows that no sequence of full-dimensional identifying maps can have Lipschitz constants tending to 1. Because the infimum is finite and at least 1, it is strictly greater than 1, as claimed. An explicit conservative margin is given in Section 5.1 below; no fixed-domain attainment theorem is assumed.


### 5.1. An explicit uniform gap

Although the compactness proof already resolves the fixed-domain question as an infimum, the same example admits an explicit, nonoptimal positive margin. We show that no map in (9) has Lipschitz constant at most \(1+10^{-21}\). This bound is intentionally conservative.

Take \(c=26/25<(32/27)^{1/4}\) in (34), so \(d=1/26\). The strict inequality follows from \(27\cdot26^4=12,338,352<12,500,000=32\cdot25^4\). For a unit direction \(e=(a,y)\) with \(b=\|y\|_4>0\), the unit-norm condition in (30) gives \(0<b\leq1\) and \(C_e=(1-b^2)/b^2\leq b^{-2}\) in (38). Choose
\[
s_e=\frac{d b^2}{4},\qquad
\tau_e=\frac{s_e}{b}=\frac{d b}{4},\qquad
d_e=\frac{d^2 b^2}{16}=\frac{d s_e}{4}.
\tag{46}
\]
Since \(s_e\leq d\), (36) and (38) apply. On every finite-codimensional subspace \(W\) there is a unit vector \(h=(0,z)\in W\) obeying
\[
\|h+\tau_e e\|_X^2\leq1-d s_e+(d^2/4+C_e)s_e^2
\leq1-ds_e+\tfrac5{16}d s_e\leq1-\tfrac12ds_e.
\tag{47}
\]
Here \(d^2/4+C_e\leq 5/(4b^2)\). Taking square roots and using \(\sqrt{1-x}\leq1-x/2\) gives \(\|h+\tau_e e\|_X\leq1-d_e\). Changing \(h\) to \(-h\) proves the same shortening with translation by \(-\tau_e e\).

Suppose \(u'\) is any unit vector of the renormed \(X\), \(v'\in X\), and \(\beta_X(u',v')\leq1+\eta\) with \(0\leq\eta\leq1\). Write \(v'-u'=t e\) if this is nonzero, with unit \(e\) and \(t>0\). Since every supremum in (2) includes \(h=0\), \(\|v'\|\leq\beta_X(u',v')\leq2\); hence \(t\leq3\). If the \(Y_0\)-component of \(e\) is zero, the estimate below is automatic; otherwise use (46)–(47). For every \(\epsilon>0\), choose the subspace in (2) with ratio bounded by \(1+\eta+\epsilon\). On this subspace select the unit \(h\) shortened by \(-\tau_e e\), and apply the ratio bound to \(h/(d_e/4)\). Exactly the norming-functional argument (13)–(14), with \(s=d_e/4\), gives
\[
(\eta+\epsilon)(1+s)\geq\frac{s t d_e}{2\tau_e}.
\tag{48}
\]
Since \(1+s\leq2\), letting \(\epsilon\downarrow0\) gives
\[
\eta\geq\frac{t d_e^2}{16\tau_e}
=\frac{t d^3 b^3}{1024}
\geq\frac{d^3}{9216}\|(v'-u')_{Y_0}\|_4^3 .
\tag{49}
\]
The final inequality uses \(t b^3=(t b)^3/t^2\) and \(t\leq3\); the subscript is the second coordinate in the direct sum. As \(21^3=9261>9216\), this implies the uniform estimate
\[
\|(v'-u')_{Y_0}\|_4\leq546\eta^{1/3}.
\tag{50}
\]

Now choose in (39) the explicit functions \(y_1=\mathbf1_{[0,1/2]}\) and \(y_2=\mathbf1_{(1/2,1]}\) for the two displayed functionals. Suppose an admissible full-domain map identifying an axis pair has \(L=1+\eta\leq1+10^{-21}\). Extract \(A\) on the three-dimensional space as in Section 4; it has \(Au=0\), \(\|A\|\leq L\), and \(\beta_X(w,Aw)\leq L\). For \(y=y_1,y_2,y_1+y_2\), write
\[
A(0,y)=(f(y),q_y).
\tag{51}
\]
Here \(f\) is real-linear on their two-dimensional span. Applying (50) to \(w/\|w\|_X\) and \(Aw/\|w\|_X\), with \(w=(0,y)\), gives
\[
\|q_y-y\|_4\leq1092\eta^{1/3},
\tag{52}
\]
because all three input norms \(\|(0,y)\|_X\) are less than 2. By Hölder's inequality \(\|\ell_i\|\leq2\), so \(\|(0,z)\|_X\leq\sqrt{1+(1/2)\cdot4}\,\|z\|_4<2\|z\|_4\). Since \(A\) kills the scalar axis, \(A(a,y)=A(0,y)\) for any scalar \(a\). Apply its norm bound with \(a_0=1/3\), and then (52), to obtain
\[
\|(f(y),y)\|_X\leq L\|(a_0,y)\|_X+2184\eta^{1/3}.
\tag{53}
\]
Set \(N_0=\|(a_0,y)\|_X\leq\sqrt{4/3}<2\) (since \(\|y\|_4\leq1\) and \(g(a_0)=1/3\) in (42)). The total increase in (53) over \(N_0\) is at most \(2\eta+2184\eta^{1/3}<1/1000\) for \(\eta\leq10^{-21}\). Its squared increase is therefore less than
\[
4/1000+10^{-6}<1/81.
\tag{54}
\]
The scalar objective \(g\) in (42) is strongly convex in the convention \(g(a)-a^2\) convex; its unique minimizer \(a_0=1/3\) satisfies \(g(a)\geq g(a_0)+(a-a_0)^2\). This follows from the supporting-line inequality at \(a_0\) for the convex function \(g(a)-a^2\), with subgradient \(-2a_0\) there. Using (30), the squared increase in (54) is exactly an upper bound on \(g(f(y))-g(a_0)\), so
\[
|f(y)-1/3|<1/9\qquad(y=y_1,y_2,y_1+y_2).
\tag{55}
\]
The first two inequalities force \(f(y_1)+f(y_2)>4/9\), whereas the third forces \(f(y_1+y_2)<4/9\), contrary to linearity. Thus the infimum in (9) is at least \(1+10^{-21}\). This explicit gap is only a convenient rigorous lower bound; the optimal full-domain constant is not computed.

## 6. Interpretation and source credit

The ambient asymptotic ratio in (2) solves the problem on adjustable finite-codimensional slices for nontrivial-type Banach spaces, with a rank-one perturbation on a suitable selected slice giving arbitrary accuracy. Its role on a **fixed** domain is different: (5) remains true, but it is only a lower bound. The counterexample realizes this difference for \(v=0\), with the variable-slice value attained at 1 and the fixed-full-domain infimum finite and strictly greater than 1. The finite-dimensional part of the renorming is invisible to \(\kappa_\infty(u)\) on the selected slice but cannot be ignored by a map defined on a full-dimensional open set. The obstruction survives locally compact nonlinear displacement because the type/Ramsey argument constrains its possible increments and the weak averaging argument imposes linear compatibility in finite dimensions.

Wu's own Bochner theorem already proves more on its particular class: a fixed-domain sharp formula and attainment by a rank-one map. We do not claim the variable-slice result for Banach spaces of trivial type, nor an exact fixed-domain formula outside the regimes actually established here. We use the latter counterexample to distinguish the two interpretations of the source question, rather than silently replacing one by the other. The source's Lemmas 2.11, 4.2, 4.5 and 4.6 are substantive antecedents for the lower bound and the asymptotic norming comparison; the new uses are the exact arbitrary-increment variable-slice formulation, the reflexive fixed-domain linear relaxation, and the explicit renormed strict-gap construction.

The source also credits independent linear rigidity work by A. Tcaciuc (its reference [35], Theorem 1.2) for asymptotically transitive non-Hilbert spaces. Our proof does not assume asymptotic transitivity and no novelty is claimed for the previously established transitive-space rigidity or the previously answered Cabello Sánchez–Ferenczi–Randrianantoanina Problems 5.4, 5.5, and 5.11.
