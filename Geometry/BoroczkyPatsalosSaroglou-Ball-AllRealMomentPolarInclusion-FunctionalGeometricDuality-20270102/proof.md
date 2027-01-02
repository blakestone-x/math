# All positive moments in Ball's Santaló-type inequality: a polar comparison of moment bodies

**Proof and independent audit packet (2027-01-02).** This is an extension of the recent Yao–Yao proof by Böröczky, Patsalos and Saroglou, not a claim to the original solution of Ball's 1986 second-moment conjecture. It concerns *directional* moment-body polarity and does not assert the full higher joint-moment or finite-radius Funk conjectures.

## 1. Statements and normalization

Write \(B=B_2^n\), and for \(0<p<\infty\) set \(b_{n,p}=\int_B |x_1|^p\,dx\). If a nonnegative Borel function \(f\) on \(\mathbb R^n\) has positive finite integral and finite \(p\)-th absolute moment, and \(c>0\), put
\[
 N_{f,p;c}(u)=\left(\frac{\int_{\mathbb R^n}|\langle u,x\rangle|^p f(x)\,dx}{c}\right)^{1/p},\qquad
 Z_{f,p;c}=\{u:N_{f,p;c}(u)\le1\}.
 \tag{1}
\]
The function \(N\) is continuous, positive away from zero, even and positively homogeneous of degree one. Indeed every hyperplane is Lebesgue null, and dominated convergence on the unit sphere applies. The set \(Z\) is a centrally symmetric compact star body with nonempty interior. For \(p\ge1\), Minkowski's integral inequality makes \(N\) a norm, so \(Z\) is convex and its polar \(Z^\circ\) has support function \(N\). Thus \(Z^\circ\) is the unnormalized \(L_p\) moment body with the displayed normalization (not the probability-normalized centroid body).

**Theorem A (geometric moment polarity).** Let \(K,L\) be convex bodies with \(0\) in their interiors, \(K=-K\), and \(L\subseteq K^\circ\). For every real \(p>0\), with \(Z_K=Z_{\mathbf1_K,p;b_{n,p}}\) and similarly for \(L\),
\[
                    Z_L^\circ\ \subseteq\ Z_K .
 \tag{2}
\]
If \(p\ge1\), equivalently, for the moment bodies \(M_p K=Z_K^\circ\), \(M_p L=Z_L^\circ\),
\[
                    M_pK\subseteq(M_pL)^\circ .
 \tag{3}
\]
The constants are sharp. For any \(p>0\) there is contact of the two boundaries in (2) if and only if \(K\) is an origin-centered ellipsoid and \(L=K^\circ\); in that case the sets coincide. In particular (3) is strict in every nonzero support direction unless both bodies are reciprocal ellipsoids. Specializing \(L=K^\circ\) gives a polar comparison for every positive moment of any symmetric convex body. There is no symmetry assumption on \(L\) beyond its stated inclusion.

**Theorem B (functional version).** Let \(f,g\) be nonnegative Borel functions of positive finite integral on \(\mathbb R^n\), with finite absolute moments of some real order \(p>0\). Suppose \(f\) is even. Let \(\rho:[0,\infty)\to[0,\infty)\) be measurable, with
\[
 0<c_{n,p,\rho}=\int_{\mathbb R^n}|x_1|^p\rho(|x|^2)\,dx<\infty .
\]
Assume
\[
                f(x)g(y)\le \rho(\langle x,y\rangle)^2
                \quad\text{if }\langle x,y\rangle>0 .
 \tag{4}
\]
Then
\[
     Z_{g,p;c_{n,p,\rho}}^\circ\subseteq Z_{f,p;c_{n,p,\rho}}.
 \tag{5}
\]
For \(p\ge1\) the equivalent moment-body inclusion is as in (3). In particular, for the Gaussian target \(\rho(s)=e^{-s/2}\), if \(f,g\) are in addition positive and continuous and (4) holds, contact occurs if and only if
\[
 f(x)=a\,e^{-x^{\mathsf T}Ax/2},\qquad
 g(y)=a^{-1}e^{-y^{\mathsf T}A^{-1}y/2}
 \tag{6}
\]
for some \(a>0\) and some real symmetric positive definite matrix \(A\). Every such pair is admissible and gives equality of the bodies. For instance, \(f=e^{-\phi}\), \(g=e^{-\phi^*}\) for an even convex function \(\phi\) is admissible whenever these functions satisfy the moment assumptions; the equality assertion here is for the positive continuous case. The inclusion itself requires neither continuity nor log-concavity.

