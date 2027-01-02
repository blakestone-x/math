# The corrected translated-boundary classification when one solid is an elliptic cone or hyperboloid

## Abstract

Soltan's Problem 8.11 (2024) asks whether two line-free convex solids with hyperplanar boundary intersections under every noncoincident translation must be homothetic convex quadrics. The literal homothety assertion is false: a Lorentz cone and a two-sheeted hyperboloid solid with the same quadratic part provide a counterexample. We prove the exact replacement classification whenever one member is a solid elliptic cone or one sheet's convex side of an elliptic hyperboloid, in every \(n\ge3\) and without any regularity or boundedness assumption on the other solid. The other solid must be a translated cone or hyperboloid solid with the same Lorentz quadratic form, allowing either time orientation and either zero or positive level. All such pairs satisfy the translated hyperplanarity condition. The proof sends translated reference boundaries to null hyperplanes at infinity, while retaining the next quadratic term by affine interpolation of their intersection planes. This identifies every null-plane section of the unknown solid as an elliptic paraboloid and forces its recession cone to be a Lorentz cone. Compatibility of the two opposite null-coordinate families then determines the entire solid by an elementary radius identity. Together with the separate known-ellipsoid and known-paraboloid results, this gives the full corrected classification for every pair in the problem for which at least one member is already known to be a line-free convex quadric.

## 1. Statement, counterexample, and precise source

An \(n\)-dimensional convex solid means closed, convex, and with nonempty interior; **line-free** means it contains no complete affine line. Let \(n\ge3\). In coordinates \(x=(z,t)\in\mathbb R^{n-1}\times\mathbb R\) put
\[
    Q(x)=|z|^2-t^2,\qquad B_Q(x,y)=z\cdot z'-tt',
    \qquad
    P_c^+=\{(z,t):t\ge\sqrt{|z|^2+c}\}\quad(c\ge0),\qquad
    P_c^-=-P_c^+ .
 \tag{1}
\]
For \(c=0\), these are the future and past solid Lorentz cones; for \(c>0\), these are the convex regions bounded by the corresponding sheets of the two-sheeted elliptic hyperboloid. A common invertible affine change gives every solid of either of these line-free canonical quadric types.

**Theorem.** Let \(P\) be one of these Lorentz-type quadric solids (after an arbitrary invertible affine change), and let \(K\) be an arbitrary line-free convex solid in \(\mathbb R^n\). The following are equivalent:
1. For every \(a\in\mathbb R^n\) with \(K\ne a+P\), the intersection \(\partial K\cap(a+\partial P)\) is contained in an affine hyperplane.
2. In common affine coordinates in which \(P=P_{c_0}^{+}\) for \(c_0\ge0\), there exist an ambient translation \(b\), a parameter \(c\ge0\), and a choice of sign such that
\[
                              K=b+P_c^\pm .
 \tag{2}
\]

If both levels are positive, the two solids are homothetic up to translation, with a possibly negative factor; likewise if both levels are zero. If exactly one level is zero they are not homothetic.

**Source.** V. Soltan, *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), 135–171, DOI 10.17398/2605-5686.39.2.135, printed p.158, Problem 8.11, asks whether two line-free convex solids whose boundaries meet in a hyperplane under every noncoincident translation must be homothetic convex quadrics. The actual author text is https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf . Theorem 8.9 there is Goodey's already known answer for two compact convex bodies; Theorem 8.10 gives the single-body known-homothetic-copy theorem from Soltan's 2015 paper. In the latter paper, *Convex hypersurfaces with hyperplanar intersections of their homothetic copies*, J. Convex Analysis 22 (2015), 145–159, actual Proposition 2.3 on printed p.150 subtracts the equations of a quadric and its known homothetic copy to deduce hyperplanarity. We explicitly credit this classical subtraction identity; see https://journalofconvexanalysis.com/articles/jca22008/jca22008.pdf .

