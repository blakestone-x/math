# The exact compact-operator endpoint

26 December 2026. All spaces are real Banach spaces and quotients carry the actual quotient norm. A subquotient of \(C(K)\) means \(Q=E/N\) with \(N\subset E\subset C(K)\) closed. A factorization through a subspace allows any closed \(Z\subset Q\). For a norm-one operator, exactness of the product of the factor norms is equivalent to a factorization \(A=VU\) with both maps contractive.

**Theorem.** The least ordinal \(\alpha\) for which there exists one fixed quotient of \(C[0,\alpha]\) through whose subspaces all real compact operators admit exact factorization is \(\omega^2\). The lower bound holds for any single fixed subquotient, even if one requires factorization only of compact operators on separable reflexive spaces. In particular no quotient of \(c_0\) works. Yet for each \(\eta>0\) every compact operator factors through a subspace of \(c_0\) with product at most \((1+\eta)\|A\|\). One fixed quotient of \(c_0\) gives exact factorization for every finite-rank operator and, more generally, for any prescribed class of compact operators with countably bounded covering-number profiles of their normalized adjoint balls.

## The obstruction in a quotient of \(c_0\)

Let \(Q_0=c_0(J)/M\), \(J\) countable discrete, \(D=M^\perp\subset\ell_1(J)\). The weak-star topology on \(B_D\) agrees with coordinatewise convergence there. For \(z\in S_{Q_0}\) write
\[
 F_z=\{d\in B_D:d(z)=1\}.
\]
These faces are captured *whole* by a countable collection of norm compact sets. In fact take a countable \(1/2\)-net \(z_n\) in the sphere and the closures of the unions of \(F_z\) for \(\|z-z_n\|\le1/2\).

To prove relative compactness at a fixed \(n\), take \(d_j\in F_{v_j}\), \(\|v_j-z_n\|\le1/2\), and pass to a coordinatewise convergent subsequence with limit \(d\in B_D\). On \(\ell_1\), coordinatewise convergence implies
\[
       \lim_j\|d_j-d\|_1=1-\|d\|_1=:l.
\]
Indeed the summands of \(\|d_j\|_1-\|d_j-d\|_1\) converge to \(|d(i)|\) and are bounded in absolute value by \(|d(i)|\). But
\[
       l\le(d_j-d)(v_j)
          \le(d_j-d)(z_n)+\tfrac12\|d_j-d\|_1 .
\]
The first term at right tends to zero. Thus \(l=0\), proving the assertion. If the sphere is empty the face assertion is vacuous.

Now let \(K_n\) be these norm compact sets. Choose \(\varepsilon_n=2^{-n}\) for \(n\ge1\) and finite integers \(m_n\) strictly greater than the largest cardinality of an \(\varepsilon_n\)-separated subset of \(K_n\). On the Hilbert sum \(H=\bigoplus_2 \mathbb R^{m_n}\), let \(T\) be the diagonal compact contraction \(\varepsilon_n I\) on each block. The operator
\[
 A:\mathbb R\oplus_1 H\longrightarrow \mathbb R\oplus_1 H,\qquad
                   (t,v)\mapsto(t,Tv)
\]
is compact of norm one. If \(A=VU\) factors exactly through a subspace of \(Q_0\), then \(z=U(1,0)\in S_{Q_0}\). For every \(h\in B_H\), the functional \((1,h)V\) on that subspace has norm at most one and value one at \(z\). Extend it by Hahn–Banach to some \(d_h\in F_z\). Hence \(U^*d_h=(1,T^*h)\). Choose a single \(n\) capturing \(F_z\) and take the \(m_n\) distinct coordinate unit vectors of its block as \(h\). Their images are mutually \(\sqrt{2}\varepsilon_n\) apart, so the lifts in \(K_n\) are at least that far apart. This contradicts the definition of \(m_n\).

## Finite derived sets, including all ordinals below \(\omega^2\)

