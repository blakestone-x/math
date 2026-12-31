# The sharp stretched-logarithmic bulk floor for tanh and logistic random features

Blake Stone — mathematical research note, 31 December 2026

## Abstract

For Gaussian input covariance with eigenvalues comparable to \(i^{-\alpha}\), \(1<\alpha<2\), we prove matching logarithmic stretched-exponential bounds on the fractional-rank feature covariance eigenvalues for the unshifted analytic activations tanh and logistic:
\[
    \lambda_{\lfloor\theta d\rfloor}
          =d^{-1}\exp[-\Theta((\log d)^{\alpha/2})],
                    \qquad 0<\theta<1,
\]
with probability tending to one in the Gaussian sketch width \(d\), whenever the input dimension is at least logarithmic in \(d\). This strengthens a companion's bulk lower bound and power exponent \(-1\). The new upper bound comes from a deterministic Hermite profile subspace of rank \(\exp(O(K^{1/\alpha}))\) that captures every degree at most \(K\), uniformly on a high-probability compact-variance and bounded-dyadic-norm set of columns, with loss at most \(\exp(-cK^{1/\alpha})\). The projection counts high-coordinate profiles by a single weighted bin-count constraint instead of separate truncation budgets. Combined with a uniform root-exponential Hermite coefficient upper bound, this gives the matching stretched-log scale. We do not assert a limiting leading constant or a result for \(\alpha\ge2\).

## 1. Precise model and statement

Use the Gaussian random-feature model of Paquette–Xiao–Zhu [PXY] and the preceding notes [C1], [C2] and [T]. Let \(d\to\infty\) independent standard Gaussian sketch columns \(w_1,\ldots,w_d\in\mathbb{R}^v\), with \(v=v(d)\ge c_0\log d\), and independent input \(X\sim N(0,H_d)\). The covariance eigenvalues in decreasing order satisfy
\[
        c_- i^{-\alpha}\le h_i\le c_+ i^{-\alpha},
     \qquad 1\le i\le v,\qquad 1<\alpha<2 ,
 \tag{1}
\]
with fixed positive \(c_0,c_\pm\). Define the \(d\times d\) population-input feature Gram matrix
\[
           (K_d)_{ij}=\frac1d E_X[f(w_i^\top X)f(w_j^\top X)] .
\]
The choices of smooth activation are
\[
          f(z)=\tanh(\kappa z),\qquad
          f(z)=\frac1{1+e^{-\kappa z}},
                 \qquad \kappa>0\text{ fixed}.
 \tag{2}
\]
Let \(K_d^{\mathrm{c}}\) be its centered version; both matrices use \(1/d\), as in the source. We use \(\lambda_j\) for decreasing eigenvalue order. All probabilities are over the Gaussian sketch.

**Theorem.** For every deterministic sequence \(j_d/d\to\theta\in(0,1)\) and either \(K=K_d\) or \(K=K_d^{\mathrm{c}}\), there are constants \(c,C>0\) such that
\[
 P\!\left\{
       \frac{1}{d}e^{-C(\log d)^{\alpha/2}}
        \le\lambda_{j_d}(K)
        \le \frac{1}{d}e^{-c(\log d)^{\alpha/2}}
       \right\}\longrightarrow1 .
 \tag{3}
\]
The constants may depend on \(\kappa,\alpha,c_\pm,c_0,\theta\), but not \(d,v\). Equivalently \(-\log(d\lambda_{j_d}(K))\) is comparable to \((\log d)^{\alpha/2}\) with probability tending to one. The comparison is for the logarithm and is not a claim of a leading constant or a relative-error asymptotic for the eigenvalue. The theorem also holds simultaneously for ranks in any fixed compact subinterval of \((0,1)\), by applying the individual-rank statement at the endpoints and using monotonicity. The least eigenvalue at rank exactly \(d\), head ranks and the complementary \(\alpha\)-range are not addressed.

