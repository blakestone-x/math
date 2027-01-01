# The spectral gap of boundary-redistributed diffusion need not be a real eigenvalue, even on a ball with smooth scalar divergence-form conductivity

## Abstract

We answer negatively Question 1.1 of Krejčiřík, Lotoreichik, Pankrashkin and Tušek (2020), the multidimensional symmetric divergence-form version of a question of Ben-Ari and Pinsky (2007). For every dimension \(d\ge2\), there is a smooth strictly positive **scalar** radial conductivity on the unit ball and a smooth restart probability density, strictly positive throughout its interior, such that the nonzero eigenvalues of smallest real part form a nonreal simple conjugate pair and their real part is not itself an eigenvalue. The underlying killed diffusion has a self-adjoint Dirichlet realization in Lebesgue measure; there is no added drift. The proof constructs three equal-volume nested chambers, uses thin low-conductivity shells of prescribed resistance and high-conductivity interiors, and proves norm convergence of the Dirichlet resolvents to an exact three-state killed network. The boundary redistribution resolvent then converges to a three-state reset generator with eigenvalues \(0,5+i,5-i\). A separate uniform sector bound on the constrained Dirichlet component prevents spectral pollution by eigenvalues escaping vertically with bounded real part. This yields the actual leading spectral pair, not merely some complex eigenvalues. More generally we realize weighted killed finite paths with outer-boundary restart in the same smooth ball model. A nearly directed cycle then yields leading simple conjugates with arbitrarily large oscillation-frequency to decay-rate ratio, and simultaneously arbitrarily small positive reset gap relative to the principal killed Dirichlet eigenvalue. The negative answer to the unrestricted question by Kolb–Wübker (2011), using drifted Brownian motion in an interval, is an important earlier result and is explicitly distinguished: here the domain is a fixed smooth ball in every dimension \(d\ge2\), the operator is precisely the symmetric divergence-form realization studied in the 2020 restatement, and both the conductivity and restart density are smooth.

## 1. Exact source scope and theorem

In [1, §1, printed p. 12, Question 1], Ben-Ari and Pinsky asked whether the nonzero eigenvalue of greatest real part of a diffusion generator with boundary redistribution is real when the underlying killed operator is self-adjoint. Their precise self-adjointness convention allows a drift that is a gradient in the diffusion metric, using a reversible weighted measure ([1, printed p. 5]). This question was answered negatively by Kolb and Wübker [2, Theorem 1 and the introduction] through a one-dimensional constant-drift example. Such a diffusion is even reversible with respect to an appropriate exponential density before redistribution; the prior result is not to be dismissed as an arbitrary nonreversible interior generator. An increasing change of coordinate to its normalized reversible measure also rewrites that one-dimensional operator in scalar divergence form with Lebesgue reference measure. Thus we make no claim of the first negative answer in the unrestricted model, first reversible-interior counterexample, or first variable-coefficient example in dimension one.

The **specific** higher-dimensional divergence-form problem was explicitly formulated again as Question 1.1 in Krejčiřík, Lotoreichik, Pankrashkin and Tušek [3], arXiv:2006.14392v2, November 4, 2020, printed pp. 2–3. The operator there is
\[
 A_\mu u=-\nabla\cdot a \nabla u,\qquad
 u|_{\partial\Omega}=\int_\Omega u\,d\mu,
\]
with \(\Omega\subset\mathbb R^d\), \(d\ge2\), bounded connected and \(C^2\)-smooth, and real symmetric positive definite \(C^1\) matrix \(a\). No added drift is present. Its nonnegative-generator convention reverses that of [1]. They ask whether
\(\lambda_1(\mu)=\inf\{\operatorname{Re}\lambda:\lambda\in\sigma(A_\mu)\setminus\{0\}\}\) is an eigenvalue. They also discuss the known existence of nonreal eigenvalues in other examples, where the leading nonzero eigenvalue nevertheless remained real; in Theorems 5.4, 5.8 they prove enclosures under restrictions on the restart density. The interval constant-coefficient Brownian motion reality theorem [4] is another distinct antecedent.

We prove the following in the precise setting of [3].

**Theorem 1.** Fix \(d\ge2\) and let \(B\subset\mathbb R^d\) be the fixed open unit ball. There is a family of smooth radial functions \(a_\epsilon>0\) on \(\bar B\), and smooth radial densities \(g_\epsilon>0\) on \(B\), normalized to probability, such that the operator
\[
 H_\epsilon u=-\nabla\cdot(a_\epsilon\nabla u),\qquad
 D(H_\epsilon)=\{u\in H^2(B):u|_{\partial B}=\langle u,g_\epsilon\rangle\}
\tag{1}
\]
has, for sufficiently small \(\epsilon>0\), exactly three eigenvalues in \(\{\operatorname{Re}z\le6\}\), counted algebraically: the simple eigenvalue zero and two simple nonreal eigenvalues \(z^\pm_\epsilon\) with
\[
 z^\pm_\epsilon\longrightarrow 5\pm i,\qquad
 z^-_\epsilon=\overline{z^+_\epsilon}.
\tag{2}
\]
The inner product in (1) is with respect to normalized Lebesgue measure and is linear in the first argument. The restart probability measure is \(g_\epsilon(x)dx/|B|\). Its density is smooth, strictly positive throughout the open ball, and may be chosen to vanish on its boundary. It is independent of the exit point.

