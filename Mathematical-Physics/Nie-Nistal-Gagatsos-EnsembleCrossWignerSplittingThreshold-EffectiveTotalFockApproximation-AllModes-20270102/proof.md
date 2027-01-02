# Effective approximation of Nie's ensemble cross-Wigner splitting threshold in every fixed number of modes

**Status:** complete quantitative theorem; current/own prior screening and three independent mathematical audits complete. No claim about the sign of \(\Lambda_2-1\).

## Abstract

Zirun Nie identified an ensemble average of cross-Wigner absolute integrals as the exact splitting/vanishing threshold for the Wigner–Husimi variational problem in each fixed number of modes. Whether the two-mode threshold lies below one remains open. We prove that this threshold is a computable real number, with an explicit **global upper approximation** by finite families of vectors of bounded total photon number and with error \(O_m(K^{-1/2})\), where \(m\) is the number of modes and \(K\) the total-excitation cutoff. Unlike diagonal Wigner optimization, the complex cross-Wigner absolute integral is invariant under independent displacements of the two wavefunctions. A norm-controlled coherent synthesis partition therefore lets us recenter every packet separately and approximate it uniformly by a finite Fock vector. Finite-dimensional ensemble optimization reduces to a continuous quadratic objective on a probability simplex over a certified net of the normalized Fock sphere. This gives a terminating finite certification scheme for either strict comparison of \(\Lambda_m\) with a rational threshold, including the two-mode threshold one if the comparison is strict. No numerical value of \(\Lambda_2\), nor proof of either sign, is claimed.

## 1. Normalization and exact source question

Let \(m\ge1\) denote the number of bosonic modes. Use physical phase-space variables \(z=(q,p)\in\mathbb R^{2m}\) and \(dm(z)=d^{2m}z/(2\pi)^m\). Put
\[
 g(x)=\pi^{-m/4}e^{-|x|^2/2},\quad
 (\pi(z)f)(x)=e^{ip\cdot(x-q/2)}f(x-q),\quad
 V f(z)=\langle\pi(z)g,f\rangle.
\]
The inner product is conjugate-linear in the first argument. Define
\[
 N(f)=\int|V f|\,dm,\qquad \mathcal E(f)=2^{-m}N(f).
\]
Admit nonzero \(f\in L^2(\mathbb R^m)\) with finite \(N(f)\), unless explicitly allowing zero packets in an intermediate decomposition. For unit vectors this is exactly Nie's normalized integrated Husimi amplitude; the coherent vacuum satisfies \(N(g)=2^m\) and \(\mathcal E(g)=1\).

For two vectors use
\[
 W(f,h)(x,p)=\pi^{-m}\int_{\mathbb R^m}
                   f(x+y)\overline{h(x-y)}e^{-2ip\cdot y}\,dy.
\]
Its absolute integrals use ordinary Lebesgue phase-space measure. Thus \(\int W_f=\|f\|_2^2\). The established bilinear inequality of Wang/Nistal, in this convention, is
\[
       \|W(f,h)\|_1\le B_m N(f)N(h),\qquad B_m=2^{-3m/2}.                  \tag{1}
\]
The numerical value is unchanged by passing to Nie's normalized-symbol convention, since the coordinate and density change preserves absolute integrals. We rederive this bound in §2 to fix normalization, without claiming novelty for it.

Nie's actual version 1.1 (December 31 2026) source, section “Compactness above the splitting threshold”, equation with source label ensemble, defines
\[
 \Lambda_m=\frac2\pi
   \sup_{\substack{\text{finite families}\\ f_1,\ldots,f_s}}
       \frac{\sum_{i,j=1}^s\|W(f_i,f_j)\|_1}
            {(\sum_{i=1}^s\mathcal E(f_i))^2}.                             \tag{2}
\]
The sums run over **ordered** pairs, including diagonal terms. This is a supremum over arbitrary finite lengths; vectors need not be normalized or distinct. It is exactly the number studied here. Nie proves it is the optimal escaping coefficient in the vanishing inequality of his Proposition labelled escape and Corollary labelled optimal; also
\[
                       \Lambda_m\le\lambda_m:=\frac{2^{1+m/2}}\pi.        \tag{3}
\]
The one-mode case has \(\lambda_1<1\); comparison of \(\Lambda_2\) with one is not decided by (3). His actual paper does not supply an effective global finite-Fock approximation of (2). No novelty is asserted for (2), (3), their physical interpretation, or their use in his earlier compactness theorem.

