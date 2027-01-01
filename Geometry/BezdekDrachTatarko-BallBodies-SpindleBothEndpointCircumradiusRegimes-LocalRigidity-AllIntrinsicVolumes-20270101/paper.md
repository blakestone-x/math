# Reverse circumradius inequalities for ball bodies: both endpoint regimes and local spindle rigidity for all intrinsic volumes

Blake Stone — January 1, 2027

## Abstract

For a Euclidean \(r\)-ball body whose circumradius is sufficiently close either to zero or to \(r\), we prove that the unique minimizer of every intrinsic volume at that circumradius is the \(r\)-spindle. We also establish local spindle rigidity for balanced contact directions close to an antipodal pair, uniformly whenever the circumradius remains in a compact subinterval of \((0,r)\). These are two endpoint regimes and a local result on Bezdek's spindle conjecture (Conjecture 3.15 in Bezdek–Lángi–Naszódi's survey arXiv:2411.10302v2); the volume and mean-width cases were previously known for all parameters. Near maximal circumradius the proof controls the mean-support gap relative to the sup-norm deviation between a thin lens and a ball intersection with balanced contacts, then transfers the positive dual gap through mixed area measures. At fixed circumradius we use explicit lower support test functions that survive weak mixed-area convergence. At the small-circumradius endpoint the natural anisotropic normalization of the spindle converges to a parabolic spindle, and the mixed-volume slots corresponding to unit balls converge to equatorial disks. Three regimes of angular deviation relative to circumradius yield a higher-dimensional convex-hull obstruction, a strict sheared-parabolic-spindle inclusion, and a quantitative normalized local mixed-area comparison. All new inequalities are strict except at the spindle. No assertion for arbitrary nonlocal configurations at intermediate circumradii is made.

## 1. Statement and precise scope

An \(r\)-ball body is a nonempty compact set that is an intersection of closed Euclidean balls of radius \(r>0\) in \(\mathbb R^d\). Its circumradius \(R(K)\) is the radius of its smallest containing Euclidean ball. An \(r\)-spindle of circumradius \(0<R<r\) is the \(r\)-ball convex hull of the pair of points \(\{\pm R e\}\), with \(e\) a unit direction; equivalently it is the \(r\)-dual of the lens \((R e+rB)\cap(-R e+rB)\). Here \(B\) denotes the unit Euclidean ball. Write \(V_j\) for the usual intrinsic volumes, \(1\le j\le d\).

**Theorem A (both endpoint regimes).** For every \(d\ge2\) there is \(\epsilon_d>0\) such that, if \(K\) is an \(r\)-ball body with
\[
0<R(K)/r<\epsilon_d\quad\text{or}\quad
1-\epsilon_d<R(K)/r<1,
\]
and \(S\) is an \(r\)-spindle of the same circumradius, then
\[
\boxed{V_j(K)\ge V_j(S)\quad(1\le j\le d).} \tag{1}
\]
Equality for any one \(j\) holds only if \(K\) is congruent to \(S\).

**Theorem B (local spindle rigidity).** For each \(d\ge2\) and closed subinterval \([u,v]\subset(0,1)\) there is \(\eta(d,u,v)>0\) such that (1), with its equality statement, holds whenever \(R(K)/r\in[u,v]\) and some finite balanced contact set of a smallest containing ball, after translation and scale to its unit sphere, is within deviation \(\eta(d,u,v)\) of an antipodal pair:
\[
P\subset\mathbb S^{d-1},\quad0\in\operatorname{conv}P,\qquad
\min_{\|e\|=1}\max_{p\in P}\operatorname{dist}(p,\{e,-e\})<\eta(d,u,v).
\]
Thus the local contact threshold is uniform on every compact circumradius interval, not asserted uniformly to zero circumradius. The endpoint theorem itself has no contact restriction.

The new regimes are for indices other than the already known mean width and volume. For \(j=1\) the full parameter range was established by Drach–Tatarko (arXiv:2511.11901v1, Theorem B), and \(j=d\) is previously known (Bezdek–Lángi–Naszódi, Theorem 3.13 of arXiv:2411.10302v2). The substantive conclusions concern the remaining \(2\le j\le d-1\), and do not resolve the full parameter range of the spindle conjecture. In dimension two there is no new intermediate case, so the fresh arguments below are for \(d\ge3\), \(2\le j\le d-1\), except that the near-maximal-circumradius proof works for all \(1\le j\le d\).

No assumption of inball or circum-ball symmetries is made. All constants in the endpoint regimes are uniform over the admissible contact configurations for fixed dimension.

## 2. Reduction and basic lens geometry

Normalize \(r=1\) and translate the circumcenter to the origin. Write
\[
a=R(K)\in(0,1),\qquad b=\sqrt{1-a^2}.
\]
Sections 2–5 examine the regime \(b\to0\), that is \(a\to1\); the general contact geometry will also be used in the other regimes. Use the 1-ball dual \(D^1=\{y:D\subseteq y+B\}\). The classical ball-body identities are
\[
(D^1)^1=D\quad\text{for 1-ball bodies }D,\qquad
D+(-D^1)=B.
\tag{2}
\]
See Bezdek–Lángi–Naszódi, Proposition 3.2. The duality is order reversing.

By the smallest-enclosing-ball contact characterization and Carathéodory, there is a finite set of distinct unit vectors \(P\), \(2\le|P|\le d+1\), with \(aP\subseteq K\cap a\mathbb S^{d-1}\) and \(0\in\operatorname{conv}P\). Write
\[
A=A_{a,P}=\bigcap_{p\in P}(a p+B),\qquad C=A^1 .
\]
Then \(C=(aP)^{11}\) is the 1-ball convex hull of the contact points, and \(C\subseteq K\) by order reversal and (2). In Theorem B start with the stated near-antipodal contact set and extract, by Carathéodory, a balanced subset with at most \(d+1\) distinct points, which remains within the same antipodal deviation. The circumradius of \(C\) is exactly \(a\), since it is contained in \(K\) and contains the contact points \(aP\). For a unit \(e\) to be chosen, put
\[
L=L_{a,e}=(a e+B)\cap(-a e+B),\qquad S=L^1.
\]
The latter is the spindle of circumradius \(a\). It suffices to prove \(V_j(C)\ge V_j(S)\), strictly unless \(C=S\) up to a rotation. For if equality holds in the original comparison, inclusion then gives \(K=C=S\) by strict monotonicity of the intrinsic volume for full-dimensional bodies; the standard Kubota argument is recalled in §8.

