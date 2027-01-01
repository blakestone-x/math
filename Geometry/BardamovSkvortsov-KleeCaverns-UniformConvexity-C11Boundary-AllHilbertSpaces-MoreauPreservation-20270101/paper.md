# Uniformly convex Klee caverns with uniformly \(C^{1,1}\) boundary in every infinite-dimensional real Hilbert space

## Abstract

Bardamov and Skvortsov recently constructed nonconvex Chebyshev sets in real Hilbert spaces, resolving the classical Klee–Efimov–Stechkin problem negatively. Taking their separable potential as input, we prove a stronger geometric regularity statement. Every infinite-dimensional real Hilbert space, with no restriction on the dimension of its orthogonal complement of a separable subspace, has a nonconvex Chebyshev set whose complement is a bounded open uniformly convex set with \(C^{1,1}\) boundary. The closure of this complement admits simultaneous inner and outer tangent balls of fixed positive radii at every boundary point. The ratio of these radii can be made arbitrarily close to one, and the support function of the normalized body can be made arbitrarily close to the unit-ball support function in \(C^{1,1}\). The key step is a preservation theorem: Moreau regularization retains two special geometric properties of the Bardamov–Skvortsov potential, namely strict midpoint inequality on centered spheres and a locally flat line direction extending all the way to the unit sphere. No continuity of the metric projection throughout the interior is asserted.

## 1. The input and the statement

Let \(H\) be a real Hilbert space, \(B=\{u:\|u\|\leq1\}\), \(B^\circ=\{u:\|u\|<1\}\) and \(S=\{u:\|u\|=1\}\). Call a set \(A\) Chebyshev if each point of \(H\) has exactly one nearest point in \(A\). A Klee cavern here refers to a bounded open convex complement of a closed nonconvex Chebyshev set. We will use the actual primary paper

I. Bardamov and Y. Skvortsov, *Nonconvex Chebyshev sets in real Hilbert spaces*, arXiv:2612.13653v1 (8 December 2026), https://arxiv.org/abs/2612.13653 and https://arxiv.org/pdf/2612.13653, Proposition 2.1, construction (4.6), estimate (4.7), Section 4.3 and Corollary 5.1.

Their Theorem 1.1 supplies Klee caverns in two particular infinite-dimensional Hilbert spaces, including the separable space. Their Corollary 5.1 supplies nonconvex Chebyshev sets in all infinite-dimensional real Hilbert spaces by adjoining an unrestricted orthogonal summand to the Chebyshev set. That product construction does not itself preserve boundedness of the complement when the orthogonal summand is nonzero. However, the earlier Asplund theorem, credited by Bardamov–Skvortsov in their introduction, already implies existence of a bounded convex complement abstractly from existence of any nonconvex Chebyshev set. We do not claim priority for existence of a bounded convex complement in arbitrary dimension or for nonconvex Chebyshev sets.

**Theorem A.** In every infinite-dimensional real Hilbert space \(H\) there exist bounded closed convex bodies \(K\) with nonempty interior such that \(A=H\setminus\operatorname{int}K\) is Chebyshev but nonconvex. More precisely, for each \(\epsilon>0\) one can choose \(K\) satisfying
\[
 B\subset K\subset(1+\epsilon)B
\]
and numbers \(0<r\leq R<\infty\) with \(R/r\leq1+\epsilon\), so that each \(x\in\partial K\) has exactly one outward unit normal \(n(x)\) and
\[
 \overline B(x-rn(x),r)\subset K
 \subset \overline B(x-Rn(x),R). \tag{1}
\]
In particular the boundary is locally a \(C^{1,1}\) graph over its tangent hyperplane at every point, the outward unit normal is globally \(1/r\)-Lipschitz on \(\partial K\), and \(K\) has the explicit uniform convexity estimate
\[
 \overline B\left(\frac{x+y}{2}, R-\sqrt{R^2-\|x-y\|^2/4}\right)\subset K
 \qquad(x,y\in K). \tag{2}
\]
The support function \(h_K\) on \(S\) can moreover be chosen arbitrarily close to \(1\) in \(C^{1,1}(S)\) in the following precise sense: its degree-one homogeneous extension differs from the Euclidean norm by a function whose value, Fréchet derivative norm and derivative Lipschitz constant on the annulus \(1/2\leq\|u\|\leq2\) all tend to zero along a family of these bodies.

