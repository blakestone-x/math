# Exact square-root IDS criterion for the Sabot–Zeng random potential with arbitrary iid couplings

Blake Stone

## Abstract

The square-root integrated-density-of-states (IDS) criterion for the Sabot–Zeng operator extends to arbitrary iid strictly positive finite nearest-neighbor couplings on \(\mathbb Z^d\), with **no moment assumption on the coupling distribution**. The random operator is essentially self-adjoint on compact support, its finite principal-box empirical spectral probabilities converge almost surely to a deterministic probability even with infinite first moments, and its exact square-root coefficient is expressed by the recurrent zero-energy Green column. In dimension one the coefficient is strictly positive for every such law, including infinite-mean laws, with an explicit inverse-Gaussian perpetuity representation. In dimension two it is strictly positive for every iid positive finite-mean coupling law, by our separate all-weight planar localization theorem. No infinite-mean planar localization theorem is asserted.

## 1. Exact statement and source

Let \(W_e\) be iid with any probability law supported on \((0,\infty)\) (finite values almost surely), on the undirected nearest-neighbor edges of \(\mathbb Z^d\), \(d\ge1\). Conditional on the complete coupling array \(W\), let \(\beta\) have the Sabot–Zeng law \(\nu^W\), exactly as in their [SZ, Proposition 1]. Put \(H=2\operatorname{diag}\beta-P^W\), where \(P^W_{xy}=W_{xy}\) on an edge and zero otherwise. No division by a scalar coupling is made. Write \(o=0\), and for successively larger finite centered boxes \(\Lambda_j\),
\[
 G_j=H_{\Lambda_j}^{-1},\qquad \eta_j(x)=\sum_{y\notin\Lambda_j:y\sim x}W_{xy}.
\]
Use the source's limits
\[
 \widehat G(x,y)=\lim_jG_j(x,y),\qquad
 \psi(x)=\lim_j(G_j\eta_j)(x).
\]
For each deterministic positive finite coupling array, actual [SZ, Theorem 1(i),(ii)] gives existence, exhaustion independence, \(0<\widehat G(x,y)<\infty\), \(0\le\psi(x)<\infty\) almost surely. Its graph hypothesis is connected locally finite, with positive finite edge conductances (their §2.1, printed p.3), not bounded or homogeneous conductances. We apply it conditionally on \(W\). Define
\[
 U_x=\widehat G(o,x)/\widehat G(o,o),\quad
 S=\sum_x U_x^2\in[1,\infty],\qquad
 a=\psi(o)/\widehat G(o,o).
\]

**Theorem.** Almost surely \(H\) is essentially self-adjoint on the finitely supported vectors, its closure is nonnegative, and the empirical spectral probability measures of its principal boxes converge weakly almost surely to the same deterministic probability \(\nu_0\) as the averaged root spectral measure. If \(N_0(E)=\nu_0([0,E])\), then
\[
 \lim_{E\downarrow0}N_0(E)/\sqrt E
 =\sqrt{2/\pi}\ \mathbb E[{\bf1}_{\{a=0\}} S^{-1/2}].
\tag{1}
\]
An infinite \(S\) contributes zero. The event \(a=0\) has probability zero or one, and square summability of one (equivalently every) Green column is also a zero-one event. Thus a strictly positive coefficient occurs precisely when \(a=0\) and \(S<\infty\) almost surely. The source's recurrence/transience identification in Theorem 1(iv) applies in its random-walk representation, so this criterion in particular excludes a positive coefficient in its transient regime.

In dimension one the coefficient is strictly positive for every admissible coupling law, and given explicitly by the perpetuity formula (12) below. In dimension two, assume just \(\mathbb E W_e<\infty\). Then \(a=0\) and \(S<\infty\) almost surely, and the limit (1) is strictly positive.