The lower bound is already proved in [T, Eq. (4)] for precisely this source model; its constant prefactor can be absorbed by increasing \(C\) in (3). The present work establishes the upper bound of the same stretched-log order. In particular it strengthens the bulk power-exponent result \(\log\lambda_{j_d}/\log d\to-1\) of [T] and makes quantitative the loss of spectral power preservation for smooth tanh and sigmoid in the source's general-activation question. The polynomial theorem of [PXY] is not challenged.

## 2. A uniform root-exponential Hermite upper tail

Let \(Z\sim N(0,1)\). For \(g_a(z)=\tanh(az)\) with \(a\) in a fixed compact interval \([a_-,a_+]\subset(0,\infty)\), denote its normalized probabilists' Hermite coefficients by
\[
                     c_k(a)=E[g_a(Z)\mathrm{He}_k(Z)]/\sqrt{k!}.
\]
The exact beta/Fourier/integration-by-parts calculation in [T, Eq. (7)–(10)] gives, for odd \(k\ge1\),
\[
     |c_k(a)|=\frac1{a\sqrt{k!}}
           \int_0^\infty\frac{\omega^k e^{-\omega^2/2}}
                                {\sinh(\pi\omega/(2a))}\,d\omega ,
 \tag{4}
\]
and zero coefficients for even \(k\). Briefly, \(\widehat{a\,\operatorname{sech}^2(a\cdot)}(\omega)=(\pi\omega/a)/\sinh(\pi\omega/(2a))\) under the convention \(\hat g(\omega)=\int g(z)e^{-i\omega z}\,dz\); Fourier inversion of derivatives followed by Gaussian integration gives (4), with no sign cancellation for odd \(k\).

We claim there are constants \(c_1,C_1>0\), uniform over the compact interval of \(a\), with
\[
                |c_k(a)|\le C_1 e^{-c_1\sqrt k}
                  \qquad (k\ge1).
 \tag{5}
\]
To check it for odd \(k\), put \(\sigma=\pi/(2a)\), whose lower bound \(\sigma_-=\pi/(2a_+)>0\) is fixed. Split the integral in (4) at \(\sqrt k/2\). On \(0<\omega<\sqrt k/2\), use \(1/\sinh(\sigma\omega)\le1/(\sigma_-\omega)\) and \(e^{-\omega^2/2}\le1\). Its contribution before division by \(a\sqrt{k!}\) is at most
\[
                  \sigma_-^{-1}
                     \frac{(\sqrt k/2)^k}{k}.
\]
Stirling's lower bound \(\sqrt{k!}\ge c k^{1/4}(k/e)^{k/2}\) and \(1/a\le1/a_-\) give an exponentially small bound \(C k^{-5/4}(\sqrt e/2)^k\), since \(\sqrt e/2<1\).

On \(\omega\ge\sqrt k/2\), the argument \(\sigma\omega\ge\sigma_-/2\), so \(1/\sinh(\sigma\omega)\le C_{\sigma_-}e^{-\sigma\omega}\le C_{\sigma_-}e^{-\sigma_-\sqrt k/2}\). Also
\[
     \frac{1}{\sqrt{k!}}\int_0^\infty
                  \omega^k e^{-\omega^2/2}\,d\omega
       =\frac{2^{(k-1)/2}\Gamma((k+1)/2)}{\sqrt{k!}}
         \le C k^{-1/4}
\]
by the ordinary two-sided Stirling bounds. Thus the second contribution is at most \(C k^{-1/4}e^{-c\sqrt k}\), uniformly in \(a\). This proves (5), including even \(k\) by parity. In consequence, for \(L\ge1\)
\[
                \sum_{k>L}|c_k(a)|^2\le C_2 e^{-c_2\sqrt L}.
 \tag{6}
\]
For example, integrate the decreasing function \(e^{-2c_1\sqrt x}\) over \(x\ge L\) using \(x=y^2\); its tail is \(O((1+\sqrt L)e^{-2c_1\sqrt L})\), and absorb this polynomial prefactor by reducing \(c_2\).

