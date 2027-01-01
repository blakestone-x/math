# Sharp global stability of the planar reverse isoperimetric inequality via circular curvature transport

Blake Stone — January 1, 2027

## Abstract

For planar intersections of discs of radius \(r\), we prove the optimal exponent \(1/2\) in the fixed-perimeter reverse isoperimetric stability question of Drach and Tatarko. More precisely, writing \(P\) for the perimeter, \(L\) for a lens of the same perimeter and \(q=\min(P,2\pi r-P)\), we show
\[
 \inf_T d_H(K,TL)\le C\min\{q,(|K|-|L|)/q\},
 \qquad 0<P<2\pi r ,
\]
where \(T\) ranges over rigid motions and \(C\) is absolute. Thus the fixed-perimeter stability is linear away from the two degenerate perimeters, while the uniform relative-area stability has optimal exponent \(1/2\). The proof uses a quantitative circular rearrangement inequality: a density bounded by one on a circle of circumference \(\pi\) has excess sine interaction energy over an interval at least a constant times its mass times its transport distance to an interval. The argument is based on the gaps of a monotone quantile lift, not on stability of a higher-dimensional volume inequality.

## 1. Statement and normalization

A planar \(r\)-ball body is a compact convex intersection of closed discs of common radius \(r>0\), with nonempty interior. Its lens comparator is the intersection of two such discs with prescribed perimeter. The known reverse isoperimetric inequality says that the lens minimizes area among such bodies of fixed perimeter, with equality only for congruent lenses. The corresponding stability theorem of Drach–Tatarko gives exponent \(1/4\) in the relative-area deficit and explicitly asks in §2.3 whether the exponent can be improved to the optimal \(1/2\) (arXiv:2410.06096; doi:10.1112/blms.70292). We prove this optimal exponent and a perimeter-dependent absolute-deficit estimate.

**Theorem.** There is an absolute constant \(C\) such that, for any planar \(r\)-ball body \(K\) with perimeter \(0<P<2\pi r\), and the \(r\)-lens \(L_P\) with perimeter \(P\),
\[
 d(K,L_P):=\inf_T d_H(K,TL_P)
 \le C\min\left(q,\frac{\Delta}{q}\right),\quad
 q=\min(P,2\pi r-P),\quad \Delta=|K|-|L_P|. \tag{1}
\]
The infimum is over Euclidean rigid motions. In particular, if \(|K|/|L_P|\le1+\varepsilon\),
\[
 d(K,L_P)\le C\sqrt{\pi}\,r\sqrt{\varepsilon}. \tag{2}
\]
The exponent \(1/2\) in (2) cannot be increased, even for smooth round discs.

All proofs below use \(r=1\), by dilation. The endpoint \(P=2\pi\) has only the unit disc (up to translation); the zero-perimeter endpoint is a point in the closure of the class. We need no smoothness or strict positivity of the boundary curvature density.

## 2. Planar curvature-radius representation and splitting

Write \(u_\theta=(\cos\theta,\sin\theta)\) and \(u^\perp_\theta=(-\sin\theta,\cos\theta)\). A support function \(h=h_K\) has nonnegative curvature-radius measure \(h''+h\) on the normal circle.

For a unit-ball body, this measure has a density \(0\le f\le1\). One direct justification uses the standard ball-dual identity
\[
 h_K(u)+h_{K^1}(-u)=1,\qquad
 K^1=\bigcap_{x\in K} B(x,1).
\]
Here \(K^{11}=K\), and both terms are support functions. The identity follows from the supporting unit-disc property: for a support point \(x\) with outer unit normal \(u\), the disc \(B(x-u,1)\) contains \(K\). Thus \(x-u\in K^1\), and for every \(y\in K^1\) one has \((x-y)\cdot u\le1\), giving equality for \(y=x-u\). For completeness, the supporting-disc property can be seen by taking the representation of \(K\) as an intersection of a compact family of discs, and normalizing a positive combination of active outward unit normals at \(x\). The normal-cone formula for the intersection follows from the existence of a strict interior point and the separation theorem (or the standard normal-cone constraint qualification). If each active normal \(u_i\) satisfies \(|z-x|^2+2u_i\cdot(z-x)\le0\) for all \(z\in K\), then any normalized convex combination \(u=\bar u/|\bar u|\) does also: \(\bar u\cdot(z-x)\le-|z-x|^2/2\), and \(|\bar u|\le1\). Nonzero normal combinations result by the strict interior condition. A compact representing family may be taken to be \(K^1\). Applying \(h''+h\) to the displayed support identity gives the density claim.