As explained in our separate negative-answer note, the literal homothety conclusion fails even with both solids already known to be convex quadrics: take \(P_0^+\) and \(P_1^+\). Their boundaries satisfy \(Q=0\) and \(Q=-1\), and every nonzero translated common boundary point satisfies
\[
                          2 B_Q(a,x)=Q(a)+1,
 \tag{3}
\]
which is a genuine affine hyperplane when \(a\ne0\); at zero translation the boundaries are disjoint. Both solids are line-free, and the cone boundary has rays whereas the hyperboloid boundary is strictly convex, so no nonzero homothety can relate them. This refutes the conjunction in the literal Problem 8.11, not its weaker quadratic-boundary conclusion in isolation. The theorem above gives the exact corrected answer for the entire Lorentz-type known-quadric subclass, not just this counterexample. Our separate arbitrary-other-solid proofs for a known ellipsoid or a known elliptic paraboloid treat the remaining canonical line-free convex quadric subclasses; the full arbitrary-pair corrected quadratic classification remains outside the present claim.

We now prove the theorem directly. The property and line-freeness are invariant under a common invertible affine change; translations become translations by its linear part. Normalize \(P=P_{c_0}^+\) as in (1). If \(K\) already equals some translate of this \(P\), the conclusion is immediate; otherwise assume it is not any translate of \(P\), so the intersection hypothesis applies to every translated reference boundary, including those used below.

## 2. Null-plane scaling limits turn all null sections into paraboloids

A future null vector is \(w=(e,1)\), where \(e\in S^{n-2}\subset\mathbb R^{n-1}\) is a unit spatial vector. It satisfies \(Q(w)=0\). Its Lorentz-orthogonal hyperplane direction is
\[
                  w^{\perp_Q}=\{x:B_Q(w,x)=0\}.
\]
We establish the following exact section statement.

**Lemma 2.** For every future null \(w\) and every affine hyperplane \(H=b+w^{\perp_Q}\) meeting \(\operatorname{int}K\), the section \(K\cap H\) is a solid elliptic paraboloid. Its axis is parallel to \(w\), it opens along either \(w\) or \(-w\), and its transverse quadratic form, up to a positive scalar, is the restriction of \(Q\) to the transverse directions in \(w^{\perp_Q}\). In particular its recession cone is precisely the ray generated by \(w\) or \(-w\).

### 2.1 Approximating all points of the boundary section

For \(R>0\), choose
\[
              p_R=(R e,\sqrt{R^2+c_0})\in\partial P_{c_0}^+ .
\]
Then \(p_R=R w+O(R^{-1})\) as \(R\to\infty\) (exactly \(Rw\) for \(c_0=0\)). The translate \(b-p_R+P_{c_0}^+\) has on its boundary the equation
\[
                     Q(x-b)+2 B_Q(p_R,x-b)=0
 \tag{4}
\]
together with the positive-time condition on \(x-b+p_R\). This follows from expanding \(Q(x-b+p_R)=-c_0=Q(p_R)\). On any fixed bounded ambient set the positive-time condition is automatic for all sufficiently large \(R\): the time coordinate of \(p_R\) tends to \(+\infty\), so a point satisfying the quadratic equation relevant to the reference cone or hyperboloid is on the future branch. The left side of (4), divided by \(2R\), converges uniformly on every bounded set to
\[
                             L(x)=B_Q(w,x-b).
 \tag{5}
\]
Its zero set is exactly \(H\).

For every \(x\in\partial K\cap H\), we claim that for all sufficiently large \(R\) one can choose \(x_R\in\partial K\cap(b-p_R+\partial P_{c_0}^+)\) with \(x_R\to x\). To prove this, choose once an inner point \(p\in H\cap\operatorname{int}K\). The continuous sublinear gauge of \(K-p\),
\[
                    g(v)=\inf\{\lambda>0:v\in\lambda(K-p)\},
\]
is finite and Lipschitz by the inner ball, even if it vanishes in some directions. In a radial direction \(u\) with finite endpoint, \(g(u)>0\), and the boundary point is \(p+u/g(u)\); this radial boundary map is continuous in a neighborhood of that direction. At the direction \(u=(x-p)/|x-p|\) we have \(g(u)=1/|x-p|>0\), since \(x\) is a boundary point and \(p\) is interior. Also \(L(p)=0\) and \(B_Q(w,u)=0\). The linear functional with covector \(B_Q(w,\cdot)\) is nonzero since \(Q\) is nondegenerate and \(w\ne0\). Vary \(u\) to unit directions on either side of this zero set, arbitrarily near \(u\), and join them by a short continuous angular path near \(u\). For sufficiently small variation all those directions still have \(g>0\). Their radial boundary points form a compact curve near \(x\), and the two endpoints have opposite strict signs of \(L\), since \(L(p+v/g(v))=B_Q(w,v)/g(v)\).

