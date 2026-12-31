# Strict dual logarithmic Brunn–Minkowski from the volume inequality alone: norm and radial-weight extensions

## 1. The source problem and the input theorem

Ge Xiong and Kai-Wen Yang, *The uniqueness and non-uniqueness of solutions to the even dual Minkowski problem*, arXiv:2608.01912v1 (3 August 2026), https://arxiv.org/html/2608.01912v1, Theorems 1.1 and 1.3, establish uniqueness and the strict logarithmic Brunn–Minkowski inequality for the dual quermassintegral in dimension two when \(0<q<2\). Their Theorems 1.2 and 1.4 give non-uniqueness and failure of the corresponding inequality in all dimensions when \(q>n\). Equation (1.1) describes the general logarithmic dual quermassintegral inequality. Their Lemma 3.3 already gives the all-dimensional Euclidean transfer for \(0<q<n\), assuming the volume logarithmic Brunn–Minkowski inequality, via ball intersections and one-dimensional Prékopa–Leindler; their equality argument uses the volume equality classification. The resulting variational uniqueness mechanism is also explicit in their proof of Theorem 1.1. The present note extends that transfer to arbitrary symmetric reference norms and nonhomogeneous radial weights, and proves strictness from the volume inequality alone, without its equality theorem. Liu–Sun–Xiong also cite Q. Sun's unpublished 2026 manuscript on equality and dual curvature uniqueness (reference [29]); its body could not be located publicly, so no first Euclidean uniqueness claim is made.

