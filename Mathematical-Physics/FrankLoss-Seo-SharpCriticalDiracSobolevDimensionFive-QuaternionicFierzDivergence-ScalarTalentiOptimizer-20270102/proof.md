# The sharp critical Dirac–Sobolev inequality in dimension five

**Frozen after three independent mathematical and exact arithmetic gates, 2027-01-02.** This extends Juneyoung Seo's sharp dimensions \(2,3,4\) theorem to dimension \(5\) by an exact quaternionic completion of the missing spinor components and two certified scalar inequalities. No claim in dimensions \(d\ge6\).

## Abstract

Let \(D_5=\sum_{j=1}^5 c_j\partial_j\), where the \(c_j\) are irreducible complex skew-Hermitian Clifford matrices, acting on \(\mathbb C^4\). The sharp inequality is
\[
 \boxed{\quad \|D_5\psi\|_{5/3}\ \ge\
       \left(\frac{2500\pi^2}{9}\right)^{1/5}\|\psi\|_{5/2}.\quad}
 \tag{1}
\]
Its optimizers are exactly the scalar Aubin–Talenti spinors and their spinorial Kelvin transforms, with translations and dilations, as in the low-dimensional theorem of Seo. The constant is the sharp scalar Sobolev constant \(S_5\).

The missing algebraic identity in Seo's higher-dimensional analysis is repaired by two real antilinear quaternionic Clifford symmetries: the Weyl/Dirac spinor basis is completed by \(K V\) and \(iK V\), yielding a three-component bilinear defect. The polarized conformal Schrödinger–Lichnerowicz identities are valid for each of these three components with the *same* divergence signs. Their sum permits a dimension-five positivity argument. All scalar residual signs are rational polynomial inequalities after the substitution \(x=(a/(1-a))^{1/4}\); the proof includes a finite exact Bernstein certificate, reproduced by the accompanying script (no floating-point numerical checks are used).

## 1. Statement, setting and exact prior

Use the conventions of [S26], J. Seo, *Sharp Dirac–Sobolev inequalities in low dimensions*, arXiv:2611.37607v1 (27 Nov 2026), https://arxiv.org/html/2611.37607v1 and https://arxiv.org/pdf/2611.37607v1. The exponent definitions in general dimension are \(p_d=2d/(d+1)\), \(q_d=2d/(d-1)\); the space \(\mathcal X_d=\{\psi\in L^{q_d} : D_d\psi\in L^{p_d}\}\) uses distributional \(D_d\). In dimension five \(p=5/3,\ q=5/2\).

The original Frank–Loss conjecture asserted sharpness of the spherical Killing-spinor quotient. Wang–Zhang and Bieganowski–Mederski disproved that conjecture (exact antecedents cited in [S26] §1.1, including the explicit constant-direction scalar Talenti upper trial). Seo [S26] Theorem 1.1 solves the corrected question in dimensions \(2,3,4\), identifies the optimizer families, and expressly states the obstruction to higher dimensions in §1.1 and Remark 5.8. We use Seo's general-dimensional analytic identities and classification **as imported results**, and address precisely the dimension-five missing sign argument. This is not a claim of first discovery of the scalar Talenti trial, first counterexample to Frank–Loss, or first low-dimensional sharp inequality.

**Theorem.** Every \(\psi\in\mathcal X_5\) obeys (1). For \(\psi\ne0\) equality occurs exactly in the following two families (using \(c(x)=\sum x_jc_j\)):
\[
 \psi(x)=\frac{\eta}{(\sigma^{5/2}+|x-x_0|^{5/2})^2},
 \quad \sigma>0,\ x_0\in\mathbb R^5,\ 0\ne\eta\in\mathbb C^4,
 \tag{2}
\]
or
\[
 \psi(x)=\frac{c(x-x_1)\eta}
 {(|x-x_1|^{5/2}+|\alpha x+\beta|^{5/2})^2},
 \quad x_1,\beta\in\mathbb R^5,\ \alpha\ge0,\ 
 \alpha x_1+\beta\ne0,\ 0\ne\eta\in\mathbb C^4.
 \tag{3}
\]
These are exactly [S26] formula (1.3) in dimension five. Their attainability follows from the scalar Talenti trial and spinorial Kelvin invariance. The new argument proves there are no better constants or other optimizer families in this dimension.

Throughout inner products are **real** parts of Hermitian spinor inner products, as in Seo, and all adjoints of antilinear maps below are real Hilbert-space adjoints.

## 2. General-dimensional machinery imported from Seo

For clarity, the entire analytic bridge is stated precisely. We do not repeat Seo's regularity, attainment, or general-dimensional identity proofs. All imports are valid for \(d\ge3\), as stated in the original, and are not being extrapolated from the low-dimensional theorem.

By [S26] Lemma 2.1 and Proposition 2.2, \(D_d^{-1}\) is bounded \(L^{p_d}\to L^{q_d}\) and attains its norm; equivalently
\(Q_d(\psi)=\|D_d\psi\|_{p_d}/\|\psi\|_{q_d}\) attains its infimum. Lemma 2.3 transforms every minimizer into a nontrivial normalized pair \((U,V)\in\mathcal X_d^2\) solving
\[
 D_dU=|V|^{q_d-2}V,\qquad
 D_dV=|U|^{q_d-2}U ,
 \tag{4}
\]
with
\[
 I=\int |U|^{q_d}=\int |V|^{q_d}=Q_d(\psi)^d .
 \tag{5}
\]
Lemma 2.5 gives a scalar Talenti pair with \(I=S_d^d\), where
\[
 S_d=d\left(\frac{|S^{d-1}|}{q_d}
                 \mathrm B((d-1)/2,(d+1)/2)\right)^{1/d}.
 \tag{6}
\]
Lemma 2.6 gives the conformal symmetries. Proposition 6.1 is valid for every \(d\ge3\): solutions of (4) with \(T=\Theta=0\) (quantities defined below) are precisely the normalized Talenti/Kelvin orbit, and their first components, up to nonzero scalar, give exactly [S26] (1.3). We will obtain \(T=\Theta=0\) for every minimizing pair in \(d=5\).