In particular \(\lambda_1(\mu_\epsilon)=\operatorname{Re}z^+_\epsilon>0\) is not an eigenvalue; every nonzero eigenvalue attaining the least real part is nonreal. Each fixed \(\epsilon>0\) has a strictly positive ellipticity constant and smooth conductivity \(a_\epsilon I_d\) satisfying the source assumptions. The ratio between maximal and minimal conductivity is allowed to grow as \(\epsilon\downarrow0\); no fixed contrast bound is asserted.

The Hilbert-space operator (1) is exactly the realization of [3, Remark 2.1 and Eq. (2.1)]. Its spectrum equals that of the corresponding Banach-space generator there, as shown in [3, Proposition 2.9]. Thus the result is about their literal spectral-gap question, not just a finite network analogy or a different boundary operator. Compactness and the resolvent formula used below also follow from [3]; for clarity we give the needed formula directly.

## 2. The finite killed network and its reset spectrum

Consider three sites with equal weights \(1/3\), edges of conductance \(2/3\) between sites 1 and 2 and \(1/3\) between sites 2 and 3, and a killing conductance \(4/3\) from site 3 to a fixed Dirichlet boundary held at zero. Its energy on \(\mathbb C^3\) is
\[
 q(z)=\tfrac23|z_1-z_2|^2+
       \tfrac13|z_2-z_3|^2+\tfrac43|z_3|^2.
\tag{3}
\]
The generator with the positive sign convention of (1), before resetting its boundary, has the matrix
\[
 D=\begin{pmatrix}2&-2&0\\-2&3&-1\\0&-1&5\end{pmatrix}.
\tag{4}
\]
This is self-adjoint in the equally weighted inner product and strictly positive by (3). Its killing vector is \(D\mathbf1=(0,0,4)^{\mathsf T}\).

If the process resets at site 1 instead of being killed, the matrix becomes
\[
 A=D-D\mathbf1 e_1^{\mathsf T}
  =\begin{pmatrix}2&-2&0\\-2&3&-1\\-4&-1&5\end{pmatrix}.
\tag{5}
\]
It annihilates constants and is a positive-sign Markov generator: the off-diagonal entries are nonpositive and row sums are zero. Its characteristic polynomial is
\[
 \det(zI-A)=z(z^2-10z+26),
\tag{6}
\]
so it has exactly three simple eigenvalues, \(0,5+i,5-i\).

For context, the same phenomenon arises for a symmetric killed path with jump rates \(s,t>0\) on its two edges, and killing rate \(k>0\) at the last site, reset to the first. The discriminant of its nonzero quadratic factor is
\((k-2s)^2+4t(t-s)\), negative for \(s>t\) and \(k\) in a nonempty interval about \(2s\). Our example uses \(s=2,t=1,k=4\). We use only the exact fixed matrices (4)–(6), not a perturbative assertion about a putative graph limit.

## 3. Smooth conductivity with three resistive shells

Use normalized Lebesgue measure \(dx/|B|\) on the ball, so its polar decomposition is
\[
 \frac{dx}{|B|}=p(r)\,dr\,d\omega,\qquad
 p(r)=d r^{d-1},
\]
where \(d\omega\) is normalized spherical measure. Put \(r_1=(1/3)^{1/d}\), \(r_2=(2/3)^{1/d}\). The three limiting chambers
\[
 B_1=\{r<r_1\},\quad B_2=\{r_1<r<r_2\},\quad
 B_3=\{r_2<r<1\}
\tag{7}
\]
all have mass \(1/3\).

Define the three conductances \(c_1=2/3,\ c_2=1/3,\ c_3=4/3\). The first two thin shell cores are \([r_j-\epsilon/2,r_j+\epsilon/2]\), with scalar conductivity \(c_j\epsilon/p(r_j)\). The outer core is \([1-\epsilon,1]\), with conductivity \(c_3\epsilon/p(1)\). Put a transition of width \(\epsilon^2\) on each side of the first two cores, and on the inner side of the outer core. On the complement of the resulting three full shells set the conductivity \(1/\epsilon\). In each transition interpolate monotonically with a fixed smooth cutoff flat at both endpoints, between the appropriate core value and \(1/\epsilon\).

For sufficiently small \(\epsilon\), all these intervals are disjoint and separated from \(r=0\), except for their adjacent chamber containing the origin. The coefficient is constant \(1/\epsilon\) in a neighborhood of the origin, so \(a_\epsilon(x)=a_\epsilon(|x|)\) defines a \(C^\infty\) scalar function on the closed ball. It is strictly positive. For some constants depending only on \(d\) and the chosen conductances,
\[
 C_d^{-1}\epsilon\le a_\epsilon(x)\le\epsilon^{-1}.
\tag{8}
\]
Thus each fixed conductivity is uniformly elliptic in \(x\), with no assumption of uniformity in \(\epsilon\).

Write the three full shell radial intervals as \(S_{j,\epsilon}=[s^-_{j,\epsilon},s^+_{j,\epsilon}]\); the last right endpoint is one. Their radial resistances in normalized volume are
\[
 R_{j,\epsilon}=\int_{S_{j,\epsilon}}\frac{dr}{a_\epsilon(r)p(r)}.
\tag{9}
\]
For every \(j\), the core contribution tends to \(1/c_j\): its length is \(\epsilon\), its coefficient is exactly \(c_j\epsilon/p(r_j)\) with \(r_3=1\), and \(p(r)\) varies continuously by \(o(1)\) relative to the positive value \(p(r_j)\). The transitions have length \(O(\epsilon^2)\) and by (8) contribute \(O(\epsilon)\). Consequently
\[
 R_{j,\epsilon}\longrightarrow c_j^{-1}.
\tag{10}
\]
All full shell lengths are \(O(\epsilon)\), their total measure tends to zero, and their resistances remain uniformly bounded above and below away from zero.

