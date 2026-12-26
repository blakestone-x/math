# Exact regular-variation scale-free node-fault threshold in both uniform simple and configuration models

Candidate companion for independent cold audit; no priority claim. This proves the second non-ER threshold prediction of S. Takabe, T. Nakano and T. Wadayama, Phys. Rev. E 99 (2019) 050304(R), arXiv:1712.07807v2, https://arxiv.org/pdf/1712.07807, for explicit degree-based graph models, complementing the regular-model result. It is not a general cavity-method justification.

## 1. Source and scope

In subsection (iii) p.3, equation (11), the source takes degree probability proportional to k^{-\gamma} for m<=k<n with fixed gamma>2. The mean degree is asymptotically (gamma-1)/(gamma-2) times m when m is logarithmic in n. Their prediction p.4 (following Eq.12) is that if the mean degree is asymptotic to a ln n, then the independent node deletion threshold equals exp[-(gamma-1)/((gamma-2)a)]. Their p.4 discussion explicitly leaves the non-ER predictions rigorous as an open problem. The source describes a degree-distribution-defined ensemble with no prescribed correlation, but does not specify a unique sampling algorithm for that distribution. We therefore state exactly two models below, one having the source's actual simple degrees and one the source's degree law before parallel-edge erasure. No assertion for every graph with that degree distribution, an arbitrary graph-generation algorithm, or a preferential-attachment graph follows.

Conventional source-specific author/identifier, scale-free/node-fault/logarithmic-degree connectivity searches did not retrieve a proof in this regime. Older vertex percolation work including Greenhill–Holt–Wormald arXiv:math/0701863 and Ben-Shimon–Krivelevich arXiv:0710.2296 concerns bounded-degree, vanishing-deletion regimes. Ordinary scale-free percolation giant-emergence literature is a different threshold. The 2014 Petridis–Perarnau work-in-progress seminar on connectivity of induced regular graphs https://www.cs.mcgill.ca/~dmo/winter2014/giorgis.html is credited in our companion regular proof; it does not give a scale-free result. All novelty provisional. This proof uses elementary switching machinery (classical technique) and not a claim to invent switchings.

## 2. A degree-sequence theorem

Fix deterministic positive integer degrees d_1,...,d_n, sum L even, minimum m, maximum D, and let
\[
Q=\sum_{j=1}^{D}d_{(j)}
\]
where d_{(j)} are the degrees sorted in decreasing order (assume D<n, as required for simple graphical sequences). Suppose for constants b>0 and c>0:
\[
m/\log n\to b,\qquad L=O(nm),\qquad
D\le n^{1-c},\qquad Q/L=O(n^{-c}). \tag{1}
\]
Suppose also \(N_m:=|\{v:d_v=m\}|\ge n^{1-o(1)}\). The first condition gives L>=nm automatically.

In model A, sample uniformly a simple labeled graph with these degrees (assumed graphical). In model B, sample a uniform perfect matching of the L labeled half-edges, attach them to their prescribed vertices, and erase loops and merge parallel edges; this yields a simple underlying connectivity graph but its actual degree distribution need not be exactly the input list. In either model delete each vertex independently with fixed probability epsilon in (0,1), retaining the induced graph on the other vertices. Define epsilon_*=exp(-1/b).

**Theorem 1.** In both models, the surviving graph is connected with probability tending to 1 if epsilon<epsilon_*, and with probability tending to 0 if epsilon>epsilon_*. The conclusion holds uniformly along deterministic degree sequences satisfying the specified bounds, so also for random sequences obeying them with probability 1-o(1). The equality case and critical-window law are not asserted here.