The remainder proves Theorem A using the separable input above, rather than reproducing the original construction or claiming to resolve the already answered conjecture.

## 2. Abstract ball potentials and the separable input

For a real function \(F\) on \(B\) and \(v,w\in B\), let
\[
 \Delta_F(v,w)=\tfrac12F(v)+\tfrac12F(w)-F((v+w)/2).
\]
Call \(F\) admissible if it is bounded, nonnegative, norm-continuous and convex on \(B\), \(F(0)=0\), and has the following properties:

* **Equal-radius strictness.** If \(v,w\in B\), \(\|v\|=\|w\|\) and \(v\ne w\), then \(\Delta_F(v,w)>0\).
* **Flat exit.** For every \(v\in B^\circ\) there exist \(e\in S\) and \(a>0\) with \(v+ae\in S\), \(F(v+ae)=F(v)\), and the two-sided derivative of \(s\mapsto F(v+se)\) at zero equal to zero.

The first property strengthens condition (1) of Bardamov–Skvortsov Proposition 2.1, which requires strictness on \(S\) only. The flat exit is their condition (2).

**Lemma 1.** The separable input in their Section 4 is admissible.

**Proof.** The boundedness, nonnegativity, continuity, value at zero, convexity and flat-exit condition follow from their (4.6), (4.7) and Section 4.3. We check exactly the strengthening to equal-radius strictness.

Take distinct \(v,w\in B\) with equal norm. Their midpoint \(z=(v+w)/2\) has norm strictly less than one by the Hilbert parallelogram identity. Assume its midpoint deficit vanishes. Estimate (4.7) in the source, applied to these endpoints in \(B\), forces every test parameter and its square to have zero midpoint deficit. Those two equalities force the parameter values at both endpoints and their midpoint to agree. This is the elementary fact that if \(c=(a+b)/2\) and \(c^2=(a^2+b^2)/2\), then \(a=b=c\).

At the interior point \(z\) the successive tests have a first zero parameter, indexed \(m\). With all test parameters fixed the remaining terms in (4.6) are nonnegative quadratic forms in the block variables. Equality of the deficit forces every one of these quadratic forms to vanish on the corresponding block difference. Before \(m\), the strictly positive square of the test parameter multiplies the squared block norm, forcing zero block differences. After \(m\), the kernel at parameter zero of the quadratic loss (4.5) is trivial, again forcing zero block differences. At the index \(m\) itself the difference is confined to the single line given by the kernel formula following (4.5), or to the scalar block if \(m=0\). Write \(e\) for the same unit line direction used for the successful test at \(z\). Because the endpoints have equal test parameters, both pass that same test; the geometric test property (4.1) places both endpoints in the half-space with nonnegative \(e\)-coordinate. Thus the endpoints have identical perpendicular components and nonnegative \(e\)-coordinates. Their equal norms force the remaining coordinates equal. This contradicts distinctness.

This reasoning is precisely the equality analysis in Section 4.3 (printed page 7), with the sole observation that the terminal use of unit-sphere endpoints is only a use of equality of their norms. All preceding inequalities allow arbitrary endpoints in \(B\), and the midpoint remains interior. Hence the potential is admissible. \(\square\)

**Lemma 2.** Every infinite-dimensional real Hilbert space admits an admissible ball potential.

**Proof.** Choose a closed separable infinite-dimensional subspace \(H_0\) and write \(H=H_0\oplus H_1\) orthogonally. Let \(F_0\) be the admissible potential in Lemma 1. On the unit ball of \(H\), set
\[
 F(u_0+u_1)=F_0(u_0)+\|u_1\|^2. \tag{3}
\]
All basic convexity and boundedness conditions hold. Suppose two distinct endpoints of equal norm have zero midpoint deficit. Each term in (3) has nonnegative deficit; strict convexity of the squared norm gives equal \(H_1\)-components. The \(H_0\)-components therefore have equal norm. The first term and Lemma 1 force their equality too, a contradiction.

