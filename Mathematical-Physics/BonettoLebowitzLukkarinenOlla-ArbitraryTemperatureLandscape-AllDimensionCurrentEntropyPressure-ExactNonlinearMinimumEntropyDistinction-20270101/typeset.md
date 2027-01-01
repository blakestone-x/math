# Current and entropy fluctuations for arbitrary macroscopic temperature landscapes: exact pressure and nonlinear minimum-entropy distinction

Blake Stone — 1 January 2027

## Abstract

For uniformly convex pinned anharmonic crystals in every spatial dimension with a Langevin reservoir at every site and sufficiently strong uniform friction, we derive the full thermodynamic limit of stationary current pressures for arbitrary positive \(C^{1,1}\) macroscopic thermostat profiles. Self-consistency is not required and the amplitude of the temperature variation need not be small. A local Green–Kubo Taylor expansion around the temperature at each bond gives the microscopic Fourier response uniformly in the bulk, and local stationary covariance comparison gives the exact quadratic pressure for any finite family of vector-field-weighted currents. The actual stationary time-reversal entropy has the same pressure as the inverse-temperature-gradient current, even in dimensions where the full stationary distribution is far from the local Gibbs reference. Its thermodynamic entropy production is the exact nonlinear Dirichlet functional \(\int\kappa(T)|\nabla T|^2/T^2\). We determine the unique minimum of this functional at fixed boundary temperatures and compare it to the self-consistent nonlinear Fourier profile: they differ except when \(\kappa(T)\) has a specific inverse-square dependence over the temperature interval. Thus the leading linear-response minimum-entropy principle does not extend unchanged to finite bias. This rigorously verifies a familiar macroscopic heat-entropy formula and its nonlinear consequence in a precise microscopic stochastic model; it is not a derivation for a boundary-only Hamiltonian crystal.

## 1. Model, notation and main theorem

Use the uniformly convex nearest-neighbor oscillator model of [1–3]. Let \(d\ge1\) be fixed and let \(L\to\infty\) through odd integers. We allow either the periodic torus \({\cal V}_L=(\mathbb Z/L\mathbb Z)^d\), or the cylinder
\(\{0,\ldots,L-1\}\times(\mathbb Z/L\mathbb Z)^{d-1}\), with fixed exterior zero longitudinally and periodic transverse coordinates as in [1]. Count each interior nearest-neighbor bond once, oriented in its positive coordinate direction. The cylinder includes the two longitudinal boundary half-bonds with the fixed exterior, exactly as in [3, Eq. (1)]; these bonds carry no exterior current. The position potential \(U_L\) consists of identical even on-site and bond potentials W,V, smooth, uniformly strictly convex, quadratic at infinity, with bounded Hessians and bounded higher derivatives. Let \(m_U I\le\nabla^2 U_L\le K I\) uniformly in L (also for the fully periodic torus). Common friction satisfies \(\gamma^2>K\). The dynamics and bond currents are
\[
 dq_x=p_xdt,\quad dp_x=-\partial_x U_L(q)dt-\gamma p_xdt+
                          \sqrt{2\gamma T_x}\,dB_x,\qquad
 j_{x,a}=-\tfrac12(p_x+p_{x+e_a})V'(q_{x+e_a}-q_x).
\]
The invariant law of this uniformly contracting stochastic system is denoted \(\mu_L\); the process starts in that law.

Let \(\Omega=\mathbb T^d\) for the torus, or \([0,1]\times\mathbb T^{d-1}\) for the cylinder, each with its unit coordinate measure. Map the lattice sites to macro coordinates \(u_x=x/L\) on periodic directions; on the nonperiodic coordinate use \(x_1/(L-1)\). Fix any positive \(T\in C^{1,1}(\Omega)\), periodic in the transverse directions, bounded in a compact subinterval of \((0,\infty)\), and set \(T_x=T(u_x)\). No smallness of \(\max T-\min T\) is assumed. The microscopic variation along any bond is \(O(L^{-1})\). Write \(\beta_x=1/T_x\), \(g_{x,a}=\beta_{x+e_a}-\beta_x\) and let \(\kappa(s)>0\) be the exact infinite equilibrium longitudinal Green–Kubo conductivity [2,3]; it is locally Lipschitz in s and uniformly bounded above and away from zero on compact positive intervals. Cubic symmetry gives an isotropic scalar conductivity in this model.

For any fixed \(C^{0,1}\) vector field \(A:\Omega\to\mathbb R^d\), periodic in the prescribed directions, define a weighted current
\[
 {\cal B}_{L,A}(t)=L^{-1}
   \int_0^t \sum_{(x,a)} A_a(u_x) j_{x,a}(X_s)\,ds .
\]
Also define the exact entropy bulk current
\({\cal B}_{L,\beta}(t)=\int_0^t\sum_{(x,a)}g_{x,a}j_{x,a}(X_s)ds\),
and the actual stationary path entropy
\[
 S_L(t)=\log\frac{d\mathbb P_{L,t}}
                   {d(\mathbb P_{L,t}\circ\Theta_t^{-1})}(X|_{[0,t]}),
 \qquad \Theta_t X(s)={\cal R}X(t-s),\quad {\cal R}(q,p)=(q,-p).
\]
The same exact reference reversible inhomogeneous Gibbs measure \(\rho_L\) of [4] and the likelihood identity [5] apply, on either torus or cylinder:
\[
 S_L(t)={\cal B}_{L,\beta}(t)
             +r_L(X_0)-r_L({\cal R}X_t),\quad
 r_L=\log(d\mu_L/d\rho_L).
 \tag{1}
\]
Indeed the reference Hamiltonian weights each bond by the average endpoint inverse temperature and each boundary half-bond by the endpoint inverse temperature. The modified force is \(-T_x\partial_x U_\beta\), and the boundary half-bond and on-site terms cancel in the force difference. The pathwise Girsanov calculation and local energy continuity of [5, Eq. (26)–(27)] then telescope over all oriented interior bonds, including transverse periodic ones. We use this identity with all reservoirs present, independently of any self-consistency condition.

