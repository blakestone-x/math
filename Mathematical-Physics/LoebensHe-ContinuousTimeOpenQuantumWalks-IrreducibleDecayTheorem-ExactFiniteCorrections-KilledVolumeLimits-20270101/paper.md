# Decay parameters for irreducible continuous-time open quantum walks: existence, finite-volume recovery, and exact limitations

Blake Stone — 1 January 2027

## Abstract

Loebens introduced the logarithmic decay parameter for continuous-time open quantum walks and asked whether its finite-system existence theorem extends to countably infinite walks. He subsequently disproved the unrestricted extension even on bounded, conservative, degree-two strongly connected position graphs with a common faithful two-dimensional initial coin. We resolve the remaining full-irreducibility direction: for every bounded continuous-time open quantum walk with countably many sites, each finite-dimensional internally, and genuine quantum irreducibility, the decay parameter exists, is finite, and is the same for all sites and all initial states. Its value is the decreasing limit of finite killed-volume decay parameters. Exponential integral and time-skeleton recurrence agree at every tilt, even without a logarithmic limit and without finite-dimensional target fibre under the bounded-generator assumption. We refine He's same construction to realize arbitrary prescribed distinct finite lower and upper logarithmic rates. Finally, explicit finite examples show that a separate finite-time infimum identity and conclusions about position-communicating classes and conditioned states in Loebens's finite-system statements fail; the valid finite-existence theorem is recovered with its correct polynomial-exponential prefactor. The proof mechanism is an integrated completely positive bridge that yields a quantitative shifted supermultiplicative inequality, rather than a same-coin classical Chapman–Kolmogorov product.

## 1. Primary source and exact novelty boundary

Newton Loebens [1], *Decay parameter for continuous-time open quantum walks*, Brazilian Journal of Physics 56, article 200 (8 July 2026), DOI 10.1007/s13538-026-02125-4, defines its CTOQW in Definition 2.1/Eq. (3), proves finite existence in Theorem 3.3, and in the opening of §4 explicitly seeks an infinite-system existence theorem. The first displayed assumption in §4.1 is that the decay limit exists for every pair of sites and initial density. Theorem 4.3 relates exponentially weighted skeleton and integral recurrence under a finite-dimensional target condition in its statement.

There is exact subsequent prior. Zixuan He [2], *An infinite open quantum walk without a return decay parameter*, WRS-P000879-v1, actual Theorem 1, §3, solves the unrestricted infinite existence question negatively with a bounded conservative CTOQW, two-dimensional coin at every site, a locally finite strongly connected position graph of in/out-degree at most two, and all position transitions positive under the common faithful coin \(I_2/2\). Its return is
$$
p_{oo;\rho}(t)=e^{-t}+q\sum_{k\ge1}2^{-k}\mathbb P(\operatorname{Pois}(t)=16^k),
\quad q=\langle e_0,\rho e_0\rangle,
$$
whose logarithmic rate has different limits at \(t=16^k\) and \(t=4\cdot16^k\). His §3.3 explicitly says the counterexample does not address an additional full position-and-coin irreducibility hypothesis. We credit [2] for the negative answer, the coin-routing mechanism, and the faithful positional communication feature. Our positive irreducibility theorem directly fills the remaining sufficient-condition direction; the prescribed two-rate example in §7 is a quantitative extension of [2]'s same construction, not a first counterexample.

The classical decay-parameter existence/common-value theorem in irreducible continuous-time Markov chains (Kingman [3]) is antecedent. In CTOQWs, graph communication with a freshly prepared faithful coin is strictly weaker than communicating in full positive-operator space, and the intermediate coin in the semigroup composition is not freely reset. Prior irreducibility/recurrence work of Bardet, Bringuier, Pautrat and Pellegrini [4] establishes important recurrence facts: actual Theorem 2.1 gives irreducibility/positivity-improving equivalence; Proposition 3.2 (p.13 of their arXiv PDF) explicitly uses fixed positive-time domination of any prescribed state and destination effect to establish the unweighted occupation dichotomy. That operator domination is a direct antecedent of our bridge comparisons, and in their full-semigroup irreducible setting could also be used instead of (11). Our claim is the precise common logarithmic exponent, shifted infimum, and its finite killed-volume approximation, not a first CTOQW irreducibility, positivity or recurrence theorem.

We also address specific finite statements of [1] as written: the infimum identity Theorem 3.6, the two conditioned-state assertions of Corollary 3.4, the common decay parameter of a position \(\rho\)-class in Proposition 3.7, and the eventual-infimum identity Proposition 3.8. We give exact finite counterexamples to these separate conclusions, not to the finite existence of Theorem 3.3. The latter is valid, and §3 gives a proof that allows polynomial factors. We do not claim all statements of [1] fail.

## 2. Setup and basic inequalities

