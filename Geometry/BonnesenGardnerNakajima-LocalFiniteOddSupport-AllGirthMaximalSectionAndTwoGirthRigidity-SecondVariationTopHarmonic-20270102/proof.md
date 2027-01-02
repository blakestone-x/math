# Local rigidity at the ball from a constant girth and maximal sections, or two distinct constant girths

January 2, 2027. Restricted finite odd-spectrum theorem, with arbitrary even support.

## 1. Results and scope

Let \(K\subset\mathbb R^n\), \(n\ge3\), be a convex body with support function \(h\) on the sphere. Define
\[
     g_i(K,u)=V_i(K|u^\perp),\quad 1\le i\le n-1,\qquad
     M(K,u)=\max_{t\in\mathbb R} V_{n-1}(K\cap(u^\perp+t u)).
\]
The first is the \(i\)-th girth; the second is the maximal hyperplane section (inner section) function. In particular \(g_1\) is the first intrinsic volume of the shadow, and \(g_{n-1}\) is ordinary brightness. When the width is constant, \(g_1\) is constant, and conversely by the classical cosine transform characterization. Constant \(i\)-brightness (constant \(i\)-volume of every \(i\)-dimensional projection) implies constant \(i\)-girth by Kubota averaging, but the converse is not assumed.

Fix \(n\ge3\), \(\alpha\in(0,1)\), and an integer \(D\ge3\). Translate and scale the body so that its support has zero first harmonic and spherical mean one. We assume its odd support part has harmonic degrees \(3,5,\ldots\le D\), but impose no spectral bound at all on the even part. The support itself is assumed to be \(C^{2,\alpha}\) and close to the constant one in that norm.

**Theorem 1 (local two-invariant rigidity).** There exists \(\delta=\delta(n,\alpha,D)>0\) such that if
\(\|h-1\|_{C^{2,\alpha}}<\delta\) and the odd support has the aforementioned finite spectrum, then each of the following hypotheses forces \(h=1\) (thus the original body was a ball):
* the maximal section function \(M(K,\cdot)\) and any one girth \(g_i(K,\cdot)\), \(1\le i\le n-1\), are both constant;
* two distinct girths \(g_i(K,\cdot)\) and \(g_j(K,\cdot)\), \(1\le i<j\le n-1\), are both constant.

The constants in each individual assertion need not coincide or take the ball's normalized value. A single \(\delta\) may be chosen for the finite set of indices. The conclusion is invariant under the initial translation and scaling.

The first assertion for \(i=n-1\) is a local finite-odd-band case of Bonnesen's old constant brightness/constant maximal-section question (1926), as recorded in Gardner's *Geometric Tomography*, Problem 8.9(ii) and the actual September 2026 Update v3, printed p.37, which says this and part (iii) remain open. It extends to arbitrary single girth, including constant width plus constant maximal sections. The second assertion is a local result for simultaneous constant girths, a version of the modified Problem 3.9/Nakajima questions; established unrestricted cases (e.g. width and brightness in dimension three) are credited and are not claimed here as new.

The proof does not establish any result about an arbitrary infinite odd spectrum or nonlocal bodies. Unlike a full finite-support result, the even support here can be infinite; it is determined to second order by the constant-girth equation. The proof uses the highest harmonic of a quadratic obstruction and a uniform finite-dimensional compactness argument, rather than assuming a fixed analytic deformation or just showing nonzero second variation along a given path.

## 2. Constant girth equation and its even correction

