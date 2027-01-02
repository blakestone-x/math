# Fourier mean bodies: a sharp isoperimetric identity at the midpoint, and full supercritical counterexamples

## 1. Source, question and results

Dylan Langharst, Auttawich Manui and Artem Zvavitch, *On the Fourier Mean Bodies of a Convex Body*, arXiv:2601.20117v3, 17 November 2026, actual PDF https://arxiv.org/pdf/2601.20117v3, Definition 2 (p.6), Theorems C and 15 (pp.11–12), prove the affine inequality
\[
 |K|^{(p-n)/p}|F_p K|
   \le |B|^{(p-n)/p}|F_p B|
 \tag{1}
\]
for \(0<p\le1\) when \(n/p\in\mathbb N\), with equality exactly for ellipsoids. They explicitly ask after Theorem 15 whether (1) can hold for any \(p>1\). Their affine functional is defined and finite for \(0<p<n+1\) (Proposition 3). Here \(|\cdot|\) denotes n-dimensional volume, \(B=B_2^n\), and the Fourier transform convention is \(\widehat f(\xi)=\int_{\mathbb R^n}e^{-i\langle x,\xi\rangle}f(x)\,dx\). The radial Fourier mean body is
\[
 \rho_{F_pK}(u)^p=\frac p{|K|}\int_0^\infty|\widehat{\mathbf1_K}(ru)|^2r^{p-1}\,dr .
 \tag{2}
\]
Write \(\mathcal Q_p(K)=|K|^{(p-n)/p}|F_pK|\).

**Theorem A (sharp affirmative regime).** For every \(n\ge2\), \(p=n/2\), one has the exact identity
\[
 |F_{n/2}K|=(2\pi)^n |R_{n/2}K|,
 \tag{3}
\]
where \(R_pK\) are the Gardner–Zhang radial mean bodies, in the cited source's normalization. Consequently (1) holds at \(p=n/2\) with equality if and only if K is an ellipsoid. In particular for \(n\ge3\) this gives an affirmative answer to the authors' question at an exponent strictly greater than 1. At \(p=n\), the identity \(|F_nK|=(2\pi)^n\) was already established in their Proposition 3 and is only recalled for context.

**Theorem B (sharp supercritical obstruction).** For every \(n\ge2\) and every fixed \(p\in(n,n+1)\), there are real-analytic, positive-curvature convex bodies \(K_\varepsilon\) of constant width, arbitrarily close in the smooth topology to B, for which
\[
 \mathcal Q_p(K_\varepsilon) >
 \mathcal Q_p(B).
 \tag{4}
\]
In fact the relative gain is at least \(c_{n,p}\varepsilon^2\) for all sufficiently small nonzero \(\varepsilon\), with a positive constant. The family can be taken with support function \(1+\varepsilon Y_3\), where \(Y_3\) is any nonzero real spherical harmonic of degree 3. In particular these witnesses are not centrally symmetric; no failure of (1) under central symmetry is claimed.

**Theorem C (sharp endpoint curvature limit).** For every smooth strictly convex K with every principal curvature positive,
\[
 \lim_{p\uparrow n+1}
 (n+1-p)^{n/p}\mathcal Q_p(K)
 =\frac{[(n+1)(2\pi)^{n-1}]^{n/(n+1)}}{n}
  |K|^{-(n-1)/(n+1)}
 \int_{S^{n-1}} [f_K(u)+f_K(-u)]^{n/(n+1)}\,du ,
 \tag{5}
\]
where \(f_K\) is the curvature density of the surface area measure in normal coordinates. The right side is strictly larger than its value for B on the same nontrivial constant-width perturbations for small \(\varepsilon\). This provides an independent endpoint version of the obstruction and identifies its geometric source.

These results do not classify the intermediate exponents \(1<p<n\) beyond the exact midpoint, nor assert nonexistence of global maximizers in the supercritical range. The answer to the literal existence question is yes in dimensions at least 3, while no exponent above n in the finite-volume range can satisfy the proposed inequality.

## 2. Midpoint identity by homogeneous Fourier Plancherel

