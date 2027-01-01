# Complete Hausdorff closure for multifocal ellipses and ellipsoids, and universal signed multifocal approximation

## 1. The theorem

For \(d\ge2\), a **multifocal body** in \(\mathbb R^d\) is a compact full-dimensional sublevel set
\[
       K=\left\{x:\sum_{j=1}^N |x-y_j|_2\le c\right\},
       \qquad c>\min_{x\in\mathbb R^d}\sum_{j=1}^N|x-y_j|_2,                \tag{1}
\]
where \(N\ge1\), and repetitions of the foci \(y_j\in\mathbb R^d\) are allowed. The boundary is the usual multifocal ellipse in dimension two. Allowing arbitrary positive finite weights instead of repetitions does not change its Hausdorff closure, as proved below.

Let \(K\subset\mathbb R^d\) be a compact full-dimensional convex body. Translate coordinates so that \(0\in\operatorname{int}K\). Define
\[
 \ell(y)=\frac{y}{\sqrt{1+|y|_2^2}},\qquad
 G_y(x)=|x-y|_2-|y|_2+\ell(y)\cdot x.                            \tag{2}
\]

**Theorem A (exact closure).** The following are equivalent.

1. \(K\) is a Hausdorff limit of multifocal bodies (1).
2. There are a vector \(a\in\mathbb R^d\), a nonnegative locally finite Borel measure \(\mu\) on \(\mathbb R^d\) satisfying
\[
                  \int_{\mathbb R^d}\frac{d\mu(y)}{1+|y|_2}<\infty,           \tag{3}
\]
and a positive semidefinite symmetric matrix \(Q\) satisfying
\[
                  Q\ \le\ \frac{\operatorname{tr}Q}{d-1} I_d                 \tag{4}
\]
in the positive semidefinite order, such that
\[
 \boxed{\qquad
 K=\{x:F(x)\le1\},\quad
 F(x)=a\cdot x+\int_{\mathbb R^d}G_y(x)\,d\mu(y)
                                 +\tfrac12 x^TQx .
 \qquad}                                                               \tag{5}
\]
The integral in (5) is absolutely and locally uniformly convergent, and \(F\) is a finite continuous convex function on all of \(\mathbb R^d\) with \(F(0)=0\). The level in (5) is strictly above the minimum because \(F(0)=0<1\). The set on the right is required to be compact, as is the given \(K\).

In dimension two condition (4) is automatic for every positive semidefinite \(Q\). In higher dimensions it is exact: it determines precisely the possible quadratic contribution from foci escaping to infinity under the required normalization. The measure in (3) need not have finite total mass. The expression (2), with its specified linear renormalization, is essential to permit such measures without divergent affine parts. The theorem gives a single-function positive-measure representation, not a condition quantifying over approximating sequences.

**Theorem B (flat-segment structure).** In every dimension \(d\ge2\), the boundary of any compact full-dimensional limit in Theorem A contains at most one maximal nondegenerate line segment. More precisely, if its boundary contains a nondegenerate segment lying on an affine line \(\mathcal L\), then in every representation (5):

* \(\mu\ne0\), is supported on \(\mathcal L\), and has zero mass in the relative interior of that segment;
* either \(Q=0\), or \(Q=\alpha(I-vv^T)\) for some \(\alpha>0\) and a unit vector \(v\) parallel to \(\mathcal L\);
* every nondegenerate boundary segment lies on that same affine line.

After translating the origin to a point of \(\mathcal L\), the body is invariant under all rotations and reflections of the \((d-2)\)-dimensional orthogonal complement of an affine two-plane containing \(\mathcal L\). In particular no polytope with nonempty interior in dimension \(d\ge2\) is a Hausdorff limit of multifocal bodies.

**Theorem C (signed multifocal levels).** In every dimension, every compact full-dimensional convex body's boundary is approximable in Hausdorff distance by entire compact signed multifocal levels, with strictly positive net signed multiplicity. The levels may be chosen as continuous positive radial graphs about an interior point. This answers the further signed question in Croft–Falconer–Guy A32; no convexity of the signed approximants is asserted. The full proof is in Section 6.

In the plane the closure characterization explicitly addresses the question left open by P. Erdős and I. Vincze, *On the approximation of convex, closed plane curves by multifocal ellipses*, J. Appl. Probab. 19A (1982), 89–96, DOI https://doi.org/10.2307/3213552 . Their actual original PDF is https://www.renyi.hu/~p_erdos/1982-18.pdf ; its abstract explicitly says that the characterization of approximability remains open. Their earlier result (1958) had already answered Vázsonyi–Weiszfeld's density question negatively, and their 1982 paper proves the single-straight-segment obstruction and treats fixed-finite-focus limits with some or all foci tending to infinity, and certain distance-integral examples. We do not claim those antecedents as new. Croft–Falconer–Guy, Problem A32 in *Unsolved Problems in Geometry* (1991), p. 42, also records this multifocal-ellipse problem family. Theorem A gives the full necessary-and-sufficient integral representation allowing **arbitrary simultaneous families of weighted finite foci, divergent focal mass at large distance and escaping affine contributions**, as well as the exact quadratic cone. Theorem B recovers the classical planar obstruction and gives its higher-dimensional and symmetry formulation. The standard approximation of finite-measure distance integrals by finite positive sums is prior (including the work of Vincze and collaborators); the necessity of the stated compactified representation for arbitrary approximating sequences is the new part.

We formulate everything using convex bodies rather than just their boundary curves. In the plane, the two versions of Hausdorff approximation agree for full-dimensional compact convex limits. Indeed convex hull preserves Hausdorff convergence and recovers a compact convex body from its boundary, giving one direction. Conversely, if full-dimensional convex bodies converge in Hausdorff distance to such a body, choose a common small centered inner ball and a common outer ball after translating into the interior of the limit. Their radial functions about that origin then converge uniformly, which implies convergence of their boundaries. For completeness, Hausdorff convergence and inner radius bounded below give
\[
 K_j\subset K+\varepsilon_j B\subset(1+\varepsilon_j/r)K,
 \qquad
 K\subset K_j+\varepsilon_j B\subset(1+\varepsilon_j/r)K_j
\]
when all contain \(rB\); these inclusions imply uniform radial convergence. The existence of such a common inner ball follows, for convex compact sets, from the support-function Hausdorff equality and the positive inner support margin of the limiting body (or ordinary separation). Thus there is no separate smoothness or curvature restriction concealed by working with bodies.

