# No finite uniform stabilization level for Schatten Schur multipliers of a single fixed size

Blake Stone — January 2, 2027.

## Abstract

For every \(1<p<\infty\), \(p\ne2\), no finite amplification level suffices uniformly to compute the completely bounded norm of Schur multipliers of order 10 on Schatten \(p\)-classes. Indeed, one explicit one-parameter family of complex symmetric order-10 symbols, and separately a real symmetric order-16 family, has the following property: for each fixed level \(m\), all sufficiently small positive parameters have norm strictly below their supremum over levels. The threshold may depend on \(m,p\). Thus strict increases between consecutive amplification levels occur at arbitrarily large levels even with the symbol size fixed. This answers Questions 9.2 and 9.3 of Arhancet–González-Pérez (December 2026) negatively and affirmatively, respectively, in stronger fixed-size form. The individual-attainment question 9.1 remains open here.

The proof combines their established norming-matrix theorem for complex Hadamard multipliers with a marginal-dependent first-order perturbation. An elementary weighted consistency penalty forces any maximal first-order score to represent five selfadjoint unitaries whose sum is \(\sqrt5\) times the identity. Integer traces prohibit this in finite dimensions. An explicit iteration of the classical projection-sum transformations of Kruglyak–Rabanovich–Samoilenko produces finite tuples approaching the score arbitrarily closely. Unlike a dimension obstruction coming from a single finite Clifford representation, this obstruction has no largest finite dimension. We establish the sharp order of the first-order deficit: \(m^{-4}\). The conclusion about positive perturbation parameters uses only fixed-level differentiability and asserts no uniform remainder or explicit approximation rate for the completely bounded norm at positive parameters.

## 1. Exact questions and theorem

For an \(n\)-by-\(n\) complex matrix \(A=(A_{ij})\) let
\[
 \nu_{p,m}(A)=\|M_A\otimes I_m\|_{S^p_{nm}\to S^p_{nm}},\qquad
 (M_A\otimes I_m)(X)_{ij}=A_{ij}X_{ij},
 \qquad \nu_{p,\infty}(A)=\sup_{m\ge1}\nu_{p,m}(A).
 \tag{1}
\]
The Schatten norm uses the unnormalized trace. Blocks \(X_{ij}\) are \(m\)-by-\(m\), and \(I_m\) denotes the identity map on those matrices in (1). Zero padding shows that the sequence in \(m\) is nondecreasing. The supremum is finite for each fixed finite symbol because a Schur multiplier is a finite sum of coordinate multiplications by left and right orthogonal projections, each of norm at most one uniformly in \(m\). It is the completely bounded norm in the standard operator-space structure, as recalled in [AG, Lemma 3.1].

The direct question source [AG] is the actual paper by Cédric Arhancet and Adrián M. González-Pérez, *Large amplification levels for Schur multipliers and Clifford dimension obstructions*, Hexagon 2612.00960v3, December 9, 2026, printed pp. 24–25, Questions 9.1–9.5. Question 9.2 asks whether, for fixed \(n,p\), a finite \(N(n,p)\) satisfies \(\nu_{p,N(n,p)}(A)=\nu_{p,\infty}(A)\) for every complex symbol of size \(n\). Question 9.3 asks whether strict consecutive increases can occur on a scale larger than the established exponential-in-square-root-of-size obstruction. That paper's Theorem 1.1 gives fixed finite-symbol examples with a strict increase at size-dependent levels (no polynomial universal exact bound), not absence of every finite bound at a fixed size. Their discussion in Question 9.2 explicitly proposes a more general marginal/POVM first-order route, referring to their companion manuscript [AG-n], and states that its sufficient condition was not known to occur. We show that condition by an explicit binary construction, and calculate the complete first-order obstruction below. This is also a partial answer to the two distinct clauses of the NLA catalogue MI-48 (fixed-size uniform attainment vs individual attainment).

Set \(r=5\), \(s=\sqrt5\), and \(\eta=1/10\). Let \(k=5\) or \(k=8\), and let \(H=(h_{ab})_{a,b=1}^k\) be a complex Hadamard matrix, meaning \(|h_{ab}|=1\) and \(H^*H=kI\). For \(k=5\), take the ordinary Fourier matrix \(h_{ab}=\exp(2\pi i(a-1)(b-1)/5)\). For \(k=8\), take the real symmetric Walsh matrix \(H= \begin{bmatrix}1&1\\1&-1\end{bmatrix}^{\otimes3}\). Index the order-\(2k\) symbol by \((a,x),(b,y)\), where \(1\le a,b\le k\) and \(x,y\in\{-1,+1\}\). Define a real symmetric coefficient array \(D\) by
\[
 D_{(a,x),(b,y)}=
 \begin{cases}
  (\mathbf1_{a=b}-\eta)xy +\dfrac{\eta s}{5}(x+y)-\dfrac{\eta s^2}{25},
       &a,b\le5,\\
 0,&\text{otherwise}.
 \end{cases}                                                     \tag{2}
\]
Define the explicit symbols
\[
 A_k(t)_{(a,x),(b,y)}=h_{ab}\big(1+tD_{(a,x),(b,y)}\big).
 \tag{3}
\]
Here \(t\) is real and positive, tending to zero. The symbol \(A_5(t)\) is complex symmetric of order 10; \(A_8(t)\) is real symmetric of order 16.