We record the geometric facts needed from our preceding inradius work. They are included here to make the quantitative argument unambiguous. Denote by \(\sigma\) the probability Haar measure on \(\mathbb S^{d-1}\). Let
\[
T_P(u)=\max_{p\in P}u\cdot p,\qquad
H_a(t)=
\begin{cases}
b\sqrt{1-t^2},&0\le t\le a,\\
1-at,&a\le t\le1 .
\end{cases}
\]
Every \(A\) and \(L\) above is contained in \(bB\): averaging the inequalities \(\|x-a p\|^2\le1\) with balanced contact weights gives \(\|x\|^2+a^2\le1\). Their support functions satisfy
\[
h_A(u)\le H_a(T_P(-u)),\qquad h_L(u)=H_a(|u\cdot e|).
\tag{3}
\]
To see this, choose \(p\in P\) attaining \(u\cdot p=-T_P(-u)=-t\le0\), and observe \(A\subseteq bB\cap(a p+B)\). The support of this latter intersection in direction \(u\) is \(b\sqrt{1-t^2}\) if \(t\le a\), attained on the common equatorial sphere \(x\cdot p=0,\ \|x\|=b\), and is \(1-at\) if \(t\ge a\), attained at the unconstrained support point \(a p+u\) which then lies in \(bB\). For the first branch, one may maximize the linear objective in the coordinate \(s=x\cdot p\). For \(s\ge0\) the ball \(bB\) bounds the objective above by \(b\sqrt{1-t^2}\); for \(s\le0\), the transverse radius is bounded by \(\sqrt{1-(s-a)^2}\) from the ball \(a p+B\), whose unconstrained maximum occurs at \(s=a-t\). When this is positive the constrained maximum is attained at zero. When it is nonpositive the unconstrained maximizer is feasible. In the lens case the exhibited support point is also in the opposite ball, so (3) is sharp. We will use \(H_a\) decreasing and the derivative bound
\[
|H_a'(t)|\le b\,\frac{t}{\sqrt{1-t^2}}\quad(0\le t<1).
\tag{4}
\]
On the belt \(t<a\) this is equality; on the cap \(t\ge a\) the derivative has magnitude \(a\), and the right hand side is at least \(b a/\sqrt{1-a^2}=a\).

For an appropriate orientation of \(e\), define the mean support gap and the uniform support deviation
\[
\Delta=\int_{\mathbb S^{d-1}}(h_L-h_A)\,d\sigma,\qquad
M=\|h_L-h_A\|_{\infty}.
\]
The main estimate of the paper is that there are constants \(c_d>0,b_d>0\) depending only on \(d\), such that every balanced contact list has an orientation \(e\) with
\[
\boxed{\Delta\ge c_d M\quad\text{whenever }0<b<b_d.} \tag{5}
\]
The known mean-width inequality is merely \(\Delta\ge0\). Estimate (5) is stronger in this endpoint regime and is precisely what will let the higher mixed-volume comparison survive the nonlinear duality.

## 3. Near-antipodal contact configurations: a uniform transverse obstruction

Define
\[
\delta_*(P)=\min_{\|e\|=1}\max_{p\in P}\operatorname{dist}(p,\{e,-e\}).
\]
For \(\delta_*(P)\) small, choose \(e\in P\) so that
\[
\delta=\max_{p\in P}\operatorname{dist}(p,\{e,-e\})\le2\delta_*(P).
\tag{6}
\]
For example, take a minimizing antipodal axis and replace it, up to sign, by any nearby member of \(P\); the triangle inequality gives the factor two.

Assume \(0<\delta\le1/4\), so both contact clusters
\[
P_\pm=\{p\in P:\ \pm\,p\cdot e>0\}
\]
are nonempty (otherwise they could not balance). For \(p\in P\) write \(p=\pm\alpha_p e+q_p\), where \(q_p\perp e\), \(\alpha_p=\sqrt{1-\|q_p\|^2}\ge\sqrt{1-\delta^2}\ge1/2\), and \(\|q_p\|\le\delta\). Since \(\operatorname{dist}(p,\{e,-e\})^2=2(1-\alpha_p)\le2\|q_p\|^2\), some transverse component has norm at least \(\delta/\sqrt2\).

**Lemma 3.1 (cross transverse component).** There exist \(p_+\in P_+\), \(p_-\in P_-\) such that
\[
v=\frac{q_{p_+}}{\alpha_{p_+}}+\frac{q_{p_-}}{\alpha_{p_-}}
\qquad\text{satisfies}\qquad
\|v\|\ge \frac{\delta}{2\sqrt2}.
\tag{7}
\]

**Proof.** The vector \(e\) itself is available in \(P_+\) with transverse projection zero. If a transverse component of size at least \(\delta/\sqrt2\) occurs in the negative cluster, take \(p_+=e\) and that negative point to obtain (7). Otherwise choose a positive point with transverse component of that size and choose any negative point. Either its scaled transverse component has norm at least half the scaled positive component, in which case pair that negative point with \(e\), or the sum of the two scaled components has norm at least half the scaled positive one, by the triangle inequality. \(\square\)

Set \(w=-v/\|v\|\in e^\perp\). For \(x\in A\), let \(x_e=x\cdot e\), \(x_\perp=x-x_e e\), and
\[
D(x)=\frac{b^2-\|x\|^2}{2a}\ge0.
\]
The ball constraints are precisely \(x\cdot p\ge-D(x)\) for every \(p\in P\). For the pair in (7), they give
\[
\begin{aligned}
x_e&\ge \frac{-D(x)-q_{p_+}\cdot x_\perp}{\alpha_{p_+}},\\
x_e&\le \frac{D(x)+q_{p_-}\cdot x_\perp}{\alpha_{p_-}}.
\end{aligned}
\]
Consequently
\[
\|v\|\,x_\perp\cdot w\le D(x)\left(\frac1{\alpha_{p_+}}+\frac1{\alpha_{p_-}}\right)\le4D(x). \tag{8}
\]
Also the contact \(e\in P_+\) gives \(x_e\ge-D(x)\), whereas any negative contact gives \(x_e\le2D(x)+2\delta b\), using \(\|x_\perp\|\le b\). Therefore
\[
|x_e|\le2D(x)+2\delta b,
\qquad
\|x_\perp\|\le \sqrt{b^2-2aD(x)}\le b-\frac{aD(x)}b. \tag{9}
\]
The last inequality uses the tangent bound for the concave square root, and holds even if \(x=0\).