The \(p=0\) version of the underlying integral argument gives the familiar (unweighted) functional Santaló inequality, provided the radial target has finite positive integral. We will also prove its equality conclusion for the two particular targets in Theorems A and B, by an induction used for the equality proof at every positive \(p\). The \(p=0\) assertion is not a new moment-body inclusion.

## 2. Exact sources and prior distinctions

Our key imported result is the Lehec Yao–Yao equipartition theorem in the even-measure form stated as Theorem C of K. J. Böröczky, K. Patsalos and C. Saroglou, *On Ball's conjectured Santaló type inequality*, arXiv:2602.20325v1, February 23, 2026:
https://arxiv.org/html/2602.20325v1 (Section 3).
Their latest arXiv:2602.20325v3, https://arxiv.org/html/2602.20325v3, was also directly checked for the same second-moment scope and Corollary 1.4. Their Theorem 1.2 proves Ball's original joint second-moment conjecture for symmetric convex bodies; Theorem 1.3 proves the stronger directional estimate when one of the bodies is isotropic. Their Corollary 1.4 already proves the functional joint second-moment inequality for even functions and general radial targets, with equality. We explicitly credit all these results. The \(p=2\) geometric moment polarity (3) for \(L=K^\circ\) is equivalent to the directional formulation of their Theorem 1.3 after a linear normalization, as explained below. We adapt their exact Section 2 weighted logarithmic Prékopa–Leindler method and their Section 4 determinant-one shear. The new scope is the comparison of full polar moment bodies for every positive real moment, the directly formulated functional directional comparison, and a short equality proof by dimension reduction. We do not claim the Yao–Yao equipartition or the weighted orthant technique as new.

The classical \(L_p\) centroid and polar centroid inequalities by Lutwak, Yang and Zhang, and the general asymmetric \(L_p\) moment-body inequalities of Haberl and Schuster, compare volumes of moment bodies and volume products. Their normalization divides the integral in (1) by volume when defining the centroid body. The inclusion (3) is instead a pointwise dual constraint between the two moment bodies of a polar pair. The distinction is important: the first of these inequalities is not a prior claim of (3).

A recent nearby result is F. Marín Sola, *Inertial Santaló-type inequalities for \(\lambda\)-convex bodies*, arXiv:2612.26387v1, December 16, 2026, https://arxiv.org/abs/2612.26387. Its directional \(p\)-th moment theorem uses the difference-set constraint \(A-B\subseteq B_2^n\), with \(p\)-median centering, and obtains a second-moment matrix inequality for \(\lambda\)-duality. Our condition (4) is instead a multiplicative pairing constraint (ordinary polar or Legendre duality), and the conclusion allows a precisely dual direction rather than forcing the same direction.

For the equality case in Prékopa–Leindler we use Dubuc's classical theorem, quoted precisely as Theorem 2.1 in the actual BPS paper. No new PL equality result is claimed.

## 3. Weighted orthant estimate

Let \(p\ge0\), \(U,V:\mathbb R_+^n\to[0,\infty)\) measurable, and suppose \(U(x)V(y)\le\rho(x\cdot y)^2\) for \(x,y\) in the *open* positive orthant. Assume the two weighted integrals and the radial target integral are finite and positive. Write \(\alpha=(p+1,1,\ldots,1)\). In logarithmic coordinates \(x=e^s=(e^{s_1},\ldots,e^{s_n})\), put
\[
 F(s)=e^{\alpha\cdot s}U(e^s),\quad G(t)=e^{\alpha\cdot t}V(e^t),\quad
 H(w)=e^{\alpha\cdot w}\rho\!\left(\sum_i e^{2w_i}\right).
\]
Then \(H((s+t)/2)\ge\sqrt{F(s)G(t)}\) by (4) (in fact the argument uses the exact identity \(\sum_i e^{s_i+t_i}=e^s\cdot e^t\) and does not require monotonicity). The change of variables and Prékopa–Leindler give
\[
 \left(\int_{\mathbb R_+^n} x_1^p U(x)\,dx\right)
 \left(\int_{\mathbb R_+^n} y_1^p V(y)\,dy\right)
 \le 2^{-2n}c_{n,p,\rho}^2.
 \tag{7}
\]
The radial target symmetry supplies the exact factor \(2^{-n}\) in each integral. If one of the integrals on the left is zero the inequality is immediate. In our two equality cases \(H\) is log-concave in \(w\): for \(\rho=\mathbf1_{[0,1]}\) its support is the convex set \(\sum_i e^{2w_i}\le1\), and for \(\rho(s)=e^{-s/2}\), its logarithm is \(\alpha\cdot w-\tfrac12\sum_i e^{2w_i}\).

