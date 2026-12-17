# The full capillary profile on a rectangular two-torus and the three large-bulk double-bubble phases

## Abstract

For a bridge with one finite volume and two opposite bulk ends on a rectangular two-torus times a line, we obtain the entire minimum area profile and all minimizers. The finite chamber is a spherical lens, a wrapped planar lens or a slab, with two explicit transitions. The first comparison uses a one-dimensional calibration and concavity of a transform of the lens sectional area. In the difficult case of a monotonized footprint wrapping both periods, we control not just its level areas but their imbalance across a diagonal. A quadratic potential in this second variable gives a calibrated lower bound, certified by fixed-point inequalities over full rectangles. This also computes the leading exceptional-volume fraction in the long-torus Double Slab problem.

## Statement

Write \(N=(\mathbb R/\ell_1\mathbb Z)\times(\mathbb R/\ell_2\mathbb Z)\), \(0<\ell_1\le\ell_2\), \(B=\ell_1\ell_2\), and
\[
 s=\frac{\sqrt3}{2},\qquad D=\frac{2\pi}{3}-s,\qquad
 W=\frac{5\pi}{12},\qquad
 a_b=\frac{64D^3}{729W^2}\ell_1^3,\qquad a_0=\frac{\ell_1\ell_2^2}{4D}.
\]
All interfaces have unit cost, counted once. Use the thickness problem of [E]:
\[
 \Phi(w)=\int_{\{w>0\}}\big(\sqrt{4+|\nabla w|^2}-1\big)\,dy
                       +|D^s w|(N),\qquad
 F(a)=\inf_{w\in BV(N),\,w\ge0,\,\int_N w=a}\Phi(w).
\]
Here \(D^s w\) denotes the singular part of the distributional derivative. In a bridge on \(N\times\mathbb R\) the two different bulk labels are pure below and above a bounded axial window, and the only prescribed volume is \(a\) for the third label. The minimum bridge area is \(B+F(a)\).

**Theorem.** For \(a>0\),
\[
           \boxed{F(a)=\min\{3W^{1/3}a^{2/3},\ 2\sqrt{D\ell_1 a},\ B\}.}
\]
Each term attaining this minimum gives its corresponding geometry and there are no others. They are, in increasing mass order:

* Spherical lens, \(a\le a_b\): take (1) below with \(R=(a/W)^{1/3}\) and \(d\) the distance to a fixed point of \(N\).
* Wrapped planar lens, \(a_b\le a\le a_0\): take (1) with \(R=\sqrt{a/(D\ell_1)}\) and \(d\) circular distance to a fixed point on the long base circle, allowing either choice for a square.
* Constant thickness \(w=a/B\), \(a\ge a_0\).

The formula for both lenses is
\[
 w(y)=
 \begin{cases}
 2R\big(\sqrt{1-(d/R)^2}-1/2\big),& d<sR,\\
 0,& d\ge sR .
 \end{cases}                                                        \tag{1}
\]
Every minimizing bridge has its finite chamber centered on one horizontal plane with the indicated thickness, and the two bulks fill the regions above and below it, meeting on that same plane on zero fibers. All set equalities are modulo null sets.

On \(N\times(\mathbb R/h\mathbb Z)\), for \(a+b+c=Bh\), if \(a\) lies in a fixed compact subinterval of \((0,\infty)\) and \(b,c\) are sufficiently large depending on that interval and \(N\), the minimum is \(2B+F(a)\). Every minimizer consists of one of the indicated bridges and an opposite flat bulk transition, and each listed minimizing geometry occurs. Moreover for \(b,c\) above a fixed bound depending only on \(N\), the Double Slab of area \(3B\) is strictly suboptimal exactly for \(0<a<a_0\), and is the only minimizing geometry for \(a>a_0\). At \(a=a_0\) the only additional geometry replaces one of the two bulk transitions by the wrapped lens. For the normalized Lebesgue fraction of the full volume simplex where the Double Slab is strictly suboptimal,
\[
 \boxed{\displaystyle
    \theta_h=\frac{3\ell_2}{2D\,h}+O(h^{-2})\qquad(h\to\infty).}       \tag{2}
\]
The all-mass statement concerns bridges; the finite-torus profile identification uses the indicated bulk hypotheses. We do not treat arbitrary skew periods or the full cubic phase diagram.

## 1. Trials and reduction to a monotone graph

The existence, boundedness, exact bridge identity, monotonicity and constant-only assertion strictly above the plateau onset are from [E, §§1–4]. For the trials, the lens in three dimensions is a scaled intersection of two unit balls with centers \(\pm e_{\rm vertical}/2\), of volume \(WR^3\) and excess area \(3WR^2\) (two spherical caps less the common footprint). Per unit wrapped length the planar lens has area \(DR^2\) and excess length \(2DR\), by the analogous circular segments. Solving for the crossings gives exactly the winning intervals above. Indeed \(a_b<0.1\ell_1^3<0.2\ell_1\ell_2^2<a_0\), using \(1.22<D<1.23,\ 1.30<W<1.31\). In their winning ranges the spherical radius is less than \(0.43\ell_1\), and the wrapped radius is at most \(\ell_2/(2D)\); thus both footprints fit strictly. The constant is always admissible. We need prove the lower bound and equality cases only up to \(a_0\).

Scale all lengths by \(1/\ell_2\) and keep the names of the rescaled quantities, so \(\ell_2=1\). Set
\[
 a_*=\frac1{4D},\quad \bar a=a/B=a_*\,\tau^2,\quad
 \tau=\sqrt{a/a_0}\in(0,1],\qquad P=\Phi(w)/B\le\tau.                \tag{3}
\]
Here \(w\) minimizes, and the last inequality uses the wrapped trial, which fits throughout this interval.

