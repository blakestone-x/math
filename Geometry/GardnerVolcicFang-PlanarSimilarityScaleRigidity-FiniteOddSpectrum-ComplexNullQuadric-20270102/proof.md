# A variable-scale rigidity theorem for similar planar projections with finite harmonic data

January 2, 2027. The congruence theorem is prior work of Yiheng Fang; the new question addressed here is the elimination of the independently varying similarity scales.

## Abstract and scope

Let \(K,L\subset\mathbb R^n\), \(n\ge3\), be convex bodies. Assume that their corresponding orthogonal projections on every two-dimensional linear subspace are similar, allowing either orientation and an independent positive similarity scale in each plane. If the odd part of the support function of one body has finite spherical harmonic spectrum and is not linear, or if its entire support function has finite spectrum, then **every similarity scale is the same constant**. This is an unconditional variable-scale rigidity theorem. Combining it with Yiheng Fang's November 2026 congruence theorem yields
\[
                         L=a+\epsilon\lambda K,
 \qquad a\in\mathbb R^n,\quad\lambda>0,\quad\epsilon\in\{1,-1\}.
\]
The same statements hold when the respective odd or full great-circle restrictions are individually trigonometric polynomials, with no uniform bound on their degrees given. The main scale theorem is actually a two-invariant result: the modulus of one highest nontranslation circular coefficient divided by the circle mean forces the scale to be constant.

The unrestricted similarity problem for planar shadows is false: the centered coaxial examples of Gardner and Volčič (1994), based on Petty–McKinney, are already counterexamples even to affine equivalence of the bodies. Thus the odd nonlinear or full finite hypothesis here is substantive. In particular, having an odd part which is merely linear is not enough in the variable-scale problem. We do not address arbitrary higher-dimensional shadow similarities in Gardner's modified Problem 3.1.

Fang's *Determining convex bodies from directly congruent planar shadows*, November 2026, https://hexagonmath.org/pdf/2612.00158v1 , Theorem 1 and Corollary 1 already settle the direct-congruence question recorded in the September 2026 Gardner update, for all convex bodies in all dimensions at least three. Its Theorem 2(1) also settles congruence of either orientation when one odd part is polynomial in dimension three, and establishes a stronger reduced-data statement in that dimension when both odd parts are polynomial. None of these congruence statements is claimed new here. Our scale-rigidity argument comes before application of Fang and applies to arbitrary direction-dependent similarities (not just congruences).

The proof eliminates the scales by a bounded holomorphic ratio on the compact smooth projective complex null quadric. The highest Fourier coefficient of a spherical polynomial along an oriented great circle is the top homogeneous harmonic polynomial evaluated at the corresponding complex null vector. Comparing normalized moduli therefore produces the aforementioned ratio, with no angle field or choice of orientation needed.

## 1. Fourier coefficients on oriented great circles

Write \(f=h_K|_{S^{n-1}}\) and \(g=h_L|_{S^{n-1}}\). Let \(f_e,f_o\) and \(g_e,g_o\) denote their even and odd parts, normalized with a factor (1/2). A translation affects only the first spherical harmonic (a linear function on the sphere). An orthogonal projection restricts the support function to the projected subspace.

Use the oriented frames \((u,v)=(Re_1,Re_2)\), \(R\in SO(n)\). Define
\[
 C_m f(R)=\frac1{2\pi}\int_0^{2\pi} f(u\cos t+v\sin t)e^{-imt}\,dt,\qquad m\in\mathbb Z .
 \tag{1}
\]
These are continuous complex-valued functions on \(SO(n)\), with \(C_{-m}f=\overline{C_m f}\) for real-valued \(f\).

