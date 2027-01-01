# A bounded-distance theorem for periodic spacetime control: optimal fish travel and linear-rate G-equation homogenization

Blake Stone — January 1, 2027

## Abstract

We give a bounded-distance shape theorem for periodically controlled motion with uniformly bounded speed and bounded-distance exact-time controllability. The period group may be an arbitrary full lattice in spacetime, not necessarily a product of spatial and temporal lattices. The reachable spacetime displacements differ by at most a fixed additive buffer from a closed convex cone; its time-one section is the asymptotic reachable shape. The result follows by cutting a spacetime trajectory into a bounded number of pieces carrying exactly half its spacetime increment, translating by full period vectors, and reconnecting by uniformly bounded exact-time controls. Repeated halving converts the semigroup's asymptotic cone into a uniformly close finite-time reachable set. Applied to periodic incompressible currents, this yields an exact attained optimal large-distance travel coefficient for the feeble fish, and improves the inner reachable-shape error from order \(t^{2/3}\) to order one. For the corresponding noncoercive inviscid G-equation it yields the optimal order \(O(\varepsilon)\) uniform homogenization bound for Lipschitz initial data, with an explicit shear example showing the rate cannot in general be improved. The proof uses the classical Burago curve-cutting mechanism and the exact-time reachability theorem of Burago–Ivanov–Novikov; it does not extend the result to arbitrary nonperiodic currents or noncoercive Hamiltonians lacking the stated controllability.

## 1. Setting and theorem

Write a spacetime point \(z=(x,t)\in\mathbb R^n\times\mathbb R\), with the usual Euclidean norm on space and spacetime. A controlled path is a continuous spacetime curve \((\gamma(s),s)\) over its time interval, with spatial coordinate absolutely continuous. We use only the following properties.

(i) **Restrictions and concatenation.** A path restricted to any closed subinterval is admissible; consecutive paths with matching spacetime endpoints may be concatenated. The stationary zero-duration path is permitted.

(ii) **Lattice spacetime periodicity.** There is a full-rank lattice \(\Gamma\subset\mathbb R^{n+1}\) such that translating any admissible spacetime path by any vector of \(\Gamma\) gives another admissible path (on the translated time interval). We do not require that \(\Gamma\) contain any nonzero pure temporal vector.

(iii) **Bounded speed.** A constant \(M<\infty\) satisfies \(|\dot\gamma|\le M\) almost everywhere for every admissible path.

(iv) **Bounded-distance exact-time controllability.** For each \(R<\infty\) there is \(B_R<\infty\) such that for all \(x,y\in\mathbb R^n\) with \(|x-y|\le R\) and all \(t_0\in\mathbb R\), the point \((y,t_0+T)\) is reachable from \((x,t_0)\) for every \(T\ge B_R\).

The condition (iv) is not a small-time or coercivity assumption. It suffices that it hold with \(R=1\), since any bounded spatial displacement can be divided into finitely many unit-length displacements, taking a common allowed duration for each and using the extra duration for the final one (or a return loop). In particular, take \(B_1\ge1\). For every displacement \(x\) there are at most \(\max(1,\lceil |x|\rceil)\) such spatial steps, whence all elapsed times
\[
                          T\ge B_1(|x|+1)                    \tag{1}
\]
suffice. This statement also holds uniformly after translating the starting spacetime point.

Let \(\mathcal R_T(x_0,t_0)\) denote spatial points reachable at exactly time \(t_0+T\) from \((x_0,t_0)\).

**Theorem A (uniform spacetime shape).** Under (i)–(iv) there is a compact convex \(W\subset\mathbb R^n\), with \(0\in\operatorname{int}W\), and \(C<\infty\) such that for all \(x_0,t_0\) and \(T\ge C\),
\[
        x_0+(T-C)W\ \subset\ \mathcal R_T(x_0,t_0)\
               \subset\ x_0+(T+C)W.                         \tag{2}
\]
The outer inclusion holds for all \(T\ge0\). In particular, for \(v\in\mathbb R^n\) and the gauge
\[
             F(v)=\inf\{r\ge0:v\in rW\},
\]
every reachable displacement \(v\) at elapsed time \(T\) satisfies \(F(v)\le T+C\); conversely every prescribed elapsed time \(T\ge F(v)+C\) is reachable, uniformly in initial spacetime position.