**Graph regularity.** For the centered minimizing bridge [E, §3] gives compact smooth upper free sheets of common constant mean curvature (sum convention), with boundary on the plane at outward vertical normal component \(1/2\), and smooth triple curves there. On the upper sheets the component \(v=\nu\cdot e_{\rm vertical}\) is nonnegative by the subgraph property: the vertical derivative of the indicator in the upper open half is nonpositive. A sheet without boundary would be horizontal. Indeed the height Laplacian is minus mean curvature times \(v\), and \(v\) is positive at a height maximum, so integration first gives zero mean curvature and then constant height. Such a sheet projects onto the whole base and forces full support. If the support has area \(B\), (3) already implies a constant thickness.

On each remaining sheet the Euclidean translation Jacobi identity gives
\(\Delta_\Sigma v+|\mathrm{II}|^2v=0\), by differentiating mean curvature under vertical translations. Hence \(v\ge1/2\) by the minimum principle. Projection is locally a graph, including at contact. No two positive heights can occur above a base point, by local graph transversality and the subgraph property on almost every neighboring fiber. The same argument excludes a contact branch below a positive one. Consequently there is a continuous representative of \(w\), smooth on \(U=\{w>0\}\) and up to its smooth contact boundary from inside, extended by zero outside. Locally this follows by the graph charts and their one-sided continuation at the projected triple curves; compactness excludes extra sheets accumulating outside those charts. In particular \(|\nabla w|\le2\sqrt3\), as \(w\) is twice the height. It is Lipschitz with no singular gradient.

**Polarization.** Polarize in either circle coordinate by reflection fixing two antipodal points, putting the larger value on the side containing 0 in its interior. Equivalently put it on the side with larger cosine of \(2\pi\) times that coordinate divided by its period. Integrals of functions of \(w\) and of functions of the absolute coordinate derivatives are preserved by the pairwise max-min operation, since on the equality set the compared gradients agree a.e. Thus each polarization is still a minimizer and the gradient bound persists, including across the fixed lines because the two functions agree there.

The uniform closure of the iterates starting at any minimizing \(w\) is compact by the mass and Lipschitz bounds. Every limit is minimizing by lower semicontinuity. This closure is stable under each polarization by uniform continuity of the operation. In it maximize the integral of the thickness times the sum of the two coordinate cosines. Any strictly inverted pair with different coordinate cosines would give a strict increase, by continuity. Any two points of one circle with different cosines can be paired by the corresponding reflection. Therefore this representative is even and nonincreasing in each absolute coordinate, with equal-cosine ties by continuity. We use it for the lower bound. In §7 we recover all the original minimizers without assuming equality rigidity for a limiting rearrangement.

## 2. A sharp sectional comparison when one seam is missed

Interchange the coordinate names for this section if necessary. For the nonconstant monotonized graph suppose \(w=0\) on the seam opposite zero in the \(y\) circle and let \(\ell\) denote the period of \(x\). Write \(f(x)=\int w(x,y)\,dy\), a Lipschitz periodic function. For \(0\le u\le s\) set
\[
 D(u)=2(1-u^2)\arccos\left(\frac1{2\sqrt{1-u^2}}\right)-\sqrt{s^2-u^2},
 \qquad U(u)=D(u)/D .
\]
Thus \(D(0)=D\). These are sectional areas of the unit three-dimensional lens at horizontal coordinate \(u\), by the area of the intersection of two disks of radius \(\sqrt{1-u^2}\) at center distance one. In particular \(\int_0^s U(u)\,du=W/(2D)\). The function \(U\) decreases strictly from 1 to 0 as seen also from the derivative below.

At almost every \(x\) the integral over the positive part of that \(y\)-fiber of the energy integrand is at least
\[
                        u|f'(x)|+2\sqrt{D(u) f(x)}                 \tag{4}
\]
for any \(u\in[0,s]\). To prove it choose the sign of \(u\) to agree with \(f'\) in the linear pairing. On each positive interval in the cut circle, of half-length \(l\) and centered coordinate \(y'\), pair the gradient with \((\pm u,-b y'/l)\), \(b=\sqrt{s^2-u^2}\). Add the dual term \(2\sqrt{1-u^2-b^2(y'/l)^2}-1\). This is a lower bound by the vector Cauchy–Schwarz inequality. Integration using zero endpoint values leaves, besides the first-coordinate term, \(b f_j/l +lD(u)/b\ge 2\sqrt{D(u)f_j}\) for interval mass \(f_j\). Sum over intervals, using zero gradient a.e. on the zero set; the endpoint \(u=s\) follows by continuity.

Put
\[
 r=\sqrt{\min f},\quad R=\sqrt{\max f},\quad d=r+R,\quad p=4rR/d^2 .
\]
Choose \(u=u(f)\) by
\(\sqrt{U(u)}=(f+rR)/(d\sqrt f)\), with zero right side at \(f=0\). This ratio belongs to \([0,1]\) by \((\sqrt f-r)(R-\sqrt f)\ge0\). Both arcs of the \(x\)-circle from a minimum to a maximum contribute at least \(\int_{r^2}^{R^2}u(f)\,df\) to the integrated derivative term, by the chain rule for a primitive; the constant case is immediate. Hence
\[
 \Phi(w)\ge \frac{2\sqrt D}{d}(a+\ell rR)+2d^2 J(p),\qquad
 J(p)=\int_0^s\sqrt{U(u)\,(U(u)-p)_+}\,du .                       \tag{4a}
\]
Indeed in layer cake at threshold \(u\) the allowed \(\sqrt f\) range is between the roots of \(z^2-d\sqrt{U(u)}\,z+rR\le0\), within \([r,R]\); the difference of the squared roots is exactly the integrand times \(d^2\) when the roots exist.

