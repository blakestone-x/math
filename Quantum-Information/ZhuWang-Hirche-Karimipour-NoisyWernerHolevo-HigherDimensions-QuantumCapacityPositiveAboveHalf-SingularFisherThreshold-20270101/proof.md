# Noisy Werner–Holevo channels have positive quantum capacity above one half in every dimension at least four

The qutrit noisy Werner–Holevo channel has exact noise threshold \(1/2\) for zero quantum and private capacity: the zero-private-capacity direction is due to Hirche [1] building on Zhu–Wang [2]; the strict positive quantum direction was established in the earlier companion [3]. That companion also proved positivity for every dimension \(d\ge3\) and every \(x<1/2\), and a support-block theorem converting positive private capacity of this specific family to positive unassisted quantum capacity. Here we prove that the qutrit value is not the noise threshold in any higher dimension. A singular complex background and exact leading Bogoliubov--Kubo--Mori (BKM) Fisher forms give an explicit cubic root lower bound strictly above \(1/2\) in **every** \(d\ge4\). For example our bound reaches \(x<0.50809\ldots\) in dimension four, and \(x<0.53998\ldots\) in dimension seven. As dimension grows it approaches \(1/2\) from above with an explicit first two terms.

The actual result is positivity of one-use private information followed by the finite-block self-activation theorem of [3]; it does not assert positivity of one-use coherent information, a capacity formula, or a matching zero-capacity converse. In particular we do not infer the full threshold from the bound or from any observable-shadow criterion.

## 1. Statement

For \(d\ge4\) and \(0\le x\le1\), consider the usual noisy Werner--Holevo channel
\[
 \Lambda_{d,x}(\rho)=(1-x)\rho+\frac{x}{d-1}(\operatorname{Tr}\rho\,I-\rho^{\mathsf T}).
 \tag{1}
\]
The transpose is taken in the displayed coordinate basis as in Karimipour [4]. Write \(P\) and \(Q\) for unassisted private and quantum capacity. Put \(m=d-2\ge2\) and define
\[
 p_m(z)=(m+1)z^3+(m-6)z^2-(m-1)(m^2+9)z-m(m-1)^2 .
 \tag{2}
\]

**Theorem.** The polynomial \(p_m\) has exactly one positive root \(z_m\), satisfying \(m-1<z_m<m+1\). Put
\[
     x_m=\frac{m+1}{m+1+z_m}.
 \tag{3}
\]
Then
\[
       P(\Lambda_{d,x})>0,\quad Q(\Lambda_{d,x})>0
                    \qquad (0\le x<x_m),
 \tag{4}
\]
and
\[
  x_m> \frac12+\frac1{32d},\qquad
  x_m=\frac12+\frac1{2d}-\frac1{d^2}+O(d^{-3})
                         \quad(d\to\infty). \tag{5}
\]
In particular \(Q>0\) at the very noise \(1/2\) which is the proved zero-capacity boundary for the noisy qutrit, in every \(d\ge4\). The explicit interval \(x\le1/2+1/(32d)\) is a dimension-uniform simple corollary of the sharper root bound.

The threshold \(x_m\) refers to the sufficient singular-background witness constructed below. No determination of the actual zero-capacity threshold for \(d\ge4\) is claimed. Earlier one-use witnesses by He [5] attain specific values below \(1/2\) and already exceed the maximally mixed coherent-information zero; they are distinct exact antecedents and are credited.

For reference, some numerical values of this **lower-bound endpoint** (decimal approximations, not independent upper bounds on the capacity threshold) are
\[
 \begin{array}{c|c|c}
 d&m&x_m\\ \hline
 4&2&0.5080982252\\
 5&3&0.5308164761\\
 6&4&0.5382792423\\
 7&5&0.5399827183\\
 8&6&0.5394043017\\
 10&8&0.5361227036
 \end{array}
\]
The exact defining polynomial and inequalities (2)–(5) are the claims; their proof is analytic. The example in dimension four is already strictly above \(1/2\), despite the reduction of the observable-shadow cone in higher dimensions discussed previously.

## 2. Singular-output Fisher lemma

We use a standard finite-dimensional entropy Hessian and prove the particular singular limit needed here. All logs within analytic formulas are natural; factors \(1/\ln2\) are restored for bits.

