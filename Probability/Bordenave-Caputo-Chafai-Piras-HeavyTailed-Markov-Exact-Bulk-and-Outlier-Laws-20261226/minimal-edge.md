# Exact minimal outer bulk radius of the heavy-tailed stochastic Markov law

**Review status:** Independently internally mathematically audited; original frozen source SHA256 `59513e81a986d99826b025487b50301344b2c9bb223590b241f85ccbd05577a6`. No external peer review or settled priority.

Internally audited mathematical companion to the preceding full Remark 1.3 answer and outlier theorem. This exact edge is a direct application of a recent general criterion, not a new cavity method. Main sources: Bordenave–Caputo–Chafaï–Piras (BCCP), arXiv:1610.01836, Remark1.3, Theorems1.1,1.2,3.1, Proposition3.5 and Eq4.3; Heiny–Louvaris (HL), *Spectrum of non-Hermitian self-normalized random matrices with heavy tails*, arXiv:2611.17064, Theorem4.4 (fresh cavity criterion), Lemmas4.8–4.9 (related but different L2-normalized model). The prior criterion is essential and explicitly credited.

## Exact edge formula and phase
Under BCCP H1,H2, let mu_alpha be their limiting isotropic spectral probability law, 0<alpha<1. Its actual minimal outer support radius is
\[
 R_\alpha=\min_{1\le q\le2}
 \left(\frac{\Gamma(q-\alpha)}{\Gamma(q)\Gamma(1-\alpha)}\right)^{1/q}.\tag{1}
\]
This strengthens the containing disk sqrt(1−alpha) of the elementary proof. It does not assert all points in the disk belong to the support, nor extend the finite outlier theorem to radii below sqrt(1−alpha).

There is a unique interior transition alpha_* in (0,1), determined by
\[
 2[\psi(2-\alpha_*)-\psi(2)] = \log(1-\alpha_*).
\]
For 0<alpha≤alpha_* the minimum in (1) is at q=2 and R_alpha=sqrt(1−alpha). For alpha>alpha_* there is a unique interior minimizer 1<q_*<2 solving
\[
 q_*[\psi(q_*-\alpha)-\psi(q_*)]
 = \log\frac{\Gamma(q_*-\alpha)}{\Gamma(q_*)\Gamma(1-\alpha)};
\]
then R_alpha<sqrt(1−alpha). Here psi is the digamma function, psi_1 its derivative. Formula (1) implies both original endpoint limits: as alpha→0 the gamma ratio tends uniformly to 1 on [1,2], while as alpha→1 the bound by sqrt(1−alpha) tends to zero.

## Fresh recursion directly from the primary source
Fix radius r>0, Hermitization spectral parameter it, t>0. The BCCP resolvent trees T_hat^+(r), T_hat^−(r) are bipartite, so their diagonal resolvent entries at it are positive pure imaginaries; the same holds for the two cavity trees obtained by deleting the shift edge. BCCP Eq3.18 couples the two independent cavity variables hbar^+, hbar^− across the edge of weight −r. Set hbar^+=i/Q, hbar^−=i/P. All P,Q are finite and ≥t: diagonal cavity resolvent entries at it are strictly positive multiples of i, bounded by 1/t. The coupled actual diagonal entries are
\[
 h^- = i\frac Q{r^2+PQ}=iH,\qquad
 h^+ = i\frac P{r^2+PQ}=i\widehat H.
\]
Indeed substitute in Eq3.18 or invert the effective matrix with diagonal entries −iQ,−iP and off-diagonal −r. BCCP Eq3.19 (also Eq3.21, including explicit independence) gives
\[
 Q\stackrel d=t+\sum_{k\ge1}\zeta_k^2 H_k,
\]
where the PD(alpha,0) weights zeta are independent of the iid copies H_k of H. The copies can equivalently be generated from independent copies of the coupled pair (P,Q), independent of the entire weight family. Nothing about the dependent recursion for P is needed. This verifies the fresh recursion of HL Theorem4.4 for W_k=zeta_k².

