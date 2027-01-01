# The exact minimum orthogonal-support chord ratio of a planar convex body

Blake Stone — January 1, 2027

## Abstract

In 1960 Victor Klee posed the problem of determining the greatest lower bound of the ratio \(D_{\pi/2}(K)/D_0(K)\), where \(D_0\) denotes ordinary diameter and \(D_{\pi/2}\) the largest distance between contact points of orthogonal supporting lines. We prove that the ratio is at least \(1/(2a_*)\), where \(a_*\) is the unique positive solution of \(a_*=\cos a_*\). This is approximately \(0.6765120518997657\). A concrete planar convex body attains the bound and is unique up to similarity. The proof first symmetrizes along a diameter. A short support-function identity represents half the diameter as a weighted integral of the quarter-turn chord vectors. Pointwise maximization over a disk truncated by the body's vertical radius gives the scalar transcendental inequality and identifies the exact optimizer. The same argument proves uniqueness in the original nonsymmetric class.

## 1. Problem and statement

For a compact convex body \(K\subset\mathbb R^2\) with nonempty interior, its support function and exposed face are
\[
h_K(u)=\max_{x\in K}u\cdot x,\qquad F_K(u)=\{x\in K:u\cdot x=h_K(u)\}\quad (u\in S^1).
\]
Write
\[
D=\operatorname{diam}K,\qquad
M=\max\{|p-q|:u,v\in S^1,\ u\cdot v=0,\ p\in F_K(u),\ q\in F_K(v)\}.
\tag{1}
\]
The maximum exists, by compactness and the closed graph of the support-face map. The quantity \(M\) is positive for a body with interior. No smoothness or strict convexity is assumed.

In V. Klee, *Unsolved Problems in Intuitive Geometry*, October 1960, problem K19, printed p.52, reproduced with B. Grünbaum's later comments [here](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=56), the question asks for the greatest lower bound of \(D_{\pi/2}/D_0\). The convention is that \(D_0\) is ordinary diameter and \(D_{\pi/2}\) is the longest chord joining two rays of support enclosing angle \(\pi/2\). In this angle the support directions are perpendicular, and arbitrary contact points on those supporting lines qualify, exactly as in (1): two perpendicular supporting lines intersect at a vertex of their containing wedge, and the rays toward the body contain the contact sets. Conversely any such rays furnish perpendicular supporting lines. This agrees with the modern right-angle isoptic chord definition. Klee credits J. W. Green's papers of 1951 and 1952 for earlier inequalities and states the exact extremal question as unresolved. The associated modern isoptic chord literature also studies inequalities involving minimum width; our denominator is instead the maximum diameter.

**Theorem 1.** Let \(a_*\in(0,1)\) be the unique root of \(a_*=\cos a_*\). Every planar convex body satisfies
\[
\boxed{\quad \frac{M}{D}\ \ge\ \frac1{2a_*}\quad}.
\tag{2}
\]
Equality holds if and only if \(K\) is similar to the body described below. To normalize this extremizer by \(M=1\), put
\[
\tau=\frac12\arcsin a_*=\frac\pi4-\frac{a_*}2,\qquad b_*=\sqrt{1-a_*^2}=\cos(2\tau).
\tag{3}
\]
Its boundary has both coordinate reflection symmetries; its first-quadrant boundary, parametrized by outward normal angle \(\theta\in[0,\pi/2]\), starts at \((a_*,0)\) and is
\[
p_*(\theta)=
(a_*,0)+\int_0^\theta r_*(s)(-\sin s,\cos s)\,ds,\qquad
r_*(s)=2\sin s\,1_{(\tau,\ \pi/2-\tau)}(s).
\tag{4}
\]
In particular the upper endpoint is \((0,b_*)\). The intervals of zero radius of curvature in this normal-angle parametrization describe corners (fixed support points), not straight boundary segments. The body is strictly convex, though it has corners at the four axis points. It has \(D=2a_*\).

The root in (2) is characterized without numerical approximations: \(a\mapsto a-\cos a\) increases strictly on \([0,1]\), from a negative to a positive value. The result determines the exact extremal constant and its equality class.

## 2. A diameter-preserving symmetrization

Choose endpoints of a diameter of \(K\), translate their midpoint to the origin, and rotate so that the endpoints are \((-a,0),(a,0)\), \(2a=D\). These are indeed the unique support points with respective outward normals \(-e_1,e_1\): any point on the same extreme vertical line other than the endpoint would be at distance greater than \(D\) from the other endpoint. The extreme lines support \(K\), since a point with horizontal coordinate outside \([-a,a]\) would also be too far from one of the endpoints.

