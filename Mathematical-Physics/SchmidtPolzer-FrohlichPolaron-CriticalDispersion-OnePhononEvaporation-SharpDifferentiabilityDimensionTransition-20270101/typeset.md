# The critical Fröhlich-polaron dispersion: single-phonon evaporation and the differentiability transition

Blake Stone — 1 January 2027

## Statement

Use the Coulomb-normalized, electron-mass-one, optical-phonon-energy-one Hamiltonian and sign gauge of [1–3]:
\[
 H(P)=\tfrac12|P-P_f|^2+N-\Phi(g),\qquad
 g(k)^2=\frac{\alpha\Gamma((d-1)/2)}{2\pi^{(d+1)/2}}|k|^{-(d-1)}.
\]
For fixed positive coupling \(\alpha\), write \(E(p)=\inf\sigma H(P), p=|P|\), and \(P_c\) for the individual saturation threshold, finite in \(d\ge3\) by [1]. Fix any unit vector \(e\), put \(P_*=P_ce\), and choose the unique normalized positive ground states \(\psi_p\) at \(P=pe\), \(0\le p<P_c\). The already proved endpoint theorem [3] shows that the fiber has no ground state at \(p=P_c\) in \(d=3,4\), and that it has an endpoint ground state with positive vacuum overlap in \(d\ge5\). In the latter case the left derivative of \(E(\sqrt z)\) at the critical squared momentum is strictly positive. We establish the complementary exact derivative assertion.

**Theorem (one-phonon evaporation and differentiability).** For \(d=3,4\), for every fixed radius \(0<\delta<|P_*|/4\),
\[
 \lim_{p\uparrow P_c}\Pr_{\psi_p}\{N_{B_\delta(P_*)}=0\}=0.   \tag{1}
\]
Here \(N_B=d\Gamma(1_B)\) is the number of phonons with momenta in B, and probabilities are their spectral probabilities in \(\psi_p\). There is a constant C independent of sufficiently small \(\delta\) and of subcritical p such that
\[
 \sup_{p<P_c}\mathbb E_{\psi_p}
       [N_{B_{2\delta}(P_*)}(N_{B_{2\delta}(P_*)}-1)]
       \le C\delta^d.                                      \tag{2}
\]
In particular the iterated limit \(p\uparrow P_c\), then \(\delta\downarrow0\), concentrates on exactly one phonon in a vanishing momentum neighborhood of \(P_*\). Moreover
\[
 \boxed{\lim_{p\uparrow P_c}\frac{d}{dp}E(p)=0.}              \tag{3}
\]
Thus the full radial dispersion is continuously differentiable at its plateau onset in d=3,4, whereas [3] proves a strict derivative drop at that onset in every d≥5. The dispersion is analytic away from the critical magnitude, including around zero. No rate of approach in (3), or assertion about an individual phonon position wave function, is made.

The conclusion about one phonon is an observable number law, not a decomposition into an electron wave function and a literal detached phonon vector at the absent endpoint. Schmidt's [4] threshold-channel picture already motivates precisely such momentum transport. The proof below establishes the exact law and derivative for the uncut model; it does not claim that the physical picture is new.

## 1. Uniform energy and compactness facts

We use the common free form domain and strict lower bound
\[
 H(P),H_R(P)\ge cK(P)-C,\qquad
 |(H-H_R)(P)[v]|\le\varepsilon_R(K(P)[v]+\|v\|^2),
 \quad \varepsilon_R\to0,
\]
where \(K(P)=|P-P_f|^2/2+N\) and \(H_R\) denotes sharp momentum cutoff. These hold uniformly over P and R≥1 by the commutator estimate in [1]; [3, §2] derives uniform-in-P convergence of the bottom energies. In particular for subcritical \(p<P_c\),
\[
 \sup_{p<P_c}\big(\|N^{1/2}\psi_p\|+
                  \|(pe-P_f)\psi_p\|\big)<\infty.            \tag{4}
\]
The ultraviolet tightness estimate of [3, §5.1] applies in any \(d\ge3\): if \(Q_R\) is the projection on at least one phonon outside the ball of radius R, then
\[
 \sup_{p<P_c}\|Q_R\psi_p\|\longrightarrow0.                  \tag{5}
\]
Indeed for the sharp cutoff decoupling, two high phonons cost at least \(E(0)+2-o(1)\); one high phonon at bounded P leaves residual momentum of magnitude at least 1, hence costs at least \(E(0)+1+h-o(1)\), \(h=E(1)-E(0)>0\). Comparing the cutoff energy expectation on \(\psi_p\) to its bottom proves (5).

