# Finite supercritical spectral nuclei and propagation of queue instability on directed networks

26 December 2026. Exact mathematical companion to the all-dimensional strict instability proof for Sankararaman–Baccelli–Foss Conjecture 1.17. Not a separate named-problem count. Main finite exponential escape theorem is the only new dependency; standard martingale, graphical monotonicity, and ergodic facts are credited. No novelty, external acceptance, or formal-verification claim.

## Theorem

Let V be a finite or countably infinite set of queue locations. At i∈V let λ_i>0 be a finite arrival rate. Let W=(w_ij)_{i,j∈V} be a nonnegative interference matrix with positive diagonal w_ii>0. Assume each row has finitely many nonzero entries and the number of nonzero entries in each row is uniformly bounded. Assume also that the arrival rates and maximum potential-departure rates 1/w_ii are uniformly bounded. Independent two-sided marked Poisson clocks give the graphical queue process, with departures at rate
\[
\mu_i(x)=\frac{x_i}{\sum_j w_{ij}x_j}\quad (x_i>0),
\]
and zero at x_i=0. In particular each potential departure clock has rate 1/w_ii and uniform mark used with acceptance probability w_ii μ_i(x). Draw a directed interference arrow j→i when w_ij>0 (loops immaterial). No symmetry or transitivity of the network is assumed.

Suppose there exists a finite nonempty C⊂V for which W_C is irreducible and
\[
\rho(\operatorname{diag}(\lambda_i:i\in C) W_C)>1.
\tag{1}
\]
Let R(C) denote all sites reachable by some finite directed path beginning in C (including C). Then:

1. Starting from any deterministic finite-coordinate initial state, or a random one independent of future clocks, almost surely every i∈R(C) grows at least linearly. More precisely, for each reachable i there is a deterministic constant c_i>0 such that
\[
\liminf_{t\to\infty}\frac{X_i(t)}{t}\ge c_i\quad\text{almost surely},
\tag{2}
\]
No common uniform lower bound on c_i over an infinite reachable set is asserted.

2. Under the two-sided backward-from-empty coupling, for every i∈R(C),
\[
X_{i;\infty}(0)=\infty\quad\text{almost surely},
\tag{3}
\]
simultaneously for all these sites. In particular there is no finite-coordinate invariant probability law for the entire network if C exists.

3. The assumptions on the uniform row count and clock rates may be dropped if a well-defined time-stationary graphical process with order preservation is already given and each individual arrival/potential-departure rate remains finite. The proof after existence uses no spatial rate uniformity.

If an arbitrary finite principal matrix has spectral radius exceeding one after arrival scaling, it has an irreducible diagonal block in the strongly connected component decomposition with spectral radius exceeding one, so the irreducibility condition on the nucleus itself is automatically recoverable. In a strongly connected network such a finite nucleus implies instability at every site. This is a sufficient spectral condition; no converse at equality or on general nonamenable graphs is claimed.

## 1. Graphical existence and comparison

For the stated bounded dependency/rate hypotheses, the standard finite-time backward graphical exploration constructs the process from any given finite-coordinate initial state. Here is a direct justification. To determine a coordinate at time t from time 0, examine its own clock events; at a potential departure one may need the states of all its finitely many predecessor sites just before the event. A dependency chain of length k is a succession of predecessor sites, each with a potential departure time strictly smaller than the previous one, in [0,t]. There are at most D^k site sequences for D equal to a uniform bound on the number of possible row predecessors (including self); adding own-clock continuation if needed increases D by one. For any fixed sequence the expected number of strictly ordered clock-event tuples is at most (M t)^k/k!, with M a uniform bound on potential-departure rates. This holds also when a site repeats, by the factorial moment formula for Poisson events at distinct times; independently marked clocks only restrict events further. Thus the probability of a dependency chain of length k is at most (DMt)^k/k!→0. Each node of the backward exploration has finite branching almost surely (finitely many predecessor sites, finitely many events at each over bounded time), so absence of unbounded chain length gives a finite exploration by König's elementary lemma. Once the finite dependency set is known, arrivals and departures are resolved chronologically; all required initial queue values are finite and no ambiguity occurs. Countable union over vertices and integer time horizons gives a pathwise construction on all bounded intervals, and consistency gives the process. The argument is a standard graphical finite-dependency construction, not claimed novel.

The same graphical marks couple ordered initial states and zero-exterior finite truncations monotonically. At a shared departure clock, when the two i-coordinates are equal and positive, increasing any other coordinate decreases μ_i, so the larger state cannot jump below the smaller one. If the coordinates differ, one integer downward jump cannot reverse order. Common arrivals preserve order. The same fact holds when some coordinates of the smaller system are frozen to zero. For infinite-volume ordered initial states, construct finite ancestral sets as above and use induction over the finite event list; for the finite truncation comparison alone, only finitely many shared clocks in C need to be ordered on bounded intervals. These are precisely the source's monotonicity mechanisms.