## 2. A compact family of normalized distance kernels

The main issue is that foci can escape to infinity at different rates and in different proportions. A simple normalization by number of foci or by probability mass need not control the effective curvature of the functions. We use instead a weighted measure controlled by the value difference across one fixed inner ball.

Write \(w(y)=(1+|y|_2)^{-1}\) and
\[
                          k_y(x)=G_y(x)/w(y).
\]
Compactify the focal parameter space radially:
\[
 \mathbb R^d\longrightarrow B^d,\qquad y\longmapsto \frac{y}{1+|y|},
\]
whose image is the open unit ball. Adjoin its boundary \(S^{d-1}_\infty\), so convergence to an infinite focal parameter \(\theta\) means \(|y|\to\infty\) and \(y/|y|\to\theta\). Denote this compact space by \(\overline{\mathbb R^d}_{\rm rad}\).

**Lemma 1.** For every compact \(x\)-set, \(k_y(x)\) extends jointly continuously to \(\overline{\mathbb R^d}_{\rm rad}\) by
\[
                      k_\theta^\infty(x)=
                          \frac12\big(|x|^2-(\theta\cdot x)^2\big).            \tag{6}
\]
In particular it is bounded uniformly in the entire compactified focal variable on each compact \(x\)-set.

**Proof.** For finite \(y\) the expression is continuous even at \(y=0\), since \(\ell(y)\) in (2) is continuous and bounded. Write \(y=L\theta\), \(|\theta|=1\). Uniformly for \(x\) in a bounded set and \(\theta\) on the unit sphere, expansion of the Euclidean square root gives
\[
 |x-L\theta|-L=
    -\theta\cdot x+\frac{|x|^2-(\theta\cdot x)^2}{2L}+O(L^{-2}).
\]
Moreover \(\ell(L\theta)=\theta+O(L^{-2})\), uniformly in \(\theta\). Hence
\[
 G_{L\theta}(x)
      =\frac{|x|^2-(\theta\cdot x)^2}{2L}+O(L^{-2}),
\]
and multiplication by \(1+L\) proves (6) with a uniform error tending to zero. Joint continuity follows. \(\square\)

Thus \(|G_y(x)|\le C_T w(y)\) for \(|x|\le T\). This already proves the absolute and local uniform convergence asserted in (5) under (3). Each \(G_y\) is convex in \(x\), being a distance plus an affine function. The integral of these functions with a nonnegative measure is convex by pointwise Jensen and the absolute convergence, and continuous by uniform approximation on compact sets (or dominated convergence); adding the affine and positive quadratic terms proves the asserted properties of \(F\).

We also need a positive lower bound for the symmetric value increment. Fix \(r>0\) and let \(\sigma\) be probability measure on \(S^{d-1}\). Define
\[
 D_r(y)=\int_{S^{d-1}}\bigl(
          |ru-y|+|-ru-y|-2|y|\bigr)\,d\sigma(u).                         \tag{7}
\]
The integrand is nonnegative by the triangle inequality, and \(D_r(y)>0\) for every finite \(y\). For \(y\ne0\), choose \(u\) not collinear with \(y\), which is possible because \(d\ge2\); then the strict midpoint convexity of the Euclidean norm off its collinear equality case makes the integrand strictly positive, and by continuity the same is true on a positive-measure cap. At \(y=0\) the value is \(2r\). The large-\(|y|\) expansion in Lemma 1, or adding its two opposite-\(x\) versions, gives uniformly for \(\theta\)
\[
 D_r(L\theta)=
       \frac{r^2}{L}\int (1-(\theta\cdot u)^2)\,d\sigma(u)+O(L^{-2})
       =\frac{r^2(d-1)}{dL}+O(L^{-2}).                           \tag{8}
\]
Here the spherical average of \((\theta\cdot u)^2\) is \(1/d\) by rotational invariance and summing the coordinate squares. By positivity and continuity for bounded \(y\), and the strictly positive limiting coefficient in (8), there exists \(c_r>0\), depending only on \(r,d\), such that
\[
                              D_r(y)\ge c_r w(y)
                                      \quad\text{for every }y.             \tag{9}
\]
This lower bound, valid even for unbounded focal systems, is the key normalization estimate.

## 3. Necessity: arbitrary approximating multifocal families

Suppose \(K_j\) are bodies of the form (1) converging in Hausdorff distance to \(K\), with \(0\in\operatorname{int}K\) fixed. For all sufficiently large \(j\) there are constants \(0<r<R<\infty\) independent of \(j\) such that
\[
                              rB\subset K_j\subset RB .                      \tag{10}
\]
For example choose \(2rB\subset K\subset (R-1)B\); uniform convergence of support functions gives (10) after increasing \(R\) as needed. Ignore finitely many initial indices.

Let \(\mu_j\) be the finite counting measure on the foci of \(K_j\); the same argument would allow arbitrary finite positive weights. Subtract the constant value at zero:
\[
 f_j(x)=\int (|x-y|-|y|)\,d\mu_j(y),\qquad
 t_j=c_j-\int |y|\,d\mu_j(y),\qquad
 K_j=\{f_j\le t_j\}.                                             \tag{11}
\]
Here \(f_j(0)=0\) and \(t_j>0\). To see strict positivity, if a point of the interior of a convex sublevel \(\{f\le c\}\) had value \(c>\min f\), choose \(z\) with \(f(z)<c\) and extend the segment \(z\) to that interior point a little further into the sublevel. Convexity would then force the value at the interior point to be strictly less than \(c\), a contradiction. Apply this at zero using (10) and the strict threshold defining (1).

