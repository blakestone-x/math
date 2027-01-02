# Planar weighted midsurface rigidity: an affirmative answer to Soltan's Problem 8.2

January 2, 2027. A local affine-flow proof for arbitrary convex and concave graphs, with no a priori smoothness assumption.

## 1. Primary statement

In V. Soltan, *Characteristic properties of ellipsoids and convex quadrics*, Aequationes Math. 93 (2019), 371–413, [DOI 10.1007/s00010-018-0620-1](https://doi.org/10.1007/s00010-018-0620-1), [author full text](https://www.researchgate.net/publication/329744219_Characteristic_properties_of_ellipsoids_and_convex_quadrics_Aequationes_Math_93_2019_no_2_371-413), Problem 8.2, Section 8, the following question is posed (following the author's 2014 chapter, reference [105]). Let \(f,g\) be respectively convex and concave real-valued functions on a closed interval \([a,b]\), with \(f<g\) everywhere. Suppose that for every directed line making angle at most some fixed positive \(\epsilon\) with the vertical axis, there are a line \(H\) and a scalar \(\lambda\in(0,1)\), depending on the direction, such that the point dividing every segment from the graph of \(f\) to the graph of \(g\) on a translate of that direction in the specified ratio lies on \(H\). Are the two graphs subsets of one convex quadric curve?

The survey explicitly states just before the problem that its Theorem 8.6, concerning line-free convex solids with planar weighted chord loci in an open family of directions, has the planar case still unsettled. The classical midpoint case \(\lambda=1/2\) has substantial prior history (Brunn, Gruber, Soltan); the issue here is that the parameter is allowed to vary arbitrarily by direction. We solve the literal local graph problem. We do not assert novelty for the classical fixed-midpoint characterizations.

Soltan's convex quadric curves include ellipses, parabolas, branches of hyperbolas, lines, pairs of parallel lines, and pairs of closed nonparallel rays forming the boundary of a convex wedge (the survey's Definition 1.1 and Corollary 2.1). All these degeneracies are taken into account.

**Theorem.** Under the exact hypotheses above, the two graphs are contained in one convex quadric curve. More precisely, either both functions are affine on the whole interval, or their graphs are contained in one nondegenerate conic, in a single convex branch if it is a hyperbola. In the latter case, the division parameter for every sufficiently near-vertical direction necessarily equals \(1/2\). This conclusion requires no differentiability or endpoint continuity hypothesis.

If the interval contains only one point, its two graph points are contained in a line, so assume \(a<b\).

## 2. Vertical normalization and exact affine maps

Write \(\Gamma_f,\Gamma_g\) for the two graphs. The vertical direction is included in the hypotheses. Its division points have first coordinate \(x\), so the line containing them is not vertical. Thus for constants \(0<\lambda_0<1\) and affine function \(h_0(x)\),
\[
(1-\lambda_0)f(x)+\lambda_0g(x)=h_0(x)\qquad(a\le x\le b).
\]
Subtract \(h_0(x)\) from both vertical graph coordinates. This is an invertible affine shear, preserving convexity and concavity, and preserving the hypothesis for an open neighborhood of the vertical direction (the projective map on the directions is continuous and invertible and fixes vertical). Relabel the transformed functions \(f,g\). We have
\[
g(x)=-\kappa f(x),\qquad f(x)<0,\qquad \kappa=\frac{1-\lambda_0}{\lambda_0}>0. \tag{1}
\]

