# Negative-power transfer from volume to weighted dual Brunn–Minkowski, and uniqueness under fixed-point-free group actions

## 1. Inputs and theorem

Let \(n\ge2\), let \(G\le O(n)\) have \(\operatorname{Fix}(G)=\{0\}\), and let \(\mathcal K_G\) be all full-dimensional compact convex \(G\)-invariant bodies. The centroid of each such body is fixed by \(G\), hence is 0; in particular each contains 0 in its interior. Origin symmetry is not required. Fix a reference body \(B\in\mathcal K_G\), not necessarily symmetric, and let \(g_B(x)=\inf\{r>0:x\in rB\}\) be its gauge. For \(0<q<n\) set \(a=n-q\) and define
\[
 D(K)=\frac qn\int_K g_B(x)^{-a}\,dx
     =\frac1n\int_{S^{n-1}}\rho_K(u)^q g_B(u)^{-a}\,du.
\]
Write \(M_b(v,w)=((1-\theta)v^b+\theta w^b)^{1/b}\) for the weighted power mean at a fixed \(0<\theta<1\), with \(M_0(v,w)=v^{1-\theta}w^\theta\). Define the Wulff interpolation \(K_\theta^{(p)}=[M_p(h_K,h_L)]\).

Theorem A. Suppose \(q-n\le p<0\) and the volume \(L_p\) Brunn–Minkowski inequality holds on \(\mathcal K_G\):
\[
 |K_\theta^{(p)}|\ge M_{p/n}(|K|,|L|). \tag{\ensuremath{V_p}}
\]
Then
\[
 D(K_\theta^{(p)})\ge M_{p/q}(D(K),D(L)). \tag{\ensuremath{D_p}}
\]
If \(B\) is strictly convex, equality holds exactly for positive dilates, even when the input \((V_p)\) is not known to have strict equality cases. This includes \(p=q-n\).

Theorem B. Suppose instead the centered volume logarithmic Brunn–Minkowski inequality
\[
 |[h_X^{1-\theta}h_Y^\theta]|\ge |X|^{1-\theta}|Y|^\theta \tag{\ensuremath{V_0}}
\]
holds for all origin-centered-centroid bodies. Then (D_p) holds on \(\mathcal K_G\) for all \(p\ge0\), including the geometric-mean version at \(p=0\), again with equality exactly for dilates if \(B\) is strictly convex.

The relevant recent primary inputs are Junjie Shan, *Irreducibility in the \(L_p\) Minkowski problem*, arXiv:2612.22683v1, https://arxiv.org/html/2612.22683v1, equations (1.4) and (1.5) and Theorems 1.1–1.3; and Yude Liu, Qiang Sun, Ge Xiong, *The centered logarithmic Brunn–Minkowski inequality*, arXiv:2610.10152v2, https://arxiv.org/html/2610.10152v2, Theorem 1.1. The latter builds on the OpenAI origin-symmetric volume theorem and credits GPT assistance. We use the respective inequalities as inputs, not reproduce their proofs. The original Xiong–Yang Euclidean logarithmic transfer (arXiv:2608.01912v1, Lemma 3.3) and its variational argument are antecedents to Theorem B. Its conditional extension to arbitrary norms/radial weights and strictness from inequality alone was proved in the companion *Strict dual logarithmic Brunn–Minkowski from the volume inequality alone: norm and radial-weight extensions*. The new mechanism of Theorem A is a negative-power radial transport, not the one-dimensional logarithmic Prékopa–Leindler argument.

## 2. The negative-power radial transport

First assume \(D(K)=D(L)>0\). Put \(v(r)=|K\cap rB|\), \(w(r)=|L\cap rB|\). Both are positive continuous for \(r>0\), as follows from convexity and continuity under radial dilations (or dominated convergence, since boundaries have Lebesgue measure zero). Layer cake gives
\[
 D(K)=\frac{qa}{n}\int_0^\infty v(r)r^{-a-1}\,dr.
\]
Indeed \(g_B(x)^{-a}=a\int_{g_B(x)}^\infty r^{-a-1}\,dr\); integrability near zero holds because \(v(r)\le |B|r^n\), and at infinity because \(v(r)\le |K|\). The same holds for \(L\); all masses are positive. Define the increasing transport \(T:(0,\infty)\to(0,\infty)\) between the two equal-mass positive densities \(v(r)r^{-a-1}\) and \(w(t)t^{-a-1}\), via their cumulative distribution functions. It is a \(C^1\) increasing diffeomorphism onto \((0,\infty)\) with
\[
 v(r)r^{-a-1}=w(T(r)) T(r)^{-a-1} T'(r). \tag{2}
\]

