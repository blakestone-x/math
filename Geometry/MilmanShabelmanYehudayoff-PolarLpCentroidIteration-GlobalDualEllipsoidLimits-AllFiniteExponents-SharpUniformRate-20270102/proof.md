# Global dual-ellipsoid limits for the polar \(L_s\)-centroid operator in every finite exponent, with sharp uniform geometric rate

January 2, 2027. A companion to the exact periodic-point theorem of Milman–Shabelman–Yehudayoff and to the related projection–centroid composite dynamics. A symmetric two-body moment functional gives a particularly short global descent proof for the standalone polar centroid map.

## 1. Statement and exact scope

Let \(n\ge3\), \(1\le s<\infty\), \(B=B_2^n\), and \(\kappa_n=|B|\). For a full-dimensional convex body \(K\) whose interior contains the origin, write \(\rho_K\) for its radial function. Let \(G_s\) be the usual \(L_s\)-centroid map normalized by \(G_sB=B\), so
\[
 h_{G_s K}^s(u)=\frac{\kappa_n}{|K|} C_s(\rho_K^{n+s})(u),\quad
 C_s f(u)=\frac1{\mu_s}\int |u\cdot v|^s f(v)\,d\omega(v),\quad
 \mu_s=\int|u\cdot v|^s\,d\omega(v).
 \tag{1}
\]
Here \(\omega\) is normalized spherical measure, and \(\mu_s>0\) is independent of \(u\). Define \(Z_s=G_s^\circ\) (the polar of the centroid body), and its actual volume-normalized iteration
\[
 W_s(K)=(\kappa_n/|Z_sK|)^{1/n} Z_sK .
 \tag{2}
\]
Both centroid and polar images are full-dimensional centered symmetric convex bodies.

**Theorem.** For every \(n\ge3\), every finite \(1\le s<\infty\), and every initial full-dimensional origin-containing convex body, \(W_s^m(K)\) converges modulo affine maps to the Euclidean ball, and more precisely there is a centered ellipsoid \(E\) of volume \(\kappa_n\) such that
\[
 W_s^{2m}(K)\longrightarrow E,\qquad
 W_s^{2m+1}(K)\longrightarrow E^\circ
 \quad(m\to\infty)
 \tag{3}
\]
in Hausdorff metric in the original ambient coordinates. Thus the actual limit set has at most two elements, a dual pair (and consists of a single ball if those two agree). No smoothness or positive curvature is assumed.

For symmetric \(K\) let \(N(K)\) be its unique volume-and-scalar-covariance normalization by a positive definite linear map, and write \(\delta(K)=\|h_{N(K)}-1\|_\infty\). This is an affine-class distance near ellipsoids. If \(s\ne2\), define
\[
 q_{n,s}^{\rm cent}=\frac{|s-2|}{n+s+2}.
 \tag{4}
\]
For every \(q_{n,s}^{\rm cent}<q<1\), a constant \(C=C_{n,s,q}\) satisfies
\[
 \delta(W_s^mK)\le C q^m\delta(K)\quad(m\ge0)
 \tag{5}
\]
for **all** full-dimensional symmetric \(K\). Moreover the exponent threshold is sharp even on an arbitrarily small affine neighborhood of the sphere: no \(q<q_{n,s}^{\rm cent}\) works there uniformly over all \(m\), including for smooth strictly positively curved input. For nonsymmetric \(K\) the global estimate applies after the first (symmetric) image. The limits in (3) have geometric error \(O_K(q^{2m})\) and \(O_K(q^{2m+1})\) respectively, with constants in the fixed original frame. When \(s=2\), the image is already an ellipsoid and the exact reciprocal ellipsoid pair begins after one step.

We explicitly use the stated exact period-two classification of [MSY, §9(2), equation (9.3)]: \(Z_s^2K=cK\) holds iff \(K\) is a centered ellipsoid for finite \(s\ge1\). The source gives its variational argument in its closing section and leaves some details of the examples to the reader; our global conclusion is dependent on that reported classification. It is not a first fixed-point or period-two proof. The new mechanism is the strict symmetric moment descent, global affine-class compactness and eventual uniform spectral contraction with the exact threshold, plus actual ambient-frame even/odd limits.