The three open chambers left over between these full shells are denoted \(B_{i,\epsilon}\). They have \(C^\infty\) spherical boundaries, converge in radius to the chambers (7), and conductivity exactly \(1/\epsilon\).

We will prove that the Dirichlet energy
\[
 h_\epsilon(v,w)=\int_B a_\epsilon\nabla v\cdot\overline{\nabla w}\,\frac{dx}{|B|},
 \qquad v,w\in H^1_0(B),
\tag{11}
\]
converges, in the precise compact variational sense needed for resolvents, to (3) on the subspace
\[
 \mathcal S=\operatorname{span}\{1_{B_1},1_{B_2},1_{B_3}\}\subset L^2(B).
\tag{12}
\]
The identification \(z\mapsto\sum_i z_i1_{B_i}\) is an isometry when \(\mathbb C^3\) is endowed with weights \(1/3\). The limiting form's self-adjoint operator on this finite subspace is (4).

## 4. Compact energy convergence for the killed problem

Let \(\epsilon_j\downarrow0\), and suppose \(v_j\in H^1_0(B)\) satisfies
\[
 \sup_j\bigl(\|v_j\|_2^2+h_{\epsilon_j}(v_j,v_j)\bigr)<\infty.
\tag{13}
\]
The subscript \(j\) denotes a sequence here, and shell indices below lie in \(\{1,2,3\}\). On each chamber \(B_{i,\epsilon_j}\),
\(\|\nabla v_j\|_{L^2(B_{i,\epsilon_j})}^2\le C\epsilon_j\) by the exact conductivity. These chambers have uniform Poincaré and trace constants: the central ball varies by a scalar map with uniformly bounded derivative and inverse, and each annulus is obtained from its fixed limiting annulus by a radial affine map between its two radii, with derivative, inverse derivative and radial Jacobian uniformly controlled. The fixed chambers are smooth bounded connected domains. The same estimates therefore hold for all sufficiently small perturbations.

Let \(z_{i,j}\) be the mean of \(v_j\) on \(B_{i,\epsilon_j}\). The means remain bounded by (13) because each chamber has volume bounded away from zero. Poincaré gives
\[
 \|v_j-z_{i,j}\|_{H^1(B_{i,\epsilon_j})}=O(\sqrt{\epsilon_j}).
\tag{14}
\]
The trace inequality likewise gives \(O(\sqrt{\epsilon_j})\) for the \(L^2\) boundary trace of \(v_j-z_{i,j}\) on each spherical chamber boundary. On spheres of radius uniformly bounded below away from zero, this statement is equivalent, with uniform constants, to the estimate in angular \(L^2(d\omega)\). In particular, the left trace of \(v_j\) on each full resistive shell has uniformly bounded angular \(L^2\) norm.

No hidden mass can concentrate inside one of the low-conductivity shells. For a fixed shell \([s^-,s^+]\), the radial fundamental theorem of calculus and weighted Cauchy–Schwarz, for almost every angular direction, imply
\[
 |v_j(r,\omega)|^2
 \le 2|v_j(s^-,\omega)|^2+
 2 R_{\ell,\epsilon_j}\int_{s^-}^{s^+}
      a_{\epsilon_j}(t)p(t)|\partial_r v_j(t,\omega)|^2\,dt
 \quad(s^-\le r\le s^+).
\tag{15}
\]
The use of polar coordinates away from the origin is justified by the ordinary Sobolev slicing theorem on these product annuli; for a fixed \(\epsilon_j\) the weight is positive and all quantities are finite. The endpoint values are the \(H^1\) traces. Integrate (15) over \(d\omega\). Its right side is bounded uniformly by (10), (13), and the chamber trace bound. Then integrate \(p(r)dr\) over the shell. The shell mass is \(O(\epsilon_j)\) since the shell has radial length \(O(\epsilon_j)\). This proves that \(\|v_j\|^2_{L^2(\cup_\ell S_{\ell,\epsilon_j})}\to0\).

Extract a subsequence so that each \(z_{i,j}\to z_i\). From the chamber estimates, disappearing shell masses, and the vanishing symmetric differences between the perturbed and limiting chambers,
\[
 v_j\longrightarrow v=\sum_i z_i 1_{B_i}\quad\hbox{strongly in }L^2(B).
\tag{16}
\]
This proves a uniform compactness statement for the whole, not necessarily radial, energy-bounded sequence. In particular high angular modes do not leave additional low-energy states.

For the lower bound, again by weighted Cauchy–Schwarz along each angular ray and integrating its squared norm,
\[
 \int_{S_{\ell,\epsilon_j}}\int_{S^{d-1}}
 a_{\epsilon_j}p(r)|\partial_r v_j|^2\,d\omega\,dr
 \ge R_{\ell,\epsilon_j}^{-1}
 \|v_j(s^+_{\ell,\epsilon_j},\cdot)-
        v_j(s^-_{\ell,\epsilon_j},\cdot)\|_{L^2(d\omega)}^2.
\tag{17}
\]
The endpoint traces converge to the corresponding chamber constants by (14); on the outer shell the right endpoint is the actual Dirichlet boundary with trace zero. Dropping all tangential and chamber energies and using (10) gives
\[
 \liminf_j h_{\epsilon_j}(v_j,v_j)\ge q(z).
\tag{18}
\]
The conclusion also holds without selecting the means separately whenever the strong limit exists in (16).

