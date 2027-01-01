# The trace and squared Frobenius norm of a random projection product: exact joint Gaussian fluctuations and half-probability failure

## 1. Main result and source scope

Let \(v_1,v_2,\ldots\) be independent uniform real unit vectors in dimension \(n\), and define \(A_0=I\), \(A_i=(I-v_i v_i^T)A_{i-1}\). Put
\[
 a_n=1-1/n,\qquad
 X_i=\operatorname{tr}A_i-n a_n^i,\qquad
 Y_i=\|A_i\|_F^2-n a_n^i,\qquad Z_i=X_i-Y_i .
\]
For every finite \(T>0\), the following functional convergence holds on \(0\le t\le T\) (step processes in the usual Skorokhod space, or their linear interpolations in the continuous-path space):
\[
 (Y_{\lfloor nt\rfloor}, Z_{\lfloor nt\rfloor})_{0\le t\le T}
 \Rightarrow
 \left(e^{-t}W_1(t^2),
       e^{-t}W_2(e^t-1-t-t^2/2)\right)_{0\le t\le T},          \tag{1}
\]
where \(W_1,W_2\) are independent standard real Brownian motions. In particular for every fixed \(t>0\),
\[
 \operatorname{tr}A_{\lfloor nt\rfloor}
            -\|A_{\lfloor nt\rfloor}\|_F^2
 \Rightarrow \mathcal N\big(0,e^{-2t}(e^t-1-t-t^2/2)\big).
                                                                    \tag{2}
\]
The variance is strictly positive because \(e^t>1+t+t^2/2\) for \(t>0\). Thus
\[
 \lim_{n\to\infty}\Pr\{\operatorname{tr}A_{\lfloor nt\rfloor}
                     <\|A_{\lfloor nt\rfloor}\|_F^2\}
                    =\tfrac12 .                               \tag{3}
\]
In the original square-count setting \(t=1\), the variance in (2) is \((e-5/2)e^{-2}\). This shows that increasing the dimension alone does not make the literal upper trace inequality probable at power one. However the relative error of the two quantities tends to zero, which explains the empirical apparent equality. No claim about any fixed powers \(s\ge2\) or simultaneously growing powers is made.

The exact source is Y. Bulatov, MathOverflow January 5, 2025 [1], asking about \(\operatorname{tr}(A^{2s})\le\|A^s\|_F^2\le\operatorname{tr}(A^s)\) for dimension-many hyperplane projections. Its December 2024 predecessor on Mathematics Stack Exchange [2] includes X. Xu's December 29 answer explicitly deriving the equal means and separate exact finite-dimensional second-moment formulas; in particular for \(i=n\) the limiting variances of \(\operatorname{tr}A\) and \(\|A\|_F^2\) are \((e-3/2)e^{-2}\) and \(e^{-2}\), respectively. These formulas and normalized equality are not new. Our joint process law recovers both, identifies the exact asymptotic covariance and the fluctuation of the signed difference, and gives the literal half-probability conclusion (3). This is complementary to [3] on the opposite iterated large-power limit, and not inconsistent with that result. The published/global fixed-moment work of C. W. J. Beenakker [4] and J. H. Lee [5] is also distinct and explicitly credited.

## 2. Sphere moment identities and deterministic recurrences

All matrix operator norms of \(A_i\) are at most one, since they are products of orthogonal projections. Write \(B_i=A_i A_i^T\), \(S_i=(A_i+A_i^T)/2\) and \(H_i=S_i-B_i\). Then \(B_i,S_i\) have operator norm at most one, \(H_i\) at most two, and \(\operatorname{tr}H_i=Z_i\).

For a uniform unit vector \(v\) independent of the past, and real symmetric matrices \(C,D\) measurable in the past, the exact sphere identities are
\[
 \mathbb E[v^TCv\mid\mathcal F]=\frac{\operatorname{tr}C}{n},
\quad
 \mathbb E[(v^TCv)(v^TDv)\mid\mathcal F]
  =\frac{\operatorname{tr}C\,\operatorname{tr}D
                  +2\operatorname{tr}(CD)}{n(n+2)}.           \tag{4}
\]
They follow by representing \(v=g/\|g\|\) for a standard Gaussian and using the independence of radial and directional parts, the Gaussian fourth moment and \(\mathbb E\|g\|^4=n(n+2)\). For a nonsymmetric real matrix replace it inside the quadratic form by its symmetric part. In particular the conditional covariance of these quadratic forms is
\[
 \operatorname{Cov}(v^TCv,v^TDv\mid\mathcal F)
 =\frac{2}{n(n+2)}
      \left(\operatorname{tr}(CD)
           -\frac{\operatorname{tr}C\,\operatorname{tr}D}{n}\right).
                                                                    \tag{5}
\]
These standard moment ingredients and their use for scalar trace variances appear already in [2].

