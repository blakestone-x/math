# A Hermite-tail phase criterion for preservation of bulk random-feature spectral powers

Blake Stone — mathematical research note, 31 December 2026

## Abstract

We extract a general phase criterion from the dyadic Hermite profile method for Gaussian random features. Let the input covariance eigenvalues have power exponent \(\alpha>1\), and suppose the activation's normalized Hermite energy tails on compact preactivation variance intervals have stretched-exponential exponent \(\gamma>0\). If \(\alpha\gamma<1\), matching upper and lower tail bounds imply the fractional-rank spectral law
\[
        \lambda_{\lfloor\theta d\rfloor}
              =d^{-1}\exp[-\Theta((\log d)^{\alpha\gamma})]
\]
with probability tending to one. If \(\alpha\gamma>1\), a one-sided upper Hermite-tail estimate and a nonvanishing linear Hermite coefficient imply instead \(\lambda_{\lfloor\theta d\rfloor}=d^{-\alpha+o_P(1)}\), provided the input dimension is at least the feature width. These are distinct bulk regimes governed by the combined activation-regularity and input-covariance parameter. There is no general conclusion at \(\alpha\gamma=1\). This criterion includes tanh/logistic with \(\gamma=1/2\), as in the preceding notes, and also shows bulk power-law preservation for the error function for every \(\alpha>1\) from its explicit geometric Hermite energy tail. The hypotheses do not require homogeneity or analyticity of the activation.

## 1. Model, hypotheses and the phase theorem

Let \(d\to\infty\) be the feature width, \(v=v(d)\) the input dimension, \(w_1,\ldots,w_d\) independent standard Gaussian vectors in \(\mathbb{R}^v\), and \(X\sim N(0,H_d)\) independent of the sketch. The deterministic covariance is positive definite with eigenvalues in decreasing order satisfying
\[
        c_- i^{-\alpha}\le h_i\le c_+ i^{-\alpha},
          \qquad 1\le i\le v,\qquad \alpha>1,
 \tag{1}
\]
for fixed \(0<c_-\le c_+<\infty\). For a fixed measurable real activation \(f\), define
\[
  \Phi_W(X)=(f(w_1^\top X),\ldots,f(w_d^\top X))^\top,
  \quad K_d=d^{-1}E_X[\Phi_W(X)\Phi_W(X)^\top],
  \quad K_d^{\mathrm{c}}=d^{-1}\operatorname{Cov}_X(\Phi_W(X)).
 \tag{2}
\]
The expectation in (2) is over the Gaussian input only; all probabilities in the theorem are over the Gaussian sketch. The normalization is the same as Paquette–Xiao–Zhu [PXY], not a sample covariance of finitely many input observations.

For \(Z\sim N(0,1)\) and \(s>0\), let
\[
        a_k(s)=E[f(\sqrt s Z)\mathrm{He}_k(Z)]/\sqrt{k!},
        \qquad \tau_L(s)=\sum_{k\ge L}|a_k(s)|^2,
 \tag{3}
\]
where \(\mathrm{He}_k\) are the probabilists' Hermite polynomials. We impose the following common compact energy condition:
- \(f(\sqrt s\,\cdot)\in L^2(N(0,1))\) for every \(s>0\), and for every compact interval \(J\subset(0,\infty)\),
\[
               \sup_{s\in J}\sum_{k\ge0}|a_k(s)|^2<\infty .
 \tag{E}
\]
This guarantees all the finite-width second moments at positive sampled variances exist; a global uniform expectation over the sketch is not required for our argument.