Let \(V\) be finite or countable, with \(\mathcal H_i\) a nonzero separable internal Hilbert space at each site. Let \(\mathcal H=\bigoplus_i\mathcal H_i\) have the site projections \(P_i\). In the notation of [1], \(R_i^j:\mathcal H_i\to\mathcal H_j\) is bounded, \(H_i=H_i^*\), and the global site-diagonal Hamiltonian and effect sum \(\sum_{i,j}(S_i^j)^*S_i^j\), \(S_i^j=R_i^j\otimes|j\rangle\langle i|\), are bounded (the latter a strong sum of nonnegative operators). These are the bounded-generator CTOQW assumptions. On block-diagonal positive trace-class operators \(X=(X_i)\), the generator has form
$$
(\mathcal L X)_j=G_jX_j+X_jG_j^*+\sum_i R_i^j X_i(R_i^j)^*,
\qquad
G_j=-iH_j-\frac12\sum_k(R_j^k)^*R_j^k .
\tag{1}
$$
Self-jumps are allowed in the definition. The bounded trace-preserving completely positive semigroup is denoted \(T_t=e^{t\mathcal L}\). Let \(T_{ji}(t)\) be the completely positive block map from operators on the site \(i\) fibre to the site \(j\) fibre obtained from \(T_t\). For initial density \(\rho\) at \(i\) the actual position measurement probability is
$$
p_{ji;\rho}(t)=\operatorname{Tr}[P_j T_t(\rho\text{ at }i)]
=\operatorname{Tr}(T_{ji}(t)\rho).
\tag{2}
$$
In particular the final internal state is **summed out**, not prescribed. The logarithmic decay rate of interest is \(-\lim_{t\to\infty}t^{-1}\log p_{ji;\rho}(t)\), when the limit exists.

For CP maps use \(A\ge_{\mathrm{CP}} B\) to mean the difference is completely positive. Block invariance and the semigroup law give
$$
T_{ji}(t+s)=\sum_k T_{jk}(s)T_{ki}(t)
\ \ge_{\mathrm{CP}}\ T_{jk_0}(s)T_{k_0 i}(t)
\tag{3}
$$
for each intermediate site \(k_0\); the sums converge in trace norm on positives. Decomposing the generator into no-jump evolution and positive jump map in (1), the Dyson expansion also gives
$$
T_{jj}(r)(Y)\ \succeq\ e^{rG_j}Y e^{rG_j^*}\qquad(Y\succeq0).
\tag{4}
$$
For clarity, the no-jump map on each fibre is the explicitly displayed completely positive map. Its direct sum is bounded, and the jump map is completely positive bounded on trace class because the total effect is bounded: for positive \(X\), the sum trace is bounded by the effect norm times \(\operatorname{Tr}X\), and extension by linearity gives trace-norm convergence and complete positivity (the same argument with identity ancillas). The uniformly convergent Dyson series for these bounded maps has positive terms, giving (4). This reasoning also applies to the killed finite-volume semigroups below.

Write \(C_j=2\|G_j\|\), finite. Invertibility of \(e^{rG_j}\) and \(\|e^{-rG_j}\|\le e^{r\|G_j\|}\) imply
$$
\operatorname{Tr}(e^{rG_j}Y e^{rG_j^*})\ge e^{-C_jr}\operatorname{Tr}Y.
$$
Combining (3) and (4) yields the fundamental **no-jump persistence**
$$
p_{ji;\rho}(t+r)\ge e^{-C_jr}p_{ji;\rho}(t)\qquad(t,r\ge0).
\tag{5}
$$
It does not assume any recurrence, irreducibility or finite internal dimension. It is a uniform lower trace bound on the *actual* conditional intermediate state. Once a transition probability is positive it stays positive thereafter. Also \(p(t)\) is real analytic in \(t\) because the generator is bounded; if not identically zero, positivity must occur arbitrarily near zero (else analyticity would force the identically-zero function). Thus any nonzero transition is positive for all \(t>0\). We use this instead of assuming arbitrary conditioned-state probabilities uniformly bounded below merely from positional communication.

## 3. Unconditional abscissa and finite-system decay

For a transition \(p(t)=p_{ji;\rho}(t)\) not identically zero, define
$$
\underline\lambda=\liminf_{t\to\infty}\frac{-\log p(t)}t,\qquad
\overline\lambda=\limsup_{t\to\infty}\frac{-\log p(t)}t.
\tag{6}
$$
They are finite and nonnegative: \(p(t)\le1\) and (5) propagates any fixed positive probability exponentially to later times. For any \(\delta>0\) and \(\lambda\ge0\), set
$$
E(\lambda)=\int_0^\infty e^{\lambda t}p(t)dt,\qquad
P(\lambda,\delta)=\sum_{n\ge0}e^{\lambda n\delta}p(n\delta).
$$

**Theorem 1 (unconditional exponential recurrence).** Under the bounded-generator assumptions even with infinite-dimensional internal fibres,
$$
\delta e^{-C_j\delta}P(\lambda,\delta)
\ \le\ E(\lambda)\ \le\
\delta e^{C_j\delta}\bigl(P(\lambda,\delta)-p(0)\bigr).
\tag{7}
$$
The two quantities either both diverge or both converge at every \(\lambda\ge0\). Every time skeleton has the same lower and upper logarithmic rates as (6):
$$
\liminf_{n\to\infty}\frac{-\log p(n\delta)}{n\delta}=\underline\lambda,\qquad
\limsup_{n\to\infty}\frac{-\log p(n\delta)}{n\delta}=\overline\lambda .
\tag{8}
$$
Moreover \(E(\lambda)<\infty\) for \(\lambda<\underline\lambda\), \(E(\lambda)=\infty\) for \(\lambda>\underline\lambda\). In particular the radius of convergence in \(z\) of \(\sum_n p(n\delta)z^n\) is \(e^{\delta\underline\lambda}\). The critical value is well-defined even without a decay limit; its recurrence/transience criterion \(E(\underline\lambda)=\infty\) is skeleton-independent. If a transition is identically zero all sums and integrals are zero, and its generating series is entire.

