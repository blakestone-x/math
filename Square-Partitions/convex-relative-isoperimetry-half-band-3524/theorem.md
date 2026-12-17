# Sharp planar relative isoperimetry on a universal interval about half area

**Author freeze v1, 17 December 2026.** Analytic proof. The universal interval is nonexplicit; there is no claim for every area fraction.

Let \(K\subset\mathbb R^2\) be a compact convex body with nonempty interior. Write
\[
 I_K(a)=\inf\{P(E;\operatorname{int}K): E\subset K,\ |E|=a\}
\]
using relative De Giorgi perimeter. Let \(D\) be the closed unit disk, normalize \(|K|=\pi\), and define \(\mathcal A(K)=\pi^{-1}\inf_{x\in\mathbb R^2}|K\mathbin\triangle(x+D)|\). Translation puts the centroid of \(K\) at zero. Its radial function is denoted by \(1+f\), and \(\langle g\rangle=(2\pi)^{-1}\int_0^{2\pi}g\).

**Theorem A (uniform Hausdorff-local disk comparison).** For every \(a_0\in(0,\pi/2)\), there exist \(\epsilon_0,\eta_0>0\), depending only on \(a_0\), such that
\[
d_H(K,D)\le\epsilon_0,\qquad a_0\le a\le\pi-a_0
\quad\Longrightarrow\quad
 I_K(a)\le I_D(a)-\eta_0\langle f^2\rangle. \tag{1}
\]
In particular the disk is the unique local maximizer on a fixed Hausdorff neighborhood, uniformly for every compact subinterval of the interior volume range. Here the Hausdorff distance is taken after centering the centroid; arbitrary nonsmooth convex bodies are allowed.

**Theorem B (universal near-half disk comparison and stability).** There exist absolute \(\delta,c_*>0\) such that, for every planar convex body \(K\) of area \(\pi\),
\[
 |a-\pi/2|\le\delta
 \quad\Longrightarrow\quad
 I_K(a)\le I_D(a)-c_*\mathcal A(K)^2. \tag{2}
\]
Equality in the unstrengthened comparison \(I_K(a)\le I_D(a)\) holds only for disks. The exponent two in (2) cannot be reduced, already at \(a=\pi/2\). Scaling transfers the assertions to any area, with perimeter scaled by the equal-area disk radius and volume fractions unchanged.

## 1. Exactly prescribed-area competitors

By complement symmetry it is enough to consider \(a\le\pi/2\). The standard disk minimizers are the orthogonal circular caps, with diameters at half area [M]. Parameterize the smaller cap by its two boundary angles \(\theta-u,\theta+u\), \(0<u\le\pi/2\). Set
\[
s=\sin u,\qquad c=\cos u,\qquad t=\pi/2-u,\qquad k=c/s .
\]
The reference cap is \(D\cap B_{\tan u}(\sec u\, e_\theta)\) for \(u<\pi/2\), where \(e_\theta=(\cos\theta,\sin\theta)\); its limiting half-disk is understood at \(u=\pi/2\). Its area \(a(u)\) increases continuously and strictly from zero to \(\pi/2\): inside \(D\) the cap inequality is \(1+|x|^2\le 2\sec u\, (x\cdot e_\theta)\), which gives strict nesting. Thus throughout the proof of A, \(u\) ranges in \([u_0,\pi/2]\) for a fixed \(u_0>0\).

For a signed arc half-turn \(\tau\in(-\pi/2,\pi/2)\) and a chord of length \(d>0\), define
\[
 G(\tau)=\frac{\tau-\sin\tau\cos\tau}{4\sin^2\tau},
 \qquad J(\tau)=\frac{\tau}{\sin\tau},
\]
by continuity at zero. The signed area between the chord and its circular arc is \(d^2G(\tau)\); the arc length is \(dJ(\tau)\). Positive sign means that the arc bows into the body away from the boundary wall chosen between the endpoints. These are the sector-minus-triangle and arclength formulas. The identities
\[
G'(\tau)=\frac{\sin\tau-\tau\cos\tau}{2\sin^3\tau}>0,\quad
G'(0)=\frac16,\quad
\frac{J'(\tau)}{G'(\tau)}=2\sin\tau \tag{3}
\]
show local smooth invertibility including the straight line. Denote the length as a function of chord and signed segment area by \(F(d,b)=dJ(G^{-1}(b/d^2))\). In the disk the reference values are \(d_0=2s,\ b_0=d_0^2G(t)\), and hence
\[
a(u)=u-sc+b_0,\qquad L_0(u)=F(d_0,b_0)=I_D(a(u)).
\]