For a positive definite Hermitian matrix \(A\), and Hermitian \(Y\), define its BKM quadratic form
\[
 g_A(Y)=\int_0^\infty
       \operatorname{Tr}\big[Y(A+tI)^{-1}Y(A+tI)^{-1}\big]\,dt.
 \tag{6}
\]
This follows from the Fréchet derivative of \(\log A\), using the integral for the logarithm; it gives the negative of the second derivative of \(S(A+sY)\) at \(s=0\) for trace-one \(A\) and traceless \(Y\), up to \(1/\ln2\) for base-two entropy. At diagonal \(A=\operatorname{diag}(a_i)>0\) and diagonal \(Y=\operatorname{diag}(y_i)\), \(g_A(Y)=\sum_i y_i^2/a_i\).

**Lemma.** Let \(A_0,A_1\ge0\) on a finite-dimensional space, \(P_0\) the orthogonal projection onto \(\ker A_0\), and assume \(P_0 A_1P_0\) is positive definite on \(\ker A_0\). If \(A_\epsilon=(1-\epsilon)A_0+\epsilon A_1\), then for every fixed Hermitian \(Y\),
\[
 \lim_{\epsilon\downarrow0}\epsilon\,g_{A_\epsilon}(Y)
       =g_{P_0A_1P_0}(P_0YP_0),
 \tag{7}
\]
where the right side lives on the kernel subspace. If the kernel is empty, the limit is zero.

Proof. First \(A_0+A_1>0\): any vector in its kernel is annihilated by both positive matrices and hence is in the kernel of \(A_0\) with zero \(A_1\) compression, impossible unless the vector vanishes. For \(0<\epsilon\le1/2\),
\[
             A_\epsilon\ge\epsilon(A_0+A_1)\ge c\epsilon I
\]
for a fixed \(c>0\). In (6) make the change \(t=\epsilon s\), and multiply by \(\epsilon\):
\[
 \epsilon g_{A_\epsilon}(Y)
   =\int_0^\infty \operatorname{Tr}\big[Y R_\epsilon(s)Y R_\epsilon(s)\big]\,ds,
 \qquad R_\epsilon(s)=\epsilon(A_\epsilon+\epsilon sI)^{-1}.
\]
In the decomposition \((\ker A_0)^\perp\oplus\ker A_0\),
\[
 (A_\epsilon+\epsilon sI)/\epsilon=
 \begin{pmatrix}
 (1/\epsilon-1)A_0|_{(\ker A_0)^\perp}+A_{1,11}+sI & A_{1,12}\\
 A_{1,21} & P_0 A_1P_0+sI_P
 \end{pmatrix}.
\]
The upper diagonal block has inverse converging to zero in norm. Its Schur complement for the lower block tends to \(P_0 A_1P_0+sI_P\), which is positive definite for all \(s\ge0\). The block inverse thus shows, for every fixed \(s\),
\[
           R_\epsilon(s)\longrightarrow
             P_0(P_0 A_1P_0+sI_P)^{-1}P_0 .
\]
At the same time \(0\le R_\epsilon(s)\le(c+s)^{-1}I\), so the absolute integrand is bounded by \(\|Y\|_{\rm HS}^2/(c+s)^2\), an integrable function independent of \(\epsilon\). Dominated convergence proves (7). The argument explicitly treats the off-kernel couplings via the Schur complement and does not formally replace the entropy Hessian by a singular inverse. \(\square\)

## 3. Exact compressed outputs in a circular basis

Fix \(0<x<1\), and write
\[
 u=1-x>0,\quad q=x/(d-1)>0,\quad z=u/q,\quad m=d-2 .
\]
Use coordinate basis \(e_1,\ldots,e_d\) and Kraus operators
\[
 K_0=\sqrt u I,\qquad K_{ij}=\sqrt q(E_{ij}-E_{ji})\quad(1\le i<j\le d).
 \tag{8}
\]
Their squared adjoint products sum to \(u I+q(d-1)I=I\) and the Kraus sum gives (1). Let the orthonormal environment basis be \(|0\rangle_E,|ij\rangle_E\), with \(0\) denoting the identity Kraus flag. We use precisely the complementary channel from the isometry \(V=\sum_\nu K_\nu\otimes|\nu\rangle_E\).