Suppose equality holds in (7), with positive integrals, in either case. Dubuc's theorem gives \(F(s)=a H(s-v)\), \(G(t)=a^{-1}H(t+v)\) a.e. for some \(a>0,v\in\mathbb R^n\). If \(D=\mathrm{diag}(e^{v_i})\) and \(d=a e^{-\alpha\cdot v}>0\), this means
\[
           U(x)=d\,\rho(|D^{-1}x|^2),\qquad
           V(y)=d^{-1}\rho(|Dy|^2)
 \tag{8}
\]
a.e. on the open positive orthant. For indicators the multiplicative constants must be one; the right sides are positive on sets of positive measure. This proves the weighted orthant inequality and the exact equality information needed later for all real \(p\ge0\).

## 4. Yao–Yao transfer and selection of a dual direction

We use the following precise content of Theorem C in the cited BPS source. For any even Borel measure on \(\mathbb R^n\) of positive finite mass assigning zero mass to every hyperplane, and any unit \(u\), there is an equipartition into \(2^n\) full-dimensional simplicial cones with common apex 0. It can be chosen based on \(F=u^\perp\): the cones are
\[
 B=C+\mathbb R_+v\quad\text{or}\quad B=C-\mathbb R_+v,
 \tag{9}
\]
where \(v\) is one common axis with \(u\cdot v>0\), and the \(C\)'s in each half are a Yao–Yao partition of \(F\). The dual cones
\(B^*=\{y:x\cdot y\ge0\text{ for all }x\in B\}\)
also form a partition, up to their null boundaries. For \(n=1\) this simply means the two rays. These are exact properties in their Section 3; the positive-density approximation permits even measures with compact support or arbitrary support, not only smooth measures.

Fix \(p\ge0\), a unit vector \(u\), and consider \(\mu(dx)=|\langle u,x\rangle|^p f(x)\,dx\), with weight 1 if \(p=0\). The hypotheses ensure this measure is even, finite, nonzero and hyperplane null. Choose (9) for \(\mu\), and normalize the axis to \(u\cdot v=1\). Rotate coordinates so \(u=e_1\). Let \(T\) fix \(F\) pointwise and take \(v\) to \(e_1\). Its determinant is 1 and \(T^\mathsf T e_1=e_1\), \(T^{-1}e_1=v\).

Transport \(f,g\) as the dual pair
\[
 \widetilde f(x)=f(T^{-1}x),\qquad
 \widetilde g(y)=g(T^{\mathsf T}y).
 \tag{10}
\]
These functions satisfy (4) since the pairing is preserved. The primal first-coordinate moment is unchanged; the dual first-coordinate moment becomes the original moment along \(v\):
\[
 A=\int |x_1|^p\widetilde f(x)\,dx=\int |\langle u,x\rangle|^pf(x)\,dx,\quad
 B'=\int |y_1|^p\widetilde g(y)\,dy=\int |\langle v,y\rangle|^p g(y)\,dy.
 \tag{11}
\]
The transported primal cones \(P=TB\) have the form \(C+\mathbb R_+e_1\) or \(C-\mathbb R_+e_1\), with each carrying primal weighted mass \(A/2^n\), while the transported dual cones are exactly \(P^*=T^{-\mathsf T}B^*\), still a partition.

For each such \(P\), choose a block-diagonal linear map \(S\) preserving \(F\) and taking the positive or negative axis of \(P\) to \(+e_1\). On \(F\) choose a linear isomorphism taking the simplicial cone \(C\) onto its coordinate positive orthant; it may be rescaled in one coordinate to have determinant of absolute value 1. Thus \(S(P)=\mathbb R_+^n\), \(|\det S|=1\), and the same absolute first coordinate is preserved by both \(S\) and \(S^{-\mathsf T}\). Also \(S^{-\mathsf T}P^*=(S P)^*=\mathbb R_+^n\). In dimension 1 use the sign map alone.