For every fixed \(z\in\mathbb C^3\), an energy recovery family \(v_\epsilon^z\in H^1_0(B)\) is explicit. Make it radial and constant \(z_i\) on the \(i\)-th chamber; on each intervening shell interpolate linearly in its resistance coordinate
\[
 \rho_{\ell,\epsilon}(r)=
 R_{\ell,\epsilon}^{-1}\int_{s^-_{\ell,\epsilon}}^r
              \frac{dt}{a_\epsilon(t)p(t)}\in[0,1].
\]
On the outer shell connect \(z_3\) to zero. The resulting continuous piecewise Sobolev field belongs to \(H^1_0(B)\) for each fixed \(\epsilon\), with exact shell energy equal to the squared endpoint difference divided by \(R_{\ell,\epsilon}\). Its chamber energies are zero. The values on every shell are convex combinations of the endpoints, so the shell \(L^2\) masses vanish. Thus
\[
 v_\epsilon^z\to \sum_i z_i1_{B_i}\quad\hbox{strongly in }L^2,\qquad
 h_\epsilon(v_\epsilon^z,v_\epsilon^z)\to q(z).
\tag{19}
\]
Equations (13)–(19) provide both the compact lower-bound property and exact recovery required by our finite-dimensional limit, with no appeal to a homogenization formula or unresolved thin-domain convergence.

## 5. Norm convergence of Dirichlet resolvents

Let \(D_\epsilon\) be the self-adjoint Dirichlet realization of \(-\nabla\cdot a_\epsilon\nabla\) in \(L^2(B)\), associated to (11). For every fixed \(\epsilon>0\), smooth ellipticity on the ball gives the domain \(H^2(B)\cap H^1_0(B)\). It has compact resolvent. Fix a real \(\zeta>0\), write \(R_\epsilon=(D_\epsilon+\zeta I)^{-1}\), and let \(P_{\mathcal S}\) denote the orthogonal projection onto (12). With the isometric identification of \(\mathcal S\) and the weighted network space, we claim
\[
 \left\|R_\epsilon-(D+\zeta I_{\mathcal S})^{-1}P_{\mathcal S}\right\|_{2\to2}
 \longrightarrow0 .
\tag{20}
\]
The proof is useful because ordinary strong convergence alone would not control algebraic multiplicities after resetting.

For any sequence \(f_j\) bounded in \(L^2\), extract a subsequence weakly converging to \(f\); let \(u_j=R_{\epsilon_j} f_j\). The energy identity yields
\(\|u_j\|_2\le\zeta^{-1}\|f_j\|_2\) and bounded \(h_{\epsilon_j}(u_j,u_j)\). Compactness in §4 therefore gives, on another subsequence, a strong \(L^2\) limit \(u\in\mathcal S\). Each \(u_j\) uniquely minimizes over \(H^1_0(B)\) the strictly convex real functional
\[
 h_{\epsilon_j}(w,w)+\zeta\|w\|^2
          -2\operatorname{Re}\langle f_j,w\rangle.
\]
The lower bound (18) and strong convergence give a lower bound \(q(u)+\zeta\|u\|^2-2\operatorname{Re}\langle f,u\rangle\) for the minimum sequence. Testing by the recovery family (19) of any fixed \(z\in\mathcal S\), whose strong limit allows pairing with the weakly convergent \(f_j\), gives the matching upper bound by the value at \(z\). Thus \(u\) is the unique minimizer on \(\mathcal S\), namely \((D+\zeta I)^{-1}P_{\mathcal S}f\). This reasoning applies to every subsequence and every weakly convergent input sequence.

If (20) failed, some sequence of unit inputs \(f_j\) would have a positive norm difference of the two resolvents bounded away from zero. Extracting a weakly convergent subsequence, the preceding argument gives strong convergence of its \(R_{\epsilon_j}f_j\) to the same value as the finite-rank limiting resolvent applied to \(f_j\). The latter strong convergence follows directly from weak convergence and finite-dimensionality. This contradicts the assumed positive norm difference and proves (20).

## 6. Smooth full-support restart densities and reset resolvents

Choose a fixed \(C^\infty\) decreasing cutoff \(\chi:\mathbb R\to[0,1]\) equal to one for \(s\le-1/4\) and zero for \(s\ge1/4\). Put
\[
 \widetilde g_\epsilon(x)=
 3\chi((|x|-r_1)/\epsilon)+\epsilon(1-|x|^2),\qquad
 g_\epsilon=\widetilde g_\epsilon/
                  \int_B\widetilde g_\epsilon\,dx/|B|.
\tag{21}
\]
The cutoff changes only in the interior of the first shell core, where \(a_\epsilon\) is \(O(\epsilon)\). It is constant near zero and vanishes near the actual boundary. The second term is smooth, strictly positive on \(B\), and zero at its boundary. Thus every \(g_\epsilon\) is smooth radial, belongs to \(H^1_0(B)\), has mass one, and is strictly positive in the open ball. Strongly in \(L^2\),
\[
 g_\epsilon\longrightarrow g_0=3\,1_{B_1}.
\tag{22}
\]
In particular the normalizing denominator tends to one and is bounded away from zero. There is also a crucial uniform form bound
\[
 h_\epsilon(g_\epsilon,g_\epsilon)\le C<\infty .
\tag{23}
\]
Indeed the derivative of the cutoff term is \(O(\epsilon^{-1})\) only on the first shell core of length \(O(\epsilon)\) with coefficient \(O(\epsilon)\), so its energy is bounded. The second term has gradient \(O(\epsilon)\), and the global upper bound \(a_\epsilon\le1/\epsilon\) gives energy \(O(\epsilon)\). The sum bound follows from the quadratic inequality \(|s+t|^2\le2(|s|^2+|t|^2)\), and normalization preserves boundedness. No higher derivatives enter (23).