**Strict chord bound.** We claim
\[
                    J(p)\ge(1-p)W/(2D)
\]
with strictness for \(0<p<1\). Set \(y=u^2\), \(V(y)=1-U(\sqrt y)\), \(t=\arccos(1/(2\sqrt{1-y}))\) on \(0<y<s^2\). Differentiation gives
\[
 V'=2t/D,\qquad V''=-\frac{\cot t}{D(1-y)},\qquad
 1-V=\frac{2(1-y)}D(t-\sin t\cos t).
\]
In particular \(V\) is increasing strictly concave, \(V(0)=0\), and
\[
 (V')^2+2(1-V)V''=\frac4{D^2}(t^2-t\cot t+\cos^2t)>0
\]
by \(t\cot t\le1\) and \(\sin t<t\). For \(z=\sqrt{V(y)}\), the weight
\(w_0(z)=\sqrt{1-z^2}\,du/dz\) is strictly decreasing: its square is
\[
       \frac{V(y)}y\ \frac{1-V(y)}{V'(y)^2},
\]
a product of positive decreasing factors by the preceding inequalities. It has finite limit at 0 by \(V'(0)>0\). Now integrate the square root in (4a) in the form
\(\sqrt{U(U-p)}=\tfrac12\int_p^U \sqrt{U/(U-v)}\,dv\) when \(p\le U\). Interchanging nonnegative integrals and setting \(z=\sqrt{1-v}\,b\) gives
\[
 J(p)=\tfrac12\int_p^1\int_0^1
           \frac{w_0(\sqrt{1-v}\,b)}{\sqrt{1-b^2}}\,db\,dv .
\]
The inner integral strictly increases in \(v\), so \(J\) is strictly concave. Its values at 0 and 1 give the claim.

Equation (4a) is therefore bounded below by the convex combination, with weights \(1-p,p\), of
\[
 \frac{2\sqrt D\,a}d+\frac W D d^2\ \ge\ 3W^{1/3}a^{2/3},
 \qquad
 \frac{2\sqrt D\,a}d+\frac{\sqrt D\,\ell}2d\ \ge\ 2\sqrt{D\ell a}.
                                                                    \tag{4b}
\]
The inequalities are minimizations in \(d>0\). Since \(\ell\ge\ell_1\), this proves the desired bound in the present case. Equality requires \(p=0\) or 1.

If \(p=0\), \(f\) vanishes somewhere so we can cut both circles at zero fibers and extend \(w\) by zero in the plane, without adding area. The centered finite chamber \(E_0=\{|z|<w/2\}\) then has volume \(a\) in Euclidean three-space. For \(K\) the open unit three-dimensional lens of volume \(W\), its support function satisfies \(h_K(\nu)\le1-|\nu_z|/2\) since it lies in each of the two balls. Therefore
\[
 \Phi(w)=\int_{\partial^*E_0}(1-|\nu_z|/2)
 \ \ge\ \int_{\partial^*E_0} h_K(\nu)
 \ \ge\ 3W^{1/3}a^{2/3},
\]
using surface measure and the Wulff inequality [F]. Equality forces a translated scaled copy of \(K\).

If \(p=1\), \(f\) is constant. With \(u=0\) the pairing proof of (4) is strict in the integral unless \(w_x=0\) a.e., since dropping a nonzero \(x\) derivative strictly lowers the integrand. On each positive interval of this one-dimensional \(w\), the common graph curvature equation is
\[
             -\left(\frac{w_y}{\sqrt{4+w_y^2}}\right)'=H .
\]
At the two ends the expression in parentheses has values \(s,-s\) by contact. Thus \(H>0\) and each interval gives (1) with radius \(1/H\). Here the nonconstant graph has support of measure less than \(B\) by §1. With \(n\) intervals of this common length, \(a=n\ell D/H^2\) and \(\Phi=2n\ell D/H=2\sqrt{n\ell Da}\), so equality requires \(n=1\) and \(\ell=\ell_1\).

## 3. Wrapping both periods: geometry of level wedges

Suppose instead that the monotonized graph is nonconstant, with relative support measure \(M=|U|/B<1\), and is positive somewhere on each far seam. We derive a contradiction. Fold and rescale to coordinates \(X=2|x|/\ell_1,\ Y=2|y|\) in \([0,1]^2\), using centered circle intervals. Area in the square equals physical area divided by \(B\). Physical level lengths divided by \(B\) are **at least twice** the relative square lengths, also for each wedge separately. Indeed the length factor on each quadrant before unfolding is at least \(\ell_1/2\), and \(B=\ell_1\). In this and the following two sections all physical areas, lengths and integrals on the base are divided by \(B\), but gradients and curvatures are in the original rescaled physical metric. The positive set is a down-set containing \((0,0),(1,0),(0,1)\) but missing \((1,1)\). A corner cannot be a contact boundary point since both coordinate reflections preserve the domain and would have to preserve its nonzero normal at their common fixed point.

Use level sets \(\{w>t\}\) of area \(m=m(t)\). At a regular positive level, or at support level zero using the contact curve, denote the two diagonal wedges \(X\ge Y\) and \(Y\ge X\) by \(+\) and \(-\). Write \(m_\pm\) for **twice** the occupied area of the respective wedge and \(l_\pm\) for its relative level length. Put
\[
            m_\pm=m\pm z,\qquad p=l_++l_- .
\]
The interface is a monotone path from one side to another through a single diagonal point \((r,r)\), \(0<r<1\). Indeed the down-set has interval sections anchored at zero, with nonincreasing ends. Its interior boundary is their descending graph including vertical segments at jumps. On each face the regular curve meets transversely by reflection, and corners are excluded as above (at a regular positive level the gradient would vanish there). Along the diagonal the two nonpositive gradient components cannot both be zero. This also describes the bottom boundary using the one-sided contact gradient. In particular \(r^2\le m_\pm\le2r-r^2\) by including the lower square and excluding the upper one, whence
\[
 |z|\le m(1-m) .                                                     \tag{5}
\]
Indeed \(\sqrt{m-|z|}+\sqrt{1-m-|z|}\ge1\).

For a wedge, swap coordinates if necessary to put it in \(X\ge Y\). If its path starts on \(Y=0\), call the type corner and set \(u_i=m_i,\ r_i=r\). If it starts on \(X=1\), call the type hole and take \(u_i=1-m_i,\ r_i=1-r\): change to \((1-Y,1-X)\) and take the complement. In both cases, for any \(0\le q\le1\),
\[
 l_i\ \ge\ K(q)r_i+\frac{q u_i}{2r_i},\qquad
 K(q)=\int_0^1\sqrt{1-q^2v^2}\,dv-q/2.                              \tag{6}
\]
In the resulting corner coordinates the path goes from the bottom side to \((r_i,r_i)\), with \(Y\) nondecreasing and \(X\) nonincreasing. Pair its displacement with \((-qY/r_i,\sqrt{1-q^2Y^2/r_i^2})\). Integration by parts using \(\int(X-Y)\,dY=u_i/2\) gives (6), also for horizontal or vertical subarcs.

For two like types use \(q=1/\sqrt2\), \(K(q)=\pi/(4\sqrt2)\), and minimize the sum of a linear and inverse-linear term. For mixed types take \(q=0\). Thus
\[
                  p\ge p_0(m)=\min(\sqrt{\pi m},1,\sqrt{\pi(1-m)}).
                                                                        \tag{7}
\]
At the bottom both types are holes. There \(p^2\ge\pi(1-M)\); more generally, assigning the larger \(q_1\) to the larger hole in (6), for \(1\ge q_1\ge q_2\ge0\),
\[
 p^2\ge 2(K(q_1)+K(q_2))
       \big((q_1+q_2)(1-M)+(q_1-q_2)|z(M)|\big).                    \tag{8}
\]
Here and below the argument of \(z\) denotes mass \(m\), not height \(t\).

## 4. Flux and bottom restrictions

On the original base set
\[
 v=\frac2{\sqrt{4+|\nabla w|^2}},\quad
 \alpha=\sqrt{1-v^2},\quad
 T=-\frac{\nabla w}{\sqrt{4+|\nabla w|^2}} .
\]
The upper graph equation is \(\operatorname{div}T=H\) on \(U\), and \(T=s\nu_U\) on its boundary. Therefore \(H>0\) and
\[
 Hm=\int_{\partial\{w>t\}}\alpha\,dL,\quad HM\ge2s\,p(0),\quad
 H\bar a=2\int_U(1/v-v),\quad P=2\int_U1/v-M,                           \tag{9}
\]
where length \(dL\) is physical divided by \(B\) and \(p(0)\) denotes bottom relative length. The relation for \(H\bar a\) is integration by parts with \(w\).

The critical set of \(w\) inside \(U\) has area zero: the derivative of its smooth gradient vanishes a.e. on the gradient's zero set by differentiation at density points, which would contradict \(H>0\). The positive levels are regular for a.e. \(t\) by Sard. Coarea with the inverse gradient then shows that \(m(t)\) is absolutely continuous from \(M\) to 0, and the same holds for \(m_\pm\). It is strictly decreasing up to the maximum since intermediate open height intervals have nonempty open preimage. The wedge masses are nondecreasing functions of \(m\) with sum \(2m\); in particular \(z(m)\) is 1-Lipschitz and (5) extends by continuity. Integrals over increasing mass may equivalently be taken against the distributions of \(w\) in the two wedges, with the factor \(1/2\) for \(dm_\pm\).

By the like-type bottom bound, (9), Cauchy–Schwarz and \(P\le\tau\), writing \(b_*=M/\tau\le1\),
\[
 HM\ge\sqrt{3\pi(1-M)},\qquad
 \tau H a_*\le 1+b_*-\frac{4b_*^2}{1+b_*}\le 2(1-b_*).             \tag{10}
\]
Indeed \(2\int_U 1/v\le\tau+M\), giving \(2\int_U v\ge4M^2/(\tau+M)\). It follows \(HM\le 2b_*(1-b_*)/a_*<2.5\), hence \(M>1-6.25/(3\pi)>1/3\). Also \(HM\le 2(1-M)/a_*\) implies \(4(1-M)\ge3\pi a_*^2>0.36\). Thus \(M<0.91\) and \(0.8<H<8\).

We use a version of the integrated flux comparison in [O], with the graph slope and capillary cost retained. For \(0.7\le\lambda\le0.8\) write
\[
 Q_\lambda(v)=\lambda v+(1-\lambda)/v,\qquad
 v_*=\sqrt{\max\left\{\frac{1-\lambda}{\lambda},
                         1-\left(\frac{Hm}{2p_0(m)}\right)^2\right\}} .
\]
Then
\[
 P\ \ge\ \lambda H\bar a+\int_0^M (2Q_\lambda(v_*)-1)\,dm .               \tag{11}
\]
In fact on each regular level let \(J=Q_\lambda(v_*)\le1\). For \(0<x\le s\) the function
\[
 F_J(x)=\frac{1-\lambda x^2-J\sqrt{1-x^2}}x
\]
is convex since \(x^3 F_J''=2-J(2-3x^2)/(1-x^2)^{3/2}\ge0\) (the ratio is nonincreasing from 2). The mean of \(\alpha\) in physical arclength is at most \(Hm/(2p_0)\) by (7), (9). At that mean \(F_J\) is nonnegative by minimizing \(Q_\lambda\) on the allowed interval for the corresponding vertical component. Hence its level integral is nonnegative. The coarea density of \(2(Q_\lambda(v)-J)\) is precisely \(F_J(\alpha)\), using \(|\nabla w|=2\alpha/v\). Integrating and using (9) proves (11).

The first certificate, detailed in §6, uses (8)–(11) to imply
\[
 0.945<\tau\le1,\quad 0.620<M<0.830,\qquad
       M+|z(M)|\le A\ \text{on the corresponding row below}.          \tag{12}
\]
The last two columns give the parameters for the next estimate. All displayed decimals are exact.

| bottom mass interval | \(A\) | \(c\) | schedule |
|---|---:|---:|---:|
| 0.620–0.680 | 0.784 | 2.910 | 0 |
| 0.680–0.700 | 0.807 | 2.600 | 0 |
| 0.700–0.720 | 0.825 | 2.430 | 0 |
| 0.720–0.730 | 0.832 | 2.320 | 0 |
| 0.730–0.740 | 0.838 | 2.240 | 0 |
| 0.740–0.750 | 0.843 | 2.170 | 0 |
| 0.750–0.760 | 0.847 | 2.090 | 2 |
| 0.760–0.770 | 0.850 | 2.020 | 2 |
| 0.770–0.780 | 0.852 | 1.950 | 1 |
| 0.780–0.790 | 0.854 | 1.880 | 1 |
| 0.790–0.800 | 0.854 | 1.790 | 1 |
| 0.800–0.815 | 0.854 | 1.680 | 1 |
| 0.815–0.830 | 0.854 | 1.570 | 1 |

## 5. A second state variable and an exact differential

Fix the row containing \(M\). The entire nested path satisfies
\[
                |z(m)|\le\min\{m(1-m),A-m\}                         \tag{13}
\]
by (5), (12) and monotonicity of each wedge mass. The advantage of retaining \(z\) is that the minimizing perimeter shape in (7) can change with \(m\), whereas the actual two wedge masses must follow a single path.

For slopes \(0\le d\le2\sqrt3\) and \(\rho\ge0\),
\[
 \sqrt{4+d^2}\ge \rho d+G(\rho),\quad
 G(\rho)=\begin{cases}2\sqrt{1-\rho^2},&\rho\le s,\\
                         4-2\sqrt3\,\rho,&\rho\ge s.
         \end{cases}
\]
This follows by minimizing the difference on that slope interval. The inverse is decreasing and concave:
\[
       L(g)=G^{-1}(g)=
           \begin{cases}\sqrt{1-g^2/4},&1\le g\le2,\\
                         (4-g)/(2\sqrt3),&g\le1 .
           \end{cases}                                               \tag{14}
\]
In particular slopes beyond the ordinary unit dual range cost no unsupported extrapolation.

Take a nonnegative continuous piecewise linear \(k(m)\), zero up to \(0.320\), and write \(j=k'\) on each piece. Take a bounded piecewise smooth \(b(m)\) that may jump at the mesh points. Put
\[
 g_\pm=b(m)-jz^2/2\mp k(m)z,\qquad \rho_\pm=L(g_\pm).
\]
The second certificate supplies such \(k,b\) satisfying on the entire row domain (13), for \(0<m\le M\) within each mesh piece and all types,
\[
 g_\pm\le2,\quad \rho_+ l_+ +\rho_- l_-\ \ge\ cm/2,                 \tag{15}
\]
and for every terminal \(M\) on the row
\[
  c\bar a+\int_0^M(b(m)-1)\,dm-\frac{k(M)}2(A-M)^2>\tau.                     \tag{16}
\]
To see why this suffices, pair the slope in each wedge with \(\rho_\pm\). The coarea integral of the slope terms is at least \(\int_0^\infty c m(t)\,dt=c\bar a\), since the normalized physical lengths are at least \(2l_\pm\). The remaining terms integrate in increasing mass with the identity
\[
 \tfrac12\sum_{\pm}(g_\pm-1)\,dm_\pm
         =(b(m)-1)\,dm-d\big(k(m)z(m)^2/2\big).
\]
This uses only absolutely continuous functions of \(m\) in the differentiated potential. The jumps of \(b\) present no issue, and the lower endpoint term vanishes. Thus \(P\) is bounded below by the left side of (16), by (12) and nonnegativity of \(k\). This contradicts (3). It remains to justify the two finite certificates.

## 6. Certificate and coverage proof

Use the companion `verify.py` (Python 3.10 or later with NumPy, assertions enabled). Run `python3 verify.py`; the expected transcript is `replay.txt`. This is an exhaustive inequality certificate, not a finite-level approximation to the graph problem. The only role of floating arithmetic in the proof is proposing witnesses. The parameters actually used for the estimates are integers, checked without trusting an optimum or any floating tolerance.

**Common arithmetic.** The integer scale is \(Q=10^8\); arrays represent multiples of \(1/Q\) unless a different scale is indicated. Floor and ceiling are directed, including on negative inputs. The square root routine checks both bounding squares. The code verifies
\[
 3.14159265<\pi<3.1415926536,\quad a_*>0.20352179,\quad
 2\sqrt3<3.46410162
\]
using Machin's identity, alternating sums and integer squares. For \(q=i/1000,\ 0\le i\le1000\), it tabulates lower bounds for \(K(q)\) by the 4000-panel trapezoid rule for the concave integrand in (6), with each root rounded down. The sample arguments \(qv\) lie on the exact integer mesh. Positivity of every table entry is checked.

**Bottom test** (`pressure`). Partition \(H\) into the 14400 intervals \([i,i+1]/2000\) from 0.8 to 8. For \(\lambda=0.800,0.765,0.729,0.700\), the integrand in (11) is positive and nonincreasing in \(m,H\): indeed
\[
       (m/p_0)^2=\max\{m/\pi,m^2,m^2/(\pi(1-m))\}.
\]
Take the upper pressure endpoint in the integral. To compare (11) to \(P\le\tau\), add \(1-\tau\) to its lower bound and test against 1. For the resulting nonintegral term use the minimum of
\[
                 1-\tau+d\tau^2,\qquad
      d=\lambda H_{\rm lower}\,(0.20352179)
\]
over \([0,0.945]\) for the first pass and \([0,1]\) for the second. Round \(d\) down and evaluate at the upper endpoint or the interior critical point \(1/(2d)\) as applicable, rounding the value down. Sum on the right mesh \(m=j/5000\) through 0.91. More precisely the squared ratio \((m/p_0)^2\) is rounded up, then so is its product with \(H_{\rm upper}^2/4\). Round the square root of the nonnegative part of one minus this value down. If this lower estimate is demonstrably at least \(\sqrt{(1-\lambda)/\lambda}\), evaluate \(2Q_\lambda-1\) downward there by monotonicity. Otherwise use the global lower bound \(4\sqrt{\lambda(1-\lambda)}-1\), rounded down. These choices give nondecreasing prefix lower tests for (11), each strictly below the true lower expression at that prefix because the \(a_*\)-bound is strict and \(H,\tau>0\).

For each pressure interval the first mass endpoint with maximum lower test at least 1 is therefore an upper bound on the possible \(M\); if none, use \(0.9102\) by (10). In the code this is one mesh step beyond the count of endpoints passing the strict test below 1. Compare \((H_{\rm upper}M)^2/3\), rounded up, to \(\pi(1-M)\) rounded down at that bound. For the first pass this rules out every pressure interval, proving \(\tau>0.945\). For the second pass clip the bound to 0.620 for the small-mass exclusion. For the large-mass exclusion use the bound itself whenever it reaches 0.830. Contradiction there implies contradiction at all smaller \(M\) under test by monotonicity.

Next clip that upper bound to the right endpoint of each row, skipping intervals not reaching its left endpoint. If \(M+|z(M)|>A\), replace \(|z(M)|\) in (8) by \(A-M\). For each of the thirteen tabulated pairs \(q_1,q_2\) in the code, this right side decreases with \(M\); its comparison with \((H_{\rm upper}M)^2/3\) at the clipped upper bound is conservative. At least one comparison (including the ordinary \(\pi(1-M)\) one) gives a strictly positive exclusion gap in every case. After the first-pass gap, the next thirteen output lines give row minima of these maximum gaps in integer units. This proves (12).

**Potential construction.** For \(0<m\le0.320\), take \(k=j=0\) and \(b=G(cm/(2p_0))\), so (15) follows from (7). For (16) add \(1-\tau\) and compare to 1 as before. Use the minimum of \(1-\tau+d\tau^2\) on \([0.945,1]\) with \(d=c\,(0.20352179)\) rounded down, evaluating at the clipped critical point and rounding down. The function `initial` includes this constant and uses a downward right Riemann sum of step \(1/10000\) here, checking that the first branch of \(G\) suffices. For larger \(m\), up to the row's right endpoint, the mesh step is \(1/1000\). On each interval choose \(j\) by `jets`: the two short lists give successive right endpoints in thousandths and slope values in hundredths. Use the first list for schedule 0, the second for 1 and their mean for 2. Multiply by \((c/1.940)^2\) and round to the nearest \(10^{-5}\), ties upward. Integrating this constant \(j\) gives the continuous \(k\) exactly on the fixed-point scale at all mesh endpoints. The code checks \(k\ge0\).

The two endpoint values of \(b\) on each such interval specify its linear interpolation there; neighboring intervals need not agree. They are proposed by a floating search on sample imbalances with a small downward adjustment. The rigorous tests below do not use the samples as bounds. If a rectangle fails, decrease both endpoint values in the affected mass interval by 0.001 and retest all failed rectangles, requiring none left at termination. This is valid since decreasing \(b\) with \(k,j\) fixed only improves (15). The finite iteration limit is an assertion, not a fallback accepting any unresolved rectangle.

**Whole-rectangle test** (`cells`). By exchanging the two wedges it suffices to consider \(z\ge0\), retaining all four ordered type pairs. For a mass interval \([m_0,m_1]\) cover from \(z=0\) up to
\[
 \min\left\{\max_{[m_0,m_1]}m(1-m),\,A-m_0\right\}
\]
rounded up, using fifty contiguous intervals (shared interior edges rounded down). This covers (13). On each rectangle use bilinear interpolation, writing its four weights as a probability distribution on the corners \(d\). The bilinear terms in \(g_i\) are reproduced exactly. The concave quadratic error is bounded above by \(j_+(\Delta z)^2/8\), where \(j_+=\max(j,0)\) and \(\Delta z\) is the rectangle height. Inflate each corner \(g_i\) by this amount, rounding up; all inflated values must be at most 2. Evaluate \(L\) downward there by (14), obtaining \(a_{i,d}\). Concavity and decrease of \(L\) imply
\[
              \rho_i\ge\mathbb E a_{i,d}.
\]
For each type, \(u_i\) in (6) is affine and positive. The range of its four corner values is at most \(\Delta m+\Delta z\). Thus
\[
 \rho_i u_i\ge\mathbb E\!\left[
         a_{i,d}u_{i,d}
       -\tfrac14\operatorname{osc}(a_{i,d})(\Delta m+\Delta z)\right].
\]
This follows from the covariance bound by one quarter of the product of ranges, by Cauchy–Schwarz and comparison of each variance to the squared half-range about the midpoint. The code rounds each bracket down and requires all these lower products to be nonnegative.

Choose one tabulated \(q_i\) per wedge, common to the four corners, independently for each rectangle and type pair. At each corner let \(C_i\) be the downward product \(a_{i,d}K(q_i)\) and \(U_i\) the downward product of \(q_i\) with the corrected bracket above. By (6) the left side in (15) is at least the bilinear average of
\[
                  \sum_i \big(C_i r_i+U_i/(2r_i)\big).
\]
Only positivity and the relations between the \(r_i\)'s matter. When the types agree, the two radii are the same and a lower bound is
\[
               \sqrt{2(C_++C_-)(U_++U_-)}.
\]
Otherwise their sum is one, so for **any** \(\eta\le\min_i C_i\) a lower bound is
\[
                 \eta+\sum_i\sqrt{2(C_i-\eta)U_i}.
\]
The latter is the arithmetic-geometric mean inequality after reserving \(\eta\sum_i r_i\). The signs of \(\eta\) are unrestricted. The script proposes \(q_i\) and a multiplier by balancing the derivatives of the linear-plus-inverse supports at trial radii for the mean corner data. It uses only the checked table indices and the clipped integer multiplier, which may vary by corner. It requires the downward lower bound at each corner to meet \(c m_d/2\) rounded up. Averaging proves (15) on the entire rectangle; no discretization of the diagonal radius is assumed.

**Terminal test** (`checkrow`). Integrate the accepted affine \(b-1\) exactly up to each left endpoint with the accumulated result rounded down. For \(M\) anywhere in that mass interval add its full width times the minimum of zero and both endpoint values of \(b-1\). Subtract the larger endpoint \(k\) times \((A-m_0)^2/2\), rounded up. This lower bound must exceed 1 on every interval in the bottom row. In 285,250 mass-imbalance rectangles before the four type choices, the replay gives a smallest terminal excess of \(71684/10^8\). The second thirteen output lines list the rectangle counts and row minimum excesses in integer units. This proves (16).

**Integer sizes.** The Machin arithmetic, schedule generation and scalar square-root constants use Python integers. For the signed 64-bit arrays: \(Q=10^8\), \(m<1\), \(z\le1/4\), \(k<5\), \(|j|<40\), with these latter bounds checked in ordinary units. The pressure prefix sums are below \(5000Q\); the constant numerator \(2(1000-l)Q^2\) in the reciprocal term is at most \(6\cdot10^{18}\) for integer \(l=1000\lambda\). Squared pressure products are below \(64Q^2\), and the other pressure products use mesh indices at most 16000 or a scaled ratio below \(3Q\). In the rectangle tests the inflated arguments lie between \(-1\) and 3, and the inverse bounds lie between 0 and 1.5. Coefficients \(C_i,U_i\) when used in roots are between 0 and 1.5; the multiplier is within \([-2,2]\). Thus the radicands are below \(40Q^2\); squared root witnesses are checked within a \(7Q\) scale before the adjacent-square comparisons. Products involving \(jz^2\), \(j_+(\Delta z)^2\) and terminal squares are divided directionally after the first multiplication. These bounds keep intermediate array products within the signed range.

## 7. Recovering all equality cases

The preceding argument proves the stated minimum for each \(a\le a_0\) and classifies the monotonized representatives. Thus [E] gives the constant-only assertion for \(a>a_0\). Return to arbitrary periods and unnormalized areas.

**Undoing polarizations.** The formula just proved makes \(F(a)/a\) strictly decreasing, since it is the minimum of three strictly decreasing functions. Every minimizing graph therefore has connected \(U=\{w>0\}\). Otherwise split off one open component by restricting \(w\) to it and taking zero elsewhere; this remains Lipschitz by zero boundary values. The complementary part is also Lipschitz, their energies add, and the two positive masses would contradict strict subadditivity.

In fact each single polarization of a minimizer is either itself or its reflected copy. This is immediate for a constant. For a nonconstant let \(\mathcal R\) be the reflecting isometry, \(G\) the preferred open half of the base, and \(w^G\) the polarized minimizer. All three functions \(w,w\circ\mathcal R,w^G\) solve the same prescribed graph curvature equation on their respective positive sets: the constant \(H\) is determined by \(Ha=\int_U|\nabla w|^2/\sqrt{4+|\nabla w|^2}\), unchanged by polarization. The set \(D_G=(U\cup\mathcal R U)\cap G\) is connected. Indeed fold paths in \(U\) between preimages of any two points onto the closed half. The resulting compact path is in the open set \(U\cup\mathcal R U\), so one can push it slightly into the open half by compressing the reflected coordinate interval toward its midpoint, joining the endpoints back by short segments.

On \(D_G\), \(w^G=\max(w,w\circ\mathcal R)>0\). The coincidence set with either argument is relatively closed and is also open: at a coincidence point both compared functions are positive nearby, and the nonnegative difference solves a linear divergence-form elliptic equation by integration of the derivative of the graph flux along the segment of gradients. Ellipticity follows from the gradient bound. The strong minimum principle gives local coincidence. Thus one of the two arguments is the maximum throughout \(D_G\); this determines the complementary minimum as well. Iterates are therefore isometric copies in the compact group generated by coordinate translations and flips. Their monotone limit is also such a copy. This proves the full thickness classification.

**Arbitrary bridges.** Consider any minimizing bridge, with finite chamber \(E_0\), lower bulk \(E_-\) and upper bulk \(E_+\). Let \(w\) be the fiber length of \(E_0\), and \(\pi_N\) projection to \(N\). The two bounds of [E, §1] must both be equalities: the perimeter of \(E_0\) equals that of its centered version, and the bulk-bulk interface has area \(|\{w=0\}|\). In particular \(w\) is one of the Lipschitz functions just classified.

Write \((\nu_y,\nu_z)\) for the outward horizontal and vertical normal components of \(E_0\). Integrate \((\nu_y,|\nu_z|)\) on its reduced boundary and push the vector measure to \(N\). The result has density
\[
                   (-\nabla w,n(y)),
\]
where \(n\) is the count of interval endpoints on a.e. fiber, by horizontal testing and vertical BV slicing. Its length is at least \(\sqrt{4+|\nabla w|^2}\) on \(U=\{w>0\}\), since \(n\ge2\) there. The integral equals the centered perimeter lower bound when \(n=2\) on \(U\) and zero outside. Equality of perimeters therefore forces exactly this count, and equality in the vector triangle inequality: pairing with the unit direction of the displayed density, taken zero off \(U\), forces the boundary to project into \(U\) a.e. in surface measure, with
\[
                    \nu_y=-\tfrac12|\nu_z|\nabla w(y).
\]
In particular the positive fibers are single intervals with center \(\xi(y)\). The first vertical moment \(w\xi\), taken zero elsewhere, has horizontal derivative \(\xi\nabla w\): test the perimeter formula with the additional factor of height and sum the two endpoint heights by slicing. All heights are bounded. Hence \(\xi\) is locally Sobolev on \(U\) with zero gradient and is constant there because \(U\) is connected, for both the slab and the wrapped lens.

Equality in the bulk-bulk projection bound gives exactly one vertical transition on a.e. zero fiber and none on positive fibers, and this interface has zero horizontal normal component a.e. The pure ends therefore fix the lower and upper labels off the finite interval. To fix also the transition height on zero fibers, take the length \(f_-(y)\) of the lower bulk in a large fixed window \([-L_0,L_0]\) containing the entire transition. Only the lower endpoints of the finite intervals contribute to its horizontal derivative: the normals there reverse from \(E_0\), giving \(\nabla f_-=-\nabla w/2\) distributionally, with no singular part. Thus \(f_-+w/2\) is constant on \(N\), and equals \(L_0+\xi\) by its value on the positive fibers. This proves the bridge classification.

**Finite torus.** Apply [E, Theorem, parts 2–3]. On a fixed compact positive mass interval with sufficiently large bulks, the pure cuts of any minimizer give one flat bulk transition and a minimizing bridge, with no other piece of the finite label elsewhere. The preceding classification applies. Conversely, the distances from the center plane of a listed bridge to the opposite wall along the two bulk sides can be taken as \((b+a/2)/B\) and \((c+a/2)/B\), which sum to \(h\) and exceed the maximum half-height for sufficiently large bulks uniformly on the interval. This realizes the prescribed volumes. For the uniform assertion use the compact range \(a_0\le a\le b_0=\ell_1\ell_2^2/\pi\); for \(a>b_0\) use [V] with both bulks above \(b_0\) and \(h>\ell_2\); below \(a_0\) the uniform strict deficiency follows from [E, part 3]. Substituting \(a_e=a_0\) into [E, (4)] gives (2).

## Dependencies, comparison and reproduction


* [E] [Exact long-torus edge stabilization and the leading exceptional-volume coefficient](https://github.com/blakestone-x/math/blob/c3e4b7b0ed5259d71fe95f7ea0708c0bd10f5703/Square-Partitions/exact-long-torus-edge-capillarity-3456/theorem.md), §§1–6, SHA-256 `3ac69223ecd8e224bbcf62b6699de72cd2bc377811a8d10009c9ab89136d3bca`. The earlier variational coefficient and interval do not assume its present closed form.
* [F] A. Figalli, F. Maggi and A. Pratelli, [A mass transportation approach to quantitative isoperimetric inequalities](https://cvgmt.sns.it/document/456/), §1.2, the Wulff inequality (1.4) and uniqueness for finite-perimeter sets.
* [V] [The very-long-three-torus Double Slab conjecture, with sharp order of the exception set](https://github.com/blakestone-x/math/blob/ed285303758c2fc9ae8a1eaa8fbc5219e1424fba/Square-Partitions/very-long-rectangular-double-slab-conjecture-3452/theorem.md), in particular §1, (2), from [Deng–Li–Liu, Theorem 1.2](https://arxiv.org/pdf/2610.08644v3#page=2). [V] SHA-256 `dc612e732de6312016bebaa92283a0c543e844770a988419ec60f189a1310639`.
* [O] OpenAI, [The Isoperimetric Conjecture for the Cubic Flat Three-Torus, slice nesting section](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/build/sections/nesting.tex). The integrated flux method and using containment in the bottom level motivate §§3–5. The present argument needs the contact-angle slope bound, separate diagonal masses and an imbalance potential for the capillary rather than the ordinary perimeter.
* For background see Carrión Álvarez, Corneli, Walsh and Beheshti, [Double Bubbles in the Three-Torus](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf). Literature screen December 17, 2026: rectangular three-torus double bubbles, periodic capillary profiles, Wulff comparisons and slab transitions. No claim of historical priority, external peer review or formal verification.
* Companion `verify.py` SHA-256 `358b1805bff98917d4e87a4baa32f40391b5653bfa586728b2a9e077671b4533`, `replay.txt` SHA-256 `3fe4e17a252534f759fa94d294420f4923e3b90cb49f6609ea01813d12ad7512`. All constants and grids are in the script; no downloaded numerical data or optimizer status is required.