Source [DRRZ] formulates the spectral-bottom question for fixed scalar coupling and proves square-root bounds with logarithmic loss in a localized region. Our localized and all-constant-coupling companion papers [L],[C] establish the exact coefficient mechanism there, including a Gamma random-weight localized case in [L]. The new extension concerns arbitrary iid coupling distributions, including arbitrarily heavy tails with no finite moments for the criterion, all such laws in the one-dimensional positive-coefficient theorem, and all positive finite-mean distributions in the planar positive-coefficient theorem. The root Schur/Tauberian mechanism itself is inherited from [L],[C]. We do not claim an exact positive coefficient in a genuinely delocalized phase.

## 2. Self-adjointness without coupling moments

For some deterministic \(K\ge1\), \(p=\mathbb P(W_e>K)\) is as small as desired. Since a self-avoiding length-\(n\) path uses distinct edges, by a union bound the probability that some such path from a fixed vertex has at least \(n/2\) weights exceeding \(K\) is at most
\[
 (2d)^n 2^n p^{n/2}.
\]
Choose \(4d\sqrt p<1\); the sum over \(n\) is finite. Borel–Cantelli and countability of vertices show that for each starting vertex, all sufficiently long self-avoiding paths have at least half their edges of weight at most \(K\).

Give edge \(e\) length \(\ell_e=\min(1,1/W_e)\) and use its shortest-path metric \(D\). A sufficiently long self-avoiding path from a fixed starting vertex has metric length at least \(n/(2K)\). Loops can be erased without increasing length, so every finite-radius metric ball around that start is finite. For radii \(R\to\infty\), let \(\chi_R(x)\) be one on the \(D\)-ball of radius \(R\), decline linearly to zero at radius \(2R\), and vanish outside. These are compactly supported, in \([0,1]\), converge pointwise to one, and
\[
 W_{xy}|\chi_R(x)-\chi_R(y)|\le 1/R
\tag{2}
\]
on every edge.

Consider a vector \(f\in\ell^2\) in either deficiency space of the symmetric finite-support operator, so its coordinate equations are \(Hf=\pm i f\) in the formal sense, by testing with coordinate vectors. Multiply by \(\chi_R(x)^2\overline{f(x)}\) and sum. The real diagonal terms drop out of the imaginary part, and the two terms at the ends of each unoriented edge give, using (2),
\[
 \sum_x\chi_R(x)^2|f(x)|^2
 \le (2/R)\sum_{\{x,y\}}|f(x)f(y)|
 \le (2d/R)\sum_x|f(x)|^2.
\]
The last inequality uses \(2|f(x)f(y)|\le|f(x)|^2+|f(y)|^2\) and degree \(2d\). Sending \(R\to\infty\) yields \(f=0\). Thus both deficiency spaces vanish and the operator is essentially self-adjoint. The same argument works after deleting the root (restrict \(\chi_R\) to remaining vertices). Each finite principal submatrix is positive definite by [SZ, Proposition 1]; closure therefore gives nonnegative self-adjoint operators \(H\) and its complement \(A\).

One may alternatively prove the same self-adjointness by the classical finite-cluster/bounded-perturbation method: edges with \(W_e>K\) form only finite clusters almost surely by the same path count; assign the entire real diagonal to the direct sum of these finite matrices, and add the remaining bounded hopping of size at most \(2dK\). No novelty is claimed to graph self-adjointness methods. The weighted path cutoff above supplies the necessary operator-domain result in this model, without any tail or negative-moment restriction.

## 3. Conditional source and exact Schur derivative