For either activation (2), when the variance \(s\) is in a fixed compact interval \([s_-,s_+]\subset(0,\infty)\), the scaled tanh parameter is in a corresponding compact interval. For logistic, use
\((1+e^{-\kappa\sqrt s z})^{-1}=\tfrac12+\tfrac12\tanh(\kappa\sqrt s z/2)\).
If \(a_k(s)\) are the normalized Hermite coefficients of \(f(\sqrt s\,z)\), then the same upper tail follows from (6) for both activations:
\[
              \sum_{k>K}|a_k(s)|^2\le C e^{-c\sqrt K}
                  \qquad(s\in[s_-,s_+]).
 \tag{7}
\]
In addition their total squared coefficient energy is at most one for every \(s>0\), since \(|f|\le1\). The root-exponential Hermite scale is classical and is explicitly discussed and credited in [T]; we supply the direct upper bound here only to obtain compact-variance uniform constants with the exact normalization.

## 3. Bounded block-norm columns and exponential-error profile projection

Rotate into the input eigenbasis as in [C1], put \(u_i=\sqrt{h_i}w_i\) for a generic sketch column \(w\), \(s=\|u\|^2\), and \(e=u/\sqrt s\). The input Gaussian variable in this basis is \(Z=(Z_1,\ldots,Z_v)\sim N(0,I_v)\). Define the positively normalized coordinate mass \(q_i=e_i^2=h_iw_i^2/s\); it sums to one. The feature belongs to \(\mathcal{H}_v=L^2(N(0,I_v))\), represented as
\[
              F_w(Z)=\sum_{k\ge0}a_k(s)
                    \mathrm{He}_k(e^\top Z)/\sqrt{k!}.
\]
As in [C1, Eq. (16)], for each degree \(k\),
\[
 \frac{\mathrm{He}_k(e^\top Z)}{\sqrt{k!}}
    =\sum_{|\mathbf{n}|=k}
        \sqrt{\frac{k!}{\prod_i n_i!}}\,
          \prod_i e_i^{n_i}\,
          \Psi_{\mathbf{n}}(Z),\qquad
     \Psi_{\mathbf{n}}(Z)=\prod_i
                      \mathrm{He}_{n_i}(Z_i)/\sqrt{n_i!}.
 \tag{8}
\]
The normalized basis vectors are orthonormal, and the squared coefficients within a degree are exactly multinomial occupancy probabilities from \(k\) independent draws of the distribution \(q_i\). This is the Hermite generating-function identity; no additional independence of coordinates of the randomized feature vector is used.

Divide coordinates into dyadic bins \(I_t=\{2^t,\ldots,2^{t+1}-1\}\cap\{1,\ldots,v\}\), \(L_t=2^t\), omitting empty bins but using the nominal lengths \(L_t\) even for the final partial bin. Define
\[
            B(w)=\sup_{t\ge0} L_t^{-1}
                              \sum_{i\in I_t}w_i^2 .
\]
By the Gaussian chi-square union bound in [C2, Eq. (9)], \(P(B>x)\le Ce^{-x/8}\) for \(x\ge4\), uniformly in \(v\). Also \(s\ge c_-w_1^2\) and \(E s\le c_+\sum_{i\ge1}i^{-\alpha}<\infty\). Consequently for every \(\epsilon>0\) there exist fixed constants \(0<s_-<s_+<\infty\) and \(B_+<\infty\) such that the event
\[
             \mathfrak{G}=\{s\in[s_-,s_+],\ B(w)\le B_+\}
 \tag{9}
\]
has probability at least \(1-\epsilon\), uniformly in \(v\). A column in this event will be called selected for this upper-bound argument; it need not coincide with the selected set from the lower bound. For every such column its probability mass in a dyadic bin satisfies
\[
                  p_t:=\sum_{i\in I_t}q_i
                       \le C_0 L_t^{1-\alpha}.
 \tag{10}
\]
Indeed \(h_i\le c_+ L_t^{-\alpha}\), the Gaussian square sum in the bin is at most \(B_+L_t\), and \(s\ge s_-\). The constant \(C_0=c_+B_+/s_-\) is deterministic for the chosen good-column event. All estimates below are uniform on (9).

