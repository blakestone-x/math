# Exact neutral tiny-charge instability for matched fractional kinetic and Riesz matter in every dimension

January 2, 2027

## Abstract

The localized even-number pair-correlation construction for the relativistic Coulomb system extends to every dimension \(d\ge1\) and every matched homogeneity \(0<s<d\). For the spin-independent kinetic \(|p|^s\) and charge interaction \(|x-y|^{-s}\), every coupling \(\alpha>0\) has a finite-electron smooth state of sufficiently large finite spin multiplicity with negative energy for distinct fixed equal positive point nuclei of arbitrarily small charge. The examples are exactly neutral. A quantitative sufficient spin multiplicity is \(q\ge C_{d,s}\alpha^{-(1+d/s)}\) for \(0<\alpha\le1\). We give the exact matched-scaling argument and distinguish this upper construction from any sharp stability threshold. More generally, the qualitative finite-mode mechanism requires only a translation-invariant kinetic with subextensive broad-condensate cost and a positive-type locally integrable interaction.

## 1. General model and result

For \(d\in\mathbb N,\ 0<s<d\), define on the antisymmetric spatial-spin Hilbert space \(\bigwedge^N L^2(\mathbb R^d;\mathbb C^q)\)
\[
 H_{N,M}^{d,s}(\alpha)
 =\sum_{i=1}^N|p_i|^s
  +\alpha\left(\sum_{i<j}|x_i-x_j|^{-s}
  -\sum_{i,a}Z_a|x_i-R_a|^{-s}
  +\sum_{a<b}Z_aZ_b|R_a-R_b|^{-s}\right),
 \tag{1}
\]
where the nuclei are fixed at distinct positions \(R_a\), \(Z_a>0\), and the kinetic is the nonnegative Fourier multiplier \(|\xi|^s\). We formulate the assertion in the quadratic form sense on smooth compactly supported spatial factors; it does not need a global realization for arbitrary supercritical charges.

**Theorem 1.** For every \(d\ge1\), \(0<s<d\) and \(\alpha>0\) there is a finite positive integer \(N\) and a normalized symmetric smooth compactly supported spatial state \(\psi_N\) such that for every integer \(q\ge N\) and every finite integer \(M\ge1\), there are distinct point nuclei of common charge \(N/M\) and an antisymmetric spatial-spin trial state with spatial factor \(\psi_N\) for which (1) has strictly negative expectation. In particular the configuration is exactly neutral and all nuclear charges can be made arbitrarily small while the coupling and finite spin dimension are held fixed.

For \(0<\alpha\le1\) this can be arranged with
\[
 N\le C_{d,s}\alpha^{-(1+d/s)}.
 \tag{2}
\]
Thus any integer \(q\ge C_{d,s}\alpha^{-(1+d/s)}\) suffices for the construction, at arbitrary sufficiently small equal charges. No optimality of this exponent is claimed. Under simultaneous dilation of the spatial state and nuclear positions by \(\varepsilon\), the negative expectation scales exactly by \(\varepsilon^{-s}\); consequently the configuration-uniform infimum is unbounded below.

For \(d=3,s=1\), this is the massless relativistic Coulomb model treated in [Parent], with its direct application to the specific Lieb–Seiringer spin-independent-threshold conjecture. This companion merely develops its natural fractional extension, not another claim about the priority of that specific conjecture. We include all essential scalings and finite-particle extraction to make the extension independently checkable.

## 2. Positive Riesz energy and exact finite-mode formula