Let \(\mathcal R\) be the group of four coordinate sign reflections, and form the Minkowski average
\[
L=\frac14\sum_{R\in\mathcal R}RK.
\tag{5}
\]
Then \(L\) is invariant under both coordinate reflections and contains \((\pm a,0)\). Its diameter is exactly \(D\): it is at least \(D\) from these two points, and at most \(D\) from the triangle inequality applied to differences of points in the Minkowski average. Moreover its maximum orthogonal-support chord is no greater than that of \(K\).

For the last assertion, an exposed face of a Minkowski sum is the sum of the corresponding exposed faces. Indeed, the support value of the sum is the sum of its support values, so a representation of a point attaining the sum value must attain the support value in each summand. Thus for perpendicular normals \(u,v\), any \(p\in F_L(u),q\in F_L(v)\) can be written as averages of \(p_R\in F_{RK}(u),q_R\in F_{RK}(v)\). Each \(|p_R-q_R|\le M(K)\), because each reflection preserves perpendicularity and distances. It follows that \(|p-q|\le M(K)\). Hence, for proving the lower bound, we may suppose the body has both reflection symmetries, has the same horizontal diameter \(2a\), and its maximum right-angle chord is at most one, after scaling the original body by \(1/M(K)\). We work with this normalization throughout.

For clarity, the vertical radius of the symmetric body will be denoted by \(b=h_L(e_2)\). Its top support face contains \((0,b)\) by convexity and reflection in the vertical axis. The rightmost support point \((a,0)\) and this top support point give an admissible perpendicular-support chord. Consequently
\[
a^2+b^2\le1.
\tag{6}
\]

## 3. The support integral identity

Write \(u(\theta)=(\cos\theta,\sin\theta)\), \(t(\theta)=u'(\theta)=(-\sin\theta,\cos\theta)\). For the symmetric body write \(h(\theta)=h_L(u(\theta))\). The function \(h\) is Lipschitz and differentiable almost everywhere, and at every differentiability point the exposed face is the singleton
\[
p(\theta)=(x(\theta),y(\theta))=h(\theta)u(\theta)+h'(\theta)t(\theta).
\tag{7}
\]
The formula follows by taking the normal component of the support point and differentiating the support function's maximum in the angular direction; at a differentiability point every maximizer has tangent component \(h'(\theta)\). In particular a point in the first open quadrant of normal angles has both coordinates nonnegative, since reflecting a negative coordinate would strictly improve its scalar product with the normal. These points also have \(y(\theta)\le b\).

For \(0<\theta<\pi/4\), put \(\psi=\pi/2-\theta\), and define for almost every \(\theta\)
\[
A(\theta)=x(\theta)+x(\psi),\qquad
B(\theta)=y(\psi)-y(\theta).
\tag{8}
\]
By the reflection in the vertical axis, \(p(\theta+\pi/2)=(-x(\psi),y(\psi))\), so the vector \((A,-B)\) is exactly \(p(\theta)-p(\theta+\pi/2)\). Its length is at most one, since these normals are perpendicular. We also have \(0\le B\le b\). Indeed, for two normal angles \(0<\theta<\psi<\pi/2\), the support inequalities imply
\[
(x(\psi)-x(\theta))+\tan\theta\,(y(\psi)-y(\theta))\le0,\qquad
(x(\psi)-x(\theta))+\tan\psi\,(y(\psi)-y(\theta))\ge0.
\]
Subtracting shows \(y(\psi)\ge y(\theta)\). Thus the ordinary monotonicity of the upper boundary holds even for nonsmooth bodies, with no regularity assumption.