**Theorem 2.** Fix gamma>2 and let m=m_n be positive integers with \(m/\log n\to b>0\). Take independent degrees with
\[
\Pr(D_v=k)=\frac{k^{-\gamma}}{\sum_{j=m}^{n-1}j^{-\gamma}},
\quad k=m,\ldots,n-1.
\tag{2}
\]
Condition the degree list on even sum, and in the uniform simple model also on graphicality. Then both models satisfy Theorem 1. Moreover the average input degree divided by log n tends in probability to \(a=b(\gamma-1)/(\gamma-2)\). Thus their threshold is exactly
\[
\epsilon_*=\exp\left[-\frac{\gamma-1}{(\gamma-2)a}\right],
\tag{3}
\]
the source prediction. The simple model realizes the specified degree law asymptotically without hub truncation beyond the source's own k<n; in particular this includes 2<gamma<=3. For the configuration model (3) concerns scaling of input degrees, not a claim that erased degrees are identical.

The proof proceeds conditional on the degree sequence and then on the retention statuses, with randomness in the graph only.

## 3. Uniform simple graph conditional exposure estimate

Fix any graphical sequence and let F be a set of already revealed present edges. Conditional on a graph containing F, the remaining (unrevealed) edge set has residual degree \(r_v=d_v-\deg_F(v)\), and the sum of residual degrees is \(R=L-2|F|\). All compatible simple graphs are equally likely. For any possible new unordered edge uv not in F, split the compatible graph sample according to presence or absence of uv into classes A and B. From a graph in A, choose an oriented residual edge ab, with u,v,a,b all distinct, such that the new edges ua,vb do not belong to the full graph (including F). Replace uv and ab by ua and vb. This preserves simplicity and degrees, preserves F, and lands in B.

Of the R oriented residual edges, at most 4D have an endpoint in {u,v}. At most Q have initial point a in N(u) because |N(u)|<=D and the sum of full degrees of any D vertices is <=Q. Similarly at most Q have terminal point b in N(v). Thus at least R-4D-2Q orientations are valid. Conversely, from a graph in B, at most r_u r_v reverse choices of residual edges ua,vb are possible; those choices determine the antecedent and orientation uniquely. Put E=4D+2Q. Whenever R>E, double counting gives
\[
\Pr(uv\in G\mid F\subseteq G)\le\frac{r_u r_v}{R-E}. \tag{4}
\]
If a class is empty, the inequality follows directly or from the existence of a forward switching. No simple-graph probability under a configuration model is used.

For an exposure step choose a vertex u whose residual degree is positive by a rule depending only on the history, and uniformly reveal one of its residual neighbors. Conditional on the current full graph, the probability of revealing a given possible neighbor v is exactly \(1/r_u\) if uv is residual. The distribution of the remaining graph after this reveal is uniform on graphs containing the augmented F, because this factor is constant across those graphs. This inductively justifies arbitrary adaptive choices of the next u, provided the rule uses the revealed history only; we have not declared any absent edges. It follows from (4) that for any subset B of vertices, including u if desired,
\[
\Pr(\text{next neighbor in }B\mid F)\le
\frac{r(B)}{R-E},\qquad
\Pr(\text{next neighbor in }B\mid F)\ge1-\frac{R-r(B)}{R-E},
\tag{5}
\]
by union over neighbors and application to the complement. Here \(r(B)=\sum_{v\in B}r_v\). Self-neighbor and already revealed neighbor probabilities are zero, which can only strengthen the upper bound. The second inequality may be negative for tiny subsets, which is harmless.

In the configuration model, expose an unmatched labeled half-edge at u, its partner being uniform among the R-1 other unmatched half-edges; the residual matching remains uniform. This gives (5) with E replaced by 1, since the exclusion of the currently exposed half-edge does not increase probability of landing in any B. It includes possible loops and repeated edges; they do not affect existence of cross edges between disjoint vertex sets, which is all our connectivity proofs use.

Under (1), E/L=O(n^{-c}) (D<=Q for positive degrees), and below all estimates use the same (5) for both models. The choice of exposing an adaptive residual neighbor (simple) is equivalent to a randomized graph-revealing procedure, not additional randomness in the output graph. The final event probabilities for the graph are unchanged.