Use circular kets and their projectors
\[
 f_+=(e_1+i e_2)/\sqrt2,\quad f_-=\overline{f_+},\quad
 \rho_+=|f_+\rangle\langle f_+|,\quad \rho_-=\rho_+^{\mathsf T},\quad
 \rho_R=\frac1m\sum_{k=3}^d |e_k\rangle\langle e_k|.
\]
The receiver output of \(\rho_+\) is \(u\rho_++q(I-\rho_-)\), with kernel exactly the line spanned by \(f_-\). On this kernel the output compressions of \(\rho_+,\rho_-,\rho_R\) are respectively the scalar weights
\[
                        0,\quad u+q,\quad q . \tag{9}
\]
These expressions follow directly from (1), since \(\rho_-^{\mathsf T}=\rho_+\), the two circular kets are orthogonal, and \(\rho_R\) is real with disjoint support.

The environment support and its kernel can be read off without diagonalizing any large matrix. Put
\[
 g_\pm=\sqrt u\,|0\rangle_E\pm i\sqrt q\,|12\rangle_E,\quad
 w_{k,\pm}=(|1k\rangle_E\pm i|2k\rangle_E)/\sqrt2
                                         \ (3\le k\le d).
\]
Acting with (8) on the two circular kets gives exactly
\[
         V f_\pm=f_\pm\otimes g_\pm
                    -\sqrt q\sum_{k=3}^d e_k\otimes w_{k,\pm}. \tag{10}
\]
For instance \( (E_{12}-E_{21})f_\pm=\pm i f_\pm\), and \( (E_{1k}-E_{k1})f_\pm=-e_k/\sqrt2\), \( (E_{2k}-E_{k2})f_\pm=\mp i e_k/\sqrt2\). Taking the signal trace in (10), the environment output on \(\rho_+\) has support spanned by \(g_+\) and the \(m\) orthonormal \(w_{k,+}\). This support has dimension \(m+1\).

Its orthogonal kernel has an explicit orthonormal basis
\[
 \begin{split}
 h&=\frac{\sqrt q\,|0\rangle_E-i\sqrt u\,|12\rangle_E}{\sqrt{u+q}},\\
 w_{k,-}&\quad(3\le k\le d),\\
 |kl\rangle_E&\quad(3\le k<l\le d).
 \end{split} \tag{11}
\]
Indeed \(h\perp g_+\); the two \(w\) families are orthogonal to each other, and all remaining wedge coordinates are disjoint from these and the first two flags. The dimensions sum correctly: the complement has \(1+\binom d2\) flags and the listed kernel has \(1+m+\binom m2\).

Let
\[
                         H=\frac{4u q}{u+q}.
\]
In the basis (11) the compressed complementary outputs of \(\rho_-\) and \(\rho_R\) are **diagonal**, with weights
\[
 \begin{array}{c|cc}
 \text{kernel coordinate}& \Lambda^c(\rho_-)&\Lambda^c(\rho_R)\\ \hline
 h & H & H/4\\
 w_{k,-}\quad(m\text{ coordinates}) & q & q/m\\
 |kl\rangle_E\quad(\binom m2\text{ coordinates})&0&2q/m .
 \end{array} \tag{12}
\]
Here and below the column notation means compression of the indicated operator to that kernel. To verify the first column of (12), (10) shows that \(g_-\) has projection onto \(h\) of magnitude \(2\sqrt{u q/(u+q)}\), while all \(w_{k,-}\) are already in the kernel. The corresponding signal vectors in (10) are orthogonal, so the compressed matrix is diagonal, with stated weights.

For the second column it suffices to consider a single \(e_l\) with \(l\ge3\). Its identity-Kraus term is \(\sqrt u\,e_l\otimes|0\rangle_E\), whose projection into \(h\) has squared norm \(u q/(u+q)=H/4\). The terms from \((1,l),(2,l)\) have signal vectors \(\sqrt q\,e_1,\sqrt q\,e_2\) and environment flags \(|1l\rangle_E,|2l\rangle_E\). Their common projection onto \(w_{l,-}\) has total squared norm \(q\), with a signal vector in the first coordinate plane. The remaining terms \((k,l)\) or \((l,k)\), \(k\ge3,\ k\ne l\), have environment flags \(|\min(k,l),\max(k,l)\rangle_E\) and distinct orthogonal signal vectors \(\pm\sqrt q\,e_k\); they contribute weight \(q\) on each such flag. The three described kinds of projected signal vectors are mutually orthogonal (respectively \(e_l\), a vector in the first plane, and \(e_k,\ k\ge3,\ k\ne l\)), so there are no offdiagonal compressed entries. Averaging uniformly over \(l\) gives the \(q/m\) and \(2q/m\) entries of (12). This establishes the exact compression, including the multiplicity factors. The compressed output of \(\rho_+\) is zero by definition of the kernel.

