# Random-sweep implicit bias of nonseparable grouped softmax: effective Schur metrics and exact almost-sure escaping probabilities

Blake Stone — January 1, 2027

## Abstract

For finite nonseparable grouped log-sum-exp losses, train by fixed positive block gradient steps and an independent identically distributed random permutation of the blocks in each full sweep. We determine the exact almost-sure logarithmic direction, every escaping probability exponent, the limiting inverse-time probability coefficients, and the sharp excess-risk coefficient. The effective geometry is the inverse Schur complement of the *mean inverse Gauss–Seidel matrix*, not the mean of the deterministic margin directions or of their compressed matrices. A reversal-symmetric permutation law restores a symmetric positive definite margin metric; arbitrary laws yield a possibly nonsymmetric coercive variational inequality. The retained parameter is within order inverse time of its bounded optimum. Its inverse-time rescaled fluctuation need not converge almost surely: it converges in law and in empirical distribution to an explicitly identified invariant law of uniformly contracting affine maps. An exact three-dimensional fixture yields a nonconstant two-map Cantor distribution. The proof first uses descent and square-summable martingale differences to remove the random slow drift, derives the sharp rate without assuming a margin direction, then uses stochastic entropy dissipation. This applies to ordinary binary logistic and multiclass softmax regression.

## 1. Model and statement

The grouped objective on a finite-dimensional real Euclidean space is
\[
 f(x)=\sum_g\omega_g\log\left(1+\sum_{s\in S_g}
              \beta_{gs}e^{-v_{gs}^Tx}\right),
 \quad \omega_g,\beta_{gs}>0.
 \tag{1}
\]
There are finitely many groups and finite feature lists, with arbitrary repeated or zero features. Introduce the base index with feature zero and weight one in each group. For every index write its probability \(p_j(x)\) as its exponential weight divided by its group denominator, and \(q_j(x)=\omega_g p_j(x)\). Binary logistic is one non-base index per group; multiclass softmax cross-entropy uses the logit differences versus the observed class. Positive soft labels are also covered by positively weighted groups for each possible observed class.

Fix an orthogonal block decomposition of the ambient parameter space, with block projections \(P_a\), positive step sizes \(\eta_a\), and global block gradient Lipschitz constants \(L_a\) for which \(\eta_a L_a<2\). The gradient step at block \(a\) is \(x\mapsto x-\eta_a P_a\nabla f(x)\). At each sweep \(k\), independently sample a permutation \(\sigma_k\) of the blocks according to a fixed probability law \(\pi\) on the finite permutation set, and make each block step once in that order. The same fixed learning rate is used for a given block irrespective of its place in the permutation. Write \(x_k\) for the sweep-start vector, from any deterministic initial vector. All almost-sure statements are with respect to the independent permutations. The same results hold for an independent almost surely finite initialization, by conditioning.

Define the recession cone \(\mathcal R=\{y:v_j^Ty\ge0\ \text{for all non-base }j\}\). Let \(J\) be the indices for which some \(y\in\mathcal R\) has \(v_j^Ty>0\), and \(I\) the other non-base indices. Let \(U=\operatorname{span}\{v_j:j\in I\}\), \(K=U^\perp\). Every base is retained. The retained loss \(f_I\) omits \(J\); its unique minimizer on \(U\) is \(x_U^*\). Write \(H=\nabla^2 f_I(x_U^*)\), positive definite on \(U\) and zero on \(K\), and \(m_g^*\in U\) for the probability-weighted mean retained feature at \(x_U^*\), including the base. Put \(w_j=P_Kv_j\) for \(j\in J\), \(V=(w_j)_{j\in J}\). Define
\[
 a_j=\frac{\omega_g\beta_{gs}e^{-v_j^Tx_U^*}}{Z_g^0(x_U^*)}>0,
 \qquad Z_g^0(y)=1+\sum_{s:(g,s)\in I}\beta_{gs}e^{-v_{gs}^Ty}.
 \tag{2}
\]

Let \(D\) have diagonal blocks \(\eta_a^{-1}I\). In the original ambient block coordinates let \(B_\sigma=D+H_{<\sigma}\), where \((H_{<\sigma})_{ab}=P_aHP_b\) if \(b\) precedes \(a\) in the order \(\sigma\), and zero otherwise. Define
\[
 M=\mathbb E_\pi B_\sigma^{-1},\quad
 A=P_U M|_U,\quad
 L=P_K-P_KM|_U A^{-1}P_U,\quad
 N=LM|_K.
 \tag{3}
\]
When \(U=0\), the eliminated term is zero. The operators \(A\) and \(N\) have positive definite symmetric parts, as proved below. Set \(C=N^{-1}\) on \(K\). In the case \(J\ne\varnothing\), the feasible margin polyhedron
\[
 \mathcal F=\{z\in K:V^Tz\ge\mathbf1\}
\]
is nonempty. Let \(\widehat z\in\mathcal F\) be the unique solution
\[
 \langle C\widehat z,z-\widehat z\rangle\ge0\quad(z\in\mathcal F).
 \tag{4}
\]
Its multiplier face and entropy minimizer are
\[
 \Lambda=\{\lambda\ge0:V\lambda=C\widehat z,\quad
       \lambda_j(w_j^T\widehat z-1)=0\},\quad
 \lambda^*=\arg\min_{\lambda\in\Lambda}
 \sum_j\{\lambda_j\log(\lambda_j/a_j)-\lambda_j\},
 \tag{5}
\]
with \(0\log0=0\).

