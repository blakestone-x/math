# Conic-cluster sets of smooth positively curved planar bodies: nonempty, but not necessarily finite

## 1. Literal Problem P2

Feldman, *Elementary equivalence of convex bodies in affine and projective languages*, arXiv:2607.25064v2 (18 August 2026), https://arxiv.org/html/2607.25064v2, defines the following projectively covariant set in Definition 9.36. For a compact strictly convex planar body C, its conic-cluster set \(S_0(C)\) is the set of extreme points p such that **every open boundary arc containing p contains six distinct extreme points lying on a common conic**. Theorem 9.39 proves that for real-analytic positively curved nonconic boundaries this set is finite and nonempty. His literal Problem P2, in §12, asks whether the finiteness and nonemptiness extend to \(C^\infty\) or merely \(C^5\) positively curved nonconic bodies.

We answer both parts precisely.

**Theorem A.** Let C be a compact convex planar body whose boundary is a \(C^5\) regular closed curve with everywhere strictly positive Euclidean curvature. Then \(S_0(C)\) is nonempty. More strongly, every local maximum or minimum of equiaffine curvature (including non-strict extrema) belongs to \(S_0(C)\).

**Theorem B.** There exist \(C^\infty\) everywhere positively curved strictly convex planar bodies which are not conics, but whose conic-cluster sets contain a nonempty open boundary arc. In particular finiteness does not extend from real-analytic to \(C^\infty\) or \(C^5\) boundaries.

Thus the literal P2 conclusion is only half true: nonemptiness survives all the stated regularity classes, but finiteness fails even for smooth nonconics. This is independent of our earlier projective categoricity extension to all \(C^2\) positive-curvature bodies, which bypasses the conic-cluster gauge altogether. We make no claim that every smooth conic-cluster set is finite unless additional hypotheses are imposed.

The geometric ancestry is classical affine differential geometry, including the Mukhopadhyaya sextactic-point results for plane ovals and the osculating-conic characterization by affine-curvature extrema, explicitly discussed in the source §9.5. A sextactic point concerns high-order contact with an osculating conic; the present statement uses the stronger/different literal six-**distinct**-point nearby-cluster definition. The proof does not assume that sextactic contact alone yields these six distinct nearby intersections. Instead we use a determinant sign derived from affine curvature and an interpolation of ordered six-tuples. No analyticity or finite order of curvature extremum is needed.

## 2. A Wronskian identity in graph coordinates

