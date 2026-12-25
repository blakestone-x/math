# The attractive Gaussian log gas: Askey–Wimp–Kerov equilibrium density and polynomial Gaussian fluctuations

**Candidate manuscript, 25 December 2026.** Independent mathematical and priority review required. The conclusion is for the static finite-particle Gibbs distributions, not for a uniquely specified collision dynamics or strong SDE. This distinction is necessary in the source question.

## 1. Exact problem and results

For \(N\ge2\) and real \(c>-1\), define the exchangeable probability density on \(\mathbb R^N\)
\[
 p_{N,c}(x)=Z_{N,c}^{-1}\exp[-\tfrac12\sum_{i=1}^N x_i^2]\prod_{i<j}|x_i-x_j|^{2c/N}. \tag{1}
\]
The normalization is finite and nonzero exactly for \(c>-1\) (proved below). For \(-1<c<0\) this is a weakly attractive logarithmic interaction. The positive-\(c\) version is the well-known Gaussian beta ensemble in the high-temperature regime; we credit the prior law and CLT there and do not present those as new.

The exact primary source is R. Allez, J.-P. Bouchaud, A. Guionnet, *Invariant beta ensembles and the Gauss–Wigner crossover*, arXiv:1205.3598v2 (2012), Eqs. (3), (11), (12), (18), and conjecture on printed p.5 (PDF pp.3–5). With \(\sigma=1\), (11) has outward-collision drift \(c/N\sum_{j\ne i}(\lambda_i-\lambda_j)^{-1}\), and the corresponding formal stationary density is Eq. (3) with \(\beta=2c/N\), exactly (1). The authors formally extend to negative \(c\) using unspecified infinitesimal collision pushes and predict the stationary one-point density remains their Eq. (18), the Askey–Wimp–Kerov (AWK) law, for \(c\in(-1,0]\). Our static theorem proves the conjectured equilibrium law for (1), but does not assert well-posedness, stationarity or uniqueness of the not-fully-specified attractive dynamics.

Let \(S_{N,k}=N^{-1}\sum_i x_i^k\), \(k\ge0\), so \(S_{N,0}=1\). Define \(m_0(c)=1,\ m_1(c)=0\) and
\[
 m_{r+1}(c)=r\,m_{r-1}(c)+c\sum_{p=0}^{r-1}m_p(c)m_{r-1-p}(c)\quad(r\ge1). \tag{2}
\]
All are polynomials in \(c\). The AWK probability law for \(c>-1\) has density
\[
 \rho_c(x)=\frac{1}{\sqrt{2\pi}\Gamma(1+c)\,|D_{-c}(ix)|^2}, \tag{3}
\]
where \(D_\nu\) is the parabolic cylinder function; its moments equal (2).

**Theorem 1 (static attractive law).** For every fixed \(c\in(-1,0)\), under (1) the empirical measure converges almost surely weakly and in every fixed moment to \(\rho_c(x)\,dx\), for any coupling of the arrays over \(N\). Every fixed mixed moment of the \(S_{N,k}\) converges to the corresponding product of \(m_k(c)\). If instead \(c_N>-1\) tends to \(-1\), the empirical measure tends almost surely weakly to the point mass at zero (for any coupling). For \(c\le-1\) the density (1) is not normalizable. Thus the formal collapsed endpoint must be approached through the integrable regime, not interpreted as an ordinary density at the endpoint itself.

**Theorem 2 (joint polynomial CLT in the attractive regime).** For fixed \(-1<c<0\), let
\[
 Z_{N,k}=\sqrt N(S_{N,k}-m_k(c)),\quad k\ge0 .
\]
For every finite collection of indices the joint laws and all joint moments converge to those of a centered real Gaussian vector with covariance \(C_{j,k}(c)\). These covariance coefficients are explicitly determined by \(C_{0,k}=0\), and for \(r\ge0,k\ge1\),
\[
 C_{r+1,k}
  = r C_{r-1,k}
     +2c\sum_{p=0}^{r-1}m_p(c) C_{r-1-p,k}
     +k m_{r+k-1}(c). \tag{4}
\]
Terms with \(r=0\) in the first two parts are interpreted as zero (no negative index). This defines a symmetric positive semidefinite covariance, as shown by the proof. For example \(C_{1,1}=1,\ C_{1,2}=0,\ C_{2,2}=2(1+c)\). By linearity it gives a joint Gaussian CLT for every fixed finite collection of polynomial observables, centered at their deterministic AWK integrals. No general smooth-test CLT, microscopic spacing law, extreme-value law or dynamical fluctuation process is claimed.