Let \(\mathscr F_*=\sigma(W,\beta_x:x\ne o)\), and \(w_x=W_{ox}{\bf1}_{x\sim o}\) on the complement. For a box containing the root and all neighbors, define
\[
 Y_j=2\beta_o-w^TA_j^{-1}w=1/G_j(o,o),
 \qquad a_j=w^TA_j^{-1}\eta_{j,*}=(G_j\eta_j)(o)/G_j(o,o).
\]
Conditional on the entire \(W\) and the finite off-root coordinates in the box, the density of \(Y_j\) is exactly
\[
 p_{a_j}(y)=\frac{e^{a_j}}{\sqrt{2\pi y}}
 e^{-y/2-a_j^2/(2y)}{\bf1}_{y>0}.
\tag{3}
\]
Indeed the finite wired density in [SZ, §4.2] or [DRRZ, Theorem 4 Eq. (23)] has root-dependent factors \(e^{-\beta_o}(\det H_{\Lambda_j})^{-1/2}\exp[-\eta_j^TH_{\Lambda_j}^{-1}\eta_j/2]{\bf1}_{H_{\Lambda_j}>0}\). The determinant is \(Y_j\det A_j\); the boundary quadratic term splits into the off-root term plus \(a_j^2/Y_j\); the root transformation is affine with constant Jacobian. This is the exact conditional law already calculated in [DRRZ, Eqs. (71)–(75)] and exploited in [C]. Conditioning on \(W\) here requires only the local finite values of the edges; no average of an unbounded coupling has been made.

We have \(Y_j\to Y=1/\widehat G(o,o)>0\) and \(a_j\to a\) almost surely by the source limits, hence \(a\) is \(\mathscr F_*\)-measurable. For bounded continuous \(g\), \(\int g(y)p_b(y)dy\) is continuous in \(b\ge0\), by domination \(p_b\le e^B p_0\) for \(0\le b\le B\). Multiply the finite conditional identity (3) by any bounded variable measurable in \(W\) and finitely many off-root potential coordinates. It is valid once the latter coordinates are all in the box. Pass to the limit by dominated convergence, then a bounded monotone-class argument gives
\[
 \mathcal L(Y\mid\mathscr F_*)=p_a(y)\,dy.
\tag{4}
\]
In particular a random \(a\) is not replaced by zero unless justified. In the transient constant-coupling setting this infinite-volume kernel and the cylinder-limit argument are already explicit in [R, Lemma 4.2(i), Eq. (4.2)]: their inverse-Gaussian reciprocal parameter is \(1/a=\widehat G(o,o)/\psi(o)\), and their root shift is \(c_0/2\). We credit this direct historical antecedent; the calculation here also explains conditioning jointly on an arbitrary random \(W\) and includes \(a=0\).

Let \(c_s=\langle w,(A+s)^{-1}w\rangle\) for \(s>0\). For finite submatrices of the complement, inverse entries of \(A_j+s\) are nonnegative and increase with domain inclusion or decreasing \(s\ge0\). To see this write a positive definite matrix as a positive diagonal \(B\) minus a symmetric nonnegative off-diagonal matrix \(C\); the Neumann series for \((I-B^{-1/2}CB^{-1/2})^{-1}\) is convergent by positivity and Perron–Frobenius and expands entries in nonnegative path weights. For fixed \(s>0\), finite-support form solutions converge to the full resolvent vector: they are energy-inner-product orthogonal projections onto their finite support spaces, and their union is dense in the form domain because finite supports are an operator core by §2 and hence a form core. Exchange the two monotone limits in finite domains and \(s\downarrow0\); the finite zero-parameter complement inverse column is \(G_j(x,o)/G_j(o,o)\). Therefore
\[
 ((A+s)^{-1}w)(x)\uparrow U_x\ (x\ne o),\quad
 c_0:=\lim_{s\downarrow0}c_s=\sum_x w_x U_x=2\beta_o-Y<\infty .
\tag{5}
\]
Here \(w\) has finite support almost surely, although it may have infinite mean norm. All inverse limits depend measurably only on \(\mathscr F_*\).

The positive resolvent formula now gives
\[
 \langle\delta_o,(H+s)^{-1}\delta_o\rangle=(Y+r_s)^{-1},\qquad
 r_s=s+c_0-c_s\ge s,\quad r_s\downarrow0.
\tag{6}
\]
The block off-diagonal operator determined by \(w\) is bounded for each fixed realization and the block domains agree by the finite-support core, so the block formula holds also with unbounded \(A\). For the spectral measure \(\mu_w\) of \(A\) at \(w\), (5) gives \(\int\lambda^{-1}\mu_w(d\lambda)=c_0\). Monotone convergence then yields
\[
 r_s/s=1+\int\frac{\mu_w(d\lambda)}{\lambda(\lambda+s)}
 \uparrow1+\int\lambda^{-2}\mu_w(d\lambda)
 =1+\sum_{x\ne o}U_x^2=S.
\tag{7}
\]
The last equality uses the spectral squared norm of \((A+s)^{-1}w\) and its pointwise increasing nonnegative coordinate limit. Infinite sums and integrals are allowed, so this step does not assume localization.

