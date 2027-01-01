# Sharp stability of affine fractional \(L^1\) Sobolev and Petty inequalities with simultaneous optimal-body alignment

Blake Stone — January 1, 2027

## Abstract

For every fixed \(0<s<1\) and \(n\ge2\), we prove the sharp quantitative version of the affine fractional \(L^1\) Sobolev inequality of Haddad–Ludwig for all real \(W^{s,1}(\mathbb R^n)\) functions. The normalized \(n/(n-s)\)-power of the distance to the family of scalar multiples of ellipsoid indicators is bounded by the square root of the normalized affine deficit. The same estimate simultaneously controls the symmetric-difference distance between the associated optimal fractional polar projection body (normalized to unit-ball volume) and a centered ellipsoid of the same shape as the function's comparison support. We first sharpen the anisotropic fractional isoperimetric comparison using Christ's quantitative Riesz–Sobolev inequality on a fixed interval of strictly admissible scales. The exact optimal-star-body representation then turns the sharp anisotropic set estimate into a functional estimate via the signed fractional coarea formula and quantitative uniform convexity of \(L^{n/(n-s)}\). A volume-preserving smooth non-affine perturbation of the ball establishes the optimal exponent. No claim is made of uniform stability constants as \(s\to0\) or \(s\to1\).

## 1. Exact formulation and main results

Let \(n\ge2\), \(0<s<1\), \(q=n/(n-s)\in(1,2)\), \(\omega_n=|B|\), where \(B\subset\mathbb R^n\) is the Euclidean unit ball. For nonzero real \(f\in W^{s,1}(\mathbb R^n)\) define
\[
 J_f(u)=\int_0^\infty t^{-1-s}\int_{\mathbb R^n}
                         |f(x+tu)-f(x)|\,dx\,dt,\quad u\in S^{n-1},
\]
and denote its fractional polar projection body by \(L_f=\Pi^{*,s}f\), with radial function \(\rho_{L_f}(u)=J_f(u)^{-1/s}\). In the exact formulation of Haddad–Ludwig [HL], Proposition 2, this is an origin-symmetric star body containing zero in its interior. In particular \(J_f\) is finite, positive and continuous in the direction. Let
\[
 K_f=\left(\frac{\omega_n}{|L_f|}\right)^{1/n}L_f,\qquad
 {\cal E}_s(f)=n\omega_n^{(n+s)/n}|L_f|^{-s/n}.
\tag{1}
\]
The first is a volume-normalized origin-symmetric star body, not assumed convex. The second is exactly the affine energy in [HL, Theorem 1 and (4)], up to their separately written sharp Sobolev constant. For a star body \(K\), write \(\|z\|_K=|z|/\rho_K(z/|z|)\) for its positively homogeneous gauge, and define
\[
 [f]_{K,s}=\iint_{\mathbb R^n\times\mathbb R^n}
             \frac{|f(x)-f(y)|}{\|x-y\|_K^{n+s}}\,dx\,dy .
\tag{2}
\]
For symmetric \(K\) and a measurable set \(E\) this equals \(2P_s(E,K)\) at \(f=\mathbf1_E\), using the anisotropic fractional perimeter \(P_s(E,K)=\int_E\int_{E^c}\|x-y\|_K^{-n-s}\,dx\,dy\). Denote the Euclidean perimeter by \(P_s(E)=P_s(E,B)\).

The sharp Euclidean Sobolev constant in this normalization is
\[
                     C_{n,s}=\frac{2P_s(B)}{\omega_n^{1/q}}>0 .
\]
Set
\[
 \delta_s(f)=\frac{{\cal E}_s(f)}{C_{n,s}\|f\|_q}-1,\qquad
 {\cal D}_s(f)=\inf_{\substack{a\ne0,\ E\text{ ellipsoid}\\
                           |a||E|^{1/q}=\|f\|_q}}
                 \frac{\|f-a\mathbf1_E\|_q^q}{\|f\|_q^q}.
\tag{3}
\]
The deficit is nonnegative by [HL, Theorem 1]; the same fact also follows from the argument below. The power \(q\) of the \(L^q\) norm in the distance is important.