Apply (7) to \(U(x)=\widetilde f(S^{-1}x)\) and \(V(y)=\widetilde g(S^\mathsf T y)\) restricted to the positive orthant. This yields
\[
    \frac{A}{2^n}\int_{P^*}|y_1|^p\widetilde g(y)\,dy
    \ \le\ 2^{-2n}c_{n,p,\rho}^2.
\]
Sum over the \(2^n\) cones. Since the dual cones partition up to null sets, we find exactly
\[
 \boxed{\displaystyle
   \left(\int|\langle u,x\rangle|^p f(x)\,dx\right)
   \left(\int|\langle v,y\rangle|^p g(y)\,dy\right)\le c_{n,p,\rho}^2,
   \qquad u\cdot v=1 .}
 \tag{12}
\]
This uses one selected axis \(v\) for each \(u\), not a pointwise estimate for every pair with \(u\cdot v=1\). For \(p=0\) it is precisely the global mass inequality \( (\int f)(\int g)\le c_{n,0,\rho}^2\).

For \(p>0\) abbreviate \(N_f=N_{f,p;c_{n,p,\rho}}\), \(N_g\) similarly. For a unit \(u\), (12) gives \(N_f(u)N_g(v)\le1\) for one \(v\) with \(u\cdot v=1\). The vector \(v/N_g(v)\) lies in \(Z_g\), so
\[
                       N_f(u)\le \frac1{N_g(v)}\le h_{Z_g}(u).
 \tag{13}
\]
By positive homogeneity this holds for every \(u\). The gauge of \(Z_g^\circ\) equals \(h_{Z_g}\) even if \(Z_g\) is only a star body. Therefore (13) proves \(Z_g^\circ\subseteq Z_f\). For \(p\ge1\) both are convex, and taking polars gives the equivalent comparison \(Z_f^\circ\subseteq Z_g\). This establishes (5).

For \(f=\mathbf1_K,g=\mathbf1_L\), take \(\rho(s)=\mathbf1_{[0,1]}(s)\); condition (4) is exactly the required consequence of \(L\subset K^\circ\), and \(c=b_{n,p}\). This proves (2) and (3).

## 5. Equality by splitting off the equipartition axis

We now prove the equality classifications, including the \(p=0\) auxiliary mass case, together by induction on dimension. The argument is simpler than a gluing argument by changing the deeper bases of the Yao–Yao partitions.

First, if \(p>0\) and there is a common boundary point of \(Z_g^\circ\) and \(Z_f\), then there is a unit \(u\) in its ray with \(N_f(u)=h_{Z_g}(u)\): the radial functions are \(1/N_f(u)\) and \(1/h_{Z_g}(u)\). The two inequalities in (13) must then be equalities for the particular equipartition axis constructed above. Hence (12) is equality. If \(p=0\) and the global mass inequality is equality, any chosen adapted partition also gives equality in (12). In both situations every cone-wise inequality (7) used in the sum must be equality, since each has the same finite upper bound and their sum reaches the sum of the bounds. In particular the dual mass of each cone is positive.

Proceed first with the geometric target and write \(\widetilde K=TK,\widetilde L=T^{-\mathsf T}L\); these are convex bodies and \(\widetilde L\subseteq(\widetilde K)^\circ\). The equality description (8) and the block-diagonal form of \(S\) imply, on each cone \(P=C+\mathbb R_\pm e_1\), that \(\widetilde K\cap P=E_P\cap P\), where \(E_P\) is an origin-centered ellipsoid whose defining positive quadratic form has no first-coordinate-cross terms. Indeed the diagonal ellipsoid in (8) pulled back by \(S^{-1}\) has that property. Likewise \(\widetilde L\cap P^*=E_P^\circ\cap P^*\). The equalities initially hold a.e.; since both sides are closed convex sets with full-dimensional interior, and the interior of each such set is dense in it, equality a.e. gives equality as sets. In particular the formulas extend to the cone boundaries.

All upper cones \(P\) contain the same nonnegative \(e_1\) ray; thus the coefficient \(a>0\) of \(t^2\) in the quadratic forms of all their \(E_P\)'s is common, since the intersection of \(\widetilde K\) with this ray is fixed. Every lower cone has the same coefficient as well because \(\widetilde K\) is even. Put \(C_0=\widetilde K\cap F\) and \(D_0=\widetilde L\cap F\), and use their gauges within \(F\). Restriction to \(t=0\) determines the quadratic form in the remaining coordinates on each base cone. Since the upper and lower base cones separately cover \(F\), the equations on every cone give, globally,
\[
 p_{\widetilde K}(te_1+z)^2=a t^2+p_{C_0}(z)^2,\qquad
 p_{\widetilde L}(te_1+z)^2=a^{-1}t^2+p_{D_0}(z)^2.
 \tag{14}
\]
For the second formula note that the corresponding dual cones \(P^*\) are \(C^*+\mathbb R_\pm e_1\); the inverse ellipsoid has coefficient \(a^{-1}\) in the first coordinate. Their union covers the whole space. The section \(C_0\) is symmetric, \(D_0\subseteq C_0^\circ\) in \(F\), both are full-dimensional convex bodies in \(F\). The latter inclusion follows simply by restricting the original polarity condition to \(x,y\in F\).