Here is the key identity:
\[
\boxed{\quad
a=\int_0^{\pi/4}\!\big[A(\theta)\sin(2\theta)+B(\theta)\cos(2\theta)\big]\,d\theta .
\quad}
\tag{9}
\]
To verify it, substitute \(\psi=\pi/2-\theta\) into the reflected terms. The right side becomes
\[
\int_0^{\pi/2}\![x(\theta)\sin(2\theta)-y(\theta)\cos(2\theta)]\,d\theta.
\]
By (7) its integrand is \(h(\theta)\sin\theta-h'(\theta)\cos\theta\). This is \(-\frac d{d\theta}(h(\theta)\cos\theta)\) almost everywhere. Absolute continuity of the Lipschitz support function gives the integral \(h(0)=a\), proving (9). The argument deliberately uses only the almost-everywhere support points, so flat edges or corners cause no additional endpoint or atomic terms.

## 4. Sharp one-variable estimate

In the normalized symmetric body, \((A,B)\) lies in the closed unit disk, with \(0\le B\le b\le\sqrt{1-a^2}\) by (6). Since \(a>0\), we have \(a\le1\). Put
\[
\widehat b=\sqrt{1-a^2},\qquad
\tau_a=\tfrac12\arcsin a \in(0,\pi/4].
\]
For \(0\le\theta\le\pi/4\), the linear objective \(A\sin(2\theta)+B\cos(2\theta)\) is maximized on the disk truncated by \(B\le\widehat b\) as follows. For \(0<\theta<\tau_a\), the unconstrained unit maximizer \((\sin(2\theta),\cos(2\theta))\) has second component above \(\widehat b\). The unique maximizing vector on the truncated disk is then \((a,\widehat b)\). One may see this by maximizing \(\sqrt{1-B^2}\sin(2\theta)+B\cos(2\theta)\), whose derivative is positive until \(B=\cos(2\theta)\). For \(\tau_a<\theta<\pi/4\), the unit maximizer itself lies in the truncated disk and is unique by Cauchy–Schwarz. At the joining angle the two formulas agree. Endpoint values, where uniqueness may not be needed, have zero measure.

Apply these pointwise bounds to (9). They give
\[
\begin{aligned}
a
&\le\int_0^{\tau_a}\![a\sin(2\theta)+\widehat b\cos(2\theta)]\,d\theta
+\int_{\tau_a}^{\pi/4}1\,d\theta\\
&=\frac a2+\frac\pi4-\tau_a.
\end{aligned}
\tag{10}
\]
For the equality in the last line, use \(\sin(2\tau_a)=a\), \(\cos(2\tau_a)=\widehat b\). Rearranging gives
\[
a\le \frac\pi2-2\tau_a=\arccos a.
\]
Equivalently \(a\le a_*\), using strict monotonicity of \(a-\arccos a\). The case \(a=1\) is already excluded by (10). Since \(2a=D\) in this normalization (the symmetrization did not change \(D\)), this proves (2) for the original body.

If \(a=a_*\), there is equality in (10), so the unique maximizing vector must occur almost everywhere:
\[
(A,B)=
\begin{cases}
(a_*,b_*),&0<\theta<\tau,\\
(\sin(2\theta),\cos(2\theta)),&\tau<\theta<\pi/4.
\end{cases}
\tag{11}
\]
The vector has unit length throughout. In particular \(b=b_*\), because the positive-length first interval attains second component \(b_*\) almost everywhere under the constraint \(B\le b\le b_*\). This pins both axis points and the full quarter-turn chord vector almost everywhere in the first angular sector.

## 5. Construction of the optimizer

For complete geometric verification define the bounded nonnegative radius function \(r(\theta)\) by (4) on \([0,\pi/2]\), extend to \([\pi/2,\pi]\) by \(r(\pi-\theta)=r(\theta)\), and then by \(\pi\)-periodicity to the full circle. Its first Fourier moment is zero because \(t(\theta+\pi)=-t(\theta)\).

Let \(p\) be the closed absolutely continuous curve obtained by integrating \(p'=r\,t\) and choosing \(p(0)=(a_*,0)\). We have
\[
\int_0^{\pi/2} r(s)\sin s\,ds
=\int_\tau^{\pi/2-\tau}2\sin^2s\,ds=\frac\pi2-2\tau=a_*,
\qquad
\int_0^{\pi/2} r(s)\cos s\,ds=\cos(2\tau)=b_*.
\]
Thus \(p(\pi/2)=(0,b_*)\), and the symmetry of \(r\) makes the reflections of this first-quadrant arc exactly the other portions of the curve. These arcs bound a convex body with nonempty interior: more explicitly, for any base angle \(\theta\) and \(\phi\in[\theta,\theta+\pi]\),
\[
\big(p(\phi)-p(\theta)\big)\cdot u(\theta)
=\int_{\theta}^\phi r(s)\sin(\theta-s)\,ds\le0.
\]
For \(\phi\in[\theta+\pi,\theta+2\pi]\) the same inequality follows by using the closed curve and integrating backwards from \(\theta+2\pi\), since \(\sin(\theta-s)\ge0\) on that last half-turn. All the points are therefore supported by the specified normal at the indicated point. Take the convex hull of the curve; it has the stated support function, and its supporting point for each angle is unique: equality of the displayed projection integrals requires all moving parts of the intervening arc to vanish (the integrand has strict sign in the open half-turn), hence the other curve point coincides with \(p(\theta)\). Its nonempty interior follows, for example, from the four noncollinear axial points with \(a_*,b_*>0\). A unique supporting point for every normal means the body is strictly convex.

For this body, the functions in (8) are continuous. They start at \(A(0)=a_*\), \(B(0)=b_*\). For \(0<\theta<\tau\), both \(p(\theta)\) and \(p(\pi/2-\theta)\) are constant, so \((A,B)=(a_*,b_*)\). On \(\tau<\theta<\pi/4\), writing \(\psi=\pi/2-\theta\), differentiate:
\[
\begin{aligned}
A'&=-r(\theta)\sin\theta+r(\psi)\cos\theta
=-2\sin^2\theta+2\cos^2\theta=2\cos(2\theta),\\
B'&=-r(\psi)\sin\theta-r(\theta)\cos\theta
=-4\sin\theta\cos\theta=-2\sin(2\theta).
\end{aligned}
\]
Since the formulas join at \(\sin(2\tau)=a_*,\,\cos(2\tau)=b_*\), they give exactly (11). Consequently the chord for every perpendicular pair of supporting normals has length one: for the first angular sector this is (11), and any quarter-turn pair is equivalent to one of these by coordinate reflections and possibly swapping endpoints. At the ends of the sectors this follows from continuity. There is only one support point for each normal, as just verified. Thus \(M=1\).

The diameter is at least \(2a_*\) because the two horizontal axis points lie in the body. The proven universal inequality gives the reverse bound \(D\le2a_* M=2a_*\); hence the constructed body attains (2). No unverified assumption that the horizontal chord is the longest is required in this construction.

![The exact extremizer with its diameter and three unit-length chords between orthogonal supporting lines.](dottie-extremizer.png){width=62%}

## 6. Uniqueness, including nonsymmetric bodies

First suppose a symmetric normalized body attains (2). Then (11) determines, almost everywhere, its quarter-turn support chord vector
\[
d_K(\theta)=p_K(\theta)-p_K(\theta+\pi/2)
\tag{12}
\]
in the first angular sector. The relation extends to almost all angles by the two reflections and swapping endpoints, precisely as in the construction. It is therefore the same as the chord function of the explicit body from Section 5, and has unit norm almost everywhere.

We recall an elementary support-function injectivity observation. For any two planar convex bodies, if their quarter-turn chord functions (12) agree almost everywhere, the bodies differ by translation. Let \(h_1,h_2\) be their periodic Lipschitz support functions, \(p_i=h_i u+h_i't\) almost everywhere, and \(w=p_1-p_2\). Chord equality says \(w(\theta+\pi/2)=w(\theta)\) almost everywhere. Distributional differentiation of the support-point function gives
\[
p_i'=t(\theta)\,(h_i''+h_i)
\tag{13}
\]
on the angular circle. The distribution \(h_i''+h_i\) is the finite curvature measure of the convex body (one may also keep it as a distribution in this argument). The formula follows directly by the distributional product rule from \(u'=t,t'=-u\). Thus \(w'\) is parallel to \(t(\theta)\) in the exact distributional sense that \(u(\theta)\cdot w'=0\). Since \(w'\) is quarter-turn periodic, shifting this identity by \(\pi/2\) and using \(u(\theta+\pi/2)=t(\theta)\) gives \(t(\theta)\cdot w'=0\). The two unit vectors form an orthonormal basis at every angle, so the vector distribution \(w'\) is zero. Hence \(w\) is a constant vector \(z\) almost everywhere. Taking the dot product with \(u(\theta)\) gives \(h_1-h_2=z\cdot u\) almost everywhere, then everywhere by continuity. This is exactly translation by \(z\).

This proves that the symmetric extremizer is uniquely the constructed body for the chosen normalization and axes.

Finally let any normalized body \(K\) attain (2), and choose its diameter and its symmetric average \(L\) as in Section 2. The average has the same diameter \(2a_*\) and maximum orthogonal chord at most one. The universal lower bound forces \(M(L)\ge1\) and therefore equality, so its quarter-turn chord function is that of the constructed body and has unit length almost everywhere.

For almost every angle, the support functions of all four reflected summands are differentiable at both normals under discussion. At such angles, the quarter-turn chord vector of \(L\) is the arithmetic average of the corresponding chord vectors of the four reflected bodies. These four vectors all have length at most one. Since their average has norm one, strict convexity of the unit disk implies that all four vectors equal that average. In particular the original \(K\) has the exact same quarter-turn chord function as \(L\) almost everywhere. Apply the injectivity observation from (13): \(K\) is a translate of \(L\). With the original centering the axial diameter points already fix this translation. Undoing the scaling and rotation proves the full similarity characterization in Theorem 1, with no smoothness assumption.

## 7. Scope and references

* V. Klee, *Unsolved Problems in Intuitive Geometry* (October 1960), Problem K19, printed p.52, [reproduction with B. Grünbaum's comments](https://sites.math.washington.edu/~reu/papers/2010/mark/Unsolved_Problems_In_Intuitive_Geometry.pdf#page=56). The problem asks for the exact greatest lower bound \(D_{\pi/2}/D_0\).
* J. W. Green, *A note on the chords of a convex curve*, Portugaliae Mathematica 10 (1951), 121–123; *On the chords of a convex curve, II*, Portugaliae Mathematica 11 (1952), 51–55, [zbMATH 0046.16001](https://zbmath.org/3071557), [EuDML record](https://eudml.org/doc/114697). The earlier angular chord inequalities and original historical antecedent are credited. The original scans could not be retrieved from the historical archive during this comparison; the problem statement and historical attribution are verified from Klee's later original problem collection and Santaló's paper.
* L. A. Santaló, *Sobre las cuerdas de una curva convexa*, Rev. Un. Mat. Argentina 17 (1955), 217–222, [original full text](https://inmabb.criba.edu.ar/revuma/pdf/v17/p217-222.pdf). The directly checked Theorems I–III bound chords using minimum curvature radius, mean chord versus perimeter/area/minimum width, and related three-dimensional inequalities, respectively. Its introduction credits Green's preceding diameter and width inequalities. These are distinct from the exact maximum-chord/diameter optimization.
* J. Jerónimo-Castro and C. Yee-Romero, *Maximal isoptic chords of convex curves*, Amer. Math. Monthly 123 (2016), 817–820; *An inequality for the length of isoptic chords of convex bodies*, Aequationes Mathematicae 93 (2019), 619–628, [DOI 10.1007/s00010-018-0611-2](https://doi.org/10.1007/s00010-018-0611-2). The latter proves a sharp maximum isoptic chord length bound \(w\cos(\alpha/2)\) using the minimum width \(w\), not the ordinary diameter; we credit this related sharp result and distinguish the different normalization and extremizer here.

* J. Jerónimo-Castro, F. G. Jimenez-Lopez, and A. R. Jiménez-Sánchez, *On convex bodies with isoptic chords of constant length*, Aequationes Mathematicae 94 (2020), 1189–1199, [DOI 10.1007/s00010-020-00716-3](https://doi.org/10.1007/s00010-020-00716-3). The work studies differentiable strictly convex bodies with constant-length isoptic chords and gives disk characterizations under additional symmetry/width/isoptic assumptions, distinct from the diameter-quotient optimization here allowing corners.

The exact result here is for the planar right-angle quotient with ordinary diameter, including all planar convex bodies and the full equality classification. It does not assert an optimal diameter-normalized bound for arbitrary support angles.

## 8. Reproducible illustration and audit

The companion plotting script evaluates the explicit arc (4) on its moving interval, equivalently 
\[
p_*(\theta)=\big(\pi/4-\theta+\tfrac12\sin 2\theta,\ \sin^2\theta-\sin^2\tau\big),\qquad \tau\le\theta\le\pi/2-\tau,
\]
reflects it in the coordinate axes, and displays the ordinary diameter and three unit orthogonal-support chords. This is an illustration of the exact theorem, not numerical evidence required by its proof.

Three independent cold reconstructions checked the diameter-preserving Minkowski average for arbitrary exposed faces, the absolutely continuous support integral, the strict pointwise disk-cap optimizer, the closed convex extremizer, and the distributional injectivity and strict-norm averaging that imply uniqueness. The Klee source and Santaló primary full text were checked directly; Green's precise bibliographic record was independently confirmed, though the original scans were not accessible. Current exact and related-isoptic searches, repository and public-register checks did not disclose a matching diameter-normalized sharp result. The claim is the stated theorem answering Klee's exact question, not a claim to priority of all underlying angular-chord inequalities.