By uniform convergence in (5), for sufficiently large \(R\) the left side of (4) has opposite signs at those two endpoints. The intermediate value theorem along the boundary curve gives a point of the intersection satisfying (4); the future-sheet condition holds because the whole curve is bounded. This can be done for arbitrarily small neighborhoods of \(x\) and all sufficiently large \(R\) in each neighborhood. Choosing successively shrinking neighborhoods and increasing thresholds of \(R\) gives the claimed \(x_R\to x\). This argument does not require differentiable boundary or local transverse intersection.

Because \(H\) meets the interior, the relative boundary of \(C=K\cap H\) within \(H\) is \(\partial K\cap H\). This is the standard relative-boundary identity: an ambient boundary point of \(K\) in \(H\) has a support plane whose restriction to \(H\) is nontrivial because \(H\) contains an ambient inner point, and conversely ambient interior points in \(H\) are relative inner points. The section is full-dimensional in \(H\) and line-free. Its boundary affinely spans \(H\). Indeed if its whole boundary were contained in a proper affine subspace, choose an affine hyperplane \(J\) of \(H\) containing that boundary. Each of the two complementary open halfspaces of \(J\) in \(H\) would then lie entirely in the interior of \(C\) or entirely outside \(C\), by connectedness and disjointness from the boundary. The full-dimensional interior of \(C\) contains a point off \(J\), hence contains an entire such halfspace; its closure contains affine lines because \(\dim H=n-1\ge2\). This contradicts line-freeness. Therefore choose \(n\) affinely independent points \(x_1,\ldots,x_n\in\partial K\cap H\).

### 2.2 Retaining the quadratic correction by affine interpolation

For these independent points choose approximations \(x_i(R)\to x_i\) as just proved. For all sufficiently large \(R\) they are affinely independent, since affine independence is an open condition for a finite list. The translated intersection hypothesis says all boundary intersection points for this \(R\) are contained in some hyperplane \(H_R\); the independent approximations span it.

Let \(N\) be the unit Euclidean normal to \(H\), chosen so that
\[
         L(y+\tau N)=\kappa \tau\quad (y\in H),\qquad
              \kappa=|\nabla L|>0 .
\]
Write \(x_i(R)=y_i(R)+\tau_i(R)N\) with \(y_i(R)\in H\). The projected points satisfy \(y_i(R)\to x_i\), and are affinely independent in \(H\) for all large \(R\). Consequently \(H_R\) is the graph of a unique affine height \(\tau=\psi_R(y)\) over \(H\), interpolating the \(n\) heights \(\tau_i(R)\). Indeed its spanning points project affinely independently onto all of \(H\). Applying (4) at the selected points and writing \(p_R=Rw+(p_R-Rw)\) gives
\[
     2R\kappa\,\tau_i(R)
          =-Q(x_i(R)-b)-2B_Q(p_R-Rw,x_i(R)-b)
          \longrightarrow -Q(x_i-b).
\]
(The final linear error tends to zero since the points remain bounded.) Thus the affine functions \(2R\kappa\,\psi_R(y)\) converge coefficientwise to the unique affine function \(\psi(y)\) on \(H\) interpolating the values \(-Q(x_i-b)\): invert a fixed-dimensional moving interpolation matrix, whose limit is nonsingular.

Now let \(x\) be any point of \(\partial K\cap H\), and choose \(x_R\) approximations as above, using the same large-\(R\) indices. They lie in \(H_R\) because that plane contains the complete translated intersection. Writing \(x_R=y_R+\tau_RN\), we have \(\tau_R=\psi_R(y_R)\) and \(y_R\to x\). Applying (4) again and taking the scaled plane-height limit gives
\[
                            Q(x-b)+\psi(x)=0.
 \tag{6}
\]
We have proved this for the entire relative boundary of \(C\), not just almost-everywhere points or a selected arc. The affine interpolation is what keeps the next quadratic term that would otherwise be lost in the plane limit (5).