**Theorem 1.** If \(J\ne\varnothing\), then almost surely
\[
 \begin{split}
 &P_U x_k=x_U^*+O(k^{-1}),\qquad
 P_K x_k=\widehat z\log k+O(\sqrt{\log k}),\\
 &q_j(x_k)=k^{-w_j^T\widehat z+o(1)},\qquad
 k q_j(x_k)\longrightarrow\lambda_j^* \quad(j\in J),\\
 & k(f(x_k)-\inf f)\longrightarrow
        \sum_j\lambda_j^*=\widehat z^T C\widehat z>0 .
 \end{split} \tag{6}
\]
These conclusions hold simultaneously for all intermediate positions of a sweep, with almost-sure constants and the same deterministic limits for escaping weighted probabilities and risk. In particular the actual probability coefficient is \(\lambda_j^*/\omega_g\). If \(J=\varnothing\), the full parameter converges to a finite minimizer at an exponential rate, uniformly over all permutation sequences. If the law is invariant under reversal of the permutation, \(C\) is symmetric positive definite, and (4) is precisely minimization of \(z^TCz/2\) subject to \(V^Tz\ge\mathbf1\). Without reversal symmetry it is a coercive oblique margin problem.

**Theorem 2 (retained fluctuations).** Suppose \(J\ne\varnothing\). Put
\[
 g^*=\sum_{j=(g,s)\in J}\lambda_j^*(v_j-m_g^*),
 \quad
 T_\sigma=P_U(I-B_\sigma^{-1}H)|_U,\quad
 b_\sigma=P_UB_\sigma^{-1}g^*.
 \tag{7}
\]
There is a unique invariant probability law \(\nu\) for the recursion on \(U\)
\[
 Y_{k+1}=T_{\sigma_k}Y_k+b_{\sigma_k}. \tag{8}
\]
It has compact support. The scaled retained error \(k(P_Ux_k-x_U^*)\) converges in distribution to \(\nu\), and its empirical probability measures converge weakly almost surely to \(\nu\). Jointly with the current permutation, the limiting law is \(\nu\otimes\pi\), and the analogous empirical law holds almost surely.

For the intermediate position after the first \(h\) blocks in a sweep, let \(P_{\sigma,\le h}\) denote their sum of block projections. The corresponding rescaled retained error has limiting law, and almost-sure empirical law, given by the pushforward of \(\nu\otimes\pi\) by
\[
 (y,\sigma)\mapsto
 y+P_U P_{\sigma,\le h}B_\sigma^{-1}(g^*-Hy).
 \tag{9}
\]
The retained probability \(p_j\) (including the base) has deterministic limit \(p_j^*\) from the retained denominator, and its scaled fluctuation at that intermediate position has the pushforward by
\[
 y'\mapsto -p_j^*(v_j-m_g^*)^Ty'
                -\frac{p_j^*}{\omega_g}\sum_{s:(g,s)\in J}
                     \lambda_{gs}^*.
 \tag{10}
\]
All these statements hold jointly over finitely many positions, indices and entries. The invariant law need not be a point mass. In particular pointwise retention of a deterministic first-order coefficient is not asserted.

## 2. Coercivity, descent and uniform sweep expansion

We provide the details needed for the stochastic argument, including the estimates prior to the inverse-time rate. The deterministic grouped objective framework is that of [G], extending [L].

A sum of finitely many directions witnessing membership of \(J\) produces a separator \(\xi\in K\) with \(w_j^T\xi>0\) for all \(j\in J\). The reason is that every direction in \(\mathcal R\) is nonnegative on all indices and zero on \(I\); a sum cannot cancel a positive entry. If a nonzero \(y\in U\) had all retained margins nonnegative, adding a sufficiently large multiple of \(\xi\) would put it in \(\mathcal R\), forcing all retained margins zero, contradicting the span of \(U\). For \(J=\varnothing\), use \(y\) itself. By compactness of the unit sphere in \(U\), some retained margin is at most \(-c\|y\|\) with \(c>0\); hence \(f_I\) is coercive on \(U\). Its covariance Hessian in each group contains a positive base probability at zero, so vanishing Hessian quadratic requires all retained margins of that direction zero. Thus \(H\) is positive definite on \(U\) and \(f_I\) has its claimed unique minimizer. The statement is immediate on the zero space. Sending \(x_U^*+t\xi\) to infinity gives \(\inf f=f_I(x_U^*)\).