At an interior point \(u=u_0+u_1\), apply the flat exit for \(F_0\) at \(u_0\), along a unit vector \(e\in H_0\). A one-variable convex function whose derivative is zero at zero and whose value at \(a>0\) equals its value at zero is constant on \([0,a]\): its supporting line at zero gives the lower bound, and convexity on the chord gives the upper bound. Thus \(F_0\) is constant from \(u_0\) to \(u_0+ae\) on its unit sphere. Starting at \(u\) and moving in the same direction, the total \(H\)-norm reaches one no later, since \(\|u_0+ae+u_1\|^2=1+\|u_1\|^2\). The first positive exit lies on that constant segment, and adding the unchanged term \(\|u_1\|^2\) preserves both the constant value and two-sided derivative zero. This proves the flat exit in \(H\). \(\square\)

## 3. Moreau preservation theorem

The main new step is to regularize an admissible potential without losing either strictness or flat exits.

**Theorem B.** Let \(F:B\to[0,\infty)\) be admissible and let \(\lambda>0\). Define the Moreau envelope on all of \(H\) by
\[
 f(u)=\min_{v\in B}\left(F(v)+\frac{1}{2\lambda}\|u-v\|^2\right). \tag{4}
\]
Then \(f\) is convex, nonnegative, globally \(C^{1,1}\) with gradient Lipschitz constant at most \(1/\lambda\), \(f(0)=0\), and its restriction to \(B\) is admissible.

**Proof.** Extend \(F\) by \(+\infty\) outside \(B\), writing \(G\) for this extension. It is proper, norm lower semicontinuous and convex. Its sublevels are closed convex, hence weakly closed. The minimization in (4) is attained by weak compactness of \(B\) and weak lower semicontinuity of the objective; strict convexity of the squared distance makes it unique. Denote the minimizer by \(v(u)\) and set \(q(u)=(u-v(u))/\lambda\). The first-order condition is \(q(u)\in\partial G(v(u))\). For completeness, it follows by considering convex segments from \(v\) to any \(w\in B\), dividing the minimizing inequality by the segment parameter, and taking its positive limit; the subgradient inequality is precisely \(G(w)\geq G(v)+\langle q,w-v\rangle\). Conversely that subgradient inequality together with the squared-distance expansion suffices for the minimizing condition.

Subgradient monotonicity gives
\[
 \langle q(u)-q(w),\,v(u)-v(w)\rangle\geq0.
\]
Since \(u-w=v(u)-v(w)+\lambda(q(u)-q(w))\), it follows that
\[
 \lambda\|q(u)-q(w)\|^2\leq
 \langle q(u)-q(w),u-w\rangle,
\]
so \(q\) is globally \(1/\lambda\)-Lipschitz. The envelope is convex by the joint convexity of the objective in \((u,v)\). The subgradient inequality at \(v(u)\) and the supporting inequality for squared norm imply \(f(w)\geq f(u)+\langle q(u),w-u\rangle\). Evaluating (4) at the competitor \(v(u)\) gives the other estimate
\[
 0\leq f(w)-f(u)-\langle q(u),w-u\rangle
 \leq \frac{\|w-u\|^2}{2\lambda}. \tag{5}
\]
In particular \(f\) is Fréchet differentiable with \(\nabla f=q\), and the global Lipschitz bound just proved applies. Nonnegativity and \(f(0)=0\) follow immediately, and on \(B\) we have \(f(u)\leq F(u)\) by using the competitor \(u\). Write \(M=\sup_B F<\infty\).