## 4. Retained stub mass

Let B be the deleted vertices, H their surviving complement, U=\sum_{v\in B} d_v. Conditional on degrees, U has mean epsilon L and variance
\[
\epsilon(1-\epsilon)\sum_vd_v^2\le DL.
\]
Since D/L<=n^{-c}/m, Chebyshev gives \(U/L=\epsilon+O(n^{-c/4})\) with probability 1-o(1). We always condition on any particular statuses satisfying this event, so the graph distribution is unaltered. If needed, we also condition that the number of survivors is at least (1-epsilon)n/2, again of uniformly high probability by the binomial variance. For the supercritical side we additionally require \(|H\cap\{v:d_v=m\}|=(1-\epsilon+o(1))N_m\), by the same concentration, since N_m->infinity. Thus deletion introduces no uncontrolled hub randomness: all relevant stub mass fluctuations are polynomially small.

## 5. Connectivity below threshold

Assume epsilon<exp(-1/b). Choose a sufficiently small fixed \(\eta>0\) and then a fixed f in (epsilon,exp(-1/b)) satisfying for all sufficiently large n
\[
\frac{a_n}{f}+\frac{b_n}{f^2}\le1,\qquad
a_n=\frac{\epsilon+o(1)}{1-2\eta-o(1)},\quad
b_n=\frac{\eta}{1-2\eta-o(1)}.
\tag{6}
\]
Here the o(1)'s are uniform bounds from (1), (5) and the retained-mass event, with signs chosen to give upper bounds. Existence follows by first fixing such f, then eta small: the left side tends to epsilon/f<1 as eta tends to zero and n tends to infinity. Choose eta<1/8 also.

Fix any nonempty prospective component S of the surviving H. Put W=\sum_{v\in S}d_v and T=H\setminus S. A component requires no host edge between S and T. First suppose W<=eta L. Repeatedly choose a vertex in S with residual degree positive and expose a residual edge from that vertex, stopping at the first S–T edge or when all S degrees are exposed. There are at most W steps; until stopping R>=L-2W>=(1-2eta)L. On any history without an S–T edge, next neighbor lies in B with probability at most a_n, or within S with probability at most b_n, by (5) and initial upper masses U and W. If it lies in B, the number u of residual S half-edges decreases by one; if in S it decreases by two, including loops in the configuration model. If in T, the no-cross-edge event fails.

We claim that from any such history the conditional probability of completing without a cross edge is at most f^u. The terminal u=0 case is equality. For u>=1, apply induction to the two possible continuing steps. The first contributes at most a_n f^{u-1}, the second b_n f^{u-2}; the latter is absent if u=1. By (6), their sum is at most f^u. This recursively handles internal edges without assuming all stubs are independent or counting twice those paired internally. Therefore the probability that S has no edge to T is at most f^W<=f^{m|S|}.

A union bound over all such nonempty S (regardless of connectedness, and regardless of S subset H) is bounded by
\[
\sum_{s=1}^n{n\choose s}f^{ms}=(1+f^m)^n-1=o(1),
\tag{7}
\]
because f<exp(-1/b) implies \(n f^m\to0\). In obtaining this bound graph probabilities were conditional on statuses, and for sets not wholly retained the corresponding event is simply ignored.

Now consider S of stub mass W>eta L such that T has mass at least \((L-U)/2\); in particular T mass >=c_0 L for a fixed c_0>0. If no S–T edge is found, perform the first \(\lfloor\eta L/4\rfloor\) S-exposure steps. They are possible because each removes at most two S residual stubs and W>eta L. Along a successful history no T stub has been exposed; its residual mass is unchanged. By (5) the probability of a next neighbor outside T is at most
\[
\frac{R-r(T)}{R-E}\le1-c_0/2
\tag{8}
\]
for all large n: R>=L-\eta L/2 and E=o(L), so \((r(T)-E)/(R-E)\ge c_0/2\). Thus no S–T edge has probability at most \((1-c_0/2)^{\lfloor\eta L/4\rfloor}\le e^{-c_1 L}\) for a fixed c_1>0. Union over at most \(2^n\) candidate sets S is o(1) since L>=nm and m->infinity.

