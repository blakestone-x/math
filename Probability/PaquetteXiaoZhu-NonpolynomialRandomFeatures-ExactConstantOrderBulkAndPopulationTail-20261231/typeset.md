# Constant-order sharp bulk spectral floor and population approximation tail for nonpolynomial random features

Blake Stone — mathematical research note, 31 December 2026

## Abstract

A companion note establishes the sharp logarithmic exponent of the fractional-rank eigenvalues of nonpolynomial homogeneous random features under power-law Gaussian input covariance. Here we strengthen its result to matching constant-order bounds with probability tending to one:
\[
      \lambda_{\lfloor\theta d\rfloor}
          \asymp \frac{1}{d(\log d)^{\alpha\beta}},
       \qquad 0<\theta<1 .
\]
The activation is homogeneous with polynomial Gaussian Hermite energy tail of exponent \(\beta\), and the eigenvalues of the input covariance have exponent \(\alpha>1\). The strengthening uses a deterministic dyadic-bin Hermite profile subspace of dimension \(\exp(O(K^{1/\alpha}))\), with expected approximation error of order \(K^{-\beta}\). A column-dependent degree cutoff controls every random Gaussian norm, without weakening this deterministic rank estimate. We also prove the matching approximation tail for the population feature covariance as an operator on Gaussian \(L^2\): its optimal rank-\(N\) squared approximation error has order \((\log N)^{-\alpha\beta}\). This holds for growing finite input dimension \(v\gtrsim\log N\), and for the countable-dimensional trace-class Gaussian input. For ReLU and Heaviside the exact logarithmic exponents are respectively \(3\alpha/2\) and \(\alpha/2\). We do not determine the individual head eigenvalues of the population operator or the least eigenvalue of the finite sketch.

## 1. Setting and statements

We use the model and results of the companion [C], *The logarithmic bulk spectral law of nonpolynomial random features under power-law Gaussian covariance*. After rotation into the input eigenbasis, use eigenvalues \(h_i\) with
\[
       c_- i^{-\alpha}\le h_i\le c_+ i^{-\alpha},
       \quad i=1,\ldots,v,\qquad \alpha>1,
 \tag{1}
\]
where \(c_-,c_+>0\) are fixed. The finite input dimension \(v\) may depend on the number of features. Let \(w=(w_i)\) and \(Z=(Z_i)\) be independent standard Gaussian vectors with independent coordinates, and put
\[
 u_i=\sqrt{h_i}w_i,\quad s=\|u\|^2,\quad e=u/\sqrt{s},
 \qquad F_w(Z)=f(u^\top Z).
 \tag{2}
\]
Our assumptions on \(f\) are exactly those of [C]: measurable, square-integrable under standard Gaussian measure, positively homogeneous of degree \(b\ge0\), with normalized Hermite coefficients \(a_k\) such that
\[
 f(z)=\sum_{k\ge0}a_k\mathrm{He}_k(z)/\sqrt{k!},
 \qquad
            \sum_{k\ge L}a_k^2\asymp L^{-\beta}
                      \quad(L\to\infty)
 \tag{3}
\]
for some \(\beta>0\). All constants in \(\asymp\) are positive and finite. As in [C], the homogeneity need only hold almost everywhere for each positive scaling.

Write \(\mathcal{H}_v=L^2(N(0,I_v))\). With independent Gaussian columns \(w_1,\ldots,w_d\), the \(d\times d\) feature Gram matrix is precisely the source normalization
\[
       (K_d)_{ij}=d^{-1}\langle F_{w_i},F_{w_j}\rangle_{\mathcal{H}_v}.
 \tag{4}
\]
Its centered version \(K_d^{\mathrm{c}}\) is the Gram matrix of \(F_{w_i}^{\mathrm{c}}=F_{w_i}-E_Z F_{w_i}\), with the same \(1/d\) factor.