Let \(E_{m,K}\) be the span of tensor-product number states with multi-index \(\nu=(\nu_1,\ldots,\nu_m)\in\mathbb N^m\) and total excitation \(|\nu|=\nu_1+\cdots+\nu_m\le K\). Let \(\Lambda_{m,K}\) be the supremum (2) restricted to finite families in \(E_{m,K}\setminus\{0\}\), still of arbitrary length.

**Theorem 1.** Put
\[
 C_m=2^{m+3}m,\quad R\ge1,\quad S=2mR,\quad
 A=1+C_m/R,\quad
 \tau=2^m\sum_{k>K}\frac{S^k}{\sqrt{k!}}.
\]
For all integers \(K\ge0\),
\[
 \Lambda_{m,K}\le\Lambda_m
 \le \Lambda_{m,K}(A+\tau)^2+\lambda_m\tau(2A+\tau).                        \tag{4}
\]
If \(K+2\ge4S^2\), the explicit bound
\[
                      \tau\le\frac{2^{m+1}S^{K+1}}{\sqrt{(K+1)!}}           \tag{5}
\]
holds. In particular, for \(K\ge64m^2\),
\[
 0\le\Lambda_m-\Lambda_{m,K}\le
 \frac{8m\lambda_m[(C_m+1)^2+4C_m+5]}{\sqrt K}.                              \tag{6}
\]
For each integer \(m\ge1\), \(\Lambda_m\) is a computable real number: there is a finite algorithm, given \(m\) and any positive rational accuracy, producing a certified rational interval containing \(\Lambda_m\) of at most that length.

Thus if \(\Lambda_2<1\) (respectively \(\Lambda_2>1\)), a sequence of such certificates eventually proves the strict side. If \(\Lambda_2=1\) exactly, approximation alone need not decide equality. We do not assert that the coarse errors in (4)–(6) currently make the necessary cutoffs practical.

## 2. Bilinear and coherent synthesis facts

The Gaussian resolution of identity gives \(V^*V=I\) and \(\int|Vf|^2\,dm=\|f\|_2^2\), by Plancherel in \(p\) and then integration in \(q\). Its synthesis is
\[
                    V^*F=\int F(z)\pi(z)g\,dm(z).                          \tag{7}
\]
The reproducing kernel \(K(z,w)=\langle\pi(z)g,\pi(w)g\rangle\) has modulus \(e^{-|z-w|^2/4}\). Consequently \(N(V^*F)\le2^m\|F\|_1\) for integrable \(F\), and \(\|f\|_2\le N(f)\) by (7). The finite-\(N\) domain is complete: an \(N\)-Cauchy sequence is \(L^2\)-Cauchy, and the \(L^1(dm)\) transform limit necessarily equals a.e. the transform of the \(L^2\)-limit. The coherent atoms are continuous in \(N\) on phase space, by Gaussian dominated convergence on any compact parameter set. Thus (7) converges as a Bochner integral in \(N\) for integrable \(F\). These are standard Gaussian coherent synthesis identities; they suffice for all infinite sums below.

