# A sharp thermal isolation theorem for arbitrary binary optimization and random-field spin systems, with a matroid exchange refinement and critical Poisson laws

**Candidate manuscript, 25 December 2026.** Independent mathematical and prior-work audits required. No computational complexity/sampling-time guarantee is claimed. The classical isolation lemma is explicitly credited, not claimed as new.

## Abstract

We prove that for every finite binary configuration family, arbitrary deterministic interaction energy, and random linear field with bounded conditional coordinate densities, the exact Gibbs distribution concentrates on its unique ground state at inverse temperature much larger than the sum of the density bounds, irrespective of the family size or interaction complexity. We give sharp universal constants for the expected ground-state disagreement, entropy and ground-state-relative log partition function: \(2\log 2\), \(\pi^2/3\), and \(\pi^2/6\), respectively. The proof uses conditional logistic one-coordinate marginals, entropy subadditivity and an exact thermodynamic integral, not a bound on the number of near-minimal states. In the special case of matroid bases with iid bounded-density weights, a representation-free exchange injection and leave-one-out rank argument improve the asymptotic low-temperature constants by a factor two. We give a general sufficient criterion for a full critical Poisson-product Gibbs probability spectrum, and verify it for direct sums of bounded-size matroids, including nonrepresentable ones. On graphic matroids this provides a much simpler universal proof of the high-inverse-temperature half of Kúsz's uniform-disorder model-agreement threshold; it does not reproduce the separate Prim/Aldous–Broder algorithm-order event.

## 1. Universal thermal isolation

Let \(N\ge1\), let \(\mathcal F\subseteq\{0,1\}^N\) be any nonempty deterministic family of feasible configurations, and \(E_0:\mathcal F\to\mathbb R\) any deterministic finite-valued energy. For random vector \(W=(W_1,\ldots,W_N)\) of finite real fields, put
\[
 E_W(x)=E_0(x)+\sum_i W_i x_i,\quad
 m_W=\min_{x\in\mathcal F}E_W(x),\quad
 Z_*(\beta)=\sum_{x\in\mathcal F}e^{-\beta(E_W(x)-m_W)},\quad
 Q_{\beta,W}(x)=e^{-\beta(E_W(x)-m_W)}/Z_*(\beta).
\]
An active coordinate is one taking both values in \(\mathcal F\); fixed coordinates may be discarded entirely (their costs only add a common energy). Assume for each active \(i\) that the regular conditional distribution of \(W_i\) given all other active coordinates has a Lebesgue density bounded almost everywhere by deterministic finite \(L_i\), almost surely. Independent fields with marginal densities bounded by \(L_i\) satisfy this, but independence is unnecessary for this theorem. Finite \(E_0\) can include any fixed interaction, heterogeneous or not, and \(\mathcal F\) can encode arbitrary hard constraints. Put \(L=\sum_{i\ {\rm active}}L_i\).

**Theorem 1.** The ground state \(x_*\) is unique almost surely. For every \(\beta>0\), with entropy \(S_\beta=-\sum_x Q_{\beta,W}(x)\log Q_{\beta,W}(x)\), expected excess \(D_\beta=\sum_xQ_{\beta,W}(x)(E_W(x)-m_W)\), and natural logarithms,
\[
 \begin{aligned}
 E[1-Q_{\beta,W}(x_*)]&\le \frac{2\log 2}{\beta} L,\\
 E S_\beta&\le\frac{\pi^2}{3\beta}L,\\
 E\log Z_*(\beta)&\le\frac{\pi^2}{6\beta}L,\\
 E D_\beta&\le\frac{\pi^2}{3\beta^2}L.
 \end{aligned} \tag{1}
\]
The first three numerical constants are optimal universal constants. In particular
\[
 E Q_{\beta,W}(x_*)\ \ge\
 \max\left(1-\frac{2\log2}{\beta}L,\,
       \exp[-\frac{\pi^2}{6\beta}L]\right).
\]
The first left-hand side in (1) is also the expected total variation distance from the Gibbs law to the point mass at its ground state. For any sequence of these models, if \(L/\beta\to0\), conditional ground-state mass tends to one in probability and unconditional disagreement tends to zero. This condition is optimal as a worst-case order (not necessary for every family), even among nonnegative iid uniform weights and fixed-cardinality matroid-base families. No bound on \(|\mathcal F|\), interaction strengths, or moments of the fields is imposed.