Parameterize the nearby upward directions by \(\ell_s=(s,1)\), \(s\) in some open interval about zero. For each lower graph point \(u=(x,f(x))\) in a compact subinterval of \((a,b)\), and all sufficiently small \(|s|\), a unique nearby upper graph point \(v=(y,g(y))\) on the line in direction \(\ell_s\) exists and satisfies
\[
v=u+\tau\ell_s,\qquad y=x+s\tau,\qquad
\tau=g(y)-f(x). \tag{2}
\]
To verify existence and local uniqueness uniformly on the subinterval, choose a larger compact subinterval of \((a,b)\). Convex and concave functions are Lipschitz on such compact interior intervals. The equation \(y=x+s(g(y)-f(x))\) is then a contraction on a sufficiently small fixed neighborhood of \(x\) for all small \(|s|\), and its right side stays in that neighborhood by boundedness. This proves the assertion and continuous dependence on \(s\) and \(x\). The resulting \(\tau\) is positive by (1).

Suppose first that \(f\) is not affine on \((a,b)\). Choose three points \(x_i\in(a,b)\) where \(f\) is differentiable and the lower graph points are noncollinear. This is possible because differentiability holds almost everywhere for a convex function and its graph is continuous in the interior: otherwise collinearity on the dense differentiability set would force the graph to be a line. The same points are differentiability points of \(g\) by (1).

For small \(|s|\), the line \(H_s\) promised by the hypothesis has equation \(\eta_s\cdot z=h_s\) with \(\eta_s\ne0\). Necessarily \(\eta_s\cdot\ell_s\ne0\). In fact, otherwise every eligible lower point \(u\) satisfies \(\eta_s\cdot u=h_s\), since its division point differs from \(u\) by a multiple of \(\ell_s\). The three fixed noncollinear eligible points give a contradiction. Writing the hypothesis as
\(\eta_s\cdot(u+\lambda_s\tau\ell_s)=h_s\) therefore forces
\[
\tau=A_s x+B_s f(x)+C_s. \tag{3}
\]
The constants are uniquely determined by the values of \(\tau\) at the three noncollinear sample points. In particular every choice of the line and ratio giving the hypothesis induces the same coefficients. Define on the whole plane the affine map
\[
T_s(x,z)=(x,z)+(A_sx+B_sz+C_s)\ell_s. \tag{4}
\]
It maps each eligible lower point to its actual upper point. Its linear displacement is in the direction \(\ell_s\), it fixes the line \(H_s\) pointwise, and it has eigenvalue
\[
1+A_s s+B_s=1-\frac1{\lambda_s}=-\frac{1-\lambda_s}{\lambda_s}<0
\]
in the direction \(\ell_s\). In particular \(T_s\) is invertible. These facts also follow directly from the expression \(\tau=(h_s-\eta_s\cdot u)/(\lambda_s\eta_s\cdot\ell_s)\). At zero, by (1) and uniqueness of the coefficients,
\[
A_0=C_0=0,\qquad B_0=-(1+\kappa),\qquad
T_0(x,z)=(x,-\kappa z). \tag{5}
\]

No differentiability of \(\lambda_s\) or \(H_s\) has been assumed. Nevertheless the three coefficient functions in (3) are differentiable at zero. Indeed for each differentiability sample \(x_i\), (2) gives \(y(s)\to x_i\) and
\[
\frac{y(s)-x_i}{s}=\tau(s,x_i)\longrightarrow g(x_i)-f(x_i).
\]
Differentiability of \(g\) at \(x_i\) then gives differentiability of \(\tau(s,x_i)=g(y(s))-f(x_i)\) at zero. The fixed invertible sample matrix with rows \((x_i,f(x_i),1)\) transfers differentiability to \(A_s,B_s,C_s\).

Set \(G_s=T_0^{-1}\circ T_s\). This is an affine local self-equivalence of the lower graph: it sends each eligible lower point to another lower graph point, because \(T_0\) sends the entire lower graph to the upper one by (1). It is differentiable at zero, and \(G_0\) is the identity. Its affine infinitesimal field is
\[
X(x,z)=\left(B_0 z,\ c x+d z+v_0\right)=(b_0 z,c x+d z+v_0),
\qquad b_0=-(1+\kappa)\ne0, \tag{6}
\]
where \(c,d,v_0\) are real constants. To see the horizontal component explicitly, differentiate the first coordinate \(x+s(A_sx+B_sz+C_s)\) at zero and use (5). The vertical component is affine since all coefficients are differentiable. In particular the horizontal translation and the horizontal coefficient of \(x\) are zero.