**Theorem 1.** For every \(1<p<\infty,\ p\ne2\), and every integer \(m\ge1\), there exist an integer \(M>m\) and \(t_m>0\) such that
\[
              \nu_{p,m}(A_k(t))<\nu_{p,M}(A_k(t))
                     \le\nu_{p,\infty}(A_k(t))
        \qquad(0<t<t_m).                                         \tag{4}
\]
Both choices of \(k\) have this property. In particular no finite \(N(10,p)\), even restricted to complex symmetric symbols, and no finite \(N(16,p)\), even restricted to real symmetric symbols, can exist. For every prescribed lower bound on the level there is a symbol of either fixed order and a level above that bound at which the norm strictly increases from its preceding level. This answers [AG] Questions 9.2 and 9.3 in the stated scopes.

For every finite \(m\), the function \(f_{p,m,k}(t)=\log\nu_{p,m}(A_k(t))\) has a right derivative at zero, and there are constants \(0<c_p\le C_p<\infty\) (they may also depend on the fixed choice \(k\)) such that
\[
  c_p m^{-4}\ \le\ \frac5{k^2}- f_{p,m,k}'(0+)
                \ \le\ C_p m^{-4},\qquad m\ge1.                  \tag{5}
\]
These are bounds on a first-order deficit, not a uniform-in-level estimate for the positive-parameter norms. We do not conclude there exists one fixed \(t>0\) for which no finite level attains the supremum.

## 2. Weighted binary marginal extension of the Hadamard derivative formula

We give the exact extension of the derivative calculation of [AG, Lemma 6.2 and Proposition 6.3] needed here, rather than assume their displayed zero-marginal subclass covers (2). Work first with \(p>2\). By their Lemma 4.1, multiplication by a complex Hadamard \(H\) on the \(k\)-by-\(k\) blocks of common size \(h=2m\) has norm \(k^{1/2-1/p}\), and all nonzero norming matrices are of the form
\[
     X_{ab}=k^{-1/2}\overline{h_{ab}}\,V_a S Z_b^*,
 \qquad 1\le d\le2m,\quad S\in M_d(\mathbb C),\ S>0,\quad
       V_a,Z_b:\mathbb C^d\longrightarrow\mathbb C^{2m}
       \ \text{isometries}.                                     \tag{6}
\]
Their norm formula is
\[
         \|X\|_p^p=k\operatorname{Tr}S^p,\qquad
         \|Y\|_p^p=k^{p/2}\operatorname{Tr}S^p,\quad
         Y_{ab}=h_{ab}X_{ab}=k^{-1/2}V_a S Z_b^*.                 \tag{7}
\]
The bar in (6) is essential to this last cancellation. For reference, we include the norming argument using just the strict convexity of \(S^{p/2}\) and pinching. Write \(X_b\) for the block columns, \(C_b=X_bX_b^*\ge0\), \(U_b=\bigoplus_a h_{ab} I_h\), \(q=p/2>1\). Then
\[
 \|Y\|_p^2=\left\|\sum_b U_b C_b U_b^*\right\|_q
 \le\sum_b\|C_b\|_q\le
 k^{1-1/q}\big(\sum_b\|C_b\|_q^q\big)^{1/q}
 \le k^{1-1/q}\left\|\sum_bC_b\right\|_q.
\]
For the last inequality, the Gram matrix of the concatenated square roots \(C_b^{1/2}\) pins down to the direct sum of the \(C_b\). Pinching is an average of block root-of-unity unitary conjugations. Strict convexity of \(S^q\) gives equality in that inequality exactly when the offdiagonal blocks of the Gram matrix vanish, equivalently \(C_bC_c=0\) for \(b\ne c\). An ordinary scalar Hadamard corner \(\bar H\) attains the norm ratio (its image is the all-ones matrix). For any nonzero norming \(X\), equality in the triangle inequality and scalar Hölder implies all \(U_b C_b U_b^*\) equal one nonzero positive \(C=V S^2 V^*\), with \(V\) an isometry and \(S>0\) on its support. The ranges of \(U_b^*V\) are pairwise orthogonal. Writing \(V\)'s row blocks as \(\tilde V_a\), the equations \(V^*U_bU_1^*V=\delta_{b1}I\) imply \(\tilde V_a^*\tilde V_a=I/k\): the linear system in these matrices is invertible by Hadamard column orthogonality, and these values solve it. Thus \(V_a=\sqrt k\,\tilde V_a\) are isometries. Factoring each \(X_bX_b^*=U_b^*V S^2V^*U_b\) gives \(X_b=U_b^*V S Z_b^*\) with \(Z_b\) an isometry. This is (6), including arbitrary rank \(d\le h\). Conversely (6) gives pairwise orthogonal column ranges of \(X_b\), so singular values of \(X\) are those of \(S\) repeated \(k\) times, and \(Y\)'s nonzero singular values are \(\sqrt k\) times those of \(S\). This proves (7) and both directions of the equality case.