Consequently the Hausdorff distance between \(\mathcal R_T(x_0,t_0)\) and \(x_0+TW\) is uniformly bounded for \(T\ge C\). This Hausdorff statement holds also at \(0\le T<C\) if a path of each such duration starts at every point/time, as in ordinary globally defined controlled ODEs. The shape is unique, since \(T^{-1}(\mathcal R_T-x_0)\to W\). The constants depend only on the dimension, lattice covering radius, bounded speed, and the local controllability bounds (iv).

The theorem is purely about the admissible path family, without requiring convex velocity sets, an action functional, uniqueness of an ODE, or small-time reachability. We will prove it in Sections 2–4.

## 2. The periodic lattice semigroup and its cone

Let the fixed spacetime origin be \(0=(0,0)\) and define
\[
S=\{(x,t)\in\Gamma: (x,t)\text{ is reachable from }(0,0),\ t\ge0\}.
\]
This is an additive semigroup containing zero: concatenate a path to \(s_1\) with the translate by \(s_1\in\Gamma\) of a path to \(s_2\). Let \(\mathcal C=\overline{\operatorname{cone}(S)}\), where \(\operatorname{cone}(S)\) consists of finite nonnegative real linear combinations. Then \(\mathcal C\) is a closed convex cone, and by bounded speed it satisfies
\[
       \mathcal C\subset\{(x,t):t\ge0,\ |x|\le Mt\}.         \tag{3}
\]

Fix a lattice covering radius bound \(D\ge1\): every spacetime point is at distance at most \(D\) from some vector of \(\Gamma\). We may use its componentwise consequence that each spatial and temporal error is at most \(D\). We claim that
\[
       \{(x,t):t\ge0,\ t\ge 2B_1|x|\}\subset\mathcal C.      \tag{4}
\]
Indeed, for any such \((x,t)\ne0\), necessarily \(t>0\). Choose lattice vectors \(s_N\) within \(D\) of \(N(x,t)\). For large \(N\) their time coordinate \(Nt+O(D)\) is nonnegative and exceeds \(B_1(N|x|+D+1)\) by a quantity tending to infinity, because \(t-B_1|x|\ge t/2>0\). By (1) these vectors are in \(S\), and \(s_N/N\to(x,t)\). The origin is automatic.

Define the time-one section \(W=\{x:(x,1)\in\mathcal C\}\). Equations (3) and (4) give
\[
          (2B_1)^{-1}\overline B_1(0)\subset W
                          \subset M\overline B_1(0).        \tag{5}
\]
Here \(\overline B_1(0)\) denotes the Euclidean unit ball, and \(B_1\) outside this notation is the chosen controllability time in (iv). The set \(W\) is compact convex with nonempty interior containing zero. Its gauge \(F\) is positively homogeneous and subadditive, satisfies
\[
                 |x|/M\le F(x)\le 2B_1|x|,                 \tag{6}
\]
and is \(2B_1\)-Lipschitz on \(\mathbb R^n\): both differences \(F(x)-F(y)\) and \(F(y)-F(x)\) are bounded by the corresponding gauge of \(x-y\) or \(y-x\). In particular no symmetry of \(W\) is assumed. Since the cone has no nonzero point with time coordinate zero by (3), its exact representation is
\[
                 \mathcal C=\{(x,t):t\ge F(x)\}.            \tag{7}
\]

The substantive step is to show that this asymptotic cone is already uniformly close to the original lattice semigroup. Pure subadditivity is insufficient; the following cutting construction supplies the missing reverse bound.

## 3. Half a spacetime trajectory and bounded joining cost

We recall and prove the curve-halving lemma in the form needed here. This is Burago's classical curve-cutting idea, used in periodic homogenization; our argument is the standard Borsuk–Ulam proof.

**Lemma 1 (vector halving).** If \(\rho:[0,T]\to\mathbb R^m\) is continuous and \(T>0\), there are at most \(m+1\) disjoint subintervals \([a_j,b_j]\subset[0,T]\) (orders may be taken increasing and shared endpoints allowed) such that
\[
       \sum_j (\rho(b_j)-\rho(a_j))
                       =\tfrac12(\rho(T)-\rho(0)).          \tag{8}
\]