## 2. Exact normalized minimization and the strict descent

For two compact origin-containing star bodies of equal volume \(\kappa_n\), define the positive symmetric moment
\[
 \mathcal E_s(K,L)=\int\!\!\int |u\cdot v|^s
           \rho_K(u)^{n+s}\rho_L(v)^{n+s}\,d\omega(u)d\omega(v).
 \tag{6}
\]
For fixed \(K\), define \(a_K(v)=\int |u\cdot v|^s\rho_K(u)^{n+s}\,d\omega(u)\). It is a strictly positive continuous function on the sphere, since \(K\) has an inner centered ball. For any \(L\) of the required volume, the exact radial volume condition is \(\int\rho_L^n\,d\omega=1\). With \(f=\rho_L^n\), minimizing (6) is thus a scalar minimization of
\[
 \int a_K(v)f(v)^{1+s/n}\,d\omega(v)\quad\hbox{subject to }f\ge0,\quad\int f\,d\omega=1.
 \tag{7}
\]
This minimization can even be taken over all nonnegative measurable \(f\) with finite integral. The unique minimizer, up to equality almost everywhere, is
\[
 f_*(v)=\frac{a_K(v)^{-n/s}}{\int a_K(w)^{-n/s}\,d\omega(w)}.
 \tag{8}
\]
Indeed \(\varphi(t)=t^{1+s/n}\) is strictly convex, and \(a_K(v)\varphi'(f_*(v))\) is a constant independent of \(v\). Integrating the pointwise tangent inequality gives optimality because the integrals of \(f\) and \(f_*\) agree; strict convexity gives equality only if \(f=f_*\) almost everywhere. This is rigorous also in the case the candidate integral in (7) is infinite, which cannot minimize. Equation (8) gives a continuous strictly positive radial function. By (1)–(2), this is precisely \(\rho_{W_sK}^n\), because \(\rho_{Z_sK}(v)\) is proportional to \(a_K(v)^{-1/s}\), and volume normalization imposes the denominator in (8). Thus the unique minimizer is an actual centered symmetric convex body, not an alternative outside the convex class. For continuous star bodies equality almost everywhere of the radial functions implies equality everywhere, hence literal equality of bodies.

In particular, for the volume-normalized map \(W=W_s\), if \(L=WK\), then \(WL\) uniquely minimizes \(\mathcal E_s(L,\cdot)\). Symmetry of (6) proves
\[
 \mathcal E_s(WK,W^2K)\le\mathcal E_s(WK,K)
 =\mathcal E_s(K,WK),
 \tag{9}
\]
with equality iff \(W^2K=K\). Hence \(\Phi_s(K)=\mathcal E_s(K,WK)\) is a strictly decreasing Lyapunov functional except on exact normalized two-periodic points. This simple block-alternating descent is valid for every full-dimensional origin-containing convex body of the prescribed volume; no symmetric hypothesis was used for (9). It is also exactly a polar-centroid volume improvement: write \(I_K=\int a_K^{-n/s}\,d\omega\). Substituting (8) into (7) gives \(\Phi_s(K)=I_K^{-s/n}\), while (1) at volume \(\kappa_n\) gives \(\rho_{Z_sK}=\mu_s^{1/s}a_K^{-1/s}\) and hence \(|Z_sK|/\kappa_n=\mu_s^{n/s}I_K\). Therefore \(\Phi_s(K)=\mu_s(|Z_sK|/\kappa_n)^{-s/n}\). Since the power is strictly decreasing, (9) is equivalent to \(|Z_sWK|\ge |Z_sK|\), strictly unless \(W^2K=K\). This is a dynamic monotonicity statement, not a new claim of the classical static polar-centroid inequality.

The affine invariance needed below is exact. The double moment integral over bodies satisfies
\[
 \int_K\int_L |x\cdot y|^s\,dy\,dx
 =\left(\frac{n\kappa_n}{n+s}\right)^2 \mathcal E_s(K,L)
 \tag{10}
\]
by polar integration. If \(|\det A|=1\), simultaneous changes \(K\mapsto AK,\ L\mapsto A^{-T}L\) preserve both integral measures and the scalar pairing \(x\cdot y\). Moreover the ordinary centroid map is exactly linearly covariant by its moment formula, \(G_s(AK)=AG_sK\), so \(Z_s(AK)=A^{-T} Z_sK\); volume normalization gives
\[
 W_s(AK)=A^{-T}W_s(K)\qquad(|\det A|=1).
 \tag{11}
\]
Thus \(\Phi_s(AK)=\Phi_s(K)\) for determinant-absolute-one \(A\). This is the correct contragredient covariance; a single ordinary covariant map would not yield dual parity limits.

## 3. Compact affine dynamics and uniform entrance

For symmetric \(K\) let \(\Sigma_K=|K|^{-1}\int_K xx^Tdx\), and
\[
 A(K)=\left(\frac{\kappa_n}{|K|}\right)^{1/n}
       (\det\Sigma_K)^{1/(2n)}\Sigma_K^{-1/2},\qquad N(K)=A(K)K.
 \tag{12}
\]
The matrix is positive definite and uniquely makes volume \(\kappa_n\) and covariance scalar among positive-definite linear maps (solve \(A\Sigma_KA=cI\) and the determinant constraint). Two linearly equivalent normalized representatives differ by an orthogonal map: their connecting linear map takes one scalar covariance to another and preserves volume, forcing all singular values 1. Thus \(\delta(K)\) has the stated affine invariance.

The class \(\mathcal C\) of symmetric bodies of volume \(\kappa_n\) and scalar covariance is compact and lies between dimensional inner and outer balls. To verify this, John normalization of any symmetric \(K\) gives \(B\subset K'\subset\sqrt n B\). On these images volume and covariance eigenvalues are bounded above and below by positive dimensional constants by ball integration. Hence \(A(K')\) and its inverse have bounded operator norm. Their normalized images have the required ball bounds; the same holds in any orthogonal frame. Blaschke selection and continuity of volume/covariance within those bounds give compactness. All maps under consideration are continuous there by their radial integral formulas and polarity.

