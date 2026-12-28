# Review of the complemented quotient for ordinary trace-class Lipschitz functions

28 December 2026. The proposed complemented copy of \(\ell_\infty/c_0\) is valid on the entire plane and on the closed unit disk. The sequence spaces can be real or complex, with the ambient function spaces taken over the corresponding field. The representatives of every class in the exhibited subspace can be chosen in \(C_c^1(\mathbb R^2)\) with support in a fixed compact subset of the open unit disk. The proof below uses the previous estimate (20) only at \(p=1\). It gives a direct Cauchy matrix pairing for the delicate bound on a collinear slice, avoiding a separate duality or extension theorem on lines.

## Ambient spaces

Let \(F\) be either set in the statement and let
\[
 X=\mathrm{OL}_{S_1}(F)/\mathbb K,\qquad
 Z=\mathrm{OL}(F)/\mathbb K,\qquad Y=\overline Z^{\,X},
\]
where \(\mathbb K\) denotes scalar constants. Both Lipschitz seminorms dominate the ordinary scalar Lipschitz seminorm by one-dimensional tests. Normalize representatives to vanish at zero. A Cauchy sequence then converges uniformly on compact subsets of \(F\). For each fixed pair of bounded normal operators, functional calculus gives operator norm convergence on their compact spectra. Lower semicontinuity of the trace norm by finite-rank tests passes the Cauchy estimate to the limit. This proves completeness of \(X\), and the analogous operator norm argument applies to \(Z\). The inclusion \(Z\subset X\) uses the preceding reverse-inclusion proof. In that proof, repetitions of diagonal matrices really do amplify the linear map on its domain, and the two inputs in the ordinary-difference substitution are a matrix and its adjoint up to unitaries. I found no conflict with its use here.

## The coefficient map and its support estimates

Use \(h_j=2^j\), \(m_j=\lceil h_j^{1/6}\rceil\), \(a_j=2^{-j-5}\), \(z_j=2^{-j}\), and \(b_j=h_j^{-5/6}\). For each height \(h\) use the plane construction with the **periodic** convention \(u_{i+m}=u_i\). Balance the first period by the two-dimensional floating-coefficient argument. Set \(s_{i+m}=-s_i\) and repeat. All signed prefixes in a pair of periods are bounded by eight, since the second period subtracts a first-period prefix from its full sum. A whole pair sums to zero. Every fixed residue therefore has alternating signs and a fixed direction.

For \(c\in\ell_\infty\) define
\[
 Bc(z)=\sum_{j\ge1}c_j b_j a_j f_{h_j}((z-z_j)/a_j).
\]
The \(C^1\) norms of the summands are bounded by \(C\|c\|_\infty b_j\), a summable majorant. All supports lie inside disjoint disks of radii \(3a_j/2\), and the closure of their union is compact in the unit disk. This verifies the claimed regularity even at their accumulation point. The support need not be bounded away from zero.

The trace-class Lipschitz bound is not proved by summing the individual Lipschitz constants. Here is the direct check. For a finite partial sum use the joint spectral projections \(P_j\) of the disjoint disks of radii \(2a_j\), together with the complementary projection. On each diagonal block apply (20) at \(p=1\) to the restricted tuple and the skew-adjoint compression of the generator. Translation and scaling give the factor \(b_j h_j^{5/6}=1\). The sum of diagonal costs is bounded by the input cost by trace-norm pinching. For the two cross rectangles of the \(j\)-th summand, a smooth cutoff equal to one on the radius-\(3a_j/2\) disk and vanishing outside the radius-\(2a_j\) disk gives a factor \(C/a_j\) by (21). Multiplication by the summand on its support costs at most \(C\|c\|_\infty b_j a_j\). Thus the cross costs sum absolutely. The two cross rectangles are taken separately, so this also applies to complex coefficients. The skew flip gives the ordinary difference estimate. Pass to the limit via operator norm convergence and trace-norm lower semicontinuity. Consequently
\[
 \|Bc\|_X\le C\|c\|_\infty .
\]
Every finite truncation belongs to \(Z\) by the smooth compactly supported Fourier estimate in operator norm. Therefore \(B(c_0)\subset Y\), with convergence in \(X\) obtained by applying the bound to the coefficient tails.