**Proof.** Two distinct configurations differ at some active coordinate \(i\); condition on the other fields. Their energy equality then fixes \(W_i\) at a single real value, which has conditional probability zero. The finite union over pairs gives uniqueness.

For an active coordinate define the conditional partial partition sums
\[
 Z_{i,s}=\sum_{x\in\mathcal F:x_i=s}
     \exp[-\beta(E_0(x)+\sum_{j\ne i} W_jx_j)],\quad s=0,1 .
\]
Both are strictly positive finite. Their ratio (and hence the threshold) is a function of the other active fields only, since fixed-coordinate weights contribute the same factor to both. In the dependent-field setting we do not assert statistical independence of the threshold and own field. The Gibbs marginal \(p_i=Q_{\beta,W}(x_i=1)\) is exactly
\[
 p_i=\frac{1}{1+\exp[\beta(W_i-\tau_i)]},
 \qquad \tau_i=\beta^{-1}\log(Z_{i,1}/Z_{i,0}).
\]
For every nonnegative integrable test function \(g\) of the logistic variable, conditional density integration gives
\[
 E[g(p_i)\mid W_{-i}]
 \le \frac{L_i}{\beta}\int_{\mathbb R}
       g((1+e^t)^{-1})\,dt . \tag{2}
\]
No independence is used here beyond the conditional density hypothesis. For a fixed coordinate the marginal is deterministic and contributes zero in the two functions used below.

For any probability distribution on a binary family, its largest atom is at least \(1-\sum_i\min(p_i,1-p_i)\): take the coordinatewise most probable configuration \(a\) (arbitrary tie rule), and use the union bound \(P(Y\ne a)\le\sum_i\min(p_i,1-p_i)\). If \(a\notin\mathcal F\), then the sum is at least one and the claimed inequality is trivial; otherwise \(P(Y=a)\) is at most the largest atom. The Gibbs largest atom is the ground state. Using \(g(p)=\min(p,1-p)\) in (2) and 
\[
 \int_{\mathbb R}\min((1+e^t)^{-1},(1+e^{-t})^{-1})dt
 =2\int_0^\infty\frac{dt}{1+e^t}=2\log2
\]
proves the first bound of (1).

By entropy chain rule and conditioning reduces entropy,
\[
 S_\beta\le\sum_i h(p_i),\qquad h(p)=-p\log p-(1-p)\log(1-p).
\]
For \(t\ge0\), \(h((1+e^t)^{-1})=\log(1+e^{-t})+t/(1+e^t)\). It is even in \(t\), and each of the two integrals on \([0,\infty)\) is \(\pi^2/12\) by expanding the alternating exponential series and integrating (the integrated absolute term sum is finite). Thus (2) gives the second bound.