For a function \(g:S^{n-1}\to\mathbb C\), extend it homogeneously by \(G(x)=|x|^{-n/2}g(x/|x|)\) on \(\mathbb R^n\setminus\{0\}\), interpreted as a tempered distribution (locally integrable for continuous g). The homogeneous Fourier transform acts on a spherical harmonic \(Y_\ell\) of degree \(\ell\) by the well-known formula
\[
 \widehat{|x|^{-a}Y_\ell(x/|x|)}
  =i^{-\ell}2^{\,n-a}\pi^{n/2}
   \frac{\Gamma((\ell+n-a)/2)}{\Gamma((\ell+a)/2)}
   |\xi|^{a-n}Y_\ell(\xi/|\xi|),\qquad 0<a<n.
\]
For completeness it follows by writing \(Y_\ell=P_\ell/|x|^\ell\) with \(P_\ell\) harmonic homogeneous, inserting the Gaussian Mellin representation of \(|x|^{-(a+\ell)}\), and using the Fourier transform of \(P_\ell(x)e^{-t|x|^2}\) as \(i^{-\ell}(\pi/t)^{n/2}(2t)^{-\ell}P_\ell(\xi)e^{-|\xi|^2/(4t)}\); the harmonicity eliminates all trace terms. The remaining integral is the gamma integral above. At \(a=n/2\), the ratio is exactly 1, so the spherical operator has multiplier \((2\pi)^{n/2}i^{-\ell}\) in every harmonic degree. In particular it multiplies the \(L^2(S^{n-1})\) norm by \((2\pi)^{n/2}\). The formula extends from finite sums to all square-integrable g by completeness. For clarity, convergence of their homogeneous extensions as tempered distributions follows from Cauchy–Schwarz on the sphere against the smooth angular test obtained by integrating a Schwartz function in the radial variable with weight \(r^{n/2-1}\). Thus distributional and \(L^2\) limits coincide.

Apply this to \(g(u)=\rho_{R_{n/2}K}(u)^{n/2}\), which is continuous since \(R_{n/2}K\) is a bounded star body. The source's exact Theorem 4 states
\[
 \widehat{\rho_{R_pK}^{p}}
    =\frac p{n-p}\rho_{F_{n-p}K}^{n-p}
\]
as homogeneous tempered distributions, in the convention that a radial power is extended with degree minus that power on the ambient space. At \(p=n/2\) this becomes precisely the transform at \(a=n/2\) applied to g, with no scalar factor on the right. The radial power of \(F_{n/2}K\) belongs to \(L^2(S^{n-1})\) by the finite-volume Proposition 3. Equality of homogeneous distributions implies equality of their spherical representatives (test against a nonzero compactly supported radial factor times any smooth angular function). Consequently
\[
 \int_{S^{n-1}}\rho_{F_{n/2}K}^{n}
  =(2\pi)^n \int_{S^{n-1}}\rho_{R_{n/2}K}^{n}.
\]
Divide by n to obtain (3). The exact source Theorem C, attributed to Haddad–Ludwig, asserts that for every convex body K and every \(-1<p<n\),
\[
 \frac{|R_pK|}{|K|}\le \frac{|R_pB|}{|B|},
\]
with ellipsoid equality. At \(p=n/2\), the volume factor in \(\mathcal Q_p\) is simply \(|K|^{-1}\); combine with (3) to prove Theorem A. The proof does not assume symmetry or curvature of K.

## 3. A constant-width family and uniform Fourier regularity

Fix a nonzero real degree-three spherical harmonic \(Y\), for instance the restriction of \({\rm Re}(x_1+ix_2)^3\). Let
\[
 h_\varepsilon(u)=1+\varepsilon Y(u).
\]
For all sufficiently small \(|\varepsilon|\), this is the support function of a strictly convex real-analytic body \(K_\varepsilon\) with positive principal curvatures: \(h_\varepsilon>0\), and
\(Q_\varepsilon=\nabla_S^2 h_\varepsilon+h_\varepsilon I\) is positive definite on every tangent plane. The inverse Gauss parametrization
\[
 X_\varepsilon(v)=\nabla_S h_\varepsilon(v)+h_\varepsilon(v)v
\]
is analytic, has tangential derivative \(Q_\varepsilon\), and parametrizes \(\partial K_\varepsilon\) with outer normal v. Its area element is \(f_\varepsilon(v)\,dv\), where \(f_\varepsilon=\det Q_\varepsilon>0\). By oddness of Y,
\[
 K_{-\varepsilon}=-K_\varepsilon,\qquad
 h_\varepsilon(u)+h_\varepsilon(-u)=2.
 \tag{6}
\]
Thus the bodies have constant Euclidean width.

