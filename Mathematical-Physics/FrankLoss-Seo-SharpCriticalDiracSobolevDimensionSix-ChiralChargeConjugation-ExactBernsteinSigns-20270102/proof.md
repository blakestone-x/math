# The sharp critical Dirac–Sobolev inequality in dimension six

**Verified separate theorem, 2027-01-02.** Extends the published low-dimensional theorem of Seo and the independently audited dimension-five quaternionic proof, using a chiral antiunitary completion and a new exact rational certificate.

## 1. Sharp theorem

With irreducible complex Clifford matrices \(c_j\) acting on \(\mathbb C^8\), \(D_6=\sum_{j=1}^6c_j\partial_j\), and the distributional space \(\mathcal X_6=\{\psi\in L^{12/5}:D_6\psi\in L^{12/7}\}\), one has
\[
 \boxed{\|D_6\psi\|_{12/7}\ge
            (3645\pi^4/16)^{1/6}\|\psi\|_{12/5}.}
 \tag{1}
\]
The constant is sharp. Exactly the optimizers are the two families
\[
 \frac{\eta}{(\sigma^{12/5}+|x-x_0|^{12/5})^{5/2}},
 \qquad
 \frac{c(x-x_1)\eta}{(|x-x_1|^{12/5}+|\alpha x+\beta|^{12/5})^{5/2}},
 \tag{2}
\]
where \(0\ne\eta\in\mathbb C^8,\ \sigma>0,\ x_0,x_1,\beta\in\mathbb R^6,\ \alpha\ge0,\ \alpha x_1+\beta\ne0\) with the appropriate parameters in each family.

The exact low-dimensional result [S26] J. Seo, *Sharp Dirac–Sobolev inequalities in low dimensions*, arXiv:2611.37607v1, https://arxiv.org/html/2611.37607v1, establishes dimensions 2, 3, 4, and Remark 5.8 explicitly identifies the missing spinor dimension count at dimension six. The corrected sharp scalar Talenti candidate (after the original Frank–Loss Killing-spinor extremizer conjecture was disproved) is therefore proved in this separate dimension. No claim is made here for any \(d\ge7\).

## 2. Imported exact machinery and the new chiral completion

[D5] Companion *The sharp critical Dirac–Sobolev inequality in dimension five*, published immutable https://github.com/blakestone-x/math/blob/7672de2dbd5dd168aacd587543cac905da3ea338/Mathematical-Physics/FrankLoss-Seo-SharpCriticalDiracSobolevDimensionFive-QuaternionicFierzDivergence-ScalarTalentiOptimizer-20270102/proof.md (proof blob 6f02f5b7286d186540b0141fd407cd0945f0a91b, checker 5216fd261da4ca96cbfa0268ea0f733791ad0264); its §§2,4 give the analytic framework of Seo and general polarized divergence identity (with the dimension symbol kept general in that derivation). Its specific dimension-five sign certificate is not imported for dimension six.