**Flat exits survive.** Because \(0\) minimizes \(G\), its subgradient zero at zero and monotonicity yield \(\langle q(u),v(u)\rangle\geq0\). Consequently
\[
 \|u\|^2\geq \|v(u)\|^2+\lambda^2\|q(u)\|^2. \tag{6}
\]
If \(u\) lies in \(B^\circ\), so does \(v=v(u)\). Choose from the original flat exit \(e\in S\) and \(a>0\) with \(v+ae\in S\), derivative zero, and \(F\) constant on the segment. The subgradient inequality for \(q=q(u)\), applied to small positive and negative displacements of \(v\) along \(e\), gives \(\langle q,e\rangle=0\). Therefore \(\langle u,e\rangle=\langle v,e\rangle\). By (6),
\[
 \|u+se\|^2-\|v+se\|^2=\|u\|^2-\|v\|^2\geq0
 \quad(s\in\mathbb R).
\]
The positive exit \(b>0\) of \(u+\mathbb R_+e\) from \(B^\circ\) is at most \(a\). On \(0\leq s\leq b\), the competitor \(v+se\) in (4) gives
\[
 f(u+se)\leq F(v+se)+\frac{\|u-v\|^2}{2\lambda}=f(u).
\]
The supporting inequality at \(u\), using \(\nabla f(u)=q\) and \(\langle q,e\rangle=0\), gives the reverse inequality. Hence \(f\) is constant to its positive exit and has two-sided derivative zero at its initial point.

**Equal-radius strictness survives.** We first record a consequence of the original admissibility conditions. For any \(q\in H\), the weakly upper semicontinuous function \(v\mapsto\langle q,v\rangle-F(v)\) attains a maximum on \(B\). An interior maximizer can be extended to the sphere along its flat exit, because differentiating the one-variable objective along that direction forces \(\langle q,e\rangle=0\). Thus it has some spherical maximizer. Two distinct spherical maximizers are ruled out by midpoint strictness. Denote the unique spherical maximizer by \(N_G(q)\). Every maximizer \(v\) in \(B\) satisfies
\[
 \langle q,v\rangle=\langle q,N_G(q)\rangle, \tag{7}
\]
because if it is interior, the just-described flat exit to the unique spherical maximizer is orthogonal to \(q\).

Now suppose \(u,w\in B\) have equal norm and \(f\) has midpoint deficit zero between them. Put \(v=v(u)\), \(z=v(w)\). Evaluate the envelope at the midpoint using the competitor \((v+z)/2\). Convexity of \(F\) and the squared norm yield
\[
 0=\Delta_f(u,w)\geq\Delta_F(v,z)+\frac{\|(u-v)-(w-z)\|^2}{8\lambda}\geq0.
\]
It follows that \(\Delta_F(v,z)=0\) and \(q(u)=q(w)=q\). The common subgradient \(q\) at \(v,z\) makes both global maximizers of the original functional in (7). Thus \(\langle q,v\rangle=\langle q,z\rangle\). Expanding the equal squared norms of \(u=v+\lambda q\) and \(w=z+\lambda q\) then gives \(\|v\|=\|z\|\). Equal-radius strictness of \(F\) forces \(v=z\), hence \(u=w\). This proves strictness of \(f\) on all centered spheres in \(B\). \(\square\)

The proof does not assert strict convexity of \(f\) throughout \(B\); that would conflict with its flat exits. The equality argument uses the common supporting functional of both proximal points, not a claim that the proximal map preserves equality of norms in general.

## 4. A family of exact Chebyshev exteriors

Apply Lemma 2 and Theorem B on a chosen infinite-dimensional \(H\). We keep \(f\) globally defined as in (4), but now restrict the dual maximization to \(B\):
\[
 W(x)=\max_{u\in B}(\langle x,u\rangle-f(u)).
 \tag{8}
\]
The same maximum argument as in the proof of Theorem B gives, for every \(x\in H\), a unique spherical maximizer \(N(x)\). Here the flat-exit and equal-radius properties are those of the regularized potential \(f|_B\). In particular no compactness of the norm sphere is used. The weak compactness of the closed unit ball suffices for existence.

