# Almost-sure exact linear growth rates of strictly supercritical interference queues

26 December 2026. Quantitative companion to the complete strict supercritical instability proof for Sankararaman–Baccelli–Foss Conjecture 1.17 and to the directed-network propagation theorem. The finite Perron exponential proof and its lattice comparison supply the positive-probability linear escape input. A new, elementary monotone tail-event upgrade and iterative integrating-factor bounds give deterministic exact asymptotic rates. Independent cold mathematical and prior-art audits requested. No critical-equality conclusion, no formal verification, and no separate named-problem count.

## 1. Statements

Consider the original lattice model from Sankararaman–Baccelli–Foss arXiv:1710.09797: at every i∈Z^d independent Poisson arrivals at rate λ>0 and departures at rate
\[
\mu_i(x)=\frac{x_i}{\sum_z a_z x_{i-z}},
\]
zero when x_i=0. The interference coefficients are symmetric, nonnegative, finitely supported and a_0>0. Put A=Σ_z a_z. Let λ A>1. The main companion establishes that some finite zero-exterior block containing the origin, started empty, has positive probability of simultaneous at-least-linear growth by a finite Perron–Frobenius exponential supermartingale. Monotone comparison transfers this property to the infinite origin queue, and translation invariance gives the same positive lower rate and event probability at any chosen site.

**Theorem 1 (exact lattice speed).** In this full source regime, starting from any deterministic finite-coordinate initial state (not necessarily spatially bounded), one has almost surely, simultaneously for every i∈Z^d,
\[
\boxed{\lim_{t\to\infty}\frac{X_i(t)}t=\lambda-\frac1A>0.}
\tag{1}
\]
The same conclusion holds for random finite-coordinate initial states independent of the future graphical clocks. Thus the source's strict instability Conjecture 1.17 has a quantitative forward form much stronger than absence of a finite backward stationary queue length. There is no claim of uniform convergence over all lattice sites at any particular large time.

For a finite network with positive arrival rates λ_i, irreducible nonnegative W with positive diagonal, and departure rates μ_i=x_i/(Wx)_i, put D=diag(λ_i) and suppose ρ(DW)>1.

**Theorem 2 (exact finite heterogeneous speed vector).** For every finite initial state, almost surely
\[
\lim_{t\to\infty}X(t)/t=u
\tag{2}
\]
coordinatewise, where u is the unique strictly positive solution of
\[
u_i=\frac{\lambda_i(Wu)_i}{1+(Wu)_i}\quad(1\le i\le N).
\tag{3}
\]
Equivalently \(u_i+\frac{u_i}{(Wu)_i}=\lambda_i\). The vector u lies strictly between 0 and λ componentwise. It is obtained by monotone iteration of the explicit map in (3) from any sufficiently small positive multiple of the Perron vector of DW, or from the upper vector λ. The same result holds for random finite initial states independent of future clocks.

**Theorem 3 (upgrade for general directed networks).** Under the well-posed attractive graphical assumptions in the directed-network companion, if a finite irreducible principal block is strictly supercritical, then every site reachable along interference arrows from that block has almost surely a deterministic strictly positive lower linear growth rate from every finite-coordinate initial state. More precisely the simultaneous countable-site event of positive lower speeds obtained there with positive probability can be upgraded to probability one. No common positive lower bound across an arbitrary infinite reachable set, vector-limit existence there, or necessary criterion on general nonamenable networks is claimed.

## 2. Monotone Markov tail-event upgrade

We first isolate a useful elementary principle. Let X(t) be any graphical Markov process on nonnegative queue configurations with common-clock monotonicity and all-zero minimal state. Let I be a finite or countable set of designated coordinates, and fix deterministic constants c_i>0. Define the event
\[
E=\left\{\liminf_{t\to\infty} X_i(t)/t\ge c_i\quad\hbox{for every }i\in I\right\}.
\]
This is a measurable event of the process over unbounded future time: paths are right-continuous, so the liminf can be tested using rational times, and I is countable. It is increasing in the entire path under coordinatewise domination. It is also unchanged if one deletes any finite initial interval [0,s] and measures time from s. Indeed as u→∞, \((s+u)/u\to1\) and all queue lengths are nonnegative, so \(\liminf_{u\to\infty}X_i(s+u)/u=\liminf_{t\to\infty}X_i(t)/t\), including the value +∞.

Suppose the probability of E from all-zero initial state is p>0. From any deterministic finite-coordinate initial state x≥0, the common future clocks couple to the zero-start path in a coordinatewise order, so \(\mathbb P_x(E)\ge p\). The graphical process is assumed well defined for these states, as it is in the source and in the companion's bounded local-dependency construction. It also suffices to use the coupling for the realized initial states X(s) after a deterministic time s.

