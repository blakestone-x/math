# The Nakajima problem on every finite spherical-harmonic band: all girths, exact rigidity and sharp square-root stability

## 1. Statement and scope

Nakajima's problem asks whether a convex body in \(\mathbb R^n\) of constant width and constant brightness (all hyperplane projections have the same \((n-1)\)-volume) must be a ball. Howard, *Convex bodies of constant width and constant brightness*, Advances in Mathematics 204 (2006), 241–261, proves the full three-dimensional result without regularity assumptions. Howard–Hug, *Nakajima's problem: convex bodies of constant width and constant brightness*, Mathematika 54 (2007), 15–24, DOI 10.1112/S0025579300000164, arXiv:math/0601499, prove all constant \(k\)-brightness cases \(2\le k<(n+1)/2\), and \(k=3,n=5\), and explicitly identify the high-dimensional hyperplane brightness case even for smooth bodies as an open question (see p.2 of https://people.math.sc.edu/howard/Reprints/nakajima.pdf). They also credit earlier smooth revolution-body results. Haab's smooth umbilic theorem for constant width and constant \((n-2)\)-brightness is a further relevant antecedent; no first claim for these prior cases is made.

We treat a restricted regularity class, but all dimensions, all finite bands, and all \(k\)-girths simultaneously. For a convex body \(K\subset\mathbb R^n\), \(u\in S^{n-1}\), define the \(k\)-girth
\[
                 g_k(K,u)=V_k(K|u^\perp),
\]
where \(V_k\) is the \(k\)th intrinsic volume in the hyperplane. Constant \(k\)-brightness (the \(k\)-volume of every \(k\)-plane projection is constant) implies constant \(k\)-girth by Kubota's projection averaging formula. The converse in general is a different issue; see Gardner's *Geometric Tomography* Problem 3.7 and the September 2026 Update 3.0, pp.9–10, with AI-generated tentative nonimplications. We do not address the question without constant width.

**Theorem.** Fix \(n\ge3\), an integer harmonic band bound \(L\ge3\), and \(2\le k\le n-1\). Let \(K\) be a compact convex body of constant width \(2R>0\) whose support function on the sphere is a finite sum of spherical harmonics of degrees at most \(L\). Write
\[
 h_K(u)=R+a\cdot u+f(u),
\]
where \(f\) is an odd spherical polynomial containing only degrees \(3,5,\dots\le L\), and \(a\cdot u\) is the harmonic of degree one. There are constants \(0<c_{n,k,L}\le C_{n,k,L}<\infty\), independent of \(K,R\), such that
\[
 c_{n,k,L}\left(\frac{\|f\|_\infty}{R}\right)^2
 \ \le\ \frac{\operatorname{osc}_{S^{n-1}}g_k(K,\cdot)}{R^k}
 \ \le\ C_{n,k,L}\left(\frac{\|f\|_\infty}{R}\right)^2 .
\tag{1}
\]
In particular, if any such \(k\)-girth is constant, \(K\) is a Euclidean ball. Because the finite sum band bound is arbitrary, this covers every spherical-polynomial support, not merely a neighborhood of the ball. The inverse square-root modulus implied by (1) is sharp on every nontrivial band (in particular in Hausdorff distance to translates of the ball of radius \(R\)). No unrestricted smooth, analytic, or infinite-band Nakajima claim is made.

The new ingredient is an exact high-degree coefficient of a spherical Hessian elementary symmetric polynomial, which rules out a constant by harmonic divisibility. Finite-dimensional compactness and the same coefficient at order two give the global uniform stability on each band.

## 2. Girths from the even curvature polynomial

Write \(m=n-1\). For a smooth support function \(h\), its curvature matrix in \(u^\perp=T_uS^{n-1}\) is
\[
                     Q_h=\nabla^2_{S}h+hI .
\]
It is positive semidefinite for convex bodies. For positive \(t\), the support function of \(K+tB_2^n\) is \(h+t\), so the matrix is \(Q_h+tI\), positive definite and smooth. The classical Cauchy brightness formula in terms of surface area measure, followed by the usual support parametrization formula for that smooth body's area density, gives
\[
 \operatorname{vol}_{m}((K+tB_2^n)|u^\perp)
       =\frac12\int_{S^{n-1}}|u\cdot v|
                               \det(Q_h(v)+tI)\,d\sigma(v),
\tag{2}
\]
where \(d\sigma\) is unnormalized spherical surface measure. On the other hand, forming the projection commutes with Minkowski addition and \((tB_2^n)|u^\perp=tB_2^m\); the Steiner formula in the hyperplane yields
\[
   \operatorname{vol}_{m}((K+tB_2^n)|u^\perp)
        =\sum_{j=0}^m \kappa_{m-j} V_j(K|u^\perp)t^{m-j}.
\]
Here \(\kappa_s\) is the volume of the unit \(s\)-ball, with \(\kappa_0=1\). Since \(\det(Q+tI)=\sum_{j=0}^m \sigma_j(Q)t^{m-j}\), comparison of the coefficients in (2), valid for every \(t>0\), gives exactly
\[
    g_k(K,u)=\frac1{2\kappa_{m-k}}\,\mathcal C[\sigma_k(Q_h)](u),\qquad
    \mathcal C F(u)=\int_{S^{n-1}}|u\cdot v|F(v)\,d\sigma(v).
\tag{3}
\]
This is also the classical cosine transform of the \(k\)th area measure, with normalization made explicit here. For a primary reference to this relationship and the harmonic injectivity below, see Markus Kiderlen, *Stability results for convex bodies in geometric tomography*, Thiele Research Report 2007, § applications (b), p.14, https://pure.au.dk/ws/files/34828043/imf_thiele_2007_04.pdf#page=17 .

The cosine transform is rotation-equivariant, kills the odd part, and has nonzero multipliers on every even spherical harmonic space. This follows from the classical Funk–Hecke cosine multipliers (same Kiderlen reference, introduction and multiplier discussion). Thus on every finite-dimensional space of even spherical polynomials of bounded degree, it is a linear isomorphism preserving constants and their mean-zero complement. We use only this classical injectivity and its resulting finite-dimensional norm equivalence.

By scaling it suffices to prove (1) for \(R=1\); translating \(K\) by \(-a\) removes the first harmonic and leaves all intrinsic volumes of projections unchanged. We may therefore write \(h=1+f\). Let
\[
                 A=\nabla^2_S f+fI,\qquad Q_h=I+A .
\]
Because \(f\) is odd, under the natural identification \(T_u S^{n-1}=T_{-u}S^{n-1}=u^\perp\), \(A(-u)=-A(u)\). For example the antipodal map is an isometry with differential minus identity; applying it to \(f\) and its covariant Hessian proves the sign identity. Hence the even part of \(\sigma_k(Q_h)\) is
\[
 E_k(f)=\frac{\sigma_k(I+A)+\sigma_k(I-A)}2
       =\sum_{\substack{0\le r\le k\\r\ {\rm even}}}
                       \binom{m-r}{k-r}\sigma_r(A),
\tag{4}
\]
using the elementary symmetric expansion upon adding the identity. In particular the \(r=0\) term is the constant \(\binom mk\). By (3) and cosine injectivity on even spherical polynomials, \(g_k\) is constant if and only if \(E_k(f)\) is constant.

## 3. Exact highest-degree coefficient

We prove a polynomial lemma valid for an arbitrary nonzero spherical polynomial \(f\) with harmonic degrees at least two; its oddness will matter only in (4). Write the harmonic expansion as
\[
              f(u)=\sum_{\ell=2}^s P_\ell(u),\qquad |u|=1,
\]
where \(P_\ell\) is homogeneous harmonic of degree \(\ell\) (some zero) and \(P_s\ne0\). Any degree-one term can be omitted because \(\nabla^2_S P_1+P_1 I=0\). Define the ambient polynomials
\[
            B(x)=\sum_{\ell=2}^s D^2P_\ell(x),\qquad
            b(x)=\sum_{\ell=2}^s(1-\ell)P_\ell(x).
\]
The matrix polynomial \(B\) has degree at most \(s-2\), and \(b\) has degree \(s\). Euler's homogeneous derivative identity and differentiation along great circles give
\[
                A(u)=B(u)|_{u^\perp}+b(u) I_{u^\perp}.
\tag{5}
\]
Here restriction denotes the symmetric bilinear restriction, or its associated self-adjoint matrix on \(u^\perp\). In detail, for tangent \(v,w\), the spherical Hessian of \(P_\ell\) is the ambient second derivative restricted to \(v,w\) minus \(\ell P_\ell(u)\langle v,w\rangle\); adding \(P_\ell I\) gives (5).

For an ambient symmetric \(n\times n\) matrix \(B\), its Newton matrix of order \(j\) is
\[
 T_j(B)=\sum_{a=0}^j(-1)^a\sigma_{j-a}(B)B^a
\]
with \(\sigma_0=1\). For a unit vector \(u\),
\[
        \sigma_j(B|_{u^\perp})=\langle u,T_j(B)u\rangle
                    \quad(1\le j\le m).
\tag{6}
\]
To verify (6), choose an orthogonal basis with final vector \(u\). The lower-right diagonal entry of \(\operatorname{adj}(tI+B)\) is the determinant of \(tI+B|_{u^\perp}\). Expanding the adjugate polynomial yields \(\operatorname{adj}(tI+B)=\sum_{j=0}^{m}t^{m-j}T_j(B)\); this follows directly by multiplying by \(tI+B\) and comparing coefficients to \(\det(tI+B)I\) using the displayed recurrence, or by diagonalizing \(B\). Comparing the corresponding coefficients proves (6).

The right side of (6) with the polynomial \(B(x)\) gives an ambient polynomial representative of degree at most \(j(s-2)+2\), since \(T_j\) is homogeneous of degree \(j\) in matrix entries. For \(j\ge2\), this is at most \(js-2\). When \(j=1\), use on the sphere
\[
   \sigma_1(B|_{u^\perp})=\operatorname{tr}B-u^\top B u
      =-\sum_{\ell=2}^s\ell(\ell-1)P_\ell(u),
\tag{7}
\]
since each \(P_\ell\) is harmonic and Euler's identity gives \(u^\top D^2P_\ell(u)u=\ell(\ell-1)P_\ell(u)\). Thus for \(j=1\) the top homogeneous polynomial component is \(-s(s-1)P_s\), of degree \(s\). For \(j=0\) we use the constant representative 1.

For \(1\le r\le m\), the identity
\[
     \sigma_r(A)=\sum_{j=0}^r
          \binom{m-j}{r-j}b^{\,r-j}\sigma_j(B|_{u^\perp})
\tag{8}
\]
follows by expanding products of \(r\) eigenvalues of \(bI+B|_{u^\perp}\). In this expression, represent the \(j=1\) term using (7) and the \(j\ge2\) terms by (6). For \(j\ge2\), the ambient polynomial representative has degree at most \((r-j)s+js-2=rs-2\). Only the \(j=0,1\) terms can reach degree \(rs\). Their top component, since the top component of \(b\) is \((1-s)P_s\), is exactly
\[
 \begin{split}
 H_{rs}(x)
 &=\left[
       \binom mr(1-s)^r
      -s(s-1)\binom{m-1}{r-1}(1-s)^{r-1}
   \right] P_s(x)^r\\
 &=(1-s)^r
           \left[\binom mr+s\binom{m-1}{r-1}\right]P_s(x)^r .
 \end{split}
\tag{9}
\]
The coefficient is nonzero for every \(s\ge2\) and \(1\le r\le m\). We have exhibited an ambient polynomial representative of \(\sigma_r(A)\) of degree at most \(rs\), with exactly this top homogeneous polynomial.

We next check that this component cannot disappear under restriction to the sphere. The quadratic polynomial \(|x|^2=\sum_{i=1}^n x_i^2\) is irreducible over the real polynomial ring for \(n\ge2\): if it factored, its quadratic degree forces real affine linear factors (which can be taken homogeneous), vanishing on real hyperplanes, contrary to positivity at all real nonzero points. It is therefore prime in the unique-factorization polynomial ring. A nonzero homogeneous harmonic polynomial is not divisible by \(|x|^2\), by the elementary Fischer decomposition; equivalently the homogeneous degree-\(s\) polynomials are the direct sum of spherical harmonic polynomials and \(|x|^2\) times the homogeneous degree-\((s-2)\) polynomials. One quick proof of this needed directness is the Fischer inner product on monomials where \(\langle x^\alpha,x^\beta\rangle=\alpha!\mathbf1_{\alpha=\beta}\): multiplication by \(|x|^2\) is adjoint to the Laplacian, so any harmonic in its image would have squared norm zero. Thus \(|x|^2\nmid P_s^r\). By the same decomposition, an ambient polynomial of total degree \(rs\) whose top homogeneous part is not divisible by \(|x|^2\) has a nonzero spherical harmonic component of degree \(rs\) on the sphere: decompose each homogeneous component into harmonics times powers of \(|x|^2\), noting that lower degree components cannot contribute to degree \(rs\).

Consequently (9) proves the exact degree assertion
\[
  \sigma_r(\nabla^2_S f+fI)\text{ has top nonzero spherical harmonic degree }rs
                       \quad(1\le r\le m).
\tag{10}
\]
This argument does not require a small perturbation, positive curvatures, or even convexity of \(1+f\); it is an algebraic fact about a finite spherical polynomial.

## 4. Exact rigidity

Suppose \(f\ne0\) is odd with harmonic degrees at least three, and write \(s\ge3\) for its top degree (odd). Let \(r_*=2\lfloor k/2\rfloor\ge2\). In (4) the coefficient of the term \(\sigma_{r_*}(A)\) is \(\binom{m-r_*}{k-r_*}>0\). By (10), this term has a nonzero spherical harmonic component of degree \(r_*s\). Every other term in (4) has strictly smaller degree, so cannot cancel it. Hence \(E_k(f)\) is nonconstant. By (3), (4) and the nonzero even cosine multipliers, \(g_k(K,\cdot)\) is nonconstant as well. This proves the exact rigidity statement for every \(2\le k\le m\), every finite band, and every admissible convex-body support function. For \(f=0\), \(K\) is by definition a translate of the Euclidean ball.

There is no smallness assumption in this argument: even a body with zero principal radii at some normals is covered, because we used the smooth support function and the strictly positive shift \(tB\) in (2), not smoothness or strict convexity of the original body's boundary.

## 5. Square-root stability on each finite band

Fix \(n,k,L\) as in Theorem. Work in the real finite-dimensional normed space
\[
        \mathcal F_L=\bigoplus_{\substack{3\le s\le L\\s\ {\rm odd}}}
                              \mathcal H_s,
\]
with the supremum norm on the unit sphere. Let \(\mathcal A_L\subset\mathcal F_L\) be the set of functions \(f\) such that \(1+f\) is a support function. Those functions automatically represent compact full-dimensional bodies of width two. We first record that \(\mathcal A_L\) is compact.

Indeed for such a body, its diameter is its maximal width, equal to 2, since for any two points their distance equals their difference direction's scalar projection. Translate any point of the body to the origin to obtain a support \(h'\) with \(0\le h'\le2\). Thus \(\|h'-1\|_\infty\le1\). Removing its first harmonic uses a fixed bounded linear projection on the space of continuous functions (given by integration against the coordinate functions), so after removal \(\|f\|_\infty\) is bounded by a constant depending only on \(n\). This removal agrees with the original \(f\) because translating changes only degree one. Boundedness in the finite-dimensional space gives precompactness. The cone of support functions is closed under uniform convergence: a uniform bound on the functions yields a common ball bound on the represented compact bodies, and Blaschke selection and continuity of support functions yield a representative for each uniform limit. All the limiting functions still have width two, so the limiting body cannot lie in a proper affine subspace. Hence \(\mathcal A_L\) is closed and compact.