For exponent \(\gamma>0\), the compact uniform upper tail condition is
\[
 \begin{gathered}
  \text{for each compact interval }J\subset(0,\infty)
    \text{ there are }C_J,c_J>0,L_J<\infty \text{ with}\\
                  \tau_L(s)\le C_J e^{-c_J L^\gamma}
                           \quad(s\in J,\ L\ge L_J).
 \end{gathered}
 \tag{U}
\]
The corresponding compact uniform lower tail condition is
\[
 \begin{gathered}
    \text{for each compact interval }J\subset(0,\infty)
      \text{ there are }c_J',C_J'>0,L_J'<\infty \text{ with}\\
                  \tau_L(s)\ge c_J' e^{-C_J' L^\gamma}
                           \quad(s\in J,\ L\ge L_J').
 \end{gathered}
 \tag{L}
\]
The lower condition is on the whole energy tail, so parity gaps or vanishing individual coefficients are permitted. For the power-preservation regime only, use also
\[
            \inf_{s\in J}\frac{|a_1(s)|}{\sqrt s}>0
                  \quad\text{for every compact }J\subset(0,\infty).
 \tag{N}
\]

**Theorem (Hermite-tail phase criterion).** Let \(j_d/d\to\theta\in(0,1)\) be any deterministic fractional-rank sequence.

1. If \(v\ge c_0\log d\) for fixed \(c_0>0\), \(\alpha\gamma<1\), and (E), (U), (L) hold, then there exist constants \(0<c\le C<\infty\) such that for \(K=K_d\) or \(K_d^{\mathrm{c}}\),
\[
 P\!\left\{
        \frac1d e^{-C(\log d)^{\alpha\gamma}}
          \le \lambda_{j_d}(K)
          \le\frac1d e^{-c(\log d)^{\alpha\gamma}}
       \right\}\longrightarrow1 .
 \tag{4}
\]
In particular \(\log\lambda_{j_d}(K)/\log d\to-1\) in probability, and the input power \(-\alpha\) cannot hold in this fractional-rank bulk, even up to arbitrary fixed powers of \(\log d\).

2. If \(v\ge d\), \(\alpha\gamma>1\), and (E), (U), (N) hold, then there is a constant \(c>0\) with \(P(\lambda_{j_d}(K)\ge c d^{-\alpha})\to1\); for every \(\eta>0\),
\[
                P(\lambda_{j_d}(K)\le d^{-\alpha+\eta})\to1 .
 \tag{5}
\]
Hence \(\log\lambda_{j_d}(K)/\log d\to-\alpha\) in probability. Condition (L) is not needed for this preservation result, only a tail upper bound at some exponent \(\gamma\) with \(\alpha\gamma>1\).

Both statements hold for the raw and centered versions in (2). They are uniform over the input spectrum and dimension sequences satisfying the stated bounds, with constants allowed to depend on the fixed activation, covariance bounds, rank fraction and tail interval constants. On any fixed compact fractional-rank range inside \((0,1)\), the same bounds hold simultaneously by monotonicity and checking the endpoints. The stretched-log estimate (4) is a comparison of logarithmic rates, not a leading multiplicative constant; (5) is a power statement, not an exact logarithmic correction. The criterion leaves \(\alpha\gamma=1\) unresolved in general and does not determine the head or exact least eigenvalue.

The result abstracts the two smooth activation phases established in companion notes [T], [TS], [A]. Their subspace and angular mechanisms are not activation-specific. In this note we state the precise general hypotheses, identify which tail direction is used in each bound, and give a separate explicit erf application. This is not a new claim for the already established individual tanh/logistic cases. The source [PXY, arXiv:2603.14578v2] proves polynomial spectral preservation and leaves general activation extensions open; the theorem addresses a distinct nonpolynomial class at fractional ranks under the same Gaussian model.

## 2. Common Gaussian representation and selected columns