Fix an integer \(K\ge2\), put \(m=K^{1/\alpha}\), and write \(t_0=\lfloor\log_2 m\rfloor\). We will construct one deterministic Hermite profile subspace \(P_K\) with
\[
      \operatorname{rank}P_K \le \exp(C_3 m),\qquad
      \|(I-P_K)F_w\|^2\le C_4 e^{-c_4\sqrt K}
                              \quad\text{on }\mathfrak{G} .
 \tag{11}
\]
The rank bound is independent of the dimension \(v\). Unlike the polynomial-tail projection in [C2], the present one has exponentially small multinomial exclusion probability, needed for the analytic activation.

For low bins \(t\le t_0\) (their nominal length \(L_t\le m\)), choose integer budgets
\[
                    U_t=\lceil D_0 K L_t^{1-\alpha}\rceil
\]
with \(D_0\ge e^2 C_0\). For high bins \(t=t_0+1+j\), \(j\ge0\), instead impose **one shared weighted budget**: if \(b_j=\sum_{i\in I_{t_0+1+j}}n_i\) denotes a profile's high-bin count, require
\[
                         \sum_{j\ge0}(j+1)b_j\le D_1m .
 \tag{12}
\]
Here \(D_1\) will be fixed sufficiently large. A profile \(\mathbf{n}\in\mathbb{N}_0^v\) is retained if it satisfies \(|\mathbf{n}|\le K\), every low-bin count bound \(U_t\), and (12). Define \(P_K\) to be the orthogonal projection onto the span of its \(\Psi_{\mathbf{n}}\) basis functions, including the zero profile. The high-bin budget implies that no bin with \(j+1>D_1m\) can have a positive count, so the allowed profiles are finite even if the coordinate index set were infinite. For finite \(v\) the same definition simply forces absent bins to have count zero.

### 3.1. Exponential multinomial exclusion probability

For a selected column and \(k\le K\), use the \(k\) iid coordinate draws which describe the squared coefficients in (8). Each low-bin count is binomial with mean \(kp_t\le C_0 K L_t^{1-\alpha}\). Since \(U_t\ge e^2 kp_t\), the standard Chernoff bound gives, when the event is possible,
\[
       P\{\text{low-bin count}>U_t\}
            \le (e kp_t/U_t)^{U_t}\le e^{-U_t}.
\]
If the threshold is larger than \(k\), or \(p_t=0\), the event is impossible. Because \(L_t\le m\) and \(K=m^\alpha\),
\(K L_t^{1-\alpha}\ge K m^{1-\alpha}=m\).
Thus every low-bin failure probability is at most \(e^{-D_0m}\). The number of low bins is \(O(\log K)\), so their total failure probability is at most \(e^{-c_5 m}\) for large \(K\), with a fixed \(c_5>0\).

For the high bins indexed by \(j\ge0\), their nominal lengths satisfy
\[
                  m2^j<L_{t_0+1+j}\le 2m2^j.
\]
So (10) yields \(p_{t_0+1+j}\le C_0m^{1-\alpha}2^{-j(\alpha-1)}\). The count statistic \(Y=\sum_{j\ge0}(j+1)b_j\) is the sum of \(k\) iid nonnegative integer costs of a draw: cost zero in any low bin, and \(j+1\) in high bin \(j\). For a fixed \(t_* \in(0,(\alpha-1)\log2)\), its exponential moment is bounded by
\[
 \begin{split}
 E_q e^{t_*Y}
   &=\left[1+\sum_{j\ge0}p_{t_0+1+j}
                       (e^{t_*(j+1)}-1)\right]^k\\
   &\le\exp\!\left[
        K C_0m^{1-\alpha}\sum_{j\ge0}
                    2^{-j(\alpha-1)}e^{t_*(j+1)}\right]
        =\exp(C_6m).
 \end{split}
 \tag{13}
\]
The series converges by the chosen strict inequality for \(t_*\), and \(K m^{1-\alpha}=m\). Empty high bins contribute zero, so the same bound covers arbitrarily small or large finite \(v\). Markov's inequality gives
\[
 E_q[1_{\{Y>D_1m\}}]\le \exp[-(t_*D_1-C_6)m].
\]
Choose the fixed \(D_1>(C_6+1)/t_*\). The high-bin failure probability is then at most \(e^{-m}\). Combining with the low-bin union bound proves, uniformly over all selected columns and all degrees \(0\le k\le K\),
\[
             P_{q,k}\{\text{profile excluded from }P_K\}
                              \le C e^{-c m}.
 \tag{14}
\]
Note that this exponential bound controls large coordinate labels even when there are far more than polynomially many candidate coordinates; no separate coordinate cutoff or assumptions on the number of actual bins are needed.