For all \(r,t>0\) the support function of \(K\cap rB\) is bounded above by both \(h_K\) and \(rh_B\), and likewise for \(L\cap tB\). Monotonicity and homogeneity of the power mean give
\[
 [M_p(h_{K\cap rB},h_{L\cap tB})]
 \subset K_\theta^{(p)}\cap M_p(r,t)B. \tag{3}
\]
Both input intersections are in \(\mathcal K_G\). Thus (V_p) gives the lower volume bound
\[
 |K_\theta^{(p)}\cap M_p(r,t)B|\ge M_{p/n}(v(r),w(t)). \tag{4}
\]

Set \(t=T(r)\), \(u=t/r>0\), \(z=T'(r)>0\), \(R=M_p(r,t)\). Since both \(r,T(r)\) increase strictly from zero to infinity, \(R(r)\) too is a \(C^1\) increasing diffeomorphism onto \((0,\infty)\), by the positive derivatives of the mean. Differentiation gives
\[
 R'=(R/r)^{1-p}\bigl(1-\theta+\theta u^{p-1}z\bigr),\quad
 \frac{w(t)}{v(r)}=\frac{u^{a+1}}z.
\]
Changing variables from \(R\) to \(r\) in the layer-cake expression for \(D(K_\theta^{(p)})\), and using (4), bounds its integrand, divided by \(v(r)r^{-a-1}\), from below by
\[
 (M_p(1,u))^{-a-p}
 (1-\theta+\theta u^{p-1}z)
 \,M_{p/n}(1,u^{a+1}/z). \tag{5}
\]

The key scalar inequality is elementary. Write \(b=-p/n\in(0,1)\) (since \(p\ge q-n>-n\)), \(c=u^{a+p}>0\), \(y=u^{p-1}z>0\). Write \(A=1-\theta\). The product of the last two factors in (5) becomes
\[
 L(y)=\frac{A+\theta y}{(A+\theta(y/c)^b)^{1/b}}.
\]
The derivative of \(\log L(y)\) has the sign of \(1-c^{-b}y^{b-1}\): indeed its numerator after multiplication by positive denominators is \(\theta A(1-c^{-b}y^{b-1})\). This sign changes from negative to positive exactly at
\(y_*=c^{-b/(1-b)}\). Since \((y_*/c)^b=y_*\), the exact minimum of \(L\) is
\[
 (A+\theta c^{-b/(1-b)})^{-(1-b)/b}
 =M_{-b/(1-b)}(1,c).
\]
If \(a+p>0\), this equals
\(M_{p(a+p)/(n+p)}(1,u)^{a+p}\).
The exponent \(p(a+p)/(n+p)\) exceeds \(p\), because \(q>0\) and \(n+p>0\). Strict monotonicity of weighted power means therefore shows (5) is at least one, strictly greater than one whenever \(u\ne1\). If \(a+p=0\), \(c=1\), and the same minimum is one, with unique minimizer \(y=1\). This proves (D_p) for equal input masses by integration.

If equality holds in this normalized result, nonnegative continuous integrand deficits vanish. For \(a+p>0\), the strict power-mean inequality forces \(u=1\) for all \(r\), hence \(T(r)=r\). At \(a+p=0\), equality forces \(u^{p-1}T'=1\), so
\[
 T^{p-1}T'=r^{p-1},\qquad T(r)^p-r^p=\mathrm{constant}.
\]
As \(r\to\infty\), both \(T(r)\) and \(r\) tend to infinity, and \(p<0\), so the constant is zero. Again \(T=\operatorname{id}\). Equation (2) implies \(v=w\). Equation (4) at \(r=t\) now bounds the intermediate profile below by \(v(r)\) at every radius. Equality of its integrated mass gives equality pointwise by continuity. Combining this with (3) and (V_p) shows equality of full-dimensional convex bodies
\[
 K_\theta^{(p)}\cap rB=[M_p(h_{K\cap rB},h_{L\cap rB})]\qquad(r>0), \tag{6}
\]
since containment and equal positive volume force equality.

Assume \(B\) strictly convex. For nonzero \(x\in K_\theta^{(p)}\), take \(r=g_B(x)\) and a supporting normal \(e\) to \(rB\) at \(x\). Then both \(h_{K\cap rB}(e)\) and \(h_{L\cap rB}(e)\) are at most \(h_{rB}(e)=\langle e,x\rangle\). By (6), their strictly increasing mean is at least \(\langle e,x\rangle\). Both must equal \(h_{rB}(e)\), and their supporting points are the unique supporting point \(x\) of \(rB\), by strict convexity. Thus \(x\in K\cap L\). The reverse inclusion \(K\cap L\subset K_\theta^{(p)}\) follows directly from the Wulff inequalities and the fact that the mean is bounded below by the smaller support. Equality of the \(D\)-masses and positivity of the density then imply \(K=L\).

For general input masses \(D(K),D(L)\), scale the bodies to unit \(D\)-mass and put \(d_K=D(K)^{1/q},d_L=D(L)^{1/q}\). Homogeneity of \(D\) has degree \(q\). Set \(d=M_p(d_K,d_L)\), \(\eta=\theta d_L^p/d^p\in(0,1)\). The original interpolation is exactly \(d\) times the interpolation with parameter \(\eta\) of \(K/d_K,L/d_L\), since the defining support bounds agree. The normalized result therefore proves (D_p) and reduces equality to equality of the normalized bodies. Conversely dilates attain equality by homogeneity. No assertion is made for \(p<q-n\); the scalar estimate used here does not yield it.

## 3. The nonnegative range and group symmetry

In (V_0), no origin symmetry is needed on the present class: every \(G\)-invariant body has centroid fixed by \(G\), hence zero, as does every nonempty full-dimensional intersection \(K\cap rB\) and each interpolated Wulff body. In particular the proof of the companion log transfer works unchanged for these bodies, and strictness requires only strict convexity of the gauge body, not its symmetry.

For completeness, write \(f_K(s)=e^{-as}|K\cap e^sB|\), \(s\in\mathbb R\); then \(D(K)=(qa/n)\int f_K(s)\,ds\). Monotonicity of geometric means and (V_0) imply
\[
 f_{K_\theta^{(0)}}((1-\theta)s+\theta t)\ge f_K(s)^{1-\theta}f_L(t)^\theta.
\]
One-dimensional monotone transport between normalized profiles yields Prékopa–Leindler, with equality forcing a translation of the normalized profiles (the derivative of the increasing transport must equal one by strict weighted AM–GM). If \(D(K)=D(L)\), that translation is zero because both profiles equal exactly \(|B|e^{qs}\) for sufficiently negative \(s\). Hence the profiles coincide. Continuity and equality of their masses imply equality of the intermediate profile at every radius; the argument (6) gives \(K=L\) for a strict gauge body. Dilation reduces arbitrary masses to this normalized case.

For \(p>0\) and unit input masses, \(M_p(h_K,h_L)\ge M_0(h_K,h_L)\); monotonicity of \(D\) yields the needed lower bound one. If equality holds, the intermediate log body has unit mass too, so strict log equality implies \(K=L\). The normalization change from Section 2 applies unchanged to \(p>0\). The \(p=0\) case uses geometric homogeneity and no parameter change. This proves Theorem B.

## 4. Dual curvature measures and uniqueness

For \(p\in\mathbb R\), define the \(L_p\) weighted dual curvature measure
\[
 dC_{p,q,B}(K,e)=h_K(e)^{-p}\,dC_{q,B}(K,e),
 \quad C_{q,B}(K,E)=\frac1n\int_{\{u:\nu_K(\rho_K(u)u)\in E\}}\rho_K(u)^qg_B(u)^{-a}\,du,
\]
where \(\nu_K\) is the unique outer unit normal at boundary points where it exists. It exists for almost every radial direction \(u\): the radial parametrization is bi-Lipschitz for a convex body containing 0 in its interior, and convex boundaries have unique normal at surface-almost every point. Measure mass \(C_{q,B}(K,S^{n-1})=D(K)\); dilation scales \(C_{p,q,B}\) by \(q-p\). This is the usual \((p,q)\) dual curvature measure relative to the star body \(B\), since \(\rho_B(u)^{n-q}=g_B(u)^{-a}\).

The first variation for the support interpolation \(K_t^{(p)}\) is, for \(p\ne0\),
\[
 \left.\frac d{dt} D(K_t^{(p)})\right|_{0+}=\frac qp\int (h_L^p-h_K^p)\,dC_{p,q,B}(K).
 \tag{7}
\]
For \(p=0\) it is \(q\int\log(h_L/h_K)dC_{q,B}(K)\). To see this directly, the radial function of the Wulff shape of positive support bound \(f_t\) is the minimum of \(f_t(e)/\langle u,e\rangle\) over normals with positive scalar product. Near \(t=0\) all possible minimizers lie in a compact region with \(\langle u,e\rangle\) bounded away from zero, by uniform bounds on \(f_t\) and the radial functions. At almost every \(u\) the minimizer at \(0\) is unique, the outer normal \(e=\nu_K(\rho_K(u)u)\). Uniform differentiability of \(f_t\) at 0, compactness and the sandwich between the 0-minimizer and a t-minimizer show
\(\partial_t\log\rho_{K_t}(u)|_{0+}=\partial_t\log f_t(e)|_{0+}\).
This difference quotient is uniformly bounded by the same uniform support expansion. Dominated convergence yields (7) and its log counterpart.

If two bodies \(K,L\in\mathcal K_G\) have common \(C_{p,q,B}\) and one of the strict inequalities of Theorems A or B, set \(A=D(K)\), \(H=D(L)\), \(\gamma=p/q\). For \(p\ne0\), (7) gives the initial derivative of \(D(K_t)^\gamma\) equal to \(A^{\gamma-1}(H-A)\): use \(\int h_K^p\,dC_{p,q,B}=A\) and the analogous identity for \(L\). If \(p<0\), (D_p) bounds this path ABOVE its endpoint chord after raising to the negative power, so the derivative satisfies
\[
 A^{\gamma-1}(H-A)\le H^\gamma-A^\gamma,\qquad H^{\gamma-1}\ge A^{\gamma-1}.
\]
Reversing \(K,L\) gives equality and hence \(A=H\) (since \(\gamma<0\)). To obtain equality along the path without presuming it is a semigroup of support functions, note that (D_p), applied to the Wulff body at \(s>0\) and to \(K\), implies \(\bigl(D(K_{ts})^\gamma\bigr)\le(1-t)D(K)^\gamma+t D(K_s)^\gamma\). Indeed \(h_{K_s}^p\ge (1-s)h_K^p+s h_L^p\), so the interpolated support bound with \(K_s\) is at most the bound of \(K_{ts}\). The inequality and negative exponent give that displayed chord inequality. Dividing by \(ts\) and taking \(t\downarrow0\), the zero derivative at \(0\) gives \(D(K_s)^\gamma\ge A^\gamma\), while the endpoint chord bound gives the opposite. Strictness now yields equal normalized bodies and \(K=L\).

For \(p>0\), the path is bounded BELOW its endpoint chord, and the reverse derivative inequality yields \(H^{\gamma-1}\le A^{\gamma-1}\) and its converse. If \(p\ne q\) this forces equal masses. The same nested-Wulff argument, with monotonicity reversed after taking positive rather than negative power, yields the reverse supporting-line bound at all \(s\), so strictness gives \(K=L\). If \(p=q\), the initial derivative already equals the endpoint chord slope even without equality of masses; the nested-Wulff argument yields equality along the path, hence positive dilates, which is the optimal conclusion because the measure is scale invariant. For \(p=0\), common measures imply \(A=H\) and opposite initial derivatives of the two log paths. Each derivative is nonnegative by the endpoint log chord, so both are zero. The nested geometric-Wulff argument gives the opposite supporting-line bound and strictness yields equality of the bodies.

At the critical exponent, the scalar-adjusted existence formulation also has a unique scalar: if \(C_{q,q,B}(K)=c_K\mu\) and \(C_{q,q,B}(L)=c_L\mu\) with positive scalars, (7) gives derivative \(c_KH/c_L-A\) of \(D(K_t)\). The endpoint chord bound implies \(H-A\le c_KH/c_L-A\), hence \(c_K\ge c_L\). Reversing the roles proves equality; the common-measure result then gives dilates. Thus throughout the ranges in Theorems A and B we obtain uniqueness, with exactly the critical dilation ambiguity at \(p=q\).

## 5. Consequences for the recent group-invariant Minkowski problems

Shan arXiv:2612.22683v1, equations (1.4)–(1.6), establishes a negative volume range through the threshold \(\varepsilon(G)\): Theorem 1.1 states \(\varepsilon(G)>0\) exactly for irreducible \(G\) and the volume Minkowski inequality for \(-\varepsilon(G)\le p<0\). It explicitly records the equivalent volume Brunn–Minkowski inequality (1.5). For clarity, that equivalence on the invariant subclass follows directly from the Wulff shape \(C\) of the mean. At surface-almost every boundary point, the normal is unique and some defining support constraint is active; hence \(h_C^p=(1-\theta)h_K^p+\theta h_L^p\) for \(S_C\)-almost every normal. Integrate against \(dS_C\,h_C^{1-p}/(n|C|)\), and apply (1.4) to \((C,K),(C,L)\). This gives
\(1\le((1-\theta)|K|^{p/n}+\theta|L|^{p/n})/|C|^{p/n}\),
precisely (V_p). The active constraint fact holds because a boundary point of the intersection of the compact normal-indexed support halfspaces has at least one active constraint (otherwise compactness gives uniform slack), and each active normal must be its unique supporting normal when uniqueness holds.

Consequently every irreducible \(G\), every \(0<q<n\), and every strictly convex \(G\)-invariant reference body \(B\) has uniqueness of its \((p,q)\) dual curvature problem throughout
\[
 -\min\{\varepsilon(G),n-q\}\le p<0. \tag{8}
\]
This includes the negative endpoint even when volume equality at \(-\varepsilon(G)\) was not classified; the strictness is proved in Section 2. Shan's Theorem 1.3 supplies the uniform \(\varepsilon(G)\ge(10n)^{-300n}\), and (1.7) gives \(\varepsilon(C_m)=\varepsilon(D_m)=2\cos(\pi/m)/(1-\cos(\pi/m))\ge2\) for planar irreducible cyclic/dihedral groups of order parameter \(m\ge3\). Hence the full strip \(q-2\le p<0\) holds in those planar groups. No claim that (8) is sharp is made.

For such irreducible groups, the existence theorem of Shan, *The \(L_p\) dual Minkowski problem for group-invariant convex bodies*, arXiv:2507.13233, Adv. Math. 498 (2026), 111038, grants a solution for every nonzero finite \(G\)-invariant measure and every \(G\)-invariant reference star body in the noncritical \(p\ne q\) case; for \(p=q\) it grants existence after a scalar adjustment. Combining that earlier existence with (8) yields exact existence and uniqueness for every such datum and strictly convex invariant reference body in this negative strip. Under the centered volume input, Section 3 gives the same existence-uniqueness assertion for all \(p\ge0\), with the indicated scalar-adjusted critical formulation and uniqueness up to dilation. These include non-origin-symmetric bodies, e.g. under regular simplex rotational symmetry.

For any (possibly reducible) group \(G\) with no nonzero fixed vectors, Shan, *The dual Minkowski problem under group actions*, arXiv:2605.15891v2, https://arxiv.org/html/2605.15891v2, Theorem 1.1, establishes precisely existence of the Euclidean \((0,q)\) dual curvature datum for \(0<q<n\) if and only if it satisfies the stated \(G\)-invariant \(q\)-th subspace mass inequality (1.4). With Euclidean \(B\), Theorem B now gives uniqueness of that solution, conditional on the centered volume theorem. This is a full addition of uniqueness to the source's existence classification, not a new existence result. The \(q=n\) cone-volume endpoint and the unrestricted non-centered, no-symmetry class are not addressed here.

Related work: Xiong–Yang Lemma 3.3 is the prior exact Euclidean log transfer and Q. Sun's unpublished 2026 manuscript on equality and dual curvature uniqueness, cited in Liu–Sun–Xiong reference [29], may include Euclidean uniqueness; no first Euclidean log uniqueness claim is made. Xi–Zhang, Proc. AMS 150 (2022), 3075–3086, DOI10.1090/proc/15952, established the prior \(p\ge q\) positive subrange. The purpose of this note is the negative-power radial transport and the group-invariant nonsymmetric consequences.