Indeed, for \(t\in[n\delta,(n+1)\delta]\), (5) yields
$$
e^{-C_j\delta}p(n\delta)\le p(t)\le e^{C_j\delta}p((n+1)\delta).
$$
Multiplying by the bounded-below/above exponential factors on this interval, integrating and summing proves (7) directly, with no compactness of states and no hypothesized limit. To prove (8), for any sequence \(t_l\to\infty\) attaining the continuous liminf use the next later mesh point and (5), giving an upper bound on its logarithmic rate by the continuous rate plus \(o(1)\). The reverse inequality is tautological. For a sequence attaining the limsup use the preceding mesh point and (5) rearranged to obtain the reverse inequality on rates. The factors \(t_l/(n_l\delta)\to1\) and \(C_j\delta/(n_l\delta)\to0\) justify both comparisons since the rates are bounded eventually. The Cauchy–Hadamard formula then gives the radius.

For \(\lambda<\underline\lambda\) choose a strict intermediate rate and use the eventual defining liminf bound to integrate a decaying exponential. For \(\lambda>\underline\lambda\) choose times \(t_l\to\infty\) with \(p(t_l)\ge e^{-(\lambda-\varepsilon)t_l}\) for some fixed \(\varepsilon>0\). On \([t_l,t_l+1]\) the integral is at least \(e^{-C_j}e^{\varepsilon t_l}\) by no-jump persistence, so the total integral cannot be finite. This proves the theorem. It extends the finite-target recurrence equivalence of [1, Theorem 4.3] and its §4 standing logarithmic-limit assumption under the original bounded-generator setting. In formulations using \(s^{n\delta}\), the critical \(s\) is \(e^{\underline\lambda}\); in the ordinary power series variable \(z=s^\delta\) it is \(e^{\delta\underline\lambda}\).

**Theorem 2 (finite decay with polynomial factor).** If there are finitely many sites of finite dimension, each nonzero transition \(p(t)\) has constants \(a\in\mathbb R\), integer \(d\ge0\) and \(0<c<C<\infty\) such that
$$
c e^{at}t^d\le p(t)\le C e^{at}t^d\quad\text{for all sufficiently large }t.
\tag{9}
$$
Here \(a\le0\) is the largest real part of an eigenvalue of the finite block generator whose exponential-polynomial contribution to this transition is nonzero, and \(d\) is the largest degree at that real part. Consequently the decay parameter exists and is \(-a\), as stated by [1, Theorem 3.3]. The polynomial prefactor in (9) need not be bounded, as a finite example below shows.

For the proof write the finite matrix exponential in Jordan form and collect its nonzero scalar terms:
$$
p(t)=\sum_z e^{zt}P_z(t),
$$
with finitely many distinct complex \(z\) and nonzero polynomials. Let \(a=\max\operatorname{Re}z\), \(d=\max_{\operatorname{Re}z=a}\deg P_z\). Then
$$
p(t)=e^{at}t^d[g(t)+o(1)],\qquad
g(t)=\sum_{\omega} a_\omega e^{i\omega t},
$$
with distinct real frequencies and at least one nonzero \(a_\omega\); the error tends to zero uniformly in the tail. The upper bound in (9) is immediate. For a sufficiently long but fixed length \(A>0\), every interval \([t-A,t]\) has
$$
\int_{t-A}^t |g(u)|^2du\ge A\sum_\omega|a_\omega|^2-C
\ge c_0 A,
$$
because cross-frequency integrals are bounded independently of their location and length. Thus some \(u\) in this interval has \(|g(u)|\ge\sqrt{c_0}\). For all large \(t\), the expansion gives \(p(u)=|p(u)|\ge c_1 e^{au}u^d\). No-jump persistence (5) from \(u\) to \(t\) gives the uniform lower bound in (9), since \(t-u\le A\) is bounded. Finally \(p(t)\le1\) implies \(a\le0\) (and \(d=0\) if \(a=0\)). This proves finite existence without a uniform positive pointwise lower bound on the leading trigonometric polynomial itself. It supplies an independent proof of the valid finite result and the correct allowance for growing Jordan polynomial factors.

## 4. Full irreducibility: existence and a common rate

From here assume every internal fibre is finite-dimensional, not necessarily with a uniform dimension bound. The site set may be infinite. Formulate **quantum irreducibility** as the following explicit condition on block transitions:
for every \(i,j\in V\), every nonzero \(X\succeq0\) on \(\mathcal H_i\), and every nonzero \(Y\succeq0\) on \(\mathcal H_j\), there is \(s>0\) such that
$$
\operatorname{Tr}\bigl[Y\,T_{ji}(s)(X)\bigr]>0.
\tag{10}
$$
This is stronger than \(\operatorname{Tr}T_{ji}(s)\rho>0\) for one fixed faithful starting coin at each site. It requires reachability of all positive tests, not just site occupancy. It is the natural irreducibility of the CP dynamics on the block system: equivalently there is no nonzero proper family of local subspaces invariant under all the block evolution maps on positive supported inputs. To verify the equivalence, if such a family exists, start inside a nonzero member and test orthogonally to a proper member (possibly zero); this violates (10). Conversely, for a fixed nonzero positive start \(X\) on \(i\), define \(W_j\) as the span of the ranges of \(T_{ji}(t)X\), \(t\ge0\). This family contains the starting range. On each finite-dimensional \(W_j\), some finite sum of such positive outputs has exactly range \(W_j\). Every positive input supported on \(W_j\) is bounded above by a multiple of this sum. Positivity and (3) then map it into the corresponding \(W_k\) under every \(T_{kj}(s)\). Thus the family is invariant. Failure of (10) makes some \(W_j\) proper, because a nonzero positive test annihilates every reachable positive output (at \(t=0\) by continuity as well). This proves the equivalence in the stated finite-fibre setting.