The key technical point is a uniform second-order estimate for the directional Mellin integrals
\[
 M_{p,\varepsilon}(u)=\int_0^\infty|\widehat{\mathbf1_{K_\varepsilon}}(ru)|^2r^{p-1}\,dr.
\]
For each fixed \(0<p<n+1\),
\[
 M_{p,\varepsilon}(u)=M_{p,0}+O_{n,p,Y}(\varepsilon^2)
 \quad\text{uniformly in }u .
 \tag{7}
\]
The absence of a first-order term is not by itself sufficient without an integrable derivative estimate. We establish one using the constant-width condition, as follows.

For \(r\ge1\) the divergence theorem writes the Fourier transform as
\[
 \widehat{\mathbf1_{K_\varepsilon}}(ru)
 =-\frac1{ir}\int_{S^{n-1}}
          e^{-ir u\cdot X_\varepsilon(v)}
          (u\cdot v) f_\varepsilon(v)\,dv .
 \tag{8}
\]
Use the compensated transform
\[
 \mathcal H_\varepsilon(r,u)
  = e^{ir\varepsilon Y(u)}\widehat{\mathbf1_{K_\varepsilon}}(ru).
\]
In its boundary integral the phase is
\(\varphi_{\varepsilon,u}(v)=u\cdot X_\varepsilon(v)-\varepsilon Y(u)\).
The critical points in v are exactly \(v=u,-u\), since \(DX_\varepsilon\) maps \(T_vS^{n-1}\) invertibly to \(v^\perp\) and hence the tangential derivative of \(u\cdot X_\varepsilon\) vanishes exactly when \(u\parallel v\). At these points the two stationary values are respectively \(1,-1\), independent of \(\varepsilon\), by (6). The Hessians are respectively negative and positive definite, uniformly nondegenerate for small \(|\varepsilon|\); in tangent coordinates at \(v=\pm u\) they equal \(\mp Q_\varepsilon\). This follows by differentiating \(v\cdot DX_\varepsilon=0\).

We claim that for \(j=0,1,2\),
\[
 |\partial_\varepsilon^j\mathcal H_\varepsilon(r,u)|
   \le C_j r^{-(n+1)/2}\quad (r\ge1),
 \tag{9}
\]
uniformly in u and small \(\varepsilon\). Here are details ensuring the parameter derivatives do not introduce a nonintegrable growth. Use a smooth partition into small neighborhoods of the two critical points and their complement, transported smoothly in u on finitely many local coordinate charts of the compact sphere. On the critical neighborhoods, the smooth parameter-dependent Morse lemma changes v-coordinates so that \(\varphi=1-|w|^2/2\) or \(-1+|w|^2/2\). Because the stationary values are independent of the parameter, derivatives in \(\varepsilon\) now fall only on the smooth compactly supported amplitude and its Jacobian, with all needed seminorms uniformly bounded on the compact parameter set (shrink neighborhoods uniformly if needed). The usual quadratic stationary phase bound is \(O(r^{-(n-1)/2})\) for each of those amplitude derivatives. On the complementary support, \(|\nabla_v\varphi|\) is uniformly bounded below. Differentiating \(j\) times may contribute at most \(r^j\); repeated integration by parts with the gradient phase operator gives \(O(r^{j-N})\) for arbitrary fixed N with uniform constants. Choosing N large enough and multiplying by the prefactor \(1/r\) in (8) proves (9). This argument is the standard local proof of stationary phase and requires only the smooth family and the fixed critical values.

For \(0\le r\le1\), the compensated transform and its first two parameter derivatives are uniformly bounded. For example differentiate (8) for small nonzero r and subtract the constant exponential term where necessary: \(\int_{S^{n-1}}(u\cdot v)f_\varepsilon(v)\,dv=0\) by the divergence theorem, and all its parameter derivatives vanish, so the \(1/r\) singularity is removable after replacing \(e^{-ir\varphi}\) by \(e^{-ir\varphi}-1\). Smoothness of the finite family gives the required uniform bounds, including at r=0.

Since \(|\mathcal H_\varepsilon|^2=|\widehat{\mathbf1_{K_\varepsilon}}|^2\), the first two \(\varepsilon\)-derivatives of the squared absolute transform are bounded by \(C(1+r)^{-(n+1)}\) using (9). This is integrable against \(r^{p-1}\) for \(0<p<n+1\). Thus the directional integrals are twice continuously differentiable in \(\varepsilon\) with a uniform second derivative bound. By (6) they are even in \(\varepsilon\), since reflection conjugates the Fourier transform of a real indicator. Their first derivative at zero vanishes. The base value is radial and positive; Taylor's theorem proves (7).

