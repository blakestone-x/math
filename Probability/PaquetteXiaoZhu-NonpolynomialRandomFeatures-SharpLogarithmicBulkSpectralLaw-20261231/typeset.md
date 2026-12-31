# The logarithmic bulk spectral law of nonpolynomial random features under power-law Gaussian covariance

Blake Stone — mathematical research note, 31 December 2026

## Abstract

Paquette–Xiao–Zhu prove that polynomial random-feature activations preserve the power-law spectral exponent of Gaussian input covariance, up to degree-dependent logarithmic corrections. Their November 2026 revision asks about general activations and reports a numerical high-Hermite spectral floor for certain nonpolynomial activations. We prove a different, sharp bulk law for positively homogeneous activations whose squared Gaussian Hermite coefficient tail is of order \(k^{-\beta}\). If the input covariance eigenvalues are comparable to \(i^{-\alpha}\), \(\alpha>1\), and the number of Gaussian sketch columns is \(d\), the eigenvalue at every fixed fractional rank \(\theta d\), \(0<\theta<1\), is
\[
             d^{-1}(\log d)^{-\alpha\beta+o_P(1)}.
\]
For ReLU the exponent \(\alpha\beta\) is \(3\alpha/2\); for Heaviside it is \(\alpha/2\). Thus even ReLU does not preserve the polynomial-style spectral power \(d^{-\alpha}\) in the asymptotic bulk. The floor is not of constant height after multiplication by \(d\), but has a sharp logarithmic exponent. The lower bound uses a simultaneous angular separation estimate at logarithmic effective dimension and the high-Hermite diagonal contribution. The upper bound constructs a small deterministic Hermite subspace using sparse multinomial occupation profiles, whose dimension is exponentially controlled by the effective number of occupied coordinates. Neither upper nor lower bound assumes fixed feature-to-input dimension ratio. We do not determine the head spectrum.

## 1. Exact model, result, and source

Let \(d\to\infty\) be the feature width and \(v=v(d)\) the input dimension, with \(v\ge c_0\log d\) for a fixed \(c_0>0\) and all sufficiently large \(d\). Fix \(\alpha>1\) and constants \(0<c_- \le c_+<\infty\). Let \(H_d\) be a deterministic positive definite real \(v\times v\) matrix with eigenvalues \(h_i\) in decreasing order satisfying
\[
          c_- i^{-\alpha}\le h_i\le c_+ i^{-\alpha},
          \qquad 1\le i\le v.
 \tag{1}
\]
Neither the eigenbasis nor the eigenvalues need be consistent between dimensions. Let \(W=(w_1,\ldots,w_d)\) be a \(v\times d\) matrix with independent standard Gaussian entries. For \(X\sim N(0,H_d)\) independent of \(W\), define
\[
    \Phi_W(X)=(f(w_1^\top X),\ldots,f(w_d^\top X))^\top,
    \qquad K_W=\frac1d\,E_X[\Phi_W(X)\Phi_W(X)^\top] .
 \tag{2}
\]
Here \(E_X\) is the expectation over the Gaussian input only, conditional on the sketch. We use the normalization \(1/d\) in the source, not \(1/v\) or a finite data sample covariance. Also let \(K_W^{\mathrm{c}}=\frac1d\operatorname{Cov}_X(\Phi_W(X))\) denote its centered version.

Suppose \(f:\mathbb{R}\to\mathbb{R}\) is measurable, square-integrable under standard Gaussian measure, and positively homogeneous of degree \(b\ge0\), in the sense that \(f(a z)=a^b f(z)\) for every \(a>0\) and almost every \(z\). It suffices for this relation to hold almost everywhere in \(z\) for each \(a\), since all preactivation variances are positive almost surely. Let \(\mathrm{He}_k\) be the probabilists' Hermite polynomials, normalized by \(E[\mathrm{He}_k(Z)\mathrm{He}_j(Z)]=k!\,1_{\{k=j\}}\) for \(Z\sim N(0,1)\), and write
\[
 f(z)=\sum_{k\ge0}a_k\,\mathrm{He}_k(z)/\sqrt{k!}
 \quad\text{in }L^2(N(0,1)).
\]
Assume for some \(\beta>0\), constants \(0<c_f\le C_f<\infty\), and sufficiently large integers \(L\),
\[
       c_f L^{-\beta}\le \sum_{k\ge L}a_k^2
                \le C_f L^{-\beta}.
 \tag{3}
\]
This is a condition on the total Hermite energy tail; it does not require every high-degree coefficient to be nonzero. In particular parity gaps do not matter.