## 3. Analyticity from the induced tangent field

At every interior point where \(f\) is differentiable, the curve \(s\mapsto G_s(x,f(x))\) lies in the lower graph for all small \(|s|\). Its derivative at zero is tangent, so (6) gives
\[
b_0 f(x) f'(x)=c x+d f(x)+v_0 \qquad\text{for almost every }x\in(a,b). \tag{7}
\]
Since \(f<0\), the right side after dividing by \(b_0f(x)\) is a continuous function of \(x\) in the interior. Convex \(f\) is locally absolutely continuous, so (7) implies \(f\) is \(C^1\) and satisfies this differential equation everywhere in \((a,b)\): integrate the continuous right-hand side on any compact interior interval and use the fundamental theorem of calculus. The equation has analytic right-hand side in \((x,f)\) wherever \(f\ne0\). The elementary analytic-ODE theorem therefore shows that \(f\) is real analytic throughout \((a,b)\), and so is \(g\) by (1). No second derivative was used to infer this regularity.

For later use the same fixed three samples now give coefficient functions analytic in \(s\) near zero: the implicit equation in (2) for each \(x_i\) has derivative 1 in \(y\) at \(s=0\) and analytic coefficients, so the analytic implicit function theorem applies; (3) is a fixed linear solve. Hence \(G_s\) is an analytic path of invertible affine maps near zero.

