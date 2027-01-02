# Quantitative lower bound on uniform approximation levels for fixed-size Schatten Schur multipliers

Blake Stone — January 2, 2027.

## Abstract

For every fixed \(1<p<\infty\), \(p\ne2\), even complex symmetric Schur symbols of order 10 (or real symmetric symbols of order 16) can require amplification levels polynomially large in the inverse relative approximation tolerance. Specifically put \(p_*=\max(p,p/(p-1))\) and \(r=\max(p_*/2,2)\). There is \(c_p>0\) such that the uniform level needed for relative tolerance \(\varepsilon\) is at least \(c_p\varepsilon^{-1/(44r+4)}\), for small positive \(\varepsilon\). This quantitative lower bound addresses Question 9.5 of Arhancet–González-Pérez in a fixed-size regime. It is not asserted sharp. The proof upgrades the sharp fourth-power infinitesimal obstruction in our preceding work to a genuine positive-parameter norm gap, using explicit dimension-dependent stability for all Hadamard normers.

## 1. Notation and result

Write \(\nu_{p,m}(A)\) for the Schatten \(p\)-operator norm of the Schur symbol \(A\) on block matrices with block size \(m\), and \(\nu_{p,\infty}=\sup_m\nu_{p,m}\). Trace is unnormalized. For a class \(\mathcal A\) of symbols of size \(n\) let \(N_{p,\mathcal A}(\varepsilon)\) be the least integer \(m\) such that
\[
 \nu_{p,m}(A)\ge(1-\varepsilon)\nu_{p,\infty}(A)\quad(A\in\mathcal A).
 \tag{1}
\]
For unrestricted size-\(n\) symbols this is exactly the function \(N_p(n,\varepsilon)\) in [AG, Question 9.5, p. 25], referring to their (8.1); their immediately following argument explicitly uses the lower factor \(1-\varepsilon\). If no such integer exists, set it equal to infinity. The analogous convention formulated with \(1+\varepsilon\) gives the same lower order since the two relative tolerances differ by a factor tending to one.

We use the explicit family from [S]. For \(k=5\) or \(8\), take the Fourier matrix of size five or the real Walsh matrix of size eight, \(H=(h_{ab})\), respectively. In either case \(|h_{ab}|=1,\ H^*H=kI\) and \(H^T=H\). Write \(s=\sqrt5,\eta=1/10\), and index symbols of size \(2k\) by \((a,x),(b,y)\), with \(1\le a,b\le k\) and \(x,y=\pm1\). Define
\[
 D_{ax,by}=
 \begin{cases}
 (\mathbf1_{a=b}-\eta)xy+\eta s(x+y)/5-\eta s^2/25,&a,b\le5,\\
 0,&\text{otherwise},
 \end{cases}
 \qquad A_k(t)_{ax,by}=h_{ab}(1+tD_{ax,by}).
 \tag{2}
\]
These are complex symmetric for \(k=5\), real symmetric for \(k=8\).