Write \(m=n-1\), and for a spherical function \(a\) write
\[
 B_a=\nabla^2_S a+aI,\qquad \mathscr L a=\operatorname{tr} B_a=\Delta_S a+ma.
\]
For a \(C^{2,\alpha}\) support sufficiently close to one, \(B_h>0\). The identity
\[
       g_i(K,u)=\frac1{2\kappa_{m-i}}
                    \mathcal C[\sigma_i(B_h)](u),
       \qquad
       \mathcal C b(u)=\int_S |u\cdot v|b(v)\,dS(v)
 \tag{1}
\]
follows by comparing Cauchy's brightness formula for \(K+t B^n\) with its projected Steiner polynomial, as in our previous companion [N1]. Here \(\kappa_j\) is the volume of the Euclidean \(j\)-ball and the spherical measure is ordinary area. The cosine transform kills odd functions and has nonzero eigenvalue at every even harmonic degree (classical Funk–Hecke); on \(L^2\), harmonic decomposition shows that a constant output implies a constant even part of the input, with no finite-spectrum assumption. In particular the condition that \(g_i\) is constant is equivalent to
\[
                           \mathcal P\sigma_i(B_h)=0,
 \tag{2}
\]
where \(\mathcal P\) denotes the orthogonal parity/mean projection
\(\mathcal P a(u)=(a(u)+a(-u))/2-\operatorname{avg}_S a\).
It is a bounded linear operator on \(C^{0,\alpha}(S)\).

With the normalization above, write
\[
                 h=1+E+f,\qquad E\text{ even of mean zero},\quad
                 f\text{ odd, in the stated finite band}.
 \tag{3}
\]
The operator \(\mathscr L:C^{2,\alpha}_{e,0}\to C^{0,\alpha}_{e,0}\) is an isomorphism on the even mean-zero spaces. Indeed the only kernel of \(\mathscr L\) among all harmonics is degree one, excluded here; the possible degree-zero harmonic is excluded as well in the normalized spaces. The Laplace elliptic Schauder estimates and solvability (or the spectral inverse plus elliptic regularity) give a bounded inverse between these Hölder spaces. Explicitly the eigenvalue at degree \(\ell\) is
\[
                m-\ell(\ell+n-2)=(1-\ell)(\ell+m).
 \tag{4}
\]
We use the standard Schauder estimate \(\|E\|_{C^{2,\alpha}}\le C\|\mathscr L E\|_{C^{0,\alpha}}\) on this fixed closed parity/mean subspace.

Expanding the elementary symmetric polynomial at the identity gives, for \(A=B_E+B_f\),
\[
 \sigma_i(I+A)=\binom mi
       +\binom{m-1}{i-1}\operatorname{tr} A
       +\binom{m-2}{i-2}\sigma_2(A)
       +\sum_{k=3}^i\binom{m-k}{i-k}\sigma_k(A);
 \tag{5}
\]
the terms with \(k>i\) are omitted, and the quadratic coefficient is interpreted as zero for \(i=1\). The curvature of an even support is even and of an odd support is odd under the identification of tangent spaces at \(u,-u\), by the isometry property of the spherical Hessian. Consequently in (2), the linear term in \(f\) vanishes. Denote \(\|\cdot\|_{C^{2,\alpha}}\) by \(\|\cdot\|_*\). Polynomial estimates in the Banach algebra of \(C^{0,\alpha}\) matrix functions and the Schauder inverse give, uniformly for \(\|E\|_*+\|f\|_*\) small,
\[
        \|E\|_*\le C\bigl(\|E\|_*+\|f\|_*\bigr)^2 .
\]
Using \((a+b)^2\le2a^2+2b^2\) and absorbing the first square for sufficiently small \(\|E\|_*\), we obtain
\[
                              \|E\|_*\le C'\|f\|_*^2 .
 \tag{6}
\]
Thus if \(f=0\), already one constant girth forces \(E=0\) in this neighborhood.