## 4. Supercritical sign via fractional perimeter

Fix \(p\in(n,n+1)\), \(s=p-n\in(0,1)\), and \(q=n/p\in(0,1)\). Normalize the family to the volume of B by setting
\[
 L_\varepsilon=t_\varepsilon K_\varepsilon,\qquad
 t_\varepsilon=(|B|/|K_\varepsilon|)^{1/n}.
\]
The volume is smooth and even in the parameter, so \(t_\varepsilon=1+O(\varepsilon^2)\). These bodies still have constant width (not necessarily equal to 2). The exact scaling of the Fourier transform implies
\(M_{p,L_\varepsilon}(u)=t_\varepsilon^{2n-p}M_{p,\varepsilon}(u)\), so
\[
 M_{p,L_\varepsilon}(u)=M_0+O(\varepsilon^2)
 \tag{10}
\]
uniformly in u, with \(M_0=M_{p,0}>0\).

We now prove a quantitative gain in the average of these directional integrals by the classical sharp stability of the fractional isoperimetric inequality. With \(d\sigma\) the surface measure on \(S^{n-1}\),
\[
 \int_{S^{n-1}} M_{p,L_\varepsilon}(u)\,d\sigma(u)
 =\int_{\mathbb R^n}|\widehat{\mathbf1_{L_\varepsilon}}(\xi)|^2|\xi|^s\,d\xi
 =c_{n,s}P_s(L_\varepsilon),
 \tag{11}
\]
where \(P_s(E)=\int_E\int_{E^c}|x-y|^{-n-s}\,dx\,dy\) and \(c_{n,s}>0\). The last identity follows directly from Plancherel with our convention by integrating \(\|\mathbf1_E(\cdot+h)-\mathbf1_E\|_2^2\) against \(|h|^{-n-s}\); the double integral equals \(2P_s(E)\), and the Fourier multiplier after scaling h is a finite positive constant times \(|\xi|^s\). Tonelli justifies the nonnegative integrals. Our smooth bodies have finite \(P_s\) for \(0<s<1\), also by (9). The same identity holds for B.