By deterministic rotation to the eigenbasis of \(H_d\), the Gaussian sketch columns retain their joint law. Put \(u_i=\sqrt{h_i}w_i\), \(s=\|u\|^2\), \(e=u/\sqrt s\) and \(q_i=e_i^2=h_iw_i^2/s\) for one generic column. The feature vector in the real Hilbert space \(\mathcal{H}_v=L^2(N(0,I_v))\) is \(F_w(Z)=f(u^\top Z)\), \(Z\sim N(0,I_v)\), with representation
\[
           F_w(Z)=\sum_{k\ge0}a_k(s)
                            \mathrm{He}_k(e^\top Z)/\sqrt{k!}.
 \tag{6}
\]
Positive variance holds almost surely. For jointly standard Gaussian coordinates of correlation \(\rho\), Mehler's orthogonality identity gives
\[
            (K_d)_{ij}
              =d^{-1}\sum_{k\ge0}
                     a_k(s_i)a_k(s_j)\langle e_i,e_j\rangle^k .
 \tag{7}
\]
All pairs have absolutely convergent coefficient sums by Cauchy–Schwarz and (E). Distinct degrees are orthogonal in Gaussian \(L^2\), so the Gram of any degree subset is positive semidefinite; the centered version only drops degree zero. The normalized multivariate Hermite polynomial expansion of [C1, Eq. (16)] gives exactly multinomial occupancy probabilities from \(k\) draws of \(q_i=e_i^2\) upon squaring the degree-\(k\) coefficients in (6).

Two Gaussian selection facts, already proved in the companions, are independent of the activation. Uniformly under (1), \(s\ge c_-w_1^2\) and \(Es\le c_+\sum_{i\ge1}i^{-\alpha}<\infty\). Hence for any fixed \(\epsilon_0>0\) there exists a compact variance interval \([s_-,s_+]\subset(0,\infty)\) with probability at least \(1-\epsilon_0/2\), uniformly in \(v,H_d\). Partition coordinates into dyadic bins \(I_t=\{2^t,\ldots,2^{t+1}-1\}\cap\{1,\ldots,v\}\), nominal lengths \(L_t=2^t\), and let \(B(w)=\sup_t L_t^{-1}\sum_{i\in I_t}w_i^2\). The chi-square union estimate in [C2, Eq. (9)] gives \(P(B>x)\le Ce^{-x/8}\), \(x\ge4\), uniformly over dimension and including partial bins, since \(\chi^2_{L_t}\) dominates any partial-bin square sum. Thus by choosing \(B_+\) large, the selected-column event
\[
                    \mathfrak{G}=\{s\in[s_-,s_+],\ B\le B_+\}
 \tag{8}
\]
has probability at least \(1-\epsilon_0\). On it all normalized bin masses satisfy
\[
              p_t=\sum_{i\in I_t}q_i\le C_0 L_t^{1-\alpha}.
 \tag{9}
\]
The bound follows by multiplying the nominal block length \(L_t\) by its Gaussian square-sum constant, the upper eigenvalue \(c_+L_t^{-\alpha}\), and \(s_-^{-1}\). Independent column indicators imply that for any \(\epsilon_0<\theta/8\), with probability tending to one, at most \(\theta d/4\) columns fail (8). The proof may choose a different compact interval for its lower bound.

## 3. Lower estimates in the two regimes

### 3.1. Lower stretched-log bound when the Hermite tail has (L)

Assume \(v\ge c_0\log d\). Fix \(\theta<\theta_1<1\), and select a compact norm interval of probability exceeding \(\theta_1\) by a fixed positive margin. The logarithmic angular separation estimate in [C1, §3 and Eq. (12)] yields, with probability tending to one, a selected set \(\mathcal{I}\) of at least \(\theta_1 d\) columns, all of those norms, whose distinct normalized correlations satisfy
\[
                  |\rho_{ij}|:=|\langle e_i,e_j\rangle|
                 \le 1-c_a r^{1-\alpha},
          \qquad r=\min(v,\lceil\log d\rceil)\asymp\log d.
\]
This is the bound proved by conditional projection of one column onto the orthogonal complement of another in the first \(r\) eigencoordinates, and a chi-square lower tail whose rate can be made large enough for a union over all ordered pairs. In particular it does not assume pair independence or that column selection preserves their Gaussian conditional law.