Let \(\mathscr F_k\) be the sigma-algebra generated by the initialization and the permutations before sweep \(k\). For any permutation, blockwise descent gives a decrease at least \(\eta_a(1-\eta_a L_a/2)\|P_a\nabla f\|^2\) at its update. Positive constants are uniform over the finite set of orders. Since the full Hessian is bounded (a weighted sum of finite feature covariances), a telescoping comparison of all block gradients during the sweep with the sweep-start gradients gives
\[
 \sum_k\|\nabla f(x_k)\|^2\le C_0(f(x_0)-\inf f).
 \tag{11}
\]
This is a deterministic bound for every order sequence. Specifically the discrepancy for a block is bounded by a fixed global Lipschitz constant times the sum of preceding step norms, each proportional to its actual block-gradient norm; Cauchy–Schwarz over the fixed number of blocks bounds the full start-gradient norm squared by a constant times the sum of block-gradient squares in that sweep.

Put \(e_k=P_Ux_k-x_U^*\), \(\mu_k=\sum_{j\in J}q_j(x_k)\). The exact grouped identity is
\[
 \nabla f(x)=\nabla f_I(P_Ux)
     -\sum_{j=(g,s)\in J}q_j(x)(v_j-m_g(P_Ux)),
 \tag{12}
\]
where \(m_g(y)\) is the retained probability mean at \(y\). This follows by expressing the full group mean as the retained mean times the total retained probability plus the escaping terms. The separator gives \(\mu_k\le C\|\nabla f(x_k)\|\); thus \(\mu_k\to0\) and its squares are summable. Also \(f_I(P_Ux_k)\le f(x_0)\), so \(P_Ux_k\) is bounded. Equation (12) together with (11) implies \(\nabla f_I(P_Ux_k)\to0\), hence \(e_k\to0\). On the compact convex sublevel of \(f_I\) containing all these projections and its minimizer, the Hessian has a uniform positive lower eigenvalue on \(U\). The bound \(\|e_k\|\le C(\|\nabla f(x_k)\|+\mu_k)\) consequently holds for all \(k\), with a constant depending only on the fixed initial loss. In particular
\[
 \sum_k(\|e_k\|^2+\mu_k^2)\le C_1.
 \tag{13}
\]
The denominator \(Z_g^0(P_Ux_k)\) is bounded and tends to its positive optimal value; the escaping exponential sum in a group equals \(Z_g^0 Q_g/(1-Q_g)\) with \(Q_g=\sum_{j\in J_g}q_j/\omega_g\to0\). Therefore every escaping margin tends to \(+\infty\).

Write \(\delta_k=x_{k+1}-x_k\), and \(g_k=\sum_{j\in J}q_j(x_k)(v_j-m_g^*)\). A uniform expansion through the finitely many blocks gives
\[
 B_{\sigma_k}\delta_k=-H e_k+g_k+r_k,\qquad
 \|r_k\|\le C(\|e_k\|+\mu_k)^2.
 \tag{14}
\]
Here and below constants can be chosen uniformly over the permutations. To verify, linearize the retained gradient \(He_k+O(\|e_k\|^2)\), and the retained means in (12) with \(O(\|e_k\|)\) error multiplied by \(\mu_k\). All actual block changes are \(O(\|e_k\|+\mu_k)\), by induction using the bounded Hessian. Every \(q_j\) has globally bounded log gradient, since it is the feature difference from a convex combination of finitely many features. Thus during one sweep its relative change is \(O(\|e_k\|+\mu_k)\), and the off terms and means change by a quadratic error. The linear active-gradient change before block \(a\) is exactly the sum of \(P_a H P_b \delta_k\) over earlier blocks \(b\). Moving it to the left gives the matrix \(B_{\sigma_k}\). The same argument bounds all intermediate steps.

The identity
\[
 B_\sigma+B_\sigma^T=H+2D-H_{\rm diag}
\]
and the strict step condition imply positive definite symmetric part for every \(B_\sigma\). Congruence by its inverse shows the same for \(B_\sigma^{-1}\), hence also their mean \(M\). The compression \(A=P_UM|_U\) has positive definite symmetric part and is invertible. For any nonzero \(z\in K\), set \(y=-A^{-1}P_U Mz\in U\). Then \(P_UM(y+z)=0\) and \(P_KM(y+z)=Nz\), so
\[
 z^TNz=(y+z)^TM(y+z)>0 .
\]
Thus \(N\) and \(C=N^{-1}\) have positive definite symmetric parts. When \(U=0\) this is immediate; when \(K=0\) and \(J\ne\varnothing\) the separator would be impossible. Reversal sends \(B_\sigma\) to \(B_\sigma^T\), so reversal symmetry of \(\pi\) makes \(M\) symmetric. Then its Schur complement \(N=P_KM|_K-P_KM|_U A^{-1}P_UM|_K\) and \(C\) are symmetric positive definite. This is not an identity with the average of compressed deterministic matrices or their inverses.