For \(f\ne0\), put \(\varepsilon=\|f\|_*\), \(F=f/\varepsilon\) and \(G=E/\varepsilon^2\). The finite-dimensional unit sphere of the odd band is compact; (6) bounds \(G\) in \(C^{2,\alpha}\). In any sequence with \(\varepsilon\to0\), pass to a subsequence with \(F\to F_*\) in the finite band (and therefore in every smooth norm); \(\|F_*\|_*=1\). Divide the constant-girth equation (2),(5) by \(\varepsilon^2\). Its quadratic term tends to \(\mathcal P\sigma_2(B_{F_*})\) in \(C^{0,\alpha}\) because \(B_E=O(\varepsilon^2)\) and \(B_f=\varepsilon B_F\). All higher terms are \(O(\varepsilon^3)\) before dividing, by (6), including any allowed even terms. The ratio of the quadratic to linear scalar coefficients in (5) is \((i-1)/(m-1)\) for all \(1\le i\le m\), interpreted as zero at \(i=1\). By the bounded inverse it follows that \(G\to G_*\) in \(C^{2,\alpha}\), with the exact equation
\[
                  \mathscr L G_*
                  =-\frac{i-1}{m-1}\mathcal P\sigma_2(B_{F_*}) .
 \tag{7}
\]
In particular \(G_*\) is uniquely specified by its mean zero and parity, and is itself a spherical polynomial, because the right side is a spherical polynomial and the inverse is diagonal by (4). No implicit-function theorem or regularity of a parameter-dependent exact solution is needed for this conclusion.

## 3. The highest-degree correction

We recall and derive the precise top quadratic term. Let \(F_*\) have highest nonzero harmonic degree \(d\), an odd integer at least three, with top homogeneous harmonic polynomial \(P_d\). Write
\[
                         T_d=\operatorname{proj}_{2d}(P_d^2|_S)
\]
for its harmonic degree-\(2d\) component, which is nonzero: the Fischer decomposition implies that a homogeneous polynomial has zero highest harmonic iff it is divisible by \(Q(x)=x\cdot x\); \(Q\) is irreducible and prime for \(n\ge3\); a nonzero harmonic polynomial is not divisible by \(Q\), so neither is its square. This is the same harmonic divisibility idea as in [N1].

On tangent spaces,
\[
 B_{P_\ell}=(D^2P_\ell)|_{u^\perp}+(1-\ell)P_\ell I.
\]
The trace of the ambient compression is \(\ell(1-\ell)P_\ell\), by harmonicity and Euler's homogeneous identity. The term \(\sigma_2((D^2P_d)|_{u^\perp})\) has ambient polynomial degree at most \(2d-2\). For example it is \(u^{\mathsf T}N_2(D^2P_d)u\), with \(N_2\) the quadratic Newton matrix, hence the bound from the two Hessians and two extra \(u\)'s. The same bookkeeping for any pair of harmonics of degrees \(\ell,r\) shows no contribution exceeds nominal degree \(\ell+r\), with a strict loss of two for the compressed Hessian–Hessian term. Thus at harmonic degree \(2d\) only the scalar square and scalar-times-compressed-trace terms from the top degree \(d\) occur. Their coefficient is
\[
 \begin{split}
 \operatorname{proj}_{2d}\sigma_2(B_{F_*})
      &=(1-d)^2\left[\binom m2+d\binom{m-1}{1}\right]T_d\\
      &=\frac{(d-1)^2(m-1)(2d+m)}2\,T_d .
 \end{split}
 \tag{8}
\]
It also follows that \(\sigma_2(B_{F_*})\) has no harmonics beyond degree \(2d\); therefore \(G_*\) from (7) is supported on degrees at most \(2d\). The degree-\(2d\) eigenvalue of \(\mathscr L\) is \((1-2d)(2d+m)\). Equation (7),(8) give
\[
                  \operatorname{proj}_{2d}G_*
                          =\frac{(i-1)(d-1)^2}{2(2d-1)}\,T_d .
 \tag{9}
\]

This immediately proves the second assertion of Theorem 1. Otherwise there is a sequence of normalized nonball supports (3) tending to one in the indicated norm, with two distinct constant girths. There are only finitely many index pairs, so pass to a sequence with fixed \(i<j\). A constant girth gives (6), so \(f\ne0\) along this nonball sequence. Use the common normalized limits described above. Equation (9) for \(i\) and \(j\) gives different scalar multiples of the same nonzero \(T_d\) for the same \(G_*\), a contradiction.