## Finite pairing, including the precise normalization

For one height write \(x_\omega=\sum_i r_i\omega_i u_i\), \(n=2^h\), \(A=\operatorname{diag}(x_\omega)\), \(e=n^{-1/2}\mathbf1\). Use the real skew generator \(K=\sum_i(s_i/r_i)(2J_i-I)T_i\) from the plane proof, where \(T_i\) averages the opposite child. For arbitrary scalar values \(q_\omega\) write \(D_q=\operatorname{diag}(q_\omega)\). Then
\[
 e^*[D_q,K]e
 =\sum_i \frac{s_i}{r_i}
     \mathbb E_{\omega_{\ne i}}
       \big(q_{\omega_i=1}-q_{\omega_i=0}\big)
 =:\Phi_h(q).
\]
Indeed, within a prefix the two ordered child rectangles have equal mass. On each one, after including the row sign, the mean difference is the mean of the 1-child minus the mean of the 0-child. Averaging independent suffixes gives the same mean as using paired suffixes. There is no factor two. The row \(e^*\) is fixed, so this pairing is complex linear in \(q\).

The bounded signed prefixes give \(\|[A,K]\|\le C\) by the Haar calculation, including the \(O(h\rho)\) tail error. For \(q_\omega=g(z_j+a_j x_\omega)\), ordinary operator Lipschitzness applied along conjugation by \(\exp(tK)\) gives
\[
 |\Phi_{h_j}(q)|\le C a_j\|g\|_Z .
\]
Only the finitely many points of that block and their unitary orbit are involved. No differentiability of \(g\) is assumed.

## Trace bound on one residue by a Cauchy matrix

Fix a residue \(I\) modulo \(m\) and freeze all complementary bits. The remaining points have the form \(w+u t_\eta\) with \(|u|=1\), where \(t_\eta=\sum_{i\in I}r_i\eta_i\). These scalar parameters are distinct by geometric separation. Write \(T=\operatorname{diag}(t_\eta)\), \(N=2^{|I|}\). Let \(K_I\) be the sibling-averaging generator on just these bits, using their original \(r_i,s_i\). The signed leading coefficients now alternate, and the tail at every active level is bounded by \(r_i\rho/(1-\rho)\). The same Haar eigenvalue computation gives \(\|[T,K_I]\|\le 2+2h\rho/(1-\rho)\). Define the real skew matrix
\[
 L_{\eta\theta}=\frac1{N(t_\eta-t_\theta)}\quad(\eta\ne\theta),
 \qquad L_{\eta\eta}=0 .
\]
Thus \([T,L]=(\mathbf1\mathbf1^*-I)/N\) has trace norm \(2(1-1/N)\le2\). Entrywise multiplication and \(K_I^{\mathsf T}=-K_I\) give the exact identity
\[
 \frac1N\mathbf1^*[D_q,K_I]\mathbf1
   =\operatorname{Tr}\big([D_q,L]\,[T,K_I]\big)
\]
for the restricted values \(q_\eta=g(z_j+a_j(w+u t_\eta))\). This is a bilinear trace pairing, with no conjugation of the function. Apply the ordinary \(S_1\) inequality to unitary conjugation of the diagonal matrix of \(z_j+a_j(w+u t_\eta)\) by \(\exp(tL)\). Differentiating in finite dimensions gives \(\|[D_q,L]\|_1\le2a_j\|g\|_X\). Hence the absolute value of the restricted pairing is at most \(C a_j\|g\|_X\), independently of the frozen bits and of the number of active bits. Average over the frozen bits and sum over the \(m\) residues. This proves
\[
 |\Phi_{h_j}(q)|\le C m_j a_j\|g\|_X .
\]
This calculation handles complex \(g\) directly and avoids invoking the equivalence of two full function classes to estimate a scalar functional.