**Theorem 1 (microscopic all-profile current and entropy pressure).** Let \(A^{(1)},\ldots,A^{(r)}\) be a fixed finite set of such vector fields and \((\lambda_1,\ldots,\lambda_r,\theta)\in\mathbb R^{r+1}\). For any sequence \(t_L\to\infty\), locally uniformly in these tilts,
\[
 \begin{split}
 &\frac{L^{2-d}}{t_L}\log E_{\mu_L}
       \exp\left(\sum_{j=1}^r\lambda_j{\cal B}_{L,A^{(j)}}(t_L)
                                 +\theta S_L(t_L)\right)\\
 &\hspace{1em}\longrightarrow {\cal P}_T(A_\lambda+\theta\nabla\beta),\\
 &{\cal P}_T(F)=\int_\Omega
       \kappa(T(u))\{-F(u)\cdot\nabla T(u)+T(u)^2|F(u)|^2\}\,du,\qquad
       A_\lambda=\sum_j\lambda_j A^{(j)},\quad\beta=1/T .
 \end{split}                                                       \tag{2}
\]
For each compact set of tilt parameters and all sufficiently large L the inner fixed-volume long-time pressure exists and is finite, and taking first that long-time limit and then the same factor \(L^{2-d}\) gives exactly (2) too. The result with \({\cal B}_{L,\beta}\) replacing full S is identical. In particular with
\[
 {\cal D}(T)=\int_\Omega \frac{\kappa(T)}{T^2}|\nabla T|^2\,du,
 \tag{3}
\]
the long-time normalized entropy pressure in the negative-tilt convention is
\[
 \boxed{\ \lim_{L\to\infty}\frac{L^{2-d}}{t_L}
                         \log E e^{-\lambda S_L(t_L)}
       ={\cal D}(T)\lambda(\lambda-1).\ }                    \tag{4}
\]
The two-way stationary Rényi estimates are
\[
 D_s(\mu_L\mid\rho_L)+D_s(\rho_L\mid\mu_L)
         \le C_s L^{d-2}\quad (s>1\ \text{fixed},\ L\text{ large}).
 \tag{5}
\]
In particular the entire finite-dimensional field of current pressure has covariance bilinear coefficient \(2\int_\Omega\kappa(T)T^2 A^{(i)}\cdot A^{(j)}\), not an unknown current covariance. If \(T\) is nonconstant and \(t_L L^{d-2}\to\infty\), then \(S_L(t_L)/(t_LL^{d-2})\) obeys a large deviation principle at speed \(t_LL^{d-2}\), with exact good rate \((s-{\cal D}(T))^2/[4{\cal D}(T)]\). For any fixed current vector a joint large deviation principle with the Legendre transform of (2) also follows; if its covariance form is singular the transform is taken on its affine support (the lower bound on the support follows directly by restricting to linearly independent macroscopic test fields, and the null linear combinations are exponentially tight at zero). In the full-entropy coordinate the same limit holds for \(t_L\to\infty\) even when this speed does not diverge; we only assert a large deviation principle when it does.

The new work beyond [6] (which treats the one-dimensional self-consistent small-bias case) consists of the arbitrary landscape equilibrium tensor comparison, dimension-uniform bookkeeping for the pressure, and a signed endpoint estimate that is sharp on the stated entropy scale. A second main implication is the nonlinear minimization theorem in §5.

## 2. Local equilibrium response for arbitrary prescribed profiles

We spell out the microscopic coefficient because taking the one-dimensional self-consistent current as an input would not suffice for arbitrary profiles.

### 2.1 Uniform local mean current

By [3, Eq. (14)] the stationary mean current \(J_e({\boldsymbol T})=E_{\boldsymbol T}j_e\) on a bond e is twice continuously differentiable in all site temperatures, uniformly within any fixed compact positive box. In full site notation it obeys
\[
 |\partial_{T_y}\partial_{T_z}J_e|
       \le C e^{-a[d_L(e,y)+d_L(e,z)]}.                       \tag{6}
\]
This is the all-site estimate before layer summation; it is not a layer-only derivative. It follows from weighted tangent-process contraction and bounded higher potential derivatives in [3, §3], and its proof applies to both torus and cylinder. At uniform temperature s all currents vanish. The equilibrium response for an arbitrary site vector v, proved explicitly before [3, Eq. (19)] from the source [1, Eq. (6.6)] and local energy continuity, is
\[
 D J_e(s{\bf1})[v]=-\sum_f C_L^s(e,f)(v_{\rm end(f)}-v_{\rm start(f)}),
 \qquad C_L^s(e,f)=s^{-2}\langle j_e,(-{\cal L}_s)^{-1}j_f\rangle_s .
 \tag{7}
\]
This is the full bond formula; transverse gradients were set to zero only afterwards in the layer branch. The equilibrium kernel has uniformly exponentially decaying absolute entries in bond distance, locally uniformly in s, by the linear-response and strong-friction estimates [2,3].

