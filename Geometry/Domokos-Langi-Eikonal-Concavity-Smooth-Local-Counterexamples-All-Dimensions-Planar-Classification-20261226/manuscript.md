# The isoperimetric quotient need not be concave under Eikonal abrasion: smooth counterexamples in all dimensions, and a planar polygon classification

Internally audited mathematical manuscript, 26 December 2026. Priority provisional.

## 1. Source and statements

G. Domokos and Z. Lángi, *The isoperimetric quotient of a convex body decreases monotonically under the Eikonal abrasion model*, Mathematika 65 (2019), 119–129, DOI 10.1112/S0025579318000347, arXiv:1801.06796, https://arxiv.org/pdf/1801.06796, §3.4 (printed p9), Proposition 3 proves strict concavity for a noncircular smooth planar convex body up to its initial minimum curvature radius. The subsequent paragraph asks whether the proposition extends more generally and suggests a possible three-dimensional analogue.

Let \(B_d\) be the unit Euclidean ball, \(K\subset\mathbb R^d\) a convex body with interior, \(r(K)\) its inradius, \(K_t=K\ominus t B_d=\{x:x+tB_d\subset K\}\) for \(0\le t<r(K)\). Write \(V(K)\) for volume, \(A(K)\) for surface area (perimeter in \(d=2\)), and 
\[
 I_K(t)=\frac{V(K_t)}{A(K_t)^{d/(d-1)}}.
\]
This is the source's scale-invariant quotient (an additional positive dimension-only normalization would not alter concavity).

Theorem A. For every \(d\ge3\) there is a \(C^\infty\) strictly convex body \(K\) of everywhere positive principal curvature for which \(I_K''(t)>0\) throughout some nonempty interval starting at \(t=0\), strictly before the first curvature-radius threshold. Thus even the local smooth version of the proposed higher-dimensional analogue is false, not merely a failure at singular abrasion times. The sign is robust under sufficiently small perturbations of the initial intrinsic volumes.

Theorem B. For every compact convex planar polygon, its full-time isoperimetric quotient is concave on \([0,r(K))\) if and only if no positive-length side disappears at a time strictly less than \(r(K)\). Between the finitely many disappearance times, it is strictly concave unless that fixed-normal family is homothetic to its circumscribed form polygon, in which case it is constant. Every genuine side disappearance at a positive pre-extinction time produces a strict **upward** jump of the first derivative. In particular globally concave behavior fails for many polygons. There are also \(C^\infty\) strictly convex planar bodies of everywhere positive curvature with failure of global concavity on \([0,r(K))\), by explicit strict finite-time inequalities and smoothing. This does not contradict the source's correct initial curvature-radius interval in dimension two.

We credit the source's monotonicity theorem and planar local Proposition 3, and the subsequent established general monotonicity results of Hernández Cifre–Saorín Gómez, Richter–Saorín Gómez (see §5), and Crasta. We are studying the distinct concavity question, not re-proving monotonicity or contesting it.

## 2. Exact smooth-regime sign identity

Use the usual quermassintegral convention
\[
 V(K+sB_d)=\sum_{j=0}^d {d\choose j}W_j(K)s^j,\quad W_0=V,\quad W_1=A/d,\quad W_d=\kappa_d.
\]
Mixed volumes extend continuously in Hausdorff metric. If the support function \(h\) of \(K\) is smooth and \(Q_h=\nabla_S^2 h+h\,\mathrm{Id}\) is positive definite, let \(\rho>0\) be its minimum eigenvalue over all unit sphere points. Then for \(0\le t<\rho\), \(h-t\) is again a support function with positive \(Q\). Indeed the positive spherical Hessian criterion follows by the convex homogeneous extension to \(\mathbb R^d\); its smooth strict positivity also implies positive principal curvature of the body. The definition of erosion as intersection of all support halfspaces shifted by \(t\) shows that \(h-t\) is exactly the support function of \(K_t\), since it is already a support function. Thus \(K_t+tB_d=K\), and each \(K_t\) has a smooth positively curved boundary. The minimum radius is the minimum eigenvalue of \(Q_h\) (principal radii in the normal parametrization).