## 4. A singular Fisher witness and the polynomial

Fix \(s\in(0,1)\) for now and let
\[
  \tau_s=s\rho_-+(1-s)\rho_R,\qquad
  \sigma_{\epsilon,s}=(1-\epsilon)\rho_++\epsilon\tau_s,\quad
                                     0<\epsilon<1/2.
 \tag{13}
\]
These are faithful input backgrounds for every positive \(\epsilon\) and \(s\in(0,1)\), since the three projectors span the input and have strictly positive population on their subspaces. Use a fixed real tangent
\[
        X=c_1\rho_-+c_2\rho_R-(c_1+c_2)\rho_+,\qquad c_1,c_2\in\mathbb R .
 \tag{14}
\]
It is Hermitian and traceless. For every fixed faithful background, both signs of a sufficiently small perturbation along \(X\) are allowed. No positive and negative perturbation is taken on a rank-deficient input.

For \(0<s<1\), (9) and (12) give strictly positive compressions of \(\Lambda(\tau_s)\) and \(\Lambda^c(\tau_s)\) on their respective pure-output kernels. Therefore the singular Fisher lemma (7) applies to both outputs of (13) with variations \(\Lambda(X)\), \(\Lambda^c(X)\). We obtain
\[
 \begin{split}
 \lim_{\epsilon\downarrow0}\frac{\epsilon}{q}
      g_{\Lambda(\sigma_{\epsilon,s})}(\Lambda(X))
    &=\frac{((z+1)c_1+c_2)^2}{1+zs},\\
 \lim_{\epsilon\downarrow0}\frac{\epsilon}{q}
      g_{\Lambda^c(\sigma_{\epsilon,s})}(\Lambda^c(X))
    &=\frac{z}{z+1}\frac{(4c_1+c_2)^2}{1+3s}
       +\frac{(m c_1+c_2)^2}{1+(m-1)s}
       +(m-1)\frac{c_2^2}{1-s}.
 \end{split} \tag{15}
\]
Here each term follows directly from its compressed diagonal weights. For example the \(h\) background is \(q[z/(z+1)](1+3s)\), and its variation is \(q[z/(z+1)](4c_1+c_2)\), giving the first environment summand. The \(m\) equal \(w\) coordinates have background \(q[s+(1-s)/m]\), variation \(q[c_1+c_2/m]\), and together give the second. The \(\binom m2\) upper wedge coordinates have background \(2q(1-s)/m\), variation \(2q c_2/m\); summing yields the last factor \(m-1\). The sign of \(c_2\) is unrestricted.

All expressions on the right sides of (15) extend continuously to \(s=0\) because \(z>0\) and \(m\ge2\). We only use this continuity to identify parameters with a positive difference, then take \(s>0\) small; no input at \(s=0\) is perturbed in a direction violating positivity. At \(s=0\) the limiting scaled difference is
\[
 \begin{split}
 D_z(c_1,c_2)
 &:=((z+1)c_1+c_2)^2
    -\frac{z}{z+1}(4c_1+c_2)^2
    -(m c_1+c_2)^2-(m-1)c_2^2\\
 &=A c_1^2+2B c_1 c_2-C c_2^2, \tag{16}\\
 A&=(z+1)^2-m^2-\frac{16z}{z+1},\\
 B&=z+1-m-\frac{4z}{z+1},\qquad
 C=m-1+\frac{z}{z+1}>0.
 \end{split}
\]
Set \(c_1=1,\ c_2=B/C\). This optimizes the concave quadratic in \(c_2\), giving \(D_z=A+B^2/C\). Direct multiplication simplifies the sign test to
\[
 \begin{split}
 (z+1)(AC+B^2)
    &=(m+1)z^3+(m-6)z^2-(m-1)(m^2+9)z-m(m-1)^2\\
    &=p_m(z). \tag{17}
 \end{split}
\]
The identity may also be checked by expanding the \(2\times2\) determinant of the quadratic form in (16). Thus \(D_z(1,B/C)>0\) exactly when \(p_m(z)>0\).

