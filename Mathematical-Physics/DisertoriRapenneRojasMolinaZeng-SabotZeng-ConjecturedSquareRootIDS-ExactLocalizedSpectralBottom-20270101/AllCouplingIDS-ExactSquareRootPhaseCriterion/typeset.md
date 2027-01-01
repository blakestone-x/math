# An exact square-root spectral-edge criterion throughout the Sabot–Zeng phase diagram

Blake Stone — January 1, 2027

## Abstract

For the Sabot–Zeng random-potential operator on \(\mathbb Z^d\) with any constant positive coupling, we identify the limit of its integrated density of states divided by \(\sqrt E\) as \(E\downarrow0\), including regimes in which the normalized zero-energy Green column is not square summable. The coefficient is
\[
 \sqrt{2/\pi}\ \mathbb E\left[
 {\bf1}_{\{\psi(o)=0\}}
 \left(\sum_x(\widehat G(o,x)/\widehat G(o,o))^2\right)^{-1/2}
 \right],
\]
with an infinite sum interpreted as giving zero. In particular the square-root coefficient vanishes throughout the transient regime, without any second-moment assumption on the positive martingale limit \(\psi\). In recurrence it is strictly positive precisely when the zero-energy Green columns are square summable almost surely. This strengthens the localized exact IDS asymptotic of our companion and gives a precise part of the phase-transition problem raised by Disertori–Rapenne–Rojas-Molina–Zeng. It does not assert that every recurrent parameter is square summable, or that the transient IDS is always \(O(E)\).

## 1. Source question and exact setting

Let \(d\ge1\), \(W>0\) be arbitrary constant coupling on the nearest-neighbor edges of \(\mathbb Z^d\), and let
\[
 H=2\operatorname{diag}\beta-P^W
\]
be the unnormalized Sabot–Zeng random Schrödinger operator. The stationary potential law is that of Sabot–Zeng [SZ, Proposition 1]; every finite principal submatrix is positive definite almost surely. The diagonal multiplication operator on its natural domain minus bounded symmetric hopping is self-adjoint, with finitely supported vectors a core, and is nonnegative. Its averaged root spectral distribution
\[
 N_0(E)=\mathbb E\langle\delta_o,{\bf1}_{[0,E]}(H)\delta_o\rangle
\]
is the IDS; see [DRRZ, Eq. (12)] and the finite-box core and ergodic argument in our localized companion [L, §6]. Those arguments apply unchanged here, since no localization assumption was needed for the constant-weight operator, stationarity, or finite first potential moment. In the normalization \(H_\beta=H/W\) of [DRRZ, Eq. (10)], the IDS is \(N(E,H_\beta)=N_0(WE)\).

For a sequence of increasing finite boxes \(\Lambda_j\) exhausting the lattice, put \(G_j=H_{\Lambda_j}^{-1}\) and \(\eta_j(x)=\sum_{y\notin\Lambda_j,y\sim x}W\). The positive fields
\[
 \widehat G(x,y)=\lim_jG_j(x,y),\qquad
 \psi(x)=\lim_j(G_j\eta_j)(x)
\]
exist almost surely with all entries \(0<\widehat G(x,y)<\infty\) and \(0\le\psi(x)<\infty\). The convergence of the first is entrywise monotone, the second follows from the positive martingale theorem. These are the actual [SZ, Theorem 1(i),(ii)] statements. Their Theorem 1(iv) and Proposition 3 give the almost-sure dichotomy on the translation-invariant lattice: the vertex-reinforced jump process (VRJP) is recurrent and \(\psi\equiv0\), or transient and \(\psi>0\) everywhere. We rely on these exact results, not on a new recurrence/transience theorem.

Write
\[
 U_x=\widehat G(o,x)/\widehat G(o,o),\qquad
 S=\sum_x U_x^2\in[1,\infty],\qquad
 a=\psi(o)/\widehat G(o,o)\in[0,\infty).
\]

**Theorem.** For every \(d\ge1\) and every constant \(W>0\), without any assumption on \(\mathbb E\psi(o)^2\) or localization,
\[
 \boxed{\ \lim_{E\downarrow0}\frac{N_0(E)}{\sqrt E}
   =\sqrt{2/\pi}\ \mathbb E\big[{\bf1}_{\{a=0\}}S^{-1/2}\big].\ } \tag{1}
\]
The coefficient for the normalized operator \(H_\beta\) is \(\sqrt W\) times the right-hand side.

In particular if the VRJP is transient then \(N_0(E)=o(\sqrt E)\). In recurrence exactly one of the following statements holds:

1. the zero-energy Green columns are square summable almost surely, and the limit (1) is strictly positive;
2. they are not square summable almost surely, and \(N_0(E)=o(\sqrt E)\).

These two possibilities are a criterion, not a claim that the second is attained by an actual recurrent constant-weight parameter. The localized regimes in [L] fall in the first. We also do not claim a uniform bound \(N_0(E)=O(E)\) throughout the transient regime.

This addresses a specific issue left in [DRRZ, printed pp. 9–10, discussion after Eq. (21), Open Question 2]. They prove square-root order up to a logarithmic loss in an explicit strong-disorder region and \(O(E)\) in an explicit weak-disorder region. Their discussion identifies the latter bound as following from \(L^2\) control of the martingale, which is not known at every transient parameter. The conclusion (1) rules out a *positive square-root coefficient* anywhere in that transient region, without strengthening their general weak-disorder upper bound to order \(E\) or establishing the exact critical value. The finite conditional density used in the proof is already computed by them in their Eqs. (71)–(75), and is explicitly credited.

## 2. The conditional Schur source, including transience

For a finite box \(\Lambda\) containing the root and its neighbors, write the block matrix and wired boundary vector as
\[
 H_\Lambda=\begin{pmatrix}2\beta_o&-w^T\\-w&A_\Lambda\end{pmatrix},
 \qquad
 \eta_\Lambda=\begin{pmatrix}0\\\eta_{\Lambda,*}\end{pmatrix}.
\]
The vector \(w\) has value \(W\) at the root's neighbors and is zero elsewhere. All matrices in the complement are positive definite. Define
\[
 Y_\Lambda=2\beta_o-w^T A_\Lambda^{-1}w=1/G_\Lambda(o,o),
 \qquad
 a_\Lambda=w^T A_\Lambda^{-1}\eta_{\Lambda,*}
          =(G_\Lambda\eta_\Lambda)(o)/G_\Lambda(o,o).
 \tag{2}
\]
The last equalities follow by the block inverse. Both \(a_\Lambda\) and the shift \(w^T A_\Lambda^{-1}w\) depend only on the off-root potential in the box.

The finite wired potential density from [DRRZ, Theorem 4, Eq. (23)] has, as a function of \(\beta_o\), factors
\[
 e^{-\beta_o}(\det H_\Lambda)^{-1/2}
       \exp(-\tfrac12 \eta_\Lambda^T H_\Lambda^{-1}\eta_\Lambda)
       {\bf1}_{\{H_\Lambda>0\}},
\]
up to a factor depending on the off-root potential. The Schur determinant is \(Y_\Lambda\det A_\Lambda\); the last quadratic term is
\(\eta_{\Lambda,*}^T A_\Lambda^{-1}\eta_{\Lambda,*}+a_\Lambda^2/Y_\Lambda\). The Schur positive-definiteness domain is exactly \(Y_\Lambda>0\), and \(\beta_o=(Y_\Lambda+w^T A_\Lambda^{-1}w)/2\), with constant Jacobian. Thus the conditional probability density of \(Y_\Lambda\), given all other coordinates in \(\Lambda\), is
\[
 p_b(y)=\frac{e^b}{\sqrt{2\pi y}}\exp\left(-y/2-b^2/(2y)\right)
                   {\bf1}_{\{y>0\}},
             \qquad b=a_\Lambda .
 \tag{3}
\]
This is precisely the conditional simple-boundary inverse-Green density computed in [DRRZ, Eqs. (71)–(75), printed pp. 28–29], including its normalizing constant. For \(b=0\), \(Y_\Lambda/2\) has Gamma shape \(1/2\), rate one. Formula (3) is used even when the infinite-volume field is transient. It is not legitimate to replace that conditional density by its \(b=0\) form in the transient regime.