## 2. Escape on the finite nucleus

Restrict the dynamics to C, fixing every exterior queue to zero. By (1) and the finite Perron exponential escape theorem in the main companion, the restricted process from all zero has positive probability of positive linear growth of every queue in C. The constants in that proof are deterministic: after a prescribed initial high state is reached, on the positive-probability no-exit event the minimum Perron-normalized coordinate grows at least κ t/(4θ)+o(t), where κ,θ>0 depend only on that finite network and its Perron vector. Thus choose fixed c_i>0 smaller than the corresponding proved linear speeds for i∈C; their simultaneous event E has positive probability. The full process from empty dominates this restricted process on C via the preceding comparison, with the same event E. In particular from now on, on E, for each j∈C one has \(X_j(t)\ge c_j t\) for all sufficiently large t after possibly decreasing c_j by a fixed factor. The future propagation argument uses only this deterministic-positive-speed property.

## 3. A downstream site grows linearly

For any fixed site i, on the full process the compensated counting martingale
\[
M_i(t)=X_i(t)-X_i(0)-\lambda_i t+\int_0^t\mu_i(X(s))\,ds
\tag{4}
\]
has square-integrable increments and \(E M_i(t)^2\le(\lambda_i+1/w_{ii})t\). This is the usual independent Poisson arrival and predictable mark-thinning departure martingale; simultaneous events have probability zero, and the conditional departure intensity is bounded by 1/w_ii. For explicit strong law, Doob's L² maximal inequality on [0,2^k] gives
\[
\mathbb P\left(\sup_{s\le2^k}|M_i(s)|>\eta 2^k\right)
\le \frac{4(\lambda_i+1/w_{ii})}{\eta^2 2^k}.
\]
Summability and Borel–Cantelli, for a countable sequence η↓0 and interpolation of t between consecutive dyadic times, yield \(M_i(t)=o(t)\) almost surely. Taking a countable intersection over i gives a single probability-one event on which all these laws hold. This event does not require conditioning on E.

Suppose j→i and for a deterministic c>0 we have \(X_j(t)\ge ct\) for all sufficiently large times on some event. Since w_ij>0, for those times, including pre-jump times after a harmless choice of a smaller c if necessary,
\[
\mu_i(X(t))\le\frac{X_i(t)}{w_{ij}c t}=\frac{aX_i(t)}t,
\qquad a=1/(w_{ij}c)>0.
\tag{5}
\]
Pre-jump and current versions differ only at countably many times and have identical time integrals. Take any sufficiently large integer T≥1 on the sample path. For t≥T, multiply the semimartingale equation (4) by the deterministic integrating factor t^a. Product rule (the factor is continuous and of finite variation) gives
\[
\begin{split}
t^a X_i(t)
&=T^aX_i(T)+\int_T^t s^a
 \left(\lambda_i-\mu_i(X(s))+\frac{aX_i(s)}s\right)ds
 +\int_T^t s^a\,dM_i(s)\\
&\ge T^aX_i(T)+\lambda_i\frac{t^{a+1}-T^{a+1}}{a+1}
 +\int_T^t s^a\,dM_i(s).
\end{split}
\tag{6}
\]
Although the sufficiently large T can depend on the path, this is a pathwise identity valid simultaneously at each integer T, so no optional stochastic integration issue arises. Integration by parts expresses the last integral as
\[
t^aM_i(t)-T^aM_i(T)-a\int_T^t s^{a-1}M_i(s)ds=o(t^{a+1}).
\]
Indeed M_i(s)=o(s), and for any η>0 its contribution beyond a fixed large time is bounded in magnitude by η times the corresponding explicit power integrals, while the initial finite interval contributes a constant. Divide (6) by t^{a+1}. Since λ_i>0, we obtain
\[
\liminf_{t\to\infty}\frac{X_i(t)}t
\ge\frac{\lambda_i}{1+1/(w_{ij}c)}>0 .
\tag{7}
\]
Thus, for a deterministic c_i equal, for example, to half the right side in (7), the downstream queue satisfies \(X_i(t)\ge c_i t\) eventually on the same event. No independence between incoming congestion and the downstream queue is assumed, and no conditional martingale estimates are needed.

For each i∈R(C) fix one finite directed path from C to i. Apply this lemma recursively along the path, starting with the deterministic positive lower speed on C and choosing constants with a fixed factor-two margin at each step. On E intersected with the probability-one simultaneous martingale event, these pathwise conclusions hold for every such path; the set of reachable sites is countable. This proves the simultaneous lower-speed event in (2) with positive probability from empty. There is no multiplication of small probabilities with path length, because downstream propagation is almost sure conditional on the common probability-one event.