Write \(f_\pm=f(\theta\pm u)\) and choose the actual endpoints
\(p=(1+f_-)e_{\theta-u}\), \(q=(1+f_+)e_{\theta+u}\).
The exact signed area between their chord and the counterclockwise wall arc from \(p\) to \(q\) is
\[
W=\frac12\int_{-u}^{u}(1+f(\theta+x))^2\,dx
-\frac12(1+f_-)(1+f_+)\sin(2u). \tag{4}
\]
This follows from polar area or Green's formula. Put \(d=|p-q|\), \(b=a(u)-W\). Uniformly for \(u\in[u_0,\pi/2]\) and all \(\theta\), sufficiently small \(\epsilon=\|f\|_\infty\) puts \((d,b)\) in the smooth arc chart in (3). In particular \(\tau=G^{-1}(b/d^2)\) may have either sign near half area; no restriction to bowing in one direction is imposed.

**Admissibility in a nonsmooth body.** Hausdorff closeness \(d_H(K,D)\le\epsilon\) with centroid at zero gives
\((1-\epsilon)D\subset K\subset(1+\epsilon)D\) by comparing support functions. Thus the radial deviation is at most \(\epsilon\), and we can use this number when bounding Lipschitz constants. The positive radial function \(\rho=1+f\) is Lipschitz since its reciprocal on the unit circle is the Minkowski gauge of \(K\), Lipschitz with constant at most \((1-\epsilon)^{-1}\). At every differentiable radial point, a supporting outward unit normal \(\nu\) is perpendicular to the boundary tangent \(\rho'e_\theta+\rho e_\theta^\perp\). The interior ball gives \(\nu\cdot e_\theta\ge(1-\epsilon)/(1+\epsilon)\), so
\[
 |\rho'|\le \rho\frac{|\nu\cdot e_\theta^\perp|}{\nu\cdot e_\theta}
 \le C\sqrt{\epsilon}
\]
almost everywhere. This also bounds the angular Lipschitz constant.

The circular arc chart is \(C^1\)-continuous up to its endpoints, including at \(\tau=0\). Explicitly, if \(T=(q-p)/d\), \(N\) is its counterclockwise quarter-turn, and \(m_0=(p+q)/2\), the parametrization is
\[
m_0+\frac{d}{2\sin\tau}
 \big(\sin(\lambda \tau)\,T+(\cos(\lambda\tau)-\cos\tau)\,N\big),
\qquad -1\le\lambda\le1,
\]
with its straight limit for \(\tau=0\). For the disk arcs the inward arclength derivative of distance from the origin at both endpoints is \(-1\) by orthogonality. Compactness of the reference \(u\) interval and of the rotations gives fixed short endpoint neighborhoods where perturbed arcs have inward radial derivative bounded above by a negative constant, and angular derivative bounded in absolute value; here the radius stays above \(1/2\). With the small angular Lipschitz bound, the difference \(|\gamma|-\rho(\arg\gamma)\) is strictly decreasing from zero along each of these inward endpoint neighborhoods, using its a.e. derivative or Lipschitz differences. The remaining closed middle subarc has uniformly positive distance inside the unit disk for the reference family, so the perturbed one lies strictly in \(K\) too. This argument does not use differentiability of the wall at the endpoints. The arc is simple and crosses between two distinct boundary points. The cap bounded by it and the selected wall arc lies in \(K\) by the Jordan crosscut property, has area \(W+b=a(u)\), and has relative perimeter exactly \(L_\theta=F(d,b)\). Consequently \(I_K(a(u))\le\min_\theta L_\theta\).

## 2. Averaged length to second order

All constants in this section are uniform on \([u_0,\pi/2]\). Let
\[
 m=\frac{f_-+f_+}{2},\quad w=\frac{f_--f_+}{2},\quad
 H=\int_{-u}^u f(\theta+x)\,dx,\quad
 V=\int_{-u}^u f(\theta+x)^2\,dx,\quad D_f=\langle f^2\rangle .
\]
By the area and centroid normalizations \(\langle f\rangle=-D_f/2\) and
\[
 3\widehat f(\pm1)=-3\widehat{f^2}(\pm1)-\widehat{f^3}(\pm1). \tag{5}
\]
Here Fourier coefficients use normalized arclength \(d\theta/(2\pi)\); the second identity follows by integrating the position vector in polar coordinates. In particular the constant and first coefficients are \(O(D_f)\).

The chord identity \(d^2=4s^2(1+m)^2+4c^2w^2\) and (4) give
\[
\begin{split}
d-d_0&=d_0m+(c^2/s)w^2+O(\|f\|_\infty w^2),\\
b-b_0&=B-\tfrac12 V+sc(m^2-w^2),\qquad B=-H+2sc\,m.
\end{split} \tag{6}
\]
At the reference values the partial derivatives are \(F_d=\cos t=s\), \(F_b=2\sin t/d_0=k\), by (3). The first-order length is therefore
\[
 A_u f=2m-kH. \tag{7}
\]
The part of the quadratic Taylor polynomial from the second derivatives of \(F\) evaluated on the first-order increments \((d_0m,B)\) is
\[
 k(b_0m^2-Bm)+K_0 (B-2b_0m)^2,\qquad
 K_0=\frac{\cos t}{d_0^3G'(t)}
     =\frac{c^3}{4s^2(c-ts)}. \tag{8}
\]
Indeed, expanding \(b/d^2\) with these increments gives first change \((B-2b_0m)/d_0^2\) and second-order term \((3b_0m^2-2Bm)/d_0^2\). For \(q=G(\tau)\), \(dJ/dq=2\sin\tau\) and \(d^2J/dq^2=2\cos\tau/G'(\tau)\). Multiplication by \(d=d_0(1+m)\) gives (8). The value of \(K_0\) at \(u=\pi/2\) is \(3/4\) by (3).

The average of (7) is \(-(1-ku)D_f\). The average of the quadratic increments from (6) multiplied by \(F_d,F_b\) is \(c^2\langle m^2\rangle-kuD_f\), since \(\langle V\rangle=2uD_f\). Adding gives \(-D_f+c^2\langle m^2\rangle\) before (8). For \(u<\pi/2\) put \(e=c-ts\) and \(z_0=2se/c^2\). Then \(B-2b_0m=z_0m-H\), because \(b_0=s^2(t-sc)/c^2\). The identities \(2K_0z_0=k\) and \(K_0z_0^2=e/c\) cancel the \(mH\) terms. The \(m^2\) coefficient is
\[
c^2+k b_0-2ksc+e/c
=\big(st/c-s^2\big)-c^2+1-st/c=0.
\]
All limits are continuous at half area. Thus the exact averaged expansion is
\[
 \langle L_\theta-L_0\rangle =-D_f+K_0\langle H^2\rangle
       + O(\|f\|_\infty D_f). \tag{9}
\]
For clarity about the error at arbitrarily high Fourier frequency, the pointwise Taylor remainder after the second-order terms above is bounded by \(C\|f\|_\infty(f_-^2+f_+^2+V)\); the entire difference \(L_\theta-L_0-A_u f\) is bounded by \(C(f_-^2+f_+^2+V)\). These follow from the uniform smooth chart, (6), \(|H|^2\le 2u V\), and \(|f_\pm|+|H|+V=O(\|f\|_\infty)\). Their averages are as asserted. In particular no Taylor estimate differentiates \(f\).

## 3. A uniform Fourier gap on every fixed interior area range

For \(n\ge 1\), denote the Fourier multipliers of \(H\) and \(A_u\) and the quadratic coefficient of (9) respectively by
\[
 h_n=2\sin(nu)/n,\qquad a_n=2\cos(nu)-k h_n,\qquad q_n=-1+K_0 h_n^2.
\]
They are the same at negative indices by symmetry. We claim \(q_n<0\) whenever \(n\ge2\) and \(a_n=0\). At \(u=\pi/2\) the zeros are odd \(n\ge3\) and \(q_n=-1+3/n^2<0\). For \(u<\pi/2\) a zero has
\(\tan(nu)=n\tan u\). It must have \(nu>\pi\): on \(0<nu<\pi/2\) the function \(\tan x/x\) increases strictly, and \(\pi/2\le nu\le\pi\) cannot solve the equality with a positive finite right side. Write \(z=\tan u>0\) and use
\[
 \gamma =1-z\arctan(1/z)
    =\int_0^1\frac{x^2}{z^2+x^2}\,dx
    \ge\frac{1}{3(1+z^2)}.
\]
The resonance gives \(K_0h_n^2=1/[\gamma(1+n^2 z^2)]\). Since
\[
(n^2-3)z^2>(1-3/n^2)\pi^2\ge \pi^2/4>2,
\]
we have \(\gamma(1+n^2z^2)>1\), proving the claim.

The coefficient \(K_0\) is bounded on the compact \(u\) interval, and \(|h_n|\le 2/n\). Hence \(q_n\le-1/2\) for all sufficiently large \(n\), uniformly. For each remaining \(n\ge2\), the continuous functions \(a_n,q_n\) have \(q_n<0\) at all zeros of \(a_n\). On small neighborhoods of their compact zero sets the quadratic coefficient is uniformly negative; on the complement \(|a_n|\) is uniformly positive. As there are finitely many such \(n\), there exist uniform \(\eta>0,C<\infty\) with
\[
 q_n\le-\eta+C|a_n|^2\quad(n\ge2,\ u_0\le u\le\pi/2). \tag{10}
\]
By (5), Parseval, and the bounded coefficients for \(n=0,\pm1\), (10) implies
\[
 -D_f+K_0\langle H^2\rangle
 \le -\eta D_f+C\|A_u f\|_2^2+C D_f^2, \tag{11}
\]
where the \(L^2\) norm is with respect to normalized angles.

Suppose \(D_f>0\) and no rotated competitor is shorter than \(L_0-(\eta/4)D_f\). The pointwise bound after (9) yields
\[
 (A_u f)_-\le (\eta/4)D_f+C(f_-^2+f_+^2+V).
\]
The signed mean of \(A_u f\) is \(O(D_f)\), so \(\|A_u f\|_1\le C D_f\). Also \(\|A_u f\|_\infty\le C\|f\|_\infty\) by (7). Therefore \(\|A_u f\|_2^2\le C\|f\|_\infty D_f\). Combining (9) and (11) shows
\[
 \langle L_\theta-L_0\rangle\le
 -\eta D_f+C\|f\|_\infty D_f+C D_f^2
 \le-(\eta/2)D_f
\]
if the fixed Hausdorff neighborhood is small enough. This contradicts the assumed lower bound on every rotated competitor. The case \(D_f=0\) is the disk. This proves (1) with uniform constants, and by the polar area formula also
\[
 \mathcal A(K)\le\pi^{-1}|K\triangle D|
 =\big\langle |(1+f)^2-1|\big\rangle
 \le C\sqrt{D_f} \tag{12}
\]
in that neighborhood.

## 4. Extending the half-area theorem to an interval

By [EFKNT, Theorem 1.1], \(I_K(\pi/2)\le2\), strict unless \(K\) is a disk. By [RV, Corollary 4.5], \(I_{K_j}(a_j)\to I_K(a)\) whenever \(K_j\to K\) as convex bodies in Hausdorff distance and \(a_j\to a\).

An elementary diameter bound ensures there is no degeneration in applying these facts to near-maximizing sequences. Let \(w(K)\) be the minimum width. A line parallel to the normal of a minimum-width supporting strip, translated continuously in its perpendicular direction, realizes any prescribed area and has intersection length at most \(w(K)\). Thus \(I_K(a)\le w(K)\). If \(d(K)\) is the diameter, take the diameter segment as a base and form the two triangles to the extreme points on either side. Their interiors are disjoint, the height sum is the width in that perpendicular direction (and at least \(w(K)\)), and both lie in \(K\). Hence \(|K|\ge d(K)w(K)/2\). At fixed area, a positive lower bound for \(I_K(a)\) then gives a uniform upper diameter bound. Centered at the centroid these bodies lie in a common ball. Blaschke compactness and continuity of area give a limit convex body of area \(\pi\). Continuity of the centroid also holds, by convergence of indicators off the measure-zero boundary in the common ball.

Fix the closed neighborhood from (1), say for \(a_0=\pi/4\). There exist \(\delta>0\) and \(\xi>0\) such that
\[
 d_H(K,D)>\epsilon_0,\quad |a-\pi/2|\le\delta
 \quad\Longrightarrow\quad I_D(a)-I_K(a)\ge \xi \tag{13}
\]
for centroid-centered bodies. Otherwise there are \(a_j\to\pi/2\) and bodies outside that neighborhood with \(I_{K_j}(a_j)\ge I_D(a_j)-o(1)\). The preceding diameter bound, [RV], and [EFKNT] force a subsequential Hausdorff limit to be the centroid-centered disk. This contradicts the distance bound. Choose \(\delta<\pi/4\). Inside the neighborhood combine (1) with (12); outside it use (13) and \(\mathcal A(K)\le2\). This proves (2). For any nondisk, \(\mathcal A(K)>0\): a sequence of disks with symmetric difference tending to zero has bounded centers and a convergent subsequence; equality almost everywhere of two convex bodies of positive area then implies equality of their closures.

## 5. Optimality of the quadratic exponent at half area

Consider the smooth strictly convex, area-\(\pi\), centroid-zero family
\[
 \rho_\epsilon(\theta)=\frac{1+\epsilon\cos3\theta}{\sqrt{1+\epsilon^2/2}},
 \qquad 0<|\epsilon|\ll1 . \tag{14}
\]
Strict convexity follows from positivity of \(\rho^2+2(\rho')^2-\rho\rho''\) for small \(|\epsilon|\); the centroid vanishes by \(2\pi/3\) rotation. We show \(I_{K_\epsilon}(\pi/2)\ge 2-C\epsilon^2\).

By [EFKNT, Proposition 2.1(a),(b)] there is a minimizing half-area arc of the usual circular/straight type, orthogonal at its endpoints. By [RV, Theorems 5.11 and 5.13], such minimizers and their free boundaries subsequentially converge along every \(\epsilon_j\to0\) to a minimizing half-disk and its diameter. In particular the minimizer endpoints are uniformly approximately antipodal and the signed half-turn tends uniformly to zero, after choosing one wall arc. To see the latter precisely, the endpoints stay on \(\partial K_\epsilon\); they must tend to the two distinct diameter endpoints. A bounded-length sequence of circular arcs whose two endpoints tend to the same point and whose diameters stay bounded away from zero would converge subsequentially to a nonzero-radius full circle, rather than a nondegenerate segment. This follows by taking the supporting circle centers and radii as parameters; if the radii instead tend to infinity, the bounded lengths imply the turning tends to zero and the chord lengths cannot vanish. With distinct limiting endpoints, any bounded-radius subsequence would likewise contain a limiting circular subarc, not a segment. Lengths here converge to two by [RV, Corollary 4.5].

Order the endpoints counterclockwise and write their angles as \(\theta-u,\theta+u\) with \(u\to\pi/2\) (on either side). The normals to (14) deviate in angle from the corresponding radial directions by \(O(|\epsilon|)\) uniformly. Orthogonality at the two endpoints then gives the signed half-turn \(\tau=\pi/2-u+O(|\epsilon|)\): the tangent of the arc starting at the first endpoint points inward, its tangent arriving at the second points outward, and turning along the arc, oriented from the first to the second, is \(-2\tau\). The near-straight convention fixes the lift of this identity without a \(2\pi\) error. Formula (4) and the segment area now yield
\[
 \pi/2=u-\sin u\cos u+4\sin^2u\,G(\pi/2-u)+O(|\epsilon|).
\]
The smooth reference expression on the right has derivative \(4/3\) at \(\pi/2\) (use \(G'(0)=1/6\)), so \(u-\pi/2=O(|\epsilon|)\). Since the leading radial perturbation in (14) is odd under the antipodal map, the sum of the two endpoint radii is \(2+O(\epsilon^2)\). The exact chord identity, or \(d\ge\sin u(\rho_\epsilon(\theta-u)+\rho_\epsilon(\theta+u))\), implies \(d\ge2-C\epsilon^2\). Arc length is at least chord length, proving the desired bound.

Finally \(\mathcal A(K_\epsilon)\ge c|\epsilon|\). For any translate disk whose symmetric difference from \(K_\epsilon\) is at most \(C_1|\epsilon|\) (other translates already satisfy the desired lower bound), the triangle inequality gives \(|D\triangle(x+D)|=O(|\epsilon|)\) and hence \(|x|=O(|\epsilon|)\). The last implication follows directly by horizontal slicing along the translation vector: for \(|x|\le1\), slices at transverse coordinates \(|y|\le1/2\) have symmetric difference \(2|x|\), and larger translations have an absolute positive lower bound by the same slices. For such \(x\), the translated disk has radial function \(1+x\cdot e_\theta+O(\epsilon^2)\), uniformly in angle. Testing the signed difference of the two squared radial functions against \(\cos3\theta\), the constant and translation terms integrate to zero, and the term \(2\epsilon\cos^2 3\theta\) gives a nonzero first-order value. Its absolute value is bounded by the integral of the absolute radial squared difference, which is twice the symmetric-difference area. This proves the claimed lower bound and rules out any uniform power smaller than two in (2).

## Scope and primary references

This proves the planar convex-body isoperimetric comparison in an unspecified but universal nontrivial interval around half area, and on all fixed compact interior volume ranges when the body is sufficiently Hausdorff-close to a disk. It does not decide the comparison for the remaining general convex bodies and fractions. In contrast with smooth normal-variation arguments, the rotating competitors here use fixed angular endpoints and only integrals and values of the radial graph; nonsmooth convex bodies require no curvature bounds.

- [EFKNT] L. Esposito, V. Ferone, B. Kawohl, C. Nitsch, C. Trombetti, *The longest shortest fence and sharp Poincaré–Sobolev inequalities*, Arch. Ration. Mech. Anal. 206 (2012), 821–851. Theorem 1.1 and Proposition 2.1. [Primary preprint](https://arxiv.org/pdf/1011.6248).
- [RV] M. Ritoré, E. Vernadakis, *Isoperimetric inequalities in Euclidean convex bodies*, Trans. Amer. Math. Soc. 367 (2015), 4983–5014. Corollary 4.5 and Theorems 5.11, 5.13. [Primary preprint](https://arxiv.org/pdf/1302.4588).
- [M] For the classical orthogonal-cap disk model, see C. Xia, J. Zheng, *Isoperimetric comparison for surfaces with nonnegative curvature and uniformly convex boundary*, Proposition 3.1 and the disk-model discussion, [arXiv:2611.11728v1](https://arxiv.org/pdf/2611.11728v1). Their theorem is a different normalized comparison under a lower bound on wall curvature.
- B.-H. Wang, Y.-K. Wang, *A note on the convex body isoperimetric conjecture in the plane*, Proc. Amer. Math. Soc. 152 (2024), 801–813, DOI 10.1090/proc/16555, [primary preprint](https://arxiv.org/pdf/2104.04954). Theorem 13 treats the smooth double-reflection/four-vertex class; Theorem 14 treats smooth perturbations using first and second variations. Neither of those stated results is the Hausdorff-uniform quantitative assertion (1) or the global band (2).
- J. Berry et al., *The convex body isoperimetric conjecture in the plane*, Rose-Hulman Undergrad. Math. J. 18(2) (2017), [primary article](https://scholar.rose-hulman.edu/rhumj/vol18/iss2/2/): regular polygons and small-volume results. W. Wichiramala, *The planar triple bubble problem*, [2002 thesis, §7.3](https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf), and *Efficient cut for a subset of prescribed area*, [Thai J. Math. 5 (2007)](https://thaijmath.com/index.php/thaijmath/article/download/106/104/114), give the historical comparisons. Restrict the present comparison to the convex-body formulation; the older broader nonconvex formulation is not used.
- Prior-art check through 17 December 2026: no earlier universal band or Hausdorff-local estimate (1) was located in the sources searched. The 2026 quadrilateral optimization of B. Bogosel, D. Bucur and I. Fragalà concerns the half-volume polygonal problem, not an interval of fractions for all convex bodies.