By the hypothesis, a planar similarity may preserve or reverse orientation. For every \(R\) there is \(\lambda_R>0\) such that
\[
 |C_m g(R)|=\lambda_R|C_m f(R)|\quad(m\ge2),
 \qquad C_0g(R)=\lambda_R C_0f(R).
 \tag{2}
\]
Indeed a translation changes only the first modes, a rotation multiplies a Fourier coefficient by a unit scalar, and a reflection conjugates it up to such a scalar. No regularity of those plane maps is required. The scalar \(\lambda_R\) equals \(C_0g(R)/C_0f(R)\): for a planar convex body, the perimeter is the integral of its support function over the unit circle (the usual planar Cauchy perimeter formula). Every convex body contains and is contained in translates of fixed balls of positive finite radii. Its projected perimeters therefore have uniform positive lower and upper bounds, and the same is true for the ratio. Thus
\[
 0<c\le \lambda_R\le C<\infty\quad(R\in SO(n)),
 \tag{3}
\]
This also shows the scale is uniquely specified independently of the choice of local similarity.

We record the elementary harmonic facts needed for (1).

### Lemma 1 (degree and injectivity of circular coefficients)

Let \({\cal H}_l\) be the restrictions of real or complex homogeneous harmonic polynomials of degree \(l\) in \(n\) variables. The map \(C_m:{\cal H}_l\to C(SO(n))\) is zero unless \(|m|\le l\) and \(m\equiv l\pmod 2\); in the remaining cases it is injective. The images at distinct harmonic degrees are orthogonal in \(L^2(SO(n))\) for normalized Haar measure.

Consequently, for a continuous spherical function \(a\), the condition \(C_m a=0\) for a fixed \(m\ge0\) is equivalent to the vanishing of every spherical harmonic component of \(a\) with degree \(l\ge m\), \(l\equiv m\pmod2\).