### 2.3 Identifying the section

In coordinates on \(H\) based at \(b\), write \(x-b=(\rho e+y,\rho)\) with \(y\in e^\perp\subset\mathbb R^{n-1}\). Then \(Q(x-b)=|y|^2\), since the \(\rho^2\) terms cancel. Thus (6) places \(\partial_H C\) in the locus
\[
                       |y|^2+\alpha\cdot y+\gamma\rho+\delta=0,
 \tag{7}
\]
where \(\alpha,\gamma,\delta\) are constants, \(y\in\mathbb R^{n-2}\), \(\rho\in\mathbb R\). We must have \(\gamma\ne0\). Otherwise the zero set of (7) is invariant in the \(\rho\)-direction. Choose a relative interior point of \(C\) whose \(y\) does not satisfy \(|y|^2+\alpha\cdot y+\delta=0\); this is possible because \(C\) has relative interior and the displayed nonzero polynomial has zero set of empty interior in the \(y\)-space (\(n-2\ge1\)). The entire \(\rho\)-line through that point then misses the relative boundary of \(C\). As the line is connected and contains a relative interior point, it lies entirely in that interior (otherwise it meets the boundary by continuity), contradicting line-freeness. This proves \(\gamma\ne0\).

The locus (7) is therefore the graph of a genuine elliptic paraboloid in \(H\), with one strictly definite scalar transverse quadratic part. Its complement in \(H\) consists of two connected open sides (epigraph and hypograph with the graph removed). This graph contains the entire \(\partial_H C\). Each open side must accordingly lie either entirely inside the relative interior of \(C\) or entirely outside \(C\). At least one lies inside, because \(C\) is full-dimensional and the graph has empty interior. Both cannot lie inside, because closedness would then give \(C=H\), violating line-freeness. Thus exactly one does. The solid is the closure of its relative interior, so it is the closure of that one side. Convexity forces the convex side of the graph: the epigraph of a strictly convex quadratic, or the hypograph of a strictly concave one (the other side is visibly nonconvex by taking symmetric horizontal points and their midpoint). This proves Lemma 2, with recession precisely the vertical ray of the resulting paraboloid, parallel to \(w\). \(\square\)

## 3. The recession cone is exactly one Lorentz cone

Let \(C_K=\operatorname{rec}K\). It is closed and pointed because \(K\) is line-free. The recession of any section \(K\cap H\) meeting \(K\) is \(C_K\cap\operatorname{dir}H\): one inclusion is immediate, and the other follows because any recession ray from the section is a ray in \(K\) and hence a recession direction of the entire closed convex set, as noted in Section 2.1 (or by the same limiting convex-combination argument). Applying Lemma 2 to a hyperplane through an inner point for each future null \(w\) gives
\[
                      C_K\cap w^{\perp_Q}
                     =\mathbb R_+ w\ \text{or }\ \mathbb R_+(-w).
 \tag{8}
\]
Because the cone is pointed, not both alternatives can hold at the same \(w\). The two subsets of \(S^{n-2}\) defined by \(w=(e,1)\in C_K\) or \(-w\in C_K\) are disjoint closed sets partitioning that sphere, since membership in \(C_K\) is closed. The sphere is connected for \(n\ge3\), so exactly one sign holds for every \(e\). By convexity and conic homogeneity, \(C_K\) contains the full corresponding future or past Lorentz cone. To see the convex hull assertion explicitly in the future case, for \(|z|\le t,\ t>0\), \((z,t)=t(z/t,1)\) is a convex combination with positive scale of unit spatial directions \((e,1)\), since the spatial unit ball is the convex hull of the unit sphere; the zero case is included. The past case follows by sign.

Assume first that \(C_K\) contains the future cone. If there were a nonzero recession vector in the past cone, its negative in the future cone would contradict pointedness. Any nonzero vector outside both these cones is spacelike: \(Q(z,t)=|z|^2-t^2>0\). For such a vector choose \(e\in S^{n-2}\) with \(e\cdot z=t\), possible since \(|t|<|z|\) and the spatial dimension is at least two (choose a component along \(z\) and an orthogonal component to adjust its unit length). Then \(B_Q((e,1),(z,t))=0\), but the spacelike vector is not a multiple of the null vector \((e,1)\). Its inclusion in \(C_K\) would violate (8). Thus \(C_K\) is exactly the future Lorentz cone. The sign-reversed case gives the past cone. For the classification of \(K\) we may assume the future case by replacing its coordinates by their negatives if necessary; the null-section statement of Lemma 2 and all directions \(w^{\perp_Q}\) are unchanged as a family by that reflection. No use of the original translated hypothesis is needed after this point. We will reverse the sign at the end if necessary.

