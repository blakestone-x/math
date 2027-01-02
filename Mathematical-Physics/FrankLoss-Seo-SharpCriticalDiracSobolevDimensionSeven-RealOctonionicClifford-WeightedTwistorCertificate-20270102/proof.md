# The sharp critical Dirac–Sobolev inequality in dimension seven

**Verified separate theorem, 2027-01-02.** A real Clifford reduction and a weighted refinement of the scalar signs extend Seo's corrected sharp constant to dimension seven. The dimension-five companion is an immutable prerequisite for the general polarized divergence identity.

## 1. Sharp theorem and exact primary context

Let \(D_7=\sum_{j=1}^7 c_j\partial_j\) act in the irreducible complex spinor space \(\mathbb C^8\). For the distributional space
\(\mathcal X_7=\{\psi\in L^{7/3}(\mathbb R^7;\mathbb C^8):D_7\psi\in L^{7/4}\}\),
\[
 \boxed{\ \|D_7\psi\|_{7/4}\ge
      \left(\frac{4\cdot7^6\pi^3}{75}\right)^{1/7}\|\psi\|_{7/3}.\ }
 \tag{1}
\]
The constant is sharp and exactly the scalar Sobolev constant \(S_7\). Every nonzero optimizer is of one of the two Seo Talenti/Kelvin families
\[
 \frac{\eta}{(\sigma^{7/3}+|x-x_0|^{7/3})^3},
 \quad
 \frac{c(x-x_1)\eta}{(|x-x_1|^{7/3}+|\alpha x+\beta|^{7/3})^3},
 \tag{2}
\]
where \(0\ne\eta\in\mathbb C^8,\ \sigma>0,\ x_0,x_1,\beta\in\mathbb R^7,\ \alpha\ge0,\ \alpha x_1+\beta\ne0\), using the parameters appropriate to each expression.

[S26] J. Seo, *Sharp Dirac–Sobolev inequalities in low dimensions*, arXiv:2611.37607v1, https://arxiv.org/html/2611.37607v1, Theorem1.1 establishes dimensions 2,3,4, and explicitly states the higher-dimensional sign obstruction. The corrected scalar Talenti candidate upper bound and disproval of the original Frank–Loss spherical Killing spinor conjecture are antecedents credited therein. Here only dimension seven is claimed.

[D5] *The sharp critical Dirac–Sobolev inequality in dimension five*, published actual immutable https://github.com/blakestone-x/math/blob/7672de2dbd5dd168aacd587543cac905da3ea338/Mathematical-Physics/FrankLoss-Seo-SharpCriticalDiracSobolevDimensionFive-QuaternionicFierzDivergence-ScalarTalentiOptimizer-20270102/proof.md (proof blob 6f02f5b7286d186540b0141fd407cd0945f0a91b). It derives a dimension-explicit polarized divergence correction for a full real Clifford Fierz decomposition, and proves dimension five by exact scalar certificates. We use its general identity but not its scalar sign certificate.

## 2. Real Clifford reduction recovers the missing Fierz identity

There is a real irreducible representation of the seven skew Clifford generators on \(\mathbb R^8\) (the octonions): if \(e_1,\ldots,e_7\) are orthonormal imaginary unit octonions, use left multiplications \(c_j=L_{e_j}\). They are orthogonal and skew since the norm is multiplicative, \(L_{e_j}^2=-I\) by alternativity, and
\[
 L_{e_j}L_{e_k}+L_{e_k}L_{e_j}=L_{e_j e_k+e_k e_j}=-2\delta_{jk}I
\]
because the associator is alternating, so its two terms cancel. This verifies the exact Clifford identities without assuming associativity. Complexification gives an irreducible representation on \(\mathbb C^8\): restriction to the first six yields the complex even Clifford full matrix algebra \(M_8(\mathbb C)\). The two odd irreducible complex representations differ by one generator sign, which corresponds to a coordinate reflection in the Dirac quotient; unitary equivalences likewise preserve it. Thus it is legitimate to prove the theorem in this real model.