Fix \(T>0\). Define the integrated completely positive bridge
$$
B_{ji}=\int_0^T T_{ji}(s)\,ds
\tag{11}
$$
between any pair of finite fibres. Under (10),
$$
B_{ji}(X)\succeq b_{ji}\operatorname{Tr}(X)I_j,\qquad X\succeq0,
\tag{12}
$$
for a constant \(b_{ji}>0\) depending on the pair and \(T\). Indeed for any state \(X\) at \(i\) and unit vector \(y\) at \(j\), the integrand \(\langle y,T_{ji}(s)(X)y\rangle\) is nonnegative continuous and real analytic in time, not identically zero by (10). It cannot vanish on the entire interval \((0,T)\); hence its integral is positive. This integral is a continuous function of state and unit vector. Compactness of both finite-dimensional sets gives a **strictly positive** common minimum (compactness alone without positivity is not enough). This proves (12). All \(T>0\) are valid.

**Theorem 3 (infinite quantum-irreducible decay).** Under the bounded-generator, finite-fibre and irreducibility condition (10), there is a common finite \(\lambda_*\ge0\) such that for every \(i,j,\rho\)
$$
\boxed{\displaystyle
\lim_{t\to\infty}-t^{-1}\log p_{ji;\rho}(t)=\lambda_* .}
\tag{13}
$$
All these transition probabilities are nonzero for \(t>0\), and the result includes nonfaithful initial densities. The divergence/convergence of the critical integral \(E_{ji;\rho}(\lambda_*)\) is the same for all pairs and all initial densities, as is critical skeleton recurrence by Theorem 1.

Fix \(i,j,\rho\) and abbreviate \(p(t)=p_{ji;\rho}(t)\). Under (10) it is nonzero for some time and hence positive for all positive times by (5) and analyticity. For any \(t,s\ge0\) and \(0\le u\le T\), select the three consecutive blocks \(i\to j\to i\to j\) from the exact composition (3); then extend by no-jump persistence at \(j\) over the remaining \(T-u\). This yields
$$
p(t+s+T)\ge e^{-C_jT}
 \operatorname{Tr}\bigl[T_{ji}(s) T_{ij}(u) T_{ji}(t)\rho\bigr].
$$
Integrating over \(u\in[0,T]\), dividing by \(T\), and using (12) for \(B_{ij}\) gives
$$
\begin{split}
p(t+s+T)
&\ge \frac{e^{-C_jT}}{T}
  \operatorname{Tr}\bigl[T_{ji}(s) B_{ij}T_{ji}(t)\rho\bigr]\\
&\ge \frac{e^{-C_jT}b_{ij}}{T}
  p(t)\operatorname{Tr}(T_{ji}(s)I_i)
\ge c_{ij} p(t)p(s).
\end{split}
\tag{14}
$$
The last inequality uses \(\rho\preceq I_i\), positivity, and \(c_{ij}=\min(1,e^{-C_jT}b_{ij}/T)>0\). Crucially it is an operator bridge from \(j\) back to the full starting fibre \(i\), not an illicit reset of the observed intermediate coin.