**Theorem.** Let \(\lambda_j\) denote the \(j\)-th largest eigenvalue of a positive semidefinite \(d\times d\) matrix. For every deterministic rank sequence \(j_d\) with \(j_d/d\to\theta\in(0,1)\), and for \(M_W=K_W\) or \(K_W^{\mathrm{c}}\),
\[
       \frac{\log\big(d\,\lambda_{j_d}(M_W)\big)}{\log\log d}
             \longrightarrow -\alpha\beta
             \qquad\text{in probability over }W.
 \tag{4}
\]
The expression can be assigned value \(-\infty\) if an eigenvalue vanishes; the lower bound in the proof shows a positive eigenvalue with probability tending to one. In particular, for each fixed \(\epsilon>0\),
\[
 \begin{split}
 P\!\left\{
 \frac{1}{d(\log d)^{\alpha\beta+\epsilon}}
   \le \lambda_{j_d}(M_W)
   \le \frac{1}{d(\log d)^{\alpha\beta-\epsilon}}
                         \right\}\longrightarrow1.
 \end{split}
 \tag{5}
\]
For a fixed compact set of rank fractions inside \((0,1)\), the same bracket holds simultaneously at its ranks by monotonicity, applying it at its two endpoints.

This gives the sharp power of \(\log d\), not a relative-error asymptotic or a multiplicative limiting constant. It holds even when \(\theta\) is arbitrarily close to one but fixed below it; it does not assert the sharp log exponent specifically for the single least eigenvalue. The theorem concerns the population input second moment at a sampled finite-width Gaussian sketch, rather than a finite number of input samples, an infinite-width eigenvalue asymptotic taken first at fixed input dimension, or a trained neural network.

The precise source is Elliot Paquette, Ke Liang Xiao and Yizhe Zhu, *Power-Law Spectrum of the Random Feature Model*, arXiv:2603.14578v2 dated 19 November 2026, [PXY]. Their Theorem 2.3 treats polynomial activations. Their §2.1 and Open Question 1 explicitly discuss the extension to general activations including ReLU, and their Appendix H gives a numerical high-Hermite floor interpretation in this same normalization. The source does not assert a theorem of bulk power-law preservation for ReLU or Heaviside; the result here rigorously determines a different bulk asymptotic in those cases. In particular it is not a counterexample to their proved polynomial theorem.

## 2. Gaussian normalization and Hermite representation

By rotating into the deterministic eigenbasis of \(H_d\), the independent standard Gaussian columns retain their law. Thus write \(X_i=\sqrt{h_i}Z_i\) where \(Z=(Z_1,\ldots,Z_v)\sim N(0,I_v)\), and put
\[
 u_j=H_d^{1/2}w_j,\quad s_j=\|u_j\|^2,\quad e_j=u_j/\sqrt{s_j},
 \qquad \rho_{ij}=\langle e_i,e_j\rangle .
 \tag{6}
\]
Then \(s_j>0\) almost surely. The feature is the real Hilbert-space vector in \(\mathcal{H}_v=L^2(N(0,I_v))\)
\[
 F_j(Z)=f(u_j^\top Z)
       =s_j^{b/2}\sum_{k\ge0} a_k
             \mathrm{He}_k(e_j^\top Z)/\sqrt{k!}.
 \tag{7}
\]
For jointly unit-variance Gaussian variables with correlation \(\rho\), the orthogonal Hermite identity is
\[
 E\big[\mathrm{He}_k(U)\mathrm{He}_l(V)\big]
       =1_{\{k=l\}}\,k!\,\rho^k .
\]
This follows by comparing coefficients in the expectation of the two Hermite generating functions, and holds also at \(\rho=\pm1\). Consequently
\[
 (K_W)_{ij}
   =d^{-1}(s_i s_j)^{b/2}\sum_{k\ge0}a_k^2\,\rho_{ij}^k .
 \tag{8}
\]
The series is absolutely convergent because \(|\rho_{ij}|\le1\) and \(\sum a_k^2<\infty\). In particular, a restriction to any set of degrees is itself a positive semidefinite Gram matrix; the discarded degrees produce another positive semidefinite matrix. These are precisely the Mehler/Hermite antecedents already used in the source.

