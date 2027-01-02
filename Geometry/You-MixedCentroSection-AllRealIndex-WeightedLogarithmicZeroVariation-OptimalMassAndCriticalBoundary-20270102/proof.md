# Mixed centro-section Minkowski problems for every real index: the logarithmic zero-index variation and sharp weighted variational thresholds

January 2, 2027. A weighted companion to the exact ellipsoid section asymptotics and critical variational criterion for the Cai–Leng–Wu–Xi problem. It extends Renqing You's *Minkowski Problems for Mixed Centro-Section Integrals*, arXiv:2611.34157v1 (November 25, 2026), from the former strict subspace coefficients for positive index to optimal refined variational coefficients at **every real index**. In particular the source's zero-index integral is constant in the varied body; its natural logarithmic renormalization has an exact nonzero first variation equal to the source's already defined zero-index measure. We prove the weighted existence theorem under strict exact thresholds, and characterize the complete boundary of boundedness and coercivity for the associated variational functional. No necessary-and-sufficient characterization of existence of arbitrary stationary solutions is claimed.

## 1. Statements

Let \(1\le m<n\), let \(E\in G(n,m)\) with probability Haar measure, and put \(S_K(E)=|K\cap E|_m\) for a convex body \(K\) containing zero in its interior. Fix a continuous function \(w:G(n,m)\to(0,\infty)\). In particular the reference-body weights of You are
\[
                    w_q(E)=S_L(E)^{\,n-q},                        \tag{1}
\]
for arbitrary fixed \(L\) containing zero in its interior, not necessarily symmetric. Throughout each variational problem the weight is fixed. Define, for every real \(q\),
\[
 A^w_{m,q}(K,\eta)=
     \int_{\alpha_K^*(\eta)}\rho_K(u)^m
            \mathcal R_m^*(w\,S_K^{\,q-1})(u)\,du,                \tag{2}
\]
with the same spherical measure and the same extended Radon transform normalization as You's Eq. (3.1). Thus \(A^{w_q}_{m,q}(K,\cdot)\) is exactly his \(\widetilde A^{(L)}_{m,q}(K,\cdot)\), including its algebraically defined value at zero.

For \(q\ne0\) put \(W_q^w(K)=\int w S_K^q\,dE\), and for \(q=0\) put
\[
                    Q_0^w(K)=\int w\log S_K\,dE,\qquad
                    W^w=\int w\,dE>0 .                           \tag{3}
\]
A logarithmic Wulff family \(K_t=[K,f]_t\) means the intersection of the halfspaces with support bounds \(h_K(u)e^{tf(u)}\), where \(f\) is continuous on the sphere.

**Theorem 1 (all real variation, exact zero-index normalization).** For every real nonzero \(q\),
\[
       \left.\frac d{dt}\right|_{0}W_q^w(K_t)
                         =q\int f\,dA^w_{m,q}(K),                 \tag{4}
\]
and at zero,
\[
       \left.\frac d{dt}\right|_{0}Q_0^w(K_t)
                         =\int f\,dA^w_{m,0}(K).                  \tag{5}
\]
For \(q\ne0\) the measure has total mass \(m W_q^w(K)\) and dilating \(K\) by \(c>0\) multiplies it by \(c^{mq}\); for \(q=0\) its total mass is exactly \(mW^w\), and the measure is invariant under dilation of \(K\).

In particular for the original mixed functional
\[
       \widetilde\Psi_{m,q}(K,L)=\int S_K^q S_L^{\,n-q}\,dE
\]
the renormalized zero-index integral is
\[
 \lim_{q\to0}\frac{\widetilde\Psi_{m,q}(K,L)
                            -\widetilde\Psi_{m,0}(K,L)}q
                =\int S_L^n\log(S_K/S_L)\,dE .                   \tag{6}
\]
Its first variation is precisely \(\int f\,d\widetilde A^{(L)}_{m,0}(K)\); its measure mass is \(m\int S_L^n\,dE\). This logarithmic extension does not deny the degeneracy at zero of the *unrenormalized* functional, correctly noted in the source.