We next use the maximal-section invariant instead of the second girth.

## 4. Uniform expansion of maximal sections with the optimizing offset

Suppose a sequence of normalized supports of nonball bodies obeys (3), \(h\to1\) in \(C^{2,\alpha}\), and has constant \(g_i\). It suffices to exclude the sequence where \(M(K,\cdot)\) is also constant. As above use \(\varepsilon=\|f\|_*\to0\), \(F=f/\varepsilon\to F_*\) in the bounded finite band, \(G=E/\varepsilon^2\to G_*\) in \(C^{2,\alpha}\). To avoid extra subscripts we write all expansions for a general member of this sequence, so
\[
                         h=1+\varepsilon F+\varepsilon^2G .
 \tag{10}
\]
All the estimates below are uniform in the sequence and in the spherical directions. In particular \(F\) has uniformly bounded derivatives of every required order because its band and norm are fixed, and \(G\) is bounded in \(C^{2,\alpha}\). The bodies contain and are contained in the balls of radii \(1-C\varepsilon,1+C\varepsilon\) about the origin.

### 4.1. Support-to-radial expansion

Let \(\rho(w)\) be the radial boundary function. The support parametrization is \(x=h(\nu)\nu+\nabla h(\nu)\), where \(\nu\) is the unit outward normal at that boundary point. The map \(\nu\mapsto x/|x|\) is a diffeomorphism in the present uniformly strictly convex, origin-interior neighborhood (the radial graph has one positive endpoint in each direction, and the differential of the support parametrization is the positive matrix \(B_h\); the projection from its tangent space to the spherical tangent space at \(w=x/|x|\) is invertible since \(w\cdot\nu=h(\nu)/|x|>0\)). Its first expansion is \(w=\nu+\varepsilon\nabla F(\nu)+O(\varepsilon^2)\), uniformly. Inverting this relation using the bounded second derivatives of \(F\) gives
\[
                       \nu=w-\varepsilon\nabla F(w)+O(\varepsilon^2).
\]
All vector errors here are in ambient Euclidean coordinates. Taking the length of \(x\) and expanding \(h(\nu)\) using (10) produces
\[
              \rho(w)=1+\varepsilon F(w)
                  +\varepsilon^2\left(G(w)-\tfrac12|\nabla F(w)|^2\right)
                  +O(\varepsilon^3) .
 \tag{11}
\]
Indeed \(|x|=h(\nu)+|\nabla h(\nu)|^2/(2h(\nu))+O(\varepsilon^4)\), while
\(F(\nu)=F(w)-\varepsilon|\nabla F(w)|^2+O(\varepsilon^2)\) and
\(G(\nu)=G(w)+O(\varepsilon)\). There is no assumed \(C^3\) bound on \(G\).
For the radial derivative, the tangent condition for the radial graph is
\[
 \nabla_S\rho(w)=-\frac{\rho(w)(\nu-(\nu\cdot w)w)}{\nu\cdot w}
                       =\varepsilon\nabla F(w)+O(\varepsilon^2).
 \tag{12}
\]
This follows by differentiating \(\rho(w)w\) in a spherical tangent direction and taking the scalar product with \(\nu\). Thus we have the needed \(C^1\) control without differentiating (11) to a higher order.

### 4.2. Uniform position of the maximizing slice