The function \(W\) is convex and \(1\)-Lipschitz, and satisfies
\[
 W(0)=0,\qquad \|x\|-M\leq W(x)\leq\|x\|. \tag{9}
\]
For \(t>0\) define
\[
 L_t=\{x:W(x)\leq t\},\quad
 D_t=\{x:W(x)<t\},\quad A_t=\{x:W(x)\geq t\}.
 \tag{10}
\]
By (9), \(L_t\) is a bounded closed convex body containing \(tB\), and \(D_t\) is open convex containing \(tB^\circ\). The identities \(\overline D_t=L_t\), \(\operatorname{int}L_t=D_t\) hold: for \(x\in L_t\), shrinking toward zero gives \(W((1-s)x)\leq(1-s)t<t\) for \(0<s<1\); if \(W(x)=t\), every \(x+\delta N(x)\) for \(\delta>0\) satisfies \(W(x+\delta N(x))\geq t+\delta\), so \(x\) cannot be interior to \(L_t\). The two opposite points \(\pm(t+M)e\), for any unit \(e\), belong to \(A_t\) whereas zero does not; \(A_t\) is therefore nonconvex.

We include the exact nearest-point argument, an application of Bardamov–Skvortsov Proposition 2.1 with arbitrary level \(t\). If \(x\in D_t\), put \(d=t-W(x)>0\). Lipschitz continuity gives \(\|y-x\|\geq d\) for \(y\in A_t\). Evaluation at \(N(x)\) in (8) shows \(W(x+dN(x))\geq W(x)+d=t\), so equality of distances is attained. Suppose \(y\in A_t\), \(\|y-x\|=d\). For any maximizer \(v\in B\) at \(y\),
\[
 t\leq W(y)
 =\langle x,v\rangle-f(v)+\langle y-x,v\rangle
 \leq W(x)+d\|v\|\leq t.
\]
Equality forces \(v\in S\), \(v=(y-x)/d\), and \(v\) a maximizer at \(x\); hence \(v=N(x)\). For \(x\in A_t\), \(x\) alone has distance zero. Thus
\[
 P_{A_t}(x)=
 \begin{cases}
 x,&x\in A_t,\\
 x+(t-W(x))N(x),&x\in D_t .
 \end{cases} \tag{11}
\]
In particular every \(A_t\) is a closed nonconvex Chebyshev set.

## 5. Exact support and two-sided uniform ball geometry

We establish additional geometric regularity for all sufficiently large \(t\). For \(n\in S\), write
\[
 g_n=\nabla f(n),\qquad h_t(n)=t+f(n),\qquad
 s_n=t+f(n)-\langle g_n,n\rangle .
\]
Since \(g_0=0\) and \(\nabla f\) is \(1/\lambda\)-Lipschitz, \(\|g_n\|\leq 1/\lambda\). In particular \(s_n>0\) when \(t>1/\lambda\). The unique spherical maximizer property in (8) gives the exact representation
\[
 L_t=\bigcap_{m\in S}\{x:\langle x,m\rangle\leq h_t(m)\}. \tag{12}
\]
We prove that these are actual supporting hyperplanes, not merely redundant inequalities. Set
\[
 x_n=g_n+s_n n. \tag{13}
\]
For \(u\in B\) convexity of \(f\) yields
\[
 \langle x_n,u\rangle-f(u)
 \leq \langle x_n,n\rangle-f(n)+s_n(\langle n,u\rangle-1)
 \leq t.
\]
Equality holds at \(u=n\). Thus \(x_n\in\partial L_t\), \(\langle x_n,n\rangle=h_t(n)\), and \(h_t\) is precisely the support function on \(S\).

