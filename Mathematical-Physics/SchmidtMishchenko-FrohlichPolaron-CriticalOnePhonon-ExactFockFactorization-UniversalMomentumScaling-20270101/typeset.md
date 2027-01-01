# The critical Fröhlich polaron's escaping phonon: exact Fock-factorization and universal momentum scaling

Blake Stone — 1 January 2027

## 1. Statement

In dimension \(d=3\) or 4, consider the uncut Coulomb-normalized optical Fröhlich fibers in the positive-component gauge:
\[
 H(P)=\tfrac12|P-P_f|^2+N-\Phi(g),\qquad
 g(k)^2=\frac{\alpha\Gamma((d-1)/2)}{2\pi^{(d+1)/2}}|k|^{-(d-1)},\quad \alpha>0.
\]
Let \(E(p)=\inf\sigma H(P)\), \(p=|P|\), \(E_*=E(0)+1\), and let \(P_c<\infty\) be the individual threshold. Fix a unit vector e, put \(P=pe\), \(P_*=P_ce\), and approach \(P_c\) from below, with \(\psi_p\) the normalized strictly positive subcritical ground state. Write \(\psi_0\) for the zero-momentum ground state and
\[
 h(q)=E(|q|)-E(0),\qquad \epsilon=\epsilon_p=E_*-E(p)>0,\qquad
 A_p=\langle\psi_0,\psi_p\rangle.
\]
The dimension-comparison, renewal, critical-fiber and evaporation results [1–4] give finite \(P_c\), \(h\) analytic and strictly positive at nonzero low momenta, absence of an endpoint ground state, and the single-phonon number law. In particular the constant \(c=\lim_{q\to0}h(q)/|q|^2\) exists in \((0,1/2]\) by analyticity at zero and concavity of \(E(\sqrt z)\) (its slope is at least its positive chord on \(0<z\le1\)). Fix any sufficiently small constant \(\delta_0>0\) such that \(|P_*|>4\delta_0\) and the low-momentum ground eigenvalue is isolated throughout \(|q|<2\delta_0\) with a uniform gap from the rest of the spectrum. Define the normalized one-phonon wavepacket
\[
 f_p(k)=J_p^{-1/2}
       \frac{g(k)\,1_{\{|P-k|<\delta_0\}}}{\epsilon_p+h(P-k)},\qquad
 J_p=\int_{|q|<\delta_0}\frac{g(P-q)^2}{(\epsilon_p+h(q))^2}\,dq .       \tag{1}
\]

**Theorem.** For every fixed positive coupling, in \(d=3,4\) the following hold as \(p\uparrow P_c\).

1. There is an exact strong Fock-space asymptotic factorization
\[
 \boxed{\ \|\psi_p-a^\dagger(f_p)\psi_0\|\longrightarrow0.\ }           \tag{2}
\]
This is a convergence to a moving wavepacket, not to an endpoint ground vector. The norm of the second vector tends to one.

2. The dressed-state overlap has a precise asymptotic:
\[
 \begin{array}{ll}
 d=3: &\displaystyle
 \frac{A_p^2}{\sqrt{\epsilon_p}}\longrightarrow
             \frac{c^{3/2}}{\pi^2g(P_*)^2},\\[0.55em]
 d=4: &\displaystyle
 A_p^2\log(1/\epsilon_p)\longrightarrow
             \frac{c^2}{\pi^2g(P_*)^2}.
 \end{array}                                                         \tag{3}
\]
This is the overlap with the fully interacting zero-momentum dressed ground state, **not** the overlap with the Fock vacuum.

