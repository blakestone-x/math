# Quantitative instability and smooth nonuniqueness for Fang's sparse planar-shadow data

## Main results and exact source

Yiheng Fang, *Determining convex bodies from directly congruent planar shadows*, November 2026, Hexagon manuscript 2612.00158v1, https://hexagonmath.org/pdf/2612.00158v1, Theorem 2 and equations (1)–(3), proves uniqueness and a finite degree-dependent Lipschitz constant for a sparse data set consisting of the normalized circle means and magnitudes of the third circle Fourier coefficients. The introduction on printed page 3 explicitly leaves the growth of this constant with the polynomial degree open. Fang's broader Theorem 1 already claims full exact recovery of arbitrary convex bodies from directly congruent planar shadows in every dimension at least three, and Theorem 2 also proves finite polynomial-band uniqueness from whole shadows allowing either orientation. We do not claim any novelty for those results and do not challenge direct congruence recovery.

We give the following complementary quantitative and negative results, using the exact sparse data and spatial error of Fang's Theorem 2:

1. Let \(C_D^*\) be the optimal stability constant for two convex bodies in dimension three with spherical-polynomial support of degree at most \(D\). Then for absolute constants \(c,C>0\) and all \(D\ge5\),
\[
               c\,D^{-3/2}2^{(D-4)/2}
                    \le C_D^*\le \exp(CD^2).
\tag{1}
\]
In particular there is no polynomial-in-degree stability estimate. We give explicit elementary constants in both bounds. The precise optimal order between these bounds remains open here; no matching exponential upper is asserted.

2. Without a finite degree cutoff, the sparse data do not determine even smooth positively curved constant-width bodies: there are uncountably many mutually inequivalent such bodies, modulo translations and point reflection, with exactly the same means and third-mode magnitudes in every plane. In fact the ambiguity persists when magnitudes of any fixed finite collection of translation-invariant circle Fourier frequencies are supplied. They can all be arbitrarily close to the unit ball in the smooth support-function topology. This uses an exact Abel inverse for prescribed smooth zonal third-mode profiles, not a numerical approximation or a claim about full planar shadows.

Both conclusions extend to every fixed ambient dimension \(n\ge3\), with the upper exponent constant allowed to depend on \(n\); see Section 6.

These results supply a quantitative answer to the specific growth issue and an exact smooth obstruction explaining why a degree-independent inverse cannot extend to general bodies. They are solely about the sparse magnitude-and-mean data.

## 1. Definitions and reductions