Write
\[
 D_s(f,g)=\iint_{\mathbb R^{2d}} f(x)g(y)|x-y|^{-s}\,dx\,dy
\]
for real bounded compactly supported smooth functions. It is finite since \(0<s<d\). For every such real \(f\),
\[
 D_s(f,f)=c_{d,s}\int_{\mathbb R^d}
              |\widehat f(\xi)|^2|\xi|^{s-d}\,d\xi\ge0,
 \tag{3}
\]
with positive normalization constant, and is strictly positive if \(f\ne0\). For completeness the Riesz positivity identity follows from
\[
 |x|^{-s}=\Gamma(s/2)^{-1}
          \int_0^\infty t^{s/2-1}e^{-t|x|^2}\,dt.
\]
For smooth compactly supported functions the Coulomb-type integral is absolutely convergent (also for signed \(f\), by bounding with \(|f|\)). Thus Fubini with the Gaussian representation is valid. The Fourier transform of the positive Gaussian and integration in \(t\), or Tonelli on the resulting nonnegative Fourier expression, gives (3) with positive constant. Integrability near zero of the Fourier multiplier against bounded \(|\widehat f|^2\) uses \(s>0\); at infinity it uses smooth compact support. Strict positivity follows since the multiplier is positive almost everywhere.

Fix \(0\le\phi\in C_c^\infty(\mathbb R^d)\), equal to 1 on \([-1,1]^d\) and supported in \([-2,2]^d\). Fix real \(f\in C_c^\infty((-1/4,1/4)^d)\) with \(\|f\|_2=1,\int f=0\). Translate \(f\) by integer centers in \([-R/2,R/2]^d\) for large integer \(R\), obtaining \(J\asymp R^d\) orthonormal, disjointly supported modes \(f_i\). Put \(\phi_R(x)=a\phi(x/R)\) of squared norm \(Q_0=a^2 R^d\|\phi\|_2^2\); each \(f_i\) is orthogonal to \(\phi_R\) since its support lies in the plateau and its integral is zero.

Use the finite Fock product consisting of a coherent state of real amplitude \(\sqrt{Q_0}\) in mode \(g_0=\phi_R/\sqrt{Q_0}\) and of
\[
 \omega_\eta=(|0\rangle-\eta|2\rangle)/\sqrt{1+\eta^2},
 \qquad 0<\eta<1
\]
in every \(f_i\) mode, independently. Let \(n=2\eta^2/(1+\eta^2)\), \(m=-\sqrt2\eta/(1+\eta^2)\). Direct number-state action gives \(\langle b_i^\dagger b_i\rangle=n,\ \langle b_i^2\rangle=\langle(b_i^\dagger)^2\rangle=m,\ \langle(b_i^\dagger)^2b_i^2\rangle=n\), and odd moments zero. The one-particle density is
\(\rho_R=\phi_R^2+n\sum_i f_i^2\).
Use this as an auxiliary continuous positive background and add its self term \(\alpha D_s(\rho_R,\rho_R)/2\).

By normal ordering and the exact coherent-mode replacement by \(\phi_R\), the pair density minus \(\rho_R(x)\rho_R(y)\) equals
\[
 \sum_i\Big(2a^2(n+m)f_i(x)f_i(y)
                  +(n-n^2)f_i(x)^2f_i(y)^2\Big).
 \tag{4}
\]
To see this directly, for \(x,y\) in distinct mode supports the remaining fields use independent commuting modes, and their normally ordered expectations factor; if they lie in one common mode support, the coherent part equals \(a\) at both points. The quartic expansion has anomalous two-creation and two-annihilation terms \(2a^2m f_i(x)f_i(y)\), two neutral cross terms \(2a^2n f_i(x)f_i(y)\), quartic \(n f_i(x)^2f_i(y)^2\), and the local density product subtracts \(n^2 f_i(x)^2f_i(y)^2\). The separate quadratic terms and constant cancel. This yields (4). The Hartree direct term then cancels exactly against the auxiliary electron-background and background-background energy.

Write
\[
 K_\phi=\langle\phi,|p|^s\phi\rangle,\quad
 K_f=\langle f,|p|^s f\rangle,\quad
 D_1=D_s(f,f)>0,\quad D_2=D_s(f^2,f^2)>0.
\]
Translation invariance gives equal mode kinetic and interaction values; exact kinetic scaling gives
\(\langle\phi_R,|p|^s\phi_R\rangle=a^2R^{d-s}K_\phi\).
Thus the grand-canonical expectation with continuous background is exactly
\[
 {\cal E}_R
 =a^2R^{d-s}K_\phi+
 J\left[nK_f+\alpha a^2(n+m)D_1+
                 \frac\alpha2(n-n^2)D_2\right].
 \tag{5}
\]
For fixed \(\alpha>0\), take \(a=1\) and \(\eta>0\) sufficiently small. The bracket's derivative at \(\eta=0\) is \(-\sqrt2\alpha D_1<0\), while its other terms are quadratic. It is then a fixed strictly negative number. Because \(s>0\) and \(J\asymp R^d\), the \(R^{d-s}\) coherent kinetic is lower order and (5) is strictly negative for sufficiently large finite \(R\).