Let \(u\in S^{n-1}\). For a fixed sufficiently small \(t_0>0\), all centers \(tu\) with \(|t|\le t_0\) are interior. The section's polar radius in direction \(v\in S\cap u^\perp\) from that center is the unique \(s(t,u,v)>0\) solving
\[
                  \sqrt{t^2+s^2}
                      =\rho\big((tu+sv)/\sqrt{t^2+s^2}\big).
 \tag{13}
\]
The enclosing balls show uniformly \(s=\sqrt{1-t^2}+O(\varepsilon)\) there. By (12), the derivative with respect to \(s\) of the difference of the left and right sides in (13) is uniformly positive (its ball value is \(s/\sqrt{t^2+s^2}\ge c>0\)). Implicit differentiation in \(t\) therefore gives
\[
               \partial_t s(t,u,v)=-t/\sqrt{1-t^2}+O(\varepsilon)
                 \quad (|t|\le t_0)
\]
uniformly, equivalently \(-t/s+O(\varepsilon)\).
Writing
\[
                    A(u,t)=\frac1m\int_{S\cap u^\perp}s(t,u,v)^m\,dS_{m-1}(v)
\]
for the section area, one gets \(\partial_t A(u,t)=\partial_t A_{\rm ball}(u,t)+O(\varepsilon)\) uniformly on this interval. The ball section is \(\kappa_m(1-t^2)^{m/2}\), so its derivative there equals \(-m\kappa_m t(1-t^2)^{m/2-1}\).

Every maximizing section lies in \(|t|<t_0\) for small \(\varepsilon\), uniformly in \(u\): the outer ball has all sections with \(|t|\ge t_0\) bounded above by
\(\kappa_m((1+C\varepsilon)^2-t_0^2)_+^{m/2}\), strictly below the central section of the contained ball when \(\varepsilon\) is small. A maximizing section exists (e.g. upper semicontinuity in the bounded offset interval for a compact body; the present strictly convex body in fact has continuous section area). Its derivative vanishes in this interior interval. The preceding derivative estimate and the displayed ball derivative now give the uniform bound
\[
                         |t_{\max}(u)|\le C_0\varepsilon.
 \tag{14}
\]
We do not assume unique maximizers.

### 4.3. The actual maximized expansion

For \(|\tau|\) uniformly bounded set \(t=\varepsilon\tau\). Substituting (11) into (13) yields
\[
 \begin{split}
 s(\varepsilon\tau,u,v)
  ={}&1+\varepsilon F(v)\\
       &+\varepsilon^2\left(G(v)-\tfrac12|\nabla F(v)|^2
                +\tau\,\partial_u F(v)-\tfrac12\tau^2\right)
              +O(\varepsilon^3),
 \end{split}
 \tag{15}
\]
where \(\partial_u F(v)=\nabla_S F(v)\cdot u\) is the tangent derivative at \(v\) (as \(u\perp v\)). To verify (15) explicitly, the initial ball bounds give \(s=1+O(\varepsilon)\) on these offsets. Then the left side of (13) before taking the radius is
\(\sqrt{\varepsilon^2\tau^2+s^2}=s+\varepsilon^2\tau^2/2+O(\varepsilon^3)\),
and its spherical direction on the right is \(v+\varepsilon\tau u+O(\varepsilon^2)\). Expand the uniformly smooth \(F\) to first order at \(v\), and use the first-order Lipschitz bound for \(G\) and \(|\nabla F|^2\); rearranging gives (15) and its uniform error.

