# Rank-three proof for triples on nine dimensions

Independent review of the non-lifting argument, including the version in ellipsoid.tex. I found no gap in this argument. No generic smoothness of the spectral surface or the two-code variety is needed here. The simple top eigenvalue hypothesis can even be omitted from this part.

## Corank and two-plane geometry

Let $P$ be a two-code and $W=(\mathcal V P)^\perp$. Its dimension is $7-\operatorname{rank}B\ge1$ with $B=[B_1\ B_2\ B_3]:\mathbb C^6\to\mathbb C^7$ in the manuscript's coordinates. Under absence of a three-code, $a(P)$ cannot be a pure-state expectation in $W$. A mixed-state witness projects to a compact closed condition on $P$, even if the rank jumps. In detail, the equations for a positive trace-one witness $\rho$ include $\rho A_j P=0$ for $j=0,1,2,3$, and $\operatorname{Tr}(\rho A_j)=a_j(P)$ for $j=1,2,3$.

The only possible mixed witness has $\dim W=2$ and full rank on $W$. The convexity theorem handles dimension at least three, and dimension one is immediate. Any noninjective affine map of the two-state Bloch ball to $\mathbb R^3$ has each image point already attained on the boundary by moving parallel to a nonzero kernel vector. Hence a mixed witness without a pure one forces affine invertibility and an interior image point, persistently so on the rank-five locus. In particular $H_j=(A_j-a_j(P)I)|_W^{\rm comp}$ are real independent, and every nonzero real combination is indefinite and invertible. Indeed its weighted trace against the positive definite witness is zero.

## Rank-two kernel vectors at the maximum

The kernel of $B$ is exactly one complex line, with generator $l=(l_1,l_2,l_3)$. If the $l_j$ span the full two-plane then the differential of the three **full** Hermitian compressions is onto. Any real Frobenius annihilator $K_j=K_j^*$ would give $\sum B_jK_j=0$, forcing $K_j=l_j c^*$ for a common $c$. A nonzero $c$ would have to span every nonzero $l_j$ by Hermiticity. Even without the span assumption, the traceless compression differential is onto because its annihilating matrices would have rank at most one and be traceless Hermitian.

I verified the rank-five normal differential by moving the complementary frame $U$ along $U'(0)=-X Y^* U$ for a horizontal variation $Y$. It gives $\sum H_j Y l_j$ on maps to $W$, with no conjugate-linear term. These same maps have zero full compression differential. The manuscript's proof of surjectivity by the two rank-two matrices is correct. An alternative direct proof uses the complex two-plane
$$
L=\{(g(l_1),g(l_2),g(l_3)):g\in(\mathbb C^2)^*\}\subset\mathbb C^3.
$$
Its real dimension four forces a nonzero intersection with $\mathbb R^3$. Take $g$ giving such a real $c$. On maps $Y=v g$ the differential is $(\sum c_j H_j)v$, onto by invertibility.

Thus the Schur-complement rank condition and the full Hermitian compressions together are a submersion. One can vary the first scalar while preserving the two others, the two-code equations and rank five exactly. Exceptionality persists by the preceding openness. At a maximum over the compact exceptional set this is impossible. Hence there is a rank-one kernel vector $l_j=c_j v$, and $Xv$ gives a spectral line in an exceptional plane by taking $c_0=-\sum c_j a_j(P)$.

## No regularity assumption on the determinant surface

The nonconstant homogeneous polynomial $\det(c_0I+\sum c_jA_j)$ has degree nine and is nonzero at $[1:0:0:0]$. Its complex projective zero locus is nonempty and connected. Irreducible projective components are connected in the complex topology and any two hypersurface components in $\mathbb{CP}^3$ intersect. The spectral incidence over it is compact with connected projective kernel fibers, so the incidence is connected. A disjoint clopen partition would give such a partition of the base by closed images, impossible since each connected fiber meets only one piece. No simple-kernel hypothesis is required.