**Theorem 1 (sharp functional stability with simultaneous alignment).** There exists \(C(n,s)>0\) depending only on \(n,s\), such that for each nonzero real \(f\in W^{s,1}(\mathbb R^n)\), there are \(a\in\mathbb R\setminus\{0\}\), \(x\in\mathbb R^n\), \(R>0\), and a centered ellipsoid \(D\) of volume \(\omega_n\) for which \(w=a\mathbf1_{x+RD}\) satisfies \(\|w\|_q=\|f\|_q\) and
\[
       \frac{\|f-w\|_q^q}{\|f\|_q^q}
                    +\frac{|K_f\triangle D|}{\omega_n}
                   \le C(n,s)\sqrt{\delta_s(f)} .
\tag{4}
\]
In particular \({\cal D}_s(f)\le C(n,s)\sqrt{\delta_s(f)}\). The exponent cannot be increased, even restricting to characteristic functions of smooth origin-symmetric convex bodies of positive curvature. Consequently it is also sharp for the joint distance in (4).

For measurable \(E\) with \(0<|E|<\infty\), \(\mathbf1_E\in W^{s,1}\), its normalized affine fractional Petty deficit can be written
\[
 \Delta_s(E)=
 \frac{(|\Pi^{*,s}E|/|\Pi^{*,s} B|)^{-s/n}}
      {(|E|/|B|)^{(n-s)/n}}-1=\delta_s(\mathbf1_E).
\tag{5}
\]
Here \(\Pi^{*,s}E:=\Pi^{*,s}\mathbf1_E\), precisely [HL, Theorem 16, (22)]. Thus (4) gives the full sharp quantitative fractional Petty inequality in affine symmetric difference. We derive additionally the following sharp quantitative form of the anisotropic set comparison [HL, Theorem 9, (24)].

**Theorem 2 (joint fractional anisotropic comparison).** If \(K=-K\) is a star body with \(|K|=\omega_n\) and \(E\) is a measurable set with finite positive volume and finite fractional perimeter, put \(R_E=(|E|/\omega_n)^{1/n}\). There exists a centered ellipsoid \(D\) of volume \(\omega_n\) and a vector \(b\in\mathbb R^n\) such that
\[
 \frac{|E\triangle(b+R_E D)|}{|E|}
                      +\frac{|K\triangle D|}{\omega_n}
      \le C(n,s)
       \left(\frac{P_s(E,K)}{P_s(B)R_E^{n-s}}-1\right)^{1/2}.
\tag{6}
\]
If the right side vanishes the conclusions are equalities of sets modulo Lebesgue null sets. No regularity is assumed on the boundary of \(E\) or on the angular dependence of \(K\) beyond the star-body assumptions. This is the joint comparison in the exact homothetic equality family of [HL, Theorem 9]. For \(K=K_{\mathbf1_E}\), (1)–(2) show the deficit in (6) is precisely (5), giving the set case directly.

The nonquantitative inequalities and their equality families are fully credited to Haddad–Ludwig; their actual proof of Theorem 9 already uses the kernel layer-cake Riesz rearrangement and Burchard equality theorem. Christ's [C, Theorem 1] gives the sharp Riesz–Sobolev stability theorem for strictly admissible triples, which we use as the principal established quantitative input. Our results combine these ingredients in the fractional affine setting, retain simultaneous alignment, and prove the sharp functional estimate using a signed coarea argument. No new claim about the original sharp constants or nonquantitative inequalities is made.

## 2. Quantitative Riesz comparison at fixed kernel volume

We first prove (6) when \(|E|=|K|=\omega_n\). For \(r>0\), set
\[
 M_r(E,K)=\iint_{\mathbb R^n\times\mathbb R^n}
            \mathbf1_E(x)\mathbf1_E(y)\mathbf1_{rK}(x-y)\,dx\,dy .
\]
By the Riesz rearrangement inequality,
\(M_r(E,K)\le M_r(B,B)\). The fractional layer-cake identity is
\[
 \frac1{\|z\|_K^{n+s}}
       =(n+s)\int_0^\infty \mathbf1_{rK}(z)\,r^{-n-s-1}\,dr
                         \quad(z\ne0).
\]
Tonelli therefore gives
\[
 \begin{split}
 P_s(E,K)&=(n+s)\int_0^\infty
       \left(r^n\omega_n^2-M_r(E,K)\right)r^{-n-s-1}\,dr,\\
 P_s(E,K)-P_s(B)&=(n+s)\int_0^\infty
       \left(M_r(B,B)-M_r(E,K)\right)r^{-n-s-1}\,dr .
 \tag{7}
 \end{split}
\]
The first integrand is nonnegative, because replacing one \(E\) indicator by its complement gives it directly; the second is nonnegative by Riesz. The second equality is justified by the finite integral of the first expression and of the corresponding ball expression, not by subtracting two individually divergent integrals of \(r^n\omega_n^2\). Finiteness holds for a star body \(K\) containing zero in its interior and bounded: its gauge is comparable to the Euclidean norm with finite constants depending on \(K\). These constants are not needed in the quantitative estimate itself. Identity (7) is precisely the nonquantitative layer-cake mechanism in [HL, proof of Theorem 9].