Now split \(V_a,Z_b\) into two \(m\)-row blocks \(V_{a,x},Z_{b,y}\). Put
\[
 E_{a,x}=V_{a,x}^*V_{a,x},\quad F_{b,y}=Z_{b,y}^*Z_{b,y},
 \quad P_a=E_{a,+}-E_{a,-},\quad Q_b=F_{b,+}-F_{b,-}.
\]
Since \(\sum_x E_{a,x}=\sum_y F_{b,y}=I_d\), these \(P_a,Q_b\) are selfadjoint contractions. The precise rank constraints are
\[
         \operatorname{rank}(I\pm P_a)\le m,\qquad
         \operatorname{rank}(I\pm Q_b)\le m.                      \tag{8}
\]
Conversely for any such selfadjoint contractions in dimension \(1\le d\le2m\), \((I\pm P_a)/2\) and \((I\pm Q_b)/2\) are positive of ranks at most \(m\); factor them as \(m\)-row Gram matrices, stack the two row blocks, and thereby construct all required isometries. Every positive definite \(T\in M_d\) normalized by \(\operatorname{Tr}T^p=1\) is permitted by taking \(S=k^{-1/p}T\) in (6), so the corresponding \(X\) has unit norm.

Write
\[
              \langle U,V\rangle_T=\operatorname{Re}
                            \operatorname{Tr}(T^{p-1}U T V)
 \tag{9}
\]
for selfadjoint matrices. This is the exact real inner product of [AG, Lemma 5.1]. In particular \(\langle I,I\rangle_T=1\).

Let \(\tilde D_{a x,b y}\) be any real coefficient array and consider the corresponding symbol \(h_{ab}(1+t\tilde D_{a x,b y})\). For a nonzero norming \(X\) in (6), set \(Y=M_{A(0)}^{(m)}X\), \(\dot Y_{(a,x),(b,y)}=\tilde D_{a x,b y}Y_{(a,x),(b,y)}\). The standard norm derivative for \(p>2\) at nonzero \(Y\), including rank-deficient \(Y\), is
\[
 \left.\frac{d}{dt}\right|_{0}\log\|Y+t\dot Y\|_p
       =\frac{\operatorname{Re}\operatorname{Tr}
               ((Y|Y|^{p-2})^*\dot Y)}{\|Y\|_p^p}.
\]
This follows by differentiating the trace of the positive matrix \(((Y+t\dot Y)^*(Y+t\dot Y))^{p/2}\), since the scalar power has continuous derivative through zero. To evaluate it set \(V=k^{-1/2}[V_1^*,\ldots,V_k^*]^*\), \(Z=[Z_1^*,\ldots,Z_k^*]^*\), so \(V^*V=I,\ Z^*Z=kI,\ Y=VSZ^*\). Therefore
\[
    (Y|Y|^{p-2})_{(a,x),(b,y)}
          = k^{(p-3)/2}V_{a,x}S^{p-1}Z_{b,y}^* .
\]
The corresponding derivative numerator is
\[
 k^{(p-4)/2}\sum_{a,b,x,y}\tilde D_{a x,b y}
          \operatorname{Re}\operatorname{Tr}(S^{p-1} E_{a,x}S F_{b,y}).
\]
Divide by (7), and normalize \(T=S/(\operatorname{Tr}S^p)^{1/p}\). The derivative equals exactly
\[
                 \frac1{k^2}\sum_{a,b,x,y}\tilde D_{a x,b y}
                                      \langle E_{a,x},F_{b,y}\rangle_T .
 \tag{10}
\]
In particular a coefficient in \(xy\) gives \(\langle P_a,Q_b\rangle_T\), one in \(x\) gives \(\langle P_a,I\rangle_T\), one in \(y\) gives \(\langle I,Q_b\rangle_T\), and a constant coefficient gives one. These last three terms are the additional marginal extension of the established zero-marginal formula, with no change to the norming-matrix constraints.

For each fixed \(m,p\), the logarithmic norm right derivative at zero is the maximum of the derivatives (10) over all unit norming \(X\) at zero. Indeed the Schatten unit sphere is compact, and \((t,X)\mapsto\log\|M_{A(t)}^{(m)}X\|_p\) and its \(t\) derivative are continuous in a common neighborhood of zero on that sphere: \(A(0)\) has all entries nonzero, so its Schur map is invertible, and the gradient above is continuous even at singular matrices. Uniform first-order expansion on the sphere gives the lower derivative bound by holding a maximizing base normer fixed. For the upper bound take maximizers \(X_t\) for \(t>0\); every limit point as \(t\downarrow0\) is a base normer by continuity, and the base objective at each \(X_t\) is at most its maximum. This proves the upper right derivative bound and equality. This is precisely the finite-dimensional envelope argument in [AG, Lemma 6.1], applied to the additional coefficients. Crucially the maximum is attained for each fixed \(m\) on the original compact set of base normers, and the equality case (6) describes also all rank-deficient limit normers. No compactness of positive definite \(T\) with an artificial lower eigenvalue cutoff is assumed.