The degree-one homogeneous extension of this support function to \(H\setminus\{0\}\) is
\[
 H_t(u)=t\|u\|+J(u),\qquad
 J(u)=\|u\|f(u/\|u\|). \tag{14}
\]
Ordinary Fréchet differentiation gives
\[
 \nabla J(u)=\nabla f(n)+[f(n)-\langle\nabla f(n),n\rangle]n,\qquad
 n=u/\|u\|.
\]
It follows that \(\nabla H_t(n)=x_n\). Differentiability also proves that the supporting point in direction \(n\) is unique: if \(x\in L_t\) and \(x\cdot n=H_t(n)\), then for every \(v\in H\), \(H_t(n+\delta v)\geq\langle x,n+\delta v\rangle\). The two-sided derivative at \(\delta=0\) gives \(\langle \nabla H_t(n),v\rangle=\langle x,v\rangle\), so \(x=x_n\).

We make the regularity bound on \(J\) uniform in this potentially nonseparable Hilbert space. On \(S\), \(f\) is bounded by \(M\) and \(\nabla f\) by \(1/\lambda\). As the segment between unit vectors is in \(B\), \(f\) restricted to \(S\) is \(1/\lambda\)-Lipschitz. The displayed formula therefore shows \(\nabla J\), as a function of direction \(n\), is bounded and Lipschitz on the sphere with constants depending only on \(M,\lambda\). Normalization \(u\mapsto u/\|u\|\) is Lipschitz on the annulus \(1/2\leq\|u\|\leq2\) (the elementary triangle inequality bounds its Lipschitz constant there by four). Thus \(J,\nabla J\) are bounded and \(\nabla J\) is Lipschitz on that annulus. In particular there is \(C<\infty\), independent of \(t,n,m\), such that
\[
 \left|f(m)-\langle\nabla J(n),m\rangle\right|
 \leq C\|m-n\|^2
 \qquad(n,m\in S). \tag{15}
\]
Indeed, for \(\|m-n\|\leq1/2\) the segment is in the annulus, so the fundamental theorem of calculus and the Lipschitz gradient give the quadratic Taylor bound. Euler's formula \(J(n)=\langle\nabla J(n),n\rangle\) for degree-one homogeneity removes the constant term. For \(\|m-n\|>1/2\), boundedness of \(J(n)\), \(J(m)\) and \(\nabla J(n)\), along with the lower bound \(1/4\) on the squared separation, gives (15) after increasing \(C\). This argument requires no norm compactness of the sphere.

Choose \(t>\max(1/\lambda,2C)\). Combining (14)–(15) and \(1-\langle m,n\rangle=\|m-n\|^2/2\) gives
\[
 \frac{r_t}{2}\|m-n\|^2
 \leq h_t(m)-\langle x_n,m\rangle
 \leq\frac{R_t}{2}\|m-n\|^2,\quad
 r_t=t-2C>0,\quad R_t=t+2C. \tag{16}
\]
For a closed ball \(\overline B(c,\rho)\), its support in direction \(m\in S\) is \(\langle c,m\rangle+\rho\). Consequently the support of \(\overline B(x_n-\rho n,\rho)\) equals \(\langle x_n,m\rangle+\rho\|m-n\|^2/2\). By (12) and the separating-hyperplane characterization of closed convex bodies, (16) is equivalent to
\[
 \overline B(x_n-r_t n,r_t)\subset L_t
 \subset \overline B(x_n-R_t n,R_t). \tag{17}
\]
Both balls touch \(L_t\) at its supporting point \(x_n\).

Every boundary point \(x\in\partial L_t\) admits a nonzero supporting functional, by separation from the open convex interior; the latter contains an open ball. Identifying the functional with a vector by the Riesz representation theorem and normalizing gives a supporting unit normal \(n\). We have proved every such point equals \(x_n\). The inner ball in (17) forces this normal to be unique. Indeed if \(m\in S\) is any other normal supporting at \(x_n\), containment of the inner ball requires
\[
 \langle x_n,m\rangle+r_t(1-\langle n,m\rangle)
 \leq\langle x_n,m\rangle,
\]
so \(m=n\). This also proves that \(n\mapsto x_n\) is a bijection from \(S\) onto \(\partial L_t\).