3. Under the momentum number probability of \(\psi_p\), select the phonon \(K_p\) nearest to P; if the state contains no phonons use an arbitrary fixed default \(K_p=P\). Ties on nonempty sectors are a Lebesgue-null event. Put \(Q_p=P-K_p\). Then in dimension 3,
\[
 \frac{Q_p}{\sqrt{\epsilon_p}}\ \overset{\rm TV}{\longrightarrow}\
 \text{the probability density }
 \frac{c^{3/2}}{\pi^2(1+c|u|^2)^2}\,du\quad(u\in\mathbb R^3).
                                                                        \tag{4}
\]
In dimension 4 use \(T_p=\log(1/|Q_p|)/\log(1/\epsilon_p)\) and \(U_p=Q_p/|Q_p|\) whenever \(Q_p\ne0\); at zero choose any fixed pair. Their joint law converges in total variation to the product
\[
 \boxed{\ \operatorname{Unif}[0,1/2]\otimes
              \operatorname{Unif}(S^3).\ }                             \tag{5}
\]
Thus in four dimensions there is no single comparable power scale for the radial recoil: its logarithmic exponent distributes uniformly across the whole interval from zero to one half.

The scope is all-coupling normalized continuum optical Fröhlich models in d=3 and 4. No claim about a rate of gap closing in terms of \(P_c-p\) is made; \(\epsilon_p\) is the actual spectral gap. The results are consistent with the known qualitative extra-phonon channel near threshold, described, for example, in the diagrammatic Monte Carlo survey [5, §3.4] and Schmidt's exact recent threshold-channel construction [6, §3]. Those are credited; the assertions here are the norm factorization with specified wavepacket, constants, and total-variation laws for the fully interacting ground state.

## 2. The local single-phonon projection

The sign-gauged exact uncut pull-through formula is established in [3, §3]:
\[
 a(P-q)\psi_p
   =g(P-q)(H(q)+1-E(p))^{-1}\psi_p.                         \tag{6}
\]
The free form bound gives \(\sup_{p<P_c}\langle N\rangle_{\psi_p}<\infty\). On the fixed low-momentum ball in §1, write \(\eta_q\) for the normalized positive simple ground vector of \(H(q)\); \(\eta_0=\psi_0\). The isolated analytic projection yields \(\|\eta_q-\psi_0\|\le C|q|\), and the spectral gap to the complement is uniformly positive on the ball. This follows by choosing a sufficiently small ball and using the simple isolated analytic projection at zero from [2]. Thus the resolvent in (6) splits exactly as
\[
 (H(q)+1-E(p))^{-1}
 =\frac{|\eta_q\rangle\langle\eta_q|}{\epsilon_p+h(q)}
     +R_{p,q}^{\perp},\qquad
 \sup_{p<P_c,\,|q|<\delta_0}\|R_{p,q}^{\perp}\|<\infty .     \tag{7}
\]
Here the norm bound uses \(E(p)\le E_*\); the scalar denominator on the excited spectrum is at least the fixed gap above \(E(q)\). By the positivity gauge \(A_p>0\).

The leading approximation to (6) is the vector-valued function
\[
 b_p(q)=\frac{A_p g(P-q)}{\epsilon_p+h(q)}\psi_0.             \tag{8}
\]
For \(0<\delta\le\delta_0\), uniformly for p sufficiently close to \(P_c\),
\[
 \boxed{\ \|a(P-\cdot)\psi_p-b_p(\cdot)\|_{L^2(B_\delta;{\cal F})}
          \le C\delta^{(d-2)/2}.\ }                         \tag{9}
\]
To prove it use (6),(7) and
\[
 \|\eta_q\langle\eta_q,\psi_p\rangle-\psi_0 A_p\|
 \le \|\eta_q-\psi_0\|\,|\langle\eta_q,\psi_p\rangle|
       +|\langle\eta_q-\psi_0,\psi_p\rangle|
 \le 2C|q|.
\]
The coupling g is uniformly bounded on the compact neighborhood of \(P_*\) involved here, and \(h(q)\ge c_0|q|^2\) on the fixed ball. Thus the squared error integral from the ground projection is bounded by \(C\int_0^\delta r^{d-3}dr=O(\delta^{d-2})\), even at zero gap. The complementary resolvent contributes \(O(\delta^d)\) to the squared norm. The triangle inequality gives (9). In particular no uniform estimate of the relative error obtained by dividing by \(A_p\) is used.