We recall the notation and exact identities from [S26] §4, keeping \(d\) general until the new Clifford step. For a nontrivial solution of (4), set
\[
 Z=(U,V),\quad \rho=(|U|^2+|V|^2)^{1/2},\quad
 \mathcal O=\{\rho>0\},\quad
 a=|U|^2/\rho^2,\quad
 \lambda=(|U|^{q_d}+|V|^{q_d})/\rho^2,\quad
 d\mu=\lambda^d dx .
\]
Let
\[
 w(a)=(a^{d/(d-1)}+(1-a)^{d/(d-1)})^{-(d-1)},\quad
 \gamma(a)=\frac{w'(a)}{2d\,w(a)},\quad
 H=\lambda^{-1/2}U/\rho,\quad J=\lambda^{-1/2}V/\rho,
 \quad \Phi_1=\lambda^{d/2}H,\quad \Phi_2=\lambda^{d/2}J .
\]
Thus \(|H|^2=a/\lambda\), \(|J|^2=(1-a)/\lambda\). Write
\(\mathcal T_j=\partial_j+d^{-1}c_jD_d\) for the twistor derivative (not an operator norm).
Put
\[
 B_j=\lambda\langle c_jJ,H\rangle,\qquad
 X=\lambda^{-1}\nabla a+\tfrac2d B,\qquad
 T_H=\lambda^{-1}|\mathcal TH|^2,\quad
 T_J=\lambda^{-1}|\mathcal TJ|^2,\quad T=T_H+T_J,
\]
\[
 r=a(1-a)-|B|^2,\qquad
 \Theta=|X|^2+\frac4{d^2}r,\qquad E_0=T-d(d-1)\gamma^2\Theta.
 \tag{7}
\]
Here \(r\ge0\) by Seo's Bessel inequality (4.11). We use \(r\) for this scalar defect, not a spatial radius.

Let \(m=a(1-a)\), \(z=1-2a\). The symbol \(d\) in formulas is the dimension; write \(c_0=(d-1)/d\) for the numerical fraction, distinct from the Clifford matrices. Seo's Lemma 4.5 gives
\[
 \begin{split}
 D\Phi_1&=-d\gamma c(\nabla a)\Phi_1+\lambda A_1\Phi_2,\\
 D\Phi_2&=-d\gamma c(\nabla a)\Phi_2+\lambda A_2\Phi_1,
 \quad A_1=1+2a\gamma,\quad A_2=1-2(1-a)\gamma .
 \end{split}
 \tag{8}
\]
For future use write \(\mathscr D f=\lambda^{-1}\nabla f\), the gradient components in the conformal orthonormal frame, and \(\operatorname{div}_\mu Y=\lambda^{-d}\operatorname{div}(\lambda^{d-1}Y)\), as in [S26] Lemma 4.4. That lemma states that for \(Y\in C^1(\mathcal O)\cap L^2(d\mu)\) and \(\operatorname{div}_\mu Y\in L^1(d\mu)\), its integrated divergence vanishes.

Seo's weighted Schrödinger–Lichnerowicz identity (Lemma 4.1, formula 4.2), for \(u>0\), \(\zeta=u^{(d-2)/2}\), is
\[
 u^{d-1}|\mathcal T(u^{-d/2}\Phi)|^2-c_0u^{-1}|D\Phi|^2
 =\frac{d-1}{d-2}u^{1-d}|\Phi|^2\zeta\Delta\zeta
   +\operatorname{div}\left(u^{-1}\langle cD\Phi,\Phi\rangle
             +\tfrac12u^{d-2}\nabla(u^{1-d}|\Phi|^2)\right).
 \tag{9}
\]
Its \(u=\lambda\) instances summed for \(\Phi_1,\Phi_2\), by [S26] eqs. 4.15, 4.16, 4.18, equivalently give
\[
 \frac{d-1}{d-2}\zeta\Delta\zeta
    =\lambda^d(E_0-c_0)-\operatorname{div}(d\gamma\lambda^{d-1}X),
 \quad \zeta=\lambda^{(d-2)/2}.
 \tag{10}
\]
All these are pointwise on \(\mathcal O\).

Seo's Lemma 5.2 gives the separate exact twistor lower bounds on \(0<a<1\) (equation in its proof):
\[
 T_H\ge A_H|X|^2,\quad
 T_J\ge A_J|X|^2,\qquad
 A_H=\frac{d(1+2a\gamma)^2}{4(d-1)a},\quad
 A_J=\frac{d(1-2(1-a)\gamma)^2}{4(d-1)(1-a)}.
 \tag{11}
\]
Their sum is \(T\ge c_T|X|^2\), where
\(c_T=\frac{d}{4(d-1)}(\frac1m+4\gamma^2)\).

For the second conformal mass identity define \(V_0=(d/2)^d|S^d|\), \(\omega=2S_d^d/V_0\), and let \(h=h_d\) be the bounded solution of Seo's scalar ODE
\[
 -(1-2a)h-\tfrac2d a(1-a)h'=w(a)-\omega.
 \tag{12}
\]
By Lemma 4.7, \(h(0)=\omega-1\), \(h(1-a)=-h(a)\); whenever \(w\) is concave, \(0\le h\le\omega-1\) on \(0\le a\le1/2\). Put
\[
 \eta_1=-\frac{d-1}{2\omega}(h'-2d\gamma h)-d(d-1)\gamma^2,\quad
 E_1=\big(1-\tfrac{d-1}{\omega}(1-a)h\big)T_H
       +\big(1+\tfrac{d-1}{\omega}a h\big)T_J+\eta_1\Theta .
 \tag{13}
\]
This is exactly [S26] formula (4.24).

Seo Proposition 5.1 states for any nontrivial solution of (4) with \(\int E_0\,d\mu\ge0\), writing \(s=(\mu(\mathcal O)/V_0)^{1/d}\ge1\), that for every \(\kappa\ge0\),
\[
 c_0\left(\frac{I}{S_d^d}-1\right)V_0
 \ \ge\
 c_0\big((1+\kappa)s^{d-2}-\kappa s^d-1\big)V_0
        +\int(E_1+\kappa E_0)\,d\mu .
 \tag{14}
\]
If \(I\le S_d^d\), then additionally \(1\le s^d\le\omega<2\). This encapsulates the general-dimensional conformal volume and mass identities and sharp scalar Sobolev inequality (Seo Props. 4.6, 4.8). Thus to extend the sharp Dirac norm it is enough to establish the two integrated signs in (14) for a suitable \(\kappa\), not to re-prove these global identities.

For all regularity/integrability used below, [S26] Lemmas 4.2–4.4 hold for every \(d\ge3\): \(Z\in C^{2,\alpha}_{\rm loc}\), \(\alpha<2/(d-1)\), decay \(Z=O((1+|x|)^{1-d})\), \(\nabla Z=O((1+|x|)^{-d})\); the weighted estimate (4.6) \(\int_\mathcal O \rho^{-\nu}|\nabla Z|^2dx<\infty\), \(\nu=2/(d-1)\); \(X\in L^2(d\mu)\), \(T,\Theta,E_0,E_1\in L^1(d\mu)\), finite conformal volume, and bounded \(\gamma,h\). The formulas above extend by continuity to \(a=0,1\) on \(\mathcal O\) with \(X=B=r=0\). These assertions are exactly the existing framework utilized here.

## 3. A quaternionic real Fierz completion in dimension five

We now fix \(d=5\). The spinor space is \(\mathbb C^4\) of real dimension eight. Choose Hermitian gamma matrices
\[
 \gamma_1=\sigma_x\otimes I,\quad \gamma_2=\sigma_y\otimes I,\quad
 \gamma_3=\sigma_z\otimes\sigma_x,\quad
 \gamma_4=\sigma_z\otimes\sigma_y,\quad
 \gamma_5=\sigma_z\otimes\sigma_z,\qquad c_j=i\gamma_j .
\]
Other irreducible complex Clifford systems in dimension five are unitarily equivalent to this system or its counterpart with one generator's sign changed: the first four generate the full complex matrix algebra \(M_4(\mathbb C)\) by the usual complex Clifford relations, and the fifth, anticommuting with all four, is determined by their product up to sign. Unitary equivalence and reflecting one Euclidean coordinate preserve the inequality and optimizer assertion. This also proves that the following real structures can be transported to the originally chosen Clifford representation.

Let \(K\) be the antiunitary map \(Kz=\gamma_2\gamma_4\overline z\). Since \(\gamma_2,\gamma_4\) are purely imaginary and anticommute, their product is real unitary and squares to \(-I\). It commutes with the other three real gamma matrices and anticommutes with the two imaginary ones. Consequently
\[
 K^2=(iK)^2=-I,\qquad Kc_j=-c_jK,\quad (iK)c_j=-c_j(iK).
 \tag{15}
\]
Both \(K\) and \(iK\) are skew-adjoint real orthogonal maps, and they anticommute with each other. Define three real orthogonal maps \(Q_0=I,Q_1=K,Q_2=iK\).

For any nonzero spinor \(W\), the eight vectors
\[
 W,c_1W,c_2W,c_3W,c_4W,c_5W,KW,iKW
 \tag{16}
\]
are an orthogonal basis of the real spinor space, of common norm \(|W|\). The first six are orthogonal by the Clifford relations and skew-adjointness. The last two are mutually orthogonal and each orthogonal to \(W\) because \(K,iK\) are skew and anticommute (their product is \(iI\) up to sign, also real skew). For \(Q=K\) or \(iK\), \(Qc_j\) is real skew since \(Q,c_j\) are skew and anticommute; thus
\(\langle c_jW,QW\rangle=-\langle Qc_jW,W\rangle=0\). This proves all the required orthogonality and the dimension is exactly eight.

Set
\[
 t_i=\rho^{-2}\langle U,Q_i V\rangle=\lambda\langle H,Q_iJ\rangle
 \quad (i=0,1,2).
\]
Applying Parseval to (16) at \(W=V\) gives the **exact** defect completion
\[
 r=t_0^2+t_1^2+t_2^2=a(1-a)-|B|^2 .
 \tag{17}
\]
It holds also where \(V=0\), by continuity or direct vanishing. Moreover
\[
 \left\|\sum_{i=0}^2 t_i Q_i\right\|_{\rm op}=\sqrt r,
 \tag{18}
\]
because for the real Hilbert adjoint the cross terms cancel: \(Q_1,Q_2\) are skew and anticommute, so \((t_0 I+t_1 K+t_2 iK)^*(t_0 I+t_1 K+t_2 iK)=rI\). This identity is what avoids an otherwise fatal factor of three when summing polarized twistor products.

## 4. Extended polarized divergence identity

We derive the new identity explicitly, including the charge-conjugation signs. The derivation is algebraic and can keep the dimension notation \(d\) (then \(d=5\)); the exact Parseval completion (17) is needed only in dimension five.

For \(Q=I,K,iK\) let \(t=\lambda\langle H,QJ\rangle\) be the corresponding component. Put \(\epsilon=+1\) for \(I\) and \(-1\) for the two conjugations, so \(Q^*=\epsilon Q\), \(Qc_j=\epsilon c_jQ\), and \(D(Q\Phi_2)=\epsilon Q D\Phi_2\). We work with real bilinear products. From (8),
\[
 D(Q\Phi_2)=-d\gamma c(\nabla a)Q\Phi_2
                    +\epsilon\lambda A_2 Q\Phi_1 .
 \tag{19}
\]
Also \(\mathcal T(QJ)=Q\mathcal TJ\): the two signs from \(c_j\) and \(D\) cancel. For every \(W\), \(\langle c_jW,QW\rangle=\langle c_jQW,W\rangle=0\) when \(Q=I,K,iK\), by skew-adjointness (for \(I\)) or the skew product just proved (for the other two). Finally \(\langle\Phi_2,Q\Phi_1\rangle=\epsilon\langle\Phi_1,Q\Phi_2\rangle\). The coupling product in (8),(19) therefore has sign \(\epsilon^2=+1\), and the mixed \(c(\nabla a)\) terms vanish. With
\[
 \mathcal K=A_1A_2+d^2\gamma^2|\mathscr D a|^2,\qquad
 C_t=\lambda^{-1}\langle\mathcal TH,Q\mathcal TJ\rangle,
\]
we obtain the exact identity
\[
 \langle D\Phi_1,D(Q\Phi_2)\rangle
                        =\lambda^{d+1}\mathcal K t.
 \tag{20}
\]
Indeed \(\langle\Phi_1,Q\Phi_2\rangle=\lambda^{d-1}t\).
For the vector flux in the polarized form of (9), the coupling terms similarly vanish. For the gradient terms use
\(c_jc(\nabla a)+(c_jc(\nabla a))^*=-2\partial_j a\,I\).
Consequently
\[
 \mathcal J_t
 :=\tfrac12\lambda^{-1}\big(\langle cD\Phi_1,Q\Phi_2\rangle+
                       \langle cD(Q\Phi_2),\Phi_1\rangle\big)
         +\tfrac12\lambda^{d-2}\nabla t
   =\lambda^{d-2}\big(d\gamma t\nabla a+\tfrac12\nabla t\big).
 \tag{21}
\]
These signs are the same for all three components, including the two anticommuting skew real structures.

Apply (9) to \(\Phi_1+Q\Phi_2\) and \(\Phi_1-Q\Phi_2\) and take one fourth the difference. Since the twistor and Dirac operators are real linear, (20)–(21) give
\[
 \lambda^d(C_t-c_0\mathcal K t)
     =\frac{d-1}{d-2}t\zeta\Delta\zeta+\operatorname{div}\mathcal J_t.
 \tag{22}
\]
Use (10) and abbreviate \(\mathcal A=d\gamma\lambda^{d-1}X\). We get
\[
 \lambda^d(C_t+c_0(1-\mathcal K)t-tE_0)
             =\operatorname{div}(\mathcal J_t-t\mathcal A)
                          +\mathcal A\cdot\nabla t .
\]
Multiplying by \(2t\), applying the product rule, and dividing by \(\lambda^d\), yields for \(Y_t=\lambda^{-(d-1)}(2t\mathcal J_t-2t^2\mathcal A)\)
\[
 \operatorname{div}_\mu Y_t
 =2t C_t+2c_0(1-\mathcal K)t^2-2t^2 E_0
       +|\mathscr Dt|^2-2\gamma t\,\mathscr Dt\cdot (dX+2B).
 \tag{23}
\]
Here we used \(\mathscr Da=X-2B/d\), and (21) also gives the simple exact expression
\[
 Y_t=t\,\mathscr Dt-4\gamma t^2B .
 \tag{24}
\]

Sum (23) over the three \(t_i\) in (17), writing \(Y=\sum_iY_{t_i}\). Let \(G_{\rm vec}=dX+2B\). The coefficient \(\mathcal K\) expands as
\[
 \begin{split}
 \mathcal K-1
 &= -2z\gamma-4m\gamma^2+d^2\gamma^2|\mathscr Da|^2\\
 &= -2z\gamma-4\gamma^2r+d^2\gamma^2|X|^2
                                  -4d\gamma^2 X\cdot B ,
 \end{split}
 \tag{25}
\]
where \(m=a(1-a),\ z=1-2a\), and \(|B|^2=m-r\). Complete squares in the three gradient terms to use
\[
 \sum_i\big(|\mathscr Dt_i|^2
       -2\gamma t_i\mathscr Dt_i\cdot G_{\rm vec}\big)
 \ge -\gamma^2 r\,|G_{\rm vec}|^2 .
\]
By (18) and Cauchy–Schwarz,
\[
 \big|2\sum_i t_i C_{t_i}\big|\le \sqrt r\,T.
\]
Substituting these estimates, (25), and the exact \(E_0=T-d(d-1)\gamma^2|X|^2-4c_0\gamma^2r\) into (23) gives a lower bound valid for all three-component pairs:
\[
 \boxed{
 \begin{split}
 \operatorname{div}_\mu Y \ \ge\
 &-(\sqrt r+2r)T-d^2\gamma^2r|X|^2
       +4(d-2)\gamma^2r X\cdot B\\
 &+4c_0 z\gamma r-4\gamma^2mr+(16c_0+4)\gamma^2r^2 .
 \end{split}}
 \tag{26}
\]
For verification of the coefficients, the \(-2c_0d^2\gamma^2r|X|^2\) contribution of (25) cancels \(+2d(d-1)\gamma^2r|X|^2\) from \(-2rE_0\), leaving \(-d^2\gamma^2r|X|^2\) from the square completion. The mixed term is \(8c_0d-4d=4(d-2)\); the \(r^2\) coefficient is \(8c_0+8c_0+4=16c_0+4\). This is the new divergence correction. It is valid on \(\mathcal O\) and does not discard the two additional bilinear components.

### Integrability of the divergence

All identities apply on the open set \(\mathcal O=\{\rho>0\}\). By the imported regularity, \(t_i\in C^2(\mathcal O)\) and \(|t_i|\le1/2\), \(|\nabla t_i|\le C\rho^{-1}|\nabla Z|\), with \(\rho>0\) there. Because \(\lambda\le\rho^\nu\), \(\nu=2/(d-1)\), Seo's weighted estimate (4.6) gives
\[
 \int |\mathscr Dt_i|^2\,d\mu
 \le C\int \lambda^{d-2}\rho^{-2}|\nabla Z|^2\,dx
 \le C\int\rho^{-\nu}|\nabla Z|^2\,dx<\infty .
\]
The quantities in the exact summed version of (23), including \(T_H,T_J,|X|^2\), the cross term \(X\cdot B\), and products with bounded \(t_i,\gamma,B\), are all integrable. Thus \(\operatorname{div}_\mu Y\in L^1(d\mu)\) and \(Y\in L^2(d\mu)\). For the \(C^1\) condition in Seo Lemma 4.4, the only possibly nonsmooth factor is \(\gamma(a)\) at \(a=0,1\). In (24) the sum of these terms is \(-4\gamma(a) r B\). The numerator in \(\gamma(a)\) is a difference of \(a^{1/4},(1-a)^{1/4}\), while its denominator is positive \(C^1\). On any compact neighborhood in \(\mathcal O\) the product \(rB\) is a smooth-in-\((U,V)\) rational bilinear expression of order at least three in \(U\) near \(U=0\) and in \(V\) near \(V=0\), because \(r=\sum t_i^2\) contains two such factors and \(B\) one. Multiplication by \(|U|^{1/2}\) or \(|V|^{1/2}\) in the fractional numerator is therefore \(C^1\) with a zero derivative at the respective zero, by the elementary estimate for the derivative away from zero and extension by continuity. Thus \(Y\in C^1\) across these sets. The identities extend there by continuity; in particular \(X,B,r=0\) and \(\operatorname{div}_\mu Y=\sum_i|\mathscr Dt_i|^2\ge0\) at \(a=0,1\). Seo's Lemma 4.4 now applies exactly, giving
\[
 \int_{\mathcal O}\operatorname{div}_\mu Y\,d\mu=0.
 \tag{27}
\]

Under swapping \(U,V\), \(a\mapsto1-a\), \(X,B,\gamma,h\) change sign, \(t_0\) is unchanged while \(t_1,t_2\) change sign; \(r,E_0,E_1,Y\) are invariant. Therefore both pointwise signs to follow need be proved only for \(0<a\le1/2\); endpoints are considered explicitly.

## 5. Dimension five: exact scalar bounds

Now set \(d=5,\ c_0=4/5\). From (6) using \(|S^4|=8\pi^2/3\), \(\mathrm B(2,3)=1/12\), and \(|S^5|=\pi^3\),
\[
 S_5^5=\frac{2500\pi^2}{9},\quad V_0=(5/2)^5\pi^3,\quad
 \omega=\frac{256}{45\pi},\qquad \frac{181}{100}<\omega<\frac{1811}{1000}.
 \tag{28}
\]
The rational bounds follow from elementary \(\pi\) bounds; the exact checker supplies alternating rational arctangent sums for Machin's identity, avoiding reliance on numerical constants.

For \(0<a\le1/2\) put
\[
 x=(a/(1-a))^{1/4}\in(0,1],\quad
 a=\frac{x^4}{1+x^4},\quad m=\frac{x^4}{(1+x^4)^2},
 \quad z=\frac{1-x^4}{1+x^4},
\]
\[
 \gamma=\frac{(1-x)(1+x^4)}{2(1+x^5)},\qquad
 w=\frac{(1+x^4)^5}{(1+x^5)^4}.
 \tag{29}
\]
These are exact rational identities, using the definition of \(w\) and \(\gamma=w'/10w\). Also write \(r=mu^2\), \(0\le u\le1\), so \(\sqrt r=x^2u/(1+x^4)\). The variable \(x\) in this section is only a scalar parameter, not the Euclidean spatial variable.

We need two estimates on \(h,\eta_1\), stronger than naive endpoint bounds:
\[
 0\le h\le\omega-1,\qquad \eta_1\ge2
 \quad (0<a\le1/2).
 \tag{30}
\]
The first holds by Seo Lemma 4.7 once \(w\) is concave. Its exact second derivative has
\[
 -w''(a)=
 \frac{5(1+x^4)^7(x^8-24x^5+50x^4-24x^3+1)}
  {4x^3(1+x)^6(x^4-x^3+x^2-x+1)^6},
\]
strictly positive on \(0<x\le1\): all ordinary Bernstein coefficients on \([0,1]\) of its numerator are positive, certified below. Symmetry supplies concavity on the other half.

To prove the second estimate, eliminate \(h'\) using (12):
\[
 \eta_1=\frac{5}{\omega m}\big(w-\omega+(z+4m\gamma)h\big)-20\gamma^2 .
\]
For \(0<a<1/2\), \(z+4m\gamma>0\), so \(\eta_1\ge2\) is equivalent to
\[
 h\ge L(a):=\frac{\omega-w+\omega m(2/5+4\gamma^2)}
                         {z+4m\gamma}.
 \tag{31}
\]
We show \(L\) is a lower ODE solution:
\[
 \mathcal R(a):=\tfrac5{2m}(\omega-w-zL)-L'(a)\ge0 .
 \tag{32}
\]
Indeed substituting (29) clears denominators in \(\mathcal R\): its denominator is exactly
\[
 10(x-1)^2(x+1)^4(1+x^4)(x^4-x^3+x^2-x+1)^4
                         (x^4+x^3+x^2+x+1)^2>0
\]
for \(0<x<1\). The numerator is a polynomial of degree \(34\) in \(x\), affine in \(\omega\); all its univariate Bernstein coefficients at each of the exact rational endpoints \(181/100,1811/1000\) are positive. This is one of the explicit exact polynomial checks below; affine dependence gives the assertion throughout the interval (28). Thus (32) holds. Since \(h'=\tfrac5{2m}(\omega-w-zh)\), the difference satisfies
\[
 \big(m^{5/2}(h-L)\big)'=m^{5/2}\mathcal R\ge0 .
\]
Both \(h,L\) are bounded as \(a\downarrow0\) (and have common endpoint value \(\omega-1\)), so the weighted term tends to zero at that end. This proves (31) and hence \(\eta_1\ge2\) on \(0<a<1/2\). The value at \(a=1/2\) follows by continuity of \(h,h',\gamma\). Thus (30) is proved with rigorous endpoint handling; one does not need to numerically integrate the \(h\) ODE or divide by a vanishing quantity at \(a=1/2\).

## 6. Two decisive pointwise sign certificates

We prove
\[
 \tfrac32 E_0+\operatorname{div}_\mu Y\ge0,\qquad
 E_1+E_0+\tfrac25\operatorname{div}_\mu Y\ge0
 \quad\text{on }\mathcal O.
 \tag{33}
\]
At \(a=0,1\), \(X=B=r=0\), \(E_0=T\), and \(\operatorname{div}_\mu Y\ge0\). The two twistor coefficients of \(E_1+E_0\) are positive there by (28),(30): the smaller is at least \(2-4(\omega-1)/\omega>0\). Thus (33) holds at endpoints. By swap symmetry it remains to treat \(0<a\le1/2\). We give exact algebraic reduction of both signs.

### 6.1 First sign

Let \(A=3/2\), and
\[
 c_T=\frac5{16}\big(m^{-1}+4\gamma^2\big).
\]
By (11), \(T\ge c_T|X|^2\). The coefficient \(A-\sqrt r-2r\) is positive (\(r\le1/4\) gives at least \(1/2\)). Combining (26),(7), using \(X\cdot B\ge-|X|\sqrt{m-r}\), gives
\[
 A E_0+\operatorname{div}_\mu Y\ \ge\
       C|X|^2-D|X|+E
\]
where all coefficients are explicit:
\[
 \begin{split}
 C&=(A-\sqrt r-2r)c_T-\gamma^2(20A+25r),\\
 D^2&=(12\gamma^2r)^2(m-r),\qquad D\ge0,\\
 E&=4r\left(\tfrac45 z\gamma-\tfrac45 A\gamma^2
                   -m\gamma^2+(\tfrac{16}{5}+1)\gamma^2r\right).
 \end{split}
 \tag{34}
\]
Substitute the rational variables (29), \(r=mu^2\). The exact scalar certificate below proves \(C>0,\ E\ge0,\ 4CE-D^2\ge0\) throughout the box. Hence the right-hand side is nonnegative by completing one scalar square. The first sign in (33) follows.

### 6.2 Second sign

Set \(b=2/5\), \(G=2-20\gamma^2\). Using (30) and (28) gives
\[
 \left.
 \begin{array}{l}
 2-\dfrac{4}{\omega}(1-a)h\ \ge\ 
       w_H:=2-\dfrac{3244}{1811}(1-a),\\[2pt]
 2+\dfrac{4}{\omega}ah\ \ge\ w_J:=2,\\[2pt]
 \eta_1-20\gamma^2\ \ge\ G .
 \end{array}\right\}
\]
Indeed \(4h/\omega\le4(\omega-1)/\omega<3244/1811\). Put
\[
 W=w_H-b(\sqrt r+2r),\quad W_J=w_J-b(\sqrt r+2r),
\]
\[
 A_H=\frac5{16a}(1+2a\gamma)^2,\qquad
 A_J=\frac5{16(1-a)}(1-2(1-a)\gamma)^2 .
\]
The exact certificate below gives \(W>0,\ W_J>0\), so (11) can be applied separately to these twistor weights. Using (26) and \(\Theta=|X|^2+4r/25\), we obtain
\[
 E_1+E_0+b\,\operatorname{div}_\mu Y
 \ \ge\ W(T_H-A_H|X|^2)+W_J(T_J-A_J|X|^2)
                 + C|X|^2-D|X|+E ,
 \tag{35}
\]
where
\[
 \begin{split}
 C&=WA_H+W_JA_J+G-25b\gamma^2r,\\
 D^2&=(12b\gamma^2r)^2(m-r),\qquad D\ge0,\\
 E&=\tfrac4{25}Gr+
       b\left(\tfrac{16}{5}z\gamma r-4m\gamma^2r+
                    (\tfrac{64}{5}+4)\gamma^2r^2\right).
 \end{split}
 \tag{36}
\]
The two retained twistor differences in (35) are nonnegative by (11). The same certificate proves \(C>0,\ E\ge0,\ 4CE-D^2\ge0\). More strongly, \(4CE-D^2>0\) if \(r>0\) (here \(0<x\le1\)); this strict assertion will yield all equality cases. If \(r=0\), \(D=E=0\), and \(C>0\). Thus (35) proves the second sign in (33), with equality implying \(r=|X|^2=0\), and then \(T_H=T_J=0\) since both weights are strictly positive.

### 6.3 Exact finite certificates

For reproducibility, here is a fully rational certificate specification, which avoids presenting a large list of dense polynomial coefficients. The accompanying standard Python/SymPy script `check_bernstein.py` computes the indicated numerator polynomials from the explicit rational expressions and checks every Bernstein coefficient exactly using Python fractions. It uses no numerical approximation, optimization, random choices, external inequalities or interval sampling. The certificate can also be reproduced using only polynomial arithmetic and the displayed coefficient formula.

If a polynomial \(P(x,u)=\sum_{i,j}c_{ij}x^i u^j\) has bidegree \((N,M)\), its Bernstein coefficients on the unit box are exactly
\[
 b_{kl}=\sum_{i\le k,\ j\le l} c_{ij}
             \frac{\binom{k}{i}}{\binom{N}{i}}
             \frac{\binom{l}{j}}{\binom{M}{j}} .
 \tag{37}
\]
The identity
\[
 P=\sum_{k=0}^N\sum_{l=0}^M b_{kl}
     \binom Nk x^k(1-x)^{N-k}
     \binom Ml u^l(1-u)^{M-l}
\]
follows by the binomial theorem (expand each monomial in the Bernstein basis). Thus strictly positive coefficients imply strict positivity on the full closed box by the partition of unity of the basis. The univariate coefficient formula is the same without \(j,l\). This is a finite exact arithmetic proof of each sign.

Let \(q=x^4-x^3+x^2-x+1=(1+x^5)/(1+x)>0\). For each rational expression from (34) or (36), in the table below its reduced factored denominator is specified, and only the explicitly listed nonnegative monomial factor is divided out of the numerator. The resulting residual polynomial has the listed degree and **minimum among all Bernstein coefficients**, exactly rational (the smallest entries, not estimates). No subdivision of the box is required.

| Expression | Denominator | Numerator factor removed | Residual bidegree | Min coefficient |
|---|---|---|---:|---:|
| (34) \(C\) | \(32x^4(x+1)^2q^2\) | \(1\) | (18,2) | \(260/51\) |
| (34) \(E\) | \(5(x+1)^2(1+x^4)^2q^2\) | \((x-1)^2u^2x^4\) | (8,2) | \(2\) |
| (34) \(4CE-D^2\) | \(8(x+1)^4(1+x^4)^2q^4\) | \((x-1)^2u^2\) | (26,4) | \(6\) |
| (35) \(W\) | \(9055(1+x^4)^2\) | \(1\) | (8,2) | \(45363/35\) |
| (35) \(W_J\) | \(5(1+x^4)^2\) | \(1\) | (8,2) | \(137/14\) |
| (36) \(C\) | \(14488x^4(x+1)^2q^2\) | \(1\) | (18,2) | \(406343/663\) |
| (36) \(E\) | \(25(x+1)^2(1+x^4)^2q^2\) | \(u^2x^4\) | (10,2) | \(4\) |
| (36) \(4CE-D^2\) | \(45275(x+1)^4(1+x^4)^2q^4\) | \(u^2\) | (28,4) | \(1890\) |

Every denominator is strictly positive for \(0<x\le1\), the factors removed are nonnegative, and for the last determinant the removed factor is strictly positive when \(r>0\). This proves all asserted signs and strictness.

The additional scalar signs used in §5 are likewise exact under the same formula (37) with one variable: the numerator of the concavity expression has minimum Bernstein coefficient \(243456/103385>0\); for the degree-34 numerator of (32) the minima are \(181/100\) and \(1811/1000\) at the two rational \(\omega\) endpoints, respectively. Its stated denominator was checked by exact polynomial equality. The code also verifies the exact \(\pi\) interval and the scalar volume endpoint used next. These finite arithmetic certificates constitute part of the proof, with their complete generating expressions and verification algorithm stated, rather than a numerical evidence report.

## 7. Optimal constant and equality

Integrate (33) and use (27), yielding
\[
 \int_\mathcal O E_0\,d\mu\ge0,\qquad
 \int_\mathcal O(E_1+E_0)\,d\mu\ge0.
\]
Apply the imported Proposition 5.1, equation (14), with \(d=5,\ \kappa=1\), to a normalized minimizing pair (4). The scalar trial from Seo Lemma 2.5 guarantees \(I\le S_5^5\); consequently \(1\le s^5\le\omega<1811/1000\). On this exact interval
\[
 2s^3-s^5-1\ge0,
\]
because \(s<113/100\), the function increases up to \(s=\sqrt{6/5}\) and then decreases, equals zero at \(1\), and is strictly positive at \(113/100\). The two rational endpoint inequalities \((113/100)^5>1811/1000\), \(2(113/100)^3-(113/100)^5-1>0\) are included in the exact certificate. Thus the right side of (14) is nonnegative, proving \(I\ge S_5^5\), and therefore equality \(I=S_5^5\). By attainment and (5), this proves the sharp constant (1) for all \(\mathcal X_5\).

For the equality classification, equation (14) forces \(\int(E_1+E_0)\,d\mu=0\), since the scalar volume term and this integral are nonnegative. Combining (27) with the second pointwise sign of (33), its continuous nonnegative integrand vanishes identically on \(\mathcal O\). By (35)–(37), for \(0<a\le1/2\) this implies \(r=0\), \(X=0\) (strict positivity of the determinant if \(r>0\), and \(C>0\) if \(r=0\)). The strict positive twistor weights in (35) then give \(T_H=T_J=0\), hence \(T=\Theta=0\). The same follows at \(a=0,1\) from the strict endpoint weights and nonnegative divergence in §6, and at \(a>1/2\) by swap symmetry. These quantities vanish on all of \(\mathcal O\), so the exact all-dimensional Seo Proposition 6.1 applies. The pair is in the Talenti/Kelvin orbit, and its first component (up to nonzero scalar) gives exactly (2)–(3). Conversely these spinors attain the scalar constant by the known Talenti and Kelvin calculations. This establishes the entire theorem.

## 8. Boundaries, source and verification status

- [S26] actual arXiv:2611.37607v1 printed Theorem 1.1, §§2,4,5 and Prop6.1 verified directly, not merely abstract. The exact higher-dimensional analytic input (attainment, coupled system, weighted conformal identities, twistor Bessel estimates, general mass comparison, and zero-twistor equality classification) is entirely attributed. New contribution is the dimension-five quaternionic Fierz completion, equal-sign polarized divergence identity, and exact two scalar sign certificates which were previously absent.
- Frank–Loss original Killing-spinor optimizer conjecture and its Wang–Zhang/Bieganowski–Mederski refutations are antecedents, not claimed here. The present result proves the corrected sharp scalar Talenti value and classifies its optimizers for \(d=5\); it does not address the distinct magnetic zero-mode sharp criterion.
- No claim in dimension six or higher. The present exact eight-vector basis and the scalar positivity certificate are dimension-five specific.
- Own prior gate: actual canonical d28b6a865e8512f07b1731830781781db1c83dac, full recursive Analysis (4,284), Differential-Geometry (20), Functional-Analysis (351), Geometry (7,798), Mathematical-Physics (3,752), PDE (236), no exact Dirac–Sobolev/Seo/Frank–Loss norm packet, only unrelated Cuenin imaginary ball.
- External current direct queries and fresh native dual 2027-01-02 16:44 UTC over AIRR 5,406 and complete cached WRS 14,045 records (live WRS unavailable): no exact dimension-five or higher-dimensional sharp norm surfaced. Actual Seo low-dimensional theorem and higher-dimensional obstruction directly verified, Frank–Loss magnetic criterion distinct. Scoped GREEN only, not an absolute priority claim.
- Exact sign checker: /agent_notes/FrankLoss-Seo-DimensionFiveDiracSobolev-ExactBernsteinSignCertificate.py, 4,465 bytes, actual execution PASS; all univariate/bivariate Bernstein coefficient minima as above, no floating point.
- Independent cold audits recorded below.

### Independent cold receipts (mathematical core unchanged)
- Prior HARD at 32,011 bytes: exact antiunitary basis, charge-anticommuting coupling, mixed products/flux, polarized product rule and every divergence (26) coefficient, integrability and endpoint (C^1), rational (h)-ODE integrating factor, E0/E1 reductions and strict equality all independently reconstructed. Actual Seo arXiv HTML v1 lines607–633 Prop5.1/Lem5.2 and lines785–787 Prop6.1 explicitly valid all d≥3; Remark5.8 exactly identifies missing dimension-five spinor basis. Independent full exact Python certificate replay PASS for all 11 displayed Bernstein minima, Machin rational π and volume endpoint. No gap.
- Discovery HARD at 32,011 bytes: independently reconstructed anti-commutation, real-eight Parseval basis, polarization skew coupling and symmetric Clifford flux, exact product rule and all coefficients of (26); weighted exponent and endpoint C1; (h)-ODE comparison, both scalar coefficient reductions, volume and strict equality. Actual Seo Props5.1/6.1/Lem4.4 directly checked; exact arithmetic code and Bernstein identity verified. No analytic gap. 

- Discovery independent exact certificate replay subsequently PASS by a distinct algorithm: exact BigInt rational evaluations after denominator clearing, independent finite-difference interpolation on integer grids and Bernstein conversion, and exact Taylor jets for univariate comparison/concavity. Every bivariate minimum ([260/51,2,6,45363/35,137/14,406343/663,4,1890]) and univariate minimum ([243456/103385,181/100,1811/1000]) agreed exactly with the supplied SymPy checker. Both independent mathematical and arithmetic gates HARD. 

- Root independent cold HARD at 32,011 bytes: actual Seo Lemma2.3/Lemma4.1/Prop5.1/Lemma5.2/Remark5.8/Prop6.1 all source scopes verified d≥3; exact quaternionic skew/anticommutation/norm and polarized ε²/flux, product rule and (23–26) cancellation, weighted integrability and endpoints, (h)-ODE comparator and integrating factor, all pointwise coefficients/strict equality, scalar volume and optimizer classification reconstructed. Root independently executed exact checker PASS all eleven Bernstein minima, π bounds and volume endpoints. All three cold mathematical and exact arithmetic gates complete. No mathematical edits after these audits. Ready for repository release.