Let \(n\ge2\) and put \(d=n-1\). Formula (14) and Fubini give
\[
 \int_{\widetilde K}|x_1|^p dx
  = |C_0|_d a^{-(p+1)/2}J_{n,p},\qquad
 \int_{\widetilde L}|y_1|^p dy
  = |D_0|_d a^{(p+1)/2}J_{n,p},
 \quad
 J_{n,p}=\int_{-1}^1|t|^p(1-t^2)^{d/2}dt .
 \tag{15}
\]
These follow because the section at height \(t\) is the corresponding base scaled by \(\sqrt{1-a t^2}\) or \(\sqrt{1-t^2/a}\). The ball moment equals \(b_{n,p}=\omega_d J_{n,p}\). Thus equality in (12) reduces to \(|C_0|_d|D_0|_d=\omega_d^2\). Apply the already established \(p=0\) equality result in dimension \(d\), or equivalently the classical symmetric Blaschke–Santaló equality theorem. It follows \(C_0\) is an origin-centered ellipsoid and \(D_0=C_0^\circ\). Formula (14) makes \(\widetilde K\) an origin-centered ellipsoid and \(\widetilde L=(\widetilde K)^\circ\), hence the same conclusion before the shear. In dimension 1 the two equality descriptions (8) are intervals on the two rays, reciprocal radii, and evenness of \(K\) gives a common radius. This supplies the base case for the induction and covers all \(p\ge0\).

Now take the Gaussian target and suppose \(f,g\) are positive continuous. The same equality on a cone \(P=C+\mathbb R_\pm e_1\) gives, by (8) and block-diagonality,
\[
 \widetilde f(t,z)=d_P e^{-(a_P t^2+Q_P(z))/2},\qquad
 \widetilde g(t,z)=d_P^{-1}e^{-(a_P^{-1}t^2+R_P(z))/2}
 \quad\text{on }P,\ P^*\text{ respectively},
 \tag{16}
\]
where \(a_P>0\), and \(Q_P,R_P\) are positive definite quadratic forms on \(F\), dual under its Euclidean pairing. The notation in (16) places the two functions on their respective cones, not on the same generic point. Continuity upgrades a.e. equality on the cone interiors to every point of the closed cones. In particular \(d_P=\widetilde f(0)=d\) is independent of \(P\). Evaluating on the common upper axis again makes \(a_P=a\) constant for all upper cones; evenness gives the same for the lower cones. Set \(F_0(z)=\widetilde f(0,z)\), \(G_0(z)=\widetilde g(0,z)\). Exactly as in (14), every cone and dual cone gives the global factorization
\[
            \widetilde f(t,z)=e^{-a t^2/2}F_0(z),\qquad
            \widetilde g(t,z)=e^{-t^2/(2a)}G_0(z).
 \tag{17}
\]
The functions \(F_0,G_0\) are positive continuous with finite positive integrals by Fubini and the original integrals, and \(F_0\) is even. They are an admissible dual pair for the same Gaussian target in dimension \(d\) by setting both first coordinates zero in (4). For \(z\cdot w>0\) this applies directly. No condition at \(z\cdot w=0\) is needed.

For \(n\ge2\), put \(j_p=\int_\mathbb R |t|^p e^{-t^2/2}dt\). The product of the first-coordinate moments in (17) is exactly \(j_p^2(\int F_0)(\int G_0)\), since the powers of \(a\) cancel. The standard Gaussian first-coordinate moment in \(\mathbb R^n\) is \(j_p(2\pi)^{d/2}\). Consequently equality in (12) reduces to the ordinary functional Gaussian Santaló equality \((\int F_0)(\int G_0)=(2\pi)^d\). The \(p=0\) inductive equality classification makes \(F_0,G_0\) a reciprocal Gaussian pair. Substituting in (17) and undoing the shear (10) gives (6), with inverse matrices related precisely by the dual transpose. The base \(n=1\) follows from (8) on the two rays; evenness and continuity at zero give the same amplitude and first-coordinate quadratic coefficient on both pieces, and the dual pieces have reciprocal amplitude and coefficient. This completes the induction for all \(p\ge0\).