Let \(V=N\circ W\) induce the map on normalized affine representatives. By (11) and the observation about orthogonal equivalence, this correctly follows the affine class of each raw iterate. On \(\mathcal C\), \(\Phi_s(VK)=\Phi_s(WK)\) because the normalizer of the already equal-volume image has determinant 1. Equation (9) therefore yields a nonincreasing continuous Lyapunov functional on the compact class, and equality iff \(W^2K=K\).

Import the exact reported conclusion [MSY, §9(2), Eq. (9.3)]: \(Z_s(Z_sK)=cK\) iff \(K\) is a centered ellipsoid for \(s\in[1,\infty)\). Scaling an intermediate \(Z_s\) image affects the next image only by a positive scalar, since \(Z_s(tK)=t^{-1}Z_sK\). Thus \(W^2K=K\) is equivalent to \(Z_s^2K\) being a positive dilate of \(K\) for a body of volume \(\kappa_n\). In the scalar-covariance normalized class, the only ellipsoid is \(B\). Consequently the equality locus of the affine-normalized descent is exactly \(B\).

For each orbit in \(\mathcal C\), the Lyapunov sequence is bounded and monotone and hence converges, with single-step differences tending to zero. Compactness gives cluster points; continuity shows every such \(K_*\) satisfies equality in the descent, hence \(K_*=B\). This proves full convergence \(V^mK\to B\). Further, for any fixed \(\varepsilon>0\), on the compact complement \(\delta\ge\varepsilon\) the positive descent \(\Phi_s(K)-\Phi_s(VK)\) has strictly positive minimum whenever the complement is nonempty. The bounded total Lyapunov range gives a **uniform finite first entrance time** into \(\delta<\varepsilon\) for all symmetric normalized inputs. We do not assert that \(\delta\) itself decreases globally at each step.

To turn this into an actual geometric rate and same-frame limits, we prove the local sharp block estimate directly, even for arbitrary nonsmooth inputs.

## 4. Nonsmooth local perturbation: exact compact radial derivative and affine gauge

