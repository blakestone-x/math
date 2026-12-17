# Thin factors for weighted clusters: variable tensions, warped metrics and a local no-wetting criterion

## Abstract

On a compact connected base, allow a positive smooth density and
spatially varying surface tensions forming a metric on finitely
many labels. Under a strict triangle condition, every minimizing
partition becomes and remains a product when the fiber Cheeger
constant divided by its maximum metric dilation is large enough.
The conclusion is uniform on compact positive volume ranges, and
allows independent distortions of the fiber metric at different
base points. For a warped product the reduced problem uses the
warping function raised to the fiber dimension as its density.

In fact it suffices to have a connected tree of interfaces at
which direct contact is strictly cheaper than wetting. The key
extra step beyond the equal-tension comparison [P] is to obtain
genuinely binary patches for **all** members of an auxiliary
penalized family. Applying an unweighted regularity theorem to a
multiplicity-weighted varifold would not justify this. We first
recolor all family members by a common random map, then recolor
them separately at the smaller scale of disagreement.

## 1. Statement

Let \(B\) be a smooth compact connected Riemannian manifold of
positive dimension, possibly with smooth boundary. Use the measure
\(dm=\rho\,dV_B\), \(\rho>0\) smooth up to the
boundary. Take \(r\ge2\) labels with \(C^2\) functions
\(\sigma_{ab}(b)\) on \(B\), forming a metric on the labels at
each point \(b\). Here \(a,b\) as subscripts denote labels, and
the spatial argument will usually be suppressed. Thus the tensions
are symmetric, vanish on the diagonal, are strictly positive off
it, and obey all (weak) triangle inequalities. Set
\(\sigma_0=\min_{B,a\ne b}\sigma_{ab}>0\).

Partitions are labeled, measurable and identified up to null
sets. Perimeters are relative to the interior, with each interface
counted once. For interfaces \(\Sigma_{ab}\) of a finite Caccioppoli
partition \(\mathcal E\) let
\[
 P(\mathcal E)=\sum_{a<b}\int_{\Sigma_{ab}}\rho\,\sigma_{ab}\,dA_B,
 \quad v(\mathcal E)=(m(E_a))_a,\quad
 d(\mathcal E,\mathcal F)=\tfrac12\sum_a m(E_a\triangle F_a).
\]
Here volume and surface measure in unweighted formulas are
Riemannian. Other partitions have infinite cost. Let \(I(x)\)
be the minimum at \(v=x\), and \(K\) a compact subset of
\(\{x_a>0,\ \sum x_a=m(B)\}\).

Our hypothesis is automatic for **strict** triangle inequalities
on all triples of distinct labels. More generally assume:

**Direct-contact condition.** For every base minimizer with
volumes in \(K\), join labels \(a,b\) when a positive-area
portion of their interior interface satisfies
\[
                     \sigma_{ab}<\sigma_{ak}+\sigma_{kb}
                           \quad\text{for every } k\ne a,b .       \tag{D}
\]
This graph is connected. For \(r=2\) the test is empty.

In the strict case, disconnection would give a nontrivial union
of labels with zero interior perimeter, impossible since the
interior of \(B\) is connected. The test in the weak case uses
only the unscaled base; no regularity or classification of its
minimizers is assumed.

Let \(Y\) be another smooth compact connected positive-dimensional
Riemannian manifold, also allowing smooth boundary, with probability
measure \(d\lambda=\tau\,dV_Y\) for a positive \(C^2\) density.
Let \(h\) be its weighted Cheeger constant:
\[
             h=\inf_{0<\lambda(E)\le1/2}
                       \frac{\int_{\partial^*E\cap Y^\circ}\tau\,dA_Y}
                            {\lambda(E)} .
\]
The infimum is over finite-perimeter sets.
Take a smooth orthogonal block metric on \(B\times Y\),
\[
              G=g_B\oplus H_{b,y},\qquad 0<H_{b,y}\le L^2g_Y ,
\]
where the inequality is on vertical tangent vectors and \(L>0\).
Use product volume \(m\otimes\lambda\) and surface density
\(d(m\otimes\lambda)/dV_G\) in this metric, with tensions
\(\sigma_{ab}\) from the base. Equivalently, in the **reference**
metric \(g_B\oplus g_Y\), use the surface measure
\[
 d\mu=\rho\,\tau\,\sigma_{ab}\,dA_{\rm ref}
       \quad\text{on }\Sigma_{ab}
\]
and reference unit conormal \(n=(n_B,n_Y)\). Then the cost is
\[
 P_G(\mathcal E)=\int
           \sqrt{|n_B|_{g_B^{-1}}^2+|n_Y|_{H^{-1}}^2}\,d\mu.       \tag{1}
\]
This identity follows by the hypersurface Jacobian: the ambient
volume ratio cancels, leaving the dual norm of the conormal.