For \(F_b(r)=\int (y+r)^{-1}p_b(y)dy\), the ratio \(p_b/p_0=e^b e^{-b^2/(2y)}\) is increasing in \(y\). Covariance of this ratio with the decreasing function \((y+r)^{-1}\) under \(p_0\) is nonpositive. Thus \(F_b(r)\le F_0(r)\). Also \(F_b(0)<\infty\) for each \(b>0\), while a change \(y=rt\) shows
\[
 \sqrt r F_0(r)\longrightarrow\sqrt{\pi/2},\qquad
 \sqrt r F_0(r)\le\sqrt{\pi/2}.
\]
Condition (4) and the \(\mathscr F_*\)-measurable \(r_s\) imply that the conditional expected resolvent is \(F_a(r_s)\). By (6), its product with \(\sqrt s\) is bounded by \(\sqrt{\pi/2}\), even though \(W\) might have infinite mean. Pointwise (7) shows that the product converges to \({\bf1}_{a=0}\sqrt{\pi/2}S^{-1/2}\); for \(a>0\) use the finite individual value \(F_a(0)\). Dominated convergence gives
\[
 \lim_{s\downarrow0}\sqrt s\ \mathbb E\langle\delta_o,(H+s)^{-1}\delta_o\rangle
 =B:=\sqrt{\pi/2}\ \mathbb E[{\bf1}_{a=0}S^{-1/2}].
\tag{8}
\]
The exact Stieltjes inversion proved in [L, §5] and [C, §4] is independent of coupling moments: for the averaged spectral probability \(\nu_0\), if \(B>0\), the measures \(E^{-1/2}\nu_0(E\,dx)\) have limiting transforms \(Bt^{-1/2}\) for every \(t>0\), with unique limiting measure \((B/\pi)x^{-1/2}dx\). Local boundedness follows from the transform at one and tail control from comparison on \(x>R\) to twice the transform at \(R\). This gives \(N_0(E)/\sqrt E\to2B/\pi\). If \(B=0\), \(N_0(E)\le2E\mathbb E\langle\delta_o,(H+E)^{-1}\delta_o\rangle\) instead directly gives \(o(\sqrt E)\). Both cases give (1).

## 4. The actual IDS without a finite potential moment

The joint law \((W,\beta)\) is stationary and ergodic: conditional finite potential marginals have the [SZ, Proposition 1] Laplace transform depending only on incident edges, and for separated vertex sets with no connecting edge the joint transform factors. With independent \(W\), disjoint sufficiently widely separated finite marked sets (including any specified finite edge weights) are independent. Bounded cylinder approximation then gives translation ergodicity.