Use the identical conventions and notation of [S26] §§2,4–6 and [D5] §§2,4: normalized coupled minimizer pair
\(D_dU=|V|^{q_d-2}V,\ D_dV=|U|^{q_d-2}U\), with
\(I=\int|U|^{q_d}=\int|V|^{q_d}=Q_d(U)^d\), \(Q_d=\|D_d\psi\|_{p_d}/\|\psi\|_{q_d}\). Seo Proposition 2.2 gives norm attainment for all dimensions and Lemma2.3 gives normalization. Lemma2.5 gives the scalar Talenti sharp candidate upper bound \(S_d\), with
\[
 S_d=d\left(\frac{|S^{d-1}|}{q_d}\mathrm B((d-1)/2,(d+1)/2)\right)^{1/d}.
\]
The conformal quantities \(\rho,a,\lambda,H,J,w,\gamma,B,X,T_H,T_J,T,r,\Theta,E_0,E_1,h,\mu,\omega,V_0\) are exactly those in [D5] §2 (= [S26] formulas4.10,4.17,4.21,4.24). In particular
\[
 m=a(1-a),\quad z=1-2a,\quad r=m-|B|^2,\quad
 X=\lambda^{-1}\nabla a+2B/d,\quad
 \Theta=|X|^2+4r/d^2,\quad E_0=T-d(d-1)\gamma^2\Theta,
\]
\[
 T=T_H+T_J,\quad
 T_H=\lambda^{-1}|\mathcal TH|^2,\quad T_J=\lambda^{-1}|\mathcal TJ|^2,
\]
\[
 E_1=(1-\tfrac{d-1}{\omega}(1-a)h)T_H
 +(1+\tfrac{d-1}{\omega}ah)T_J+\eta_1\Theta,\quad
 \eta_1=-\tfrac{d-1}{2\omega}(h'-2d\gamma h)-d(d-1)\gamma^2 .
 \tag{3}
\]
All actual general-dimensional analytic inputs in [S26] (Lemmas4.1–4.7, Proposition5.1, Lemma5.2, Proposition6.1) apply to \(d\ge3\), as verified in [D5]. In particular their regularity/integrability bounds and divergence lemma are valid, and the mass inequality reads, for \(\int E_0\,d\mu\ge0\), \(s=(\mu(\mathcal O)/V_0)^{1/d}\ge1\),
\[
 \frac{d-1}{d}\left(\frac I{S_d^d}-1\right)V_0
 \ge \frac{d-1}{d}[(1+\kappa)s^{d-2}-\kappa s^d-1]V_0
                      +\int(E_1+\kappa E_0)\,d\mu
 \quad(\kappa\ge0).
 \tag{4}
\]
If \(I\le S_d^d\) then \(s^d\le\omega=2S_d^d/V_0\). Exact separate twistor bounds from Lemma5.2 are
\[
 T_H\ge A_H|X|^2,\quad T_J\ge A_J|X|^2,\quad
 A_H=\frac{d(1+2a\gamma)^2}{4(d-1)a},\quad
 A_J=\frac{d(1-2(1-a)\gamma)^2}{4(d-1)(1-a)} ,
 \tag{5}
\]
for \(0<a<1\); \(T\ge c_T|X|^2\), \(c_T=\frac d{4(d-1)}(1/m+4\gamma^2)\).

We now establish the new dimension-six completion. All spinor inner products are real parts of complex Hermitian products. Use the standard Hermitian Pauli Clifford system
\[
 \gamma_{2k-1}=\sigma_z^{\otimes(k-1)}\otimes\sigma_x\otimes I^{\otimes(3-k)},
 \quad
 \gamma_{2k}=\sigma_z^{\otimes(k-1)}\otimes\sigma_y\otimes I^{\otimes(3-k)}
 \quad(k=1,2,3),\qquad c_j=i\gamma_j .
\]
The complex representation is irreducible, and any other irreducible complex representation is unitarily equivalent (the complex even-dimensional Clifford algebra is the full matrix algebra). Let \(\Gamma=i^3c_1\cdots c_6\) be chirality, with orthogonal half-spin spaces \(\Sigma^\pm\) of complex dimension four, real dimension eight. Each \(c_j\) exchanges them.

Define the antiunitary map \(Kz=\gamma_2\gamma_4\gamma_6\overline z\). Its unitary matrix \(M=\gamma_2\gamma_4\gamma_6\) is purely imaginary; \(M^2=-I\), so \(K^2=M\bar M=I\). It anticommutes with each real gamma and commutes with each imaginary gamma before conjugation; after conjugation and multiplication by \(i\), this gives \(Kc_j=c_jK\) for every \(j\). Thus \(K\) and \(iK\) are symmetric real orthogonal involutions, each commuting with all Clifford generators; they anticommute with one another because \(K i=-iK\). They both exchange the chiralities, since conjugation of the coefficient \(i^3\) in \(\Gamma\) changes its sign and they commute with the six generators.

For any nonzero \(V\) in one chiral half, the eight vectors
\[
 c_1V,\ldots,c_6V,\ KV,\ iKV
 \tag{6}
\]
are a real orthogonal basis of the other half, of common norm \(|V|\). The six Clifford vectors are orthogonal by skew-adjointness and anticommutation. \(KV,iKV\) are mutually orthogonal in the real scalar product. For \(Q=K,iK\) one has \(Q^*=Q\), \(Qc_j=c_jQ\), and \(Qc_j\) real skew, so
\(\langle c_jV,QV\rangle=\langle Qc_jV,V\rangle=0\).
For a chiral coupled pair, \(U\) lies in one half and \(V\) in the opposite, and hence with \(Q_1=K,Q_2=iK\)
\[
 t_i=\rho^{-2}\langle U,Q_iV\rangle
        =\lambda\langle H,Q_iJ\rangle,\qquad
 r=t_1^2+t_2^2,\qquad
 \left\|t_1Q_1+t_2Q_2\right\|=\sqrt r.
 \tag{7}
\]
The first identity for \(r\) is the real Parseval identity in (6), divided by \(\rho^4\); the norm follows from the symmetric anticommuting involutions. Thus the unrepresented Fierz remainder is exactly exhausted by two bilinear components, not an uncontrolled nonnegative defect.

Both maps satisfy the general hypotheses for the polarized calculation of [D5] §4, namely \(Q^*=\epsilon Q,\ Qc_j=\epsilon c_jQ\) with \(\epsilon=+1\), real orthogonality, and \(\langle c_jW,QW\rangle=0\). To explicitly verify the applicability to this different Clifford type, the exact equations for Seo's auxiliary spinors are
\[
 D\Phi_1=-d\gamma c(\nabla a)\Phi_1+\lambda(1+2a\gamma)\Phi_2,
 \quad
 D\Phi_2=-d\gamma c(\nabla a)\Phi_2+\lambda(1-2(1-a)\gamma)\Phi_1 .
\]
For either \(Q\), the second equation after applying \(Q\) has the same derivative term and coupling sign \(\epsilon=1\);
\(\langle\Phi_2,Q\Phi_1\rangle=\langle\Phi_1,Q\Phi_2\rangle\).
All mixed products involving \(\langle c_jW,QW\rangle\) vanish. Therefore the polarized Dirac-product coefficient is exactly \(\mathcal K t\), not its negative, with \(\mathcal K=(1+2a\gamma)(1-2(1-a)\gamma)+d^2\gamma^2|\lambda^{-1}\nabla a|^2\). The flux uses the same anticommutator \(c_jc(\nabla a)+(c_jc(\nabla a))^*=-2\partial_j a\), so the general formulas (19)–(24) of [D5] apply with this symmetric commuting \(Q\). Summing the two polarizations and using (7), the exact bound (26) of [D5] holds unchanged:
\[
 \begin{split}
 \operatorname{div}_\mu Y\ge&-(\sqrt r+2r)T
       -d^2\gamma^2r|X|^2+4(d-2)\gamma^2rX\cdot B\\
 &+4c_0 z\gamma r-4\gamma^2mr+(16c_0+4)\gamma^2r^2,
 \qquad c_0=(d-1)/d,
 \end{split}
 \tag{8}
\]
where \(Y=\sum_i(t_i\lambda^{-1}\nabla t_i-4\gamma t_i^2B)\).
The derivation of (8) used only \(r=\sum t_i^2\) and the norm identity (7), not the number or the skew type of the \(Q_i\). Specifically the mixed term satisfies \(2|\sum t_i\lambda^{-1}\langle\mathcal TH,Q_i\mathcal TJ\rangle|\le\sqrt r\,T\) by that norm identity. The remaining algebra is dimension-explicit in [D5] §4 (23–26). The same integrability proof applies: \(|\nabla t_i|\lesssim|\nabla Z|/\rho\), \(\lambda^{d-2}/\rho^2\le\rho^{-2/(d-1)}\); the factor \(\gamma rB\) has cubic vanishing in the vanishing spinor and extends \(C^1\) against the endpoint fractional power \(|U|^{2/(d-1)}\) or \(|V|^{2/(d-1)}\). Thus Seo Lemma4.4 gives \(\int\operatorname{div}_\mu Y\,d\mu=0\). At \(a=0,1\), \(X,B,r=0\) and the divergence is the nonnegative sum of the squared conformal gradients of the \(t_i\). The pointwise inequalities below are invariant under \(U\leftrightarrow V\) (the \(Q_i\) are symmetric, so both \(t_i\) unchanged), hence restrict to \(0<a\le1/2\).

## 3. Exact dimension-six scalar certificate

For \(d=6\),
\[
 S_6^6=3645\pi^4/16,\quad V_0=(6/2)^6|S^6|,\quad
 \omega=75\pi/128,\quad 1840/1000<\omega<1841/1000.
 \tag{9}
\]
These follow from the elementary sphere areas and Beta function in (6). In particular \(|S^5|=\pi^3\), \(|S^6|=16\pi^3/15\), \(\mathrm B(5/2,7/2)=3\pi/256\). The rational bounds are certified by alternating arctangent sums as in [D5].

We prove
\[
 0\le h\le\omega-1,\qquad \eta_1\ge5/2\quad(0<a\le1/2).
 \tag{10}
\]
Set \(\xi=(a/(1-a))^{1/5}\) so \(a=\xi^5/(1+\xi^5)\), \(\gamma=(1-\xi)(1+\xi^5)/(2(1+\xi^6))\), and \(w=(1+\xi^5)^6/(1+\xi^6)^5\). Concavity follows by direct exact differentiation: the factored denominator of \(-w''(a)\) is \(5\xi^4(1+\xi^2)^7(\xi^4-\xi^2+1)^7\); all ordinary Bernstein coefficients of its numerator on \([0,1]\) are positive, minimum \(1586363641665/443749076323\). Thus Seo Lemma4.7 gives the bounds on \(h\).

Eliminate \(h'\) using its ODE \(-zh-(2/6)mh'=w-\omega\). From (3), the assertion \(\eta_1\ge5/2\) is equivalent for \(0<a<1/2\) to \(h\ge L\) where
\[
 L=(\omega-w+\omega m(1/3+4\gamma^2))/(z+4m\gamma).
\]
The residual \(3(\omega-w-zL)/m-L'\) has factored denominator
\[
 15(\xi-1)^2(\xi+1)^2(\xi^2+1)^5
 (\xi^2-\xi+1)^2(\xi^2+\xi+1)^2
 (\xi^4-\xi^2+1)^5(\xi^4-\xi^3+\xi^2-\xi+1)>0
\]
on \(0<\xi<1\). Its numerator is degree 46 and affine in \(\omega\). Ordinary Bernstein coefficients at the two endpoints in (9) have strictly positive minima \(140624864/46834095\), \(655388798/234170475\). Thus the residual is nonnegative, and the ODE integrating-factor argument of [D5] §5 gives \(h\ge L\) from the endpoint \(h(0)=L(0)=\omega-1\), since \((m^3(h-L))'\ge0\). At \(a=1/2\) the eta estimate follows by continuity. This proves (10).

We now prove the two pointwise signs
\[
 \tfrac32 E_0+\operatorname{div}_\mu Y\ge0,\qquad
 E_1+\tfrac{29}{20}E_0+\tfrac35\operatorname{div}_\mu Y\ge0 .
 \tag{11}
\]
The derivation is exactly (34)–(36) of [D5] with the dimension and scalar constants changed, and is included for precision. Write \(A=3/2,\ c_T=\frac3{10}(1/m+4\gamma^2)\). From (8),(5),
\[
 A E_0+\operatorname{div}_\mu Y\ge C|X|^2-D|X|+E,
\]
where
\[
 C=(A-\sqrt r-2r)c_T-\gamma^2(30A+36r),\quad
 D^2=(16\gamma^2r)^2(m-r),\quad
 E=4r(c_0z\gamma-c_0 A\gamma^2-m\gamma^2+(4c_0+1)\gamma^2r).
 \tag{12}
\]
The coefficient \(A-\sqrt r-2r\ge1/2>0\) ensures valid use of (5).
 
For the second sign let \(k=29/20,\ b=3/5,\ G=5/2-30k\gamma^2\).
By (9)–(10) its two twistor coefficients before divergence are at least \(w_H=1+k-(4205/1841)(1-a)\) and \(w_J=1+k\), since \(5h/\omega\le5(\omega-1)/\omega<4205/1841\). Set \(W=w_H-b(\sqrt r+2r), W_J=w_J-b(\sqrt r+2r)\). Then, provided \(W,W_J\ge0\),
\[
 E_1+k E_0+b\operatorname{div}_\mu Y\ge
  W(T_H-A_H|X|^2)+W_J(T_J-A_J|X|^2)+C|X|^2-D|X|+E
\]
with
\[
 C=WA_H+W_JA_J+G-36b\gamma^2r,\quad
 D^2=(16b\gamma^2r)^2(m-r),
\]
\[
 E=G r/9+b(4c_0z\gamma r-4m\gamma^2r+(16c_0+4)\gamma^2r^2).
 \tag{13}
\]
This follows by direct substitution of (8),(3) and \(|X\cdot B|\le|X|\sqrt{m-r}\). Dimension-six signs are certified by a new exact arithmetic table, not inferred from dimension five.

Write \(x=(a/(1-a))^{1/10}\in(0,1]\), \(r=mu^2\) with \(u\in[0,1]\), and \(p=x^8-x^6+x^4-x^2+1,\ q=x^8-x^4+1\). Thus \(a=x^{10}/(1+x^{10})\), \(\gamma=(1-x^2)(1+x^{10})/(2(1+x^{12}))\), \(\sqrt r=x^5u/(1+x^{10})\). Both \(p=(1+x^{10})/(1+x^2)\) and \(q=(1+x^{12})/(1+x^4)\) are positive. Use ordinary Bernstein coefficients on the unit square as in [D5] formula (37): for \(P(x,u)=\sum c_{ij}x^iu^j\) of bidegree \((N,M)\) they are
\[
 b_{\ell k}=\sum_{i\le\ell,j\le k}c_{ij}
        \frac{\binom{\ell}{i}}{\binom Ni}\frac{\binom{k}{j}}{\binom Mj}.
\]
All positive coefficients prove strict positivity (positive partition of unity). One single dyadic split \(x\in[0,1/2]\cup[1/2,1]\) is used for \(C\) in (13); in that row take the minimum of the Bernstein coefficients after the two affine coordinate substitutions, both exact rational. The table contains the denominator, the explicit nonnegative factor divided out of the numerator, and the smallest of all residual Bernstein coefficients.

| Expression | Denominator | Numerator factor removed | Min coefficient |
|---|---|---|---:|
| (12) C | \(20x^{10}(x^4+1)^2q^2\) | \(1\) | \(406374/135751\) |
| (12) E | \(12(x^2+1)^2(x^4+1)^2q^2p^2\) | \((x-1)^2u^2(x+1)^2x^{10}\) | \(5\) |
| (12) \(4CE-D^2\) | \(20(x^2+1)^2(x^4+1)^4q^4p^2\) | \((x-1)^2u^2(x+1)^2\) | \(15\) |
| (13) W | \(36820(x^2+1)^2p^2\) | \(1\) | \(685347/323\) |
| (13) \(W_J\) | \(20(x^2+1)^2p^2\) | \(1\) | \(15456/323\) |
| (13) C | \(368200x^{10}(x^4+1)^2q^2\) | \(1\) | \(324339965136836459731497/55930514473738043392\) (split) |
| (13) E | \(360(x^2+1)^2(x^4+1)^2q^2p^2\) | \(u^2x^{10}\) | \(25\) |
| (13) \(4CE-D^2\) | \(33138000(x^2+1)^2(x^4+1)^4q^4p^2\) | \(u^2\) | \(458175\) |

These definitions and the exact accompanying checker generate every polynomial and coefficient from rational expressions, without floating point. Each denominator has been checked as the exact factored denominator returned by symbolic arithmetic, and all are strictly positive on the stated parameter region. The quadratic forms in \(|X|\) are nonnegative by completion of the square; the second determinant is strictly positive whenever \(r>0\) (the removed factor is then positive), while for \(r=0\), \(C>0,D=E=0\). Thus (11) holds for \(0<a\le1/2\), with equality in its second inequality implying \(X=r=0\) and then \(T_H=T_J=0\) because both retained weights are strictly positive. At \(a=0,1\), the defect and \(X,B\) vanish, divergence is nonnegative, and both twistor weights in the second sign are strictly positive since \(1+k-4205/1841>0\). This completes the signs on \(\mathcal O\).

## 4. Sharpness for chiral and general spinors

Integrate (11) using the exact divergence vanishing to obtain
\(\int E_0\ge0,\ \int(E_1+\tfrac{29}{20}E_0)\ge0\).
For a nontrivial normalized chiral pair (4), if \(I>S_6^6\) the mass assertion is already true. Otherwise apply (4) with \(\kappa=29/20\). We have \(1\le s^6\le\omega<1841/1000\), hence \(s<111/100\). On that interval
\[
 (1+\kappa)s^4-\kappa s^6-1\ge0;
\]
the derivative changes sign at most once from positive to negative, the expression is zero at 1 and strictly positive at \(111/100\), both endpoint arithmetic assertions (including \((111/100)^6>1841/1000\)) in the exact checker. Consequently \(I\ge S_6^6\). If \(I=S_6^6\), its second integrated sign must be equality, forcing the continuous nonnegative pointwise expression in (11) to vanish on \(\mathcal O\). The strict properties of (13) show \(T=\Theta=0\), and the imported all-dimensional Seo Proposition 6.1 gives precisely the normalized Talenti/Kelvin orbit.

It remains to remove chirality. Seo Lemma5.5 is stated and proved for every even \(d\), giving for \(\psi=\psi_++\psi_-\) the lower bound \(Q_d(\psi)\ge\min Q_d(\psi_\pm)\) over nonzero components, by orthogonality, reverse Minkowski in exponent \(p_d/2<1\) and Minkowski in \(q_d/2>1\). A global minimizer exists (Seo Proposition2.2); one of its nonzero chiral components is also a global minimizer and normalizes by Lemma2.3 to the chiral coupled pair just treated. Thus the infimum is at least \(S_6\); the scalar Talenti trial attains it. This proves (1).

For equality of an arbitrary spinor, normalize it to \((U,V)\) via Seo Lemma2.3; then \(\int |U|^q=S_6^6\), \(V=|D U|^{p-2}DU\) since (4). If \(U\) is chiral the classification is already proved. Otherwise the precise equality conditions of Lemma5.5 (all even \(d\)) give \(Q(U_\pm^\mathrm{proj})=S_6\), \(|U_+^\mathrm{proj}|=\cos\theta\,|U|\), \(|U_-^\mathrm{proj}|=\sin\theta\,|U|\), and corresponding pointwise proportional derivative magnitudes, for some \(0<\theta<\pi/2\). Set \(U^{(+)}=U_+^\mathrm{proj}/\cos\theta,\ U^{(-)}=U_-^\mathrm{proj}/\sin\theta\), and \(V^{(\pm)}=|DU^{(\pm)}|^{p-2}DU^{(\pm)}\). As each chiral minimizer has \(\int|U^{(\pm)}|^q=S_6^6=Q(U^{(\pm)})^6\), its normalization in Lemma2.3 is already at this scale; equivalently its Euler–Lagrange equation has coefficient one. Thus the chiral pairs \((U^{(\pm)},V^{(\pm)})\) solve (4) with equality, \(T=\Theta=0\), and belong to the exact optimizer orbit of Seo Proposition6.1. The pointwise equality conditions and chiral orthogonality give \(|DU^{(+)}|=|DU^{(-)}|=|DU|\), and hence
\[
 U=\cos\theta\, U^{(+)}+\sin\theta\, U^{(-)},\quad
 V=\cos\theta\, V^{(+)}+\sin\theta\, V^{(-)}.
\]
Their common \(|U|,|V|\) imply the same \(\rho,a,\lambda\) for all three pairs, with \(\rho>0\) on all of \(\mathbb R^6\). Linearity of the twistor operator gives \(T=0\) for the full pair. Seo formula (4.13), with at least one of \(1+2a\gamma,1-2(1-a)\gamma\) nonzero (indeed their weighted sum is one), then gives \(X=0\). Since \(\lambda,a\) coincide with each chiral pair, \(X=0\) implies \(B=-d\lambda^{-1}\nabla a/2=B^{(+)}\), and the chiral pair has \(|B^{(+)}|^2=m\). Thus \(\Theta=0\) for the full pair. The all-dimensional classification Proposition6.1 yields exactly (2). This is Seo's Lemma6.2 recombination argument with dimension-six chiral sign theorem supplied here; no new equality mechanism is presumed.

## 5. Verification and scope

The accompanying exact certificate is /agent_notes/FrankLoss-Seo-DimensionSixDiracSobolev-ExactBernsteinSignCertificate.py (repository name \`check_bernstein.py\`). Actual independent local execution PASS (all 11 exact printed minima). It verifies every displayed factor denominator, rational \(\pi\) bound, ODE residual, Bernstein sign, and scalar volume endpoint without floating point. Independent audits completed: root and both prior/discovery peers each reconstructed the complete proof with HARD receipts. The root separately replayed the exact rational checker (all 11 minima, dyadic split, volume and π bounds, PASS); discovery independently constructed BigInt sign certificates. No gap found under the explicitly credited Seo and dimension-five inputs. This is a separate dimension theorem: the real eight-dimensional chiral completion is dimension-specific, and the certificate does not establish any other dimension.

Current external direct and independent native dual gate 2027-01-02 16:57–58 UTC, AIRR 5,406 / WRS 14,045 complete cached: no exact dimensions 6,7,8 sharp critical Dirac norm beyond Seo low dimensions was found; exact classical real/chiral Clifford facts and original lower-dimensional proof credited. Own actual canonical d28b6a865e8512f07b1731830781781db1c83dac no relevant Dirac–Sobolev sharp higher-dimensional theorem, as checked in [D5]. D5 actual immutable publication pinned above.