Next EH=E\widehat H. For every finite n and any r,t>0, the positive imaginary diagonal block traces of the resolvent of
\[
 B_n(r)=\begin{pmatrix}0&M_n-rI\\(M_n-rI)^*&0\end{pmatrix}
\]
are equal because CC* and C*C have identical singular-value squares (C=M_n−rI). The source local convergence yields diagonal resolvent limits Eq3.5–3.6; permutation symmetry and the uniform 1/t resolvent bound transfer the trace equality to the limiting root expectations. This gives HL condition (73).

## Radial recovery: details with only source's a.e. logarithmic integrability
Define
\[
 \Phi_{n,t}(z)=\tfrac1{2n}\log\det[(M_n-zI)(M_n-zI)^*+t^2I],\quad
 \Phi_t(z)=\tfrac12\int\log(s^2+t^2)\,\nu_{\alpha,z}(ds).
\]
Here nu_{alpha,z} is the limiting singular-value law from BCCP Theorem1.1. For fixed t>0, E Phi_{n,t}(z)→Phi_t(z). The bounded lower tail is immediate since regularization bounds the integrand below by log t. The positive large-s tail is uniformly negligible: n^{-1}||M_n-zI||_F²≤(1+|z|)² deterministically, since each row is stochastic, and log(s²+t²)/s² tends to zero. The same second-moment bound passes to nu by truncation. On compact z sets, t≤1, Jensen also gives a common upper bound on these potentials. The finite regularized potentials are subharmonic: Cauchy–Binet expands the determinant as a sum of squared absolute values of holomorphic minors multiplied by positive powers of t, including a nonzero constant term. The log of that sum is subharmonic. For fixed t, the common upper and lower bounds on compacts and pointwise convergence give local L1 convergence of expected potentials, hence Phi_t is distributionally subharmonic. It is radial by the BCCP isotropy of the limiting singular-value law.

For r>0 its finite real derivative is
\[
 \partial_r\Phi_{n,t}(r)=-n^{-1}\Re\operatorname{Tr}[(CC^*+t^2I)^{-1}C].
\]
Equivalently this is the negative real part of the average entries of the off-diagonal resolvent block along matching row/column labels. Indeed (B_n−itI)^{-1}=(B_n+itI)(B_n²+t²I)^{-1}. The relevant matched root block converges to the coupled two-root block of BCCP's trees. To justify this explicitly, their Theorem3.1 is local operator convergence after relabeling on a common finitely-supported core, implying strong resolvent convergence by self-adjointness, as used for Eq3.5–3.6. The shifted-tree construction appends exactly the row/column matching edge of weight −r. Alternatively the matching image is forced under any convergent relabeling: the limiting root has one strictly negative entry −r and all others nonnegative (BCCP positive weight setting, real r>0), and the only potentially negative finite root entry is the matched entry M_{ii}−r. Convergence of this coordinate to −r forces eventual correspondence under the coupling. Thus the strong resolvent matrix element convergence applies also to this matched off-diagonal entry. The uniform operator norm bound 1/t permits expectation convergence. Inverting the effective two-root matrix with diagonal −iQ,−iP and off-diagonal −r gives off-diagonal entry −r/(r²+PQ). Consequently
\[
 r\,\frac d{dr}\Phi_t(r)= E\frac{r^2}{r^2+PQ}.
\tag{2}
\]
For precision, integrate the finite derivative identity over any compact radial interval and use dominated convergence by 1/t. The limiting expression is continuous in r: finite resolvents satisfy a Lipschitz bound |r−r'|/t² in operator norm by the resolvent identity, hence their expected matched entries and their pointwise limits do too. This justifies differentiation of the limiting identity, not merely a.e. differentiation.

As t↓0 the regularized potentials decrease a.e. to Phi(z)=int log(s)nu_{alpha,z}(ds), equal a.e. to int log|z−lambda|mu_alpha(dlambda) by BCCP Eq4.3, signs translated from their conventional negative potential. This follows by monotone convergence after subtracting the regularized integrand from the integrand at t=1; positive part integrability follows the second-moment bound. The unregularized potential is locally L1 (mu_alpha supported on the unit disk and |log|.| locally integrable uniformly over that disk). The common upper bound and Phi_t≥Phi a.e. give local L1 convergence Phi_t→Phi by dominated convergence; no uniform negative-moment estimate is required. Hence positive measures (2pi)^−1 Delta Phi_t converge vaguely to mu_alpha. For the radial regularized potential, its mass on the closed disk of radius r equals r Phi_t'(r) by radial distributional integration. There is no atom at zero, since the finite derivative bound 1/t passes to Phi_t by Lipschitz continuity also near zero; continuity of the right side of (2) on r>0 excludes radial atoms at positive r for the regularized law. The vague convergence on compact disks at continuity radii yields
\[
 1-F_\alpha(r)=\lim_{t\downarrow0} E\frac{PQ}{r^2+PQ}.
\]
This is precisely HL condition (74), verified using the original L1 row normalization and source's singular-value law rather than assuming it from the L2 model.