Let \(H_\epsilon\) be the reset operator in (1), using \(g_\epsilon\) just constructed. Its density is \(L^2\) and defines a continuous functional on \(H^2(B)\), so the closed densely defined realization and equality of spectral data with the corresponding nonlocal \(L^\infty\) realization follow from [3, §2]. We can also directly derive the needed resolvent formula, including its rank-one correction.

Given \(f\in L^2(B)\), solve \((H_\epsilon+\zeta I)u=f\). The constant boundary value \(c\) equals \(\langle u,g_\epsilon\rangle\). Put \(v=u-c\mathbf1\), which has Dirichlet boundary and satisfies \(\langle v,g_\epsilon\rangle=0\), because \(g_\epsilon\) has mass one. The interior equation becomes
\[
 (D_\epsilon+\zeta I)v=f-\zeta c\mathbf1,\qquad
 v=R_\epsilon f-\zeta c R_\epsilon\mathbf1.
\]
The constraint determines the unique scalar
\[
 c=\frac{\langle R_\epsilon f,g_\epsilon\rangle}
         {\zeta\langle R_\epsilon\mathbf1,g_\epsilon\rangle},
\]
whose denominator is strictly positive by positivity of the Dirichlet resolvent applied to \(\mathbf1\) and the nonzero nonnegative density. Thus the resolvent is
\[
 S_\epsilon=(H_\epsilon+\zeta I)^{-1}
 = R_\epsilon+
   (\mathbf1-\zeta R_\epsilon\mathbf1)
   \frac{\langle R_\epsilon\,\cdot,g_\epsilon\rangle}
        {\zeta\langle R_\epsilon\mathbf1,g_\epsilon\rangle}.
\tag{24}
\]
For each fixed coefficient, the Dirichlet resolvent maps \(L^2\) to \(H^2\cap H^1_0\); the constant term makes the solution belong to the exact domain (1). This proves (24) by invertibility, not just as a formal differential identity. Compactness also follows directly: a compact Dirichlet resolvent plus a rank-one operator is compact.

The denominator converges, by (20) and (22), to
\(\zeta\langle(D+\zeta I)^{-1}\mathbf1,g_0\rangle\), strictly positive. In the finite network, \(D+\zeta I\) is a positive definite matrix with nonpositive off-diagonal entries and positive row sums; its solution \(x=(D+\zeta I)^{-1}\mathbf1\) has strictly positive entries by the finite maximum principle. Indeed if the minimum \(x_i\le0\), then \(((D+\zeta I)x)_i\le0\), contradicting the right side one. The limiting reset resolvent formula on \(\mathcal S\) is exactly the inverse of \(A+\zeta I\) with \(A\) in (5): write \(u=v+c\mathbf1\) and \(c=u_1\) so \(v_1=0\), then \(Au=Dv\); the preceding finite algebra is identical. Since \(g_0\in\mathcal S\), \(R_0\) vanishes on \(\mathcal S^\perp\), and \(\mathbf1\in\mathcal S\), the limiting whole-space formula annihilates \(\mathcal S^\perp\). We obtain the norm convergence
\[
 \boxed{\quad
 \|S_\epsilon-(A+\zeta I_{\mathcal S})^{-1}P_{\mathcal S}\|_{2\to2}
 \longrightarrow0 .
 \quad}
\tag{25}
\]
In particular each eigenvalue \(0,5+i,5-i\) of the network gives, for small \(\epsilon\), a single algebraically simple eigenvalue of \(H_\epsilon\) nearby, with convergence to that value. This follows by Riesz projection stability for bounded compact operators under norm convergence, applied to the three nonzero resolvent eigenvalues \(1/\zeta,\ 1/(5+i+\zeta),\ 1/(5-i+\zeta)\), and then applying the invertible resolvent spectral map. For clarity, small fixed disjoint circles around these nonzero compact-operator eigenvalues lie in the resolvent set uniformly for small \(\epsilon\) by the Neumann series, and their Riesz projections converge in norm along the circles. Their finite ranks are then equal to those of the limiting projections, namely one. The corresponding algebraic multiplicities of \(H_\epsilon\) are preserved by the rational resolvent spectral map.

The eigenvalue near zero is exactly zero, since constants satisfy (1) and are annihilated. The other two have nonzero imaginary parts and are a conjugate pair because both coefficients and restart densities are real. The only remaining issue is to show that no additional eigenvalues have smaller real part while escaping these bounded sets vertically. Compact-resolvent convergence alone is insufficient for that; we now establish the missing bound.

## 7. Uniform low-real-part enclosure without a sectoriality assumption on the reset form