Work near any boundary point in an oriented affine graph chart \((x,f(x))\) with \(f\in C^5\) and \(f''>0\). Such charts exist by positive curvature, after choosing the tangent and normal axes with appropriate orientation, and the x-coordinate is strictly monotone on a small arc. Write
\[
 a=f'',\quad b=f''',\quad c=f^{(4)},\quad d=f^{(5)}.
\]
The equiaffine arc length is defined by \(ds/dx=a^{1/3}\). With \(\gamma(s)\) the reparametrized curve, \(\det(\gamma_s,\gamma_{ss})=1\) and \(\gamma_{sss}=-\mu\gamma_s\); here \(\mu\) is equiaffine curvature. We give the elementary formula to verify its exact normalization.

Writing \(\gamma(x)=(x,f(x))\), one has
\[
 \gamma_s=a^{-1/3}(1,f'),\qquad
 \gamma_{ss}=-\frac{b}{3a^{5/3}}(1,f')+a^{1/3}(0,1).
\]
The determinant is 1. Differentiating this determinant identity gives
\(\det(\gamma_s,\gamma_{sss})=0\), so the latter derivative is a scalar multiple of \(\gamma_s\). The first component of \(\gamma_{sss}\), obtained by differentiating \(-b/(3a^{5/3})\) with respect to s, is \(-c/(3a^2)+5b^2/(9a^3)\). Therefore
\[
 \mu=\frac{3ac-5b^2}{9a^{8/3}},\qquad
 \frac{d\mu}{dx}
 =\frac{9a^2 d-45abc+40b^3}{27a^{11/3}} .
 \tag{1}
\]
In particular \(\mu\) is \(C^1\) on the arc. The global equiaffine curvature is a continuous differentiable function in affine arclength around the smooth closed positively oriented oval, and (1) gives its local expression. Changing the orientation of the local graph parameter only interchanges the direction of increase and decrease; the existence of a local extremum and of both derivative signs in a neighborhood is unchanged.

Now consider the six functions on the graph that result from restricting the monomial basis of polynomials of degree at most two:
\[
 G_1=1,\quad G_2=x,\quad G_3=x^2,\quad
 G_4=f,\quad G_5=xf,\quad G_6=f^2 .
\]
Let W be their Wronskian, with rows of successive derivative orders \(0,1,\ldots,5\), in this order. We claim the exact identity
\[
 W(x)=108\,a^{14/3}\,\mu'_x(x).
 \tag{2}
\]
To calculate it at a particular x, translate the abscissa to zero and subtract the tangent affine function from f, so \(x=0,f(0)=f'(0)=0\) in the adjusted coordinates. These operations change the six polynomial basis functions by triangular constant linear operations of determinant one: translating x changes \(x,x^2,xf\) by lower monomials, and subtracting an affine function from f changes \(f,xf,f^2\) by earlier monomials, with diagonal entries one. They therefore do not change the determinant W, and they do not change the derivatives a,b,c,d from order two onward.

At this normalized point the first three columns \(1,x,x^2\) contribute determinant 2 in their first three rows and vanish in all higher rows. The remaining three columns in rows 3,4,5 form the matrix
\[
 \begin{pmatrix}
 b&3a&0\\
 c&4b&6a^2\\
 d&5c&20ab
 \end{pmatrix}.
\]
Thus
\[
 W=2(80ab^3-90a^2bc+18a^3d)
  =4a(40b^3-45abc+9a^2d).
\]
Equation (1) proves (2), since \(a>0\). In particular the sign of W is exactly the sign of the affine-curvature derivative in this graph chart.

## 3. Opposite Wronskian signs force six distinct co-conic points

Let \(J\) be an open interval in a positively curved graph chart. For any ordered tuple \(\bar t=(t_1,\ldots,t_6)\) with
\[
 t_1<t_2<\cdots<t_6,\qquad t_i\in J,
\]
write
\[
 D(\bar t)=\det\bigl(G_j(t_i)\bigr)_{1\le i,j\le6}.
 \tag{3}
\]
This is a continuous function of the tuple. Its vanishing is exactly the existence of a nonzero polynomial of degree at most two vanishing at all six graph points. In a strictly convex planar oval no three distinct boundary points are collinear. Hence any such nonzero quadratic must be a nondegenerate conic. Indeed a reducible quadratic is a union of at most two projective lines over the real field and so can contain at most four of the six points; a non-split singular real quadratic has at most one real projective point; degree at most one also cannot contain six. This uses no assumption about the conic being close to an osculating conic.

If \(W(t_0)\ne0\), there are strictly ordered six-tuples arbitrarily near \(t_0\) on which (3) has the same sign as \(W(t_0)\). To see this without an analytic-intersection theorem, choose \(t_i=t_0+(i-1)h\) for sufficiently small \(h>0\), so all six lie in J. Use row operations of determinant one replacing row k (indexed from 0) by its kth forward difference from the first k+1 original rows:
\[
 \Delta_h^k G_j(t_0)=\sum_{\ell=0}^k(-1)^{k-\ell}{k\choose\ell}
                                     G_j(t_0+\ell h).
\]
Divide those rows by the respective positive powers \(h^k\). Because all six functions are \(C^5\), the resulting entries converge as \(h\downarrow0\) to the successive derivatives \(G_j^{(k)}(t_0)\). This follows, for instance, by iterating the fundamental theorem of calculus for a forward difference. Hence
\[
 h^{-15}D(t_0,t_0+h,\ldots,t_0+5h)\longrightarrow W(t_0),
 \tag{4}
\]
since \(0+1+\cdots+5=15\), with no regularity beyond \(C^5\).

Now suppose J contains two points where the Wronskian has opposite signs. Choose two six-tuples in J with opposite signs of D by (4). The set of all strictly increasing ordered six-tuples in J is convex: straight interpolation preserves every strict inequality and stays in the interval. Thus the intermediate value theorem applied to (3) along the straight interpolation gives a six-tuple of distinct points of J with \(D=0\). As just proved, those six distinct boundary points lie on a genuine nondegenerate conic. In particular, by (2), opposite signs of the affine-curvature derivative in an arc are sufficient to produce a co-conic sextuple entirely in that arc.

## 4. Every local affine-curvature extremum belongs to the cluster

Let p be a local maximum of \(\mu\) on the oval; the case of a minimum is the same with signs reversed. Consider any open boundary arc A containing p, and choose a smaller graph-chart arc around p within A on which \(\mu(p)\) is a maximum. Write p's graph coordinate as zero and its small coordinate interval as \((-r,r)\).

There are two possibilities.

1. There is a nonempty open subinterval of this graph arc on which \(\mu\) is constant. Then the corresponding boundary curve contains an open nondegenerate conic arc, as we verify below. It already contains six distinct boundary points on that conic, within A.

2. There is no such constant subinterval. Then there is at least one point \(x_-<0\) and one point \(x_+>0\) in the small chart interval at which \(\mu(x_\pm)<\mu(0)\). Otherwise the fact that zero is a local maximum would force \(\mu\equiv\mu(0)\) on one of the two one-sided open intervals, contradicting the present alternative. By the ordinary mean-value theorem, \(\mu'_x>0\) at some point of \((x_-,0)\) and \(\mu'_x<0\) at some point of \((0,x_+)\). By §§2–3 there are six distinct co-conic points in the chart arc and thus within A.

To justify the first alternative, use the local equiaffine arc-length parametrization above. If \(\mu=\mu_0\) is constant there, the curve satisfies
\[
 \gamma_{sss}=-\mu_0\gamma_s,\qquad
 \det(\gamma_s,\gamma_{ss})=1 .
\]
Solving the constant-coefficient ordinary differential equation, for \(\mu_0>0\) the curve is an affine image of a circular arc, for \(\mu_0=0\) an affine image of a parabolic arc, and for \(\mu_0<0\) an affine image of a hyperbolic arc. The determinant identity forces the two defining direction vectors of these solutions to be linearly independent, so the conics are nondegenerate. This is exactly the familiar constant equiaffine-curvature characterization of conics, used also in Feldman's Lemma 9.37.

Both alternatives produce the six distinct co-conic boundary points in every arc containing p. They are all extreme by strict convexity (positive curvature excludes boundary line segments). Hence \(p\in S_0(C)\) by the literal source definition. The argument treated a local maximum without needing it to be strict or to have finite order, and an arbitrary sufficiently small subarc of the given arc, so it proves the stated local-extrema assertion. A global maximum exists because equiaffine curvature is continuous around the compact closed oval. This proves nonemptiness of \(S_0(C)\) for all the stated \(C^5\) bodies.

This proof is not just a deduction from the existence of sextactic points: it produces six distinct points on a common conic in every arbitrarily small neighborhood, via the Wronskian sign interpolation, even if the curvature extremum is flat to infinite order.

## 5. Finiteness fails for \(C^\infty\) nonconic ovals

Let \(\eta(\theta)\) be a nonzero smooth nonnegative \(2\pi\)-periodic function supported in a proper open angular interval, chosen to vanish identically on some nonempty open interval. For sufficiently small \(\epsilon>0\) the support function
\[
 h(\theta)=1+\epsilon\eta(\theta)
\]
satisfies
\[
 h(\theta)+h''(\theta)>0\quad\text{for all }\theta,
\]
because \(\eta+\eta''\) is bounded and the unperturbed expression equals 1. It therefore defines a strictly convex \(C^\infty\) planar body with positive curvature, by the standard supporting-point parametrization
\[
 x(\theta)=h(\theta)u(\theta)+h'(\theta)u'(\theta),\qquad
 x'(\theta)=(h+h'')u'(\theta),
 \qquad u(\theta)=(\cos\theta,\sin\theta).
\]
For completeness, the positivity of \(h+h''\) means the oriented tangent rotates strictly and has positive radial curvature radius as the normal θ increases; equivalently the homogeneous degree-one extension of h to \(\mathbb R^2\) is convex (its tangential Hessian is nonnegative), so h is the support function of the compact body whose smooth parametrization and curvature radius are displayed. This is the usual support characterization of smooth strictly convex curves.

On the open angular interval where \(\eta\) vanishes identically, \(x(\theta)=u(\theta)\), so the boundary contains an open arc of the unit circle. It is not a conic globally: if a conic contained the whole boundary, it would contain any five distinct points on this circle arc, which determine the unit circle uniquely as a nondegenerate conic. The resulting conic would be the unit circle. But at points where \(\eta>0\), the support function differs from 1, so the body is not the closed unit disk. Thus its boundary is nonconic.

Every point in the open circular arc belongs to \(S_0\): every open boundary arc containing such a point contains a smaller open subarc of the circular arc and hence six distinct points on the unit circle. Those points are extreme and lie on a nondegenerate conic. Hence \(S_0\) contains a nonempty open arc and is infinite. This proves the failure of finiteness even in the \(C^\infty\) everywhere positively curved nonconic class.

## 6. Source, prior, scope

The exact primary definition and problem are Feldman Definition 9.36 (v2 HTML lines 924–931), Theorem 9.39 and §12 Problem P2 (lines 1214–1216), arXiv:2607.25064v2. The source proves finite/nonempty in the analytic nonconic case, and explicitly notes that strict finite-order affine-curvature extrema already give nonemptiness by Lemma 9.37. We credit this prior mechanism and remove those restrictions. The source also asks about finiteness for smooth bodies. Its Lemma 9.37 proof relies on the finite even Taylor order of a real-analytic local curvature extremum to get one-sided contact; in contrast the present nonemptiness proof uses Wronskian sign and ordered-tuple interpolation, with no finite-order assumption. The standard affine-curvature formula, constant affine-curvature conic characterization, classical sextactic-point theory (including the historically classical six-sextactic theorem for smooth positively curved ovals) and ordinary support-function calculus are all acknowledged; no claim is made about discovering sextactic points or affine-curvature formulas. The precise output is the literal six-distinct-point conic-*cluster* nonemptiness and the explicit failure of its finiteness at the stated \(C^5\)/\(C^\infty\) regularity. The earlier separate projective categoricity theorem for \(C^2\) positively curved bodies is independent: https://github.com/blakestone-x/math/blob/b9590397278d8359b81788bdb69320bd561e9d92/Geometry/Feldman-ProjectiveCategoricity-AllC2PositiveCurvatureAndDivisibleDomains-RationalOrbitClosure-20270102/proof.md .

Fresh broad WRS 14,045 and AIRR 5,377 records screened at 11:23 UTC, 2 January 2027, yielded no exact theorem; the primary v2 wording and its strict finite-order antecedent were independently reconciled. The research director, discovery lane and prior-art lane independently reconstructed the proof and returned HARD receipts (15,104-byte current source version for the director and discovery, 14,767-byte mathematical baseline for prior). They verified the equiaffine curvature derivative, exact Wronskian determinant, forward differences and ordered-tuple interpolation, the nondegenerate conic conclusion, the exhaustive nonstrict-extremum argument, and the smooth support bump construction. No Lean verification claim.
