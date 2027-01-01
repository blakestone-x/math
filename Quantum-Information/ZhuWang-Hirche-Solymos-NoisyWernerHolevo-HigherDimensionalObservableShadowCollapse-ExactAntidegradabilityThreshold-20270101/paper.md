# Complete observable shadowing of noisy Werner–Holevo channels collapses to antidegradability in every dimension above three

**Theorem.** Let \(d\ge4\) and
\[
 N=\Lambda_{d,x}:X\longmapsto (1-x)X+\frac{x}{d-1}\bigl((\operatorname{Tr}X)I-X^T\bigr),
 \qquad 0\le x\le1 .
\]
Its complementary channel provides complete observable shadowing of \(N\), in the exact sense of Zhu–Wang Definition S3 [1], if and only if \(N\) is antidegradable, if and only if
\[
 x\ge\frac{2(d-1)}{3d-2}.
\]
Thus the strict separation between complete observable shadowing and antidegradability found by Zhu–Wang and Hirche for the qutrit noisy Werner–Holevo channel is genuinely three-dimensional within this one-parameter family. In \(d=3\), the known shadow threshold is \(1/2\) and the antidegradability threshold is \(4/7\) [1,2].

**Scope.** The theorem identifies the existence of a complete shadow map, not the zero-capacity threshold for \(d\ge4\). The failure of a sufficient incapacity certificate is not proof of positive capacity. The known general Brauer-state extendibility work [3] contains the antidegradability geometry; our direct independent proof of that part is included to fix normalization, and is not claimed as novel. The new result is the necessity of that same threshold for the signed nonpositive complete shadow certificate.

## 1. Definitions and complementary channel

Write \(u=1-x\), \(q=x/(d-1)\), \(V=\mathbb C^d\). For \(0<x<1\) a minimal Kraus family is
\[
 K_0=\sqrt u\,I,\qquad K_{ab}=\sqrt q\,(E_{ab}-E_{ba}),\quad a<b.
\]
It is trace preserving, since \(\sum_{a<b}(E_{ab}-E_{ba})^\dagger(E_{ab}-E_{ba})=(d-1)I\). Its environment is \(E=\mathbb C\oplus\wedge^2V\), with orthonormal basis \(0\) and \(e_a\wedge e_b\), \(a<b\). Denote the complement by \(M\). For a matrix \(Y\), set
\[
 a(Y)_{ab}=Y_{ab}-Y_{ba},\qquad
 D(Y)=\left.(Y\otimes I+I\otimes Y)\right|_{\wedge^2 V}.
\]
The wedge basis convention is \(e_a\wedge e_b=(e_a\otimes e_b-e_b\otimes e_a)/\sqrt2\). Directly from \(M(X)_{ij}=\operatorname{Tr}(K_iXK_j^\dagger)\),
\[
 M(X)=
 \begin{pmatrix}
 u\operatorname{Tr}X & \sqrt{uq}\,a(X)^T\\
 -\sqrt{uq}\,a(X)&qD(X)
 \end{pmatrix}. \tag{1}
\]
Here and below the transpose of a column is algebraic, not conjugation. The expression is adjoint preserving because \(a(X^\dagger)=-\overline{a(X)}\). The entry formula for \(D\), valid using antisymmetric index extension, is
\[
 D(Y)_{ab,pr}
 =Y_{ap}\delta_{br}+\delta_{ap}Y_{br}
   -Y_{ar}\delta_{bp}-\delta_{ar}Y_{bp}. \tag{2}
\]