## 4. The two opposite null families share one quadratic equation

Use light-cone coordinates
\[
           s=t-z_1,\qquad r=t+z_1,\qquad
           y=(z_2,\ldots,z_{n-1})\in\mathbb R^{d},\quad d=n-2\ge1 .
 \tag{9}
\]
Then \(Q=|y|^2-sr\), and the future recession cone just proved is
\[
                      s\ge0,\quad r\ge0,\quad sr\ge|y|^2 .
 \tag{10}
\]
It includes the positive \(s\) and \(r\) coordinate rays separately. Therefore the interiors of the projections of \(K\) onto the \(s\) and \(r\) axes are intervals \(I_s=(s_0,\infty)\), \(I_r=(r_0,\infty)\), with lower endpoints initially allowed to be \(-\infty\). They are nonempty because \(K\) has interior. Each level plane at an interior projected value meets \(\operatorname{int}K\). For example lift a projected value beyond the desired one relative to a fixed inner point and convexly combine the lift with that inner point, obtaining an inner point at the desired value; the desired value is in the interior interval so such an extension is possible. This is also the one-dimensional instance of the relative-interior projection rule. We do not assume the projection itself closed.

The planes \(s=\text{constant}\) are translates of one null-orthogonal direction, and \(r=\text{constant}\) are translates of the opposite spatial null direction. At any \(s\in I_s\), Lemma 2 gives a solid paraboloid whose axis is the positive \(r\)-direction, since that is the recession ray of (10) with \(s=0\). The restriction of \(Q\) there is \(|y|^2\), so the transverse quadratic form is isotropic. Consequently in that section the exact inequality is
\[
              r\ge a(s)|y|^2+b(s)\cdot y+c(s),\qquad a(s)>0,
                       \quad y\in\mathbb R^d .
 \tag{11}
\]
Analogously for every \(r\in I_r\) the section is
\[
              s\ge A(r)|y|^2+B(r)\cdot y+C(r),\qquad A(r)>0,
                       \quad y\in\mathbb R^d .
 \tag{12}
\]
In particular both section formulas have their full transverse domain, not a truncated subset.

### 4.1 Their transverse centers are all equal

For any fixed \(s\in I_s\), and any \(r\in I_r\) larger than the minimum of the right-hand side of (11) over \(y\), the set of \(y\) with \((s,r,y)\in K\) is a genuine positive-radius closed ball of dimension \(d\), centered at \(-b(s)/(2a(s))\). By (12) it is also a ball centered at \(-B(r)/(2A(r))\), with positive radius because the first description had it. In dimension \(d=1\), these are just nondegenerate closed intervals with their ordinary midpoints; the same argument applies. Equality of the nonempty positive-radius balls forces equality of the two centers.

For any two \(s_1,s_2\in I_s\), take the same sufficiently large \(r\in I_r\) exceeding both minima. Their centers consequently agree. Conversely for any \(r\in I_r\), take \(s\in I_s\) sufficiently large to exceed the minimum on the right of (12), producing a positive-radius ball also in (11); its center is the already common center of the \(s\)-family. Thus every member of both families has one fixed common transverse center. Translate the \(y\) coordinates by this vector, keeping the quadratic form's homogeneous part and the recession cone unchanged. Then both families have the forms
\[
                  r\ge a(s)|y|^2+c(s),\qquad
                  s\ge A(r)|y|^2+C(r),
 \tag{13}
\]
with \(a(s)>0,A(r)>0\), and newly named scalar functions for the shifted minima. The function \(c(s)\) is finite and convex on \(I_s\), because it is the lower boundary endpoint in the \(r\)-direction of the convex section \(K\cap\{y=0\}\). Explicitly convexly combining \((s_i,c(s_i),0)\in K\) at two values gives the convexity inequality for \(c\). It is therefore continuous and locally bounded on the open interval \(I_s\). The same holds for \(C(r)\), though we only need the boundedness of \(c\).