### Almost-sure upgrade

Let E* be precisely the event that all the deterministic lower-speed liminf bounds in (2) hold. This event is increasing under pathwise order and invariant upon deleting any fixed finite initial interval: scaling by elapsed time from the new origin instead of the original time changes the quotient by a factor tending to one. From empty we have just proved P(E*)=p*>0. For any integer n, a hypothetical zero-start process run from time n with the same future clocks has conditional probability p* of its own E* given all information F_n up to n. By monotonicity it is dominated by the actual network path. Hence P(E* | F_n)≥p* almost surely for any finite-coordinate initial state. The event E* is measurable with respect to the sigma-field generated by the entire future path and hence by the increasing union of F_n (right-continuity permits rational-time tests; designated sites countable). Upward martingale convergence gives P(E* | F_n)→1_{E*} almost surely, so 1_{E*}≥p*>0 and P(E*)=1. This proves (2) in its asserted almost-sure form. The argument also works for random finite-coordinate initial states independent of future clocks. No recurrence or spatial stationarity is required.

## 4. Backward instability and absence of finite stationary law

The almost-sure forward growth established above already implies backward instability by equality of forward/backward one-time laws. For reference the original positive-escape argument also suffices using the standard time-ergodic zero-one law. The attractive empty initial states at times −T give a pathwise increasing limit \(X_{i;\infty}(0)\) for every site i. By temporal stationarity, \(X_{i;T}(0)\) has the same distribution as the forward empty-start \(X_i(T)\). For each reachable i and every fixed finite K, (2) gives
\[
\mathbb P(X_{i;\infty}(0)>K)=\lim_{T\to\infty}\mathbb P(X_i(T)>K)\ge p .
\]
Let K→∞, so infinity has probability at least p>0. The same time-ergodic zero-one argument as in source Lemma 3.3 applies to each individual site, without spatial translation invariance: changes of that coordinate over a bounded interval are bounded by its finitely many arrival and potential-departure events there, so finiteness of the backward limit is invariant under shifts of the stationary two-sided graphical clocks. Independence of clocks in disjoint time intervals implies ergodicity under integer time shifts, first for cylinder events then by approximation. Thus the event of an infinite backward limit has probability one. Countable intersection proves simultaneous (3).

If an invariant law on finite-coordinate states existed, start the process with that law independently of its future clocks, compare it to the empty process under the same clocks, and use coordinatewise domination. The stationary coordinate law would stochastically dominate \(X_i(t)\) for all t, hence its tail P(Y_i>K) would be at least p for every K by (2), contradiction to finiteness of Y_i. Equivalently (3) implies any such invariant law would dominate an infinite minimal coordinate. This proves the claim without requiring any stationary finite moments.

The proof after graphical existence uses only finite rates at each site, finite nucleus, order preservation, and time-homogeneous independent clocks. This justifies the stated well-posedness alternative. Finally if a finite principal matrix is reducible, after ordering its strongly connected components it is block triangular, so eigenvalues are the union of diagonal block eigenvalues. Positive arrival scaling preserves the support arrows, hence a block attains an eigenvalue modulus exceeding one exactly as claimed.

## Prior and scope

The finite-nucleus criterion is an application of the preceding Perron exponential escape theorem, not an additional named-conjecture resolution. Main source Sankararaman–Baccelli–Foss arXiv:1710.09797 already develops monotone graphical coupling, zero-one law and examples where large initial congestion propagates to other queues; these mechanisms are credited. Their examples concern carefully chosen initial conditions for lattice processes, including in the stable regime; our statement uses all-zero initial conditions, a finite supercritical spectral block with heterogeneous rates and directed interference, and explicit pathwise asymptotic lower speed transfer. The integrating factor and bounded-intensity martingale strong law are standard techniques.

Relevant attempted prior: Pierre Popineau and Seva Shneer, “An instability condition for queuing systems with state-dependent departure rates,” arXiv:2304.08853v1 (2023), including interference queue examples; current v2 withdrawn 30 July 2023, with the abstract page explicitly citing an incorrect assumption in Theorem 3, https://arxiv.org/abs/2304.08853. Do not treat the withdrawn result as an established theorem. Related finite/stability-moment work: Shneer–Stolyar arXiv:1812.01435. Specialist prior coverage remains provisional. This companion claims no universal necessity of finite spectral nuclei, no critical classification, no finite-stationary moment claims in infinite subcritical networks, no uniform linear speed across infinitely many reachable sites, and no novelty for general martingale integrating factors.