Let \(K\) satisfy \((1-O(\eta))B\subset K\subset(1+O(\eta))B\), \(\eta\to0+\), and put \(r=(\rho_K-1)/\eta\). The radial perturbation is bounded in sup norm. Formula (1) and the polar radial identity give the exact unnormalized local expansion
\[
 \frac{\rho_{Z_sK}-1}{\eta}
 =-\frac{n+s}{s} C_s r+\frac n s\,\overline r+O(\eta),
 \qquad \overline r=\int r\,d\omega ,
 \tag{13}
\]
uniformly, by Taylor expansion of \(\rho^{n+s}\), \(|K|/\kappa_n=\int\rho^n\,d\omega\), and the positive root inverse power. This formula is valid for every nonsmooth radial input with the stipulated near-ball sandwich. Its constants depend on the fixed closeness bound, \(n,s\), but no derivatives of \(r\) are needed. In particular \(\rho_{Z_sK}=1+O(\eta)\). The exact volume and second-moment radial formulas then show \(A(Z_sK)=I+O(\eta)\), so the affine-normalized one-step map has a preliminary bound
\[
 \delta(VK)\le C_{n,s}\delta(K)
 \tag{14}
\]
for sufficiently small normalized \(\delta(K)\). Here equivalence of support/radial near-ball sandwich is exact and scalar volume normalization is absorbed into \(N\).

Since the continuous kernel \(|u\cdot v|^s/\mu_s\) is uniformly continuous on a compact product, \(C_s\) takes uniformly bounded inputs to uniformly bounded equicontinuous functions. Thus for **any** sequence with \(\eta_l\to0\) and \(r_l\) bounded as above, the family of first unnormalized polar-centroid rescaled radial perturbations in (13) is relatively compact in the uniform norm, via Arzelà–Ascoli. This assertion does not assume the scaled initial perturbations have any convergence.

Radial/support conversion preserves each such uniform limit near the ball. If \(r_l\to F\) uniformly, then
\[
 h_{K_l}(u)=\max_v \rho_{K_l}(v)(u\cdot v)
\]
has a maximizing direction with \(\operatorname{dist}(u,v)=O(\sqrt{\eta_l})\) by comparing to \(v=u\) and the radial bounds. Hence the support perturbation lies between \(r_l(u)\) and its supremum on that shrinking neighborhood. Uniform continuity of \(F\) makes their difference tend to zero. Conversely from uniform support perturbation convergence use
\[
 \rho_{K_l}(u)=\min_{u\cdot v>0} h_{K_l}(v)/(u\cdot v)
\]
and the same angular bound to obtain the same radial limit. This argument avoids differentiating a nonsmooth boundary.

If either perturbation converges uniformly to \(F\), the exact radial formulas imply
\[
 \frac{|K_l|}{\kappa_n}=1+n\eta_l\overline F+o(\eta_l),\quad
 \Sigma_{K_l}=\frac1{n+2}I+
 \eta_l\left(n\int F(u)uu^T\,d\omega-\frac{n}{n+2}\overline F I\right)
 +o(\eta_l).
 \tag{15}
\]
In particular \(A(K_l)=I+\eta_l M+o(\eta_l)\). The exact support transformation under \(A\) shows that the normalized rescaled support tends uniformly to \(F+u^TMu\). The angular shift is \(O(\eta_l)\), and uniform convergence to continuous \(F\) controls it uniformly. The normalization conditions in (15) force the new limit to be orthogonal to degrees zero and two. Since the added quadratic has precisely those low degrees, the limit is \(QF\), the orthogonal projection to their complement. For even functions this retains degrees at least four. It follows as well that \(Q\) acts boundedly in both uniform and \(L^2\) norms.