Suppress subscripts on \(A_i,B_i\), use \(P=I-vv^T\) for the next projection, and write \(A'=PA,\ B'=PBP\). Direct expansion and \(P^2=P\) give
\[
 \begin{split}
 \operatorname{tr}A'&=\operatorname{tr}A-v^TAv,\\
 \operatorname{tr}B'&=\operatorname{tr}B-v^TBv,\\
 \operatorname{tr}(A'^2)
   &=\operatorname{tr}(A^2)-2v^TA^2v+(v^TAv)^2,\\
 \operatorname{tr}(B'^2)
   &=\operatorname{tr}(B^2)-2v^TB^2v+(v^TBv)^2,\\
 \operatorname{tr}(A'B')
   &=\operatorname{tr}(PA P B)
     =\operatorname{tr}(AB)-v^TABv-v^TBAv
                           +(v^TAv)(v^TBv).
 \end{split}                                                   \tag{6}
\]
In the last identity the extra terminal projection disappears by cyclicity and \(P^2=P\). The first four recursions are the scalar trace recursions of [2]; the mixed \(AB\) trace is needed for the joint fluctuation.

Let the normalized quantities be
\[
 p_i=n^{-1}\operatorname{tr}A_i,\quad
 q_i=n^{-1}\operatorname{tr}B_i,\quad
 r_i=n^{-1}\operatorname{tr}(A_i^2),\quad
 s_i=n^{-1}\operatorname{tr}(B_i^2),\quad
 u_i=n^{-1}\operatorname{tr}(A_iB_i).
\]
Each is bounded by one in absolute value since the matrices in its trace have operator norm at most one. Each starts at one. With \(\mathcal F_i=\sigma(v_1,\ldots,v_i)\), (4),(6) give
\[
 \begin{split}
 \mathbb E[p_{i+1}-p_i\mid\mathcal F_i]&=-p_i/n,\qquad
 \mathbb E[q_{i+1}-q_i\mid\mathcal F_i]=-q_i/n,\\
 \mathbb E[r_{i+1}-r_i\mid\mathcal F_i]
       &=(-2r_i+p_i^2)/n+O(n^{-2}),\\
 \mathbb E[s_{i+1}-s_i\mid\mathcal F_i]
       &=(-2s_i+q_i^2)/n+O(n^{-2}),\\
 \mathbb E[u_{i+1}-u_i\mid\mathcal F_i]
       &=(-2u_i+p_iq_i)/n+O(n^{-2}).
 \end{split}                                                   \tag{7}
\]
For example the product term in the last line has conditional expectation
\[
 \frac{n^2p_iq_i+2\operatorname{tr}(S_iB_i)}{n(n+2)}
       =p_iq_i+O(1/n)
\]
before the outer \(1/n\) normalization. The two analogous squares give the preceding two lines. The errors in (7) have absolute deterministic uniform bounds because all relevant product norms are at most one (and \(S_i\) has norm at most one).

All one-step differences in the normalized quantities have absolute bound \(C/n\) by (6); thus their centered martingale-innovation increments have the same type of bound. For any fixed \(T\), the sum of their conditional variances through time \(\lfloor nT\rfloor\) is \(O_T(1/n)\). Doob's \(L^2\) maximal inequality gives a supremum \(o_{\Pr}(1)\) for the innovation sums through that time, simultaneously for all five coordinates. Summing the drifts in (7) gives the discrete Euler method with these small additive martingale sums and accumulated deterministic error \(O_T(1/n)\). The vector drift \((-p,-q,-2r+p^2,-2s+q^2,-2u+pq)\) is Lipschitz on the bounded coordinate range (and on any fixed larger compact set). The deterministic solution with initial data all one is
\[
 p(t)=q(t)=e^{-t},\qquad
 r(t)=s(t)=u(t)=\phi(t):=(1+t)e^{-2t}.                          \tag{8}
\]
Indeed each latter equation is \(f'=-2f+e^{-2t},\,f(0)=1\). To justify convergence uniformly, subtract the sampled deterministic solution from the summed recursion; the Riemann/Euler error is \(O_T(1/n)\), the drift difference is bounded by \(L_T/n\) times the sum of preceding errors, and the maximal innovation sum is \(o_{\Pr}(1)\). The elementary discrete Gronwall inequality then bounds the supremum of errors by \(e^{L_T T}\) times those small terms. Hence the five step processes converge uniformly in probability to (8) on \([0,T]\). In particular these normalized limits do not require an assumed bulk eigenvalue distribution.

Also (7) gives the exact expectations \(\mathbb E\operatorname{tr} A_i=\mathbb E\operatorname{tr}B_i=n a_n^i\) for all \(i\), as already pointed out in [2].

## 3. The martingale covariance matrix closes exactly at low trace order

For a symmetric \(C\), write \(Q_i(C)=v_{i+1}^TCv_{i+1}-\operatorname{tr}C/n\). From (6) and the centering,
\[
 Y_{i+1}=a_nY_i-Q_i(B_i),\qquad
 Z_{i+1}=a_nZ_i-Q_i(H_i).
\]
Consequently the two-coordinate process
\[
 M_i=a_n^{-i}(Y_i,Z_i)
\]
is a martingale with zero initial value, and increments
\[
 \Delta M_{i+1}=-a_n^{-i-1}(Q_i(B_i),Q_i(H_i)).                \tag{9}
\]
For \(n\ge2\) and \(i\le nT\), the weights \(a_n^{-i-1}\) are bounded by a constant depending only on \(T\), and converge uniformly to \(e^{i/n}\) in this range.

The trace identities for its bracket use just the five quantities already handled in (8):
\[
 \begin{split}
 \operatorname{tr}H_i&=\operatorname{tr}A_i-\operatorname{tr}B_i,\\
 \operatorname{tr}(S_i B_i)&=\operatorname{tr}(A_iB_i),\\
 \operatorname{tr}(S_i^2)&=\tfrac12(\operatorname{tr}(A_i^2)
                                        +\operatorname{tr}B_i),\\
 \operatorname{tr}(B_iH_i)&=\operatorname{tr}(A_iB_i)
                                         -\operatorname{tr}(B_i^2),\\
 \operatorname{tr}(H_i^2)&=\tfrac12(\operatorname{tr}(A_i^2)
                   +\operatorname{tr}B_i)+\operatorname{tr}(B_i^2)
                                  -2\operatorname{tr}(A_iB_i).
 \end{split}                                                   \tag{10}
\]
The second uses symmetry of \(B_i\), and the third expands the transpose products in the trace. Thus, uniformly in \(i\le nT\) with \(t=i/n\),
\[
 \begin{split}
 n^{-1}\operatorname{tr}B_i&=e^{-t}+o_{\Pr}(1),\\
 n^{-1}\operatorname{tr}(B_i^2)&=(1+t)e^{-2t}+o_{\Pr}(1),\\
 n^{-1}\operatorname{tr}H_i&=o_{\Pr}(1),\qquad
 n^{-1}\operatorname{tr}(B_iH_i)=o_{\Pr}(1),\\
 n^{-1}\operatorname{tr}(H_i^2)&=\tfrac12(e^{-t}-(1+t)e^{-2t})
                                      +o_{\Pr}(1).
 \end{split}                                                   \tag{11}
\]
In particular (5) and (9) give
\[
 \begin{split}
 n\mathbb E[(\Delta M_{i+1}^{(1)})^2\mid\mathcal F_i]
      &=2t+o_{\Pr}(1),\\
 n\mathbb E[(\Delta M_{i+1}^{(2)})^2\mid\mathcal F_i]
      &=e^t-1-t+o_{\Pr}(1),\\
 n\mathbb E[\Delta M_{i+1}^{(1)}\Delta M_{i+1}^{(2)}
                                      \mid\mathcal F_i]
      &=o_{\Pr}(1),
 \end{split}                                                   \tag{12}
\]
uniformly in the same time range. All left sides are uniformly deterministically bounded by a \(T\)-dependent constant, by (5), the bounds on \(B_i,H_i\) and the weights in (9). The predictable covariance sums therefore converge uniformly in probability, and in \(L^1\) of their sup errors, to
\[
                         \begin{pmatrix}
                           t^2&0\\
                           0&e^t-1-t-t^2/2
                         \end{pmatrix}.                       \tag{13}
\]
This exhibits the asymptotic independent noises for the norm trace and the signed discrepancy.

## 4. Fourth moment and functional normal limit

We give the remaining elementary martingale argument explicitly. For a symmetric \(C\) of norm at most a fixed constant, let \(\widehat C=C-(\operatorname{tr}C/n)I\), so \(\operatorname{tr}\widehat C=0\) and its norm is bounded by twice that constant. Represent \(v=g/\|g\|\) by a standard real Gaussian as in (4). Diagonalizing \(\widehat C\), we have \(g^T\widehat Cg=\sum_j c_j(g_j^2-1)\). Independence and the finite second and fourth moments of \(g_j^2-1\) give its fourth moment bounded by a fixed constant times
\[
 \sum_j c_j^4+(\sum_j c_j^2)^2=O(n^2).
\]
Divide by the independent radial eighth moment \(n(n+2)(n+4)(n+6)\) to get
\[
 \mathbb E|Q_i(C)|^4\le C_0/n^2                                \tag{14}
\]
with the bound also applying conditionally for such random \(C\) measurable in \(\mathcal F_i\). The two components in (9) and all bounded deterministic linear combinations therefore have conditional fourth moments \(O_T(n^{-2})\); their conditional third absolute moments are \(O_T(n^{-3/2})\) by Hölder. The conditional variances are \(O_T(n^{-1})\).

For finite-dimensional convergence use Cramér–Wold. Any scalar linear combination of finitely many coordinates at fixed times can be expressed as a sum of the martingale increments in (9) with uniformly bounded piecewise constant deterministic vector coefficients \(\theta_i\in\mathbb R^2\). Write \(\xi_i=\theta_i\cdot\Delta M_{i+1}\), and let \(b_i\) be the deterministic approximation
\[
 b_i=\frac1n \theta_i^T
         \operatorname{diag}(2i/n,e^{i/n}-1-i/n)\theta_i .
\]
Taylor's formula for \(e^{ix}\), conditional mean zero, (12), and the third moment bound prove
\[
 \sum_{i\le nT}
  \mathbb E\big|\mathbb E[e^{\mathrm i \xi_i}\mid\mathcal F_i]
                          -(1-b_i/2)\big|\longrightarrow0.
                                                                    \tag{15}
\]
Indeed the conditional variance errors after multiplying by \(n\) are uniformly \(o_{\Pr}(1)\) and deterministically bounded, hence their averaged \(L^1\) contribution tends to zero. The sum of third moment errors is \(O_T(n^{-1/2})\). All \(b_i=O_T(1/n)\) are nonnegative. Condition successively from the last increment backward: since the preceding exponential product has modulus one, replacing the last factor by its deterministic approximation costs at most its corresponding error in (15), and the remaining deterministic factors have modulus at most one for large \(n\). Telescoping gives the difference between the characteristic function of the sum and \(\prod_i(1-b_i/2)\) bounded by (15). As \(\sum_i b_i^2=O_T(1/n)\), this product tends to \(\exp(-\tfrac12\lim_n\sum_i b_i)\). The Riemann sums are precisely those of independent Gaussian increments with cumulative covariance (13). This proves all finite-dimensional distributions converge to the two independent Brownian motions at the deterministic clocks (13).

For path tightness it suffices to consider each coordinate separately. Let \(D_i\) denote its martingale increments, and \(S_\ell=\sum_{i=j}^{j+\ell-1}D_i\) the increments starting at any deterministic grid index \(j\) in the interval. Conditional mean zero and variance \(O_T(1/n)\) give \(\mathbb E S_\ell^2\le C_T\ell/n\). Expanding the fourth power of \(S_\ell+D_{j+\ell}\) and conditioning on the past gives
\[
 \mathbb E S_{\ell+1}^4\le \mathbb E S_\ell^4
 +C_T n^{-1}\mathbb E S_\ell^2
 +C_T n^{-3/2}\mathbb E|S_\ell|+C_T n^{-2}.
\]
The terms linear in the next increment vanish; the variance, third and fourth conditional bounds above justify all displayed terms. Summing and using the second-moment bound and Cauchy–Schwarz yields
\[
                 \mathbb E|M_{j+\ell}^{(a)}-M_j^{(a)}|^4
                               \le C_T\ell^2/n^2,\qquad \ell\ge1.
\]
For the continuous linear interpolation of each component this implies fourth moments of time increments bounded by \(C'_T|t-s|^2\): if \(|t-s|\ge1/n\), split into two fractional grid jumps and an intervening full-grid difference, whose number of steps is at most \(n|t-s|+2\); otherwise at most two fractional jumps occur, each scaled by a fraction at most \(n|t-s|\), and (14) gives the fourth moment at most \(C_T n^2|t-s|^4\le C_T|t-s|^2\). The usual Kolmogorov tightness criterion on continuous paths therefore applies. The maximum jump of the step process tends to zero in probability by the union bound and (14), since there are \(O_T(n)\) jumps. Thus the same functional limit holds for step paths in the Skorokhod space. Finite-dimensional convergence and tightness identify the limit uniquely as the continuous two-dimensional Gaussian process with independent Brownian clocks (13).

Finally multiply by the deterministic factors \(a_n^{\lfloor nt\rfloor}\to e^{-t}\) uniformly to recover (1), including the corresponding linear interpolation since its difference from the step process vanishes uniformly in probability. Equation (2) and the strictly positive variance give (3), using continuity of the limiting normal distribution at zero.

## 5. Joint marginal variances and covariance

For each fixed \(t\) the conditional variances in (12) are bounded, and their sums converge in \(L^1\) to (13). The martingale variance identity in (9) therefore also proves actual convergence of covariance matrices, not merely convergence in distribution:
\[
 \begin{split}
 \operatorname{Var}(\|A_{\lfloor nt\rfloor}\|_F^2)&\to e^{-2t}t^2,\\
 \operatorname{Var}(\operatorname{tr}A_{\lfloor nt\rfloor})
                       &\to e^{-2t}(e^t-1-t+t^2/2),\\
 \operatorname{Cov}(\operatorname{tr}A_{\lfloor nt\rfloor},
                    \|A_{\lfloor nt\rfloor}\|_F^2)
                       &\to e^{-2t}t^2 .
 \end{split}
\]
At \(t=1\) the first two are exactly Xu's previously computed marginal limits in [2]. The last gives the new joint covariance, and the full fluctuation theorem identifies asymptotic joint Gaussianity and path correlations. Because both quantities have means of order \(n e^{-t}\), the unscaled \(O_{\Pr}(1)\) discrepancy is invisible under relative normalization. This reconciles the empirical concentration in the original source with the nonvanishing failure probability (3).

## References

[1] Y. Bulatov, *Trace inequality involving random projections*, MathOverflow, January 5, 2025, https://mathoverflow.net/questions/485413/trace-inequality-involving-random-projections . Actual upper/lower question and its explicit link to the earlier s=1 discussion.

[2] Y. Bulatov, *Why is the trace of this matrix equal to the squared Frobenius norm?*, Mathematics Stack Exchange, December 2024, https://math.stackexchange.com/questions/5015734/why-is-the-trace-of-this-matrix-equal-to-the-squared-frobenius-norm/5017119 . Actual answer of X. Xu, December 29, 2024, conditional trace recursions (1)–(3), separate finite-dimensional variance formulas and limiting marginal variances. The earlier user1551 answer proves equality of means; both credited.

[3] Companion, *Random hyperplane projection products have asymptotically real leading spectra: the hard-edge limit*, 2027. Proves the iterated large-power then large-dimension trace-failure limit zero, not the present fixed-power law. [Immutable companion manuscript](https://github.com/blakestone-x/math/blob/79d7f3b5c76bbebbad78d37da36e31093af6c80b/Random-Matrix-Theory/Bulatov-RamirezRider-RandomProjectionProducts-ExactRealDominantEdge-HardEdgeUniversality-20270101/paper.pdf).

[4] C. W. J. Beenakker, *Entropy and singular-value moments of products of truncated random unitary matrices*, https://arxiv.org/abs/2501.11085 , 2025, Sections II.B, IV, V. Fixed moments/global limiting density.

[5] J. H. Lee, *Double-Scaling Limits for Monitored Haar Products*, https://arxiv.org/abs/2607.05693v3 , 2026, Theorems 4 and 18. Rigorous global empirical squared singular law in unitary and orthogonal models, not the joint unnormalized fluctuation of the two traces studied here.


## Verification and prior screen

The 18,677-byte mathematical core received independent cold HARD reconstructions, from the root and both prior/combinatorics reviewers, covering the exact mixed trace drift, sphere covariance and bracket clocks, conditional characteristic-function replacement, fourth-moment path tightness and moment convergence. Only the immutable parent citation and this receipt follow that core. Exact Xu MSE answer [2], Bulatov's MathOverflow [1], and adjacent December 2024 ordinary/alternating moment answer MO484873 were directly checked; Xu's separate variances and normalized equality are fully credited. Raw WRS 14,045/AIRR 5,265 targeted aliases and current sources yielded no exact joint fluctuation/half-failure result; fresh own full snapshot 959c24faa93e297088cbd266c52a02c5987d80af retrieved only the separately published eigenvalue companion (cited in [3]). Scoped result concerns fixed power one and finite time ratios, not powers s≥2 or simultaneous growing powers.