*Proof.* For \(q=(q_1,\ldots,q_{m+1})\in S^m\), partition \([0,T]\) at \(t_i=T\sum_{j\le i}q_j^2\), with \(t_0=0\). The map into \(\mathbb R^m\) defined by
\[
  q\longmapsto \sum_{i=1}^{m+1}\operatorname{sgn}(q_i)
                              (\rho(t_i)-\rho(t_{i-1}))
\]
is odd and continuous, including at \(q_i=0\), where the corresponding increment tends to zero by uniform continuity. Borsuk–Ulam gives a zero. At this point the positive-sign and negative-sign sums agree and their sum is the full increment. The positive-sign intervals give (8), omitting intervals of zero length. \(\square\)

We apply this to the actual spacetime trajectory \(\rho(t)=(\gamma(t),t)\in\mathbb R^{n+1}\). The selected subintervals therefore carry exactly one-half of both its spatial displacement and duration, with at most \(n+2\) selected pieces. Crucially, unlike a coercive action problem, we do not speed up any of the original subpaths; all of their velocities and time phases remain exactly admissible.

Choose \(B_D\) from (iv), enlarged to be nonnegative, and set
\[
                 J=B_D+2D+1,\qquad
                 E=\sqrt{D^2+(J+D)^2}.                    \tag{9}
\]
The shift by \(J\) ensures all connector durations are positive and at least \(B_D\).

**Lemma 2 (one bounded connector).** Suppose the current spacetime point is \(z\) and we wish to start an original admissible segment at \(a\in\mathbb R^{n+1}\). There is a lattice translate \(a+\lambda\), \(\lambda\in\Gamma\), that can be reached from \(z\) by an admissible connector, whose spacetime displacement has norm at most \(E\).

*Proof.* Choose \(\lambda\in\Gamma\) within \(D\) of \(z+(0,J)-a\). The spatial gap from \(z\) to \(a+\lambda\) is at most \(D\), and the required elapsed time lies in \([J-D,J+D]\subset[B_D,\infty)\). Property (iv) gives a connector at that exact time. The bound \(E\) follows from (9). The original segment can now be followed with its exact lattice spacetime translation, by (ii). \(\square\)

The same argument with \(a=0\) ends any path at a nearby lattice point in a bounded extra time; taking a nearest lattice point to \(z-(0,J)\) instead gives a nearby earlier lattice point from which \(z\) is reachable by a connector of norm at most \(E\). All these connectors preserve the temporal order of the concatenation.