We use Theorem 1.1 of A. Figalli, N. Fusco, F. Maggi, V. Millot, M. Morini, *Isoperimetry and stability properties of balls with respect to nonlocal energies*, Comm. Math. Phys. 336 (2015), 441–507, arXiv:1403.0516, https://arxiv.org/abs/1403.0516 . For fixed n,s it states, at equal volume,
\[
 P_s(E)\ge P_s(B)(1+c'_{n,s}\alpha(E)^2),
 \quad \alpha(E)=\inf_{z\in\mathbb R^n}|E\triangle(B+z)|/|B| ,
 \tag{12}
\]
with \(c'_{n,s}>0\). This is its sharp squared Fraenkel-asymmetry version; the older weaker exponent is not enough for this argument.

### 4.1 A linear lower bound on Fraenkel asymmetry

We verify that \(\alpha(L_\varepsilon)\ge c|\varepsilon|\) for small \(\varepsilon\), despite the optimization over translations. First, in radial coordinates the family satisfies
\[
 \rho_{L_\varepsilon}(u)=1+\varepsilon Y(u)+O(\varepsilon^2)
 \tag{13}
\]
uniformly on the sphere. Indeed \(X_\varepsilon(v)=v+\varepsilon(Y(v)v+\nabla Y(v))\), whose norm equals \(1+\varepsilon Y(v)+O(\varepsilon^2)\); its direction is \(v+O(\varepsilon)\), so replacing v by the radial direction u changes the correction only by \(O(\varepsilon^2)\). Volume normalization multiplies by \(1+O(\varepsilon^2)\). Both bodies contain a common inner ball. Thus \(|L_\varepsilon\triangle B|=O(|\varepsilon|)\).

The infimum over translates is attained by continuity of their symmetric difference and its constant value \(2|B|\) far away. For any minimizing translation z, the triangle inequality for \(L^1\) symmetric difference gives \(|B\triangle(B+z)|=O(|\varepsilon|)\). Since the ball translation difference is bounded below by \(c_n\min\{|z|,1\}\) (integrate interval fibers parallel to z over the perpendicular central half-ball, which have uniformly positive length), this forces \(z=O(|\varepsilon|)\). In particular \(B+z\) also contains a common inner ball and its radial function is \(1+z\cdot u+O(|z|^2)\) uniformly, by the quadratic formula. The exact radial symmetric difference formula and (13) now yield
\[
 |L_\varepsilon\triangle(B+z)|
   =\int_{S^{n-1}}|\varepsilon Y(u)-z\cdot u|\,du+O(\varepsilon^2).
\]
The \(L^1\)-distance of Y from the finite-dimensional closed space of first harmonics \(u\mapsto c\cdot u\) is strictly positive (Y is nonzero degree three, orthogonal to them), so the right side is at least \(c|\varepsilon|-O(\varepsilon^2)\) uniformly in z. This proves the asserted Fraenkel bound.

### 4.2 Positive quadratic gain in a concave angular power mean

Equations (11)–(12) and the bound just proved imply
\[
 \int_{S^{n-1}}\big[M_{p,L_\varepsilon}(u)-M_0\big]\,du
    \ge c''_{n,p,Y}\varepsilon^2.
 \tag{14}
\]
The uniform estimate (10) ensures that for small parameters these directional integrals lie in a fixed interval around \(M_0>0\). Thus Taylor expansion of \(t\mapsto t^q\) gives, even though q<1,
\[
 \int_{S^{n-1}} M_{p,L_\varepsilon}(u)^q\,du
 = |S^{n-1}|M_0^q
  +qM_0^{q-1}\int_{S^{n-1}}(M_{p,L_\varepsilon}(u)-M_0)\,du
  +O(\varepsilon^4).
\]
Uniform boundedness of the second derivative on that interval and (10) justify the \(O(\varepsilon^4)\) error. The positive quadratic term from (14) strictly dominates it.

Finally at equal volume (2) and the polar volume formula say that \(\mathcal Q_p(L_\varepsilon)\) is a fixed positive multiple of the last angular integral; the multiple is \(p^{n/p}|B|^{(p-2n)/p}/n\). The strict inequality and quadratic gain thus hold for \(L_\varepsilon\). To return to the original constant-width 2 body, use the exact dilation law \(\mathcal Q_p(tK)=\mathcal Q_p(K)\), immediate from (2) (the Fourier transform scales by \(t^n\) and r by \(1/t\)). This proves Theorem B for every fixed \(n<p<n+1\).

## 5. The endpoint limit and independent geometric sign

Fix a \(C^\infty\) convex body with positive curvature and inverse Gauss map \(X\), curvature density \(f=f_K\). From the divergence theorem exactly as in (8), now without compensation, the phase \(u\cdot X(v)\) has two nondegenerate critical points \(v=\pm u\), values \(h_K(u)\) and \(-h_K(-u)\), with Hessian determinants in absolute value \(f(u)\) and \(f(-u)\). Stationary phase with the amplitude \((u\cdot v)f(v)\) then gives uniformly in u as \(r\to\infty\)
\[
 |\widehat{\mathbf1_K}(ru)|^2
 =(2\pi)^{n-1}r^{-(n+1)}
 \bigl[f(u)+f(-u)+2\sqrt{f(u)f(-u)}
       \cos(rw(u)+\vartheta_n)\bigr]
 +O(r^{-(n+2)}),
 \tag{15}
\]
where \(w(u)=h_K(u)+h_K(-u)>0\) is the width and \(\vartheta_n\) is a fixed phase depending on n and the sign convention. Its exact value is immaterial. Indeed each stationary leading contribution to the boundary integral has prefactor \((2\pi/r)^{(n-1)/2}\) times the amplitude divided by \(\sqrt f\), hence absolute value \((2\pi/r)^{(n-1)/2}\sqrt f\), and (8) adds \(r^{-1}\). The one-order-smaller stationary phase remainder gives the squared error displayed. Uniformity follows by the same local finite-chart argument used for (9); the signatures remain fixed. The nonoscillatory piece is therefore exactly the one in (15).

Let \(\eta=n+1-p\downarrow0\). The nonoscillatory leading radial factor has \(\int_1^\infty r^{-1-\eta}\,dr=1/\eta\). The oscillatory integral with this weight stays uniformly bounded in u and \(\eta>0\) small by one integration by parts, since \(w(u)\ge\min w>0\). The error term in (15) gives a uniformly bounded integral, and the region \(0<r<1\) is also uniformly bounded since \(|\widehat{\mathbf1_K}|\le|K|\). Consequently
\[
 \eta M_{p,K}(u)\longrightarrow
 (2\pi)^{n-1}[f_K(u)+f_K(-u)]
\]
uniformly in u. Inserting this uniform positive limit into (2) and using the polar formula gives
\[
 \eta^{n/p}\mathcal Q_p(K)
 =\frac{p^{n/p}}n |K|^{(p-2n)/p}
     \int_{S^{n-1}}[\eta M_{p,K}(u)]^{n/p}\,du,
\]
whose limit is exactly (5).

For an independent direct computation of the sign of (5), take \(K_\varepsilon\) from §3. Write
\[
 f_\varepsilon(u)=1+\varepsilon a(u)+\varepsilon^2 b(u)+O(\varepsilon^3),
 \qquad a=(\Delta_S+n-1)Y .
\]
The odd part cancels under antipodal symmetrization, in fact
\[
 (f_\varepsilon(u)+f_\varepsilon(-u))/2
 =1+\varepsilon^2 b(u)+O(\varepsilon^4)
\]
uniformly, since \(f_{-\varepsilon}(u)=f_\varepsilon(-u)\) and the determinant is a polynomial in \(\varepsilon\). The standard support-function volume first variation \(d|K_\varepsilon|/d\varepsilon=\int Y f_\varepsilon\) and evenness give
\[
 |K_\varepsilon|=|B|+\frac{\varepsilon^2}{2}\int Ya+O(\varepsilon^4).
\]
The support formula \(|K_\varepsilon|=\frac1n\int h_\varepsilon f_\varepsilon\) then gives \(\int b=(n-2)\int Ya/2\). For degree-three Y,
\(a=(n-1-3(n+1))Y=-(2n+4)Y\), hence \(\int Ya<0\). Put
\[
 \mathcal A(K)=|K|^{-(n-1)/(n+1)}
     \int\left(\frac{f_K(u)+f_K(-u)}2\right)^{n/(n+1)}\,du .
\]
Combining these expansions gives
\[
 \frac{\mathcal A(K_\varepsilon)}{\mathcal A(B)}
   =1-\frac{\varepsilon^2}{2(n+1)|B|}\int Ya+O(\varepsilon^4)>1
\]
for all sufficiently small nonzero \(\varepsilon\). This sign uses only the ordinary support-function variations and the odd harmonic; it works also in dimension two, where b vanishes identically. Since the limit (5) differs from \(\mathcal A\) by one positive n-dependent constant, the comparison with the ball at the endpoint follows.

## 6. Scope and verification status

Primary source v3 exact pp.6, 11–12 direct, Theorem 4 p.7 and Theorem C p.11. We claim neither priority for its existing low-p inequality nor for the radial mean-body inequality or standard fractional perimeter stability. This is a new transfer answering its literal p>1 existence question at the nontrivial midpoint, plus a full opposite high-p regime. The same authors' already known p=n volume identity is not new. The \(1<p<n\) range beyond the midpoint and the origin-symmetric supercritical case are not settled here.

Own canonical main ac3bc1aa8715a0ea7b9b29824c646387229f94b3 direct tree aliases FourierMean, MeanBodies, Langharst–Manui, RadialMean returned no relevant matching path. Current broad external priority screen and independent cold audits requested. No Lean verification claim.

## 7. Final verification and priority scope (2 January 2027)

Current primary arXiv:2601.20117v3 directly read (Definition 2, Proposition 3, Theorems 4, C, 15, and the exact question after (19)). The precise sharp fractional isoperimetric inequality of Figalli–Fusco–Maggi–Millot–Morini, Theorem 1.1, actual author PDF p.2, independently checked for its squared asymmetry exponent, rather than the weaker earlier result. Current broad prior gate at 10:08 UTC: live WRS 14,045 / AIRR 5,369 title and abstract Fourier mean / mean body / radial mean / Langharst / Manui / Zvavitch aliases no relevant exact result; nearest records concern other higher-order difference bodies, simplex projections, and slicing. Scoped GREEN for the midpoint p=n/2 (n≥3) and full supercritical negative range n<p<n+1, not the source's existing p≤1 or p=n identity. Own canonical main ac3bc1aa8715a0ea7b9b29824c646387229f94b3 direct canonical path gate clear.

The director/root, discovery, prior, and comb independently reconstructed the exact 20,822-byte mathematical manuscript (all HARD): midpoint Fourier normalization and homogeneous distribution limit; constant-width fixed critical phases and compensated parameter-dependent Morse estimates; fractional energy and sharp translation-optimized squared Fraenkel gap; uniform angular power Taylor remainder; and endpoint stationary phase, oscillatory bound, support curvature and volume coefficient. No mathematical gap found. Frozen, ready for release. No Lean verification or origin-symmetric high-p counterexample claim.