At any spectral $x$ in an exceptional code $P=x\oplus y$, the equality $\dim \mathcal V P=7$ forces $\dim \mathcal V x=3$, $\dim \mathcal V y=4$ and $\mathcal V x\cap\mathcal V y=0$. Consequently the four projected vectors $\Pi_{V_x}A_jy$ are independent, and the differential of the line-expectation map on $\mathbb P(V_x)$ at $y$ is onto. Locally extend the orthogonal complement of three independent images of $x$ to ordinary nearby lines, even away from the spectral set. This smooth rank-six family agrees with $V_x$ on the spectral locus. The ordinary implicit function theorem for $y$ now gives a local solution on that locus, with the new code preserving dimension seven of its image by open independence and the upper bound $3+4$. This argument is valid at singularities. The exceptional incidences are therefore open and closed. A top eigenline is spectral but cannot be in any exceptional code, since its first scalar is maximal and forces $H_1\le0$, contradicting indefiniteness. This final argument works for a repeated extreme eigenvalue as well.

## Separator and cohomology checks

The separation directions are locally persistent by the closed incidence of $x\subset V_P$. A convex partition of unity combination over the code space retains strict positivity against each $a(x)-a(P)$, so normalization is legitimate despite rank jumps. Over the top-eigenline family the separator is homotopic to the base parameter. Indeed it has strictly positive dot product with $a(x(t))-a(P)$ while $t$ has nonnegative dot product, ruling out antipodal directions.

At a positive rank-two stationary point in ambient dimension nine, Liu's orthogonal quaternionic complement has real dimension at least $4(9-2)-4(3-1)=20$. If the real negative index were at most four, remove its quaternionic span of dimension at most sixteen. The remaining quaternionic line is orthogonal to the negative space, contradicting the negative mean second variation on that line. The resulting lower bound five gives the necessary degree-two isomorphism and degree-four injection by the same relative Morse argument. Reduction modulo two is sufficient because the Grassmannian generator has nonzero square, for example by restriction to the projective plane obtained by fixing one line in a four-space and varying the other line in its orthogonal three-space.

One can guarantee the simple largest eigenline smoothly over all $t\in S^2$ for a generic triple by the repeated-eigenvalue strata of Hermitian matrices. A multiplicity pattern $(m_i)$ has real codimension $\sum_i(m_i^2-1)$ by unitary orbit dimensions, at least three for repetition. Evaluation $(A,t)\mapsto\sum t_j A_j$ is a submersion in the tuple variables, so the bad projected incidence has smaller real dimension than tuple space. To ensure $\dim\mathcal V x(t)=3$ everywhere, exclude lines with $\dim\mathcal V x\le2$. For fixed $x$, the three projected images in $x^\perp$ are arbitrary complex columns. Rank at most one in $8\times3$ costs 28 real dimensions, exceeding $\dim_{\mathbb R}\mathbb{CP}^8=16$. The resulting eigenline and six-space bundles are semialgebraic by their defining equations and largest-eigenvalue inequality.

## Alternative family argument

The finite Borel quotient in lift-audit.md admits another proof of the degree-five injection. On the total compact bundle with projective fibers $\mathbb{CP}^5\times\mathbb{CP}^5$, conjugate one coordinate and set
$$
 F(x,y)=\frac{\sum_{j=0}^3 |y^* A_j x|^2}{\|x\|^2\|y\|^2}.
$$
This descends under swap, including after the free simultaneous antipodal action on an auxiliary $S^3$. Off its zero set the vertical complex Hessian of $\log F$ is, up to a common positive factor, the pullback of the Fubini–Study form under the projective map of the four bilinear sections, minus the sum of the two source Fubini–Study forms. The first term has complex rank at most three. At a critical point the real Hessian of $F$ thus has negative index at least seven, since on the complex kernel of dimension at least seven the sum on each real vector and its complex rotation is strictly negative. If fewer negative directions existed, their real orthogonality constraints and those of their rotations would leave a complex line. This pointwise argument does not need the complex structures to descend through swap. The relative Morse proof now gives the required injection in degree five. The Stiefel–Whitney cup-product step then proceeds as in lift-audit.md. This avoids any fibration assumption on potentially singular zero sets.