We recall the earlier sharp pair bound (1). By homogeneity take unit vectors \(f,h\). The balanced passive beam splitter sends their product to \(H(u,v)=f((u+v)/\sqrt2)h((u-v)/\sqrt2)\). Let \(\sigma\) be its reduction to the sum coordinate \(u\). Wigner marginal covariance gives
\[
 W_\sigma(\sqrt2 r)=2^m\int W_f(w)W_h(2r-w)\,d^{2m}w.
\]
The Moyal identity and displaced-parity overlap formula then give
\[
                   W_\sigma(\sqrt2 r)=\pi^m |W(f,h)(r)|^2.
\]
These normalizations follow directly by substituting the beam-splitter change of variables in the Fourier formula and using Moyal; the identities first hold for Schwartz functions and extend by \(L^2\) continuity of Wigner transforms and \(L^1\) continuity of their squared moduli. Thus \(W_\sigma\) is nonnegative. Its Husimi probability density \(Q_\sigma\) is convolution with the vacuum Wigner probability density. Integrated Jensen for the square root yields
\[
              2^m\pi^{m/2}\|W(f,h)\|_1
                    =\int\sqrt{W_\sigma}\le\int\sqrt{Q_\sigma}.
\]
The coherent slice \(H_z=(\langle z|\otimes I)H\) has Hilbert norm squared \(\langle z|\sigma|z\rangle\). Lieb–Solovej's bosonic order-half coherent-state inequality gives \(N(H_z)\ge2^m\|H_z\|_2\) for each slice (also valid for homogeneous nonunit vectors). Integrating against \(dm(z)\) and using the passive beam-splitter action on coherent labels, a unit-Jacobian orthogonal change of variables preserving the vacuum, gives \(2^m\int\|H_z\|_2\,dm(z)\le N(f)N(h)\). Since \(\int\sqrt{Q_\sigma}=(2\pi)^{m/2}\int\|H_z\|_2dm(z)\), (1) follows. This is the established Wang/Nistal bound and method, not a priority claim.

Most importantly, direct substitution of independent displacements in the Wigner integral gives
\[
 W(\pi(u)f,\pi(v)h)(r)
 =e^{i\theta+i\sigma_{\rm sp}(u-v,r)}
                W(f,h)\big(r-(u+v)/2\big),                                \tag{8}
\]
where \(\theta\) is constant and \(\sigma_{\rm sp}\) is the standard symplectic form up to an irrelevant overall sign. Its absolute integral is therefore invariant under **independent** choices of \(u,v\), as is \(N\) for each wavefunction. The complex absolute integral in (2) differs here decisively from real interference in the diagonal Wigner optimization.

## 3. Localizing and recentering an arbitrary family

For \(R\ge1\) and \(i\in\mathbb Z^{2m}\), define the tensor tent partition
\[
 \chi_i(z)=\prod_{\ell=1}^{2m}\max(1-|z_\ell/R-i_\ell|,0),
 \qquad z_i=Ri .
\]
It is nonnegative, sums to one, and each support lies in the radius-\(\sqrt{2m}R\) ball centered at \(z_i\). The one-dimensional partition has sum of absolute differences at most \(2|x-y|/R\): its active tents have sum of absolute derivatives \(2/R\) almost everywhere, so integrate along a segment. Subtracting tensor products a coordinate at a time and summing the nonnegative partition in all other coordinates gives
\[
 \sum_i|\chi_i(z)-\chi_i(w)|
       \le(2/R)\sum_\ell|z_\ell-w_\ell|
       \le(2\sqrt{2m}/R)|z-w|.                                            \tag{9}
\]

For \(f\) set \(F=Vf\), \(f_i=V^*(\chi_i F)\), and \(a_i=\int\chi_i|F|\,dm\). Then
\[
 f=\sum_i f_i \text{ in }N,\quad
 \sum_i a_i=N(f),\quad N(f_i)\le2^m a_i,\quad
             \sum_iN(f_i)\le(1+C_m/R)N(f).                                \tag{10}
\]
The first claims follow directly from (7) and absolute convergence. For the last, use the commutator identity
\[
       Vf_i-\chi_i F=(VV^*)(\chi_iF)-\chi_i(VV^*)F .
\]
The kernel of this commutator is \(K(z,w)(\chi_i(w)-\chi_i(z))\). Summing the \(L^1\) bounds and using (9) and Tonelli gives
\[
 \sum_i\|Vf_i-\chi_i F\|_1
 \le(2\sqrt{2m}/R)N(f)\int |z|e^{-|z|^2/4}\,dm(z)
 \le (C_m/R)N(f).
\]
For the last estimate, the Gaussian integral has mass \(2^m\) and after normalization the \(2m\) real coordinates are independent normals of variance two. Its mean radius is at most its RMS radius \(2\sqrt m\); hence the coefficient is at most \(2^{m+2}\sqrt2 m/R<C_m/R\). Adding \(\sum_i\|\chi_i F\|_1=N(f)\) proves (10). This is the explicit tensor tent version of the coherent synthesis localization used earlier by Nie in his compactness theorem.