**Product theorem.** There are \(h_*,c>0\) depending only on
\(B,\rho,\sigma,r,K\) such that if \(h/L\ge h_*\), every minimizer
at \(x\in K\) is \(\mathcal F\times Y\) for a base minimizer
at \(x\), and conversely. In fact put
\[
 \nu=\pi_{Y\#}(|n_Y|_{H^{-1}}\mu)=g\lambda+\nu^s,\qquad
 \Phi(t)=\sqrt{1+t^2}-1,\qquad
 \mathcal R=\int_Y\Phi(g)\,d\lambda+\nu^s(Y),
\]
where \(\nu^s\perp\lambda\). Then every finite-cost competitor
at these volumes satisfies
\[
                            P_G\ge I(x)+c\mathcal R .              \tag{2}
\]
There is no lower ellipticity constant or derivative bound on
the family of vertical metrics entering the threshold. The
product volume requirement matters: we are not claiming product
minimizers for arbitrary joint densities.

**Warped consequence.** For a fixed \(Y\) of dimension \(q\),
positive smooth \(f\) on \(B\), and
\(G_\epsilon=g_B+\epsilon^2 f(b)^2g_Y\), take ordinary
Riemannian volume and area, with tensions as above. For all
sufficiently small \(\epsilon>0\) the exact minimum at volumes
\(\epsilon^q |Y|x\) is \(\epsilon^q |Y| I_{f^q}(x)\) and all
minimizers are products. Here the base density for both volumes
and surfaces, and for the test (D), is \(f^q\). Indeed divide
both product measures by \(\epsilon^q|Y|\), take normalized
ordinary fiber volume, and use \(L=\epsilon\max f\).
The positive Cheeger constant on a connected compact smooth
factor follows from the relative BV Poincaré inequality.

## 2. Base support and the penalized families

We will prove the following uniform lower support. For every
reference partition \(\mathcal W\) and \(x\in K\), there is
\(p\in\mathbb R^r\) with \(\sum p_a=0,\ |p|\le C\) such that
for every \(\mathcal F\)
\[
 P(\mathcal F)\ge I(x)+p\cdot(v(\mathcal F)-x)
                             -C d(\mathcal F,\mathcal W)^2.       \tag{3}
\]
We follow [P] but detail the points needed for variable tensions.

### 2.1. Compactness and changes of volume

Bounded cost controls ordinary perimeter by compact positivity.
For lower semicontinuity let \(\xi\) denote the weighted interface
measure on \(B^\circ\). For each label \(a\),
\[
           \left|\sum_j \rho\,\sigma_{aj} D\mathbf1_{E_j}\right|
                                      \le \xi .                   \tag{4}
\]
Indeed the density on an interface \(i,j\) is
\(\rho|\sigma_{ai}-\sigma_{aj}|\). Equality holds there for
\(a=i\). Under convergence in measure the vector measures in
(4) converge distributionally by testing with the smooth
coefficients. Any local weak limit of the \(\xi\)'s dominates
each of the limiting variations, hence dominates their interface
measure by splitting into its finitely many disjoint pairwise
pieces. Exhaustion gives lower semicontinuity. The same reasoning
applies in the product metric for each fixed smooth positive
choice of the data. BV compactness and a bounded-cost trial at
every vector in the closed volume simplex now give existence and
uniform boundedness of \(I\). For the trials sweep a finite cover
by coordinate boxes, disjointified in order, using half boxes at
walls. Partial sweeps have continuous volumes and uniformly
bounded perimeter by the box faces and a single coordinate cut.
Successive differences realize the labels.

Smooth interior flows give exact small volume changes at any
positive-volume partition. A vector annihilating every derivative
\((\int_{E_j}\operatorname{div}(\rho Z)\,dV_B)_j\)
makes the corresponding linear combination of the indicators
distributionally constant, so its coefficients are equal. Pick
\(r-1\) fields giving a basis on the zero-sum space and compose
their flows with independent times. For a weighted mean of
partitions whose vector of mean indicators is close in \(L^1\)
to that partition, the same mean derivative matrix is uniformly
invertible. The second time derivatives of the weighted volume
Jacobians are bounded. Thus a common diffeomorphism makes any
small required change \(a\) of the mean volumes exactly, with
times bounded by \(C|a|\). The inverse function estimates are
uniform on compact families of positive-volume partitions by a
finite choice of fields. Such a common map increases each
perimeter and each squared disagreement by at most the factor
\(1+C|a|\), using smoothness and positivity of the densities,
tensions and Jacobians. Applying the correction to minimizers
in a compact positive neighborhood of \(K\), and using the
global bound elsewhere, gives
\[
                     I(v)\ge I(x)-C|v-x|,\qquad x\in K .          \tag{5}
\]
Indeed the bounded-perimeter family in that closed neighborhood
is compact after closing in measure, with all volumes still
positive. The same argument gives continuity there.

For later use, if \(\psi_s\) is the flow of an interior field
\(Z\), then
\[
   \limsup_{s\to0}\frac{d(\psi_s\mathcal E,\mathcal E)}{|s|}
                           \le\int |Z|\,d\xi/\sigma_0 .           \tag{6}
\]
For a smooth function integrate its directional derivative along
the flow and use the weighted Jacobian bound \(1+O(|s|)\).
Pass first at fixed \(s\) to strict BV approximations of each
indicator, using weak convergence of variation on the field
support. The half-sum gives (6).

### 2.2. One anchor and very small weights

For \(k\le r\) partitions \(\mathcal E_i\), take weights
\(\lambda_i>0\) summing to one, with \(\lambda_1\) the largest.
Here \(i\) indexes partitions and these weights have no relation
to the fiber measure. Set
\[
 v_i=v(\mathcal E_i),\quad P_i=P(\mathcal E_i),\quad
 d_i=d(\mathcal E_i,\mathcal E_1),\quad
 D=\sum\lambda_i d_i^2,\qquad \bar d=\sum\lambda_i d_i .
\]
We claim that for a uniform finite \(A\)
\[
           \sum\lambda_i P_i+A D\ge I(x)
                 \quad\text{if }x=\sum\lambda_i v_i\in K .        \tag{7}
\]
Otherwise choose violations for \(A\to\infty\); for each, minimize
the left side at its fixed weights and mean, allowing individual
volumes to change. The direct method applies since the list is
finite with positive weights and the penalty is continuous in
measure. Use this minimizing family, still a strict violation.
After extraction \(k\) is fixed and \(x\to x_*\in K\).

Since \(|v_i-x|\le\sqrt r(d_i+\bar d)\), (5) yields
\(A D\le C\bar d\le C\sqrt D\), so \(\bar d\le C/A\).
Isolating the anchor using \(\lambda_1\ge1/r\) gives
\(P_1\le I(x)+C/A\). The anchor converges after extraction to a base
minimizer \(\mathcal E_*\) at \(x_*\) by compactness, (5) and
lower semicontinuity. The mean indicator vector converges to
the same characteristic vector.

We record a uniform comparison for these minimizing families.
Replace the members arbitrarily, with displacement \(e_i\) in
\(d\), and write \(J'\) for the new penalized objective before
repair, \(J\) for the old one. Provided \(\sum\lambda_i e_i\)
is sufficiently small and \(A\) sufficiently large,
\[
                        J'\ge J-C\sum\lambda_i e_i .              \tag{8}
\]
Only \(J'<J\) needs consideration. Then the new objective is
uniformly bounded. The mean indicator vector is still close to
the limiting partition, and the common map restores its volumes
to \(x\) at multiplicative cost \(1+C\sum\lambda_i e_i\).
This proves (8) by minimality.

Replace member \(i>1\) by the anchor. The weighted displacement
is \(\lambda_i d_i\le\bar d\), and its penalty term disappears.
Dividing (8) by \(\lambda_i\) gives
\(P_i+A d_i^2\le P_1+C d_i\). By (5) this yields
\(A d_i^2\le C(d_i+1/A)\), so
\[
               \max_i d_i\le C/A,\qquad
               \max_i|P_i-I(x)|\le C/A .                         \tag{9}
\]
All members converge in measure to \(\mathcal E_*\) and their
weighted interface measures converge weakly in the interior
to its weighted interface measure, by (4) and convergence of
the total costs. In particular none of these estimates loses
a factor from a vanishingly small weight.

## 3. Clearing all other phases on tree patches

Choose a spanning tree for the direct-contact graph of
\(\mathcal E_*\). For each tree edge \(a,b\) select a distinct
interior two-phase reduced-boundary point \(o\) satisfying (D)
and having density one for the ordinary interface measure.
The Caccioppoli partition structure and the positive-area test
permit this choice. At \(o\), the volume of all other labels
in a coordinate ball of radius \(R\) is \(o(R^n)\), where
\(n=\dim B\). Work in disjoint small coordinate neighborhoods.
When there are only two labels this clearing step is empty.

### 3.1. A frozen random retraction

Use the tension values at \(o\) for just the definition of the
following probabilities. Choose \(0<\gamma<1\) close enough
to one that
\[
             \gamma(\sigma_{aj}+\sigma_{jb})>\sigma_{ab}
                             \quad(j\ne a,b).
\]
Put \(q_a=1\) and \(q_j=\min(1,\gamma\sigma_{bj}/\sigma_{ab})\)
for \(j\ne a\), so \(q_b=0\). Recolor label \(j\) to \(a\)
if \(U<q_j\), and to \(b\) otherwise, using one common
uniform \(U\in(0,1)\). Labels \(a,b\) are fixed. At \(o\)
the expected new cost of a pair \(j,k\ne a\) is
\[
       \sigma_{ab}|q_j-q_k|
            \le\gamma|\sigma_{bj}-\sigma_{bk}|
            \le\gamma\sigma_{jk}.
\]
This needs only the weak metric inequality and still gives
strict improvement for distinct labels, even at a triangle
equality. For \(a,j\) with \(j\ne a,b\) the expected cost is
\(\max(0,\sigma_{ab}-\gamma\sigma_{bj})<\gamma\sigma_{aj}\).
There are finitely many pairs and the probabilities are now
fixed constants, **not** spatial functions. By continuity,
in a whole neighborhood the expected cost of every distinct
pair except \(a,b\) is below its old cost by a common positive
amount. The \(a,b\) cost stays exactly unchanged.

### 3.2. First clear to the penalty scale

Use Euclidean coordinate balls \(B_t\) centered at \(o\) for
\(0<t\le R\), with \(R\) small enough for the preceding margin,
uniform metric and density comparisons, and applicability of (8)
for arbitrary changes supported in the ball. Put
\[
 Z_i=\{\text{labels other than }a,b\text{ in member }i\},
 \qquad F_i(t)=|Z_i\cap B_t|_{\rm coord},\qquad
 \overline F(t)=\sum_i\lambda_i F_i(t).
\]
Use ordinary coordinate volume and perimeter within this step,
which are uniformly comparable with their Riemannian versions.
Each \(F_i\) is absolutely continuous. For almost every \(t\)
the trace area of \(Z_i\) on the sphere is \(F_i'(t)\).
Choose radii avoiding all surface atoms and exceptional traces.
By finite-perimeter gluing, recoloring inside \(B_t\) as above
costs in expectation at most
\[
          -c_0\operatorname{Per}(Z_i;B_t)+C F_i'(t)              \tag{10}
\]
in perimeter change. Every interface between \(Z_i\) and its
complement gains at least the stated uniform amount in the
interior, internal \(Z_i\) interfaces cannot increase in
expectation, and the new trace mismatch is confined to the
trace of \(Z_i\).

Apply the **same** recoloring in the same ball to all members.
For every realization of \(U\), no previously agreeing labels
can become different. Thus every penalized distance weakly
decreases. Formula (8) now bounds the weighted perimeter change
below by \(-C\overline F(t)\). Combining with (10) and applying
Euclidean isoperimetry to \(Z_i\cap B_t\) gives
\[
            \sum_i\lambda_i F_i(t)^\alpha
                      \le C(\overline F'(t)+\overline F(t)),
            \qquad \alpha=(n-1)/n.                              \tag{11}
\]
In dimension one \(F^0\) here and below means
\(\mathbf1_{\{F>0\}}\), from at least two endpoints of any bounded set of positive length and finite perimeter. The ball
cut contributes at most a further \(F_i'(t)\) to the perimeter.
Since \(F_i(t)\le C R^n\), choosing \(R\) small absorbs the
last term on the right. All constants so far can be fixed
before reducing \(R\).

By (9) the disagreement between any two members is at most
\(C/A\), so \(|F_i(t)-\overline F(t)|\le C_1/A\). Wherever
\(\overline F(t)>2C_1/A\), each \(F_i\ge\overline F/2\).
Thus (11) gives
\((\overline F^{1/n})'\ge c_1>0\) a.e. there. If
\(\overline F(R/2)>2C_1/A\), monotonicity and integration
give \(\overline F(R)^{1/n}\ge c_1 R/2\). But we may first
choose \(R\) so that the limiting third-phase volume is less
than \((c_1R/4)^n\), then take the sequence sufficiently far
for convergence at that fixed radius. This is a contradiction.
It follows that
\[
                         F_i(R/2)\le 3C_1/A\quad\text{for all }i.
                                                                    \tag{12}
\]

### 3.3. Now clear exactly

Repeat the same ball comparison on one member at a time for
\(t<R/2\). Its displacement \(e\) is at most \(C F_i(t)\),
now \(O(A^{-1})\) by (12). For \(i>1\) the increase of the
penalty is at most \(A\lambda_i(2d_i e+e^2)\); for the
anchor it is at most \(A(2\bar d e+e^2)\). By (9), (12)
and \(\lambda_1\ge1/r\) both are at most \(C\lambda_i e\).
Formula (8) and (10), divided by \(\lambda_i\), give
\[
                        F_i^\alpha\le C(F_i'+F_i).
\]
Absorb the last term using (12) for large \(A\). If
\(F_i(R/4)>0\), integration to \(R/2\) forces
\(F_i(R/2)^{1/n}\ge cR\), impossible for large \(A\).
Thus on a fixed smaller ball only the two designated labels
remain, for every member and hence also the limit.

This order of operations matters. A direct single-member
comparison on the original fixed ball would have the uncontrolled
term \(A e^2\) after division by the weight. Conversely the
simultaneous comparison by itself need not eliminate all traces
of a label carried by an arbitrarily light member.

## 4. Ordinary Allard patches and simultaneous repair

On each binary ball the weighted measure is \(f\,d\mu_i\),
where \(f=\rho\sigma_{ab}\) is positive smooth to order two
and \(\mu_i\) is the **ordinary** multiplicity-one interface
measure. Thus the unweighted measures converge weakly there.
A smooth interior variation by a field \(Z\) of just member
\(i\) in this ball gives
\[
  \left|\int ( f\operatorname{div}_S Z+\nabla f\cdot Z )\,d\mu_i\right|
                       \le C\int |Z|\,d\mu_i,                    \tag{13}
\]
where \(S\) is the approximate tangent plane. Indeed use
(8) and the penalty bounds of §3.3, now letting flow time
tend to zero at each fixed \(A\), so the quadratic displacement
term divided by time vanishes. Use (6) and (9) for the linear
terms and divide by \(\lambda_i\). Both signs of time apply.
The limit has the same estimate by ordinary volume correction
and minimality. Testing (13) with \(Z/f\) (by \(C^1\) approximation) leaves the ordinary
first variation up to the bounded term
\(\nabla_{S^\perp}\log f\cdot Z\). Thus the **unweighted**
interfaces have uniformly bounded generalized mean curvature.

For \(n\ge2\), apply [A, Theorem 2.1], as follows. A smooth local
isometric embedding can be obtained by extending the metric in
a smaller chart to a closed manifold and applying Nash embedding.
The ambient curvature bound then differs by a bounded term from
the embedding's second fundamental form. Shrink to a small
continuity radius at the chosen density-one point with mass
ratio less than \(1+\delta_0/2\) and radius times the uniform
curvature bound less than \(\delta_0/2\). Use centers on the
approximating supports tending to that point by weak convergence.
Squeezing moving balls by fixed concentric balls gives the
bounds with \(\delta_0\). Density is one a.e. and the centers
are on the supports, as required. The resulting single graphs
have uniform \(C^{1,\alpha'}\) bounds for a fixed
\(0<\alpha'<1\) on smaller balls by [A]. After extraction the
rotations converge, and on smaller patches the graphs converge
in \(C^1\) to the limiting sheet, identified by the weak measure
limit. Hence common manifold coordinates over the limiting
tangent plane work. Each side has constant label by zero
interior perimeter there, with the same assignments by convergence
in measure. For \(n=1\), use instead a smaller interval with
one limiting jump and endpoints off its support. The ordinary
jump counts converge there and are integral, hence eventually
one, with the same two labels in order.

In each of these finitely many disjoint patches choose smooth
coordinates, denoted \((y,z)\), with
\(dm=dy\,dz\): in coordinates of density \(h(y,s)\) use
\(z=\int_0^s h(y,a)\,da\). Shrink to a fixed box in which
all graphs \(u_i\) lie between top and bottom with a common
margin and uniform slope bound. The base of the box can be
taken to be \(Q_{2R_0}=(-2R_0,2R_0)^{n-1}\),
\(0<R_0\le1/2\). In dimension one the box base is a single
point with unit integration weight. With base metric matrix
\(G_B\) in these coordinates the graph integrand is
\[
  F(y,z,p)=\sigma_{ab}(y,z)
                       \sqrt{(-p,1)^T G_B^{-1}(y,z)(-p,1)}.       \tag{14}
\]
This follows from \(\rho\sqrt{\det G_B}=1\).

### 4.1. Difference estimate

Set \(\bar u=\sum\lambda_i u_i,\ w_i=u_i-\bar u\).
The integral of \(|u_i-u_1|\) is precisely the patch
disagreement in weighted volume. Hence
\[
 \int |w_i|\le d_i+\bar d,\qquad
 \sum\lambda_i\left(\int|w_i|\right)^2\le4D .
\]
We show
\[
             \sum\lambda_i\int_{Q_{R_0}}|\nabla w_i|^2\le C D,     \tag{15}
\]
vacuous for \(n=1\). For \(R_0\le l<R\le2R_0\) let
\(\chi\) be a squared smooth cutoff equal to one in \(Q_l\),
supported in \(Q_R\), with \(0\le\chi\le1\) and
\(|\nabla\chi|^2\le C\chi/(R-l)^2\).
Replace all graphs by \(\bar u+(1-\chi)w_i\). This preserves
the weighted **mean** volumes exactly in every column, since
the weighted mean height is unchanged and the labels agree on
their respective sides. All disagreements with the anchor
shrink in the patch. Thus the weighted average perimeter
cannot decrease.

On the bounded original ranges the Hessian of (14) in
\((z,p)\) has lower quadratic bound \(c|\dot p|^2-C|\dot z|^2\).
Indeed strict positivity of the \(p\)-Hessian follows from
the norm formula on \((-p,1)\): a nonzero variation
\((-\dot p,0)\) cannot be radial. Compactness gives uniform
positivity; bounded mixed terms are absorbed. Also \(F_{pp}\)
is bounded above for **all** \(p\), since the norm's argument
has length at least one and the remaining coefficients are
uniformly bounded and elliptic on the box.

With \(Z_i=(u_i,\nabla u_i)\), \(\bar Z=\sum\lambda_i Z_i\)
and \(Z_i^0=(1-\chi)Z_i+\chi\bar Z\), the two segment estimates
at fixed \(y\) give
\[
  \sum_i\lambda_i [F(Z_i^0)-F(Z_i)]
      \le-[\chi+\chi(1-\chi)]
                   \sum_i\lambda_i(c|\nabla w_i|^2-Cw_i^2).
\]
To see this, subtract \(c|p|^2-Cz^2\) from \(F\) with adjusted
constants to make it convex on the bounded range. Use convexity
between \(Z_i,\bar Z\), then Jensen for \(\bar Z\), and
expand the quadratics. The further slope change is
\(-w_i\nabla\chi\). Taylor in the slope, using the global
upper Hessian bound, costs at most
\(-F_p(Z_i^0)\cdot w_i\nabla\chi+Cw_i^2|\nabla\chi|^2\).
In the weighted sum subtract \(F_p(\bar Z)\) from the linear
coefficient by cancellation. The remaining absolute linear
error is bounded by
\[
 C|\nabla\chi|\sum\lambda_i |w_i|(|w_i|+|\nabla w_i|)
       \le \sum\lambda_i\left(\tfrac c2\chi|\nabla w_i|^2+
                                     Cw_i^2/(R-l)^2\right).
\]
Using the perimeter nondecrease gives
\[
 T(l):=\sum\lambda_i\int_{Q_l}|\nabla w_i|^2
                \le \frac{C}{(R-l)^2}\sum\lambda_i\int_{Q_R} w_i^2.
\]
Subdivide \(Q_R\) into equal cubes of side between
\(\kappa(R-l)/2\) and \(\kappa(R-l)\), \(0<\kappa<1\).
Use Poincaré with the average on each cube and bound the
sum of squared absolute integrals by the square of the total
absolute integral. This gives
\[
 T(l)\le C\kappa^2 T(R)+
          C\kappa^{1-n}(R-l)^{-n-1} D.
\]
Choose \(C\kappa^2<2^{-n-2}\) and iterate along
\(2R_0-2^{-j}R_0\), \(j\ge0\). The series converges and
the last weighted gradient term vanishes by bounded slopes.
This proves (15).

### 4.2. Exact individual repair and pressure support

In each tree patch take a smooth bump \(\psi_e\) in the inner
box base, of integral one (the number one for \(n=1\)).
Adding \(a_{ie}\psi_e\) transfers exactly \(a_{ie}\) units
of weighted volume from the upper label to the lower. Use
the inverse oriented tree incidence matrix on the zero-sum
space to choose \(a_i\) from \(x-v_i\). Thus
\[
       \sum\lambda_i a_i=0,\quad
       \sum\lambda_i|a_i|^2\le C D,\quad
       \max_i|a_i|\le C/A .
\]
All changes lie within the height margins by (9). The linear
area derivatives \(L_i\) in these directions integrate
\(F_z\psi_e+F_p\cdot\nabla\psi_e\) on the corresponding patch.
If \(\bar L\) denotes their evaluation on the mean graphs,
the bounded second derivatives and (15) give
\(\sum\lambda_i|L_i-\bar L|^2\le C D\), using also the
squared absolute-integral bound for the heights. Taylor's
inequality now gives
\[
 I(x)\le\sum\lambda_i(P_i+L_i\cdot a_i+C|a_i|^2)
                \le\sum\lambda_iP_i+C' D
\]
by cancellation of \(\bar L\) and Cauchy–Schwarz. The
constant is fixed along the extracted sequence. This
contradicts strict violation as \(A\to\infty\), proving (7).

For an arbitrary reference \(\mathcal W\), the triangle
inequality and \(\lambda_1\ge1/r\) bound \(D\) above by
\(2(1+r)\sum\lambda_i d(\mathcal E_i,\mathcal W)^2\).
Consequently for a fixed sufficiently large \(C\), weighted
averages of \(P+C d(\cdot,\mathcal W)^2\) at mean volume
\(x\in K\) are at least \(I(x)\) for **any** finite family:
minimizing in its weights with the same mean reduces to an
extreme choice with at most \(r\) positive entries. The
\(r\) equations fix the weight sum as well. Infinite costs
can be omitted if the average is finite.

Take the infimum of these averages as a function of arbitrary
mean volume on the closed simplex. It is convex by mixing
families, nonnegative, and bounded above uniformly by the
trial bound and \(d\le m(B)\). At \(x\in K\) a supporting
affine function has a zero-sum slope uniformly bounded by
testing on a fixed small relative ball. The support extends
to the simplex boundary by segments. Testing a single
partition gives (3). No measurable choice of slopes is needed.

## 5. Fiber comparison

Use \(h,L,\sigma_0\) of §1 and put \(H_*=\sigma_0h/L\ge4\).
Consider a finite-cost product-space competitor, write
\(\mathcal E_s\) for its base slice at \(s\in Y\), and
\(f(s)=P(\mathcal E_s)\). Slicing in the reference metric
gives \(\pi_{Y\#}(|n_B|\mu)=f\lambda\), so (1) and the
triangle inequality for vector measures give
\[
             P_G\ge\int\sqrt{f^2+g^2}\,d\lambda+\nu^s(Y).          \tag{16}
\]
All variations on \(Y\) below use density \(\tau\), in
particular \(|D_\lambda w|=\tau |D_Y w|\).

With \(s,t\) independent of law \(\lambda\), put
\[
 p_i(b)=\int_Y\mathbf1_{E_i}(b,t)\,d\lambda(t),\qquad
 w(s)=\mathbb E_t d(\mathcal E_s,\mathcal E_t)
     =\int_B\left(1-\sum_i p_i(b)\mathbf1_{E_i}(b,s)\right)dm(b).
\]
Then
\[
        |D_\lambda w|\le(L/\sigma_0)\nu,\qquad
                  \mathbb E w\le(2/H_*)\nu(Y).                   \tag{17}
\]
Indeed subtract \(1/2\) from each \(p_i(b)\) when differentiating
in the fiber, so coefficients are bounded in modulus by \(1/2\).
The sliced half-sum of fiber variations weighted by \(dm\)
corresponds to the projection of the uncharged reference factor
\(\rho\tau |n_Y|_{g_Y^{-1}}\) on the interfaces. It is dominated
as claimed since
\(|n_Y|_{g_Y^{-1}}\le L|n_Y|_{H^{-1}}\) and every tension is
at least \(\sigma_0\). For the mean use
\(\sum_i p_i(1-p_i)\le\sum_i\min(p_i,1-p_i)\) inside the base
integral and apply the weighted Cheeger inequality on each
fiber, counting interfaces twice.

For a median \(m_0\le2\mathbb Ew\), convexity, Jensen and the
Lipschitz bound of \(\Phi\) give
\[
             \Phi(m_0)\le(4/H_*)\Phi(\nu(Y))
                                  \le(4/H_*)\mathcal R.
\]
Apply weighted coarea and Cheeger to
\((\Phi(w)-\Phi(m_0))_+\), supported on at most half the
fiber probability. The BV chain rule and (17) bound the
resulting charge by
\[
 \mathbb E\Phi(w)\le\frac4{H_*}\mathcal R+
       \frac1{H_*}\left(\int\Phi'(w)g\,d\lambda+\nu^s(Y)\right).
\]
Convexity gives
\(\Phi'(a)z\le\Phi(z)+1-1/\sqrt{1+a^2}\le\Phi(z)+\Phi(a)\).
Averaging through a third slice yields
\(d(\mathcal E_s,\mathcal E_t)\le w(s)+w(t)\). Hence
\[
 \mathbb E_{s,t}\Phi(d(\mathcal E_s,\mathcal E_t))
        \le 4\mathbb E\Phi(w)\le\frac{20}{H_*-1}\mathcal R,       \tag{18}
\]
using \(\Phi(a+b)\le2(\Phi(a)+\Phi(b))\).

Apply (3) with a fixed reference to each slice, writing \(S\)
for the right side. It satisfies \(S\le M\) for a uniform
\(M\ge1\). Since \(f\ge\max(0,S)\),
\(\sqrt{f^2+g^2}\ge S+\Phi(g)/M\): the increment over a
nonnegative first argument is decreasing and at \(M\) the
bound follows by rationalizing. Integrate in (16); the linear
term of \(S\) cancels by the prescribed mean volumes. Then
average the reference over an independent slice. The slope
has already disappeared. Equations (18) and
\(d^2\le(\sqrt{1+m(B)^2}+1)\Phi(d)\) give
\[
 P_G\ge I(x)+
   \left(\frac1M-\frac{20C(\sqrt{1+m(B)^2}+1)}{H_*-1}\right)
                                                        \mathcal R .
\]
Choose \(h/L\) large enough to retain \(1/(2M)\) in parentheses.
Product trials attain \(I(x)\). Conversely \(\mathcal R=0\)
gives zero fiber variation, so for almost every base point
the fiber has just one label by connectedness. The resulting
partition is a product and (1) gives its base perimeter.
This proves (2) and the equality cases.

## Sources and scope

* [P] [Product isoperimetry without regularity assumptions: a Cheeger criterion for any finite number of chambers](https://github.com/blakestone-x/math/blob/d3e1995c15e5fc14d00c55821e6c0dcb93f062c9/Square-Partitions/hutchings-product-isoperimetry-cheeger-3487/theorem.md).
  The finite-family argument, simultaneous graph interpolation
  and fiber median bound are adapted from that equal-tension
  result. Here one must recover binary sheets without invoking
  multiplicity-one regularity for a variable-tension measure.
* [L] G. P. Leonardi, [Infiltrations in immiscible fluids systems](https://doi.org/10.1017/S0308210500000937),
  Proc. Roy. Soc. Edinburgh Sect. A 131 (2001), 425–436.
  The exclusion of third phases at two-phase points under
  strict triangularity has a classical precedent here. Section
  3 proves the version needed for our coupled penalized families,
  including arbitrarily small weights and the localized test (D);
  it does not assume individual members are minimizing clusters.
* [A] G. De Philippis, C. Gasparetto and F. Schulze,
  [A short proof of Allard's and Brakke's regularity theorems](https://arxiv.org/pdf/2306.02490v3#page=3),
  (2.1) and Theorem 2.1.
* For the BV structure, compactness, gluing, slicing and
  chain rules see L. Ambrosio, N. Fusco and D. Pallara,
  [Functions of Bounded Variation and Free Discontinuity Problems](https://academic.oup.com/book/53762)
  (2000), and F. Maggi, [Sets of Finite Perimeter and Geometric Variational Problems](https://www.cambridge.org/core/books/sets-of-finite-perimeter-and-geometric-variational-problems/F8D0DABFFFB0D444C5AD5D37B3E3DBC1)
  (2012). The Riemannian formulations used here are local in
  smooth charts and by exhaustion of the interiors.
* For the scalar homothetic setting compare E. Vernadakis,
  [Isoperimetric Regions in Anisotropically Scaled Product Manifolds](https://arxiv.org/pdf/2512.09490v1#page=12),
  Theorem 4.2, with a smooth-boundary hypothesis on unscaled
  isoperimetric regions.

A December 17, 2026 literature check covered weighted cluster
regularity, immiscible fluids, warped products and thin-factor
isoperimetry. No historical priority, formal verification or
external review is asserted. The result does not cover arbitrary
weak triangle equalities absent (D), disconnected bases, oblique
metrics with horizontal-vertical cross terms, or a uniform range
reaching zero-volume labels.