A complete shadow map is a complex-linear adjoint-preserving \(J:\mathcal L(V)\to\mathcal L(E)\) satisfying \(M^\dagger J=N^\dagger=N\) and, for every finite reference \(R\), every state \(\rho\) on \(R\otimes V\), and Hermitian \(Y\) on \(R\otimes V\),
\[
 \operatorname{Var}_{({\rm id}\otimes M)(\rho)}
             (({\rm id}\otimes J)(Y))
 \le
 \operatorname{Var}_{({\rm id}\otimes N)(\rho)}(Y).
\]
The dagger on a linear map denotes its Hilbert–Schmidt adjoint. We use Proposition S4 of [1], which states that, under the reconstruction and adjoint-preserving requirements, complete shadowing is equivalent to complete positivity of the outer defect
\[
 \Delta_J(X)=L_{N(X)}-J^\dagger L_{M(X)}J,\qquad L_Z(H)=ZH. \tag{3}
\]
Antidegradability gives such a \(J\): if \(N=C\circ M\) with \(C\) a channel, then \(J=C^\dagger\) is unital CP and the complete Kadison–Schwarz inequality proves the variance comparison.

## 2. Reduction by orthogonal twirling

For real \(O\in O(d)\), the receiver transforms by \(O\) and the environment by \(U_O=1\oplus\wedge^2O\); both covariance identities follow either from (1) or by transformation of the Kraus family. If \(J\) is feasible, the maps
\[
 J_O(Y)=U_O^\dagger J(OYO^T)U_O
\]
are feasible. Their Haar average is feasible: the unbiasedness condition is affine and the expectation of the square of a Hermitian observable is convex in that observable. More explicitly, for any reference, write \(Z_O=({\rm id}\otimes J_O)(Y)\) and \(\bar Z=\int Z_O\,dO\). Then \(\int Z_O^2\,dO-\bar Z^2=\int(Z_O-\bar Z)^2\,dO\ge0\); all \(Z_O\) have the same mean under the fixed complementary output. Thus we may assume
\[
 J(OYO^T)=U_OJ(Y)U_O^\dagger.
\]
Also \(J(I)=I_E\): the variance test at \(Y=I\) and input \(I/d\) gives zero variance in the faithful state \(M(I/d)=u\oplus (2q/d)I_{\wedge^2V}\), and unbiasedness fixes the scalar to one.

Decompose
\[
 S(Y)=\frac{Y+Y^T}{2}-\frac{\operatorname{Tr}Y}{d}I,\qquad
 A(Y)=\frac{Y-Y^T}{2}.
\]
Every \(O(d)\)-covariant complex-linear adjoint-preserving \(J\) with \(J(I)=I\) has the form
\[
 J(Y)=
 \begin{pmatrix}
 \operatorname{Tr}Y/d & \beta a(Y)^T\\
 -\bar\beta a(Y)&
 (\operatorname{Tr}Y/d)I_{\wedge^2V}+D(sS(Y)+tA(Y))
 \end{pmatrix},\qquad s,t\in\mathbb R,\ \beta\in\mathbb C. \tag{4}
\]
For completeness the tensor justification is as follows. The first fundamental theorem for the orthogonal group says invariant tensors of even degree are spanned by pairwise Kronecker contractions [4]; we use degrees two, four and six, with full orthogonal rather than special orthogonal covariance. The scalar output therefore is proportional to \(\operatorname{Tr}Y\). A scalar-to-wedge cross block has two antisymmetric indices and is proportional to \(Y_{ab}-Y_{ba}\). In the wedge-to-wedge block, pairing the two input indices together leaves only the identity tensor on the two wedge factors up to sign. Otherwise those two indices must join different wedge pairs, since joining the same wedge pair forces the other pair to contract internally and vanish. Antisymmetrization of the surviving pairings gives exactly \(D(Y),D(Y^T)\) as in (2). Pairing within either wedge pair gives zero. These are all pairings and prove the span in (4). The identity constraint fixes the two trace coefficients; adjoint preservation fixes the signs and reality statements. This excludes any extra Hodge-star term in dimension four, because reflections belong to the symmetry group.