We will use elementary uniform bounds on the weighted Gaussian norms. For a generic column \(w\), let \(s=\sum_{i=1}^v h_i w_i^2\). Then
\[
  \sup_v E s^r<\infty\qquad\text{for every fixed real }r\ge0 .
 \tag{9}
\]
Indeed \(\sum h_i\le c_+\sum_{i\ge1}i^{-\alpha}<\infty\) and \(\max h_i\le c_+\). For \(0<t<1/(4c_+)\), the log moment generating function
\[
 \log E e^{ts}=-\tfrac12\sum_{i=1}^v\log(1-2t h_i)
        \le 2t\sum_{i=1}^v h_i
\]
is bounded uniformly in \(v\), proving (9). For all integer \(r_0\le v\), \(s\ge c_-r_0^{-\alpha}\sum_{i=1}^{r_0}w_i^2\). For fixed \(r_0\) this gives arbitrarily high polynomial control on small norms by choosing \(r_0\) large. Precisely, for each fixed \(\delta>0\) and each \(D>0\), since \(v\to\infty\),
\[
 P\{s<K^{-\delta}\}=O_{\delta,D}(K^{-D})
 \tag{10}
\]
uniformly in all sufficiently large \(v\) and \(K\to\infty\), when \(v\ge r_0(\delta,D)\). To see this use the Gaussian ball volume bound \(P(\chi^2_{r_0}\le x)\le C_{r_0}x^{r_0/2}\) for \(0<x\le1\) and choose \(\delta r_0/2>D\).

## 3. Lower bound: angular separation on a positive fraction of columns

