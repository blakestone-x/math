# Sharp Dirichlet eigenvalue intersection constants for reflected homotheties, and optimal dimension growth for arbitrary centered bodies

Blake Stone — January 1, 2027

## Abstract

Faifman and Polterovich ask for the optimal constants comparing the first Dirichlet eigenvalue of intersections of convex bodies with Lebesgue barycenters at the origin, both with and without a Minkowski-sum term. We prove that their unrestricted constants necessarily grow quadratically in the dimension, and improve the known upper bounds by using an optimally translated intersection and a difference body. More precisely, we solve the sharp constant problem completely for every reflected homothety \(L=-cK\), at every fixed scale \(c>0\) and dimension. The extremizing sequences are increasingly wide cones whose spectral limits are the corresponding one-dimensional slabs. The reflected-homothety optimum also extends to every Dirichlet \(p\)-Laplacian, \(1<p<\infty\), and the Cheeger endpoint. We do not determine the exact unrestricted finite-dimensional constants.

## 1. The source question and results

For a convex body \(K\subset\mathbb R^n\), write \(\lambda(K)\) for the first Dirichlet eigenvalue of its interior, with the usual Euclidean Laplacian. The body is called centered below if its Lebesgue barycenter is zero. For centered convex bodies \(K,L\), let
\[
 C_n=\sup_{K,L}\frac{\lambda(K\cap L)}{\lambda(K)+\lambda(L)},\qquad
 C'_n=\sup_{K,L}\frac{\lambda(K\cap L)+\lambda(K+L)}
                                   {\lambda(K)+\lambda(L)}.
 \tag{1}
\]
Both intersections have interior because the centroids lie in the respective interiors. Faifman–Polterovich, *The Faber–Krahn position of convex bodies and Gaussian measure inequalities*, arXiv:2607.21539v1, §5.2 Question 5.4, asks for these exact constants. It records the bounds \(C_n\le n^2,\ C'_n\le n^2+1/8\).

Our first result gives optimal dimension order and improved explicit upper bounds.

**Theorem 1.** For \(n\ge2\),
\[
 \frac{(n+1)^2}{8}\ \le C_n\le\frac{(n+1)^2}{4},
 \qquad
 \frac{(n+1)^2+1}{8}\ \le C'_n\le\frac{(n+1)^2}{4}+\frac18 .
 \tag{2}
\]
In particular both constants are of order \(n^2\). In dimension one, \(C_1=C'_1=1\). The exact constants in (1) for arbitrary pairs in dimension at least two are not asserted here.

To state the exact reflected-homothety result, let \(c>0\) and define
\[
 M_n(c)=
 \begin{cases}
 c,&0<c\le 1/n,\\
 (1+c)/(n+1),&1/n\le c\le n,\\
 1,&c\ge n.
 \end{cases}
 \tag{3}
\]
The formulas agree at common endpoints, including for \(n=1\), where \(M_1(c)=\min(1,c)\).

For \(1<p<\infty\) let \(\lambda_p(K)\) denote the first Dirichlet variational \(p\)-Laplacian eigenvalue, with quotient \(\int |\nabla u|^p/\int |u|^p\); set \(\lambda_1^{\rm Ch}(K)=h(K)\), the Cheeger constant. In formulas involving an exponent \(p=1\), we use \(\lambda_p=h\), not the ordinary Laplace eigenvalue (which is denoted \(\lambda=\lambda_2\)).

**Theorem 2.** For every \(n\ge1,\ p\in[1,\infty)\), and fixed \(c>0\), the following exact suprema over centered convex bodies hold:
\[
 \sup_K\frac{\lambda_p(K\cap(-cK))}{\lambda_p(K)}
   =M_n(c)^{-p},
 \tag{4}
\]
\[
 \sup_K\frac{\lambda_p(K\cap(-cK))+\lambda_p(K-cK)}
                 {\lambda_p(K)}
   =M_n(c)^{-p}+(1+c)^{-p}.
 \tag{5}
\]
Consequently the constants for Question 5.4 restricted to \(L=-cK\) at fixed \(c\) are, for \(p=2\) and also in the \(p\)-version of that question,
\[
 C^{\rm ref}_{n,p}(c)=\frac{M_n(c)^{-p}}{1+c^{-p}},
 \qquad
 (C')^{\rm ref}_{n,p}(c)=\frac{M_n(c)^{-p}+(1+c)^{-p}}{1+c^{-p}} .
 \tag{6}
\]
Optimizing the reflected homothety scale gives
\[
 \sup_{c>0} C^{\rm ref}_{n,p}(c)
 =\max\left\{1,\frac{(n+1)^p}{2^{p+1}}\right\},
 \tag{7}
\]
\[
 \sup_{c>0}(C')^{\rm ref}_{n,p}(c)
 =\max\left\{1,\frac{(n+1)^p+1}{2^{p+1}}\right\}.
 \tag{8}
\]
In particular for the original Laplace case and \(n\ge2\), the exact reflected-homothety suprema are the lower constants in (2), realized in the limit at \(c=1\).

## 2. Centroid asymmetry and spectral tools

We use the classical centroid asymmetry inclusion
\[
 -K\subset nK \tag{9}
\]
for a centered convex body, also used directly by the source in §5.2. Here is a brief proof. For a unit direction let the extreme coordinate values be \(-a,b\), with \(a,b>0\), and let \(f(x)\) be the \((n-1)\)-dimensional volume of the slice with coordinate \(x\). For \(n\ge2\), convexity and a point in the extreme face with coordinate \(b\) give, for \(-a<x<x'<b\),
\[
 f(x')\ge \left(\frac{b-x'}{b-x}\right)^{n-1}f(x).
\]
Indeed the convex hull of the slice at \(x\) with the extreme point contains in the slice at \(x'\) a homothetic copy of that slice with the indicated linear ratio. Thus \(f(x)/(b-x)^{n-1}\) is nondecreasing in \(x\). Under the probability density proportional to \((b-x)^{n-1}\) on \([-a,b]\), multiplying by this nonnegative, integrable monotone ratio cannot decrease the mean of \(x\). This follows from the independent-copy covariance identity, justified by boundedness of \(x\) and integrability of the ratio. That baseline mean is \((b-na)/(n+1)\), by the elementary beta integral. The actual mean is zero by centering and Fubini, so \(b\le na\). Applying it to the opposite direction gives the support-function inclusion (9). In one dimension, (9) is simply symmetry of an interval about its midpoint.

For convex bodies the Brunn–Minkowski theorem for the first Dirichlet \(p\)-Laplacian eigenvalue states that
\[
 \lambda_p(sK+tL)^{-1/p}
 \ge s\lambda_p(K)^{-1/p}+t\lambda_p(L)^{-1/p}
 \qquad(s,t\ge0,\ s+t>0), \tag{10}
\]
with a zero coefficient interpreted by the evident single-body formula. This is the standard Brunn–Minkowski spectral inequality and homogeneity; it is used for \(1<p<\infty\) directly by Faifman–Polterovich in §4, citing their reference [18]. The \(p=1\) Cheeger version follows by the known convergence of first variational eigenvalues as \(p\downarrow1\) (also used in that source). We use domain monotonicity, reflection invariance, and \(\lambda_p(sK)=s^{-p}\lambda_p(K)\) for \(s>0\). All apply to the Cheeger endpoint as well.

## 3. Exact reflected-homothety upper bounds

From (9) and convexity, any \(\alpha,\beta\ge0\) satisfying
\[
 \alpha+n\beta\le1,\qquad n\alpha+\beta\le c \tag{11}
\]
gives
\[
 \alpha K+\beta(-K)\ \subset\ K\cap(-cK). \tag{12}
\]
In fact, \(\alpha K+\beta(-K)\subset(\alpha+n\beta)K\subset K\). The reversed inclusion \(\alpha K+\beta(-K)\subset(n\alpha+\beta)(-K)\subset-cK\) follows by the reflected form of (9), with the same convexity and dilation argument.

The exact maximum of \(\alpha+\beta\) under (11) is \(M_n(c)\). For \(c\le1/n\), \(\alpha+\beta\le n\alpha+\beta\le c\), attained by \((0,c)\). For \(c\ge n\), \(\alpha+\beta\le\alpha+n\beta\le1\), attained by \((1,0)\). If \(1/n\le c\le n\) and \(n>1\), adding the constraints gives \((n+1)(\alpha+\beta)\le1+c\), attained by the nonnegative solution
\[
 \alpha=\frac{nc-1}{n^2-1},\qquad
 \beta=\frac{n-c}{n^2-1}.
\]
The interval case \(n=1\) is immediate from the two identical left sides in (11).

Apply (10) to (12), and use reflection invariance. This gives
\[
 \lambda_p(K\cap(-cK))^{-1/p}
 \ge (\alpha+\beta)\lambda_p(K)^{-1/p}.
\]
Choosing a maximizing pair in (11) proves the upper bound in (4). On the other hand (10) applied to \(K-cK\) gives
\[
 \lambda_p(K-cK)\le (1+c)^{-p}\lambda_p(K).
\]
Adding these two bounds proves the upper bound in (5). The argument works for every centered convex body and every \(p\) in the stated range; it does not require any limiting regularity of the body.

## 4. Wide-cone extremizers and slab limits

For \(n\ge2\), consider for \(R>0\) the convex body
\[
 K_R=\{(x,y)\in\mathbb R\times\mathbb R^{n-1}:
          -1\le x\le n,\ |y|\le R(n-x)\}. \tag{13}
\]
It is centered: its transverse centroid is zero by symmetry, and its axial slice-volume density is proportional to \((n-x)^{n-1}\) on \([-1,n]\). Its axial mean is \((n-n)/(n+1)=0\) by the same beta integral as above. Its reflected homothety \(-cK_R\) is likewise centered.

Let \(\Lambda_p=\lambda_p((0,1))\) be the unit interval Dirichlet eigenvalue, equal to \(\pi^2\) for \(p=2\), or to \(2\) in the Cheeger case \(p=1\). A family of convex domains trapped between a slab of fixed axial width \(w>0\) and products of arbitrarily large transverse balls with intervals whose widths approach \(w\) has \(\lambda_p\to\Lambda_p w^{-p}\). For the lower bound apply the one-dimensional Dirichlet Poincaré inequality to each axial fiber of a compactly supported smooth test function in the slab, extend it zero outside the domain, and integrate over the transverse coordinate. The gradient norm dominates the axial derivative norm. For the upper bound apply a product test function on an included product \(I\times B_L^{n-1}\). At \(p>1\), Minkowski's inequality for the gradient of a product gives
\[
 \lambda_p(I\times B_L)^{1/p}
 \le\lambda_p(I)^{1/p}+\lambda_p(B_L)^{1/p}
 =\Lambda_p^{1/p}|I|^{-1}+L^{-1}\lambda_p(B_1)^{1/p}.
\]
The same bound for \(p=1\) follows from the Cheeger convergence or directly using functions approximating the perimeter-to-volume quotient on the product. Equivalently the Cheeger lower bound follows from one-dimensional variation on axial slices and the upper bound from a product box perimeter-to-volume estimate. Taking \(L\to\infty\) and then \(|I|\to w\) proves the slab limit.

The body \(K_R\) is contained in the slab with axial interval \([-1,n]\), and for every fixed \(\epsilon>0\) with \(\epsilon<n+1\) it contains \([-1,n-\epsilon]\times B_{R\epsilon}^{n-1}\). Hence
\[
 \lambda_p(K_R)\longrightarrow\frac{\Lambda_p}{(n+1)^p}.
 \tag{14}
\]

The intersection \(K_R\cap(-cK_R)\) projects onto
\[
 I_c=[-\min(1,cn),\ \min(n,c)].
\]
At any axial coordinate in this interval, its transverse radius is
\[
 R\min(n-x,\ cn+x).
\]
On every nonempty interval obtained by removing a fixed \(\epsilon\) from the two ends of \(I_c\), this radius is at least \(R\epsilon\); the endpoints \(n\) and \(-cn\) may coincide with an end of \(I_c\) but not its trimmed interior. The width of \(I_c\) is
\[
 |I_c|=\min(1,cn)+\min(n,c)=(n+1)M_n(c).
\]
The slab argument therefore gives
\[
 \lambda_p(K_R\cap(-cK_R))
 \longrightarrow\frac{\Lambda_p}{[(n+1)M_n(c)]^p}. \tag{15}
\]

Finally \(K_R-cK_R\) is contained in the slab with axial interval \([-1-cn,n+c]\), of width \((n+1)(1+c)\). The included product \([-1,n-\epsilon]\times B_{R\epsilon}\) and its reflected homothety sum to a product with axial interval \([-1-c(n-\epsilon),n-\epsilon+c]\), of width \((n+1-\epsilon)(1+c)\), and transverse radius \(R\epsilon(1+c)\). Thus
\[
 \lambda_p(K_R-cK_R)
 \longrightarrow\frac{\Lambda_p}{[(n+1)(1+c)]^p}.
 \tag{16}
\]
The limits (14)–(16) are simultaneous for each fixed \(c\), so they prove sharpness in (4) and (5), including the sum of the two individual upper bounds. In dimension one, centered bodies are intervals and the same formulas are exact without a limiting sequence.

To optimize (6), in the middle range \(1/n\le c\le n\) the two ratios become
\[
 \frac{(n+1)^p}{(1+c)^p(1+c^{-p})},
 \qquad
 \frac{(n+1)^p+1}{(1+c)^p(1+c^{-p})}.
\]
The denominator is at least \(2^{p+1}\) by the two arithmetic-geometric mean inequalities \(1+c\ge2\sqrt c\) and \(1+c^{-p}\ge2c^{-p/2}\), with equality at \(c=1\). In the outer range \(0<c\le1/n\), the ratios are respectively
\[
 \frac1{1+c^p},\qquad
 \frac{1+(c/(1+c))^p}{1+c^p}.
\]
Both are at most one and tend to one as \(c\downarrow0\). The range \(c\ge n\) is identical under \(c\mapsto1/c\). This proves (7)–(8), including all dimensions and the Cheeger endpoint.

## 5. Improved upper bound for arbitrary pairs in the Laplace case

We return to the ordinary Dirichlet eigenvalue \(\lambda=\lambda_2\). The classical translated-intersection bound is
\[
 \inf_{z\in\mathbb R^n}\lambda(K\cap(L-z))
 \le \lambda(K)+\lambda(L), \tag{17}
\]
where a set with empty interior is ignored (or assigned infinite eigenvalue). We recall the elementary product proof to quantify precisely the constant before centering.

Take real functions \(u\in C_c^\infty(\operatorname{int}K)\), \(v\in C_c^\infty(\operatorname{int}L)\) with unit \(L^2\) norms and Dirichlet energies arbitrarily close to \(\lambda(K),\lambda(L)\). Extend them by zero. For each \(z\), the test \(h_z(x)=u(x)v(x+z)\) belongs to \(C_c^\infty(\operatorname{int}K\cap\operatorname{int}(L-z))\). Fubini gives
\[
 \int dz\int dx\,h_z(x)^2=1,\qquad
 \int dz\int dx\,|\nabla h_z(x)|^2
 =\int|\nabla u|^2+\int|\nabla v|^2.
\]
The gradient cross term vanishes because for every coordinate both \(\int u\,\partial_j u\) and \(\int v\,\partial_j v\) vanish by integration of a compactly supported derivative. The averaged Rayleigh bound therefore gives some \(z\) with nonzero test mass and quotient at most the displayed energy sum (or arbitrarily close above, which suffices). Taking the approximation error to zero proves (17).

Fix such a \(z\) and write \(A=K\cap(L-z)\). By (9), for every \(x\in A\) we have \(-x/n\in K\) and \(-(x+z)/n\in L\); hence
\[
 -A/n\subset K\cap(L+z/n).
\]
The convex combination with weights \(1/(n+1)\) and \(n/(n+1)\) cancels the translation exactly. Thus
\[
 \frac{A-A}{n+1}
 =\frac{1}{n+1}A+\frac{n}{n+1}(-A/n)
 \subset K\cap L. \tag{18}
\]
By (10) with reflection invariance,
\(\lambda(A-A)^{-1/2}\ge2\lambda(A)^{-1/2}\).
Domain monotonicity and (18) give
\[
 \lambda(K\cap L)
 \le (n+1)^2\lambda(A-A)
 \le \frac{(n+1)^2}{4}\lambda(A).
\]
Combining with (17), by arbitrary approximation if its infimum is not attained, yields the first upper bound in (2). It also follows by applying the centered symmetric Schmuckenschläger inequality to \(K-K,L-L\) and noting that their respective \((n+1)^{-1}\)-dilates lie inside \(K,L\), but the translation proof exposes the centering factor.

For the sum, (10) gives
\[
 \lambda(K+L)\le
  (\lambda(K)^{-1/2}+\lambda(L)^{-1/2})^{-2}
 \le\frac{\lambda(K)+\lambda(L)}8. \tag{19}
\]
For the last inequality put \(u=\lambda(K)^{-1/2},v=\lambda(L)^{-1/2}\). Since \((u+v)^2\ge4uv\) and \(u^{-2}+v^{-2}\ge2/(uv)\), their product is at least eight. Adding (19) gives the second upper bound in (2). Choosing \(L=-K\) in Theorem 2 gives both lower bounds. For \(n=1\), centered intervals are always homothetic reflections of one another, so (7)–(8) prove the exact constants one.

For completeness the same method produces an explicit all-\(p\) order result. The source §4 proves the translated-intersection estimate
\[
 \inf_z\lambda_p(K\cap(L-z))^{1/p}
 \le\lambda_p(K)^{1/p}+\lambda_p(L)^{1/p}
\]
by Minkowski's inequality in the gradient product computation (the sharper cancellation (17) uses \(p=2\)). Combining it with (18) and (10) gives the upper bound
\[
 \sup_{K,L}\frac{\lambda_p(K\cap L)}{\lambda_p(K)+\lambda_p(L)}
 \le \frac{(n+1)^p}{2},
\]
using \((u+v)^p\le2^{p-1}(u^p+v^p)\). The endpoint \(p=1\) follows by the same Cheeger limit, or by applying the symmetric-body inequality from the source to difference bodies. The sum term adds at most \(2^{-p-1}\), by the same two AM–GM inequalities as (19) with exponent \(p\). The reflected pair limits give a lower bound of order \(n^p\) for each fixed \(p\). We retain the sharper upper bound (2) for \(p=2\).

## 6. Attribution and scope

- D. Faifman and I. Polterovich, *The Faber–Krahn position of convex bodies and Gaussian measure inequalities*, arXiv:2607.21539v1, https://arxiv.org/html/2607.21539v1 . Section 5.2 Question 5.4 gives precisely (1) and the original upper bounds \(n^2,n^2+1/8\). Its §4 contains the translated-product and centered symmetric spectral inequalities, including the \(p\)-Laplacian and Cheeger versions. These are important prior ingredients, not claimed here as new.
- Classical centroid asymmetry (9), the Brunn–Minkowski inequality for the first \(p\)-Laplacian eigenvalue, and the product-function translated intersection argument are credited as established tools. The exact centering and spectral formulas in this note use them explicitly.
- The contribution is the quadratic lower scale and improved unrestricted upper, and the exact sharp reflected-homothety family, with simultaneous cone/slab extremizers for intersection and sum. In particular the unrestricted finite-dimensional optimal constants in Question 5.4 are not determined here; (2) gives their exact dimension order and explicit factor-two asymptotic bounds.

Independent current and historical priority review is requested for these precise results.