We emphasize the logical order: (16)–(17) establish strict positivity of the **limiting coefficient at \(s=0\)** for prescribed channel parameters with \(p_m(z)>0\). By (15)'s continuous formulas choose a fixed \(s\in(0,1)\) sufficiently close to zero so that the difference of their two right sides is still positive. Then by (7) choose a fixed sufficiently small \(\epsilon>0\) for which the actual BKM Fisher difference of the two faithful outputs is positive. With this fixed \(\epsilon,s\), the input \(\sigma_{\epsilon,s}\pm\delta X\) is a positive trace-one ensemble for sufficiently small \(\delta>0\), and we have not exchanged a perturbation limit with a singular positivity boundary.

### 4.1. Conversion to strictly positive private information

Since \(0<x<1\), the Kraus operators (8) are linearly independent, and a full-rank input has full-rank complementary output in this Kraus flag space: for a nonzero environment coefficient vector \(\eta\), its quadratic form is the Hilbert--Schmidt norm squared of the corresponding nonzero Kraus combination multiplied by \(\sigma_{\epsilon,s}^{1/2}\). The receiver output is positive as well, either by the same support argument or directly from (1) on a full-rank input with \(u>0\). Thus entropy is smooth at both fixed average outputs.

Let the two input states be \(\sigma_{\epsilon,s}\pm\delta X\) with equal probability. Their private information \(\chi_B-\chi_E\), in bits, has expansion
\[
 \frac{\delta^2}{2\ln2}
 \big[
   g_{\Lambda(\sigma_{\epsilon,s})}(\Lambda(X))-
   g_{\Lambda^c(\sigma_{\epsilon,s})}(\Lambda^c(X))
 \big]+o(\delta^2).
 \tag{18}
\]
Indeed the linear terms cancel on averaging the two entropy Taylor expansions, and the second derivative is the negative BKM form (6). The average output is exactly the unperturbed one because the channel is linear. For the chosen \(\epsilon,s\) the coefficient in square brackets is strictly positive. A sufficiently small nonzero \(\delta\), also small enough for both input states to remain positive, therefore gives strictly positive one-use private information. The ordinary regularized private coding theorem [6] gives \(P(\Lambda_{d,x})>0\).

### 4.2. Unassisted quantum-capacity positivity via the support-block theorem

We do not infer quantum positivity from private positivity for a generic channel. Instead we use the precisely proved support-block activation theorem of [3, Theorem 1 and §4.1], extending Zhu--Wang's dephased-erasure mechanism [2]. Its hypothesis is a pure input \(g\), an orthogonal input \(h_0\), and a nonzero coherent block of \(\Lambda(|g\rangle\langle h_0|)\) from the kernel to the support of \(\Lambda(|g\rangle\langle g|)\) (equivalently the indicated matrix element is nonzero). Under that hypothesis the channel universally activates every channel with positive private capacity, in the form of finite-block unassisted quantum positivity; taking the same channel in both factors then implies its own quantum capacity is positive.

The required hypothesis here is immediate with concrete witnesses, independently of our Fisher background. Take \(g=f_+\), \(k=f_-\), \(h_0=e_3\). They are mutually orthonormal; \(k\) spans the output kernel for \(\rho_+\) and \(h_0\) belongs to the support. Since the transpose of \(|f_+\rangle\langle e_3|\) is \(|e_3\rangle\langle f_-|\), equation (1) gives
\[
  \Lambda(|f_+\rangle\langle e_3|)
       =u|f_+\rangle\langle e_3|-q|e_3\rangle\langle f_-|.
 \tag{19}
\]
Thus its coherent block from \(f_-\) to \(e_3\) is \(-q\ne0\). This is exactly the restriction verified for every \(d\ge3,\ x>0\) in [3, §4.1]. More explicitly their dephased-erasure reduction has nonzero excitation survival \(q\) and coherence magnitude \(q\), with ratio parameter \(\eta=q>0\), and therefore their finite-block protocol applies. Equivalence of the positivity of \(P\) and \(Q\) for this family is a prior theorem of [3], not a general assumption about channels.

Combining (18) with that theorem gives \(Q(\Lambda)>0\) whenever \(p_m(z)>0\) and \(0<x<1\). The finite block may depend on the channel parameters; no uniform blocklength or asymptotic rate estimate is asserted. At \(x=0\), \(\Lambda\) is the identity so \(Q=P=\log_2 d\), completing the identity endpoint.