Fix e=(x,a), take \(s=T_x\), and Taylor-expand about \(s{\bf1}\). The profile satisfies
\(|T_y-s|\le C(d_L(e,y)+1)/L\), using the compact macro domain and shortest periodic distance. Thus (6) bounds the Taylor remainder by \(C/L^2\): the double sum of products of the exponentially weighted distances is bounded uniformly in L, since the number of lattice sites at distance k is at most \(C_d(1+k)^{d-1}\). There is no factor depending on global amplitude in this error (the whole straight path of temperature profiles lies in the fixed compact box). Hence
\[
 J_{x,a}({\boldsymbol T})=
   -\sum_f C_L^{T_x}((x,a),f)\,\nabla_f T+O(L^{-2}),          \tag{8}
\]
uniformly over all bonds. For a bond f=(y,b), the Lipschitz derivative of T implies
\(\nabla_f T=L^{-1}\partial_b T(u_x)+O((d_L(e,f)+1)/L^2)\);
in the longitudinal nonperiodic coordinate the step \(1/(L-1)\) differs from \(1/L\) by \(O(L^{-2})\). The same estimate across a periodic seam follows by lifting locally along the shortest path and using periodic differentiability. Polynomial distance times exponential summability therefore gives
\[
 J_{x,a}= -L^{-1}\sum_{b=1}^d
     \partial_b T(u_x)\,K_{L,x}^{ab}(T_x)+O(L^{-2}),\qquad
 K_{L,x}^{ab}(s)=\sum_{y:\,(y,b)\text{ interior}}
                   C_L^s((x,a),(y,b)).                     \tag{9}
\]

On the periodic torus translation invariance and coordinate reflection give \(K_{L,x}^{ab}(s)=\delta_{ab}\kappa_L^{\rm per}(s)\): reflecting coordinate b about the position of the starting site x of e for \(b\ne a\) leaves the oriented e current invariant and reverses the orientation of every b-current, whose row sum is therefore zero. Permutation of spatial coordinates and translations give equality of all diagonal rows. The same symmetry applies to the equilibrium resolvent because the drift, noise and Gibbs law are invariant. By [2,3] these diagonal rows converge to \(\kappa(s)\) uniformly on compact positive s intervals.