## Splitting and the size of the image

Define
\[
 (Qg)_j=\frac{\Phi_{h_j}\big((g(z_j+a_j x_\omega))_\omega\big)}
                   {a_j h_j^{1/6}} .
\]
Constants vanish under the pairing. Since \(m_j/h_j^{1/6}\le2\), \(Q:X\to\ell_\infty\) is bounded, and \(|(Qg)_j|\le C h_j^{-1/6}\|g\|_Z\) gives \(Q(Y)\subset c_0\) by continuity. On the leaves of block \(j\) only its own summand contributes, and toggling bit \(i\) changes \(f_h\) by precisely \(s_i r_i\). Thus \(\Phi_h(f_h)=h\) and \(QB=I\) because \(b_j h_j=h_j^{1/6}\).

The induced bounded maps \(\bar B:\ell_\infty/c_0\to X/Y\) and \(\bar Q:X/Y\to\ell_\infty/c_0\) satisfy \(\bar Q\bar B=I\). The projection is \(\bar B\bar Q\). More quantitatively,
\[
 \operatorname{dist}_X(Bc,Y)\asymp\limsup_j |c_j|.
\]
For the upper bound discard a finite prefix, and for the lower bound apply \(Q\) to the difference from any element of \(Y\). In particular \(X/Y\) is nonseparable. The projection \(BQ\) also gives a complemented copy of \(\ell_\infty\) in \(X\) and, upon restriction, of \(c_0\) in \(Y\).

## Further consequences and wording cautions

There is an exact weighted criterion on these representatives,
\[
 Bc\in Z\quad\Longleftrightarrow\quad
 \sup_j h_j^{1/6}|c_j|<\infty,\qquad
 \|Bc\|_Z\asymp\sup_j h_j^{1/6}|c_j|.
\]
The lower estimate follows from \(QB=I\) and the operator bound on \(Q\). For the upper estimate use the same diagonal and cross proof at \(p=\infty\). On each diagonal the elementary per-level bound for \(f_h\) is \(O(h)\), so \(b_j h_j=h_j^{1/6}\) is exactly the required weight. Off-diagonal costs are summable just as before. In particular \(c_j=h_j^{-1/12}\) gives an element of \(Y\setminus Z\), so \(Z\) is not closed in \(X\).

If one invokes the classical noncomplementability of \(c_0\) in \(\ell_\infty\) (Phillips), then \(Y\) is uncomplemented in \(X\). A projection onto \(Y\) would give a projection \(QPB\) from \(\ell_\infty\) onto \(c_0\). For the same reason, the representative statement is an **existence** assertion for each coset. A bounded linear lift of \(\bar B\) from \(\ell_\infty/c_0\) into \(X\) would give a bounded section of \(\ell_\infty\to\ell_\infty/c_0\) after applying \(Q\). The map \(B\) is linear on \(\ell_\infty\), and its induced map into the quotient is linear on \(\ell_\infty/c_0\). No choice of representatives linear and bounded on that quotient is needed or justified.

For completeness the noncomplementability input has an elementary proof here. If \(R:\ell_\infty\to c_0\) were a bounded projection, define \(\nu_n(x)=(Rx)_n-x_n\). Every \(\nu_n\) vanishes on finitely supported sequences. Choose an uncountable family of infinite subsets of \(\mathbb N\) with pairwise finite intersections by coding all finite binary strings as natural numbers and taking, for each infinite path, its set of prefixes. For each fixed \(n\) and any finite subfamily, remove the finitely many common points to make the sets disjoint. The numbers \(\nu_n(1_A)\) are unchanged. Taking signs or complex phases gives \(\sum_A|\nu_n(1_A)|\le\|\nu_n\|\) on the finite subfamily. Hence at most countably many members have nonzero values. Avoiding their union over all \(n\) gives one infinite \(A\) with \(R1_A=1_A\), a contradiction. This supplies the obstruction without a separate theorem on finitely additive measures.
