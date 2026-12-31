# At the critical input exponent two the bulk spectral power of smooth random features depends on activation slope

Blake Stone — mathematical research note, 31 December 2026

## Abstract

The preceding notes determine two different fractional-rank bulk spectral powers for unshifted tanh and logistic random features under Gaussian input covariance \(h_i\asymp i^{-\alpha}\): power \(-1\) when \(1<\alpha<2\), and power \(-\alpha\) when \(\alpha>2\) and the input dimension is at least feature width. We prove a distinct slope-dependence result exactly at \(\alpha=2\). For every fixed rank fraction \(0<\theta<1\) and every \(0<\epsilon<1/2\), all sufficiently small fixed activation slopes \(\kappa>0\) have fractional-rank eigenvalues between \(c_\kappa d^{-2}\) and \(d^{-2+\epsilon}\) with probability tending to one; sufficiently large fixed slopes instead give eigenvalues between \(d^{-1-\epsilon}\) and \(C/d\). These bands are disjoint for large \(d\). The small-slope proof quantifies the dyadic weighted profile approximation at degree cutoff \(K\asymp\kappa^2(\log d)^2\), so its leading rank coefficient and profile loss can be tuned simultaneously. The large-slope proof retains explicit slope dependence in the Fourier Hermite lower tail. No exact critical exponent for a given fixed slope, or sharp slope threshold, is asserted.

## 1. Exact statement and quantifier order

Let \(d\to\infty\) and \(v=v(d)\ge d\). Let \(W=(w_1,\ldots,w_d)\in\mathbb{R}^{v\times d}\) have independent standard Gaussian entries and let \(X\sim N(0,H_d)\) be independent of \(W\). Assume the decreasing eigenvalues of the deterministic positive definite covariance \(H_d\) satisfy
\[
            c_- i^{-2}\le h_i\le c_+ i^{-2},
                \qquad 1\le i\le v ,
 \tag{1}
\]
for fixed \(0<c_-\le c_+<\infty\). For each fixed \(\kappa>0\), take either unshifted activation
\[
           f_\kappa(z)=\tanh(\kappa z),\qquad
           f_\kappa(z)=\frac1{1+e^{-\kappa z}} .
 \tag{2}
\]
Define the feature vector \(\Phi_\kappa(X)=(f_\kappa(w_j^\top X))_{j=1}^d\), the raw matrix \(K_{d,\kappa}=d^{-1}E_X[\Phi_\kappa(X)\Phi_\kappa(X)^\top]\), and its centered counterpart \(K_{d,\kappa}^{\mathrm{c}}=d^{-1}\operatorname{Cov}_X(\Phi_\kappa(X))\). The expectation is over the Gaussian input only, at the sampled sketch. Denote eigenvalues in decreasing order by \(\lambda_j\). Fix any deterministic rank sequence \(j_d/d\to\theta\in(0,1)\).

**Theorem.** For every \(0<\epsilon<1/2\), there exist constants \(0<\kappa_{\rm small}<\kappa_{\rm large}<\infty\), depending only on \(\epsilon,\theta,c_\pm\) and the chosen activation family, with the following statements. For every **fixed** \(0<\kappa\le\kappa_{\rm small}\) there is \(c_\kappa>0\) such that
\[
  P\{c_\kappa d^{-2}\le \lambda_{j_d}(K)\le d^{-2+\epsilon}\}
                         \longrightarrow1 .
 \tag{3}
\]
For every **fixed** \(\kappa\ge\kappa_{\rm large}\) there is a constant \(C_\theta>0\) such that
\[
  P\{d^{-1-\epsilon}\le \lambda_{j_d}(K)\le C_\theta/d\}
                         \longrightarrow1 .
 \tag{4}
\]
Here \(K\) may denote either \(K_{d,\kappa}\) or \(K_{d,\kappa}^{\mathrm{c}}\), and probabilities are over \(W\). The covariance bounds and the rank fraction are the same in both statements. Constants in the activation-family conclusions can be chosen for both families by taking the smaller of the two small-slope bounds and the larger of the large-slope bounds. We do not assert uniform convergence over all \(\kappa\) in either unbounded/open slope range; first fix \(\kappa\) and then take \(d\to\infty\). Constants \(c_\kappa\) and convergence thresholds may depend on the fixed slope.