For any sequence \(p_j\uparrow P_c\), write \(\psi_j=\psi_{p_j}\) and \(e_j=E(p_j)\). Then \(\psi_j\rightharpoonup0\). To prove this, any weak subsequential limit solves the endpoint eigenvalue equation by norm-resolvent continuity of \(H(pe)\) and \(e_j\to E_*\); absence of the endpoint eigenvalue in d=3,4 makes the weak limit zero. Boundedness and weak sequential compactness prove the assertion for the sequence. The same reasoning applies to sequences approaching from below without monotonicity.

The single pull-through formula [3, §3] says
\[
 a(k)\psi_p=g(k)(H(pe-k)+1-E(p))^{-1}\psi_p.                 \tag{6}
\]
The subcritical shift is strictly positive for every k. As in [3, §5.2], on compact sets away from \(\{0,P_*\}\) the right side is uniformly locally Lipschitz in k for all p sufficiently close to \(P_c\). This uses the lower bound \(E(q)-E(0)\ge c\min(|q|^2,1)\) from strict monotonicity and concavity; the norm-resolvent Lipschitz estimate follows by sandwiching the kinetic form difference with uniformly coercive resolvents on these compact sets. Also
\[
 \lim_{r\downarrow0}\limsup_{p\uparrow P_c}
       \int_{|k|\le r}\|a(k)\psi_p\|^2 dk=0                 \tag{7}
\]
since near zero the denominator of (6) remains bounded below, and \(\int_{|k|\le r}g(k)^2dk=O(r)\). At \(k=P_*\) the comparable \(|k-P_*|^{-4}\) squared-resolvent bound is not integrable for d=3,4; we will not use it there.

## 2. Absence of the evaporating-phonon-free sector

Fix a small \(\delta>0\), and choose a smooth scalar \(\zeta\) with \(0\le\zeta\le1\), zero on \(B_{\delta/2}(P_*)\), equal to 1 outside \(B_{\delta}(P_*)\). On the m-phonon sector the state \(\Gamma(\zeta)\psi_j\) has wave function \(\prod_{\ell=1}^m\zeta(k_\ell)\psi_j^{(m)}\). These modified vectors are precompact in Fock norm along any subcritical approaching sequence.

For a detailed check, number tightness follows from (4) since \(\Gamma(\zeta)\) is a sectorwise contraction, and spatial momentum tightness from (5) since it commutes with the high-momentum projection. On each fixed m-sector its translation continuity in one variable follows from (6) on compact sets avoiding \(\{0,P_*\}\), with the extra smooth cutoff factor contributing an additional \(O(|h|)\) difference. At \(P_*\) the factor vanishes throughout a fixed neighborhood, so both translated and untranslated functions are identically zero there if the translation is small enough. At zero use (7), bounding the squared difference on enlarged small balls by the sum of squared norms. At large k use (5), since the finitely many coordinates have uniformly tight tails. Finitely many terms of the sequence before the uniform compact-set estimate can be treated by their individual \(L^2\) continuity. Symmetry gives translations in every variable. The Kolmogorov–Riesz theorem yields compactness on each fixed sector, and the uniformly bounded number moments yield precompactness of the full sequence by truncating the sectors.

But \(\Gamma(\zeta)\) is a bounded fixed operator and \(\psi_j\rightharpoonup0\); hence this precompact sequence converges to zero in norm. On the no-phonon-in-\(B_\delta(P_*)\) subspace all factors \(\zeta\) equal one. Orthogonal projection onto that subspace thus has squared norm bounded by \(\|\Gamma(\zeta)\psi_j\|^2\to0\). As the approaching sequence was arbitrary, this establishes (1).

## 3. Two-phonon bound and its ultraviolet justification