**Lemma 3 (semigroup halving property).** With
\[
                            K=(n+3)E,                      \tag{10}
\]
for every \(s\in S\) there is \(s'\in S\) with
\[
                            |s'-s/2|\le K.                 \tag{11}
\]

*Proof.* The case \(s=0\) is immediate. For \(s\ne0\) take any admissible path from 0 to \(s\), which has positive duration by (3). Apply Lemma 1 to its spacetime trajectory and preserve the chosen intervals in their original order. Starting at 0, connect to a lattice translate of the first chosen segment by Lemma 2, traverse that translated segment, and repeat for all selected segments. No matter what the previously reached spacetime phase is, the full-lattice approximation in Lemma 2 aligns the exact phase of the next segment; the temporal translation is not chosen independently of the spatial one. Each translated segment retains its original spacetime increment, and the total of these increments is \(s/2\) by (8). There are at most \(n+2\) connectors, each of norm at most \(E\). Finally connect to a lattice point, with one further connector of norm at most \(E\). The concatenation is an admissible path to \(s'\in S\). Its increment differs from \(s/2\) by the sum of at most \(n+3\) connector increments, which proves (11). \(\square\)

**Lemma 4 (uniformly filling the asymptotic cone).** Every point \(c\in\mathcal C\) lies within distance \(2K\) of \(S\).

*Proof.* First establish a dyadic approximation: for every \(c\in\mathcal C\) there are positive integers \(m_j\to\infty\) and \(s_j\in S\) with \(2^{-m_j}s_j\to c\). By definition of the closed cone, choose \(c_j=\sum_{i=1}^{r_j}\alpha_{ji}s_{ji}\to c\), \(\alpha_{ji}\ge0,\ s_{ji}\in S\). For each \(j\) choose an integer \(m_j\ge j\) making
\[
              2^{-m_j}\sum_{i=1}^{r_j}|s_{ji}|\le 1/j.
\]
Use the semigroup property to set
\[
              s_j=\sum_{i=1}^{r_j}
                           \lfloor 2^{m_j}\alpha_{ji}\rfloor s_{ji}\in S.
\]
Then \(|2^{-m_j}s_j-c_j|\le1/j\), proving the approximation.

Starting from \(s_j\), apply Lemma 3 successively \(m_j\) times. The resulting element \(u_j\in S\) obeys, by the geometric sum of the halving errors,
\[
             |u_j-2^{-m_j}s_j|
               \le K\sum_{\ell=0}^{m_j-1}2^{-\ell}<2K .
\]
Thus \(\limsup_j|u_j-c|\le2K\). As \(S\subset\Gamma\) and \(\Gamma\) is a discrete lattice, only finitely many \(u_j\) are possible in a fixed bounded neighborhood of \(c\). One of them occurs on a subsequence and lies within distance \(2K\). This is a point of \(S\), not merely a limit of nonreachable approximate endpoints. \(\square\)

Lemmas 3–4 give in particular a uniform Hausdorff distance bound between the discrete reachable semigroup and its entire closed convex cone, in spacetime.

## 4. Arbitrary initial phases and exact prescribed final time

Write \(L=2B_1\) for the Lipschitz bound on \(F\) in (6). Let \(z_0=(x_0,t_0)\) and \(z_1=(x_1,t_1)\) with \(T=t_1-t_0\ge0\), and \(v=x_1-x_0\).

For the necessary outer bound, suppose \(z_1\) is reachable from \(z_0\). As explained following Lemma 2, pick an earlier lattice point \(\alpha\in\Gamma\) from which \(z_0\) can be reached by a connector of norm at most \(E\), and a later lattice point \(\beta\in\Gamma\) reachable from \(z_1\) by another such connector. Concatenate with the original path, and translate by \(-\alpha\). The lattice displacement \(\beta-\alpha=(w,\tau)\) therefore belongs to \(S\subset\mathcal C\), and
\[
           |(w,\tau)-(v,T)|\le2E .
\]
By (7) and (6) this gives
\[
             F(v)\le F(w)+L|v-w|
                         \le T+2(1+L)E.                   \tag{12}
\]

For sufficiency, choose the constant
\[
 C_*=(J+D)+2K+B_{D+2K}+1,                                  \tag{13}
\]
enlarging the local bound in the last term to be nonnegative if needed. Suppose \(T\ge F(v)+C_*\). Then \((v,T-C_*)\in\mathcal C\). By Lemma 4 there is \(s=(w,\tau)\in S\) within \(2K\) of this spacetime point. Choose a lattice point \(\alpha\in\Gamma\) within \(D\) of \(z_0+(0,J)\). Property (iv) connects \(z_0\) to \(\alpha\) at the exact required time, since the spatial gap is at most \(D\) and the delay at least \(J-D\). From \(\alpha\), follow the translate by \(\alpha\) of a realizing path from 0 to \(s\). The resulting point is \(\alpha+s\), and its spatial gap to \(z_1\) is at most \(D+2K\). The remaining time until \(t_1\) is at least
\[
    T-(J+D)-\tau
       \ge C_*-(J+D)-2K
       \ge B_{D+2K}.
\]
Hence (iv) gives a final connector that reaches \(z_1\) at exactly time \(t_1\). This proves
\[
             T\ge F(v)+C_*\quad\Longrightarrow\quad
                         z_0\text{ can reach }z_1.         \tag{14}
\]

Take \(C=\max\{C_*,2(1+L)E\}\). Equations (12) and (14) are the asserted necessary/sufficient time buffer and directly imply (2). For \(T\ge C\), the Hausdorff estimate follows by radial rescaling in \(W\): any point of \((T+C)W\) is within \(CM\) of \(TW\), and any point of \(TW\) is within \(CM\) of \((T-C)W\) by (5). If \(T<C\) and at least one admissible path starts at \(z_0\) of duration \(T\), all reachable points lie in the radius \(MT\) ball by bounded speed, and \(TW\) likewise. Their Hausdorff distance is at most \(2MC\). This proves Theorem A.

The construction also gives the exact optimal Euclidean travel-time coefficient. Set
\[
                   r=\max\{\rho:\rho\overline B_1(0)\subset W\}
                      =\frac1{\max_{|e|=1}F(e)}.           \tag{15}
\]
Then \(F(v)\le|v|/r\), and (14) shows that every elapsed time
\[
                         T\ge |v|/r+C                     \tag{16}
\]
is sufficient. If \(a<1/r\), choose a unit \(e\) with \(F(e)=1/r\). The proposed uniform bound \(T\ge a|v|+C'\), for any fixed \(C'\), would imply reachability of \(de\) at time \(ad+C'\) for arbitrarily large \(d\) (positive \(a\) suffices; nonpositive \(a\) clearly cannot work for bounded speed). Equation (12) would force \(d/r\le ad+C'+C\), impossible. Thus the infimum coefficient is attained, including the borderline \(a=1/r\).

## 5. Application to feeble fish in periodic incompressible waters

Consider a bounded continuous current \(V(x,t)\in\mathbb R^n\), locally Lipschitz in space, \(n\ge2\), with
\[
 \dot\gamma(t)=V(\gamma(t),t)+u(t),\qquad |u(t)|\le1,
\]
for measurable controls. One may assume \(V\) globally Lipschitz in both variables, as in the periodic G-equation source; uniform spatial Lipschitz suffices for standard globally defined controlled paths and the estimates above. Suppose \(V\) is periodic for a full spacetime lattice, divergence-free in space, and satisfies the uniform small mean drift condition
\[
\lim_{\ell\to\infty}\sup_{x,t}
       \left|\ell^{-n}\int_{[0,\ell]^n}V(x+y,t)\,dy\right|=0. \tag{17}
\]
In particular, spatial and temporal periodicity with zero spatial cell mean at each time implies (17) by decomposing each large cube into full cells and a boundary remainder of relative volume tending uniformly to zero. The source theorem also permits some nonzero mean drift, as explained below.

For these incompressible flows Burago–Ivanov–Novikov [1], *Feeble fish in time-dependent waters and homogenization of the G-equation*, Theorem 1.2 in arXiv:1712.08395v3, p. 2, proves precisely that for each \(a>1\) there is \(C_a\) such that
\[
             T\ge a|x_1-x_0|+C_a
               \quad\Longrightarrow\quad
               (x_1,t_0+T)\text{ is reachable from }(x_0,t_0), \tag{18}
\]
uniformly over \(x_0,x_1,t_0\), with reachability at the prescribed time, not merely by that time. Its remarks specify uniformity in the boundedness and large-cube mean-drift data. Taking \(a=2\) supplies exactly property (iv). The other path properties are immediate from the ODE, including bounded speed \(M=1+\|V\|_\infty\) and lattice translation by any period vector. Thus all conclusions of Theorem A and (16) apply.

More generally [1, Corollary 1.3] gives (18) with \(a>1/(1-\Delta)\) when the uniform mean-drift quantity
\[
 \Delta=\inf_{\ell>0}\sup_{x,t}
       \left|\ell^{-n}\int_{[0,\ell]^n}V(x+y,t)\,dy\right|<1
\]
and the same boundedness and incompressibility hypotheses hold. This supplies (iv) equally well. Our conclusion therefore also applies to these currents whenever they have a full spacetime period lattice. No temporal/spatial product decomposition is required for the general argument.

D. Burago's recent *When does turbulence strictly help a feeble fish?* [2], arXiv:2612.10915v1 (December 7, 2026), Proposition 2, identifies \(1/r\) as the **infimum** travel-time coefficient for the spatially and temporally periodic case with zero spatial mean. His proof uses the inner reachable-shape inclusion \((t-Ct^{2/3})W\) from Cardaliaguet–Nolen–Souganidis [3, Theorem 1.5], and absorbs the sublinear error for every \(a>1/r\). The present theorem establishes the additive shape inclusion \((t-C)W\), reaches at the infimal coefficient itself, and applies with the same exact-time uniformity for every initial point and phase. The previously identified coefficient and steady-current characterization are not claimed as new. Question (1) in Section 20 of Burago–Chen–Lu–Qiu [4] asks about strict enhancement rather than attainment at the optimal coefficient; this paper advances the periodic quantitative travel problem, not their full general time-dependent enhancement problem.

## 6. Optimal-rate homogenization of the noncoercive inviscid G-equation

For a periodic current as in Section 5, take Lipschitz initial data \(g:\mathbb R^n\to\mathbb R\) and the equation with the advection sign convention
\[
 \begin{cases}
 \displaystyle u^\varepsilon_t+
       V(x/\varepsilon,t/\varepsilon)\cdot Du^\varepsilon
                         =|Du^\varepsilon|,\\
 u^\varepsilon(x,0)=g(x).
 \end{cases}                                                \tag{19}
\]
For the usual viscosity solution and standard global control representation (for example [3]), the value at \(x,t\) is the supremum of \(g(y)\) over all starting points \(y\) at time zero which can reach \((x,t)\) under the scaled current. This sign convention is consistent with forward paths with drift \(V\): a level set is expanded by relative controls of norm at most one while advected by \(V\). It can also be read from dynamic programming over the final short interval, which gives \(u_t=\sup_{|u|\le1}-(V+u)\cdot Du\).

Let \(W\) be the effective forward shape from Theorem A and \(\mathcal B_T(x,t_1)\) the set of starting spatial points at time \(t_1-T\) whose paths reach \((x,t_1)\) in the unscaled current. Our necessary/sufficient buffers (12), (14) are uniform in every endpoint and starting phase. They therefore give the backward-set inclusions
\[
       x-(T-C)W\ \subset\ \mathcal B_T(x,t_1)\
                            \subset\ x-(T+C)W,\qquad T\ge C. \tag{20}
\]
For \(T<C\) the backward set is nonempty since one can solve the globally defined ODE backward over any prescribed finite interval with, for example, zero relative control. The bounded speed bound gives the same uniform Hausdorff conclusion, up to the common constant \(2MC\), for all nonnegative \(T\). No symmetry of \(W\) is needed; the minus sign in (20) matters.

The microscopic path rescaling \(y=\gamma(t/\varepsilon)\varepsilon\) shows that the starting points for (19) are exactly \(\varepsilon\mathcal B_{t/\varepsilon}(x/\varepsilon,t/\varepsilon)\). Define the effective convex support Hamiltonian
\[
                  \overline H(p)=\sup_{w\in W}(-p\cdot w).
\]
The constant-coefficient equation
\[
              \overline u_t=\overline H(D\overline u),
                  \qquad \overline u(x,0)=g(x)
\]
has the usual support-function Hopf formula
\[
                  \overline u(x,t)=\sup_{y\in x-tW}g(y).
\]
For any two nonempty bounded subsets \(A,B\) of \(\mathbb R^n\) and Lipschitz \(g\), the difference between their suprema of \(g\) is bounded in absolute value by \(\operatorname{Lip}(g)d_H(A,B)\), directly by comparing near-nearest points in each direction. Thus (20) proves the uniform estimate
\[
       \sup_{t\ge0,\ x\in\mathbb R^n}
          |u^\varepsilon(x,t)-\overline u(x,t)|
                  \le 2MC\,\varepsilon\,\operatorname{Lip}(g). \tag{21}
\]
This is uniform also for long times, not only on bounded time intervals. When the hypotheses of the classical periodic homogenization theorem apply, uniqueness of its homogenized limit identifies this \(\overline H\) with the effective Hamiltonian in [3], with the coefficient in their notation replaced by \(-V\) as in [2, Section 2].

The pointwise Hamiltonian \(H(x,t,p)=V(x,t)\cdot p-|p|\) in the convention \(u_t+H=0\), or equivalently the convex right-hand-side operator \(|p|-V(x,t)\cdot p\), is generally noncoercive in its convex form when \(\|V\|_\infty\ge1\). The proof does not use a coercive cell problem, a pointwise speed smaller than the control speed, or small-time steering. It instead uses bounded-distance exact-time controllability obtained from large-scale incompressibility. This is the distinction from the optimal linear-rate results for coercive convex Hamilton–Jacobi equations. In the steady spatially periodic noncoercive setting, the linear rate was already announced as an exercise by Tran–Yu [5, Remark 1] and outlined by Xin–Yu–Ronney [9, Section 3.1.2]. Our scope is the full time-dependent exact-time theorem and its consequences. For the time-periodic noncoercive G-equation, [3, Theorem 1.2] gives a rate \(\varepsilon^{1/3}\), and [3, Theorem 1.5] requires a sufficiently large initial cube for its inner shape estimate. Equation (21) derives order \(\varepsilon\) and (2) starts from a single point; the exact-time reachability after a bounded delay is the already known input [1].

**Sharpness of the order.** Even within smooth steady spatially periodic incompressible zero-mean currents the order \(\varepsilon\) cannot be replaced by \(o(\varepsilon)\) in general. In two spatial dimensions choose
\[
                 V(x_1,x_2)=(A\sin(2\pi x_2),0),
                         \qquad A>1.
\]
The forward support in the \(e_1\) direction of \(W\) is \(1+A\). The upper bound follows from the pointwise speed in that direction. For the lower bound take an initial point on the line \(x_2=1/4\) and use the control \(e_1\) indefinitely; its horizontal speed is \(1+A\). By (2) the limiting shape is common to every initial point, so its support is at least \(1+A\).

Take a bounded globally Lipschitz \(g\) equal to \(-x_1\) on a neighborhood of the origin (a scalar clipped linear function suffices), and consider \(x=0,\ t=\varepsilon/12\). In microscopic coordinates, every path starting at time zero and ending at the origin at time \(T=1/12\) has \(|\gamma_2(s)|\le T\) because \(|\dot\gamma_2|\le1\). Therefore its rightward displacement during this time is at most
\[
                         T(1+A/2),
\]
since \(\sin(2\pi \gamma_2(s))\le1/2\). For all sufficiently small \(\varepsilon\) the relevant starting points, both microscopic after scaling and effective, lie in the affine region of \(g\) by bounded speed. Thus
\[
\begin{split}
 u^\varepsilon(0,\varepsilon/12)&\le
                            \varepsilon(1+A/2)/12,\\
 \overline u(0,\varepsilon/12)&=
                            \varepsilon(1+A)/12.
\end{split}
\]
The difference is at least \(A\varepsilon/24\), proving the asserted class sharpness even for \(\|V\|_\infty>1\).

## 7. Sources and distinctions

[1] D. Burago, S. Ivanov and A. Novikov, *Feeble fish in time-dependent waters and homogenization of the G-equation*, Comm. Pure Appl. Math. **73** (2020), 1453–1489, arXiv:1712.08395v3, https://arxiv.org/pdf/1712.08395 . The exact-time uniform reachability Theorem 1.2 and its extension Corollary 1.3 are used directly, not reproved.

[2] D. Burago, *When does turbulence strictly help a feeble fish?*, arXiv:2612.10915v1, December 7, 2026, https://arxiv.org/pdf/2612.10915 . Theorem 1 resolves the steady-current uniform strict-enhancement criterion; Proposition 2 identifies the infimum coefficient \(1/r\) in periodic waters; Theorem 6 treats certain translating cellular patterns. The present quantitative periodic theorem attains that known infimum, and does not claim those existing results.

[3] P. Cardaliaguet, J. Nolen and P. E. Souganidis, *Homogenization and enhancement for the G-equation*, Arch. Ration. Mech. Anal. **199** (2011), 527–561, arXiv:1003.4160, https://arxiv.org/pdf/1003.4160 . Theorem 1.2 proves the periodic \(\varepsilon^{1/3}\) homogenization estimate; Theorem 1.4 characterizes equality in the effective enhancement by a BV traveling corrector; Theorem 1.5 gives the long-time outer reachable-set bound and the \(t-Ct^{2/3}\) inner bound from a sufficiently large initial cube.

[4] D. Burago, D. Chen, J. Lu and H. Qiu, *Some open problems of geometric origin*, Groups Geom. Dyn. **20** (2026), 1245–1270, DOI 10.4171/GGD/1020, https://ems.press/content/serial-article-files/54803 . Section 20(1), p. 1263, asks about strict enhancement \(a<1\). The present theorem concerns the exact attainable optimal periodic coefficient, not all nonperiodic or symplectic questions in that section.

[5] H. V. Tran and Y. Yu, *Optimal convergence rate for periodic homogenization of convex Hamilton-Jacobi equations*, arXiv:2112.06896, https://arxiv.org/abs/2112.06896 . This proves the optimal order \(\varepsilon\) for convex coercive stationary-in-time periodic Hamiltonians via the classical Burago curve-cutting lemma. Their Remark 1 (v2, p. 10) also explicitly anticipates the linear rate for homogenizable noncoercive G-equations in the spatially periodic, time-independent setting, leaving details as an exercise. Both the cutting mechanism and these previously stated rate conclusions are important antecedents.

[6] H. Nguyen-Tien, *Optimal convergence rate for homogenization of convex Hamilton-Jacobi equations in the periodic spatial-temporal environment*, arXiv:2212.14782, https://arxiv.org/pdf/2212.14782 . Theorem 1.1 extends the linear rate to the space-time periodic convex case under the explicit superlinear growth condition (P2), \(m_0>1\); Lemma 2.1 states Burago's curve-cutting lemma and the proof addresses spacetime translation and connectors. These action-functional methods do not directly apply to the bounded-velocity noncoercive G-equation. Our argument instead permits only actually admissible path restrictions and bounded-distance exact-time connectors; it also works without pure time periods.

[7] W. Jing, P. E. Souganidis and H. V. Tran, *Large time average of reachable sets and applications to homogenization of interfaces moving with oscillatory spatio-temporal velocity*, arXiv:1408.2013, https://arxiv.org/abs/1408.2013, DOI 10.3934/dcdss.2018055. This develops qualitative shape/homogenization theory for coercive positive front speeds with spatial periodicity and stationary temporal fluctuations. The bounded-error conclusion here is only for full spacetime lattice periodicity, not stationary-ergodic time fluctuations.

[8] W. Cooperman, *Quantitative stochastic homogenization of the G equation*, arXiv:2111.05221, https://arxiv.org/abs/2111.05221; and *On the random G equation with nonzero divergence*, arXiv:2204.04124, https://arxiv.org/abs/2204.04124 . These give quantitative noncoercive stochastic homogenization and develop the waiting-time/control and curve-cutting mechanisms in random environments. The present deterministic exact-period result makes no new stochastic-rate claim.

[9] J. Xin, Y. Yu and P. Ronney, *Lagrangian, game theoretic, and PDE methods for averaging G-equations in turbulent combustion: existence and beyond*, Bull. Amer. Math. Soc. **61** (2024), 470–514, DOI 10.1090/bull/1838, https://arxiv.org/pdf/2401.14575 . Section 3.1.2 explicitly presents the expected optimal linear homogenization rate for the steady periodic inviscid G-equation, with a path-metric/Burago-cutting roadmap and details left to readers; Remark 3.4 discusses time-dependent qualitative homogenization. The present contribution supplies a full quantitative spacetime proof, with exact-time noncoercive connectors and the more general oblique-spacetime-lattice cone statement. No priority is claimed for the previously proposed steady-periodic rate.

[10] D. Burago, *Periodic metrics*, Adv. Soviet Math. **9** (1992), 205–210. This is the original periodic-metric curve-cutting antecedent underlying [5,6] and Lemma 1.

The principal scope is the uniform additive reachable cone in bounded-speed periodic control with bounded-distance exact-time steering, permitting full oblique spacetime lattices and not relying on superlinear Lagrangian costs; the resulting linear-rate noncoercive G-equation is its concrete application. The theorem does not cover nonperiodic currents or noncoercive systems without the bounded-distance exact-time controllability hypothesis.