On the fixed interval \(r\in[1/2,1]\), the triple \((E,-E,rK)\) has ball volume radii proportional to \((1,1,r)\). Its strict admissibility constant in [C, Definition 2] can be taken to be \(1/4\), uniformly in \(r\): the smallest radius is at least half the largest, and each radius is at most \(3/4\) times the sum of the other two (the worst ratio is \(1/(1+1/2)=2/3\)). Since \(M_r\) is the Riesz–Sobolev functional \(\int_{rK}\mathbf1_E*\mathbf1_{-E}\), Christ's Theorem 1 says
\[
 M_r(B,B)-M_r(E,K)
  \ge c(n)\inf_{\substack{T\ {\rm linear},\ |\det T|=1\\v_3=v_1+v_2}}
     \max\big\{|E\triangle(v_1+TB)|,\ |-E\triangle(v_2+TB)|,\
               |rK\triangle(v_3+rTB)|\big\}^{\,2}.
\tag{8}
\]
The theorem applies to arbitrary measurable sets of positive finite volume, not requiring convexity of the triple.

For clarity define the joint shape distance
\[
 {\cal A}(E,K)=
    \inf_{\substack{D\ {\rm centered\ ellipsoid},\ |D|=\omega_n\\v\in\mathbb R^n}}
        \frac{|E\triangle(v+D)|+|K\triangle D|}{\omega_n}.
\tag{9}
\]
We claim for each \(r\in[1/2,1]\) the infimum inside (8) is at least \(c_n\omega_n{\cal A}(E,K)\). For any competing parameters in (8), put \(D=TB\). Rescale its third comparison by \(1/r\), obtaining \(K\) within distance
\(r^{-n}|rK\triangle(v_3+rD)|\le2^n|rK\triangle(v_3+rD)|\) from \(v_3/r+D\).
The symmetry of \(K,D\) permits recentering this ellipsoid at a constant cost. For any \(z\in\mathbb R^n\) and \(K=-K,D=-D\),
\[
 |(z+D)\triangle(-z+D)|\le2|K\triangle(z+D)|.
\]
Also for any convex set \(D\) of finite volume and any translation \(z\),
\[
 |D\triangle(z+D)|\le|D\triangle(2z+D)|
                     =|(z+D)\triangle(-z+D)|.
\]
For nonzero \(z\), slice \(D\) by all lines parallel to \(z\). Its intersections are intervals, and the symmetric difference with a translate along each line is twice the smaller of the shift length and the interval length. This is nondecreasing in shift length; integration over transverse lines proves the estimate. At \(z=0\) it is immediate. Consequently \(|K\triangle D|\le3|K\triangle(z+D)|\) by the triangle inequality. Taking \(z=v_3/r\) and including the comparison \(E\triangle(v_1+D)\) proves the claim from (9), regardless of the value of \(v_2\) or the compatibility condition.

Insert this claim into (8) and integrate (7) over \([1/2,1]\):
\[
                   P_s(E,K)-P_s(B)\ge c(n,s)\,{\cal A}(E,K)^2 .
\tag{10}
\]
The constant includes the fixed \(\omega_n^2\) factor and the positive integral of \((n+s)r^{-n-s-1}\). This proves the asserted estimate for an infimum in the normalized case. When this deficit is strictly positive, an approximate minimizer of (9) with an additional error at most its square-root bound suffices to give actual comparison \(D,b\) in (6), after enlarging the constant. When the deficit is zero, [HL, Theorem 9] gives exactly the centered ellipsoid \(K\) and an ellipsoid \(E\) homothetic to it modulo null sets, so an exact \(D,b\) exists. Alternatively Christ's zero-distance equality theorem gives this conclusion.