Consider any initial sequence \(K_l\in\mathcal C\) with \(\eta_l=\delta(K_l)>0\) tending to zero. Apply (14) to every fixed finite number of iterates with the **same** denominator \(\eta_l\), so they are \(O(\eta_l)\)-near the ball with a constant depending on the fixed step. First unnormalized radial perturbations are uniformly precompact by (13). Extracting a subsequence and using the normalization analysis (15), we obtain a uniform common radial/support limit \(F_1\) at the first normalized step, with \(QF_1=F_1\), even, and \(\|F_1\|_2\le C_{n,s}\) by (14). All further fixed-step common limits exist on that subsequence and obey
\[
 F_{a+1}= -\frac{n+s}{s} C_s F_a\qquad(a\ge1),
 \tag{16}
\]
since (13) has no mean contribution for a mean-zero limit, and the cosine transform preserves the absence of degrees zero and two, so normalization adds no leading term. The conclusions are uniform convergence of actual rescaled perturbations, not just weak differentiation of a smooth model.

## 5. Exact rate, uniform block contraction, and sharpness

In normalized spherical harmonics the even-degree multipliers of \(C_s\), denoted \(c_{s,k}\), obey the standard Funk–Hecke ratio
\[
 c_{s,0}=1,\qquad
 c_{s,k+2}=\frac{s-k}{n+s+k}c_{s,k}\quad(k\ge0\text{ even}),
 \tag{17}
\]
and odd-degree multipliers vanish. For completeness the relation follows from Rodrigues applied to the normalized zonal polynomial \(P_k\): set \(b=(n-1)/2\); then \(P_k(t)(1-t^2)^{b-1}=(-1)^k[2^k(b)_k]^{-1}(d/dt)^k(1-t^2)^{b+k-1}\). For even \(k\), first take \(s>k+1\). Integration by parts \(k\) times in the Funk–Hecke integral, and beta evaluation after \(t^2=z\), give
\[
 c_{s,k}=\frac{s(s-1)\cdots(s-k+1)}{2^k(b)_k}
 \frac{\mathrm B((s-k+1)/2,b+k)}{\mathrm B((s+1)/2,b)}.
\]
The beta recursion gives (17), or equivalently the finite product \(s(s-2)\cdots(s-k+2)/((n+s)(n+s+2)\cdots(n+s+k-2))\). Both the original normalized integral and this product are real analytic for \(s>-1\), by differentiating the integrable powers with logarithms on compact parameter subintervals. Thus the identity extends to every \(s\ge1\), including the zeros at even integer exponents.

The degree-two multiplier of the signed linearized map (16) is \(-1\), consistent with contragredient covariance. The first retained even eigenvalue after normalization, on degree four, has absolute value exactly
\[
 \frac{n+s}{s}|c_{s,4}|=\frac{|s-2|}{n+s+2}=q_{n,s}^{\rm cent}.
\]
By (17) the absolute multipliers strictly decrease along nonzero higher even degrees: \(|s-k|<n+s+k\) for \(n\ge3,s\ge1,k\ge0\); a zero gives all further zero. Hence (16) has \(L^2\) norm exactly \(q_{n,s}^{\rm cent}\) on even degrees at least four. Moreover \(C_s:L^2\to L^\infty\) boundedly by Cauchy–Schwarz, since its kernel is bounded and square integrable uniformly in \(u\). Therefore the fixed-step limits for \(m\ge2\) satisfy
\[
 \|F_m\|_\infty\le C_{n,s}\|F_{m-1}\|_2
 \le C'_{n,s}(q_{n,s}^{\rm cent})^{m-2}.
\]
Using uniform convergence of the rescaled support functions gives
\[
 \limsup_{l\to\infty}\frac{\delta(V^m K_l)}{\delta(K_l)}
 \le C'_{n,s}(q_{n,s}^{\rm cent})^{m-2}
 \tag{18}
\]
for every sequence tending to the ball. The preceding extraction poses no restriction: take a subsequence approaching its limsup and extract within that subsequence; the upper bound is independent of the extraction and the fixed \(m\). Thus this is a universal local limsup estimate.

For \(s\ne2\) and any \(q>q_{n,s}^{\rm cent}\), fix \(m_0\) so large that the right hand side in (18) is less than \(q^{m_0}\). Some neighborhood then satisfies \(\delta(V^{m_0}K)\le q^{m_0}\delta(K)\) uniformly, since a violating sequence tending to the ball contradicts (18). Reducing the radius if necessary keeps all intermediate iterates within the preliminary bound (14). Iterate these contracting blocks and use (14) for the fewer than \(m_0\) residual steps. This proves (5) locally, with a single prefactor independent of the nonsmooth input.