### 4.2 Opposite slice radii force affine coefficients

Set
\[
             p(s)=1/a(s)>0,\quad q(s)=c(s)/a(s),\qquad
             P(r)=1/A(r)>0,\quad T(r)=C(r)/A(r).
\]
Fix \(s\in I_s\), \(r\in I_r\) with \(r>c(s)\). Equating the positive squared radii of the two \(y\)-balls in (13) gives the exact scalar identity
\[
                    p(s) r-q(s)=P(r)s-T(r).
 \tag{14}
\]
For any compact nondegenerate interval \(J\subset I_s\), choose two distinct sufficiently large \(r_1,r_2\in I_r\) with \(r_i>\sup_{s\in J} c(s)\). This is possible by the continuity just proved and the unbounded upper tail of \(I_r\). For every \(s\in J\), both identities (14) with these two \(r_i\) hold. Subtracting them gives
\[
                (r_1-r_2)p(s)=(P(r_1)-P(r_2))s-(T(r_1)-T(r_2)).
\]
Hence \(p(s)\) is affine on \(J\), and substituting into one identity gives that \(q(s)\) is affine on \(J\) as well. Since this works on every compact interval of the connected open interval \(I_s\), their local coefficients agree on overlaps and give global affine functions. Write
\[
                        p(s)=\alpha s+\beta,\qquad
                        q(s)=\gamma s+\delta .
 \tag{15}
\]
The inequality of (13) for \(s\in I_s\) is therefore exactly
\[
                       (\alpha s+\beta)r
                                 \ \ge\ |y|^2+\gamma s+\delta ,
                 \qquad \alpha s+\beta>0.
 \tag{16}
\]
In particular \(\alpha\ge0\) because \(s\) runs arbitrarily far upward and \(p(s)>0\).

### 4.3 Recession fixes the leading coefficient

We claim \(\alpha=1\). Fix an inner point \(x_0=(s_*,r_*,y_*)\). From (10), for any vector \(d_0=(S,R,Y)\) with \(S,R>0\) and \(SR>|Y|^2\), the entire ray \(x_0+\tau d_0\), \(\tau\ge0\), belongs to \(K\). Its \(s\)-coordinate is eventually in \(I_s\). Substitute it in (16), divide by \(\tau^2\) and let \(\tau\to\infty\) to obtain
\[
                             \alpha S R\ge |Y|^2 .
\]
Let \(|Y|^2\) tend upward to \(SR\) (possible since \(d=n-2\ge1\)); this gives \(\alpha\ge1\).

If \(\alpha>1\), select \(S,R>0\) and \(Y\) with \(SR<|Y|^2<\alpha SR\). The vector \(d_0=(S,R,Y)\) is outside the Lorentz recession cone (10). Yet the leading coefficient of the left minus the right side in (16) along \(x_0+\tau d_0\) is \(\alpha SR-|Y|^2>0\). For all sufficiently large \(\tau\) its \(s\)-coordinate is in \(I_s\) and it satisfies the exact section inequality (16). Thus the entire ray tail belongs to \(K\); a ray from one point of a closed convex set makes that direction a recession direction of the set, contradiction. This proves \(\alpha=1\).

## 5. No truncation: the exact Lorentz cone or hyperboloid

By (15) and \(\alpha=1\), \(p(s)=s+\beta>0\) for all \(s>s_0\). Hence \(s_0\ge-\beta\) and is finite. Set
\[
                 S=s+\beta,\qquad R=r-\gamma,\qquad
                 c=\delta-\beta\gamma,\qquad S_0=s_0+\beta\ge0.
\]
(Capital \(R\) in this section is a light-cone coordinate, unrelated to the scale parameter of Section 2.) After these translations, (16) shows that for **all** \(S>S_0\), the section of the translated solid is
\[
                         R\ \ge\ \frac{|y|^2+c}{S},
                              \qquad y\in\mathbb R^d .
 \tag{17}
\]
The entire solid is the closure of the set in (17) with \(S>S_0\); there are no points with \(S<S_0\) by the definition of projection lower endpoint. To see the closure assertion for any existing point at \(S=S_0\), convexly combine it with a fixed inner point having \(S>S_0\), and pass to the limit as the coefficient on the original point tends to one. The converse closure inclusion follows from closedness and the validity of (17) on every interior projected value. Thus no assumption has been made on whether the endpoint projection is attained.