## Apply the prior criterion
HL Theorem4.4 states that under the verified three conditions the squared outer radius equals
\[
 \inf_{0<p\le1}\big(E\sum_kW_k^p\big)^{1/p}.
\]
PD(alpha,0) intensity integration, as in the main companion, gives E sum zeta_k^q = Gamma(q−alpha)/[Gamma(q)Gamma(1−alpha)] for q>alpha, and infinity for q≤alpha. With q=2p this yields R_alpha=inf_{0<q≤2}(E sum zeta^q)^{1/q}. For 0<q<1 the sum of q-th powers exceeds one almost surely (there are infinitely many strictly positive weights summing to one), while at q=1 it is one. At q=2 it equals 1−alpha<1. Hence the infimum is exactly the minimum in (1).

The phase calculation is elementary. Write L(q)=log Gamma(q−alpha)−log Gamma(q)−log Gamma(1−alpha), and h(q)=q L'(q)−L(q), so derivative of L(q)/q is h(q)/q². At q=1, h<0 since psi(1−alpha)<psi(1). Moreover h'=q[psi_1(q−alpha)−psi_1(q)]>0 by the strictly decreasing trigamma series. Thus there is a unique minimizing endpoint or interior zero as stated, according to the sign at 2. To prove unique interior alpha threshold, set beta=1−alpha and g(beta)=h(2)=2[psi(1+beta)−psi(2)]−log beta. Then beta g'(beta)=2 beta psi_1(1+beta)−1 is strictly increasing on (0,1): the series beta psi_1(1+beta)=sum_{n≥1} beta/(n+beta)² has every derivative (n−beta)/(n+beta)^3>0 there. Its limit at 0 is zero; at 1 twice the series exceeds one (e.g. psi_1(2)=pi²/6−1>1/2). Thus g decreases then increases, g(1)=0, g→infinity at 0, and its minimum is negative. Exactly one interior zero, with g<0 toward beta=1 and g>0 toward beta=0. This proves the stated transition.

## Independent elementary upper proof, not relying on HL
For q∈[1,2] and any finite matrix B, the absolute eigenvalues are weakly log-majorized by its singular values (Weyl multiplicative inequality), hence sum |lambda(B)|^q≤sum s_j(B)^q. Schur-Horn and concavity of x^{q/2} imply sum s_j(B)^q≤sum_i[(BB*)_{ii}]^{q/2}≤sum_{ij}|B_ij|^q. Apply B=M_n^k to obtain upper support bound (E sum zeta_j^q)^{1/q}, once the expected normalized entry q-power limit is known. The main proof already gives this for integer q≥1. For arbitrary q>1, regard the random entry probability measure n^{-1}sum_{ij}(M_n^k)_{ij} delta_{(M_n^k)_{ij}} on [0,1]. Its expectation has integer moments converging by that proof to the moments of a product of k independent variables with distribution x nu(dx) on [0,1]. Polynomial approximation identifies weak convergence on compact [0,1]. Test x^{q−1} to obtain the desired limit (E sum zeta_j^q)^k. The k→infinity bound then proves (1)'s upper half without HL. This gives an independent sanity check on the normalization; the exact lower bound still uses the credited prior cavity criterion.

## Scope and prior
This is an application of Heiny–Louvaris's 2026 general criterion to the earlier BCCP L1-Markov conjecture. It is not a claim of a new general support-edge method. Their explicit L2-normalized application has W summing to one, yielding radius one, unlike the present W=zeta² from L1 normalization. No exact earlier L1 application located by conventional searches, specialist gate incomplete. The elementary main outlier theorem remains unchanged and covers r>sqrt(1−alpha); no assertion for intermediate radii when the minimal edge is strictly smaller. No external review or priority settled.