For every realization put \(F(\beta)=\log Z_*(\beta)\). Direct differentiation of the finite sums gives \(F'=-D_\beta\), \(S_\beta=F+\beta D_\beta=F-\beta F'\). Consequently \((F/\beta)'=-S_\beta/\beta^2\). Since \(0\le F\le\log|\mathcal F|\), integration from \(\beta\) to infinity gives the exact identity
\[
 F(\beta)=\beta\int_\beta^\infty\frac{S_t}{t^2}\,dt.
\]
All integrands are nonnegative, so Tonelli and the entropy bound imply \(EF(\beta)\le\beta(\pi^2L/3)\int_\beta^\infty t^{-3}dt=\pi^2L/(6\beta)\). The energy bound follows from \(D_\beta\le S_\beta/\beta\). Jensen's inequality on \(Q(x_*)=e^{-F}\) gives the exponential lower bound. Markov gives convergence in probability of conditional disagreement whenever \(L/\beta\to0\).

For sharp constants take \(N=1,\ \mathcal F=\{0,1\},\ E_0=0\), \(W_1\) uniform on \([-1/(2L_1),1/(2L_1)]\) of density \(L_1\) and let \(\beta\to\infty\). The disagreement is \(1/(1+e^{\beta|W_1|})\), entropy \(h((1+e^{\beta|W_1|})^{-1})\), and \(F=\log(1+e^{-\beta|W_1|})\). Their scaled expectations \(\beta/L_1\) tend respectively to \(2\log2,\pi^2/3,\pi^2/6\) by direct integration (growing intervals). Therefore no smaller respective universal constants are possible. We do not claim the displayed energy coefficient is sharp.

For sharp worst-case temperature order even with nonnegative iid uniforms, let \(N=2r\), \(\mathcal F\) require exactly one of each of \(r\) disjoint pairs, and \(E_0=0\). This is a partition matroid and \(L=N\). The Gibbs law factorizes. A pair gap \(d=|U_1-U_2|\) has density \(2(1-d)\) on \([0,1]\), so its annealed disagreement is \(a(\beta)=\int_0^1 2(1-x)/(1+e^{\beta x})dx\) and \(\beta a(\beta)\to2\log2\). Exact annealed ground-state mass is \((1-a(\beta))^r\). It tends to \(2^{-1/b}\) when \(\beta/N\to b\in(0,\infty)\), to 0 when \(\beta/N\to0\) (either bounded or diverging \(\beta\), by formula and monotonicity), and to 1 when \(\beta/N\to\infty\). This proves worst-case sharp order. \(\square\)

**Relation to classical isolation.** The Mulmuley–Vazirani–Vazirani isolating lemma (STOC 1987, *Matching is as easy as matrix inversion*, DOI 10.1145/28395.383347) and Beier–Vöcking's continuous generalized isolation theorem (*Typical properties of winners and losers in discrete optimization*, SIAM J. Comput. 2006, DOI 10.1137/S0097539705447268, see also STOC 2004 version, generalized isolating lemma) already exploit hard bit-conditioned optima. For completeness, if the two smallest distinct energies differ by \(\Delta\), choose a coordinate on which their configurations differ; their branch minima have these values, so \(\Delta=|W_i-\tau_i^{\rm hard}|\) for at least one active \(i\), with the hard threshold depending only on other fields. A union bound gives \(P(\Delta\le s)\le 2Ls\); this is the known hard isolation mechanism, adapted also to fixed offsets and the stated conditional density hypothesis. Our theorem concerns the entire Gibbs mass, entropy and partition function; it is not the classical gap bound and does not crudely multiply its minimum gap by the exponentially large number of configurations. The logistic thresholds are soft branch energies, and the entropy integral produces the sharp all-family constants. Novelty of this combination remains provisional.

## 2. Matroid partition comparison without representability

We now specialize to a finite matroid on a ground set of \(N\) elements, bases as the feasible family, no deterministic interaction, and distinct real weights \(w_e\). Let \(B\) be its minimum base. For \(e\notin B\) that is not a loop, let \(C_B(e)\) denote its fundamental circuit, with \(f_e\) the largest-weight element of \(C_B(e)\setminus\{e\}\). Put \(d_e=w_e-w_{f_e}>0\), \(q_e=e^{-\beta d_e}\), and \(r_e=\sum_{f\in C_B(e)\setminus\{e,f_e\}}e^{-\beta(w_e-w_f)}\). Loops never participate and coloops are in every base. Then
\[
 Z_*(\beta)\le\prod_{e\notin B,\ e\ {\rm nonloop}}(1+q_e+r_e)
 \le \prod_e(1+q_e)e^{\sum_e r_e}. \tag{3}
\]
We prove this directly rather than importing a determinant formula, which would not cover all matroids.

For any competing basis \(B'\), write \(K=B\cap B'\), \(A=B\setminus B'\), \(D=B'\setminus B\). There is a matching from \(D\) onto \(A\) assigning each \(e\in D\) some \(f\in A\cap C_B(e)\), by the usual basis exchange Hall argument. Indeed for \(S\subset D\) let \(U\) be the union of its neighboring elements of \(A\). Each \(e\in S\) is in the matroid closure of \(K\cup U\) since \(C_B(e)\setminus\{e\}\subseteq K\cup U\). The independence of \(K\cup S\subset B'\) gives \(|K|+|S|\le\operatorname{rank}(K\cup U)=|K|+|U|\). Hall's theorem applies since \(|D|=|A|\). This is the standard exchange matching property, and the proof includes the only relevant closure argument.

Select one matching canonically using any deterministic finite ordering. The relative Gibbs weight of \(B'\) is exactly \(\prod_{e\in D} e^{-\beta(w_e-w_{f(e)})}\). The encoded choice (for each \(e\notin B\), either absent or one selected \(f\) in its fundamental circuit) determines \(D,A\), hence determines \(B'\), so this encoding is injective. The independent product on the right side of (3) includes every such encoding and extra invalid choices (such as reusing a removed element), with nonnegative weights. This proves its first inequality; the second follows from \(1+q+r\le(1+q)e^r\).

The criterion for minimality used here is also immediate from this exchange property: a candidate base \(B\) is minimum if every nonloop excluded \(e\) has weight at least the maximum of \(C_B(e)\setminus\{e\}\). Necessity follows by a single exchange; sufficiency by the matching and sum of weight differences. Strict inequalities ensure uniqueness.

We also have an exact product lower bound for any selected set \(D_0\) of excluded edges with distinct maximum circuit elements \(f_e\):
\[
 Z_*(\beta)\ge \prod_{e\in D_0}(1+q_e). \tag{4}
\]
Indeed, for each subset \(D\subset D_0\), replacing its maximum elements by the corresponding inserted elements gives a base. To prove this even in a nonrepresentable matroid, order \(B=\{b_1,\ldots,b_r\}\) by increasing weight and let \(B_j\) be the first \(j\) elements. If \(f_e=b_j\), then \(e\in\operatorname{cl}(B_j)\setminus\operatorname{cl}(B_{j-1})\): the fundamental circuit lies in \(B_j\cup\{e\}\) but contains \(b_j\), so if \(e\) were in the previous closure it would have a circuit within \(B_{j-1}\cup\{e\}\), contradicting uniqueness of its fundamental circuit in \(B\cup\{e\}\). Replace \(b_j\) by its designated \(e\) at precisely these indices. Inductively each replaced prefix is independent and spans the same closure as \(B_j\), because its preceding prefix spans \(\operatorname{cl}(B_{j-1})\) and each new element belongs to \(\operatorname{cl}(B_j)\setminus\operatorname{cl}(B_{j-1})\). Thus the final prefix is a base. Distinct subsets yield distinct inserted lists and bases, with exact excess \(\sum_{e\in D}d_e\). Summing their weights proves (4).

## 3. Matroid low-temperature constants for iid bounded densities

Now assume matroid weights are iid from an atomless distribution on \(\mathbb R\) with density bounded by \(L_0\). Let \(N_a\) count all active elements (neither loops nor coloops). For every \(\beta>0\),
\[
 \begin{aligned}
 E\log Z_*(\beta)&\le
     \frac{\pi^2 L_0 N_a}{12\beta}
       +\frac{L_0^2 N_a(N-1)}{\beta^2},\\
 E[1-Q_\beta(B)]&\le
     \frac{\log 2\,L_0 N_a}{\beta}
       +\frac{L_0^2 N_a(N-1)}{\beta^2}.
 \end{aligned} \tag{5}
\]
In particular in the high regime \(\beta/(L_0 N)\to\infty\), the leading constants in the universal entropy-derived estimates are improved for ground-state disagreement and log partition by a factor two, and are asymptotically sharp over matroids. No unrestricted exact critical law for all matroids is claimed.

Fix a nonloop noncoloop \(e\), condition on all weights except \(w_e\). The deletion matroid has full rank because \(e\) is not a coloop. Its minimum base \(B^-\) and the unique fundamental circuit in the original matroid of \(e\) relative to \(B^-\) are fixed. Let \(t_e\) be the largest weight among the other elements of that circuit. By the local criterion after (3), \(B^-\) is the actual optimal base when \(w_e>t_e\), and cannot be optimal when \(w_e<t_e\) (the single maximum swap improves it). If the true optimum excludes \(e\) it must be \(B^-\), so equivalence holds; equality is a null event. Thus the following conditional estimates integrate without any endpoint factor:
\[
 \begin{aligned}
 E[1_{\{e\notin B\}}\log(1+q_e)\mid w_{-e}]&\le
 L_0\int_0^\infty\log(1+e^{-\beta x})dx
 =\frac{\pi^2 L_0}{12\beta},\\
 E[1_{\{e\notin B\}}q_e/(1+q_e)\mid w_{-e}]&\le
 L_0\int_0^\infty(1+e^{\beta x})^{-1}dx=\frac{L_0\log 2}{\beta},\\
 E[1_{\{e\notin B\}}r_e\mid w_{-e}]&\le
 \frac{L_0}{\beta}\sum_{f\in C_{B^-}(e)\setminus\{e,f_{\max}\}}
                       e^{-\beta(t_e-w_f)}.
 \end{aligned} \tag{6}
\]
Here \(f_{\max}\) is the maximum-weight other circuit element; it exists because \(e\) is not a loop. This is a soft version of the leave-one-out threshold approach. It crucially conditions on all other weights, not only the winning base.

We bound the final sum by the weighted sum over all ranks of other weights smaller than the threshold rank. Write the other \(N-1\) weights as monotone quantile transforms of iid uniforms on \([0,1]\). Since the distribution has density bounded by \(L_0\), the CDF is \(L_0\)-Lipschitz, so the numerical weight difference between ranks \(j>i\) is at least \((V_j-V_i)/L_0\), where the \(V\)'s are ordered uniforms. The independent random edge permutation determines the deletion base, circuit and maximum element rank, because greedy matroid optimization depends only on rank order (or by the comparison criterion). Conditional on \(V_j=u\), the lower \(j-1\) uniforms form an ordered iid uniform sample on \([0,u]\), so
\[
 E\sum_{i<j}e^{-(\beta/L_0)(V_j-V_i)}
 =(j-1) E\frac{1-e^{-(\beta/L_0)V_j}}{(\beta/L_0)V_j}
 \le (N-1)L_0/\beta.
\]
For \(j=1\) the sum is empty; for \(j\ge2\) the beta density gives \(EV_j^{-1}=(N-1)/(j-1)\). This bound holds for random threshold rank conditional on the independent permutation. Combining with (6) and summing \(e\) gives \(E\sum_e r_e\le L_0^2 N_a(N-1)/\beta^2\) and the individual expected first-order sums in (6). From (3),
\[
 \log Z_*\le\sum_e\log(1+q_e)+\sum_e r_e,\qquad
 1-Z_*^{-1}\le\sum_e\frac{q_e}{1+q_e}+\sum_e r_e
\]
(the latter uses \(1-\prod p_e\le\sum(1-p_e)\) and \(1-e^{-r}\le r\)). This proves (5).

To check sharpness at \(\beta/(L_0N)\to\infty\), take iid uniform costs on \([0,1/L_0]\) in disjoint pairs, each requiring exactly one choice. There are \(N_a=N\) active elements. The gap density at zero is \(2L_0\), so the expected relative log partition is \((N/2)\int \log(1+e^{-\beta d})\,2L_0(1-L_0d)\,dd\sim (\pi^2/12)L_0N/\beta\). The probability of disagreement is \(1-(1-a_\beta)^{N/2}\sim (\log2)L_0N/\beta\) with \(a_\beta\sim2L_0\log2/\beta\), since \(N a_\beta\to0\). Thus the two leading constants are sharp over matroids. For iid uniforms on the complete graph's cycle matroid, \(N=\binom n2\); either Theorem 1 or (5) immediately yields exact agreement for \(\beta/n^2\to\infty\) as requested on the high side of Kúsz arXiv:2410.18269v2 Problem 2. We explicitly credit the source's other direction and our own previous specialized determinant-based proof; this is a new universal proof mechanism, not a first independent claim on the now-answered uniform case.

## 4. A general critical Poisson-product mechanism for arbitrary matroids

For any sequence of weighted matroids (random or deterministic, subject to the specified limiting conditions) with almost surely distinct costs, use the maximum circuit gaps and \((q_e,r_e)\) above. Suppose a scale \(s_N>0\) and \(\beta_N/s_N\to b\in(0,\infty)\) satisfy:
1. The point process \(\sum_{e\notin B,\ e\ \mathrm{nonloop}}\delta_{s_N d_e}\) converges locally in distribution on \([0,\infty)\) to a homogeneous Poisson process of fixed finite rate \(I\ge0\).
2. For every fixed \(D<\infty\), the probability that two excluded elements with \(s_Nd_e\le D\) have the same maximum circuit element \(f_e\) tends to zero.
3. \(\sum_e r_e\to0\) in probability, and for each \(\epsilon>0\), \(\lim_{D\to\infty}\limsup_N P(\sum_{s_Nd_e>D}q_e>\epsilon)=0\).

Then the entire decreasingly ranked Gibbs probability vector converges in law in \(\ell^1\) to the probability vector indexed by finite subsets of the limiting Poisson process \(\Pi\), with mass
\[
 p_S=\frac{\exp(-b\sum_{x\in S}x)}{\prod_{x\in\Pi}(1+e^{-bx})}.
\]
In particular mean optimum agreement tends to \(2^{-I/b}\). The joint conditional law of the number of exchanged elements \(|B'\setminus B|\) and scaled excess \(s_N(E(B')-E(B))\) converges as a random probability measure to the conditional law of independent Bernoulli selection of Poisson points, with probabilities \((1+e^{bx})^{-1}\). The annealed count is Poisson of mean \(I\log2/b\). For each fixed target mass \(w\in(0,1)\), the rank count converges to the corresponding functional of \((p_S)\).