Write \(h_\epsilon[v]=h_\epsilon(v,v)\) and choose \(C_g>0\) such that \(\sqrt{h_\epsilon[g_\epsilon]}\le C_g\) by (23). Our \(L^2\) normalization has \(\|\mathbf1\|=1\). Let \(H_\epsilon u=z u\) for a nonzero eigenvalue \(z\). As above let \(c=\langle u,g_\epsilon\rangle\) and \(v=u-c\mathbf1\in H^1_0(B)\), with \(\langle v,g_\epsilon\rangle=0\). We have \(v\ne0\): otherwise \(u\) constant and \(z=0\). The weak interior equation is
\[
 h_\epsilon(v,w)=z\langle v+c\mathbf1,w\rangle \qquad(w\in H^1_0(B)).
\tag{26}
\]
Take the special allowable test function
\[
 w=v-\langle v,\mathbf1\rangle\,g_\epsilon.
\tag{27}
\]
Both terms have zero Dirichlet trace, and \(\langle\mathbf1,w\rangle=0\) by the mass normalization of \(g_\epsilon\). Also \(\langle v,w\rangle=\|v\|^2\), because \(\langle v,g_\epsilon\rangle=0\). Thus (26) gives the exact identity
\[
 z\|v\|^2=h_\epsilon[v]
    -\overline{\langle v,\mathbf1\rangle}\,h_\epsilon(v,g_\epsilon).
\tag{28}
\]
Our inner product is linear in the first argument, accounting for the conjugate on the scalar in (28). By positivity of the Dirichlet form, Cauchy–Schwarz implies
\[
 \left|\,z-\frac{h_\epsilon[v]}{\|v\|^2}\,\right|
 \le C_g \sqrt{\frac{h_\epsilon[v]}{\|v\|^2}} .
\tag{29}
\]
In particular, putting \(t=h_\epsilon[v]/\|v\|^2\ge0\), all nonzero eigenvalues satisfy
\[
 \operatorname{Re}z\ge t-C_g\sqrt t\ge -C_g^2/4,\qquad
 |\operatorname{Im}z|\le C_g\sqrt t.
\tag{30}
\]
This is a uniform enclosure irrespective of the growth of the coefficient contrast. Its derivation uses the Dirichlet-component test space and a uniformly energy-bounded **restart density**, not a claim that the reset operator has a uniformly sectorial numerical range. In fact [3, Thm. 3.1] shows the numerical range of their reset operator is the whole plane, so the distinction matters.

For any fixed upper real-part bound \(M>0\), from \(t-C_g\sqrt t\le M\) we obtain
\[
 \sqrt t\le \frac{C_g+\sqrt{C_g^2+4M}}2.
\]
Thus all eigenvalues with real part \(\le M\) lie in a single compact rectangle, independent of \(\epsilon\):
\[
 -C_g^2/4\le\operatorname{Re}z\le M,\qquad
 |\operatorname{Im}z|\le
 \frac{C_g}{2}\bigl(C_g+\sqrt{C_g^2+4M}\bigr).
\tag{31}
\]
Zero also belongs to this rectangle. Since \(H_\epsilon\) has compact resolvent, spectral points there are eigenvalues of finite algebraic multiplicity.

Set \(M=6\). Choose disjoint neighborhoods of \(0,5+i,5-i\), contained in \(\{\operatorname{Re}z<6\}\) and with the latter two bounded away from the real axis. The compact spectral convergence in §6 gives exactly one eigenvalue in each, with multiplicity one, when \(\epsilon\) is sufficiently small. There are no further eigenvalues in the compact rectangle (31): if there were such a sequence outside the neighborhoods, extract a subsequential limit \(z_*\) in that rectangle. The resolvent map \((z+\zeta)^{-1}\) sends these eigenvalues to the spectra of \(S_\epsilon\). The limiting zero of the compact operator cannot be approached by this sequence because \(z\) stays bounded; similarly \(z_*\ne-\zeta\) since \(\|S_\epsilon\|\) is bounded by (25), so the resolvent eigenvalues cannot diverge. Consequently \(w_*=(z_*+\zeta)^{-1}\ne0\) belongs to the spectrum of the norm limit (25). The only such points correspond to \(z_*=0,5+i,5-i\), a contradiction to the choice of neighborhoods. Equivalently one may use the uniform invertibility of \(wI-S_\epsilon\) on the compact complement of the three spectral circles away from zero.

This proves the precise count claimed in Theorem 1. Because the two nonzero eigenvalues in this closed half-plane are simple conjugates and are genuinely nonreal, their common real part is \(\lambda_1(\mu_\epsilon)\), and no real eigenvalue equals it. This completes the negative answer in the symmetric divergence-form model.

## 8. Quantitative strengthening: no upper oscillation ratio and no positive relative Dirichlet-gap bound

The construction is not limited to three equal chambers. In the same exact smooth scalar conductivity class on a fixed unit ball, the leading nonzero spectral pair can be arbitrarily close in angle to the imaginary axis. Simultaneously its real part can be arbitrarily small relative to the first killed Dirichlet eigenvalue.

**Corollary.** Fix \(d\ge2\), \(T>0\) and \(\delta>0\). There exist a smooth strictly positive scalar radial conductivity \(a\) on the unit ball and a smooth strictly positive normalized restart density \(g\) on its interior, as in Theorem 1, for which the leading nonzero spectrum of \(H_\mu\) consists of a simple conjugate pair \(\lambda_\pm\), with
\[
 0<\operatorname{Re}\lambda_+<\delta\,\lambda_D,
 \qquad \frac{|\operatorname{Im}\lambda_+|}
                 {\operatorname{Re}\lambda_+}>T,
\]
where \(\lambda_D>0\) is the lowest Dirichlet eigenvalue of the *same* interior operator without restart. In particular the ratio of the magnitude of the oscillatory frequency to the decay rate is unbounded, and there is no universal positive lower bound for the ratio of reset spectral gap to killed Dirichlet gap in this fixed-domain multidimensional scalar divergence model. This strengthens the counterexample and quantitatively addresses the comparison question Q2 of [1] in the fixed smooth ball scalar model. It is not claimed to be the first negative result for drifted or one-dimensional diffusions.