Finally \(T_\sigma\) in (7) is a strict contraction in the \(H\)-norm on \(U\). The quadratic \(y^THy/2\) has the same block step descent condition. Its energy never increases across the sweep; equality requires every updated block gradient zero, so all steps vanish and \(Hy=0\). On \(U\) this means \(y=0\). Compactness of the unit \(H\)-sphere and finiteness of the permutation set yield a uniform contraction factor \(\theta<1\). Projection onto \(U\) does not change the quadratic energy. This argument also applies to \(U=0\) with the vacuous contraction.

If \(J=\varnothing\), (14) and the uniform contraction give \(e_k\) exponentially small with deterministic order-independent late estimate; all step norms are exponentially summable and the parameter tends to a minimum exponentially. More explicitly, in this case (11) and strong coercive sublevel Hessian also give a uniform decrease per sweep proportional to \(f_I(P_Ux_k)-\inf f\), by the block norm comparison preceding (11) and the gradient-to-loss inequality on the compact active sublevel. Thus the exponential constant can be chosen uniformly for every order sequence. If both spans are zero, every step is zero. Henceforth assume \(J\ne\varnothing\).

## 3. Mean-oblique drift and almost-sure inverse-time rate

Define \(u_k=L(x_k-x_U^*)=P_Kx_k+O(\|e_k\|)\), with \(L\) from (3). Then \(LM|_U=0\) and \(LMg_k=N Vq(x_k)\) because \(P_Km_g^*=0\). Equation (14) becomes exactly
\[
 u_{k+1}-u_k=N Vq(x_k)+\zeta_k+\epsilon_k,
 \quad
 \zeta_k=L(B_{\sigma_k}^{-1}-M)(-He_k+g_k),
 \quad
 \epsilon_k=LB_{\sigma_k}^{-1}r_k.
 \tag{15}
\]
Conditional on \(\mathscr F_k\), \(\zeta_k\) has mean zero and conditional second moment at most \(C(\|e_k\|+\mu_k)^2\). Deterministic (13) implies the vector martingale of cumulative \(\zeta_k\) has bounded second moment, hence converges almost surely and in \(L^2\) (for fixed initialization). Also \(\sum_k\|\epsilon_k\|<\infty\) by (13). This convergence is established before deriving the sharp rate or the logarithmic direction.

There are coefficients \(a_j(k)>0\), measurable at the sweep start, with \(a_j(k)\to a_j\) of (2), such that
\[
 q_j(x_k)=a_j(k)e^{-w_j^Tu_k}.
 \tag{16}
\]
Indeed \(P_Kx_k-u_k=O(\|e_k\|)\to0\), and the full group denominator tends to its retained positive limit.

On the almost-sure event of convergence of the cumulative noise and remainder, let \(d_k=\sum_{\ell<k}(\zeta_\ell+\epsilon_\ell)\) and \(\bar u_k=u_k-d_k\). This is now a purely pathwise calculation. The coefficients \(\bar a_j(k)=a_j(k)e^{-w_j^Td_k}\) converge to positive, possibly random limits \(\bar a_j\). Put
\[
 F(z)=\sum_{j\in J}\bar a_j e^{-w_j^Tz}.
\]
Along \(\bar u_k\), \(F_k=F(\bar u_k)\to0\) and \(F_k\asymp\mu_k\). The exact update is
\[
 \bar u_{k+1}-\bar u_k=N(-\nabla F(\bar u_k)+o(F_k)),
\]
since the relative errors in finitely many positive coefficients tend to zero. The separator bounds \(\|\nabla F\|\) below by a positive multiple of \(F\), while finiteness of the features bounds it above by a constant multiple. Positive symmetric part of \(N\) then makes the first-order change of \(F\) bounded between two strictly negative multiples of \(F_k^2\), eventually. Along the \(O(F_k)\) step the Hessian is \(O(F_k)\), by the same exponential relative bound, so its Taylor error is \(O(F_k^3)\). We get
\[
 -C_2F_k^2\le F_{k+1}-F_k\le-c_2F_k^2
\]
for late \(k\) on the path. Reciprocals and positivity give \(F_k\asymp1/k\) and hence
\[
 \mu_k\asymp k^{-1}\quad\text{almost surely}.
 \tag{17}
\]
No nonrandom coefficient limits for the corrected process are assumed; the rate uses only pathwise positive limit coefficients and coercivity.

