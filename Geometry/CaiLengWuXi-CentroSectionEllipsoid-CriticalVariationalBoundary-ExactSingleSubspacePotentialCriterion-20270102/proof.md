# Exact critical boundary for the centro-section variational problem: a single-subspace logarithmic potential criterion

January 2, 2027. A separate mathematical companion to the all-index ellipsoid anisotropic estimate in the manuscript *Optimal ellipsoid centro-section moments for every order and index: anisotropic powers, logarithmic thresholds, and the even Minkowski problem*. It gives a necessary-and-sufficient criterion for boundedness and coercivity of the exact Cai–Leng–Wu–Xi maximization functional, including all of its critical equality cases. It does not characterize existence of maximizers at noncoercive boundary points or existence of stationary solutions outside the maximizing scheme.

## 1. Statement

Use the notation of the companion Theorem 1: \(1\le m<n\), \(q\in[0,n]\), and
\[
 g_j=\min_{\max(0,m+j-n)\le r\le\min(j,m),\ r\in\mathbb Z}
           \{qr+(j-r)(m-r)\},\qquad
 b_j=\begin{cases}g_j/(mq),&q>0,\\ \min(j,m)/m,&q=0.\end{cases}
\]
Let \(\ell_j=(mq)^{-1}\) if \(q>0\) and the minimizing rank has two values, and let \(\ell_j=0\) otherwise (including \(q=0\)). Let \(\bar\mu\) be a probability measure on the sphere; no symmetry is required in the following entropy calculation. The functional for origin-symmetric convex bodies \(K\) with interior is
\[
 F(K)=
 \begin{cases}
  (mq)^{-1}\log\int_{G(n,m)} |K\cap E|_m^q\,dE
       -\int\log h_K\,d\bar\mu,&q>0,\\
  m^{-1}\int_{G(n,m)} \log |K\cap E|_m\,dE
       -\int\log h_K\,d\bar\mu,&q=0 .
 \end{cases}
\]
For \(1\le j<n\), \(T\ge0\), define the scalar envelope
\[
 \mathcal B_j(T)=
    \sup_{\xi\in G(n,j)}
       \left\{\int_0^T
          \big(\bar\mu\{u:|P_{\xi^\perp}u|<e^{-x}\}-b_j\big)\,dx
                                +\ell_j\log(1+T)\right\}.         \tag{1}
\]

**Theorem.** The supremum of \(F\) over origin-symmetric convex bodies with interior is finite if and only if \(\sup_{T\ge0}\mathcal B_j(T)<\infty\) for every \(1\le j<n\). The functional is coercive against degenerating semiaxis ratios of the John ellipsoid if and only if
\[
                \lim_{T\to\infty}\mathcal B_j(T)=-\infty
                      \quad(1\le j<n).                           \tag{2}
\]
Here coercivity means that every sequence for which the largest-to-smallest John semiaxis ratio tends to infinity has \(F(K)\to-\infty\). Since \(F\) is invariant under positive dilations, this is the relevant notion of coercivity for maximization over symmetric bodies.

For even \(\bar\mu\), (2) therefore suffices for a maximizer and for the prescribed centro-section measure after the same mass scaling as in the companion (total mass \(m\) is necessary at zero index). In particular the theorem characterizes boundedness and coercivity even when the mass in one or more proper subspaces equals the optimal exponent threshold. It does not assert attainment in the absence of coercivity.

## 2. One-gap potential

For a \(j\)-plane \(\xi\), let \(E_{\xi,T}\) be the ellipsoid with semiaxes \(e^{-T}\) on \(\xi\) and one on \(\xi^\perp\). Write \(p=|P_{\xi^\perp}u|\in[0,1]\). The support satisfies
\[
     h_{E_{\xi,T}}(u)^2=e^{-2T}(1-p^2)+p^2 .
\]
This lies between \(\max(e^{-2T},p^2)\) and \(2\max(e^{-2T},p^2)\), so
\[
 \min(T,-\log p)-\tfrac12\log2
        \le -\log h_{E_{\xi,T}}(u)
        \le \min(T,-\log p),                                     \tag{3}
\]
with the convention \(-\log0=+\infty\). The layer formula and Tonelli give
\[
  \int \min(T,-\log|P_{\xi^\perp}u|)\,d\bar\mu(u)
       =\int_0^T \bar\mu\{u:|P_{\xi^\perp}u|<e^{-x}\}\,dx .       \tag{4}
\]
The possible equality at the moving level \(x\) changes neither integral; pointwise it is only a single endpoint of an interval in \(x\).

The companion exact ellipsoid estimate, uniformly in \(\xi,T\), gives the section term of \(F(E_{\xi,T})\) as
\[
                 -b_j T+\ell_j\log(1+T)+O_{n,m,q}(1).
\]
At zero index this is its logarithmic mean estimate. Equations (3)–(4) show there is a uniform constant \(C\) depending only on \(n,m,q\) such that
\[
  \left|\sup_{\xi\in G(n,j)}F(E_{\xi,T})-\mathcal B_j(T)\right|\le C
                         \qquad(j,T).                             \tag{5}
\]
Thus the scalar conditions in the theorem are necessary: unboundedness of any scalar envelope yields an unbounded ellipsoid objective; failure of its limit in (2) yields \(T_k\to\infty\) and planes with one-gap objectives bounded below. Those ellipsoids have semiaxis ratio \(e^{T_k}\) and fail coercivity.

## 3. Exact control of arbitrary multi-gap anisotropy