Write
\[
 J_{p,\delta}=\int_{|q|<\delta}
                   \frac{g(P-q)^2}{(\epsilon_p+h(q))^2}\,dq,\qquad
 C_{p,\delta}=\int_{|q|<\delta}\|a(P-q)\psi_p\|^2dq .
\]
Then \(\|b_p\|_{L^2(B_\delta)}=A_p\sqrt{J_{p,\delta}}\), and (9) gives
\[
 |\sqrt{C_{p,\delta}}-A_p\sqrt{J_{p,\delta}}|
      \le C\delta^{(d-2)/2}.                                \tag{10}
\]
The exact single-phonon count results [4, equations (1),(2)] imply
\[
 1\le\liminf_{p\uparrow P_c} C_{p,\delta}
 \le\limsup_{p\uparrow P_c} C_{p,\delta}
 \le1+C'\delta^d .                                         \tag{11}
\]
Indeed the count is the expectation of \(N_{B_\delta(P)}\). For sufficiently near p, \(B_{\delta/2}(P_*)\subset B_\delta(P)\subset B_{2\delta}(P_*)\). The probability of at least one in the inner ball tends to one, and for the outer ball the elementary inequality \(n\le1+n(n-1)\) for all nonnegative integers n and the uniform factorial bound give the upper estimate.

Using the uniform number bound for all these norms, square (10) and combine with (11) to get
\[
 \limsup_{p\uparrow P_c}|A_p^2J_{p,\delta}-1|
   \le C''(\delta^{(d-2)/2}+\delta^d).                       \tag{12}
\]
The small-ball error is independent of \(\epsilon_p\).

## 3. Exact divergent normalization

We evaluate \(J_{p,\delta}\) for each fixed sufficiently small positive \(\delta\), then use (12).

For \(d=3\), substitute \(q=\sqrt{\epsilon_p}\,u\):
\[
 \sqrt{\epsilon_p}\,J_{p,\delta}
 =\int_{\mathbb R^3}
 \frac{1_{\{|u|<\delta/\sqrt{\epsilon_p}\}}\,
             g(P-\sqrt{\epsilon_p}u)^2}
      {(1+h(\sqrt{\epsilon_p}u)/\epsilon_p)^2}\,du .
\]
The integrand is dominated by \(C(1+c_0|u|^2)^{-2}\in L^1(\mathbb R^3)\) and converges pointwise to \(g(P_*)^2(1+c|u|^2)^{-2}\). The radial integral is
\[
 \int_{\mathbb R^3}(1+c|u|^2)^{-2}du
 =4\pi c^{-3/2}\int_0^\infty t^2(1+t^2)^{-2}dt
 =\pi^2c^{-3/2}.
\]
Thus
\[
 \sqrt{\epsilon_p}\,J_{p,\delta}\longrightarrow
                   \pi^2c^{-3/2}g(P_*)^2.                  \tag{13}
\]