Let \(L_*=\lceil 4c_a^{-1}r^{\alpha-1}\log d\rceil\asymp(\log d)^\alpha\). Then \(|\rho_{ij}|^{L_*}\le d^{-4}\) for every distinct selected pair. The degree-\(\ge L_*\) principal tail Gram \(T\) has diagonal \(d^{-1}\tau_{L_*}(s_i)\). Under (L) these entries are positive on selected norms. Normalize by \(D=\operatorname{diag}(\sqrt{\tau_{L_*}(s_i)})\), as in [T, Eq. (15)]. The relative matrix \(dD^{-1}TD^{-1}\) has diagonal one and off-diagonal magnitudes at most \(|\rho_{ij}|^{L_*}\) by coefficient Cauchy–Schwarz. Thus Gershgorin gives it a least eigenvalue at least \(1-d^{-3}\). Reversing the congruence and using (L) yields
\[
       T\succeq(1-d^{-3})d^{-1}D^2
              \succeq c\,d^{-1} e^{-C L_*^\gamma}I.
\]
The remaining components are positive semidefinite. Principal interlacing and the fact \(j_d\le|\mathcal{I}|\) with probability tending to one give
\[
         \lambda_{j_d}(K)\ge c d^{-1}
                         e^{-C(\log d)^{\alpha\gamma}}
                     \quad\text{with probability tending to one}.
 \tag{10}
\]
Absorb the positive multiplicative constant into the exponential for large \(d\). This estimate is used for the first case of the theorem and does not rely on homogeneity, \(a_1\ne0\), or a global bound on \(f\). Centering leaves the degree tail intact.

### 3.2. Lower power bound when the linear coefficient obeys (N)

Assume instead \(v\ge d\), and select a compact variance interval with complement probability as small as needed. In the degree-one Gram on this selected principal block, with entries \(d^{-1}a_1(s_i)a_1(s_j)\rho_{ij}\), factor the real diagonal as \(a_1(s_i)/\sqrt{s_i}\) and use the linear Gram \(d^{-1}W^\top H_dW\). By (N) the absolute values of all selected diagonal factors are bounded below by a positive constant; signs are immaterial since conjugation by a diagonal sign matrix is orthogonal.

The Gaussian rectangular lower estimate proved in [A, §5] shows that for each fixed \(\rho\in(0,1)\), the first \(r'=\lfloor\rho d\rfloor\) rows of \(W\), acting transposed on \(\mathbb{R}^{r'}\), have smallest singular value at least \(a_\rho\sqrt d\) with probability tending to one. That argument uses a Gaussian operator-norm net and a small-ball net over the smaller sphere; the positive gap between \(r'/d\) and one allows a fixed small threshold. Since \(h_{r'}\ge c_-d^{-\alpha}\), the \(r'\)-th largest eigenvalue of \(d^{-1}W^\top H_dW\) is at least \(c d^{-\alpha}\) with high probability. Choose \(\theta<\rho_0<\rho<1\) and make compact-norm selection discard fewer than \((\rho-\rho_0)d/2\) columns with high probability. Interlacing then gives this same lower eigenvalue bound at rank \(j_d\) in the selected principal block, since \(j_d+\#\{\text{discarded columns}\}\le r'\).

A diagonal congruence with factors of absolute value at least \(c_f>0\) reduces no positive semidefinite eigenvalue by more than \(c_f^2\) as a lower-bound factor; compare the squared singular values of \(D M^{1/2}\), or use \(M^{1/2}D^2M^{1/2}\succeq c_f^2 M\). Thus (N) gives the linear lower bound for the selected degree-one component. Adding the other degrees and interlacing back to the full matrix prove
\[
                  P\{\lambda_{j_d}(K)\ge c d^{-\alpha}\}\to1,
 \tag{11}
\]
for either raw or centered features. No independence of the selected set and the linear Gram lower event is required; both events hold with probability tending to one and can be intersected. This bound is the lower half of (5).

## 4. Upper estimates from dyadic Hermite profile subspaces

The upper estimates use deterministic projections in \(\mathcal{H}_v\), independent of the sketch. We spell out the ingredients of the respective companion proofs which carry over, to distinguish the change in hypotheses from those specific tanh results.