Let \(\Lambda_j\uparrow\mathbb Z^d\) along the above exhaustion. By [SZ, Theorem 1(i),(ii)],
\[
 Y_{\Lambda_j}\to Y=1/\widehat G(o,o)\in(0,\infty),\qquad
 a_{\Lambda_j}\to a=\psi(o)/\widehat G(o,o)\in[0,\infty).
 \tag{4}
\]
In particular \(a\) is measurable in the entire off-root potential sigma field \(\mathscr F_*\), since each \(a_{\Lambda_j}\) is. Although each finite conditional formula is conditioned on fewer coordinates than \(\mathscr F_*\), the limiting conditional identity is exact. To prove it, take any bounded continuous function \(g\) on \((0,\infty)\). The map
\[
 b\longmapsto \int_0^\infty g(y)p_b(y)\,dy
 \tag{5}
\]
is continuous on \([0,\infty)\): on a bounded parameter interval \(b\le B\), the integrand is dominated by \(\|g\|_\infty e^B p_0(y)\) and has pointwise continuity. If \(Z\) is any bounded cylinder function of off-root coordinates, its support is in \(\Lambda_j\) for all sufficiently large \(j\). By the finite conditional identity,
\[
 \mathbb E[Zg(Y_{\Lambda_j})]
 =\mathbb E\left[Z \int g(y)p_{a_{\Lambda_j}}(y)\,dy\right].
\]
Pass to the limit on both sides by dominated convergence using (4),(5) and the fact that the integrals are bounded by \(\|g\|_\infty\). A bounded monotone class first extends the identity to all bounded \(\mathscr F_*\)-measurable \(Z\), and then to all bounded Borel \(g\) (bounded continuous functions determine probability measures on \((0,\infty)\)). Consequently
\[
 \mathcal L(Y\mid\mathscr F_*)=p_a(y)\,dy .
 \tag{6}
\]
This is a conditional kernel, not an assertion that \(Y\) is independent of the environment. In recurrence \(a=0\) almost surely, and it reduces to the known independence statement of [DRRZ, Proposition 22]. In transience \(a>0\) almost surely and the extra repulsion at zero is essential.

## 3. The exact positive resolvent denominator without square summability

Let \(A\) be the nonnegative self-adjoint complement operator obtained by deleting \(o\), with compact-support core just as for \(H\). For \(s>0\) put
\[
 c_s=\langle w,(A+s)^{-1}w\rangle .
\]
These are measurable functions of the off-root potential. We prove
\[
 c_0:=\lim_{s\downarrow0}c_s
   =\sum_xw_x U_x
   =2\beta_o-Y<\infty,\qquad
 ((A+s)^{-1}w)(x)\uparrow U_x\quad(x\ne o).
 \tag{7}
\]
Here and below \(x\ne o\) in complement vector expressions.

For completeness consider positive inverse entries of finite principal matrices \(A_D+s\), \(D\) a finite subset of the complement. They are nonnegative: a positive definite symmetric matrix with nonpositive off-diagonal entries is an inverse-positive M-matrix. An elementary proof writes it as \(B-C\), \(B>0\) diagonal, \(C\ge0\), and uses the Neumann series in \(B^{-1/2}CB^{-1/2}\); positive definiteness gives largest eigenvalue \(<1\), and nonnegativity gives spectral radius equal to that eigenvalue. For \(s\ge0\), enlarging \(D\) increases every retained inverse entry, by the same path expansion (or the Schur formula). Decreasing \(s\) also increases entries by that path expansion. At each fixed \(s>0\) the zero-extended finite inverse applied to \(w\) converges in \(\ell^2\) to the infinite resolvent. Indeed it is the orthogonal projection of the form solution to the finite support subspace in the energy inner product of \(A+s\); density of the compact-support form core gives convergence in that norm, hence in \(\ell^2\). Thus all coordinates are the monotone finite-domain suprema.

We may interchange the two increasing suprema, over finite domains and over \(s\downarrow0\). At \(s=0\), the finite complement column \(A_{\Lambda_j}^{-1}w\) is exactly \(G_j(x,o)/G_j(o,o)\) by the block inverse. Both numerator and denominator converge to finite positive limits under [SZ]. Taking their ratio limit proves the coordinate assertion in (7). Because \(w\) has finite support, this also proves the first equality for \(c_0\). Taking the root Schur equality in (2) to the limit proves the second and yields finiteness.

For \(s>0\), the block resolvent identity for \(H+s\) now gives exactly
\[
 \langle\delta_o,(H+s)^{-1}\delta_o\rangle
  =\frac1{Y+r_s},
 \qquad r_s=s+c_0-c_s\ge s.
 \tag{8}
\]
The variable \(r_s\) depends only on \(\mathscr F_*\), not on \(\beta_o\) except through the alternative expression for \(c_0\) in (7); use the defining resolvent limit to see its measurability. Also \(r_s\to0\) almost surely.