At \(s>0\) define the infinite diagonal resolvent \(g(x)=\langle\delta_x,(H+s)^{-1}\delta_x\rangle\) and the corresponding diagonal \(g_\ell(x)\) on the principal box of radius \(\ell\) around \(x\). These are stationary measurable variables bounded between zero and \(1/s\); \(g_\ell\uparrow g\) by the same form-core and inverse arguments as above. For boxes \(\Lambda_R\), principal matrix diagonals \(g_{\Lambda_R}(x)\le g(x)\) for \(x\in\Lambda_R\), and if the local \(\ell\) box about \(x\) is in \(\Lambda_R\), then \(g_{\Lambda_R}(x)\ge g_\ell(x)\). Apply the ergodic theorem to the bounded variables \(g,g_\ell\) and the vanishing proportion of the boundary layer. Send \(R\to\infty\) then \(\ell\to\infty\). Thus almost surely, simultaneously for all rational \(s>0\), the empirical spectral probabilities \(\nu_R\) of \(H_{\Lambda_R}\) obey
\[
 \lim_R\int(\lambda+s)^{-1}\nu_R(d\lambda)
 =\int(\lambda+s)^{-1}\nu_0(d\lambda).
\tag{9}
\]
No moment of \(W\) or \(\beta\) was needed. To prove tightness explicitly, given \(\zeta>0\) choose a large rational \(s\) for which \(\int s/(\lambda+s)\,\nu_0(d\lambda)>1-\zeta\) (the limit is one as \(s\to\infty\)). For large \(R\), the analogous integral for \(\nu_R\) exceeds \(1-2\zeta\) by (9); on \(\lambda>s\) the deficit \(1-s/(\lambda+s)\ge1/2\), so \(\nu_R((s,\infty))\le4\zeta\). Finitely many remaining \(R\) are harmless. Every weak subsequential limit is therefore a probability with the same Stieltjes transform as \(\nu_0\) at rational \(s>0\), then at all positive \(s\), hence equals \(\nu_0\) by uniqueness. This proves almost-sure convergence and by bounded convergence weak convergence of expectations. It also supplies the usual normalized-count IDS at continuity points. Adding finite-box diagonal boundary-condition shifts changes rank only by the number of affected vertices, giving the same weak limit for the ordinary boundary-layer alternative. The spectral operator here remains the unnormalized one.

## 5. Ergodic criteria and the finite-mean planar conclusion

The source zero-energy equations are
\[
 H\widehat G(\cdot,y)=\delta_y,\qquad H\psi=0
\]
pointwise (pass to the limit in finite local equations with finitely many neighbors). As all weights and potentials are strictly positive, \(\psi(o)=0\) forces \(\psi=0\) at every neighboring vertex, then throughout the lattice. Otherwise it is positive everywhere. The event is translation invariant by exhaustion independence and has probability zero or one. For neighboring \(i,j\) and every \(x\), the first equation also gives
\[
 \widehat G(i,x)\ge [W_{ij}/(2\beta_i)]\widehat G(j,x).
\]
Iterate along any fixed path and its reverse, obtaining positive realization-dependent comparison constants independent of \(x\). Hence square summability of the entire Green column is root independent, and the event is ergodic zero-one. This proves the classification claimed after (1).

We now prove positivity in the full finite-mean planar class directly from the precise finite-torus field theorem [P], avoiding a separate identification of distinct infinite-volume mixing representations. On odd square tori centered at \(o\) with iid positive finite-mean couplings, use the usual pinned field \(U^{(j)}_o=1\), full-torus potential \(\beta^{(j)}\), and [P, Eq. (25)]:
\[
 \mathbb E (U_x^{(j)})^t\le C_t e^{-c_t\operatorname{dist}(o,x)},\qquad 0<t<1/2.
\tag{10}
\]
This bound holds for every iid positive finite-mean coupling law, not just Gamma. The joint finite-torus representation gives \(H^{(j)}U^{(j)}=2\gamma_j\delta_o\), where \(\gamma_j=(2G^{(j)}(o,o))^{-1}\sim\operatorname{Gamma}(1/2,1)\) is independent of \((W^{(j)},\beta^{(j)}_{\ne o},U^{(j)})\). To verify the last assertion directly, condition on the weights and off-root potentials: with zero external boundary, the same finite Schur computation as (3) has \(a_j=0\), and \(U^{(j)}_{\ne o}=A_j^{-1}w\) depends only on these conditioned variables. The exact field equation follows by that same block inverse. This is the random-weight extension of the argument in [L, §2.2].