Project (14) onto \(U\) after inversion. The uniform quadratic contraction gives eventually
\[
 \|e_{k+1}\|_H\le\theta'\|e_k\|_H+C_3\mu_k,\qquad\theta'<1,
\]
absorbing the quadratic error since \(e_k,\mu_k\to0\). Geometric convolution proves \(\|e_k\|=O(1/k)\). Every intermediate step is therefore \(O(1/k)\). Equations (14)–(16) now sharpen to
\[
 \|\zeta_k\|=O(k^{-1}),\quad
 \|\epsilon_k\|=O(k^{-2}),\quad
 a_j(k)=a_j(1+O(k^{-1})).
 \tag{18}
\]
Here the coefficient ratio uses smoothness of the retained denominator at its positive limit, \(P_Kx_k-u_k=O(1/k)\), and \(1/(1-Q_g)=1+O(1/k)\). Constants in (17)–(18) may be random finite constants. All bounds apply on a single full-probability event.

## 4. Stochastic entropy dissipation and deterministic coefficient selection

The strict positivity of the symmetric part of \(C\) gives a unique solution of (4), for instance as the unique fixed point of \(\operatorname{proj}_{\mathcal F}(I-t C)\) for sufficiently small \(t>0\). The normal cone formula for the polyhedron gives the nonempty multiplier face (5). Taking inner products with \(\widehat z\) gives
\[
 \sum_j\lambda_j=\widehat z^TC\widehat z>0\qquad(\lambda\in\Lambda).
 \tag{19}
\]
Thus the face is compact, and the strictly convex entropy function has its unique minimizer.

Let \(X_j(k)=k a_j e^{-w_j^Tu_k}\) for \(k\ge1\), and \(\mathsf A=V^TNV\). The \(X_j\) are positive, \(\mathscr F_k\)-measurable and bounded along almost every sample path by (17)–(18), and \(q_j(x_k)=X_j(k)/k+O(k^{-2})\). Equation (15) gives
\[
 \Delta\log X(k)=\frac{\mathbf1-\mathsf A X(k)}{k}
                      -V^T\zeta_k+O(k^{-2}).
 \tag{20}
\]
Since each log increment is \(O(1/k)\), the actual increments are \(O(1/k)\) as well, and
\[
 X_j(k+1)-X_j(k)
 =X_j(k)\left[\frac{1-(\mathsf A X(k))_j}{k}
                  -(V^T\zeta_k)_j\right]+O(k^{-2}).
 \tag{21}
\]
All error bounds are pathwise and uniform over the finite index set. Fix any deterministic \(\lambda\in\Lambda\). Define the nonnegative relative entropy
\[
 \mathscr D_\lambda(X)=\sum_j
       [\lambda_j\log(\lambda_j/X_j)-\lambda_j+X_j],
\]
interpreting the summand as \(X_j\) if \(\lambda_j=0\). Subtracting its values using (20) and (21) yields
\[
 \begin{split}
 \Delta \mathscr D_\lambda
 &=-\frac{(X-\lambda)^T\mathsf A(X-\lambda)}{k}
   -\frac{\sum_jX_j(w_j^T\widehat z-1)}{k}\\
 &\qquad -(X-\lambda)^TV^T\zeta_k+O(k^{-2}).
 \end{split} \tag{22}
\]
In this computation \(\mathsf A\lambda=V^T\widehat z\), and complementarity makes \(\lambda^T(\mathbf1-\mathsf A\lambda)=0\). No division by a possibly vanishing limiting coefficient occurs.

The scalar random term in (22) is a martingale difference. Its cumulative sum converges almost surely: to be explicit, stop its increments just before the first index at which \(\|X(k)\|\) exceeds an integer bound \(R\). The stopping indicator is \(\mathscr F_k\)-measurable. The stopped martingale has bounded \(L^2\) norm by the conditional variance estimate of (15), (13), and the deterministic bound \(R\) on its predictable multiplying factor. It therefore converges almost surely. For each path with \(\sup_k\|X(k)\|<\infty\), an integer \(R\) makes the stopping rule inactive forever; the countable union of these full-probability conclusions establishes the claim. This argument does not treat random large constants from the pathwise rate as deterministic moment bounds.

The first quadratic in (22) controls \(\|VX-C\widehat z\|^2\) because the symmetric part of \(N\) is positive definite; the second quantity is nonnegative. Nonnegativity of the entropy together with summability of its error and convergence of its martingale term proves
\[
 \sum_k\frac{\|VX(k)-C\widehat z\|^2+
      \sum_j X_j(k)(w_j^T\widehat z-1)}{k}<\infty
       \quad\text{almost surely}. \tag{23}
\]
As \(X\) is bounded and changes by \(O(1/k)\), each nonnegative summand's numerator tends to zero. Indeed a fixed positive spike in either continuous Lipschitz function on the path's bounded set persists for a positive interval in harmonic time; infinitely many such spikes would contain disjoint such intervals, contradicting (23). This is a pathwise argument with the path's finite bound. Thus every cluster point \(\lambda'\) of \(X(k)\) lies in \(\Lambda\).