Normalize an arbitrary finite family in (2) by a common scalar so that \(\sum_jN(f_j)=1\), and apply (10) to every member. Combine all packets into a countable family \(g_\alpha\), with coherent coefficient masses \(a_\alpha\). Then
\[
                  \sum_\alpha a_\alpha=1,\qquad
                  \sum_\alpha N(g_\alpha)\le A.                            \tag{11}
\]
Sesquilinearity, (1) and absolute convergence permit expansion of each original cross term and the triangle inequality:
\[
                  \sum_{i,j}\|W(f_i,f_j)\|_1
                        \le \sum_{\alpha,\beta}\|W(g_\alpha,g_\beta)\|_1. \tag{12}
\]
Now independently displace every packet's cell center to zero; denote the recentered packets \(u_\alpha\). By (8) every term on the right is unchanged. Weyl multiplication changes only phases of coherent synthesis coefficients; their masses and the \(N\)-norm budgets (11) stay the same. All coherent atoms now lie within the same fixed ball of radius \(\sqrt{2m}R\) about zero, regardless of the original centers, family size, or normalization of an individual packet.

## 4. Uniform Fock cutoff on all recentered packets

For the Gaussian norm of the one-mode number state \(h_j\) there is the explicit radial integral
\[
 N(h_j)=2^{1+j/2}\frac{\Gamma(1+j/2)}{\sqrt{j!}}\le 2^{1+j/2}.
\]
The inequality follows by Cauchy–Schwarz in the gamma integral, \(\Gamma(1+j/2)^2\le\Gamma(1)\Gamma(1+j)\). The \(m\)-mode tensor norm is multiplicative, hence \(N(h_\nu)\le2^{m+|\nu|/2}\).

A coherent atom at phase-space point \(z=(q,p)\) has usual complex label \(\beta=(q+ip)/\sqrt2\). Its number-state coefficient of \(h_\nu\) has absolute value \(e^{-|\beta|^2/2}|\beta^\nu|/\sqrt{\nu!}\), where \(\nu!=\prod_\ell\nu_\ell!\). Let \(\Pi_{m,K}\) be the orthogonal projection onto \(E_{m,K}\). With \(x_\ell=\sqrt2|\beta_\ell|\), the contribution of total excitation \(k\) to its \(N\)-norm tail is bounded by
\[
                     2^m\sum_{|\nu|=k}\frac{x^\nu}{\sqrt{\nu!}}.
\]
There are at most \(m^k\) multi-indices of weight \(k\) (each occurs as the multiplicity vector of a word of length \(k\), including the empty word). By Cauchy–Schwarz and the multinomial theorem,
\[
 \sum_{|\nu|=k}\frac{x^\nu}{\sqrt{\nu!}}
 \le m^{k/2}\left(\sum_{|\nu|=k}\frac{x^{2\nu}}{\nu!}\right)^{1/2}
 =\frac{(\sqrt m|x|)^k}{\sqrt{k!}}.
\]
For \(|z|\le\sqrt{2m}R\), \(|x|=|z|\), and \(\sqrt m|x|\le\sqrt2 mR\le S=2mR\). We obtain, uniformly over the common synthesis ball,
\[
      N((I-\Pi_{m,K})\pi(z)g)\le2^m\sum_{k>K}S^k/\sqrt{k!}=\tau.            \tag{13}
\]
The full coherent expansion converges absolutely in \(N\) by the same estimate and agrees with its ordinary Hilbert expansion. Applying the bounded synthesis integral (or approximating its integrable coefficients by simple functions) gives, for each recentered packet, \(v_\alpha=\Pi_{m,K}u_\alpha\) with
\[
 N(u_\alpha-v_\alpha)\le\tau a_\alpha,\qquad
 \sum_\alpha N(u_\alpha-v_\alpha)\le\tau,\quad
 \sum_\alpha N(u_\alpha)\le A,\quad\sum_\alpha N(v_\alpha)\le A+\tau.         \tag{14}
\]
One may justify the boundedness of the finite-rank projection on \(N\) separately from \(\|f\|_2\le N(f)\) and finiteness of the basis norms. Using the absolute synthesis mass \(a_\alpha\), not the normalized packet norm, is essential: individual coefficients may cancel and leave a very small packet.

If \(K+2\ge4S^2\), successive series terms of the tail in (13) have ratio at most \(1/2\), giving (5).

## 5. Global upper comparison and rate