Since \(\epsilon<1/2\), the upper power in (3) is strictly below the lower power in (4). Thus a slope-independent critical bulk spectral exponent cannot describe both ranges in this model, even without assuming that each fixed slope has an exact limiting exponent. The theorem does not determine the limiting exponent at intermediate slopes, a sharp slope threshold, or a transition formula. The model, matrix normalization and covariance class are those of the companion notes and of Paquette–Xiao–Zhu [PXY]. Their polynomial theorem is not challenged.

## 2. Preliminary uniform facts and explicit slope-dependent Hermite estimates

Rotate into the eigenbasis of \(H_d\). For a generic standard Gaussian sketch column \(w\), set
\[
 u_i=\sqrt{h_i}w_i,\quad s=\|u\|^2,\quad e=u/\sqrt s,\quad
             q_i=e_i^2,\qquad Z\sim N(0,I_v).
\]
The feature is \(F_w(Z)=f_\kappa(u^\top Z)\). Its normalized one-dimensional Hermite coefficients at variance \(s\) are
\[
     a_k(s,\kappa)=E[f_\kappa(\sqrt s Z_1)\mathrm{He}_k(Z_1)]/\sqrt{k!}.
\]
By their orthogonal expansion and boundedness of the two activations,
\(\sum_{k\ge0}|a_k(s,\kappa)|^2\le1\) for every \(s>0\). The matrix of any set of Hermite degrees is a positive semidefinite Gram matrix. Centering removes only degree zero. The multivariate Hermite identity in [C1, Eq. (16)] and [TS, Eq. (8)] describes the squared coefficient distribution in each degree \(k\) as the multinomial distribution from \(k\) independent draws of \(q_i\).

The following Gaussian norm facts do not depend on \(\kappa\). Since \(s\ge c_-w_1^2\) and \(E s\le c_+\sum_{i\ge1}i^{-2}<\infty\), for each \(\epsilon_g>0\) there is a fixed compact interval \([s_-,s_+]\subset(0,\infty)\) with norm selection probability at least \(1-\epsilon_g\), uniformly in \(v,H_d\). Split coordinates into dyadic bins \(I_t=\{2^t,\ldots,2^{t+1}-1\}\cap\{1,\ldots,v\}\), nominal length \(L_t=2^t\), and let
\[
                    B(w)=\sup_{t\ge0}L_t^{-1}
                                         \sum_{i\in I_t}w_i^2 .
\]
The uniform chi-square union bound in [C2, Eq. (9)] gives \(P(B>x)\le Ce^{-x/8}\) for \(x\ge4\), including final partial bins. Thus for any prescribed \(\epsilon_g\), we can choose fixed \(s_\pm\) and \(B_+<\infty\), independent of the slope, so that
\[
           \mathfrak{G}=\{s\in[s_-,s_+],\ B\le B_+\}
                 \quad\text{has probability at least }1-\epsilon_g .
 \tag{5}
\]
For every such column its normalized mass in bin \(I_t\) obeys
\[
                         p_t:=\sum_{i\in I_t}q_i\le C_0/L_t,
                     \qquad C_0=c_+ B_+/s_- .
 \tag{6}
\]
This follows directly from (1) and the defining block bound. All constants in (5)–(6) can be fixed before choosing small or large slopes.

### 2.1. Slope dependence of the Hermite tail

The previous Fourier calculation [T, Eq. (10)] for \(g_a(z)=\tanh(a z)\), \(a>0\), gives, for odd \(k\ge1\),
\[
    |c_k(a)|=\frac1{a\sqrt{k!}}\int_0^\infty
            \frac{\omega^k e^{-\omega^2/2}}
                           {\sinh(\pi\omega/(2a))}\,d\omega ,
                    \qquad c_{2m}(a)=0 .
 \tag{7}
\]
For convenience we record two consequences with explicit \(a\)-variation. They use the same Gaussian integration-by-parts, derivative Fourier transform and parity argument as [T], not a new origin claim for the classical root-exponential Hermite scale.