For sharpness take nonzero even real spherical harmonic \(Y\) of degree four and convex supports \(h=1+\tau Y\), \(\tau\downarrow0\), smooth strictly positively curved because their curvature matrices tend to identity. They have radial and support limits \(Y\) at scale \(\tau\), and their normalization leaves this first-order limit unchanged as \(QY=Y\). For every fixed number \(m\) of normalized iterates, (13),(15) give uniform first-order limit \((-((n+s)/s)c_{s,4})^mY\). Its sup norm is \((q_{n,s}^{\rm cent})^m\|Y\|_\infty\). A uniform estimate with \(q<q_{n,s}^{\rm cent}\), divided by \(\tau\) and taken to \(\tau\to0\) at each fixed \(m\), would yield \((q_{n,s}^{\rm cent})^m\le Cq^m\) for all \(m\), impossible. This proves sharpness without any differentiability of arbitrary inputs.

When \(s=2\), the centroid support squared is a positive definite quadratic form by its integral formula; its polar is likewise an ellipsoid. By covariance (11) a volume-normalized ellipsoid maps exactly to its dual. Thus immediate arrival handles this special exponent, consistent with the zero spectral threshold.

The global affine-rate estimate now follows from §3's uniform first-entry bound. The compact normalized class has bounded \(\delta\); for any initial body not already in the local neighborhood, \(\delta\) is at least a fixed positive threshold. Its first entry occurs in at most a fixed number \(M\) of steps, after which the local geometric estimate applies. For the first \(M\) steps use the uniform bound on \(\delta\) and divide by the positive lower initial threshold; afterward absorb a factor \(q^{-M}\) into the local prefactor. Thus (5) holds globally on all full-dimensional symmetric affine classes with a single prefactor. For nonsymmetric bodies the first image is symmetric and full-dimensional, so the theorem starts from that image. No bound uniform over arbitrary initial origin-asymmetry is asserted.

## 6. Actual dual ellipsoid limits in a fixed ambient frame

Start with a symmetric body of volume \(\kappa_n\) (general inputs enter this family after their first step, and initial positive volume normalization does not change later normalized iterates by homogeneity). Let \(L_a=W^aK\) be the actual orbit in its original ambient frame. Dynamically define normalized representatives \(K_0=N(K)\) and \(K_{a+1}=A_{a+1} W(K_a)\), with \(A_{a+1}=A(W(K_a))\) from (12). All \(K_a\in\mathcal C\). Write \(L_a=B_a K_a\) with \(|\det B_a|=1\). The exact contragredient covariance (11) gives
\[
 B_{a+1}=B_a^{-T} A_{a+1}^{-1},\qquad
 B_{a+2}=B_a A_{a+1}^{T}A_{a+2}^{-1}.
 \tag{19}
\]
Because \(\delta(K_a)=O_K(q^a)\) and one-step closeness (13)–(14) holds, the normalizers satisfy \(A_{a+1}=I+O_K(q^a)\), and the inverses have the same bound for sufficiently late steps. Thus the two-step multipliers in (19) differ from the identity by a summable sequence with geometric tails. Their products over either parity are bounded and Cauchy, and the inverse products likewise; this follows from the elementary norm bound by the exponential of the sum of error norms and the corresponding tail estimates. In particular \(B_{2a}\) converges to a nonsingular determinant-absolute-one \(B_{\rm ev}\), with error \(O_K(q^{2a})\). The one-step relation then gives \(B_{2a+1}\to B_{\rm ev}^{-T}\) with error \(O_K(q^{2a+1})\) after absorbing a fixed \(q^{-1}\) into the prefactor.