The normal-angle parametrization \(x(\theta)=h(\theta)u_\theta+h'(\theta)u^\perp_\theta\) is absolutely continuous, with
\[
 x'(\theta)=f(\theta)u^\perp_\theta,\qquad
 \int_0^{2\pi} f=P,\qquad
 \int_0^{2\pi} e^{i\theta} f(\theta)\,d\theta=0. \tag{3}
\]
Indeed \(h\) is \(C^{1,1}\) since \(h''=f-h\) is bounded. The parametrization traverses the boundary positively, with constant pieces at vertices. Its area, by the planar area formula and (3), is
\[
 |K|=\frac12\int_{0\le\phi<\theta<2\pi}
           \sin(\theta-\phi)\, f(\theta)f(\phi)\,d\phi\,d\theta . \tag{4}
\]
This follows by integrating \(x'(\phi)\) from a starting point and noting that the starting-point term vanishes upon integration against \(x'(\theta)\).

Choose any normal angle as origin and split into two contiguous halves. Put \(g_+(\theta)=f(\theta)\), \(g_-(\theta)=f(\theta+\pi)\) on \([0,\pi)\). By (3),
\[
 \int_0^\pi e^{i\theta}g_+(\theta)\,d\theta
 =\int_0^\pi e^{i\theta}g_-(\theta)\,d\theta. \tag{5}
\]
Consequently the cross term of (4) is zero: it is the imaginary part, with a minus sign, of the product of these common complex moments with one conjugated. Define
\[
 {\cal E}(g)=\int_0^\pi\int_0^\pi
           \sin|\theta-\phi|\,g(\theta)g(\phi)\,d\theta\,d\phi.
\]
Then
\[
 |K|=\frac14({\cal E}(g_+)+{\cal E}(g_-)). \tag{6}
\]
We view each half as a circle of circumference \(\pi\). Its circular distance is \(d_\pi\); the kernel is equally \(\sin d_\pi\), independent of the cut.

For a lens the curvature-density support consists of two antipodal arcs, each of length \(m=P/2\); the radius of curvature along the two arcs is one. This follows directly from its two unit-circle boundary pieces. Thus
\[
 |L_P|=m-\sin m,\qquad m=P/2. \tag{7}
\]
The same formula follows by evaluating (6), since the energy of an interval of length \(m\) is \(2(m-\sin m)\).

## 3. A quantitative sine rearrangement on the circle

For a finite measure of mass \(m\) on a circle, denote by \(W_1\) the unnormalized transportation cost, that is, the infimum of the integral of circular distance over couplings of mass \(m\).

**Lemma 1.** Let \(0<m\le\pi\) and let \(g\) be measurable on a circle of circumference \(\pi\), with \(0\le g\le1\) and \(\int g=m\). Then
\[
 {\cal E}(g)\ge 2(m-\sin m). \tag{8}
\]
For \(0<m\le3\pi/4\), there is an interval \(I\) on the circle, of length \(m\), such that
\[
 W_1(g\,d\theta,\mathbf1_I\,d\theta)
 \le C\,\frac{{\cal E}(g)-2(m-\sin m)}{m}. \tag{9}
\]
Here \(C\) is independent of \(m\) and \(g\).

*Proof.* The case \(m=\pi\) in (8) is immediate. Otherwise choose a nondecreasing generalized quantile lift \(T:\mathbb R\to\mathbb R\), pushing Lebesgue measure on a mass-circle of circumference \(m\) to \(g\,d\theta\) on the target circle, with \(T(s+m)=T(s)+\pi\). For any two continuity points \(s<s'\), the interval between \(T(s)\) and \(T(s')\) carries mass \(s'-s\), hence has length at least \(s'-s\). Consequently \(T(s)-s\) is nondecreasing, and \(dT=ds+dG\), where \(G\) is a positive periodic measure of mass \(\pi-m\) per period. This construction holds for any measurable density by the generalized inverse of its continuous cumulative distribution; flat pieces of the latter are precisely jumps of the inverse. Values at quantile jumps do not affect integrals with respect to \(ds\).