For \(d=4\) put \(L=\log(1/\epsilon_p)\to\infty\). On any fixed annulus \(\delta'\le|q|\le\delta\), \(0<\delta'<\delta\), the integral is bounded independently of p; after division by L it vanishes. On the inner ball, for any fixed small multiplicative error, by choosing \(\delta'\) sufficiently small and p sufficiently close to critical, \(g(P-q)^2\) is as close as desired to \(g(P_*)^2\), and \(h(q)/|q|^2\) is as close as desired to c. For \(a>0\) the exact radial integral is
\[
 \int_0^{\delta'}\frac{r^3}{(\epsilon+a r^2)^2}dr
 =\frac1{2a^2}\left[
  \log(1+a\delta'^2/\epsilon)
      +\frac{\epsilon}{\epsilon+a\delta'^2}-1\right].
\]
Divide by L, multiply by the area \(2\pi^2\) of the unit sphere \(S^3\), sandwich with the preceding multiplicative errors and send those errors to zero. This proves
\[
 \frac{J_{p,\delta}}{\log(1/\epsilon_p)}
     \longrightarrow \pi^2c^{-2}g(P_*)^2.                   \tag{14}
\]
The finite-radius outer annulus contributes only \(O_\delta(1)\); in particular no nonintegrable whole-space d=4 formula has been used.

Both constants in (13),(14) are strictly positive and independent of the fixed radius δ. Therefore (12), first along any sequence \(p\uparrow P_c\) at fixed δ and then with \(\delta\downarrow0\), proves (3) with no subsequence ambiguity. In particular with the prescribed radius \(\delta_0\) in (1),
\[
 A_p^2J_p\longrightarrow1,\qquad
 J_{p,\delta}/J_p\longrightarrow1\quad
                 (0<\delta\le\delta_0\text{ fixed}).         \tag{15}
\]
All logarithms use the fixed energy-one convention. Changing the constant scale inside the logarithm in d=4 would add only a bounded term, without affecting the limits.

## 4. Strong Fock-factorization

The unit function \(f_p\) in (1) is concentrated at \(P_*\): for every fixed neighborhood of \(P_*\), its squared norm outside that neighborhood tends to zero by (15) and \(P\to P_*\). Consequently \(f_p\rightharpoonup0\) in the one-particle \(L^2\) space. Indeed pair with any \(L^2\) test, first restrict to a small neighborhood of \(P_*\) whose test norm is arbitrarily small by absolute continuity of its squared integral, and use the vanishing outer mass on its complement.

The map \(f\mapsto a(f)\psi_0\) is conjugate-linear Hilbert–Schmidt into Fock space: by Parseval the squared Hilbert–Schmidt norm is \(\int\|a(k)\psi_0\|^2 dk=\langle N\rangle_{\psi_0}<\infty\) (or use its linear version on the conjugate Hilbert space). Its compactness and the weak convergence just proved give \(\|a(f_p)\psi_0\|\to0\). The canonical commutation relation on the number form domain then yields
\[
 \|a^\dagger(f_p)\psi_0\|^2
 =1+\|a(f_p)\psi_0\|^2\longrightarrow1.                    \tag{16}
\]
Thus the trial vector to be compared is normalized asymptotically, even though it creates a phonon on an interacting cloud.

For any \(0<\delta\le\delta_0\), use the adjoint pairing of creation and the annihilator field:
\[
 \langle a^\dagger(f_p)\psi_0,\psi_p\rangle
    =\int \overline{f_p(k)}\langle\psi_0,a(k)\psi_p\rangle dk .
\]
Restrict to \(|P-k|<\delta\); the leading term (8) contributes exactly
\[
 \frac{A_p J_{p,\delta}}{\sqrt{J_p}}\longrightarrow1
\]
by (15) and positivity of \(A_p\). The error on that ball is bounded, by Cauchy–Schwarz and \(\|f_p\|=1\), by \(C\delta^{(d-2)/2}\) from (9). The omitted region contributes at most
\(\|1_{\{|P-k|\ge\delta\}}f_p\|_2\|a(\cdot)\psi_p\|_{L^2}\to0\)
by (15) and the uniform number expectation. First take \(p\uparrow P_c\) then \(\delta\downarrow0\). The pairing tends to 1. Because \(\|\psi_p\|=1\), (16) now proves the exact Hilbert norm factorization (2).

This proof does not require an a priori factorization of the cloud, or a near-threshold effective single-channel Hamiltonian. It is an exact consequence of the interacting pull-through projection, the evaporation number law and the divergent normalization.

## 5. Comparison of the selected momentum law to the wavepacket law

Define the phonon momentum probability by the usual Fock number distribution: m-sector vectors have density squared with respect to the symmetric m-fold Lebesgue measure, with m chosen with probability equal to the sector norm squared. These define a probability on finite configurations. Lexicographic selection resolves ties measurably, which are in any case null in each nonempty sector. The empty sector default and the measure-zero event \(Q_p=0\) in a nonempty sector do not affect limiting conclusions, since the probability of no phonon in any fixed small ball tends to zero by [4].

For an arbitrary Borel test \(F(q)\) with \(|F|\le1\), compare its expectation for the selected \(Q_p\) to the integral against the local intensity on \(B_\delta\),
\(\int_{|q|<\delta}F(q)\|a(P-q)\psi_p\|^2dq\).
If \(N_{B_\delta(P)}=1\), the selected phonon is precisely the unique one in that ball and the two contributions agree. If the count is zero the difference is bounded by one; if it is n≥2, the difference is bounded by \(n+1\le3n(n-1)/2\). Thus their absolute difference is at most the zero-count probability plus \(3/2\) times the factorial second moment. These tend in the iterated limits to zero uniformly over all tests: for p near the threshold apply the centered-ball inclusions of §2 and [4]. More precisely, their limsup is \(O(\delta^d)\).

On the same ball (9) implies
\[
 \int_{|q|<\delta}
   \left|\|a(P-q)\psi_p\|^2
      -\frac{A_p^2g(P-q)^2}{(\epsilon_p+h(q))^2}\right| dq
 \le C\delta^{(d-2)/2},
\]
by Cauchy–Schwarz and the uniformly bounded norms from (10),(11) or the number bound and (9). Replacing the scalar factor \(A_p^2\) by \(J_p^{-1}\) changes this integral by at most \(|A_p^2J_p-1|\to0\). The missing tail for the unit wavepacket has mass \(1-J_{p,\delta}/J_p\to0\). Hence first \(p\uparrow P_c\) and then \(\delta\downarrow0\) show
\[
 \|\operatorname{Law}(Q_p)
       -|f_p(P-q)|^2\,dq\|_{\rm TV}\longrightarrow0.         \tag{17}
\]
The estimates are independent of F and therefore give total variation, not merely convergence against each fixed continuous test. In particular this approximation remains valid after any p-dependent measurable scaling, by contraction of total variation under pushforward.

## 6. Universal scaled laws

In d=3 the wavepacket squared law under the transformation \(q=\sqrt{\epsilon_p}u\) has density
\[
 \frac{g(P-\sqrt{\epsilon_p}u)^2
            1_{\{|u|<\delta_0/\sqrt{\epsilon_p}\}}}
      {(\sqrt{\epsilon_p}J_p)(1+h(\sqrt{\epsilon_p}u)/\epsilon_p)^2}.
\]
By (13), this converges pointwise and in \(L^1(\mathbb R^3)\) to the normalized density in (4). The dominating integrable function used for (13) applies again; alternatively use Scheffé since every density integrates to one. The law of the selected phonon under the same scaling converges in total variation by (17).

For d=4 take \(\delta_0<1\) without loss of generality (or retain a larger fixed radius, which changes only an outer bounded integral). Let \(q=r\omega\), \(\omega\in S^3\) and \(t=\log(1/r)/L\), so \(r=e^{-Lt}\), \(r^3|dr|=Lr^4\,dt\). With \(dS\) the ordinary surface measure on \(S^3\), the transformed wavepacket density with respect to \(dt\,dS\) on \(\mathbb R\times S^3\) is
\[
 \frac{L}{J_p}\,1_{\{e^{-Lt}<\delta_0\}}
       g(P-e^{-Lt}\omega)^2
       \frac{e^{-4Lt}}{(\epsilon_p+h(e^{-Lt}\omega))^2}.
                                                                        \tag{18}
\]
For \(0<t<1/2\), \(r\to0\), \(\epsilon_p/r^2=e^{-(1-2t)L}\to0\), and \(h(r)/r^2\to c\). By (14) the limit of (18) is \(1/\pi^2\). For \(t>1/2\), \(r^4/\epsilon_p^2\to0\), so the density tends to zero (bounded g and bounded \(L/J_p\)). For \(t<0\) its indicator is eventually zero. The two endpoints are null for the reference measure. The pointwise limit integrates to exactly one because the \(t\)-interval has length \(1/2\) and \(S^3\) has surface area \(2\pi^2\). Every prelimit density is a probability on this space, so Scheffé's theorem gives convergence in \(L^1(dt\,dS)\) despite the moving inner and outer radial cutoffs. This is the product uniform density of (5). Again (17) transfers the result to the selected observable.

## References and exact scope

[1] Blake Stone, *The Fröhlich polaron in higher dimensions: dimension–coupling comparison, absence of large-momentum ground states, and the large-dimension threshold*, January 1, 2027, https://github.com/blakestone-x/math/blob/9cd6b6f9ee411a39c2d2cc470214ee07de1802a7/Mathematical-Physics/SchmidtPolzer-FrohlichPolaron-HigherDimensionThreshold-MonotoneDimensionCoupling-ExactLargeDimensionLimit-20270101/paper.md.

[2] Blake Stone, *The individual critical momentum of the higher-dimensional Fröhlich polaron: exact spectral threshold and renewal classification*, January 1, 2027, https://github.com/blakestone-x/math/blob/6e388f7ca2ae0c302f624a807981f9700289398b/Mathematical-Physics/SchmidtPolzer-FrohlichPolaron-AllDimension-IndividualThresholdRenewalExactGroundStateClassification-20270101/paper.md.

[3] Blake Stone, *The dimension transition at the Fröhlich polaron's critical fiber*, January 1, 2027. https://github.com/blakestone-x/math/blob/d36c6b6a848751fdbbac75f01fa120247492afc1/Mathematical-Physics/SchmidtMollerSpohn-FrohlichPolaron-CompleteDimensionDichotomy-CriticalFiberGroundStateThreshold-20270101/paper.md. Supplies the exact ultraviolet pull-through, absence of the critical ground state in d3/4, and positive curvature at zero.

[4] Blake Stone, *The critical Fröhlich-polaron dispersion: single-phonon evaporation and the differentiability transition*, January 1, 2027. https://github.com/blakestone-x/math/blob/3c3b16ff4f4b33cc7dd10b9675a0f9c3b677d840/Mathematical-Physics/SchmidtPolzer-FrohlichPolaron-CriticalDispersion-OnePhononEvaporation-SharpDifferentiabilityDimensionTransition-20270101/paper.md. Supplies the isolated-near-P number and factorial estimates.

[5] A. S. Mishchenko, *Diagrammatic Monte Carlo method as applied to the polaron problems*, Physics–Uspekhi 48 (2005), 887–902, DOI 10.1070/PU2005v048n09ABEH002632, author/publisher PDF https://ufn.ru/ufn05/ufn05_9/ufn059b.pdf. §3.4 explicitly describes the weakly bound phonon carrying almost all momentum near the spectrum endpoint. This is the antecedent physical picture, not claimed as new here.

[6] Tobias Schmidt, *The Fröhlich Polaron at large total momentum in d=3*, https://arxiv.org/abs/2610.16081v1. Actual Theorem 1.1 and §3 one-added-phonon channel construction. That mathematical channel and the d=3 large-momentum result are credited.

Targeted current searches found these qualitative one-phonon threshold descriptions and regularity/energy bounds, not the exact norm asymptotic and recoil scaling in the full singular all-coupling model. This is a scoped novelty search, not proof of absolute historical priority. In particular no formula is claimed for the Fock vacuum residue, a coupling asymptotic, or the macroscopic gap versus momentum distance.


## Audit receipt

Independent cold mathematical reviews passed the projection-error estimate, norm factorization and exact d3/d4 total-variation normalizations. Current scoped source review found the qualitative threshold channel already described by the credited authors, not the exact norm and scaling theorem.