Apply (10) to (2). Sum the four terms separately, using \(\sum_x E_{a,x}=\sum_y F_{b,y}=I\), the only active indices \(a,b\le5\), and the coefficients in (2). We obtain
\[
 f_{p,m,k}'(0+)=\frac1{k^2}\max L_T(P,Q),
 \quad
 L_T(P,Q)=\sum_{a=1}^5\langle P_a,Q_a\rangle_T
   -\eta\left\langle \sum_{a=1}^5P_a-sI,\ \sum_{b=1}^5Q_b-sI\right\rangle_T .
 \tag{11}
\]
The exact feasible set has \(1\le d\le2m,\ T>0,\operatorname{Tr}T^p=1,\ P_a,Q_b\) selfadjoint contractions satisfying (8), including dummy indices when \(k=8\). The maximum is attained in the sense just proved. Conversely every feasible tuple produces the norming matrix (6). Formula (11) is also valid when the maximizing matrix has deficient rank, represented by a smaller \(d\).

## 3. Irrational scalar sum forces strict finite-level deficit

We recall the elementary inequality behind [AG, Lemma 5.1] so that all equality requirements are explicit. In an eigenbasis of \(T=\operatorname{diag}(t_1,\ldots,t_d)>0\), for selfadjoint \(U\),
\[
 \|U\|_T^2
  =\tfrac12\sum_{i,j}(t_i^{p-1}t_j+t_j^{p-1}t_i)|U_{ij}|^2
  \le \operatorname{Tr}(T^p U^2).
 \tag{12}
\]
The difference is
\(\tfrac12\sum_{i,j}(t_i-t_j)(t_i^{p-1}-t_j^{p-1})|U_{ij}|^2\ge0\).
The weights in the first sum are strictly positive, proving that (9) is a positive definite real Hilbert inner product (symmetry follows by adjoints and cyclicity). If \(U\) is a selfadjoint contraction, \(U^2\le I\), hence \(\|U\|_T\le1\). Equality forces \(U^2=I\) by positive definiteness of \(T^p\) in the trace, and the scalar gap expression forces \(U\) to commute with \(T\), since for \(t_i\ne t_j\) its corresponding coefficient is positive. Conversely those two identities give equality.

Define \(e_a=1-\langle P_a,Q_a\rangle_T\ge0\) by Cauchy–Schwarz and (12). Then
\[
 \|P_a-Q_a\|_T^2\le2e_a,\qquad
 1-\|P_a\|_T^2\le2e_a,\qquad
 1-\|Q_a\|_T^2\le2e_a.
 \tag{13}
\]
For the latter two, \(1-\|P_a\|_T\le1-\langle P_a,Q_a\rangle_T\), and the factor \(1+\|P_a\|_T\le2\); the same reasoning applies to \(Q_a\).

Put \(U=\sum P_a-sI,\ V=\sum Q_a-sI\). The exact polarization identity
\(-\langle U,V\rangle_T=-\tfrac12(\|U\|_T^2+\|V\|_T^2)+\tfrac12\|U-V\|_T^2\)
together with \(\|U-V\|_T^2\le5\sum_a\|P_a-Q_a\|_T^2\le10\sum_a e_a\) gives
\[
    5-L_T(P,Q)\ \ge\
       (1-5\eta)\sum_a e_a+\tfrac{\eta}{2}
                            (\|U\|_T^2+\|V\|_T^2).
 \tag{14}
\]
Here \(1-5\eta=1/2>0\). Thus \(L_T\le5\). If equality holds, every \(e_a=0\) and both weighted norms of \(U,V\) vanish. By (12)–(13), \(P_a=Q_a\) are selfadjoint unitaries (and commute with \(T\)); positive definiteness gives
\[
                        \sum_{a=1}^5P_a=\sqrt5\,I_d.
 \tag{15}
\]
Each selfadjoint complex unitary in finite dimension has eigenvalues only \(+1,-1\), so its ordinary trace is an integer. Taking the ordinary trace in (15) gives an integer equal to \(\sqrt5\,d\), impossible for the positive integer \(d\). No assumption about traces of the weights \(T\) beyond normalization has been used in this obstruction. In particular it is not overcome by nonmaximally entangled or nontracial auxiliary data.

Because the maximum in (11) is attained at every fixed \(m\), and every such tuple has finite positive support dimension, it follows that
\[
                         f_{p,m,k}'(0+)<5/k^2
                        \quad\text{for every finite }m.           \tag{16}
\]
The use of the original compact norming set is important: a pointwise strict inequality on the abstract positive definite \(T\) parameter set would not alone justify strictness of the supremum. The finite support continuity in §2 eliminates that gap.

## 4. Finite projection tuples with scores tending to the upper bound