For almost every \(s,t\) with \(0<s,t<m\), the oriented target-circle arc is
\[
 \ell(s,t)=T(s+t)-T(s)=t+G((s,s+t]),
 \qquad t\le\ell(s,t)\le\pi-m+t.
\]
Its sine agrees with the sine of the unoriented shortest target-circle distance. Write
\[
 \nu=G/(\pi-m),\qquad \beta(s,t)=\nu((s,s+t]).
\]
Intervals here are on the source mass circle. Concavity of sine on \([0,\pi]\) gives
\[
 \sin\ell(s,t)\ge (1-\beta(s,t))\sin t+
                     \beta(s,t)\sin(m-t). \tag{10}
\]
Each fixed source point belongs to a length-\(t\) arc for exactly a measure \(t\) of starting points. Thus \(\int_0^m\beta(s,t)\,ds=t\). The double integration of (10) over \(s,t\) gives
\[
 {\cal E}(g)\ge
 \int_0^m[(m-t)\sin t+t\sin(m-t)]dt=2(m-\sin m).
\]

There is also a uniform positive chord-gap bound when \(m\le3\pi/4\):
\[
 \sin(t+\beta(\pi-m))-
 (1-\beta)\sin t-\beta\sin(m-t)\ge c\,\beta(1-\beta)
 \tag{11}
\]
for \(0\le t\le m\) and \(0\le\beta\le1\). Indeed each chord interval \([t,\pi-m+t]\) has length at least \(\pi/4\). The normalized gap divided by \(\beta(1-\beta)\) extends continuously at \(\beta=0,1\), where its values are the strict endpoint tangent-minus-secant gaps. The strict concavity of sine on every interval of positive length in \([0,\pi]\) makes these values and the inner values positive. Compactness over all endpoint pairs at least \(\pi/4\) apart proves a positive uniform lower bound, including the limit \(m=0\).

Let \(U,V\) be independent with law \(\nu\). For fixed \(t\), integration of \(\beta(1-\beta)\) over \(s\) is the expected measure of starting points whose length-\(t\) arc contains \(U\) but not \(V\). For fixed \(U,V\), this is
\[
 \min\{d_m(U,V),t,m-t\}, \tag{12}
\]
as is verified by translating the first point to zero and intersecting the two length-\(t\) intervals of allowed starting points. In particular for \(m/4\le t\le3m/4\), it is at least \(d_m(U,V)/2\), since \(d_m\le m/2\). Thus (11) gives
\[
 {\cal E}(g)-2(m-\sin m)\ge c' m\iint d_m(u,v)\,d\nu(u)d\nu(v). \tag{13}
\]
Choose a point \(s_0\) on the mass circle with \(\int d_m(u,s_0)\,d\nu(u)\) at most the double integral on the right of (13); averaging shows one exists.

For each \(u\), choose a shortest oriented arc between \(s_0\) and \(u\), deterministically choosing one in the antipodal tie. There is a periodic signed interval indicator \(\psi_u\) of that arc satisfying \(D\psi_u=\delta_u-\delta_{s_0}\) and \(\int|\psi_u|=d_m(u,s_0)\): use the indicator of the forward arc from \(u\) to \(s_0\) if that arc is shortest, and minus the indicator of the other forward arc otherwise. The choices are measurable. The periodic function
\[
 H=(\pi-m)\int\psi_u\,d\nu(u)
\]
has derivative \(G-(\pi-m)\delta_{s_0}\) and \(L^1\) norm at most \((\pi-m)\int d_m(u,s_0)d\nu(u)\). Let \(T_0\) be a quantile lift with derivative \(ds+(\pi-m)\delta_{s_0}\). It pushes \(ds\) to an interval of length \(m\), since it runs with unit slope except for a single periodic gap. By adjusting its additive constant, \(T-T_0=H\) almost everywhere. The coupling by the same \(s\) has cost bounded by \(\int|H|\). Now (13) and \(\pi-m\le\pi\) prove (9). QED