Write \(\psi=f+ig\), \(f,g\) real spinors. Since \(D_7\) has real matrices in this model, \(D_7\psi=D_7f+iD_7g\). Pointwise squared norms are the respective sums of squares. By reverse Minkowski in \(L^{p/2}\) with \(p=7/4<2\), and Minkowski in \(L^{q/2}\) with \(q=7/3>2\),
\[
 \|D\psi\|_p^2\ge\|Df\|_p^2+\|Dg\|_p^2,\qquad
 \|\psi\|_q^2\le\|f\|_q^2+\|g\|_q^2.
 \tag{3}
\]
Thus \(Q_7(\psi)\ge\min_{f,g\ne0} Q_7(f),Q_7(g)\), where the minimum ranges over nonzero components. If both are nonzero and equality holds, strictness of the two scalar Minkowski inequalities gives the exact proportionality conditions \(|f|=k|g|\) and \(|Df|=k|Dg|\) with the same \(k>0\), since their quotients must coincide. This is the real/imaginary analogue of Seo Lemma5.5; it uses its identical scalar inequality proof, not chirality.

Existence of a complex minimizer holds by the all-dimensional Seo Proposition2.2; (3) then gives a real minimizing component. Its normalized coupled pair \((U,V)\), by Seo Lemma2.3, is real (all normalization factors and the nonlinearity \(|D\psi|^{p-2}D\psi\) preserve real spinors). On any real pair the eight vectors \(V,c_1V,\ldots,c_7V\) form a real orthogonal basis, common norm \(|V|\), by the skew Clifford relations. Consequently the exact Fierz defect reduces to a single scalar:
\[
 t=\rho^{-2}\langle U,V\rangle=\lambda\langle H,J\rangle,\qquad
 r=a(1-a)-|B|^2=t^2 .
 \tag{4}
\]
It holds even where \(V=0\) by continuity. This is precisely the real dimension count needed in Seo; it does not hold for general complex seven-dimensional spinors before the reduction (3).

## 3. General Seo identities and dimension-seven divergence