### 3.2. Sharp rank bound by weighted counting and entropy

The low-bin profile count is at most \(\prod_{t\le t_0}\binom{L_t+U_t}{U_t}\), even for truncated bins. As in [C2, §3], since \(U_t\le C K L_t^{1-\alpha}\) and \(L_t\le m\), the logarithm of each factor is bounded by
\[
             L_t[1+\log(1+U_t/L_t)]
                    \le C L_t[1+\log(m/L_t)].
\]
The dyadic sum is \(O(m)\) by \(\sum_{j\ge0}2^{-j}(j+1)<\infty\).

Now consider high-bin count lists \((b_0,b_1,\ldots)\) of nonnegative integers satisfying (12). Their number is at most
\[
        e^{D_1m}\prod_{j\ge0}(1-e^{-(j+1)})^{-1}
                         \le C e^{D_1m}.
 \tag{15}
\]
Indeed each admissible list has \(\exp[-\sum (j+1)b_j]\ge e^{-D_1m}\), while the sum of those weights over all finite-support lists equals the product of geometric series. To justify the infinite product, first sum lists supported on \(j\le J\), then take \(J\to\infty\) by monotone convergence. The product converges since \(\sum_{j\ge0} e^{-(j+1)}<\infty\) and the negative logarithms of \(1-e^{-(j+1)}\) have summable order. This gives (15) irrespective of the actual finite input dimension.

