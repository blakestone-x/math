# Program 3 · Can depth predict gravity?

A random partial order with no metric in its sampling rule admits both a flat depth law and a curved one. The difference can come entirely from how gates are priced. Even with all costs fixed to one, identifying a separate physical metric requires a rule relating event count to physical volume.

## 1. A finite obstruction in any dimension

Let a finite region of a time-oriented Lorentzian manifold of spacetime dimension \(d\) carry Poisson events of intensity \(c\,\rho\,dV_g\), with \(c>0\) and \(\rho>0\). Observe the causal order, all counts, and costs fixed by the same rule in both models. The rule can use the sampled locations and order but receives no extra metric data. For every smooth positive \(a\), the transformation

\[
(g,\rho) \longmapsto (a^2g,a^{-d}\rho)
\]

preserves the entire observation law at every \(c\). Indeed, positive conformal rescaling preserves future causal cones, and \(dV_{a^2g}=a^d dV_g\). Use exactly the same point realization in both models. This proof survives revealing the locations in a common chart and subsequently erasing them.

Suppose a target has values \(r_1,r_2\) in the two models. For any estimator and any \(0<\epsilon<|r_1-r_2|/2\), at least one model has probability at least \(1/2\) of an absolute error exceeding \(\epsilon\). The two success intervals are disjoint under a common data law. No amount of sampling resolves this ambiguity. A law fixing the density per unit physical volume excludes the variable-density alternative. Standard faithful Poisson sprinkling imposes precisely such a calibration.

This argument concerns a *separately posited* physical metric. If physical time is defined solely by depth, the two interpretations give identical depth-clock predictions. The remaining challenge is to derive why all independent clocks and matter fields should agree with those predictions.

## 2. What weighted depth does recover

Take a compact rectangle in two order coordinates \(u,v\), and Poisson points of intensity \(N f(u,v)\,du\,dv\). Let \(w,f\) be positive continuous functions. Order points by strict increase of both coordinates. For two fixed comparable corners \(p,q\), write \(D_N(p,q)\) for the greatest sum of vertex costs \(w\) on a chain in the rectangle between them. Then in probability

\[
\frac{D_N(p,q)}{2\sqrt N}\ \longrightarrow\
\sup_{\gamma:p\to q}\int w(\gamma)\sqrt{f(\gamma)}
                 \sqrt{\dot u\,\dot v}\,ds .
\]

Curves are absolutely continuous and coordinatewise nondecreasing. Set \(u=t-x,\ v=t+x\), with propagation speed one. The limit is Lorentzian time separation for

\[
g_{\rm eff}=h^2(-dt^2+dx^2),\qquad h=w\sqrt f .
\]

The order already supplies the cone structure. The leading distance law sees only \(h\). With known chart and normalization, all infinitesimal static separations recover \(h\) by division by \(\Delta t\), since the shrinking diamond bounds that quotient between its minimum and maximum of \(h\). Counts and observed costs can separately distinguish \(f\) and \(w\). The stronger exact obstruction in §1 arises when \(f=\rho\Omega^2\) for an unknown physical metric \(g=\Omega^2(-dt^2+dx^2)\), with \(c=2N\) because \(du\,dv=2\,dt\,dx\). In that case \(g_{\rm eff}=w^2\rho g\). Agreement up to a single global scale requires \(w\sqrt\rho\) constant.

### Proof of the weighted limit

For uniform points on a fixed rectangle, ordinary height divided by twice the square root of sample size tends to one in probability by the classical longest increasing subsequence theorem [1]. Conditioning on the Poisson count gives the corresponding intensity result. By thinning and superposition, normalized weighted height on a fixed subrectangle \(B\) lies between

\[
(\min_B w)\sqrt{\min_B f}\sqrt{|B|}
\quad\text{and}\quad
(\max_B w)\sqrt{\max_B f}\sqrt{|B|}
\]

up to errors tending to zero in probability. These bounds hold simultaneously for all rectangles with a common additive error tending to zero in probability. To see this, sandwich each rectangle between inner and outer rectangles on a finite grid. Use monotonicity, a finite union bound and then refine the grid. Area square roots change uniformly little, extrema on nonempty approximations change uniformly little by continuity, and missing inner rectangles have vanishing area in the limit.

Split a monotone curve into pieces with \(\Delta u+\Delta v\le\delta\) by equal steps in \(u+v\). At fixed \(\delta\) the number is bounded independently of the curve. For each piece the two coefficients above differ from \(h\) anywhere in its enclosing rectangle by at most \(\omega(\delta)\to0\). Also

\[
\sum_i\sqrt{\Delta u_i\Delta v_i}\le\sqrt{(u_q-u_p)(v_q-v_p)} .
\]

For a lower bound concatenate maximal chains in the deterministic piece rectangles of any fixed near-optimal curve, omitting zero-area pieces. Boundaries contain no points almost surely. Cauchy–Schwarz bounds the integral of \(\sqrt{\dot u\dot v}\) on each piece by the square root of its rectangle area. For the upper bound interpolate the maximizing sample chain including both corners, split as above, and apply the simultaneous upper bounds. Straight chords between split points realize exactly those square roots for unit coefficient, so their weighted integral bounds the resulting sum up to the same continuity error. First take \(N\to\infty\), then \(\delta\to0\). The argument also holds for a fixed number \(n\) of independent uniform square points with \(N=n\), using binomial counts. This reasoning uses deterministic smooth-scale costs. Arbitrary random marks need a separate limit theorem.