*Proof.* Substitution of \(u\cos t+v\sin t\) into a homogeneous polynomial gives the stated possible frequencies. Equivariance for the left action of \(SO(n)\) is immediate from (1), so the standard irreducibility of complex spherical harmonics in dimension \(n\ge3\) implies that the kernel is zero once a nonzero example is supplied. One can use a harmonic polynomial in the first three coordinates only, viewed as harmonic in all \(n\) coordinates. In three dimensions the spherical harmonic of degree \(l\), order \(m\ge0\), is proportional to \(P_l^m(x_3)e^{im t}\) on the sphere (with \(t\) the azimuthal angle). On the equator its coefficient is \(P_l^m(0)\), which is nonzero precisely for \(l-m\) even (as follows directly from Rodrigues' polynomial formula and \(P_l^m(0)=(-1)^m P_l^{(m)}(0)\) in that parity). For negative \(m\) use complex conjugation. Distinct degrees are inequivalent irreducible representations, hence their images are orthogonal in the left-regular representation on \(SO(n)\).

For completeness the conclusion about infinite spectra follows in \(L^2\), not from pointwise series convergence. By Cauchy–Schwarz in \(t\) and invariance of Haar measure,
\[
 \|C_m a\|_{L^2(SO(n))}^2\le\int_{SO(n)}\frac1{2\pi}\int_0^{2\pi}|a(R(e_1\cos t+e_2\sin t))|^2\,dt\,dR
 =\|a\|_{L^2(S^{n-1})}^2
\]
for probability spherical measure. Thus \(C_m\) extends boundedly to \(L^2\), and the spherical harmonic partial sums may be passed through it in \(L^2\). Orthogonality and injectivity on each permitted degree give the assertion. For continuous inputs, a vanishing coefficient in \(L^2(SO(n))\) vanishes identically by continuity. □

In particular \(C_0\) is injective on even functions; this is the usual Funk-transform injectivity. The map \(C_3\) is injective on the closed odd subspace after deleting degree one. Notice that it sees every such degree; no assumption on typical angular symmetry is hidden in this fact.

## 2. A bounded holomorphic ratio on the complex null quadric

Let \(d\ge2\) be a degree, and let \(F_d,G_d\) be two nonzero real homogeneous harmonic polynomials of degree \(d\). Suppose for all oriented orthonormal pairs \(u,v\),
\[
 c|F_d(u-iv)|\le |G_d(u-iv)|\le C|F_d(u-iv)|,
 \tag{4}
\]
with fixed \(0<c\le C<\infty\).

### Lemma 2 (null-quadric modulus rigidity)

Under (4), there is a nonzero real scalar \(\kappa\) such that \(G_d=\kappa F_d\).

*Proof.* The complex null condition \(z\cdot z=0\), \(z\ne0\), is equivalent to \(\Re z\perp\Im z\) and equal nonzero real lengths of these parts. Thus every nonzero null vector is a positive real multiple of \(u-iv\) for some oriented orthonormal pair; (4) holds on the entire nonzero complex null cone by homogeneity. Consider the projective complex quadric
\[
 {\cal Q}=\{[z]\in\mathbb{CP}^{n-1}:z_1^2+\cdots+z_n^2=0\}.
\]
For \(n\ge3\) this is a compact connected smooth complex manifold of dimension \(n-2\): the defining quadratic form is nondegenerate and irreducible (a product of two linear forms would have rank at most two), so the nonsingular projective hypersurface is connected. For \(n=3\) it is the usual smooth projective conic (isomorphic to \(\mathbb{CP}^1\)).

The restriction of a nonzero harmonic polynomial of degree \(d\) is not identically zero on this quadric. Indeed, vanishing on the affine null cone would imply divisibility by the irreducible polynomial \(Q=z\cdot z\), by the complex polynomial zero-set theorem (or the Nullstellensatz for the principal prime ideal \((Q)\)). But the classical Fischer decomposition is the direct sum of homogeneous harmonic degree \(d\) polynomials and \(Q\) times the homogeneous degree \(d-2\) polynomials, so this is impossible. The Fischer assertion can also be seen by equipping the polynomials with the positive Hermitian coefficient inner product \(\langle z^\alpha,z^\beta\rangle=\alpha!\mathbf 1_{\alpha=\beta}\): multiplication by \(Q\) is the adjoint of the Laplacian, and its image is orthogonal to the harmonic kernel. This proves the required directness over the complex numbers as well.

The ratio \(G_d/F_d\) is a well-defined holomorphic function on the complement of the zero set of \(F_d\) in \({\cal Q}\), since their homogeneous degrees coincide. It is bounded there by \(C\). By the standard removable-singularity theorem for a locally bounded holomorphic function off a complex analytic subset of a complex manifold, the ratio extends holomorphically over the zero set. In complex dimension one this is the usual bounded isolated-singularity theorem; in higher dimensions one may use its local polydisc version (Weierstrass preparation plus one-variable removability on generic coordinate lines). The extension is a holomorphic function on the compact connected complex quadric, and therefore constant by the maximum modulus principle. The lower bound gives a nonzero constant \(\kappa\).

It follows that \(G_d-\kappa F_d\) vanishes on the null cone. It is itself a complex homogeneous harmonic polynomial, so the same divisibility/orthogonality argument implies it is zero as a polynomial. Since both original polynomials have real coefficients and \(F_d\ne0\), the scalar \(\kappa\) is real. □

Here is how the lemma applies to (2). Suppose, first, that the odd part of \(f\) has a finite harmonic spectrum with maximal nonzero degree \(d\ge3\). For every odd \(m>d\), (2) gives \(C_m g=0\), because \(C_m f=C_m f_o=0\). By Lemma 1, the odd part of \(g\) is also supported on degrees at most \(d\). Its degree-\(d\) component is nonzero because \(C_d f\ne0\) somewhere and \(\lambda_R>0\). Denote the degree-\(d\) harmonic homogeneous polynomials of \(f\) and \(g\) by \(F_d,G_d\). Substitution of
\[
 u\cos t+v\sin t=\tfrac12(u-iv)e^{it}+\tfrac12(u+iv)e^{-it}
\]
shows that the coefficient at the highest frequency \(d\) is
\[
 C_d f(R)=2^{-d}F_d(u-iv),\qquad C_d g(R)=2^{-d}G_d(u-iv).
 \tag{5}
\]
Lower odd degrees cannot contribute and even degrees do not contribute. By (2), (3) and (5), Lemma 2 applies: \(G_d=\kappa F_d\), \(\kappa\in\mathbb R\setminus\{0\}\).

The real-analytic function \(C_d f\) is not identically zero, so its nonzero set is dense in the connected real-analytic manifold \(SO(n)\). At every such frame (2), (5) imply \(\lambda_R=|\kappa|\), and by the continuity of the perimeter ratio this holds at every frame. This proves that the similarity factor is constant.

If the full support function of \(f\) has maximal harmonic degree \(d\ge2\), the identical argument applies without restricting to odd degrees: (2) and Lemma 1 first give that \(g\) is also finite with top (nonlinear) degree \(d\), and then (5) holds. Thus again the scale is constant. If \(f\) has no component of degree at least two, it is the support function of a translated ball of radius \(r>0\); each projection of \(g\) must be a disk. Equation (2) then gives \(C_m g=0\) for every \(m\ge2\), and Lemma 1 implies \(g\) has only degrees zero and one. It too is the support function of a translated ball, proving the similarity conclusion in that case.

Rescale \(g\) by the constant factor \(|\kappa|\) just found. Equation (2), now with \(\lambda_R=1\), gives equality of the circle means and thus, by Lemma 1,
\[
                             g_e=f_e .
 \tag{6}
\]
This rescaling also gives actual congruences of either orientation of all corresponding planar projections. This completes the new variable-scale reduction. The next section identifies the residual spatial ambiguity using a separately credited congruence theorem.

## 3. The spatial conclusion and the exact external dependence

We now apply Fang's preprint [F], Theorem 2(1) in ambient dimension three, to the rescaled bodies. It says that if corresponding planar shadows are congruent by motions of either orientation and at least one odd support part is a spherical polynomial, the bodies agree up to a translation and point reflection. Its exact assumptions are satisfied here, and the result of Section 2 gave congruences, not merely similarities.

For \(n>3\), restrict the support functions to any three-dimensional subspace \(W\), that is to the support functions of the orthogonal projections \(K|W,L|W\). Every two-plane inside \(W\) has the same corresponding planar shadows as before because successive orthogonal projection onto nested spaces composes. A finite spherical polynomial restricts to a finite spherical polynomial on \(W\). Fang's Theorem 2(1) thus applies in each \(W\), and in particular on each two-plane \(E\) we obtain a match by translation or by point reflection and translation, since \(E\) lies in some such \(W\). The match may depend on \(W\) and \(E\); we need not choose them consistently.

In particular, with the circle coefficient notation (1), for every frame \(R\)
\[
                          C_3g(R)= C_3f(R)
             \quad\text{or}\quad C_3g(R)=-C_3f(R).
 \tag{7}
\]
The odd parts of both functions are finite by Section 2. Thus these circle-coefficient functions are real analytic on the connected real-analytic manifold \(SO(n)\). The two closed analytic zero sets in (7) cover \(SO(n)\). One has nonempty interior, by Baire, and then is the entire manifold by analytic continuation. This gives a common sign \(\epsilon\) with \(C_3(g_o-\epsilon f_o)=0\) everywhere. Lemma 1 implies that \(g_o-\epsilon f_o\) is linear; this also holds when both odd parts have only degree one, for then the same conclusion is automatic. Together with the even identity (6), this proves \(L=a+\epsilon K\) after rescaling, and gives the result in the abstract when the scale is restored. The ball-only case of Section 2 was already handled directly.

The logical scope is explicit: the variable-scale theorem of Section 2 requires no Fang theorem, while the spatial identification for arbitrary orientation uses the reported theorem in [F]. For orientation-preserving similarities only, the same identification also follows directly from [F], Corollary 1, and an elementary independent finite-spectrum argument is given in Appendix A. That congruence argument is not claimed as a novelty.

## 4. A reduced-data statement

The variable-scale result uses much less than matching the entire shadows. Let
\[
                         M_f(R)=C_0 f(R),\qquad
                         N_{f,m}(R)=\frac{|C_m f(R)|}{M_f(R)}.
\]
These quantities are defined for every convex body since the circle mean is uniformly positive. Suppose both odd parts are spherical polynomials of the same maximal nonlinear odd degree \(d\ge3\). If \(N_{f,d}(R)=N_{g,d}(R)\) for all frames, then exactly the same null-quadric argument proves \(M_g(R)=\lambda M_f(R)\) for a constant \(\lambda>0\). Thus the even parts of the supports are proportional by Lemma 1. No matching of the remaining planar data is needed for this conclusion.

If also \(N_{f,3}=N_{g,3}\), after dividing \(g\) by \(\lambda\) the circle means and third circular Fourier magnitudes agree. Fang [F], Theorem 2(1) applies to these two reduced data in each three-space, since the odd parts remain finite. Exactly the argument of Section 3 gives the global spatial conclusion. When \(d=3\) only one normalized Fourier magnitude function is required.

The first assertion remains valid if \(d\ge2\) is the same maximal degree of both full support spectra: the proof simply uses the parity of that degree. It also remains valid if the maximal degree is only assumed of one of the two functions and the other degree bound follows from the observed vanishing of all higher normalized coefficients of the corresponding parity (Lemma 1). These statements do not assert that a constant-width body of unknown infinite odd spectrum can be identified by a single magnitude.

## 5. Individual finite spectra imply one global finite spectrum

We verify the last assertion in the abstract, which can also be used as a purely functional lemma.

### Lemma 3 (no a priori degree bound)

Let \(a:S^{n-1}\to\mathbb R\), \(n\ge3\), be continuous and either odd or even. If its restriction to every great circle is a trigonometric polynomial, then \(a\) is a spherical polynomial.

*Proof.* For each integer \(D\ge0\) of the parity of \(a\) (odd \(D\ge1\), even \(D\ge0\)), let \({\cal E}_D\) be the set of all two-planes whose circular restriction has frequencies at most \(D\). This is a closed subset of the compact Grassmannian: equivalently all the higher Fourier integrals vanish, a condition invariant under changes of orthonormal frame and continuous in local frame charts. The \({\cal E}_D\)'s cover the Grassmannian by hypothesis. Baire's theorem gives an open nonempty family \(U\subset{\cal E}_D\) for some single \(D\).

Fix a plane \(E_0\in U\), choose \(p\in E_0\cap S^{n-1}\), and identify the affine hyperplane \(p+p^\perp\) with \(\mathbb R^{n-1}\) through coordinates \(x=p+y\), \(y\perp p\). Extend \(a\) to the homogeneous function
\[
                         A(x)=|x|^D a(x/|x|)\quad(x\ne0).
\]
On each plane \(E\in U\), \(A|_E\) is a homogeneous polynomial of degree \(D\): a permitted real trigonometric term of order \(m\le D\) and matching parity is a homogeneous harmonic polynomial of degree \(m\) on \(E\) multiplied by \((x_1^2+x_2^2)^{(D-m)/2}\). This also holds for the constant term when \(D\) is even.

Choose a nonzero direction \(v_0\in E_0\cap p^\perp\). There is a ball \(B\subset p^\perp\) about (0) and an open set \(V\subset p^\perp\) about \(v_0\), with \(0\notin V\), such that the plane spanned by \(p+y,v\) lies in \(U\) for every \(y\in B,v\in V\), by continuity of the plane assignment and its value \(E_0\) at \((0,v_0)\). Here \(p+y\) and \(v\) are always independent because their \(p\)-coordinates are respectively one and zero. Thus the continuous function \(b(y)=A(p+y)\) restricts to a one-variable polynomial of degree at most \(D\) on every line through \(B\) parallel to any \(v\in V\): the line \(p+y+tv\) lies in one of these planes, and the homogeneous plane polynomial restricts to a polynomial in \(t\). By Fubini or distributional differentiation along parallel line segments, \(D_v^{D+1}b=0\) in distributions on \(B\) for all \(v\in V\).

The homogeneous polynomial in \(v\) given by this expression, with distributional coefficients \(\partial^\alpha b\), vanishes on an open set of real directions. Pairing it with arbitrary test functions on \(B\) therefore shows that every coefficient \(\partial^\alpha b=0\) for \(|\alpha|=D+1\). Hence \(b\) is an ordinary polynomial of total degree at most \(D\) on \(B\). For example, mollify on smaller concentric balls; each mollification has all derivatives of that order zero, hence is a polynomial there. Local uniform convergence and closedness of the finite-dimensional polynomial space gives the assertion on each smaller ball, and they agree on overlaps.

Homogenizing this polynomial in the affine chart gives a homogeneous polynomial \(P\) of degree \(D\) in \(n\) variables with \(P(p+y)=b(y)\) on \(B\). By homogeneity and the positive \(p\)-coordinate of these points, \(a=P|_{S^{n-1}}\) on some nonempty open spherical patch \(W\).

Now take any \(z\in S^{n-1}\), choose \(w\in W\setminus\{z,-z\}\), and use the great circle in the plane spanned by \(w,z\). The circle contains an open arc in \(W\); on it the two trigonometric polynomials \(a|_E,P|_E\) agree. Even if the first polynomial's degree exceeds \(D\), identity on the arc implies equality around the entire circle. In particular \(a(z)=P(z)\). This proves the global assertion, with no need for all other great circles to meet the original fixed great circle when \(n>3\). □

If only the odd part of the support function has finite spectrum on every great circle, apply Lemma 3 to it. If the whole support restriction is finite on every great circle, its even and odd parts separately have that property (taking the sum and difference of \(t\) and \(t+\pi\)); applying Lemma 3 twice gives a finite full spherical polynomial. This proves all statements in the abstract.

## Appendix A. Independent finite-spectrum direct-congruence argument (the conclusion is already known)

For reference, this elementary alternative proof assumes orientation-preserving congruences and uses the phase version of (2), \(C_m g(R)=e^{im\theta_R}C_m f(R)\) for \(m\ge2\). We recover the already known rigidity statement once (6) holds and the odd components are finite. If the odd component of \(f\) is a linear function only, all its circular odd coefficients of order at least three vanish. The same is true of \(g\) by (2), so Lemma 1 implies that its odd component is linear as well. In this case (6) directly gives equality up to translation.

Otherwise the maximal odd degree is some \(d\ge3\), and the congruence version of Lemma 2 and (5) shows \(G_d=s F_d\) where \(s\in\{1,-1\}\). Consequently, for every frame on the dense open set where \(C_d f\ne0\), each permitted similarity angle necessarily satisfies
\[
                            e^{id\theta_R}=s .
 \tag{A1}
\]
There are only finitely many possible values \(\zeta=e^{i\theta_R}\), the roots of \(\zeta^d=s\). For each such root let
\[
 Z_{\zeta}=\{R\in SO(n): C_m g(R)=\zeta^m C_m f(R)
                 \text{ for all odd }m=3,5,\ldots,d\}.
\]
Because the odd parts are finite polynomials, each \(Z_\zeta\) is a closed real-analytic zero set in \(SO(n)\) (the defining equalities are equalities of finite polynomial expressions in frame coordinates). By the phase relation and (A1), the finite union of the \(Z_\zeta\)'s contains the dense open set; being closed, the union is the whole manifold. A finite union of closed sets with empty interior cannot cover the Baire space \(SO(n)\). Thus one set \(Z_\zeta\) has nonempty interior. The identity theorem for real-analytic functions on the connected manifold \(SO(n)\) implies its defining equalities hold identically on \(SO(n)\).

In particular there is one *fixed* complex unit scalar \(\zeta^3\) such that
\[
                         C_3 g(R)=\zeta^3 C_3 f(R)\quad\text{for all }R .
 \tag{A2}
\]
The coefficient \(C_3 f\) is not identically zero because the odd spectrum has a nonlinear component and Lemma 1 applies. Replace an oriented frame \((u,v)\) by \((u,-v)\); it is still realizable inside \(SO(n)\) by reversing one additional perpendicular axis, since \(n\ge3\). For real-valued functions, (1) at the reversed frame is the complex conjugate at the original frame. Using (A2) at both frames gives
\[
                 (\zeta^3-\overline{\zeta^3})\overline{C_3 f(R)}=0
\]
for every \(R\). Hence \(\zeta^3\in\{1,-1\}\). Write this sign as \(\sigma\).

Now \(C_3(g_o-\sigma f_o)=0\) at every frame. Lemma 1 says precisely that the odd difference \(g_o-\sigma f_o\) has degree one only. That is, for some \(b\in\mathbb R^n\),
\[
 g_o(u)=\sigma f_o(u)+b\cdot u\qquad(u\in S^{n-1}).
 \tag{A3}
\]
Combining (6), (A3) proves either \(g(u)=f(u)+b\cdot u\), or \(g(u)=f(-u)+b\cdot u\). Support functions determine convex bodies, so \(L=K+b\) or \(L=-K+b\) in the congruence case. Restoring the positive scale gives \(L=\lambda K+a\) or \(L=-\lambda K+a\). This proof never selects a continuous angle field, and it allows any number of highly symmetric planar projections.


## Sources and limitations

[F] Yiheng Fang, *Determining convex bodies from directly congruent planar shadows*, November 2026, Hexagon preprint 2612.00158v1, https://hexagonmath.org/pdf/2612.00158v1 . Directly checked abstract, Theorem 1 / Corollary 1 and Theorem 2(1), printed pp.1–3. The latter states exact recovery from circle means plus third Fourier magnitudes when both odd parts are polynomial in three dimensions, and from arbitrary orientation congruence when at least one odd part is polynomial. The full direct-congruence case and this congruence-based recovery are credited prior. The 17-page preprint has no similarity theorem (including a search of the extracted text for "similar"). We treat the use in Section 3 as an explicit dependency on the reported theorem rather than supplying a new proof of it.

[GV] R. J. Gardner and A. Volčič, *Convex bodies with similar projections*, Proc. Amer. Math. Soc. 121 (1994), 563–568, DOI 10.1090/S0002-9939-1994-1185262-5 . Counterexamples based on Petty–McKinney, whose corresponding planar projections are similar but the bodies themselves are not even affinely equivalent. The variable-scale problem without restrictions is therefore not claimed.

[G] R. J. Gardner, *Geometric Tomography, Second Edition, Corrections and Update*, version 3.0, September 14, 2026, actual printed p.8, report on Problems 3.1 and 3.2. https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf . The modified three-dimensional direct-congruence question listed in this update was subsequently answered by Fang, as stated above.

[G2] V. P. Golubyatnikov, *Uniqueness questions in reconstruction of multidimensional objects from tomography type projection data*, Inverse and Ill-posed Problems Series, 2000. Earlier sufficient conditions for planar direct congruence concern absence of rotational projection symmetries or of constant-width projections. See D. Ryabogin, V. Yaskin, and A. Zvavitch, *Harmonic Analysis and Uniqueness Questions in Convex Geometry*, Question 12 and Theorem 7, printed p.8; https://www.math.ualberta.ca/~vladyaskin/papers/RYZ_survey.pdf .

[Z] Ning Zhang, *On bodies with congruent sections or projections*, J. Differential Equations 265 (2018), arXiv:1711.10445, https://arxiv.org/abs/1711.10445 . Counterexamples under arbitrary orientation congruences of general convex bodies.

The new contribution is the finite-spectrum scale-rigidity theorem, including its reduced-data form and the individually finite restrictions formulation. Classical inputs include the harmonic representation identities and standard holomorphic removability/maximal-modulus principles, and the full direct congruence conclusion is prior. No unrestricted similarity, no higher-dimensional shadow comparison, and no claim of a new resolution of Gardner's direct-congruence problem is made.

## Verification and source screen

Three independent mathematical cold readings (prior, discovery and comb) reconstructed the null-quadric scale reduction, corrected variable-scale scope of either orientation, finite harmonic argument and explicit Fang-dependent reduced-data/spatial section. No gap was identified. The independent statement-only current gate identified Fang's exact full congruence theorem, and the draft was revised to exclude any congruence priority or unrestricted direct-congruence claim. Focused variable-similarity searches, the actual Fang 17-page source, and refreshed dual native WRS (14,045 entries) and AIRR (5,391 entries) corpus screening at 14:11 UTC on January 2, 2027 returned no exact scale-rigidity match under the stated hypotheses. This is scoped internal source screening, not external peer review or exhaustive priority certification.