First, for every \(a>0\), restricting the integral to \([\sqrt k,\sqrt k+1]\), using \(1/\sinh x\ge2e^{-x}\), the log-concavity estimate for \(\omega^k e^{-\omega^2/2}\) on this interval, and Stirling's upper bound, gives for positive odd \(k\)
\[
        |c_k(a)|\ge\frac{c}{a k^{1/4}}
                     \exp[-\pi(\sqrt k+1)/(2a)] ,
 \tag{8}
\]
where the absolute constant \(c>0\) is independent of \(k,a\). For tanh \(a=\kappa\sqrt{s}\); for logistic \(a=\kappa\sqrt{s}/2\) and the nonconstant coefficients are one half of \(c_k(a)\). Thus for each fixed \(\kappa>0\) there is \(c_\kappa>0\), and for a fixed compact interval \(s\in[s_-,s_+]\) there is a constant \(C_s\) independent of \(\kappa\), such that for every large integer \(L\),
\[
          \tau_L(s,\kappa):=\sum_{k\ge L}|a_k(s,\kappa)|^2
                \ge c_\kappa L^{-1/2}
                                e^{-C_s\sqrt L/\kappa}.
 \tag{9}
\]
Indeed take the square of (8) at the least odd \(k\ge L\), \(k\le L+1\). The factors involving \(a^{-2}\) and the extra constant in its exponential can be absorbed into \(c_\kappa\) using the compact \(s\) range. The \(\sqrt L/\kappa\) exponential coefficient can be chosen from \(s_-\) alone (and fixed numerical constants), as required.

Second, for \(0<\kappa\le1\) and a fixed compact variance interval, there are constants \(c_1,c_2>0\) independent of this slope range, and \(C_\kappa<\infty\) possibly depending on the fixed slope, such that
\[
       \sum_{k>K}|a_k(s,\kappa)|^2
             \le C_\kappa\left(e^{-c_1 K}
                              +e^{-c_2\sqrt K/\kappa}\right)
       \quad(s\in[s_-,s_+],\,K\ge2).
 \tag{10}
\]
For completeness, split (7) at \(\omega=\sqrt k/2\). On the lower range use \(1/\sinh(\pi\omega/(2a))\le 2a/(\pi\omega)\). The factor \(a\) cancels the \(1/a\) outside the integral. By Stirling's lower bound the remaining expression is at most \(C k^{-5/4}(\sqrt e/2)^k\). On the upper range let \(\sigma=\pi/(2a)\). For \(a\le\kappa\sqrt{s_+}\le\sqrt{s_+}\), or half this value for logistic, \(\sigma\omega\ge \pi/(4\sqrt{s_+})\) for \(k\ge1\). Then \(1/\sinh(\sigma\omega)\le C_{s_+}e^{-\sigma\omega}\), and on \(\omega\ge\sqrt k/2\) this is at most \(C_{s_+}e^{-c\sqrt k/\kappa}\) with \(c=\pi/(4\sqrt{s_+})>0\) valid for both families. The normalized full integral of \(\omega^k e^{-\omega^2/2}\) is \(O(k^{-1/4})\) by Stirling, and \(1/a\) is bounded by \(C_s/\kappa\) at fixed slope on the compact variance interval. Squaring and summing the two contributions establishes (10): the exponentially small-in-\(k\) contribution is a geometric tail, and the root-exponential tail is bounded by integrating \(e^{-c\sqrt x/\kappa}\) at \(x\ge K\) and absorbing its \(\sqrt K\) prefactor by reducing the positive exponent constant. Since \(\kappa\le1\), that absorption uses a positive \(c_2\) independent of \(\kappa\); a finite multiplicative \(C_\kappa\) is permitted. This proves both coefficient statements with the precise dependence needed below.

## 3. Large fixed slopes

Fix \(\theta<\theta_1<1\). Choose a compact variance interval \([s_-,s_+]\) having probability larger than \(\theta_1\) by a fixed positive margin, independently of \(\kappa\), and select all columns in that interval. The angular separation estimate of [C1, Eq. (12)] or [T, Eq. (14)] applies here without change: its proof does not assume homogeneous activation or any constraint on \(\alpha\) other than \(\alpha>1\). At \(\alpha=2\) and \(v\ge d\), take \(r=\lceil\log d\rceil\). With probability tending to one there are at least \(\theta_1d\) selected columns, and their distinct normalized correlations obey \(|\rho_{ij}|\le1-c_a/r\) for some constant \(c_a>0\) independent of slope. As proved in those notes, this uses conditional first-\(r\)-coordinate Gaussian projection and a union bound over all column pairs.