For any fixed finite marked set and all large tori, the local \((W,\beta)\) marginal is the prescribed infinite law: the finite Laplace transform depends only on the incident weights and is the same local formula in [SZ, Proposition 1]. Thus their finite-coordinate marginals are tight on positive finite coordinates. For \(U\), (10) gives upper tightness, and the off-root field equation along a fixed simple path \(o=x_0,\ldots,x_m=x\) yields
\[
 U_x^{(j)}\ge\prod_{i=1}^m
 \frac{W_{x_{i-1}x_i}^{(j)}}{2\beta_{x_i}^{(j)}}.
\]
Local marginal tightness away from zero for the weights and at infinity for the potentials gives lower tightness. The Gamma law is fixed. Thus the periodized joint arrays \((W,\beta,U,\gamma)\) are tight in the countable product of positive finite coordinate spaces: choose compact intervals with summable error probabilities coordinate by coordinate. In a subsequential joint limit, all these coordinates remain positive finite, the \((W,\beta)\) marginal is exactly the infinite one, \(U_o=1\), and the pointwise field and independence identities survive by finite-coordinate continuity and cylinder approximation. By Fatou (or bounded truncations and monotone convergence), (10) gives \(\mathbb E\sum_x U_x^t<\infty\), hence \(U\in\ell^2\) almost surely.

To identify this auxiliary \(U\) with the actual normalized Green column, first note that \(u=U_{\ne o}\in\ell^2\) and its formal complement equation is \(Au=w\). The finite-coordinate adjoint definition implies \(u\in\operatorname{Dom}(A^*)\) with \(A^*u=w\) (test finite-support vectors). By essential self-adjointness from §2 this is the actual self-adjoint \(A\). The fact that \(\ker A=\{0\}\) follows without any coefficient-growth hypothesis. For finitely supported vectors \(f\) on the complement extended by zero at the root, the exact ground-state quadratic identity is
\[
 \langle f,Af\rangle
 =\sum_{\{x,y\}}W_{xy}U_xU_y
       |f_x/U_x-f_y/U_y|^2 .
\]
It follows by expanding and using \(HU=2\gamma\delta_o\) with \(f_o=0\). Approximate a hypothetical \(\ell^2\) kernel vector using the form core. The left energy tends to zero, and coordinate convergence and Fatou show that every edge difference vanishes. Since \(f_o=0\), connectivity and positivity of the coefficients force \(f=0\). Spectral calculus now gives \((A+s)^{-1}w=A(A+s)^{-1}u\to u\) in \(\ell^2\). Comparing coordinates with (5), the auxiliary \(U\) is indeed the actual \(U_x=\widehat G(o,x)/\widehat G(o,o)\) almost surely. In particular \(S<\infty\) almost surely in this planar class.

The root equation of the limiting field gives \(Y=2\beta_o-w^Tu=2\gamma\), independent of \(\mathscr F_*\). Its conditional density is \(p_0\). By (4) it also has conditional density \(p_a\); the functions \(p_a/p_0=e^a e^{-a^2/(2y)}\) are not identically one for any \(a>0\). Consequently \(a=0\) almost surely. The coefficient in (1) is strictly positive, as asserted. All these arguments use (10) only with the finite-mean hypothesis of [P]; no positive recurrence or localization claim is made for infinite-mean planar coupling distributions.

## 6. One-dimensional all-law positivity and exact perpetuity coefficient