Define \(f(r)=c_{ij}p(r-T)\) for \(r\ge T\). Equation (14) implies \(f(r+r')\ge f(r)f(r')\) for \(r,r'\ge T\). For \(r>T\), \(0<f(r)\le1\). A shifted Fekete argument gives
$$
\lim_{r\to\infty}\frac1r\log f(r)=\sup_{r>T}\frac1r\log f(r).
$$
To prove it directly, fix \(r_0>T\); for large \(r\) write \(r=m r_0+v\) with \(v\in[r_0,2r_0)\), by taking \(m=\lfloor r/r_0\rfloor-1\). The continuous positive \(f\) has a positive minimum on that compact interval. Iteration gives \(f(r)\ge f(r_0)^m\min_{[r_0,2r_0]}f\), so liminf of the normalized logarithm is at least \(\log f(r_0)/r_0\); optimize and use the trivial supremum upper bound. The limit is finite by (5). The additive \(T\) and multiplicative \(c_{ij}\) do not alter the exponent, proving existence for each transition separately. In particular an exact variational representation is
$$
\lambda_{ji;\rho}=\inf_{t>0}
  \frac{-\log[c_{ij}p_{ji;\rho}(t)]}{t+T}.
\tag{15}
$$
This is a shifted, bridge-dependent infimum, not the false unshifted identity in complete generality.

To compare arbitrary transitions, let \(p_{lk;\sigma}(t)\) be another. Using a bridge \(k\to i\), the chosen transition over time \(t\) from \(i\to j\), and another bridge \(j\to l\), with times \(u,v\in[0,T]\), followed by terminal no-jump persistence over \(2T-u-v\), gives after averaging both variables
$$
\begin{split}
p_{lk;\sigma}(t+2T)
&\ge \frac{e^{-2C_l T}}{T^2}
 \operatorname{Tr}\bigl[B_{lj}T_{ji}(t)B_{ik}(\sigma)\bigr]\\
&\ge c\,p_{ji;\rho}(t),
\end{split}
\tag{16}
$$
for a constant \(c>0\): (12) for \(B_{ik}\) implies domination of \(b_{ik}\rho\), and (12) for \(B_{lj}\), followed by trace, gives a strictly positive multiple of input trace. The same comparison in reverse holds by exchanging the two transitions. Existence of the logarithmic limits and the bounded time shifts now imply equality of all their exponents. Multiplying (16) by \(e^{\lambda_*(t+2T)}\) and integrating proves one critical divergence implication, the reverse comparison gives equivalence. Theorem 1 then identifies the skeleton criterion. This proves Theorem 3. No uniform lower bound over all infinitely many site pairs is needed: all constants are for fixed finite fibres.

## 5. Exact recovery from finite killed volumes

Another useful consequence of the same bridge is a finite-volume characterization of the common exponent. For a finite site set \(F\subset V\), define the killed semigroup \(T^F\) by retaining the no-jump matrix \(G_i\) unchanged at \(i\in F\) and retaining only jumps \(R_i^j\) with both endpoints in \(F\). In particular escape jumps contribute to killing through \(G_i\); this is not reflection, and \(T^F\) is CP trace-nonincreasing. For \(i,j\in F\), write \(p^F(t)\) for the corresponding transition.

**Theorem 4 (killed-volume rate convergence).** Under Theorem 3, for every fixed \(i,j,\rho\), and every increasing finite exhaustion \(F_n\uparrow V\) eventually containing the two sites, the killed-volume exponents exist and are finite once \(F_n\) is sufficiently large, and
$$
\lambda_*=\lim_{n\to\infty}\lambda^F_{ji;\rho}
=\inf_{\substack{F\subset V\ \mathrm{finite}\\ i,j\in F}}\lambda^F_{ji;\rho},
\tag{17}
$$
where identically zero killed transitions can be given value \(+\infty\). The sequence of nontrivial exponents decreases to the common infinite-volume value. Each finite value can be read from its finite generator as in Theorem 2. No finite-size convergence rate is asserted.

To prove this, expand the semigroup as a Dyson series in the bounded jump map and the no-jump evolution (4). For block maps between specified sites the term with \(m\) jumps is the integral over the ordered time simplex and sum over the intermediate sites of the corresponding completely positive compositions. On positive inputs, all terms are positive, and the term norms are summably bounded by the bounded-generator Dyson estimate. In killed \(F\) exactly the trajectories with all visited sites in \(F\) are retained. Consequently \(T_{ji}^F(t)\) increases in CP order with \(F\), and converges on each positive input in trace norm to \(T_{ji}(t)\): each fixed finite trajectory eventually lies in \(F\), and monotone summation/integration of the positive traces, followed by the summable Dyson bound, identifies the limit. Linear decomposition extends convergence to all inputs in the finite source fibre. Since source and target operator spaces here are finite-dimensional, convergence is in the norm of maps between them (check a finite positive-spanning basis). The integrated bridge maps \(B_{ij}^F=\int_0^T T_{ij}^F(s)ds\) similarly converge by dominated convergence in trace norm and the same finite-basis argument.

In particular the positive minorization (12) for the pair \(j\to i\) persists for all sufficiently large \(F\), with coefficient \(b_{ij}/2\): choose the map norm error from source trace norm to target operator norm \(<b_{ij}/2\). Thus for all such \(F\), the no-jump and bridge proof (14) applies even to the trace-decreasing killed semigroup, with one common constant \(c'>0\) independent of large \(F\). For any fixed \(t_0>0\), \(p^F(t_0)\uparrow p(t_0)>0\). The killed generator acts on a finite-dimensional space and hence admits the rate of Theorem 2 once nonzero. Iterating the inequality \(p^F(t+s+T)\ge c'p^F(t)p^F(s)\) with \(t=s=t_0\) and then repeated \(t_0\) blocks gives
$$
p^F(n(t_0+T)-T)\ge (c')^{n-1}p^F(t_0)^n,
$$
so
$$
\lambda^F_{ji;\rho}\le-\log[c'p^F(t_0)]/(t_0+T).
$$
On the other hand \(p^F(t)\le p(t)\) gives \(\lambda^F_{ji;\rho}\ge\lambda_*\), and the CP monotonicity gives nonincreasing exponents. Let \(F\uparrow V\) in the upper bound for fixed \(t_0\); then let \(t_0\to\infty\) and use Theorem 3. The upper becomes \(\lambda_*\), proving (17). This argument does not require the finite killed graph itself to satisfy an irreducibility hypothesis; only a fixed finite bridge approximation and finite spectral existence are used.

## 6. Precise finite-system corrections to the additional source statements

The proof of Theorem 2 secures the finite logarithmic limit in [1, Theorem 3.3]; it does not validate all finite-time infimum or communication statements. The following examples are finite conservative CTOQWs in the exact jump form (1), with zero Hamiltonian and at most two internal dimensions. All described classical transitions are implemented by rank-one jump maps \(\sqrt{r}|b\rangle\langle a|\); when several distinct paired basis states share the same ordered site pair, use their sum as a weighted partial permutation (distinct source and target labels). Then \(R^*R\) is diagonal and diagonal populations obey the stated classical equations. The initial states below are diagonal (some faithful), so no hidden-coherence issue arises.

### 6.1 Failure of the unshifted finite return-rate infimum (Theorem 3.6)

At site \(o\) use two internal states \(A,B\), with the same-site jump \(A\to B\) rate one and \(B\to\) absorbing site rate one. Prepare \(\rho=\operatorname{diag}(q,1-q)\), \(0<q<1\), faithful. Then the actual position return probability is
$$
p_{oo;\rho}(t)=e^{-t}(1+qt).
$$
The limit \(-t^{-1}\log p\) equals one, but
$$
\inf_{t>0}\frac{-\log p_{oo;\rho}(t)}t=1-q<1:
$$
the inequality \(\log(1+qt)\le qt\) gives the lower bound and \(t\downarrow0\) attains it in the limit. This disproves the displayed equality of [1, Theorem 3.6]. If same-site jumps are not desired, use instead \(A\) at \(o\to S\to B\) at \(o\to\) absorbing site, each rate one, with the same faithful initial coin. Then \(p_{oo;\rho}(t)=e^{-t}(1+qt^2/2)\), again decay one but rate strictly less than one at every \(t>0\). Both examples exhibit the polynomial factor of Theorem 2 and violate the pure exponential upper envelope without prefactor at the limiting rate.

### 6.2 Conditioned-state equalities (Corollary 3.4)

The second conditioned-state equality of [1, Corollary 3.4] fails already in a scalar finite classical chain \(i\to j\to s\) (absorber) with rates \(0<a<b\). Starting at \(i\) gives
$$
p_{ji}(t)=\frac{a}{b-a}(e^{-at}-e^{-bt}),
$$
so decay \(a\); at site \(j\) the only possible conditioned internal density is the scalar one and its own return is \(e^{-bt}\), of decay \(b\). Thus even after interpreting the displayed logarithmic limits with the intended minus sign, the claimed equality for the second conditioned transition cannot hold.

The first assertion involving the conditional state at time \(nt\) at the starting site can fail too. Use root states \(A,B\), outside site \(S\) and a sink, with route \(A\to S\) rate 2, \(S\to B\) rate 1, \(B\to\) sink rate 2. Starting at root in \(A\),
$$
P_A(t)=e^{-2t},\quad P_S(t)=2(e^{-t}-e^{-2t}),\quad
P_B(t)=2(e^{-t}-e^{-2t}-te^{-2t}).
$$
Hence the actual root return \(p_A(t)=2e^{-t}-(1+2t)e^{-2t}\) has decay one. For fixed integer \(n\ge1\), conditional on position at the root at time \(nt\) the coin has \(A\)-weight \(q_t=e^{-2nt}/p_A(nt)\sim \frac12e^{-nt}\), the remaining \(B\)-weight. Its root return during a further time \(t\) is
$$
q_t p_A(t)+(1-q_t)e^{-2t}.
$$
The first term has exponential rate \(n+1\), the second rate two, hence the rate of their sum equals two for every \(n\ge1\), not the initial rate one. These examples isolate the dependence on the *actual* conditioned quantum state; inserting a new initial coin is not the same transition asymptotic.

### 6.3 Failure of common rate for a faithful position-communicating class (Proposition 3.7)

Use two sites \(i,j\) each with states \(A,B\), plus an absorbing site with corresponding sink labels. Let \(i_A\) be absorbing at \(i\), while \(j_A\) exits to the sink at rate one. In the \(B\) sector \(i_B\) and \(j_B\) exchange at rate one in each direction and each is killed into the sink at rate one. All jumps satisfy Definition 2.1. Prepare the same faithful coin \(\rho=I_2/2\) at either \(i,j\). Both cross-position transitions are positive for every \(t>0\): they each equal \(\frac12e^{-2t}\sinh t\). Thus \(\{i,j\}\) is a \(\rho\)-communicating class by the published definition preceding Remark 3.5. But
$$
p_{ii;\rho}(t)=\tfrac12+\tfrac12e^{-2t}\cosh t,\qquad
p_{jj;\rho}(t)=\tfrac12e^{-t}+\tfrac12e^{-2t}\cosh t .
$$
Their decay rates are respectively zero and one, contradicting the common-value assertion (10) in [1, Proposition 3.7(1)]. This is precisely why (10) of our paper is a stronger operator reachability condition, and does not simply assume faithful position communication.

A pure constant-times-exponential upper bound at the limiting common rate can fail even when rates of the two mutually accessible positions coincide. For example the rate-one route \(i_A\to j_A\to i_B\to j_B\to\) sink, with the same faithful coin \(I_2/2\), makes \(i,j\) mutually accessible, all four positive \(i,j\) transitions have decay one, and \(p_{ji;\rho}(t)=e^{-t}(t+t^3/12)\). The polynomial factor forbids an upper bound \(M e^{-t}\) with fixed finite \(M\). (The two initial coin cases give respectively jump counts 1 and 3, or 1, with equal weights.)

### 6.4 Failure of an eventual unshifted tail-infimum identity (Proposition 3.8)

For scalar finite chain \(i\to j\to s\) at identical rate one, \(p_{ji}(t)=te^{-t}\). It has limiting decay one but
$$
-\log p_{ji}(t)/t=1-\log(t)/t<1\quad(t>1).
$$
For every finite \(T\) its infimum on \(t>T\) is strictly less than one. This disproves the eventual exact-tail-infimum assertion in [1, Proposition 3.8], while of course the limit of those infima as \(T\to\infty\) equals the liminf by definition.

These finite examples are not needed to establish the infinite theorem. They explain why a proof based on compactness of all conditional coins while assuming uniform *positivity* of all their transitions does not follow from site communication. The finite existence theorem is sound, the polynomial-exponential comparability (9) is the generally valid replacement for unjustified pure exponential bounds, and the bridge (12) supplies the quantitative positivity that is actually used in Theorem 3.

## 7. Prescribing any distinct lower and upper decay rate: a refinement of He

We now give the exact refinement of [2], using his two-coin routing construction and changing only the corridor lengths, selector probabilities and overall clock rate. Its purpose is not to re-claim the source's negative answer but to quantify the full flexibility even under the same faithful position communication.

**Theorem 5 (prescribed oscillatory rates).** Given arbitrary real \(0\le L<U<\infty\), there is a bounded conservative CTOQW on a countably infinite locally finite strongly connected position graph of in/out-degree at most two, with two-dimensional internal fibre at each site and common faithful preparation \(I_2/2\) accessing every other site at every positive time, such that the root return probability has
$$
\underline\lambda=L,\qquad \overline\lambda=U
$$
for every initial root coin \(\rho\) with \(\langle e_0,\rho e_0\rangle>0\). The pure endpoint coin \(e_1e_1^*\) has decay \(U\) in this walk. The routing and bare failure of existence under faithful position communication are exactly He [2]; only the prescribed pair of lower and upper logarithmic rates is the refinement.

Choose increasing integers \(\ell_k>2k\) with \(\ell_{k+1}/\ell_k\to\infty\), for example \(\ell_k=2^{2^{k+1}}\). Choose positive weights \(w_k\) summing to one. We recall He's graph explicitly to specify the exact source model. There is root \(o\), selector chain \(s_k\), return chain \(r_k\), tail chain \(a_k\), all distinct, and a directed corridor from \(s_k\) to \(r_k\) of length \(\ell_k-2k>0\), the interior sites disjoint from every other chain and corridor. Let \(E_{uv}=|e_u\rangle\langle e_v|\) on \(\mathbb C^2\), \(u,v=0,1\). For jump rate one the only nonzero block maps \(R_i^j\) are:

* at \(o\), to \(s_1\) the map \(E_{00}\), and to \(a_1\) the map \(E_{01}\);
* at \(s_k\), to the first corridor edge \(\sqrt{\alpha_k}I_2\), and to \(s_{k+1}\) the map \(\sqrt{1-\alpha_k}I_2\), with \(\alpha_k=w_k/\sum_{j\ge k}w_j\in(0,1)\);
* all other corridor edges \(I_2\); at \(r_k\) for \(k\ge2\) the edge to \(r_{k-1}\) with \(I_2\), at \(r_1\) to \(o\) with the swap \(E_{01}+E_{10}\);
* at \(a_k\), \(k\ge2\), outward \(a_{k+1}\) with \(E_{00}\) and inward \(a_{k-1}\) with \(E_{11}\); at \(a_1\) outward \(a_2\) with \(E_{00}\) and to \(o\) with \(E_{01}\).

Thus the outgoing effects sum to \(I_2\) at every site. Each pair of sites has at most one jump map in this construction. The global effect sum equals the identity strongly and the unit-rate jump channel \(\Phi\) is completely positive trace preserving. Set all Hamiltonians zero and multiply all these maps by \(\sqrt U\). The generator is \(U(\Phi-I)\), bounded and conservative, and
$$
T_t=e^{-Ut}\sum_{n\ge0}\frac{(Ut)^n}{n!}\Phi^n.
\tag{20}
$$
All positional degrees are at most two. He's accessibility argument survives verbatim in substance because all selector hazards and continuations are strictly positive: from the \(e_1\) basis coin at any selector/corridor/return site the path along a corridor and the final swap gives \(e_0\) at the origin, and the inward tail from \(e_1\) does the same. From origin \(e_0\) every selector, corridor and return site is reachable; after one complete excursion the outward tail with \(e_0\) reaches every tail site. The faithful state \(I_2/2\) supplies each required basis component at a starting site, never a reset at intermediates. Each finite route has positive jump weight and every finite jump count has positive Poisson probability at all \(t>0\). Thus all positional transitions from this common faithful preparation are indeed positive.

From \(o,e_0\) the selector hazard gives probability \(w_k\) of choosing branch \(k\): its continuation product telescopes to the remaining tail mass. The number of jumps to return to \(o\) on that branch is \(k+(\ell_k-2k)+k=\ell_k\); there is no earlier return. The swap changes the coin to \(e_1\), so the next jump sends the path to the outward tail, from which it never returns. From \(o,e_1\) the first jump immediately sends it outward. The root jump maps erase initial coin offdiagonal entries at that first jump, so for arbitrary \(\rho\), \(q=\langle e_0,\rho e_0\rangle\), the exact site trace under (20) is
$$
p_{oo;\rho}(t)=e^{-Ut}
+q\sum_{k\ge1}w_k\,\mathbb P(\operatorname{Pois}(Ut)=\ell_k).
\tag{21}
$$
This is presence at the root site at time \(t\), not first-return probability and not a specified final coin event.

For \(0<L<U\) choose \(a=-\log(1-L/U)>0\) and \(w_k=Z^{-1}e^{-a\ell_k}\), \(Z\in(0,\infty)\) the normalizer. Put \(s=Ut\) for the estimates. The sum in (21) is bounded above by the exponential Poisson tilt:
$$
\sum_k w_k\mathbb P(\operatorname{Pois}(s)=\ell_k)
\le Z^{-1}\mathbb E e^{-a\operatorname{Pois}(s)}
=Z^{-1}e^{-s(1-e^{-a})}.
$$
The zero-jump term is bounded by the same exponential scale, so the lower logarithmic rate is at least \(U(1-e^{-a})=L\). For \(q>0\) and \(s_k=e^a\ell_k\), a single term and Stirling's estimate give
$$
\begin{split}
\log\{q w_k\mathbb P(\operatorname{Pois}(s_k)=\ell_k)\}
&=O(1)-a\ell_k-s_k+\ell_k\log s_k-\log(\ell_k!)\\
&=-s_k+\ell_k+O(\log\ell_k).
\end{split}
$$
Dividing by \(t_k=s_k/U\) proves the matching liminf. For the upper rate, \(p\ge e^{-s}\) gives \(\overline\lambda\le U\). Take \(s_k=\sqrt{\ell_k\ell_{k+1}}\), so \(\ell_k/s_k\to0\) and \(\ell_{k+1}/s_k\to\infty\). The contributions of all completed counts up to \(\ell_k\) are bounded above by
$$
\mathbb P(\operatorname{Pois}(s_k)\le\ell_k)
\le \exp\{-s_k+\ell_k[1+\log(s_k/\ell_k)]\}
=\exp\{-s_k+o(s_k)\},
$$
by the standard Poisson Chernoff bound, using \(x\log(1/x)\to0\). Later terms have total branch weight \(O(e^{-a\ell_{k+1}})=e^{-\omega(s_k)}\), negligible. Therefore (21) along these times is \(e^{-s_k+o(s_k)}\), giving the exact limsup \(U\).

For \(L=0\), choose instead \(w_k=Z^{-1}e^{-\sqrt{\ell_k}}\) and, if needed, faster growing integer lengths with \(\sqrt{\ell_{k+1}}/s_k\to\infty\) for a gap time satisfying \(\ell_k\ll s_k\ll\sqrt{\ell_{k+1}}\); e.g. the above lengths have \(\ell_{k+1}=\ell_k^2\), so increase the growth to \(\ell_{k+1}=\ell_k^4\) and choose \(s_k=\ell_k^{3/2}\). At the mean time \(s=\ell_k\), the single branch's weight times its Poisson mass is \(e^{-o(\ell_k)}\), giving liminf zero. At the gap times the earlier counts have the same Chernoff bound \(e^{-s_k+o(s_k)}\), and the later branch weights have sum \(O(e^{-\sqrt{\ell_{k+1}}})=e^{-\omega(s_k)}\) because the roots grow at least geometrically. This gives the exact limsup \(U\). Finally \(q=0\) makes (21) exactly \(e^{-Ut}\). Theorem 5 follows.

## 8. Interpretation

The missing infinite decay theorem has two mathematically different outcomes. The unrestricted claim is already false by He [2], even with faithful position communication. Under genuine quantum reachability of all positive tests, finite local fibres supply an integrated positive-definite bridge; a shifted supermultiplicative structure, common-rate comparison, and finite killed-volume characterization then hold in full generality. The two-rate refinement shows how far the unrestricted limit can fail, and why prescribing the internal state after position return matters. The unconditional critical abscissa and its recurrence criterion remain meaningful in reducible cases without a limit, and need neither a finite output fibre nor a limit for the comparison itself under bounded dynamics. The finite counterexamples concern precise additional identities in the cited source, not its valid basic finite-existence conclusion.

## References

[1] Newton Loebens, *Decay Parameter for Continuous-Time Open Quantum Walks*, Brazilian Journal of Physics 56:200 (8 July 2026), DOI 10.1007/s13538-026-02125-4, https://link.springer.com/article/10.1007/s13538-026-02125-4 . Actual Definition 2.1, Eq. (3), finite Theorems 3.3 and 3.6, Corollary 3.4, Remark 3.5, Propositions 3.7–3.8 and §4 infinite existence question and Theorem 4.3.

[2] Zixuan He, *An infinite open quantum walk without a return decay parameter*, WRS-P000879-v1, https://worldresearchstate.com/research/papers/WRS-P000879/v/1/paper.pdf . Actual Theorem 1, Eq. (4), §3.1–3.3: negative unrestricted extension under common faithful positional communication, exact degree-two coin-routing construction, and explicitly remaining full position-and-coin irreducibility question. Theorem 5 here changes only branch lengths, probabilities and time scale; the negative result and routing mechanism are prior.

[3] J. F. C. Kingman, *The exponential decay of Markov transition probabilities*, Proc. London Math. Soc. (3) 13 (1963), 337–358, DOI 10.1112/plms/s3-13.1.337. Classical irreducible Markov decay-parameter antecedent, distinct from position probabilities with internal quantum states.

[4] Ivan Bardet, Hugo Bringuier, Yan Pautrat, Clément Pellegrini, *Recurrence and transience of continuous-time open quantum walks*, arXiv:1803.03436, https://arxiv.org/abs/1803.03436 . Actual Theorem 2.1 and Proposition 3.2: positivity improving for irreducible semigroups and unweighted occupation comparison by state/effect domination. Prior on irreducible semifinite CTOQW recurrence and path/position structure; the present common logarithmic decay, killed approximation and source finite corrections are the distinct targets.