The finite number of modes all lie in the kinetic form domain and have bounded compact support. Their compressed kinetic and pair interaction form matrices have finite norm (the latter uses \(s<d\)). The total particle number has finite moments of every order: the coherent occupation is Poisson with mean \(Q_0\), and the other modes have occupation 0 or 2. Thus all expectations in (5) are absolutely finite and decompose into an absolutely convergent sum of fixed-particle-number expectations of the number-conserving continuous-background forms. This is precisely a finite-mode variational construction, not a thermodynamic-limit assertion.

## 3. Exact particle number, neutrality, spin antisymmetry, and point nuclei

Let \(p_N=\|P_N\Omega_R\|^2\), where \(P_N\) is fixed-number projection of the trial vector. Since the sum of the corresponding continuous-background energies is negative by (5), some \(p_N>0\) sector has negative normalized energy. The vacuum energy is positive \(\alpha D_s(\rho_R,\rho_R)/2\), so \(N\ge1\). Its normalized spatial vector \(\psi_N=P_N\Omega_R/\sqrt{p_N}\) is a finite linear combination of symmetric tensors in compactly supported smooth modes, hence is itself smooth compactly supported. Denote its one-particle density of mass \(N\) by \(\rho_N\).

For this fixed state and any nonnegative smooth background \(b\), the total energy decomposes as
\[
 E_N(b)=T_N+\alpha\left(W_N-\frac12D_s(\rho_N,\rho_N)\right)
                  +\frac\alpha2D_s(b-\rho_N,b-\rho_N).
 \tag{6}
\]
Here \(T_N\) is its kinetic energy and \(W_N\) its pair repulsion. By (3), replacing the initially chosen \(\rho_R\) by \(\rho_N\) can only decrease the already strictly negative energy. The new background is exactly neutral.

For arbitrary finite \(M\), select \(M\) independent nuclear positions with common probability density \(\rho_N/N\) and set each charge to \(N/M\). Positions are distinct almost surely. The expected electron-nucleus attraction magnitude is \(D_s(\rho_N,\rho_N)\); the expected nucleus-nucleus repulsion is \((1-1/M)D_s(\rho_N,\rho_N)/2\). Both are finite by integrability of the Riesz kernel and bounded compactly supported densities. The expected actual energy is therefore
\[
 E_N(\rho_N)-\frac{\alpha}{2M}D_s(\rho_N,\rho_N)<0.
 \tag{7}
\]
Some fixed distinct configuration has negative energy. This proves existence at every finite \(M\), with the same chosen spatial state and \(N\). Tensor it with the normalized wedge of \(N\) orthonormal spin vectors in \(\mathbb C^q\) for any \(q\ge N\). The spatial factor is symmetric, so the combined state is antisymmetric; the spin-independent energy is unchanged. This establishes the first assertion of Theorem 1 and exact charge neutrality.

Dilation of the electronic state and nuclear locations by a factor \(\varepsilon>0\) multiplies every term of (1) by \(\varepsilon^{-s}\). This establishes the configuration-uniform collapse assertion and does not assert unboundedness below for one fixed nuclear configuration.

## 4. Uniform finite-number bound

For \(0<\alpha\le1\), choose \(a=\alpha^{-1/2}\). The bracket in (5) is
\[
 nK_f+(n+m)D_1+\frac\alpha2(n-n^2)D_2
 \le 2\eta^2(K_f+D_1+D_2/2)-\eta D_1/\sqrt2.
\]
A fixed small positive \(\eta\) therefore makes the bracket \(\le-b<0\) for the entire range, with fixed \(b\). Write \(J\ge cR^d\) for all \(R\ge4\). Set
\[
 R=\lceil L\alpha^{-1/s}\rceil
\]
for a sufficiently large fixed \(L\ge4\). Since
\(\alpha^{-1}R^{d-s}\le L^{-s}R^d\),
we have \({\cal E}_R\le-bcR^d/2\) for \(L^s\ge2K_\phi/(bc)\).