Set \(F_j=f_j/t_j\). Then \(F_j(0)=0\), \(F_j\le1\) throughout \(rB\), and \(F_j\ge-1\) there as well: midpoint convexity at zero gives \(0\le(F_j(x)+F_j(-x))/2\), and \(F_j(-x)\le1\). Hence
\[
                          |F_j(x)|\le1\quad (|x|\le r).                     \tag{12}
\]
Define the finite nonnegative measure
\[
                        \nu_j=\frac{w\,\mu_j}{t_j}
\]
on the compactified focal parameter space, initially with no mass on its boundary. By (7)–(9) and (12),
\[
 \begin{split}
 c_r\nu_j(\overline{\mathbb R^d}_{\rm rad})
 &\le \frac1{t_j}\int D_r(y)\,d\mu_j(y)\\
 &=\int_{S^{d-1}}(F_j(ru)+F_j(-ru))\,d\sigma(u)\le2 .
 \end{split}                                                             \tag{13}
\]
Thus the total weighted mass after normalization is uniformly bounded. Neither the original number of foci nor the unweighted focal mass has to be bounded.

The renormalization (2) gives the exact decomposition
\[
 F_j(x)=a_j\cdot x+\int k_y(x)\,d\nu_j(y),\qquad
             a_j=-\frac1{t_j}\int\ell(y)\,d\mu_j(y).                         \tag{14}
\]
Although the last affine coefficients could appear unbounded before using the inner set, (12)–(13) and Lemma 1 bound them: at each \(x=r e_i\),
\[
 r|(a_j)_i|
   \le |F_j(r e_i)|+
                   \sup_{y\in\overline{\mathbb R^d}_{\rm rad}}
                              |k_y(r e_i)|\,\nu_j(\overline{\mathbb R^d}_{\rm rad}).
\]
The right side is uniformly bounded. This controls in one step all possible cancellations of leading linear terms from large foci.

By weak compactness of bounded finite positive measures on the compact metrizable space \(\overline{\mathbb R^d}_{\rm rad}\), pass to a subsequence with \(\nu_j\rightharpoonup\nu\) and \(a_j\to a\). Lemma 1 then yields locally uniform convergence
\[
          F_j(x)\ \longrightarrow\
              F(x)=a\cdot x+\int_{\overline{\mathbb R^d}_{\rm rad}}
                                                  k_y(x)\,d\nu(y).           \tag{15}
\]
Indeed pointwise convergence follows from weak convergence at each \(x\); joint continuity of the kernel on the product of the compactified focal space and a compact \(x\)-set gives uniform continuity in \(x\), and the bounded masses make the integrals equicontinuous there. A finite \(x\)-net yields uniform convergence. In particular \(F(0)=0\) and \(F\) is finite continuous convex.

Split \(\nu\) into its restriction to finite focal parameters and its boundary restriction \(\nu_\infty\) on \(S^{d-1}_\infty\). On finite parameters put \(d\mu=w^{-1}d\nu\), a nonnegative locally finite measure satisfying exactly (3), since \(\int w\,d\mu=\nu(\mathbb R^d)<\infty\). The finite part of (15) is \(\int G_y\,d\mu\). By (6) its infinite part is
\[
 \frac12 x^TQx,\qquad Q=\int_{S^{d-1}}(I-\theta\theta^T)\,d\nu_\infty(\theta).
                                                                    \tag{16}
\]
Every integrand is positive semidefinite and at most \(I\). Its trace is \(d-1\), so (16) gives directly
\[
             0\le Q\le \nu_\infty(S^{d-1})I
                          =\frac{\operatorname{tr}Q}{d-1}I.
\]
This proves exactly (4), without ignoring quadratic curvature at escaping focal mass.

Finally we verify that the limiting sublevel is really \(K\), not a possibly larger equality plateau. For any \(x\in K\), choose \(x_j\in K_j\) tending to \(x\); by local uniform convergence of \(F_j\), \(F(x)\le1\). If \(x\notin K\), it is eventually outside \(K_j\) and hence \(F_j(x)>1\), giving \(F(x)\ge1\). If equality held at such \(x\), for \(\lambda<1\) sufficiently close to one the point \(\lambda x\) would still lie outside the closed set \(K\). Convexity and \(F(0)=0\) would imply \(F(\lambda x)\le\lambda F(x)=\lambda<1\), contradicting the preceding inequality outside \(K\). Thus \(F>1\) strictly outside \(K\) and \(K=\{F\le1\}\). This proves necessity in Theorem A in the claimed generality.

## 4. Sufficiency: construction by finite positive focal sets

Assume the representation (5), including compactness and full dimension of its sublevel. First note that the cone condition (4) is equivalent to a finite positive sum of the directional quadratic kernels in (6). Indeed set
\[
 \alpha=\operatorname{tr}Q/(d-1),\qquad M=\alpha I-Q .
\]
Then \(M\ge0\) and \(\operatorname{tr}M=\alpha\). Spectral decomposition gives \(M=\sum_\ell m_\ell\theta_\ell\theta_\ell^T\) with \(m_\ell\ge0\), unit \(\theta_\ell\) and \(\sum_\ell m_\ell=\alpha\). Consequently
\[
                    Q=\sum_\ell m_\ell(I-\theta_\ell\theta_\ell^T).          \tag{17}
\]
This also shows that the allowable cone is exact. In dimension two, \(\alpha=\operatorname{tr}Q\) and \(Q\le\operatorname{tr}Q\,I\) is automatic for positive semidefinite \(Q\).