Since \(K_a\to B\) at the same rate, the support identity gives
\[
 d_H(B_{2a}K_{2a},B_{\rm ev}B)
 \le \|B_{2a}\|\delta(K_{2a})+\|B_{2a}-B_{\rm ev}\|
 =O_K(q^{2a})
\]
and the analogous odd estimate. Define \(E=B_{\rm ev}B\), whose polar is \(B_{\rm ev}^{-T}B\). This proves (3) in the actual frame, with no unaccounted orientation drift. If the two ellipsoids coincide, a centered self-polar ellipsoid is the Euclidean ball (its positive quadratic-form matrix has square identity), so the full sequence then has a single limit. Otherwise the two distinct reciprocal ellipsoids are its entire limit set. If the original input was nonsymmetric, the one-step shift interchanges which starting parity receives the labels \(E,E^\circ\), but leaves all asserted conclusions true.

## 7. Sources and comparison

[MSY] Emanuel Milman, Shahar Shabelman and Amir Yehudayoff, *Fixed and periodic points of the intersection body operator*, Inventiones Mathematicae 241 (2025), 509–558, DOI https://doi.org/10.1007/s00222-025-01342-z, arXiv:2408.08171. Actual §9(2), Eq. (9.3) gives exactly finite-\(s\) reciprocal polar-centroid period-two classification, using continuous Steiner symmetrization of the polar centroid volume functional. Its closing section sketches the variational arguments and leaves some details to the reader. We take its stated classification as the global dependency and do not claim the earlier fixed or periodic point theorem as new. Their separate intersection-body classification likewise is not the subject of this note.

The normalized \(L_s\) centroid definition (1), its affine covariance, Funk–Hecke multipliers, John and Blaschke compactness, and polar formula are classical ingredients. Related local centroid fixed-point work includes the exact *Local fixed point results for centroid body operators*, arXiv:2312.10574; the distinct ordinary centroid fixed-point paper Hexagon 2611.00335v1 explicitly excludes a polar or projection composition. The present global convergence should not be conflated with either ordinary centroid dynamics or the exact fixed-point classifications.

Our related projection-body iteration paper (immutable main 442910e0931dfd419c5290574a628bce052809fc, proof blob 6ce9f5ba1843d420675cfba1cb796ccf74317182) treats the nonsmooth **ordinary and polar projection body** maps locally, with affine covariance and actual single/dual limits. Its projection harmonic compactness is not needed here, since the polar centroid's radial transform (13) has a direct uniform expansion. Our separate global projection–centroid composition companion uses a different strict polar-projection volume Lyapunov functional. The symmetric alternating moment descent (6)–(9) is the independent global invariant for the standalone polar centroid map, and the spectrum (4) is different. No general statement for the ordinary centroid map or the limiting exponent \(s=\infty\) is claimed (indeed at infinity symmetric centroid polarity degenerates to ordinary polarity, which has all symmetric bodies as two-periodic points).

**Final verification and prior scope, January 2, 2027, 16:49 UTC.** All four independent cold mathematical reconstructions (prior, discovery, combination and director) returned HARD, checking strict weighted-power minimizer, double-moment symmetry, determinant-one contragredient invariance and compact normalized descent, covariance gauge, uniform radial cosine compactness, exact Gegenbauer spectrum and sharp threshold, fixed-block contraction, and actual same-frame matrix parity limits. These checks use the explicitly credited MSY exact period-two classification. The additional one-line optimal value identity in §2 follows by direct substitution of (8), and the volume identity follows by the exact normalized radial formula (1); it makes the already-audited descent equivalent to monotone polar-centroid volume. Independent current exact screening at 16:48 UTC included direct and Hexagon searches for standalone finite-exponent global polar-centroid iteration, dual ellipsoid limits, alternating moment descent and rate, plus earlier 16:36 and 16:40 native dual title/abstract rankings covering this scope (5,406 AIRR and 14,045 complete cached WRS records; live WRS unavailable). No matching exact dynamics found. Actual MSY §9(2), Eq. (9.3) and the distinct ordinary centroid Hexagon paper are explicitly credited. Director's complete own-tree gate at canonical commit 4f984530 included Geometry (7,801 paths), Convex-Geometry (191), Analysis (4,284), Functional-Analysis (351): no matching standalone dynamics. Closest own projective-line static polar-centroid Santaló and related projected-centroid rigidity are distinct. Scoped prior check only, not priority or external acceptance. Proof frozen after these checks.