Fix the target rank fraction \(\theta\in(0,1)\) and choose \(\theta<\theta_1<\theta_2<1\). There exist constants \(0<s_-<s_+<\infty\) independent of \(d,v\) such that
\[
           P(s\in[s_-,s_+])\ge\theta_2 .
 \tag{11}
\]
For the lower tail use \(s\ge c_-w_1^2\), so \(P(s<s_-)\to0\) uniformly as \(s_-\downarrow0\); for the upper tail use the uniform first moment from (9). Let \(\mathcal{I}=\{j:s_j\in[s_-,s_+]\}\). Since the columns are independent, a bounded-variable Chernoff bound (or Chebyshev's inequality) gives \(P(|\mathcal{I}|\ge\theta_1 d)\to1\).

Let \(r=\min(v,\lceil\log d\rceil)\); for large \(d\), \(r\) is comparable to \(\log d\) with constants depending on \(c_0\), and \(r\ge2\). We claim that a sufficiently small constant \(c_a>0\) gives
\[
 P\left\{
 |\rho_{ij}|\le 1-c_a r^{1-\alpha}
       \text{ for every distinct }i,j\in\mathcal{I}
 \right\}\longrightarrow1 .
 \tag{12}
\]
To check this fix an ordered pair \(i\ne j\). Let \(P_r\) denote projection on the first \(r\) eigencoordinates. Conditional on \(u_i\), let \(Q_i\) be the orthogonal projection in \(\mathbb{R}^r\) onto the orthogonal complement of \(P_r u_i\). The exceptional event \(P_r u_i=0\) has probability zero, so the dimension of this complement is \(r-1\). Since \(u_j\) is independent of \(u_i\), the conditional Gaussian vector \(Q_i P_ru_j\) has, on this complement, covariance bounded below in quadratic-form order by \(c_-r^{-\alpha}I\). After diagonalization of that covariance its squared norm therefore stochastically dominates \(c_-r^{-\alpha}\chi^2_{r-1}\).

If \(s_j\le s_+\) and \(|\rho_{ij}|>1-c_a r^{1-\alpha}\), the least-squares residual of \(u_j\) on the line spanned by \(u_i\) satisfies
\[
       \inf_{\tau\in\mathbb{R}}\|u_j-\tau u_i\|^2
       =s_j(1-\rho_{ij}^2)
       \le 2s_+c_a r^{1-\alpha}.
\]
For every real \(\tau\), \(Q_i P_r(u_j-\tau u_i)=Q_iP_ru_j\), so its squared norm has this same upper bound. The conditional probability of the joint event is therefore at most
\[
       P\{\chi^2_{r-1}\le (2s_+c_a/c_-)\,r\}.
\]
For \(0<x<1\), the standard Chernoff lower-tail bound
\(P(\chi^2_m\le xm)\le(xe^{1-x})^{m/2}\)
follows from the negative exponential moment of the chi-square. By choosing \(c_a\) small, the last probability can be bounded by \(e^{-L r}\) with \(L\) as large a fixed constant as necessary. Since \(r\ge c_1\log d\) for some \(c_1>0\), take \(L>4/c_1\) and use a union bound over fewer than \(d^2\) ordered pairs. This proves (12). No conditional independence among pairs or among the selected columns is assumed.

Define an integer Hermite cutoff
\[
        K_*=\left\lceil\frac{4}{c_a} r^{\alpha-1}\log d\right\rceil .
 \tag{13}
\]
It is comparable to \((\log d)^\alpha\). On (12), for \(k\ge K_*\) and distinct selected columns, \(|\rho_{ij}|^k\le e^{-c_a r^{1-\alpha}K_*}\le d^{-4}\). The principal block of the Gram matrix of the degree tail \(k\ge K_*\), on the selected indices, thus has every diagonal at least
\[
       d^{-1}s_-^{b}\sum_{k\ge K_*}a_k^2
                 \ge C_3 d^{-1} K_*^{-\beta}.
 \tag{14}
\]
Its off-diagonal entries are bounded in magnitude by
\(d^{-5}s_+^b \sum_{k\ge0}a_k^2\). Each row's total off-diagonal magnitude is \(O(d^{-4})\), which is \(o(d^{-1}K_*^{-\beta})\). The symmetric Gershgorin bound (or the corresponding quadratic-form bound) therefore gives a least eigenvalue at least \(C_4 d^{-1}K_*^{-\beta}\) for large \(d\). Adding all other degrees preserves this lower bound, by positive semidefiniteness of their principal Gram matrix. By principal-submatrix interlacing the \(j_d\)-th largest eigenvalue of the full matrix is at least this least eigenvalue whenever \(j_d\le|\mathcal{I}|\), an event already of probability tending to one. Hence there exists a constant \(C_5>0\) such that
\[
     P\left\{\lambda_{j_d}(K_W)\ge
                  \frac{C_5}{d(\log d)^{\alpha\beta}}\right\}\to1.
 \tag{15}
\]
This is the lower half of the claimed sharp logarithmic exponent.

## 4. Deterministic low-dimensional approximation via multinomial occupation profiles

For a multi-index \(\mathbf{n}=(n_1,\ldots,n_v)\in\mathbb{N}_0^v\), let \(|\mathbf{n}|=\sum_i n_i\) and
\[
       \Psi_{\mathbf{n}}(Z)=\prod_{i=1}^v
                             \mathrm{He}_{n_i}(Z_i)/\sqrt{n_i!}.
\]
The functions \(\Psi_{\mathbf{n}}\) form an orthonormal Hermite basis of \(\mathcal{H}_v\). If \(e\) is any unit vector in \(\mathbb{R}^v\), the Hermite generating identity
\[
 e^{t e^\top Z-t^2/2}
   = \prod_i e^{t e_i Z_i-t^2e_i^2/2}
\]
gives, by equating coefficients,
\[
  \frac{\mathrm{He}_k(e^\top Z)}{\sqrt{k!}}
   =\sum_{|\mathbf{n}|=k}
       \sqrt{\frac{k!}{\prod_i n_i!}}\,
       \prod_i e_i^{n_i}\,\Psi_{\mathbf{n}}(Z).
 \tag{16}
\]
Squaring the coefficients in this expansion yields exactly the multinomial distribution of \(k\) independent draws from the probability vector \(q_i=e_i^2\). Thus high Hermite degree does not necessarily mean a proportionately huge number of occupied coordinates. For \(e=u/\sqrt{s}\) in (6), the multinomial probabilities are
\[
                   q_i=\frac{h_i w_i^2}{s}.
 \tag{17}
\]

Fix a small \(\eta>0\) (it can be arbitrarily small), and put \(\delta=\alpha\eta/2>0\). Let \(K\to\infty\) be an integer cutoff. Introduce deterministic integer thresholds
\[
             M=\lceil K^{1/\alpha+\eta}\rceil,
             \qquad R=\lceil K^A\rceil,
 \tag{18}
\]
where the fixed constant \(A>1/\alpha+\eta\) will be chosen sufficiently large. Let \(P_K\) be the orthogonal projection onto the deterministic subspace spanned by all \(\Psi_{\mathbf{n}}\) with \(|\mathbf{n}|\le K\), at most \(2M\) nonzero coordinates, and no nonzero coordinate at index \(i>R\). If \(v<R\), simply use the actual \(v\) coordinates. This projection is independent of the sketch.

Its rank \(D_K\) satisfies
\[
 D_K\le 1+\sum_{s'=1}^{\min(2M,K,R)}
                 \binom{R}{s'}\binom{K}{s'}
             \le 1+(2M)(RK)^{2M},
 \qquad
          \log(D_K+1)\le C_A M\log(K+1).
 \tag{19}
\]
Here \(\binom{K}{s'}\) counts positive integer counts on \(s'\) specified coordinates with total at most \(K\). The case of \(K=0\) is unnecessary asymptotically. This dimension bound uses the number of occupied coordinates, not the tensor ambient dimension \(v^K\).

**Approximation lemma.** For the feature \(F(Z)=f(u^\top Z)\) of one column, uniformly in all sufficiently large \(v\) and \(K\),
\[
                E_w\|(I-P_K)F\|_{\mathcal{H}_v}^2
                    \le C_{\eta,f} K^{-\beta}.
 \tag{20}
\]
The constants may also depend on \(\alpha,c_\pm\). We prove it by controlling the multinomial probabilities in (16), not by assuming a coordinatewise bound valid for every Gaussian column.

Let \(S_{>R}=\sum_{i>R}h_i w_i^2\), interpreted as zero if \(R\ge v\). In addition to \(\delta\) fixed above, choose any large number \(D>\beta+2\). The event
\[
        \mathcal{B}=\{s<K^{-\delta}\}
            \cup \left\{\max_{1\le i\le \min(R,v)}w_i^2>B\log K\right\}
\]
has \(E[s^b;\mathcal{B}]=O(K^{-D})\) for sufficiently large fixed \(B\) and all sufficiently large \(v\). Indeed (10) bounds the small-\(s\) event by any inverse power, and \(s^b\le1\) there because \(b\ge0\). A one-dimensional Gaussian tail bound \(\Pr(w_i^2>B\log K)\le 2K^{-B/2}\) and the union bound over \(R\le2K^A\) give any desired polynomial order by choosing \(B\). Cauchy–Schwarz and the uniform moment \(E s^{2b}\) from (9) then give the claimed weighted expectation. On \(\mathcal{B}^c\), \(s\ge K^{-\delta}\) and the relevant Gaussian coordinates are logarithmically bounded.

Consider \(0\le k\le K\). Conditional on the column, the probability of at least one multinomial draw from an index \(>R\) is at most \(k\sum_{i>R}q_i\le K S_{>R}/s\). On \(s\ge K^{-\delta}\), its weighted mean obeys
\[
 E\!\left[s^b\frac{K S_{>R}}s;\ s\ge K^{-\delta}\right]
       \le K^{1+\delta} E[s^b S_{>R}]
       \le C K^{1+\delta} R^{1-\alpha}.
 \tag{21}
\]
For the latter inequality use Cauchy–Schwarz, (9), and
\[
  (E S_{>R}^2)^{1/2}
       \le \sqrt3\sum_{i>R}h_i
       \le C R^{1-\alpha}
\]
by the triangle inequality in \(L^2\) and (1). Taking \(A\) so that \(A(\alpha-1)>1+\delta+D\) makes (21) \(O(K^{-D})\). The finite cutoff never needs \(v\ge R\).

Next, on \(\mathcal{B}^c\) the probability mass on coordinates \(M<i\le R\) is bounded by
\[
 p_*=\sum_{M<i\le\min(v,R)}q_i
          \le C K^\delta(\log K) M^{1-\alpha}.
 \tag{22}
\]
With \(k\le K\), the number of draws in this index range is binomial of mean at most \(Kp_*\), and
\[
       \frac{Kp_*}{M}
         \le C K^{1+\delta}(\log K) M^{-\alpha}
         \le C(\log K)K^{\delta-\alpha\eta}
         = C(\log K)K^{-\alpha\eta/2}.
\]
For large \(K\), the probability of more than \(M\) such draws is at most \((eKp_*/M)^M\), by the usual binomial Chernoff upper-tail inequality; if \(M>k\) the probability is zero directly. This bound is \(O(K^{-D})\) uniformly on \(\mathcal{B}^c\), for any fixed \(D\). Multiplying by \(s^b\) and averaging retains the bound by (9).

If no draw uses an index \(>R\) and at most \(M\) draws use \(M<i\le R\), the total number of distinct occupied coordinates is at most \(2M\): at most \(M\) distinct indices in \(i\le M\), and at most \(M\) more from the other draws. Thus, by the union bound, (21)–(22), and the bound on \(\mathcal{B}\), the mean of \(s^b\) times the conditional multinomial probability of a profile excluded from \(P_K\) is \(O(K^{-D})\), uniformly for all degrees \(0\le k\le K\).

We now use orthogonality of distinct total degrees and of the basis in (16). For \(F\) represented as in (7), the squared error is exactly the sum of its high-degree energy \(s^b\sum_{k>K}a_k^2\) plus the degree-\(\le K\) energy of excluded multinomial profiles:
\[
 \|(I-P_K)F\|^2
  = s^b\sum_{k>K}a_k^2
      +s^b\sum_{k=0}^{K} a_k^2
           P_{q,k}(\text{profile excluded}).
 \tag{23}
\]
The first term has expectation \(O(K^{-\beta})\) by (3) and (9). The expectation of the second is \(O(K^{-D}\sum a_k^2)=O(K^{-D})\), as just shown. This proves (20), including the weighting required for general nonnegative homogeneity degree \(b\).

## 5. Upper bound and the sharp bulk exponent

Regard \(K_W\) as the Gram matrix of the Hilbert-space vectors \(d^{-1/2}F_j\), \(1\le j\le d\). The orthogonal projection \(P_K\) splits it exactly into
\[
 K_W=K_W^{\rm low}+K_W^{\rm err},\qquad
       K_W^{\rm low},K_W^{\rm err}\succeq0,\quad
       \operatorname{rank}K_W^{\rm low}\le D_K,
\]
where
\[
        \operatorname{tr}K_W^{\rm err}
            =d^{-1}\sum_{j=1}^d \|(I-P_K)F_j\|^2 .
\]
By the approximation lemma and linearity of expectation,
\[
             E\,\operatorname{tr}K_W^{\rm err}
                    \le C_{\eta,f}K^{-\beta}.
 \tag{24}
\]
Independence of feature errors is not needed in this trace estimate.

Let \(0<\zeta<\alpha\) be as small as desired, take
\(K=\lfloor(\log d)^{\alpha-\zeta}\rfloor\),
and choose \(\eta>0\) sufficiently small that
\[
               (\alpha-\zeta)(1/\alpha+\eta)<1 .
 \tag{25}
\]
Then (19) gives \(\log(D_K+1)=o(\log d)\), hence \(D_K=d^{o(1)}=o(d)\). Weyl's eigenvalue inequality together with a rank bound gives for \(j_d>D_K\)
\[
 \lambda_{j_d}(K_W)
   \le \lambda_{j_d-D_K}(K_W^{\rm err})
   \le \frac{\operatorname{tr}K_W^{\rm err}}{j_d-D_K}.
 \tag{26}
\]
Here the second inequality holds for any positive semidefinite matrix by summing its largest eigenvalues. The ratio \(d/(j_d-D_K)\) stays bounded since \(j_d/d\to\theta>0\). Therefore (24)–(26) imply
\[
              E[d\lambda_{j_d}(K_W)]
                    \le C_{\eta,\theta,f}
                       (\log d)^{-\beta(\alpha-\zeta)}
 \tag{27}
\]
for all sufficiently large \(d\). For a prescribed \(\epsilon>0\), choose \(\zeta\) small enough that \(\beta\zeta<\epsilon\). By Markov's inequality,
\[
 P\!\left\{d\,\lambda_{j_d}(K_W)>
                       (\log d)^{-\alpha\beta+\epsilon}\right\}
       \le C(\log d)^{\beta\zeta-\epsilon}\longrightarrow0.
 \tag{28}
\]
The lower bound (15) together with (28) proves (5) and (4) for the second moment. Centering subtracts a positive semidefinite matrix of rank at most one, namely \(d^{-1}E_X\Phi_W(X)(E_X\Phi_W(X))^\top\). Thus rank-one interlacing gives for \(j<d\)
\[
 \lambda_{j+1}(K_W)\le
       \lambda_j(K_W^{\mathrm{c}})\le\lambda_j(K_W).
\]
Both rank sequences \(j_d,j_d+1\) have the same limiting fractional rank. Applying the uncentered result to them proves the centered result.

The argument also displays the roles of its two scales. At degree \(k\) the relevant directional separation damping is \(\rho^k\); separation is available simultaneously at \(1-|\rho|\) of order \((\log d)^{1-\alpha}\) on a positive fraction of features. The resulting cutoff \(k\) is of order \((\log d)^\alpha\). On the upper side, at degree at most \(K\), the Gaussian power law controls the typical number of occupied input indices in the Hermite multinomial representation by \(K^{1/\alpha+o(1)}\), which permits the matching cutoff exponent in the rank calculation. The high-degree energy \(K^{-\beta}\) then fixes the spectral floor's log exponent.

## 6. Explicit ReLU and Heaviside values

For ReLU \(f(z)=z_+=\max(0,z)\), the homogeneity degree is \(b=1\). Let \(\varphi(z)=(2\pi)^{-1/2}e^{-z^2/2}\) be the standard Gaussian density. For \(k\ge2\), the Hermite derivative identity
\(\mathrm{He}_k(z)\varphi(z)=(-1)^k\varphi^{(k)}(z)\)
and two integrations by parts on \(z>0\) give
\[
      a_k= \frac{\varphi(0)\mathrm{He}_{k-2}(0)}{\sqrt{k!}}.
 \tag{29}
\]
Indeed \(\int_0^\infty z\varphi^{(k)}(z)\,dz
=-\int_0^\infty \varphi^{(k-1)}(z)\,dz
=\varphi^{(k-2)}(0)\); all terms at infinity vanish, and the factor \(z\) vanishes at zero in the first boundary term. The sign factors cancel by the same derivative identity at zero. For \(k=2m\), \(m\ge1\), the value
\(\mathrm{He}_{2m-2}(0)=(-1)^{m-1}(2m-2)!/[2^{m-1}(m-1)!]\)
gives
\[
 a_{2m}^2
     =\frac{\varphi(0)^2}{(2m)(2m-1)}
           \frac{\binom{2m-2}{m-1}}{4^{m-1}}
            \asymp m^{-5/2}.
 \tag{30}
\]
For odd \(k\ge3\) the coefficient is zero. By the central binomial asymptotic and elementary integral comparison,
\(\sum_{k\ge L}a_k^2\asymp L^{-3/2}\). Thus \(\beta=3/2\).

For Heaviside \(f(z)=1_{\{z>0\}}\), the homogeneity degree is \(b=0\). For \(k\ge1\), one integration gives
\[
 a_k=\frac{\varphi(0)\mathrm{He}_{k-1}(0)}{\sqrt{k!}},
 \qquad
 a_{2m+1}^2=\frac{\varphi(0)^2}{2m+1}
                         \frac{\binom{2m}{m}}{4^m}
                       \asymp (m+1)^{-3/2},
 \tag{31}
\]
with \(m\ge0\). For even \(k\ge2\) the coefficient is zero. Here
\(\sum_{k\ge L}a_k^2\asymp L^{-1/2}\), so \(\beta=1/2\).
These calculations do not depend on the convention for the value at zero. Leaky ReLU with two unequal slopes also satisfies the ReLU tail law: it is a nonzero multiple of ReLU plus a linear function, and only the degree-one coefficient changes in addition to the constant scaling of the tail.

Applying the theorem yields, for either the centered or raw second moment and every fixed fractional rank,
\[
 \begin{array}{ll}
 \displaystyle \lambda_{j_d}=
      \frac1d(\log d)^{-3\alpha/2+o_P(1)}
                 & \text{for ReLU (including nontrivial leaky ReLU)},\\[4pt]
 \displaystyle \lambda_{j_d}=
      \frac1d(\log d)^{-\alpha/2+o_P(1)}
                 & \text{for Heaviside}.
 \end{array}
 \tag{32}
\]
In each case \(d\lambda_{j_d}\to0\) in probability while
\(\log\lambda_{j_d}/\log d\to-1\). Because \(\alpha>1\), these values are asymptotically much greater than \(d^{-\alpha}(\log d)^C\) for every fixed real \(C\). The ratio tends to infinity in probability by (15) (or interlacing for the centered case). This resolves the bulk behavior for these common nonpolynomial activations in the stated source model. It does not contradict the source's observed finite-width agreement at head ranks or its polynomial theorem. Nor does it assert a single asymptotic spectrum across all ranks, the sharp log exponent at the extreme rank \(d\), an equivalent with a fixed multiplicative constant, or a result for nonhomogeneous activations such as tanh without additional work.

## 7. Prior and scope

[PXY] Elliot Paquette, Ke Liang Xiao and Yizhe Zhu, *Power-Law Spectrum of the Random Feature Model*, arXiv:2603.14578v2, 19 November 2026, https://arxiv.org/abs/2603.14578v2 . We directly examined the complete current PDF, Theorem 2.3, §2.1, Open Question 1, and Appendix H (pp. 61–62 of that version). The polynomial spectrum and Hermite/Mehler decomposition are direct antecedents. Appendix H specifically describes the finite-width numerical high-Hermite floor \(E_{\ge3}/d\); the present result gives the true asymptotic bulk logarithmic order for polynomial-tail homogeneous activations, in particular ReLU and Heaviside. It makes no novelty claim for identifying high degrees as the source of a floor.

[WZ] Zhichao Wang and Yizhe Zhu, *Deformed semicircle law and concentration of nonlinear random matrices for ultra-wide neural networks*, Annals of Applied Probability 34(2), 1896–1947 (2024), DOI 10.1214/23-AAP2010, https://doi.org/10.1214/23-AAP2010 . Their actual §1.3 and §6 discuss extreme eigenvalue bounds via Hermite coefficients for approximately orthogonal deterministic data and the ultra-wide empirical kernel setting. These are direct methodological antecedents for using high-degree Hermite tails and angular information. Their setting and results do not give the present fractional-rank log law for the strongly anisotropic random Gaussian sketch in (1)–(2). No claim is made to originate Hermite diagonal lower bounds.

The classical Hermite generating function, Mehler identity, central binomial asymptotics, Gaussian and binomial Chernoff estimates, Gram interlacing and trace/rank inequalities are standard tools. Searches of the current and historical primary literature through 31 December 2026, exact source ID, author's page and public proof register located the source and the above nearby kernel results, but no exact bulk iterated-log exponent \(\alpha\beta\) with the multinomial sparse-occupation upper estimate in this setting. The specific candidate novelty is the matching logarithmic bulk exponent under bounded-trace power-law Gaussian input with growing width, not a universal random-feature spectral law. The proof is for the source's population input expectation and does not establish trainable-network scaling laws.