The sole deep geometric input needed is the Lebesgue-volume logarithmic Brunn–Minkowski inequality for origin-symmetric convex bodies in dimension \(n\):
\[
 \left|[h_K^{1-\theta}h_L^\theta]\right|
     \ge |K|^{1-\theta}|L|^\theta,\qquad 0<\theta<1. \tag{LBM}
\]
Here \([f]=\{x:\langle x,u\rangle\le f(u)\ \forall u\in S^{n-1}\}\) is the Wulff body of a positive continuous even function. We do not need an equality characterization for (LBM). The recent OpenAI manuscript *The logarithmic Brunn–Minkowski conjecture*, 23 September 2026, Theorem 1.1, states exactly this theorem in all dimensions: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-logarithmic-Brunn-Minkowski-conjecture-September-23-2026/paper.pdf . Its official family 091 formalization scope note explicitly covers the Lebesgue-volume inequality for arbitrary symmetric convex bodies without coordinate-reflection or smoothness assumptions: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/docs/091.md . The exact [ComparatorChallenge](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/ComparatorChallenges/LogBrunnMinkowski.lean#L11-L32) defines the same Euclidean support, origin symmetry and logarithmic Wulff combination; its challenge body is intentionally `sorry`. The accompanying actual [Lean theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/OAI/Geometry/LogVolume/BrunnMinkowski.lean#L22856-L22861) is `OAI.LogBrunnMinkowski.main`, with the same statement, proved from `main_of_softVariance softVariance`; the file imports Mathlib and the directly retrieved entire-file text search returned no matches for `sorry` or `axiom`. This is a source inspection, not a Lean kernel replay or axiom-dependency audit. Yude Liu, Qiang Sun and Ge Xiong report a stronger centered version including equality in arXiv:2610.10152v2, Theorem 1.1. Their authors' note explicitly credits the OpenAI symmetric volume result and GPT-assisted development. That stronger version and its equality claim are not required.

Our statements below are explicit mathematical consequences of (LBM). They are therefore conditional on the stated all-dimensional volume theorem to the extent that its published proof/formalization is not independently accepted. In dimensions/classes where (LBM) was already established, the same transfer applies directly. No proof of (LBM) is offered here, and no replay of its formal proof is claimed.

Main results. Assuming (LBM) in dimension \(n\), for every \(0<q<n\) and every origin-symmetric strictly convex norm ball \(B\), the positively \(q\)-homogeneous weighted dual volume
\[
 \mathcal V_{q,B}(K)=\frac qn\int_K\|x\|_B^{q-n}\,dx \tag{1}
\]
satisfies logarithmic and all positive-\(p\) Brunn–Minkowski inequalities on the entire class of origin-symmetric convex bodies, with equality for interior interpolation parameters exactly for positive dilates. For \(B\) the Euclidean ball this is the usual dual quermassintegral \(\widetilde V_q(K)=(1/n)\int_{S^{n-1}}\rho_K^q\,du\). Its even \(L_p\) dual curvature measure determines the body uniquely for every \(p\ge0\), \(p\ne q\), and uniquely up to dilation for \(p=q\). The proof also supplies log-Brunn–Minkowski for a broad class of nonhomogeneous radial weights as in Chen–Tang–Wang arXiv:2607.00567, with strict equality under the stated logarithmic-radius strictness assumption. Strict convexity of the reference norm ball is needed in our equality argument, but not for the inequalities. No result is asserted for \(q>n\), where Xiong–Yang already give the counterexamples, nor a new equality theorem at \(q=n\).

All convex bodies in this paper are compact, convex, have nonempty interior and are origin-symmetric. All support functions and radial functions are positive and continuous on the sphere. The gauge associated to such \(B\) is \(\|x\|_B=\inf\{r>0:x\in rB\}\).

## 2. The one-dimensional transfer and an elementary equality lemma

We first record the one-dimensional form of Prékopa–Leindler with its equality consequence for the profiles used here, to avoid reliance on a delicate equality theorem in nonsmooth higher dimensions.

Lemma. Suppose \(f,g,h:\mathbb R\to(0,\infty)\) are continuous integrable functions and, for a fixed \(0<\theta<1\),
\[
 h((1-\theta)s+\theta t)\ge f(s)^{1-\theta} g(t)^\theta\quad(s,t\in\mathbb R).
 \tag{2}
\]
Then \(\int h\ge(\int f)^{1-\theta}(\int g)^\theta\). If equality holds there are \(a\in\mathbb R,c>0\) with \(g(t)=c f(t-a)\) for every \(t\).

Proof. Normalize the three functions by the indicated masses: \(f\) and \(g\) individually to mass one, and \(h\) by the product of their masses with exponents \(1-\theta,\theta\). It suffices to prove the lemma for these normalized profiles. Their increasing cumulative distribution functions for \(f,g\) are \(C^1\) bijections \(\mathbb R\to(0,1)\), with positive derivative. The monotone transport \(T=G^{-1}\circ F\) is an increasing \(C^1\) diffeomorphism and \(g(T(s))T'(s)=f(s)\). The map \(s\mapsto (1-\theta)s+\theta T(s)\) is also an increasing \(C^1\) diffeomorphism of the real line. Change variables using it and apply (2):
\[
 \int h\ \ge\int f(s)^{1-\theta}g(T(s))^\theta[(1-\theta)+\theta T'(s)]\,ds
 =\int f(s)\frac{(1-\theta)+\theta T'(s)}{T'(s)^\theta}\,ds\ge1.
\]
The last inequality is the weighted arithmetic-geometric mean. Equality forces \(T'(s)=1\) almost everywhere since \(f>0\) and \(0<\theta<1\); continuity gives \(T(s)=s+a\). Thus the normalized profiles satisfy \(g(s+a)=f(s)\); undo their mass normalizations to obtain the conclusion. No assertion of prior log-concavity of the profiles was needed.

Let \(K_\theta=[h_K^{1-\theta}h_L^\theta]\). For any radii \(r,s>0\) we claim
\[
 [h_{K\cap rB}^{1-\theta}h_{L\cap sB}^{\theta}]
    \ \subseteq\ K_\theta\cap r^{1-\theta}s^\theta B. \tag{3}
\]
Indeed, the geometric support data on the left are pointwise bounded above by both \(h_K^{1-\theta}h_L^\theta\) and \((r h_B)^{1-\theta}(s h_B)^\theta=r^{1-\theta}s^\theta h_B\), since support functions are monotone under inclusion. Taking Wulff bodies gives (3) in the direction written. In particular the geometric Wulff construction need not itself have the original prescribed function as its support. Applying (LBM) to the two intersected symmetric convex bodies gives
\[
 |K_\theta\cap r^{1-\theta}s^\theta B|
       \ge |K\cap rB|^{1-\theta}|L\cap sB|^\theta. \tag{4}
\]

## 3. Homogeneous dual quermassintegrals: full log inequality and equality

Put \(b=n-q>0\). The layer-cake identity \(v^{-b}=b\int_v^\infty r^{-b-1}\,dr\) for \(v>0\) and Tonelli give
\[
 \mathcal V_{q,B}(K)=\frac{qb}{n}
   \int_{-\infty}^{\infty} e^{-b z}\, |K\cap e^z B|\,dz. \tag{5}
\]
At \(x=0\) the singular density is irrelevant to Lebesgue measure. The integral is finite and positive since \(q>0\), \(q<n\), and \(B,K\) are full-dimensional. Define
\[
 f_K(z)=e^{-b z}|K\cap e^zB|.
\]
These profiles are everywhere positive and continuous: as the radius varies, the indicators of the dilates converge off their boundaries, which have measure zero, and dominated convergence over compact \(K\) applies. Their tails are exact:
\[
 f_K(z)=|B|e^{qz}\quad\text{for sufficiently negative }z,\qquad
 f_K(z)=|K|e^{-b z}\quad\text{for sufficiently positive }z. \tag{6}
\]
Thus they are integrable on the real line. Applying (4) with radii \(e^s,e^t\), and multiplying by the corresponding factors \(e^{-bz}\), shows
\[
 f_{K_\theta}((1-\theta)s+\theta t)\ge f_K(s)^{1-\theta}f_L(t)^\theta .
\]
The lemma of §2 and (5) give
\[
 \mathcal V_{q,B}(K_\theta)\ge
 \mathcal V_{q,B}(K)^{1-\theta}\mathcal V_{q,B}(L)^\theta. \tag{7}
\]
This argument establishes (7) for every symmetric reference body \(B\), without strict convexity.

Assume now \(B\) strictly convex and equality in (7). Equality in the lemma gives \(f_L(z)=c f_K(z-a)\). The common small-radius tail (6) forces \(c=e^{qa}\). Replacing \(L\) by \(e^{-a}L\) normalizes away this shift: for any \(\lambda>0\), direct scaling gives \(f_{\lambda L}(z)=\lambda^q f_L(z-\log\lambda)\), so \(f_{e^{-a}L}=f_K\). The Wulff interpolant changes by the factor \(e^{-\theta a}\), and (1) is \(q\)-homogeneous; hence equality in (7) persists after this normalization. Denote the normalized bodies again by \(K,L\), so \(f_K=f_L\) and \(\mathcal V_{q,B}(K)=\mathcal V_{q,B}(L)=\mathcal V_{q,B}(K_\theta)\).

Set \(s=t=z\) in the pointwise inequality for the profiles. It gives \(f_{K_\theta}(z)\ge f_K(z)\), and equality of their integrals now gives equality for every \(z\) by continuity. Since the profiles of \(K\) and \(L\) coincide, their volumes truncated at any common radius coincide as well. By (3) at \(r=s\), its containment and the volume inequality (LBM) now sandwich the volume of the contained Wulff body between two equal numbers. Full-dimensional nested compact convex bodies of equal volume are equal (a point of the larger outside the smaller, separated by a support plane, together with an interior ball gives positive volume of the difference). Consequently, at every radius \(r>0\),
\[
 [h_{K\cap rB}^{1-\theta}h_{L\cap rB}^{\theta}]
       =K_\theta\cap rB. \tag{8}
\]

Let \(x\in K_\theta\), \(x\ne0\). Set \(r=\|x\|_B\), so \(x\in\partial(rB)\), and choose a supporting unit normal \(u\) of \(rB\) at \(x\). By (8),
\[
 r h_B(u)=\langle x,u\rangle
    \le h_{K\cap rB}(u)^{1-\theta}h_{L\cap rB}(u)^\theta
    \le r h_B(u).
\]
Both support factors are positive and bounded above by \(r h_B(u)>0\), so both must be equal to \(r h_B(u)\). Each is attained by compactness. Strict convexity of \(B\) implies that the supporting face of \(rB\) with normal \(u\) is the singleton \(\{x\}\). Therefore \(x\) belongs to both \(K\cap rB\) and \(L\cap rB\). This proves \(K_\theta\subseteq K\cap L\). The opposite inclusion always holds: if \(x\in K\cap L\), then for every \(u\), \(\langle x,u\rangle\le\min(h_K(u),h_L(u))\le h_K(u)^{1-\theta}h_L(u)^\theta\). Thus \(K_\theta=K\cap L\).

Since \(\mathcal V_{q,B}(K_\theta)=\mathcal V_{q,B}(K)=\mathcal V_{q,B}(L)\), and the density in (1) is strictly positive almost everywhere, the equal-volume containment argument implies \(K_\theta=K=L\). Undoing the scaling shows the original two bodies are positive dilates. Conversely if \(L=\lambda K\), then \(K_\theta=\lambda^\theta K\) and (1) is homogeneous, giving equality. This proves the exact equality cases of (7) for strict \(B\), using only the inequality (LBM) and not any of its equality theory. For the Euclidean ball this recovers the strict case of Xiong–Yang's Lemma 3.3 under the volume inequality alone; the new proof replaces their use of the volume equality classification.

## 4. Positive-p Brunn–Minkowski and even dual curvature uniqueness

For \(p>0\), denote the \(p\)-Wulff combination by
\[
 K_{\theta,p}=[((1-\theta)h_K^p+\theta h_L^p)^{1/p}].
\]
Write \(A=\mathcal V_{q,B}(K)>0,\ D=\mathcal V_{q,B}(L)>0\) and \(a=A^{1/q},d=D^{1/q}\). Normalize \(K'=K/a,L'=L/d\), so their values of \(\mathcal V\) are one. Set \(c=((1-\theta)a^p+\theta d^p)^{1/p}\) and \(\eta=\theta d^p/c^p\in(0,1)\). Directly from the Wulff formula,
\[
 K_{\theta,p}/c=[((1-\eta)h_{K'}^p+\eta h_{L'}^p)^{1/p}]
       \ \supseteq\ [h_{K'}^{1-\eta}h_{L'}^\eta].
\]
The inclusion is the ordinary positive-exponent power-mean inequality. By (7) and homogeneity,
\[
 \mathcal V_{q,B}(K_{\theta,p})^{p/q}
       \ge (1-\theta)\mathcal V_{q,B}(K)^{p/q}
                 +\theta\mathcal V_{q,B}(L)^{p/q}. \tag{9}
\]
For strictly convex \(B\), equality for \(0<\theta<1\) forces \(K',L'\) dilates by (7), hence equal by normalization. Dilate pairs give equality by direct substitution.

For use in differentiating, the function \(\theta\mapsto\log\mathcal V_{q,B}(K_{\theta,0})\) (where \(K_{\theta,0}=K_\theta\)) is concave, not just above its endpoint chord. Likewise \(\theta\mapsto\mathcal V_{q,B}(K_{\theta,p})^{p/q}\) is concave. For example if \(p>0\), \(h_{K_{\theta,p}}^p\le (1-\theta)h_K^p+\theta h_L^p\), so a \(p\)-Wulff interpolation of the intermediate bodies at two parameters is contained in the original family at the correspondingly averaged parameter. Apply (9) and monotonicity of the integral (1). The argument at \(p=0\) uses logarithms of the prescribed support data, which are linear in the interpolation parameter, and (7). This addresses the possible noncommutativity of Wulff interpolation for \(p<1\); no exact semigroup law for the support functions is needed.

Define the weighted dual curvature measure by
\[
 C_{q,B}(K,\omega)=\frac1n\int_{\{u:\alpha_K(u)\in\omega\}}
       \rho_K(u)^q\|u\|_B^{q-n}\,du,\qquad
 C_{p,q,B}(K,\omega)=\int_\omega h_K(v)^{-p}\,dC_{q,B}(K,v), \tag{10}
\]
where \(\alpha_K(u)\) is the outer unit normal to \(K\) at \(\rho_K(u)u\), defined for spherical almost every \(u\), and \(du\) is standard spherical Lebesgue area. Convex boundaries are locally Lipschitz graphs and have a unique normal at surface-almost every point. Since \(K\) contains a ball around zero, radial projection \(x\mapsto x/|x|\) is Lipschitz on its boundary and maps surface null sets to spherical null sets. Thus the definition is meaningful. The radial formula
\[
 \mathcal V_{q,B}(K)=\frac1n\int_{S^{n-1}}\rho_K(u)^q\|u\|_B^{q-n}\,du
\]
follows from ordinary polar coordinates and \(\|ru\|_B=r\|u\|_B\). In particular the total mass of \(C_{q,B}\) is \(\mathcal V_{q,B}(K)\), and
\(\int h_K^p\,dC_{p,q,B}(K)=\mathcal V_{q,B}(K)\). Scaling \(K\) by \(r>0\) scales \(C_{p,q,B}\) by \(r^{q-p}\). When \(B\) is Euclidean, (10) is precisely the source's \(\widetilde C_q\) (for \(p=0\)), and the usual \(L_p\) dual curvature measure for general \(p\).

We give the first variation directly. For positive continuous Wulff data \(h_\epsilon(v)\) with \(h_0=h_K\) and a uniform expansion \(\log h_\epsilon(v)=\log h_K(v)+\epsilon\psi(v)+o(\epsilon)\) with continuous \(\psi\), the radial function of the Wulff body is
\[
 \rho_{[h_\epsilon]}(u)=\min_{\langle u,v\rangle>0}
                       \frac{h_\epsilon(v)}{\langle u,v\rangle}. \tag{11}
\]
The minimizing \(v\)'s stay in a compact subset where \(\langle u,v\rangle\) is bounded away from zero, uniformly for small \(\epsilon\) and all \(u\): the positive uniform lower bound for \(h_\epsilon\), together with the upper bound for the radial function obtained by using \(v=u\) in (11), gives this assertion. At \(\epsilon=0\), for almost every \(u\) the minimum is unique and the minimizing normal is \(\alpha_K(u)\). Every minimizing \(v_\epsilon\) tends to this normal as \(\epsilon\to0\), by compactness and continuity, since all subsequential limits minimize at zero. Comparing the log minimum in (11) at \(v_\epsilon\) and \(v_0=\alpha_K(u)\), and using the uniform expansion with continuous \(\psi\), gives
\[
 \left.\frac{d}{d\epsilon}\log\rho_{[h_\epsilon]}(u)\right|_{\epsilon=0}
     =\psi(\alpha_K(u))
\]
at these almost-everywhere points (with a one-sided derivative sufficient if \(\epsilon\ge0\)). The uniform multiplicative bounds \(e^{-C|\epsilon|}h_K\le h_\epsilon\le e^{C|\epsilon|}h_K\) imply the same radial bounds, so the radial \(q\)-power difference quotients are uniformly bounded on the sphere. The weight \(\|u\|_B^{q-n}\) is bounded continuous there. Dominated convergence now gives
\[
 \left.\frac{d}{d\epsilon}\mathcal V_{q,B}([h_\epsilon])\right|_0
      =q\int\psi(v)\,dC_{q,B}(K,v). \tag{12}
\]
This is the usual dual curvature first variation including arbitrary nonsmooth bodies. For our two paths the corresponding \(\psi\)'s are \(\log(h_L/h_K)\) and \(\frac1p(h_L^p-h_K^p)/h_K^p\), respectively. The uniform expansion follows from continuity and strict positivity of the support functions on the compact sphere.

Assume strictly convex \(B\) and \(C_{0,q,B}(K,\cdot)=C_{0,q,B}(L,\cdot)=\mu\). The total masses give \(A=D\). By concavity along the log path and (12) at the \(K\) endpoint,
\[
 0\le \frac qA\int\log(h_L/h_K)\,d\mu.
\]
The reverse path yields the negative of the same quantity nonnegative, so the derivative is zero. The concave log volume path has equal endpoint values and zero right derivative at zero. Concavity forces its values to lie both above the constant endpoint chord and below the constant initial tangent; therefore it is constant. Equality of (7) at an interior parameter forces dilates. Their equal positive \(q\)-volume and \(q>0\) imply identical bodies.

For \(p>0\), if \(C_{p,q,B}(K)=C_{p,q,B}(L)=\mu\), then \(\int h_K^p d\mu=A\) and \(\int h_L^p d\mu=D\). Put \(\alpha=p/q>0\). By differentiating the concave path in (9) at the \(K\) endpoint using (12), its derivative is \(A^{\alpha-1}(D-A)\), so
\[
 A^{\alpha-1}(D-A)\ \ge D^\alpha-A^\alpha,
 \quad\text{that is}\quad D^{1-\alpha}\ge A^{1-\alpha}. \tag{13}
\]
The reverse interpolation gives \(A^{1-\alpha}\ge D^{1-\alpha}\). For \(\alpha\ne1\), equality implies \(A=D\). The path then has equal endpoints and zero derivative, so the same concavity argument forces equality in (9), dilates, and hence identical bodies. If \(\alpha=1\), (13) is automatically equality, but importantly the initial derivative is then exactly the slope of the endpoint chord for any \(A,D\). Concavity again forces affinity along the path; by the strict equality condition in (9), the bodies are dilates. In that critical case the measure is invariant under positive dilation, so this is the optimal uniqueness conclusion. Thus all asserted even dual curvature uniqueness results are obtained for \(p\ge0\) and \(0<q<n\).

## 5. Log-Brunn–Minkowski for nonhomogeneous radial weights

A more general transfer uses the same intersection argument. Let \(0<q<n\), \(B\) any symmetric reference norm ball, and let \(\varphi:(0,\infty)\to(0,\infty)\) be continuous nonincreasing with \(z\mapsto\log\varphi(e^z)\) concave. Assume the radial density \(w(x)=\|x\|_B^{q-n}\varphi(\|x\|_B)\) is locally integrable; equivalently \(\int_0^R r^{q-1}\varphi(r)\,dr<\infty\) for each finite \(R>0\), by scaling of \(B\)-balls. Define the weighted volume \(W(K)=\int_K w(x)\,dx\). We prove
\[
                         W(K_\theta)\ge W(K)^{1-\theta}W(L)^\theta. \tag{14}
\]
If, additionally, \(B\) is strictly convex and \(z\mapsto\log\varphi(e^z)\) is strictly concave on a sufficiently negative half-line, equality in (14) for an interior \(\theta\) implies \(K=L\). No claim of complete equality classification is made for other weights, since homogeneous weights already have dilate equality.

Define \(F(z)=(n-q)z-\log\varphi(e^z)\). It is continuous convex, and for \(z_2>z_1\), \(F(z_2)-F(z_1)\ge(n-q)(z_2-z_1)>0\), by monotonicity of \(\varphi\). Thus \(F\) is an increasing bijection of \(\mathbb R\) onto itself (its limits are forced by the same bound). Its inverse is continuous, increasing and concave, and \(R(s)=e^{F^{-1}(s)}\) has concave logarithm. For any nonzero \(x\),
\[
 w(x)=e^{-F(\log\|x\|_B)}
     =\int_{F(\log\|x\|_B)}^\infty e^{-s}\,ds.
\]
Tonelli yields
\[
 W(K)=\int_{\mathbb R} g_K(s)\,ds,\qquad
 g_K(s)=e^{-s}|K\cap R(s)B|. \tag{15}
\]
The profiles are positive continuous and integrable by the assumptions. For arbitrary \(s,t\), concavity of \(F^{-1}\) ensures
\(R((1-\theta)s+\theta t)\ge R(s)^{1-\theta}R(t)^\theta\). By (4), monotonicity in the intersection radius, and the exponential factors in (15),
\[
 g_{K_\theta}((1-\theta)s+\theta t)
       \ge g_K(s)^{1-\theta}g_L(t)^\theta.
\]
Apply the same lemma to get (14).

For the indicated strict equality, assume equality and \(g_L(s)=c g_K(s-a)\) as furnished by the lemma. For all sufficiently negative \(s\), both relevant radius intersections are the entire radius multiples of \(B\), giving
\[
 e^{-s}|B|R(s)^n
       =c e^{-(s-a)}|B|R(s-a)^n,\quad
 F^{-1}(s)-F^{-1}(s-a)=(\log c+a)/n. \tag{16}
\]
The additional strict concavity makes \(F\) strictly convex on a sufficiently negative half-line, so its inverse is strictly concave on a sufficiently negative half-line. For a strictly concave real function, every nonzero finite-length increment on a half-line is strictly decreasing in its left endpoint (the elementary secant-slope inequality, with equality for separated parallel chords forcing affine behavior on their union interval). Thus (16), a constant increment for all sufficiently negative \(s\), forces \(a=0\). Then (16) gives \(c=1\), so the two profiles coincide and their integrals coincide with the interpolated one by equality. At a common \(s\), the pointwise inequality and equality of total integrals again yield equality of the interpolated profile by continuity. Since \(R(s)\) ranges over every positive radius, the argument of (8) applies at every \(r>0\). The unique supporting point of strict \(rB\) forces \(K_\theta=K\cap L\), and equality of the weighted volumes with strictly positive density forces \(K=L\), as before.

For Euclidean \(B\), (14) concerns the weighted dual quermassintegral of Xiaojuan Chen, Shengyu Tang and Sinan Wang, arXiv:2607.00567v1, https://arxiv.org/html/2607.00567v1, Eqs. (1.7)–(1.8). Their Theorem 1.1 covers \(p\ge1\) under log-scale concavity of the radial weight, and Theorem 1.2 addresses certain \(p>0\) ranges with more restrictive differential inequalities for the weight; their stated results do not include the full log endpoint supplied by (14). We do not assert their additive positive-\(p\) concavity exponent for general nonhomogeneous weights as a consequence of (14), since the normalization step in §4 uses exact homogeneity that is absent here. For example the additional strict equality assumption above holds for \(\varphi(r)=e^{-r^\beta}\), \(\beta>0\), and all \(0<q<n\).

## References and exact dependency

- OpenAI, *The logarithmic Brunn–Minkowski conjecture*, 23 September 2026, Theorem 1.1, https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-logarithmic-Brunn-Minkowski-conjecture-September-23-2026/paper.pdf, official collection family 091; stated formalization scope https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/docs/091.md. Only its original inequality in Lebesgue volume is used. The present proof is a transfer conditional on that all-dimensional input, not an independent proof or formal verification of it.
- Yude Liu, Qiang Sun, Ge Xiong, *The centered logarithmic Brunn–Minkowski inequality*, arXiv:2610.10152v2: https://arxiv.org/abs/2610.10152. The stronger centered statement including equality is reported there; the authors' note credits OpenAI and GPT assistance. Reference [29] cites Q. Sun's unpublished manuscript. No equality theory from either is used here.
- Ge Xiong, Kai-Wen Yang, *The uniqueness and non-uniqueness of solutions to the even dual Minkowski problem*, arXiv:2608.01912v1, Theorems 1.1–1.4, Eqs. (1.1), (2.1), https://arxiv.org/html/2608.01912v1. Their planar positive and all-dimensional \(q>n\) negative results, Lemma 3.3 all-dimensional Euclidean conditional transfer, and Section 3 variational uniqueness are antecedents. Their strictness proof invokes the volume equality classification.
- Q. Sun, *Equality in the logarithmic Brunn–Minkowski inequality and uniqueness for dual curvature measures*, unpublished manuscript, 2026; cited as reference [29] of Liu–Sun–Xiong arXiv:2610.10152v2. The text could not be located publicly. No priority claim for the Euclidean uniqueness theorem is made.
- Yude Liu, Xinbao Lu and Qiang Sun, *A unified approach to logarithmic Brunn–Minkowski inequalities and logarithmic Minkowski problems for geometric functionals*, arXiv:2611.33043v1, https://arxiv.org/html/2611.33043v1. Their four functionals are the first Dirichlet eigenvalue, spectral zeta, torsional rigidity, and chord integrals; Section 5 develops the abstract variational uniqueness principle, not the radial-weight or norm dual-volume transfers here.
- D. Xi and Z. Zhang, *The L_p Brunn-Minkowski inequalities for dual quermassintegrals*, Proc. Amer. Math. Soc. 150 (2022), 3075–3086, https://doi.org/10.1090/proc/15952. Their Euclidean positive-p regime includes p≥q and related uniqueness, with scale invariance at p=q. This classical subrange is not a novelty claim.
- *Weighted centro-affine Poincaré inequalities*, arXiv:2606.04774, https://arxiv.org/abs/2606.04774, establishes strict log dual inequality for \(0<q<n\) in the unconditional class and related positive exponents. Its stronger local analysis is not required for this direct consequence of (LBM).
- Xiaojuan Chen, Shengyu Tang, Sinan Wang, *L_p Brunn-Minkowski inequality for weighted dual quermassintegrals*, arXiv:2607.00567v1, Theorems 1.1–1.2, https://arxiv.org/html/2607.00567v1. Its positive-\(p\) weighted inequalities are distinct; §5 adds the log endpoint under natural log-radius assumptions.
- Classical ingredients: Prékopa–Leindler (proved in the needed one-dimensional form), Wulff support monotonicity, layer cake, convex boundary normal regularity, and the dual Minkowski first-variation approach (the needed formula was reconstructed directly).

Scope: full strict homogeneous result for \(0<q<n\) and symmetric strictly convex reference norm balls, even dual curvature uniqueness for all \(p\ge0\) with exactly the scale-critical exception. The weighted log consequence applies without strict convexity for the inequality and with the specified strictness for equality; it makes no positive-\(p\) additive claim. The contributions emphasized here are the norm and nonhomogeneous-weight transfer and the elementary strictness mechanism using the volume inequality alone. The Euclidean homogeneous inequality, variational uniqueness mechanism and known subranges are credited above; no first Euclidean uniqueness claim is made.