We have \(c\ge0\). In fact for \(y=0\) the lower function of \(R\) as a function of \(S\) on \((S_0,\infty)\) is \(c/S\), by (17); it must be convex because the entire solid is convex. If \(c<0\), its second derivative \(2c/S^3\) is negative throughout the interval, impossible.

We claim \(S_0=0\). If \(S_0>0\), the closure of (17) is exactly the same inequality with \(S\ge S_0\), since the denominator has no singularity at the positive endpoint and continuity from above gives all equality points there. Choose a fixed large positive \(R\) so \(R S_0>c\). In its level plane the section is
\[
                       S\ge
            \max\left\{S_0,\frac{|y|^2+c}{R}\right\}.
 \tag{18}
\]
This plane meets the interior of the solid: take \(S>S_0\) with \(SR>c\), then at \(y=0\) the inequalities in (17) are strict and persist in a small ambient neighborhood. It is thus an interior level of the opposite null family. But the lower graph in (18) is flat on the nonempty open transverse ball \(|y|^2<R S_0-c\), contradicting the genuine strictly quadratic paraboloid graph required by Lemma 2 for this section (its axis is positive \(S\) by recession). This proves \(S_0=0\).

If \(c>0\), there are no finite limit points with \(S=0\) in the closure of (17), since \(R\ge c/S\) tends to \(+\infty\) as \(S\downarrow0\). Thus the whole solid is
\[
                         S>0,\quad R>0,\quad SR\ge |y|^2+c .
\]
Return to ordinary coordinates \(t'=(S+R)/2,\ z'_1=(R-S)/2\), \(z'=(z'_1,y)\); these are the original Lorentz coordinates up to the performed translations. We obtain \(t'\ge\sqrt{|z'|^2+c}\), the future hyperboloid solid in (1).

If \(c=0\), the finite closure points at \(S=0\) are exactly \((S,R,y)=(0,R,0)\) with \(R\ge0\). Necessity follows from \(R\ge |y|^2/S\ge0\) on (17) and finiteness of \(R\); sufficiency follows by taking the same \(R\ge0\), \(y=0\), and positive \(S\to0\). Thus the closure is precisely the full future cone \(S\ge0,\ R\ge0,\ SR\ge |y|^2\), which is \(t'\ge |z'|\) in ordinary coordinates. This proves (2) in the future recession case. Reversing the reflection made in Section 3 gives the past versions in the other case. The necessity part of the theorem is complete.

## 6. Converse and the full one-known-quadric classification

Let \(K=b+P_c^\pm\) with the same quadratic form as \(P=P_{c_0}^+\). Translate coordinates by \(-b\), absorbing \(b\) into the arbitrary translation of \(P\). Boundary intersection then implies \(Q(x)=-c,\ Q(x-a)=-c_0\) for some \(a\), independently of time orientation. Subtraction yields
\[
                           2B_Q(a,x)=Q(a)+c_0-c .
\]
If \(a\ne0\), the functional is nonzero by nondegeneracy, giving a genuine affine hyperplane. If \(a=0\) and \(c\ne c_0\), the intersection is empty. If \(a=0,\ c=c_0\) and the orientations coincide, the solids coincide and are excluded by the condition. If \(a=0,\ c=c_0\) and the orientations are opposite, the two hyperboloid sheets are disjoint for \(c>0\), and the opposite cone boundaries meet only at the apex for \(c=0\); both are hyperplanar sets. This covers every case and proves sufficiency. Both known solid types are line-free, and opposite time sign is allowed by the theorem.

Two positive levels of the same \(Q\) are related by a nonzero scalar (magnitude the square root of their level ratio), and both zero cones are related by possibly negative scale and translations. A zero level and a positive level cannot be homothetic because the cone boundary has nontrivial boundary segments while the positive hyperboloid solid is strictly convex; this is invariant under every invertible affine map. Thus the literal homothety assertion of Problem 8.11 needs precisely this additional mixed-level case within the Lorentz pair subclass.