Define for \(1\le j<n\)
\[
 \mathcal I_j=\{\max(0,m+j-n),\ldots,\min(j,m)\},\quad
 g_j(q)=\min_{r\in\mathcal I_j}\{qr+(j-r)(m-r)\}.                  \tag{7}
\]
For nonzero \(q\) set \(b_j(q)=g_j(q)/(mq)\); for zero set \(b_j(0)=\min(j,m)/m\). Let \(\ell_j(q)=(mq)^{-1}\) if \(0<q<n\) and the minimum in (7) is attained at two ranks, and zero otherwise. In the two outside ranges these quantities simplify to
\[
 \begin{array}{ll}
 q<0: &g_j(q)=q\min(j,m),\quad b_j(q)=\min(j,m)/m,\\
 q>n: &g_j(q)=mj+(q-n)(m+j-n)_+ .
 \end{array}                                                     \tag{8}
\]
There are no logarithmic ties outside \(0<q<n\).

**Theorem 2 (sharp weighted estimates and Minkowski existence).** For an ellipsoid \(K=AB^n\) with increasing positive semiaxes \(a_i\), write \(d_j=\log(a_{j+1}/a_j)\). Uniformly in its frame and all semiaxes, for \(q\ne0\),
\[
 \frac{\log W_q^w(K)}{mq}
    =\log a_n-\sum_{j<n}b_j(q)d_j
                     +\sum_{j<n}\ell_j(q)\log(1+d_j)+O(1),        \tag{9}
\]
and for zero,
\[
       \frac{Q_0^w(K)}{mW^w}
            =\log a_n-\sum_{j<n}b_j(0)d_j+O(1),                  \tag{10}
\]
where constants depend only on the fixed parameters and positive lower/upper bounds on the weight.

Let \(\mu\) be a nonzero finite even Borel measure on the sphere and \(\bar\mu=\mu/|\mu|\). If
\[
          \bar\mu(S^{n-1}\cap\xi)<b_j(q)
                       \quad\hbox{for each }\xi\in G(n,j),
                            \quad j=1,\ldots,n-1,                 \tag{11}
\]
then for every nonzero real \(q\) there exists an origin-symmetric convex body \(K\) with interior such that \(A^w_{m,q}(K,\cdot)=\mu\). At \(q=0\) the same conclusion holds under (11) if and only if also \(|\mu|=mW^w\). These statements apply in particular to the mixed reference weights (1), including nonsymmetric \(L\). For \(0<q<n\), each coefficient in (11) is strictly greater than \(j/n\), except that at \(q=n\) it equals \(j/n\); for \(m=n-1\) it is exactly the source's refined positive-index coefficient. At zero the coefficient is \(\min(j,m)/m\).

The corresponding scale-invariant maximization functional is
\[
 F_q^w(K)=
 \begin{cases}
 (mq)^{-1}\log W_q^w(K)-\int\log h_K\,d\bar\mu,&q\ne0,\\
 (mW^w)^{-1}Q_0^w(K)-\int\log h_K\,d\bar\mu,&q=0 .
 \end{cases}                                                     \tag{12}
\]
For every \(j\) and \(T\ge0\) define
\[
 B_j(T)=\sup_{\xi\in G(n,j)}
     \left\{\int_0^T
         [\bar\mu\{u:|P_{\xi^\perp}u|<e^{-x}\}-b_j(q)]\,dx
                      +\ell_j(q)\log(1+T)\right\}.                \tag{13}
\]
Then \(F_q^w\) has finite supremum over origin-symmetric bodies with interior **if and only if** every \(B_j\) is bounded above on \(T\ge0\). It is coercive when the largest-to-smallest semiaxis ratio of the John ellipsoid tends to infinity **if and only if** each \(B_j(T)\to-\infty\). This is the full variational boundedness and coercivity criterion, uniform over arbitrary anisotropy; it does not assert attainment outside coercivity. A subspace mass strictly larger than \(b_j(q)\), or equal to it at a log-sensitive index \(\ell_j(q)>0\), forces an infinite supremum.

The coefficient, logarithmic factor, and critical criterion are independent of the choice of any fixed positive weight \(w\). The existence and mass statements at nonzero \(q\) outside the earlier interval, and at the renormalized zero-index mixed problem, also require no symmetry of the weight's reference body.

## 2. First variation for every index