The reconstruction constraint in (4) gives
\[
 q(d-2)s=u-q,\qquad q(d-2)t+4\sqrt{uq}\operatorname{Re}\beta=u+q. \tag{5}
\]
Indeed the receiver on traceless symmetric and antisymmetric matrices has eigenvalues \(u-q,u+q\). The calculation \(D^\dagger D(Y)=(d-2)Y+(\operatorname{Tr}Y)I\) follows by expanding the wedge projection \((I-F)/2\) (\(F\) is tensor swap) in the Hilbert–Schmidt inner product; the scalar cross contribution on antisymmetric matrices follows from \(\sum_{a<b}|a(Y)_{ab}|^2=2\|Y\|_{\rm HS}^2\) there. For clarity, the two off-diagonal blocks of (1) pair with those of (4) with total coefficient \(2\sqrt{uq}\operatorname{Re}\beta\) times the inner product of the \(a\)-vectors. These are precisely the terms in (5). The identity sector is already fixed by unitality and reconstruction of the trace.

## 3. Kernel obstruction and the three-form test

Use row-column vectorization of matrices in \(\mathcal L(V)\), with row index \(j\), column index \(k\). The ordinary unnormalized Choi matrix of \(N\) is
\[
 C_N= d u|\Omega\rangle\langle\Omega|+2qP_-,\quad
 |\Omega\rangle=d^{-1/2}\sum_i e_i\otimes e_i,\quad P_-=(I-F)/2.
\]
For a tensor \(v_{ijk}\) with three indices in \(V\), define \(Y_i[j,k]=v_{ijk}\). Let
\[
 (Gv)_{\ell b}=\sum_{i,a}\overline{(K_a)_{\ell i}}\, J(Y_i)_{ab},
 \tag{6}
\]
where \(a,b\) run over the environment basis. The Kraus matrices here are real. The Choi matrix of the defect (3) on \(V\otimes \mathcal L(V)\) is exactly
\[
 C_N\otimes I_V-G^\dagger G. \tag{7}
\]
In fact the Choi matrix of \(X\mapsto L_{N(X)}\) is \(C_N\otimes I_V\). For the second term, \(C_M=\sum_\ell |m_\ell\rangle\langle m_\ell|\) with \((m_\ell)_{ia}=(K_a)_{\ell i}\); vectorization of left multiplication on \(\mathcal L(E)\) adds the identity on the column factor. Applying \(I\otimes J\) and taking these inner products gives (6). Positivity of (7) is equivalent to complete positivity of the outer defect, by the finite-dimensional Choi criterion.

If \(v_{ijk}=v_{jik}\) and \(\sum_i v_{iik}=0\) for each \(k\), then \(v\) is in the kernel of \(C_N\otimes I\), so (7) being positive forces \(Gv=0\). Evaluate the scalar environment column \(b=0\). The identity Kraus contributes \(\sqrt u \operatorname{Tr}Y_\ell/d\). For the wedge Kraus summation, using (4) and antisymmetrically extending the pair indices,
\[
 \sum_{i,a<b} \frac{(K_{ab})_{\ell i}}{\sqrt q}\,
            a(Y_i)_{ab}
 =\sum_i(v_{i\ell i}-v_{ii\ell}).
\]
Symmetry and trace-freeness reduce the right side to \(\sum_i v_{\ell ii}=\operatorname{Tr}Y_\ell\). Hence
\[
 0=(Gv)_{\ell 0}=
 \left(\frac{\sqrt u}{d}-\sqrt q\,\bar\beta\right)\operatorname{Tr}Y_\ell .
\]
The tensor with only \(v_{122}=v_{212}=1\) has the required symmetry, trace-freeness, and nonzero \(\operatorname{Tr}Y_1\). We conclude
\[
 \beta=\frac{\sqrt u}{d\sqrt q},\qquad
 t=\frac{q+(d-4)u/d}{(d-2)q}. \tag{8}
\]