Use exactly the general-dimensional analytic framework of [S26] §§2,4,5 and [D5] §2: \(p_d=2d/(d+1),q_d=2d/(d-1)\), normalized pair \(D_dU=|V|^{q_d-2}V,\ D_dV=|U|^{q_d-2}U\), its common mass \(I=\|U\|_{q_d}^{q_d}=\|V\|_{q_d}^{q_d}=Q_d(U)^d\), and scalar Sobolev constant
\[
 S_d=d\left(\frac{|S^{d-1}|}{q_d}\mathrm B((d-1)/2,(d+1)/2)\right)^{1/d}.
\]
Seo Lemma2.5 gives the Talenti upper trial with \(I=S_d^d\). For the conformal variables \(\rho,a,\lambda,H,J,B,X,T_H,T_J,T,\gamma,w,E_0,E_1,\Theta,h,V_0,\mu,\omega\) we use the exact definitions in [D5] §2, with \(m=a(1-a),z=1-2a,\ c_0=(d-1)/d\) and
\[
 \Theta=|X|^2+4r/d^2,\quad E_0=T-d(d-1)\gamma^2\Theta,\quad T=T_H+T_J ,
\]
\[
 E_1=(1-\tfrac{d-1}{\omega}(1-a)h)T_H+
             (1+\tfrac{d-1}{\omega}ah)T_J+\eta_1\Theta,\qquad
 \eta_1=-\tfrac{d-1}{2\omega}(h'-2d\gamma h)-d(d-1)\gamma^2 .
 \tag{5}
\]
All analytic claims imported from Seo are stated in every dimension \(d\ge3\), not extrapolated from its low-dimensional final theorem. In particular its Proposition5.1 says if \(\int E_0\ge0\) then \(s=(\mu(\mathcal O)/V_0)^{1/d}\ge1\) and
\[
 c_0(I/S_d^d-1)V_0\ge
 c_0[(1+k)s^{d-2}-k s^d-1]V_0+\int(E_1+kE_0)\,d\mu
 \tag{6}
\]
for every \(k\ge0\), with \(s^d\le\omega=2 S_d^d/V_0\) when \(I\le S_d^d\). Its Lemma5.2 gives
\[
 T_H\ge A_H|X|^2,\quad T_J\ge A_J|X|^2,\quad
 A_H=\frac{d(1+2a\gamma)^2}{4(d-1)a},\quad
 A_J=\frac{d(1-2(1-a)\gamma)^2}{4(d-1)(1-a)}
 \tag{7}
\]
on \(0<a<1\). Their sum is \(T\ge c_T|X|^2\), \(c_T=\frac d{4(d-1)}(1/m+4\gamma^2)\). Its Proposition6.1 states \(T=\Theta=0\) for a normalized solution exactly characterizes the optimizer orbit in (2).

For the real normalized pair, use [D5] §4 with the single real symmetric map \(Q=I\) and the exact defect (4). Its polarized identity is dimension-explicit and with \(Q=I\) all its hypotheses trivially hold; one can equivalently polarize Seo Lemma4.1 directly between \(\Phi_1\pm\Phi_2\) as in Seo d3, retaining \(d\) in the constants. Write \(Y=t\mathscr Dt-4\gamma t^2 B,\ \mathscr D=\lambda^{-1}\nabla\), and \(C_t=\lambda^{-1}\langle\mathcal TH,\mathcal TJ\rangle\). The exact formula from [D5] (23–26), **before** bounding the cross product by equal weights, gives
\[
 \begin{split}
 \operatorname{div}_\mu Y\ \ge&
       2t C_t-2rT-d^2\gamma^2r|X|^2
           +4(d-2)\gamma^2rX\cdot B\\
 &+4c_0 z\gamma r-4\gamma^2mr+(16c_0+4)\gamma^2r^2 .
 \end{split}
 \tag{8}
\]
For clarity it is obtained by putting \(Q=I\) in the polarized product and square completion of [D5] §4 and using \(r=t^2\). The unaltered cross product \(2tC_t\) is important in this dimension. Its bounds are
\[
 |2tC_t|\le2\sqrt r\sqrt{T_HT_J}
            \le\sqrt r(\ell T_H+\ell^{-1}T_J)
 \qquad(\ell>0).
 \tag{9}
\]
The first inequality is direct Cauchy–Schwarz, and the second is the elementary weighted product inequality. We will use \(\ell=1\) in the first sign and \(\ell=1/5\) in the second; this is the new scalar refinement. No dimension-specific spinor identities beyond (4) are required.

The identical weighted integrability proof [D5] §4 applies: Seo Lemmas4.2–4.4 imply \(t\mathscr Dt\in L^2(d\mu)\), all terms of the exact polarized divergence are \(L^1\), and \(\gamma t^2 B\) extends \(C^1\) at \(a=0,1\) because \(t^2 B\) vanishes cubically in the vanishing spinor against the fractional power \(|U|^{2/(d-1)}\) or \(|V|^{2/(d-1)}\). Thus
\[
 \int\operatorname{div}_\mu Y\,d\mu=0 .
 \tag{10}
\]
At the endpoints \(a=0,1\), \(X=B=r=0\) and divergence is the nonnegative squared conformal gradient of \(t\). The estimates can be applied after swapping \(U,V\) to assume \(a\le1/2\): \(a\mapsto1-a,\ B,X,\gamma,h\) change sign, \(T_H,T_J\) exchange, \(t,Y\) remain unchanged.

## 4. Exact dimension-seven scalar comparisons

In this dimension
\[
 S_7^7=4\cdot7^6\pi^3/75,\quad V_0=(7/2)^7|S^7|,
 \qquad \omega=\frac{1024}{175\pi},\qquad
 \frac{1862}{1000}<\omega<\frac{1863}{1000}.
 \tag{11}
\]
Indeed \(|S^6|=16\pi^3/15, |S^7|=\pi^4/3, \mathrm B(3,4)=1/60\). The exact \(\pi\) bracket is certified by the accompanying alternating rational arctangent sums.

Use \(x=(a/(1-a))^{1/6}\in(0,1]\), for which
\[
 a=x^6/(1+x^6),\quad m=a(1-a),\quad z=1-2a,\quad
 \gamma=(1-x)(1+x^6)/(2(1+x^7)),\quad
 w=(1+x^6)^7/(1+x^7)^6.
 \tag{12}
\]
We claim
\[
 0\le h\le(\omega-1)(1-\tfrac32a),\qquad \eta_1\ge3,
 \quad 0<a\le1/2 .
 \tag{13}
\]
All three scalar signs are verified by exact ordinary Bernstein coefficients, not sampling. First \(-w''(a)\) has factored denominator
\(6x^5(x+1)^8 q_7^8\), where \(q_7=x^6-x^5+x^4-x^3+x^2-x+1=(1+x^7)/(1+x)>0\); all numerator Bernstein coefficients on \([0,1]\) are positive, minimum \(304375976253827/64217358072560\). Hence Seo Lemma4.7 implies \(h\ge0\).

For the sharper upper estimate take \(H_{\rm up}=(\omega-1)(1-3a/2)\). The ODE is \(h'=7(\omega-w-zh)/(2m)\). The residual
\[
 H_{\rm up}'-\frac7{2m}(\omega-w-zH_{\rm up})
\]
has denominator \(4(x+1)^6q_7^6\), numerator degree 48 affine in \(\omega\). At the two endpoints in (11), all univariate Bernstein coefficients are positive, with minima
\(35327742485263/5694062913250\) and \(418717702138769/68328754959000\). Hence this is an upper ODE solution. Multiplying the difference \(H_{\rm up}-h\) by \(m^{7/2}\) gives a nonnegative derivative and zero limiting weighted difference at \(a=0\), since both are bounded there and equal \(\omega-1\). This proves the upper estimate.

Eliminating \(h'\) in (5), the inequality \(\eta_1\ge3\) for \(0<a<1/2\) is exactly \(h\ge L\), where
\[
 L=\frac{\omega-w+\omega m(2/7+4\gamma^2)}
               {z+4m\gamma}.
\]
The lower comparator residual \(7(\omega-w-zL)/(2m)-L'\) has factored denominator
\[
 42(x-1)^2(x+1)^6(x^2+1)(x^4-x^2+1)q_7^6
        (x^6+x^5+x^4+x^3+x^2+x+1)^2>0
\]
on \(0<x<1\); its numerator is degree 62 affine in \(\omega\). Bernstein minima at (11) are \(151095338954/7684314875\) and \(239041194/13946125\), strictly positive. The integrating factor \(m^{7/2}\) with the bounded common endpoint gives \(h\ge L\). At \(a=1/2\) continuity gives the claimed lower bound on \(\eta_1\). This proves (13).

## 5. Exact two pointwise signs, including the weighted cross control

We prove
\[
 \tfrac32 E_0+\operatorname{div}_\mu Y\ge0,\qquad
 E_1+\tfrac{46}{25}E_0+\tfrac45\operatorname{div}_\mu Y\ge0.
 \tag{14}
\]
At \(a=0,1\) the scalar defect and \(X\) vanish and the divergence is nonnegative. The twistor weights in the second sign are positive there from \(1+46/25>6(\omega-1)/\omega\) using (11). Thus it suffices to treat \(0<a\le1/2\).

For the first sign in (14), use \(\ell=1\) in (9) as in [D5] and set \(A=3/2,\ c_T=\frac7{24}(1/m+4\gamma^2)\). From (8),(7),
\[
 A E_0+\operatorname{div}_\mu Y\ge C|X|^2-D|X|+E,
\]
\[
 C=(A-\sqrt r-2r)c_T-\gamma^2(42A+49r),\quad
 D^2=(20\gamma^2r)^2(m-r),\quad
 E=4r(c_0z\gamma-c_0A\gamma^2-m\gamma^2+(4c_0+1)\gamma^2r).
 \tag{15}
\]
The weight \(A-\sqrt r-2r\ge1/2\). Exact signs \(C>0,E\ge0,4CE-D^2\ge0\) are certified below.

For the second sign use instead \(\ell=1/5\) in (9); its smaller coefficient on \(T_H\) is essential near \(a=0\). Put \(k=46/25,\ b=4/5,\ G=3-42k\gamma^2\). By (11),(13) the twistor weights of \(E_1+k E_0\) before adding divergence are at least
\[
 w_H=1+k-\tfrac{5178}{1863}(1-a)(1-\tfrac32a),\qquad
 w_J=1+k.
\]
Indeed \(6h/\omega\le 6(1-1/\omega)(1-3a/2)\le(5178/1863)(1-3a/2)\).
After (8),(9) their lower bounds are
\[
 W=w_H-b(\sqrt r/5+2r),\quad W_J=w_J-b(5\sqrt r+2r).
\]
These are strictly positive by the exact certificate below. Use (7) with these weights to obtain
\[
 E_1+k E_0+b\,\operatorname{div}_\mu Y
 \ge W(T_H-A_H|X|^2)+W_J(T_J-A_J|X|^2)
                  +C|X|^2-D|X|+E,
 \tag{16}
\]
\[
 C=WA_H+W_JA_J+G-49b\gamma^2r,\quad
 D^2=(20b\gamma^2r)^2(m-r),
\]
\[
 E=\frac4{49}Gr+b(4c_0z\gamma r-4m\gamma^2r+(16c_0+4)\gamma^2r^2).
 \tag{17}
\]
These are the direct dimension-seven expansions of (8), with the cross control modified only in the two twistor weights (the coefficient \(D\) comes from \(X\cdot B\), not the twistor cross term). With exact signs \(C>0,E\ge0,4CE-D^2\ge0\), both retained twistor differences and the scalar quadratic are nonnegative. Moreover the determinant in (17) is strictly positive if \(r>0\), and \(C>0\) when \(r=0\). This gives equality rigidity as before.

### Finite exact certificate

With the rational variables (12), put \(r=mu^2,\ \sqrt r=x^3u/(1+x^6)\), \(0\le u\le1\), and \(p=x^4-x^2+1>0\). Use ordinary Bernstein coefficients as recalled in [D5] formula (37); for \(P(x,u)=\sum c_{ij}x^iu^j\) of bidegree \(N,M\), these are \(b_{kl}=\sum_{i\le k,j\le l}c_{ij}\binom{k}{i}\binom{l}{j}/(\binom Ni\binom Mj)\). All positive means strict positivity of the polynomial on the closed unit box, directly by the binomial theorem and partition of unity. For the two indicated rows use an exact affine dyadic split \(x\in[0,1/2]\cup[1/2,1]\), \(u\in[0,1]\) (the displayed minimum is over both subboxes); no other subdivisions are needed. All denominators and removed factors are explicit and nonnegative on the relevant region; denominators are strictly positive on \(0<x\le1\).

| Expression | Exact denominator | Numerator factor removed | Min residual Bernstein coefficient |
|---|---|---|---:|
| (15) C | \(48x^6(x+1)^2q_7^2\) | \(1\) | \(1876/299\) |
| (15) E | \(7(x+1)^2(x^2+1)^2p^2q_7^2\) | \((x-1)^2u^2x^6\) | \(3\) |
| (15) \(4CE-D^2\) | \(12(x+1)^4(x^2+1)^2p^2q_7^4\) | \((x-1)^2u^2\) | \(9\) |
| (16) W | \(15525(x^2+1)^2p^2\) | \(1\) | \(9685/12\) |
| (16) \(W_J\) | \(25(x^2+1)^2p^2\) | \(1\) | \(22\) |
| (17) C | \(372600x^6(x+1)^2q_7^2\) | \(1\) | \(344543233257/419430400\) (split) |
| (17) E | \(1225(x+1)^2(x^2+1)^2p^2q_7^2\) | \(u^2x^6\) | \(48\) |
| (17) \(4CE-D^2\) | \(57054375(x+1)^4(x^2+1)^2p^2q_7^4\) | \(u^2\) | \(158088\) (split) |

These eight exact bivariate signs and the five univariate signs in §4 are completely reproduced by the accompanying checker using rational polynomial arithmetic and exact Bernstein conversion. The formulas here generate each polynomial without relying on a numerical fit or floating point tests. The strictly positive residual coefficients and the explicit factors prove all inequalities and the strictness if \(r>0\) in (17). Thus (14) is established.

## 6. Sharpness and recombination to all complex spinors

Integrating (14) and using (10) gives \(\int E_0\ge0,\ \int(E_1+\tfrac{46}{25}E_0)\ge0\). Apply (6) with \(k=46/25\) to a nontrivial real coupled pair: if \(I>S_7^7\) the required mass claim is already true, otherwise \(1\le s^7\le\omega<1863/1000\). In particular \(s<1093/1000\). The function \((1+k)s^5-k s^7-1\) is nonnegative on this interval: its derivative has at most one sign change from positive to negative; the function is zero at 1 and strictly positive at \(1093/1000\). Both that last rational inequality and the strict upper bound of \(\omega\) by \((1093/1000)^7\) are exact checker assertions. Thus \(I\ge S_7^7\), and when equality holds the second integrated sign is zero. By continuity its nonnegative pointwise integrand vanishes throughout \(\mathcal O\). Equations (16)–(17) imply \(r=X=0\), then \(T=0\) by the strict positive twistor weights, hence \(T=\Theta=0\). The exact all-dimensional Seo Proposition6.1 classifies these real pairs.

By (3), a global minimizer may be chosen real, and its normalized pair has \(I=Q_7^7\). The preceding lower bound and known scalar Talenti upper bound yield the exact constant (1). For completeness we verify the entire equality recombination for complex spinors, rather than only existence of a real optimizer. Normalize any complex minimizing spinor to \((U,V)\) solving the coupled system, \(V=|DU|^{p-2}DU\), with \(\int|U|^q=S_7^7\). If \(U\) is real up to multiplication by \(i\) the classification already follows. Otherwise write real \(U_R,U_I\) with \(U=U_R+iU_I\). Equality in (3) gives \(Q(U_R)=Q(U_I)=S_7\), and proportional magnitudes of both the spinors and their Dirac derivatives, with one common positive ratio. Thus set
\[
 U^1=U_R/\cos\theta,\quad U^2=U_I/\sin\theta,\qquad
 V^i=|DU^i|^{p-2}DU^i,\quad 0<\theta<\pi/2.
\]
Both \(U^i,V^i\) are real normalized minimizing pairs, since they have \(q\)-mass \(S_7^7\) and sharp quotient, and the Euler–Lagrange normalization coefficient is one. They have \(T=\Theta=0\) and belong to the Seo orbit. The equality of magnitudes gives \(|U^i|=|U|,\ |DU^i|=|DU|\), hence \(|V^i|=|V|\) and
\[
 U=\cos\theta\,U^1+i\sin\theta\,U^2,\qquad
 V=\cos\theta\,V^1+i\sin\theta\,V^2 .
\]
The common magnitudes make \(\rho>0,a,\lambda\) identical for the full pair and each real pair. Linearity of the twistor operator over \(\mathbb C\) implies \(T=0\) for the full pair. Seo formula (4.13), with at least one of \(1+2a\gamma,1-2(1-a)\gamma\) nonzero, implies \(X=0\). Since \(a,\lambda\) are common, \(B=-d\lambda^{-1}\nabla a/2\) is exactly the same as for the real pair, giving \(|B|^2=m\) and \(\Theta=0\). All-dimensional Seo Proposition6.1 then gives exactly (2) for the complex pair also. Conversely all those spinors attain equality by the known Talenti and Kelvin constructions. This completes both the sharp norm and full optimizer theorem.

## 7. Source and audit gate

- Exact source Seo all-dimensional Lemmas2.3,2.5,4.1–4.7, Proposition5.1, Lemma5.2 and Proposition6.1 verified in [D5]. Real Clifford \(\mathbb R^8\) representation by octonion left multiplications uses standard alternativity and Clifford identities, here explained. The new contribution is the dimension-seven real reduction plus weighted divergence cross estimate and exact scalar positivity.
- Exact certificate /agent_notes/FrankLoss-Seo-DimensionSevenDiracSobolev-ExactBernsteinSignCertificate.py (repository name \`check_bernstein.py\`), reproduces all signs, with just one dyadic split in two rows, rational \(\pi\) interval, volume endpoint. Independent audits completed: root and both prior/discovery peers reconstructed the complete proof, HARD. The root and prior independently ran the exact rational checker (all 13 comparisons/signs and π/volume bounds, PASS). Discovery independently constructed a different BigInt symbolic sign certificate, including exact dyadic subdivision and all strict minima. No gap found under the explicitly credited Seo and dimension-five inputs.
- Current exact direct and native dual16:57–16:58 UTC AIRR5,406 live and WRS14,045 cached, no exact dimensions6–8 sharp critical Dirac quotient beyond Seo low dimensions found. Explicit general real/chiral Clifford theory and lower dimensions credited, no novelty claim there. Own immutable d28b6a865 tree gate as recorded in D5 plus newly published dimension-five distinct pinned parent; no dimension-seven exact own packet. No claim for \(d=8\) or higher.