### 8.1. General nested-chamber realization

For an integer \(N\ge3\) choose positive chamber masses \(m_1,\dots,m_N\) summing to one, strictly positive conductances \(c_1,\dots,c_{N-1}\) along the path of adjacent chambers, and \(c_N>0\) for the outer Dirichlet boundary. Put \(r_j=(\sum_{i=1}^j m_i)^{1/d}\) for \(j<N\) and \(r_N=1\). The conductivities are constructed exactly as in §3, with \(N\) full shells at these radii, core coefficient \(c_j\epsilon/p(r_j)\), and high conductivity \(1/\epsilon\) elsewhere. For fixed data all radii are positive and separated, so all positivity, smoothness and disjointness assertions continue to hold once \(\epsilon\) is sufficiently small. The resistances still tend to \(1/c_j\), the chamber volumes to \(m_i\), and the compact limit energy is
\[
 q(x)=\sum_{j=1}^{N-1}c_j|x_j-x_{j+1}|^2+c_N |x_N|^2
 \quad\text{on }\mathbb C^N\text{ with norm }
 \|x\|_m^2=\sum_{i=1}^N m_i |x_i|^2 .
\]
Indeed (14) applies on each of the finitely many chambers, (15) bounds the mass on each shell, (17) bounds each radial jump by its resistance, and the recovery (19) is constructed on every shell. Summing over the fixed finite collection gives the same compact convergence and hence (20) in the enlarged step-function subspace. All constants may depend on the fixed masses, conductances, dimension and number of chambers, but not on the subsequent \(\epsilon\to0\).

For reset to the first chamber choose density as in (21) with its core coefficient \(3\) replaced by \(1/m_1\). It tends in \(L^2\) to \(m_1^{-1}1_{B_1}\), has mass one, remains smooth positive in the interior, and has uniformly bounded energy (23) for fixed data. The finite reset evaluation functional is \(x\mapsto x_1\). The same norm-resolvent construction (24)–(25) gives the network reset matrix
\[
 A_N=D_N-D_N{\bf1}e_1^{\mathsf T},
 \qquad
 (D_Nx)_i
 =\frac{c_{i-1}}{m_i}(x_i-x_{i-1})
  +\frac{c_i}{m_i}(x_i-x_{i+1}).
\]
Here \(c_0=0\), the absent left neighbor term is zero, and \(x_{N+1}=0\) for the Dirichlet outer boundary. The proof of bounded-real-part spectral exclusion (26)–(31) is independent of the number of chambers. Thus each desired finite collection of low-real-part network eigenvalues separated by a vertical line transfers with its algebraic multiplicities to the continuum for small \(\epsilon\). For the killed Dirichlet operator its principal eigenvalue converges to that of \(D_N\) by the self-adjoint norm-resolvent convergence (20): the largest positive eigenvalue of the positive compact resolvent converges in norm to that of the finite limit, which is \((\lambda_{\min}(D_N)+\zeta)^{-1}>0\).

### 8.2. A nearly directed cycle in a reversible killed medium

Take \(R>1\), masses \(m_i=R^{i-1}/\sum_{j=1}^N R^{j-1}\), and conductances \(c_i=m_i\) for every \(i\), including the outer kill \(c_N=m_N\). Then the forward path rate \(c_i/m_i\) is one, the reverse rate \(c_i/m_{i+1}\) is \(R^{-1}\), and the last site's killing rate is one. Reset the killed mass at the first site. Thus in coordinate form the finite reset generator tends as \(R\to\infty\), with \(N\) fixed, to \(I-P_N\), where \(P_Nx=(x_2,x_3,\ldots,x_N,x_1)\) is the cyclic shift. Its eigenvalues are exactly
\[
 \nu_k=1-e^{2\pi i k/N},\qquad 0\le k<N .
\]
They are simple, and among nonzero eigenvalues the smallest real part occurs precisely for \(k=1,N-1\). This pair is nonreal and, for \(N=3\), is the only nonzero pair; for \(N\ge4\) its real part is strictly separated from those of the other nonzero eigenvalues. The corresponding ratio is
\[
 \frac{|\operatorname{Im}\nu_1|}{\operatorname{Re}\nu_1}
 =\cot(\pi/N).
\]
By ordinary continuity of finite-dimensional characteristic polynomials and stability of algebraically simple eigenvalues, the reset matrix at every sufficiently large finite \(R\) has exactly the analogous leading simple conjugate pair \(\nu_\pm(R)\), tending to \(\nu_1,\overline{\nu_1}\). The zero eigenvalue is exact from row sums and remains simple. There is a vertical line with positive separation from the finite spectrum between this leading pair and any subsequent positive-real-part eigenvalues; if there are no subsequent finite eigenvalues one may simply place the line a fixed distance to their right. Equation (31) and norm-resolvent convergence transfer this rank and leading-pair statement to the continuum for all sufficiently small \(\epsilon\) at the fixed \(N,R\).

For the Dirichlet comparison, conjugate the killed matrix by \(\operatorname{diag}(\sqrt m_i)\). The resulting real symmetric tridiagonal matrix has first diagonal entry one, all other diagonal entries \(1+R^{-1}\), and adjacent off-diagonal entries \(-R^{-1/2}\). Its operator-norm distance from the identity is at most \(R^{-1}+2R^{-1/2}\), by the triangle inequality and the norm-one unilateral shifts on the finite path. In particular its principal eigenvalue \(\lambda_{\min}(D_N)\to1\) as \(R\to\infty\).