Let \(E\) be an arbitrary centered ellipsoid with \(0<a_1\le\cdots\le a_n=1\) in an orthonormal coordinate frame. Write \(d_j=\log(a_{j+1}/a_j)\ge0\) and \(V_j=\operatorname{span}(e_1,\ldots,e_j)\). For any fixed unit \(u\), view the coordinate index \(I\in\{1,\ldots,n\}\) as a discrete random variable with probabilities \(u_i^2\). Set
\[
               f_j(I)=
                 \begin{cases}e^{-2d_j},& I\le j,\\1,&I>j.\end{cases}
\]
These functions are nonnegative and nondecreasing on the same totally ordered set. Positive association of such functions is elementary: for nondecreasing \(f,g\),
\[
 \mathbb E(fg)-(\mathbb Ef)(\mathbb Eg)
     =\frac12\sum_{i,k}u_i^2u_k^2(f(i)-f(k))(g(i)-g(k))\ge0.
\]
The product of nonnegative nondecreasing functions is itself nondecreasing; induction therefore gives \(\mathbb E\prod_j f_j\ge\prod_j\mathbb E f_j\). Since \(\prod_j f_j(i)=a_i^2\), this says exactly
\[
           h_E(u)^2\ge
                \prod_{j=1}^{n-1}
                  \big(e^{-2d_j}|P_{V_j}u|^2+|P_{V_j^\perp}u|^2\big)
                 =\prod_{j=1}^{n-1}h_{E_{V_j,d_j}}(u)^2 .         \tag{6}
\]
Taking negative logarithms and integrating controls the arbitrary multi-gap entropy by the sum of the individual one-gap entropies. Note that no independence of the coordinates of \(u\) and no regularity of \(\bar\mu\) is used; the association is for the artificial one-dimensional index with fixed probabilities \(u_i^2\).

The companion all-gap section estimate gives its section term as
\[
                \sum_{j<n}\{-b_j d_j+\ell_j\log(1+d_j)\}
                      +O_{n,m,q}(1).
\]
Combining (3)–(4) and (6) proves the simultaneous upper bound
\[
                       F(E)\le C+\sum_{j=1}^{n-1}\mathcal B_j(d_j).
                                                                    \tag{7}
\]
All constants are independent of the ellipsoid, its frame, and its gaps.

For an arbitrary origin-symmetric body \(K\) with interior, let \(E\) be its centered John ellipsoid. The inclusions \(E\subset K\subset\sqrt n E\), monotonicity of the normalized section term, support monotonicity, and dilation invariance of \(F\) give \(F(K)\le F(E)+\log\sqrt n\). Normalize the largest semiaxis of \(E\) to 1 and apply (7); the same bound therefore holds for \(K\), with an added fixed constant.

If each \(\mathcal B_j\) is bounded above, (7) proves the sufficient boundedness condition. If (2) holds, each scalar envelope is automatically bounded above: on bounded \(T\)-intervals, the integrand of (1) is bounded uniformly in the plane, and at infinity the envelope tends to minus infinity. If the John axis ratio tends to infinity, \(\sum_jd_j\to\infty\), and at least one of the finitely many gaps must be arbitrarily large. More precisely, for any prescribed negative bound, choose a common threshold beyond which every envelope is smaller than this bound minus the sum of the fixed upper bounds on the others. Once \(\sum_jd_j\) exceeds \(n-1\) times that threshold, at least one gap exceeds it. Equation (7) then proves \(F(K)\to-\infty\). This proves the sufficient coercivity condition and finishes the criterion.

For even measures satisfying (2), a maximizing sequence cannot have degenerating John ratios; normalized bodies have common positive inradius and finite outer radius. Blaschke selection, continuity of the support logarithms and the section integrals, and the logarithmic Wulff first variation then yield the same prescribed even measure conclusion as in the companion. These are precisely the attainment and first-variation arguments already proved there.

## 4. Scope and exact antecedents

The functional and first variation belong to Cai–Leng–Wu–Xi, *Minkowski problems of centro-section measures*, Adv. Math. 486 (2026), 110743, DOI https://doi.org/10.1016/j.aim.2025.110743 . The original strict subspace coefficients and the codimension-one refinement are credited. The exact multi-gap section asymptotics, including all logarithmic factors and the zero-index logarithmic estimate, are imported from the companion Theorem 1, immutable repository pin https://github.com/blakestone-x/math/tree/9270f38053a2ec6e161b20b4f0877a13cd570a80/Geometry/CaiLengWuXi-CentroSectionEllipsoid-OptimalAllRealAnisotropicEstimates-SharpVariationalMassThresholds-20270102. The present argument is a separate consequence: it reduces all-scale boundedness and coercivity, including the critical boundary, to uniform single-subspace truncated logarithmic potentials using the pointwise association identity (6). Boundedness does not imply attainment on the noncoercive boundary, and no such assertion is made. This precise distinction applies also at the affine endpoint \(q=n\), where scale and anisotropy invariance may permit noncoercivity without failure of existence.

Three independent claim-only reviewers and the director separately cold-reconstructed the exact 9,196-byte mathematical manuscript and all passed. Fresh 07:51 UTC, January 2, 2027 title and topic sweep of WRS (14,045 records), AIRR (5,362 records), and direct current-source queries found no matching critical logarithmic-potential criterion. The adjacent R. You, *Minkowski Problems for Mixed Centro-Section Integrals*, arXiv:2611.34157, Theorems 1.1–1.2, retains the former strict dimension fraction and codimension-one refined sufficient condition for a fixed second body, distinct from the exact critical boundary proved here. No weighted-body result is claimed here. The canonical parent is pinned above. These are internal mathematical audits, not external peer review or a Lean formalization.