For an uncut subcritical ground vector the double pull-through identity on compact k,k' sets reads
\[
 \begin{split}
 a(k)a(k')\psi_p={}&(H(pe-k-k')+2-E(p))^{-1}\\
 &\hspace{1em}\times[g(k)a(k')\psi_p+g(k')a(k)\psi_p].
 \end{split}                                               \tag{8}
\]
The inverse is bounded in norm by 1, since \(H(Q)\ge E(0)\) and \(E(p)\le E(0)+1\).

We give the ultraviolet and domain argument rather than merely iterating a formal distributional relation. At fixed p strictly below the threshold, take Gaussian-mark finite cutoffs \(\widetilde H_M\) and their ground vectors \(\eta_M\) for all sufficiently large M, chosen in the positive gauge. The subcritical isolated simple spectral projection of the limit is separated by a contour, so its cutoff counterpart exists and converges, and \(\eta_M\to\psi_p\) in the common free form norm by the Hilbert-to-form norm-resolvent convergence of [3, §2]. Therefore \(a(\cdot)\eta_M\to a(\cdot)\psi_p\) globally in \(L^2(dk;{\cal F})\). Also \(e_M(p)\to E(p)\) and \(e_M(0)\to E(0)\).

At finite cutoff the operator domain is \(D(P_f^2+N)\); thus the double annihilation field of \(\eta_M\) exists globally in \(L^2(dk\,dk';{\cal F})\). Commuting the regular Hamiltonian with two annihilations gives (8) with corresponding cutoff symbols. In full detail, test against finite-particle compact operator-core vectors and smooth compact tests in both k variables, and commute the adjoint two-wavepacket creation integrals on those vectors. The countable-core Fubini argument used for the single pull-through identity in [3, §3] applies verbatim: both terms on the right are locally square-integrable, the operator-domain identity follows from self-adjointness after testing, and the shifted regular inverse exists for large M with bound tending to at most 1. More explicitly \(e_M(p)\le e_M(0)+1\) for the subcritical cutoff state and the minimum of \(e_M\) is at zero, so the inverse bound already equals 1 at finite cutoff. On any fixed compact set in k,k', the cutoffs converge locally in \(L^2\), and the shifted inverses converge uniformly in operator norm to the full inverses by the form estimate. The right-hand sides then converge strongly in \(L^2\) on that product compact set. The limit is identified as the double annihilation field by taking finitely many particle-number components: those components are just \(\sqrt{(m+2)(m+1)}\) times the corresponding Fock wave functions with two coordinates exposed, and converge in their \(L^2\) norm by \(\eta_M\to\psi_p\). This proves (8) and its local \(L^2\) existence for the uncut state, without requiring global \(D(N)\) of that state.

For any bounded Borel B where g is bounded, integrate the squared bound from (8):
\[
 \begin{split}
 \mathbb E_{\psi_p}[N_B(N_B-1)]
 &=\int_{B^2}\|a(k)a(k')\psi_p\|^2\,dk\,dk'\\
 &\le4\Big(\int_Bg(k)^2\,dk\Big)
          \Big(\int_B\|a(k)\psi_p\|^2\,dk\Big)
 \le4\Big(\int_Bg(k)^2\,dk\Big)\sup_{p<P_c}\langle N\rangle_{\psi_p}.
 \end{split}
\]
The first identity follows by sector expansion and Tonelli. In \(B_{2\delta}(P_*)\), with \(\delta\) sufficiently small, g is uniformly bounded independent of \(\delta\), and the volume is \(O(\delta^d)\). This proves (2). Together with (1) the probability of exactly one phonon in the shrinking ball tends to one in the stated iterated limit.

## 4. A local momentum-transport virial identity

Let \(\chi\in C_c^\infty(\mathbb R^d\setminus\{0\})\) be real, \(0\le\chi\le1\). Write \(N_\chi=d\Gamma(\chi)\), and let \(v(k)=\chi(k)e\). Denote its globally smooth flow by \(T_t\), a diffeomorphism which is the identity outside a fixed compact set, with \(T_t(k)=k+t v(k)+O(t^2)1_{\operatorname{supp}\chi}(k)\) uniformly. The transported one-particle unitary is
\[
 U_tf(k)=|\det DT_{-t}(k)|^{1/2}f(T_{-t}(k)).
\]
Conjugating a momentum multiplier by \(U_t\) gives the multiplier composed with \(T_t\), and the particle number is unchanged. The derivative of \(U_t^*g\) on the support of v is
\[
 D_vg=\chi\, e\cdot\nabla g+\tfrac12(e\cdot\nabla\chi)g.
 \tag{9}
\]
This is an \(L^2\) function even though g itself is not globally \(L^2\), since the support is compact away from zero.

At finite Gaussian cutoff, the normalized subcritical ground vector \(\eta_M\) belongs to \(D(P_f^2+N)\). For any real t it remains in the quadratic form domain after transport by \(\Gamma(U_t)\), because the momentum difference is bounded by a constant times \(|t|N\), and \(N\eta_M\) is square-integrable. Its energy expectation in the fixed fiber has a minimum at t=0. The derivative of that expectation is legitimate: the conjugated field is differentiable in the \(L^2\) coupling norm, and the number and kinetic operator expectations can be differentiated using the \(L^2\)-vector expansion of \(P_f(\Gamma(U_t)\eta_M)\) after conjugation, with the remainder bounded by \(C t^2\|N\eta_M\|\). With the sign of the field chosen throughout, the derivative zero gives
\[
 \langle (pe-P_f)\cdot e\,\eta_M,N_\chi\eta_M\rangle
    =-\langle\eta_M,\Phi(D_v\widetilde g_M)\eta_M\rangle.
 \tag{10}
\]
The left pairing is real (it is the product of commuting real momentum multipliers).

For each fixed subcritical p, pass to the full model. The kinetic vectors converge in norm by the free form convergence from §3. The local vector \(N_\chi\eta_M\to N_\chi\psi_p\) also converges in norm. Indeed for any difference \(w=\eta_M-\psi_p\), the exact sector formula
\[
 \|N_\chi w\|^2=
   \int\chi(k)^2\|a(k)w\|^2dk+
   \iint\chi(k)\chi(k')\|a(k)a(k')w\|^2\,dk\,dk'
\]
holds by expansion because both annihilation fields exist locally and χ is nonnegative; the two terms converge to zero by the strong convergence proved in §3. On the compact support away from zero, \(D_v\widetilde g_M\to D_vg\) in \(L^2\): this follows from differentiating the mark-integral definition of \(\widetilde g_M^2\) on a compact annulus, uniform convergence of the integral and its derivatives there, and the positive lower bound on the limiting g. The field-number inequality
\[
 |\langle w,\Phi(h)w\rangle|
 \le2\|h\|_2\|w\|\|N^{1/2}w\|
\]
and its polarized version then give convergence of the right side of (10). Thus (10) holds for the fully singular model with \(\psi_p,g\) in place of the cutoffs and requires no global number-operator domain assumption.

## 5. The zero left slope in d=3,4

Take \(0<\delta<|P_*|/4\), sufficiently small, and \(\chi_\delta(k)=\chi_0((k-P_*)/\delta)\), where \(0\le\chi_0\le1\) is a fixed smooth bump, equal to one on the unit ball and supported within radius two. On its support g and its first derivatives are bounded uniformly in δ. Therefore
\[
 \|D_{v_\delta}g\|_2\le C(\delta^{d/2}+\delta^{d/2-1})
 \le C'\delta^{d/2-1}.                                     \tag{11}
\]
By the exact virial identity and the uniform number bound (4),
\[
 |\langle(pe-P_f)\cdot e\,\psi_p,N_{\chi_\delta}\psi_p\rangle|
    \le C\delta^{d/2-1}.                                   \tag{12}
\]

Let \(N_{\rm in}=N_{B_\delta(P_*)}\) and \(N_{\rm out}=N_{B_{2\delta}(P_*)}\). They commute with \(N_{\chi_\delta}\), and the following pointwise inequality of their sector multiplication functions holds:
\[
 (N_{\chi_\delta}-1)^2
 \le 1_{\{N_{\rm in}=0\}}+N_{\rm out}(N_{\rm out}-1).        \tag{13}
\]
If \(N_{\rm out}\le1\), the claim follows because \(N_{\chi_\delta}=1\) when the sole phonon is inside the inner ball; otherwise its distance from one is at most one. If \(N_{\rm out}\ge2\), use \(0\le N_{\chi_\delta}\le N_{\rm out}\) and \((N_{\rm out}-1)^2\le N_{\rm out}(N_{\rm out}-1)\). Hence (1),(2) give
\[
 \limsup_{p\uparrow P_c}\|(N_{\chi_\delta}-1)\psi_p\|
 \le C\delta^{d/2}.                                        \tag{14}
\]
By (4), (12) and Cauchy–Schwarz,
\[
 \limsup_{p\uparrow P_c}
  |\langle\psi_p,(pe-P_f)\cdot e\,\psi_p\rangle|
 \le C(\delta^{d/2-1}+\delta^{d/2}).
\]
For d=3,4 the right side vanishes as \(\delta\downarrow0\). The analytic isolated eigenvalue branch has the Feynman–Hellmann derivative
\(\frac{d}{dp}E(p)=\langle\psi_p,(pe-P_f)\cdot e\,\psi_p\rangle\).
This is the form derivative of the analytic common-domain family, justified by [2]. Equation (3) follows. By the mean value theorem and continuity of E at \(P_c\), the left derivative at \(P_c\) is zero, and the derivative to the right is zero because the energy is flat. The radial dispersion is therefore \(C^1\) there; analyticity at zero and radial symmetry also give a globally \(C^1\) momentum-vector dispersion in d=3,4. By contrast, [3] proves the exact cusp in d≥5.

## References and scope

[1] Blake Stone, *The Fröhlich polaron in higher dimensions: dimension–coupling comparison, absence of large-momentum ground states, and the large-dimension threshold*, 1 January 2027. https://github.com/blakestone-x/math/blob/9cd6b6f9ee411a39c2d2cc470214ee07de1802a7/Mathematical-Physics/SchmidtPolzer-FrohlichPolaron-HigherDimensionThreshold-MonotoneDimensionCoupling-ExactLargeDimensionLimit-20270101/paper.md

[2] Blake Stone, *The individual critical momentum of the higher-dimensional Fröhlich polaron: exact spectral threshold and renewal classification*, 1 January 2027. https://github.com/blakestone-x/math/blob/6e388f7ca2ae0c302f624a807981f9700289398b/Mathematical-Physics/SchmidtPolzer-FrohlichPolaron-AllDimension-IndividualThresholdRenewalExactGroundStateClassification-20270101/paper.md. Supplies exact essential spectrum and subcritical analytic simple branch via classical Møller HVZ and Polzer renewal.

[3] Blake Stone, *The dimension transition at the Fröhlich polaron's critical fiber*, 1 January 2027. https://github.com/blakestone-x/math/blob/d36c6b6a848751fdbbac75f01fa120247492afc1/Mathematical-Physics/SchmidtMollerSpohn-FrohlichPolaron-CompleteDimensionDichotomy-CriticalFiberGroundStateThreshold-20270101/paper.md. Supplies sharp-cutoff high-mode tightness, rigorous single pull-through, exact endpoint ground-state classification, and high-dimensional cusp.

[4] Tobias Schmidt, *The Fröhlich Polaron at large total momentum in d=3*, https://arxiv.org/abs/2610.16081v1. Actual introductory threshold-channel description and §3 (one-added-phonon trial space), Theorem 1.1 and Remark 1.2. The original d=3 large momentum result and one-phonon picture are credited, not claimed here.

[5] Steffen Polzer, *Renewal approach for the energy-momentum relation of the Fröhlich polaron*, Lett. Math. Phys. 113 (2023), article 90, https://link.springer.com/article/10.1007/s11005-023-01711-w. Theorem 1: strictly increasing subcritical dispersion and strict squared-momentum concavity. Those known results are credited; the critical one-sided derivative is the point here.

Current targeted searches for exact critical Fröhlich dispersion slope/group velocity vanishing at the plateau transition returned physical threshold descriptions, weak/strong-coupling bounds and the above monotonic/concavity sources but no corresponding exact differentiation theorem for the uncut model at every positive coupling. This remains a scoped search. The claims are (1)–(3), not first qualitative one-phonon picture, not an asymptotic power of the distance to threshold, and not application to Fermi polarons or a measured material curve.


## Audit receipt

The single-phonon number law, cutoff double pull-through and momentum-transport virial, local number convergence and zero left derivative passed independent cold mathematical reviews and the scoped current source review.