**Lemma 3.2 (fixed spherical patch of support deficit).** There are numerical constants \(c>0,b_0>0,\delta_0>0\), independent of \(P,d\), such that for \(0<b<b_0\), \(0<\delta<\delta_0\), every unit direction \(u\) with
\[
|u\cdot e|\le1/4,\qquad
\left\|\frac{u-(u\cdot e)e}{\|u-(u\cdot e)e\|}-w\right\|\le1/4
\tag{10}
\]
satisfies
\[
h_L(u)-h_A(u)\ge c\,\min(\delta,b). \tag{11}
\]
The set of directions in (10) has spherical measure bounded below by a positive constant depending only on dimension.

**Proof.** Write \(u_e=u\cdot e\), \(u_\perp=u-u_e e\), so \(\|u_\perp\|\ge\sqrt{15}/4\). For \(b\) sufficiently small, \(a>1/4\), hence by (3) \(h_L(u)=b\|u_\perp\|\). We bound \(h_L(u)-u\cdot x\) uniformly for each \(x\in A\).

If \(x_\perp\cdot w\le b/2\), (10) and \(\|x_\perp\|\le b\) imply
\[
u_\perp\cdot x_\perp\le\|u_\perp\|(b/2+b/4)=\tfrac34 b\|u_\perp\|.
\]
By (9) and \(D(x)\le b^2/(2a)\),
\[
\begin{aligned}
h_L(u)-u\cdot x
&\ge \tfrac14 b\|u_\perp\|-\tfrac14(2D(x)+2\delta b)\\
&\ge b\left(\tfrac{\sqrt{15}}{16}-\frac{b}{4a}-\frac{\delta}{2}\right)
\ge c_1 b
\end{aligned}
\]
for sufficiently small \(b,\delta\) and an absolute \(c_1>0\).

If \(x_\perp\cdot w>b/2\), (7)–(8) give \(D(x)\ge c_2\delta b\) for an absolute \(c_2>0\) (one may take \(c_2=1/(16\sqrt2)\)). Now (9) gives
\[
\begin{aligned}
h_L(u)-u\cdot x
&\ge \|u_\perp\|\frac{aD(x)}b-\frac14(2D(x)+2\delta b)\\
&\ge c_3\frac{D(x)}b-\tfrac12\delta b\\
&\ge c_3c_2\delta-\tfrac12\delta b
\ge c_4\delta,
\end{aligned}
\]
for sufficiently small \(b\), with positive numerical constants \(c_3,c_4\), since \(a\to1\) and \(\|u_\perp\|\ge\sqrt{15}/4\). If this case is impossible for some geometry, only the first case is needed. Taking the smaller constant in the two branches proves the claimed pointwise lower bound for every \(x\), hence (11) after maximizing. The patch in (10) is rotationally congruent for all orthogonal pairs \(e,w\); it contains an open neighborhood of \(w\) on the sphere and has positive measure. \(\square\)

## 4. From the local deficit to the normalized mean-support estimate

The main difficulty is that the lens and the intersection \(A\) need not be nested, so support excess elsewhere must be controlled. We next integrate a precise one-sided bound.

By (6) and nonemptiness of both clusters, \(d_H(P,\{e,-e\})\le\delta\). Therefore \(|T_P(-u)-|u\cdot e||\le\delta\) everywhere. Put \(s=|u\cdot e|\). From (3)–(4), where the left side is positive we have
\[
(h_A(u)-h_L(u))_+
\le b\int_{\max(0,s-\delta)}^s \frac{t}{\sqrt{1-t^2}}\,dt.
\tag{12}
\]
This also holds when the left side is zero. Because \(d\ge3\), the probability density of \(s\in[0,1]\) is a dimensional constant times \((1-s^2)^{(d-3)/2}\), which is bounded on its entire interval. Thus Tonelli's theorem and the fact that for each \(t\in[0,1]\) the integrating values \(s\) lie in an interval of length at most \(\delta\) give
\[
\int (h_A-h_L)_+\,d\sigma
\le C_d b\delta\int_0^1\frac{t}{\sqrt{1-t^2}}\,dt
=C_d b\delta .
\tag{13}
\]
In particular, the singular derivative bound at the polar endpoint is integrable, and there is no nonuniform hidden polar contribution. The estimate is uniform for all \(\delta\) and \(b\) in the stated ranges.

On the patch (10), Lemma 3.2 gives a deficit at least \(c\min(\delta,b)\); using its dimensionally positive measure and subtracting (13),
\[
\Delta\ge c_d'\min(\delta,b)-C_d b\delta.
\]
Since \(b\delta=\min(\delta,b)\max(\delta,b)\), we may reduce the fixed thresholds on both \(\delta\) and \(b\), depending only on dimension, to ensure
\[
\Delta\ge c_d''\min(\delta,b).
\tag{14}
\]

We must also bound the entire support deviation \(M\) at the same scale. Trivially \(M\le b\), since both bodies contain zero and lie in \(bB\). For the other bound, every \(x\in L\) and each \(p\in P\) has a point \(p'\in\{e,-e\}\) with \(\|p-p'\|\le\delta\). Because both generating vectors are unit,
\[
\|x-a p\|^2
=\|x-a p'\|^2-2a\,x\cdot(p-p')
\le1+2ab\delta .
\]
The same reasoning with \(P\) and \(\{\pm e\}\) interchanged applies to \(x\in A\). For
\[
\tau=\frac{b^2}{b^2+2ab\delta},
\]
convexity of the squared norm gives
\[
\|\tau x-a p\|^2
\le\tau\|x-a p\|^2+(1-\tau)a^2
\le\tau(1+2ab\delta)+(1-\tau)(1-b^2)=1 .
\]
Consequently \(\tau A\subseteq L,\tau L\subseteq A\). From the support functions and containment in \(bB\), \(M\le b(1-\tau)\le2a\delta\le2\delta\). Combining with \(M\le b\) proves
\[
M\le2\min(\delta,b).
\tag{15}
\]
Equations (14) and (15) prove (5) uniformly for the near-antipodal class of contact lists. If \(\delta=0\), balance implies \(P=\{e,-e\}\) and \(A=L\), so (5) is immediate.