Suppose \(K\) is compact countable Hausdorff with exactly \(d<\infty\) nonisolated points \(K'\). Put \(J=K\setminus K'\). Functions vanishing on \(K'\) identify with \(c_0(J)\) by restriction. Indeed each superlevel set away from zero is compact and discrete, hence finite, and conversely extension by zero of a null function is continuous.

Fix any \(Q=E/N\) as above and write \(\pi:E\to Q\) for the quotient. Put \(E_0=E\cap c_0(J)\), \(N_0=N\cap c_0(J)\) and apply the countably compact face estimate to \(Q_0=c_0(J)/N_0\). Here and below the estimate means a countable list of *norm compact* sets. If \(Q_0=0\) one may use the list of singleton zero sets. Choose \(H,T\) for the corresponding \(K_n\) as before, but take the head of the compact operator to be the identity on \(F=\mathbb R^{d+1}\) with Euclidean norm,
\[
                 A=I_F\oplus_1 T.
\]
If it factors exactly, let \(U:F\oplus_1 H\to Q\) denote the first contraction, composed with inclusion. The map \(u\mapsto U(u,0)\) is an isometry on \(F\).

There exists \(u\in S_F\) with \(q=U(u,0)=\pi e\) for an \(e\in E_0\) whose class \(z=e+N_0\) in \(Q_0\) has norm one. Here is the proof. For each \(\delta>0\) there is a continuous odd lift \(f_\delta:S_F\to E\) of \(U(\cdot,0)\) of norm at most \(1+\delta\). Indeed pick a bounded linear lift \(B:F\to E\) using arbitrary preimages of basis vectors. At each \(v\) choose a lift \(e_v\) of norm less than \(1+\delta\), then use \(e_v+B(u-v)\) as a continuous local lift, with the same bound on a neighborhood. Take a finite partition of unity and replace the resulting lift \(f\) by \((f(u)-f(-u))/2\). Evaluating the odd lift at all \(d\) nonisolated points gives an odd map \(S^d\to\mathbb R^d\), hence a zero by Borsuk–Ulam. For \(d=0\) the conclusion is automatic and for \(d=1\) continuity and oddness suffice.

Let \(\delta\downarrow0\) and pass to a convergent subsequence of these zero directions \(u_\delta\to u\). The space \(\pi E_0\) is closed in \(Q\), since \(E_0+N\) is closed as the preimage under restriction to \(K'\) of the finite-dimensional image of \(N\). Thus the natural bounded bijection \(E_0/N_0\to\pi E_0\) has bounded inverse. Consequently the classes of the lifts in \(E_0/N_0\subset Q_0\) converge to a class \(z=e+N_0\) of norm at most one with \(\pi e=q\). Contractivity of the natural map to \(Q\) gives norm exactly one. If \(Q_0=0\) we already have the contradiction.

Take \(u^*\in S_{F^*}\) norming \(u\). For \(h\in B_H\) extend \((u^*,h)V\) from the intermediate subspace to \(Q\) as \(d_h\) of norm one. Extend \(d_h\pi\) to a functional \(\mu_h\) on \(C(K)\) of norm one. Identify it with a member of \(\ell_1(K)\). Its restriction to \(J\) annihilates \(N_0\) and has value one on \(z\). It therefore has norm one, so \(\mu_h\) has no mass on \(K'\), and all \(\mu_h|_J\) lie in \(F_z\) for that *one* \(z\). Moreover
\[
   \|\mu_h|_J-\mu_g|_J\|_1
   =\|\mu_h-\mu_g\|
   \ge \|d_h-d_g\|\ge\|U^*(d_h-d_g)\|\ge\|T^*(h-g)\|.
\]
The same packing contradiction proves impossibility. Each ordinal interval \([0,\alpha]\) for \(\alpha<\omega^2\) has a finite derived set. The same obstructions hold simultaneously for any countable collection of fixed subquotients with a common finite bound on \(d\), by combining their compact lists before choosing \(T\) and the head.

## Positive construction on \([0,\omega^2]\)

Use all norm-one compact real operators \(A:X\to Y\). Their adjoint images \(P=A^*B_{Y^*}\) are norm compact, by Schauder's theorem and weak-star closedness. Let
\[
   \tau_j=2^{-j^2-2j},\quad j\ge0,\qquad
   w_j=\tau_{j-1}-\tau_j,\quad c(j)=1-\tau_j,\quad j\ge1 .
\]
Thus \(\tau_0=1\), the weights sum to one, \(\tau_{j+1}/\tau_j\le 1/8\), and these ratios tend to zero. The rapid decay allows each scalar decision to depend on only **one** further row.

For each \(j\ge1\) take a finite norm \(\tau_j\)-net of \(P\) in \(P\) with positive integer labels. Denote the assigned vectors by \(b_j(d)\). Each \(y\in P\) supplies a history \(d(1),d(2),\dots\) by choosing one such label at every scale for \(y\). Let \(p_j\) be the finite set of all resulting length-\(j\) strings, over all \(y\). The code \(p=(p_j)\) satisfies exact consistency under restriction. Use the fixed set \(I\) of all pairs \((q,z)\) of any consistent sequence of nonempty finite lists of positive integer strings and any infinite string with \(z|_j\in q_j\) for all \(j\). Put \(k=k(p,q)\in\{0,1,\dots,\infty\}\) for the common prefix length of the *lists*. Whenever \(n\le k\), the labels through row \(n\) belong to one history of \(A\). Thus for \(i\le n\le k\),
\[
                 \|b_i(z_i)-b_n(z_n)\|\le \tau_i+\tau_n.
\]
Define \(a=Lx(q,z)\) to be zero for \(k=0\), \(c(k)b_k(z_k)(x)\) for \(0<k<\infty\), and the limit of \(b_n(z_n)(x)\) for infinite \(k\). This gives a linear \(L:X\to\ell_\infty(I)\) with \(\|Lx\|=\|Ax\|\), since every actual history is realized at \(q=p\).

For fixed \(\|x\|<1\) take
\[
       u_j=c(j+1)b_{j+1}(z_{j+1})(x)\quad(j<k),
       \qquad u_k=a\quad(0<k<\infty).
\]
Then \(|u_j-a|\le3\tau_{j+1}\) for \(j<k\), by the preceding comparison and the difference of the multipliers. Define
\[
   g_j=\mathrm{clip}_{[-1,1]}
       \left(\frac{u_j-\sum_{i<j}w_i g_i}{w_j}\right)
       \quad(1\le j\le k),\qquad g_j=0\quad(j>k).
\]
For \(r_j=a-\sum_{i\le j}w_i g_i\) and \(r_0=a\), the clipping inequality gives
\[
 |r_j|\le\max\{(|r_{j-1}|-w_j)_+,\,|u_j-a|\}\quad (j\le k).
\]
For finite positive \(k\), initially \(|a|\le1-\tau_k\). Inductively \(|r_j|\le\tau_j-\tau_k\) for \(j<k\), since \(3\tau_{j+1}\le \tau_j-\tau_k\). Hence \(|r_{k-1}|\le w_k\) and the exact decision at \(k\) yields \(r_k=0\). Infinite \(k\) gives \(|r_j|\le\tau_j\), proving exact recovery as well.

For uniform vanishing, the stronger bound
\[
 |r_j|\le\max\{(\|x\|-1+\tau_j)_+,\,3\tau_{j+1}\}
\]
holds for all \(j\ge1\). This is immediate at \(j=1\) and propagates because \(3\tau_j\le w_j\). A finite stop yields zero from the stop onward. For \(j\) sufficiently large, therefore,
\[
        |g_j|\le\frac{3\tau_j+3\tau_{j+1}}{\tau_{j-1}-\tau_j}
                       \longrightarrow0
\]
uniformly over \(I\).

For each \(j\) and each feasible pair of prefixes \((q|_j,z|_j)\), take a distinct component formed by one root and one isolated child for each possible pair of next prefixes \((q|_{j+1},z|_{j+1})\) extending them. Give the root the topology of the point at infinity of its children. These are countable compact components. Take the one-point compactification of their countable disjoint sum. Include countably many dummy convergent sequences of zero values if necessary to ensure that the second Cantor–Bendixson derivative consists of the single final point. The compactum is homeomorphic to \([0,\omega^2]\). It is independent of \(A\).

Assign to the child indexed by \((q|_{j+1},z|_{j+1})\) the value \(g_j\). The decision only uses those prefixes, since longer common lengths already use the ordinary next-row rule at every \(i\le j\). Give the root the value computed by stopping at \(j\) if \(q|_j=p|_j\), and zero otherwise. If the root does not match, all children have zero value. If the root matches, all children with \(q_{j+1}\ne p_{j+1}\) have the root value, while the exceptions have their new string in the finite list \(p_{j+1}\). This proves component continuity. Only finitely many roots per \(j\) match, and the same uniform vanishing estimate holds at roots by the finite-stop proof. Thus the rows define a lift \(\Phi_p(x)\in B_{C(K)}\) with value zero at the compactification point.

Let \(k_j(q,z)\) denote its specified child in component \(j\). The fixed contraction \(Rf(q,z)=\sum_j w_j f(k_j(q,z))\) has \(R\Phi_p(x)=Lx\) on the open unit ball. The induced injection of \(C(K)/\ker R\) into \(\ell_\infty(I)\) is contractive. Taking preimages of \(Lx\) gives the first linear factor \(U\), with \(\|Ax\|=\|Lx\|\le\|Ux\|\le\|x\|\) by scaling the open-ball lifts. The second contraction \(Ux\mapsto Ax\) extends to \(\overline{U(X)}\). This proves the positive assertion after rescaling and treating zero separately.

## Positive variants on \(c_0\)

For norm products arbitrarily close to one, a fixed compact \(P\subset B_{X^*}\) admits a representation by a null sequence with arbitrarily small excess. Let \(\eta>0\), and choose radii \(\rho_n>0\) tending to zero so rapidly that \(\sum_n n(\rho_n+\rho_{n+1})<\eta\). At each scale choose finite \(\rho_n\)-nets in \(P\), with representatives \(b_n(y)\). Use the finitely many \(b_1(y)\) and the finite families \((b_{n+1}(y)-b_n(y))/(n(\rho_n+\rho_{n+1}))\), one family per \(n\). Their norms are bounded by one and tend to zero beyond the first family. Their evaluations define a contraction \(U:X\to c_0\). Telescoping gives \(\|Ax\|\le(1+\eta)\|Ux\|\), and hence the required factorization. This argument does not concern approximation of operators by finite-rank operators.

For exactness in a class with a countable list of covering-number envelopes, assign to a normalized operator a tag \(d\) such that its adjoint ball has \(\tau_j\)-nets of size at most \(M_d(j)\) for all \(j\). Include \(d\) in the first digit and allow only labels \(1,\dots,M_d(j)\) at row \(j\). For fixed tag and fixed \(j\) the possible prefix pairs through \(j+1\) are now finite. In the positive argument discard the roots and use just the discrete child coordinates. For each operator only coordinates with its tag can have nonzero values, so each open-ball lift is in \(c_0\). The averaging kernel works without change. Finite rank is included since an adjoint image of rank at most \(d\) has radius-\(\tau_j\) nets of size at most \((1+2/\tau_j)^d\) by the usual disjoint-ball volume estimate in its span.

For any normalized class stable under adjoining an identity scalar summand by the \(\ell_1\) sum, this countable entropy-envelope condition is also necessary for the exact \(c_0\)-quotient conclusion. Indeed apply the face argument to \(I_{\mathbb R}\oplus_1 A\). The tail projection of \(U^*F_z\) contains \(P\), so every \(\tau_j\)-separated subset of \(P\) has cardinality bounded by the \(\tau_j\)-packing number of a single \(K_n\), simultaneously at all \(j\). A maximal separated set gives the net. This explains the distinction between finite rank and arbitrary compactness.