We use the classical scalar-sum-of-projections mechanism of Kruglyak–Rabanovich–Samoilenko [KRS], supplying its explicit elementary iterative special case. The fact that irrational scalar sums obstruct finite tracial realizations, and rational finite sequences approaching irrational scalar values, are central antecedents in the non-closure work of Dykema–Paulsen–Prakash [DPP] and Musat–Rørdam [MR]. We do not claim these projection-sum facts or the irrational finite-trace mechanism themselves as new; the new use is their insertion into the weighted Schur derivative optimization (11)–(14).

Suppose orthogonal projections \(R_1,\ldots,R_5\) on a finite-dimensional Hilbert space \(\mathcal H\) of dimension \(d>0\) satisfy \(\sum R_i=\lambda I\) with \(\lambda>1\). They need not have mutually orthogonal ranges. On \(\mathcal L=\bigoplus_{i=1}^5 \operatorname{Ran}R_i\), form the isometry
\[
             W:\mathcal H\to\mathcal L,\qquad
              Wz=\lambda^{-1/2}(R_iz)_{i=1}^5 .
\]
Its adjoint-square is \(W^*W=\lambda^{-1}\sum R_i=I\). The dimension of \(\mathcal L\) is \(\sum\operatorname{rank}R_i=\lambda d\), by traces. Let \(\mathcal K=(W\mathcal H)^\perp\) and \(P=I-WW^*\), the orthogonal projection onto \(\mathcal K\). Then \(\dim\mathcal K=(\lambda-1)d>0\). Let \(E_i\) be the coordinate projection in \(\mathcal L\). In its range, \(E_i WW^* E_i=\lambda^{-1} E_i\), because the ith component of \(W\) is the orthogonal projection onto \(\operatorname{Ran}R_i\) scaled by \(\lambda^{-1/2}\). Hence
\[
 E_i P E_i=(1-1/\lambda)E_i.
\]
The positive operator \(PE_iP|_{\mathcal K}\) therefore satisfies
\((PE_iP)^2|_{\mathcal K}=(1-1/\lambda)PE_iP|_{\mathcal K}\).
Thus \(Q_i=\lambda/(\lambda-1)\,PE_iP|_{\mathcal K}\) are orthogonal projections, including zero ranks if any occur, and their sum is \(\lambda/(\lambda-1)\,I_\mathcal K\). Taking their complements on \(\mathcal K\) yields five projections with scalar sum
\[
                  \lambda'\ =\ 5-\frac{\lambda}{\lambda-1}
                               =4-\frac1{\lambda-1}.             \tag{17}
\]
This is the complement plus range-orthocomplement transformation from the classical projection-sum theory, checked here directly.

Begin on the one-dimensional space with two identity and three zero projections, so \(d_0=1,\lambda_0=2\). Iterating the construction gives finite-dimensional tuples \(R_{i,j}\) with
\[
 d_{j+1}=(\lambda_j-1)d_j,\qquad
     \lambda_{j+1}=4-\frac1{\lambda_j-1},\qquad
        \sum_{i=1}^5 R_{i,j}=\lambda_j I_{d_j}.                    \tag{18}
\]
Every \(\lambda_j\) is rational. The map \(f(\lambda)=4-1/(\lambda-1)\) is increasing on \((1,\infty)\), and on \(2\le\lambda<\lambda_+=(5+\sqrt5)/2\) has \(f(\lambda)>\lambda\), as follows from
\(f(\lambda)-\lambda=-(\lambda^2-5\lambda+5)/(\lambda-1)>0\).
Since \(f(\lambda_+)=\lambda_+\), the sequence stays strictly below that root and increases to it (the other fixed point is \((5-\sqrt5)/2<2\)). In particular
\[
                            2\lambda_j-5\longrightarrow\sqrt5.
 \tag{19}
\]

Now for each \(j\) set \(P_i=Q_i=2R_{i,j}-I\) and \(T=d_j^{-1/p}I\) in dimension \(d_j\). They are selfadjoint unitaries and satisfy all rank constraints (8) provided \(m\ge d_j\); if \(k=8\), fill unused indices by the identity. The weighted inner product is the normalized real trace. Their exact score in (11) is
\[
                      L_T(P,Q)=5-\eta(2\lambda_j-5-s)^2.
 \tag{20}
\]
By (19) these scores tend to five, with no finite tuple realizing five. Therefore
\[
                \sup_{m\ge1} f_{p,m,k}'(0+)=5/k^2.
 \tag{21}
\]
Equations (16) and (21) are the first-order nonattainment mechanism. This uses only five binary observables and the linear marginal terms in (2). It lies outside the zero-marginal XOR perturbation subclass of [AG, equation (6.2)], whose vector-relaxation extreme-rank argument does give a finite uniform bound for first-order attainment.

## 5. Consequences for the positive parameters and dual exponents

At \(t=0\), all the \(f_{p,m,k}(0)=\log(k^{1/2-1/p})\) are identical. For prescribed finite \(m\), (16) and (21) yield some finite \(M\) with \(f_{p,M,k}'(0+)>f_{p,m,k}'(0+)\). Monotonicity implies \(M>m\). Right differentiability at those **two fixed levels** gives
\[
    f_{p,M,k}(t)-f_{p,m,k}(t)
      =(f_{p,M,k}'(0+)-f_{p,m,k}'(0+))\,t+o_{p,m,M}(t)
       >0
\]
for all sufficiently small positive \(t\). Exponentiating proves (4). There is no exchange of a derivative with an infinite-level supremum, nor a need for an infinite-dimensional norming matrix. The latter supremum merely bounds the norm at the chosen finite comparison level. A uniform exact \(N(2k,p)\) would contradict (4) at \(m=N(2k,p)\), so no such number exists.