Let \(\mu_w\) be the finite nonnegative spectral measure of \(A\) in the vector \(w\). Formula (7) and monotone convergence give \(c_0=\int\lambda^{-1}\mu_w(d\lambda)<\infty\), so \(\mu_w\) has no atom at zero. Then
\[
 \frac{r_s}{s}
   =1+\int_{(0,\infty)}\frac{\mu_w(d\lambda)}{\lambda(\lambda+s)}
   \longrightarrow 1+\int_{(0,\infty)}\lambda^{-2}\mu_w(d\lambda),
 \tag{9}
\]
allowing an infinite integral. On the other hand, the squared \(\ell^2\) norm of \((A+s)^{-1}w\) is \(\int(\lambda+s)^{-2}\mu_w(d\lambda)\), which increases to the same extended integral. All coordinates of this vector increase to the nonnegative \(U_x\) by (7). Monotone convergence for the counting measure therefore identifies the last expression in (9) with
\[
 S=1+\sum_{x\ne o}U_x^2 .
 \tag{10}
\]
This proves the exact extended Schur derivative, without applying the unbounded inverse of \(A\) to a vector outside its domain and without assuming square summability of the zero-energy field.

## 4. Conditional integration and the limit at every coupling

For \(r>0\), define
\[
 F_b(r)=\int_0^\infty (y+r)^{-1}p_b(y)\,dy .
\]
The density ratio \(p_b(y)/p_0(y)=e^b e^{-b^2/(2y)}\) is nondecreasing in y. Since both measures have total mass one, this implies
\[
 F_b(r)\le F_0(r),\qquad b\ge0 .
 \tag{11}
\]
For example, for \(g(y)=(y+r)^{-1}\) decreasing and \(h(y)=p_b(y)/p_0(y)\) increasing, the covariance under \(p_0\) is nonpositive, as seen by taking the double integral of \((g(y)-g(z))(h(y)-h(z))/2\). Since \(\mathbb E_{p_0}h=1\), this proves (11), including \(b=0\).

For \(b=0\), the substitution \(y=rt\) in (3) gives
\[
 \sqrt r F_0(r)=\frac1{\sqrt{2\pi}}
        \int_0^\infty\frac{t^{-1/2}}{1+t}e^{-rt/2}\,dt
 \longrightarrow\sqrt{\pi/2},
 \qquad
 \sqrt r F_0(r)\le\sqrt{\pi/2}.
 \tag{12}
\]
For every \(b>0\), \(F_b(0)<\infty\) since the exponential \(e^{-b^2/(2y)}\) overwhelms the \(y^{-3/2}\) factor near zero. In fact \(F_b(0)=1/b\), from the reciprocal inverse-Gaussian identity implicit in the normalization of (3), or by differentiating that normalization with respect to \(b>0\). We need only finiteness at each positive b; no integrability of \(1/a\) is asserted.

By (6),(8), the conditional expected positive resolvent is \(F_a(r_s)\); the conditional formula applies when \(r_s\) is random and \(\mathscr F_*\)-measurable, by measurable simple approximation of the positive kernel. By (11),(12) and \(r_s\ge s\),
\[
 0\le\sqrt s F_a(r_s)\le\sqrt{\pi/2}.
 \tag{13}
\]
For \(a>0\) the integrand tends to zero since \(F_a(r_s)\le F_a(0)<\infty\). For \(a=0\), (9)–(12) show that it tends to \(\sqrt{\pi/2}\,S^{-1/2}\), including zero when \(S=\infty\). Dominated convergence gives the exact limit
\[
 \lim_{s\downarrow0}\sqrt s\,
   \mathbb E\langle\delta_o,(H+s)^{-1}\delta_o\rangle
 =B,\qquad
 B=\sqrt{\pi/2}\ \mathbb E[{\bf1}_{\{a=0\}}S^{-1/2}].
 \tag{14}
\]

If \(B=0\), the elementary spectral inequality
\[
 N_0(E)\le2E\,\mathbb E\langle\delta_o,(H+E)^{-1}\delta_o\rangle
 \tag{15}
\]
immediately gives \(N_0(E)=o(\sqrt E)\). If \(B>0\), the Stieltjes Tauberian argument in [L, §5] applies to (14) unchanged, and gives \(N_0(E)/\sqrt E\to2B/\pi\). To specify the exact normalization, the measures \(E^{-1/2}\nu(E\,dx)\), with \(\nu\) the averaged spectral probability, have limiting transform \(B t^{-1/2}\) at every \(t>0\). They are locally bounded because their transform at one is bounded. The tails of their transforms at fixed t are bounded in limsup by \(2B R^{-1/2}\) for \(x>R\ge t\), by comparison with the transform at R. Thus every vague limit has transform \(Bt^{-1/2}\); uniqueness follows after weighting by \((1+x)^{-1}\) and expanding in moments of \((1+x)^{-1}\) around \(t=1\). The unique measure is \((B/\pi)x^{-1/2}dx\), with no atom at zero. Its mass on \([0,1]\) is \(2B/\pi\), proving the stated limit. Both cases give (1).