Define the probability equatorial transforms
\[
    \mathcal R a(u)=\operatorname{avg}_{v\in S\cap u^\perp}a(v),\qquad
    \mathcal T a(u)=\operatorname{avg}_{v\in S\cap u^\perp}\partial_u a(v).
 \tag{16}
\]
Write \(\omega_{m-1}=m\kappa_m\) for the area of the unit sphere \(S^{m-1}\). Raising (15) to power \(m\), integrating, and using that \(F\) is odd, hence \(\mathcal R F=0\), gives
\[
 \begin{split}
 A(u,\varepsilon\tau)
     =\kappa_m+\omega_{m-1}\varepsilon^2\bigg[
        \mathcal R\left(G-\tfrac12|\nabla F|^2+\tfrac{m-1}2 F^2\right)
               +\tau\,\mathcal T F-\tfrac12\tau^2
                  \bigg]+O(\varepsilon^3).
 \end{split}
 \tag{17}
\]
The quadratic in brackets has its maximum in \(\tau\) at \(\tau=\mathcal T F(u)\), which is uniformly bounded because \(F\) is bounded in \(C^1\). By (14), every true maximizing offset has bounded \(\tau\). Applying the uniform expansion to such a maximizer yields the upper bound with the quadratic's optimum, and taking the test offset \(\varepsilon\mathcal T F(u)\) yields the same lower bound. Therefore the precise maximized expansion is
\[
 M(K,u)=\kappa_m+\omega_{m-1}\varepsilon^2
     \left[
        \mathcal R\left(G-\tfrac12|\nabla F|^2+\tfrac{m-1}2 F^2\right)
                       +\tfrac12(\mathcal T F)^2
     \right]+O(\varepsilon^3),
 \tag{18}
\]
uniformly in \(u\). In particular if each \(M(K,\cdot)\) is constant along the sequence, passing to the limit after subtraction of \(\kappa_m\) and division by \(\omega_{m-1}\varepsilon^2\) shows that the spherical polynomial
\[
 W(u)=\mathcal R\left(G_*-\tfrac12|\nabla F_*|^2+\tfrac{m-1}2F_*^2\right)(u)
                              +\tfrac12(\mathcal T F_*(u))^2
 \tag{19}
\]
must be constant. We will contradict this at its highest candidate degree \(2d>0\).

## 5. Exact Gegenbauer obstruction