Finally verify sharpness directly. If \(K=AB\) for an invertible matrix \(A\) and \(L=A^{-\mathsf T}B\), then
\[
 N_K(u)=|\det A|^{1/p}|A^\mathsf T u|,\quad
 N_L(v)=|\det A|^{-1/p}|A^{-1}v|.
\]
The two star gauges are norms dual in the sense of (13), so the moment inclusion is equality. For (6), Gaussian change of variables gives the same formulas with reciprocal scalar factors \(a^{1/p}|\,\det A^{-1/2}|^{1/p}\) and their inverses, and with the reciprocal matrices \(A^{-1/2},A^{1/2}\). Cauchy's inequality \(\tfrac12 x^\mathsf T A x+\tfrac12 y^\mathsf T A^{-1}y\ge x\cdot y\) verifies (4). The claimed sharpness and exact equality follow.

## 6. Relation to covariance and the full higher joint-moment question

For \(p=2\) the moment bodies are ellipsoids. Let \(C_f=\int xx^\mathsf T f(x)\,dx\), and similarly \(C_g\). The condition of positive Lebesgue mass makes both matrices positive definite. Theorem B becomes exactly
\[
                         C_f\preceq c_{n,2,\rho}^{\,2} C_g^{-1}.
 \tag{18}
\]
Indeed \(h_{M_pf}(u)^2=u^\mathsf T C_f u/c_{n,2,\rho}\) and the squared support function of the polar of \(M_pg\) is \(c_{n,2,\rho}u^\mathsf T C_g^{-1}u\). In particular \(C_g^{1/2} C_f C_g^{1/2}\preceq c_{n,2,\rho}^2 I\), which gives all its eigenvalue power-sum and determinant bounds. Taking traces yields
\[
 \int\!\!\int (x\cdot y)^2 f(x)g(y)\,dx\,dy
 =\mathrm{Tr}(C_f C_g)\le n c_{n,2,\rho}^2.
\]
For both even functions this is the earlier BPS Corollary 1.4 and is credited as such. For convex geometric polar pairs, affine normalization making one moment matrix scalar converts (18) exactly into their Theorem 1.3, since the transformations of the two moment matrices have cancelling determinant factors. This confirms that the new inclusion specializes correctly to the solved case.

For \(p\ne2\), the conclusion is not an ordinary Loewner estimate but a pointwise comparison of genuinely nonellipsoidal moment bodies (or their polar star-body form if \(0<p<1\)). For probability-normalized centroid bodies \(\Gamma_p K\) normalized by \(\Gamma_p B=B\), (3) can equivalently be written, when \(p\ge1\),
\[
 \Gamma_p K\subseteq
 \left(\frac{|B|^2}{|K||L|}\right)^{1/p}(\Gamma_p L)^\circ .
\]
The volume factor cannot be dropped merely from the proof. We have not proved the sharp upper estimate for the full integral \(\int_{K\times K^\circ}|x\cdot y|^p\,dx\,dy\) at arbitrary \(p>2\); that is a different assertion. In particular this paper does not claim Faifman's general higher joint-moment or global finite-radius Funk–Mahler upper conjecture, which would require additional information. The moment-body polarity proved here is a stronger *directional* structural statement than one scalar bound and extends the exact directional \(p=2\) theorem to every finite positive real exponent.


## 7. A dimension-sharp-order, not constant-sharp, higher joint-moment corollary

The polar comparison also has a quantitative consequence for full joint moments. It does not give their conjectured exact ball constant, but does give the correct dimension order for every fixed \(p\ge2\). Specifically, under the hypotheses of Theorem B, for every \(p>0\),
\[
 \boxed{\displaystyle
   \int_{\mathbb R^n}\int_{\mathbb R^n}|x\cdot y|^p f(x)g(y)\,dx\,dy
        \le n^{\max(1,p/2)}c_{n,p,\rho}^{\,2}.}
 \tag{19}
\]
For \(p=2\) this recovers the prior estimate. For \(p\ge2\) in the geometric or Gaussian setting, this is at most \(\mathbb E|G_1|^p\) times the exact full joint moment of the corresponding ball or standard Gaussian pair, where \(G_1\) is a one-dimensional standard Gaussian, independent of dimension. Thus for fixed \(p\ge2\) the bound has the correct dimension order uniformly in \(n\). We give the proof to keep the application independent of the theory of \(L_p\) Lewis positions.