Set \(L_d=\lceil 4c_a^{-1}r\log d\rceil\), so \(L_d\asymp(\log d)^2\) with fixed constants. On the selected block, its Hermite degree-\(\ge L_d\) Gram has diagonal \(d^{-1}\tau_{L_d}(s_i,\kappa)\). Normalize by \(D=\operatorname{diag}(\sqrt{\tau_{L_d}(s_i,\kappa)})\); the relative Gram \(d D^{-1}T_dD^{-1}\) has diagonal one and off-diagonal magnitude at most \(|\rho_{ij}|^{L_d}\le d^{-4}\), by coefficient Cauchy–Schwarz, exactly as in [T, Eq. (15)]. Gershgorin and diagonal congruence then bound its absolute least eigenvalue below by \((1-d^{-3})d^{-1}\min_i\tau_{L_d}(s_i,\kappa)\). Formula (9) gives for some fixed \(C_*>0\) independent of slope
\[
 \lambda_{\min}(T_d)
      \ge c_\kappa\,d^{-1-C_*/\kappa}
                                      (\log d)^{-1}.
 \tag{11}
\]
Here \(L_d^{-1/2}\asymp1/\log d\), and \(C_s\sqrt{L_d}/\kappa\le(C_*/\kappa)\log d\) for large \(d\), with \(C_*\) determined by the norm interval and angular constant (not by \(\kappa\)). The upper bound on \(L_d\) permits the choice of a single \(C_*\) for all fixed slopes.

The other Hermite degrees are positive semidefinite, and \(j_d\le\theta_1d\) for large \(d\), so principal interlacing gives the same lower bound for the full raw or centered Gram at rank \(j_d\), on the high-probability selection event. If \(\kappa_{\rm large}\) is chosen so that \(C_*/\kappa_{\rm large}<\epsilon/2\), then for every fixed \(\kappa\ge\kappa_{\rm large}\), the fixed positive \(c_\kappa\) and \((\log d)^{-1}\) are absorbed into \(d^{-\epsilon/2}\) for large \(d\). This yields \(\lambda_{j_d}(K)\ge d^{-1-\epsilon}\) with probability tending to one. Finally \(\operatorname{tr}K\le1\), for the raw matrix by bounded activation and for the centered by positive covariance reduction. Thus \(\lambda_{j_d}(K)\le1/j_d\le C_\theta/d\), proving (4).

## 4. Small fixed slopes: degree and weighted profile budgets

The lower bound at small slopes, for each fixed \(\kappa>0\), is the degree-one argument of [A, §5] for the above-two result with \(\alpha=2\). Its proof does not require \(\alpha>2\): it uses only \(h_i\ge c_-i^{-\alpha}\), \(v\ge d\), and positivity of the first normalized Hermite coefficient on a compact variance interval for tanh or logistic at fixed \(\kappa\). Thus for any \(\kappa>0\) fixed, \(\lambda_{j_d}(K)\ge c_\kappa d^{-2}\) with probability tending to one. More explicitly that proof interlaces the linear feature matrix \(d^{-1}W^\top H_dW\) with its compact-norm principal block, uses a rectangular Gaussian singular-value lower bound on a fixed fractional number of the first rows, then the positive bounded-below diagonal factor \(a_1(s,\kappa)/\sqrt s\). All steps and constants there apply at (1). We must prove the matching small-slope upper power up to arbitrary \(\epsilon\).

Choose \(\epsilon_g<\theta/8\) in (5), fixing the compact interval and \(C_0\) independently of slope. With probability tending to one the number of columns failing (5) is at most \(\theta d/4\), by independent Bernoulli concentration. Write \(\ell=\log d\).

Choose a fixed small number \(\delta\in(0,1)\) and a fixed \(t_*\in(0,\log2)\) so close to zero and \(\log2\), respectively, that
\[
                  (1-\delta)t_*/\log2>1-\epsilon/4 .
 \tag{13}
\]
These constants depend on \(\epsilon\), not \(\kappa\). Let \(A_*>0\) be a fixed large constant with \(c_2 A_*>2\) for the coefficient \(c_2\) in (10). For a fixed small slope \(0<\kappa\le1\) put \(r=A_*\kappa>0\), and introduce
\[
       K=\lceil r^2\ell^2\rceil,\qquad m=\sqrt K,\qquad
       t_0=\lfloor\log_2 m\rfloor,\qquad
       M=(1-\delta)\ell/\log2 .
 \tag{14}
\]
The small-slope condition will ensure \(r\) is sufficiently small but fixed as \(d\to\infty\); then \(r\ell\le m\le 2r\ell\) for all sufficiently large \(d\). The uniform Hermite tail (10) is at most \(C_\kappa d^{-2}\) at this \(K\), for large \(d\): indeed \(c_1K\) grows quadratically in \(\ell\) for each fixed \(r>0\), and \(c_2\sqrt K/\kappa\ge c_2 A_*\ell>2\ell\).