Equation (14) also shows directly what an additional moment estimate in transience would accomplish: if \(\mathbb E[1/a]<\infty\) then (15) gives the \(O(E)\) upper bound. This is only a sufficient criterion; such an expectation is not assumed or proved throughout the transient phase.

## 5. The recurrent criterion is a genuine almost-sure dichotomy

We prove that the square-summability condition is not dependent on a chosen root. Fix adjacent \(i,j\) and any x. The actual zero-energy Green function satisfies the local equation
\[
 2\beta_i \widehat G(i,x)
 ={\bf1}_{\{i=x\}}+\sum_{k\sim i}W\widehat G(k,x).
\]
This is the entrywise limit of the corresponding finite-principal matrix equations; all terms are finite, there are finitely many neighbors, and eventually the finite box contains all required vertices. Positivity implies
\[
 \widehat G(i,x)\ \ge\frac{W}{2\beta_i}\widehat G(j,x).
\]
Iterate along any one fixed finite nearest-neighbor path from i to j and along its reverse. Since every \(\beta_i\) is finite and strictly positive, this yields two finite strictly positive constants depending on the environment and the path but independent of x, comparing the entire Green columns for i and j above and below. Therefore either every Green column is square summable or none is. This event is translation invariant because \(\widehat G\) is a measurable translation-equivariant function of the potential (the exhaustion-independence in [SZ, Theorem 1(i)] is enough). The potential law is translation ergodic, by its stationary one-dependent finite marginals from [SZ, Proposition 1]; bounded-cylinder approximation proves ergodicity. The event has probability zero or one.

The source [SZ, Theorem 1(iv), Proposition 3] gives \(a=0\) almost surely in recurrence and \(a>0\) almost surely in transience. In recurrence, (1) is thus positive exactly in the square-summable case: the random variable \(S^{-1/2}\) is positive almost surely there, and otherwise zero almost surely. In transience, (1) vanishes irrespective of square summability. This establishes the dichotomy in the theorem. In particular it does not assume that a recurrent process always has a summable invariant measure, or that recurrence and the strong-disorder regime are identical for every dimension.

## 6. Attribution and scope

[SZ] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the Vertex Reinforced Jump Process on infinite graphs*, J. Amer. Math. Soc. 32 (2019), 311–349. Actual primary https://arxiv.org/pdf/1507.07944v4 , Proposition 1 and Theorem 1(i),(ii),(iv), Proposition 3. The finite Green convergence, positive martingale convergence and recurrence/transience equivalence are exactly their results.

[DRRZ] M. Disertori, V. Rapenne, C. Rojas-Molina and X. Zeng, *Phase transition in the integrated density of states of the Anderson model arising from a supersymmetric sigma model*, J. Spectr. Theory 15 (2025), 487–531, https://ems.press/journals/jst/articles/14298632 . Actual primary https://arxiv.org/pdf/2211.10268v4 , Eq. (21) and Open Question 2, printed pp. 9–10; Theorem 4 Eq. (23) and conditional Schur source calculation Eqs. (71)–(75), printed pp. 28–29. In particular their exact finite conditional reciprocal inverse-Gaussian law is not new here; the limiting conditional kernel, extended derivative and spectral coefficient are the additional conclusions of this companion.

[L] B. Stone, *Exact square-root integrated density of states in the localized Sabot–Zeng random-potential model*, January 1, 2027, immutable companion https://github.com/blakestone-x/math/blob/0e4a9c94a66d7b245b4b725441f80ce1fccea768/Mathematical-Physics/DisertoriRapenneRojasMolinaZeng-SabotZeng-ConjecturedSquareRootIDS-ExactLocalizedSpectralBottom-20270101/paper.md . Its localized Green and Gamma-source argument proves the strictly positive exact coefficient in the earlier explicit localized regime and all constant couplings in dimensions one and two using Wang–Zeng, as well as the separately established iid-Gamma planar localization case. The present argument does not rely on any extension of that localization theorem to higher dimension. Its novelty scope is the exact all-coupling square-root coefficient criterion for constant weights, including the entire transient regime without an \(L^2\) martingale assumption.

The general Stieltjes inversion and the spectral Schur formula are standard methods; we state and prove the needed versions to specify the limit and handle infinite square norms. We make no claim to solve the exact weak-disorder spectral asymptotic, the uniqueness and location of the full IDS phase transition, or all-energy localization. The direct source/current screen distinguishes those genuinely remaining questions from the exact coefficient problem treated here.