All derivatives of \(f\) through order two are bounded in terms of \(\|f\|_\infty\) on this fixed band by equivalence of finite-dimensional norms. Hence \(\|A\|\le C_L\|f\|_\infty\). Equation (4) has a constant term and, since \(k\ge2\), an order-two term:
\[
 E_k(f)-\binom mk
      =\binom{m-2}{k-2}\sigma_2(A)
                 + O_{n,k,L}(\|f\|_\infty^4)
                \quad \text{as }\|f\|_\infty\to0
\tag{11}
\]
in the supremum norm, where the remainder is identically zero for \(k=2,3\) and otherwise consists of finitely many even homogeneous terms of degree at least four. By (10) for \(r=2\), for every nonzero \(f\in\mathcal F_L\), \(\sigma_2(A)\) is nonconstant. It is even because \(A\) is odd. Its degree is at most \(2L\). The cosine transform has no kernel on the mean-zero even harmonics, so \(\mathcal C[\sigma_2(A)]\) is also nonconstant.

Therefore the continuous function
\[
              b(f)=\operatorname{osc}\mathcal C[\sigma_2(A)]
\]
is positive on the compact unit sphere of \(\mathcal F_L\), with minimum \(b_0>0\). As \(\sigma_2(A)\) is quadratic homogeneous in \(f\), this implies
\[
                    b(f)\ge b_0\|f\|_\infty^2.
\tag{12}
\]
Here \(\operatorname{osc}F=\sup F-\inf F\) is a seminorm on real continuous functions modulo constants, with triangle inequalities \(\operatorname{osc}(F+G)\le \operatorname{osc}F+\operatorname{osc}G\) and \(\operatorname{osc}(F+G)\ge\operatorname{osc}F-\operatorname{osc}G\). The cosine transform is bounded in the supremum norm, since its kernel is bounded and the sphere has finite measure. Apply (3), (11), (12), and these inequalities to obtain, for all sufficiently small \(\|f\|_\infty\),
\[
           \operatorname{osc}g_k(K,\cdot)\ge c_0\|f\|_\infty^2 .
\tag{13}
\]
Explicitly the main term coefficient is \(\binom{m-2}{k-2}/(2\kappa_{m-k})>0\); the remainder is bounded by a fixed multiple of \(\|f\|_\infty^4\), which is dominated by half the positive quadratic lower bound when \(\|f\|_\infty\) is small.

