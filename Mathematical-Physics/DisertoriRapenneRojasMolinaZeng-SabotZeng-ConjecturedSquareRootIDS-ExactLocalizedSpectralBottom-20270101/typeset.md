# Exact square-root integrated density of states in the localized Sabot–Zeng random-potential model

Blake Stone — January 1, 2027

## Abstract

We remove the logarithmic loss in the square-root lower bound for the integrated density of states (IDS) conjectured by Sabot–Zeng and proved up to a logarithmic factor by Disertori–Rapenne–Rojas-Molina–Zeng. In the localized regime with recurrent vertex-reinforced jump process, the exact small-energy IDS of the unnormalized random Schrödinger operator \(2\beta-P^W\) is asymptotic to \(C\sqrt E\), where \(C=\sqrt{2/\pi}\,\mathbb E(\sum_x U_x^2)^{-1/2}>0\) and \(U\) is its normalized Green column at the pin. The method is the root Schur complement with its exact independent Gamma source, applied at positive resolvent parameter rather than to rare zero-energy finite-box eigenvalue events. The localized Green column makes the Schur denominator differentiable to first order in that parameter, with derivative \(\sum_x U_x^2\). An exact Stieltjes Tauberian argument then yields the coefficient. The result holds for all fixed \(W>0\) on the one- and two-dimensional lattices (using the recent Wang–Zeng all-coupling localization theorem in dimension two), throughout the earlier explicit strong-disorder regime in every dimension, and for all iid Gamma couplings on the planar lattice using our random-weight localization result. It also gives an exact coefficient criterion in any recurrent constant-weight regime, allowing zero if the normalized Green column fails to be square-summable. It does not assert a positive square-root law in the higher-dimensional delocalized regime.

## 1. Historical question, normalization and theorem

Sabot and Zeng [1] introduced the associated random Schrödinger operator and connected its spectral properties at ground state to reinforced processes. Disertori, Rapenne, Rojas-Molina and Zeng [2], *Phase transition in the integrated density of states of the Anderson model arising from a supersymmetric sigma model*, J. Spectr. Theory 15 (2025), 487–531, establish the bounds
\[
 c(W,d)|\log E|^{-d}\sqrt E\le N(E)\le 2\sqrt{W/\pi}\sqrt E
 \tag{1}
\]
in their explicit strong-disorder regime \(0<W<W_{\rm cr}(d)\). See arXiv:2211.10268v4, Theorems 1 and 3, Eqs. (15),(16),(19), and the printed p.9 discussion following Eq. (21). They explicitly identify the remaining logarithmic loss relative to the conjectured square-root behavior. Their result also distinguishes a weak-disorder regime in dimensions at least three, where the upper behavior is different. Our theorem concerns the recurrent localized regime and is fully consistent with that distinction.

On the lattice \(\mathbb Z^d\), write
\[
    \mathcal H=2\operatorname{diag}\beta-P^W,
    \quad (P^W f)(x)=\sum_{y\sim x}W_{xy} f(y)
 \tag{2}
\]
for the *unnormalized* nonnegative random Schrödinger operator. Here \(\beta\) is the Sabot–Zeng auxiliary potential, with the specified positive nearest-neighbor edge weights and its conditional finite marginals given by [3, Eq. (7),(8)] or [2, Eq. (5)]. In the fixed constant-weight case \(W_{xy}=W>0\), the operator denoted \(H_\beta\) in [2, Eq. (10)] is \(\mathcal H/W=2\beta/W-P\). Accordingly an asymptotic for the IDS of \(\mathcal H\) at energy \(E\) translates to their IDS by replacing \(E\) with \(WE\). This convention is important: the \(\mathcal H\) of (2) is also not the bounded normalized adjacency operator studied in our separate companion.

Denote the IDS of \(\mathcal H\) by
\[
 \mathcal N(E)=\mathbb E\langle\delta_o,{\bf1}_{[0,E]}(\mathcal H)\delta_o\rangle .
 \tag{3}
\]
We justify this deterministic spectral distribution as the finite-box IDS, including the unbounded iid-weight case, in Section 6. All expectations below are with respect to the actual stationary potential law (and edge couplings when random), extended by the joint root field only where necessary.

**Theorem.** Let either