First, the condition (4) and the full joint integrals are invariant under dual pushforwards. For \(R\in GL(n)\), replace the pair by
\[
            \widetilde g(y)=|\det R|^{-1}g(R^{-1}y),\qquad
            \widetilde f(x)=|\det R|f(R^\mathsf T x).
 \tag{20}
\]
These preserve the two masses separately, preserve evenness of \(f\), and preserve the pairing and its constraint. We may choose \(R\) so that
\[
                     \int yy^\mathsf T |y|^{p-2}\widetilde g(y)\,dy=I .
 \tag{21}
\]
At \(y=0\) the integrand is set to zero. This is the usual Lewis normalization of the underlying \(p\)-moment norm; a direct proof follows. For positive definite \(A\) with \(\det A=1\) minimize
\(J(A)=\int (y^\mathsf T A y)^{p/2}g(y)\,dy\).
The minimum exists: for a unit eigenvector of a largest eigenvalue \(\lambda_{\max}(A)\), the integral is bounded below by \(\lambda_{\max}(A)^{p/2}\min_{|v|=1}\int |v\cdot y|^p g(y)\,dy\), whose second factor is strictly positive by compactness and hyperplane nullness. Thus a bounded sublevel under the determinant constraint has all eigenvalues bounded above and below by positive constants. Continuity follows by dominated convergence. Differentiation at an interior minimizer is legitimate even for \(p<2\), since in a fixed neighborhood of a positive definite matrix the differentiated integrand is dominated by a constant times \(|y|^p\). The Lagrange multiplier equation gives
\[
        \int yy^\mathsf T (y^\mathsf T A y)^{p/2-1} g(y)\,dy
                              =\lambda A^{-1}
\]
for some \(\lambda>0\) (multiply by \(A\) and take the trace). Pushing forward by \(A^{1/2}\) yields a weighted matrix \(\lambda I\), and one further scalar dilation by \(\lambda^{-1/p}\) gives (21). This proves the normalization without assuming a smooth or log-concave density. It is the continuous-measure form of the classical Lewis position used in the geometry of subspaces of \(L_p\).

Now work with the transformed pair, omit tildes, and put \(\widehat N_g(u)^p=\int |u\cdot y|^p g(y)\,dy\). The trace of (21) gives \(\int |y|^p g(y)\,dy=n\). For \(|u|=1\), view \(d\nu(y)=n^{-1}|y|^p g(y)\,dy\) as a probability measure. Equation (21) gives
\(\int |\langle u,y/|y|\rangle|^2 d\nu=1/n\).
For \(p\ge2\), Jensen's inequality for the power \(p/2\) implies
\(\widehat N_g(u)^p\ge n^{1-p/2}\).
For \(0<p\le2\), simply use \(|\langle u,y/|y|\rangle|^p\ge|\langle u,y/|y|\rangle|^2\) to obtain \(\widehat N_g(u)^p\ge1\).
Hence, by homogeneity, the star body \(Z_g\) of Theorem B lies in
\(c_{n,p,\rho}^{1/p} n^{\max(0,1/2-1/p)} B\).
By (13) this implies
\[
             N_f(y)^p\le h_{Z_g}(y)^p
                 \le c_{n,p,\rho}\, n^{\max(0,p/2-1)} |y|^p .
\]
Integration against \(c_{n,p,\rho} g(y)\,dy\) proves (19). Nonnegativity permits Tonelli; all moments are finite by the assumptions and the displayed bound.

For the geometric comparison, the ball's joint moment is
\(\iint_{B\times B}|x\cdot y|^p dx\,dy=b_{n,p}\int_B |y|^p\,dy=b_{n,p}\omega_n n/(n+p)\).
Write a standard Gaussian vector \(G=R\Theta\) with \(R=|G|\) independent of the uniform unit vector \(\Theta\). The ratio of the upper bound (19) for \(p\ge2\) to this ball moment is exactly \(n^{p/2}\mathbb E|\Theta_1|^p\), because \(b_{n,p}/\omega_n=(n/(n+p))\mathbb E|\Theta_1|^p\). Jensen gives \(\mathbb E R^p\ge n^{p/2}\), so this ratio is at most \(\mathbb E|G_1|^p\). The same ratio bound for the standard Gaussian pair follows directly: its moment is \(c_{n,p,\rho}(2\pi)^{n/2}\mathbb E|G|^p\) and \(c_{n,p,\rho}=(2\pi)^{n/2}\mathbb E|G_1|^p\). As the ball and Gaussian pairs themselves are admissible, this proves the stated dimension-order sharpness. The constant factor for general \(p>2\) is not asserted optimal.