To treat all remaining configurations, fix a sufficiently small positive \(\eta_d\) such that \(\delta_*(P)<\eta_d\) is covered by the preceding thresholds using (6). Assume now \(\delta_*(P)\ge\eta_d\). We prove that for sufficiently small \(b\), uniformly over this remaining class,
\[
\Delta\ge c(d,\eta_d)b.
\tag{16}
\]
Here \(e\) may be any axis, since the lens mean support depends only on \(a\).

If no such uniform positive constant exists, there is a sequence \(a_m\to1\), balanced contact lists \(P_m\) with \(\delta_*(P_m)\ge\eta_d\), and \(\Delta_m/b_m\to\ell\le0\). More explicitly, if for every positive lower bound and every threshold one can violate (16), choose \(b_m<1/m\) and \(\Delta_m/b_m<1/m\); since both normalized support functions lie in \([0,1]\), pass to a subsequence with limit \(\ell\le0\). Write all contact lists with \(d+1\) entries by repeating vertices if needed. Pass to \(P_m\to P_\infty\) entrywise. Balance is closed by compactness of the simplex of weights, and \(\delta_*(P)\) is continuous (the distance expression is uniformly Lipschitz in the list), so \(P_\infty\) is balanced and not an antipodal pair. The normalized bodies \(A_m/b_m\subseteq B\) contain zero and have a subsequential Hausdorff limit \(A_\infty\subseteq B\). The ball constraints for every limiting contact \(p\in P_\infty\), as in the small-inradius compactness argument of the preceding work, yield
\[
x\cdot p\ge0\quad(x\in A_\infty,\ p\in P_\infty).
\tag{17}
\]
Indeed, if \(x_m\in A_m/b_m\) tends to \(x\), then \(\|b_m x_m-a_m p_m\|^2\le1\) implies \(x_m\cdot p_m\ge b_m(\|x_m\|^2-1)/(2a_m)\), whose right side tends to zero.

Choose a positively weighted balanced subset \(Q\subseteq P_\infty\). From (17), \(A_\infty\subseteq(\operatorname{span}Q)^\perp\). If the span dimension is at least two, this is a subspace of dimension at most \(d-2\), so \(A_\infty\) is a proper convex subset of a \((d-1)\)-dimensional unit disk. If the span dimension is one, \(Q\) is an antipodal pair, yielding \(A_\infty\subseteq e_0^\perp\) for that axis. The full list is not just antipodal, so an extra contact imposes a genuine proper halfspace constraint on \(e_0^\perp\) via (17); again \(A_\infty\) is a proper subset of its unit disk. In either case the mean support integral of \(A_\infty\) is strictly smaller than the mean support integral of a \((d-1)\)-dimensional unit disk, since inclusion gives pointwise non-strict inequality and proper compact inclusion gives strictness on a nonempty open set of directions.

For every \(m\), the scaled lens \(L_{a_m,e}/b_m\) contains the entire equatorial unit disk, is contained in \(B\), and has axial half-length \((1-a_m)/b_m\to0\). Hence it converges in Hausdorff distance to that disk, and its mean support integral converges accordingly. The mean support integral is continuous under Hausdorff convergence. We conclude that the limit of \(\Delta_m/b_m\) is strictly positive, contradicting \(\ell\le0\). This proves (16). Since \(M\le b\) always, it also proves (5) uniformly on the far-contact class. Together the two classes establish (5) for all sufficiently small \(b\), with positive constants depending only on dimension.

## 5. Duality and higher intrinsic volumes near maximal circumradius

The ball-dual support identity (2) gives
\[
h_C(u)-h_S(u)=h_L(-u)-h_A(-u).
\tag{18}
\]
In particular the integral of this support difference equals \(\Delta\), while its sup norm equals \(M\). Note that for a positive-dimensional body \(K\), its intrinsic volumes \(V_j\) for \(j>1\) are **not** additive under the ball-duality decomposition. We do not use any such assertion. Instead we transfer the controlled support difference through mixed area measures.

Both \(C,S\) are 1-ball bodies and Minkowski summands of \(B\) by (2). Since \(A,L\subseteq bB\) and contain zero, their duals obey
\[
(1-b)B\subseteq C,S\subseteq B.
\tag{19}
\]
This follows directly either from the defining intersection of balls or their support identity. For each integer \(j\in[1,d]\) and \(t\in\{0,\ldots,j-1\}\), consider the mixed area measure
\[
S(C[t],S[j-1-t],B[d-j],\cdot)
=d\omega_d f_t\,d\sigma,\qquad \omega_d=\operatorname{vol}(B).
\]
Here the upright \(S(\cdot,\cdot)\) denotes a mixed area measure, and the body \(S\) inside its slots is the fixed spindle. Then
\[
0\le f_t\le1\quad\text{a.e.},\qquad
\int f_t\,d\sigma\ge(1-b)^{j-1}.
\tag{20}
\]
For completeness, this standard mixed measure estimate applies to arbitrary 1-ball summands of \(B\). In the smooth case, the curvature-radius matrices \(D^2_{\mathbb S}h+hI\) of the summands are positive semidefinite and bounded above by the identity, since the support functions of complementary summands add to one. The mixed determinant formula for the density, and monotonicity of mixed determinants on positive semidefinite matrices, prove the bound between zero and one. In the nonsmooth case, approximate each pair of complementary support functions by convolution with nonnegative smooth kernels on the rotation group; their sum remains the constant support function one, and each convolved function remains a support function by Minkowski averaging. The resulting mixed densities obey the same bounds, and the weak continuity of mixed area measures under Hausdorff convergence transfers domination by spherical measure to the original measure. Finally, the mixed measure's total mass divided by \(d\omega_d\) is \(V(C[t],S[j-1-t],B[d-j+1])/V(B[d])\), bounded below by \((1-b)^{j-1}\) by monotonicity and (19).