1. \(W_{xy}=W>0\) be constant and \(d=1\) or \(d=2\), with arbitrary \(W\); or
2. \(W_{xy}=W\) be constant, \(d\ge3\), and \(0<W<W_{\rm cr}(d)\) from [2, Eq. (15)], namely \(W_{\rm cr}=\max(W_c,W'_c)\) given there by their Theorems 6 and 8; or
3. \(d=2\) and \(W_e\) be iid Gamma\((a,1)\) for any \(a>0\), with the conditional potential law of the all-weight localization theorem [4,5].

Let \(U_o=1\) and \(U_x>0\) be the localized normalized root Green column, or the retained normalized root field in the joint random-weight construction, as made precise below. Then \(S_2=\sum_x U_x^2\in[1,\infty)\) almost surely and
\[
     \boxed{\quad
     \mathcal N(E)\ \sim\ 
      \sqrt{\frac{2}{\pi}}\ \mathbb E(S_2^{-1/2})\sqrt E
                 \qquad(E\downarrow0).
     \quad}
 \tag{4}
\]
The coefficient is finite and strictly positive. For the normalization \(H_\beta=\mathcal H/W\) of [2] in cases 1 and 2, the conclusion is
\[
       N(E,H_\beta)\sim \sqrt{\frac{2W}{\pi}}\,
                              \mathbb E(S_2^{-1/2})\sqrt E .
 \tag{5}
\]
This removes their logarithmic loss throughout the previous explicit strong-disorder range, and extends the square-root conclusion to every fixed finite \(W\) in dimension two using Wang–Zeng's 2026 exponential fractional-moment theorem. It provides the same exact law for iid Gamma couplings at every initial weight of the planar reinforced model. We make no statement that the coefficient remains positive in the transient regime, where the proof's localized-field input fails. The all-coupling assertion in dimension two relies on [3]; the bounds and logarithmic issue in [2] are explicitly credited, not claimed as new discoveries.

The proof will use a single abstract mechanism: a positive square-summable normalized solution at the root,
\[
   U_o=1,\quad U_x>0,\qquad
   (\mathcal H U)_i=2\gamma\,{\bf1}_{\{i=o\}},
   \qquad \gamma\sim\operatorname{Gamma}(\tfrac12,1),
 \tag{6}
\]
where \(\gamma\) is independent of the potential outside \(o\) and of the edge weights. The equations here are pointwise local equations in the stationary potential law, not an assumption that the full operator already has a bounded zero-energy inverse.

## 2. Verification of the localized root field and Gamma source

### 2.1 Fixed constant weights

Let \(\widehat G(x,y)\) denote the entrywise monotone limit of the inverses of the principal finite-box matrices of the unnormalized \(\mathcal H\). This is the infinite zero-energy Green function of [1]; its existence as finite entries is stated in [3, Eq. (3)] and [2, Proposition 20]. The finite-box positivity and nearest-neighbor structure give positive entries, and the limit at any fixed pair is strictly positive (a box containing a connecting path already gives a positive inverse entry). In the recurrent regime the correction \(\psi(x)\psi(y)/(2\gamma')\) of the infinite mixing representation vanishes because \(\psi=0\); this is [1, Theorem 1(iv)], and in dimension two is stated explicitly in [3, p.3 following Eq. (5)].

Set
\[
        U_x=\widehat G(o,x)/\widehat G(o,o),\qquad
        \gamma=1/(2\widehat G(o,o)).
\]
For all finite \(x\), passing the finite-box Green function equation to the entrywise finite limits, in its finitely many terms, gives \(U_o=1\) and the exact equations (6). Furthermore [2, Appendix C, Proposition 22, printed p.39], citing their reference [17, Proposition 2.4], asserts that for the recurrent potential law
\[
     \gamma=1/(2\widehat G(o,o))\sim\operatorname{Gamma}(\tfrac12,1),
     \quad
     \widetilde\beta=\beta-\gamma\delta_o
          \text{ is independent of }\gamma .
 \tag{7}
\]
They explicitly state this result holds for any \(W\) for which the corresponding reinforced process is recurrent, in particular for \(W<W_{\rm cr}\). Recurrence at all \(W\) on \(\mathbb Z^2\), with vanishing \(\psi\), is also the actual premise recorded in [3] as above. In \(d=1\) the strong-disorder threshold \(W_{\rm cr}\) of [2] is infinite. Consequently (7) applies in all constant-weight cases of the theorem. In particular the entire off-root potential is independent of \(\gamma\). We will prove in Section 3 that \(U_{\ne o}\) is a resolvent-limit function of the off-root potential, so we obtain the independence needed there without making an assumption of independence of the raw \(\beta_o\) and other fields.

The exponential spatial decay of \(U\) in the stated regimes follows from the following actual primary statements:
- In \(d=2\), Wang–Zeng [3, Theorem 1, Eq. (6)] prove \(\mathbb E[\widehat G(o,x)^s]\le C_{W,s}e^{-c_{W,s}|x|_1}\) for every fixed \(W>0\) and \(0<s<1/2\), where their \(G=\widehat G\) by recurrence. Markov's inequality and summability of lattice shells give almost surely \(\widehat G(o,x)\le C_\omega e^{-\eta|x|_1}\) for some deterministic \(\eta>0\), after absorbing finitely many exceptions. Dividing by the positive finite \(\widehat G(o,o)\) gives the same almost-sure bound with a new random prefactor for \(U\).
- In the regime \(W<W_c(d)\), [2, Theorem 7, Eq. (39)] directly bounds the square-root moment of the normalized finite Green ratio \(\sqrt{G_\Lambda(j_0,j)/G_\Lambda(j_0,j_0)}\) by \(C e^{-\kappa|j-j_0|}\) under the wired potential marginal for every box. These are exactly the finite principal Green matrices of the infinite potential field, since [2, Eq. (5)–(8)] identify its finite marginal. Fatou's lemma and the almost-sure entrywise limit give the bound for \(\sqrt{U_x}\); the same Markov/Borel–Cantelli argument yields exponential spatial decay. This covers every \(W>0\) in \(d=1\).
- In the regime \(W<W'_c(d)\), [2, Corollary 9, Eq. (43)] gives the exponential bound on one-quarter moments of the finite Green matrix under those same wired marginals. Fatou, Markov and Borel–Cantelli give exponential decay of \(\widehat G(o,x)\), and hence of \(U_x\). Because \(W_{\rm cr}=\max(W_c,W'_c)\), these two bounds cover all \(W<W_{\rm cr}\).

Thus (6),(7) and exponential localization hold in every constant-weight case of the theorem. We emphasize that the positive recurrent/square-summable field, not merely the almost-sure finiteness of each individual Green entry, is responsible for the exact spectral coefficient below.

### 2.2 Planar Gamma random weights

We recall [4,5], the joint \((W,U,\beta)\) weak limit of odd square tori with zero external potential pinning and iid Gamma\((a,1)\) edge weights. The projection to \((W,U)\) is the localized reversible mixing environment, with \(U_o=1\) and almost sure exponential decay of \(U\), established via the fractional moment estimate [4, Eq. (24)] and retained in [5, Section 2]. The projection to \((W,\beta)\) is stationary and finite-range dependent on local sets, by the conditional potential Laplace transform depending only on incident edge weights. Its exact conditional finite-dimensional laws are those of the original random-weight operator in (2). In particular \(H_D>0\) for every finite set \(D\), almost surely. The root field \(U\) in this construction is the one used in (4); no infinite-volume Green-ratio equality with a different mixing construction is required.

We verify the Gamma source and independence directly in this precise limiting law. On a finite torus, split the matrix into root and its complement:
\[
 H=\begin{pmatrix}2\beta_o&-w^{\mathsf T}\\-w&A\end{pmatrix},
 \quad w_x=W_{ox}{\bf1}_{x\sim o},\quad
 A=2\operatorname{diag}\beta_{\ne o}-P^W_{\ne o}.
\]
Conditional on \(W,\beta_{\ne o}\), the density in [3, Eq. (7)] with no external pinning has factor \(e^{-\beta_o}(\det H)^{-1/2}{\bf1}_{H>0}\) times constants independent of \(\beta_o\). By the Schur determinant and positivity criteria,
\[
     \gamma=\beta_o-\tfrac12 w^{\mathsf T}A^{-1}w>0,\qquad
     \det H=(\det A)\,2\gamma .
\]
Changing variables from \(\beta_o\) to \(\gamma\), whose derivative is one, the conditional density is therefore
\(\pi^{-1/2}\gamma^{-1/2}e^{-\gamma}{\bf1}_{\gamma>0}\).
It does not depend on \(W,\beta_{\ne o}\); hence \(\gamma\) is independent of them. The normalized Green-ratio field on the complement of the pin is \(A^{-1}w\) by the block inverse formula, and is independent of \(\gamma\) conditionally on the same data. In particular
\[
  U_{\ne o}=A^{-1}w,\qquad
  \gamma=\beta_o-\tfrac12\sum_{x\sim o}W_{ox}U_x .
 \tag{8}
\]
The latter is a continuous finite-coordinate function of exactly the arrays retained in the joint limit. The finite-dimensional independence identities for \(\gamma\) against bounded continuous cylinder tests in \(W,U,\beta_{\ne o}\) therefore pass to their weak limit. The gamma distribution is unchanged, and a monotone class extends independence to the entire countable arrays. The field equation (6), valid on every finite torus, is likewise a continuous finite-coordinate equality at each fixed site; the torus locally agrees with the lattice eventually, so it passes to the same joint weak limit. This supplies exactly (6), an almost surely exponentially decreasing \(U\), and independence of \(W,\beta_{\ne o},U\) from \(\gamma\). The conditional potential law and its stationarity were proved in [5] by the same finite-dimensional marginal argument; no independence between raw weights and raw potentials is assumed.

## 3. Operator domains, the pinned complement, and the Schur denominator

For completeness we handle the relevant infinite-volume operator domains. In the constant-weight case \(P^W\) is bounded on \(\ell^2\); the diagonal real multiplication \(2\beta\) is self-adjoint on its natural domain, with finitely supported vectors a core. Subtracting bounded symmetric \(P^W\) gives a self-adjoint operator on the same domain, with that core. Every finite principal matrix is positive definite, so the operator is nonnegative by closure. The same argument applies after removing \(o\).

In the Gamma-weight case the entries \(W_e\) and \(\beta_x\) have exponential upper tails. For \(W_e\) this is the iid Gamma law; for \(\beta_x\) it follows, for example, by averaging the conditional Laplace transform over the four iid Gamma incident weights to get \(\beta_x\sim\operatorname{Gamma}(2a+1/2,1)\), or by the full normalized-field factorization of Ding [6]. A union bound over lattice shells and Borel–Cantelli give almost surely
\[
      W_{xy}+\beta_x+\beta_y\le C_\omega\log(2+|x|_1+|y|_1)
                        \quad(x\sim y)
 \tag{9}
\]
with a finite random constant. We show essential self-adjointness on finitely supported sequences in this case as well. Let \(H_0\) be the formal symmetric operator (2) on that dense domain. If \(f\in\ell^2\) satisfies \(H_0^* f=i f\) (or \(-i f\)), its adjoint equation is the formal finite-coordinate equation, by testing against coordinate vectors. Take a real cutoff \(0\le\chi_R\le1\), equal to one on the ball of radius \(R\), zero beyond radius \(2R\), with neighbor differences at most \(1/R\). Multiply the formal equation by \(\chi_R(x)^2\overline{f(x)}\), sum, and take imaginary parts. The diagonal potential contributes a real number. Pairing each unoriented edge's two terms, the absolute imaginary part of the hopping contribution is bounded by
\[
      \sum_{\{x,y\}} W_{xy}\,
         |\chi_R(x)^2-\chi_R(y)^2|\,|f(x)f(y)|
          \le C_\omega\frac{\log(2+R)}R\,\|f\|_2^2 ,
\]
for large \(R\), since nonzero differences occur near the cutoff region and degrees are bounded; use \(2|f(x)f(y)|\le|f(x)|^2+|f(y)|^2\). The left side of the equation has absolute imaginary part \(\sum_x\chi_R(x)^2 |f(x)|^2\), tending to \(\|f\|_2^2\). Thus \(f=0\). Both deficiency spaces vanish, proving essential self-adjointness. The same proof applies to the formal complement matrix, with the removed root simply omitted and no extra boundary terms. Positivity of finite principal matrices makes both closures nonnegative. These arguments also show the operators coincide with their Friedrichs extensions.

Write \(A\) for the nonnegative self-adjoint complement operator on \(\ell^2(\mathbb Z^d\setminus\{o\})\), and \(u=U_{\ne o}\). Pointwise (6) gives the formal equality \(Au=w\), where \(w\) has finite support on neighbors of \(o\). We justify its domain meaning. In the Gamma case \(U_x\) decreases exponentially and coefficients satisfy (9), so approximating \(u\) by its finite support restrictions yields convergence both in \(\ell^2\) and of their images under the formal \(A\) to \(w\): the interior agrees with the pointwise equation, and the boundary terms have \(\ell^2\) norm tending to zero by the exponential bound and coefficient logarithmic growth. Explicitly the omitted tail of the formal image and the terms that cross the truncation boundary are bounded, after the degree bound and Cauchy–Schwarz, by a fixed multiple of the square root of
\(\sum_{|x|_1\ge R-1}\log^2(3+|x|_1)|U_x|^2\), which tends to zero. Thus \(u\in\operatorname{Dom}(A)\) and \(Au=w\) by closedness.

For constant weights the hopping term is bounded and \(u\in\ell^2\) by exponential decay. The pointwise relation gives \(2\beta u=w+P^W_{\ne o}u\in\ell^2\). Hence \(u\) is directly in the diagonal multiplication domain that is the domain of \(A\), with \(Au=w\). No bound on individual \(\beta_x\) is needed here.

Next \(A\) has zero kernel. For a real or complex finitely supported vector \(g\) on the complement extend it to \(g_o=0\) on the lattice. Using the off-root equations in (6), expand the quadratic form to obtain the ground-state identity
\[
 \langle g,Ag\rangle
    =\sum_{\{x,y\}}W_{xy}U_xU_y
            \left|\frac{g_x}{U_x}-\frac{g_y}{U_y}\right|^2 ,
 \tag{10}
\]
where the sum includes the edges incident to the pin, and counts each unoriented edge once. Indeed expanding the square gives diagonal coefficient \(\sum_{y\sim x}W_{xy}U_y/U_x=2\beta_x\) for every off-root vertex and the correct off-diagonal symmetric hopping contribution. The root has \(g_o=0\), so its own source term causes no discrepancy. If \(g\in\ker A\), approximate it in the form norm by finitely supported complement vectors: the compact sequence domain is a core for the operator and hence a form core for its nonnegative Friedrichs extension. Their form energies tend to zero, so for every fixed edge the corresponding nonnegative squared difference in (10) tends to zero. Their coordinates converge to those of \(g\) in \(\ell^2\), hence pointwise. All \(W,U\) are positive. It follows that \(g_x/U_x=g_y/U_y\) across all edges with \(g_o=0\); connectedness forces \(g=0\). This proves the zero-kernel assertion.

This also resolves measurability and independence of \(u\) in the constant-weight case. Since \(Au=w\) and \(\ker A=\{0\}\), spectral calculus gives
\[
          (A+\varepsilon)^{-1}w
                  =A(A+\varepsilon)^{-1}u\longrightarrow u
                         \quad\text{in }\ell^2,\quad\varepsilon\downarrow0.
 \tag{11}
\]
Every vector on the left is a measurable function of \(W,\beta_{\ne o}\), for example by finite-box resolvent approximation from the form core or by the standard measurable-resolvent construction for self-adjoint operators with a fixed countable core. Thus \(u\) is such a function also; the independence of the off-root potential from \(\gamma\) in (7) implies its joint independence with \(u,A,w\). In the Gamma case this independence was already obtained in (8).

Finally the full operator splits as
\[
   \mathcal H=\begin{pmatrix}2\beta_o&-w^{\mathsf T}\\-w&A\end{pmatrix}
 \quad\text{on }\mathbb C\oplus\operatorname{Dom}(A).
 \tag{12}
\]
The off-block coupling \(w\) is a finite vector (hence bounded), so the self-adjoint block operator agrees with the closure of the original compact-support operator. For \(\varepsilon>0\), both \(\mathcal H+\varepsilon\) and \(A+\varepsilon\) are strictly positive and invertible. Solving its two block equations for the root column, the Schur formula gives
\[
 \begin{aligned}
 G_\varepsilon(o,o)
    &:=\langle\delta_o,(\mathcal H+\varepsilon)^{-1}\delta_o\rangle\\
    &=\big[2\beta_o+\varepsilon
                      -\langle w,(A+\varepsilon)^{-1}w\rangle\big]^{-1}.
 \end{aligned} \tag{13}
\]
Equation (6) at \(o\) gives \(2\beta_o-\langle w,u\rangle=2\gamma\). Since \(Au=w\), subtracting the relation
\((A+\varepsilon)^{-1}w=u-\varepsilon(A+\varepsilon)^{-1}u\)
from \(u\), we obtain the exact denominator identity
\[
 \begin{aligned}
 G_\varepsilon(o,o)&=\frac1{2\gamma+r_\varepsilon},\\
 r_\varepsilon
   &=\varepsilon\big[1+\langle u,A(A+\varepsilon)^{-1}u\rangle\big].
 \end{aligned} \tag{14}
\]
The passage of \(A\) across the inner product is justified by \(u\in\operatorname{Dom}(A)\) and boundedness of \(A(A+\varepsilon)^{-1}\). The latter is a nonnegative contraction. By the spectral theorem and the zero kernel established with (10),
\[
         1\le r_\varepsilon/\varepsilon
              \le 1+\|u\|_2^2=S_2,\qquad
         \lim_{\varepsilon\downarrow0}r_\varepsilon/\varepsilon=S_2 .
 \tag{15}
\]
The limit is finite and strictly positive almost surely, and \(r_\varepsilon\) is independent of \(\gamma\) by the preceding independence and measurability. This is the central mechanism: a first-order *positive-parameter resolvent* denominator for the root. In particular we have not differentiated an uncontrolled zero-energy inverse on the entire lattice. The derivative in (15) follows from bounded spectral calculus applied to the square-summable off-root column.

## 4. Averaged positive resolvent and exact coefficient

For a scalar \(r>0\) and an independent \(\gamma\sim\operatorname{Gamma}(1/2,1)\), its exact Laplace-resolvent integral obeys
\[
 \begin{aligned}
  \mathcal F(r)&=\mathbb E_\gamma(2\gamma+r)^{-1}
       =\frac1{\sqrt\pi}\int_0^\infty
                   \frac{x^{-1/2}e^{-x}}{2x+r}\,dx\\
    &=\frac1{\sqrt{2\pi r}}\int_0^\infty
              \frac{y^{-1/2}}{1+y}\,e^{-r y/2}\,dy .
 \end{aligned} \tag{16}
\]
The change is \(x=r y/2\). The last integrand excluding its exponential is integrable with integral \(\pi\). Therefore
\[
     \sqrt r\,\mathcal F(r)\longrightarrow\sqrt{\pi/2}
            \quad(r\downarrow0),\qquad
     \mathcal F(r)\le\sqrt{\pi/2}\,r^{-1/2}\quad(r>0).
 \tag{17}
\]

Condition on all data determining \(r_\varepsilon\) in (14). Its independence from \(\gamma\) gives
\(\mathbb E G_\varepsilon(o,o)=\mathbb E\mathcal F(r_\varepsilon)\).
By (15), \(r_\varepsilon\to0\) almost surely and
\[
       \sqrt\varepsilon\,\mathcal F(r_\varepsilon)
         =\sqrt{\varepsilon/r_\varepsilon}\,
                  \sqrt{r_\varepsilon}\mathcal F(r_\varepsilon)
        \longrightarrow \sqrt{\pi/2}\,S_2^{-1/2}.
\]
Using \(r_\varepsilon\ge\varepsilon\) and (17), the left integrand is bounded above by the nonrandom constant \(\sqrt{\pi/2}\). Thus dominated convergence establishes
\[
   \mathbb E G_\varepsilon(o,o)
          \sim C_*\,\varepsilon^{-1/2},\qquad
   C_*=\sqrt{\pi/2}\ \mathbb E(S_2^{-1/2}) .
 \tag{18}
\]
Because \(1\le S_2<\infty\) almost surely, its inverse square root is in \((0,1]\) almost surely, so the coefficient is strictly positive. There is no need for any moment assumption on \(S_2\) itself. Localization is used to make \(S_2\) finite almost surely, not to justify uniform averaged Green function estimates at positive energy.

## 5. Stieltjes Tauberian conclusion (self-contained)

Let \(\nu\) denote the averaged probability spectral measure of \(\mathcal H\) at \(o\), supported on \([0,\infty)\) by nonnegativity. Then by the spectral theorem
\[
     \int_0^\infty (\lambda+\varepsilon)^{-1}\nu(d\lambda)
            =\mathbb E G_\varepsilon(o,o)
            \sim C_*\,\varepsilon^{-1/2}. \tag{19}
\]
We supply an elementary Stieltjes scaling argument to avoid relying only on a one-sided transform estimate. For \(\varepsilon\downarrow0\), define locally finite measures
\(\lambda_\varepsilon(A)=\varepsilon^{-1/2}\nu(\varepsilon A)\) on \([0,\infty)\); these are nonnegative but need not have bounded total mass. For every fixed \(s>0\),
\[
     \int_0^\infty (s+x)^{-1}\lambda_\varepsilon(dx)
       =\sqrt\varepsilon\,\mathbb E G_{s\varepsilon}(o,o)
       \longrightarrow C_*s^{-1/2}.
 \tag{20}
\]
Their masses on each compact interval are bounded by a constant times the transform at \(s=1\). Hence along every sequence \(\varepsilon\downarrow0\) there are subsequential vague limits on \([0,\infty)\) by compactness on successive finite intervals. For every \(s>0\) the tail of the transform is uniformly negligible in the limsup: if \(R\ge s\) and \(x>R\), then \((s+x)^{-1}\le 2(R+x)^{-1}\), so
\[
 \limsup_{\varepsilon\downarrow0}
      \int_{x>R}\frac{\lambda_\varepsilon(dx)}{s+x}
       \le 2 C_* R^{-1/2}\longrightarrow0.
\]
Together with local convergence and continuous cutoffs this gives that every subsequential limit has transform \(C_*s^{-1/2}\) for every \(s>0\). The same tail estimates apply to the limit by nonnegative approximation. The candidate measure with density \((C_*/\pi)x^{-1/2}\) on \(x>0\), zero atom at zero, has exactly that transform, since
\(\int_0^\infty x^{-1/2}(s+x)^{-1}dx=\pi s^{-1/2}\).

For uniqueness of such a transform, take any two measures with finite transform at \(s=1\) and equal transforms at all \(s>0\). Multiply each by \((1+x)^{-1}\) to obtain a finite measure, then push forward under \(y=(1+x)^{-1}\in(0,1]\). Its integral against \((1+(s-1)y)^{-1}\) is the original Stieltjes transform. Expanding into a convergent geometric series for \(|s-1|<1\), equality as a function of \(s\) gives equality of all polynomial moments of these finite measures on \([0,1]\). Moment uniqueness there by polynomial approximation gives equality of the pushed-forward finite measures, hence of the original measures. This proves uniqueness of the candidate. All subsequential limits thus agree. Since that limit has no atoms at the endpoints of the compact interval \([0,1]\), it follows that
\[
       \lim_{\varepsilon\downarrow0}\varepsilon^{-1/2}\nu([0,\varepsilon])
             =\int_0^1\frac{C_*}{\pi}x^{-1/2}dx
             =\frac{2C_*}{\pi}.
 \tag{21}
\]
The use of the interval including zero is justified by vague convergence on \([0,\infty)\) with the relative topology, compactness of \([0,1]\), and the atomless limit at both endpoints. The resulting limit also excludes any atom at zero in the original measure. Substituting (18) gives exactly the coefficient in (4). The normalization relation \(H_\beta=\mathcal H/W\) yields (5). This proves the claimed exact square-root law.

## 6. IDS definition and finite-box interpretation

In the constant-weight model [2, Eq. (12)] already identifies the deterministic IDS as the limiting expected finite-box eigenvalue distribution. We verify that (3) is the same IDS and provide the same conclusion for the random weights of case 3. The stationary joint law of \((W,\beta)\) is ergodic under lattice translations. In the constant case this follows from the finite-range dependence of the potential Laplace law (as stated in [2]); in the Gamma case disjoint nonadjacent vertex sets and their incident weight arrays are independent by the same local Laplace structure and iid edge weights, as detailed in [5, Section 2]. Thus finite-cylinder observations at widely separated translations are independent, implying translation ergodicity by bounded cylinder approximation.

For definiteness let \(\Lambda_L=[-L,L]^d\cap\mathbb Z^d\) and let \(\mathcal H_{\Lambda_L}\) be its principal submatrix. It is nonnegative. For any fixed \(s>0\), inverse diagonal entries are characterized by the variational expression
\[
 \langle\delta_x,(\mathcal H+s)^{-1}\delta_x\rangle
   =\sup_{f\ {\rm finite}}
      \{2\operatorname{Re} f(x)-\langle f,(\mathcal H+s)f\rangle\},
 \tag{22}
\]
and the corresponding expression restricted to finite support in \(\Lambda\) gives \((\mathcal H_\Lambda+s)^{-1}(x,x)\). This follows by completing the square in the nonnegative form of \(\mathcal H+s\) and using the compact-support form core established in Section 3. All these diagonals lie in \([0,1/s]\). As a box around \(x\) increases to the lattice, the restricted supremum increases to (22). For \(x\) farther than \(m\) from the boundary of \(\Lambda_L\), the diagonal for \(\Lambda_L\) is therefore between the diagonal of the radius-\(m\) box around \(x\) and the infinite diagonal. Apply the ergodic theorem to the two bounding stationary bounded random fields, first for each fixed \(m,s\). The removed boundary fraction tends to zero as \(L\to\infty\). Then let \(m\to\infty\); monotone and bounded convergence for the increasing local boxes gives the expected infinite diagonal. Taking a countable intersection for rational \(s>0\) yields almost-sure convergence
\[
 \frac1{|\Lambda_L|}\operatorname{Tr}(\mathcal H_{\Lambda_L}+s)^{-1}
       \longrightarrow
       \mathbb E\langle\delta_o,(\mathcal H+s)^{-1}\delta_o\rangle .
 \tag{23}
\]
The empirical eigenvalue probability measures are tight because their first moment is \(2|\Lambda_L|^{-1}\sum_{x\in\Lambda_L}\beta_x\), converging almost surely to the finite mean \(2\mathbb E\beta_o\) by the ergodic theorem. The mean is finite in both constant-weight and Gamma models by their explicit one-coordinate Laplace transforms. Every weak subsequential limit must have the same Stieltjes transform as the averaged spectral probability in (3) for rational positive \(s\) by (23), hence for all positive \(s\) by continuity, and equals it by the uniqueness argument of Section 5. Consequently the empirical finite-box spectral measures converge almost surely, and by bounded convergence their weak expectations converge as well. In the constant-weight convention of [2], the alternative Dirichlet matrix adds a diagonal term supported in the boundary layer; the rank of this difference is \(O(L^{d-1})\), so the min-max rank bound on eigenvalue counting functions gives the same limiting IDS. Rescaling by \(W\) commutes with that limit. This proves that the measure in (3),(21) is precisely the IDS claimed, rather than merely an averaged Green-function quantity.

## 7. An extended criterion throughout recurrence

The exact mechanism has an additional consequence even if no spatial decay theorem is available. We state it for constant \(W>0\) on \(\mathbb Z^d\), whenever the corresponding VRJP is recurrent (no extra localization assumption).

**Recurrent criterion.** With \(U_x=\widehat G(o,x)/\widehat G(o,o)\) and \(S_2=\sum_x U_x^2\in[1,\infty]\), assign \(S_2^{-1/2}=0\) if \(S_2=\infty\). Then
\[
 \lim_{E\downarrow0}\frac{N(E,H_\beta)}{\sqrt E}
     =\sqrt{\frac{2W}{\pi}}\,
                       \mathbb E(S_2^{-1/2}).
 \tag{24}
\]
In this stationary model the event \(S_2<\infty\) has probability zero or one. Thus the coefficient is strictly positive exactly when the normalized Green column is square-summable almost surely. In a recurrent regime with a nonsquare-summable column the conclusion is \(N(E,H_\beta)=o(\sqrt E)\), not a positive square-root asymptotic. We do not specify any additional values of \(W\) in dimension \(d\ge3\) for which recurrence or square-summability holds.

Here is the proof, avoiding any operator-domain assumption on the possibly nonsquare-summable column \(U\). As in §2, recurrence gives finite positive \(\widehat G(x,y)\), the independent Gamma source (7), and the normalized field \(U_x\). Because \(W\) is constant, the nonnegative whole and off-root operators \(\mathcal H,A\) are self-adjoint with compact-support cores by the constant-weight domain proof in §3. Let \(w_x=W_{ox}{\bf1}_{x\sim o}\) on the off-root sites. Write
\[
 b_\varepsilon=\langle w,(A+\varepsilon)^{-1}w\rangle,\qquad
 u_\varepsilon=(A+\varepsilon)^{-1}w ,\qquad\varepsilon>0.
\]

We first justify the needed positivity and limiting Green identifications. On any finite induced set of sites, including sets not containing the root, the matrix \(\mathcal H_\Lambda+\varepsilon\) has positive diagonal \(B=2\operatorname{diag}\beta+\varepsilon I\) and off-diagonal part \(-P^W_\Lambda\). Positive definiteness implies the largest eigenvalue of the symmetric nonnegative matrix \(K=B^{-1/2}P^W_\Lambda B^{-1/2}\) is less than one. Its spectral radius is that eigenvalue, by the elementary Perron–Frobenius bound for nonnegative symmetric matrices (or the variational inequality obtained by replacing a vector by its coordinatewise absolute value). Thus the inverse is \(B^{-1/2}\sum_{k\ge0}K^k B^{-1/2}\), entrywise nonnegative. It increases entrywise when the finite set increases, by the path expansion in this series: each path within a smaller set has exactly the same coefficient in the larger matrix. It also increases entrywise when \(\varepsilon\) decreases, by the same path expansion or the finite resolvent identity.

For any fixed \(\varepsilon>0\), finite-domain resolvents converge entrywise to the actual infinite resolvent. For diagonal matrix entries this follows from (22) and the compact-support form core. To obtain the off-diagonal entries apply the same quadratic-form supremum with \(\delta_x+\delta_y\) and \(\delta_x-\delta_y\) in place of \(\delta_x\), and polarize. The argument applies both to the full operator and to \(A\) with boxes omitting the root. In particular both resolvents preserve positivity: each matrix entry is the limit of nonnegative finite entries, and finite nonnegative vectors approximate any nonnegative \(\ell^2\) vector. The established entrywise monotonicity or the positive resolvent identity now also holds for the infinite operators. In the full case, for \(\varepsilon\downarrow0\) the supremum over \(\varepsilon>0\) of the supremum over finite boxes can be taken in either order because all entries are nonnegative and monotone in both limits. Each finite positive definite matrix has inverse limit at \(\varepsilon=0\), so the result is exactly \(\widehat G(x,y)\), the finite-box zero-energy inverse limit of [1]. This proves
\[
       G_\varepsilon(x,y)\uparrow\widehat G(x,y)
                                      \quad(\varepsilon\downarrow0).
 \tag{25}
\]
No assertion here relies on \(\widehat G\) acting as a bounded global operator.

The positive block formula (13) is still valid because it uses only the nonnegative self-adjoint resolvents at \(\varepsilon>0\). It gives \(b_\varepsilon<2\beta_o+\varepsilon\). By spectral monotonicity \(b_\varepsilon\uparrow b_0\le 2\beta_o\) as \(\varepsilon\downarrow0\), which is therefore finite. From (13), (25), and \(\widehat G(o,o)=1/(2\gamma)\in(0,\infty)\), its limit is exactly
\(2\beta_o-b_0=2\gamma>0\).
Thus the exact denominator again is
\[
 G_\varepsilon(o,o)=\frac1{2\gamma+r_\varepsilon},\qquad
 r_\varepsilon=\varepsilon+b_0-b_\varepsilon\ge\varepsilon.
 \tag{26}
\]
The variable \(r_\varepsilon\) is a function only of the off-root potential and fixed couplings, so is independent of \(\gamma\) by the actual recurrent independence statement [2, Proposition 22]. Notice that the possible failure \(U\notin\ell^2\) is immaterial to this independence.

The off-root block row of the same resolvent equation gives for every \(x\ne o\)
\[
 u_\varepsilon(x)
    =\frac{G_\varepsilon(x,o)}{G_\varepsilon(o,o)}
       \longrightarrow \frac{\widehat G(x,o)}{\widehat G(o,o)}=U_x .
 \tag{27}
\]
In fact \(u_\varepsilon(x)\) is nonnegative and increases as \(\varepsilon\downarrow0\): \(w\) is nonnegative and for \(0<\varepsilon<\varepsilon'\) the resolvent identity
\((A+\varepsilon)^{-1}-(A+\varepsilon')^{-1}=(\varepsilon'-\varepsilon)(A+\varepsilon)^{-1}(A+\varepsilon')^{-1}\)
is positivity preserving, as just proved for each resolvent. Thus (27) allows monotone convergence of the sum of squared coordinates, even if infinite.

Let \(\sigma_w\) be the finite positive spectral measure of \(A\) in \(w\). Finiteness of \(b_0\) means \(\int_{\lambda>0}\lambda^{-1}\sigma_w(d\lambda)<\infty\) and no mass at zero. Monotone convergence by the spectral theorem gives
\[
 \frac{b_0-b_\varepsilon}{\varepsilon}
   =\int_{\lambda>0}\frac{\sigma_w(d\lambda)}{\lambda(\lambda+\varepsilon)}
       \uparrow \int_{\lambda>0}\lambda^{-2}\sigma_w(d\lambda)
       =\lim_{\varepsilon\downarrow0}\|u_\varepsilon\|_2^2
       =\sum_{x\ne o}U_x^2 .
 \tag{28}
\]
The middle equality uses the spectral integrand \((\lambda+\varepsilon)^{-2}\) for the squared norm, and the last equality uses pointwise monotonicity from (27). All equalities allow \(+\infty\). Equations (26),(28) give \(r_\varepsilon/\varepsilon\uparrow S_2\) even without localized \(U\). If \(S_2\) is finite this reduces to (15); if infinite, the inverse ratio square root tends to zero. Also \(r_\varepsilon\downarrow0\), from the finiteness and monotone limit of \(b_\varepsilon\) (or directly (25)). The Gamma integral and uniform \(\sqrt\varepsilon\mathcal F(r_\varepsilon)\le\sqrt{\pi/2}\) bound from (16),(17) hold unchanged. Dominated convergence proves (18) as a limit of \(\sqrt\varepsilon\,\mathbb E G_\varepsilon\) with the coefficient \(C_*=\sqrt{\pi/2}\mathbb E S_2^{-1/2}\), now allowing zero. If positive, the Stieltjes argument in §5 gives (24). If zero, the spectral inequality
\(\nu([0,E])\le2 E\,\mathbb E G_E(o,o)\), since \((\lambda+E)^{-1}\ge(2E)^{-1}\) on \([0,E]\), gives \(\nu([0,E])=o(\sqrt E)\) directly. Scaling the operator by \(1/W\) proves (24) in both cases.

Finally the square-summability event does not depend on the pin in a fixed recurrent realization. For neighboring \(x,y\), the finite-term limiting Green equation
\[
 2\beta_y\widehat G(y,z)-\sum_{j\sim y}W\,\widehat G(j,z)
                     ={\bf1}_{\{y=z\}}
\]
and positivity imply
\(\widehat G(y,z)\ge (W/(2\beta_y))\widehat G(x,z)\)
for every \(z\). Interchanging \(x,y\) gives an opposite bound with another positive finite factor, uniformly in \(z\). Iterating along a finite path shows that the unnormalized Green columns at any two sites have comparable pointwise values with finite positive realization-dependent constants. Their normalizing diagonal entries are finite and positive; thus square-summability for one column is exactly square-summability for any other. The potential field law is stationary ergodic, so this translation-invariant event has probability zero or one. Therefore \(\mathbb E S_2^{-1/2}>0\) exactly in its almost-surely square-summable case, proving the criterion.

## 8. Scope of the advance

The historical IDS conjecture and its earlier logarithmic-loss bounds are [1,2]; they are explicitly credited. The Gamma-source independence for the recurrent constant-weight field is also already proved and stated in [2, Proposition 22]. Wang–Zeng's 2026 result [3] supplies the needed all-\(W\) spatial localization in two dimensions, not an IDS theorem. The novel step here is the resolvent Schur asymptotic (14)–(18) with derivative equal to the total square-normalized Green column, followed by the exact Stieltjes inversion. It removes the log loss where the recurrent localized field is square summable and gives a strictly positive coefficient. The random-weight planar result [4,5] supplies exactly those same properties without requiring constant couplings. The elementary operator-domain and finite-box arguments specify the unnormalized operator and the order of limits.

No claim is made for all constant weights in dimensions \(d\ge3\), for the critical endpoint \(W_{\rm cr}\) of the older localization bounds beyond separately established localization, or for the spectral type of the localized operator at arbitrary energies. We do not equate the coefficient with that of the stationary normalized adjacency IDS from our separate companion: these are distinct operators, and here the expression involves \(\sum U_x^2\), not the root stationary mass of the discrete jump chain. In particular no unproved assertion of exponential localization at all energies is needed.

## References

[1] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the Vertex Reinforced Jump Process on infinite graphs*, J. Amer. Math. Soc. 32 (2019), 311–349, arXiv:1507.07944. https://arxiv.org/abs/1507.07944 . Infinite potential and Green function; conjectural non-Lifshitz/square-root behavior discussed by [2].

[2] M. Disertori, V. Rapenne, C. Rojas-Molina and X. Zeng, *Phase transition in the integrated density of states of the Anderson model arising from a supersymmetric sigma model*, J. Spectr. Theory 15 (2025), 487–531. https://ems.press/journals/jst/articles/14298632 ; https://arxiv.org/pdf/2211.10268v4 . Theorems 1,3 and Eq. (21), printed p.9, give the prior logarithmic-loss square-root bounds and explicitly discuss the conjecture; Eq. (10) specifies normalization, Theorem 7 and Corollary 9 are the localized Green estimates, Proposition 22 is the exact Gamma source and independence in recurrence.

[3] J. Wang and X. Zeng, *Exponential decay of fractional moments in the \(\mathbb H^{2|2}\) model on \(\mathbb Z^2\)*, arXiv:2610.10982v2. https://arxiv.org/pdf/2610.10982v2 . Theorem 1 and Eqs. (3)–(6) for all positive constant weights on \(\mathbb Z^2\); potential density Eqs. (7),(8).

[4] B. Stone, *Planar linearly edge-reinforced random walk: all weights, finite-mean localization, positive recurrence and sharp return exponent*, January 1, 2027. https://github.com/blakestone-x/math/blob/5a2c00a995aaf02aa673d6e432e37976072268de/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/paper.md . Random-weight localized field and the infinite joint construction.

[5] B. Stone, *Logarithmic growth of the entire planar edge-reinforced random walk range at every initial weight*, January 1, 2027. https://github.com/blakestone-x/math/blob/8224acf4765c3d1ae4c98cab62dc313d0bde2cb1/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/ExactLogarithmicRange-AroundOriginBallSandwich/paper.md . Section 2 retains the joint positive potential in the random-weight localization limit.

[6] Q. (Devon) Ding, *Aspects of Local Time Processes with Applications*, Berkeley PhD dissertation, UCB/EECS-2026-169, 2026, https://www2.eecs.berkeley.edu/Pubs/TechRpts/2026/EECS-2026-169.pdf . Lemmas 4.4.6–4.4.8, annealed Gamma potential law for Gamma couplings, used here only for marginal upper-tail/first-moment information (also obtains directly from the potential Laplace transform).