Proof: at fixed \(D\) and collision-free maxima apply (4) to all selected edges with \(s_N d_e\le D\). Their normalized subset distribution is exactly the product Bernoulli law, and its total mass under full Gibbs is \(Z_D/Z_*\) where \(Z_D=\prod_{s_N d_e\le D}(1+q_e)\). By (3),
\[
 0\le\log Z_*-\log Z_D\le\sum_e r_e+\sum_{s_Nd_e>D}q_e.
\]
Thus the unmatched full Gibbs mass tends to zero in the sequential cutoff limit. Comparing sorted vectors costs at most twice this mass in \(\ell^1\) (sorting nonexpansive), and conditional count/energy distributions cost at most this mass in total variation. The local point-process convergence yields finite-cutoff product distributions continuously at the limit (no cutoff atom). Since \(\sum_{x\in\Pi}e^{-bx}<\infty\) almost surely, independent Bernoulli selection gives finite selected subsets almost surely and the missing tail probability tends to zero. This proves the full vector and energy distribution convergence by bounded-Lipschitz approximation in the product spaces. For \(I>0\), top \(k\) raw subset weights depend only on the first \(k-1\) Poisson points (empty and their singleton subsets exceed all subsets containing later points). Given those points and increments strictly after the \(k\)-th point, the \(k\)-th gap is independent continuous exponential; their top-\(k\) numerator is fixed while the denominator strictly decreases continuously with this increment. Hence no cumulative value of first \(k\) masses equals any fixed target \(w\in(0,1)\) with positive probability; countable union gives continuity of rank counts. If \(I=0\), the limiting vector is the single atom 1 and continuity holds for every such \(w\). Poisson product and thinning formulas yield the claimed annealed limits. These proof mechanisms generalize the separate graphic critical-spectrum paper without assuming any representability or determinant.