Let \(g=h_C-h_S\). Then (5), (18), (20) give for every mixed-area density just considered
\[
\begin{aligned}
\int g f_t\,d\sigma
&=\Delta+\int g(f_t-1)\,d\sigma\\
&\ge\Delta-M\int (1-f_t)\,d\sigma\\
&\ge M\{c_d-[1-(1-b)^{j-1}]\}\\
&\ge M(c_d-(d-1)b).
\end{aligned}
\tag{21}
\]
Choosing the dimensional endpoint threshold so that \(b<c_d/(2(d-1))\) makes all these integrals strictly positive if \(M>0\). The mixed volume support representation yields
\[
\begin{aligned}
V(C[j],B[d-j])-V(S[j],B[d-j])
&=\sum_{t=0}^{j-1}\Big(
 V(C[t+1],S[j-1-t],B[d-j])\\
&\hspace{55mm}-
 V(C[t],S[j-t],B[d-j])
 \Big)\\
&=\omega_d\sum_{t=0}^{j-1}\int g f_t\,d\sigma\\
&>0 \quad\text{when }M>0 .
\end{aligned}
\tag{22}
\]
The equality defining each summand is the support-function difference in one slot against the mixed area measure of the other \(d-1\) bodies. The sum telescopes; it uses no inference of a lower bound from the Alexandrov–Fenchel inequality. Since \(V_j\) is a positive dimensional multiple of \(V(\cdot[j],B[d-j])\), (22) proves the claimed strict comparison. If \(M=0\), then \(A=L\), hence \(C=S\) and equality holds. This proves the near-maximal-circumradius part of Theorem A.

## 6. Contact-spread estimates and local rigidity on compact circumradius intervals

Choose \(e\in P\) and \(\delta\) as in (6), with \(\delta\le1/4\). Retain the two clusters \(P_\pm\), axial coefficients \(\alpha_p=\sqrt{1-\|q_p\|^2}\ge1-\delta^2\), and transverse projections \(q_p\) of §3. Write \(D_\pm\) for their diameters.

**Lemma 6.1.** Near antipodal pairs one has
\[
D_++D_-\ge\delta/3,\qquad
\operatorname{diam}(q_{P_+})+\operatorname{diam}(q_{P_-})\ge \delta/(3\sqrt2).
\tag{23}
\]
For all balanced contact lists as in §2,
\[
V_2(\operatorname{conv}P)\ge c_d\,\delta_*(P)
\tag{24}
\]
with a positive dimensional constant.

**Proof.** Balance with contact weights \(\lambda_p\ge0\) gives cluster totals \(\lambda_\pm>0\) and \(\lambda_+/\lambda_-\le2\). The positive cluster contains \(e\); its transverse weighted average has norm at most \(D_+\). By balance the negative average has norm at most \(2D_+\), and every negative transverse point is within \(D_-\) of it. Hence \(\delta\le\sqrt2\,\max\|q_p\|\le3(D_++D_-)\). On each cluster the axial component is the function \(\pm\sqrt{1-\|q_p\|^2}\) of the transverse component, with Lipschitz constant \(\delta/\sqrt{1-\delta^2}<1\); this proves the second inequality.

