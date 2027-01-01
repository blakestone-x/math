# Nonlinear Maxwell gas mixtures with infinitely many species: global small-data solvability and an exact uniform stability criterion

Blake Stone — 1 January 2027

## Abstract

We establish the perturbative nonlinear Maxwell-molecule Boltzmann Cauchy theory on a three-dimensional torus for an arbitrary finite, countable or continuous species space, without a lower bound on individual species concentrations. Under a uniform \(L^2\) row bound on the symmetric collision-strength kernel and uniform cutoff angular nondegeneracy, the equation is a locally Lipschitz semilinear equation in a relative Gaussian velocity \(L^2\) space with spatial Sobolev regularity \(r>3/2\). The exact criterion for uniform small-data exponential convergence to the chosen global Maxwellian with matching collision invariants is: no inactive species, an essentially compact positive mass range, a positive minimal total collision degree, and a positive scalar species-network gap modulo its kernel. Sufficiency follows from the companion spatial linearized theorem, an elementary uniform Maxwell gain bound by Gaussian detailed balance, and a nonlinear contraction argument. The full physical density is nonnegative via a separate shifted-loss iteration, and all collision invariants are preserved. Necessity is proved by differentiating at equilibrium only in bounded admissible nonnegative perturbations; we show these tangent directions are dense in the relevant homogeneous kernel complement, including disconnected networks. This yields a nonlinear infinite-species extension of the finite-mixture research program of Briant–Daus, in the stated Maxwell Sobolev setting. No nonlinear hard-potential or non-cutoff theorem is claimed.

## 1. Exact source, model and theorem

Briant and Daus [1], arXiv:1601.00326v3 (29 June 2016), establish a complete finite-mixture close-to-equilibrium theory in Theorem 2.2, printed p.11, including positive solutions, conservation and exponential convergence in a mixed \(L_v^1L_x^\infty\) velocity-weighted norm. Their velocity spectral gap Theorem 3.3 and explicit infinite-species question in Remark 3.7(2), printed p.19, motivated the companion [2]. The exact Maxwell spectral theorem [3] and spatial linearized theorem [4] address the velocity and inhomogeneous linear stages. The present result supplies the nonlinear small-data stage for elastic cutoff Maxwell molecules in the relative Gaussian spatial Sobolev setting. It does not claim the stronger mixed-norm, nonlinear hard-potential or velocity-weight-threshold conclusion of finite-mixture [1] for infinitely many species.

Classical perturbative Boltzmann methods, including the nonlinear energy/semigroup approach for a single species, are antecedents, as are the finite-mixture theorems [1],[5],[6]. Our contribution is the uniform species-continuum bilinear bound and the exact nonlinear stability criterion using the preceding infinite-mixture gap results, with full nonnegativity, conservation, and the dense admissible nonlinear tangent argument. The fixed point itself is standard semilinear theory.

Let \((S,\pi)\) be a standard Borel probability species space, and \(m:S\to(0,\infty)\) any measurable finite positive masses. For countably many species \(\pi(\{s\})\) specifies its equilibrium concentration after normalizing their sum to one. There is no lower concentration bound. Write \(w(s,t)=w(t,s)\ge0\) for measurable pair strengths and assume
\[
 W_2=\operatorname{esssup}_{s\in S}
             \left(\int_S w(s,t)^2\,d\pi(t)\right)^{1/2}<\infty .
\tag{1}
\]
Thus the actual total degree \(d(s)=\int w(s,t)d\pi(t)\) is at most \(W_2\). The stronger \(L^2\) row assumption is explicit: a bounded \(L^1\) row alone suffices for the Maxwell linearization but is not asserted sufficient for the bilinear map used here. Complete uniformly bounded strengths satisfy (1). We allow disconnected graphs and possible inactive species in the necessity and local theory below.