By Steiner's polynomial applied to \(K_t\) or mixed-volume multilinearity, throughout this interval
\[
 V'=-d W_1,\quad V''=d(d-1) W_2,\quad
 A'=-d(d-1) W_2,\quad A''=d(d-1)(d-2)W_3,
\]
where the \(W_j\) refer to \(K_t\); in \(d=2\), omit the final term and set \(A''=0\). For clarity \(V',A'\) are derivatives in inward time, found from \(K_{t+\epsilon}+\epsilon B_d=K_t\). At \(t=0\) the same derivatives are right-hand, and extend polynomially to a small negative interval by ordinary outer parallel bodies. All identities follow equally by replacing the formal Steiner parameter \(s\) by \(-t\) near zero.

Put \(\alpha=d/(d-1)\). Direct differentiation of \(I=VA^{-\alpha}\) gives
\[
 \frac{I''}{I}=\frac{V''}{V}-2\alpha\frac{V'A'}{VA}
 +\alpha(\alpha+1)\frac{(A')^2}{A^2}-\alpha\frac{A''}{A}.
\]
Consequently for \(d\ge3\),
\[
 \boxed{\frac{I''}{I}=d\left[-(d+1)\frac{W_2}{W_0}
    +(2d-1)\frac{W_2^2}{W_1^2}-(d-2)\frac{W_3}{W_1}\right].} \tag{1}
\]
This is a necessary and sufficient instantaneous concavity test in the smooth regime. Ordinary Alexandrov–Fenchel inequalities alone do not force its right-hand side nonpositive. In \(d=2\) the formula reduces to \(6(W_2^2/W_1^2-W_2/W_0)\le0\) by the planar isoperimetric inequality \(W_1^2\ge W_0 W_2\), with equality only for a disk; this agrees with Proposition 3.

## 3. High-dimensional smooth counterexamples

### 3.1. A simple elongated cone

In \(\mathbb R^3=\mathbb R\times\mathbb R^2\) take
\[
 C_L=\{(z,x):0\le z\le L,\ |x|\le1-z/L\}.
\]
This compact solid cone has
\[
 W_0(C_L)=\pi L/3,\quad W_1(C_L)=\pi(1+\sqrt{1+L^2})/3,\quad W_3(C_L)=4\pi/3.
\]
The first follows by cross-section integration and the second by the lateral area \(\pi\sqrt{1+L^2}\) plus base \(\pi\). The mixed-volume first-order integral about the ball gives \(W_2(C_L)=\frac13\int_{S^2}h_{C_L}(u)\,d\sigma(u)\). Indeed \(W_2=V(C_L,B_3,B_3)\) and the mixed area measure of two unit balls is ordinary spherical area. The support function is 
\[
 h_{C_L}(u)=\max\{L u_z,\sqrt{1-u_z^2}\}.
\]
Since \(L\max(u_z,0)\le h_{C_L}(u)\le L\max(u_z,0)+1\) and \(\int_{S^2}(u_z)_+\,d\sigma=\pi\), it follows that
\[
 \pi L/3\le W_2(C_L)\le\pi(L+4)/3.
\tag{2}
\]
These bounds also follow without the mixed-area formula by comparing the cross-sections of \(C_L+sB_3\) from below with radius \(1-z/L+s\) and from above with radius \(1-z/L+s+s/L\) for \(0\le z\le L\), and bounding the end sections on length \(2s\) by radius \(1+s\). Dividing volumes by \(L\) and letting \(L\to\infty\) gives \(\pi(1/3+s+s^2)\) for each fixed \(s\ge0\); polynomial coefficient convergence at four distinct values of \(s\) gives the same leading intrinsic-volume asymptotics.

In particular
\[
 W_0(C_L),W_1(C_L),W_2(C_L)\sim \pi L/3,\qquad
 W_3(C_L)=4\pi/3.
\]
The right-hand side of (1) at the intrinsic volumes of \(C_L\), for \(d=3\), tends to \(3[-4+5-0]=3>0\). The argument so far does not use a smooth formula on a nonsmooth cone: this is only an evaluation of the algebraic right-hand side, which is a continuous function of the intrinsic volumes of any full-dimensional convex body.

### 3.2. Extension to every \(d\ge3\)

For \(d>3\), let \(Q_R=[-R,R]^{d-3}\), and take \(D_{L,R}=C_L\times Q_R\). For each \(s\ge0\), the exact inclusions
\[
 (C_L+sB_3)\times Q_R\subset D_{L,R}+sB_d
 \subset (C_L+sB_3)\times(Q_R+sB_{d-3})
\]
follow respectively by adding a vector with zero last coordinates and projecting any added vector to the two orthogonal blocks. Since the last factor on the right is inside \([-R-s,R+s]^{d-3}\), dividing volume by \((2R)^{d-3}\) and letting \(R\to\infty\) yields \(V_3(C_L+sB_3)\). Evaluating at \(d+1\) distinct fixed nonnegative \(s\), inversion of the fixed Vandermonde matrix proves coefficient convergence. Writing \(w_j=W_j^{(3)}(C_L)\), we obtain
\[
 \frac{W_j^{(d)}(D_{L,R})}{(2R)^{d-3}}
 \longrightarrow \frac{{3\choose j}}{{d\choose j}} w_j\quad(0\le j\le3),
 \qquad\longrightarrow0\quad(j>3).
\]
Ratios in (1) are accordingly continuous under this normalization. Substitute \(a=w_2/w_0,\ b=w_2/w_1,\ c=w_3/w_1\). As \(R\to\infty\), the right-hand side of (1) tends to
\[
 -\frac{6(d+1)}{d-1}a+\frac{4d(2d-1)}{(d-1)^2}b^2
 -\frac{2d}{d-1}c.
\tag{3}
\]
Formula (3) for \(d=3\) is exact already, with no product factor. Letting \(L\to\infty\) gives a positive limit \(2(d^2-2d+3)/(d-1)^2\). This establishes strict positive sign for sufficiently large but finite \(L,R\) in each fixed \(d\).

For an explicit common cone length, take \(L=100\). Bounds (2) and \(100<\sqrt{10001}<101\) imply \(a\le26/25,\ b\ge49/50,\ c\le1/25\). Multiply the lower bound in (3) by \(2500(d-1)^2\); the resulting polynomial is
\[
 3408d^2-9404d+15600>0\quad(d\ge3),
\]
because \(3408d-9404\ge820\). Thus the same finite cone length works for every dimension, with a sufficiently large finite product box when needed.

### 3.3. Smooth realization

Fix \(d\), \(L=100\), and if \(d>3\) a finite \(R\) large enough for strict positivity of (1)'s algebraic expression. Approximate the selected convex body's support function uniformly by averaging nearby rotations with smooth approximate identity on \(SO(d)\), then add a positive constant \(\epsilon\downarrow0\). Rotational averages are support functions, as uniform limits of finite Minkowski weighted sums. The averages are smooth on the sphere (convolution on the compact Lie group and transitive action); their spherical Hessian condition is positive semidefinite since they are smooth support functions. Adding \(\epsilon\) makes \(Q\ge\epsilon\mathrm{Id}\), and gives a \(C^\infty\) strictly convex body with all principal curvatures positive. Uniform support convergence is Hausdorff convergence, so all intrinsic volumes converge by mixed-volume continuity. Denominators \(W_0,W_1\) are strictly positive at the limit. The strict sign in (1) persists for sufficiently close approximants. For one such smooth \(K\) at \(t=0\), (1) is now the **actual** derivative formula valid for \(0\le t<\rho\). Since its right-hand side and \(I\) are continuous in \(t\), \(I''>0\) also on a small interval \([0,\eta)\), \(\eta<\rho\). This proves Theorem A, including the robust intrinsic-volume sign. It is a local result in the smooth interval, visibly stronger than a singular-time counterexample. The source's decreasing monotone behavior remains possible: a strictly decreasing function can be convex.

## 4. Planar all-time result

### 4.1. Polygon classification

Let \(K\subset\mathbb R^2\) be a full-dimensional compact convex polygon represented by its genuine facet inequalities \(x\cdot u_i\le h_i\), distinct unit normals ordered circularly (no redundant constraints or collinear side segments). Erosion shifts all \(h_i\) to \(h_i-t\). At any time \(s<r(K)\), the full-dimensional polygon \(K_s\) is exactly the intersection of the genuine supporting facet halfplanes at that time. Also \(K_{s+t}=K_s\ominus tB_2\): the general erosion semigroup identity follows from \((x+tB)+sB=x+(t+s)B\). Thus a constraint which ceases to be a positive-length facet at time \(s\) can be dropped permanently; subsequent offsets described using the smaller facet set remain exact. The set of genuine active normals is nested and can change only finitely many times. On open intervals between changes it is fixed; edge lengths and vertices are affine in \(t\) there by intersecting adjacent shifted lines, and formulas extend continuously to their interval endpoints. A facet lost at a positive time really has reached zero length, since length is continuous locally while its adjacent normals are fixed. A zero-length redundant supporting constraint need not be retained at the change.

On any fixed-normal interval let \(\theta_i\in(0,\pi)\) be cyclic gaps between its successive normals; the strict upper bound follows from compactness (a gap of at least \(\pi\) leaves all normals in a closed semicircle, giving an unbounded direction). Define \(T=\sum_i \tan(\theta_i/2)>0\). The form polygon \(F=\{x:x\cdot u_i\le1\}\) is circumscribed about the unit disk and has perimeter \(2T\) and area \(T\): its side lengths are \(\tan(\theta_{i-1}/2)+\tan(\theta_i/2)\), and the triangle decomposition from the center has height1. After shifting each line inward by \(\delta t\), each side length decreases by \(\delta t\) times exactly this form side length, as direct intersection of the two neighboring lines at each endpoint gives tangent of half the normal-angle gap. (In outward normal/tangent coordinates at a side, the neighboring line has coefficients cos\(\theta\),sin\(\theta\); its intersection after both offsets has tangent displacement of magnitude \(\delta t(1-\cos\theta)/\sin\theta=\delta t\tan(\theta/2)\).) Thus for perimeter \(P(t)\) and area \(V(t)\),
\[
 P'=-2T,\qquad V'=-P.
\]
The second is also elementary by summing inward strips along sides, with vertex overlaps \(O((\delta t)^2)\). It holds on both sides of a change; since \(P\) continuous the area is \(C^1\) there. Continuity of \(P,V\) follows from Hausdorff continuity of these polygons before extinction (equivalently explicit affine vertices), including at a switch.

Now \(I=V/P^2\), so
\[
 I'=\frac{4TV-P^2}{P^3},\qquad I''=\frac{6T}{P}\, I'.
\tag{4}
\]
Indeed \(4TV-P^2\) has derivative \(-4TP+4TP=0\). By planar Minkowski mixed-area inequality applied to \(K_t,F\), mixed area is \(V(K_t,F)=P/2\), since \(h_F=1\) at each active normal and their surface measure weights are side lengths. Hence \(P^2\ge4TV\), equality iff these full-dimensional bodies are homothetic. Thus \(I''\le0\) within each interval, strictly unless homothetic. If homothetic at one time of the interval, the constant numerator in (4) vanishes throughout, and the mixed-area equality and homothety hold throughout that interval.

When one or more side normals disappear at time \(s<r(K)\), adjacent old gaps merge into larger gaps in \((0,\pi)\). At least one merge combines two or more strictly positive gaps. For \(a,b>0\) with \(a+b<\pi/2\), \(\tan(a+b)=(\tan a+\tan b)/(1-\tan a\tan b)>\tan a+\tan b\). Iterating shows \(T_+>T_-\) across the change. Now both perimeter and area at \(s\) are strictly positive and continuous. The two one-sided derivatives given by (4) satisfy
\[
 I'(s+)-I'(s-)=\frac{4V(s)(T_+-T_-)}{P(s)^3}>0.
\]
Concavity requires nonincreasing one-sided derivatives, so a single genuine pre-extinction disappearance rules it out. Conversely if none occurs, one fixed-normal formula covers the whole interval, and (4) proves concavity. This proves the iff and strict-jump assertions of Theorem B; no assertion about a numerical rate of curvature-driven abrasion beyond the Eikonal model.

### 4.2. Explicit global counterexample surviving smooth approximation

Let \(a=1/8\) and \(P_a=[-1,1]^2\cap\{x+y\le2-a\}\). The square inequalities erode to side coordinate bounds \(\pm(1-t)\), and the cut erodes to \(x+y\le2-a-\sqrt2 t\). It ceases to cut the square when \(2-2t\le2-a-\sqrt2t\), i.e. \(t\ge t_*=a/(2-\sqrt2)<1/4\). Inradius is1: for example the unit disk centered at origin lies in the clipped square since \(2-a>\sqrt2\), and an inscribed disk cannot exceed the square inradius. Thus for \(t_* \le t<1\), \(I(t)=1/16\). At zero, \(V=4-a^2/2\) and \(P=8-(2-\sqrt2)a\). Let \(c=2-\sqrt2\), \(1/2<c<1\). Then \(16V-P^2=16 c a-(8+c^2)a^2>0\) because \(16c>8\), \(8+c^2<9\) and \(a=1/8\). Hence \(I(0)>1/16\), while \(I(1/4)=I(1/2)=1/16\). The concavity inequality at \(t=1/4\) fails strictly.

Approximate \(P_a\) by the rotational-support smoothing plus small ball from §3.3 to obtain \(C^\infty\) everywhere positively curved \(K^{(j)}\). At each fixed positive \(t<1\), if support uniform difference is \(\delta_j\to0\), the support-halfspace representation yields
\[
 (P_a)_{t+\delta_j}\subset (K^{(j)})_t\subset (P_a)_{t-\delta_j}
\]
for sufficiently large \(j\); at \(t=0\) Hausdorff convergence immediate. These bounding clipped squares converge in Hausdorff metric to \((P_a)_t\) by their explicit inequalities and interior, or the affine formulas. Inradii of \(K^{(j)}\) tend to1 and at least \(1-\delta_j\), by the contained ball support bound. Perimeter and area are continuous, denominators nonzero at these times. Thus the strict midpoint inequality persists for all large \(j\), proving the smooth global counterexample. This argument neither claims that the smooth approximants keep a constant homothetic tail nor that their failure occurs before the first radius threshold, which in the plane is impossible by Proposition 3.

## 5. Attribution and limits

Direct primary source arXiv:1801.06796 §3.4 Proposition 3 and the following question/suggestion checked Dec26 2026. Its Theorem1 already proves monotonicity under Euclidean inward Eikonal and allows constant tails; simple nonsmooth global concavity counterexamples are indeed implicit in those known tails. Theorem B identifies the exact planar polygon mechanism and shows strict violations persist under smooth positively curved approximation. Most distinct Theorem A disproves even the proposed higher-dimensional local smooth analogue, before singularities and in every dimension \(d\ge3\); its proof uses classical Steiner/mixed volume differentiation, an elongated cone, dimension-lifting product asymptotics, and smooth convex approximation. Classical support curvature and mixed-volume facts are explicitly credited to standard convex geometry (R. Schneider, *Convex Bodies: The Brunn–Minkowski Theory*, second expanded edition, Cambridge 2014, chapters on support functions, mixed volumes and Steiner formula).

The subsequent works of M. A. Hernández Cifre and E. Saorín Gómez, *Isoperimetric relations for inner parallel bodies* https://arxiv.org/abs/1910.05367 (discusses issues in earlier monotonicity arguments), C. Richter and E. Saorín Gómez, *On the monotonicity of the isoperimetric quotient for parallel bodies* https://arxiv.org/abs/2003.14182, DOI10.1007/s12220-021-00766-2, and Graziano Crasta, *Anisotropic perimeter and isoperimetric quotient of inner parallel bodies* https://arxiv.org/abs/2101.03307 establish general monotonicity/constant-tail results and are not claimed here. Their abstracts and conventional indexed source search identify monotonicity rather than this smooth local concavity question. Prior searches exact paper/title, Domokos–Lángi concavity Proposition3, Eikonal quotient higher-dimensional counterexamples/cone and parallel-body concavity found no exact smooth-local answer in screened sources; direct primary source and exact internal GitHub source ID search 1801.06796 found zero matching repository records. Direct specialist archive gate remains pending independent prior worker; no claim exhaustive or first priority. No accepted erratum claim. No general nonsmooth global second derivative assertion in \(d\ge3\), no physical experiment, no claim that the source's planar theorem is false, and no external publication or formal verification claimed.