**Theorem A (matching constants throughout the fractional-rank bulk).** For \(v=v(d)\ge c_0\log d\) with fixed \(c_0>0\), and every sequence \(j_d/d\to\theta\in(0,1)\), there are constants \(c,C>0\), independent of \(d,v\), such that
\[
  P\!\left\{
       \frac{c}{d(\log d)^{\alpha\beta}}
          \le\lambda_{j_d}(K)
          \le\frac{C}{d(\log d)^{\alpha\beta}}
       \right\}\longrightarrow1
 \tag{5}
\]
for \(K=K_d\) or \(K_d^{\mathrm{c}}\). The bounds hold simultaneously over ranks in a fixed compact subinterval of \((0,1)\) by applying them at its two endpoints. All constants may depend on \(\alpha,c_\pm,c_0,f\) and the fractional rank range. Here and below logarithms in asymptotic rates are natural. This is constant-order equivalence, not an equivalent with a specified limiting multiplicative constant.

For the population feature covariance operator, define on the real Hilbert space \(\mathcal{H}_v\)
\[
   \mathcal{C}_v=E_w[F_w\otimes F_w],
   \qquad
   \mathcal{C}_v^{\mathrm{c}}=E_w[F_w^{\mathrm{c}}\otimes F_w^{\mathrm{c}}],
 \tag{6}
\]
where \(g\otimes g\) denotes the positive rank-one operator \(z\mapsto\langle g,z\rangle g\). The \(w\) expectation here, unlike (4), is a population expectation over the random sketch vector. These are positive trace-class operators: \(E\|F_w\|^2=E[s^b]\sum a_k^2<\infty\), by (1), \(\alpha>1\) and Gaussian norm moments. Centered features satisfy the same bound. Write their eigenvalues in decreasing order, including multiplicities and appending zeros if appropriate.

**Theorem B (population spectral tail).** For every positive integer \(N\to\infty\) and every finite input dimension \(v=v(N)\ge c_0\log N\), uniformly over (1),
\[
       \sum_{k>N}\lambda_k(\mathcal{C})
                   \asymp (\log N)^{-\alpha\beta},
       \qquad
       \mathcal{C}=\mathcal{C}_v\text{ or }\mathcal{C}_v^{\mathrm{c}}.
 \tag{7}
\]
The same bound holds for a fixed infinite sequence \(h_i\) satisfying (1) for all \(i\ge1\), with the countable-dimensional Gaussian construction detailed in Section 6. The left side is the optimum mean-squared feature approximation error among deterministic subspaces of dimension at most \(N\) in the respective Gaussian Hilbert space. This is a trace-tail assertion, not an assertion of pointwise population eigenvalue equivalence.

The lower estimate in Theorem A is already proved in [C] with the precise constant order in (15) of that note. The matching constant-order upper, and both bounds of Theorem B with the same order, follow below from a stronger deterministic rank estimate.

## 2. Uniform random dyadic block control

Partition the positive coordinate indices into dyadic intervals
\[
           I_t=\{2^t,\ldots,2^{t+1}-1\},
           \qquad L_t=2^t,\quad t=0,1,\ldots .
\]
For finite \(v\) replace \(I_t\) by its intersection with \(\{1,\ldots,v\}\), omitting empty bins but still using \(L_t\) as the nominal bin length, including for the final partially filled bin. Define
\[
  B(w)=\sup_{t\ge0}\frac1{L_t}\sum_{i\in I_t,\ i\le v}w_i^2,
          \qquad Q(w)=\max(1,B(w)/s).
 \tag{8}
\]
In the infinite case all bins are included.