For a large compact \(x\)-ball, approximate the integral in (5) by finite positive sums of \(G_y(x)\). We describe this at increasing scale \(T\to\infty\), with error tending to zero. By Lemma 1 and (3) its tails outside a large finite focal ball can be discarded with error at most \(C_T\int_{|y|>L}w(y)d\mu\), which can be made arbitrarily small. Inside that ball the measure \(\mu\) is finite, and \(G_y(x)\) is jointly continuous on the product of the two compact balls. Partition the focal ball into sufficiently small Borel sets, and replace each by an atom at any representative point with its original nonnegative mass. Uniform continuity in \(y\) gives arbitrarily small error uniformly for \(|x|\le T\). Thus we may approximate \(F\) there by
\[
 \begin{split}
 F^{\rm fin}(x)&=a\cdot x+\sum_{\ell=1}^J \beta_\ell G_{y_\ell}(x)
                                       +\tfrac12 x^TQx\\
 &=a'\cdot x+\sum_{\ell=1}^J\beta_\ell(|x-y_\ell|-|y_\ell|)
                                       +\tfrac12 x^TQx,\qquad
       a'=a+\sum_{\ell=1}^J\beta_\ell\ell(y_\ell).
 \end{split}                                                            \tag{18}
\]
The coefficients \(\beta_\ell\) are positive after removing zero atoms. The vector \(a'\) can be large as the approximation scale increases; it is still finite at each step, which is all that is needed. This step does not silently assert convergence of the separate infinite affine integral.

To approximate the remaining affine term by a positive finite focus, if \(a'\ne0\) take \(y=-L a'/|a'|\) and weight \(|a'|\). The first expansion in Lemma 1 gives
\[
         |a'|(|x-y|-|y|)=a'\cdot x+O_T(|a'|/L),                \tag{19}
\]
uniformly for \(|x|\le T\). Choose \(L\) large enough for the given finite \(a'\) and desired accuracy. If \(a'=0\), no such atom is needed.

For each term of (17) with \(m_\ell>0\), use the two foci \(L\theta_\ell,-L\theta_\ell\), each with positive weight \(m_\ell L/2\). Their combined centered potential is
\[
 \frac{m_\ell L}{2}\big(|x-L\theta_\ell|+|x+L\theta_\ell|-2L\big)
       =\frac{m_\ell}{2}\big(|x|^2-(\theta_\ell\cdot x)^2\big)+O_T(m_\ell/L).
                                                                     \tag{20}
\]
Summing and taking \(L\) sufficiently large approximates \(\frac12x^TQx\) uniformly on the compact ball, with all weights positive. This treats the exact directional quadratic term without requiring negative focal masses.

Combining (18)–(20), and letting \(T\to\infty\) along positive integers with successively vanishing error, produces finite positive weighted distance-difference potentials
\[
                     \widetilde F_j(x)=\sum_{\ell=1}^{N_j}
                         b_{j,\ell}(|x-y_{j,\ell}|-|y_{j,\ell}|),
                \quad b_{j,\ell}>0,
\]
converging to \(F\) locally uniformly. They can be chosen to have at least one focus: if an approximation used no atoms, add an arbitrarily small positive weight at the origin; this does not affect the convergence. To replace weights by repetitions, approximate the finitely many \(b_{j,\ell}\) at each step by positive rational numbers \(q_{j,\ell}\), with total absolute error sufficiently small. The elementary triangle inequality
\[
                      \big||x-y|-|y|\big|\le |x|
\]
shows that the potentials change by at most \(T\sum_\ell |q_{j,\ell}-b_{j,\ell}|\) on the radius-\(T\) ball. Thus the rational-weight potentials \(F_j'\) still converge locally uniformly to \(F\).

Taking a common positive integer denominator \(D_j\) of the rational weights, put \(n_{j,\ell}=D_j q_{j,\ell}\in\mathbb N\). The sublevel
\[
 \{F_j'\le1\}
    =\left\{x:\sum_\ell n_{j,\ell}|x-y_{j,\ell}|
                        \le D_j+\sum_\ell n_{j,\ell}|y_{j,\ell}|\right\}      \tag{21}
\]
is exactly an unweighted multifocal body with repeated foci. Its threshold is strict above the minimum, since the value of the sum at zero is lower than the displayed right side by the positive number \(D_j\). It has nonempty interior by continuity and contains zero; it is compact because the positive finite weighted sum of distances tends to infinity as \(|x|\to\infty\).

We finish by checking Hausdorff convergence of (21), rather than only convergence of its defining function on compact sets. Choose a sphere of sufficiently large radius \(R\) containing \(K\) strictly inside. Since \(K=\{F\le1\}\), \(F>1\) on this sphere with a uniform positive margin by compactness. Thus \(F_j'>1\) on the same sphere for all large \(j\), by local uniform convergence. The sublevel sets in (21) are convex and contain zero, so none can have a point outside that sphere (a connecting segment would cross it at a point of the sublevel). They are therefore uniformly bounded. Any limit of points \(x_j\in\{F_j'\le1\}\) belongs to \(K\) by local uniform convergence, giving one Hausdorff inclusion asymptotically. For the other, for every \(0<\lambda<1\), convexity and \(F(0)=0\) give
\[
                             F(\lambda x)\le\lambda<1
                                      \quad\text{for all }x\in K.
\]
Hence \(\lambda K\subset\{F_j'\le1\}\) eventually, uniformly for \(x\in K\), by local uniform convergence. As \(\lambda\uparrow1\), \(\lambda K\) approaches \(K\) in Hausdorff distance. The two inclusions prove that (21) converges to \(K\). This proves sufficiency and completes Theorem A. \(\square\)

## 5. Structural consequence for flat boundary segments

Let \(F\) satisfy (5) with compact full-dimensional \(K\). Because \(F(0)=0<1\), every point of \(\partial K\) has \(F=1\) by continuity (a value \(<1\) would give an open neighborhood inside \(K\); a value \(>1\) lies outside). Suppose \([p,q]\subset\partial K\) is a segment with \(p\ne q\), lying on the affine line \(\mathcal L\). Write \(v=(q-p)/|q-p|\).

At its midpoint, the equality of \(F\) to 1 gives exactly zero Jensen gap:
\[
 0=\frac{F(p)+F(q)}2-F((p+q)/2).
\]
The affine part of (5) cancels; the quadratic contribution is \(\frac18(p-q)^TQ(p-q)\ge0\); and the distance contribution for each \(y\) is the nonnegative quantity
\[
 \Delta_y=\frac12(|p-y|+|q-y|)-\left|\frac{p+q}{2}-y\right|\ge0.
\]
The renormalization in \(G_y\) is affine and cancels here, so the total gap is the sum of the displayed quadratic term and \(\int\Delta_y\,d\mu(y)\). The latter is finite by (3) and Lemma 1, or by combining the convergent integrals in (5). Hence both contributions vanish. Positive semidefiniteness yields \(Qv=0\), while \(\Delta_y=0\) for \(\mu\)-almost every \(y\).

The exact equality case of the Euclidean triangle inequality says \(\Delta_y=0\) if and only if \(p-y\) and \(q-y\) are nonnegative collinear with one another, allowing a zero vector. This holds exactly for \(y\in\mathcal L\setminus(p,q)\). The zero set is closed, so \(\mu\) is supported on that closed subset of \(\mathcal L\). This proves the stated support and gap exclusion without any appeal to how approximating foci individually behave.

If \(Q\ne0\), let \(\alpha=\operatorname{tr}Q/(d-1)>0\). From (4), \(M=\alpha I-Q\ge0\) and \(\operatorname{tr}M=\alpha\). Since \(Qv=0\), \(Mv=\alpha v\). A positive semidefinite matrix of trace \(\alpha\) with this eigenvalue has zero eigenvalues on \(v^\perp\), so \(M=\alpha vv^T\) and
\[
                           Q=\alpha(I-vv^T).                  \tag{22}
\]
Thus its nullspace is exactly the direction of the segment. If \(\mu=0\), the function \(F\) is just a linear plus quadratic function. A nontrivial nullspace of \(Q\) then makes its sublevel unbounded: on a line in a null direction it is affine, and at least one of the two half-rays from zero has value \(\le0<1\). This contradicts compactness, so \(\mu\ne0\) whenever there is a segment, whether \(Q=0\) or not.

Now suppose there were another nondegenerate boundary segment on a line \(\mathcal L'\). The same reasoning forces its direction into \(\ker Q\) and the support of \(\mu\) into \(\mathcal L'\).

* If \(Q\ne0\), (22) forces the two lines parallel. The nonzero measure cannot be supported on disjoint lines, so \(\mathcal L'=\mathcal L\).
* If \(Q=0\) and the support of \(\mu\) contains at least two distinct points, both lines contain those points, and again they coincide.
* The remaining possibility is \(Q=0\) and \(\mu=m\delta_y\) for a single point \(y\) and \(m>0\), because \(\mu\ne0\) and is locally finite. Then \(F(x)=m|x-y|+b\cdot x+c\) for some finite affine vector and constant. Compactness of \(\{F\le1\}\) with nonempty interior forces \(|b|<m\): if \(|b|\ge m\), from any point \(x\) in its interior the ray \(x-t b/|b|\) for \(t\ge0\) satisfies \(F(x-t b/|b|)\le F(x)+(m-|b|)t<1\) by the triangle inequality and is unbounded. But with \(|b|<m\), a boundary segment cannot have zero Jensen gap unless its line contains \(y\) outside the open segment, and along such a segment the distance is affine with slope \(m\) or \(-m\) in a unit direction; adding the affine slope \(b\cdot v\), of magnitude strictly less than \(m\), cannot make the function constant. Thus this remaining possibility is actually incompatible with any boundary segment.

All nondegenerate boundary segments therefore lie on the same affine line \(\mathcal L\). Because \(K\) is convex, its intersection with that line is an interval (possibly longer than the originally selected segment). The line is supporting in the sense that it lies in a supporting hyperplane at an interior point of the segment (any support hyperplane there contains the segment). Hence the entire intersection with the line is in the boundary; consequently there can only be one maximal nondegenerate boundary segment. This proves the first part of Theorem B, including the impossibility of a full-dimensional polytope.

For the additional symmetry description, translate the origin to a point \(o\in\mathcal L\). Although (5) was normalized at an interior point, we may translate its *function representation*, without claiming that the new origin is interior. The translated measure \(\mu'\) on \(y'=y-o\) still satisfies (3), because the weights \((1+|y|)^{-1}\) and \((1+|y-o|)^{-1}\) are comparable by the triangle inequality. Moreover
\[
 F(x+o)-F(o)=
        a'\cdot x+\int G_{y'}(x)\,d\mu'(y')+\tfrac12 x^TQx                    \tag{23}
\]
for a suitably changed finite affine vector \(a'\). Indeed in the original integral the difference at \(x+o\) and \(o\) has distance term \(|x-y'|-|y'|\) and linear term \(\ell(y)\cdot x\). Subtract the new \(\ell(y')\cdot x\) and absorb \(\int(\ell(y)-\ell(y'))\,d\mu(y)\) into \(a'\), as well as the basic quadratic cross term \(Qo\). This integral is finite: the Jacobian matrix of \(\ell(z)=z/\sqrt{1+|z|^2}\) is bounded by \(C/(1+|z|)\); for large \(|y|\) every point on the segment from \(y\) to \(y-o\) has length comparable to \(|y|\), so the difference is \(O_o((1+|y|)^{-1})\), and on bounded \(y\) local finiteness suffices. This verifies the translation even for infinite-total-mass measures.

The translated measure is supported on the linear axis \(\mathbb R v\). Write \(x=t v+z\), \(z\perp v\). For any focus \(y'=\beta v\) its distance from \(x\), its constant \(|y'|\), and its renormalizing term \(\ell(y')\cdot x\) depend only on \(t\) and \(|z|\). By (22) (or \(Q=0\)), the quadratic contribution also depends only on \(|z|\). Thus in (23) the only possible dependence on the direction of \(z\) is the transverse linear term \(a_\perp'\cdot z\), where \(a_\perp'=a'-(a'\cdot v)v\). This vector cannot be zero: otherwise \(F(tv+z+o)\ge F(tv+o)\) for all \(z\) (every distance from an axial focus increases with \(|z|\), and the quadratic contribution is nonnegative). Along the axis the function is convex and constant at level 1 over the selected boundary interval, so there it attains its minimum 1 on the whole axis in the sense \(F(tv+o)\ge1\) for all \(t\) (a convex function affine with zero slope on a nontrivial interval has the value as a global minimum). This would imply \(F\ge1\) everywhere, contradicting the original interior point with value 0. Thus \(a_\perp'\ne0\). Equation (23) is invariant under all orthogonal transformations fixing \(v\) and \(a_\perp'\) pointwise, which act as \(O(d-2)\) on their common orthogonal complement. The original body is therefore invariant under the affine rotations and reflections about the corresponding two-plane through \(o\), as claimed. This proves the rest of Theorem B. \(\square\)

## 6. The signed multifocal case: universal approximation by compact radial level surfaces

Croft–Falconer–Guy's Problem A32, actual printed p. 42, also asks whether the situation changes for multifocal hyperbolas of the form
\[
                \sum_{i=1}^n|x-x_i|-\sum_{j=1}^m|x-y_j|=c .
\]
(The book explicitly allows two lists of foci; its following question asks about approximation by multifocal ellipsoids in three dimensions.) The positive-weight Theorem A has already addressed that three-dimensional question and the preceding characterization. For the signed question the answer is radically different.

**Theorem C.** In every dimension \(d\ge2\), every compact full-dimensional convex body's boundary is a Hausdorff limit of the **entire compact level sets** of signed multifocal distance sums
\[
          \Gamma_j=
       \left\{x:\sum_{i=1}^{n_j}|x-x_{j,i}|
                -\sum_{i=1}^{m_j}|x-y_{j,i}|=c_j\right\},                 \tag{24}
\]
with repetitions allowed and \(n_j>m_j\). In fact the approximating levels can be chosen to be continuous positive radial graphs about a fixed interior point of the original body, and hence embedded \((d-1)\)-spheres (Jordan curves for \(d=2\)). No convexity of the approximating radial graphs is asserted. In dimension one the corresponding two-point boundary assertion is already immediate from a single focus at the midpoint of the interval (or by the same signed theorem below, with a canceling pair of foci if both lists must be nonempty).

The proof uses a standard Fourier density argument for signed distance differences, but we include it and the global level control to distinguish approximation of a whole compact hypersurface from local interpolation or the approximation of only a subset of a level set.

### 6.1. Density of balanced signed distance kernels

For arbitrary \(z,h\in\mathbb R^d\) put
\[
 B_{z,h}(x)=|x-z-h|+|x-z+h|-2|x-z| .                           \tag{25}
\]
It is a continuous function tending to zero as \(|x|\to\infty\), hence belongs to \(C_0(\mathbb R^d)\). In fact the triangle inequality bounds it in absolute value by \(2|h|\), and for \(|x-z|>2|h|\) the second difference is \(O(|h|^2/|x-z|)\) by the Hessian bound for the Euclidean norm away from the origin, or by its elementary large-radius expansion. Each such kernel is a balanced signed sum of distances, with total signed weight zero. The span of all the \(B_{z,h}\) is dense in real \(C_0(\mathbb R^d)\) in its uniform norm.

To prove the density, suppose the contrary. By Hahn–Banach and the Riesz representation theorem there is a nonzero finite signed real Borel measure \(\lambda\) annihilating every \(B_{z,h}\). Define the renormalized distance potential
\[
                  U(z)=\int_{\mathbb R^d}(|x-z|-|x|)\,d\lambda(x).
\]
It is continuous and indeed Lipschitz in \(z\) with constant at most \(|\lambda|(\mathbb R^d)\); this holds because difference of distances is bounded by \(|z-z'|\). No moment assumption on \(\lambda\) is needed for this integral. The annihilation identities are precisely
\[
                       U(z+h)+U(z-h)-2U(z)=0\qquad(z,h\in\mathbb R^d).
\]
A continuous midpoint-affine function is affine (iterate the midpoint identity to dyadic combinations and use continuity), so \(\Delta U=0\) in distributions.

For \(d\ge2\), the standard distributional identity is
\[
                       \Delta |z|=(d-1)|z|^{-1}.              \tag{26}
\]
For a direct check, differentiate classically away from zero and integrate by parts on the complement of a radius-\(\varepsilon\) ball; the boundary flux terms have size tending to zero as \(\varepsilon^{d-1}\) or smaller, and \(|z|^{-1}\) is locally integrable. There is no point delta in (26) when \(d\ge2\).

For a Schwartz test function \(\varphi\), Fubini is valid in pairing \(\Delta U\) with \(\varphi\): the defining difference \(\big||x-z|-|x|\big|\le|z|\) bounds its product with \(|\Delta\varphi(z)|\) integrably uniformly in \(x\), against a finite measure. The constant term integrates to zero against \(\Delta\varphi\). Apply (26) with the translated test, obtaining
\[
 0=\langle\Delta U,\varphi\rangle
   =(d-1)\int_{\mathbb R^d}
                  \left(\int_{\mathbb R^d}|x-z|^{-1}\varphi(z)\,dz\right)
                                                       d\lambda(x).          \tag{27}
\]
The inner integral is bounded uniformly in \(x\): split \(|x-z|<1\), use \(\|\varphi\|_\infty\) and local integrability of the kernel, and bound the rest by \(\|\varphi\|_1\). Thus the displayed distributional convolution pairing is justified even though the kernel at infinity is not integrable over the whole space.

The Riesz kernel Fourier formula, with any fixed standard Fourier convention, gives
\[
        \widehat{|x|^{-1}}(\xi)=c_d|\xi|^{1-d},
              \qquad c_d>0,\quad d\ge2
\]
as a tempered distribution; this is the classical Riesz-potential identity (the positive constant depends on Fourier normalization). In particular the multiplier is smooth and nonzero away from the origin. For an arbitrary smooth compactly supported test \(\psi\) on \(\mathbb R^d\setminus\{0\}\), choose the Schwartz function \(\varphi\) whose Fourier transform is \(\psi/(c_d|\xi|^{1-d})\). Convolution of the tempered Riesz kernel with this Schwartz function is the inverse Fourier transform of \(\psi\); equivalently this follows by the usual tempered-distribution convolution with a Schwartz function and multiplication of its Fourier transform. Therefore (27) says that \(\lambda\) integrates every inverse Fourier transform of such a \(\psi\) to zero. This is precisely that the continuous Fourier transform of the finite measure \(\lambda\) vanishes as a distribution away from 0 (a harmless sign reversal of \(\xi\) has no effect), hence vanishes there pointwise and at the origin by continuity. Fourier uniqueness for finite measures gives \(\lambda=0\), contradiction. The proof avoids any unverified multiplication of two general distributions; the only multiplier products used are the Riesz transform with a smooth test supported away from 0, followed by the finite-measure pairing (27). In \(d=1\) use \(\Delta|z|=2\delta_0\) directly to conclude \(\lambda=0\) from the same affine potential, or note that (25) are translated triangular tents. This proves the claimed density.

### 6.2. Uniform derivative approximation near a smooth boundary

For the conclusion about actual radial graphs we need slightly more than uniform function approximation. The density just proved implies the following elementary strengthening suitable for our kernels: for every \(g\in C_c^\infty(\mathbb R^d)\) and every \(\epsilon>0\) there is a finite linear combination \(f\) of kernels (25), with rational coefficients, such that
\[
 \|f-g\|_\infty<\epsilon,\qquad
      |\nabla f(x)-\nabla g(x)|<\epsilon
                 \quad\text{for all }x\text{ outside its finite focal set}.   \tag{28}
\]
The derivative in (28) is not asserted to exist at the foci themselves.

Here are details. Choose a smooth nonnegative compactly supported mollifier \(\varphi_\delta\) of integral one, at a sufficiently small scale \(\delta\) that \(g*\varphi_\delta\) is close to \(g\) in \(C^1\). Use the uniform density to find a finite real linear combination \(f_0=\sum_b c_b B_{z_b,h_b}\) so uniformly close to \(g\) that \(f_0*\varphi_\delta\) is also close to \(g*\varphi_\delta\) in \(C^1\). The derivative error is bounded by \(\|f_0-g\|_\infty\|\nabla\varphi_\delta\|_1\), and the function error by \(\|f_0-g\|_\infty\). This allows an arbitrarily small total \(C^1\) error for the smooth convolution.

Replace each convolution
\[
      (B_{z,h}*\varphi_\delta)(x)
                      =\int B_{z+w,h}(x)\varphi_\delta(w)\,dw
\]
by a finite sum of the kernels \(B_{z+w_i,h}\), partitioning the compact mollifier support into measurable cells of diameter at most \(a\), with \(w_i\) a representative and positive weight equal to the mollifier mass of that cell. The function error is at most \(4a\): changing the translation variable by at most \(a\) changes the three distances in (25) by at most \(4a\) in total. For the gradient, separately consider any one of the three translated norm terms. Its gradient is the unit vector in the direction from its focus to \(x\), with magnitude one, and it is smooth away from that focus. For any \(\rho>a\), the cells whose representative focus is within distance \(2\rho\) of \(x\) have their entire translated cell inside the radius-\((2\rho+a)\) ball about the corresponding singular value of \(w\). Their total mollifier mass is bounded by \(C_\delta(2\rho+a)^d\) uniformly in \(x\). On these cells the difference of unit vectors is bounded by 2, away from the finitely many representative focal points and for almost every \(w\). On the remaining cells, both representatives and actual focal points are at least \(\rho\) from \(x\), and the unit-vector gradient changes by at most \(C a/\rho\), by differentiation along the segment staying at distance at least \(\rho\). Hence the uniform gradient error for the one norm term is bounded by
\[
                         C_\delta'(2\rho+a)^d+C'a/\rho .
\]
The convolution derivative equals the integral of these unit-vector gradients, since the distance is Lipschitz and the derivative exists away from a single measure-zero \(w\) for each fixed \(x\); bounded difference quotients justify differentiation under the integral. The estimate tends to zero by first taking \(\rho\) small and then \(a\) small relative to \(\rho\). Summing the three norm terms and the finitely many original kernel coefficients gives uniform derivative convergence away from the finite representative focal sets. This proves the desired finite-sum approximation. Finally approximate its finitely many real coefficients by rational coefficients, preserving each kernel itself (and hence its balance). Since each (25) is bounded globally and its derivative has magnitude at most four away from the foci, a sufficiently small total rational rounding error preserves both inequalities in (28). This completes the proof of (28).

### 6.3. Construction of the entire approximating Jordan level

First suppose \(K\) is smooth and strictly positively curved with \(0\in\operatorname{int}K\), so its gauge \(p_K(x)=\inf\{t>0:x\in tK\}\) is smooth off the origin. Pick \(0<a<\min\{1,\min_u\rho_K(u)\}\) and \(b>\max\{1,\max_u\rho_K(u)\}\), where \(\rho_K\) is its positive continuous radial function. Choose a smooth radial cutoff \(\chi\) that is one on \([a,b]\), zero near zero and for all sufficiently large radii, takes values in \([0,1]\), and transitions only below \(a\) and above \(b\). Put
\[
 G(x)=|x|+g(x),\qquad
       g(x)=\chi(|x|)\big(p_K(x)-|x|\big).
\]
The function \(g\) is smooth compactly supported, since the cutoff vanishes near zero. The continuous \(G\) is strictly less than 1 in the interior of \(K\), equal to 1 exactly on its boundary, and strictly greater than 1 outside: in the region where \(\chi=1\) this is the gauge property, and in the transition regions \(|x|\) and \(p_K(x)\) are both below 1 or both above 1 by the choices of \(a,b\). Also \(G(x)=|x|\) outside a compact ball.

Fix a sufficiently small radial collar
\[
          \mathcal A_\tau=
       \{ru: |u|=1,\ (1-\tau)\rho_K(u)\le r\le(1+\tau)\rho_K(u)\}
\]
with \(\tau>0\), \(\tau<1\), entirely in the region \(\chi=1\). On this collar the radial derivative of \(G=p_K\) is
\[
                          \frac{\partial G(ru)}{\partial r}
                                  =\frac1{\rho_K(u)}
                                  \ge\frac1{\max\rho_K}>0 .
\]
Outside the collar, in its inner and outer respective regions, the strict signs \(G<1\) and \(G>1\) are separated uniformly by some positive margins. This follows from continuity and compactness on bounded subsets (these regions are separated from the boundary), and \(G=|x|\to\infty\) at infinity.

Take a rational-coefficient finite sum \(f\) from (28) sufficiently close to \(g\) that \(G'=|x|+f(x)\) preserves these strict signs outside the collar, including the corresponding collar endpoints, and has radial derivative bounded below by \(1/(2\max\rho_K)\) at every point of the collar outside the finite focal set of \(f\). Because \(f\) is a finite distance sum, it is Lipschitz and smooth except possibly at those foci; along each ray it is smooth except for finitely many points. Integrating the radial derivative inequality over those finitely separated intervals, and using continuity at the exceptional points, gives strict radial monotonicity throughout the ray's collar interval. The endpoint signs imply a unique level radius where \(G'(ru)=1\), and there is no level point on that ray outside the collar. The root depends continuously on \(u\): for any sequence \(u_j\to u\), the associated root radii lie in a common compact interval, and by joint continuity any subsequential limit is a root at \(u\), which is unique. Thus the **entire** level \(\{G'=1\}\) is a continuous positive radial graph, homeomorphic to \(S^{d-1}\). Its Hausdorff distance from \(\partial K\) is at most \(\tau\max\rho_K\), by matching points along each ray. Choosing successively smaller collars and errors gives the desired approximation.

Each kernel (25) has total signed weight zero; therefore the finite rational distance representation of \(G'=|x|+f(x)\) has total signed weight one. Multiplying all coefficients and its level \(1\) by a common positive integer denominator and listing the positive and negative integer-weight foci with repetitions gives exactly (24), with \(n_j-m_j>0\). A canceling focal pair may be added if desired to ensure both lists are nonempty. Coercivity is also direct: \(f\in C_0\) is bounded, hence \(G'(x)\to\infty\) as \(|x|\to\infty\); the entire level is compact. This is stronger than approximating a selected bounded component with possible additional far-away level sets.

Finally, any compact full-dimensional convex body \(K\) is a Hausdorff limit of smooth strictly positively curved convex bodies containing a common interior origin. One standard construction is to average its support function against smooth approximate identities on the rotation group and add a positive small constant (the support of a small Euclidean ball); the resulting smooth support matrices are positive definite, and the support functions converge uniformly. The boundary convergence follows by the radial argument at the beginning of the paper. Apply the preceding construction to each smooth approximating body and choose a diagonal sequence of signed levels to obtain (24) for the original \(\partial K\). This proves Theorem C. \(\square\)

The density of translated radial-distance functions and the Riesz Fourier formula have classical origins; we use an explicit balanced version and the complete global-level and radial-graph construction to answer the historical signed question. The approximating signed levels need not themselves be convex, exactly as the signed multifocal formula in the source does not impose convexity of the approximants. The positivity restriction in (1), not the availability of arbitrarily many focal parameters, is what forces the strict representation obstruction of Theorems A and B.


## 7. The roles of the various contributions

The measure representation uses three separate mechanisms:

* finite focal positions, with possibly unbounded total focal mass but the exact integrability condition (3), after subtraction of their leading affine contribution;
* an arbitrary linear term, representing uncanceled first-order effects of distant foci (19);
* a positive quadratic contribution obeying (4), representing second-order effects retained by pairs of distant foci with growing weights (20).

The third is necessary because merely taking probability-measure limits of the foci can leave all probability at infinity with a canceled linear limit, losing the shape entirely. The symmetric inner-ball estimate (13) and continuous renormalized kernel record the surviving curvature and avoid this loss. Conversely every combination in (5) with bounded full-dimensional sublevel is realized by actual finite unweighted multifocal bodies. For example the pure quadratic case gives ellipsoids whenever the positive quadratic is nondegenerate, with precisely the matrix cone (4) for that particular escaping-mass mechanism; this is not a claim that a general ellipsoid can be approximated only by that mechanism.

This is a complete integral characterization of the approximable convex bodies themselves and therefore, in dimension two, of the original convex closed curves. It is not a claim that all strictly convex bodies are approximable, nor that the positive-measure representations are unique for a given body. The planar single-segment result of Erdős–Vincze is recovered rather than newly attributed. The additional all-dimensional structure follows from the exact equality case applied to the compactified representation.

### Source and independent-check status (January 1, 2027)

The original Erdős–Vincze 1982 paper's abstract and body were directly checked; the previous planar single-segment and specific distance-integral or escaping-focus cases are expressly credited. The scanned CFG A32, printed p. 42, was directly inspected: it asks the positive approximation characterization, signed multifocal sums, and the analogous three-dimensional question. The adjacent survey by Martini et al., *Bi- and Multifocal Curves and Surfaces for Gauges*, discusses weighted signed multifocal sums without supplying the universal entire-level approximation result above; the classical Fourier/Riesz and radial-function density ingredients are credited. The recent current primary-source search and broad own-repository and external research-registry screens did not identify an exact overlapping positive compactified closure or signed entire compact radial-level theorem. This is a scoped search finding, not a claim of exhaustive historical priority. The complete mathematical core and signed extension were independently reconstructed and checked by the coordinator and three separate research reviewers; all passed without a mathematical objection. No general claim about convexity of the signed approximants is made.