Let \(\mathcal F_n\) be the information from the initial state and all graphical events up to integer time n. By independent future Poisson increments, the Markov property and invariance of E to deleting [0,n] give
\[
\mathbb P(E\mid\mathcal F_n)=\mathbb P_{X(n)}(E)\ge p
\quad\text{almost surely}.
\tag{4}
\]
Alternatively the inequality can be obtained without selecting versions of a Markov kernel: start a fresh hypothetical zero process at time n using the same future clocks; its event E has conditional probability p given \(\mathcal F_n\), and monotonicity implies the future event for the actual process. This works verbatim for random initial states independent of future clocks. Because E is measurable with respect to \(\mathcal F_\infty=\sigma(\bigcup_n\mathcal F_n)\) up to completion, the upward martingale convergence theorem gives \(\mathbb P(E\mid\mathcal F_n)\to1_E\) a.s. Thus 1_E≥p almost surely, forcing P(E)=1. No stationarity, recurrence, or independence between coordinates is required.

Apply this principle to the finite supercritical network, using its positive-probability simultaneous linear-growth event with deterministic speeds from the main companion; it gives positive deterministic lower speeds almost surely. Apply it also to the directed companion's single event covering all reachable sites; this proves Theorem 3. For the homogeneous lattice, apply it to a singleton i, using the finite translated block from the source proof. By translation invariance from the empty state the constants c,p can be the same for every i. The result holds from every allowed initial state via domination. A countable intersection gives an almost sure simultaneous bound
\[
\liminf_{t\to\infty}X_i(t)/t\ge c>0\quad\text{for all }i\in\mathbb Z^d.
\tag{5}
\]
This is a common numerical lower bound on individual liminfs, not a claim of one uniform-in-site time after which all bounds hold.

## 3. Bounded-rate martingale and deterministic speed envelopes

At any site i in a finite or countably infinite well-defined graphical process, write
\[
X_i(t)=X_i(0)+\lambda_i t-\int_0^t\mu_i(X(s))ds+M_i(t).
\tag{6}
\]
Here M_i is the compensated arrival minus departure counting martingale relative to the graphical filtration. Its predictable quadratic variation is bounded by \((\lambda_i+1/w_{ii})t\). Thus it is square integrable on each bounded interval. Doob's L² inequality on dyadic intervals, with exponentially summable probability bounds \(4(\lambda_i+1/w_{ii})/(\eta^2 2^k)\) for \(\sup_{s\le2^k}|M_i(s)|>\eta 2^k\), Borel–Cantelli and a countable η↓0 imply \(M_i(t)=o(t)\) almost surely. This holds simultaneously for all countably many coordinates by intersection of their probability-one events. The arrival Poisson strong law or (6) with nonnegative service also gives
\[
0\le \limsup_{t\to\infty} X_i(t)/t\le\lambda_i .
\tag{7}
\]
The finite initial queue divided by t vanishes, even for random finite-coordinate initial states.

We prove the key speed-envelope implication on a path where all these martingale laws hold. Suppose a site i has, for deterministic positive numbers d_i,e_i with d_i≤e_i,
\[
d_i\le\liminf_{t\to\infty}(WX(t))_i/t
\le\limsup_{t\to\infty}(WX(t))_i/t\le e_i<\infty .
\tag{8}
\]
At any sufficiently large t, given δ∈(0,d_i), the denominator lies between \((d_i-\delta)t\) and \((e_i+\delta)t\). When X_i(t)>0 this yields the service inequalities
\[
\frac{X_i(t)}{(e_i+\delta)t}
\le \mu_i(X(t))
\le \frac{X_i(t)}{(d_i-\delta)t},
\tag{9}
\]
and when X_i=0 all terms are zero. At jump times one may use pre-jump values for service; they differ only on a countable set, irrelevant to time integrals.

For any a>0 and fixed integer T≥1, integration by parts applied to (6) gives, simultaneously on each sample path and all t≥T,
\[
t^aX_i(t)=T^aX_i(T)+
\int_T^t s^a\left(\lambda_i-\mu_i(X(s))+\frac{aX_i(s)}s\right)ds
+\int_T^t s^a\,dM_i(s).
\tag{10}
\]
This may be read either as the semimartingale product rule for deterministic continuous finite-variation factor \(s^a\), or as the Stieltjes integration-by-parts identity on bounded intervals, since counting paths, compensator, and their difference have finite variation there. There is no additional quadratic-covariation term. For sufficiently large t, choose T arbitrarily among integers beyond the path-dependent threshold in (9); the countably many pathwise product identities hold simultaneously, so the random choice of threshold causes no optional stochastic integration issue.