To select the exact cluster point, use the uncorrected \(u_k\) (rather than the martingale-shifted \(\bar u_k\)) and the original deterministic coefficients \(a_j\). For every \(\lambda',y\in\Lambda\),
\[
 \sum_j(y_j-\lambda_j')\log(X_j(k)/a_j)
 =\log k\sum_j(y_j-\lambda_j')-u_k^TV(y-\lambda')=0.
 \tag{24}
\]
This identity is exact for every sweep start. Along a subsequence converging to \(\lambda'\), all entries with \(\lambda'_j>0\) have finite logarithmic limits. A zero entry \(\lambda'_j=0\) with \(y_j>0\) would instead contribute a negative infinite term, and none of the other divergent terms could counterbalance it. Hence the cluster point is positive on the feasible support of \(\Lambda\). Taking limits on that support gives the first-order optimality equations for (5), for every \(y\in\Lambda\). Strict convexity then gives \(\lambda'=\lambda^*\). The entire vector converges to that deterministic \(\lambda^*\) almost surely. The random, convergent cumulative correction in §3 has no effect on the selection identity because it was used only to establish the rate and not to redefine \(X(k)\).

From (15) and (18),
\[
 u_{k+1}-u_k=
 \frac{\widehat z}{k}
 +\frac{N(VX(k)-C\widehat z)}{k}+\zeta_k+O(k^{-2}).
\]
The martingale sum converges by §3. Cauchy–Schwarz in harmonic time and (23) give
\[
 u_k=\widehat z\log k+O(\sqrt{\log k}) \quad\text{almost surely}.
\]
With \(P_Kx_k-u_k=O(1/k)\) and \(e_k=O(1/k)\), this establishes the direction and the escaping exponents in (6). The coefficient limits follow from (18) and \(X\to\lambda^*\). Positive \(q_j\) have uniformly bounded log gradients, so intermediate steps \(O(1/k)\) leave both the exponent and the scaled coefficient limits unchanged.

The retained loss differs from its minimum by \(O(\|e_k\|^2)=O(k^{-2})\). In each group the exact escaping contribution to the loss is
\[
 -\omega_g\log(1-Q_g)=\sum_{j\in J_g}q_j(x_k)+O(k^{-2})
\]
because \(Q_g=O(1/k)\). Thus (19) gives the exact risk limit (6) at the start and every intermediate stage. When the permutation law is a point mass, \(N^{-1}\) equals the deterministic compressed \(P_KB_\sigma|_K\) by the inverse block formula; this recovers [L,G], and not a new fixed-order claim.

## 5. Retained distribution and empirical law

By (14), (18) and \(kq_j(x_k)\to\lambda_j^*\), define the scaled active error \(Y'_k=k e_k\), bounded almost surely. Then
\[
 Y'_{k+1}=T_{\sigma_k}Y'_k+b_{\sigma_k}+o(1)
       \quad\text{almost surely}, \tag{25}
\]
where \(T_\sigma,b_\sigma\) are (7). To check the factor \(k+1\), replacing it by \(k\) in the scaled expansion changes the right side by \(O(1/k)\), since \(Y'_k\), \(k\delta_k\) and \(k g_k\) are bounded. The other error tends to zero by (18); the convergence of \(kg_k\to g^*\) is simultaneous for all indices. The finite set of matrices makes the \(o(1)\) error uniform in the current permutation.

For completeness the invariant-law argument is elementary. On a two-sided iid extension of the permutation sequence define
\[
 Y_k^*=\sum_{\ell=1}^\infty
 T_{\sigma_{k-1}}T_{\sigma_{k-2}}\cdots T_{\sigma_{k-\ell+1}}
 b_{\sigma_{k-\ell}},
 \tag{26}
\]
with an empty product equal to the identity. Convergence is absolute and uniform in all draws in the \(H\)-norm by the bound \(\theta^{\ell-1}\max_\sigma\|b_\sigma\|_H\), so this gives a stationary bounded process obeying (8) and independent of the current permutation \(\sigma_k\). Its one-point distribution \(\nu\) is invariant. Any two trajectories with the same future draws differ by at most \(\theta^k\) times the initial difference in this norm. In particular, coupling an arbitrary invariant law, even without assumed moments, independently at time zero with the future and with \(Y_0^*\) shows convergence of their distance to zero almost surely. Expectations of bounded Lipschitz tests then show uniqueness of the invariant law.

The difference of (25) from the stationary process satisfies a uniform contracting inequality with an additive \(o(1)\) term; iterating or taking a limsup proves \(\|Y'_k-Y_k^*\|_H\to0\) almost surely on the two-sided extension. Thus \(Y'_k\) converges in law to \(\nu\), jointly with \(\sigma_k\) to \(\nu\otimes\pi\): a bounded Lipschitz test on the product space sees the difference tend to zero, while the stationary pair has this law at every time. The displayed product-law assertions also hold for the original one-sided sequence since it is the marginal of the extension.

For the empirical distribution, the partial sum of (26) with last \(m\) draws is a finite-window function of iid variables, with deterministic uniform tail \(O(\theta^m)\). Bounded continuous tests on the compact stationary support and the finite permutation set can be approximated uniformly by replacing \(Y_k^*\) with this truncated vector. For fixed \(m\), the resulting sequence of tests obeys the strong law by splitting times into \(m+1\) residue classes, on each of which the disjoint windows (including the current draw) are iid. Letting \(m\to\infty\) proves convergence of time averages to the stationary expectation. Taking a countable convergence-determining family of bounded Lipschitz tests and using the coupled distance tending to zero gives the asserted empirical probability measure convergence almost surely for the original process. This also handles any fixed finite collection of continuous functions of the pair \((Y'_k,\sigma_k)\); the approximation errors are uniform on the eventually bounded path.

The scaled full sweep displacement is
\[
 k\delta_k=B_{\sigma_k}^{-1}(g^*-H Y'_k)+o(1).
\]
Each block is updated exactly once, so the displacement up to position \(h\) is exactly \(P_{\sigma_k,\le h}\delta_k\). Projecting onto \(U\) proves (9). Every escaping scaled probability still converges to its fixed coefficient. Hence the total retained probability in group \(g\) equals \(1-Q_g\), with \(kQ_g\to\sum_{j\in J_g}\lambda_j^*/\omega_g\). The derivative of its smooth retained probability at \(x_U^*\) is \(-p_j^*(v_j-m_g^*)^Ty'\). Taylor expansion, uniformly on the bounded rescaled active paths, proves (10). Mapping the common joint pair gives joint limits and empirical laws across all stages and finite indices, without assuming that the random scaled error converges as a random variable on the original sample space.

## 6. Exact nonconstant invariant law in three dimensions

Use the full-span four-example binary logistic fixture of [L]:
\[
 \mathbf 1=(1,1,1),\quad -\mathbf1,\quad
 v_1=(1,-1,0),\quad v_2=(2,0,-2),
\]
all unit weights, scalar-coordinate unit steps. As in [L], these steps satisfy the strict block bounds \(7/4,3/4,3/2<2\); \(U\) is the line generated by \(\mathbf1\), \(H=\mathbf1\mathbf1^T/2\), \(x_U^*=0\), and \(v_1,v_2\in K\) are exactly the escaping vectors. Independently choose either forward \(1,2,3\) or reverse \(3,2,1\) with equal probabilities. The forward inverse matrix and its reverse transpose are
\[
 B_f^{-1}=\begin{pmatrix}1&0&0\\-1/2&1&0\\-1/4&-1/2&1\end{pmatrix},
 \quad B_r^{-1}=B_f^{-T}.
\]
Their average is
\[
 M=\begin{pmatrix}1&-1/4&-1/8\\
                 -1/4&1&-1/4\\
                 -1/8&-1/4&1\end{pmatrix}.
\]
For vectors in \(K\), the Schur-complement quadratic is represented by
\[
 N_0=M-\frac{M\mathbf1\mathbf1^TM}{\mathbf1^TM\mathbf1},
\]
which annihilates \(\mathbf1\) and restricts to \(N\) on \(K\). Direct multiplication gives the symmetric Gram
\[
 \mathsf A=V^TN V=
 \begin{pmatrix}279/112&9/4\\9/4&9\end{pmatrix},
 \qquad
 \lambda^*=(7/18,\;1/72)^T.
\]
Both entries positive, \(\mathsf A\lambda^*=\mathbf1\), and the two columns span \(K\), so this is the unique multiplier and determines \(\widehat z=(1/2,-1/2,0)\) from the two unit margins and coordinate-sum zero. The risk coefficient is \(29/72\). For comparison, deterministic forward has \(3/8\), and deterministic reverse \(7/18\) and second-margin exponent \(4/3\) instead of 1 [L]. Hence neither averaging their multiplier vectors nor averaging their margin directions describes the random sweep.

The active optimum is zero and the escaping vectors are in \(K\); thus \(g^*=(5/12,-7/18,-1/36)\). Writing the active rescaled vector as \(c\,\mathbf1\), both orders have \(T_\sigma c=c/8\), since \(\mathbf1^TB_\sigma^{-1}\mathbf1=7/4\). The scalar forcing is the coordinate mean of \(B_\sigma^{-1}g^*\), namely
\[
 b_f=-17/432,\qquad b_r=31/432 .
\]
Consequently the stationary scalar law is exactly
\[
 C_\infty=\sum_{\ell=0}^\infty 8^{-\ell}B_\ell,\qquad
 \Pr(B_\ell=-17/432)=\Pr(B_\ell=31/432)=1/2
 \quad\text{iid}. \tag{27}
\]
It is a nonconstant separated two-map Cantor distribution: the images of its convex hull under the two affine maps \(c\mapsto c/8+b\) are disjoint because the contraction ratio is \(1/8<1/2\). Its mean is \(1/54\). The rescaled retained active coordinate cannot converge almost surely to a scalar random variable in this example. Indeed (25) with independent draws of both signs infinitely often implies, if there were a limit \(c\), that both \(c=c/8+b_f\) and \(c=c/8+b_r\), which is impossible. This also validates the distinction between a deterministic escaping coefficient, an almost-sure inverse-time retained *rate*, and a retained first-order distribution.

## 7. Scope and attribution

The general nonseparable data split and maximum-margin bias for full gradient descent are classical results of Ji–Telgarsky [JT]. The relation between optimization geometry and implicit bias is developed by Gunasekar et al. [Gun]. Kang–Yun [KY] study nonseparable multiclass steepest descent in norm geometries; their December 2026 author abstract describes a pairwise recession split and norm max-margin solution under strict convexity. Here each sweep uses fixed coordinate block steps on the same loss, independently shuffling the block order, not stochastic minibatches of data. Li–Tang–Zou [LTZ] study minibatch stochastic steepest descent in multiclass classification and are adjacent in the broader stochastic-optimization geometry context. Standard randomized block descent, triangular Gauss–Seidel contraction and martingale convergence are classical ingredients. The fixed-order oblique VI and exact deterministic grouped probability coefficients were established in our preceding [L,G], extending the multi-marginal scaling VI [VI]. The contribution here is the random-sweep effective *mean inverse Schur* metric and a.s. direction, risk and escaping coefficients, with explicit invariant-law retention, without assuming the sharp rate or an active equilibrium. We do not claim a generic implicit bias theorem for stochastic gradient estimates, adaptive step sizes, dependent scan orders or random data minibatches.

## References

[JT] Ziwei Ji, Matus Telgarsky, *The implicit bias of gradient descent on nonseparable data*, COLT 2019, PMLR 99, 1772–1798. https://proceedings.mlr.press/v99/ji19a.html

[Gun] Suriya Gunasekar, Jason Lee, Daniel Soudry, Nathan Srebro, *Characterizing Implicit Bias in Terms of Optimization Geometry*, ICML 2018, PMLR 80, 1832–1841. https://proceedings.mlr.press/v80/gunasekar18a.html

[KY] Kang–Yun, *The Implicit Bias of Steepest Descent on Multiclass Nonseparable Data*, December 2026 author publication page. https://chulheeyun.github.io/publication/kang2027implicit/

[LTZ] Jichu Li, Xuan Tang, Difan Zou, *The Implicit Bias of Steepest Descent with Mini-batch Stochastic Gradient*, ICML 2026, PMLR 306. https://proceedings.mlr.press/v306/li26gc.html

[L] Blake Stone, *Cyclic block logistic regression on nonseparable data: oblique margin implicit bias and exact loss coefficients*, January 1, 2027. https://github.com/blakestone-x/math/blob/b93721b2d840efa35728a35c9898447a9c6f5c5f/Machine-Learning/JiTelgarsky-CyclicBlockLogistic-NonseparableImplicitBias-ObliqueMarginEntropy-20270101/paper.md

[G] Blake Stone, *Grouped softmax regression: exact cyclic-block implicit bias and class-probability asymptotics*, January 1, 2027. https://github.com/blakestone-x/math/blob/5169cbedad4f85bf83a2808934ba9c4c3ec1930a/Machine-Learning/KangYun-JiTelgarsky-GroupedSoftmax-CyclicBlockObliqueImplicitBias-ExactClassProbabilityAsymptotics-20270101/paper.md . Its proof of the deterministic grouped case is repeated in the stochastic setting where needed.

[VI] Blake Stone, *Exact entry exponents and first-order coefficients for multi-marginal Sinkhorn scaling: an oblique variational inequality*, January 1, 2027. https://github.com/blakestone-x/math/blob/d6a04be885723a7f2b0d323a01aafe4b6680f813/Numerical-Analysis/PanagiotasUcar-BaradatVentre-Wang-Sinkhorn-AllEntryDecayRates-WeightedDAGMargin-20270101/MultimarginalExactEntryExponents-ObliqueVariationalMargin-ScanOrderHardness/paper.md