The primary source You, arXiv:2611.34157v1, Definition 3.1, defines its measure for \(q\in\mathbb R\) exactly as (2) with (1). Its Theorem 3.4 states the mixed first variation for \(0<q\le n\); its Remark 3.5 correctly says that the unrenormalized integral at zero is independent of \(K\). We use its cited logarithmic Wulff radial variation Lemma 3.6, itself an established result from Cai–Leng–Wu–Xi and Huang–Lutwak–Yang–Zhang. In the source normalization,
\[
 \frac{S_{K_t}-S_K}{t}
      =\frac1m\mathcal R_m
             \left(\frac{\rho_{K_t}^m-\rho_K^m}{t}\right)
       \longrightarrow \mathcal R_m(\rho_K^m f\circ\alpha_K)
                          \quad\hbox{in }L^1(G(n,m)).             \tag{14}
\]
This follows directly from the source's displayed lemma and identity \(S_K=m^{-1}\mathcal R_m(\rho_K^m)\). Here the radial Gauss map \(\alpha_K\) is defined almost everywhere, and its use in integration is equivalent to the reverse radial Gauss image in (2).

For small \(|t|\), inclusion of logarithmic Wulff shapes gives
\(e^{-|t|\|f\|_\infty}K\subset K_t\subset e^{|t|\|f\|_\infty}K\).
Therefore \(S_{K_t}(E)\) belongs to a common compact subinterval of \((0,\infty)\) for all \(E,t\), and
\[
                \|S_{K_t}-S_K\|_\infty=O(|t|).
\]
On this positive compact interval each function \(x^q\) for a fixed real nonzero \(q\), and \(\log x\), has bounded first and second derivatives. Taylor expansion shows
\[
  \frac{\phi(S_{K_t})-\phi(S_K)}t
         =\phi'(S_K)\frac{S_{K_t}-S_K}{t}+O(|t|)
\]
uniformly in \(E\), with \(\phi(x)=x^q\) or \(\log x\). Because \(w\) is bounded, (14) allows passage to the integral limit:
\[
 \left.\frac d{dt}\right|_0\int w\phi(S_{K_t})\,dE
       =\int_G w\phi'(S_K)
                      \mathcal R_m(\rho_K^m f\circ\alpha_K)\,dE .
\]
The exact Radon duality (You's Eq. (2.5)) transforms the last expression into (4) for \(\phi'(s)=qs^{q-1}\), or (5) for \(\phi'(s)=s^{-1}\), by definition (2). This is valid for negative as well as positive powers and the logarithmic case; no division by zero index or extrapolation of a positive power derivative through a singularity is used.

For the special weights (1), write
\(\widetilde\Psi_{m,q}(K,L)=\int S_L^n\exp(q\log(S_K/S_L))\,dE\).
For fixed bodies the exponent base \(\log(S_K/S_L)\) is bounded uniformly over \(E\). Taylor expansion in \(q\) thus proves (6), and its \(K\)-dependent part has exactly the form (3) with \(w=S_L^n\). Equation (5) gives the resulting variation at zero. Applying (4) and (5) to the constant perturbation \(f=1\) (dilations \(K_t=e^tK\)) proves the asserted masses. Dilation of (2) proves the homogeneity of the measures directly: \(\rho_K^m\) scales by \(c^m\) and \(S_K^{q-1}\) by \(c^{m(q-1)}\); the Gauss image is unchanged. At zero their product is scale-invariant.

## 3. Exact weighted ellipsoid estimates at all indices

For \(0<q\le n\) the companion ellipsoid theorem proves the uniform two-sided positive power estimate with the exact ranks and ties (7). We use its immutable mathematical proof:
https://github.com/blakestone-x/math/tree/9270f38053a2ec6e161b20b4f0877a13cd570a80/Geometry/CaiLengWuXi-CentroSectionEllipsoid-OptimalAllRealAnisotropicEstimates-SharpVariationalMassThresholds-20270102 .
For completeness the extension to all outside indices is straightforward but exact.

Let \(A=\operatorname{diag}(a_i)\) and \(U\) be a Haar orthonormal \(m\)-frame, whose column span is \(E\). Put \(t_i=a_i^{-2}\) decreasing. Then
\[
 \det(U^TA^{-2}U)=\sum_{|I|=m}
                   \left(\prod_{i\in I}t_i\right)(\det U_I)^2 ,
 \qquad \sum_{|I|=m}(\det U_I)^2=1.
\]
Writing \(U_1\) for the top square \(m\times m\) block, this gives
\[
   \left(\prod_{i=1}^m t_i\right)(\det U_1)^2
       \le \det(U^TA^{-2}U)\le\prod_{i=1}^m t_i .                \tag{15}
\]
When \(q<0\), raise (15) to the positive power \(-q/2\) and integrate over frames. The factor \(\mathbb E|\det U_1|^{-q}\) is positive and finite independent of the semiaxes, since the determinant is bounded and nonzero almost surely. The ellipsoid section formula therefore yields
\[
              \int S_K^q\,dE\asymp_{n,m,q}\prod_{i=1}^m a_i^q.
\]
The factor \(\kappa_m^q\) is absorbed into the fixed constants. In (7) this is the upper feasible rank \(r=\min(j,m)\): it makes the nonnegative product vanish, and any smaller rank has both no smaller product and strictly larger \(qr\) for negative \(q\). Thus its exact gap exponent is \(q\min(j,m)\).

For \(q>n\), use the companion's Grassmannian determinant Jacobian identity, valid algebraically for every real index:
\[
     \int \det(A^{-2}|E)^{-q/2}\,dE
       =(\det A)^m\int \det(A^{2}|E)^{-(n-q)/2}\,dE .
\]
The index on the right is negative. Applying the just established estimate to inverted and reversed axes gives
\[
       \int S_K^q\,dE\asymp_{n,m,q}
                     (\det A)^m\prod_{i=n-m+1}^n a_i^{q-n}.
\]
At \(q=n\), subtraction of \(mj\) from the rank cost gives exactly \(r(n-m-j+r)\ge0\) on its feasible interval, with its unique minimum at \(r=\max(0,m+j-n)\). Increasing \(q\) beyond \(n\) adds the strictly increasing penalty \((q-n)r\), so that same minimum rank remains unique and gives the second formula in (8), precisely the exponent of the displayed monomial. Neither outside range has any logarithmic factors.

For every nonzero real index, the positive continuous weight on the compact Grassmannian has constants \(0<w_{\min}\le w\le w_{\max}<\infty\). Multiplying the unweighted ellipsoid integral by these constants bounds \(W_q^w\) from below and above respectively. Taking logs and dividing by \(mq\), with absolute error also when \(q<0\), proves (9) for all real nonzero \(q\).

At zero, (15) gives the pointwise two-sided shifted logarithmic estimate
\[
 0\le \log S_{AB^n}(E)-\log\kappa_m-\sum_{i=1}^m\log a_i
            \le -\log|\det U_1| .                                \tag{16}
\]
The right hand side is integrable with respect to Haar frames: in the Gaussian QR decomposition \(X=UR\), \(X_1=U_1R\) and \(\log|\det U_1|=\log|\det X_1|-\log|\det R|\); the two Gaussian determinant logs have finite absolute expectations from the positive-degree chi-square QR diagonals. This expectation is independent of the coordinate frame used, by Haar rotation. Thus even with \(w\) the error obtained by integrating (16) against \(w/W^w\) is bounded uniformly over every ellipsoid frame and semiaxis ratios. Dividing by \(m\) yields (10), since \(\sum_{i=1}^m\log a_i=m\log a_n-\sum_{j<n}\min(j,m)d_j\). This justifies the weighted logarithmic endpoint without comparing signed integrals by potentially invalid positive-weight multiplicative estimates.

All the positive-index strict improvements and the codimension-one specialization in Theorem 2 follow from the companion rank identities (7). In particular, subtracting \(mqj/n\) from the rank cost gives nonnegative differences at \(q=0,n\), and these cannot both vanish for proper \(m,j\); interpolation in \(q\) gives a strictly larger coefficient at all intermediate positive indices. Independently \(b_j(0)=\min(j,m)/m>j/n\). For \(q>n\) the coefficient is instead smaller than \(j/n\), explicitly given by (8); no claim that the earlier sufficient \(j/n\) condition extends unchanged past \(n\) is made.

## 4. Weighted critical boundary and attainment

First observe that every section term in (12) is homogeneous in the required sense: dilation by \(c>0\) adds \(\log c\) to it, also at \(q=0\). It is increasing under body inclusion: in a negative power the positive integral is decreasing but division by \(mq<0\) reverses that inequality again. Therefore \(F_q^w\) is dilation-invariant and for the centered John ellipsoid \(E\subset K\subset\sqrt n E\) of a symmetric body,
\[
                         F_q^w(K)\le F_q^w(E)+\log\sqrt n.       \tag{17}
\]
Support monotonicity controls the sign of the entropy term.

For the one-gap ellipsoid \(E_{\xi,T}\) compressed by \(e^{-T}\) on \(\xi\) and of unit semiaxes on \(\xi^\perp\), its squared support is \(e^{-2T}(1-p^2)+p^2\), where \(p=|P_{\xi^\perp}u|\). Consequently
\[
 \min(T,-\log p)-\tfrac12\log2
       \le-\log h_{E_{\xi,T}}(u)\le\min(T,-\log p).
\]
Layer integration of the minimum gives \(\int_0^T\mathbf1_{p<e^{-x}}dx\), including \(p=0\). The uniform (9)–(10) now show
\[
                 \sup_{\xi\in G(n,j)}F_q^w(E_{\xi,T})
                                =B_j(T)+O(1),                    \tag{18}
\]
uniformly in \(T\). Thus all the stated scalar conditions for boundedness and coercivity are necessary by testing single gaps.

Conversely take an arbitrary centered ellipsoid with \(a_n=1\) in an orthonormal frame, gaps \(d_j\), prefix planes \(V_j\). The squared support is the mean of \(\prod_j f_j(i)\) under the discrete index probabilities \(u_i^2\), where \(f_j(i)=e^{-2d_j}\) for \(i\le j\) and 1 otherwise. These functions are nonnegative nondecreasing on the same ordered set. The elementary comonotone inequality
\(\mathbb E(g h)-\mathbb E g\,\mathbb E h=\frac12\mathbb E[(g(i)-g(i'))(h(i)-h(i'))]\ge0\)
for independent indices \(i,i'\), followed by induction on the product, proves
\[
                 h_E(u)^2\ge\prod_{j<n}h_{E_{V_j,d_j}}(u)^2.
\]
Taking negative logs bounds the arbitrary anisotropic entropy by the sum of the single-gap entropies. Combine with the *simultaneous* section estimates (9)–(10) to obtain
\[
                      F_q^w(E)\le C+\sum_{j<n} B_j(d_j).         \tag{19}
\]
Equations (17)–(19) prove that the uniform boundedness of every scalar envelope suffices for boundedness of the full objective. Likewise if all scalar envelopes tend to minus infinity, each is bounded above (it is uniformly bounded on finite \(T\)-intervals), and whenever the sum of the gaps diverges some gap is necessarily arbitrarily large; (19) forces the objective to minus infinity, with a common threshold for the finitely many gaps. This proves the exact coercivity equivalence. Conversely failure of a scalar envelope to tend to minus infinity gives a sequence \(T_k\to\infty\) and planes with one-gap objective bounded below by (18), contradicting coercivity.

Under strict mass condition (11), compactness of each Grassmannian and upper semicontinuity of subspace mass yield a uniform \(\epsilon,\eta>0\) such that every \(j\)-plane satisfies
\(\bar\mu\{|P_{\xi^\perp}u|\le\epsilon\}\le b_j(q)-\eta\).
Indeed otherwise choose a converging sequence of planes and shrinking neighborhoods, and enclose those neighborhoods in any fixed closed neighborhood of the limit plane; continuity from above would violate its strict inequality. Thus the tail integrand in (13) is uniformly at most \(-\eta\) beyond \(-\log\epsilon\). The logarithmic remainder is sublinear, yielding (11)'s sufficient coercivity.

If some plane has mass strictly larger than its coefficient, its integrand is at least that positive difference for every \(x\), forcing unboundedness in (13); if its mass equals its coefficient and \(\ell_j(q)>0\), the extra log term diverges, giving the other stated obstruction. This uses no uncontrolled center adjustment and applies to the full critical boundary described by the scalar envelopes.

For either strict condition (11) or the more general coercivity condition of (13), a maximizing sequence cannot have diverging John axis ratios. Normalize the largest John semiaxis to one, and use Blaschke selection within common positive inner radius and bounded outer radius. The section volumes then converge uniformly under Hausdorff convergence by radial integration; they remain in a positive compact interval, so all the powers, weighted logarithms and support entropies converge. Hence a symmetric body \(K\) with interior attains the supremum.

For any even continuous \(f\), its symmetric logarithmic Wulff family satisfies \(h_{K_t}(u)\le h_K(u)e^{tf(u)}\), both signs of small \(t\). Writing \(G(K)\) for the first term of (12), maximality yields
\[
     G(K_t)-G(K)-t\int f\,d\bar\mu
                   \le F_q^w(K_t)-F_q^w(K)\le0 .
\]
The left side is differentiable at zero by (4)–(5). Its derivative must vanish. Therefore \(A^w_{m,q}(K)/(mW_q^w(K))=\bar\mu\) for \(q\ne0\), or \(A^w_{m,0}(K)/(mW^w)=\bar\mu\) at zero. Symmetry of \(K\) makes these measures even: the Grassmannian dual Radon weight is even in the spherical variable and the radial normals transform by reflection; hence equality on even functions determines the measures. Dilation by \((|\mu|/(mW_q^w(K)))^{1/(mq)}>0\) gives the prescribed measure at every nonzero real \(q\), even negative indices; at zero equality of total masses is necessary and sufficient. This completes the weighted existence theorem.

## 5. Exact scope and antecedents

* R. You, *Minkowski Problems for Mixed Centro-Section Integrals*, arXiv:2611.34157v1, https://arxiv.org/html/2611.34157v1 . Definition 3.1 Eq. (3.1) defines the mixed measure for all real indices. Theorem 3.4 states the first variation for \(0<q\le n\); its proof uses Lemma 3.6 (cited radial Wulff variation prior). Remark 3.5 explicitly notes that the **unrenormalized** zero-index mixed integral is independent of the varied body, and does not provide a nontrivial variational problem there. Theorems 1.1–1.2 give the former strict subspace dimension fraction in general and the Cai–Leng–Wu–Xi refined codimension-one coefficient, both for positive indices. Those definitions, positive variation, existence framework and codimension-one coefficients are credited. We supply the logarithmic renormalized zero variation, general real-index weighted extension and the exact refined variational boundary for every order. We do not claim that the ordinary zero-index integral is nonconstant, or that the source asserts such a claim.
* X. Cai, G. Leng, Y. Wu and D. Xi, *Minkowski problems of centro-section measures*, Adv. Math. 486 (2026), 110743, DOI https://doi.org/10.1016/j.aim.2025.110743 . Original unweighted zero-index logarithmic definition and variational scheme. The companion optimal ellipsoid estimates for \(0<q\le n\) are pinned in §3; the same exact rank and logarithmic analysis are expressly imported here. The elementary determinant bounds for the two outside ranges and the weighted log endpoint are included.
* The scalar critical-boundary criterion for the one-body unweighted problem was developed in the immediately preceding companion, *Exact critical boundary for the centro-section variational problem: a single-subspace logarithmic potential criterion*, immutable pin https://github.com/blakestone-x/math/tree/32572dd3bdf1a61a4b7de28f0bfb1392c06f6ac2/Geometry/CaiLengWuXi-CentroSectionEllipsoid-CriticalVariationalBoundary-ExactSingleSubspacePotentialCriterion-20270102 . Its comonotone coordinate-index argument is repeated here to substantiate the weighted all-real transfer. We distinguish boundedness/coercivity of (12), and existence of its stationary solutions; no critical equality attainment claim or full stationary necessity claim is made.
* The reference body \(L\) is fixed; nothing here concerns simultaneous optimization of \(K,L\) or the mixed bi-dual intersection-body affine isoperimetric problem (You's separate Theorem 1.3). Positive-index weights need only be positive and continuous on the Grassmannian and the zero case has its stated exact reference-mass normalization. The original You arXiv:2611.34157v1 definitions and variation formulas, and both immutable ellipsoid and critical-boundary parents, were directly checked. The canonical repository broad alias gate passed. Fresh live WRS and AIRR screening at 08:05 UTC on January 2, 2027 covered 14,045 and 5,366 records, respectively; focused current direct searches found no exact all-real weighted mixed zero-normalization, optimal anisotropic threshold and critical-envelope transfer. Four independent mathematical cold reconstructions (director and three reviewers) checked the 22,224-byte proof core including the derivative, fixed-weight zero index, negative and supercritical determinant moments, weighted compactness stationarity, and critical scalar criterion. The subsequent changes were parent-pin and verification details only. These are internal proof checks, not external peer review or a machine-checked proof.