If the surviving nonempty graph is disconnected, choose a component S of smallest original stub mass. The complement among surviving vertices has mass at least (L-U)/2. Thus either the small-set estimate (7) or the large-set estimate (8) rules it out. Empty and singleton survivors are negligible by the survivor-count event; this proves connectivity below threshold.

## 6. Disconnection above threshold

Assume epsilon>exp(-1/b). Work conditional on good statuses, and let M=|H∩{v:d_v=m}|=(1-epsilon+o(1))N_m. For any fixed collection of j distinct marked retained degree-m vertices (j=1 or j=2 suffices; fixed j arbitrary), write S for those roots. Their total initial stub mass is jm. Reveal all residual edges from S in sequence, choosing only histories in which each exposed neighbor is in the deleted set B. In the simple model, every root is isolated in the survival graph exactly when every one of these neighbors is deleted. Along such histories there are exactly jm steps, R=L-O(jm), and r(B)=U-O(jm). The bounds (5) imply at each step a probability \(\epsilon+O(n^{-c/4}+jm/L+E/L)=\epsilon+o(1/m)\), uniformly. Therefore
\[
\Pr(\text{every marked root isolated}\mid\text{statuses})
=(1+o(1))\epsilon^{jm}.
\tag{9}
\]
No independence between root degrees after conditioning is assumed; the errors are uniform and the product of jm relative factor errors is 1+o(1).

In the configuration model the event all neighbors are deleted is sufficient but not necessary for isolation, because loops are erased. For the lower bound exactly the same successful-history product works. For the upper bound allow every internal pairing in S, even an edge joining distinct roots (which cannot occur under isolation). The preceding recursion works with \(a=\epsilon+o(1/m)\), \(b=O(jm/L)\), and the positive root \(f=(a+\sqrt{a^2+4b})/2=\epsilon+o(1/m)\), for all large n with f<1. Thus the upper probability is at most \(f^{jm}=(1+o(1))\epsilon^{jm}\). This proves (9) also in model B.

Let X count isolated surviving vertices from the degree-m group. From (9),
\[
\mathbb E X=(1+o(1))M\epsilon^m,\qquad
\mathbb E(X)_2=(1+o(1))M(M-1)\epsilon^{2m}.
\tag{10}
\]
The mean tends to infinity since \(M=n^{1-o(1)}\) and \(\epsilon^m=n^{-b\log(1/\epsilon)+o(1)}\) with b log(1/epsilon)<1. Equation (10) gives Var(X)/(EX)^2=o(1), so X>0 with probability 1-o(1). With at least two retained vertices, this implies disconnection. Integrate over the good statuses. This completes Theorem 1.

## 7. Random power-law degrees (all gamma>2)

The source's law (2) has normalizer \(C_{n,m}=\sum_{j=m}^{n-1}j^{-\gamma}\sim m^{1-\gamma}/(\gamma-1)\) by integral bounds as m->infinity and m/n->0. Similarly \(\sum_{j=m}^{n-1}j^{1-\gamma}\sim m^{2-\gamma}/(\gamma-2)\), so \(ED\sim m(\gamma-1)/(\gamma-2)\). Uniformly for y>=1,
\[
\Pr(D>my)\le C y^{1-\gamma},\qquad
E[D\,1_{D>my}]\le C m y^{2-\gamma}.
\tag{11}
\]
For thresholds above n-1 the left sides vanish; otherwise integral comparison proves the bounds including y near 1.