Sesquilinearity and (1) give
\[
 \|W(u_\alpha,u_\beta)-W(v_\alpha,v_\beta)\|_1
 \le B_m\big[N(u_\alpha-v_\alpha)N(u_\beta)
              +N(v_\alpha)N(u_\beta-v_\beta)\big].
\]
Sum and apply (14):
\[
 \sum_{\alpha,\beta}\|W(u_\alpha,u_\beta)\|_1
 \le\sum_{\alpha,\beta}\|W(v_\alpha,v_\beta)\|_1+B_m\tau(2A+\tau).           \tag{15}
\]
All ordered-pair sums are absolutely convergent by (1). The possibly countable truncated family can be used in the definition of \(\Lambda_{m,K}\): apply the finite-family bound to increasing finite subfamilies, omit zero vectors, and pass to the limit of nonnegative pair sums. Thus
\[
        \frac2\pi\,4^m\sum_{\alpha,\beta}\|W(v_\alpha,v_\beta)\|_1
                 \le\Lambda_{m,K}\left(\sum_\alpha N(v_\alpha)\right)^2.
\]
The prefactor \((2/\pi)4^m\) times the original \(\sum_{i,j}\) equals the ratio of the original family in (2), since \(\sum_iN(f_i)=1\). Moreover \((2/\pi)4^mB_m=\lambda_m\). Combining (12), independent displacement invariance, (14)–(15), and the finite-truncation bound gives the original ratio at most
\(\Lambda_{m,K}(A+\tau)^2+\lambda_m\tau(2A+\tau)\).
Taking the supremum over all original finite families proves (4); its lower bound is the immediate domain restriction. No actual maximizing finite family has been presumed.

For the polynomial rate, take \(K\ge64m^2\) and choose \(R=\sqrt K/(8m)\ge1\). Then \(S=\sqrt K/4\), and \(K=16S^2\). The elementary factorial bound \(j!\ge(j/e)^j\) follows by integrating \(\log x\) below the sum of logarithms. Thus from (5),
\[
  \tau\le2^{m+1}\left(\frac{eS^2}{K+1}\right)^{(K+1)/2}
      \le2^{m+1}(3/16)^{(K+1)/2}
      \le2^{m-K}\le1/R.
\]
For the last inequality \(2^{K-m}\ge K\ge R\) when \(K\ge64m^2\); the exponential bound follows for instance by \(K-m\ge K/2\) and \(2^{K/2}\ge K\) for integers \(K\ge4\). Using \(\Lambda_{m,K}\le\lambda_m\), from (4) we get
\[
 0\le\Lambda_m-\Lambda_{m,K}
 \le\lambda_m[(A+\tau)^2-1+\tau(2A+\tau)]
 \le \frac{\lambda_m}{R}[(C_m+1)^2+4C_m+5].
\]
Here \(R\ge1\), \(A+\tau\le1+(C_m+1)/R\), and \(\tau\le1/R\). Substitute \(1/R=8m/\sqrt K\) to get (6).

## 6. Computable finite-dimensional ensemble supremum

Let \(\Sigma_{m,K}\) be the Hilbert-unit sphere in the finite-dimensional complex coefficient space \(E_{m,K}\). Every finite family in (2), restricted to this space, can after rescaling its individual members be expressed by points \(f_i\in\Sigma_{m,K}\) and weights \(w_i\ge0\), \(\sum_iw_i=1\), where each \(w_i\) is the original \(N\)-norm of that vector divided by the total \(N\)-norm. Conversely every finite weighted family on the sphere arises by choosing the original vector scaling to be \(w_i/N(f_i)\) and omitting zero weights. Thus
\[
 \Lambda_{m,K}=\sup_{\substack{\text{finite }f_i\in\Sigma_{m,K}\\
                                    w_i\ge0,\ \sum w_i=1}}
                     \sum_{i,j}w_iw_j\kappa(f_i,f_j),\quad
 \kappa(f,h)=\frac{2\,4^m}{\pi}
                  \frac{\|W(f,h)\|_1}{N(f)N(h)}.                           \tag{16}
\]
This is a continuous nonnegative symmetric kernel bounded by \(\lambda_m\) from (1) and \(W(h,f)=\overline{W(f,h)}\).