Moreover
\[
\int_T^t s^a dM_i(s)
=t^aM_i(t)-T^aM_i(T)-a\int_T^t s^{a-1}M_i(s)ds
=o(t^{a+1}).
\tag{11}
\]
Proof: the first term is o(t^{a+1}) by the martingale strong law, the second is fixed along the path, and for any η>0 there is a finite S such that |M_i(s)|≤η s for all s≥S. The integral from T to S is finite since a>0, T≥1 and M_i locally bounded. Beyond S its absolute value is bounded by η∫_S^t s^a ds≤η t^{a+1}/(a+1). Let η→0 after taking the limsup.

For the lower bound in (10), set a=(d_i−δ)^{-1}. The upper bound on μ_i in (9) makes the integrand at least λ_i s^a. Divide by t^{a+1}, use (11) and \(\int_T^t s^a ds=(t^{a+1}-T^{a+1})/(a+1)\):
\[
\liminf X_i(t)/t\ge\lambda_i/(1+a)=\lambda_i(d_i-\delta)/(1+d_i-\delta).
\]
For the upper bound, set a=(e_i+δ)^{-1}. The lower bound on μ_i in (9) makes the integrand at most λ_i s^a; the same division yields \(\limsup X_i(t)/t\le\lambda_i(e_i+\delta)/(1+e_i+\delta)\). Let δ↓0 (a fixed deterministic sequence suffices) to obtain the speed-envelope implication
\[
\boxed{\liminf X_i(t)/t\ge\frac{\lambda_i d_i}{1+d_i},
\qquad
\limsup X_i(t)/t\le\frac{\lambda_i e_i}{1+e_i}.}
\tag{12}
\]
The proof is purely pathwise after (6)–(7); no conditional martingale estimates or independence of interacting queues are needed.

## 4. Exact homogeneous lattice slope

On the simultaneous probability-one event in (5)–(7), choose deterministic
\[
0<a_0\le\min(c,\tfrac12(\lambda-1/A)),\qquad b_0=\lambda .
\]
For this section a_0 denotes a scalar lower-speed bound, not the coefficient of the interference kernel at zero; to avoid collision below write L_0=a_0 and U_0=b_0. Suppose at some step that every lattice site has liminf normalized queue at least L_k>0 and limsup at most U_k. For each fixed i there are finitely many nonzero interference coefficients. Nonnegativity and the elementary finite-sum liminf/limsup inequalities yield
\[
A L_k\le\liminf_{t\to\infty}(WX(t))_i/t
\le\limsup_{t\to\infty}(WX(t))_i/t\le A U_k .
\]
This uses only eventual bounds at the finitely many predecessor sites of i, not uniform control over the infinite lattice. Apply (12) with \(d_i=A L_k\), \(e_i=A U_k\). The same argument at every i gives improved bounds
\[
L_{k+1}=F(L_k),\qquad U_{k+1}=F(U_k),
\qquad F(z)=\frac{\lambda A z}{1+A z}.
\tag{13}
\]
All steps are on one common event since the argument is deterministic and there are only countably many k and sites.

The increasing continuous map F has nonnegative fixed points 0 and \(s_*=\lambda-1/A>0\). Direct algebra gives
\[
F(z)-z=\frac{Az(s_*-z)}{1+Az}.
\]
Thus for \(0<L_0<s_*\) the lower sequence increases, stays ≤s_*, and converges to s_* (its limit is a positive fixed point). The upper sequence begins \(U_0=\lambda>s_*\), decreases, stays ≥s_*, and also converges to s_*. The lower/upper envelopes prove (1) for every i. This strengthens the backward instability conclusion: forward convergence to infinity now holds almost surely at exact linear speed, and the source backward monotone coupling gives X_{i;∞}(0)=∞ almost surely directly from the forward distributions tending to infinity. No ergodic zero-one transfer is needed for this strengthened proof, although source Lemma 3.3 independently gives it from positive escape.

The same calculation shows that the instantaneous departure rate tends to \(1/A\) almost surely at each site, because all finitely many normalized neighbor lengths tend to the positive s_*. Thus every site's asymptotic realized departure intensity saturates the same value as the stability threshold. Again this does not assert an exact fluctuation law or a statement at s_*=0.

## 5. Exact finite-rate vector and uniqueness of the positive fixed point