On the compact remaining subset \(f\in\mathcal A_L\) with \(\|f\|_\infty\) bounded below by that positive threshold, exact rigidity proves the continuous function
\[
             \frac{\operatorname{osc}g_k(K,\cdot)}{\|f\|_\infty^2}
\]
is strictly positive. Continuity follows directly from the polynomial support formula (3)–(4), and the compactness established above. It thus has a positive minimum. Combining with (13) yields the global lower bound in (1) for \(R=1\). For the upper bound, all even terms of (4) other than the constant have degrees at least two in \(f\), and the admissible \(\|f\|\) is uniformly bounded; the derivative norm bound and the bounded cosine transform thus give \(\operatorname{osc}g_k\le C\|f\|_\infty^2\) on the entire compact admissible class. Scaling \(K\) by \(1/R\) divides the support and its \(f\) by \(R\), and the girths by \(R^k\); translates have no effect. This proves (1).

For sharpness, choose any nonzero \(\phi\in\mathcal F_L\), and consider \(h_\epsilon=1+\epsilon\phi\) for sufficiently small positive \(\epsilon\). These are support functions of convex bodies of constant width two. Indeed their spherical curvature matrix \(I+\epsilon(\nabla^2_S\phi+\phi I)\) is uniformly positive definite for small \(\epsilon\), which makes the homogeneous extension convex off zero, and it is convex across any line through zero because \(h_\epsilon(u)+h_\epsilon(-u)=2>0\). More explicitly, along every affine line not through zero its second derivative is nonnegative by positive tangential Hessian and radial kernel, and along radial lines the positive width gives the increasing-slope condition, hence convexity globally. A finite continuous positively homogeneous convex function is the support function of a compact convex body. Positivity of \(h_\epsilon\) for small \(\epsilon\) also ensures a common inner ball. Their width is exactly two by oddness. For this family \(\|f_\epsilon\|=\epsilon\|\phi\|\), and (1) gives \(\operatorname{osc}g_k=\Theta(\epsilon^2)\).