There is an explicit Lipschitz modulus on \(\Sigma_{m,K}\times\Sigma_{m,K}\) in the Hilbert norm. Indeed \(\|f\|_2\le N(f)\) gives the lower bound one on the unit sphere, while the number-state norm bound from §4 and Cauchy–Schwarz give
\[
 N(f-h)\le D_{m,K}\|f-h\|_2,\qquad
 D_{m,K}=\left(\sum_{|\nu|\le K} (2^{m+|\nu|/2})^2\right)^{1/2}.
\]
For \(\delta=\|f-f'\|_2+\|h-h'\|_2\), the numerator difference in (16) before its prefactor is at most \(B_mD_{m,K}^2\delta\) by (1) and sesquilinearity. The difference of the product denominators is at most \(D_{m,K}^2\delta\), hence so is their reciprocal difference since both are at least one. The numerator itself is at most \(B_mD_{m,K}^2\). Thus \((2\,4^m/\pi)B_m(D_{m,K}^2+D_{m,K}^4)\) is a valid Lipschitz constant.

Cover the sphere with a finite computable net of algebraic vectors to any prescribed mesh radius, for example an ordinary rational grid in the ambient Euclidean ball followed by normalization and a simple Euclidean approximation estimate. Replace every state of any finite family by a nearest net point, preserving its probability weight. The objective changes by at most twice its Lipschitz constant times the mesh radius, independently of the family's length because \(\sum_{ij}w_iw_j=1\). Coalesce weights of identical net points. Thus a net \(e_1,\ldots,e_\ell\) gives a two-sided approximation by the single finite simplex optimization
\[
           \max_{w_a\ge0,\ \sum_a w_a=1}\ 
                  \sum_{a,b=1}^{\ell} w_aw_b\kappa(e_a,e_b).               \tag{17}
\]
Its finite matrix entries are computable reals: the finite-Fock STFT amplitudes and complex cross-Wigner functions are explicit polynomial-Gaussian functions, so the absolute integrals can be computed with certified polynomial-Gaussian tail estimates, rational meshes on bounded boxes, and outward bounds on constants and normalization, as in [Q27]. The lower bound \(N(e_a)\ge1\) ensures stable division. Uniform entrywise rational error in the matrix incurs at most that error in (17). A rational mesh of the simplex provides a certified upper and lower bound because, for two weight vectors \(w,w'\),
\[
  \left|\sum_{a,b}(w_aw_b-w'_aw'_b)\kappa(e_a,e_b)\right|
                     \le2\lambda_m\|w-w'\|_{\ell^1}.
\]
Indeed expand \(w_aw_b-w'_aw'_b=(w_a-w'_a)w_b+w'_a(w_b-w'_b)\) and use the bounded kernel. There is no need to assert positive definiteness of the matrix, or use an optimization oracle. This proves computability of \(\Lambda_{m,K}\) despite the original unrestricted family length.

For the full threshold, given \(m\) and accuracy \(\varepsilon>0\), choose an integer \(K\ge64m^2\) with the explicit right side of (6) below \(\varepsilon/2\). Compute a rational enclosing interval of length at most \(\varepsilon/2\) for \(\Lambda_{m,K}\) using (16)–(17), and enlarge its upper endpoint by a rational rigorous bound at most \(\varepsilon/2\) from (6). This yields a certified interval for \(\Lambda_m\) of length at most \(\varepsilon\). Theorem 1 follows.

## 7. Source attribution and exact scope

- Zirun Nie, *Local stability and compactness for the Wigner–Husimi inequality*, December 17 2026 (v1.0), December 31 2026 (v1.1), actual immutable text https://github.com/GhoulRabbit/wigner-husimi-local/blob/b9f353ea6fc3bb8d655c07397b47046e53d482b5/paper.tex, section “Compactness above the splitting threshold,” equation labelled ensemble, Proposition labelled escape, Corollary labelled optimal, and final two-mode open comparison in Corollary labelled limit. The ensemble constant and its identification as the exact escaping threshold, and coherent localization by shifted cubes, are Nie's results. The new conclusion is its explicit global finite total-excitation approximation and computability.
- J. Nistal, *A sharp cross-Wigner–Husimi inequality and the failure of a multimode negativity conjecture*, December 4 2026, exact paper https://github.com/n1stal/conjecture-lab/blob/9c7da374c9c38715e5515e878fde47b40592238a/research/f19-wigner-husimi/paper/paper.pdf, and X. Wang's earlier November 27 2026 working note at immutable snapshot 0ba5e43c6aeda41ce8c7d10485e43a462e12779e, documented by https://openquantumproblems.com/p/F19. The sharp cross-Wigner estimate and its beam-splitter method are antecedents.
- Gagatsos arXiv:2611.30969, Conjecture 1, and Lieb–Solovej arXiv:1208.3632, actual Theorem 2.2, Eq. (6). The original one-mode diagonal sharp constant remains open.
- [Q27] *Effective finite-Fock approximation of the sharp one-mode Wigner–Husimi constant*, January 2 2027, immutable repository proof https://github.com/blakestone-x/math/blob/4f50fda60a0826336116cf3ca24656889032e68f/Mathematical-Physics/Gagatsos-Nie-Nistal-WignerHusimi-EffectiveGlobalFiniteFockApproximation-ComputableSharpConstant-PolynomialConvergence-20270102/proof.md (proof blob 1d80a4a086b6757dd7ad4e5af512388c77870745). Supplies the companion diagonal upper modulus and finite-dimensional integration procedure. The present ensemble argument is all-mode and simpler because independent displacements preserve both cross-Wigner absolute integrals and the Gaussian norm, so no real-interference averaging or coarse grouping is necessary.


No new numerical comparison of \(\Lambda_2\) with one is asserted. Obtaining that comparison remains a concrete open problem; the rigorous finite approximation here would certify either strict side if sufficiently quantitative numerical optimization became available and the value were not exactly one.


## Final verification receipt

The director, prior-art lane and discovery lane independently reconstructed the full 22,460-byte mathematical proof and each reported HARD. They checked the exact ordered-pair normalization of Nie's coefficient, bilinear beam-splitter/Moyal and Lieb–Solovej constants, independent displacement invariance of the complex cross-Wigner absolute integral, multidimensional Gaussian tent commutator and norm budget, cancellation-safe packet synthesis masses, multi-index total-excitation multinomial/Cauchy–Schwarz cutoff, countable-family monotone restriction and pair-error sum, quantitative rate constants, finite normalized-sphere mesh and arbitrary family-size probability simplex reduction. The direct actual Nie version 1.1 source paper.tex at immutable b9f353ea6fc3bb8d655c07397b47046e53d482b5 was checked: the equation ensemble and Proposition escape/Corollary optimal establish the exact original threshold and interpretation, and the section contains no effective global finite-Fock upper modulus; these original conceptual results are explicitly credited. Current targeted direct searches at 15:55 UTC January 2 for ensemble cross-Wigner splitting threshold, computable finite Fock and vanishing threshold total photon cutoff yielded only standard modulation-space compactness, restricted photon-cutoff estimates and unrelated results, not this quantitative ensemble theorem. Fresh preceding dual native rankings at 15:51 screened AIRR 5,404 live records and WRS 14,045-record fallback (403 live), finding no exact all-mode ensemble splitting threshold effective approximation. The closest WRS P004330 and P001218 concern Rényi-order obstruction and Laguerre/Fock operator norm approximation, not the ensemble threshold. Own direct main 7abb396f9b48e4896f4e8a63d397f2aec87b23d4 was screened through the complete nontruncated relevant recursive trees (Analysis 4,284; Functional-Analysis 351; Harmonic-Analysis 35; Math-Physics 162; Mathematical-Physics 3,737; Quantum-Information 777; notes 3,236; science 3,935; Papers 160/papers 89); broad Ensemble/Wigner/Husimi/splitting threshold/Fock cutoff/Gagatsos aliases found only unrelated Bia–Gagatsos quantum-estimation material. The one-mode diagonal companion [Q27] is a distinct exact theorem and pinned above to main 4f50fda6. Exact scope: all fixed mode counts, actual ordered-pair ensemble threshold of Nie, global upper finite total-excitation cutoff, explicit O_m(K^-1/2) convergence and computability despite unrestricted family size. No sign of the comparison Λ₂ versus one, no first splitting/compactness or pair-bound claim, no solution of the diagonal sharp-constant conjecture. Independent proof reconstruction is not external peer review or full Lean formalization.