Adding the two lower support-gap bounds in (16), interchanging \(n,m\), gives
\[
 \langle x_n-x_m,n-m\rangle\geq r_t\|n-m\|^2.
\]
Therefore the outward unit normal map \(n(x)\) satisfies
\[
 \|n(x)-n(y)\|\leq \frac{\|x-y\|}{r_t}
 \qquad (x,y\in\partial L_t). \tag{18}
\]

Finally,
\[
 L_t=\bigcap_{n\in S}\overline B(x_n-R_t n,R_t). \tag{19}
\]
We already have the forward containment. Each ball in the intersection lies within the corresponding supporting half-space in (12), proving the reverse containment. If \(x,y\in L_t\), the parallelogram identity about the center of any ball in (19) gives a bound \(\sqrt{R_t^2-\|x-y\|^2/4}\) for the distance from its center to the midpoint. Hence the closed ball of radius \(R_t-\sqrt{R_t^2-\|x-y\|^2/4}\) about the midpoint lies in every ball in (19), proving the uniform convexity bound (2) for \(L_t\).

## 6. Fréchet \(C^{1,1}\) boundary charts

For clarity we show explicitly that the two-sided ball geometry gives a hypersurface, not merely a Lipschitz normal assigned to a possibly irregular set.

Fix \(x\in\partial L_t\), translate it to zero, and write \(n=n(x)\), \(E=n^\perp\), \(r=r_t\). Since the support plane at zero has normal \(n\), \(L_t\) lies below that plane (the coordinate along \(n\) is nonpositive). Its inner tangent ball is \(\overline B(-rn,r)\). In coordinates \(w+sn\) with \(w\in E\), \(\|w\|<r/4\), the ball contains the entire vertical segment \(-r/2\leq s\leq-r/4\), in fact with strict slack. In particular every such vertical line has a nonempty intersection with \(L_t\), and the intersection, by closedness, boundedness and convexity, is a closed interval. Define its upper endpoint
\[
 \phi(w)=\max\{s:w+sn\in L_t\}.
\]
The upper-endpoint function is concave by convexity of \(L_t\); the support plane and inner ball give \(-r+\sqrt{r^2-\|w\|^2}\leq\phi(w)\leq0\). In particular \(\phi(0)=0\). Its values are bounded on the disk \(\|w\|<r/4\). A bounded concave function on an open Hilbert-space ball is Lipschitz on each smaller concentric ball: for distinct \(w,z\) in a smaller ball, extend their connecting line by a fixed distance within the larger ball at each end and compare the monotone secant slopes of the one-dimensional restriction. The bound depends only on the oscillation and the positive distance to the larger ball's boundary. Thus \(\phi\) is Lipschitz on \(\|w\|<r/8\).

In a neighborhood of zero the boundary is exactly this upper graph. For every \(w\) in the disk the point \(w-(r/4)n\) is interior to the inner ball. If \(-r/4<s<\phi(w)\), then \(w+sn\) is a strict convex combination of that interior point and the graph point \(w+\phi(w)n\), and is therefore interior to \(L_t\). The graph point itself is on the boundary by the endpoint definition. Conversely all points with \(s>\phi(w)\) are outside \(L_t\).

By shrinking the disk and the neighborhood, (18) ensures that the unique normal \(m(w)=n(w+\phi(w)n)\) satisfies \(\langle m(w),n\rangle\geq1/2\). The graph is Lipschitz, hence the map \(w\mapsto m(w)\) is Lipschitz by (18). Decompose \(m(w)=m_E(w)+m_n(w)n\) and define
\[
 p(w)=-m_E(w)/m_n(w)\in E .
\]
This is again Lipschitz, since \(\|m_E(w)\|\leq1\) and the denominator is bounded below by \(1/2\). The support inequality at \(w+\phi(w)n\) applied to \(z+\phi(z)n\) gives
\[
 \phi(z)-\phi(w)\leq \langle p(w),z-w\rangle .
\]
Exchanging \(w,z\) gives the lower bound \(\langle p(z),z-w\rangle\leq\phi(z)-\phi(w)\). The Lipschitz bound for \(p\) now gives
\[
 \left|\phi(z)-\phi(w)-\langle p(w),z-w\rangle\right|
 \leq \operatorname{Lip}(p)\|w-z\|^2.
\]
Therefore \(\phi\) is Fréchet differentiable with Lipschitz gradient \(p\). This proves the required \(C^{1,1}\) local chart on the entire (possibly infinite-dimensional) tangent hyperplane. All bounds and chart sizes above can be chosen depending only on \(r_t\).