We record uniform moment properties. As in [C], for \(s=\sum h_iw_i^2\) and every fixed \(r\ge0\), \(E s^r\le C_r\) because its positive exponential moment of small fixed parameter is bounded by (1) and the convergent sum of \(h_i\). For every fixed \(r>0\) and all sufficiently large \(v\), \(E s^{-r}\le C_r'\): choose a fixed integer \(m>2r\); if \(v\ge m\), \(s\ge c_-m^{-\alpha}\chi_m^2\), whose indicated inverse moment is finite. Constants depend on \(r\) and the bounds in (1), but not \(v\). For \(\chi_m^2\) this inverse moment follows by integrating its gamma density at zero and infinity.

The quantity \(B\) has uniformly bounded moments of all fixed positive orders, including at infinite \(v\). In fact each bin sum is stochastically dominated by \(\chi_{L_t}^2\), even in a partially filled bin. For \(x\ge4\), using the exponential moment at parameter \(1/4\),
\[
   P\{\chi_L^2>x L\}
       \le 2^{L/2}e^{-xL/4}\le e^{-xL/8}.
\]
Since \(L_t=2^t\ge t+1\), a union bound gives
\[
        P\{B>x\}\le \sum_{t\ge0}e^{-x2^t/8}
                 \le \frac{e^{-x/8}}{1-e^{-x/8}}
                 \le C e^{-x/8}\qquad (x\ge4).
 \tag{9}
\]
The last constant can be fixed uniformly. In particular \(B<\infty\) almost surely in the countable case. Combining these observations with Hölder/Cauchy–Schwarz,
\[
                  E[s^b Q^\beta]\le C_{b,\beta}.
 \tag{10}
\]
For clarity, \(Q^\beta\le1+(B/s)^\beta\), so the second term is \(E[B^\beta s^{b-\beta}]\). If \(b-\beta\ge0\), bound by the positive moments of \(B\) and \(s\) of twice the indicated order. If \(b-\beta<0\), use \(E B^{2\beta}<\infty\) and \(E s^{-2(\beta-b)}<\infty\), uniformly once \(v\) exceeds a fixed cutoff. This proves (10) without conditioning on a positive-probability norm range.

The normalized squared coordinates \(q_i=e_i^2=h_iw_i^2/s\) are a probability vector. For each bin, including a partial bin,
\[
       p_t:=\sum_{i\in I_t,\ i\le v}q_i
                 \le C_0 Q L_t^{1-\alpha}.
 \tag{11}
\]
Indeed \(h_i\le c_+L_t^{-\alpha}\) on that bin, and its Gaussian square sum is at most \(B L_t\). The estimate holds for every bin simultaneously for almost every column.

## 3. Dyadic Hermite profile subspace of rank \(\exp(O(K^{1/\alpha}))\)

Let \(K\ge2\) be an integer degree parameter, and put \(m=K^{1/\alpha}\) (a real number). Choose a fixed large \(A\) and an integer cutoff \(T\) with
\[
         K^A\le 2^{T+1}<2K^A .
\]
Retain bins \(0\le t\le T\); their nominal coordinate set is exactly \(\{1,\ldots,2^{T+1}-1\}\). Set \(R=2^{T+1}\). If \(R>v\), all actual indices are still covered by using the actual finite dimension. Choose a further fixed large constant \(D_0\) and give each bin the integer total-count budget
\[
    U_t=\left\lceil D_0 K L_t^{1-\alpha}
                         +D_0\log(K+1)\right\rceil\!,
                \qquad 0\le t\le T .
 \tag{12}
\]
Let \(P_K\) be the orthogonal projection onto the deterministic span of normalized multivariate Hermite functions \(\Psi_{\mathbf{n}}\) such that \(|\mathbf{n}|\le K\), no coordinate of \(\mathbf{n}\) is nonzero at indices \(\ge R\), and each retained bin obeys \(\sum_{i\in I_t}n_i\le U_t\). The zero profile is included. This projection is independent of the Gaussian columns.

**Rank estimate.** There is a constant \(C_1\) depending only on \(\alpha,A,D_0\) such that
\[
                  \operatorname{rank}P_K
                         \le \exp(C_1 K^{1/\alpha}).
 \tag{13}
\]
Indeed, the number of nonnegative profiles on a bin with at most \(L=L_t\) actual coordinates and total count at most \(U=U_t\) is at most \(\binom{L+U}{U}\), by inserting one nonnegative slack coordinate. Dropping the constraint on overall degree therefore gives the upper bound
\[
             \operatorname{rank}P_K
                     \le \prod_{t=0}^T\binom{L_t+U_t}{U_t}.
 \tag{14}
\]
We now bound the logarithm of this product at the exact scale \(m=K^{1/\alpha}\).

For bins \(L\le m\) one has \(K L^{1-\alpha}\ge m\), hence \(U\le C K L^{1-\alpha}\) for all large \(K\), since \(\log(K+1)=o(m)\). The elementary binomial bound \(\binom{L+U}{L}\le[e(1+U/L)]^L\) gives
\[
 \log\binom{L+U}{U}\le L[1+\log(1+C(m/L)^\alpha)]
                       \le C' L[1+\log(m/L)] .
\]
Summing over the dyadic bins \(L\le m\) is \(O(m)\) by the convergent series \(\sum_{j\ge0}2^{-j}(j+1)\), with constants absorbing the noninteger value of \(m\).

For \(L>m\), use the other binomial bound \(\binom{L+U}{U}\le[e(1+L/U)]^U\). For fixed \(L>0\), define
\[
            g_L(x)=x[1+\log(1+L/x)],\quad x>0,
          \qquad g_L(0)=0.
\]
The function is increasing and concave: for \(x>0\),
\(g_L'(x)=1+\log(1+L/x)-L/(L+x)>0\) and
\(g_L''(x)=-L^2/[x(L+x)^2]<0\).
Thus \(g_L(x+y)\le g_L(x)+g_L(y)\) for \(x,y\ge0\), since concavity and zero at zero give
\(g_L(x)\ge x g_L(x+y)/(x+y)\) and the analogous inequality for \(y\).
Write \(x=D_0 K L^{1-\alpha}\) and \(y=D_0\log(K+1)+1\); then \(U\le x+y\) and the logarithm of the binomial is at most \(g_L(U)\le g_L(x)+g_L(y)\). Put \(r=L/m>1\). Since \(x=D_0m r^{1-\alpha}\) and \(L/x=r^\alpha/D_0\),
\[
                  g_L(x)\le C m r^{1-\alpha}(1+\log r).
\]
The sum over these dyadic \(r>1\) is \(O(m)\), because \(\alpha>1\) and \(\sum_{j\ge0}2^{-j(\alpha-1)}(j+1)<\infty\). Finally \(L<R<2K^A\), so
\[
                      g_L(y)\le C_A(\log(K+1))^2 .
\]
There are \(O_A(\log K)\) bins in total. Their \(y\)-contribution is \(O_A((\log K)^3)=o(m)\). Combining the two ranges in (14) proves (13). The additive logarithmic count budgets are essential for uniformly rare exclusion of profiles even in bins where their expected number of draws is below one; they do not change the leading rank exponent.

## 4. Mean-square projection error at the sharp scale

**Approximation estimate.** For the subspace in Section 3 and all sufficiently large \(v,K\),
\[
           E_w\|(I-P_K)F_w\|_{\mathcal{H}_v}^2
                       \le C_2 K^{-\beta}.
 \tag{15}
\]
This statement also holds for \(F_w^{\mathrm{c}}\), since \(P_K\) includes the constant function and removing the constant term from a feature does not change its orthogonal residual.

We recall the exact normalized degree-\(k\) Hermite expansion, from generating functions as in [C, Eq. (16)]:
\[
    \frac{\mathrm{He}_k(e^\top Z)}{\sqrt{k!}}
        =\sum_{|\mathbf{n}|=k}
              \sqrt{\frac{k!}{\prod_i n_i!}}\,
                      \prod_i e_i^{n_i}\Psi_{\mathbf{n}}(Z).
 \tag{16}
\]
The squared coefficients are the probabilities of multinomial occupancy profiles of \(k\) independent draws from \(q_i=e_i^2\). The total squared degree-\(k\) coefficient energy of \(F_w\) is \(s^b a_k^2\) by homogeneity. Thus to bound the projection loss it suffices to estimate the degree energies and multinomial exclusion probabilities.

For a fixed column, define \(k_w=\lfloor K/Q(w)\rfloor\) where \(Q\ge1\). First discard from the error estimate every degree above \(k_w\), meaning that we charge its whole energy whether or not the associated profile happens to be retained by \(P_K\). Its total energy is at most
\[
  s^b\sum_{k>k_w}a_k^2
                 \le C s^b Q^\beta K^{-\beta}.
 \tag{17}
\]
For \(Q\le K\), (3), enlarged by a constant for small cutoffs, gives the bound because \(k_w+1>K/Q\). For \(Q>K\), the right side is at least a constant times \(s^b\), so the finite total Hermite energy again gives the bound (the same reasoning works if \(k_w=0\)). By (10), (17) has expectation \(O(K^{-\beta})\). This column-dependent degree distinction is used only in the error estimate; it does not change the deterministic projection or rank bound.

For a degree \(0\le k\le k_w\), there are \(k\) multinomial draws. The actual total number of draws in bin \(I_t\) has a binomial marginal with mean
\[
                   kp_t\le C_0 K L_t^{1-\alpha},
\]
by (11) and the definition \(k\le K/Q\). Fix \(D>\beta+3\). Choose \(D_0\) in (12) so large that \(U_t\ge e^2kp_t\) and \(U_t\ge (D+2)\log(K+1)\) for every such bin and degree. The binomial Chernoff bound
\[
  P\{\operatorname{Bin}(k,p_t)>U_t\}
       \le \left(\frac{e k p_t}{U_t}\right)^{U_t}
       \le e^{-U_t}\le (K+1)^{-D-2}
\]
is valid whenever the threshold is at most \(k\); for larger thresholds the probability is zero, and for \(p_t=0\) it is zero directly. Dependence between the bin counts is immaterial since we use only a union bound over \(O(\log K)\) retained bins.

The probability that any draw has index \(\ge R\) is bounded similarly, without requiring \(v\ge R\):
\[
  k \sum_{t>T}p_t
       \le C_0 kQ\sum_{t>T} 2^{t(1-\alpha)}
       \le C K R^{1-\alpha}
       \le C K^{1-A(\alpha-1)}.
 \tag{18}
\]
Use the convergent geometric series since \(\alpha>1\); the sum is zero if all actual indices lie below \(R\). Choose \(A\) so large that \(A(\alpha-1)>D+2\). Equations (12), (18) and the binwise union bound show that for every column and every degree \(k\le k_w\), the conditional multinomial probability of a profile excluded from \(P_K\) is \(O(K^{-D})\), with constant independent of \(w\). The overall degree bound of \(P_K\) also holds since \(k_w\le K\).

By (16) and orthogonality, all low-degree losses have total energy bounded by
\[
                C K^{-D}s^b\sum_{k\ge0}a_k^2.
\]
Its expectation is \(O(K^{-D})\) by the uniform \(s^b\) moment. Adding (17) proves (15). Notice the two roles of the random variable \(Q\): it controls the normalized bin mass (11), and is charged only in the high-degree tail cost (17). Its random variation never enlarges the deterministic projection rank.

## 5. The exact finite-width bulk and finite-dimensional population tail

For the finite-width matrix \(K_d\), split the scaled feature vectors \(d^{-1/2}F_{w_i}\) by \(P_K\). Orthogonality gives a decomposition into positive semidefinite Gram matrices
\[
      K_d=K_d^{\mathrm{low}}+K_d^{\mathrm{err}},
      \qquad \operatorname{rank}K_d^{\mathrm{low}}\le D_K
             :=\operatorname{rank}P_K,\qquad
      \operatorname{tr}K_d^{\mathrm{err}}
             =\frac1d\sum_{i=1}^d X_i,
                \quad X_i:=\|(I-P_K)F_{w_i}\|^2 .
 \tag{19}
\]
The same holds for centered features. The variables \(X_i\) are independent identically distributed at each width because the columns are independent and the projection deterministic, though their common law can change with \(d,v,K\). By (15), \(E X_i\le C_2 K^{-\beta}\). Also
\[
          E X_i^2 \le E\|F_{w_i}\|^4
                    = E s^{2b}\left(\sum_{k\ge0}a_k^2\right)^2
                    \le C
\]
uniformly, by the moment bounds in Section 2. Set
\[
               K=\lfloor a(\log d)^\alpha\rfloor
\]
where \(a>0\) is a sufficiently small fixed constant (for example choose \(C_1 a^{1/\alpha}<1/2\) for the constant in (13)). Then \(D_K\le d^{1/2}=o(d)\). Chebyshev's inequality gives
\[
 P\{\operatorname{tr}K_d^{\mathrm{err}}>
                         (C_2+1)K^{-\beta}\}
      \le C\, K^{2\beta}/d\longrightarrow0 ,
 \tag{20}
\]
since \(K^{2\beta}\) is polylogarithmic in \(d\). Weyl's inequality and the positive semidefinite trace bound give whenever \(j>D_K\)
\[
   \lambda_j(K_d)
      \le\lambda_{j-D_K}(K_d^{\mathrm{err}})
      \le\frac{\operatorname{tr}K_d^{\mathrm{err}}}{j-D_K}.
\]
At \(j_d/d\to\theta>0\), (20) yields \(\lambda_{j_d}(K_d)\le C/[d(\log d)^{\alpha\beta}]\) with probability tending to one. This is the matching upper estimate for Theorem A; its lower estimate is [C, Eq. (15)], which applies whenever \(v\ge c_0\log d\) and \(\theta<1\). For the centered matrix the lower estimate follows from rank-one interlacing as in [C] or from its unchanged positive degree tail on the selected columns. The upper estimate applies directly by (15). This proves (5).

Now consider \(\mathcal{C}_v\) from (6). It is positive and trace class, as noted in Section 1. The well-known spectral variational identity for any positive trace-class operator is
\[
       \sum_{k>N}\lambda_k(\mathcal{C}_v)
       =\inf_{\substack{P\text{ orthogonal projection}\\
                                  \operatorname{rank}P\le N}}
                    \operatorname{tr}((I-P)\mathcal{C}_v)
       =\inf_{\operatorname{rank}P\le N}
                    E\|(I-P)F_w\|^2 .
 \tag{21}
\]
For the first equality expand in an eigenbasis: the trace captured by \(P\) is \(\sum_k\lambda_k\|P u_k\|^2\), with weights between zero and one summing to at most \(N\), which is maximized by the span of the first \(N\) eigenvectors. The second follows by integrating the nonnegative rank-one trace and the definition (6). The centered operator has the same identity with centered features.

For the upper bound in (7), take \(K=\lfloor a(\log N)^\alpha\rfloor\) with the constant chosen as above. Then \(D_K\le N^{1/2}\le N\), so the deterministic projection error (15) and (21) give
\(\sum_{k>N}\lambda_k(\mathcal{C}_v)\le C(\log N)^{-\alpha\beta}\). This uses only that \(v\) is sufficiently large for the fixed inverse moments, which is guaranteed by the stated dimension assumption.

For the lower bound, sample \(d=4N\) independent columns with the same covariance dimension \(v=v(N)\). Then \(v\ge c_0'\log d\) for a fixed \(c_0'>0\) and large \(N\). Let
\(\widehat{\mathcal{C}}_{v,d}=d^{-1}\sum_{i=1}^d F_{w_i}\otimes F_{w_i}\)
be the empirical feature covariance operator on \(\mathcal{H}_v\). The nonzero eigenvalues, with multiplicities, of this operator are precisely those of the Gram matrix \(K_d\): if \(L:\mathbb{R}^d\to\mathcal{H}_v\) has columns \(d^{-1/2}F_{w_i}\), they are the nonzero squared singular values of \(L\), common to \(LL^*\) and \(L^*L\). Append zeros for ranks on which either vanishes. By the lower estimate of Theorem A, or already [C, Eq. (15)], with probability tending to one,
\[
 \sum_{k>N}\lambda_k(\widehat{\mathcal{C}}_{v,d})
       \ge \sum_{k=N+1}^{2N}\lambda_k(K_d)
       \ge N\lambda_{2N}(K_d)
       \ge c_1(\log N)^{-\alpha\beta}.
 \tag{22}
\]
Here \(2N/d=1/2\), so the constant-order finite-width lower bound is directly applicable, with constants uniform in \(v\) and (1). Let \(P_N\) be a deterministic projection onto a leading \(N\)-eigenspace of \(\mathcal{C}_v\) (include all its range if its rank is smaller). By the variational inequality in (21), applied now to each empirical operator,
\[
 \begin{split}
  E\sum_{k>N}\lambda_k(\widehat{\mathcal{C}}_{v,d})
       &\le E\,\operatorname{tr}((I-P_N)\widehat{\mathcal{C}}_{v,d})\\
       &= \operatorname{tr}((I-P_N)\mathcal{C}_v)
        =\sum_{k>N}\lambda_k(\mathcal{C}_v).
 \end{split}
 \tag{23}
\]
Nonnegativity allows us to take the expectation of the lower bound on the high-probability event (22). Its probability is at least one half for all sufficiently large \(N\), establishing the desired constant-order lower bound of (7). The same proof uses the centered sample Gram and deterministic centered covariance, because the features are centered in the input variable individually (not randomly across columns), and the centered lower bound of Theorem A applies. This proves the finite-dimensional version of Theorem B.

## 6. Countably many input coordinates and dimension scope

Let \(h_i\) satisfy (1) for all positive integers \(i\), so \(H\) is trace class on \(\ell^2\). Take two independent product Gaussian sequences \(w,Z\) of standard coordinates on \(\mathbb{R}^{\mathbb{N}}\). By monotone convergence \(E\sum_i h_iw_i^2=\sum_i h_i<\infty\), so almost surely \(u=(\sqrt{h_i}w_i)\in\ell^2\) and \(s=\|u\|^2>0\). For each such \(u\), \(\sum_i u_iZ_i\) converges in Gaussian \(L^2\) (and almost surely in \(Z\)) to a centered Gaussian of variance \(s\). This defines \(F_w=f(\sum_i u_iZ_i)\) as an element of the real separable Hilbert space \(\mathcal{H}_\infty=L^2(\mathbb{R}^{\mathbb{N}},\gamma^{\otimes\mathbb{N}})\). One way to verify strong measurability of \(w\mapsto F_w\) rigorously even if \(f\) is only measurable is to use the Hermite expansion: for nonzero \(u\in\ell^2\), the unit direction \(e=u/\|u\|\) depends continuously on \(u\); the normalized degree-\(k\) random variable \(\mathrm{He}_k(e^\top Z)/\sqrt{k!}\) is continuous as an element of \(L^2\) in \(e\), because its squared distance between two unit directions \(e,e'\) is \(2(1-\langle e,e'\rangle^k)\) by the Gaussian Hermite identity. Finite degree sums multiplied by \(s^{b/2}\) are consequently continuous in nonzero \(u\). By \(\sum a_k^2<\infty\), they converge in \(L^2\) for every such \(u\), so their limit is strongly measurable. The random \(u\) is itself strongly measurable as the almost-sure limit of its finite-dimensional truncations. The null set \(u=0\) can be assigned an arbitrary value without affecting anything.

All norm and dyadic estimates in Sections 2–4 extend: the positive and inverse moments of \(s\) use summability and finitely many coordinates, and (9) holds by the countable union bound. The Hermite basis of \(\mathcal{H}_\infty\) is indexed by finite-support multi-indices. Its completeness follows from density of cylinder functions in product Gaussian \(L^2\) (equivalently martingale convergence along the increasing finite coordinate sigma fields), combined with completeness of the finite-dimensional Gaussian Hermite polynomials. Formula (16) for a countably infinite unit direction follows by taking unit-normalized finite truncations \(e^{(r)}\) converging to \(e\), using the above \(L^2\) continuity. The coefficient limit for every finite-support multi-index is the displayed one, and the sum of squared coefficients is one by the countable multinomial formula (or monotone limits of finite multinomial sums). Thus the squared coefficient interpretation for \(k\) draws from the countable probability vector \(q_i=e_i^2\) remains exact. The finite-rank projection \(P_K\) still uses only finitely many bins and degrees, with exactly the same rank bound. Consequently (15) and the finite-width upper argument hold without modification.

For the finite-width lower argument in infinite input dimension, the proof of [C, §3] applies directly to the first \(r\) coordinates of the independent weighted columns, with \(r=\lceil\log d\rceil\); the normalized full vectors now lie in \(\ell^2\). The norm-selection probability follows from the uniform first moment and the first-coordinate lower bound, and the projection/least-squares inequality in that proof is unchanged in a Hilbert space. The full Gram matrix is an ordinary finite \(d\times d\) matrix with its Mehler representation, so the Gershgorin and interlacing lower estimates are unchanged. This proves Theorem A for infinite input too.

Since \(E\|F_w\|^2<\infty\), the Bochner expectation \(E[F_w\otimes F_w]\) exists in the trace-class norm; measurability follows from strong measurability of \(F_w\) and continuity of the rank-one mapping, and its trace norm is \(\|F_w\|^2\). The centered variant is the same. Therefore the operator is positive trace class and the argument (21)–(23), including the empirical finite-rank comparison, applies verbatim in the countable case. This proves the asserted infinite-input version of Theorem B.

Neither the proof nor the statement treats the different regime of fixed finite \(v\) and \(N\) or \(d\) tending to infinity, or of dimensions smaller than logarithmic in those parameters. The lower bound relies on an input subspace of logarithmic dimension; the upper bound alone remains valid once \(v\) exceeds the fixed inverse-moment cutoff.

## 7. Examples and prior scope

The exact integrations by parts in [C, §6] show that ReLU has Gaussian Hermite energy tail exponent \(\beta=3/2\) and Heaviside exponent \(\beta=1/2\). Thus throughout the fractional-rank bulk, with probability tending to one,
\[
  \begin{array}{lll}
     \displaystyle \lambda_j(K)\asymp
             d^{-1}(\log d)^{-3\alpha/2},
        &\displaystyle\sum_{k>N}\lambda_k(\mathcal{C})
                \asymp(\log N)^{-3\alpha/2}, &\text{ReLU},\\[3pt]
     \displaystyle \lambda_j(K)\asymp
             d^{-1}(\log d)^{-\alpha/2},
        &\displaystyle\sum_{k>N}\lambda_k(\mathcal{C})
                \asymp(\log N)^{-\alpha/2}, &\text{Heaviside}.
  \end{array}
\]
The population traces here are deterministic comparisons; the probability statement concerns the finite-width matrix only. Both formulations also hold for nontrivial leaky ReLU and centered features as stated above, with their respective same exponents. As \(\alpha>1\), a polynomial-style power \(d^{-\alpha}\) up to any fixed logarithmic factor is therefore false in the bulk for these activations. No inference is made about spectral head slopes or finite-training scaling laws.

The parent source is Elliot Paquette, Ke Liang Xiao and Yizhe Zhu, *Power-Law Spectrum of the Random Feature Model*, arXiv:2603.14578v2 dated November 19, 2026, https://arxiv.org/abs/2603.14578v2 . Its Theorem 2.3 is for polynomial activations; §2.1, Open Question 1 and Appendix H specifically discuss general activations and a numerical high-Hermite floor. The source's Hermite/Mehler calculation and high-degree interpretation are direct antecedents. Its plotted finite-width population and infinite-width spectra are not the constant-order bulk and approximation-tail estimates above.

The companion [C] supplies the exact lower gross scale (its Eq. 15), the Hermite normalization/multinomial expansion, the prior search for the source, and the initial logarithmic-exponent upper theorem. The precise independent strengthening here is the sharp dyadic profile rank estimate (13), the column-dependent degree cutoff in (17) with uniform weighted moments, and the resulting constant-order finite-width and population trace-tail laws. Zhichao Wang and Yizhe Zhu, *Deformed semicircle law and concentration of nonlinear random matrices for ultra-wide neural networks*, Annals of Applied Probability 34(2), 1896–1947 (2024), DOI 10.1214/23-AAP2010, is an adjacent high-degree Hermite kernel antecedent, particularly its §1.3 and §6. Classical Gaussian/binomial concentration, multivariate Hermite expansions, Gram interlacing, standard finite-rank approximation of a positive trace-class operator, and elementary binomial counting are used with explicit hypotheses; no novelty is claimed for these tools separately. The proposed novelty is the exact matching order and high-dimensional anisotropic dyadic profile mechanism, rather than a universal claim for all random feature models.