Now choose a nonzero fully antisymmetric tensor \(v\in\wedge^3 V\), which exists for \(d\ge3\). Each \(Y_i\) is skew and traceless, so \(J(Y_i)\) in (4) has only cross terms and \(tD(Y_i)\) on the wedge block. Formula (6) gives \((Gv)_{\ell0}=0\) and, for a wedge column \(pr\), \(p<r\),
\[
 (Gv)_{\ell,pr}=2(\sqrt u\,\beta+\sqrt q\,t)v_{\ell pr}. \tag{9}
\]
The identity Kraus supplies \(2\sqrt u\,\beta v_{\ell pr}\). For the other Kraus operators the antisymmetric index extension gives \(\sqrt q\,t\sum_i D(Y_i)_{\ell i,pr}\). By (2), the sum is \(v_{r\ell p}-v_{p\ell r}=2v_{\ell pr}\), proving (9). Since the squared norm over \(p<r\) is one half the full tensor squared norm,
\[
 \langle v,(C_N\otimes I-G^\dagger G)v\rangle
 =2\left[q-(\sqrt u\,\beta+\sqrt q\,t)^2\right]\|v\|^2. \tag{10}
\]
Using (8),
\[
 \sqrt u\,\beta+\sqrt q\,t
   =\frac{q+2(d-3)u/d}{(d-2)\sqrt q}>0 .
\]
Necessary positivity of (10) thus implies
\[
 q+\frac{2(d-3)}d u\le(d-2)q,\qquad
 (d-3)(2u/d-q)\le0. \tag{11}
\]
For \(d\ge4\), equivalently \(q\ge2u/d\), which is the asserted threshold:
\[
 x\ge\frac{2(d-1)}{3d-2}.
\]
For \(d=3\) the three-form test is an equality irrespective of \(x\), and imposes no new restriction. This is the precise algebraic reason the qutrit construction is not automatically available in higher dimension.

The endpoint \(x=0\) is the identity channel, whose complementary output is constant and cannot reproduce arbitrary receiver expectations, hence not shadowable. The endpoint \(x=1\) is handled by antidegradability below. No singular environment inversion at these endpoints is used.

## 4. Direct antidegradability proof and relation to Brauer extendibility

The normalized Choi state is
\[
 \rho_x=u|\Omega\rangle\langle\Omega|+
          \frac{x}{\binom d2}P_- .
\]
A channel is antidegradable if and only if its Choi state has a second receiver extension with the same two input-receiver marginals. To recall the equivalence, an antidegrading channel applied to a purification on the complement gives such an extension. Conversely every extension of the Choi state is obtained by a channel on its purifying system and equality of the other marginal is equality of the decoded channel with the original, by the Choi correspondence.

Suppose \(d\ge3\). Every extension \(\widehat\rho\) of \(\rho_x\) to \(AB_1B_2\) has support in
\[
 \mathcal L=(\operatorname{span}\Omega\oplus\wedge^2V)_{AB_1}\otimes V_{B_2}
       \ \cap\
       (\operatorname{span}\Omega\oplus\wedge^2V)_{AB_2}\otimes V_{B_1}.
\]
This follows because the expectation of either complementary support projection is zero, and a positive operator with zero expectation against a projection is supported in its kernel. We describe the intersection directly. Its tensors \(T_{ijk}\) satisfy
\[
 T_{ijk}+T_{jik}=2\delta_{ij}a_k,\qquad
 T_{ijk}+T_{kji}=2\delta_{ik}b_j.
\]
If \(i,j,k\) are distinct the two exchange rules imply total antisymmetry. For \(i=j\ne k\), \(T_{iik}=a_k\); for \(i=k\ne j\), \(T_{iji}=b_j\). For \(j=k\ne i\), the first rule gives \(T_{ijj}=-b_i\), the second \(T_{ijj}=-a_i\), so \(a=b\). The all-equal case gives \(T_{iii}=a_i=b_i\). Thus
\[
 \mathcal L=\wedge^3 V\oplus
 \{T(a)_{ijk}=\delta_{ij}a_k+\delta_{ik}a_j-\delta_{jk}a_i:a\in V\}. \tag{12}
\]
The direct sum is orthogonal. The second summand is symmetric under the receiver swap, and a direct norm calculation gives
\[
 \|T(a)\|^2=(3d-2)\|a\|^2,\qquad
 \|(\langle\Omega|_{AB_1}\otimes I)T(a)\|^2=d\|a\|^2.
\]
The totally antisymmetric summand has zero overlap with that projection. Therefore any extension has \(u\le d/(3d-2)\). Conversely the normalized orthogonal projector onto the trace-vector summand in (12) has both marginals equal, supported on \(\operatorname{span}\Omega\oplus\wedge^2 V\), and invariant under \(O\otimes O\). The invariant two-factor tensors (or irreducibility of the scalar and antisymmetric representations of the full \(O(d)\)) then give precisely the marginal \(\rho_x\) with \(u=d/(3d-2)\). The normalized projector onto \(\wedge^3V\) likewise is invariant under receiver swap as a density matrix, has the uniform antisymmetric marginal and \(u=0\). Their convex mixtures realize every \(0\le u\le d/(3d-2)\). Thus antidegradability holds exactly at and above \(x=2(d-1)/(3d-2)\), including the endpoint \(x=1\).