Use the same profile construction as [A, §3], with modified \(K,m\): retain Hermite basis profiles of degree at most \(K\), with low-bin counts \(t\le t_0\) at most
\[
                         U_t=\lceil D_0 K/L_t +D_2\ell\rceil ,
       \qquad D_0\ge e^2 C_0,\quad D_2>4,
 \tag{15}
\]
and high-bin counts \(b_j\) on \(t=t_0+1+j\), \(j\ge0\), obeying
\[
                           \sum_{j\ge0}(j+1)b_j\le M .
 \tag{16}
\]
Let \(P_d\) be the orthogonal projection onto this deterministic profile span, including the constant profile. Index sets are the actual finite input dimension, with nominal dyadic lengths used only for upper bounds. Formula (16) enforces a finite high-bin index even independent of \(v\).

### 4.1. Profile exclusion rate at small slopes

For every column in \(\mathfrak{G}\) and degree \(k\le K\), the low-bin occupancy mean is at most \(C_0 K/L_t\) by (6). Chernoff with the threshold (15) gives failure at most \(e^{-U_t}\le d^{-D_2}\) per low bin. There are \(O(\log \ell)\) of them, so total low-bin failure is at most \(C d^{-3}\), for large \(d\).

For high bins, their nominal lengths are between \(m2^j\) and \(2m2^j\). In (6) their mass is at most \(C_0 m^{-1}2^{-j}\). The exponential moment of the weighted bin count \(Y=\sum_{j\ge0}(j+1)b_j\), for the \(k\) multinomial draws, obeys as in [A, Eq. (13)]
\[
 E_q e^{t_*Y}
    \le\exp\!\left(K C_0m^{-1}
                    \sum_{j\ge0}2^{-j}e^{t_*(j+1)}\right)
     =e^{C_{t_*}m}.
\]
The constant \(C_{t_*}\) depends only on \(C_0,t_*\), not slope. This follows from the exact iid draw exponential moment and the convergent geometric series. Therefore
\[
 P_q(Y>M)\le e^{-t_*M+C_{t_*}m}
       \le d^{-(1-\delta)t_*/\log2+2C_{t_*}r}
                               \quad\text{for large }d .
\]
By (13), and choosing \(r>0\) so small that \(2C_{t_*}r<\epsilon/4\), the last expression is at most \(d^{-1+\epsilon/2}\). Together with the low-bin estimate, the total conditional profile exclusion probability is \(O(d^{-1+\epsilon/2})\), uniformly for all \(k\le K\) and all selected columns.

### 4.2. Quantified small-rank cost when \(m\asymp r\log d\)

We claim that there is a function \(e(r)\to0\) as \(r\downarrow0\), independent of \(d\) and the fixed slope other than through \(r\), such that for every sufficiently small fixed \(r>0\),
\[
           \log\operatorname{rank}P_d
                      \le (1-\delta+e(r)+o(1))\ell .
 \tag{17}
\]
The \(o(1)\) is as \(d\to\infty\) with \(r\) fixed. We prove this with the sharper leading count from the above-two result, making explicit the cost of \(m\) now being a small constant fraction rather than a vanishing fraction of \(\ell\).

For low bins \(L_t\le m\), (14)–(15) and \(\ell/m\le1/r\) give
\[
                \frac{U_t}{L_t}
                   \le C(1+r^{-1})(m/L_t)^2
\]
for large \(d\). Their total log profile count is at most a sum of
\[
  \log\binom{L_t+U_t}{L_t}
       \le L_t[1+\log(1+U_t/L_t)]
       \le C L_t[1+\log(1/r)+\log(m/L_t)]
\]
when \(r<1\). The dyadic sum is \(O(m[1+\log(1/r)])\le C r[1+\log(1/r)]\ell\). Constants here can be chosen independent of \(r\) for \(0<r<1\). This relative log cost vanishes as \(r\downarrow0\).

For high bins, the count-list estimate of [A, Eq. (17)] bounds the log of the total possible lists satisfying (16) by \(O(\sqrt M)=o(\ell)\): the proof weights each list by \(e^{-u\sum(j+1)b_j}\), uses the product of geometric series with log at most \(C/u\), and takes \(u=M^{-1/2}\). This factor is independent of the dimension.