Choose a fixed \(\beta\in(1/(\gamma-1),1)\), and a fixed \(\delta>0\) with \(\beta+\delta<1\). By (11) and a union bound, maximum D_max<=n^\beta with probability 1-o(1). Set T=m n^\delta. Then the sum of the largest \(\lceil n^\beta\rceil\) degrees is at most
\[
\lceil n^\beta\rceil T+\sum_vD_v1_{D_v>T}.
\tag{12}
\]
The first term is O(n^{\beta+\delta}m)=o(nm) at a polynomial rate. Expected second term is O(nm n^{-\delta(\gamma-2)}) by (11), so by Markov it is O(nm n^{-\delta(\gamma-2)/2}) with probability 1-o(1). Since L>=nm, (12) therefore yields both conditions D<=n^{1-c}, Q/L=O(n^{-c}) for a sufficiently small c>0 depending only on gamma,beta,delta, with high probability.

For the sum L, truncate degrees at n^\beta, i.e. use Y_v=D_v1_{D_v<=n^\beta}. The truncated mean differs from ED by o(m), again by (11), because \(n^\beta/m\to\infty\). The sum of variances of Y_v is at most \(n n^\beta ED=O(n^{1+\beta}m)\). Therefore \(\sum_vY_v/(nm)\to(\gamma-1)/(\gamma-2)\) in probability. It equals L with probability 1-o(1), giving L/(nm) the same limit. Also \(\Pr(D_v=m)=m^{-\gamma}/C_{n,m}\sim(\gamma-1)/m\), so \(N_m\sim(\gamma-1)n/m\) in probability by binomial concentration, fulfilling the condition in Theorem 1.

Parity conditioning is harmless: since the mass function is nonincreasing, \(|E(-1)^D|\le\Pr(D=m)=O(1/m)\) by alternating-sum pairing (including a possible last singleton), hence \(\Pr(L\text{ even})=(1+(E(-1)^D)^n)/2\to1/2\). All above high-probability conclusions persist after this conditioning.

We finally establish graphicality with probability 1-o(1) under even conditioning, so sampling the uniform simple graph is valid and introduces no hidden degree truncation. Work on a high-probability list satisfying the above bounds. Write \(d_{(1)}\ge\cdots\ge d_{(n)}\). For each k=1,...,n, the Erdős–Gallai criterion requires
\[
\sum_{j\le k}d_{(j)}\le k(k-1)+\sum_{j>k}\min(k,d_{(j)}).
\tag{13}
\]
If k<=m, the right side equals k(n-1), and each degree <=n-1 gives the bound. If k>=D+1, the first term k(k-1) alone bounds the left side, since every degree <=D. For m<k<=D, the right side is at least (n-k)m≥(n-D)m=(1-o(1))nm. The left side is at most Q=o(L)=o(nm) by the high-probability estimates. Hence all (13) hold for sufficiently large n. Together with parity they prove graphicality. Conditioning further on this event preserves all bounds. The asymptotic degree mean and the two threshold conclusions follow from Theorem 1. This proves Theorem 2.

## 8. Exact conclusion and limitations

The 2019 paper's two non-ER logarithmic-degree threshold predictions are now supported by mathematical candidates: the earlier regular theorem gives a stronger all-fixed-k critical-window formula; this companion gives the power-law threshold for every gamma>2 without an artificial structural cutoff, including a directly sampled uniform simple graph, and separately for the underlying configuration graph. The simple graph proof uses a conditional switching estimate controlling the sum of the largest D degrees, which is much weaker in heavy tails than requiring D=o(sqrt(L)). It does not transfer by conditioning a rare configuration event.

We make no claim that the exact degree distribution alone implies connectivity on arbitrary graph families. We also do not claim the scale-free critical window or finite-n cavity approximation; the result is for fixed deletion on the two sides of the predicted threshold. In the simple graph setting no assumption of independent edges or absence of degree correlations is used beyond uniformity conditional on the sequence. Erasing in model B may alter the actual degree counts, and the input-degree parameter is stated explicitly. No higher k-connectivity theorem in the heavy-tailed ensemble is asserted. Priority provisional; no external dissemination or acceptance asserted.