## 4. Alignment of the two half-circle profiles

Let \(m_\pm=\int g_\pm\); their sum is \(P\). The function \(e(m)=2(m-\sin m)\) is convex on \([0,\pi]\). From (6)–(8),
\[
 4\Delta =
 [{\cal E}(g_+)-e(m_+)]+[{\cal E}(g_-)-e(m_-)]
 +e(m_+)+e(m_-)-2e(P/2). \tag{14}
\]
Every term is nonnegative. In particular, if \(0<m_\pm\le3\pi/4\), Lemma 1 gives intervals \(I_\pm\) with circular transport cost at most \(4C\Delta/m_\pm\).

We record a deterministic alignment consequence. Suppose after a choice of the normal-angle cut that
\[
 m_\pm\ge c_0P,\qquad m_\pm\le3\pi/4,\qquad
 I_\pm\subset [\eta,\pi-\eta], \tag{15}
\]
with fixed \(c_0,\eta>0\). Then
\[
 d(K,L_P)\le C_{c_0,\eta}\Delta/P. \tag{16}
\]
Indeed, if the target point belongs to \([\eta,\pi-\eta]\), ordinary distance on \([0,\pi]\) is at most \(\pi/\eta\) times circular distance: in the wrap case the latter is at least \(\eta\). The interval comparison thus holds in ordinary distance with cost \(C\Delta/P\) for each half.

The complex moment in (5) is 1-Lipschitz for ordinary distance. If \(c_\pm\) are the ordinary interval centers,
\[
 |2\sin(m_+/2)e^{ic_+}-2\sin(m_-/2)e^{ic_-}|
 \le C\Delta/P. \tag{17}
\]
Since the derivative of \(2\sin(m/2)\) is bounded below on \([0,3\pi/4]\), the radial part gives \(|m_+-m_-|\le C\Delta/P\). The angular part gives
\[
 |c_+-c_-|\le C\Delta/P^2,
\]
using \(2\sin(m_\pm/2)\ge cP\), the preceding radial estimate and \(|c_+-c_-|\le\pi\). Hence one can translate the second interval to have the same center as the first at cost at most \(m_-|c_+-c_-|\le C\Delta/P\), on the full \(2\pi\) circle. Now replace the two intervals by the equal-length intervals of length \(P/2\) with that common center (antipodal on the full circle). Their total mass is unchanged; the mass removed from the larger interval equals that added to the smaller, at most \(|m_+-m_-|/2\). Transport this excess over distance at most \(\pi\), keeping the common pieces fixed. The resulting full curvature measure is that of a lens of perimeter \(P\). Its distance in \(W_1\) from \(f\,d\theta\) on the full normal circle is at most \(C\Delta/P\).

For clarity, support-function inversion converts this transport estimate into Hausdorff distance without losses. There is a periodic bounded Lipschitz function \(G\) with
\[
 (D^2+1)G=\delta_0-\pi^{-1}\cos\theta.
\]
For example, on \(0<\theta<2\pi\) use
\(A\cos\theta+B\sin\theta-\theta\sin\theta/(2\pi)\); its value matches at the endpoints and the jump of its derivative is one. Constants \(A,B\) may be chosen to make its first harmonics vanish. The difference of the two curvature measures has zero first harmonics by (3). Hence its convolution with \(G\) solves the support-function difference equation, and differs from the actual support-function difference by a first harmonic, which is exactly a translation. For any coupling \(\gamma\) of the two curvature measures,
\[
 \sup_\theta\left|\int [G(\theta-u)-G(\theta-v)]d\gamma(u,v)\right|
 \le {\rm Lip}(G)\int d_{2\pi}(u,v)\,d\gamma.
\]
Taking the infimum and recalling the support formula for Hausdorff distance proves (16).

## 5. Uniform endpoint estimate at small perimeter

We prove \(d(K,L_P)\le C\Delta/P\) for all sufficiently small positive \(P\). Always \(d(K,L_P)\le P\) by translating one point of each body to the same point, since each has diameter at most \(P/2\). Thus if \(\Delta\ge cP^2\) for any fixed positive \(c\), the desired estimate follows with constant \(1/c\).