**A Funk-volume corollary in the dimension-scaled radius range.** For symmetric convex \(K\), write \(\widetilde M_\rho(K,0)\) for Faifman's scaled Funk–Mahler volume at the origin, in the notation of Section 8 of *A Funk perspective on billiards, projective geometry and Mahler volume*, arXiv:2012.12159v3, https://arxiv.org/html/2012.12159v3. His exact even-moment expansion (equation (13), immediately preceding Corollary 8.15) is
\[
 \widetilde M_\rho(K,0)=
  \sum_{j=0}^\infty \frac{(n+2j)!}{n!\,(2j)!}\rho^{n+2j}
       I_{2j}(K),\qquad
 I_{2j}(K)=\iint_{K\times K^\circ}(x\cdot y)^{2j}dx\,dy .
 \tag{22}
\]
Here \(0\le\rho<1\), and all terms are nonnegative. Equivalently it follows by integrating the binomial expansion of \((1-\rho\,x\cdot y)^{-n-1}\) in the exact dual-polar volume formula. For \(j=0\), the ordinary Santaló inequality gives \(I_0(K)\le\omega_n^2\). For \(j\ge1\), (19) yields \(I_{2j}(K)\le n^j b_{n,2j}^2\). The ball moments are
\[
  b_{n,2j}=\omega_n\frac{(2j-1)!!}{\prod_{i=1}^j(n+2i)},
\]
by the elementary beta integral over ball sections. Consequently
\[
 \frac{(n+2j)!}{n!\,(2j)!}\, n^j b_{n,2j}^2
 =
 \omega_n^2\binom{2j}{j}\left(\frac n4\right)^j
             \prod_{i=1}^j\frac{n+2i-1}{n+2i}
 \le \omega_n^2\binom{2j}{j}\left(\frac n4\right)^j.
\]
This is also valid with empty products at \(j=0\). Summing the central-binomial generating series in (22) proves the uniform bound
\[
             \boxed{\displaystyle
 \widetilde M_\rho(K,0)
       \le \frac{\omega_n^2\rho^n}{\sqrt{1-n\rho^2}},
       \qquad 0\le\rho<1,\quad n\rho^2<1 .}
 \tag{23}
\]
The same bound applies to the infimum over centers. In particular for \(\rho=s/\sqrt n\), \(0<s<1\), the normalized scaled volume \(\widetilde M_\rho(K,0)/(\omega_n^2\rho^n)\) is at most \((1-s^2)^{-1/2}\) uniformly in dimension and in the symmetric convex body. This is a quantitative small-scale bound, not the exact ellipsoid maximum and not a proof of Faifman's conjectured upper inequality. The latter requires the sharper joint-moment constants, and his unconditional-body exact theorem Corollary 8.16 must be credited.

## Verification and source receipt

The initial 21,873-byte mathematical proof received independent cold reconstructions by three reviewers, all HARD (no mathematical gap found), including a direct primary-source check by the prior reviewer. The integrated 28,718-byte version including Section 7 received three further independent HARD receipts on the Lewis normalization, exact comparator constants, and Funk binomial series. The final editorial removal of an unused monotonicity condition on the radial target changes no proof: the logarithmic pairing identity in Section 3 already applies to an arbitrary measurable nonnegative radial target. Current stage-zero prior searches found the exact BPS p=2 antecedent, classical centroid-volume inequalities, and the distinct Marín Sola lambda-duality result; fresh WRS (14,045 records), AIRR (5,322 records), and the canonical repository tree at f62110bc had no matching all-p moment-body polarity packet. This is an internal independent proof check and scoped prior search, not external refereeing or a claim of priority for the second-moment theorem.

The root/director additionally cold-reconstructed the final 29,955-byte integrated proof: the weighted PL, exact transport and star-polar inclusion, cone-by-cone contact equality and dimension induction, Lewis normalization, exact comparator factors, and Faifman expansion all passed HARD. No mathematical gap identified.