Fix now one such count list. Split high bins into a near part \(0\le j<J\) and a far part \(j\ge J\), with
\[
                       J=\lfloor\tfrac12\log_2(1/r)\rfloor .
\]
For \(r>0\) fixed and small choose it so that \(J\ge1\). Then \(J\to\infty\) as \(r\downarrow0\) and \(m2^J\le m/\sqrt r\le 2\sqrt r\,\ell\) for large \(d\). In the near part, the total count per bin is at most \(M=O(\ell)\) and the nominal bin lengths are dyadic, increasing to \(L_* \asymp m2^J\asymp\sqrt r\,\ell\) (when counting the nominal bins even if actual ones are absent). It follows that the log number of their coordinate profiles is at most a sum of \(L_j'[1+\log(1+M/L_j')]\) over near bin lengths \(L_j'\le L_*\), by the usual binomial bound. Writing these lengths as \(L_*2^{-k}\) in reverse order and using \(\log(1+(M/L_*)2^k)\le\log(1+M/L_*)+k\log2\) gives a sum
\[
       O(L_*[1+\log(1+M/L_*)])
         \le C\sqrt r\, [1+\log(1/r)]\ell .
\]
Actual missing or partial bins only decrease the profile count. This relative cost again vanishes as \(r\downarrow0\).

For the far bins, the exact inequality [A, Eq. (18)] is
\[
   \log\binom{L'_j+b_j}{b_j}
         \le (\log2)(j+1)b_j+Cb_j+
                                  b_j\log(1+m/b_j)
                      \qquad(b_j>0),
\]
with constants independent of \(r\). Set \(B_f=\sum_{j\ge J}b_j\le M/(J+1)\). If \(B_f=0\) no entropy term is needed; otherwise [A, Eq. (19)] bounds the last sum by \(m+B_f H(p')\) for \(p_j'=b_j/B_f\) on the far set. As in [A, Eq. (20)], relative entropy to the geometric reference law
\(\gamma_j=(1-e^{-u_J})e^{-u_J j}\), \(j\ge0\), with \(u_J=(J+1)^{-1/2}\) yields
\[
 B_f H(p')\le u_J M+B_f\log(1/(1-e^{-u_J}))
    \le C\left[(J+1)^{-1/2}+
                \frac{\log(J+2)}{J+1}\right]\ell .
\]
Here all count profiles have finite support by (16) and the entropy expression is well-defined. The additional term \(C B_f\) is \(O(\ell/(J+1))\), and \(m\le2r\ell\). The leading far-bin contribution is still at most \((\log2)M=(1-\delta)\ell\). All other relative costs tend to zero as \(r\downarrow0\) because \(J\to\infty\).

Adding the low, near, far and count-list estimates proves (17), for example with a fixed large multiple of
\[
    e(r)=r(1+\log(1/r))+\sqrt r(1+\log(1/r))
                 +(J+1)^{-1/2}+\frac{\log(J+2)}{J+1}.
\]
The constant multiple may depend on the fixed choices in (5), (13), and (15), but not \(r\) or \(d\) for sufficiently small \(r\). This tends to zero. Discarding the global degree cap in these profile-count estimates only increases them. In particular choose \(r\) so small that \(e(r)<\delta/2\); then (17) yields
\[
                    \operatorname{rank}P_d\le d^{1-\delta/2+o(1)}
                                               =o(d).
 \tag{18}
\]
A slightly weaker exponent \(1-\delta/3\) also follows for all sufficiently large \(d\), and either is enough.

### 4.3. Projection error and Gram eigenvalue upper bound

The multinomial identity and orthogonality in (6) give, for every selected column,
\[
 \|(I-P_d)F_w\|^2
     =\sum_{k>K}|a_k(s,\kappa)|^2
          +\sum_{k=0}^{K}|a_k(s,\kappa)|^2
               P_{q,k}\{\text{profile excluded}\}
     \le C_\kappa d^{-2}+C d^{-1+\epsilon/2}.
\]
The upper bound uses (10) at the \(K\) of (14), the exclusion bounds of §4.1, and total Hermite coefficient energy at most one. The first constant may depend on fixed \(\kappa\), which is harmless as \(d\to\infty\). Thus the total error is at most \(C_\kappa' d^{-1+\epsilon/2}\) uniformly over selected columns for large \(d\). Centering removes the retained degree-zero basis vector and preserves the residual.

Take \(\kappa_{\rm small}>0\) so small that \(\kappa_{\rm small}\le1\), every \(r=A_*\kappa\) with \(0<\kappa\le\kappa_{\rm small}\) meets \(2C_{t_*}r<\epsilon/4\), lies in the counting regime of §4.2, and has \(e(r)<\delta/2\). This is possible because \(r\) is proportional to \(\kappa\) and \(e(r)\to0\). Fix any such slope.

On the event that at most \(\theta d/4\) columns fail (5), the selected principal Gram block has the exact positive-semi-definite orthogonal decomposition into rank at most \(\operatorname{rank}P_d\) and error trace at most \(C_\kappa' d^{-1+\epsilon/2}\): each scaled residual has weight \(1/d\), and there are at most \(d\) of them. By principal interlacing, Weyl and the trace bound as in [A, Eq. (24)], and because \(j_d\sim\theta d\) and the deterministic rank is \(o(d)\), the full Gram eigenvalue obeys
\[
                \lambda_{j_d}(K)
                          \le C_{\theta,\kappa}d^{-2+\epsilon/2}
                          \le d^{-2+\epsilon}
\]
for sufficiently large \(d\), on that event. This event has probability tending to one by independent Gaussian columns. Together with the degree-one linear lower bound at the beginning of §4 this proves (3). All choices preceding the final fixing of \(\kappa\) are deterministic and independent of width, as required by the theorem's quantifier order.

## 5. Interpretation and antecedents

The source is [PXY] Elliot Paquette, Ke Liang Xiao and Yizhe Zhu, *Power-Law Spectrum of the Random Feature Model*, arXiv:2603.14578v2, 19 November 2026, https://arxiv.org/abs/2603.14578v2; §2.1, Open Question 1 and Appendix H discuss general activations and the empirical high-Hermite floor. The [author's 2026 summer-school notes](https://elliotpaquette.github.io/summer-school-2026-notes/modules/01-power-law-covariance.html) explicitly pose a ReLU/tanh power-law preservation extension. The distinct recent result Young–Montúfar–Sonthalia, *One-Step Feature Learning in Two-Layer Networks: Polynomial Features*, arXiv:2612.15423v1, https://arxiv.org/abs/2612.15423v1, §4.3, explicitly distinguishes its one-gradient-step low-rank polynomial update with spherical scaling and shrinking preactivation variance from the unnormalized Gaussian population-input covariance model used here.

The companion notes, all dated 31 December 2026, are as follows:

- [C1] Blake Stone, *The logarithmic bulk spectral law of nonpolynomial random features under power-law Gaussian covariance*: Gaussian angular separation and multinomial Hermite representation.
- [C2] Blake Stone, *Constant-order sharp bulk spectral floor and population approximation tail for nonpolynomial random features*: dyadic Gaussian square-sum control.
- [T] Blake Stone, *Smooth tanh and logistic random features do not preserve the input spectral power in the fractional-rank bulk*: exact Fourier coefficient formula and relative Hermite-tail Gram normalization.
- [TS] Blake Stone, *The sharp stretched-logarithmic bulk floor for tanh and logistic random features*: root-exponential Hermite upper tail and weighted dyadic profile approximation.
- [A] Blake Stone, *Smooth random features preserve the bulk spectral power above the input exponent two*: refined leading rank counting coefficient and the degree-one Gaussian lower bound.

The classical root-exponential Hermite scale is credited to Boyd's 1984 Hermite function series coefficient work (DOI 10.1016/0021-9991(84)90124-4), with adjacent neural Gram eigenvalue methodology in Panigrahi–Shetty–Goyal, ICLR 2020, Appendix I, https://openreview.net/pdf?id=rkgfdeBYvH. The compact-slope Fourier bounds here are elementary quantified forms of these known ingredients. The new statement is the two disjoint critical spectral-power bands for fixed small and large slopes, using the tunable rank and profile-loss bounds in the strongly anisotropic source model. It neither asserts an exact critical exponent as a function of slope nor determines its continuity or a transition threshold. It also makes no claim at ranks near zero or exactly \(d\), at finite input sample sizes or for trained models. All slope conclusions are taken at fixed slope and fixed input covariance power bounds before sending the feature width to infinity.