For a large degree parameter \(K_0\) let \(m=K_0^{1/\alpha}\) and first separate low dyadic bins \(t\le\lfloor\log_2m\rfloor\) from high bins indexed \(j\ge0\), whose nominal lengths \(L'_j\) satisfy \(m2^j<L'_j\le2m2^j\). For selected columns satisfying (8), the count in low bin \(I_t\) among any \(k\le K_0\) multinomial draws has mean at most \(C_0 K_0 L_t^{1-\alpha}\); the total high-bin weighted count \(Y=\sum_{j\ge0}(j+1)b_j\) has exponential moment bounded by
\[
               E_q e^{tY}\le e^{C_t m},
                  \quad 0<t<(\alpha-1)\log2 .
 \tag{12}
\]
This is exactly the geometric-series calculation of [TS, Eq. (13)]: by (9) the mass in high bin \(j\) is at most \(C_0 m^{1-\alpha} 2^{-j(\alpha-1)}\), and \(K_0=m^\alpha\). Since the \(k\) coordinate draws are independent, the mgf of the sum of their weighted costs is the \(k\)-th power of the single-draw mgf, bounded by the stated exponential. This estimate is uniform in selected columns and \(k\le K_0\).

### 4.1. Upper stretched-log estimate when \(\alpha\gamma<1\)