## 3. A construction using only a finite order

Draw a uniform permutation of \(n\) objects, intersect its order with the natural order and erase both rankings. This specifies the law of an abstract poset without durations, a metric or a physical coordinate system. It does choose a special family of orders. Realize it for analysis by ranking \(n\) independent uniform square points in each coordinate.

For event \(i\) let \(P_i,F_i\) be the fractions of the other events strictly below and above it. Set

\[
S_i=\max\{0,(1+P_i-F_i)^2/4-P_i\},\qquad
w_i=1+\sin^2(2\pi\sqrt{S_i}).
\]

Conditional on its location, each count is marginally binomial with probabilities \(uv\) and \((1-u)(1-v)\), respectively. Hoeffding's inequality and a union bound give probability at most \(4n\exp[-2(n-1)\epsilon^2]\) of any fraction missing its target by more than \(\epsilon\). Thus \(S_i\) approaches \(t^2-uv=x^2\) uniformly in probability. The marks approach \(h(x)=1+\sin^2(2\pi x)\) uniformly. Replacing these marks by \(h\) changes depth by at most the largest mark error times ordinary height, which is \(O_{\mathbb P}(\sqrt n)\). Hence §2 applies.

Any positive continuous function of \(x^2\) can be programmed this way. Unit costs on the same orders yield flat depth geometry. The example encodes its desired profile through a chosen cost rule, which also uses future events. It supplies no online mechanism. A past-only alternative \(w_i=\exp(\beta P_i)\) gives \(h=\exp(\beta uv)\), with scalar curvature \(8\beta\exp(-2\beta uv)\) in the convention below. This alternative still assumes the total size for normalization and is generally time dependent.

## 4. Two clocks and an exact counterexample

Assume stationary probe clocks accumulate local depth along their paths, and signals follow the boundary of the continuum causal cone. A finite unconstrained interval depth maximizes over paths and can leave a probe's trajectory. Instead sum depths over a fixed partition of that trajectory, take the dense limit, then refine the partition. The shrinking-diamond bounds in §2 give \(d\tau=h(x)\,dt\) for static observers. Successive null signals have equal emission and reception coordinate-time gaps, as the travel time is constant. Consequently

\[
\frac{\nu_{\rm received}}{\nu_{\rm emitted}}
=\frac{h(x_A)}{h(x_B)}=\frac12,
\qquad x_A=0,\quad x_B=\tfrac14 .
\]

Choose pulses inside the square, for example emitted at \(t=1/4,3/8\). The curvature convention is \(R=-2h^{-2}(-\partial_t^2+\partial_x^2)\log h\). This gives \(R(0)=-16\pi^2\) for the static profile. Redshift alone cannot establish curvature, as \(h=e^{kx}\) gives a nontrivial static clock ratio with \(R=0\).

Now use **unit costs** with \(f=h^2\) instead. The two interpretations below have exactly the same finite data law by §1. The last two columns describe independent ideal clocks and curvature of the proposed physical metric.

| Physical interpretation | \(\Omega\) | \(\rho\) | Frequency ratio | \(R(0)\) |
|---|---:|---:|---:|---:|
| Uniform sampling per physical volume | \(h\) | \(1\) | \(1/2\) | \(-16\pi^2\) |
| Variable sampling per physical volume | \(1\) | \(h^2\) | \(1\) | \(0\) |

Depth predicts \(1/2\) in both. The cost-designed model in §3 shares that continuum limit but has a different finite law. No source equation, clock dynamics, or general relativistic field equation has been derived here.

## 5. Numerical check and sources

Run `python gravity.py > gravity.csv` with NumPy. The code checks the count and maximum-weight algorithms on every permutation of sizes 2 through 7. In the model of §3 it then measures weighted depth divided by ordinary depth in two fixed null-coordinate squares of side \(1/8\) centered at \(t=1/2\) and the two probe positions. Latent coordinates select the probes. The ratio of the two gains averaged \(0.5369,\ 0.5181,\ 0.5068\) at \(n=4096,\ 16384,\ 65536\), respectively. At the last size, the Monte Carlo standard error was \(0.0012\) over 60 trials. These are finite-window diagnostics. They do not simulate signal transport or implement the second limit of shrinking windows.

1. [Deuschel and Zeitouni, *Limiting Curves for IID Records*, Theorem 2](https://cims.nyu.edu/~zeitouni/pdf/recordfinalsent.pdf). The nonuniform unweighted variational law and the uniform normalization are prior results.
2. [Erland, Kaupužs, Steiner and Bachmat, §IV C–D, equations 3–4](https://arxiv.org/pdf/2012.11246). A scheduling model already uses spatially varying deterministic service costs in a Lorentzian curve functional. At zero congestion this includes the uniform product-order case.
3. [Major, Rideout and Surya, *On Recovering Continuum Topology from a Causal Set*](https://arxiv.org/abs/gr-qc/0604124) and [Surya's review](https://arxiv.org/abs/1903.11544) give context for faithful embedding and continuum recovery. The variable physical density in §1 deliberately relaxes that assumption.