For general \(E\), put \(E'=E/R_E\). Its volume equals \(\omega_n\), and the positive homogeneity of the gauge gives
\[
 P_s(E,K)=R_E^{n-s}P_s(E',K).
\]
Apply (10) to \(E'\) and rescale the first comparison in (9) to \(E\), leaving \(K,D\) unchanged. Dividing by \(P_s(B)>0\) gives (6) with a dimensional/fractional constant, completing the proof of Theorem 2.

## 3. Optimal star body and signed levels

For the body \(L_f\) of (1), using Euclidean polar coordinates and the substitution \(y=x+tu\) in (2) gives
\[
 [f]_{K,s}=\int_{S^{n-1}}\rho_K(u)^{n+s}J_f(u)\,d\sigma(u).
\tag{11}
\]
Here \(\sigma\) is ordinary surface measure. This is [HL, (18)]. Substitute \(K=K_f=c_f L_f\), \(c_f=(\omega_n/|L_f|)^{1/n}\). Since \(J_f=\rho_{L_f}^{-s}\),
\[
 [f]_{K_f,s}=c_f^{n+s}\int_{S^{n-1}}\rho_{L_f}^n\,d\sigma
            =n\omega_n^{(n+s)/n}|L_f|^{-s/n}={\cal E}_s(f).
\tag{12}
\]
Thus the affine energy is the anisotropic fractional variation in this specific volume-normalized optimal body. The associated star body exists for all \(f\) by the actual [HL, Proposition 2]. Its symmetry can also be directly seen by replacing the shift by its negative in \(J_f\) and translating the integration variable. Equation (12) uses the very same body \(K_f\) for every level of \(f\), not a possibly inconsistent choice of separately optimized bodies for each level.

The exact signed coarea identity follows from, for real \(v,w\),
\[
 |v-w|=\int_0^\infty
 \big(|\mathbf1_{\{v>t\}}-\mathbf1_{\{w>t\}}|
     +|\mathbf1_{\{v<-t\}}-\mathbf1_{\{w<-t\}}|\big)\,dt.
\tag{13}
\]
For levels \(t>0\), put \(E_{+,t}=\{f>t\}\), \(E_{-,t}=\{f<-t\}\). Integrate with respect to the product of counting measure on the two signs \(e\in\{+,-\}\) and Lebesgue measure in \(t\), denoting this measure by \(d\lambda(e,t)\). Each level has finite measure because \(f\in L^1\); the identity (13) and Tonelli give
\[
 {\cal E}_s(f)=\int 2P_s(E_{e,t},K_f)\,d\lambda(e,t).
\tag{14}
\]
We discard zero-volume levels, which contribute zero to this identity, and any infinite-perimeter levels, which have \(\lambda\)-measure zero by finiteness. The remaining levels satisfy the hypotheses of Theorem 2.

For each such level, write \(v_{e,t}=|E_{e,t}|^{1/q}\), and set
\[
 S=\int v_{e,t}\,d\lambda(e,t).
\]
Equation (6) without the remainder, or just the nonquantitative comparison in [HL, Theorem 9], gives
\(2P_s(E_{e,t},K_f)\ge 2P_s(B)(|E_{e,t}|/\omega_n)^{1/q}
=C_{n,s}v_{e,t}\).
Integrating in (14) gives \(S\le{\cal E}_s(f)/C_{n,s}<\infty\).
For the signed unit vectors \(g_{e,t}=\operatorname{sgn}(e)\mathbf1_{E_{e,t}}/v_{e,t}\), with \(\operatorname{sgn}(+)=1,\operatorname{sgn}(-)=-1\), we have
\[
       f=\int v_{e,t}g_{e,t}\,d\lambda(e,t),\qquad
       \|f\|_q\le S .
\tag{15}
\]
The equality is the elementary signed layer cake pointwise almost everywhere. The \(L^q\) inequality follows by Minkowski for integrals since \(S<\infty\), or by integration against dual \(L^{q/(q-1)}\) test functions and Hölder. The nonzero \(f\) has \(S>0\). Measurability of the level maps in \(L^q\) follows from joint measurability of the indicators and separability of \(L^q\), or by approximating levels with step functions using their monotone set measures. Thus the integrals in (15) are legitimate Bochner integrals.

We normalize \(\|f\|_q=1\), using homogeneity; \(K_f\) is unaffected by rescaling \(f\) because \(J_{af}=|a|J_f\) and the subsequent body-volume normalization removes its overall scale. Let \(\delta=\delta_s(f)\). Equations (14)–(15) give
\[
                     1\le S\le1+\delta.
\tag{16}
\]
Define the probability distribution \(d\nu(e,t)=S^{-1}v_{e,t}\,d\lambda(e,t)\). For each non-null retained level let
\[
 b_{e,t}=\frac{2P_s(E_{e,t},K_f)}{C_{n,s}v_{e,t}}-1\ge0.
\]
This level deficit is measurable, by the integral definitions of volume and perimeter and Fubini. The integrated identity (14) gives
\[
              \int b_{e,t}\,d\nu
                          =\frac{1+\delta-S}{S}\le\delta .
\tag{17}
\]

## 4. Quantitative uniform convexity and selecting a common shape

For \(1<q<2\) there is \(c_q>0\) so that for unit vectors \(u,v\in L^q(\mathbb R^n)\),
\[
  1-\int_{\mathbb R^n}|u|^{q-2}u\,v\,dx
                           \ge c_q\|u-v\|_q^2 .
\tag{18}
\]
We recall a direct argument valid for signed real functions. The scalar Bregman remainder of \(|\cdot|^q\) obeys
\[
 |a|^q-|b|^q-q|b|^{q-2}b(a-b)
       \ge \frac{q(q-1)}2 (|a|+|b|)^{q-2}|a-b|^2.
\]
If both are zero the right side is understood as zero. This follows by integrating the second derivative along the segment: the a.e. second derivative \(q(q-1)|z|^{q-2}\) is locally integrable, and on that segment \(|z|\le |a|+|b|\). Integrating over the spatial variable with \(a=v,b=u\) and \(\|u\|_q=\|v\|_q=1\), the left side is \(q\) times the left side of (18). Hölder yields
\[
 \|u-v\|_q^2
 \le\left(\int (|u|+|v|)^{q-2}|u-v|^2\right)
              \left(\int (|u|+|v|)^q\right)^{(2-q)/q}.
\]
The last factor is at most \(2^{2-q}\) since \(\||u|+|v|\|_q\le2\), proving (18).

Use (18) with \(u=f\), \(v=g_{e,t}\) and integrate against \(\nu\). The layer-cake identity says \(\int g_{e,t}\,d\nu=f/S\). The function \(|f|^{q-2}f\), defined as zero at \(f=0\), is a dual \(L^{q/(q-1)}\) unit vector. Hence (16) implies
\[
 \int\|f-g_{e,t}\|_q^2\,d\nu
                \le c_q^{-1}(1-1/S)\le c_q^{-1}\delta .
\tag{19}
\]
Both integrands in (17), (19) are nonnegative. For \(\delta>0\) there is at least one retained level for which their sum is at most twice the sum of the two bounds, that is,
\[
                   b_{e,t}+\|f-g_{e,t}\|_q^2\le C(n,s)\delta .
\tag{20}
\]
Otherwise the integral of their sum would be too large. For \(\delta=0\), both integrands vanish \(\nu\)-almost everywhere, so select any such level. This is why no measurable selection of best-fitting ellipsoids as a function of the level is necessary.

Apply Theorem 2 to this one level and the common normalized body \(K_f\). The set-comparison deficit in (6) equals \(b_{e,t}\), because
\(2P_s(B)R_E^{n-s}=C_{n,s}|E|^{1/q}\). Thus there exist \(D,x\), with \(|D|=\omega_n\) and \(D=-D\) an ellipsoid, such that
\[
 \frac{|E_{e,t}\triangle(x+R_E D)|}{|E_{e,t}|}
                   + \frac{|K_f\triangle D|}{\omega_n}
                          \le C(n,s)\sqrt\delta .
\tag{21}
\]
Let \(w=\operatorname{sgn}(e)\mathbf1_{x+R_E D}/v_{e,t}\). This has \(\|w\|_q=1\) and
\[
       \|g_{e,t}-w\|_q^q
             =\frac{|E_{e,t}\triangle(x+R_ED)|}{|E_{e,t}|}.
\]
Using the scalar power triangle inequality and (20) gives
\[
 \|f-w\|_q^q\le2^{q-1}
      \left((C(n,s)\delta)^{q/2}
                    +\frac{|E_{e,t}\triangle(x+R_ED)|}{|E_{e,t}|}\right).
\]
If \(0<\delta\le1\), the first power is at most a constant times \(\sqrt\delta\) because \(q>1\). Combining with (21) proves (4); zero deficit also gives \(f=w\) almost everywhere and \(|K_f\triangle D|=0\). For \(\delta\ge1\), choose any normalized scalar ellipsoid indicator \(w\) and \(D\) of volume \(\omega_n\) with its shape. Then the sum on the left of (4) is at most \(2^q+2\), which is also bounded by a fixed constant times \(\sqrt\delta\). Scaling the amplitude of \(w\) with the original norm of \(f\) returns to the general case, as explained before (16). The proof is complete.

## 5. Optimality of the square-root exponent

We justify sharpness against the entire scalar-amplitude ellipsoid family rather than just the equal-volume characteristic subfamily.

For a finite positive-measure measurable set \(E\) put
\(A(E)=\inf_{|F|=|E|,\ F\ {\rm ellipsoid}}|E\triangle F|/|E|\).
One has
\[
             c_q A(E)\le {\cal D}_s(\mathbf1_E)\le A(E)
\tag{22}
\]
with \(c_q>0\). The upper bound is immediate from normalized test amplitude 1. For the lower bound, for any normalized \(a\mathbf1_F\) with \(|a|^q|F|=|E|\) put \(d=\|\mathbf1_E-a\mathbf1_F\|_q^q/|E|\). Then
\[
 d=\frac{|E\setminus F|+|a|^q|F\setminus E|
                     +|1-a|^q|E\cap F|}{|E|}.
\]
If \(d\le 2^{-q-2}\), the first term gives \(|E\cap F|\ge|E|/2\), and the third gives \(|1-a|^q\le2d\), so \(a\ge1/2\). Hence \(|E\triangle F|/|E|\le(1+2^q)d\). Rescale \(F\) concentrically to an ellipsoid \(F'\) of volume \(|E|\); these ellipsoids are nested, and their symmetric difference has measure \(||F|-|E||\le |E\triangle F|\). Thus \(A(E)\le2(1+2^q)d\). For larger \(d\), the trivial bound \(A(E)\le2\) gives the same comparison with a larger constant. Taking infima proves (22), the affine/ellipsoid counterpart of the classical functional/characteristic asymmetry comparison of Fusco–Maggi–Pratelli.

Take a fixed nonzero real fourth-degree spherical harmonic \(Y\) on \(S^{n-1}\), for example the restriction of \(x_1^4-6x_1^2x_2^2+x_2^4\), normalized in \(L^2\). For small real \(\epsilon\), define a radial body \(E_\epsilon\) by
\[
     \rho_\epsilon(u)=c_\epsilon(1+\epsilon Y(u)),\qquad
     c_\epsilon=\left(\frac1{n\omega_n}
                              \int_{S^{n-1}}(1+\epsilon Y)^n\,d\sigma\right)^{-1/n}.
\tag{23}
\]
It has volume \(\omega_n\), and \(c_\epsilon=1+O(\epsilon^2)\) by the zero mean of \(Y\). Its radial function is positive and smooth for sufficiently small \(|\epsilon|\); the reciprocal is a \(C^2\)-small perturbation of the constant support function 1, with positive definite spherical Hessian plus itself times the identity. Thus it is the support function of a smooth positively curved body containing zero, whose polar \(E_\epsilon\) is also smooth and positively curved. Evenness of \(Y\) makes this body centrally symmetric.

We show \(A(E_\epsilon)\ge c|\epsilon|\) for small nonzero \(\epsilon\). The upper bound \(|E_\epsilon\triangle B|=O(|\epsilon|)\) follows directly from the radial formula. Suppose along a nonzero sequence \(\epsilon_j\to0\) that equal-volume ellipsoids \(F_j=x_j+T_jB\), \(T_j\) symmetric positive definite and \(\det T_j=1\), satisfy \(|F_j\triangle E_{\epsilon_j}|=o(|\epsilon_j|)\). Then \(|F_j\triangle B|=O(|\epsilon_j|)\). Since \(|F_j\cap B|\to\omega_n\), the smallest eigenvalue of \(T_j\) stays bounded away from zero: \(F_j\) lies in a slab of width twice this eigenvalue, whose intersection with \(B\) has volume at most width times \(\omega_{n-1}\). The determinant constraint bounds the largest eigenvalue, and the centers are bounded because \(F_j\) meets \(B\). Any subsequential parameter limit yields an ellipsoid equal to \(B\) modulo null sets, hence exactly \(B\) as convex bodies; therefore \(x_j\to0,T_j\to I\).

For such near-ball ellipsoids put \(H_j=T_j-I\), \(d_j=|x_j|+\|H_j\|\). Its radial expansion follows from the boundary equation:
\[
  \rho_{F_j}(u)-1=x_j\cdot u+u^\mathsf{T}H_ju+O(d_j^2)
\]
uniformly on the sphere, by expanding \(|T_j^{-1}(\rho_{F_j}u-x_j)|^2=1\) with \(\rho_{F_j}=1+O(d_j)\). The linear map \((x,H)\mapsto x\cdot u+u^\mathsf{T}Hu\) is injective for symmetric \(H\) by odd/even separation and polarization, so the integral of its absolute value is at least \(c_n(|x|+\|H\|)\) by finite-dimensional norm equivalence. Using the radial volume formula
\[
 |F_j\triangle B|=\frac1n\int_{S^{n-1}}|\rho_{F_j}^n-1|\,d\sigma
\]
therefore yields \(|F_j\triangle B|\ge c_n d_j-C_n d_j^2\). It follows that \(d_j=O(|\epsilon_j|)\). The same radial volume formula with \(E_{\epsilon_j}\) instead of \(B\) and the presumed \(o(|\epsilon_j|)\) error gives
\[
 \int_{S^{n-1}} Y(u)\big(\rho_{\epsilon_j}^n(u)-\rho_{F_j}^n(u)\big)
                       \,d\sigma(u)=o(|\epsilon_j|).
\]
But expansion (23) gives the first-order term \(n\epsilon_j\int Y^2d\sigma\), and the linear and quadratic ellipsoid terms are orthogonal to \(Y\). The remaining error is \(O(\epsilon_j^2)\), contradiction. This establishes the claimed lower bound on \(A\). This classical perturbative argument is also the sharpness mechanism in Lin–Wu's recent ordinary Petty result [LW, Proposition 7.2]; we give it for completeness and to separate the fractional energy issue.

It remains to bound the fractional deficit from above by \(O(\epsilon^2)\). We do not assume differentiability of a nonlocal shape functional without proof. Choose a smooth radial cutoff \(\chi:[0,\infty)\to[0,1]\) supported in \((1/2,2)\) and equal to one near radius 1. Define the smooth map
\[
 F_\epsilon(x)=
       \big[1+\chi(|x|)(\rho_\epsilon(x/|x|)-1)\big]x
             \quad(x\ne0),\qquad F_\epsilon(0)=0.
\]
It is the identity near zero and outside \(2B\), and is uniformly \(C^1\)-close to the identity for small \(|\epsilon|\). Along each ray the radial coordinate is a strictly increasing smooth function of its original radius, from zero to infinity, since its derivative is \(1+O(|\epsilon|)>0\). Thus \(F_\epsilon\) is a smooth global diffeomorphism mapping \(B\) onto \(E_\epsilon\) and \(B^c\) onto \(E_\epsilon^c\). Both it and its first two \(\epsilon\)-derivatives have uniformly bounded spatial \(C^1\) seminorm (the map itself equals the identity plus compactly supported smooth perturbation). Its Jacobian determinants \(j_\epsilon\) and their first two \(\epsilon\)-derivatives are bounded uniformly in position and small \(\epsilon\); \(j_\epsilon>0\). Consequently
\[
 P_s(E_\epsilon)=\int_B\int_{B^c}
          |F_\epsilon(x)-F_\epsilon(y)|^{-n-s}
                        j_\epsilon(x)j_\epsilon(y)\,dx\,dy .
\tag{24}
\]
The integrand and its first two \(\epsilon\)-derivatives are bounded by \(C|x-y|^{-n-s}\) on \(x\ne y\): the distance is uniformly comparable to \(|x-y|\) by \(C^1\)-closeness, and its first two vector derivatives are \(O(|x-y|)\) by the spatial Lipschitz bounds. The power-function chain rule and the Jacobian bounds give the domination. The dominating kernel is integrable on \(B\times B^c\) because \(0<s<1\) (equivalently \(P_s(B)<\infty\); it follows also from the translation bound for the BV ball). Thus dominated differentiation twice proves \(P_s(E_\epsilon)\) is \(C^2\) in \(\epsilon\) with bounded second derivative. Its first derivative at zero is zero, since the ball minimizes the Euclidean fractional perimeter at fixed volume and the family (23) has exactly that volume for both signs of \(\epsilon\). Taylor's formula now gives
\[
                  0\le P_s(E_\epsilon)-P_s(B)\le C(n,s)\epsilon^2.
\tag{25}
\]
By [HL, Theorem 16, (22)], the normalized affine deficit lies between zero and the Euclidean fractional deficit for fixed volume, so
\[
                 0\le\Delta_s(E_\epsilon)\le C(n,s)\epsilon^2.
\tag{26}
\]
This also follows immediately from the anisotropic optimal-body minimization identity discussed in [HL]. The bodies are not ellipsoids for all sufficiently small nonzero \(\epsilon\) by the affine-distance lower bound, so their deficits are positive by the exact equality case in [HL, Theorem 16]. Equations (22), (26) give \({\cal D}_s(\mathbf1_{E_\epsilon})\ge c|\epsilon|\) together with positive deficit at most \(C\epsilon^2\). Therefore any power strictly larger than \(1/2\) in (4) is impossible for a fixed constant, proving optimality. The same examples prove sharpness of (6) in its joint symmetric-difference scale, for \(K=K_{\mathbf1_{E_\epsilon}}\) and the deficit identity (12). The upper estimates ensure the distances tend to zero, as expected.

## References and scope

[HL] J. Haddad and M. Ludwig, *Affine fractional Sobolev and isoperimetric inequalities*, arXiv:2207.06375v3 (March 17, 2025), https://arxiv.org/pdf/2207.06375 . Actual Theorem 1 and equation (4) state the sharp nonquantitative affine fractional \(L^1\) Sobolev inequality and equality family; Proposition 2 gives the symmetric star body, (16) the nonnegative coarea identity, (18) the anisotropic energy formula, Theorem 9 equation (24) and its proof (25) give the anisotropic fractional isoperimetric comparison by kernel layer cake and Riesz rearrangement, and Theorem 16 equation (22) gives the fractional Petty comparison with Euclidean perimeter. These results and their proof mechanism are prior.

[C] M. Christ, *A sharpened Riesz–Sobolev inequality*, arXiv:1706.02007, https://arxiv.org/pdf/1706.02007 . Actual Definitions 1–2 and Theorem 1 on preprint pp.1–2 state the uniform quantitative deficit bound for all \(\rho\)-strictly admissible triples of measurable subsets of Euclidean space, in distance to the compatibly translated common-affine ellipsoid family. This is the sharp quadratic input in (8), and no new Riesz–Sobolev theorem is claimed.

[LW] Y. Lin and Y. Wu, *The sharp quantitative Petty projection inequality*, arXiv:2612.43526v1, December 27, 2026, https://arxiv.org/html/2612.43526v1 . Proposition 7.2 and Lemma 7.1 give the fourth-harmonic affine asymmetry construction and nearby ellipsoid expansion for the ordinary, non-fractional Petty projection inequality. The same geometric construction is used in §5 with an explicitly proved fractional-perimeter upper bound.

The affine fractional \(L^2\)-Sobolev quantitative theorem of Fan and collaborators, *Sharp Stability for the Affine Fractional Sobolev Inequality*, arXiv:2605.03732, is a distinct \(p=2\) theory with different optimizer family and metric. The present proof addresses \(p=1\), not a new proof of the \(p=2\) theorem, and uses no unproved input beyond the established sharp inequalities [HL], [C]. The endpoint \(s=1\) requires a separate argument; our constants can depend on \(s\).