The Hausdorff distance to a translate of the radius-one ball is \(\|h_\epsilon-1-a'\cdot u\|_\infty\). The infimum over \(a'\) equals \(\epsilon\operatorname{dist}(\phi,\mathcal H_1)\), which is a fixed positive multiple of \(\epsilon\), since \(\mathcal H_1\) is closed and does not contain \(\phi\). Thus no inverse modulus of order \((\operatorname{osc} g_k)^\alpha\) with fixed constant and \(\alpha>1/2\) works even on this band. The upper inverse modulus of exponent \(1/2\) follows from (1) directly. This proves sharpness for every nontrivial finite band and every \(k\) in the theorem.

## 6. Prior boundary

This is a restricted all-band theorem, not a solution to the unrestricted high-dimensional Nakajima problem. Howard (2006) proves the unrestricted \(2\)-brightness result, by restricting to three-dimensional projections; Howard–Hug (2006/2007) Theorems 1.2–1.3 cover the specified middle and lower projection orders, and Haab's smooth curvature/umbilic result is relevant to the \((n-2)\)-brightness case. Their scope concerns full \(k\)-plane projection volumes, not merely \(V_k\) of hyperplane projections. Gardner's September 2026 update explicitly describes older Firey questions about constant \(i\)-girth versus \(i\)-brightness and reports AI-generated tentative counterexamples without the additional constant-width-plus-finite-band restriction here. The new rigidity and sharp modulus exploit exactly that restriction via the top-degree coefficient (9); no claim is made that it extends to infinite-dimensional harmonic support spaces, nor that the constants stay uniform as \(L\to\infty\). Classical curvature density, Cauchy/Steiner, Kubota, Funk–Hecke and finite-dimensional harmonic decomposition are all credited tools, not novel components.



## Final independent verification receipt
Root and independent comb and prior reviewers cold reconstructed the complete finite-band theorem and sharpness and report HARD. The exact Howard–Hug primary Theorems 1.1–1.3 and discussion of the still-open unrestricted high-dimensional brightness case, Haab's smooth umbilic antecedent, and the Gardner 2026 update pp.9–10 were directly checked. Fresh current searches yielded no exact finite-band all-girth theorem; live WRS 14,045 / AIRR 5,298 broad Nakajima, polynomial support and girth aliases contained no exact match. Root fresh canonical 7ea964c3 own scan found only distinct relative Nakajima Cartesian-product counterexamples. The scope remains strictly finite spherical-polynomial support and constants depending on the fixed band. The internal mathematical audits are not external peer review.