## 5. Nonrepresentable examples: critical law for bounded-size direct sums

Suppose each matroid is a direct sum of components, each with at most \(K\) ground elements for a fixed \(K\), with iid uniform \([0,1]\) weights (the blocks need not all have the same matroid). Suppose \(N_a/N\to I\in[0,1]\). At \(\beta_N/N\to b>0\), all conclusions of Section 4 hold at scale \(s_N=N\) and Poisson rate \(I\). This includes repeated copies of any fixed nonrepresentable matroid, for example the Vámos matroid (standard nonrepresentable rank-four eight-element matroid without loops or coloops), where \(I=1\). We verify the hypotheses, rather than using a critical-graph theorem.

For each active \(e\) in its component, use the preceding leave-one-out conditional threshold \(t_e\in(0,1)\). For any continuous nonnegative bounded test \(\phi\) supported in \([0,D]\),
\[
 E[1_{\{e\notin B\}}(1-e^{-\phi(Nd_e)})\mid w_{-e}]
 =\frac1N\int_0^{N(1-t_e)}(1-e^{-\phi(x)})dx .
\]
The difference from replacing the upper endpoint by \(\infty\) is at most \((D/N)P(t_e>1-D/N)\) after expectation, bounded by \(K D^2/N^2\) because \(t_e\) is at most the maximum of the other at most \(K-1\) uniform weights in the component. Summing over active elements gives \(I\int_0^\infty(1-e^{-\phi(x)})dx+o(1)\). To pass from the sum of individual Laplace deficits to the product over independent components, control multiple rare points within one component: if two distinct excluded elements \(e,h\) both have gaps \(\le D/N\), each is within \(D/N\) above a maximum circuit element \(f,g\) in the actual base, with \(f,g\) distinct from both excluded elements (they may equal each other). Take union over these at most \(K^4\) index choices; conditional on the values at \(f,g\), the two excluded weights are independent uniforms, and each specified interval has length at most \(D/N\). Hence the expected number of such rare pairs within a component is \(O_K(D^2/N^2)\), and its sum over at most \(N\) components is \(O_K(D^2/N)\to0\). The component Laplace deficit differs from its sum of individual deficits by at most its expected number of rare pairs (elementary \(1-\prod(1-a_i)\) bounds). Individual component deficits are at most \(KD/N\), so the log of their product converges to the negative of the limiting sum. This is exactly the Poisson Laplace functional; it also proves local convergence on \([0,\infty)\).