## 5. The exact root interval, a simple uniform lower bound, and asymptotics

For \(m\ge2\), the polynomial (2) has a positive leading coefficient, strictly negative coefficient of \(z\), strictly negative constant, and middle coefficient of either sign or zero. Its nonzero coefficients in descending order have exactly one sign change. Descartes' rule therefore gives exactly one positive root (existence also follows since its value at zero is negative and it tends to infinity). Moreover exact evaluations give
\[
 p_m(m-1)=-16(m-1)^2<0,\qquad
 p_m(m+1)=4\{m(m-2)(m+1)+1\}>0. \tag{20}
\]
Thus \(m-1<z_m<m+1\), and \(p_m(z)>0\) for every \(z>z_m\). Since \(z=u/q=(m+1)(1-x)/x\) strictly decreases in \(x\in(0,1)\), this condition is exactly \(x<x_m\). The strict upper sign in (20) implies \(x_m>1/2\) in every dimension \(d\ge4\). This and §4 prove (4).

A simple uniform noise improvement follows by testing \(x_0=1/2+1/(32d)\). With \(d=m+2\), its corresponding \(z_0=(m+1)(16m+31)/(16m+33)\). Multiplying the exact polynomial evaluation by the positive common denominator gives, with \(a=m-2\ge0\),
\[
 \begin{split}
 (16m+33)^3p_m(z_0)
  &=15360a^6+258112a^5+1700736a^4+5460284a^3\\
  &\quad+8464680a^2+5002304a+36272>0 .
 \end{split} \tag{21}
\]
This is an identity of polynomials in the integer variable \(a\), verifiable by expanding (2); every coefficient is positive. Hence \(z_0>z_m\) and \(x_0<x_m\). In particular the claimed simple rational improvement applies also at its endpoint \(x=x_0\).