The coherent occupation \(X\) is Poisson of mean \(Q_0=\alpha^{-1}R^d\|\phi\|_2^2\). The other modes contribute at most \(2J\). Put \(N_*=\lceil2Q_0\rceil+2J\). The event \(N>N_*\) implies \(X>2Q_0\); by the exact Poisson mgf with a fixed \(t>0\) such that \(2t>e^t-1\),
\[
 \sum_{N>N_*} p_N N \le
 (Q_0e^t+2J)\exp[-(2t-e^t+1)Q_0].
 \tag{8}
\]
For each sector, dropping all positive terms bounds its continuous-background energy below by \(-\alpha N\|\rho_R*|\cdot|^{-s}\|_\infty\). Since \(\|\rho_R\|_\infty\le C\alpha^{-1}\) and its support has volume \(CR^d\),
\[
 \|\rho_R*|\cdot|^{-s}\|_\infty
 \le C\alpha^{-1}\left(\int_{|x|\le R}|x|^{-s}\,dx
                               +R^{-s}CR^d\right)
 \le C'\alpha^{-1}R^{d-s}.
\]
Thus the tail of the sector energy sum over \(N>N_*\) is bounded below by
\(-C R^{d-s}(Q_0+J)e^{-c'Q_0}\). The ratio of its absolute negative bound to \(R^d\) is
\(C R^{-s}(Q_0+J)e^{-c'Q_0}\).
As \(L\to\infty\), this tends to zero uniformly for \(0<\alpha\le1\): indeed \(Q_0\asymp L^d\alpha^{-(1+d/s)}\), \(J\lesssim Q_0\), \(R^{-s}\le L^{-s}\alpha\), and any positive power of \(1/\alpha\) is dominated by the exponential with coefficient \(L^d\). We may enlarge \(L\) so that the negative tail bound has magnitude \(<bcR^d/4\). The total expectation is \(\le-bcR^d/2\), so the sectors with \(0\le N\le N_*\) have strictly negative total contribution. One positive-number sector in that range has negative normalized energy, since the vacuum does not.

Finally \(N_*\le C_{d,s}\alpha^{-(1+d/s)}\). The neutrality and point-nucleus construction of §3 does not change \(N\); therefore (2) follows. All constants arise from fixed trial functions, the dimension, and the homogeneity \(s\).

## 5. General qualitative mechanism, beyond matched powers

The same reasoning yields a useful qualitative abstract variant. Let \(K:\mathbb R^d\to[0,\infty)\) be a real even locally integrable interaction such that its quadratic form \(D_K(h,h)=\iint h(x)h(y)K(x-y)\,dxdy\) is nonnegative on real smooth compactly supported test functions. Assume there exists real smooth compactly supported \(f\) with \(\|f\|_2=1,\int f=0,\ D_K(f,f)>0\). Let \(T\) be a nonnegative translation-invariant one-particle kinetic form for which \(f\) has finite form energy, and for which some real compactly supported smooth plateau function \(\phi=1\) on \([-1,1]^d\) satisfies
\[
 \langle \phi(\cdot/R),T\phi(\cdot/R)\rangle=o(R^d)
 \quad(R\to\infty).
 \tag{9}
\]
To avoid domain questions, assume all translated localized modes and the broad plateau are in the form domain, and use only the finite span of those modes. The interaction integrals of their finite products are absolutely finite by local integrability of \(K\) and bounded compact supports. For example (9) holds for nonnegative Fourier multiplier symbols \(t(\xi)\) that are continuous at \(0\) with \(t(0)=0\) and have at most polynomial growth: after scaling the kinetic-to-volume ratio is \(\int t(\xi/R)|\widehat\phi(\xi)|^2d\xi\to0\) by dominated convergence.

Under these hypotheses, replace the fixed size of the grid cells if necessary so that copies of the chosen \(f\) have disjoint supports in the plateau; \(J\asymp R^d\) remains true. Formula (4) is independent of the interaction kernel, and (5) is unchanged except for the broad kinetic term and \(D_K\) replacing \(D_s\). For \(a=1\), the per-mode term has strictly negative derivative \(-\sqrt2\alpha D_K(f,f)\) at zero. Hence (9) ensures negative grand-canonical energy for every \(\alpha>0\) and sufficiently large finite \(R\). A finite sector is selected exactly as in §3. Positivity of \(D_K\) implies replacing the auxiliary background by that sector's own density only lowers energy. The point sampling expectation (7) is again exact, since it uses only the kernel pair expectation and omission of diagonal point pairs. Thus one obtains exactly neutral equal-arbitrarily-small-charge configurations of finitely many distinct nuclei and negative energy in sufficiently large finite spin multiplicity for this abstract class as well.

The abstract statement does not assert any homogeneous-collapse law or a particular quantitative spin scale. Those require further kinetic and interaction information, which (1) supplies. It also does not assert negative energy for a fixed physical spin multiplicity or for integer charges. The common mechanism is the linear anomalous pair-correlation term against a vanishing first-order kinetic cost.

## References and scope

[Parent] *Failure of a spin-independent coupling threshold for relativistic matter with arbitrarily small nuclear charges: exact neutral counterexamples by localized bosonic pair correlations*, January 2, 2027. Immutable parent proof https://github.com/blakestone-x/math/blob/0de114b8701692d9248d07a97cd31968f1a2b217/Mathematical-Physics/LiebSeiringer-RelativisticMatter-SpinIndependentCouplingConjectureCounterexample-NeutralTinyNuclei-LocalizedBosonicPairCorrelation-20270102/proof.md . The d=3,s=1 case and its Lieb–Seiringer conjecture application, with complete prior discussion, are established there.

E. H. Lieb and R. Seiringer, *The Stability of Matter in Quantum Mechanics*, Cambridge University Press, 2010, Chapter 8, §§8.7–8.8, https://doi.org/10.1017/CBO9780511819681.009 . Relativistic stability and instability, spin freedom, and approximation of continuous nuclear background.

R. L. Frank, E. H. Lieb and R. Seiringer, *Hardy–Lieb–Thirring inequalities for fractional Schrödinger operators*, J. Amer. Math. Soc. 21 (2008), 925–950, https://arxiv.org/abs/math/0610593 . Fractional kinetic spectral bounds, not the present correlated negative-energy construction.

The Fock correlation calculation is an elementary localized version of the familiar anomalous-pair idea of Bose-gas theory. We assert no new Bogoliubov thermodynamic asymptotic and no first general result on charged bosons. The present precise conclusions concern the fixed-point-nucleus, exactly neutral, arbitrarily small equal real charges, finite spin multiplicity, and matched fractional homogeneous kinetic/interactions described above.

## Verification and scope record

The Director and the independent prior-art reviewer each cold-reconstructed the entire 16,799-byte mathematical manuscript before the immutable parent citation was inserted. Both passed the positive Riesz Fourier and Gaussian representation, finite-mode correlation formula, exact fractional scaling, uniform Poisson tail/finite-number selection, point-nucleus and neutrality argument, and the abstract positive-type kernel extension. The parent is independently verified and immutable at the reference above. Fresh live broad prior review at 08:31 UTC screened WRS (14,045 records) and AIRR (5,366 records) title and abstract fields, including relativity/matter, charged Bose/boson, jellium, spin degeneracy, and fractional/Riesz companion aliases. Only the previously credited q-dependent relativistic stability-constant paper and two unrelated Riesz jellium lower-bound/electron-gas studies appeared; no matching exactly neutral tiny-charge matched-kinetic instability or the abstract finite-mode extension was identified. The scope remains the stated constructive instability theorem; neither a sharp general threshold nor the first general nonrelativistic Bose-gas instability claim is made.