The proof makes no use of a tridiagonal positive-beta matrix model at negative \(c\). Instead it continues *unnormalized* integration-by-parts polynomial identities from a positive parameter region into the entire integrable complex half plane and then uses induction on total degree. This avoids undefined separate singular-collision drift terms at negative exponent.

## 2. Integrability and holomorphic continuation

We give a direct integrability argument, consistent with the classical Selberg–Mehta integral domain \(\operatorname{Re}(c/N)>-1/N\). Fix \(N\); on the strict ordering sector \(x_1<\cdots<x_N\) let \(t=x_1\) and \(g_i=x_{i+1}-x_i>0\) for \(i=1,\ldots,N-1\). The Jacobian is one. The change to \((t,g)\) is a nonsingular linear transformation, so the Gaussian controls \(\exp[-\kappa(t^2+\sum g_i^2)]\) for some \(\kappa_N>0\).

For a compact parameter set in \(\{\operatorname{Re}c>-1\}\), choose \(0\le a<2/N\) with \(2\operatorname{Re}(c)/N\ge-a\) throughout and a finite upper bound on that exponent. Each difference is a sum of consecutive gaps. If an interval contains a gap \(\ge1\), its negative-power factor is bounded by one and the positive powers by polynomial growth in all gaps. For intervals containing only gaps below one, their difference is at most \(N\) and at least their maximum gap; hence the absolute integrand is bounded by a constant times a polynomial times the product of maximum-gap negative powers \(-a\), times a Gaussian. This includes any fixed polynomial test factor; any extra growth powers can be absorbed into half the Gaussian.

Partition the domain into finitely many sectors according to which gaps are below one and their relative order. Write their order as \(0<h_1<\cdots<h_m<1\); assign each all-small interval to its largest gap. If \(e_\ell\) is the number of intervals assigned to \(h_\ell\), then \(\sum_{\ell\le r}e_\ell\le r(r+1)/2\): these intervals use only the \(r\) smallest gaps, whose consecutive runs of lengths \(k_1,\dots,k_s\) contain \(\sum k_i(k_i+1)/2\le r(r+1)/2\) intervals. The singular bound is \(\prod h_\ell^{-a e_\ell}\). Substitute \(h_i=\prod_{j=i}^m u_j\), \(u_j\in(0,1)\), with Jacobian \(\prod_j u_j^{j-1}\). The resulting integral is finite because every exponent is \(j-1-a\sum_{\ell\le j}e_\ell>-1\), by \(a(j+1)/2<1\) since \(j+1\le N\). The case no small gaps is trivial. The large-gap and location integrals are Gaussian integrable. Summing sectors and permutations proves domination of the unnormalized integrals with any fixed polynomial factors, locally uniformly on the complex half plane.

For noncollision configurations the unnormalized density \(\exp[-\sum x_i^2/2]\prod_{i<j}\exp[(2c/N)\log|x_i-x_j|]\) is entire in complex \(c\). The above locally uniform integrable domination, Fubini and Morera (or dominated holomorphic integration) prove that its integrals against every fixed polynomial are holomorphic for \(\operatorname{Re}c>-1\). No division by a possible complex partition zero is needed when extending identities. For real \(c>-1\) the mass is strictly positive and finite, giving (1).

Conversely, for \(c\le-1\), split the center-of-mass coordinate and polar coordinates in its orthogonal \((N-1)\)-dimensional space. Restrict center to a bounded interval, radius \(r\in(0,1)\), and angular directions to a compact positive-surface-measure set separated from all collision hyperplanes (for dimension 1 these are the two noncollision directions). The Vandermonde power scales as \(r^{c(N-1)}\), uniformly up to finite positive angular factors; Gaussian is bounded below. The radial integral has exponent \((N-1)(1+c)-1\le-1\), hence diverges. This proves the exact normalization boundary. At \(N=1\) there is no interaction and no such boundary, which is why \(N\ge2\) was specified.

## 3. Exact polynomial loop identity