Use the projection construction of [TS, §3] with all degrees at most \(K_0\), low-bin count budgets \(\lceil D K_0 L_t^{1-\alpha}\rceil\) for a sufficiently large fixed \(D\), and high-bin weighted count budget \(D'm\). Its rank is at most \(\exp(C m)\). To recall the counting mechanism, the bound for low bins is the dyadic sum of \(O(L_t[1+\log(m/L_t)])=O(m)\). The number of high count lists with budget \(D'm\) is at most \(C\exp(D'm)\) by summing partition-product weights \(e^{-\sum(j+1)b_j}\); the product \(\prod_{j\ge0}(1-e^{-(j+1)})^{-1}\) converges. For each such list, the log number of coordinate profiles is bounded by a constant times \(m\), since the binwise binomial count satisfies
\[
       \log\binom{L'_j+b_j}{b_j}
                  \le C(j+1)b_j+b_j\log((D'+1)m/b_j)
                      \quad (b_j>0).
\]
Summing the logarithmic term uses relative entropy against the geometric probability \(2^{-(j+1)}\), so its sum is \(O(m)\) by the weighted budget. This proves the stated rank independently of the activation.

The low-bin budget is larger than \(e^2\) times its conditional occupancy mean and is at least \(D m\), since \(L_t\le m\). Each bin cannot overflow except with probability \(e^{-D m}\) by Chernoff, and there are \(O(\log K_0)\) low bins. With \(D'\) large the high-bin failure has probability at most \(e^{-c m}\) by (12). Thus the squared degree-\(k\) profile loss has probability at most \(C e^{-c m}\) uniformly for all \(k\le K_0\) and all selected columns, as in [TS, Eq. (14)]. Neither the rank estimate nor this loss uses the tanh tail.

By orthogonality of degrees in (6), the projection squared error is exactly the energy of degrees above \(K_0\) plus the lower-degree energy weighted by excluded multinomial occupancy probability. It is therefore bounded on selected columns by
\[
         \|(I-P_{K_0})F_w\|^2
                \le C\big(e^{-cK_0^\gamma}+e^{-c'm}\big).
 \tag{13}
\]
Here (U) gives the first term uniformly on their variance interval, while (E) bounds their total energy for the second. There is no global sketch moment assumption in this argument. Since \(\alpha\gamma<1\), \(m=K_0^{1/\alpha}\) grows faster than \(K_0^\gamma\), so (13) is at most \(Ce^{-c''K_0^\gamma}\).

Take \(K_0=\lfloor a(\log d)^\alpha\rfloor\) with \(a>0\) sufficiently small so the rank is at most \(d^{1/2}\) for large \(d\). On the selected principal block \(\mathcal{I}\) of (8), orthogonal projection splits the Gram into a positive semidefinite term of rank at most \(\operatorname{rank}P_{K_0}\) and a positive semidefinite residual of trace
\[
               d^{-1}\sum_{j\in\mathcal{I}}
                       \|(I-P_{K_0})F_{w_j}\|^2
                     \le C e^{-c(\log d)^{\alpha\gamma}} .
\]
Unlike a sampled input mean, this is an exact Hilbert-space projection identity. Since at most \(\theta d/4\) columns are discarded with high probability, principal interlacing followed by Weyl and the trace bound on the residual gives the upper bound at rank \(j_d\), with denominator \(j_d-\#\{\text{discarded columns}\}-\operatorname{rank}P_{K_0}\asymp d\). Absorbing the constant prefactor into the exponential yields
\(\lambda_{j_d}(K)\le d^{-1}e^{-c(\log d)^{\alpha\gamma}}\)
with probability tending to one. Centered features have the same residual since the zero-degree profile is retained. Together with (10), this proves (4).

### 4.2. Upper input power when \(\alpha\gamma>1\)

Take now \(K_0=\lceil A(\log d)^{1/\gamma}\rceil\). Write \(\ell=\log d\). Then \(m=K_0^{1/\alpha}=O(\ell^{1/(\alpha\gamma)})\), and \(m\log(\ell+1)=o(\ell)\). The strengthened rank-count construction in [A, §3] uses low-bin budgets
\[
       U_t=\lceil D K_0 L_t^{1-\alpha}+D_2\ell\rceil
\]
and high-bin weighted count budget \(M=(1-\delta)\ell/\log2\), with \(\delta>0\) fixed and small. This gives the sharper rank estimate
\[
                  \log\operatorname{rank}P_d
                        \le (\log2) M+o(\ell)
                        =(1-\delta)\ell+o(\ell).
 \tag{14}
\]
For completeness, the proof of [A, §3.2] depends only on \(m=O(\ell^p)\), \(p<1\), and \(K_0\) being polylogarithmic, which hold here; the separate hypothesis \(\alpha>2\) in [A] was precisely to ensure this condition when \(\gamma=1/2\), not a hidden dependence of the counting. Low bins contribute \(O(m\log\ell)=o(\ell)\). The number of high-bin count lists under weighted budget \(M\) has log \(O(\sqrt M)\) by summing product weights \(e^{-u\sum(j+1)b_j}\) at \(u=M^{-1/2}\), since the logarithm of the product is bounded by \(u^{-1}\sum_{\ell'\ge1}(\ell')^{-2}\). For each list, split the high bins at \(J=\lfloor \frac12\log_2(\ell/m)\rfloor\). Near high bins have total length \(O(\sqrt{m\ell})\) and log multiplicity \(O(\sqrt{m\ell}\log\ell)=o(\ell)\). In the far high bins \(\sum b_j\le M/(J+1)=o(\ell)\). The exact per-bin entropy bound is
\[
           \log\binom{L'_j+b_j}{b_j}
                 \le (\log2)(j+1)b_j+C b_j+
                                    b_j\log(1+m/b_j).
\]
The final terms sum to \(o(\ell)\) by relative entropy against a geometric reference of parameter \(u_J=(J+1)^{-1/2}\), giving the bound \(m+u_J M+[M/(J+1)]\log(1/(1-e^{-u_J}))=o(\ell)\). This leaves exactly the leading factor \((\log2)M\). Thus (14) holds for the present degree scale even if \(\alpha\le2\).

For degrees \(k\le K_0\), low-bin overflow probabilities are \(O(d^{-D_2})\) by the additive \(\ell\)-budget and Chernoff. By (12), high weighted overflow is bounded by
\[
             \exp(C_t m-tM)
               = d^{-(1-\delta)t/\log2+o(1)},\qquad
                              t<(\alpha-1)\log2 .
\]
Given any \(\eta>0\), choose positive \(\delta\) small and \(t\) sufficiently near its upper endpoint that \((1-\delta)t/\log2>\alpha-1-\eta/4\); take \(D,D_2\) large enough for the low-bin bounds. These choices ensure excluded profile probability \(O(d^{-(\alpha-1)+\eta/2})\) uniformly on selected columns and \(k\le K_0\), as in [A, §3.1]. The high-degree energy is \(O(e^{-c K_0^\gamma})\) by (U), at most \(O(d^{-\alpha-1})\) by choosing \(A\) sufficiently large; for any such fixed \(A\) the rank estimate (14) still holds because its sublogarithmic coordinate scale is unchanged. By (E) the total lower-degree energy is uniformly bounded on selected columns. The deterministic projection squared residual is therefore \(O(d^{-(\alpha-1)+\eta/2})\) there, including after centering.

As before, at most \(\theta d/4\) columns are discarded with high probability, and (14) makes projection rank \(o(d)\). The principal residual trace is bounded by the uniform column residual (normalization \(1/d\)), and Weyl plus interlacing gives \(\lambda_{j_d}(K)\le Cd^{-\alpha+\eta/2}\le d^{-\alpha+\eta}\) for large \(d\), on this event. Together with (11) this proves (5). This upper argument requires only the upper tail (U), not a matching lower tail or the nonzero linear coefficient; (N) was used to obtain the matching lower power.

## 5. Example: error-function activation, and relation to tanh

Let \(f(z)=\operatorname{erf}(\kappa z)\) with fixed \(\kappa>0\) and \(\operatorname{erf}(x)=\frac2{\sqrt\pi}\int_0^x e^{-t^2}\,dt\). This is bounded, giving (E). On compact variance intervals it satisfies both stretched-exponential tail estimates with \(\gamma=1\), and (N). We verify the Hermite statements directly.

Put \(g_a(z)=\operatorname{erf}(az)\) with \(a>0\), so that \(f(\sqrt{s}z)=g_{\kappa\sqrt s}(z)\). The derivative Fourier transform under \(\hat g(\omega)=\int g(z)e^{-i\omega z}\,dz\) is
\[
          \widehat{g_a'}(\omega)
            =\widehat{\frac{2a}{\sqrt\pi}e^{-a^2z^2}}(\omega)
            =2 e^{-\omega^2/(4a^2)}.
\]
For \(k\ge1\) the normalized Hermite coefficient is \(E g_a^{(k)}(Z)/\sqrt{k!}\) by Gaussian integration by parts. Fourier inversion of the derivative (whose transform times any polynomial is integrable) and \(E e^{i\omega Z}=e^{-\omega^2/2}\) give zero coefficients at even degrees by parity; for odd \(k=2m+1\), the integrand has constant sign and its magnitude is
\[
  |c_{2m+1}(a)|
     =\frac{1}{\pi\sqrt{(2m+1)!}}
           \int_{\mathbb{R}}\omega^{2m}e^{-q(a)\omega^2}\,d\omega
     =\frac{\Gamma(m+1/2)}
                  {\pi q(a)^{m+1/2}\sqrt{(2m+1)!}},
                      \qquad q(a)=\frac12+\frac{1}{4a^2}.
\]
The integrals and interchanges are justified by the Gaussian Fourier decay and bounded derivatives of each order. By the half-integer gamma formula,
\[
 c_{2m+1}(a)^2
   =\frac{1}{\pi q(a)}
     \left(\frac{1}{16q(a)^2}\right)^m
                      \frac{\binom{2m}{m}}{2m+1}.
 \tag{15}
\]
Since \(q(a)>1/2\), the central binomial estimate gives
\[
          c_{2m+1}(a)^2
               \asymp_a (m+1)^{-3/2}
                            \big(4q(a)^2\big)^{-m}.
\]
On compact positive \(a\)-intervals, \(q(a)\) stays in a compact interval strictly inside \((1/2,\infty)\), so the base \((4q(a)^2)^{-1}\) stays uniformly between two constants in \((0,1)\), and the prefactor bounds are uniform. Summing the geometric upper tail proves (U) with \(\gamma=1\); taking the first odd degree at or above any cutoff proves (L) with the same exponent after absorbing the polynomial factor. Also \(c_1(a)=1/\sqrt{\pi q(a)}>0\), so \(a_1(s)/\sqrt s\) has a positive compact-interval lower bound, giving (N). Consequently \(\alpha\gamma=\alpha>1\) for every covariance exponent \(\alpha>1\), and (5) establishes for erf bulk power \(-\alpha\) whenever \(v\ge d\).

For tanh and logistic, [T] and [TS] prove the compact-variance two-sided Hermite tails of exponent \(\gamma=1/2\). They also satisfy (E), and their first coefficients are strictly positive continuously on \(s>0\) by sign symmetry and bounded-convergence reasoning as in [A, Eq. (25)]. Thus the general theorem gives the already established tanh/logistic regimes \(1<\alpha<2\) and \(\alpha>2\), respectively. At \(\alpha=2\) it makes no assertion; the separate companion on that critical case gives slope-dependent separation bands, not an exact general rate.

A simpler one-sided application of the preservation statement is \(f(z)=\sin(\kappa z)\), \(\kappa>0\). Its Gaussian Hermite generating function gives, for odd \(k\), coefficient magnitude \(e^{-\kappa^2s/2}(\kappa\sqrt{s})^k/\sqrt{k!}\) and zero coefficients for even \(k\). On compact variance intervals its tail upper bound is at least geometric (indeed faster), and the first coefficient divided by \(\sqrt{s}\) equals \(\kappa e^{-\kappa^2s/2}>0\). Thus it satisfies the one-sided hypothesis (U) with \(\gamma=1\), regardless of not having a matching lower tail of that exact exponent, and preserves bulk power \(-\alpha\) for every \(\alpha>1\) in the stated \(v\ge d\) regime.

## 6. Prior, dependency, and scope

[PXY] Elliot Paquette, Ke Liang Xiao and Yizhe Zhu, *Power-Law Spectrum of the Random Feature Model*, arXiv:2603.14578v2 dated November 19, 2026, https://arxiv.org/abs/2603.14578v2. The source's Theorem 2.3 is polynomial; §2.1, Open Question 1 and Appendix H discuss nonpolynomial extensions and the numerical floor. The author's [Power-Law Covariance 2026 notes](https://elliotpaquette.github.io/summer-school-2026-notes/modules/01-power-law-covariance.html) expressly pose ReLU/tanh preservation. Young–Montúfar–Sonthalia, *One-Step Feature Learning in Two-Layer Networks: Polynomial Features*, arXiv:2612.15423v1, https://arxiv.org/abs/2612.15423v1, §4.3, treats a distinct one-gradient-step polynomial correction with shrinking spherical-weight variance and explicitly contrasts the source's unnormalized Gaussian model.

The earlier companion notes by Blake Stone, all 31 December 2026, are the direct proof antecedents: [C1] *The logarithmic bulk spectral law of nonpolynomial random features under power-law Gaussian covariance*; [C2] *Constant-order sharp bulk spectral floor and population approximation tail for nonpolynomial random features*; [T] *Smooth tanh and logistic random features do not preserve the input spectral power in the fractional-rank bulk*; [TS] *The sharp stretched-logarithmic bulk floor for tanh and logistic random features*; and [A] *Smooth random features preserve the bulk spectral power above the input exponent two*. Their Gaussian angular, multinomial profile, weighted counting and linear-component arguments are used here as precisely indicated, not claimed independently new in every special case.

Classical Hermite/Mehler identities, Gaussian integration by parts, the Fourier transform of a Gaussian, entropy and Gaussian matrix singular values are standard. Related Hermite activation coefficient estimates and neural Gram eigenvalue methodology appear in Boyd (1984), Wang–Zhu (2024), Panigrahi–Shetty–Goyal (ICLR 2020), and the references of the above companion notes. The proposed new scope here is the general activation-tail criterion \(\alpha\gamma\) with the precise compact-variance assumptions, in addition to its explicit erf/sine applications. It is not a claim to originate the individual Hermite expansions or the separately established tanh/logistic cases. The theorem only describes the Gaussian finite-width population-input bulk in the stated regimes. It does not determine a universal function of \(\alpha,\gamma\) at equality, the exact critical law, fixed input dimension, non-Gaussian sketches or inputs, data-sample Gram matrices, biased features, or trained-network scaling exponents.