For the finite heterogeneous network, by Section 2 there is a deterministic componentwise positive lower liminf vector c and upper vector λ on a probability-one event. Let \(F:\mathbb R_+^N\to\mathbb R_+^N\) have components as in (3):
\[
F_i(z)=\lambda_i(Wz)_i/(1+(Wz)_i).
\]
It is continuous and nondecreasing for the coordinatewise order. Choose v>0 with \(DWv=rv\), r=ρ(DW)>1. For a sufficiently small ε>0,
\[
\frac{F_i(\varepsilon v)}{\varepsilon v_i}
=\frac{r}{1+\varepsilon(Wv)_i}>1
\quad\text{for every }i.
\]
Choose ε also so that εv≤c and εv≤λ; all comparisons are strict or finite. Thus \(L^{(0)}=\varepsilon v>0\) is a subsolution and valid lower-speed envelope. \(U^{(0)}=\lambda\) is a supersolution and valid upper envelope, since \(F_i(\lambda)<\lambda_i\). Define
\[
L^{(k+1)}=F(L^{(k)}),\qquad U^{(k+1)}=F(U^{(k)}).
\]
Both sequences remain strictly positive. By monotonicity, the lower sequence increases, the upper decreases, and \(L^{(k)}\le U^{(k)}\) for every k. Further, the finite-row nonnegative sum bounds and (12) show inductively that they are valid liminf and limsup envelopes for X_i(t)/t at every component, exactly as in the lattice proof.

Their limits L,U exist, are positive, and by continuity are fixed points. To prove uniqueness among strictly positive vectors, suppose p,q>0 are fixed points and put α=max_i p_i/q_i. If α>1 then p≤αq, so
\[
p_i=F_i(p)\le F_i(\alpha q)
=\frac{\lambda_i\alpha(Wq)_i}{1+\alpha(Wq)_i}
<\alpha F_i(q)=\alpha q_i
\quad\text{for all }i .
\]
Strict inequality holds because \((Wq)_i>0\) by positive diagonal. This contradicts equality at an index attaining α. Hence p≤q, and by interchanging p and q one finds q≤p. Thus p=q. Call the unique positive fixed point u. It follows that L=U=u, so all coordinatewise speed envelopes squeeze to u and (2) follows. Every fixed point component obeys \(0<u_i<\lambda_i\). Rearrangement gives the equivalent rate-balance form noted after (3).

As in Section 4, the instantaneous departure rate then converges almost surely to \(u_i/(Wu)_i=\lambda_i-u_i\), using the positive denominator. The finite theorem is valid for nonsymmetric W, arbitrary positive heterogeneous arrivals and the stipulated irreducibility. It is not claimed at r=1 or for reducible matrices without a separate component analysis.

## 6. Source provenance and prior caveats

The lattice source is A. Sankararaman, F. Baccelli and S. Foss, “Interference Queueing Networks on Grids,” arXiv:1710.09797, author-hosted revised PDF https://abishek90.github.io/Interference_Networks_Arxiv.pdf. Its Conjecture 1.17 (printed p.6) asks full strict λΣa>1 instability, not exact forward slope. Source Theorem 1.11 proves instability for 1D monotone kernel, Theorem 11.2 uses finite fluid trajectories, and Theorem 1.7 gives divergence from selected large starting conditions even in the stable regime. This appendix quantitatively concerns strict supercritical regime from arbitrary finite-coordinate initial states and relies on the separately proved finite Perron escape input, not on assuming fluid limits to an unknown stationary direction.

Related existing stability and moments: S. Shneer, A. Stolyar, arXiv:1812.01435. Related attempted finite instability result: P. Popineau, S. Shneer, “An instability condition for queuing systems with state-dependent departure rates,” arXiv:2304.08853v1 (2023). Current arXiv v2 withdrawn 30 July 2023 explicitly cites an incorrect assumption in Theorem 3, https://arxiv.org/abs/2304.08853. Credit this attempt, not an accepted theorem. Conventional exact-title and author searches plus linear-growth-rate phrases surfaced the source and neighboring queueing literature, no exact forward-speed formula proof; specialist priority review is still provisional. The monotone Markov-tail upgrade, Poisson martingale laws, integrating-factor identity, and strict-subhomogeneous fixed-point uniqueness argument are standard mathematical methods and not claimed novel. The contribution proposed here is their combination with the rigorous supercritical finite escape mechanism to establish the stated deterministic speed formulas. No claim of first originality or external acceptance, no critical threshold equality, no exact speed in the general infinite heterogeneous directed network, no uniform-in-space path convergence, and no fluctuation or stationary-moment theorem.