Let \(\mathcal T\) be the real vector space of all affine vector fields tangent to the lower graph on \((a,b)\). It is finite-dimensional (a subspace of the six-dimensional affine vector fields), and contains the nonzero field (6). Tangency of any affine field on a nonempty open subinterval implies tangency throughout \((a,b)\), since its tangency equation, obtained by evaluating \(Y^z(x,f(x))-f'(x)Y^x(x,f(x))\), is analytic.

We split according to whether \(\dim\mathcal T\) is at least two or equals one.

## 4. Two tangent fields imply a parabola, shared by both graphs

Assume \(\dim\mathcal T\ge2\). Since the lower graph is analytic and nonaffine in the interior, choose a point where \(f''\ne0\). Evaluation of \(\mathcal T\) at this point takes values in the one-dimensional tangent line. Hence some nonzero affine field in \(\mathcal T\) vanishes at this point.

Translate the point to the origin and choose affine tangent coordinates so that the lower graph is locally \(z=F(x)\), \(F(0)=F'(0)=0\), \(F''(0)\ne0\). The field now has a nonzero linear matrix
\(\begin{pmatrix}a&b\\c&d\end{pmatrix}\). Its tangency condition is
\[
c x+dF(x)=(a x+bF(x))F'(x).
\]
Comparison of the linear and quadratic Taylor coefficients gives \(c=0\), \(d=2a\). If \(a=0\), this equation becomes \(bF F'=0\) locally; the nonzero quadratic term of \(F\) forces \(b=0\), a contradiction. Thus \(a\ne0\). The invertible linear shear \(x'=x-(b/a)z\) diagonalizes the field, resulting in \(\dot x'=a x'\), \(\dot z=2a z\). The lower curve remains an analytic local graph \(z=\widetilde F(x')\) with nonzero quadratic term, and tangency gives \(x'\widetilde F'=2\widetilde F\). It follows that \(\widetilde F\) is a nonzero multiple of \(x'^2\) (on the two sides the constants coincide by the second derivative at zero, or by analyticity). Thus the original graph lies locally on a nondegenerate affine parabola \(P_f\). The polynomial equation of \(P_f\) holds on the entire connected interior graph by analytic continuation.

The upper graph lies on the affine parabola \(P_g=T_0P_f\). We next show these parabolas actually coincide, rather than merely being affinely equivalent. Each \(T_s\) maps an open lower arc into the upper graph, so \(T_sP_f=P_g\) as full irreducible conics. For a direct algebraic verification, parameterize \(P_f\) as \(p+u t+w t^2\), with \(u,w\) independent. The quadratic polynomial defining \(P_g\), composed with \(T_s(p+ut+wt^2)\), vanishes on an interval of \(t\), hence identically. Thus \(T_sP_f\subset P_g\). An invertible affine image of a nondegenerate parabola is a nondegenerate parabola, and two such conics sharing an arc coincide by the elementary polynomial divisibility/uniqueness of a conic through five noncollinear-in-triples points. Equivalently, in canonical coordinates of \(P_g\), the first coordinate of the mapped parameterization has degree at most two and its square must also have degree at most two, so it is affine in \(t\) with nonzero slope; this gives surjectivity onto \(P_g\).

The displacement in (4) is parallel to \(\ell_s\) for all plane points. Hence the linear projection \(n_s\cdot(x,z)=x-sz\), \(n_s=(1,-s)\), has the same image set on \(P_f\) and \(P_g\) for each small \(s\). Parameterize each parabola as \(p_i+u_i t+w_i t^2\). On an open interval of small \(s\), both \(n_s\cdot w_i\) are nonzero, since each is a nonzero linear function of \(s\) or nonzero constant (the vector \(w_i\ne0\)). On that interval the projected image of each parabola is a half-line with a unique finite endpoint
\[
h_i(s)=n_s\cdot p_i-\frac{(n_s\cdot u_i)^2}{4(n_s\cdot w_i)}.
\]
Equality of the projected image sets gives \(h_f=h_g\), and the extremum is unique on each parabola. Its point \((x_i(s),z_i(s))\) satisfies
\[
x_i(s)-s z_i(s)=h_i(s),\qquad z_i(s)=-h_i'(s).
\]
The latter follows by differentiating the extremal value at its unique parameter \(t_i(s)\); the derivative in \(t\) vanishes there. Thus the two parabolas have identical extremal points for an interval of \(s\). Distinct directions yield distinct points because the smooth parabola has a unique tangent at each point, and the extremizing projection normal must annihilate its tangent. The parabolas share infinitely many points, hence are the same irreducible conic by the polynomial argument above (or conic uniqueness). Both interior graphs therefore lie on one parabola, which is a convex quadric curve.

## 5. One-dimensional tangent algebra: exact affine flow and rank-one condition

Now assume \(\dim\mathcal T=1\). Then \(\mathcal T=\mathbb RX\) where \(X\) is (6).

The path of affine transformations \(G_s\) lies locally in the group generated by this field; here is a precise local argument not assuming that a group of germs is closed or embedded. Work on a fixed compact interior subinterval with nonempty interior. For small \(|s|\), \(G_s\) maps an open lower arc into the lower graph, and does so invertibly onto an open lower arc (the horizontal derivative along the graph is close to one, since \(G_s\to I\) and \(f'\) is bounded on the interval). Its affine logarithmic derivative \(Y_s=(dG_s/ds)\circ G_s^{-1}\) is an affine vector field. By differentiating \(G_s\) at fixed input points, it is tangent to the graph on that open image arc. By the analyticity observation following (7), it lies in \(\mathcal T\). Thus \(Y_s=\theta(s)X\) with continuous \(\theta\), and \(\theta(0)=1\) from the definition of \(X\). The finite-dimensional affine matrix differential equation \(dG_s/ds=Y_s\circ G_s\), \(G_0=I\), has solution
\[
G_s=\exp(t(s)X),\qquad t(s)=\int_0^s\theta(\rho)\,d\rho .
\]
This equality can be read in homogeneous three-by-three affine coordinates. In particular \(t'(0)=1\), so its image contains an open interval about zero. For all \(t\) in that interval the affine map
\[
T_0\circ \exp(tX) \tag{8}
\]
has rank-one linear displacement from the identity and a fixed affine line, by (4).

Write the affine field \(X\) from (6) as
\[
X(x,z)=M\binom{x}{z}+\binom0{v_0},
\qquad M=\begin{pmatrix}0&b_0\\c&d\end{pmatrix}.
\]
Let \(E_t=\exp(tM)\). The linear part of (8) is \(\operatorname{diag}(1,-\kappa)E_t\). Since its displacement from identity has rank one, its determinant after subtracting identity vanishes:
\[
(E_t)_{11}-\kappa(E_t)_{22}=1-\kappa e^{dt}. \tag{9}
\]
Indeed \(\det E_t=e^{dt}\), and for a two-by-two matrix \(A\), \(\det(A-I)=\det A-\operatorname{tr}A+1\).

Differentiating (9) twice at zero, and using \((M^2)_{11}=b_0c\), \((M^2)_{22}=b_0c+d^2\), gives
\[
(1-\kappa)b_0c=0. \tag{10}
\]
If \(c\ne0\), this implies \(\kappa=1\), and differentiating (9) three times gives
\[
-b_0cd-d^3=-d^3,\qquad\text{hence }d=0,
\]
because \((M^3)_{11}=b_0cd\), \((M^3)_{22}=2b_0cd+d^3\).

It remains to treat \(c=0\). Then \(v_0\ne0\), for otherwise (7) and \(f<0\) imply \(f'=d/b_0\), contrary to nonaffinity. The affine map (8) must not only have singular displacement linear part but also a fixed point, hence its translation vector must belong to the image of that displacement matrix. If \(d\ne0\), put \(Q=e^{dt}\). Direct exponentiation and integration of the constant translation give
\[
E_t=\begin{pmatrix}1&b_0(Q-1)/d\\0&Q\end{pmatrix},\qquad
z_t=\binom{b_0 v_0(Q-1-dt)/d^2}{v_0(Q-1)/d}.
\]
The affine map (8) has linear part \(T_0 E_t\) and translation \(T_0 z_t\). Its displacement matrix has first column zero and second column
\(\bigl(b_0(Q-1)/d,-\kappa Q-1\bigr)^T\). Its translation vector must be proportional to that column. Taking the two-by-two determinant, cancelling the nonzero factors \(b_0,v_0,d^{-2}\), gives the identity
\[
(Q-1-dt)(\kappa Q+1)=\kappa(Q-1)^2 \tag{11}
\]
for all \(t\) near zero. Comparison of the quadratic term (with \(z=dt\)) gives \((\kappa+1)/2=\kappa\), so \(\kappa=1\). Then (11) reduces to
\[
2(e^z-1)=z(e^z+1).
\]
The cubic Taylor coefficients differ, so it cannot hold on any interval of \(z\), contradicting \(d\ne0\). Thus \(d=0\). In that case
\[
E_t=\begin{pmatrix}1&b_0t\\0&1\end{pmatrix},\quad
z_t=\binom{b_0v_0t^2/2}{v_0t}.
\]
The same displacement-column proportionality gives \((\kappa+1)/2=\kappa\), hence \(\kappa=1\).

We have proved in all nonaffine one-dimensional-algebra cases that
\[
\kappa=1,\qquad d=0. \tag{12}
\]

## 6. The resulting conic and its convex branch

By (7),(12), \(g=-f\) and
\[
b_0 f f'=cx+v_0,\qquad b_0=-2<0.
\]
Integration (or direct differentiation) yields
\[
b_0 f(x)^2=cx^2+2v_0x+C \tag{13}
\]
for a real constant \(C\). Thus both interior graphs satisfy the same nondegenerate conic equation, symmetric under \(z\mapsto-z\).

We verify nondegeneracy and the convex branch explicitly.

If \(c=0\), then \(v_0\ne0\) as above and the equation is a nondegenerate sideways parabola, already a convex quadric curve. If \(c>0\), completing the square in the conic gives
\[
c(x+v_0/c)^2+(-b_0)z^2=D
\]
with \(D>0\) because \(f\ne0\). This is an ellipse. If \(c<0\), put \(a_1=-c>0,a_2=-b_0>0\); the conic equation is
\[
a_2 z^2-a_1(x+v_0/c)^2=D. \tag{14}
\]
If \(D>0\) then the positive graph \(g=\sqrt{(D+a_1(x+v_0/c)^2)/a_2}\) is strictly convex, contradicting its concavity. If \(D=0\), the negative graph \(f\) is affine on each side of \(x+v_0/c=0\); since it never vanishes and the interval is connected, it is affine throughout, excluded. Hence \(D<0\). Both graphs lie on the same \(x\)-directed hyperbola branch, because (14) and \(f<0<g\) imply \(|x+v_0/c|>\sqrt{-D/a_1}\), and the connected interval cannot change the sign of \(x+v_0/c\). Each such branch is a convex quadric curve.

This completes the interior nonaffine case, together with Section 4.

## 7. Endpoints, affine case, and uniqueness of the weight

### 7.1 Endpoints without continuity assumptions

Convexity and concavity on a closed interval do not by themselves guarantee endpoint continuity, so we explicitly check it is not needed to extend the conic inclusion. The vertical normalization (1) holds at the endpoints and the sign inequalities still hold there.

For the lower endpoint \(u=(a,f(a))\), choose \(s>0\) sufficiently small. The equation
\[
y=a+s(g(y)-f(a))
\]
has a solution with \(a<y<b\). To justify this even if the endpoint is discontinuous, first note the finite one-sided limit \(g(a+)\) exists, since concavity gives a lower chord bound from its finite endpoint values and an upper bound near \(a\) from any fixed interior secant slopes. The same holds for \(f(a+)\) by convexity. By (1) and signs, \(g(a+)\ge0\) and \(f(a)<0\). Thus the continuous interior function \(y-a-s(g(y)-f(a))\) is strictly negative as \(y\downarrow a\), and is positive at a fixed nearby interior \(y>a\) once \(s\) is small enough. The intermediate value theorem gives the claim. The corresponding segment has the stipulated direction, so the same affine map \(T_s\) in (4), determined by the three interior samples, sends \(u\) to this interior upper point by the exact hypothesis and formula (3). The determinant/line formulas apply equally to such endpoint chords.

In both nonaffine cases the interior graphs lie on one irreducible conic \(P\), and \(T_s P=P\) for all small \(s\), by the same fact used in Section 4: an invertible affine map taking an open conic arc into that conic preserves the full conic. Therefore the lower endpoint \(u=T_s^{-1}(y,g(y))\) belongs to \(P\). At the other endpoint use \(s<0\) and the identical argument with \(y\uparrow b\). The vertical map \(T_0\) also preserves \(P\), since it maps an interior lower arc to an upper arc on the same conic. Thus the upper endpoints belong to \(P\) as well.

For a hyperbola the interior case in Section 6 shows the branch is selected by the sign of \(x+v_0/c\); the endpoints retain that sign by their position at the ends of the interval and the conic equation together with \(f<0\). There is no other branch at the same endpoint \(x\) with the opposite sign. The complete graphs lie on one convex quadric curve as claimed.

### 7.2 The affine interior case

If the lower graph is affine on the open interval, so is the upper graph by (1). Let their respective full lines be \(L_f,L_g\); they are distinct because \(f<g\). For small \(|s|\), every point in a fixed interior subinterval of the lower graph has a nearby upper chord as in (2). Its line \(H_s\) cannot be parallel to the chord direction, since otherwise it would contain the corresponding lower arc, forcing \(L_f\) to be parallel to \(\ell_s\), which is impossible for a finite-slope line and sufficiently near-vertical direction. Thus the exact hypothesis again yields an invertible affine map of the form (4), now without requiring unique coefficients from three samples: construct the map from the given \(H_s,\lambda_s\) and its transverse intersection with each line. It sends an interval of \(L_f\) into \(L_g\), hence \(T_sL_f=L_g\).

The endpoint chord argument of Section 7.1 now gives \(u\in T_s^{-1}L_g=L_f\) at \(x=a\) and \(x=b\). The vertical normalization transfers this to the upper endpoints. Hence both functions are affine on the whole closed interval, and both graphs lie in the boundary of the intersection of the two halfplanes above \(L_f\) and below \(L_g\). This is a nondegenerate convex wedge if the lines intersect, or a slab if parallel; its boundary is a convex quadric curve in Soltan's definition. The entire graph segments lie on the appropriate boundary rays or lines because \(f<g\) throughout.

### 7.3 The division parameter in the nonaffine case

For any sufficiently small \(|s|\), there is an open nonaffine lower conic arc whose chord intersects the upper graph along the direction \(\ell_s\). These are two distinct points of the same nondegenerate conic. Write the conic equation in affine coordinates as \(Q(z)=z^TAz+b^Tz+c=0\) with symmetric \(A\). For this direction \(\ell_s^TA\ell_s\ne0\): otherwise \(Q(u+t\ell_s)\) has degree at most one, so two distinct roots would make the full line lie in the irreducible conic, impossible. The sum-of-roots formula gives the midpoint locus line
\[
2\ell_s^TA z+b^T\ell_s=0,
\]
which is transverse to \(\ell_s\). Reflection fixing this line and acting by factor \(-1\) along the direction sends one of the two roots to the other. It is an affine map. On an open noncollinear lower arc it agrees with the affine map \(T_s\) specified by the hypothesis, and two affine maps agreeing on three noncollinear points are identical. The eigenvalue of \(T_s\) along \(\ell_s\) is \(-\frac{1-\lambda_s}{\lambda_s}\), whereas that of the reflection is \(-1\); therefore \(\lambda_s=1/2\). This proves the stronger local weight conclusion without any continuity assumption on the originally given weights.

Undoing the initial affine shear preserves convex quadric curves and completes the theorem.

## 8. Context and limitations

The proof directly addresses Problem 8.2 of the source survey. The new mechanism is to turn each weighted chord line into an actual affine equivalence of graph pieces, recover analyticity from its first derivative even for initially nonsmooth convex data, and then constrain the affine tangent-flow algebra. The conic endpoint extension handles arbitrary finite convex/concave functions on the closed interval, not just smooth arc parameterizations.

The source relates its planar weighted graph problem to the remaining planar case of Theorem 8.6. We do not need that global reduction here and do not assert a separate unrestricted theorem for arbitrary line-free planar solids without spelling out its local-to-global conditions. Nor do we claim the classical midpoint case or the higher-dimensional statement as new.

Primary references:

- V. Soltan, *Characteristic properties of ellipsoids and convex quadrics*, Aequationes Math. 93 (2019), 371–413, [DOI](https://doi.org/10.1007/s00010-018-0620-1), Problem 8.2 and Theorem 8.6.
- V. Soltan, *Characterizations of convex quadrics in terms of plane quadric sections, midsurfaces, and shadow-boundaries*, in B. Toni (ed.), New Frontiers in Multidisciplinary Research in STEAM-H (2014), 79–110, [DOI](https://doi.org/10.1007/978-3-319-07755-0_4), cited by the survey as the original antecedent [105].
- V. Soltan, *Convex solids with hyperplanar midsurfaces for restricted families of chords*, Bul. Acad. Ştiinţe Repub. Mold. Mat. 2011, no. 2, 23–40, [publication record](https://www.math.md/en/publications/basm/issues/y2011-n2/10908/), the fixed midpoint and related prior theorems explicitly credited.