Let \(p_l(t)\) denote the normalized zonal Gegenbauer polynomial in dimension \(n\),
\[
             p_l(t)=C_l^{(n-2)/2}(t)/C_l^{(n-2)/2}(1).
\]
The probability spherical latitude mean at \(u\), mapping a function \(a\) to the mean of \(a(tu+\sqrt{1-t^2}\,v)\) over \(v\perp u\), has multiplier \(p_l(t)\) at spherical harmonic degree \(l\). This is the standard latitude Funk–Hecke formula: the map is rotation-equivariant, scalar on an irreducible harmonic space, and evaluating the normalized zonal harmonic around \(u\) identifies the scalar. Its value at zero is \(\mathcal R\); its derivative at zero on our finite polynomial is exactly \(\mathcal T\), by differentiating the argument in direction \(u\). Thus \(\mathcal R\) has multiplier \(p_l(0)\) and \(\mathcal T\) has multiplier \(p_l'(0)\).

For homogeneous \(P_d\), on the sphere,
\[
 |\nabla_S P_d|^2=|\nabla_{\mathbb R^n}P_d|^2-d^2P_d^2 .
\]
The first term has degree \(2d-2\), and the cross terms involving lower harmonics of \(F_*\) have degree at most their nominal sum, strictly below \(2d\) (the same identity by polarization applies to unequal homogeneous degrees). Therefore
\[
    \operatorname{proj}_{2d}|\nabla F_*|^2=-d^2 T_d,\quad
    \operatorname{proj}_{2d}F_*^2=T_d,\quad
    \operatorname{proj}_{2d}(\mathcal T F_*)^2=(p_d'(0))^2T_d .
\]
Using the even correction (9), the degree-\(2d\) component of (19) is exactly
\[
 \operatorname{proj}_{2d}W
   =\frac12\left[
      p_{2d}(0)\left(d^2+n-2+\frac{(i-1)(d-1)^2}{2d-1}\right)
       +(p_d'(0))^2
     \right]T_d .
 \tag{20}
\]
Here \(m-1=n-2\). There are no unaccounted contributions from higher harmonics of \(G_*\), since (7) restricted it to degree at most \(2d\).

### Lemma (strict numerical sign in every dimension)

For every odd \(d\ge3\) and \(n\ge3\),
\[
              p_{2d}(0)<0,\qquad
                 \frac{(p_d'(0))^2}{|p_{2d}(0)|}<d^2+n-2 .
 \tag{21}
\]

*Proof.* The standard normalized Gegenbauer coefficients, obtained either from its generating function \((1-2tz+z^2)^{-(n-2)/2}=\sum_l C_l^{(n-2)/2}(t)z^l\) and value at \(t=1\), or directly by the zonal harmonic recurrence, give for \(s\ge0\)
\[
 p_{2s}(0)=(-1)^s\frac{(2s-1)!!}{\prod_{r=0}^{s-1}(n-1+2r)},\qquad
 p_{2s+1}'(0)=(-1)^s\frac{(2s+1)!!}{\prod_{r=0}^{s-1}(n-1+2r)}.
 \tag{22}
\]
Empty products are one, including \((-1)!!=1\). For clarity these identities follow immediately by substituting \(t=0\) or differentiating the generating function at zero and dividing by \(C_l^\gamma(1)=(2\gamma)_l/l!\), where \(\gamma=(n-2)/2>0\); the factors of two cancel to the displayed products.

Since \(d\) is odd, (22) proves the first sign in (21). Put \(R_d=(p_d'(0))^2/|p_{2d}(0)|\). The same products give
\[
 R_3=\frac35\frac{(n+1)(n+3)}{n-1}
        < n+7=3^2+n-2
\]
because \(5(n-1)(n+7)-3(n+1)(n+3)=2(n+11)(n-2)>0\).
For the successive odd degrees (22) gives
\[
 \frac{R_{d+2}}{R_d}
 =\frac{(d+2)^2(n+2d-1)(n+2d+1)}
        {(n+d-2)^2(2d+1)(2d+3)}
 \le\frac{(d+2)^2+n-2}{d^2+n-2}.
 \tag{23}
\]
Here is a direct exact algebraic verification of the only inequality in this induction. Multiply by the positive denominators. The right-hand numerator minus the left-hand numerator is
\[
 \begin{split}
 &((d+2)^2+n-2)(n+d-2)^2(2d+1)(2d+3)\\
 &\qquad -(d^2+n-2)(d+2)^2(n+2d-1)(n+2d+1).
 \end{split}
\]
Writing \(x=n-3\ge0\), ordinary multiplication gives the polynomial
\[
 \begin{split}
 &(4d^5+31d^4+78d^3+70d^2+2d-17)\\
 &+x(4d^5+34d^4+102d^3+119d^2+28d-23)\\
 &+x^2(3d^4+24d^3+52d^2+30d-7)\\
 &+x^3(3d^2+4d-1).
 \end{split}
\]
Every parenthesis is strictly positive for \(d\ge3\), since the negative constant is strictly dominated even by its positive quadratic (or higher) term. This proves (23) with no asymptotic estimate. Induction from \(d=3\) now yields \(R_d<d^2+n-2\) for every odd \(d\ge3\), proving (21). □

Since \(i\ge1\), the additional term \((i-1)(d-1)^2/(2d-1)\) inside the parentheses in (20) is nonnegative. The strict inequality (21) consequently makes the entire scalar bracket in (20) strictly negative, in every dimension and for every permitted \(i\). As \(T_d\ne0\), \(W\) cannot be constant. This contradicts (19) and excludes every hypothetical nonball sequence approaching the ball under the first assertion's hypotheses.

A contradiction by sequences gives an actual positive neighborhood radius: otherwise for every positive integer \(j\) one could choose a violating body with \(\|h-1\|_*<1/j\). Such a sequence was excluded. The finite number of possible indices permits taking the minimum of the radii. Together with the two-girth argument of Section 3 this proves Theorem 1 completely.

## 6. Sources and boundary of the claim

[B] T. Bonnesen, *Om Minkowskis uligheder for konvekse legemer*, Mat. Tidsskr. B (1926), 74–80 (bibliographic record in the cited RYZ survey). The constant inner section plus constant brightness question is explicitly recorded in D. Ryabogin, V. Yaskin, and A. Zvavitch, *Harmonic Analysis and Uniqueness Questions in Convex Geometry*, Question 10, printed p.7, https://www.math.ualberta.ca/~vladyaskin/papers/RYZ_survey.pdf . It is also stated in R. J. Gardner, D. Ryabogin, V. Yaskin and A. Zvavitch, *A problem of Klee on inner section functions of convex bodies*, J. Differential Geometry 91 (2012), 261–279, final discussion, https://projecteuclid.org/journals/journal-of-differential-geometry/volume-91/issue-2/A-problem-of-Klee-on-inner-section-functions-of-convex/10.4310/jdg/1344430824.pdf . The known equal-numerical-value case is not claimed here; we allow the two constants to be different.

[G] R. J. Gardner, *Geometric Tomography, Second Edition, Corrections and Update*, version 3.0, September 14, 2026, actual printed p.37, report on Problem 8.9, and printed pp.9–10 on projection functions. https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf . The update reports the nonuniqueness antecedent for part (i) and explicitly leaves parts (ii),(iii) open. The theorem here is restricted local rigidity for part (ii), not a resolution of the unrestricted question or part (iii).

[N1] B. Stone, *The Nakajima problem on every finite spherical-harmonic band: all girths, exact rigidity and sharp square-root stability*, January 2, 2027, https://github.com/blakestone-x/math/blob/f1d48764/Geometry/NakajimaHowardHug-ConstantWidthFiniteHarmonicSupport-AllGirthRigidity-SharpSquareRootStability-20270102/proof.md . Previous constant-width finite harmonic support result, whose cosine/curvature and Newton-degree identity is credited; its proof of the needed degree-two special case is reproduced in Section 3. That result assumes constant width and therefore a finite *full* support. We do not import any unrestricted two-girth conclusion from it.

[N2] B. Stone, *Exact harmonic degree of the curvature and girth of a spherical-polynomial support function*, January 2, 2027, separate companion dealing with global single-girth rigidity for finite *full* support. No part of the present local proof requires a finite even support or uses that conclusion.

[H] R. Howard, *Convex bodies of constant width and constant brightness*, Advances in Mathematics 204 (2006), 241–261; R. Howard and D. Hug, *Nakajima's problem: convex bodies of constant width and constant brightness*, Mathematika 54 (2007), 15–24, https://people.math.sc.edu/howard/Reprints/nakajima.pdf . Classical known unconditional cases; no first claim in those regimes. The distinction between lower brightness and lower girth is as in Gardner [G].

[Ki] M. Kiderlen, *Stability results for convex bodies in geometric tomography*, Thiele Research Report 2007, section on area measures and projection intrinsic volumes and cosine multipliers, https://pure.au.dk/ws/files/34828043/imf_thiele_2007_04.pdf#page=17 . Classical Cauchy/Steiner transform and its harmonic behavior.

The classical inputs in this manuscript are the cosine and latitude Funk–Hecke multipliers, elliptic Schauder inversion for \(\Delta_S+m\) on even mean-zero functions, the support/radial parametrization, and classical Fischer decomposition. The explicit uniform optimized-offset expansion and quadratic top harmonic sign are given in full. The theorem does not extend to arbitrary smooth infinite odd support, nor does it exclude distant from ball examples even with finite odd support.

## Adjacent current antecedent and verification

Zixuan He, *What maximal section perimeters fail to determine*, WRS-P004127, v1, December 7, 2026, https://worldresearchstate.com/research/papers/WRS-P004127/v/1/ , actual abstract. This adjacent work treats maximal section **perimeters** in three dimensions, a local onto-profile result near the ball with prescribed small odd harmonics, and a weighted circle-transform/implicit procedure for that different invariant. It is credited for the nearby local-parameter and maximizing-offset setting, not claimed as the present maximal section volume plus simultaneous constant-girth rigidity or the fixed-odd area measure uniqueness theorem.

Three independent cold mathematical reconstructions by comb, discovery, and prior found no gap in the respective proof here. Focused independent current source searches and refreshed native dual AIRR (5,394 entries) and WRS (14,045 entries) screening on January 2, 2027 found no exact match for this restricted scope; the closest distinct antecedent is explicitly credited above. These are internal proof checks and scoped prior screening, not external peer review or exhaustive priority certification.