Combining with the separate one-known-ellipsoid and one-known-paraboloid results yields a sharp corrected classification for **all pairs with at least one known line-free convex quadric boundary**, in arbitrary \(n\ge3\) without regularity assumption on the other boundary:
- if that known boundary is an ellipsoid, both solids are homothetic ellipsoids;
- if it is an elliptic paraboloid, both are homothetic elliptic paraboloids;
- if it is an elliptic cone nappe or a sheet of a two-sheeted elliptic hyperboloid, both are members of the same Lorentz family (1), possibly with different zero/positive levels, opposite orientations and translations.

The convex quadric types listed are precisely the line-free full-dimensional canonical solid types in Soltan's source. In particular the nonhomothetic possibilities in this one-known-quadric regime are exactly the mixed cone/hyperboloid level pairs sharing a Lorentz homogeneous quadratic part, and their affine images. This does not assert that two wholly unknown arbitrary convex solids under the translated intersection hypothesis must both have quadric boundaries; the unrestricted weaker classification remains distinct from the already disproved homothety assertion.

## References

[S] V. Soltan, *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), 135–171, DOI 10.17398/2605-5686.39.2.135, actual pp.157–158 Theorems 8.9–8.10 and Problem 8.11. https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf.

[S2] V. Soltan, *Convex hypersurfaces with hyperplanar intersections of their homothetic copies*, J. Convex Analysis 22 (2015), 145–159; actual Proposition 2.3, equations (7)–(8), printed p.150 credits the classical subtraction mechanism for a known homothetic pair. https://journalofconvexanalysis.com/articles/jca22008/jca22008.pdf.

Companion manuscripts (Jan. 2, 2027): *A negative answer to Soltan's Problem 8.11 as stated*; *Soltan's translated-boundary problem when one solid is a paraboloid*; *Soltan's translated-boundary problem when one solid is an ellipsoid*. Actual immutable parent links: [literal negative answer](https://github.com/blakestone-x/math/blob/60ad84f13be5e1116e1d5d5da49ad8928c59f2a2/Geometry/Soltan-Problem811-LiteralNegativeAnswer-LorentzConeHyperboloidSameQuadraticPart-20270102/proof.md), [one paraboloid](https://github.com/blakestone-x/math/blob/7a4e5c96250bd0ba350cca03d7d662ee190c8802/Geometry/Soltan-Problem811-OneParaboloid-ArbitraryLineFreeConvexSolid-AllDimensions-SphericalInterpolationRigidity-20270102/proof.md), [one ellipsoid](https://github.com/blakestone-x/math/blob/60ad84f13be5e1116e1d5d5da49ad8928c59f2a2/Geometry/Soltan-Problem811-OneEllipsoid-ArbitraryLineFreeConvexSolid-AllDimensions-FixedRadiusSphereCapRigidity-20270102/proof.md). The present Lorentz classification proof itself is independent of their necessity proofs. It uses elementary convex recession geometry and gauges, continuous radial approximation and the intermediate value theorem, affine interpolation, and the explicit compatibility of two opposite null-coordinate paraboloid families; no smoothness theorem is imported.

## Verification and precise prior/repository scope

Director/root, prior, combinatorics and discovery independently returned cold HARD on the exact 31,080-byte mathematical text: the boundary radial approximation and affine-plane-height limit, null-paraboloid section classification, recession-ray sign partition and spacelike exclusion, two opposite light-cone slice compatibilities, recession normalization, nonnegative parameter and no-truncation argument, and all closure/orientation/converse cases. Final edits supply immutable pins and this receipt only. Direct current source verification separately checked Soltan's 2024 Problem 8.11, his 2015 Proposition 2.3 for known homothetic copies and the classical bounded-body theorem. The independent prior reviewer searched the exact null-plane/paraboloid characterization and Lorentz-cone/hyperboloid pair scopes, and fresh dual statement-ranked searches over WRS 14,045 and AIRR 5,391 records identified no matching classification. Scoped novelty screening is not exhaustive priority or external peer review. The corrected all-one-known-quadric classification is distinct from, and does not claim, the unrestricted weaker quadratic-boundary classification for two arbitrary unknown solids.
