# Once-reinforced random walk at diverging reinforcement: quantitative Eden coupling, exact mesoscopic range shape and occupation profile

Blake Stone — January 1, 2027

## Abstract

We identify an exact strong-reinforcement limit of the discrete nearest-neighbour once-reinforced random walk on \(\mathbb Z^d\). After time is divided by reinforcement strength, the traversed-edge process converges to an explicit edge-growth chain. Its intrinsic clock makes the visited vertex set a standard exponential first-passage-percolation infection set. A quantitative uniform coupling through \(M\) edge discoveries has error \(O_d(M^3\log(M+1)/\beta)\), where \(\beta\) is the reinforced edge weight. Consequently the exact range exponent \(d/(d+1)\), deterministic shape, volume constant and normalized macroscopic occupation profile hold in a joint diverging-reinforcement, growing-time regime. This proves a mesoscopic analogue of the shape and matching-range questions in Bou-Rabee–Peres [1, §9 Problems 1–2]. Their fixed-reinforcement statements remain unresolved here. The first-passage-percolation shape theorem and mesoscopic averaging ideas are classical and explicitly credited.

## 1. Model and exact theorem

For \(d\ge2,\ \beta\ge1\), begin a nearest-neighbour walk \(X_0=0\). Each undirected lattice edge has weight one before its first traversal and weight \(\beta\) thereafter. At every discrete step select an incident edge with probability proportional to its current weight. Write \(E_n\) for traversed edges, \(R_n\) for visited vertices and \(L_n(x)=\#\{0\le j<n:X_j=x\}\).

Let \(T\) be the usual first-passage metric on \(\mathbb Z^d\) with independent rate-one exponential passage times on undirected nearest-neighbour edges. Denote its deterministic limiting norm by \(\mu\), its unit ball by \(B=\{y:\mu(y)\le1\}\), and \(V=|B|\) its Lebesgue volume. We use the classical exponential first-passage shape theorem [2,3]. In particular \(0<V<\infty\). Put
\[
 p=\frac d{d+1},\qquad a=\left(\frac{d+1}{2d V}\right)^{1/(d+1)} .
\]

**Theorem 1.** Suppose \(\beta\to\infty\), \(n=n(\beta)\) is an integer, \(s=n/\beta\to\infty\), and
\[
 \frac{s^{3p}\log(s+2)}{\beta}\longrightarrow0.             \tag{1}
\]
Then, in probability,
\[
 d_{\mathrm H}\!\left(s^{-1/(d+1)}R_n,aB\right)\to0,\qquad
 \frac{|R_n|}{s^p}\to Va^d,\qquad \frac{|E_n|}{s^p}\to dVa^d.       \tag{2}
\]
Here the Hausdorff distance is between the rescaled finite vertex set and the compact body. Moreover the probability measures
\[
 \frac1n\sum_{j=0}^{n-1}\delta_{X_j/s^{1/(d+1)}}
 \ \Longrightarrow\ 2d(a-\mu(y))_+\,dy                    \tag{3}
\]
converge weakly in probability. The displayed density integrates to one. All statements are joint for finitely many positive multiples of the observation time, with the corresponding spatial normalization. In particular the shape and range limits also hold in the iterated limit \(\beta\to\infty\) at fixed \(s\), followed by \(s\to\infty\). No claim for fixed \(\beta\) is made.

The exact limiting mechanism at fixed \(s\) is as follows. Initially take a uniformly chosen incident origin edge \(E=\{\{0,e\}\}\), with its two endpoints marked visited. For any finite nonempty connected traversed edge set \(E\), write \(k=|E|\), \(D_E(x)\) for the number of its incident edges at a visited vertex, \(b_E(x)=2d-D_E(x)\), and \(B_E=\sum_{x\in R(E)}b_E(x)\). Consider a pure birth edge chain which adds each unused *oriented* incidence \(x\to y\), \(x\in R(E)\), at rate \(1/(2k)\). If both endpoints of an unused undirected edge are visited, either orientation adds the same undirected edge, so its total rate is \(1/k\). Retain the orientation as a mark for coupling. Its total discovery rate is \(B_E/(2k)\), which is positive, bounded above by a dimensional constant, and at least \(1/(2k)\).

**Theorem 2 (quantitative finite-discovery coupling).** Embed the original walk as a continuous process with independent exponential holding times of rate \(\beta\), in the time variable \(s\). Reset the clock to zero after its first edge traversal. For every \(\beta\ge1\) and integer \(M\ge1\), one can couple its marked edge discoveries, including exact continuously distributed holding times between discoveries, with the preceding pure birth chain, so that they agree through the first \(M\) **subsequent** discoveries except on an event of probability at most
\[
 C_d M^3\log(M+1)/\beta.                                  \tag{4}
\]
The first step is common by construction. In particular, fixed finite \(s>0\) gives convergence in law of the edge chain. For the original non-Poissonized process the same finite-dimensional fixed-\(s\) laws follow by time concentration and absence of deterministic positive-time jumps. The positive-time limiting jump process begins with one edge at time zero.

## 2. Fast dynamics on a frozen graph

In the Poisson embedding, the original total rate is \(\beta\) and the jump chain is unchanged. Once a nonempty connected \(E\) has been discovered, until the next discovery it makes only old-edge moves on its finite vertex set. Decompose its generator into an internal conservative generator \(K\) plus killing, marked by the next unused oriented incidence. Put
\[
 m_x=\beta D_E(x)+b_E(x),\quad Z=\sum_xm_x=2\beta k+B_E,\quad
 \pi_x=m_x/Z.
\]
On an old edge incident at \(x\) the rate is \(\beta^2/m_x\), and on an unused incidence it is \(\beta/m_x\). Thus \(K\) is reversible for \(\pi\), with identical edge conductance \(\beta^2/Z\). For every unused incidence \(e=(x,y)\) its killing rate at site \(z\) is \(a_e(z)=\mathbf1_{\{z=x\}}\beta/m_x\); its stationary mean is \(\beta/Z\). The total killing rate \(a(z)=\sum_e a_e(z)\) satisfies \(0\le a(z)\le2d\).

Because \(|R(E)|\le k+1\), \(B_E\le2d(k+1)\). For \(\beta\ge1\), we have \(\pi_{\min}\ge c_d/k\) and \(\beta^2/Z\ge c_d\beta/k\). To bound the spectral gap of \(-K\), use
\[
 \operatorname{Var}_{\pi}g=\frac12\sum_{x,y}\pi_x\pi_y|g(x)-g(y)|^2
 \le\frac k2\sum_{\{u,v\}\in E}|g(u)-g(v)|^2.
\]
Indeed any two vertices are joined by a path of length at most \(k\); use Cauchy–Schwarz on that path and bound by the sum over every edge. Hence \(\operatorname{gap}(-K)\ge c_d\beta/k^2=:\lambda\). The same conclusion is trivial for \(k=1\). If \(P_t=e^{tK}\), the spectral decomposition of the reversible finite chain gives
\[
 \sup_x\|P_t(x,\cdot)-\pi\|_1
 \le m(t):=\min\{2,C_d\sqrt{k}\,e^{-\lambda t}\}.           \tag{5}
\]
This is the usual \(L^2(\pi)\) exponential contraction on centered functions, followed by Cauchy–Schwarz.

Let \(A\) be the multiplication matrix of the total killing rate \(a\), and \(\nu_t=\delta_x e^{t(K-A)}\) be the surviving subprobability from an arbitrary start \(x\). Set \(S(t)=\sum_z\nu_t(z)>0\), and \(q_t=\nu_t/S(t)\). Survival satisfies
\[
 S'(t)=-\nu_t(a),\qquad e^{-a_0(t-u)}S(u)\le S(t)\le S(u)
 \quad(0\le u\le t),\quad a_0=2d.
\]
Duhamel's formula and its total mass identity give
\[
 \nu_t-S(t)\pi=\delta_xP_t-\pi
       -\int_0^t \nu_u A(P_{t-u}-\mathbf 1\pi)\,du .
\]
For each nonnegative row vector \(\xi\),
\(\|\xi(P_v-\mathbf1\pi)\|_1\le m(v)\sum_z\xi(z)\).
Consequently
\[
 \|\nu_t-S(t)\pi\|_1
 \le m(t)+\int_0^t \nu_u(a)m(t-u)\,du.
\]
Crucially, one need not divide this bound by survival when integrating the coupling error. Put
\[
 \eta_k:=\int_0^\infty m(t)\,dt
 \le C_d k^2\log(k+1)/\beta .
\]
This follows by splitting (5) at \(C_d'\log(k+1)/\lambda\); integrate \(2\) before that time and the exponential tail after. Since \(\int_0^\infty \nu_u(a)\,du\le1\) by the survival derivative, Tonelli gives
\[
 \int_0^\infty\|\nu_t-S(t)\pi\|_1\,dt\le 2\eta_k.          \tag{6}
\]
This integrated unnormalized bound is what avoids any loss from a potentially small total discovery rate.

The actual deterministic conditional marked hazard at time \(t\) given survival since this discovery epoch is \(r_e(t)=q_t(a_e)\). Its discrepancy from the stationary hazard vector obeys
\[
 S(t)\sum_e |r_e(t)-\beta/Z|
 \le a_0\|\nu_t-S(t)\pi\|_1 .                             \tag{7}
\]
The desired ideal rate for each mark is \(r_e^*=1/(2k)\). Since \(B_E\le2d(k+1)\) and \(Z=2\beta k+B_E\),
\[
 \sum_e|\beta/Z-1/(2k)|
       =\frac{B_E^2}{2kZ}.                               \tag{8}
\]

For clarity, a mark/time law with deterministic hazards \(r_e(t)\) may be generated by independent inhomogeneous Poisson processes of those rates, taking the earliest mark. Couple this collection and the ideal constant-rate collection by sharing the Poisson processes of rates \(\min(r_e(t),r_e^*)\) and adding independent residual processes for their differences. The first different event can occur only while both collections have had no event. Let \(C(t)\) be that shared survival probability under this coupling. Since \(C(t)\le S(t)\) and \(C(t)\le e^{-r^*t}\), where \(r^*=B_E/(2k)>0\), its mismatch probability is at most
\[
 \begin{split}
 \int_0^\infty C(t)\sum_e|r_e(t)-r_e^*|\,dt
 &\le a_0\int_0^\infty\|\nu_t-S(t)\pi\|_1\,dt
       +\frac{B_E^2}{2kZ}\int_0^\infty e^{-r^*t}\,dt\\
 &\le 2a_0\eta_k+B_E/Z
 \le C_d k^2\log(k+1)/\beta.                              
 \end{split}\tag{9}
\]
In the first line apply (7) to the actual-to-stationary part and the ideal survival to the stationary-to-ideal part; integrate the residual event intensities. Thus no lower bound on the total ideal discovery rate is needed.

This uniform estimate includes every possible departure start \(x\) and every connected \(E\). The actual killed process's next-time/mark law agrees with the deterministic hazard construction because its survival and marked density are \(S(t)\) and \(S(t)r_e(t)\). One may sample the remaining path conditional on the next-time/mark pair by its usual regular conditional law, since all state spaces are standard Borel. This extends the coupling to the full process.

At a common successful discovery the state changes to the new graph, and the actual walker sits at the arrival vertex of its common oriented mark. Apply (9) afresh, conditionally. Sum over \(k=1,\ldots,M\), increasing the constant to absorb \(M+1\). This proves (4). Both processes are nonexplosive; the ideal rate is uniformly bounded, and the original Poisson embedding has constant total rate \(\beta\). Fixed-time convergence follows by bounding the probability that the ideal chain has more than \(M\) discoveries before time \(s\) by a Poisson tail and then taking \(\beta\to\infty\) and \(M\to\infty\). The actual initial holding time of rate \(\beta\) tends to zero and is removed temporarily only to align the first discovery.

## 3. Exact first-passage-percolation clock and asymptotics

Run a second edge process in intrinsic time \(t\), starting with the same two endpoints and initial edge. Each unused oriented incidence at a visited vertex now has rate one. The physical time of the pure birth chain of Theorem 2 is exactly
\[
 s(t)=\int_0^t 2k(u)\,du,                                  \tag{10}
\]
where \(k(u)\) is the number of crossed edges of the intrinsic process. Indeed on any fixed graph velocities \(ds/dt=2k\) convert each mark rate one to \(1/(2k)\). This clock is continuous, strictly increasing and unbounded.

At first visit of either endpoint of any unused undirected edge, start an independent exponential clock of rate one for the oriented incidence departing that endpoint. It runs until the edge is added. If the other endpoint gets visited by another route first, start a second independent clock of rate one in the reverse direction. The first of those clocks to ring adds the edge. This construction gives the required independent-rate mark process. Before the second endpoint is visited, the first clock is the unique possible transmission to it over that edge. Consequently the visited set in intrinsic time is exactly the usual first-passage infection with independent rate-one undirected waiting times assigned on first activation: call the first waiting time of edge \(e\) \(\xi_e\). The variables \(\xi_e\) can equivalently be assigned in advance independently to all edges, since an unused edge is not observed before either endpoint is visited. The subsequent reverse clock is irrelevant for whether that second endpoint first becomes visited. This is the classical Richardson/FPP representation. The single initial edge already present is simply omitted from the infection clocks; it joins two initial seed sites at time zero.

For a finite deterministic seed set with two vertices the shape theorem is unchanged: the union of the two single-source FPP balls has the same deterministic asymptotic body by the shape theorem at both sources and translation invariance. Randomizing over the finitely many initial origin edges does not change this. Thus almost surely
\[
 (1-\varepsilon)tB\cap\mathbb Z^d\subseteq R(t)
 \subseteq (1+\varepsilon)tB\cap\mathbb Z^d
 \quad\text{eventually for each }\varepsilon>0;             \tag{11}
\]
we use the lattice form of the classical shape theorem (the finite shift of the starting seed is absorbed in \(\varepsilon\)). In particular \(|R(t)|/t^d\to V\) and the rescaled visited set converges in Hausdorff distance.

We also need to count edges which have already been added, not merely edges available between visited endpoints. Once the first endpoint of \(e\) is visited at time \(T_e\), the edge is added by time \(T_e+\xi_e\) (possibly earlier by the reverse clock). For all deterministic edges in \([-C t,C t]^d\), the maximum of their first exponential delays is \(O(\log(t+2))\) almost surely. This follows by a union bound over \(O(t^d)\) edges at each integer \(t\) and Borel–Cantelli, then by monotonicity in the box size. Fix \(\varepsilon>0\). Every edge with both endpoints in \((1-\varepsilon)tB\) has both endpoints visited by time \((1-\varepsilon/2)t\), eventually almost surely, by (11) at that earlier time. All such edges are therefore added by \(t\) eventually. Their number is \(dV(1-\varepsilon)^d t^d+o(t^d)\), by lattice Riemann sums; boundary differences of a fixed convex body under translation by one lattice unit have asymptotically vanishing relative volume. Conversely \(k(t)\le d|R(t)|\), because every edge has both endpoints visited and degree at most \(2d\). It follows that
\[
 k(t)/t^d\longrightarrow dV\quad\text{a.s.}
\]
Together with (10),
\[
 s(t)/t^{d+1}\to 2dV/(d+1),\qquad
 t(s)/s^{1/(d+1)}\to a.                                  \tag{12}
\]
Inverting an increasing continuous clock gives the latter limit; the former follows by integration of the preceding asymptotic. Hence the ideal edge chain in physical time \(s\to\infty\) has the limits (2) almost surely, including \(|E|\sim dVa^d s^p\).

Now suppose (1) holds and put \(M=\lceil C s^p\rceil\), with a fixed \(C>dVa^d\). Then \(\beta/(M^3\log(M+1))\to\infty\). By (12), the ideal chain has fewer than \(M\) subsequent discoveries by time \(s\) with probability tending to one, and (4) tends to zero. In fact the same holds simultaneously through time \((1+\delta)s\) for any fixed \(\delta>0\), if we enlarge \(C\) accordingly. Thus the actual continuous process, with clock reset after its first edge, agrees with the ideal edge chain throughout that time window with probability tending to one. This proves (2) for the reset Poissonized process. Restoring the initial holding time changes the observation time by \(O_{\mathbb P}(1/\beta)=o_{\mathbb P}(s)\); monotonicity and the same pathwise ideal asymptotics at \((1\pm\delta)s\), followed by \(\delta\downarrow0\), give (2) without reset. The same argument proves simultaneous limits at fixed positive time multiples.

## 4. Occupation law: averaging within the explored graph

We next prove (3) in the same joint regime. Denote the continuous walk after its first step by \(Y_r\) and its edge graph by \(E(r)\). All clocks in this section are in physical scaled time \(r\). Fix a bounded continuous real test function \(F\) on \(\mathbb R^d\), scaled on the lattice by \(F_s(x)=F(x/s^{1/(d+1)})\). We may suppose \(\|F\|_\infty\le1\). Stop at the \(M\)-th subsequent edge discovery or deterministic time \(s\), whichever happens first, with \(M=\lceil Cs^p\rceil\) as in §3. Let \(\eta=C_d M^2\log(M+1)/\beta\). By (5) and the bound on the mixing integral following it, the solution on the finite old-edge graph
\[
 g_E=-\int_0^\infty P_u(F_s-\pi_E F_s)\,du
\]
satisfies \(K_Eg_E=F_s-\pi_EF_s\) and \(\|g_E\|_\infty\le\eta\), uniformly in every graph up to the stop. The sign of the Poisson equation follows by differentiating \(P_u\). Here \(\pi_E\) includes the weights \(\beta D_E+b_E\) of §2.

Define the stopped joint process \((Y_r,E(r))\) and the bounded corrector \(G(Y,E)=g_E(Y)\). At a discovery to a new graph, its change is at most \(2\eta\); for the final stopped jump assign its new value zero if necessary. Within graphs its generator is \(K_E\), and the aggregate discovery rate at a site is at most \(a_0=2d\). Therefore its full generator, before stopping, satisfies
\[
 {\cal L}G=F_s-\pi_EF_s+J,\qquad |J|\le 2a_0\eta .
\]
All dynamics before the stop lie in a finite state space (connected graph with at most \(M+1\) edges rooted at the origin), and finite total jump rate, so ordinary Dynkin martingales apply. With \(\tau\le s\) the stop time, the martingale \({\cal M}_\tau\) in the Dynkin identity for \(G\) has second moment bounded by
\[
 \mathbb E|{\cal M}_\tau|^2
 =\mathbb E\int_0^\tau({\cal L}G^2-2G{\cal L}G)\,dr
 \le 2\eta^2+2\eta(2+2a_0\eta)s.                         \tag{13}
\]
The equality is the jump-process quadratic variation identity; in the inequality apply Dynkin to \(G^2\) to telescope the first term, and use the uniform bound \(|{\cal L}G|\le2+2a_0\eta\). Stopping and finite state space justify all expectations. The Dynkin identity for \(G\), (13), \(|J|\le2a_0\eta\), and \(\eta\to0\) under (1) give
\[
 \frac1s\int_0^\tau(F_s(Y_r)-\pi_{E(r)}F_s)\,dr
 \longrightarrow0\quad\text{in probability}.              \tag{14}
\]
Indeed the two endpoint changes have bound \(2\eta/s\), the correction has bound \(2a_0\eta\), and the martingale divided by \(s\) vanishes in \(L^2\). By the successful path coupling and (12), \(\mathbb P(\tau\ne s)\to0\). Thus (14) holds up to \(s\).

Uniformly over every nonempty \(E\), its stationary law differs in \(L^1\) from \(\pi_E^*(x)=D_E(x)/(2k)\) by \(O_d(1/\beta)\): subtract the two normalized nonnegative vectors explicitly, use \(\sum b_E=B_E\le2d(k+1)\) and \(\sum D_E=2k\). Therefore by (14) and the successful coupling, the normalized occupation integral is asymptotically equal in probability to
\[
 \frac1s\int_0^s \sum_x \frac{D_{E^*(r)}(x)}{2k^*(r)}
                     F_s(x)\,dr
 =\frac1s\int_0^{t(s)}\sum_x D_{E(u)}(x)
                    F(x/s^{1/(d+1)})\,du,                \tag{15}
\]
where \(E^*\) is the ideal physical-time chain and in the last expression \(E(u)\) is the intrinsic-time chain. The equality uses (10). This step requires only the coupled law of edge events, not equality of the actual walker trajectory and an ideal walker trajectory.

Set \(R=s^{1/(d+1)}\). For each \(v>0\), almost surely the intrinsic graph at time \(u=Rv\) is supported on \((1+\varepsilon)Rv B\), and all edges with both endpoints of \((1-\varepsilon)RvB\) are present, eventually, by the argument of §3. The degree-weighted Riemann sums hence give, for each fixed \(v>0\),
\[
 R^{-d}\sum_x D_{E(Rv)}(x)F(x/R)
 \longrightarrow 2d\int_{vB}F(y)\,dy                    \tag{16}
\]
as \(R\to\infty\). This is true for all \(v>0\) on the same almost-sure shape/delay event, since the shape bounds hold for all sufficiently large real intrinsic times. The degree measure differs from \(2d\) on only a shell of \(o((Rv)^d)\) vertices when \(\varepsilon\downarrow0\). For \(v\in[0,a+1]\), the absolute sums in (16) are dominated, after scaling, by a pathwise bounded constant: for all large \(R\), all vertices by time \(R(a+1)\) lie in a deterministic ball of radius \(C R\), by (11), and degrees are bounded. Also \(t(s)/R\to a\) by (12). Dominated convergence after \(u=Rv\) in (15) (using \(s=R^{d+1}\)) yields
\[
 2d\int_0^a\int_{vB} F(y)\,dy\,dv
 =2d\int_{\mathbb R^d}(a-\mu(y))_+F(y)\,dy .             \tag{17}
\]
The mass is \(2dV a^{d+1}/(d+1)=1\), as asserted. Jointly with (2), the scaled occupation measures are tight in probability because their support is contained in the corresponding range. Convergence of integrals for a countable convergence-determining family of bounded continuous functions and this tightness establish weak convergence in probability. Restoring the first-step holding time has a negligible effect on every bounded integral, since its ratio to \(s\) tends to zero and any omitted or added boundary interval has that length.

## 5. De-Poissonization

The continuous process with all clocks restored is obtained by taking the discrete path and independent rate-\(\beta\) exponential holding times \(\ell_j\) at step \(j\), \(j=0,1,\ldots\). The number \(N(r)\) of jumps completed by time \(r\) is Poisson of mean \(\beta r\). At \(s=n/\beta\to\infty\), \(\mathbb P(N((1-\delta)s)\le n\le N((1+\delta)s))\to1\) for each fixed \(\delta>0\) by the variance formula. Monotonicity of ranges and edge graphs sandwiches the discrete range/edge set between the continuous ones at those two times. The shape bounds of §3, enlarged \(C\) where necessary, apply jointly at both times because (1) remains true for positive fixed multiples of \(s\). Normalizing by \(s^{1/(d+1)}\), taking \(\delta\downarrow0\), and comparing the nested limiting bodies \((1\pm\delta)^{1/(d+1)}aB\) gives the Hausdorff and volume limits in (2). For the fixed-\(s\) law of Theorem 2 the same sandwich argument uses absence of a jump at deterministic \(s>0\) for the ideal chain.

For occupations, put \(\sigma_n=\sum_{j<n}\ell_j\). Then
\[
 \frac1s\int_0^{\sigma_n} F_s(Y^{\rm full}_r)\,dr
   =\frac1s\sum_{j<n}\ell_j F_s(X_j).
\]
Conditional on the discrete path, the difference from \(n^{-1}\sum_{j<n}F_s(X_j)\) is centered with variance at most \(n/(\beta^2s^2)=1/n\) under our bound \(\|F\|_\infty\le1\). Furthermore \(\sigma_n/s\to1\) in probability by the same variance bound. Replacing the endpoint \(\sigma_n\) with \(s\) changes the normalized integral by at most \(|\sigma_n/s-1|\). Thus (17) transfers to the deterministic discrete time \(n\), proving (3).

For the iterated limit stated in Theorem 1, the fixed-\(s\) marked chain approximation (4) and bounded rate prove convergence of the range/edge laws. The occupation statement at fixed \(s\) also follows from the corrector proof with fixed \(M\), then \(M\to\infty\), using (13)–(15) with \(\eta\to0\). The ideal occupation law then obeys (16)–(17) as \(s\to\infty\). All de-Poissonization steps hold also at fixed positive \(s\) with \(\beta\to\infty\), since \(n\to\infty\).

## 6. Relation to the source and limits of the result

Bou-Rabee and Peres [1] prove the uniform lower bound in Theorem 1.1 of order \((n/\beta)^{d/(d+1)}\), and a stretched-exponential lower-tail bound in their Theorem 1.2. Their Proposition 7.1 gives the complementary elementary bound \(2+2dn/\beta\), used there to certify sharpness of the separate uniform powers. Their Section 9 asks, for sufficiently large **fixed** \(\beta\), for a matching upper bound and a deterministic limit shape. Our theorem changes the limit regime in a precise way: \(\beta\to\infty\) with (1). It does not establish either fixed-\(\beta\) statement or the recurrence conjecture in dimension two. It identifies a whole distributional growth mechanism and a macroscopic occupation law in a joint regime, not just a lower bound. The condition (1) is sufficient from the worst-case connected-graph mixing estimate; it is not claimed to be optimal.

The Eden/Richardson growth mechanism and exponential FPP shape are classical. Dembo, Groisman, Huang and Sidoravicius [4] develop an averaging principle and shape theorem for mesoscopic continuum growth models motivated, among others, by strongly reinforced walks. Their framework is an important conceptual antecedent. Here the limiting edge chain, its exact physical clock, the uniform quantitative microscopic coupling, and normalized occupation law are derived directly for the discrete ORRW rather than postulating a continuum growth model. No claim that the FPP body is Euclidean spherical is made; its exact norm and volume need not have closed formulas.

All convergence in the growing-\(s\), growing-\(\beta\) theorem is in probability; the almost-sure claim belongs to the limiting pure birth growth chain itself. There is no assertion here that convergence of the normalized range also holds in expectation under only condition (1). The density in (3) is a macroscopic probability measure, not a pointwise local-time limit.

## References

[1] A. Bou-Rabee and Y. Peres, *Once-reinforced random walk on \(\mathbb Z^d\) has range exponent at least \(d/(d+1)\)*, arXiv:2610.00090v1 (2026), §1 Theorems 1.1–1.3, §7 Proposition 7.1, §9 Problems 1–2. https://arxiv.org/abs/2610.00090v1

[2] J. Richardson, *Random growth in a tessellation*, Proc. Cambridge Philos. Soc. 74 (1973), 515–528.

[3] J. Theodore Cox and R. Durrett, *Some limit theorems for percolation processes with necessary and sufficient conditions*, Ann. Probab. 9 (1981), 583–603; see also the standard exponential first-passage shape theorem in R. Durrett, *Dynamics on Graphs*.

[4] A. Dembo, P. Groisman, R. Huang and V. Sidoravicius, *Averaging principle and shape theorem for a growth model with memory*, Comm. Pure Appl. Math. 74 (2021), 1453–1492. https://doi.org/10.1002/cpa.21965 ; arXiv:1812.00726.