To prove (24) near antipodal pairs take a cluster diameter pair \(p,p'\) with \(D\ge\delta/6\) and a point \(q\) in the opposite cluster. Project the triangle onto the plane spanned by \(e\) and \(v_\perp/\|v_\perp\|\), \(v_\perp=q_p-q_{p'}\). The axial difference between \(p\) and \(q\) has absolute value at least \(2(1-\delta^2)\), their transverse difference has norm at most \(2\delta\), and the axial difference between \(p,p'\) is at most \(2\delta\|v_\perp\|\) in absolute value. The projected triangle has double area at least \([2(1-\delta^2)-4\delta^2]\|v_\perp\|\ge\|v_\perp\|\ge D/\sqrt2\). Thus monotonicity gives the asserted \(V_2\) lower bound since \(\delta\ge\delta_*\). Away from antipodal pairs compactness of balanced lists of \(d+1\) unit vectors (allow repetitions), continuity of the deviation and of intrinsic volumes, and positivity of \(V_2\) for noncollinear sets give a uniform positive lower bound. A collinear balanced unit contact set must be antipodal. Since \(\delta_*\le2\), this proves (24). \(\square\)

We now prove Theorem B on a fixed compact parameter interval \(a\in[u,v]\subset(0,1)\). Set \(F_a(t)=1-H_a(t)\), a convex nondecreasing \(C^1\) function on \([0,1]\). By duality and (3),
\[
h_C(x)\ge F_a(T_P(x)),\qquad h_S(x)=F_a(|x\cdot e|)
\tag{25}
\]
for unit \(x\). After aligning the axes \(e\), choose the sign cluster according to \(x\cdot e\), write \(s=|x\cdot e|\), and put \(Q_\pm(x)=\max_{p\in P_\pm}(q_p/\delta)\cdot x\). The cluster projection bound gives \(T_P(x)-s\ge\delta Q_\pm(x)-\delta^2s\), so convexity yields
\[
(h_C-h_S)/\delta\ge G_{a,P}(x):=F'_a(s)[Q_\pm(x)-\delta s].
\tag{26}
\]
We use \(G\) as a lower test function, not an assertion of equicontinuity of the normalized support differences themselves. The \(Q_\pm\) are uniformly bounded and 1-Lipschitz. The factor \(F'_a(s)\) equals \(b s/\sqrt{1-s^2}\) for \(s<a\) and \(a\) for \(s>a\); it is uniformly Lipschitz for \(a\in[u,v]\), and vanishes at \(s=0\), so (26) glues across the equator and is uniformly Lipschitz on the sphere. For points on opposite hemispheres the sum of the absolute axial coordinates is bounded by their mutual Euclidean distance, which directly controls the product near the switch.

Fix \(2\le j\le d-1\). The mixed area measure \(\mu_{a,j}=S(S[j-1],B[d-j],\cdot)\) is symmetric under transverse rotations and axial reflection. On any fixed belt \(s\in[u/4,u/2]\subset(0,a)\), the spindle has \(d-1\) positive curvature radii: the meridional radius is \(1\), the remaining \(d-2\) equal \(1-b/\sqrt{1-s^2}>0\) by the curvature-radius complement to the lens profile \(H_a\) (the lens belt is the equatorial disk support, with respective radii \(0,b/\sqrt{1-s^2}\)). All these spindle radii have a uniform positive lower bound on the indicated compact belt and interval of \(a\). Its mixed area density therefore has a uniform positive lower bound there, by the smooth support matrix formula. The measure also has uniformly bounded total mass since \(S\subseteq B\).

Average (26) over transverse rotations at each axial coordinate, separately in the two hemispheres. Expanding the maximum of two transverse diameter-point forms as half their sum plus half their absolute difference, the summed linear form has zero rotation average, and the absolute form has average a positive dimensional constant times
\[
F'_a(s)\sqrt{1-s^2}\,\operatorname{diam}(q_{P_\pm})/\delta .
\]
This lower bound is nonnegative everywhere, and at either fixed belt its coefficient is bounded from below; the error term has size at most \(\delta\). By (23) and the symmetry and positive belt density of \(\mu_{a,j}\), we obtain
\[
\int G_{a,P}\,d\mu_{a,j}\ge c(d,u,v)-C_d\delta,\qquad c(d,u,v)>0.
\tag{27}
\]
Averaging can be defined by integration over the compact transverse rotation group, so possible exceptional latitudes cause no difficulty.

Suppose strict local comparison fails for arbitrarily small \(\delta>0\). Take such a sequence in the compact interval, pass to \(a_m\to a_\infty\), fix the index \(j\), and align the axes. By (15), (18) and the explicit lens support formula, \(C_m,S_m\) both converge to the spindle of parameter \(a_\infty\). For each \(t=0,\ldots,j-1\), the measures \(S(C_m[t],S_m[j-1-t],B[d-j])\) and \(\mu_{a_m,j}\) converge weakly to the same mixed area measure. The uniformly bounded equicontinuous tests (26) have a uniformly convergent subsequence, so the difference of their integrals against those two weakly convergent measures tends to zero. By (26)–(27), each mixed difference in the telescope (22), divided by \(\delta_m\), is therefore strictly positive for large \(m\), contradicting the supposed failure. This proves a uniform local threshold for every compact circumradius interval. The case \(\delta=0\) is exactly antipodal; inclusion and strictness for the original \(K\) are as in §8.

## 7. The small-circumradius endpoint: anisotropic normalization and three regimes

Set \(a\downarrow0\), \(b=\sqrt{1-a^2}\). With axial coordinate along \(e\), define
\[
\mathcal T_a(t,y)=(t/a,y/a^2),\qquad C'_a=\mathcal T_a C,\quad S'_a=\mathcal T_a S,\quad E_a=a^2\mathcal T_a B.
\]
Here \(E_a=\operatorname{diag}(a,1,\ldots,1)B\to E=B\cap e^\perp\). The spindle normalized in this way is
\[
S'_a=\left\{(t,y):|t|\le1,\quad
\|y\|\le\frac{\sqrt{1-a^2t^2}-\sqrt{1-a^2}}{a^2}\right\}
\longrightarrow D:=\{(t,y):|t|\le1,\ \|y\|\le(1-t^2)/2\}
\tag{28}
\]
in Hausdorff distance. The spindle radial profile follows by maximizing its support objective \(|u_e|s+\|u_\perp\|(\sqrt{1-s^2}-b)\) for \(0\le s\le a\), which yields precisely \(F_a(|u_e|)\) for unit direction \(u\), as required by (25). The convergence is uniform in \(t\) by rewriting the fraction as \((1-t^2)/(\sqrt{1-a^2t^2}+\sqrt{1-a^2})\).

By linear covariancy of mixed volumes and \(\det\mathcal T_a=a^{-(2d-1)}\),
\[
V(C[j],B[d-j])=a^{2j-1}V(C'_a[j],E_a[d-j]).
\tag{29}
\]
The same holds for \(S\). In particular \(V_j(S)=O_d(a^{2j-1})\), since \(S'_a,E_a\) stay bounded.

Define
\[
\phi(t)=\begin{cases}(1+t^2)/2,&0\le t\le1,\\ t,&t\ge1.\end{cases}
\]
Direct maximization in \(D\) gives
\[
h_D(u)=\|u_\perp\|\phi(|u_e|/\|u_\perp\|)
\quad (u_\perp\ne0),
\tag{30}
\]
with the continuous extension at poles. In the open belt \(|u_e|<\|u_\perp\|\), the corresponding boundary of \(D\) is smooth and positively curved: its rotational profile \(f(t)=(1-t^2)/2\) has positive outward meridional curvature \(-f''/(1+(f')^2)^{3/2}\) and positive transverse curvatures \(1/(f\sqrt{1+(f')^2})\) at \(|t|<1\), obtained by differentiating the outward normal \((-f',\vartheta)/\sqrt{1+(f')^2}\). Thus its spherical curvature-radius matrix is positive definite there. The equatorial disk \(E\) has support function \(\sqrt{1-u_e^2}\) on the sphere, with matrix of rank \(d-2\) at every nonpolar direction (zero meridional and positive transverse radii). For \(j\ge2\), it follows that the mixed area measure \(S(D[j-1],E[d-j],\cdot)\) has positive density throughout the open belt. Indeed, conjugating the mixed determinant by the inverse square root of the positive definite \(D\) matrix reduces its slots to identities; the coefficient for the remaining \(d-j\) slots of the positive semidefinite disk matrix is strictly positive since its rank is at least \(d-j\). This is valid even for \(j=2\). The local smooth-support density formula applies on the open belt without asserting absence of singular measure elsewhere.

The analogous positivity holds for \(S(D'[j-1],E[d-j],\cdot)\) on the shear-transformed belt \(|u_e+w\cdot u_\perp|<\|u_\perp\|\), where \(D'=\mathcal M D\) and \(\mathcal M(t,y)=(t,y+t w)\). The invertible shear preserves positive definiteness of the curvature-radius matrix on this belt: the Euclidean Hessian of the positively homogeneous support function transforms by invertible congruence, preserving its nonnegative rank \(d-1\) and radial kernel. Its restriction to the tangent hyperplane is therefore positive definite. The disk rank and mixed-determinant argument are unchanged.

Suppose a strict comparison fails for arbitrarily small \(a>0\) and nonantipodal balanced contact lists, with some \(2\le j\le d-1\). Pass to a sequence \(a_m\downarrow0\), a fixed index \(j\), and a subsequence on which \(\delta_*(P_m)/a_m\) either tends to infinity, tends to a positive finite number, or tends to zero. The comparison to contradict is \(V_j(C_m)\le V_j(S_m)\). In the two bounded regimes use \(e_m\in P_m\) and \(\delta_m\) as in (6), rotate the axes to one fixed \(e\), and after another subsequence the selected deviations \(\delta_m/a_m\) have the corresponding positive finite or zero limit, since \(\delta_*\le\delta\le2\delta_*\).

### 7.1. Regime I: \(\delta_*/a\to\infty\)

The contact body \(C\) contains both \(\operatorname{conv}(aP)\) and \((1-b)B\) by its definition and (19); hence it contains their Minkowski average \((a/2)\operatorname{conv}P+((1-b)/2)B\). The Steiner polynomial for \(V_j\) of this parallel body has nonnegative terms; the term involving \(V_2(\operatorname{conv}P)\) is a positive dimensional multiple of \(a^2(1-b)^{j-2}V_2(\operatorname{conv}P)\). This can also be seen by expanding the mixed volume in its \(j\) variable slots and keeping the term with two copies of the contact polytope, including when this polytope is lower-dimensional. Since \(1-b=a^2/(1+b)\ge a^2/2\), (24) gives \(V_j(C)\ge c_d\delta_* a^{2j-2}\), strictly exceeding \(V_j(S)=O_d(a^{2j-1})\) in this regime.

### 7.2. Regime II: \(\delta/a\to\lambda\in(0,\infty)\)

By (15) and (18), the original uniform support difference of \(C,S\) is at most \(2a\delta\). Applying \(\mathcal T_a\) therefore gives
\[
\|h_{C'_a}-h_{S'_a}\|_\infty\le2\delta/a.
\tag{33}
\]
The normalized \(C'_a\) stay bounded and contain zero, so pass to a subsequential Hausdorff limit \(C_\infty\). Represent \(P_m\) by lists of length \(d+1\) (repeat entries if needed) and pass to constant cluster labels and limits \(q_p/a\to w_i\in e^\perp\) along each list entry. By (23), the two limiting transverse cluster diameters have sum bounded below by a positive multiple of \(\lambda\). Pass also to limiting balanced weights in the simplex. Axial balance gives positive and negative totals each \(1/2\) in the limit, and transverse balance gives normalized cluster averages \(\bar w\), \(-\bar w\).

Fix a vector \(u\) with \(u_\perp\ne0\), and write \(v'=(a u_e,u_\perp)\), \(\ell=\|v'\|\). By (25),
\[
h_{C'_a}(u)\ge a^{-2}\ell\,F_a(T_P(v'/\ell)).
\]
Since \(p=\pm\alpha_p e+q_p\), \(T_P(v'/\ell)/a\) converges to \(\max_i(\pm u_e+w_i\cdot u_\perp)/\|u_\perp\|\), a nonnegative finite number. For any \(t_a\to t\ge0\), the formula for \(H_a\) gives \(a^{-2}F_a(a t_a)\to\phi(t)\): below the threshold one expand \(1-\sqrt{1-a^2}\sqrt{1-a^2t_a^2}\), above it the expression is exactly \(t_a\), and the two limits coincide at one. Consequently
\[
h_{C_\infty}(u)\ge\|u_\perp\|\phi\!\left(
\frac{\max_i(\pm u_e+w_i\cdot u_\perp)}{\|u_\perp\|}\right).
\tag{34}
\]
The maximum is at least \(|u_e+\bar w\cdot u_\perp|\) by the cluster means. Thus (30) and monotonicity of \(\phi\) imply \(C_\infty\supseteq D'=\mathcal M D\), where \(\mathcal M(t,y)=(t,y+t\bar w)\). The support inequality extends by continuity to the poles. Since the shear fixes \(E\) and has determinant one,
\[
V(D'[j],E[d-j])=V(D[j],E[d-j]).
\]
There is a strict support inequality on an open subset of the shear-transformed belt. For example, if some positive-cluster \(w_i\ne\bar w\), choose a transverse unit vector with \((w_i-\bar w)\cdot u_\perp>0\) and choose \(u_e\) so that \(u_e+\bar w\cdot u_\perp=1/2\). The argument of \(\phi\) in (34) strictly exceeds \(1/2\), so strictness follows and persists on an open set; for a nonconstant negative cluster use \(w_i\ne-\bar w\) and \(u_e+\bar w\cdot u_\perp=-1/2\). At least one cluster is nonconstant by (23). On this open belt the mixed area measure \(S(D'[j-1],E[d-j])\) has strictly positive density, as proved after (30). The mixed support representation and monotonicity thus imply
\[
V(C_\infty[j],E[d-j])
\ge V(C_\infty,D'[j-1],E[d-j])
> V(D[j],E[d-j]).
\tag{35}
\]
This strict increment is justified by the positive belt density, not an unconditional strict monotonicity assumption for lower-dimensional slots. On the other hand, passing to the limit in the assumed intrinsic comparison by (28)–(29), (33), and continuity of mixed volumes (including the lower-dimensional \(E\) slots) contradicts (35).

### 7.3. Regime III: \(\delta/a\to0\)

Now (33) proves \(C'_a\to D\), \(S'_a\to D\), and still \(E_a\to E\). For every unit vector \(u\) set \(v'=(a u_e,u_\perp)\), \(\ell=\|v'\|>0\), \(s=a|u_e|/\ell\). By the convex tangent bound in (25),
\[
h_{C'_a}(u)-h_{S'_a}(u)\ge
a^{-2}\ell \,F'_a(s)\,[T_P(v'/\ell)-s].
\]
Within the cluster of the sign of \(u_e\), \(T_P(v'/\ell)-s\ge \max_{p\in P_\pm} q_p\cdot u_\perp/\ell-\delta^2s\). Using \(\ell s=a|u_e|\), this proves
\[
\frac{h_{C'_a}-h_{S'_a}}{\delta/a}\ge
G'_{a,P}(u):=\chi_a(u)\left[\max_{p\in P_\pm}(q_p/\delta)\cdot u_\perp-a\delta |u_e|\right],\qquad
\chi_a(u)=\frac{F'_a(s)}a=\min\left(1,\frac{b|u_e|}{\|u_\perp\|}\right).
\tag{36}
\]
At the poles define \(\chi_a=1\); at the equator it equals zero so either cluster can be used. The identity for \(\chi_a\) follows from the belt expression \(F'_a(s)=b s/\sqrt{1-s^2}\) when \(s<a\); otherwise \(F'_a=a\). The branch threshold is exactly \(b|u_e|\le\|u_\perp\|\).

The tests (36) are uniformly bounded and equicontinuous on the whole sphere. The maxima of normalized transverse linear forms are 1-Lipschitz in each hemisphere. For small \(a\) we have \(b\ge1/2\); the branch on which \(\chi_a\) is a nonconstant ratio has transverse denominator bounded away from zero by a numerical constant. It has a uniform Lipschitz bound there, and glues to the constant branch with matching boundary values. The latter includes the poles, where all transverse linear forms vanish. Near the equator \(\chi_a(u)\le C|u_e|\), so the product glues continuously between clusters, with a uniform Lipschitz bound by the opposite-hemisphere argument already used for (26). The error term is uniformly \(o(1)\). These are lower tests; we need no differentiability estimate for the full normalized support differences.

Let \(\mu_0=S(D[j-1],E[d-j],\cdot)\). It is invariant under transverse rotations and axial reflection, and has positive density in the belt \(1/4<|u_e|<1/3\) by (30) and the mixed-rank calculation thereafter. Average the maximum in (36) over transverse rotations for each axial coordinate. Its average is nonnegative, and is bounded below by a dimensional positive constant times the normalized transverse diameter of the corresponding cluster times \(\chi_a(u)\|u_\perp\|\), by the two-point absolute-value identity. At the equator and poles the product vanishes; on the indicated belt it is uniformly bounded below by a positive constant for small \(a\). The two hemispherical belts have equal positive \(\mu_0\)-mass. By (23) and vanishing error,
\[
\int G'_{a,P}\,d\mu_0\ge c(d,j)>0
\tag{37}
\]
for sufficiently small \(a\) along the sequence.

For each \(t=0,\ldots,j-1\) consider \(\mu_{a,t}=S(C'_a[t],S'_a[j-1-t],E_a[d-j],\cdot)\). All converge weakly to \(\mu_0\) in this regime, by (28), (33), and mixed-area continuity. By uniform boundedness and equicontinuity of the tests (36), pass to a uniformly convergent subsequence; the integrals against \(\mu_{a,t}\) differ from those against \(\mu_0\) by a quantity tending to zero. Hence (36)–(37) imply
\[
\int (h_{C'_a}-h_{S'_a})\,d\mu_{a,t}\ge(\delta/a)c(d,j)/2>0
\]
for every \(t\) and all sufficiently large indices. The mixed-volume telescope in the first \(j\) slots, now with the remaining \(E_a\) slots, gives a strict positive difference \(V(C'_a[j],E_a[d-j])-V(S'_a[j],E_a[d-j])\). Equation (29) contradicts the assumed failure.

The three regimes exhaust possible subsequences as \(a\to0\). Thus for every fixed dimension and intermediate index the strict comparison holds for all sufficiently small positive \(a\), uniformly over nonantipodal balanced contact sets. If the contact set is antipodal then \(C=S\) exactly, and the earlier strict inclusion argument transfers to \(K\). Taking minima over the finitely many \(j\) and combining with the near-maximal endpoint proves Theorem A, with an unspecified positive dimensional neighborhood at each endpoint. \(\square\)
## 8. Return to the original spindle problem and prior work

Recall the original \(K\supseteq C=A^1\) has the same circumradius \(a\), and \(S=L^1\) is the spindle of this circumradius. The arguments above in their respective parameter regimes give \(V_j(C)\ge V_j(S)\), with strictness unless \(C=S\). Strict monotonicity of intrinsic volumes for proper inclusion of full-dimensional convex bodies implies equality \(V_j(K)=V_j(S)\) only when \(K=C=S\). This monotonicity follows from Kubota's formula: proper inclusion of compact convex bodies yields a strict support inequality on an open set of directions, hence on an open positive-measure set of \(j\)-planes their projections have proper inclusion. For such a plane both projected bodies have full relative interior, and the smaller compact subset misses a positive-volume subset of the larger; the projected volume inequality is non-strict elsewhere. Averaging proves strict intrinsic-volume monotonicity. Here the duals \(C,S\) are full-dimensional by (19). Scaling back by \(r\) gives (1). The requirement \(b=\sqrt{1-(R/r)^2}\) sufficiently small is equivalent to \(R/r\) sufficiently close to one; the other endpoint in §7 uses \(a=R/r\) sufficiently small.

The precise open problem is Conjecture 3.15 in K. Bezdek, Z. Lángi and M. Naszódi, *Selected topics from the theory of intersections of balls*, Discrete Applied Mathematics 382 (2026), 60–82, [DOI 10.1016/j.dam.2025.11.040](https://doi.org/10.1016/j.dam.2025.11.040), [arXiv:2411.10302v2](https://arxiv.org/html/2411.10302v2). It asks for the spindle lower bound for every intermediate intrinsic volume of the \(r\)-ball convex hull of a finite point family of given circumradius; the reduction in §2 shows that the same conclusion holds for arbitrary \(r\)-ball bodies at a fixed circumradius. The volume case is their Theorem 3.13, and the mean-width case was settled on the full range by K. Drach and K. Tatarko, *A solution to Bezdek's conjecture*, [arXiv:2511.11901v1](https://arxiv.org/html/2511.11901v1), Theorem B. Their Theorem A proves the dual mean-width inequality, Theorem C addresses the fixed-inradius problem for all intrinsic volumes under inball symmetries, and the duality and support representation tools are classical. The earlier fixed-inradius work we use as an antecedent, *Reverse inradius inequalities for ball bodies: both endpoint regimes and uniform local rigidity without symmetry*, [immutable manuscript](https://github.com/blakestone-x/math/blob/d8d1788476caf62f0ce57e2adc56be0e140057a7/Geometry/BezdekDrachTatarko-BallBodies-BothEndpointInradiusRegimes-UniformLocalRigidity-AllIntrinsicVolumes-20270101/paper.md), establishes the exact lens comparison in both endpoint regimes without symmetry and the uniform near-antipodal contact comparison for all parameters, with a different mixed-volume direction. The present quantitative estimate (5) in the thin-lens regime, normalized test comparisons in §§6 and 7.3, and anisotropic analysis of the parabolic spindle in §7 are the new ingredients. The mixed-volume comparisons use multilinear telescoping or strict mixed-volume monotonicity with equatorial-disk slots, not a formal consequence of the fixed-inradius inequality. No claim is made about all nonlocal configurations in the intermediate circumradius range.