On the cylinder, for a bond e deep in the bulk, these full tensor rows approach the same torus rows. Here is an explicit reduction to the local estimates, also ensuring all boundary terms are controlled. Put the periodic and cylinder equilibrium dynamics at the same uniform s on the same site set with common noises. Their drift differs only on the two longitudinal boundary layers, where a wrap bond is replaced by the boundary pin term. The localized variation-of-constants estimate of [3] using contraction in the exponentially weighted norm and finite local moments gives for a site at longitudinal depth \(\rho\) an Lp difference of stationary coupled states at most \(Ce^{-a\rho}\), uniformly in time (sum the exponentially weighted forcing over the boundary-plane sites, whose transverse sum is bounded by a geometric kernel). At a pair of bonds within distance r of e, this gives the same bound with depth at least \(\rho-r-O(1)\). Coupled current-product expectations at any pair of times differ by the same type of bound via local moment estimates and Hölder. To compare the covariance row integrals, restrict to bond distances and times at most \(\rho/3\), and use this coupling; the number of such bonds and length of the time interval are polynomial in \(\rho\), absorbed by reducing the exponential rate. The outside tail has an exponentially small space-time covariance sum by weighted past-noise localization, which applies to either geometry. Bonds present in the torus but not the cylinder lie in the boundary region and are included in that tail. The mean at exact uniform s is zero. We obtain
\[
 |K_{L,x}^{ab}(s)-\delta_{ab}\kappa_L^{\rm per}(s)|
       \le C e^{-a'\rho_x}                                 \tag{10}
\]
uniform in L,s, with \(\rho_x\) distance of e to the nonperiodic boundary, adjusted by a bounded amount when needed. For shallow bonds (10) holds trivially after increasing C from the absolute row bound. The argument is exactly the local boundary approximation underlying [2,3] but summed over the full tensor rather than only the longitudinal row.

Equations (9),(10) give the local mean:
\[
 J_{x,a}= -\frac{\kappa(T_x)}{L}\partial_aT(u_x)
       +O(L^{-2})+L^{-1}o_L(1)
       +O(L^{-1}e^{-a'\rho_x}),                            \tag{11}
\]
uniformly in every interior bond and direction, with the last term absent on the torus. The sum of that boundary factor over all bonds is \(O(L^{d-1})\) for the cylinder. At fixed individual profiles the constants are allowed to depend on their positive range and Lipschitz derivative norms, but not L. Equation (11) is an all-profile microscopic Fourier law under vanishing *local* gradients, even when the total amplitude is not small.

### 2.2 Full tensor covariance and arbitrary weighted tests

Write
\[
 {\cal C}_L(e,f;t)=\operatorname{Cov}_{\mu_L}(j_e(X_t),j_f(X_0)).
\]
The exponential space-time bound of [5, §2] holds in all fixed d:
\[
 |{\cal C}_L(e,f;t)|\le C e^{-a(d_L(e,f)+|t|)} .             \tag{12}
\]
For clarity its proof depends only on nearest-neighbor weighted contraction, uniform local moments, and truncating the driving noise to a local spatial ball and a finite past time window. The exponentially weighted tail sums on a d-dimensional lattice are uniformly bounded, so the same truncation moment estimate and disjoint-noise independence give (12), with constants depending on d.

Compare the actual profile \({\boldsymbol T}\) process to the same geometry at uniform temperature \(T_x\), coupling stationary pullbacks by the same driving noises. The drift is identical. In the decaying spatial exponential weight centered at a fixed site z, the trace of the difference-noise covariance is bounded by
\[
 C \sum_y e^{-a|z-y|_{\rm graph}}
          |\sqrt{T_y}-\sqrt{T_x}|^2
 \le C(1+d_L(z,x))^2/L^2 .
\]
Apply the weighted synchronous dissipative Itô moment estimate to the difference in transformed coordinates to get the same-noise Lp difference at z bounded by \(C_p(1+d_L(z,x))/L\) uniformly in time. This is the local comparison of [3,5], with arbitrary profile Lipschitz in site distance. The bound is valid even for sites far from x, where it only gives a bounded overall discrepancy. The temperature interval is fixed positive, so the square-root map has bounded derivative. For e=(x,a) and f=(y,b) at bond distance at most R, current means, products at arbitrary two times, and centered covariances therefore differ from uniform \(T_x\) by at most \(C(1+R)/L\). Use (12) to compare integrated covariance rows by restricting bond distances and |t| to \(R=A\log L\), multiplying the local comparison by at most \(CR^{d+1}\), and bounding the remaining exponential tails. This gives an \(o(1)\) error uniformly in x,a,b for the full sum of integrated absolute differences. The exact uniform-temperature identity
\[
 \int_{\mathbb R}\operatorname{Cov}_{T_x}(j_e(X_t),j_f(X_0))dt
    =2T_x^2 C_L^{T_x}(e,f)
\]
uses oddness of both currents under momentum reversal and equilibrium detailed balance with that reversal: \(C_{ef}(-t)=C_{ef}(t)\). The Gibbs mean currents are zero. Therefore (10) and the torus symmetry give
\[
 \sum_{f:\,\operatorname{dir}(f)=b}\int_{\mathbb R}
         {\cal C}_L((x,a),f;t)dt
 = 2T_x^2\kappa(T_x)\delta_{ab}+o_L(1)+O(e^{-a'\rho_x}),
 \tag{13}
\]
uniformly, with the boundary term omitted on the torus.

For a macroscopic vector field F as in the statement, write \(w_e=L^{-1} F_a(u_x)\) and \(B_w(t)=\int_0^t\sum_e w_ej_e(X_s)ds\). Equations (11),(13) and Riemann summation give
\[
 \begin{split}
 L^{2-d}E\sum_e w_ej_e
   &\to-\int_\Omega\kappa(T)F\cdot\nabla T,\\
 L^{2-d}\sum_{e,f}w_e w_f
               \int_{\mathbb R}{\cal C}_L(e,f;t)dt
   &\to2\int_\Omega\kappa(T)T^2|F|^2 .
 \end{split}                                                     \tag{14}
\]
For the second line, first replace \(F_b(u_y)\) in the inner sum by \(F_b(u_x)\). The error is \(O(1/L)\) after the indicated scaling because (12) has a uniform integrated absolute row bound weighted by distance and F is Lipschitz. Then (13) evaluates each directional row. The boundary contributions in both lines are \(O(1/L)\) after scaling. The temporal variance triangle gives an additional \(O(1/t)\) term for \(L^{2-d}\operatorname{Var}B_w(t)/t\) by (12). All bounds are uniform for F in any fixed finite-dimensional span of the chosen fields with coefficients in a compact set. By polarization the same calculation gives the cross covariance tensor.

The exact inverse-temperature weights \(g_e\) differ by \(O(L^{-2})\) from \(L^{-1}\partial_a\beta(u_x)\), including at the longitudinal step. This replacement has vanishing error in both (14): in the mean use the \(O(L^{-1})\) bound (11), and in the variance use the uniform integrated absolute row bound (12) and the uniform \(O(L^{-1})\) sizes of all weights. Thus (14) remains valid for the joint weight \(\sum_j\lambda_j w_{A^{(j)}}+\theta g\), with F in the limit equal to \(A_\lambda+\theta\nabla\beta\).

## 3. Arbitrary-dimensional pressure estimate and signed endpoint comparison

The long-time theorem [6] proves the pressure method in one dimension. We give all changes to its estimates for the present geometries and arbitrary weights, including the stronger signed endpoint step. No new assumption of time mixing for an infinite-dimensional process is needed.

### 3.1 Uniform logarithmic moment approximation

Use the pathwise replacement argument of [6, §2] on independent unit Brownian time blocks at each site y, with \(b_{y\ell}=\sup_{0\le v\le1}|B_y(\ell+v)-B_y(\ell)|\). The proof uses only the weighted synchronous contraction in norms \(e^{\pm a\operatorname{dist}(x,y)}\), a bounded weighted Lipschitz constant, and replacing one site unit block at a time. All hold on these fixed-dimensional graphs by [3], with ball-size bound \(C_d(R+1)^d\). The stationary local and deleted-noise estimates therefore give
\[
 |j_e(s)|+|j^{(R)}_e(s)|
       \le C\sum_{y,\ell\le s}e^{-a(\operatorname{dist}(e,y)+s-\ell)}b_{y\ell}^2,\quad
 |j_e(s)-j^{(R)}_e(s)|
       \le Ce^{-aR}\sum_{y,\ell\le s}e^{-a(\operatorname{dist}(e,y)+s-\ell)}b_{y\ell}^2.
 \tag{15}
\]
The constants are independent of the graph size and exact temperatures in their positive range, as before, including end-layer sites. The truncated current uses inputs on its radius-R spatial ball and the time window \([s-R,s]\); no artificial boundary dynamics is introduced.

For a weight array \(|w_e|\le C/L\), let \(B_{w,R}\) be the corresponding truncated integral. Integrate and sum (15), using positive exponential weights and the independence of the \(b_{y\ell}\). The weights have uniformly bounded maximum and total \(O(L^d t)\), because spatial spheres have polynomial growth and the time kernel sums geometrically. Thus precisely the same exponential-moment calculation as [6, Eq. (12)] gives the d-dimensional estimate
\[
 \log E e^{v|B_w(t)-B_{w,R}(t)|}
      \le C v e^{-aR} L^{d-1}t,\qquad
      0\le v\le cL e^{aR}.                                  \tag{16}
\]
Take \(R=\lceil A\log L\rceil\) with A sufficiently large. The unit-time block variables
\(Y_{e,\ell}=L w_e\int_\ell^{\min(\ell+1,t)}j_e^{(R)}(s)ds\)
have uniform exponential moments. Their sum is \(L B_{w,R}(t)\); a dependency graph has \(D\le C(R+1)^{d+1}\) colors/maximum degree plus one, since overlapping windows have bounded space-time radius. There are at most \(CL^d(t+1)\) variables. The connected-component lemma [6, Eq. (13)] gives an analytic log moment with mean and quadratic variance and cubic remainder \(C|{\cal V}|D^8|z|^3\) on \(|z|\le c/(2D^3)\). Apply it at \(z=1/L\) (all fixed tilt parameters are absorbed in w). For \(t\ge1\) the resulting cubic error is
\[
 O\big(t L^{d-3}(R+1)^{8(d+1)}\big)
   =o(t L^{d-2}).
\]
The difference in the mean due to truncation is \(O(t L^{d-1}e^{-aR})\). The integrated covariance row difference in truncating is \(O((R+1)^{d+1}e^{-a'R})\): for nearby space-time pairs use (15) and the uniform second moments, for separated ones the truncated covariance vanishes and (12) controls the tail. Multiplying by the weights gives variance error \(O(t L^{d-2}(R+1)^{d+1}e^{-a'R})\). Thus after scaling by \(L^{2-d}/t\) these errors all vanish. Finally apply the two Hölder bounds [6, Eq. (18)] for the full and truncated logarithmic moments, with \(\eta=1/\log L\) and the error (16). After scaling, the error contribution is \(O(L e^{-aR})\), and the small changed weight factors \(1+\eta\) make vanishing changes to the bounded mean and variance coefficients. This gives the full bulk approximation
\[
 \frac{L^{2-d}}{t}\log E e^{B_w(t)}
 =L^{2-d}E\sum_e w_ej_e+
        \tfrac12 L^{2-d}t^{-1}\operatorname{Var}B_w(t)
           +o_L(1),\quad t\ge1,                            \tag{17}
\]
uniformly on every compact set of the finite joint tilt parameters, and uniformly over this entire time range. Combining (14) with its temporal triangle error \(O(1/t)\) establishes the joint bulk-current part of (2).

### 3.2 Rényi in all dimensions and the signed endpoint estimate

The reference force difference in [4] is
\(b_x(q)=T_x\sum_{y\sim x}(\beta_y-\beta_x)\partial_x V(q_y-q_x)/2\)
with the natural orientation, and no fixed-exterior boundary term. It obeys
\[
 |b_x(q)|\le C L^{-1}\sum_{y:\operatorname{dist}(x,y)\le1}|q_y|,\quad
 \|\nabla b\|_{\rm weighted\,op}\le C/L .
\]
Thus the reference drift is a small uniformly weighted-Lipschitz perturbation of the contracting actual drift, so both admit the same-noise stationary pullback with contraction for large L. The proof of [6, §5] then applies on the lattice in d dimensions: use the local deterministic variation-of-constants contraction kernel to convolve the ordinary force difference with the reference-state noise envelope. The convolution of two exponential spatial kernels with the polynomial ball growth and time kernels is bounded by an exponential kernel of smaller rate. The pointwise difference of the two stationary states at site x satisfies
\[
 |z_x(s)-\bar z_x(s)|\le (C/L)\sum_{y,\ell\le s}
                e^{-a(\operatorname{dist}(x,y)+s-\ell)} b_{y\ell}.
\]
Squaring with summable weights, summing over sites, and adding the two force-square integrals from time 0 to 1 yields the analogue of [6, Eq. (21)] with coefficients \(L^{-2}\) and total weight \(O(L^d)\), maximum weight bounded:
\[
 |X_0-\bar X_0|^2+\int_0^1(\|b(q(s))\|^2+
                               \|b(\bar q(s))\|^2)ds
 \le C L^{-2}\sum_{y,\ell\le1}w_{y\ell}b_{y\ell}^2,
 \quad \sup w_{y\ell}\le C,\quad \sum w_{y\ell}\le C L^d .
\]
Independence gives log exponential moments at every fixed positive argument u bounded by \(C_u L^{d-2}\) for sufficiently large L. Use the unit-time Hermite meeting control of [4, §4] exactly as upgraded in [6, §5]: its squared Girsanov cost is bounded by the left of this estimate times a constant, by the global drift Lipschitz bound and the linear initial displacement. The Girsanov likelihood satisfies the same exponential martingale Cauchy estimate as [6], and data processing of the terminal Renyi divergence yields (5) in each direction. All constants may depend on the fixed order s; no claim for every s at a fixed finite L is required.

Let \(f=d\mu_L/d\rho_L\) and write \(R_L(t)=\log f(X_0)-\log f({\cal R}X_t)\). A sharper estimate than using absolute logarithms is useful when \(d=1\). For any fixed real v, (5) directly gives
\[
 \log E_{\mu_L} f(X)^v\le C_v L^{d-2},\qquad
 \log E_{\mu_L} f({\cal R}X)^v\le C_v' L^{d-2}.              \tag{18}
\]
Indeed the first integral is \(\int f^{1+v}d\rho_L\). For exponent larger than one use forward Rényi, for negative exponent use reverse Rényi, and for exponent in [0,1] use Jensen to bound it by one. For the second integral, Cauchy–Schwarz against \(\rho_L\) bounds it by
\((\int f^2 d\rho_L)^{1/2}(\int f({\cal R}x)^{2v}d\rho_L)^{1/2}\);
the second factor equals the direct f power because \(\rho_L\) is momentum-reversal invariant, and each is either bounded by one or by the appropriate Rényi estimate. Thus stationarity and Cauchy–Schwarz give the **signed** bound
\[
 \log E e^{vR_L(t)}\le C_v L^{d-2}
       \qquad (v\in\mathbb R\text{ fixed},\ t\ge0,\ L\text{ large}).
 \tag{19}
\]
The signed estimate contains no extra \(\log 2\), which matters when \(L^{d-2}\to0\).

For any fixed tilts write the full joint exponent as \(B_w(t)+\theta R_L(t)\) by (1). Hölder gives
\[
 \begin{split}
 \log Ee^{B_w+\theta R}
 &\le (1+\eta)^{-1}\log Ee^{(1+\eta)B_w}
      +\frac{\eta}{1+\eta}\log Ee^{(1+\eta)\theta R/\eta},\\
 \log Ee^{B_w+\theta R}
 &\ge (1+\eta)\log Ee^{B_w/(1+\eta)}
                  -\eta\log Ee^{-\theta R/\eta}.
 \end{split}
\]
The second follows by applying Hölder to \(B_w/(1+\eta)=(B_w+\theta R)/(1+\eta)-\theta R/(1+\eta)\). For fixed \(\eta>0\), after scaling \(L^{2-d}/t_L\), the endpoint terms tend to zero as soon as \(t_L\to\infty\), by (19), in any d. The bulk terms converge uniformly on compact tilt sets by (17),(14); then let \(\eta\downarrow0\) and use continuity of the exact quadratic. All constants in (18),(19) can be taken uniform for v in a fixed bounded interval, by using the maximum order and the convexity/Jensen bounds for intermediate orders. This proves (2) for the actual full entropy, with no hypothesis \(t_L/L\to\infty\) in d=1. In particular at length-proportional observation time in one dimension, it proves convergence of the actual entropy generating function for every fixed real tilt, rather than only \([0,1]\).

### 3.3 Fixed-volume pressures and large deviations

For each compact set of tilt parameters and sufficiently large L, the argument of [6, §6] gives equality and existence of the fixed-volume long-time pressures for the joint bulk and full entropy exponents. We explicitly verify why its hypotheses are identical here. The Feynman–Kac potential is \(F_w(z)=\sum_e w_e j_e(z)\), whose absolute value is bounded by \(C L^{-1}\|z\|^2\) because the graph degree is fixed and the current has local quadratic growth. The same unweighted transformed dissipativity and bounded noise operator norm hold in all d. Therefore the Gaussian exponential supersolution \(W=e^{a\|z\|^2}\), with uniformly small a, gives for a fixed small time step \(\tau>0\),
\(Q_\tau W\le C_L W^{\zeta}\) with \(\zeta<1\), and \(Q_s W\le C_L W\) for \(0\le s\le\tau\), exactly as [6, Eq. (24)]. The stationary \(\mu_L\) has finite W moment by the pathwise noise envelope (15) for states, summing the site squared norms; \(\rho_L\) likewise by its uniformly positive quadratic lower energy bound. Constants \(C_L\) are allowed to depend on volume in the positive-kernel theorem. Short-time Gaussian bridge density of the weighted kinetic transition, and its continuity and positivity, are established by exactly the direct integration-by-parts proof of [6, §6]; it uses only the globally Lipschitz force, linear-growth coefficients and the same upper bound \(C\|z\|^2/L\) for the potential. In each coordinate the free kinetic noise covariance is the same nonsingular two-dimensional Gaussian covariance; its centered bridge supremum is bounded in terms of Brownian suprema as before. Thus all the hypotheses of the actual Ferré–Rousset–Stoltz positive-kernel theorem [7, Assumptions 1–3, Theorems 1–2] hold, with no dimension-uniform kernel spectral constants needed.

For the full entropy, the initial finite measure is \(f^{1+\theta}\rho_L\) and terminal positive weight \(f({\cal R}x)^{-\theta}\), in the positive-tilt convention of (2). Estimate (5) supplies every prescribed finite power needed in Hölder for sufficiently large L, including finite W moment of this initial measure (choose W sufficiently small) and finite \(L^r(\mu_L)\) norm of the terminal weight. The short-time power-Harnack smoothing of [6, Eq. (27)–(29)] uses only the actual global drift Lipschitz bound, diagonal noise inverse bound and Hermite meeting; all remain uniform over L. Its use with the same potential upper bound gives a continuous strictly positive terminal function in the W-weighted sup space after one step. Positive-kernel normalized iterate convergence and the fractional-time squeezing on a compact set in [6, §6] then give the same leading eigenvalue pressure with this endpoint pair as with bulk stationary path weights. The existence of each inner long-time limit is therefore established, rather than inferred from the simultaneous-time estimate. Applying (17) after this long-time limit proves the second order-of-limits assertion in Theorem 1. The finite entropy fluctuation symmetry is again the exact path involution relation.

If \(t_L L^{d-2}\to\infty\), equation (2) supplies the log moment limit at that speed for every fixed joint tilt. For the scalar entropy with nonconstant T, the quadratic limit is \({\cal D}(T)(\theta+\theta^2)\) at positive tilt and \({\cal D}(T)>0\). Chernoff bounds give exponential tightness and the Gärtner–Ellis theorem gives the asserted full rate. The same theorem gives the joint finite-current LDP: its finite differentiable quadratic limit is essentially smooth on all \(\mathbb R^r\). In the singular covariance case its Legendre transform is infinite off an affine subspace; the gradient range is that affine subspace and supplies the lower bound at each point with finite rate (equivalently restrict to a maximal independent set of test fields, with the null coordinates superexponentially concentrated). A null macroscopic field combination has both mean and variance zero by the expression for \({\cal P}_T\); the joint support statement follows from the exact limit and Chernoff with arbitrarily large fixed tilts. No claim about an infinite-dimensional field LDP is needed.

## 4. Self-consistent cylinder branch in every dimension

For completeness specialize also to the actual self-consistent branch of [3] on the cylinder, whose profile is not exactly a sample of a fixed T. For a fixed small bias, its longitudinal temperatures depend only on the layer index, have uniform \(O(L^{-1})\) gradient bound, converge uniformly to \(T_*(u_1)\), and their longitudinal gradient differences from that profile vanish in the layer \(\ell^1\) norm, as proved in [3]. The same statements hold for inverse temperatures by compact positivity and uniform profile convergence. The stationarity and covariance row proof in §2.2 works for these profiles without requiring the second derivative of an interpolant: the weighted noise-difference estimate uses only their discrete Lipschitz bound, and local mean entropic coefficient can be obtained directly from the constant self-consistent current. Indeed the mean entropy production is
\[
 L^{d-1}J_L(\beta_r-\beta_l),\qquad
 LJ_L\to\int_{T_r}^{T_l}\kappa(s)ds
\]
by [3]. For the variance replace the layer weights by the sampled inverse-temperature gradients of \(T_*\). Their full bond \(\ell^1\) difference is \(L^{d-1}o(1)\), and their sup norms are \(O(L^{-1})\). The integrated covariance absolute row bound (12) therefore makes the difference of the two variance sums \(o(L^{d-2})\). The local equilibrium comparison and Riemann sum give the exact coefficient
\[
 {\cal D}(T_*)=
 \left(\int_{T_r}^{T_l}\kappa(s)\,ds\right)
 \left(\int_{T_r}^{T_l}s^{-2}\,ds\right) .                   \tag{20}
\]
The equality also follows directly from the nonlinear Fourier equation \(-\kappa(T_*)T_*'=I_\delta\). The pressure, Rényi and signed endpoint arguments of §3 require only the uniform discrete gradient bound, not smoothness of the finite profiles. Consequently (4),(5) and the scalar LDP hold for this actual self-consistent branch in every d with (20) in place of the arbitrary-profile functional.

In dimensions d≥3 the earlier [4] global local-Gibbs comparison proves that the actual and inhomogeneous Gibbs stationary laws have total variation distance tending to one on this branch. The Rényi bound here grows on precisely the same \(L^{d-2}\) scale; the endpoint effect nevertheless vanishes after division by the growing observation time t. Thus global stationary inequivalence is compatible with the exact entropy-current pressure equality. No assumption of global Gibbs equivalence was used in d≥2.

## 5. Exact nonlinear minimum of macroscopic entropy production

The original [1] self-consistent model proves minimum entropy production to leading order in small boundary temperature difference. The following macroscopic statement identifies what happens at a genuinely finite bias in the strong-friction subclass, including explicit competitors to the self-consistent profile. It is an exact minimization of the limiting microscopic entropy production functional over prescribed \(C^{1,1}\) profiles, not a claim that all finite-size minimizers converge or that arbitrary rough profiles obey a variational convergence theorem.

On the cylinder, prescribe unequal positive constants \(T_l,T_r\) at the two longitudinal boundary faces; assume \(T_l>T_r\) for definiteness. Let
\[
 F(s)=\int_{T_r}^s\frac{\sqrt{\kappa(r)}}{r}\,dr .
\]
This is strictly increasing, continuously differentiable with locally Lipschitz derivative on the positive compact allowed temperature range, since \(\kappa\) is positive locally Lipschitz. Its inverse is \(C^{1,1}\) on that range. For any admissible prescribed profile T, the chain rule gives
\[
 {\cal D}(T)=\int_\Omega|\nabla F(T(u))|^2du.
\]
A profile may leave the interval \([T_r,T_l]\) but remain in a positive bounded interval; the following lower bound still holds, and the optimizer will lie between the boundary values. Fix a transverse coordinate. Cauchy–Schwarz along the longitudinal unit interval gives the lower bound
\(\int_0^1|\partial_1 F(T)|^2 du_1\ge(F(T_l)-F(T_r))^2\).
Integrate over transverse coordinates and use the nonnegative transverse derivative terms. Equality requires \(F(T)\) to be the affine interpolation on every longitudinal fiber and independent of transverse coordinates; by continuity this characterizes a unique profile. Since its inverse construction belongs to \(C^{1,1}\), it is admissible. Hence the exact minimum and unique minimizer are
\[
 {\cal D}_{\min}=
       \left(\int_{T_r}^{T_l}\frac{\sqrt{\kappa(s)}}s\,ds\right)^2,\qquad
 F(T_{\min}(u))=(1-u_1)F(T_l)+u_1F(T_r).                    \tag{21}
\]
The self-consistent Fourier profile instead has \(K(T_*(u))\) affine, \(K'(s)=\kappa(s)\), and its value (20) satisfies
\[
 {\cal D}(T_*)=
    \left(\int_{T_r}^{T_l}\kappa(s)\,ds\right)
    \left(\int_{T_r}^{T_l}\frac{ds}{s^2}\right)
 \ge \left(\int_{T_r}^{T_l}\frac{\sqrt{\kappa(s)}}s\,ds\right)^2
       ={\cal D}_{\min}.                                   \tag{22}
\]
Cauchy–Schwarz is strict unless \(\sqrt{\kappa(s)}=C/s\) almost everywhere on the bias interval; by continuity this is exactly \(\kappa(s)=C^2/s^2\) throughout that interval. In the equality case the two profile transformations are affine changes of each other on the interval and the minimizers coincide. Otherwise the difference in (22) is strictly positive, and for every sufficiently large cylinder the sampled explicit minimizing thermostat profile has strictly lower stationary entropy production than the constructed self-consistent branch at that fixed bias, by the proved limiting means after scaling. Both have the same imposed boundary temperatures; the competitor is a prescribed non-self-consistent bulk reservoir profile, exactly as allowed in the minimum-entropy comparison. Thus the self-consistent branch is not a global finite-bias minimizer among all profiles in this case. This does not contradict the source's linear-response entropy minimum, which treats the leading quadratic order near equilibrium.

For the harmonic specialization \(\kappa(s)=\kappa_0>0\) independent of s (the established harmonic conductivity of [8]), the two explicit expressions are
\[
 {\cal D}_{\mathrm{SC}}=\kappa_0\frac{(T_l-T_r)^2}{T_lT_r},
 \qquad {\cal D}_{\min}=\kappa_0[\log(T_l/T_r)]^2,
 \qquad T_{\min}(u)=T_l(T_r/T_l)^{u_1}.
\]
The first is strictly larger for all unequal endpoints (by strict Cauchy–Schwarz in (22)); for the actual branch comparison the existence scope is the fixed-small-bias branch under consideration, though the harmonic exact model has the classical profile at arbitrary positive bias. The harmonic example is a particularly transparent instance of the nonlinear distinction, not a claim of first harmonic conductivity or a universal failure of Prigogine's near-equilibrium principle.

## References and scope

[1] F. Bonetto, J. L. Lebowitz, J. Lukkarinen, S. Olla, *Heat conduction and entropy production in anharmonic crystals with self-consistent stochastic reservoirs*, J. Stat. Phys. 134 (2009), 1097–1119, https://arxiv.org/pdf/0809.0953v2. Model, local energy balance, linear-response minimum entropy production and conductivity. The classical near-equilibrium minimum-entropy principle is an antecedent, not contradicted beyond its scope by the finite-bias comparison.

[2] Blake Stone, *Linear-response Fourier law for uniformly convex anharmonic crystals with self-consistent reservoirs*, January 1, 2027, https://github.com/blakestone-x/math/blob/c808375f1fbc133c1c7a56d52d0c74baef7c2a50/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-UniformlyConvexAnharmonicSelfConsistentReservoirs-ExactLinearResponseFourierLimit-20270101/paper.md.

[3] Blake Stone, *Nonlinear Fourier law at fixed small bias for uniformly convex anharmonic crystals with self-consistent reservoirs*, January 1, 2027, https://github.com/blakestone-x/math/blob/283a84e4b7ed348323c06114e384844cc388ced5/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-StrongFrictionAnharmonicSelfConsistentReservoirs-FixedSmallBiasNonlinearFourierLaw-20270101/paper.md. Actual all-site derivative Eq. (14), equilibrium gradient identity before Eq. (19), weighted contraction and branch.

[4] Blake Stone, *Global local-Gibbs equivalence and its sharp dimension threshold in strongly damped anharmonic heat conduction*, January 1, 2027, https://github.com/blakestone-x/math/blob/9ef903a9cfd503838c22b24d613e506162518cfb/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-UniformlyConvexReservoirs-GlobalLocalGibbsEquivalence-SharpEntropyDimensionPhase-20270101/paper.md.

[5] Blake Stone, *Brownian entropy-production fluctuations at the macroscopic transport scale in a self-consistent anharmonic reservoir chain*, January 1, 2027, https://github.com/blakestone-x/math/blob/9cd6b6f9ee411a39c2d2cc470214ee07de1802a7/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-StrongFrictionReservoirChain-MesoscopicEntropyProduction-BrownianFluctuationLaw-20270101/paper.md.

[6] Blake Stone, *Exact thermodynamic-limit entropy pressure for the strongly damped self-consistent anharmonic reservoir chain*, January 1, 2027, https://github.com/blakestone-x/math/blob/2d43609acf09701653337adb54d6ffdbcfaacd81/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-StrongFrictionReservoirChain-ExactLongTimeEntropyPressure-QuadraticLargeDeviationPrinciple-20270101/paper.md. Companion one-dimensional fixed-small-bias theorem; uses the weak-tilt connected-set expansion, pathwise error control, Rényi upgrade and weighted spectral pressure.

[7] Grégoire Ferré, Mathias Rousset, Gabriel Stoltz, *More on the long time stability of Feynman–Kac semigroups*, https://arxiv.org/abs/1807.00390. Actual Theorems 1–2 and Assumptions 1–3. Used via [6] with verified model hypotheses.

[8] F. Bonetto, J. L. Lebowitz, J. Lukkarinen, *Fourier's law for a harmonic crystal with self-consistent stochastic reservoirs*, J. Stat. Phys. 116 (2004), 783–813, https://arxiv.org/abs/math-ph/0307035. Classical harmonic conductivity, independent of temperature.

[9] J. L. Lebowitz and H. Spohn, *A Gallavotti–Cohen-type symmetry in the large deviation functional for stochastic dynamics*, https://arxiv.org/abs/cond-mat/9811220. Classical exact path entropy involution; finite-chain fluctuation results in boundary-reservoir models are also distinct antecedents, as credited fully in [6].

Current targeted literature search locates the original source's explicit leading-order minimum-entropy theorem, harmonic conductivity and conventional thermodynamic gradient formulas, not the exact all-profile thermodynamic weighted-current pressure for this strongly damped anharmonic microscopic model. The novelty scope is the proved local all-profile response and rigorous limiting pressure, exact nonlinear variational comparison within the specified class, and equality for the full entropy despite stationary global inequivalence. We do not claim to discover the phenomenological heat entropy production formula, prove a full arbitrary-profile finite-size variational theorem, or resolve the original boundary-only anharmonic-chain fluctuations.


## Audit receipt

Independent cold reviews passed the arbitrary-profile all-site response and equilibrium tensor geometry (including boundary layers), dimension-uniform pressure normalization, signed full-entropy endpoint comparison, joint cumulant and rate-function assertions, and the nonlinear minimum-entropy comparison. Current source checks locate the credited classical small-bias and macroscopic entropy-production principles, not this all-profile microscopic joint pressure theorem.