**Theorem.** Fix \(1<p<\infty,\ p\ne2\), and set \(p_*=\max(p,p/(p-1)),\ r=\max(p_*/2,2)\). There are constants \(C,c,c'>0\), depending only on \(p,k\), with the following property. For every integer \(m\ge1\), take \(M=\lceil Cm\rceil>m\) and \(t=c m^{-44r}\). Then
\[
 1-\frac{\nu_{p,m}(A_k(t))}{\nu_{p,M}(A_k(t))}
      \ge c'm^{-(44r+4)}.                                  \tag{3}
\]
Consequently for all sufficiently small \(\varepsilon>0\), uniformly over complex symmetric order-10 symbols, or over real symmetric order-16 symbols, the level in (1) is at least
\[
              c''\varepsilon^{-1/(44r+4)}.                 \tag{4}
\]
In particular (4) applies to unrestricted symbols of these sizes. Rational real symmetric witnesses of size 16 may replace (2), by strict inequality and continuity at the two finite levels. The claim concerns uniform approximation, not the rate for one fixed symbol nor individual finite attainment.

We prove a quantitative Hadamard equality stability theorem first. All constants below may depend on \(p,k\) but not on block size; their values may change between estimates. It suffices to prove \(p>2\), since the Banach dual of \(S_p\) is \(S_{p/(p-1)}\), and the adjoint of Schur multiplication by \(A\) under the complex Hilbert–Schmidt pairing is multiplication by \(\overline A\). Entrywise conjugation is isometric in every Schatten norm, so \(\nu_{p,m}(A)=\nu_{p/(p-1),m}(A)\), including the supremum.

## 2. A dimension-dependent stability inequality for positive powers

Put \(q=p/2>1,\ r=\max(q,2)\). If \(A,B\) are \(L\)-by-\(L\) positive semidefinite matrices with spectra in \([0,1]\), then
\[
 \operatorname{Tr}(A^q-B^q-qB^{q-1}(A-B))
    \ge c_q L^{1-r/2}\|A-B\|_F^r .                         \tag{5}
\]
Here \(\|\cdot\|_F\) denotes the Hilbert–Schmidt norm. For scalars \(a,b\in[0,1]\), the Bregman expression \(a^q-b^q-qb^{q-1}(a-b)\) is at least \(c_q|a-b|^r\). If \(q\ge2\), integrate the derivative difference and use \(u^{q-1}-v^{q-1}\ge(u-v)^{q-1}\) for \(u\ge v\ge0\); if \(q<2\), the second derivative is at least \(q(q-1)\) on \((0,1]\) and continuity covers zero. Write respective eigenvalues and orthonormal eigenbases as \(a_i,u_i\) and \(b_j,v_j\), and set \(w_{ij}=|\langle u_i,v_j\rangle|^2\). The trace expression on the left of (5) equals the sum of the scalar expressions times \(w_{ij}\). The nonnegative weights sum to \(L\); moreover \(\sum w_{ij}(a_i-b_j)^2=\|A-B\|_F^2\), by expanding the square and using \(\operatorname{Tr}(AB)=\sum w_{ij}a_i b_j\). Jensen for the convex scalar power \(r/2\) proves (5).

The same argument, using the scalar inequality \(|\sqrt a-\sqrt b|^2\le |a-b|\) for \(a,b\ge0\), proves for positive matrices of order \(L\) without a spectral bound
\[
       \|A^{1/2}-B^{1/2}\|_F^2
                     \le\sqrt L\,\|A-B\|_F .                \tag{6}
\]

## 3. Stability of the complete Hadamard norming set

Let \(h=2m,\ N=kh\). Regard a matrix \(X\in M_N\) as \(k\)-by-\(k\) blocks of size \(h\), combining the two sign blocks of (2). Define \(Y=M_{A_k(0)}^{(m)}X\) and suppose \(\|X\|_p=1\). The exact Hadamard norm is \(k^{1/2-1/p}\), so put
\[
  g_0=k^{q-1},\qquad e=1-\|Y\|_p^p/g_0\in[0,1].
\]
We show that whenever \(e\le cN^{-16r}\), there is a unit Hadamard normer \(X_0\) with
\[
        \|X-X_0\|_F\le C N e^{1/(8r)}.                       \tag{7}
\]
A normer means precisely \(\|M_{A_k(0)}^{(m)}X_0\|_p^p=g_0,\ \|X_0\|_p=1\).

Write \(X_b\) for the \(b\)-th full block column of dimensions \(N\times h\), and
\[
 C_b=X_bX_b^*,\quad U_b=\bigoplus_{a=1}^kh_{ab}I_h,\quad
 D_b=U_bC_bU_b^*,\quad \overline D=k^{-1}\sum_bD_b .
\]
Then \(XX^*=\sum C_b\), \(YY^*=\sum D_b\). The Gram matrix \(G\) of the concatenated \(C_b^{1/2}\) has nonzero eigenvalues those of \(XX^*\), while its block-diagonal pinching \(G_{\rm pin}\) is \(\bigoplus C_b\). All these matrices and all \(D_b,\overline D\) have spectra in \([0,1]\), since the operator norm of \(X\) is at most its unit \(p\)-norm. There is an exact nonnegative decomposition
\[
 e=1-k\operatorname{Tr}\overline D^q
   =\left(\operatorname{Tr}G^q-\operatorname{Tr}G_{\rm pin}^q\right)
     +\left(\sum_b\operatorname{Tr}D_b^q-k\operatorname{Tr}\overline D^q\right).
 \tag{8}
\]
The first term is nonnegative by pinching, the second by convexity of \(\operatorname{Tr}D^q\); alternatively (5) also proves both assertions after cancellation of the linear terms. Specifically the derivative at \(G_{\rm pin}\) is block diagonal and \(G-G_{\rm pin}\) has zero diagonal blocks, and \(\sum_b(D_b-\overline D)=0\). Apply (5) to each gap. With \(k\) fixed we may use a larger constant and replace \(N^{1/2-1/r}\) by \(\sqrt N\):
\[
 \|G-G_{\rm pin}\|_F\le C\sqrt N\, e^{1/r},\qquad
 \|D_b-\overline D\|_F\le C\sqrt N\,e^{1/r}.                 \tag{9}
\]
In particular for \(b\ne l\), \(\operatorname{Tr}(C_bC_l)\le CN e^{2/r}\), since the corresponding Gram block is \(C_b^{1/2}C_l^{1/2}\) and its squared Frobenius norm is that trace.

Set \(C=D_1\). By (9), \(\|U_b^*CU_b-C_b\|_F\le C_0\sqrt N e^{1/r}\) for every \(b\); all matrices being compared have Frobenius norm at most \(\sqrt N\). The Hilbert–Schmidt Cauchy inequality, the previous overlap estimate, and \(e\le1\) give
\[
 \operatorname{Tr}(U_b^*CU_b\,U_l^*CU_l)
      \le C_1 N e^{1/r}\qquad(b\ne l).                     \tag{10}
\]
The case \(e=0\) already gives a normer. Suppose \(e>0\), and let \(\tau=e^{1/(4r)}\). Truncate \(C\) to eigenvalues at least \(\tau\), writing the resulting matrix as \(C'=V S^2V^*\), with \(V:\mathbb C^d\to\mathbb C^N\) an isometry, \(S>0\) diagonal, \(\|S\|\le1\). The discarded tail has \(\|C-C'\|_F\le\sqrt N\,\tau\). If \(d=0\), (9) gives \(\|C_b\|_F\le C_2\sqrt N\tau\), and hence
\[
  1=\|X\|_p^2\le\|X\|_F^2=\sum_b\operatorname{Tr}C_b
       \le C_3N\tau.
\]
Choosing \(c\) sufficiently small in \(e\le cN^{-16r}\) contradicts this. Thus \(d\ge1\).

Since \(C\ge C'\ge\tau VV^*\), monotonicity of the trace of a product of two positive semidefinite matrices in each argument yields
\[
 \|V^*U_bU_l^*V\|_F^2
  \le\tau^{-2}\operatorname{Tr}(U_b^*CU_b\,U_l^*CU_l)
  \le C_1 N e^{1/(2r)}.                                    \tag{11}
\]
The concatenation of the \(k\) column isometries \(U_b^*V\) therefore has Gram matrix within operator norm \(C_4\sqrt N e^{1/(4r)}<1/2\) of the identity of order \(kd\), by (11) and the triangle inequality across its finitely many blocks. It has linearly independent columns, so \(kd\le N,\ d\le h\). This dimension bound is essential: a direct nearest-isometry rounding without it would not preserve ancillary size.

Write \(V\)'s row blocks as \(\widetilde V_a\) of shape \(h\times d\). For each \(b\),
\[
 V^*U_bU_1^*V=\sum_a h_{ab}\overline{h_{a1}}\,
                  \widetilde V_a^*\widetilde V_a.
\]
The left side is \(I_d\) if \(b=1\) and is within Frobenius error \(C_5\sqrt N e^{1/(4r)}\) of zero otherwise. This \(k\)-by-\(k\) scalar coefficient matrix is invertible by the column orthogonality of \(H\); its exact solution for right-hand sides \(\delta_{b1}I_d\) is \(I_d/k\) for each \(a\). Consequently
\[
  \|\widetilde V_a^*\widetilde V_a-I_d/k\|_F
                     \le C_6\sqrt N e^{1/(4r)}.
 \tag{12}
\]
Small \(c\) ensures these positive Gram matrices have eigenvalues in \([1/(2k),2/k]\). Define
\[
 \widetilde V'_a=k^{-1/2}\widetilde V_a
              (\widetilde V_a^*\widetilde V_a)^{-1/2}.
\]
Then \(\widetilde V_a'^*\widetilde V_a'=I_d/k\), and
\(\|\widetilde V'_a-\widetilde V_a\|_F\le C_7\sqrt N e^{1/(4r)}\) by the scalar Lipschitz bound of inverse square root on this compact positive interval against the scalar \(1/k\), and \(\|\widetilde V_a\|\le1\). Stacking gives an isometry \(V'\) with this same bound up to a constant. Put \(C''=V'S^2V'^*\). Since the two isometries and \(S\) have operator norm at most one,
\(\|C''-C'\|_F\le2\|V'-V\|_F\); together with truncation and (9) this yields
\[
 \|C_b-U_b^*C''U_b\|_F\le C_8\sqrt N e^{1/(4r)}\quad(1\le b\le k).
 \tag{13}
\]

We next recover column factors in the original rectangular sizes. For any two matrices \(X_b,Y_b\) of shape \(N\times h\), let \(A=X_bX_b^*,B=Y_bY_b^*\). Orthogonal Procrustes, with unitary rather than real orthogonal factors, has the elementary inequality
\[
 \min_{W\in U(h)}\|X_b-Y_bW\|_F^2
 =\operatorname{Tr}A+\operatorname{Tr}B-2\|X_b^*Y_b\|_1
 \le \|A^{1/2}-B^{1/2}\|_F^2.                             \tag{14}
\]
For completeness the maximum of \(\operatorname{Re}\operatorname{Tr}(X_b^*Y_bW)\) over unitary \(W\) is the trace norm, by the singular value decomposition. The nonzero singular values of \(X_b^*Y_b\) coincide with those of \(A^{1/2}B^{1/2}\): the squares are the nonzero eigenvalues of \(X_b^*BX_b\), hence of \(B^{1/2}AB^{1/2}\). Its trace norm is at least \(\operatorname{Re}\operatorname{Tr}(A^{1/2}B^{1/2})\), and expansion proves the inequality. This argument is valid for singular factors and for arbitrary \(h\le N\).

Use (14) with \(Y_b\) the zero-column padding of \(U_b^*V'S\) from \(d\) to \(h\), possible by \(d\le h\). Equations (6), (13), (14) give an isometry \(Z_b:\mathbb C^d\to\mathbb C^h\) (the adjointed first \(d\) rows of the optimizing unitary) such that
\[
 \|X_b-U_b^*V'SZ_b^*\|_F^2
                      \le C_9 N e^{1/(4r)}.                 \tag{15}
\]
Let \(X'\) be the concatenation of the target columns. Its row/column blocks have exactly the norming form \(X'_{ab}=k^{-1/2}\overline{h_{ab}}V'_a S Z_b^*\), where now \(V'_a=\sqrt k\,\widetilde V'_a\) is an isometry. This is the complete Hadamard equality case [AG, Lemma 4.1], also reproduced in [S, §2]; in particular \(X'\ne0\). The bound (15) shows \(\|X-X'\|_F\le C_{10}\sqrt N e^{1/(8r)}\). By Schatten norm monotonicity \(|\|X'\|_p-1|\le\|X-X'\|_p\le\|X-X'\|_F\). Normalize \(X_0=X'/\|X'\|_p\). Since \(\|X'\|_F/\|X'\|_p\le\sqrt N\), 
\[
 \|X'-X_0\|_F
   =|\|X'\|_p-1|\frac{\|X'\|_F}{\|X'\|_p}
   \le C_{10} N e^{1/(8r)}.
\]
This proves (7), with an absolute smallness choice depending only on \(p,k\). All required conditions follow from \(e\le cN^{-16r}\): in particular \(N\tau\le c^{1/(4r)}N^{-3}\) and \(\sqrt N e^{1/(4r)}\le c^{1/(4r)}N^{-7/2}\).

## 4. A quantitative envelope estimate at finite amplification

Keep \(p>2\). Let \(L_0,L_1\) denote the block Schur maps with symbols \(A_k(0)\) and \(A'_k(0)\) respectively. These maps have norms bounded by constants independent of \(m\) on every Schatten class: each is a sum of the fixed number \((2k)^2\) of left-right coordinate multiplications. They also have Frobenius operator norms bounded independently of \(m\) (even the maximum entry modulus suffices). Set
\[
 G(t,X)=\|L_0X+tL_1X\|_p^p,\qquad
 g_m(t)=\max_{\|X\|_p=1}G(t,X)=\nu_{p,m}(A_k(t))^p,
 \qquad G_1(X)=\partial_tG(0,X).
\]
For \(|t|\le1\) and unit \(X\),
\[
  |G(t,X)-G(0,X)-tG_1(X)|\le C N t^2.                      \tag{16}
\]
Furthermore for unit \(X,X'\),
\[
     |G_1(X)-G_1(X')|\le C\sqrt N\,\|X-X'\|_F.             \tag{17}
\]
To prove both, use the Hermitian dilation \(\mathscr H(Y)=\begin{bmatrix}0&Y\\Y^*&0\end{bmatrix}\), so \(\|Y\|_p^p=\tfrac12\operatorname{Tr}f(\mathscr H(Y))\) for \(f(u)=|u|^p\). The scalar derivative \(f'\) is Lipschitz on every bounded real interval since \(p>2\). The Hermitian matrices in these dilations have uniformly bounded operator norms, because \(\|L_i X\|_p\le C\). The double-eigenbasis identity used in (5) also gives
\[
 \|f'(T)-f'(T')\|_F^2
   =\sum_{ij}|\langle u_i,v_j\rangle|^2
                          |f'(t_i)-f'(t_j')|^2
   \le C^2\|T-T'\|_F^2
\]
for such Hermitian matrices. Differentiation of the trace along an affine path gives derivative \(\operatorname{Tr}f'(T)T'\); one may justify this with polynomials approximating \(f'\) uniformly on the compact spectral interval, their antiderivatives approximating \(f\) uniformly and the polynomial trace derivatives following from cyclicity. Here the Frobenius norm of every \(L_i X\) is at most \(C\sqrt N\), and the dilation multiplies Frobenius norms by \(\sqrt2\). The Lipschitz derivative estimate integrated along the path thus proves (16). Applying the trace derivative to \(X,X'\), adding and subtracting the mixed term, and using Cauchy and the uniform Frobenius Schur-map bounds proves (17). In this estimate the Frobenius norm of \(f'(\mathscr H(L_0X))\) is at most \(C\sqrt N\) by the uniform operator bound.

The finite-level derivative \(g_m'(0+)\) exists and equals the maximum of \(G_1(X)\) over base unit normers, by the compact envelope argument in [S, §2]. A sharper explicit estimate holds for \(0\le t\le c_1N^{-16r}\):
\[
 g_m(t)\le g_0+t\,g_m'(0+)
                 +C N^{3/2}t^{1+1/(8r)}+C N t^2.           \tag{18}
\]
Indeed choose a unit maximizer \(X_t\) of \(G(t,X)\). The base deficit \(e=1-\|L_0X_t\|_p^p/g_0\) is at most \(C t\) uniformly in \(m\): the perturbing operator \(tL_1\) has norm at most \(Ct\), and testing any base unit normer already gives \(\nu_{p,m}(A_k(t))\ge g_0^{1/p}-Ct\); triangle inequality then gives \(\|L_0X_t\|_p\ge g_0^{1/p}-2Ct\). The \(p\)-power is Lipschitz on the resulting bounded nonnegative interval. Thus \(c_1\) can be chosen so that (7) applies. For the corresponding \(X_0\) use (17) to conclude \(G_1(X_t)\le g_m'(0+)+C N^{3/2}t^{1/(8r)}\). Substitute this in (16) and use \(G(0,X_t)\le g_0\). This gives (18). The lower envelope estimate, for every finite level \(M\), is simply
\[
 g_M(t)\ge g_0+t\,g_M'(0+)-C(2kM)t^2                       \tag{19}
\]
for \(0\le t\le1\), by testing an exact maximizing base normer in (16).

## 5. From the first-order obstruction to a positive-parameter gap

For the family (2), [S, Theorem 1, equation (5)] proved for each finite \(m\)
\[
 c_2m^{-4}\le
 \Delta_m:=5/k^2-\left.\partial_{t+}\log\nu_{p,m}(A_k(t))\right|_{0}
 \le C_2m^{-4}.                                             \tag{20}
\]
This imports only a first-order estimate at zero, not a uniform remainder. Since \(g_m(0)=g_0\) is independent of \(m\), \(g'_M(0+)-g'_m(0+)=p g_0(\Delta_m-\Delta_M)\). Choose a fixed \(R>1\) large enough that \(C_2 R^{-4}\le c_2/2\), and set \(M=\lceil Rm\rceil\). Then
\[
      g'_M(0+)-g'_m(0+)\ge c_3m^{-4}.
 \tag{21}
\]
Apply (18) at \(m\) and (19) at \(M\), with \(N=2km,\ N_M=2kM\le C_3 m\), to find
\[
 \frac{g_M(t)-g_m(t)}t
   \ge c_3m^{-4}-C_4 m^{3/2}t^{1/(8r)}-C_4m t.
 \tag{22}
\]
Take \(t=c m^{-44r}\) where \(c>0\) is sufficiently small depending only on \(p,k\). The first error term is \(C_4 c^{1/(8r)} m^{-4}\); the second is at most \(C_4 c m^{-4}\) because \(44r\ge5\). All requirements on \(t\) in (18) and (19) hold since \(44r>16r\). Choosing \(c\) to make each error at most \(c_3m^{-4}/4\) yields
\[
        g_M(t)-g_m(t)\ge (c_3c/2)m^{-(44r+4)}.             \tag{23}
\]
Since the \(p\)-norms of the fixed-size symbols are uniformly bounded by a constant (the coordinate sum bound), the mean-value theorem for the scalar \(p\)-power converts (23) to (3). Explicitly for \(a=\nu_{p,m}<b=\nu_{p,M}\le B\), \(b^p-a^p\le p B^{p-1}(b-a)\le pB^p(1-a/b)\). The supremum norm is at least \(\nu_{p,M}\), so (3) also lower bounds the relative error against that supremum. Take \(m=\lfloor(c'/(2\varepsilon))^{1/(44r+4)}\rfloor\) for small enough \(\varepsilon\) that \(m\ge1\). This symbol violates (1) at level \(m\) by a strict margin, so any uniform successful level must exceed \(m\), by monotonicity under zero padding. This proves (4). Duality proves the statements with \(p<2\) using the prescribed \(p_*\). Perturbing the finitely many entries at the two finite levels within the real symmetric subspace preserves a strict nonzero gap by continuity, allowing rational witnesses for real order 16 if desired.

The exponent is deliberately conservative. The proof of (7) incurs dimension factors in the Hilbert–Schmidt estimates and in normalization; neither these losses nor the finite-parameter perturbation scale is asserted optimal. Unlike the first-order deficit, no matching upper/lower rate is established here. The question of finite attainment for one fixed symbol remains open in this work.

## References and scope

[AG] Cédric Arhancet and Adrián M. González-Pérez, *Large amplification levels for Schur multipliers and Clifford dimension obstructions*, Hexagon 2612.00960v3 (December 2026), Lemma 4.1 for exact Hadamard normers, pp. 24–25 Questions 9.1–9.5 for the open stabilization and uniform-accuracy problems. The present proof is an explicit dimension-dependent stability estimate for their norming equality, followed by a finite-level approximate envelope theorem.

[S] Blake Stone, *No finite uniform stabilization level for Schatten Schur multipliers of a single fixed size*, January 2, 2027, Theorem 1 and equation (5), exact mathematical core independently audited. This imports the sharp first-order deficit only; that work explicitly did not claim uniform positive-parameter remainder or an answer to Question 9.5. Immutable main source: https://github.com/blakestone-x/math/blob/37bb485de12a772200df3ae0cc8c354ea0b020d6/Numerical-Analysis/ArhancetGonzalezPerez-KruglyakRabanovichSamoilenko-DykemaPaulsenPrakash-SchattenSchurMultipliers-NoUniformFiniteStabilization-FixedSizeIrrationalProjectionSum-MI48-20270102/proof.md . Projection-sum/nonclosure antecedents and their extension to the weighted first-order score are credited in [S].

Independent review and current scope: the prior and combinatorics reviewers separately cold-reconstructed the complete 19,291-byte mathematical core, including positive-power Bregman and pinching stability, truncation and close Gram full rank, Hadamard row-isometry normalization, rectangular Procrustes including singular input, Hilbert–Schmidt Taylor bound and finite-envelope perturbation, and the power balance yielding the relative accuracy lower rate. Both HARD. The subsequent source wording and immutable reference are editorial. Director independently cold-reconstructed the same 19,291-byte mathematical core (HARD), including exact Bregman decomposition and dimensional truncation, Hadamard row Gram correction, rectangular Procrustes and normalization, Hermitian-dilation Taylor and derivative Lipschitz estimates, and the finite positive-parameter balancing argument. Neither an optimal tolerance exponent nor individual attainment is claimed. Direct actual [AG] v3 p.25 Question 9.5 refers to (8.1), using the relative factor 1−ε explicitly, thus precisely (1). Fresh 08:05 UTC raw scope check of 14,045 WRS and 5,366 AIRR records returned no matching quantitative fixed-size tolerance lower bound; broad nearby Schur Cauchy and idempotent norm and unrelated Lie algebra/entropy results excluded. Current targeted source check returned [AG] itself only. Own canonical full-tree alias check at 44a1689f3096faf1d6a0250e65af72222fc43c9e before the parent publication returned no matching path. Internal proof reviews are not external refereeing, and no exhaustive priority assertion is made.