For a positive parameter in this interval, if every consecutive level between \(m\) and \(M\) had equal norm, the endpoints would agree. Hence some \(j\) with \(m<j\le M\) satisfies \(\nu_{p,j}>\nu_{p,j-1}\). Since \(m\) was arbitrary, strict consecutive increases have no upper level bound at the one fixed size. If the formulation of [AG] Question 9.3 is read as requiring a growing sequence of symbol sizes, pad each such symbol by zero rows and columns to a size tending to infinity arbitrarily slowly relative to the chosen level. Zero padding preserves every amplification norm, because the associated map first compresses to the original corner (contractive), applies the original multiplier, and then embeds that corner (isometric); the reverse inequality is an immediate test on that corner. For example choose sizes \(n_j\ge2k\) tending to infinity with \(\sqrt{n_j}=o(\log j)\) along a sequence of strict increase levels \(j\to\infty\). Then the ratio in their question diverges. Thus the result is stronger than merely excluding polynomial or subexponential bounds.

For \(1<p<2\), let \(p'=p/(p-1)>2\). Schatten trace duality gives \(\nu_{p,m}(A)=\nu_{p',m}(\bar A)\) for every finite level \(m\); entrywise conjugation is an isometry on every Schatten norm and conjugates the two multiplier maps, so this equals \(\nu_{p',m}(A)\). Consequently all norm and derivative conclusions for the identical symbols hold for \(p\) as well, with \(p'\) in place of \(p\) in quantitative constants. For \(p=2\) every scalar multiplier is diagonal on the Hilbert–Schmidt coefficient space and all amplification levels have norm \(\max_{ij}|A_{ij}|\), so that excluded exponent behaves differently.

The real family can also be replaced, for each prescribed \(p,m\), by a real symmetric rational symbol of order 16 with the strict comparison to a finite \(M\) in (4): choose any positive parameter in the strict range and approximate the finitely many coefficients symmetrically by rationals. The two finite-level norms are continuous in the symbol, as follows from the finite sum of coordinate multiplication maps uniformly bounded by one. A sufficiently close approximation preserves their strict inequality. This is an existence consequence of the positive strict gap, not a claimed common rational parameter family for every \(m,p\).

## 6. Exact fourth-power first-order deficit

We prove (5), first for \(p>2\). The score deficit of any feasible tuple in (11) is \(\delta=5-L_T(P,Q)\ge0\). By (14) with \(\eta=1/10\),
\[
                   \sum_a e_a\le2\delta,\qquad
                   \|U\|_T^2\le20\delta.                         \tag{22}
\]
We quantify the finite-dimensional trace obstruction without imposing a spurious uniform lower bound on the eigenvalues of \(T\).

Write \(t_{\max}=\max_i t_i\ge d^{-1/p}\). On \([t_{\max}/2,t_{\max}]\), divide at all distinct eigenvalues of \(T\) in that interval (include both endpoints). There are at most \(d\) successive gaps, since the upper endpoint is an eigenvalue; choose one of maximal length, at least \(t_{\max}/(2d)\). Cut at its midpoint. The high spectral coordinate subspace \(H\) above the cut has dimension \(1\le b\le d\) and every high eigenvalue is at least \(t_{\max}/2\). If there is a low subspace, every high-low difference of eigenvalues is at least the selected gap length, including when the gap has the lower endpoint \(t_{\max}/2\); in that case the next low value can only be still smaller. A cut with no low subspace needs no leakage estimate. These assertions also hold with repeated eigenvalues because the cut lies strictly in an open gap of positive length.

First, for selfadjoint \(M\),
\[
                    \|M_{HH}\|_F^2
                     \le (2/t_{\max})^p\|M\|_T^2.
 \tag{23}
\]
This follows from the first sum in (12), since high-high weights are at least \((t_{\max}/2)^p\). For a selfadjoint contraction \(P_a\), let \(R_a=(P_a)_{HH}\). It is a selfadjoint contraction on \(H\) and
\[
 \operatorname{Tr}(I_H-R_a^2)
   =\operatorname{Tr}\big((I-P_a^2)_{HH}\big)+
                       \|(P_a)_{HL}\|_F^2.                       \tag{24}
\]
The first term is bounded by \((2/t_{\max})^p(1-\|P_a\|_T^2)\) using (12), because the diagonal entries of \(I-P_a^2\) are nonnegative. The leakage term is controlled by the exact gap in (12). For a cross pair \(x=t_i\ge t_{\max}/2,\ y=t_j\le x\), \(x-y\ge t_{\max}/(2d)\), and
\[
        (x-y)(x^{p-1}-y^{p-1})\ge (x-y)^2 x^{p-2}
                        \ge \frac{t_{\max}^{p}}{2^p d^2},
 \tag{25}
\]
where \(x^{p-1}-y^{p-1}\ge x^{p-2}(x-y)\) follows from \((y/x)^{p-1}\le y/x\), since \(p>2\). The symmetric sum in (12) counts both cross orientations with factor \(1/2\). Thus the leakage term in (24) is at most \(2^p d^2 t_{\max}^{-p}(1-\|P_a\|_T^2)\). Together with the first term, \(t_{\max}^{-p}\le d\), and (13),
\[
                  \operatorname{Tr}(I_H-R_a^2)
                      \le 2^{p+2}d^3 e_a .                       \tag{26}
\]
This remains valid if the low subspace is empty.

Round each \(R_a\) spectrally to a selfadjoint unitary \(S_a\) by assigning \(+1\) to its nonnegative eigenvalues and \(-1\) to its negative eigenvalues. For each scalar eigenvalue \(|x|\le1\), the rounding error in absolute value is \(1-|x|\le1-x^2\). Hence the **trace** error satisfies
\[
             |\operatorname{Tr}(S_a-R_a)|
                         \le\operatorname{Tr}(I_H-R_a^2).
\]
This linear rather than square-root estimate is decisive for the sharp power. Also (22)–(23) give
\[
      |\operatorname{Tr}U_{HH}|
      \le\sqrt b\|U_{HH}\|_F
      \le\sqrt{20\cdot2^p b d\,\delta}
      \le\sqrt{20\cdot2^p}\,d\sqrt\delta.
\]
Now \(A=\sum_a\operatorname{Tr}S_a\) is an integer with \(|A|\le5b\). Since \(s=\sqrt5\), \(A^2-5b^2\) is a nonzero integer, and therefore
\[
       |A-sb|\ge\frac1{(5+s)b}\ge\frac1{(5+s)d}.
\]
On the other hand the linear rounding estimate, (22), (26) and the preceding compression estimate give
\[
 \begin{aligned}
 |A-sb|
   &\le\sum_{a=1}^5|\operatorname{Tr}(S_a-R_a)|
                +|\operatorname{Tr}U_{HH}|\\
   &\le 2^{p+3}d^3\delta +\sqrt{20\cdot2^p}\,d\sqrt\delta .
 \end{aligned}                                                     \tag{27}
\]
Multiply by \(d\) and put \(z=d^2\sqrt\delta\ge0\); then
\[
      (5+\sqrt5)^{-1}
              \le 2^{p+3}z^2+\sqrt{20\cdot2^p}\,z.
\]
Its right side is strictly increasing from zero, so \(z\) is bounded below by the positive root of the displayed quadratic equal to the left constant, depending only on \(p\). Consequently \(\delta\ge c_p^\circ d^{-4}\). Since \(d\le2m\), division by \(k^2\) in (11) gives the lower estimate of (5), with an explicit positive constant. This trace-based quantitative argument sharpens the qualitative strictness from finite-level maximum attainment.

For the upper estimate use the projection iteration (18). Its dimension recursion is \(d_0=d_1=1\) and
\[
              d_{j+2}=3d_{j+1}-d_j,\qquad
              \lambda_j=1+d_{j+1}/d_j .
\]
Indeed \(\lambda_{j+1}-1=3-1/(\lambda_j-1)\), giving the first recursion upon multiplying by \(d_{j+1}\). Put \(a=(3+\sqrt5)/2>1\). Then \(d_j=c a^j+c' a^{-j}\) where
\(c=(1-a^{-1})/(a-a^{-1})>0,\ c'=1-c>0\).
It follows that
\[
          0<\lambda_+-\lambda_j
             =c'(a-a^{-1})a^{-j}/d_j\le C/d_j^2 .
\]
The inequality uses \(d_j\le a^j\), immediate from the positive coefficients summing to one. For any \(m\ge1\), choose the largest \(j\) with \(d_j\le m\). It exists because the dimensions grow unboundedly; \(d_{j+1}\le3d_j\) implies \(d_j>m/3\). The tuple (20) is feasible at level \(m\) and gives deficit at most \(4\eta C^2/d_j^4=O(m^{-4})\). Divide by \(k^2\) to complete (5). The dual-exponent reduction already proved transfers the bounds to \(1<p<2\).

These explicit estimates concern only the right derivatives at the common Hadamard base. A bound on uniform relative approximation accuracy in the positive-parameter multiplier itself would require a quantitative remainder or a different global norm argument; we do not claim a resolution of that separate question 9.5 by differentiation.

## 7. Sources, exact scope, and prior distinctions

[AG] Cédric Arhancet and Adrián M. González-Pérez, *Large amplification levels for Schur multipliers and Clifford dimension obstructions*, Hexagon 2612.00960v3, December 9, 2026, actual https://hexagonmath.org/pdf/2612.00960v3 ([v1] https://hexagonmath.org/pdf/2612.00960v1). Their Lemma 4.1 characterizes every Hadamard norming matrix including deficient rank, Lemma 5.1 gives exactly the weighted contraction norm, Lemma 6.1 gives the finite-dimensional envelope argument, and Lemma 6.2/Proposition 6.3 give the derivative for zero-marginal binary perturbations. Theorem 1.1 excludes a polynomial-in-symbol-size exact uniform stabilization bound via finite Clifford representations. Actual Questions 9.2–9.3, printed pp.24–25, are the targets here. Their Question 9.2 explicitly identifies a broader POVM/marginal sufficient condition as unknown to hold for any symbol family; the current mathematical solution proves precisely such a fixed-size obstruction. The auxiliary derivation in §2 is an explicit extension of their derivative formula, using their established norming result. We fully credit their framework and do not assert that theorem or inequality as new.

[AG-n] Same authors, *First-order growth and uniform attainment levels for Schur multipliers*, companion manuscript version v07, cited in [AG, printed p.24]. Exact-title/current-source searches located only their bibliographic reference, not an independently accessible copy. Their actual public paper explicitly states that whether its proposed sufficient condition occurs was unknown. No priority claim is made against inaccessible unpublished work.

[KRS] S. A. Kruglyak, V. I. Rabanovich and Yu. S. Samoilenko, *On sums of projections*, Functional Analysis and Its Applications 36 (2002), 182–195, DOI 10.4213/faa201, primary https://www.mathnet.ru/php/archive.phtml?jrnid=faa&option_lang=eng&paperid=201&wshow=paper . This gives the classical classification of scalar sums of projections and the transformation of these values. We independently show the particular direct-sum range complement recursion for completeness, not as a first projection-sum result.

[DPP] Ken Dykema, Vern I. Paulsen and Jitendra Prakash, *Non-closure of the set of quantum correlations via graphs*, arXiv:1709.05032, https://arxiv.org/abs/1709.05032 ; established nonclosure with five questions and two outcomes by the projection-sum mechanism. This supplies the historical conceptual antecedent; our proof does not require nonlocal-games machinery.

[MR] Magdalena Musat and Mikael Rørdam, *Non-closure of quantum correlation matrices and factorizable channels that require infinite dimensional ancilla* (with appendix by Narutaka Ozawa), arXiv:1806.10242, https://arxiv.org/abs/1806.10242 . Their exact scalar projection-sum/irrational-trace nonclosure and factorization obstruction is prior; no first nonclosure or finite-trace irrational obstruction claim. The additional weighted identity (14) and marginal perturbation (2) are the mechanism that transfers it to the fixed-size Schur problem here.

[HST] J. Huang, F. Sukochev and A. Tomskova, *Boundedness of a Schur multiplier on the Schatten p-class, 1<p\ne2<\infty, does not imply complete boundedness*, arXiv:2611.22111, https://arxiv.org/abs/2611.22111 ; [AG, Remark 8.11] explicitly identifies its equivalence with unbounded finite norm ratios, so we claim no first resolution of that different question 9.6 or NLA MI-49.

NLA MI-48: https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-inequalities-and-norms/MI-48/README.md , exact 30 December 2026 formulation of the fixed-size uniform and individual attainment questions. For individual finite attainment of each fixed symbol (Question 9.1) our perturbation intervals may shrink as the forbidden level grows; their intersection need not contain any positive parameter. Thus Theorem 1 does not resolve that question. Nor does it settle Question 9.5's uniform accuracy scale, despite (5). The strong new result is the negative fixed-size uniform stabilization and affirmative arbitrary fixed-size strict increase, together with quantitative finite-level first-order deficits.

Fresh direct current source gate: actual Hexagon 2612.00960v3 printed pp.24–25 verifies the exact Question 9.2, explicit unresolved marginal/POVM sufficient mechanism, and Question 9.3. Companion [AG-n] not publicly retrieved after exact-title search. Direct primary KRS and DPP/MR sources identify earlier irrational scalar projection-sum and nonclosure mechanisms, fully credited. At 07:51 UTC January 2, 2027 the independent raw registry scan covered 14,045 WRS and 5,362 AIRR records, with no matching Schur fixed-size stabilization theorem; nearby Schur multiplier semigroup, Cauchy constants, and unrelated POVM records were excluded. Own canonical repository full tree at ef6293ecf2400fac03f28c2d7346c85a9caeca1a had zero matching Arhancet, González-Pérez, MI-48, Schur stabilization or projection-sum paths. Independent prior and comb reviewers separately cold reconstructed the exact 33,976-byte mathematical core, including norming equality, marginal derivative and compact attainment, weighted polarization, irrational trace, projection recurrence, finite level positive perturbation, and sharp trace-rounded fourth-power gap. Both HARD. Director independently reconstructed and cold-audited the exact 33,976-byte mathematical core (HARD), including Gram-pinching equality, marginal derivative normalization and compactness, weighted trace consistency, integer-trace obstruction, Naimark complement recurrence, fixed-level comparison and duality, and the sharp fourth-power high-block trace-rounding bound. The uniform positive-parameter approximation rate and individual-attainment issue remain outside this theorem. No exhaustive priority or external refereeing claim.