Maximum circuit elements may only be shared within the same component, so the same rare pair bound gives no collisions with high probability. The estimate in (6) can use the size of the component minus one instead of \(N-1\) for each \(e\), because both threshold and circuit depend only on that component. Thus \(E\sum_e r_e\le N(K-1)/\beta_N^2\to0\). Finally direct leave-one-out integration gives
\[
 E\sum_{e\notin B:\ Nd_e>D}q_e
 \le N\beta_N^{-1} e^{-\beta_N D/N},
\]
vanishing in the sequential limit. This verifies Section 4, proving the exact critical law in these possibly nonrepresentable examples. No claim of a common critical law for matroids with unbounded interacting component size is made: the general criterion is conditional on explicit isolation and tail hypotheses.

## 6. Proven scope and priority

This paper's strongest unconditional statement is the sharp thermal isolation bound for any binary family, deterministic interactions, and bounded conditional field densities. The matroid result is a strictly stronger leading constant in the colder regime under iid marginal bounded densities, plus a representation-independent mechanism for the full critical law and exact bounded-component examples. It includes the previously answered graphic agreement threshold as a special case; Kúsz's algorithm-order issue is separate. The existing hard isolation lemma and continuous winner-gap theorem are credited precisely above; they do not by themselves supply the full Gibbs bounds. Basic entropy chain rule, conditional integration, exchange matching, greedy optimization, Poisson thinning, and order-statistic identities are standard tools. The 25 December 2026 direct WRS screen (12,447 works, 12,635 PDF versions) found zero titles/summaries for 'matroid Gibbs minimum basis inverse temperature', 'random matroid basis low temperature Poisson agreement', 'Gibbs binary optimization thermal isolation entropy bounded density', and 'random field Gibbs low temperature entropy universal bound'; zero full-text results for 'matroid minimum basis Gibbs inverse temperature' and 'Gibbs smoothed isolation entropy partition'. Indexed primary searches of random-field thermodynamics, entropy bounds and smoothed isolation identified the exact earlier hard isolation sources credited above but no exact thermal-mass theorem. This is provisional, not a guarantee of mathematical priority. Independent review should challenge all constants, dependence scope, the injective exchange comparison, the leave-one-out threshold, and the bounded-size-block Poisson estimates. No algorithmic sampling-time result, formal Lean verification, or external peer review is asserted.