Fix one admissible count list. In high bin \(j\) of nominal length \(L_j'=L_{t_0+1+j}\le2m2^j\), with \(b_j>0\), the number of coordinate profiles of total exactly \(b_j\) is at most \(\binom{L_j'+b_j}{b_j}\), so
\[
 \begin{split}
 \log\binom{L_j'+b_j}{b_j}
  &\le b_j[1+\log(1+L_j'/b_j)]\\
  &\le C(j+1)b_j+
                 b_j\log((D_1+1)m/b_j).
 \end{split}
 \tag{16}
\]
Indeed \(1+L_j'/b_j\le (1+2^{j+1})(1+m/b_j)\); since \(b_j\le D_1m\), \(1+m/b_j\le(D_1+1)m/b_j\). A bin of zero count has one profile. By (12), the first terms on the right of (16) sum to at most \(CD_1m\). For the second terms write \(B_{\rm tot}=\sum_j b_j\le D_1m\). If \(B_{\rm tot}=0\) the sum is zero. Otherwise put \(p_j'=b_j/B_{\rm tot}\), interpreting \(0\log0=0\). Then
\[
 \sum_{j:b_j>0} b_j\log((D_1+1)m/b_j)
     =B_{\rm tot}\log((D_1+1)m/B_{\rm tot})
                  +B_{\rm tot} H(p').
\]
The first term is \(O(m)\), by boundedness of \(x\log((D_1+1)/x)\) for \(0<x\le D_1\). For the entropy term use the geometric reference probability \(\gamma_j=2^{-(j+1)}\) on \(j\ge0\). Nonnegativity of relative entropy gives
\[
       H(p')=-\sum_j p_j'\log p_j'
               \le(\log2)\sum_j(j+1)p_j'.
\]
The reference probability sums to one, and the finite-support \(p'\) has finite right-hand side by (12). For instance this entropy inequality follows directly from \(\sum p'_j\log(\gamma_j/p'_j)\le\log\sum_{j:p'_j>0}\gamma_j\le0\) by concavity of the logarithm. After multiplication by \(B_{\rm tot}\), the bound is at most \((\log2)D_1m\). Thus for each fixed count list, the logarithm of the total number of high-bin coordinate profiles is \(O(m)\), uniformly over the list.

Multiplying this by the number of count lists (15), and by the low-bin bound, proves
\(\operatorname{rank}P_K\le e^{C_3m}\). We have counted even after dropping the global constraint \(|\mathbf{n}|\le K\), so the actual profile count is no larger. This verifies the first part of (11) at the exact exponent \(K^{1/\alpha}\).

### 3.3. Orthogonal projection error

For a selected column, orthogonality across degrees and within (8) gives
\[
 \|(I-P_K)F_w\|^2
      =\sum_{k>K}|a_k(s)|^2+
         \sum_{k=0}^K |a_k(s)|^2
             P_{q,k}\{\text{profile excluded}\}.
\]
This is an exact equality because \(P_K\) is the coordinate projection onto retained orthonormal basis functions. The first term is bounded by \(Ce^{-c\sqrt K}\) from (7). The second is bounded by \(Ce^{-c' m}\sum_k|a_k(s)|^2\le Ce^{-c' m}\) from (14) and boundedness of the activation. Since \(1<\alpha<2\), \(m=K^{1/\alpha}\) grows faster than \(\sqrt K\); hence their sum is at most \(C_4e^{-c_4\sqrt K}\) for fixed constants. This proves the second part of (11), uniformly on (9). Centering the feature removes its constant component, which is retained by \(P_K\), so its orthogonal residual is unchanged.

## 4. Upper spectral bound after principal restriction

Fix \(j_d/d\to\theta>0\). Choose \(\epsilon<\theta/8\) in (9), and choose the deterministic constants \(s_-,s_+,B_+\) accordingly. Let \(\mathcal{J}\) be the random set of selected columns satisfying (9). Because the column draws are independent, their selection indicators are independent identically distributed Bernoulli variables at each \(d\), with success probability at least \(1-\epsilon\). Chebyshev's inequality gives, with probability tending to one,
\[
             b_d:=d-|\mathcal{J}|\le \theta d/4 .
 \tag{17}
\]
The actual success probability may depend on \(v,H_d\); the margin in its lower bound is uniform.

Set \(K=\lfloor a(\log d)^\alpha\rfloor\) for fixed \(a>0\) so small that \(C_3a^{1/\alpha}<1/2\), with \(C_3\) from (11). The deterministic projection rank \(D_K\) is then at most \(d^{1/2}=o(d)\). On the selected principal Gram block \(K_d[\mathcal{J}]\), the exact orthogonal feature splitting gives two positive semidefinite matrices,
\[
 K_d[\mathcal{J}]=K_d^{\mathrm{low}}+K_d^{\mathrm{err}},
 \qquad
 \operatorname{rank}K_d^{\mathrm{low}}\le D_K,
 \qquad
 \operatorname{tr}K_d^{\mathrm{err}}
      =\frac1d\sum_{i\in\mathcal{J}}\|(I-P_K)F_{w_i}\|^2
       \le C e^{-c\sqrt K}.
 \tag{18}
\]
The normalization is still the original \(1/d\), not \(1/|\mathcal{J}|\), since this is a literal principal block. The last inequality is deterministic on the selected columns by (11). The same identity holds for the centered Gram block with identical residuals.

By principal-submatrix interlacing, for \(j_d>b_d\),
\[
        \lambda_{j_d}(K_d)\le
                \lambda_{j_d-b_d}(K_d[\mathcal{J}]).
\]
On (17), \(j_d-b_d-D_K\ge \theta d/2\) for all sufficiently large \(d\), since \(j_d/d\to\theta\) and \(D_K=o(d)\). Weyl's inequality, then the positive matrix trace bound, applied to (18) give
\[
 \lambda_{j_d}(K_d)
       \le \lambda_{j_d-b_d-D_K}(K_d^{\mathrm{err}})
       \le \frac{\operatorname{tr}K_d^{\mathrm{err}}}
                       {j_d-b_d-D_K}
       \le \frac{C'}d e^{-c\sqrt K}
       \le \frac{C'}d e^{-c'(\log d)^{\alpha/2}} .
\]
The constant prefactor \(C'\) can be absorbed into a smaller positive \(c'\) for all sufficiently large \(d\). This proves the upper half of (3) with probability tending to one. The lower half is the previously established [T, Eq. (4)], which is unaffected by this distinct principal selection in the upper proof; the intersection of their two high-probability events still has probability tending to one. Thus (3) follows for the raw Gram and the centered Gram (both component arguments apply unchanged to the latter).

## 5. Source and precise scope

[PXY] Elliot Paquette, Ke Liang Xiao and Yizhe Zhu, *Power-Law Spectrum of the Random Feature Model*, arXiv:2603.14578v2, 19 November 2026, https://arxiv.org/abs/2603.14578v2. The polynomial theorem, §2.1, Open Question 1 and Appendix H about the numerical high-Hermite floor are direct antecedents. Elliot Paquette's 2026 summer-school notes, https://elliotpaquette.github.io/summer-school-2026-notes/modules/01-power-law-covariance.html, also explicitly pose the ReLU/tanh extension.

[C1] Blake Stone, *The logarithmic bulk spectral law of nonpolynomial random features under power-law Gaussian covariance*, 31 December 2026. Hermite multinomial expansion and angle-based lower estimates.

[C2] Blake Stone, *Constant-order sharp bulk spectral floor and population approximation tail for nonpolynomial random features*, 31 December 2026. Dyadic Gaussian square-sum control and the polynomial-tail sparse-Hermite approximation antecedents.

[T] Blake Stone, *Smooth tanh and logistic random features do not preserve the input spectral power in the fractional-rank bulk*, 31 December 2026. Uniform compact-variance root-exponential **lower** Hermite tail, exact Fourier normalization, relative Gram angular lower estimate and initial bulk power exponent. The present work adds the matching stretched-log upper estimate.

The classical root-exponential Hermite coefficient scale is not new: see John P. Boyd, *Asymptotic coefficients of Hermite function series*, J. Comput. Phys. 54 (1984), 382–410, DOI 10.1016/0021-9991(84)90124-4. Related neural Gram eigenvalue lower-bound methodology is in Abhishek Panigrahi, Abhishek Shetty and Navin Goyal, *Effect of Activation Functions on the Training of Overparametrized Neural Nets*, ICLR 2020, https://openreview.net/pdf?id=rkgfdeBYvH, Appendix I. Also see the coefficient-specific MathOverflow questions 331188 and 342097 and the public Left to Solve candidate on the latter, https://lefttosolve.com/p/mo-342097. The Fourier upper calculation is included solely to fix normalization and uniformity. The standard multinomial generating function, Chernoff bounds, elementary binomial entropy bounds, nonnegativity of relative entropy and principal interlacing are classical tools. The proposed new mechanism is the exponentially accurate anisotropic dyadic occupancy projection of rank \(\exp(O(K^{1/\alpha}))\), and its use for the matching stretched-log bulk spectral law in this finite random-feature model.

The statement is restricted to \(1<\alpha<2\), unshifted tanh/logistic and fixed interior fractional ranks, under Gaussian input and independent Gaussian sketch with population expectation over the input. It does not address a fixed finite input dimension, \(\alpha\ge2\), a limiting multiplicative stretched-log constant, the head spectrum, population feature-operator trace tail for these nonhomogeneous analytic activations, finite input sample sizes, or trained networks. There is no claim that the source's polynomial theorem is false or that spectral-power preservation over every head regime is impossible.