Now first choose \(N\) large enough that \(1-\cos(2\pi/N)<\delta\) and \(\cot(\pi/N)>T\), both strictly. Then choose finite \(R\) sufficiently large that the corresponding finite leading-pair oscillation and Dirichlet-gap ratios satisfy the same strict inequalities. Finally choose \(\epsilon>0\) sufficiently small in the continuum construction that these inequalities persist, using the precise leading-pair and principal Dirichlet convergence just proved. These are sequential finite choices; no claim of a joint uniform rate in \(N,R,\epsilon\) is used. Each resulting smooth conductivity on the unit ball is positive and uniformly elliptic in space, and its restart density is smooth positive in the interior. This establishes the corollary.

## 9. Scope and implications

The mechanism is the directed cycle generated by redistribution itself. Before redistribution the finite limiting network and every smooth killed differential operator are self-adjoint in the normalized Lebesgue measure. The interior conductances are symmetric; the nonselfadjointness arises solely because the last chamber's boundary leakage resets the particle preferentially to the first. The resulting low modes need not relax by a real spectral exponent alone; the leading pair can have a nonzero oscillatory frequency. This is an operator statement, not a claim about a particular experimental time trace.

The construction does not assert the result for constant conductivity on a ball, for a fixed uniform contrast bound, or for every restart density. It answers the universal assertion in [3] by a single admissible counterexample family in each allowed dimension \(d\ge2\). It also gives full-support smooth positive restart densities, although the limiting network's reset is supported on just one node. The proof explicitly controls all competing low-real-part eigenvalues, avoiding the invalid inference from the mere existence of a complex pair.

The original question in [1] permitted a drift term compatible with self-adjointness in a weighted reversible reference measure and was answered negatively in that generality by [2]. An explanation of the reversible-reference nuance is as follows. On a bounded interval, a reversible generator of the form \(L=(1/\rho)\partial_x(\rho a\partial_x)\) with smooth strictly positive reversible density \(\rho\) may be written, after the increasing quantile coordinate \(y=\int^x\rho(t)\,dt\) (up to normalization), as \(L=\partial_y(a\rho^2\partial_y)\). This transformation carries the restart probability by pushforward and preserves the nonlocal common-boundary condition. In particular the constant-drift example [2] has a one-dimensional Lebesgue divergence-form version. Our result instead concerns the explicitly higher-dimensional, fixed smooth ball in [3, §1.1, Question 1.1], with a scalar radial coefficient, and is proved with an exact low-spectrum count. No broader novelty claim is made.

## References

[1] I. Ben-Ari and R. G. Pinsky, *Spectral analysis of a family of second-order elliptic operators with nonlocal boundary condition indexed by a probability measure*, J. Funct. Anal. 251 (2007), 122–140, [arXiv:0707.0612](https://arxiv.org/abs/0707.0612). The source spectral-gap reality question, printed p. 12, Q1, under killed self-adjointness in the reversible weighted measure (p. 5), and comparison Q2.

[2] M. Kolb and A. Wübker, *Spectral analysis of diffusions with jump boundary*, J. Funct. Anal. 261 (2011), [arXiv:1101.2679](https://arxiv.org/abs/1101.2679). The introduction explicitly answers the original broad questions 1 and 2 negatively using constant drift in an interval. This is prior to our restricted model and must be credited.

[3] D. Krejčiřík, V. Lotoreichik, K. Pankrashkin and M. Tušek, *Spectral analysis of the multi-dimensional diffusion operator with random jumps from the boundary*, [arXiv:2006.14392v2](https://arxiv.org/abs/2006.14392v2), November 4, 2020, especially printed pp. 2–3, Question 1.1 and its d≥2 symmetric divergence-form setting; §2, Thm. 2.5 and Proposition 2.9 (Hilbert-space realization, rank-one resolvent and spectral correspondence); Thm. 3.1 (numerical range); Thms. 5.4, 5.8 and Prop. 5.7 (earlier partial positive results).

[4] Y. J. Leung, W. V. Li and Rakesh, *Spectral analysis of Brownian motion with jump boundary*, Proc. Amer. Math. Soc. 136 (2008), 4427–4436. One-dimensional standard Brownian motion reality result and other examples; the square-integrable multidimensional source [3] explicitly distinguishes this from the still-asked Question 1.1.

[5] I. Ben-Ari, *Coupling for drifted Brownian motion on an interval with redistribution from the boundary*, Electron. Commun. Probab. 19 (2014), no. 16, 1–11, [DOI 10.1214/ECP.v19-2756](https://doi.org/10.1214/ECP.v19-2756), introduction and the drift precedent.

Independent cold mathematical reviews reconstructed the baseline counterexample and quantitative extension without finding a gap, including nonradial shell compactness, norm-resolvent convergence, the special Dirichlet-component energy identity, and the directed-cycle limit. Focused current primary-source, repository, full WRS (14,045 records), and live AIRR (5,288 records) screening found no exact matching result in the fixed smooth scalar multidimensional ball model. The earlier weighted-reversible drift counterexamples and one-dimensional coordinate consequence are explicitly credited above. The accompanying exact diagnostic checks the three-node characteristic polynomial and discriminant, thirty finite weighted killed/reset matrices and ten cycle characteristic polynomials; the analytic proof, not this finite check, establishes every dimension and arbitrary ratio.