For a symmetric polynomial \(G(x)\) and integer \(r\ge0\) we claim
\[
 E\left[\sum_i x_i^{r+1}G\right]
 =r E\left[\sum_i x_i^{r-1}G\right]
 +E\left[\sum_i x_i^r\partial_iG\right]
 +\frac{2c}{N} E\left[\sum_{i<j}
          \frac{x_i^r-x_j^r}{x_i-x_j}G\right]. \tag{5}
\]
For \(r=0\) the first part and pair difference are zero. First prove for real \(c>N/2\), where every density factor at collision has power \(>1\), so the product is continuously differentiable with vanishing boundary terms at collisions; Gaussian times polynomial controls integration at infinity (equivalently cutoff then limit). Integrate each coordinate derivative of \(x_i^r G\) times density, and use the logarithmic derivative \(-x_i+(2c/N)\sum_{j\ne i}(x_i-x_j)^{-1}\) off collisions. Sum in \(i\); the displayed pair quotient is the polynomial \(\sum_{p=0}^{r-1}x_i^p x_j^{r-1-p}\) (zero for \(r=0\)). Thus after summation every integrand in (5) is an ordinary polynomial times unnormalized density, not a singular quotient. Multiply by the partition factor and extend the identity to all \(\operatorname{Re}c>-1\) by the holomorphic identity theorem of Section 2. Dividing by the positive real partition yields (5) for all real \(c>-1\). This continuation is legitimate for each fixed \(N\) and polynomial G; no limit interchange in \(N\) is involved.

Write \(S_k=S_{N,k}\) for brevity. For \(G=\prod_{\ell=1}^q S_{k_\ell}\) with \(k_\ell\ge1\), (5) divided by \(N\) gives
\[
 \begin{aligned}
 E[S_{r+1}G]
 &=r(1-c/N)E[S_{r-1}G]
   +c\sum_{p=0}^{r-1}E[S_p S_{r-1-p}G]\\
 &\qquad+\frac1N\sum_{\ell=1}^q k_\ell
        E[S_{r+k_\ell-1}G_{-\ell}], \tag{6}
 \end{aligned}
\]
where \(G_{-\ell}\) omits that factor, and \(r=0\) uses the earlier convention. The pair quotient identity follows by summing over ordered pairs and subtracting diagonals:
\[
 2\sum_{i<j}\frac{x_i^r-x_j^r}{x_i-x_j}
 = N^2\sum_{p=0}^{r-1}S_p S_{r-1-p}-NrS_{r-1}.
\]
The derivative of each \(S_k\) is \(k x_i^{k-1}/N\). These give (6) exactly, including the coefficient \(-cr/N\).

Assign degree \(k\) to \(S_k\). Every term on the right of (6) has total degree two less than its left. Degree zero is a constant since \(S_0=1\); at degree one \(ES_1=0\). Thus all mixed expectations are polynomials in \(c,1/N\) recursively bounded for fixed degree and \(c\) in a compact interval in \((-1,\infty)\) (the formal coefficients themselves extend to all c). For fixed \(c\), induction gives convergence to the product of \(m_k(c)\) using (2): the \(1/N\) terms vanish and the remaining recurrence is satisfied by the product. In particular \(E S_k\to m_k\), \(E S_k^2\to m_k^2\). The same statements hold with a varying real \(c_N\to c_*\ge-1\) staying in the integrable range, interpreting \(m_k\) by its polynomial extension at \(-1\). For fixed \(c\), errors in each uncentered mixed moment are \(O(N^{-1})\), by polynomial form. As a check \(ES_2=1+c-c/N\) follows directly from (6).

## 4. Identification of the limiting AWK law