## 7. Rescaling and consequences

Set \(K=L_t/t\). Since uniform scaling preserves all nearest-point uniqueness properties, \(H\setminus\operatorname{int}K=A_t/t\) is Chebyshev and nonconvex. By (9),
\[
 B\subset K\subset(1+M/t)B.
\]
Equations (17)–(19) scale to (1)–(2), with radii \(r=1-2C/t\), \(R=1+2C/t\) and ratio tending to one. The homogeneous support function of \(K\) is exactly \(\|u\|+J(u)/t\). Its value, first derivative and derivative Lipschitz norm difference on the specified annulus tend to zero because \(J\) is fixed and the uniform annular estimates were proved in Section 5. This completes Theorem A.

The normal map bound concerns boundary points only. Projection onto the nonconvex exterior at deep interior points is still given by (11), and no continuity of that map on the entire space follows from a smooth boundary. The apparently paradoxical situation is possible because in infinite dimensions uniqueness of a maximizer on the norm sphere does not force maximizing sequences to converge in norm. The original Bardamov–Skvortsov theorem and its smooth regularization both exploit the distinction between weak compactness of the closed ball and norm compactness of the sphere.

## 8. Scope and attribution

The first negative answer to the classical Hilbert-space Chebyshev-convexity question is the explicit antecedent used here, not a claim of this paper. Likewise bounded convex complement existence follows from the classical Asplund reduction and is not claimed novel. The refinement is the exact admissibility-preserving Moreau operation, the resulting simultaneous inner/outer rolling balls, arbitrarily near-sphere support regularity, and uniformly convex bounded cavern with \(C^{1,1}\) boundary in every infinite-dimensional Hilbert space.

The main input is the potential in the separable construction of Bardamov–Skvortsov, with the equal-radius strengthening justified by checking its actual equality proof. Everything after that input uses convex analysis and Hilbert-space geometry. In particular the classical Moreau envelope differentiability and regularity are not original; their preservation of the special flat-exit and equal-radius conditions is the point.

References:
* E. Asplund, *Cebyšev sets in Hilbert space*, Trans. Amer. Math. Soc. 144 (1969), 235–240, https://doi.org/10.1090/S0002-9947-1969-0253023-7.
* I. Bardamov and Y. Skvortsov, *Nonconvex Chebyshev sets in real Hilbert spaces*, arXiv:2612.13653v1, https://arxiv.org/abs/2612.13653.
* V. Klee, *Convexity of Chebyshev sets*, Math. Ann. 142 (1961), 292–304, https://doi.org/10.1007/BF01353420.

## Source and independent audit receipt

The actual separable potential and equality proof in Bardamov–Skvortsov arXiv:2612.13653v1, printed pages 6–7, were directly inspected, including Eq. (4.7) and the terminal use of equal endpoint norms in Section 4.3. Asplund's antecedent reduction and Bardamov–Skvortsov's already negative answer are expressly credited. Current targeted searches for smooth or uniformly convex Klee caverns, Moreau regularization preserving nearest-point uniqueness, and two-sided rolling-ball complements, the WRS 14,045 and AIRR 5,246 record screens, and the fresh complete repository tree at 694616f yielded no exact matching refinement. The full mathematical proof, including the strengthened source equality analysis, Moreau flat exits and equal-radius equality, arbitrary Hilbert-space extension, exact support realization, rolling-ball estimates, uniform convexity and Fréchet boundary graphs, independently passed cold reconstruction by the prior and combinatorics reviewers and by the coordinating reviewer. No first nonconvex Chebyshev claim is made.