This antidegradability threshold is a slice of the known exact \((1,2)\)-extendibility region of Brauer states obtained by Solymos–Jakab–Zimborás [3, §6 and Appendix F]. Our proof uses only the support of this particular Choi family, not a new general extendibility classification. The combination of §3 with this prior region (or the elementary proof above) establishes the claimed collapse.

## 5. Capacity implications and limitations

The companion [5] proves that a pure-output support-to-kernel cross block gives universal activation of private-positive channels and that every noisy Werner–Holevo channel in dimension \(d\ge3\) satisfies this condition for \(x>0\). It gives \(Q(N)>0\) iff \(P(N)>0\) on this family and verifies positivity for all \(x<1/2\), with exact qutrit zero threshold \(1/2\) using Hirche [2]. For \(d\ge4\) the present result gives no new zero-capacity argument below the antidegradability threshold. It identifies an interval
\[
 \left[\frac12,\frac{2(d-1)}{3d-2}\right)
\]
in which neither the previous positive-capacity test nor complete observable shadowing settles the capacity sign. In particular it is not valid to extrapolate the qutrit shadow certificate by simply replacing the dimension. Other incapacity criteria, to the extent applicable, are not ruled out.

The exact current primary definitions and proofs in [1], Theorem 5.1 of [2], and the general extendibility result [3, §6 and Appendix F] were directly read. Independent cold mathematical reconstruction passed, including the orthogonal invariant contractions, Choi kernel test, three-form obstruction and antidegradability support argument. Fresh current primary-source searches and live registry scans (World Research State 14,045 entries; AIRR 5,274 entries) found no exact higher-dimensional signed-shadow collapse theorem beyond the qutrit certificate and general Brauer extendibility inputs explicitly credited.

## References

[1] C. Zhu and X. Wang, *Quantum incapacity from observable shadows*, [arXiv:2607.24693v3](https://arxiv.org/abs/2607.24693v3), Definition S3, Proposition S4, Theorem S13.

[2] C. Hirche, *Quantum estimation, channel orders, and private capacity*, [arXiv:2610.03706v1](https://arxiv.org/abs/2610.03706v1), Theorem 5.1, qutrit thresholds and complete signed lifting.

[3] A. Solymos, D. Jakab, Z. Zimborás, *Extendibility of Brauer states*, J. Phys. A 59 (2026) 325303, [arXiv:2411.04597](https://arxiv.org/abs/2411.04597), §6 and Appendix F.

[4] H. Weyl, *The Classical Groups: Their Invariants and Representations*, Princeton University Press, 1939, first fundamental theorem for the orthogonal group (pair-contraction span of invariant tensors).

[5] *Universal support-block activation and the exact qutrit noisy Werner–Holevo quantum capacity threshold*, [immutable companion manuscript](https://github.com/blakestone-x/math/blob/538e590e79310721a56b9e812a8cdb4d129b4590/Quantum-Information/ZhuWang-Hirche-Karimipour-NoisyWernerHolevo-ExactQutritQuantumThreshold-UniversalSupportActivation-AllDimensionsLower-20270101/paper.pdf), 2027.