We verify the moment sequence without using an inversion of a limiting singular PDE. Define the formal moment series \(F_c(z)=\sum_{k\ge0}m_k(c)z^k\). Equation (2) is precisely
\[
 F_c=1+z^2(F_c+zF_c'+cF_c^2).
\]
The formal solution with constant term 1 is unique coefficient by coefficient. For \(c>-1\), put \(d=c+1\) and \(H=(1-1/F_c)/(d z^2)\); its constant term is 1 because \(m_1=0,\ m_2=1+c=d\). Then \(F_c=(1-dz^2H)^{-1}\), \(F_c'=d(2zH+z^2H')F_c^2\). Substitute into the displayed equation and divide by \(d z^2 F_c^2\); the result is
\[
 H=1+z^2(H+zH'+dH^2).
\]
By uniqueness \(H=F_{c+1}\). Therefore
\[
 F_c(z)=\frac1{1-(1+c)z^2F_{c+1}(z)},
\]
and iteration gives the formal Stieltjes continued fraction with successive positive Jacobi recurrence coefficients \(1+c,2+c,\ldots\). This is exactly the moment series for monic associated Hermite polynomials \(P_n\) with recursion
\[
 P_{-1}=0,\ P_0=1,\quad P_{n+1}(x)=xP_n(x)-(n+c)P_{n-1}(x).
\]
For clarity, this continued fraction also follows directly from multiplication by \(x\) in the polynomial basis, with each length-\(2k\) path from index 0 back to 0 a Dyck path, its downstep from height \(j\) weighted by \(j+c\). Decompose each path into first-return excursions to obtain the continued fraction; the coefficient is the moment by orthogonality of \(P_n\) to \(P_0\) for \(n>0\).

Askey–Wimp's associated Hermite orthogonality theorem (1984, §4, Proc. Roy. Soc. Edinburgh A 96:15–37), reproduced explicitly in NIST DLMF 18.30.12–15 for \(c>-1\), gives \(H_{n+1}(y;c)=2yH_n(y;c)-2(n+c)H_{n-1}(y;c)\) and orthogonality weight \(|U(c-1/2,i\sqrt2\,y)|^{-2}\), norm at \(n=0\) equal to \(\sqrt\pi\Gamma(c+1)\). Here \(U(a,z)=D_{-a-1/2}(z)\). Rescaling \(x=\sqrt2\,y\), \(P_n(x)=2^{-n/2}H_n(x/\sqrt2;c)\), gives the recursion above and the normalized probability density (3), valid in the required negative range. Consequently the moments (2) are exactly those of (3). Determinacy also follows directly: the \(2k\)-moment is a sum over at most \(4^k\) Dyck paths with \(k\) downsteps of weight at most \(k+|c|+1\), so \(m_{2k}\le 4^k(k+|c|+1)^k\) and \(\sum m_{2k}^{-1/(2k)}=\infty\), the Carleman criterion. At \(c=0\) this is standard Gaussian. At \(c=-1\), the polynomial sequence (2) has all positive-degree moments zero by induction from \(m_1=m_2=0\), corresponding to the point mass at zero, not a finite-\(N\) normalized attractive density at that endpoint.

## 5. Centered recurrence and Gaussian fluctuations (all joint moments)

Let \(Z_k=\sqrt N(S_k-m_k(c))\) with \(Z_0=0\). For \(G=\prod_{\ell=1}^q Z_{k_\ell}\) with \(k_\ell\ge1\), use (5) again, now with \(\partial_iZ_k=k x_i^{k-1}/\sqrt N\). Subtract \(m_{r+1} E G\) using (2) (for \(r=0\), \(m_1=0\)) and multiply by \(\sqrt N\). Expanding \(S_k=m_k+Z_k/\sqrt N\) gives exactly
\[
 \begin{aligned}
 E[Z_{r+1}G]
 &=r E[Z_{r-1}G]+2c\sum_{p=0}^{r-1}m_p E[Z_{r-1-p}G]
   +\sum_{\ell=1}^q k_\ell m_{r+k_\ell-1}E[G_{-\ell}]\\
 &\quad+\frac{c}{\sqrt N}\sum_{p=0}^{r-1}E[Z_p Z_{r-1-p}G]
       -\frac{cr}{\sqrt N}E[S_{r-1}G]
       +\frac1{\sqrt N}\sum_{\ell=1}^q k_\ell
             E[Z_{r+k_\ell-1}G_{-\ell}]. \tag{7}
 \end{aligned}
\]
Again first terms that would use negative index for \(r=0\) are zero, as is the corresponding sum; terms with \(Z_0\) are zero. All terms after expanding the single remaining \(S_{r-1}=m_{r-1}+Z_{r-1}/\sqrt N\) have total degree (degree of \(Z_k\) is \(k\)) at most the left degree minus two. Hence induction proves uniform boundedness of every fixed centered joint moment for \(N\ge2\), and also its convergence as \(N\to\infty\): all remainder terms in the second line vanish, leaving a triangular recurrence for the limiting moments \(L\). This proof works uniformly for \(c\) in any bounded interval contained in \((-1,\infty)\), even approaching \(-1\), because at each fixed degree (2) and the finite recurrence coefficients are bounded on that interval. Degree zero is 1, degree one zero (\(EZ_1=0\) by (7) with empty G); any constant-index factors are handled directly.

In particular all limiting means \(L(Z_k)=0\), by induction, since the leading linear terms reduce the degree and the derivative sums are absent for \(G=1\). The covariance \(C_{r+1,k}=L(Z_{r+1}Z_k)\) satisfies exactly (4) by taking \(q=1\). This matrix is symmetric because every finite covariance-limit pair is symmetric, and positive semidefinite because for finite scalar \(\lambda_i\), \(\sum_{ij}\lambda_i\lambda_j C_{ij}=\lim_N E(\sum_i\lambda_i Z_i)^2\ge0\). Thus a centered Gaussian family with this covariance exists (any finite index submatrix specifies its marginal consistently).

To verify that all limiting joint moments are its Wick moments, induct on total degree and apply the Gaussian pairing recursion to its leading factor \(Z_{r+1}\):
\[
 {\rm Wick}(Z_{r+1}\prod Z_{k_\ell})
 = \sum_{\ell}C_{r+1,k_\ell}\,
        {\rm Wick}(\prod_{h\ne\ell}Z_{k_h}).
\]
Insert (4). The terms \(r C_{r-1,k_\ell}\) and \(2c\sum_p m_p C_{r-1-p,k_\ell}\) are exactly the leading-recursion terms \(r\,{\rm Wick}(Z_{r-1}G)\) and \(2c\sum_p m_p\,{\rm Wick}(Z_{r-1-p}G)\) by the same pairing rule; the terms \(k_\ell m_{r+k_\ell-1}\) are the last contributions on the first line of (7). Thus Wick moments satisfy precisely the triangular limiting recurrence, with the same degree-zero/one initial conditions. Uniqueness by induction proves convergence of all joint moments. For distribution convergence in every finite dimension, any linear combination has all moments tending to the corresponding one-dimensional Gaussian moments, with tightness from second moments and moment determinacy of a Gaussian (including variance zero); the method of moments and Cramér–Wold theorem apply. This proves Theorem 2. Centering by \(ES_k\) instead of \(m_k\) is equivalent for fixed c since (6) gives bias \(O(1/N)\).

## 6. Almost-sure empirical convergence and the attractive collapse endpoint

For each fixed \(k\), (7) gives \(E Z_k^4=O(1)\). Thus \(P(|S_k-m_k|>\epsilon)\le C_{k,c}/(\epsilon^4 N^2)\), summable in \(N\); Borel–Cantelli yields almost sure convergence of every fixed moment simultaneously, requiring no independence between arrays at different sizes. On this probability-one event the empirical measures are tight by their second moments. Any weakly convergent subsequence has all moments equal to (2), by uniform bounds on higher even moments of the same empirical measures, which furnish uniform integrability of lower powers. Carleman determinacy in Section 4 identifies the only limit, giving almost-sure weak convergence.

If \(c_N\to-1\) from above, the same finite recurrences and their uniformly bounded centered fourth moments on \([-1,0]\) apply, since their coefficients are polynomials and no division by \(1+c\) is used in (6),(7). Borel–Cantelli gives \(S_{N,2}-m_2(c_N)\to0\) almost surely, hence \(S_{N,2}\to0\). Nonnegativity of the empirical second moment then forces weak convergence to \(\delta_0\). This verifies a rigorous static collapsed endpoint limit while Section 2 proves non-normalizability at the exact finite-size endpoint and beyond. This does not decide collision-induced dynamical collapse mechanisms.

## 7. Prior and review scope

Primary positive-temperature context: Allez–Bouchaud–Guionnet 2012 (source above), Nakano–Trinh *Gaussian beta ensembles at high temperature: eigenvalue fluctuations and bulk statistics* arXiv:1611.09476, which proves positive high-temperature Gaussian fluctuations and bulk Poisson results; Trinh and coauthors' moment-process CLTs for beta Dyson/Laguerre motions; and subsequent high-temperature transfer-operator and Markov–Krein approaches. These positive-\(c\) results and moment/loop techniques are credited. The paper's claimed extension is the actual integrable negative-\(c\) static law and joint all-polynomial CLT, using holomorphic continuation of *finite-N polynomial* identities so singular attractive collisions are not mishandled. The 2012 density formula is a prediction for a specific formal equilibrium; no assertion is made that every possible collision convention has this stationary law.

Priority search: direct WRS exact 1205.3598, title/summary 'negative beta Gaussian log gas Askey Wimp Kerov', 'attractive Gaussian ensemble negative temperature central limit', and fulltext 'Allez Bouchaud negative c Askey Wimp Kerov' returned zero on 25 December 2026. Indexed searches found the original conjecture and positive-temperature CLTs, as well as different attractive log-gas problems on tori; no exact matching negative-c static AWK+CLT theorem was found in the checked results. This is provisional, not a global priority guarantee. Independent audit should focus on complex-domain domination, polynomial loop continuation, all degree recursions and normalization (3), including the distinction from actual SDE. No formal Lean or external review is claimed.