Angular profiles \(b_{s,t}(z)\), \(-1\le z\le1\), are nonnegative measurable, symmetric in s,t and bounded above by B uniformly. On every active pair (\(w(s,t)>0\) modulo the pair measure) assume the same angular overlap as in [2]–[4]:
\[
 \inf_{\omega,\omega'\in\mathbb S^2}\int_{\mathbb S^2}
   \min\{b_{s,t}(\omega\cdot u),b_{s,t}(\omega'\cdot u)\}\,d\sigma(u)
 \ge\kappa>0.
\tag{2}
\]
Spherical measure is normalized probability. We do not require evenness in the angle. These conditions include the isotropic Maxwell model.

At common equilibrium temperature 1 and zero mean velocity, species s has normalized Maxwellian
\[
 M_s(v)=(m(s)/(2\pi))^{3/2}\exp(-m(s)|v|^2/2).
\]
The normalized velocity variable is \(X=\sqrt{m(s)}v\), so \(M_s(v)\,dv=G(dX)\), standard Gaussian probability in \(\mathbb R^3\). Write the actual density relative to \(\pi\) as \(M_s(v)f_s(x,X)\); thus the chosen equilibrium is the constant relative ratio \(f_s(x,X)=1\). In a discrete mixture, the usual density of species s is \(\pi(\{s\})M_s(v)f_s(x,X)\). Work on the normalized-volume torus \(\mathbb T^3_L\), and set
\[
 H=L^2(S\times\mathbb R^3,\pi\otimes G),\qquad
 \mathcal X_r=H^r(\mathbb T_L^3;H),\qquad r>3/2 .
\tag{3}
\]
The Sobolev order r is spatial only; no velocity differentiability is assumed. All norms are relative-Gaussian norms, equivalently density perturbations with the standard \(M_s^{-1}\) squared weight and species concentration weighting. We write \(h=f-1\).

For a collision between masses \(m=m(s),n=m(t)\), put \(a=\sqrt{m/(m+n)}, b=\sqrt{n/(m+n)}\) (here the scalar b is distinct from the angular kernel), and use independent normalized Gaussian variables X,Y. Write
\[
 Z=aX+bY,\quad W=bX-aY,\quad\omega=W/|W|,\quad
 X'=aZ+b|W|\omega',\quad Y'=bZ-a|W|\omega'.
\tag{4}
\]
In physical velocities this is exactly the elastic center-of-mass collision law. The collision preserves the Gaussian physical equilibrium product; its old and new directions at fixed Z and radius are symmetric under kernel \(b_{s,t}(\omega\cdot\omega')\). The Maxwell molecules model has no relative-speed factor.

For (possibly signed) ratios \(f,g\in H\), initially say bounded, define
\[
\begin{split}
 Q(f,g)_s(X)&=Q^+(f,g)_s(X)-f_s(X)L(g)_s,\\
 Q^+(f,g)_s(X)&=\int_S w(s,t)\,d\pi(t)
      \int G(dY)d\sigma(\omega')\,b_{s,t}(\omega\cdot\omega')\,
                         f_s(X')g_t(Y'),\\
 L(g)_s&=\int_S w(s,t)c(s,t)
          \left(\int g_t(Y)\,G(dY)\right)d\pi(t),\\
 c(s,t)&=\tfrac12\int_{-1}^1 b_{s,t}(z)\,dz\le B .
\end{split}
\tag{5}
\]
This is the standard relative-density Maxwell mixture collision equation, with the loss term simplified using the constant angular integral c. The bilinear form is well-defined on the full H by the estimate below. The nonlinear evolution is
\[
 \partial_t f_s+\frac{X}{\sqrt{m(s)}}\cdot \nabla_x f_s=Q(f,f)_s .
\tag{6}
\]
Its linearization about f=1 is \(\partial_t h=-A h-(X/\sqrt m)\cdot\nabla_xh\), where A is the nonnegative Maxwell collision operator of [3]; we verify the exact relation below. Let \(\mathcal K=\ker A\subset H\) and P its orthogonal projection. By [3] and [4] the spatial stationary projection for this linearization is
\[
 \Pi h=P\left(\int_{\mathbb T_L^3}h(x)\,dx\right).
\tag{7}
\]
It is a bounded orthogonal projection in \(\mathcal X_r\), since it acts on the zero Fourier mode alone. The compatibility condition \(\Pi h_0=0\) expresses that the initial relative density has the same collision invariants as the chosen equilibrium f=1. We use the actual kernel even for disconnected networks and mass distributions where some formal physical moment is not in H. In the complete comparable-mass model, this is precisely total mass of every species, common total momentum and energy matching the prescribed equilibrium, as in [1].

Write \(S_+=\{s:d(s)>0\}\) for active species. Define
\[
 \begin{split}
 d_*&=\operatorname{essinf}_{s\in S_+} d(s),\\
 \mathcal E_w(F)&=\tfrac12\iint w(s,t)|F(s)-F(t)|^2\,d\pi(s)d\pi(t),\\
 \mathcal I_w&=\{F\in L^2(\pi|_{S_+}):\mathcal E_w(F)=0\},\\
 \lambda_w&=\inf_{F\notin\mathcal I_w}
        \frac{\mathcal E_w(F)}{\operatorname{dist}_{L^2(\pi|_{S_+})}
                                    (F,\mathcal I_w)^2}.
 \end{split}
\tag{8}
\]
Functions on active species can be extended by zero outside it in every collision integral. If the scalar form is identically zero on the active space, the quotient infimum is over the empty set and is \(+\infty\).

**Definition.** Uniform small-data exponential stability in \(\mathcal X_r\) means that some \(\epsilon_0>0,C<\infty,\eta>0\) work for *all* initial \(f_0=1+h_0\ge0\) almost everywhere with \(h_0\in\mathcal X_r\), \(\Pi h_0=0\) and \(\|h_0\|_{\mathcal X_r}\le\epsilon_0\): the nonlinear initial-value problem has a unique global mild solution \(f=1+h\), \(h\in C([0,\infty),\mathcal X_r)\), which is nonnegative, preserves the matching collision invariants, and satisfies
\[
 \|h(t)\|_{\mathcal X_r}\le C e^{-\eta t}\|h_0\|_{\mathcal X_r}
 \qquad(t\ge0).
\tag{9}
\]
Uniformity here includes the same prefactor and positive rate for every admissible sufficiently small datum, not merely some datum-dependent asymptotic relaxation.

**Theorem.** For the elastic cutoff Maxwell model (1)–(6):

1. For any masses and graph in these assumptions, the equation is a locally well-posed mild equation in \(\mathcal X_r\) for arbitrary initial ratios in that space, with locally Lipschitz dependence, preservation of the global \(L^2\) collision invariants while the mild solution exists, and nonnegativity for nonnegative initial data.
2. Uniform small-data exponential stability as defined above holds if and only if
\[
 \boxed{\quad \pi(S\setminus S_+)=0,\qquad
       0<m_-\le m(s)\le m_+<\infty\ \text{a.e. for some }m_-,m_+,\qquad
       d_*>0,\quad \lambda_w>0 .\quad}
\tag{10}
\]
For the active subsystem one simply omits the inactive-species condition. If no species is active there is only free transport and (9) fails on the nontrivial torus. Within any class with uniform bounds on \(m_-,m_+,W_2,B,\kappa\), positive uniform lower bounds on \(d_*,\lambda_w\), and fixed r,L, the positive-smallness threshold and rates in (9) can be chosen uniformly across arbitrary finite, countable or continuous species spaces and their concentrations.
3. In particular for complete uniformly comparable pair strengths \(0<w_-\le w(s,t)\le w_+<\infty\), (9) holds precisely when the mass range is essentially compact positive. This includes infinitely many species of arbitrarily small concentrations and continuous label distributions.

The collision model, pointwise positivity and conserved moments are not replaced by a linear or artificial relaxation equation in this result. It is the full nonlinear elastic Maxwell Boltzmann equation (6). We prove a uniform perturbative theorem, not large-data global existence. The hard-potential cross-pair velocity and spatial linear results in [2],[4] do not by themselves give the bilinear nonlinear bound here when the relative speed is present, and we make no such extrapolation.

## 2. Exact velocity-space bilinear estimate

The elementary gain estimate is the key to avoiding all number-of-species factors. Fix a pair s,t with finite positive masses and suppress those subscripts on its angular profile. For \(f_s,g_t\in L^2(G)\), write
\[
 T_{s,t}(f_s,g_t)(X)
 =\int G(dY)d\sigma(\omega')\, b_{s,t}(\omega\cdot\omega')
                            f_s(X')g_t(Y').
\tag{11}
\]
Its angular total is c(s,t) independently of X,Y (off the null set W=0). By Cauchy–Schwarz with the nonnegative angular/Gaussian weight,
\[
 \begin{split}
 |T_{s,t}(f_s,g_t)(X)|^2
 &\le c(s,t)
 \int G(dY)d\sigma(\omega')\, b_{s,t}(\omega\cdot\omega')
                    |f_s(X')|^2|g_t(Y')|^2 .
 \end{split}
\tag{12}
\]
Integrate now in X with G. In the normalized coordinates Z,W of (4), Z and W are independent standard Gaussians, the radial law of W is unchanged by collision, and its old and new angular variables have symmetric density \(b_{s,t}(\omega\cdot\omega')\) relative to the product of two spherical uniform measures. This is the exact pre/post Gaussian detailed balance, not independence of X' and old X. It converts the right-hand integral to
\(c(s,t)\int G(dX)G(dY)|f_s(X)|^2|g_t(Y)|^2\).
Thus
\[
 \|T_{s,t}(f_s,g_t)\|_{L^2(G)}
   \le c(s,t)\,\|f_s\|_{L^2(G)}\|g_t\|_{L^2(G)}
   \le B\,\|f_s\|_G\|g_t\|_G .
\tag{13}
\]
This constant is independent of all masses. The integrals are justified for general signed \(L^2\) factors by applying the same nonnegative calculation to absolute values: if the integrated square bound is finite then the conditional absolute integral in (11) is finite for almost every X. The pair loss \(c(s,t) f_s(X)\int g_t\,dG\) has exactly the same upper norm bound by Gaussian Cauchy–Schwarz. No relative speed factor occurs here.

Let \(a(s)=\|f_s\|_G\), \(b_1(t)=\|g_t\|_G\). These are measurable species functions in \(L^2(\pi)\). Minkowski's integral inequality and (13) give for a.e. s
\[
 \|Q^+(f,g)_s\|_G\le B a(s)\int w(s,t)b_1(t)\,d\pi(t)
 \le BW_2 a(s)\|g\|_H.
\tag{14}
\]
The last inequality is precisely the row \(L^2\) hypothesis (1). Take the \(L^2(\pi(ds))\) norm and apply the analogous estimate to the loss. We obtain
\[
 \|Q^+(f,g)\|_H\le BW_2\|f\|_H\|g\|_H,\qquad
 \|Q(f,g)\|_H\le 2BW_2\|f\|_H\|g\|_H .
\tag{15}
\]
These prove the Bochner integrability and the unique continuous extension of the pair integrals to H. Measurability follows from (4) and the jointly measurable angular/mass/strength parameters by Fubini, first on simple measurable functions and then using the norm bound (or directly with absolute values). The independent Gaussian interpretation of the normalized variables is important: a naive density-space estimate with minimal species concentration would fail to give (15).

The scalar loss has the uniform species bound
\[
 \operatorname{esssup}_{s\in S}|L(g)_s|\le BW_2\|g\|_H ,
\tag{16}
\]
again by row \(L^2\) and Gaussian Cauchy–Schwarz. For real nonnegative g its loss coefficient is nonnegative, and \(Q^+(f,g)\) is nonnegative for nonnegative f,g.

For the spatial Sobolev extension, view Q pointwise in x as a bounded bilinear map \(H\times H\to H\). Any such map is bounded
\(\mathcal X_r\times\mathcal X_r\to\mathcal X_r\) for \(r>3/2\), with a constant depending only on \(r,L\) and its bilinear norm; no algebra property of H itself is needed. To verify, take finite spatial Fourier expansions. For output mode k, its Fourier coefficient is \(\sum_\ell Q(f_\ell,g_{k-\ell})\). Write \(\langle k\rangle=(1+|k|^2)^{1/2}\). The inequality
\(\langle k\rangle^r\le C_r(\langle\ell\rangle^r+\langle k-\ell\rangle^r)\)
bounds the weighted output coefficient sequence by the sum of convolutions of the coefficient-norm sequences, with the weight on one input or the other. Young's \(\ell^2 *\ell^1\) inequality, (15), and
\[
 \sum_k\|f_k\|_H
 \le\left(\sum_{k\in(2\pi/L)\mathbb Z^3}\langle k\rangle^{-2r}\right)^{1/2}
         \|f\|_{\mathcal X_r}
\tag{17}
\]
prove the claim because \(2r>3\). Density extends it to all inputs; also (17) gives the pointwise-in-x \(H\)-valued sup bound by uniform convergence of Fourier series. In particular there is \(C_r^{\rm bil}\), proportional to \(BW_2\) with a torus/Sobolev factor, such that
\[
 \|Q(f,g)\|_{\mathcal X_r}
       \le C_r^{\rm bil}\,\|f\|_{\mathcal X_r}\|g\|_{\mathcal X_r},
\quad
 \|L(g)\|_{L^\infty_{x,s}}\le C_{r,L}BW_2\|g\|_{\mathcal X_r}.
\tag{18}
\]
The loss product and gain separately obey the corresponding bilinear Sobolev estimates as above. These are the required uniform nonlinear estimates, not merely per-species bounds requiring \(\sup_s\|f_s\|\) as an extra assumption.

## 3. Exact linearization and conservation

For clarity we check the relation between (5) and the linearized form in [3], and the exact nonlinear collision invariants. For any f and test \(\psi\) in H, symmetry of \(w(s,t)\) and the angular profile between species, swapping the endpoint variables, and pre/post detailed balance give
\[
\begin{split}
 \langle Q(f,f),\psi\rangle_H
 =\frac12\iint w(s,t)\,d\pi(s)d\pi(t)
 \int G(dX)G(dY)d\sigma(\omega')\, b_{s,t}(\omega\cdot\omega')
 f_s(X) f_t(Y)\,
 \overline{\big(\psi_s(X')+\psi_t(Y')-\psi_s(X)-\psi_t(Y)\big)} .
\end{split}
\tag{19}
\]
Here inner products are linear in the first variable. To see the factors, first expand (5) paired with \(\psi_s(X)\); exchange s,t and X,Y, which reverses both relative directions and preserves their cosine, obtaining the identical expression with \(\psi_t(Y)\). Average the two. Pre/post interchange on the gain term then replaces the product of outgoing f factors by the incoming product and the sum of original test functions by the outgoing sum. This yields (19). These transformations are legitimate for arbitrary H factors: for example the absolute integral of \(f_s(X')f_t(Y')\psi_s(X)\) under the collision weight is bounded by the integral in s,t of \(B w(s,t)\|f_s\|_G\|f_t\|_G\|\psi_s\|_G\) by (13) for absolute values and Gaussian Cauchy–Schwarz. The latter is at most \(B W_2\|f\|_H^2\|\psi\|_H\) by the same row bound (14). The other terms are analogous. Thus (19) is an actual form identity on H, not formal cancellation of potentially infinite sums.

If \(\psi\in\mathcal K=\ker A\), its collision difference in (19) vanishes almost everywhere in collision measure, as the linearized form is the nonnegative square of this difference. Therefore
\[
 \langle Q(f,f),\psi\rangle_H=0\qquad\forall f\in H,\ \psi\in\mathcal K.
\tag{20}
\]
In particular \(P Q(f,f)=0\). No integrability of a formal momentum coefficient outside the actual H kernel has been assumed; this uses exactly the kernel from [3], including disconnected graphs and any inactive data. It recovers the usual mass/momentum/energy conservation for complete active species with comparable masses.

Also \(Q(1,1)=0\) pointwise by (5). Differentiate (19) at \(f=1+\epsilon h\) at \(\epsilon=0\). By bounded bilinearity this gives
\[
 \langle Q(h,1)+Q(1,h),\psi\rangle_H
   =\frac12\iint w\,\mathbb E_{X,Y}\int b\, (h_s(X)+h_t(Y))
             \overline{\Delta\psi}\,d\sigma\,d\pi(s)d\pi(t),
\tag{21}
\]
where \(\Delta\psi=\psi_s(X')+\psi_t(Y')-\psi_s(X)-\psi_t(Y)\). Under pre/post swap this difference changes sign, while the h pair sum becomes its outgoing value. Average the original and changed forms: \((h_{\rm in}-h_{\rm out})\overline{\Delta\psi}=-\Delta h\,\overline{\Delta\psi}\). The factor becomes \(-1/4\), exactly the negative polarized Maxwell collision form of [3, Eq. (5)]. Hence
\[
 Q(h,1)+Q(1,h)=-A h .
\tag{22}
\]
There is no missing diagonal or factor from concentration normalization. This confirms precisely the linear semigroup to which the nonlinear theorem is applied.

Transport acts as the unitary group \(U(t)\) on \(\mathcal X_r\), given by translating \(x\) by \(-tX/\sqrt{m(s)}\) in each species and velocity; on Fourier coefficients it is multiplication by \(\exp(-it\,k\cdot X/\sqrt m)\). Strong continuity follows by dominated convergence per mode and truncation of the Fourier series. The global spatial average is unchanged by U, so \(\Pi U(t)=\Pi\); also \(\Pi S(t)=\Pi\) for the linearized spatial semigroup S of [4]. Applying spatial integration and (20), any full mild solution of (6) in \(\mathcal X_r\) preserves \(\Pi f(t)=\Pi f_0\). This is exact conservation of all its global \(L^2\) collision invariants. In particular compatibility \(\Pi h_0=0\) persists. The statement follows directly by applying the bounded projection to the mild integral; no differentiability in x or velocity is needed beyond the specified spatial Sobolev norm.

## 4. Local mild well-posedness and differentiability at equilibrium

The mild form of (6) on \(\mathcal X_r\) is
\[
 f(t)=U(t)f_0+\int_0^t U(t-\tau)\,Q(f(\tau),f(\tau))\,d\tau .
\tag{23}
\]
The bounded bilinear map (18) and the strongly continuous unitary group give a contraction in a ball of \(C([0,T],\mathcal X_r)\) for sufficiently small T depending only on the ball radius and bilinear constant. For instance the map bounds the integral by \(T C_r^{\rm bil}R^2\) in a radius-R sup norm ball, and its Lipschitz constant there is at most \(2T C_r^{\rm bil}R\) because
\(Q(f,f)-Q(g,g)=Q(f-g,f)+Q(g,f-g)\).
Take \(R\ge2\|f_0\|_{\mathcal X_r}+1\) and T small. This proves local existence, uniqueness among continuous mild solutions, and local Lipschitz dependence by the same difference estimate, as well as continuation as long as the norm remains bounded. The mild equation is the distributional kinetic equation by testing the unitary transport semigroup and collision integral; no assertion about strong derivatives in both x,v is needed.

Using \(f=1+h\), \(U(t)1=1\), (22) and boundedness of A in the Maxwell case gives the exact relative perturbation mild equation
\[
 h(t)=S(t)h_0+\int_0^t S(t-\tau)\,Q(h(\tau),h(\tau))\,d\tau ,
\tag{24}
\]
where S is the spatial linearized semigroup of [4]. This is equivalent to (23): A is a bounded operator on H and hence on \(\mathcal X_r\), and S is the bounded perturbation of U by \(-A\). The standard linear Duhamel identity and Fubini in the finite-time Bochner integrals give the variation-of-constants equivalence, or one can compare the two local fixed points using uniqueness. The linear semigroup is a contraction on \(\mathcal X_r\) even when its spectral gap is zero, since [4] decomposes into Fourier-mode contractions and the spatial Sobolev weights commute with them. Also \(\Pi Q(h,h)=0\) by (20) and spatial integration, so (24) preserves its initial \(\Pi h_0\).

For a fixed direction \(H_0\in\mathcal X_r\) and finite T, let \(h_\varepsilon\) be the local relative solution with \(h_\varepsilon(0)=\varepsilon H_0\). For sufficiently small \(\varepsilon\) it exists throughout [0,T], with
\[
 \sup_{0\le t\le T}\|h_\varepsilon(t)\|_{\mathcal X_r}
                  \le 2|\varepsilon|\|H_0\|_{\mathcal X_r}.
\tag{25}
\]
This follows directly by the same contraction on (24), using S norm ≤1 and the bound \(TC_r^{\rm bil}R^2\) with \(R=2|\varepsilon|\|H_0\|\). Then (24) gives the exact first-variation limit
\[
 \sup_{0\le t\le T}\|
   \varepsilon^{-1}h_\varepsilon(t)-S(t)H_0
                \|_{\mathcal X_r}
 \le 4T C_r^{\rm bil}|\varepsilon|\,\|H_0\|_{\mathcal X_r}^2\longrightarrow0 .
\tag{26}
\]
We will use this only on bounded real H directions for which the actual initial densities \(1+\varepsilon H_0\) are nonnegative and satisfy the exact compatibility condition. Thus necessity of the exponential rate will not rely on applying a physical stability assumption to unphysical signed initial full densities.

## 5. Nonnegativity in the nonlinear mild class

Hilbert-space fixed point (23) alone does not establish positivity of the physical full densities. We now verify it separately, using the exact bounded local loss from (18). The argument is local in time and independent of the spectral gap or the small-data condition.

For any radius R bounding a local \(C([0,T],\mathcal X_r)\) ball of signed full ratios, choose a scalar
\[
 \Lambda\ge C_{r,L} BW_2 R
\tag{27}
\]
so that \(L(f)(x,s)\le \Lambda\) a.e. whenever \(\|f\|_{\mathcal X_r}\le R\); (18) in fact gives an absolute bound. The shifted mild map is
\[
\begin{split}
 \mathcal T(f)(t)&=e^{-\Lambda t}U(t) f_0\\
 &\quad+\int_0^t e^{-\Lambda(t-\tau)} U(t-\tau)
     [Q^+(f(\tau),f(\tau))
           +(\Lambda-L(f(\tau))) f(\tau)]\,d\tau .
\end{split}
\tag{28}
\]
The bracket is exactly \(Q(f,f)+\Lambda f\), and lies in \(\mathcal X_r\) by (18), with a locally Lipschitz bound on the radius-R ball. Thus for \(R\ge2\|f_0\|+1\) and a sufficiently small interval T (depending on R and \(\Lambda\)), (28) maps the closed ball into itself and is a contraction there. This follows from the same estimates as (23), now with the extra bounded-linear factor \(\Lambda T\). The map's unique fixed point is the unshifted mild solution (23), by bounded scalar perturbation/variation of constants or elementary integration of the shifted kernel.

If \(f_0\ge0\) a.e., start the Picard iterates from \(e^{-\Lambda t}U(t)f_0\). Free transport is a translation in x at each finite velocity and species and is positivity preserving. The gain in (28) is nonnegative pointwise almost everywhere when f is nonnegative, and (27) guarantees \(\Lambda-L(f)\ge0\) a.e. on every iterate in the ball. Hence every iterate is nonnegative for every time as an \(L^2\) equivalence class. Its Bochner integrals are nonnegative because they integrate functions in the closed convex nonnegative cone of \(L^2\), a fact also seen via testing against arbitrary nonnegative \(L^2\) functions. The \(C([0,T],\mathcal X_r)\) contraction limit is nonnegative, since \(\mathcal X_r\) embeds continuously in the full \(L^2\) and that cone is closed. Thus the actual full relative ratio f is nonnegative throughout the local interval. As long as a mild solution continues with bounded norm, this argument can be restarted, proving positivity throughout its interval of existence. The exponential global stability solution of §6 is uniformly bounded in norm, so its positivity holds for all time. Positivity of the physical densities \(M_s(v)f_s\) is equivalent to positivity of f because each Maxwellian is strictly positive; no independent positivity assumption on h is used.

Conservation was established in §3 directly for H and the actual nonlinear collision operator, so this positive solution also obeys the matching invariants. This rigorously addresses the nonlinear density, not just the sign of a linearized fluctuation.

## 6. Global perturbative sufficiency and its constants

Suppose the conditions in (10) hold. Because all species are active, the velocity and spatial theorems [2]–[4] apply: masses are uniformly comparable, \(d_*,\lambda_w>0\), and upper row degrees bounded by \(W_2\). For the Maxwell model these give positive velocity gap and finite upper mass bound, hence
\[
 \|S(t)(I-\Pi)\|_{\mathcal X_r\to\mathcal X_r}
        \le C_0 e^{-\eta_0 t}\qquad(t\ge0)
\tag{29}
\]
for some \(C_0\ge1,\eta_0>0\) uniform in the specified parameters. The estimate on \(\mathcal X_r\) is exactly the one on the unweighted spatial Hilbert space from [4], since the proof is mode-uniform and the Sobolev Fourier weights commute with the mode semigroup. Let \(\eta'=\eta_0/2\). The space
\[
 \mathcal Y=\{h\in C([0,\infty),\mathcal X_r):\ \Pi h(t)=0,\
             \|h\|_{\mathcal Y}=\sup_{t\ge0} e^{\eta't}
                                       \|h(t)\|_{\mathcal X_r}<\infty\}
\tag{30}
\]
is Banach. Use (24) as a map on this space. Compatibility of the initial data and preservation by both S and \(Q(h,h)\) guarantee its image lies in the constrained subspace. For a function of \(\mathcal Y\)-norm ≤R, estimates (18),(29) give
\[
\begin{split}
 \left\|t\mapsto\int_0^t S(t-\tau)Q(h(\tau),h(\tau))\,d\tau\right\|_{\mathcal Y}
 &\le C_0 C_r^{\rm bil} R^2
        \sup_{t\ge0}\int_0^t e^{-(\eta_0-\eta')(t-\tau)}
                              e^{-\eta'\tau}\,d\tau\\
 &\le K_0 R^2,\qquad
 K_0=\frac{C_0 C_r^{\rm bil}}{\eta_0-\eta'}.
\end{split}
\tag{31}
\]
The Lipschitz constant of this nonlinear integral on the radius-R ball is at most \(2K_0R\), by the bilinear difference. Set \(R=2 C_0\|h_0\|\). A sufficient smallness bound is
\[
 \|h_0\|_{\mathcal X_r}\le
             \frac{1}{8K_0 C_0}
       =\frac{\eta_0-\eta'}{8 C_0^2 C_r^{\rm bil}},
\tag{32}
\]
so \(K_0R\le1/4\), the image is in the ball and the contraction constant at most 1/2. If \(h_0=0\), the constant equilibrium is the solution directly. For every admissible sufficiently small h0, contraction produces a global continuous mild solution of (24), with
\[
 \|h(t)\|_{\mathcal X_r}\le 2 C_0 e^{-\eta't}\|h_0\|_{\mathcal X_r}.
\tag{33}
\]
Continuity of the Bochner Duhamel term follows from continuity of the nonlinear integrand and strong continuity of S on every finite interval; the time-weight norm bound is global. This agrees with the local mild solution of (23) by §4 and local uniqueness, so it is the unique global mild solution in the class of the theorem (local uniqueness on every bounded interval suffices for any other global continuous mild solution). Nonnegativity for \(1+h_0\ge0\) follows by §5, restarted on bounded time intervals; conservation follows by §3. Thus this is the full nonlinear Maxwell equation as claimed.

The constants in (31)–(33) are uniform whenever the input model bounds and positive graph gaps are uniform, because the bilinear constant depends only on \(B,W_2,r,L\) and the linear rate constants of [4] on the comparable masses, degrees and graph gap estimates supplied by [2]. No individual species concentration enters the proof. This proves sufficiency, including countably infinitely many species and a continuum.

## 7. Necessity of the nonlinear stability criterion

We prove the converse for the precise uniform small-data property in Definition (9). Suppose such \(C,\eta,\epsilon_0\) hold. For any bounded real direction \(H_0\in\mathcal X_r\) satisfying \(\Pi H_0=0\), choose positive \(\varepsilon\) so small that \(\varepsilon\|H_0\|_{\mathcal X_r}\le\epsilon_0\) and \(\varepsilon\|H_0\|_{L^\infty_{x,s,X}}\le 1/2\). Then \(1+\varepsilon H_0\ge1/2\) is a genuinely admissible nonnegative initial density. Apply (9) with \(h_0=\varepsilon H_0\) and divide by \(\varepsilon\); (26) for each finite t gives
\[
 \|S(t)H_0\|_{\mathcal X_r}\le C e^{-\eta t}\|H_0\|_{\mathcal X_r}
 \quad\text{for every bounded compatible real }H_0 .
\tag{34}
\]
No differentiation of an unproved global nonlinear flow is involved: the bounded-Mild-map local differentiability (26) is independent of the putative stability claim and holds at every fixed finite T for sufficiently small \(\varepsilon\). The uniform hypothesis supplies the global estimate to pass to the limit.

**Inactive and large masses.** If inactive species have positive measure, choose a nonzero bounded species coefficient supported there and use a real cosine of any fixed nonzero spatial Fourier frequency, with constant normalized velocity. This H direction is bounded and has spatial mean zero, hence \(\Pi H_0=0\). The linear solution is exact free transport of norm preserved in \(\mathcal X_r\), because all its species are inactive, as shown in [4, §5]. This contradicts (34) at large t. The all-inactive case is included.

If active masses are essentially unbounded above, use the high-mass concentration test from [4]: take bounded normalized species coefficient \(F_R=1_{\{m>R\}\cap S_+}/\sqrt{\pi(\{m>R\}\cap S_+)}\) and constant velocity; multiply by a fixed real spatial cosine. For each fixed R its sup norm is finite, although it may grow with R, and its spatial mean is zero. The high spatial Fourier modes are exactly the two frequencies \(\pm k\); each has collision part A zero on the concentration coefficient, and its generator applied to that mode has norm at most \(|k|/\sqrt R\). On the real cosine combination, the Fourier weights of both modes coincide. Thus the relative \(\mathcal X_r\) norm bound on generator action is also at most \(|k|/\sqrt R\). The contraction semigroup differentiation bound of [4, Eqs. (39)–(41)] implies
\[
 \|S(t)H_R-H_R\|_{\mathcal X_r}
      \le t |k|R^{-1/2}\|H_R\|_{\mathcal X_r}.
\tag{35}
\]
For every fixed t the norm ratio on this bounded admissible direction approaches one as R→∞; (34) is impossible for t with \(C e^{-\eta t}<1\). This proves the necessary essential upper mass bound directly on physically admissible positive perturbations.

We may therefore assume all species are active and \(m(s)\le m_+<\infty\), without yet assuming any positive lower bound. We next prove that bounded real homogeneous tangent directions are dense in the actual \(\mathcal K^\perp\) in H. This allows us to infer the velocity gap from (34) without assuming that every formal \(L^2\) direction can be used as a nonnegative perturbation.

**The invariant coefficient sigma algebra.** Let \(\mathscr I\) consist of measurable events E in S whose indicators have zero difference under \(w(s,t)d\pi(s)d\pi(t)\). This is a sigma algebra (up to the usual completions): complements preserve the property, and countable unions do so outside the union of the corresponding pair-null exceptional sets. Any measurable finite scalar function F with zero edge differences is \(\mathscr I\)-measurable, because its rational sublevel sets (and real/imaginary parts if needed) have this property; conversely a finite \(\mathscr I\)-measurable scalar function is a pointwise limit of simple such functions and has zero differences outside a pair-null set. Thus
\[
 \mathcal I_w=L^2(\mathscr I,\pi),\qquad
 \mathcal I^{(m)}=L^2(\mathscr I,m\,\pi)
\tag{36}
\]
describe the zero-difference spaces in the ordinary and mass-weighted Hilbert coefficient norms. The second measure is finite here because \(m\le m_+\), positive and equivalent to \(\pi\) because \(m>0\) a.e.; no lower mass bound is needed. The nullspace of \(Q_{11}\) in [3] consists precisely of normalized coefficient \(F=\sqrt m\,U\) where \(U\in\mathcal I^{(m)}\); the energy kernel coefficient is \(\mathcal I_w\). Indeed the graph edge weights in those two forms are positive on the same active pairs w>0 by \(J>0,\mu>0,\delta>0\). Orthogonal projection onto these subspaces is conditional expectation on \(\mathscr I\) for the indicated measure, and hence is an \(L^\infty\) contraction. The finite measure \(m\pi\) can be normalized to probability without changing its conditional expectation or orthogonality.

**Bounded approximations preserving all kernel moments.** Let \(h\in\mathcal K^\perp\) be real. Decompose it in its five local Gaussian coefficients and microscopic residual, using orthonormal polynomial basis (23) of [4]:
\[
 h_s(X)=u_s\cdot X+\beta_s p_4(X)+r_s(X),
 \quad p_4(X)=(|X|^2-3)/\sqrt6,\quad Qr_s=0.
\tag{37}
\]
There is no local constant term, because arbitrary species concentrations belong to \(\mathcal K\). Let \(U_s=u_s/\sqrt{m(s)}\). Its components belong to \(L^2(m\,d\pi)\) and are orthogonal to \(L^2(\mathscr I,m\,\pi)\) by the momentum kernel description; \(\beta\in L^2(\pi)\) is orthogonal to \(L^2(\mathscr I,\pi)\). Approximate U by bounded componentwise truncations and subtract their mass-weighted conditional expectations, obtaining bounded functions \(U_j\in\mathcal I^{(m)\perp}\) converging in \(L^2(m\,d\pi)\) to U (conditional expectation contractive in that norm and zero on U). Similarly bounded truncations of \(\beta\) minus their ordinary conditional expectation give bounded \(\beta_j\in\mathcal I_w^\perp\) converging in \(L^2(\pi)\). The normalized momentum fields \(u_j=\sqrt m\,U_j\) are bounded since \(m\le m_+\), and converge to u in ordinary coefficient \(L^2(\pi)\). This preserves the exact weighted projection even for arbitrarily small masses.

Next construct compact-velocity bounded functions \(q_{i,N}\) with the exact five moments of the orthonormal polynomials \(p_i\) (\(i=0,\ldots,4\)). Let \(\chi_N(X)=1_{\{|X|\le N\}}\), and define
\[
 M_{ij,N}=\int p_i(X)p_j(X)\chi_N(X)\,dG(X).
\]
By dominated convergence \(M_N\to I_5\), so it is invertible for all large N. Define \(q_{j,N}=\chi_N\sum_i (M_N^{-1})_{ij}p_i\). Then each function is bounded with compact velocity support, and
\[
 \int p_i q_{j,N}\,dG=\delta_{ij},\qquad q_{j,N}\longrightarrow p_j
                     \text{ in }L^2(G)
\tag{38}
\]
because the Gaussian cutoff converges in \(L^2\) on polynomials and the matrix inverse tends to identity. Thus a bounded replacement of a local polynomial can preserve its entire vector of kernel-relevant moments, not merely approximate them. Combining the bounded \((u_j,\beta_j)\) with \((q_{i,N_j})\) for \(N_j\to\infty\) gives bounded velocity/species functions with exactly these local coefficient fields, no constant coefficient, and convergence in H to the hydrodynamic terms in (37). This follows by the product \(L^2\) estimate, since the coefficient norms are bounded along the approximating sequences and the finite list of \(q_{i,N_j}-p_i\) tends to zero in \(L^2(G)\).

For the microscopic term r, truncate its real values at ±j to obtain bounded \(r_j'\to r\) in H. Its five moment coefficients \(C_{i,j}(s)=\int p_i(X) r'_j(s,X)\,dG(X)\) are bounded for each j, and tend to zero in \(L^2(\pi)\) because Qr=0 and Gaussian projections are bounded. Fix one sufficiently large N with the construction (38), and set
\[
 r_j=r'_j-\sum_{i=0}^4 C_{i,j}(s)q_{i,N}(X).
\tag{39}
\]
This is bounded, has exactly zero local five moments, and tends to r in H. Adding (39) to the bounded hydrodynamic approximations from (38) produces real bounded \(\widehat h_j\to h\) in H, with no species constant field, its normalized momentum and energy coefficient fields in the exact kernel complements, and any remaining microscopic terms orthogonal to the local polynomials. By the kernel description of [3], every \(\widehat h_j\) is exactly in \(\mathcal K^\perp\), not just asymptotically compatible. This proves the desired bounded tangent density.

Use these bounded homogeneous directions as \(\mathcal X_r\) fields independent of spatial x. Their spatial Sobolev norm is their H norm (only the zero mode occurs) and \(\Pi\widehat h_j=0\). Equation (34) applied to them says
\(\|e^{-tA}\widehat h_j\|_H\le C e^{-\eta t}\|\widehat h_j\|_H\). Extend by H density to all real \(\mathcal K^\perp\), and by complexification if desired (the collision form is real). The spectral theorem now gives a positive velocity gap \(g(A|_{\mathcal K^\perp})>0\); otherwise this semigroup has norm one on its kernel complement at every finite t, contradicting the exponential bound. This is exact necessity of the velocity criterion for the nonlinear uniform exponential property. The bounded tangent construction is essential here to preserve the supplied matching invariants and positivity simultaneously.

## 8. Reduction of the necessary and sufficient conditions under the row \(L^2\) bound

We have proved that (9) requires no inactive species, finite essential upper mass bound and positive velocity gap. In the current stronger row \(L^2\) setting, a positive Maxwell velocity gap actually forces an essentially compact positive mass range, not just an upper bound. Recall from [3] the microscopic effective degree
\[
 \widetilde d(s)=\int w(s,t)\frac{m(s)m(t)}{(m(s)+m(t))^2}\,d\pi(t).
\]
By row \(L^2\),
\[
 \widetilde d(s)\le
 W_2\left(\int
   \left(\frac{m(s)m(t)}{(m(s)+m(t))^2}\right)^2d\pi(t)\right)^{1/2}.
\tag{40}
\]
For each fixed finite positive partner mass, the factor in parentheses tends to zero as \(m(s)\downarrow0\) or \(m(s)\to\infty\), and is bounded by \(1/4\). Dominated convergence in t shows the right side of (40) tends to zero at either mass extreme, uniformly as a scalar function of the mass parameter approaching that end. Therefore if the essential lower mass bound is zero or the essential upper mass bound infinite on active species, \(\widetilde d_*=0\). The exact Maxwell microscopic gap comparison of [3, Theorem 2] then forces \(g=0\). In particular after the prior heavy-species step, a vanishing lower mass bound is incompatible with the necessary positive velocity gap. This argument uses only (1), not uniform boundedness of individual pair strengths or a positive lower concentration.

Under the resulting compact positive mass bounds, [2, Theorem] says the velocity gap is positive if and only if \(d_*>0\) and the scalar network gap \(\lambda_w>0\). The assumptions (1),(2) imply all its bounded-degree and angular-profile hypotheses. Thus necessity of the full list (10) follows. Sufficiency was proved in §6 under exactly that list. This finishes the equivalence.

For the complete uniformly comparable pair-strength model, \(d_*\ge w_->0\) and \(\mathcal E_w(F)\ge w_-\operatorname{Var}_\pi F\) by the exact variance identity for independent species labels. Its kernel is constants on species, or all of scalar L² if there is only one species and the quotient gap is \(+\infty\). Thus (10) reduces to the compact-positive-mass condition and is sharp within the uniform row \(L^2\) class. The irregular networks in [4] having unbounded individual pair strengths can sustain positive Maxwell velocity relaxation with unbounded positive mass range; they do not in general satisfy (1). We make no necessity or sufficiency claim for the full nonlinear equation outside the stated row \(L^2\) class, even though the linear theory applies more widely.

## 9. Scope

The result completes, for the elastic angular-cutoff Maxwell model and the specified spatial Sobolev perturbation class, the infinite-species close-to-Maxwellian Cauchy/stability program motivated by [1]. It proves actual full nonlinear positive solutions with the exact conserved data, not just a linearized estimate or a formal expansion. The species-uniform bilinear estimate is elementary in normalized Gaussian variables, but it uses the genuine pre/post elastic law and the quantitative row \(L^2\) assumption. The subsequent semigroup fixed point is classical once the infinite-species spatial linear gap is known. The new exact necessity theorem distinguishes bounded admissible positive perturbations from arbitrary signed \(L^2\) directions, and makes the graph-and-mass criterion a genuine nonlinear *uniform stability* equivalence.

We do not claim global solutions at large perturbations, optimal small-data rates, the finite-source mixed-norm velocity-weight threshold, nonlinear hard potentials, angular non-cutoff models, external forces, boundaries, or a laboratory result.

## References

[1] M. Briant and E. S. Daus, *The Boltzmann equation for a multi-species mixture close to global equilibrium*, arXiv:1601.00326v3, https://arxiv.org/pdf/1601.00326v3 . Actual Theorem 2.2, printed p.11, finite-mixture perturbative Cauchy theorem in \(L^1_vL^\infty_x\) with velocity-weight threshold. Theorem 3.3 and Remark 3.7(2) give the historical velocity and infinite-species question, and Theorem 4.1 the spatial linear semigroup.

[2] B. Stone, *A uniform cross-collision coercivity estimate and the exact spectral-gap criterion for infinite-species Boltzmann mixtures*, 1 January 2027, https://github.com/blakestone-x/math/blob/2cc299a7f04573b5a7253f3fef2fb38e5a3fe8d5/Mathematical-Physics/BriantDaus-InfiniteSpeciesBoltzmann-ExactCollisionNetworkSpectralGapCriterion-20270101/paper.md . Exact comparable-mass velocity graph criterion.

[3] B. Stone, *Exact six-sector spectral-gap reduction for Maxwell gas mixtures with arbitrary mass distributions and collision networks*, companion, 1 January 2027, immutable text https://github.com/blakestone-x/math/blob/7e076df35ccfb2eb82a8737d7b8c6c1057f86eab/Mathematical-Physics/BriantDaus-Karlin-MaxwellMixtures-ExactSixSectorSpectralGap-ArbitraryMassDistribution-20270101/paper.md. Exact all-mass Maxwell velocity criterion, microscopic effective degree and two hydrodynamic graph forms/kernel.

[4] B. Stone, *Spatial hypocoercivity for infinite gas mixtures: exact collision-network and mass criteria on a torus*, companion, 1 January 2027, immutable text https://github.com/blakestone-x/math/blob/044e0a7dac5168db0300e5f86d034c7d1b9fb36c/Mathematical-Physics/BriantDaus-InfiniteSpeciesBoltzmann-TorusLinearizedHypocoercivity-ExactCollisionAndMassCriterion-20270101/paper.md. Exact spatial semigroup characterization and uniform hypocoercive estimate, including arbitrary Maxwell masses and bounded degrees.

[5] E. S. Daus, A. Jüngel, C. Mouhot and N. Zamponi, *Hypocoercivity for a linearized multispecies Boltzmann system*, arXiv:1504.05416, https://arxiv.org/abs/1504.05416 . Classical finite-mixture hypocoercivity.

[6] M. Briant, *Stability of global equilibrium for the multi-species Boltzmann equation in \(L^\infty\) settings*, arXiv:1603.01497, https://arxiv.org/abs/1603.01497 . Finite-mixture nonlinear perturbative extensions with stronger velocity/spatial settings.

The scope of actual [1, Theorem 2.2] was checked directly in v3. Current broad searches of infinite/countably infinite/continuous species nonlinear small-data Maxwell theory lead to finite-mixture nonlinear, polyatomic internal-energy and Maxwell-Stefan diffusion-model antecedents, not to the precise infinite-species theorem above. Own broad and raw WRS/AIRR semantic searches found no corresponding prior beyond the explicitly credited linear companions. This is a scoped priority gate, not certainty of novelty of the classical perturbative method. Independent mathematical and source review requested.