Suppose now \(\Delta<cP^2\) with \(c\) to be chosen absolutely small. By (7), \(|L_P|\le C_1P^3\); hence \(|K|\le cP^2+C_1P^3\). Choose a diameter segment of \(K\) horizontally, of length \(D\), and let \(W\) be the vertical width. Cauchy's planar perimeter formula yields \(D\ge P/\pi\). The triangles formed by the diameter endpoints and upper and lower vertical support points lie in \(K\) with disjoint interiors, and their combined area is \(DW/2\). Therefore
\[
 W\le 2|K|/D\le2\pi(c+C_1P)P. \tag{18}
\]
Use the horizontal normal as cut. The horizontal component of \(x'(\theta)\) equals \(-f(\theta)\sin\theta\). On each of the two half-circle arcs the horizontal coordinate varies monotonically by exactly the horizontal width \(D\); the latter equals the diameter because its endpoints lie on the horizontal axis and no projection separation can exceed the diameter. Thus \(m_\pm\ge D\ge P/\pi\). The total variation in the vertical coordinate is \(2W\), by monotonicity on the two vertical-coordinate monotonicity arcs. Therefore for each half,
\[
 \int_0^\pi |\cos\theta|g_\pm(\theta)d\theta\le2W.
\]
In particular the mass outside the central interval
\(J=[\pi/2-\pi/12,\pi/2+\pi/12]\) is at most \(2W/\sin(\pi/12)\).

Choose \(c>0\) and then \(P_0>0\) small enough so that for \(P\le P_0\) this last mass is at most \(P/(2\pi)\), and \(P_0\le\pi/12\). Hence each \(g_\pm\) has at least \(P/(2\pi)\) of its mass in \(J\). By (14) and Lemma 1, the circular transport cost to an interval \(I_\pm\) of length \(m_\pm\le P\) is at most \(C_2\Delta/P\le C_2 c P\), with \(C_2\) absolute. If the center of \(I_\pm\) on the half circle were outside \([\pi/3,2\pi/3]\), its distance from \(J\) would be at least \(\pi/12-P_0/2\ge\pi/24\). Hence the cost would be at least \(P/48\), a contradiction after choosing \(c\) sufficiently small. Consequently \(I_\pm\subset[\pi/4,3\pi/4]\), shrinking \(P_0\) if necessary. All hypotheses of (15) hold. Formula (16) proves the claimed uniform estimate.

## 6. The compact perimeter interval

We next prove \(d(K,L_P)\le C\Delta/P\) uniformly for \(P_0\le P\le\pi\). The simple diameter bound proves this whenever \(\Delta\) is above any fixed positive threshold. For small \(\Delta\), the known qualitative stability of the planar fixed-perimeter reverse isoperimetric inequality suffices to arrange the cut. One may use directly the weaker exponent of Drach–Tatarko, Theorem A. Alternatively, translate bodies into a fixed ball and use compactness and the unique-minimizer theorem: perimeter and area are Hausdorff continuous, and the limit of intersections of unit discs is again such an intersection, as follows also from the support summand identity. The limiting lens has nonzero area because \(P\ge P_0\).

Here is the exact uniform argument. If the required alignment (15) failed for arbitrarily small deficits, choose a sequence with \(P_i\to P_*\in[P_0,\pi]\) and \(\Delta_i\to0\). By the preceding qualitative stability, translate and rotate to make \(K_i\) converge to the lens \(L_{P_*}\), whose two curvature arcs center at \(\pi/2\) and \(3\pi/2\). Uniform convergence of supports implies weak convergence of curvature measures by the distribution equation \(h''+h\) and the uniform bound on their masses. All measures have densities \(\le1\), and the lens arcs stay away from the chosen cuts. Thus the half-circle densities converge weakly to the interval of length \(m_*=P_*/2\) centered at \(\pi/2\); their masses converge to \(m_*\). In particular \(m_\pm\ge P/4\) and \(m_\pm\le3\pi/4\) eventually. By Lemma 1 and (14) the half-circle transport costs tend to zero. Therefore the comparison intervals \(I_\pm\) converge weakly as measures on the half circle to the same centered interval. Their lengths converge to \(m_*>0\); compactness of the circle of centers and uniqueness of a proper interval from its measure imply their centers converge to \(\pi/2\). Since \(m_*\le\pi/2\), they lie in \([\pi/8,7\pi/8]\) eventually. This contradiction proves that a uniform positive deficit threshold exists for (15) with \(c_0=1/4,\eta=\pi/8\), after rigidly aligning \(K\) with a suitable lens.

Applying (16) below that threshold and the diameter bound above it proves the compact-interval estimate. Combined with §5, this establishes both bounds
\[
 d(K,L_P)\le C\min(P,\Delta/P),\qquad0<P\le\pi. \tag{19}
\]

## 7. Exact dual reduction and sharpness

The unit-ball duality in §2 gives \(h_{K^1}(-u)=1-h_K(u)\). Consequently
\[
 P(K^1)=2\pi-P(K),\qquad
 |K^1|=\pi-P(K)+|K|.
\]
The area identity follows from \(A=\frac12\int h(h''+h)\), using \(h_{-K^1}=1-h_K\) and \(\int h_K=P\). In the plane, the dual of the lens is again a lens: its curvature density is the reflected complement of the two antipodal normal arcs, hence two antipodal arcs of length \(\pi-P/2\). Thus the absolute area deficit is unchanged under duality. The support identity also preserves Hausdorff distance exactly, including the infimum over rigid motions: translating \(K\) by \(a\) translates \(K^1\) by \(a\), and rotations and reflections commute with taking the dual. The difference of support functions under duality is the negative antipodal difference. Thus (19) applied to \(K^1\) proves (1) for \(\pi\le P<2\pi\). Scaling \(r\) gives the stated result, since the distance, perimeter and area scale by \(r,r,r^2\).

For relative deficit, \(\Delta\le\varepsilon |L_P|\le\pi r^2\varepsilon\), and \(\min(q,\Delta/q)\le\sqrt\Delta\). This proves (2).

The sharpness obstruction was already identified by Drach–Tatarko. In normalized radius \(r=1\), take the round disc \(K_\delta=B(0,1-\delta)\) for \(\delta\downarrow0\). It is a unit-ball body with perimeter \(P=2\pi(1-\delta)\). Formula (7) gives
\[
 |K_\delta|-|L_P|=\pi\delta^2+O(\delta^3),\qquad
 |K_\delta|/|L_P|-1=\delta^2+O(\delta^3).
\]
The circumradius of \(K_\delta\) is \(1-\delta\), whereas the circumradius of \(L_P\) is \(\sin(P/4)=\cos(\pi\delta/2)\). Circumradius is invariant under rigid motions and 1-Lipschitz in Hausdorff distance. Therefore
\[
 d(K_\delta,L_P)\ge\cos(\pi\delta/2)-(1-\delta)
 =\delta+O(\delta^2).
\]
No exponent larger than \(1/2\) can hold uniformly. This is precisely the endpoint obstruction in the source question, not a new sharpness example. The new conclusion is the matching uniform upper bound and the stronger estimate (1), which also gives linear stability at every compact interval of nondegenerate perimeters.

## References and scope

Kostiantyn Drach and Kateryna Tatarko, *Stability of reverse isoperimetric inequalities in the plane: Area, Cheeger, and inradius*, [arXiv:2410.06096](https://arxiv.org/abs/2410.06096), published in Bulletin of the London Mathematical Society, [doi:10.1112/blms.70292](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/blms.70292). Actual source §2.3 explicitly proposes \(1/2\) as the optimal exponent of the fixed-perimeter relative-area statement; Theorem A establishes \(1/4\). The existing reverse area minimization and its uniqueness and qualitative stability are credited to this literature. We use only its qualitative stability (in §6); no dependence on the new higher-dimensional lens stability results is necessary.

The proof is exclusively planar; the sign cancellation in (6) and the sine rearrangement exploit the two-dimensional curvature-angle representation. No higher-dimensional fixed-perimeter interpretation is claimed.
