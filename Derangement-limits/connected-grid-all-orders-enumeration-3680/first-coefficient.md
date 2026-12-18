# Explicit 1/n correction to connected-grid gridding multiplicity

Use the endpoint evaluator, mass coordinates and saddle notation in theorem.md. The formula is an explicit realization of the first signed measure.

Use the same free (E−1) mass coordinates N_1/n,...,N_{E-1}/n and let F denote the strip-multinomial entropy, H=−F''(gamma), Sigma=H^{-1}, A(x)=prod_v sqrt(a_v(x))/prod_e x_e the leading positive Stirling amplitude, T=F'''(gamma). All derivatives here are in the free coordinates with x_E=1−sum_{i<E}x_i. Define
mu_i = sum_j Sigma_ij [ ∂_j log A(gamma) + (1/2) sum_{u,v} T_{j,u,v} Sigma_{u,v} ].
For a singleton of either sign, the gridding count is deterministic, and the correction is zero; the other case uses ordinary positive-definite H.

For an endpoint pattern omega of BOTH ends of length L_{k+1}, write t_v for its total number of reads on strip v and m_{ve} for the number of its reads of letter e on that strip. The density ratio conditional on N is exactly the product over strips of
  [prod_{e~v} (N_e)_(m_ve) / (N_v)_(t_v)] / [prod_{e~v}(gamma_e/a_v)^{m_ve}],
where (u)_(m)=u(u−1)...(u−m+1), N_v=sum_{e~v} N_e and a_v=a_v(gamma). Put
  S_omega(x)= sum_{v,e~v} m_ve log x_e − sum_v t_v log a_v(x),
  B_omega=S'_omega(gamma), D_omega=S''_omega(gamma),
  Q_omega=(1/2) sum_v [t_v(t_v−1)/a_v − sum_{e~v}m_ve(m_ve−1)/gamma_e].
Then for fixed sufficiently small epsilon and k<=a log(n+2),
  R_N(omega)=1+B_omega X + 1/2 X^t(D_omega+B_omega^t B_omega (outer product; B_omega is a row gradient))X + Q_omega/n + remainder,
with uniform remainder upper bound in absolute value
  C(k+1)^6 [d³+d/n+n^−2] exp[C(k+1)d + C(k+1)^2/n].
Indeed log falling factorial minus m log population is −m(m−1)/(2 population)+O(m³/population²) uniformly for populations >=c n and reads O(log n), by log(1−j/population). Replace the denominators in the first term by their values at gamma with O(k²d/n) cost. Expand S_omega at gamma with O(k d³) log remainder. Exponentiation and bounding the cross terms of the linear term with quadratic/log n^{-1} term give the displayed deliberately coarse polynomial bound.

The saddle expansion already established implies E X=mu/n+O(n^−3/2), E XX^t=Sigma/n+O(n^−3/2), E d³=O(n^−3/2), E d=O(n^−1/2), with the same statements on d<=epsilon (discard exponentially small tails). In detail, if Z is N(0,Sigma), the first scaled moment term is n^−1/2 E[Z (∇log A·Z + T[Z,Z,Z]/6)]; the stated formula for mu is Wick's identity. Uniform shifted-lattice quadrature O(1/n) is sufficient for these remainders, and the coefficient for covariance is the leading Gaussian. Thus on the typical neighborhood,
  E[1_good (R_N−1)] = W_omega/n + O(n^−3/2 (k+1)^6 e^{C(k+1)epsilon}),
where
  W_omega=B_omega mu + (1/2) tr[(D_omega+B_omega^t B_omega (outer product; B_omega is a row gradient)) Sigma] + Q_omega.
The term W grows at most C(k+1)^2 uniformly in omega.

Let omega_{k+1} be the pattern in the common infinite iid endpoint sample. Define the bounded signed functional
  nu(f) = sum_{k>=0} E_iid[(f(Y_{k+1})−f(Y_k)) W_{omega_{k+1}}].
It is a finite signed measure with total mass zero by absolute summability on E_i={Y_{i+1}!=Y_i}. Indeed each term is a signed measure of norm at most C(k+1)^2 e^{−c k}. Its tail beyond k can be effectively bounded using Section 5 of 3675 and the failure probability bound with L_k>=2k/p_*. The finite distributions can be evaluated by finite pattern sums; all graph parameters are algebraic and the coefficients above use explicit finite derivatives/inverses. As before choose epsilon with C epsilon<c/2 and truncate k at a sufficiently large multiple of log n. Multiply the likelihood remainder against the exponentially rare increment event and sum; restore original laws with errors O(n^−2) by the cut/probe tail. It follows that
  E f(G_n) = E f(G_infinity) + nu(f)/n + O_M(n^−3/2)
uniformly for |f|<=1, i.e. a total-variation first-order asymptotic expansion. In particular kappa_1 = nu(g↦1/g) and
  |Grid_n(M)|/|Grid#_n(M)| = kappa + kappa_1/n + O_M(n^−3/2).
No claim that this coefficient is nonzero for every M. The gridded count also has a standard first-order saddle coefficient from the quartic entropy, cubic squared term, second amplitude derivative, amplitude-cubic cross term and Stirling 1/n term, provided one invokes higher-order shifted-lattice quadrature (e.g. Poisson summation on polynomial-Gaussians). That gridded coefficient was not needed for this result and has not been fully expanded in this note.