Use normalized surface measure on \(S^2\) and normalized Haar measure on \(SO(3)\), with all suprema over the indicated compact sphere or rotation group. For an oriented frame \(R=(x,y,n)\in SO(3)\), put
\[
 T_m h(R)=\frac1{2\pi}\int_0^{2\pi}
                 h(x\cos t+y\sin t)e^{-imt}\,dt,\qquad
 Ah(n)=T_0h(R).
\tag{2}
\]
The mean and the magnitude \(|T_mh|\) do not depend on the in-plane frame. Below \(T_3\) on real sphere functions has complex values; \(T_{-3}h=\overline{T_3h}\) on real frames. Define, exactly as in Fang,
\[
 \begin{aligned}
 \delta(K,L)&=\max\{\|A(h_K-h_L)\|_\infty,\,
                \||T_3h_K|-|T_3h_L|\|_\infty\},\\
 d_\pm(K,L)&=\inf_{\epsilon\in\{1,-1\},\,a\in\mathbb R^3}
                        d_H(L,a+\epsilon K).
 \end{aligned}
\tag{3}
\]
Recall \(d_H(K,L)=\|h_K-h_L\|_\infty\). Let \(C_D^*\) be the smallest number \(C'\) such that
\(d_\pm(K,L)\le C'\delta(K,L)\) for every pair of convex bodies with full support functions restrictions of polynomials of total degree at most \(D\). This is the optimal constant for the first inequality of Fang (3). The same upper bound also works if one substitutes Fang's larger full-shadow discrepancy for \(\delta\), by Fang's inequality \(\delta\le\Delta_O\); our lower bound concerns \(\delta\), not necessarily \(\Delta_O\).

We use the real bilinear polarized form already in Fang, Section 6.1:
\[
 B(f,g)(R)=\tfrac12\big(T_3 f(R)T_{-3}g(R)
                           +T_{-3}f(R)T_3g(R)\big)
                         =\Re(T_3f\,\overline{T_3g}).
\tag{4}
\]
Let \(E_D\) be the even spherical polynomials with degree at most \(D\), and \(O_D\) the odd spherical polynomials of degree at most \(D\) with zero first-harmonic projection. For \(f,g\in O_D\), our principal quantitative estimate is
\[
                       \|B(f,g)\|_\infty
                         \ge e^{-C_0 D^2}\|f\|_\infty\|g\|_\infty
\tag{5}
\]
with an absolute \(C_0\), proved in Section 2.

To see how this bounds the desired inverse, write the two supports as \(h_K=e+p+\ell\), \(h_L=\widetilde e+q+\widetilde\ell\) with even parts \(e,\widetilde e\), \(p,q\in O_D\), and linear forms \(\ell,\widetilde\ell\). The normalizations are their standard degree-one orthogonal projections. Then \(A\) kills the odd parts, and \(T_3\) kills the even parts and linear forms. By polarization,
\[
 B(p+q,p-q)=|T_3h_K|^2-|T_3h_L|^2.
\]
Since \(\|T_3 p\|_\infty\le\|p\|_\infty\), equation (3) gives
\[
 \|B(p+q,p-q)\|_\infty
 \le \delta(K,L)(\|p\|_\infty+\|q\|_\infty)
 \le 2\delta(K,L)\max\{\|p+q\|_\infty,\|p-q\|_\infty\}.
\tag{6}
\]
If one of \(p\pm q\) vanishes the spatial sign is immediate. Otherwise cancel the larger norm in (5)–(6):
\[
              \min\{\|p+q\|_\infty,\|p-q\|_\infty\}
                      \le 2 e^{C_0D^2}\delta(K,L).
\tag{7}
\]

For the even part no exponentially large loss is needed. Decompose \(e-\widetilde e\) into orthogonal real spherical harmonics \(u_l\) of even degrees \(l\le D\). The classical normalized Funk mean multiplier on degree \(l=2j\) is \(P_{2j}(0)=(-1)^j4^{-j}\binom{2j}{j}\), where \(P_l\) is the Legendre polynomial normalized by \(P_l(1)=1\); the absolute value is at least \(1/(2j+1)\), since the central binomial coefficient is the largest of the \(2j+1\) coefficients with sum \(4^j\). This multiplier follows directly from the addition theorem and rotation equivariance, evaluating the zonal harmonic on the equator. Moreover
\[
                          \|u_l\|_\infty
                                     \le \sqrt{2l+1}\|u_l\|_2
\tag{8}
\]
by the normalized spherical harmonic reproducing kernel, whose diagonal value is \(2l+1\). Orthogonality and the multiplier lower bound therefore give
\[
 \|e-\widetilde e\|_\infty\le
   \sum_{0\le l\le D,\ l\ {\rm even}}\sqrt{2l+1}(l+1)
      \|A(e-\widetilde e)\|_2
   \le (D+1)^2\sqrt{2D+1}\,\delta(K,L).
\tag{9}
\]
Choose the sign in (7) and remove the corresponding difference of the linear forms by translation. Equations (7), (9) yield the asserted upper bound of (1) once (5) is established.

## 2. Quantitative polarized nondegeneracy

Fang's Lemma 6.1 uses a complex boost of an orthonormal frame to exhibit a nonzero leading Laurent coefficient in the polarized data, proving qualitative nondegeneracy at fixed degree. To quantify uniformly when the highest-degree coefficient of either unknown polynomial can be arbitrarily tiny, we retain the leading contribution of every harmonic degree simultaneously. Orthogonality across degrees controls the combined signal, while a multivariate polynomial-product estimate controls its overlap.

### 2.1. Principal terms and remainder in a complex frame

Write \(f=\sum_{l} f_l\), where \(l\) ranges over odd integers \(3\le l\le D\), and \(f_l\) is the restriction of the unique homogeneous harmonic polynomial \(P_l\) of degree \(l\) (in this section the notation \(P_l\) denotes this harmonic, not the Legendre polynomial of Section 1). Similarly for \(g\). Set
\[
 v=e_1-i e_3,\quad \bar v=e_1+i e_3,\quad
 x_b=\tfrac12(bv+b^{-1}\bar v),\qquad b\in\mathbb C\setminus\{0\}.
\]
For \(|b|=1\) the pair \((x_b,e_2)\) is real orthonormal. For any \(R\in SO(3)\) define the complex Laurent polynomials
\[
 L_{\pm,l}(R,b)=\frac1{2\pi}\int_0^{2\pi}
                  P_l\big(R(x_b\cos t+e_2\sin t)\big)
                                  e^{\mp 3it}\,dt .
\tag{10}
\]
Their powers of \(b\) belong to \([-l,l]\). The coefficient of \(b^l\) is the same for both signs, namely
\[
 [b^l]L_{\pm,l}(R,b)=c_l P_l(Rv),\qquad
 c_l=4^{-l}\binom{l}{(l-3)/2}\ge4^{-l}.
\tag{11}
\]
Indeed only the \(bv\cos t/2\) factor in every one of the \(l\) slots yields the top exponent, and the normalized Fourier coefficient of \(\cos^l t\) at either frequency \(3\) or \(-3\) is \(2^{-l}\binom{l}{(l-3)/2}\). This is precisely Fang's leading coefficient (21), applied separately to each harmonic degree.

For \(|b|=1\), \(|L_{\pm,l}(R,b)|\le\|f_l\|_\infty\le\sqrt{2l+1}\|f_l\|_2\) for each real \(R\) by (8). Every Laurent coefficient is bounded in absolute value by this same circle supremum (take its Fourier coefficient as a function of the phase of \(b\)). Thus for real \(b\ge2\) the remainder after removing the leading term satisfies
\[
 |L_{\pm,l}(R,b)-b^l c_l P_l(Rv)|
            \le 2 b^{l-1}\sqrt{2l+1}\|f_l\|_2.
\tag{12}
\]

For reference, we give the exact harmonic norm controls needed for the leading term. Let \(U_l(R)=P_l(Rv)\) and \(N_l=2l+1\). The complex Hilbert space of degree-\(l\) spherical harmonics, with normalized sphere \(L^2\) norm, is the classical irreducible \(SO(3)\) representation of dimension \(N_l\). The evaluation functional \(P\mapsto P(v)\) has operator norm \(E_l\) on this space. By Haar averaging its rank-one form is scalar, and taking the trace gives
\[
                 \|U_l\|_{L^2(SO(3))}
                        = E_l N_l^{-1/2}\|f_l\|_2.
\tag{13}
\]
In more detail, the positive form \(\int |P(Rv)|^2dR\) is invariant under the group, hence scalar by irreducibility. The trace of its matrix in an orthonormal harmonic basis is
\(\sum_j\int|P_{l,j}(Rv)|^2dR=E_l^2\), since the evaluation norm is unchanged by real rotations. This establishes the normalization. Also
\[
 E_l\ge 2^l
\]
by testing with the harmonic polynomial \(P(x)=(x_1+i x_3)^l\), whose restriction has norm at most one on \(S^2\), and whose value at \(v\) is \(2^l\). This polynomial is harmonic because its complex linear coefficient has bilinear square zero. Finally the pointwise evaluation inequality and (13) give
\[
                       \|U_l\|_\infty
                            \le\sqrt{N_l}\|U_l\|_2 .
\tag{14}
\]
These are standard finite-dimensional harmonic representation facts; irreducibility here is the same classical mechanism used in the Myroshnychenko–Ryabogin–Saroglou planar rotational symmetry paper and is not a new ingredient.

The functions \(U_l\) for different degrees are mutually orthogonal in Haar \(L^2\). For example, the left rotational Casimir acts on \(R\mapsto P_l(Rv)\) by the eigenvalue \(l(l+1)\); the identity on homogeneous harmonic polynomials is algebraic and evaluates equally at the complex vector \(Rv\), and the Casimir is self-adjoint on the compact group. Distinct eigenvalues give the claimed orthogonality.

For the fixed boost \(b\ge2\), put
\[
 S_f(R)=\sum_l b^l c_l U_l(R),\qquad
 s_l=b^l c_l\|U_l\|_2 .
\]
Thus \(\|S_f\|_2^2=\sum_l s_l^2\). By (11), (13),
\[
       s_l\ge b^l 2^{-l}N_l^{-1/2}\|f_l\|_2 .
\tag{15}
\]
Summing (14) and using \(\sum_{l=0}^D N_l=(D+1)^2\) gives
\[
                         \|S_f\|_\infty
                                   \le (D+1)\|S_f\|_2.
\tag{16}
\]
We also have
\[
 \|f\|_\infty\le
   \sum_l\sqrt{N_l}\|f_l\|_2
   \le K_D\|S_f\|_2,\qquad
 K_D=(2D+1)2^D\sqrt{D+1},
\tag{17}
\]
where we used \(b^l\ge1\), (15), Cauchy–Schwarz, and at most \(D+1\) summands. The estimates do not require any individual highest coefficient of \(f\) to be bounded away from zero.

Define \(L_{\pm,f}=\sum_l L_{\pm,l}\). Summing (12) with (15) gives
\[
                   L_{\pm,f}(R,b)=S_f(R)+E_{\pm,f}(R,b),
 \qquad \|E_{\pm,f}(\cdot,b)\|_\infty
                          \le \frac{J_D}{b}\|S_f\|_2,
                  \quad J_D=2K_D .
\tag{18}
\]
All the same bounds hold for \(g\).

### 2.2. A polynomial product estimate on the rotation group

We need a quantitative inequality for the product of the principal terms, even if the large values of the two principal terms lie in very different regions.

We first record the elementary Mahler measure estimate. If \(P(z_1,\ldots,z_k)\) is a nonzero complex polynomial of coordinate degrees at most \(d_i\), define
\[
 {\cal M}(P)=\exp\left[
         \frac1{(2\pi)^k}\int_{[0,2\pi]^k}
          \log |P(e^{it_1},\ldots,e^{it_k})|\,dt\right].
\]
The logarithm has finite integral. For completeness, in one variable Jensen's formula (or integration of each factor \(z-a\)) gives
\({\cal M}(a\prod(z-\alpha_j))=|a|\prod\max(1,|\alpha_j|)>0\).
Each coefficient is bounded by \(2^d{\cal M}(P)\) from the elementary symmetric expansion of the factors. In several variables fix the other variables and apply this bound to any nonzero coefficient polynomial in one variable:
\[
       \int\log|P(e^{it_1},z')|\,\frac{dt_1}{2\pi}
                    \ge \log|P_j(z')|-d_1\log 2.
\]
Here we may discard the null set of \(z'\) where the chosen coefficient is zero; a nonzero polynomial has a null zero set on the torus by induction on the number of variables and the finite zero sets in one variable. The logarithm's positive part is uniformly bounded above on the torus. The inequality and the induction hypothesis about the integrability of \(\log|P_j|\) then establish integrability of the negative part by Fubini–Tonelli. Iterating the coefficient estimate over the remaining variables proves
\[
             |\text{any coefficient of }P|
                          \le 2^{\sum_i d_i}{\cal M}(P).
\tag{19}
\]
Consequently the sup norm on the torus is at most
\[
              \|P\|_{\infty,\mathbb T^k}
                      \le \Big(\prod_i(d_i+1)\Big)
                           2^{\sum_i d_i}{\cal M}(P).
\tag{20}
\]
By the pointwise equality of the logarithms away from the null zero sets, \({\cal M}(PQ)={\cal M}(P){\cal M}(Q)\).

Parameterize \(SO(3)\) by Euler rotations
\(R=R_z(\alpha)R_y(\beta)R_z(\gamma)\); allowing all three angles in \([0,2\pi]\) covers the entire group. Each matrix entry is a trigonometric polynomial of degree at most one separately in each angle. Hence each \(P_l(Rv)\), and therefore each \(S_f,S_g\), is a trigonometric polynomial of degree at most \(D\) separately in each angle. Multiplying by the monomial \((z_1z_2z_3)^D\), where \(z_i=e^{it_i}\), gives an ordinary polynomial of coordinate degrees at most \(2D\) without changing the absolute value on the real torus. Let
\[
                         M_D=(2D+1)^3\,2^{6D}.
\]
Using (20) for the two factors and multiplicativity of Mahler measure for their product, and noting that the supremum is exactly the one over \(SO(3)\), proves
\[
 \|S_f S_g\|_\infty\ge M_D^{-2}\|S_f\|_\infty\|S_g\|_\infty
                    \ge M_D^{-2}\|S_f\|_2\|S_g\|_2 .
\tag{21}
\]
If one factor is zero, the statement is automatic; otherwise all logarithmic definitions used above are valid.

### 2.3. Recovering a quantitative bound on the real frames

For real \(R\) and complex \(b\ne0\) put
\[
 {\cal B}(R,b)=\tfrac12
       \big(L_{+,f}(R,b)L_{-,g}(R,b)
                          +L_{-,f}(R,b)L_{+,g}(R,b)\big).
\tag{22}
\]
For \(|b|=1\) this is exactly \(B(f,g)\) at the corresponding real frame, by (4), (10); away from that circle it is its specified Laurent continuation, with no complex conjugation in (22). Its Laurent degree in either direction is at most \(2D\).

Choose once and for all
\[
                        b=16(D+1)J_D M_D^2\ge2 .
\tag{23}
\]
Then \(J_D/b=1/[16(D+1)M_D^2]=:\xi\). By (16), (18), expansion of (22) gives
\[
 \|{\cal B}(\cdot,b)-S_fS_g\|_\infty
       \le [2(D+1)\xi+\xi^2]\|S_f\|_2\|S_g\|_2
       \le \tfrac12 M_D^{-2}\|S_f\|_2\|S_g\|_2 .
\]
In conjunction with (21) this proves
\[
              \sup_R|{\cal B}(R,b)|
                         \ge \tfrac12 M_D^{-2}\|S_f\|_2\|S_g\|_2 .
\tag{24}
\]

On the other hand, each Laurent coefficient of \({\cal B}(R,b)\), for fixed real \(R\), has modulus at most \(\|B(f,g)\|_\infty\), by its integral over \(|b|=1\). Hence for the positive \(b\) in (23),
\[
        \sup_R|{\cal B}(R,b)|\le (4D+1)b^{2D}\|B(f,g)\|_\infty.
\tag{25}
\]
Combining (17), (24), (25) gives the explicit bound
\[
 \boxed{\displaystyle
 \|B(f,g)\|_\infty \ge
       \frac{\|f\|_\infty\|g\|_\infty}
          {2(4D+1)b^{2D} M_D^2 K_D^2},
 \quad b=16(D+1)(2K_D) M_D^2 .
 }
\tag{26}
\]
Since \(\log K_D,\log M_D,\log b=O(D)\), the denominator in (26) is \(\exp(O(D^2))\) with absolute implied constants. This is (5), and completes the proof of the upper stability bound through (7)–(9). Unlike a compactness-only constant, every quantity in (26) is explicit. The estimated quadratic exponent is not asserted to be optimal.

## 3. An exponential lower bound for the optimal stability constant

We now use only zonal functions on \(S^2\). Fix the axis \(e_3\), let \(t=u\cdot e_3\), and consider an odd polynomial \(\phi(t)\). For a plane \(P\), put \(r=|\operatorname{proj}_P e_3|\) and \(s=r^2\in[0,1]\). If \(r>0\), take the first unit vector of its oriented frame along \(\operatorname{proj}_P e_3\), so on the circle \(t=r\cos\theta\). By the binomial expansion of \(\cos^j\theta\), for each integer \(j\ge0\) the support perturbation \(t^{2j+3}\) has third Fourier coefficient
\[
              2^{-(2j+3)}\binom{2j+3}{j}\,
                         r^{2j+3}
               = d_j s^{3/2}s^j,\qquad d_j>0 .
\tag{27}
\]
The same formula gives zero for \(r=0\). Thus every profile \(s^{3/2}p(s)\) with \(p\) a real polynomial of degree at most \(k\) is exactly the third coefficient of an odd zonal spherical polynomial of degree at most \(D_k=2k+3\), in this frame. An arbitrary oriented in-plane frame multiplies every such coefficient by the same unit phase, so all magnitudes and the following real combinations are frame-independent.

For \(k\ge1\) define
\[
 a_k(s)=s^{3/2}(1-s)^k,\qquad b_k(s)=s^{k+3/2}.
\]
Both are nonnegative, \(\|b_k\|_\infty=1\), and
\[
     m_k:=\|a_k\|_\infty
         \ge (k+1)^{-3/2}\left(\frac{k}{k+1}\right)^k
         \ge e^{-1}(k+1)^{-3/2},
\tag{28}
\]
by evaluating at \(s=1/(k+1)\) and using \((1+1/k)^k\le e\). Let \(A_k,B_k\) be the odd zonal polynomial perturbations given by (27) for the target profiles \(a_k/m_k,\ b_k\), respectively. In particular their third-mode norms are both one. On \(s\le1/2\) we have \(b_k(s)\le2^{-k}\); on \(s\ge1/2\) we have \(a_k(s)/m_k\le e(k+1)^{3/2}2^{-k}\). Thus everywhere
\[
              \min\{a_k(s)/m_k,b_k(s)\}
                          \le e(k+1)^{3/2}2^{-k}.
\tag{29}
\]

Choose a common positive radius \(R\) sufficiently large that both smooth functions
\[
                 h_K=R+A_k+B_k,\qquad h_L=R+A_k-B_k
\tag{30}
\]
are support functions of smooth strictly positively curved convex bodies. This can always be done because \(A_k,B_k\) have bounded spherical Hessians and adding \(R\) adds \(R I\) to the curvature-radius tensor \(\nabla_S^2h+hI\). More explicitly, for a smooth function \(h\) of this form taking \(R>\|A_k\|_\infty+\|B_k\|_\infty\) and larger than the norm of the possible Hessian perturbations makes its positive homogeneous extension convex, positive, and strictly positively curved on the sphere; along lines through the origin the opposite values sum to \(2R>0\). The usual support-gradient construction gives a full-dimensional compact convex body containing a ball. The odd perturbations have zero circle mean, so both means equal \(R\).

The difference of the two magnitude profiles equals
\[
            |\,|a_k/m_k+b_k|-|a_k/m_k-b_k|\,|
                         =2\min\{a_k/m_k,b_k\},
\]
and therefore (29) gives
\[
                       \delta(K,L)\le 2 e(k+1)^{3/2}2^{-k}.
\tag{31}
\]
For either spatial sign and every translation, the third coefficient of the difference of the supports is a signed multiple of either \(2A_k\) or \(2B_k\): translations are first harmonics, and spatial point reflection reverses the odd part, leaving the common even part unchanged. Since \(\|T_3 f\|_\infty\le\|f\|_\infty\), their normalized third-mode norms give
\[
                                d_\pm(K,L)\ge2 .
\tag{32}
\]
Consequently
\[
                     C_{2k+3}^*\ge \frac{2^k}{e(k+1)^{3/2}}.
\tag{33}
\]
Taking \(k=\lfloor(D-3)/2\rfloor\) for \(D\ge5\) (so \(2k+3\le D\), and \(2^k\ge2^{(D-4)/2}\)) proves the lower inequality of (1) with an absolute positive constant. This lower bound is invariant under simultaneous positive scaling of the supports. If desired, take large \(R\) and divide both bodies by \(R\), to achieve arbitrary proximity to a ball without changing their stability ratio. The data in this argument are exactly \(\delta\) from (3); no assertion about a corresponding lower bound for all-shape discrepancy is made.

## 4. Exact Abel inverse for smooth zonal third-mode profiles

The preceding lower bound is a polynomial analogue of disjoint third-mode profiles. We now solve the smooth profile prescription problem exactly. This yields genuine nonuniqueness for the sparse data well beyond polynomial-band instability.

Let \(\phi\) be a smooth odd function of one real variable on a neighborhood of \([-1,1]\), with \(\phi=0\) near zero for the construction below, and let \(h_{\rm odd}(u)=\phi(u\cdot e_3)\). In the same preferred frame and notation \(r=\sqrt s\), \(r>0\), its third coefficient is real and equals
\[
 T_3 h_{\rm odd}
      =\frac2\pi\int_0^r\frac{\phi(t)}{\sqrt{r^2-t^2}}
                           \left(4\frac{t^3}{r^3}-3\frac tr\right)\,dt .
\tag{34}
\]
Indeed the sine coefficient is zero by the evenness in \(\theta\) of \(\phi(r\cos\theta)\). The cosine coefficient reduces to four equal quadrant integrals because \(\phi\) is odd and \(\cos 3(\pi-\theta)=-\cos3\theta\). The substitution \(t=r\cos\theta\) on the first quadrant then gives (34), with the normalization in (2).

Write \(\phi(t)=t\psi(t^2)\), and introduce
\[
 M(s)=\int_0^s \frac{\sqrt v\,\psi(v)}{\sqrt{s-v}}\,dv,\qquad
 N(s)=\int_0^s \frac{v^{3/2}\psi(v)}{\sqrt{s-v}}\,dv .
\]
The substitution \(v=t^2\) in (34) gives
\[
 T_3h_{\rm odd}
   =\frac{4N(s)-3sM(s)}{\pi s^{3/2}}.
\tag{35}
\]
Because
\[
 N(s)=sM(s)-\int_0^s \sqrt v\,\psi(v)\sqrt{s-v}\,dv
     =sM(s)-\tfrac12\int_0^s M(w)\,dw ,
\]
where the second equality is obtained by Fubini and integrating
\(\int_v^s (w-v)^{-1/2}dw=2\sqrt{s-v}\), equation (35) is precisely
\[
 T_3h_{\rm odd}
              =\frac{sM(s)-2\int_0^sM(w)\,dw}{\pi s^{3/2}} .
\tag{36}
\]

**Profile prescription lemma.** Every real \(F\in C_c^\infty((0,1))\) is the exact preferred-frame third coefficient \(F(s)\) of a smooth odd zonal perturbation \(\phi_F(u\cdot e_3)\) as above.

To prove it, extend \(F\) by zero outside \((0,1)\) to a neighborhood of \([0,1]\), including beyond 1. Let
\[
 H(s)=\pi s^2\int_0^s w^{-3/2}F(w)\,dw,\qquad
 M(s)=H'(s).
\tag{37}
\]
These functions extend smoothly by zero near \(s=0\), since \(F\) vanishes in a neighborhood of zero. Direct differentiation gives \(sH'(s)-2H(s)=\pi s^{3/2}F(s)\), and \(H(s)=\int_0^sM(w)dw\).

Define the inverse Abel density
\[
 \chi(v)=\frac1\pi\frac d{dv}\int_0^v \frac{M(s)}{\sqrt{v-s}}\,ds
 \qquad(v>0).
\tag{38}
\]
This is smooth on a neighborhood of \([0,1]\) after extension by zero near zero. To verify this carefully, extend \(M\) smoothly a little beyond 1 and by zero for negative arguments. For \(v\) in a compact slightly enlarged interval around \([0,1]\), the integral in (38) is a convolution of \(M(v-y)\) with the locally integrable kernel \(y^{-1/2}\mathbf 1_{y>0}\), integrating over a common bounded range because \(M\) vanishes near zero and on the negative half-line. Every derivative can be transferred to \(M\) under that integral, with a common integrable bound on each compact interval. Hence (38) is smooth, even across the initial zero interval.

By Abel's exact identity,
\[
                          M(s)=\int_0^s \frac{\chi(v)}{\sqrt{s-v}}\,dv .
\tag{39}
\]
Here is a direct check avoiding endpoint ambiguities. Integrating twice against the kernel \(s^{-1/2}\) produces convolution with the constant \(\pi\), since
\(\int_t^s(v-t)^{-1/2}(s-v)^{-1/2}dv=\pi\).
For our smooth \(M\), the derivative in (38) can be moved to \(M\) because \(M\) is identically zero near zero. Therefore convolution once more gives \(\pi^{-1}\pi \int_0^s M'(w)dw=M(s)\), proving (39). Interchanging the integrals here is justified by the locally bounded smooth input and the positive integrable absolute kernel.

Set for \(t\ne0\)
\[
                    \phi_F(t)=\operatorname{sgn}(t)\chi(t^2),
                         \qquad \phi_F(0)=0 .
\tag{40}
\]
This is smooth and odd on a neighborhood of \([-1,1]\), including both poles and the origin: it is identically zero near zero and \(\chi\) is smooth throughout a neighborhood of \([0,1]\). We can write \(\phi_F(t)=t\psi(t^2)\) with \(\psi(v)=\chi(v)/\sqrt v\) for \(v>0\), smoothly extended by zero near zero. Thus (39) is exactly the defining \(M\) in (35)–(36). Equations (36), (37) give \(T_3 h_{\rm odd}=F(s)\) for \(s>0\); at \(s=0\) both sides vanish because the circle lies in \(u\cdot e_3=0\) and \(F\) is zero near zero. This completes the proof of the profile prescription lemma.

## 5. A continuum of smooth bodies with identical sparse planar data

Choose countably many pairwise disjoint nonempty open intervals \(I_j\) contained in \((1/4,3/4)\), and choose a nonzero real smooth function \(F_j\) with compact support inside each \(I_j\). The intervals and compact supports can, for example, shrink toward a single point in \((1/4,3/4)\); nothing requires a lower bound on their sizes. Let \(\phi_j=\phi_{F_j}\) be the smooth odd inverse profiles given by the lemma. Choose positive scalars \(\lambda_j>0\) so small that
\[
             \lambda_j \max_{0\le m\le j+2}
                       \|\phi_j^{(m)}\|_{L^\infty([-1,1])}
                               \le 2^{-j}.
\tag{41}
\]
This is possible individually for every \(j\), since each indicated norm is finite. For every sign sequence \(\epsilon=(\epsilon_j)_{j\ge1}\in\{-1,1\}^{\mathbb N}\) put
\[
                G_\epsilon(u)=
                 \sum_{j=1}^\infty \epsilon_j\lambda_j
                                     \phi_j(u\cdot e_3).
\tag{42}
\]
All derivatives in local sphere charts converge absolutely and uniformly for every finite order, by the chain rule, the bounded derivatives of \(u\mapsto u\cdot e_3\) on compact charts, and (41) for all sufficiently large \(j\) at each given order. Hence \(G_\epsilon\) is a smooth odd sphere function, with uniform finite bounds on every smooth seminorm independent of the signs. In particular the spherical \(C^2\) bound is uniform.

For a fixed sufficiently small positive \(\tau\), let \(K_\epsilon\) be the body with support
\[
                               h_\epsilon(u)=1+\tau G_\epsilon(u).
\tag{43}
\]
The uniform \(C^2\) bound makes \(\nabla_S^2 h_\epsilon+h_\epsilon I\) positive definite for all signs simultaneously and \(\tau\) small enough; also \(\inf h_\epsilon>0\). By the same support-gradient criterion discussed in Section 3, all these are smooth strictly positively curved compact full-dimensional convex bodies. Their width is exactly two, because the perturbation is odd. The family can be put into any prescribed neighborhood of the unit-ball support in the \(C^\infty\) topology by making \(\tau\) sufficiently small: that topology has neighborhoods determined by finitely many smooth seminorms, each uniformly bounded in (42). In fact the family tends uniformly to the ball in every fixed smooth seminorm as \(\tau\downarrow0\).

Every circle mean of (43) equals one. Its third coefficient in the preferred frame is, by uniform convergence, linearity, and the profile lemma,
\[
                           \tau\sum_j\epsilon_j\lambda_j F_j(s).
\tag{44}
\]
All the \(F_j\) have disjoint supports, so at each \(s\) at most one summand is nonzero. Consequently the magnitude of (44) is independent of \(\epsilon\). The same holds on every actual oriented frame, since a frame change multiplies (44) by a common unit phase; for \(s=0\) it is zero. Thus \(\delta(K_\epsilon,K_{\epsilon'})=0\) for every pair.

Finally suppose \(K_{\epsilon'}=a+\sigma K_\epsilon\) with \(\sigma=\pm1\). Taking third Fourier coefficients removes the translation and multiplies the odd terms by \(\sigma\). At a point of \(I_j\) where \(F_j\ne0\), equation (44) then forces \(\epsilon'_j=\sigma\epsilon_j\). This must hold for every \(j\), so the only possible equivalences within the family are simultaneous global sign reversal (or identical sign sequences). Conversely a global sign reversal is indeed point reflection because the even support is common. Restricting, for example, to sign sequences with \(\epsilon_1=1\) therefore gives uncountably many mutually inequivalent bodies modulo translations and point reflection, all with exactly the same sparse data. This proves the second main result.

## 6. Extensions to all dimensions and any finite number of sparse magnitude modes

### 6.1. All ambient dimensions \(n\ge3\)

Fang's sparse-data Theorem 2 is stated in dimension three. Both our quantitative bounds and our smooth counterexamples extend to every fixed dimension \(n\ge3\). We give the details rather than requiring a compatibility assumption on signs or translations between different three-dimensional subspaces.

For a convex body in \(\mathbb R^n\), define precisely the same sparse data by (2) on every oriented orthonormal two-frame, using \(A=T_0\) as a function of the corresponding plane rather than its normal line, and define spatial error and discrepancy by (3), with \(a\in\mathbb R^n\). Write \(C_{n,D}^*\) for its optimal finite degree stability constant. Then the bounds we prove are
\[
         \frac{2^k}{e(k+1)^{3/2}}\le C_{n,D}^*
                         \le \exp(C_n D^2)
         \qquad\big(k=\lfloor(D-3)/2\rfloor\ge1\big).
\tag{45}
\]
The lower bound follows identically from (27)–(33), because on a plane in any \(\mathbb R^n\) the preferred angular variable still satisfies \(u\cdot e_3=\sqrt s\cos\theta\) with \(s=|\operatorname{proj}_P e_3|^2\), and the full interval \(s\in[0,1]\) is attained (choose the plane to contain \(e_3\), perpendicular to it, or continuously tilted between). The homogeneous support convexity construction is valid in every dimension. The exact Abel profile lemma and uncountable family in Sections 4–5 likewise depend solely on this angular formula and the uniform \(C^2\) support bound, and are valid without change for \(\mathbb R^n\).

For clarity, here is the full higher-dimensional quantitative transfer. Decompose the supports into their even, odd degree-one-free, and linear parts with respect to normalized surface measure in dimension \(n\). Equations (4), (6), (7) remain exactly the same once we establish the dimension-\(n\) version of (5). To bound the even part, restrict it to any three-dimensional linear subspace \(W\); this produces an even spherical polynomial of degree at most \(D\) in \(W\). Its every circle mean was included among the measured plane means. Equation (9) therefore bounds the sup norm on \(S^{n-1}\cap W\) by \((D+1)^2\sqrt{2D+1}\) times the ambient \(\delta\), independent of \(W\). Every unit vector lies in some such \(W\), proving the corresponding ambient bound.

For the odd polarization estimate, use \(R\in SO(n)\) with Haar probability measure; its first two columns give the measured two-frame. Use the same vector \(v=e_1-ie_3\) and boost \(x_b=(bv+b^{-1}\bar v)/2\), keeping \(e_2\) fixed. For \(|b|=1\), \((x_b,e_2)\) is still a real orthonormal two-frame. Define (10) for the degree-\(l\) homogeneous harmonic polynomials on \(\mathbb R^n\), and (11) holds identically because the calculation uses only the \(l\) slots of that polynomial restricted to this two-frame. Let
\[
 N_{n,l}=\dim {\cal H}_l(\mathbb R^n)
         =\binom{n+l-1}{l}-\binom{n+l-3}{l-2},
\]
with the second binomial treated as zero when \(l<2\), and
\[
 N_{\max}=\max_{0\le l\le D}N_{n,l},\qquad
 A_{n,D}=\left(\sum_{l=0}^D N_{n,l}\right)^{1/2}.
\]
The usual decomposition into harmonic polynomials of fixed degree and the irreducibility of their complex rotation representations hold for \(SO(n)\) in every \(n\ge3\). These are standard spherical harmonic facts, also used in the source context; alternatively the diagonal addition theorem and the standard orbit span of zonal harmonics establish the required invariant scalar forms. The reproducing-kernel bound (8) now has \(\sqrt{N_{n,l}}\) in place of \(\sqrt{2l+1}\). The averaging argument proving (13) gives the same evaluation norm relation with \(N_{n,l}\); the null test \((x_1+i x_3)^l\) is still harmonic in all dimensions with norm at most one and value \(2^l\) at \(v\). Thus \(\|U_l\|_2\ge2^l\|f_l\|_2/\sqrt{N_{n,l}}\) and \(\|U_l\|_\infty\le\sqrt{N_{n,l}}\|U_l\|_2\). Orthogonality across degrees again holds by the Casimir eigenvalues \(l(l+n-2)\), distinct for nonnegative \(l\). All Haar and sphere norms here remain normalized probability norms.

It follows from exactly the estimates (12), (15)–(18), now with the dimension factors just specified, that
\[
 \begin{aligned}
  \|S_f\|_\infty&\le A_{n,D}\|S_f\|_2,\\
  \|f\|_\infty&\le K_{n,D}\|S_f\|_2,\quad
            K_{n,D}=N_{\max}2^D\sqrt{D+1},\\
  \|E_{\pm,f}\|_\infty&\le J_{n,D}b^{-1}\|S_f\|_2,\qquad
            J_{n,D}=2K_{n,D}.
 \end{aligned}
\tag{46}
\]
In particular the Cauchy–Schwarz step uses at most \(D+1\) summands just as before. The constants \(N_{\max},A_{n,D}\) grow at most polynomially in \(D\) for every fixed ambient dimension.

To apply the polynomial-product estimate, replace the three Euler angles by an ordered list of \(m=n(n-1)/2\) Givens rotations, each in a coordinate plane. There is a fixed sequence of coordinate planes for which the resulting product parametrization, with all angles allowed in \([0,2\pi]\), covers \(SO(n)\): eliminate the entries below the diagonal in column order using rotations of row pairs, working from the bottom of each column upward, with the last rotation of each column chosen to make the pivot positive. Prior columns' eliminated entries stay zero because their affected rows are below the earlier pivots. At each completed column the remaining length is one by orthogonality, so the pivot is one, and the final diagonal entry is one by determinant \(+1\). If a pair to be eliminated is already zero a rotation of angle zero suffices; if a last pivot requires a sign change, choose the rotation taking the pair to its nonnegative length, as part of that same step. Reading the resulting fixed list of inverse rotations in reverse as appropriate gives the desired parametrization. Each matrix entry is a trigonometric polynomial of degree at most one in each angle separately. Each \(P_l(Rv)\), and hence \(S_f(R)\), is therefore a trigonometric polynomial of degree at most \(D\) separately in these \(m\) angles.

The product estimate (19)–(21) applies with
\[
                         M_{n,D}=(2D+1)^m 2^{2Dm}.
\]
It gives \(\|S_fS_g\|_\infty\ge M_{n,D}^{-2}\|S_f\|_2\|S_g\|_2\). Indeed the sup norm over these angles is exactly the group sup because the parametrization is onto; we use no identification of uniform angle measure with Haar measure. The intermediate inequality going from sup norm of each factor to its Haar \(L^2\) norm uses only that Haar measure is a probability measure. Set \(b=16 A_{n,D} J_{n,D} M_{n,D}^2\ge2\), and repeat (22)–(25), using (46). The resulting explicit estimate is
\[
 \|B(f,g)\|_\infty \ge
       \frac{\|f\|_\infty\|g\|_\infty}
          {2(4D+1)b^{2D} M_{n,D}^2 K_{n,D}^2}.
\tag{47}
\]
For fixed \(n\), the logarithms of all factors except \(b^{2D}\) are \(O_n(D)\), and \(\log b=O_n(D)\) as well. Thus (47) is the claimed \(\exp(-O_n(D^2))\) polarized nondegeneracy, and (6)–(9) as transferred above give the upper bound in (45). This proves all-dimensional sparse recovery at every fixed polynomial degree as well as its exponential ill-conditioning.

### 6.2. No finite spectral-magnitude augmentation restores smooth uniqueness

The uncountable smooth ambiguity can be strengthened to match the entire finite collection
\[
              Ah,\quad |T_2h|,\ldots,|T_Mh|
\tag{48}
\]
for any prescribed finite integer \(M\ge3\). This includes, by increasing \(M\) if necessary, any finite collection of translation-invariant Fourier magnitudes. The conclusion is simultaneous in every plane and remains valid in every \(n\ge3\).

We derive an exact relation between successive odd zonal mode profiles. For a smooth real odd zonal function \(f(u)=\phi(u\cdot e_3)\) let \(F_m(s)\) be its real preferred-frame coefficient of any positive odd frequency \(m\), where \(s=r^2\) as in Sections 3–4. For \(s>0\) these are continuously differentiable in \(s\), by differentiation under the circle integral on any compact subinterval of \((0,\infty)\) where \(\phi\) is defined; they are bounded near \(s=0\) by the sup norm of \(\phi\) on \([-1,1]\).

If \(\phi(t)=t^d\) for a positive odd integer \(d\), then \(F_m(s)=0\) if \(d<m\), and otherwise
\[
              F_m(s)=2^{-d}\binom d{(d-m)/2}s^{d/2}.
\]
The ratio of the adjacent coefficients at \(m+2\) and \(m\) is \((d-m)/(d+m+2)\) when \(d\ge m+2\); for \(d=m\) the same formula gives zero for the next coefficient, and when \(d<m\) both vanish. Comparing their Euler derivatives gives the identity
\[
          (2s\partial_s+m+2)F_{m+2}
                         =(2s\partial_s-m)F_m.
\tag{49}
\]
By linearity it holds for all odd polynomials. Every smooth odd function on \([-1,1]\) is the \(C^1\) limit of odd polynomials: approximate its even continuous derivative uniformly by even real polynomials (ordinary Weierstrass approximation followed by symmetrization), and integrate the approximations from zero. The integral defining \(F_m\) and its \(s\)-derivative converge uniformly on compact subintervals of \((0,1]\) by this \(C^1\) approximation. Thus (49) holds for our smooth \(\phi\).

Solving (49) using the integrating factor \(s^{(m+2)/2}\) gives the exact formula
\[
 F_{m+2}(s)=F_m(s)-(m+1)s^{-(m+2)/2}
                            \int_0^s v^{m/2} F_m(v)\,dv .
\tag{50}
\]
To check the integration constant, first integrate from \(\epsilon>0\), integrate by parts on the \(F_m'\) term, and let \(\epsilon\downarrow0\). The boundary terms \(s^{(m+2)/2}F_m(s)\) and \(s^{(m+2)/2}F_{m+2}(s)\) both tend to zero at zero by boundedness and positive exponent. This proves (50) without assuming any extra regularity at \(s=0\).

Fix one of the intervals \(I\Subset(0,1)\) and use the linear operator (50) to produce successive functions \(F_5,F_7,\ldots\) from a candidate \(F_3\in C_c^\infty(I)\). At each step, if \(F_m\in C_c^\infty(I)\), formula (50) remains identically zero below the support of \(F_m\), and it is identically zero above the support as well if we impose the single linear constraint
\[
                             \int_0^1 v^{m/2}F_m(v)\,dv=0.
\tag{51}
\]
In that event \(F_{m+2}\in C_c^\infty(I)\), since the integral of the smooth function vanishes outside a compact subinterval of \(I\), and all multipliers are smooth away from zero. Beginning with \(F_3\) and proceeding successively up to the largest odd \(m\le M\), impose (51) at each step for \(m=3,5,\ldots\) for which a further mode is needed. This is only a finite sequence of homogeneous linear constraints on \(F_3\). More explicitly, at each step restrict the previous infinite-dimensional linear space of allowed test functions to the kernel of one real linear functional; it remains infinite-dimensional because the codimension drops by at most one. Hence there exists a nonzero \(F_3\in C_c^\infty(I)\) satisfying all of them. Equivalently one can begin with more linearly independent disjoint bumps in \(I\) than the number of constraints and solve the homogeneous finite linear system.

Apply Section 4's exact inverse to this selected \(F_3\) to obtain a smooth odd zonal function \(\phi\). Its actual \(F_3\) is the selected one, and (50) proves recursively that its actual higher odd mode profiles equal precisely those used in the constraints. Thus every odd mode from \(3\) up to \(M\) is supported in \(I\). Its higher even mode profiles vanish automatically by oddness. No condition is needed on the first harmonic, which is not translation-invariant.

Now carry out this selection separately in the disjoint intervals \(I_j\) from Section 5, starting with nonzero \(F_{3,j}\) in each, and choose the sign-independent small positive scalars in (41) after taking the inverse profiles. The smooth convergence and curvature bounds (41)–(43) are unchanged. At every measured odd frequency \(m\) in (48), all contributions from different \(j\)'s have disjoint profile supports; hence at every \(s\) the magnitude of the resulting coefficient is sign-independent, exactly as in (44). The in-plane frame phase is common to all \(j\) at each frequency, so this equality holds on every frame. The circle means remain one and the even Fourier modes \(m\ge2\) remain zero. Since \(F_{3,j}\) was nonzero in each interval, the same inequivalence proof using the third coefficients gives uncountably many bodies modulo translations and point reflection, even if the third magnitude itself were not among the supplied data. This proves the strengthened statement for any finite list.

The result asserts no simultaneous construction for all infinitely many magnitudes and no full-shadow congruence. It shows that adding finitely many further scalar magnitude modes to Fang's sparse data is insufficient for smooth-body uniqueness.

## 7. Scope and prior distinctions

The polynomial upper bound follows the exact leading-null-vector mechanism already used by Fang 2612.00158v1 Lemma 6.1, but retains all harmonic degrees orthogonally and quantitatively controls their product, addressing the specifically left-open degree dependence in the manuscript's introduction (printed p. 3) and Theorem 2(2). The zonal lower-bound profiles and the smooth Abel inversion give, respectively, a quantitative and an exact obstruction to uniform sparsified recovery. Our smooth examples do not contradict any of Fang's stated finite-band or full directly congruent-shadow theorems: they need not have congruent whole shadows and are constructed to match only the reported sparse scalar data \(\delta\). Zhang's known general counterexamples for full congruence with arbitrary orientation, and Fang's finite-band phase-retrieval uniqueness, are separate and fully credited. No sharp optimal exponent within (1) is claimed.

Prior screen: live WRS (14,045 records) and AIRR (5,302 records) at 00:20 UTC January 2 returned no matching sparse projection Fourier/phase or third-magnitude degree-growth theorem. The direct current primary Fang paper was inspected in full at the relevant theorem, Section 6 and the explicit open growth statement; its general and polynomial results are credited above. The canonical repository tree d5537a3ff914ba07e943458b2e7c3820b0704288 broad Fang, sparse shadow, third Fourier, and phase-retrieval search had no matching result. Independent internal cold reviews by comb, prior and discovery reconstructed the full three-dimensional proof (29,769-byte mathematical baseline); comb, prior and discovery independently reconstructed the integrated all-dimensional and finite-magnitude extensions, and the root independently reconstructed both the quantitative baseline and the integrated extensions. All four internal mathematical cold checks passed. This is not external referee review.