In dimension one, the coefficient is strictly positive for **every** iid strictly positive finite coupling law, with no finite-mean assumption. More explicitly, let \(W\) have the common edge law and, given \(W=w\), let \(B\) have inverse-Gaussian density
\[
 \sqrt{w/(2\pi)}\,b^{-3/2}\exp[-w(b+b^{-1}-2)/2],\qquad b>0 .
\tag{11}
\]
Let \(B_k^+,B_k^-\) be two independent iid sequences with the resulting mixture law. Define independent perpetuities
\[
 T_\pm=\sum_{n\ge1}\prod_{k=1}^n (B_k^\pm)^2.
\]
They are finite almost surely, and the exact coefficient in dimension one is
\[
 \lim_{E\downarrow0}\frac{N_0(E)}{\sqrt E}
 =\sqrt{2/\pi}\ \mathbb E[(1+T_++T_-)^{-1/2}]>0.
\tag{12}
\]
Equivalently either perpetuity satisfies \(T\overset{d}=B^2(1+T')\) with \(T'\) an independent copy. This is an explicit representation in terms of the original coupling law, not a claim of an elementary closed form for every law.

Proof. Use finite free intervals \([-n,n]\), viewed as trees rooted at \(o\), with their independent couplings and **zero external pinning**. The classical inverse-Gaussian tree-factorization of the VRJP mixing field is already recorded by Sabot–Tarrès, *Edge-reinforced random walk, vertex-reinforced jump process and the supersymmetric hyperbolic sigma model*, JEMS 17 (2015), 2353–2378, remark immediately after their Theorem 2, printed p2358 ([primary PDF](https://ems.press/content/serial-article-files/32065)). We give the finite calculation to specify directly the field and its joint potential/Gamma source.

Let \(U\) be the finite normalized inverse column with \(U_o=1\), and put \(g=1/G(o,o)>0\). For each nonroot \(v\), let \(p(v)\) be its parent and \(B_v=U_v/U_{p(v)}\), \(W_v=W_{v,p(v)}\). The coordinate field equation yields
\[
 2\beta_v=W_v/B_v+\sum_{c:p(c)=v}W_cB_c,\qquad
 2\beta_o=g+\sum_{c:p(c)=o}W_cB_c .
\tag{13}
\]
This map from positive \(g,B_v\) to the positive-definiteness domain of \(H\) is a smooth bijection. Indeed given positive ratios define \(U\) by products along the root paths, and the ground-state identity
\[
 \langle f,Hf\rangle=\sum_{\{x,y\}}W_{xy}U_xU_y
 |f_x/U_x-f_y/U_y|^2+g|f_o|^2
\]
shows positive definiteness, while \(HU=g\delta_o\) gives the inverse normalized column. Conversely a positive definite finite matrix with nonpositive off-diagonal entries has strictly positive inverse entries by the path expansion on a connected tree. Its normalized column gives (13), recovering \(g,B_v\).

Eliminate leaves of this tree matrix successively, each leaf Schur diagonal being \(W_v/B_v\) after deeper leaves are eliminated and the child contribution to its parent subtracted. The final root Schur diagonal is \(g\). Consequently \(\det H=g\prod_{v\ne o}W_v/B_v\). In leaves-to-root order the map (13) is triangular in the variables \(B_v\) and \(g\), its absolute Jacobian for \((2\beta_v)\) being \(\prod_{v\ne o}W_v/B_v^2\). The sum of (13) is \(g+\sum_v W_v(B_v+B_v^{-1})\). The zero-pinning density of \(\beta\) from [SZ, Theorem A] therefore factorizes, conditional on \(W\), into the Gamma factor \(p_0(g)\) from (3) and independent ratio factors (11). This also proves that \(g/2\) is independent of the full off-root potential array, \(W\) and all ratios: the off-root expressions in (13) contain no \(g\), and the conditional \(g\) law is independent of \(W\). The normalizing integral for (11) is the ordinary inverse-Gaussian one; the mean is exactly one, as substitution \(b\mapsto1/b\) in its mean integral reduces it to the normalization. For any \(0<t<1\), strict Jensen gives \(\mathbb E(B^t\mid W=w)<1\) for each finite positive \(w\) (the conditional law is nondegenerate). Hence the unconditional \(q_t:=\mathbb E B^t\) lies in \((0,1)\) even if \(\mathbb E W=\infty\).

The two arms of the interval consist of independent iid pairs \((W_v,B_v)\) after averaging over the original iid \(W_v\)'s. In the normalized field \(U_x\) is the edge-ratio product through its arm, and thus \(\mathbb E U_x^t=q_t^{|x|}\), uniformly in the finite interval. The finite-coordinate \((W,\beta)\) marginals on sets away from interval endpoints stabilize to exactly the prescribed infinite law by [SZ, Proposition 1], no moment requirement. One can couple all ratios and weights on the two infinite arms, with a single independent \(g\sim p_0\), use (13) to define the potentials on each finite interval, and for each fixed potential coordinate the formula stabilizes when its neighbors are inside. This constructs directly an infinite joint field with the correct marginal and exact pointwise \(HU=g\delta_o\), and \(g\) independent of all off-root variables. Moreover \(\mathbb E\sum_x U_x^t<\infty\) by the geometric series, so \(U\in\ell^2\) almost surely. The domain and kernel argument in §5 above (formal off-root equation gives actual adjoint domain, essential self-adjointness, positive ground-state identity and connectivity) identifies this \(U\) with the true normalized zero-energy Green column in (5). The limiting root equation gives \(Y=g\), so the two conditional laws \(p_a,p_0\) again force \(a=0\). Finally \(S=1+\sum_{x>0}U_x^2+\sum_{x<0}U_x^2=1+T_++T_-\) exactly, with independent arms. Insert in (1) to prove (12). No finite positive or negative moment of \(W\) has been used.


## References and scope

[SZ] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the Vertex Reinforced Jump Process on infinite graphs*, J. Amer. Math. Soc. 32 (2019), 311–349; actual primary [arXiv:1507.07944v4](https://arxiv.org/pdf/1507.07944v4), §2.1, Proposition 1, Theorem 1, wired boundary §4.2. Their source convergence and probabilistic recurrence criterion are explicitly credited.

[DRRZ] M. Disertori, V. Rapenne, C. Rojas-Molina, X. Zeng, *Phase transition in the integrated density of states of the Anderson model arising from a supersymmetric sigma model*, J. Spectr. Theory 15 (2025), 487–531, [arXiv:2211.10268v4](https://arxiv.org/pdf/2211.10268v4), Eq. (21), Open Question 2, and conditional density Eqs. (71)–(75). Their square-root conjecture/bounds and exact finite conditional source are antecedents.

[R] V. Rapenne, *About the asymptotic behaviour of the martingale associated with the vertex reinforced jump process on trees and Z^d*, [arXiv:2207.12683](https://arxiv.org/pdf/2207.12683), Lemma 4.2(i), Eq. (4.2), conditional reciprocal inverse-Gaussian source in the transient case. This is an exact antecedent to the infinite-volume conditional kernel, not a new priority claim here.

[L] B. Stone, *Exact square-root integrated density of states in the localized Sabot–Zeng random-potential model*, January 1, 2027, [immutable paper](https://github.com/blakestone-x/math/blob/0e4a9c94a66d7b245b4b725441f80ce1fccea768/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/paper.md), including recurrent criterion §7 and Gamma random-weight case.

[C] B. Stone, *An exact square-root spectral-edge criterion throughout the Sabot–Zeng phase diagram*, January 1, 2027, [immutable constant-coupling companion](https://github.com/blakestone-x/math/blob/a1b9149678c05ef097ed7d08e4f8e83b48a3af9e/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/AllCouplingIDS-ExactSquareRootPhaseCriterion/paper.md), §2–5. Its conditional transient density, extended derivative and coefficient criterion are directly inherited here.

[P] B. Stone, *Planar LERRW all-weight finite-mean localization, positive recurrence and sharp return exponent*, January 1, 2027, [immutable paper](https://github.com/blakestone-x/math/tree/5a2c00a995aaf02aa673d6e432e37976072268de/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101), actual Eq. (25) and §6–7. Uses Wang–Zeng's constant-weight localization method and the Basu–Dhar–Kozma–Velusamy conjectured random-weight extension; (10) is its proved finite-mean bound.

The independent content here is the moment-free random-coupling criterion for the actual unbounded operator and thermodynamic IDS, plus exact one-dimensional perpetuity positivity without any moments and positivity in the entire iid finite-mean planar class. No first self-adjointness technique, first Sabot–Zeng potential construction, first general stationary ergodic IDS construction, or first constant-coupling spectral-edge formula is claimed. Generic graph spectral convergence and self-adjointness literature, e.g. C. Bordenave, *Spectrum of random graphs*, [author notes](https://www.math.univ-toulouse.fr/~bordenave/coursSRG.pdf), are antecedents to the standard finite-cluster/operator tools. No theorem about a specific material, finite-generation disorder simulation, or physical measurement is asserted.