For the asymptotic behavior put \(z_m=m-1+\delta_m\), with \(0<\delta_m<2\) from (20). The exact derivative values are
\[
 \begin{split}
 p_m'(m-1)&=2(m-3)(m-1)(m+4),\\
 p_m''(m-1)&=2(3m^2+m-9)>0 .
 \end{split}
\]
The second derivative is increasing on \(z\ge m-1\). For \(m\ge4\), convexity and the root equation imply
\(0<\delta_m\le 16(m-1)^2/p_m'(m-1)=O(1/m)\).
Taylor expansion of the cubic at \(m-1\) is exact:
\[
 0=-16(m-1)^2+
       2(m-3)(m-1)(m+4)\delta_m
       +(3m^2+m-9)\delta_m^2+(m+1)\delta_m^3 .
\]
Since the last two terms are \(O(1)\) using the preceding bound, dividing by the derivative of order \(m^3\) gives
\[
             \delta_m=
        \frac{8(m-1)}{(m-3)(m+4)}+O(m^{-3})
                =\frac8m+O(m^{-2}).
\]
Consequently
\[
 x_m=\frac{m+1}{2m+\delta_m}
     =\frac12+\frac1{2m}-\frac2{m^2}+O(m^{-3})
     =\frac12+\frac1{2d}-\frac1{d^2}+O(d^{-3}).
\]
This proves (5) with a controlled elementary asymptotic. It concerns a specific proven positivity bound and does not purport to describe the true large-dimensional capacity threshold.

For \(d=3\), the corresponding \(m=1\) compressed problem degenerates (no remaining wedge coordinates \(kl\)), and the all-higher-dimensional polynomial argument is not invoked. Indeed the unique-root-in-\((m-1,m+1)\) proof above uses \(m\ge2\). The exact qutrit zero-capacity threshold \(1/2\) from [1–3] stands unchanged.

## 6. Scope, prior work and exact distinctions

The original dimension-dependent noisy Werner--Holevo capacity problem is discussed in Karimipour [4]. His earlier numerical and analytic coherent-information thresholds are not quantum capacity converses. He [5] already disproved the maximally-mixed-threshold interpretation using real-coordinate logical inputs with noise below \(1/2\) (e.g., \(1/2-1/(d-1)\) in his large-dimensional theorem). His actual paper explicitly does not claim an exact quantum threshold. Our earlier [3] used a real diagonal small-population private witness, obtained strict positivity throughout \(x<1/2\) for all \(d\ge3\), and converted it by the support-block activation theorem to unassisted quantum positivity. Here a different **complex** singular background has a missing receiver line and an explicit family of complementary missing modes. Their leading Fisher competition yields (2), permitting strict positivity beyond \(1/2\) in every higher dimension and hence a qualitative dimension distinction from the qutrit theorem. We credit the original BKM Hessian and private coding machinery, the earlier support activation result and all exact real-witness antecedents.

Hirche [1] determines the zero-private threshold for the qutrit family, building on Zhu--Wang's exact signed lift; our result is not a higher-dimensional upper or converse extension of that result. The current orthogonally covariant channel manuscript [7] discusses the qutrit phase interval and related capacity bounds, not the above higher-dimensional complex singular-background positivity. The larger-dimensional zero-capacity location, sharpness of this new sufficient bound, one-use coherent information in this interval, and quantitative achievable rates remain open here. In particular no antidegradability or observable-shadow upper is substituted for a quantum-capacity threshold.

Actual primary literature was directly inspected, including He WRS-P005685 (whose abstract and theorem use noise strictly below \(1/2\)), Zhu–Wang's self-activation antecedent as credited and extended in [3], and Hirche's exact qutrit scope. Focused current primary-source and repository checks, the full WRS index (14,045 records), and the live AIRR index (5,284 records) found no matching higher-dimensional above-half positivity theorem. Two independent cold mathematical reviews reconstructed the complete proof, including the singular BKM compression, cubic identity and finite support activation, without finding a gap. An accompanying exact symbolic diagnostic checks fifteen rational circular Kraus compressions in dimensions four through eight, the polynomial identity and rational inequalities. It is a finite consistency check, not the proof of the all-dimensional theorem.

## References

[1] C. Hirche, *Quantum estimation, channel orders, and private capacity*, [arXiv:2610.03706v1](https://arxiv.org/abs/2610.03706), October 2, 2026, Theorem 5.1, exact qutrit private-capacity and antidegradability thresholds.

[2] C. Zhu and X. Wang, *Quantum incapacity from observable shadows*, [arXiv:2607.24693v3](https://arxiv.org/abs/2607.24693v3), October 5, 2026 revision, Theorem S17, Propositions S18–S19, Lemma S20 (universal activation of the fixed qutrit and private-to-coherent-information conversion). The present paper uses the explicit generalized support theorem in [3], not an unproved generic private-to-quantum implication.

[3] *Exact quantum-capacity threshold of the noisy qutrit Werner–Holevo channel, and a universal support-block activation criterion*, [immutable proof](https://github.com/blakestone-x/math/blob/538e590e79310721a56b9e812a8cdb4d129b4590/Quantum-Information/ZhuWang-Hirche-Karimipour-NoisyWernerHolevo-ExactQutritQuantumThreshold-UniversalSupportActivation-AllDimensionsLower-20270101/paper.pdf), 2027. Theorem 1, Theorem 2 and §4.1 (all-dimensional concrete support-block restriction and finite self-activation), §4.2 strict positivity below one half. This actual prior theorem is invoked in §4.2.

[4] S. Roofeh and V. Karimipour, *The noisy Werner–Holevo channel and its properties*, [arXiv:2402.07700v5](https://arxiv.org/abs/2402.07700), noisy Werner–Holevo family and capacity questions, §6.3 following Eq. (89).

[5] Z. He, *Biased logical qubits above the maximally mixed threshold of noisy Werner–Holevo channels*, [WRS-P005685 v1, actual PDF](https://worldresearchstate.com/research/papers/WRS-P005685/v/1/paper.pdf). Prior exact real two-coordinate/dephrasure lower witnesses, including \(x=1/2-1/(d-1)\) at sufficiently large dimension.

[6] I. Devetak, *The private classical capacity and quantum capacity of a quantum channel*, IEEE Trans. Inf. Theory 51 (2005), 44–55, [arXiv:quant-ph/0304127](https://arxiv.org/abs/quant-ph/0304127). Operational private and coherent-information coding theorems.

[7] Bhalerao, Bhatia and Leditzky, *On the capacities of orthogonally covariant quantum channels*, [arXiv:2612.25015](https://arxiv.org/abs/2612.25015), December 2026, especially §8.3 noisy qutrit family and credited Hirche threshold.

