# Graph fluctuations below the central-limit scale in regular ferromagnetic Ising models

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `0d602d3ceaa258992ea0f716cad059a31fb27c2db1aeaffdecc151b0a66856e2`. No human peer review or settled priority.

## Status and exact source

Independent internal mathematical audits passed; priority and external review remain provisional. C. Giardinà, C. Giberti, R. van der Hofstad and M. L. Prioriello, *Quenched central limit theorems for the Ising model on random graphs*, J. Stat. Phys. 160 (2015), 1623–1657, arXiv:1412.5081, https://arxiv.org/pdf/1412.5081, §1.6.3, printed pp. 12–13 (PDF index 11–12), explicitly predict equal random and averaged quenched CLT variances for the random r-regular graph, having proved r=2. Equations (1.25)–(1.26) identify the missing graph variance term as Var_Q(μ_G(S_N)/sqrt N). Theorem 1.3 proves the random quenched CLT in their entire U^{qu}, namely nonzero external field (all finite ferromagnetic temperatures) or zero field above the critical temperature. We settle this regular-configuration-model prediction throughout U^{qu}. The graph-variance statement itself holds also at zero field for every temperature, by symmetry, which does not imply a low-temperature zero-field CLT.

Our stronger positive-field result is that every fixed field derivative of the log partition function has graph fluctuations o(sqrt N) in L², including the disorder part of the free energy itself. This argument uses an exact switching comparison and classical multivariate Lee–Yang theorem to transfer the real-field local convergence to derivatives without a quantitative correlation-decay rate. This is not a new proof of the classical Lee–Yang theorem or of the source's quenched CLT.

The source also predicts positive graph variance when the degrees differ; we do not claim general positivity in that case. Literally a positive extra term cannot hold at B=0 (spin-flip symmetry) or β=0 (independent spins), irrespective of degree distribution. The source's regular statement here means the uniform regular configuration model, not arbitrary distributions on deterministic regular graphs.

Direct internal GitHub exact source-ID search returned no relevant result. Conventional current author/title/exact conjecture searches found the source and thesis, no direct subsequent averaged quenched regular theorem. Related prior: Dembo–Montanari, *Ising models on locally tree-like graphs*, Ann. Appl. Probab. 20 (2010), 565–592, arXiv:0804.4726, local ferromagnetic tree convergence. Galanis–Štefankovič–Vigoda–Yang, *Ferromagnetic Potts model: #BIS-hardness and related results*, SIAM J. Comput. 45 (2016), 2004–2065, derive partition-function fluctuations via small subgraph conditioning for regular spin models; we make no first-priority claim regarding free energy alone. Lucibello–Morone–Parisi–Ricci-Tersenghi–Rizzo, Phys. Rev. E 90 (2014), 012146, derive finite-size free-energy correction, different object. The 2026 paper *Fluctuations of the Ising free energy on Erdős–Rényi graphs*, arXiv:2601.08590, §2.6/p.16 discussion, identifies regular-model earlier free-energy results and treats a different graph ensemble. The known annealed regular-graph magnetization CLT (Can, Ann. Appl. Probab. 2019) weights graphs by partition function; it is not the averaged quenched mixture. A comprehensive specialist priority gate remains needed.

## 1. Model and theorem

Fix integer r≥1, β≥0 finite and N with rN even. Let G be the configuration multigraph induced by a uniformly random perfect matching of the rN labelled half-edges. Each pair is one edge; loops and parallel edges are allowed. For spin vector σ∈{−1,+1}^N define S=Σ_iσ_i and
\[
 Z_G(z)=\sum_\sigma\exp\{\beta\sum_{ij\in E(G)}\sigma_i\sigma_j+zS\},
 \qquad M_G(B)=\partial_B\log Z_G(B)=\mu_{G,B}(S).
\]
Loops are spin-independent constants and may be retained. Let Q_N be the graph law and P_N the averaged quenched joint law, i.e. sample G under Q_N and then spins under μ_G,B.

**Theorem A.** For every fixed real B≠0 and integer k≥0,
\[
 \operatorname{Var}_{Q_N}[\partial_B^k\log Z_G(B)]=o(N).
\]
For k=0 the derivative means log Z itself. In particular, for every β≥0 and every B∈R,
\[
 N^{-1}\operatorname{Var}_{Q_N}(M_G(B))\to0.
\]
The B=0 latter conclusion is exact at finite N.

**Theorem B.** In the uniqueness parameter set U^{qu} of the source (all B≠0 or B=0 with β<β_c(r), with β=0 trivial), the averaged quenched central limit theorem holds:
\[
 (S-P_N S)/\sqrt N\Longrightarrow N(0,\chi(\beta,B)).
\]
Moreover N^{-1}Var_{P_N}S→χ, the same thermodynamic susceptibility as the random quenched CLT. For r≥3, β_c=atanh(1/(r−1)); r≤2 has no finite critical inverse temperature. No assertion of Gaussian fluctuation at the zero-field critical point or ordered phase.

## 2. A matching variance inequality

Write L=rN. A uniform permutation π of the L half-edges generates the matching by pairing successive entries; F(π) is any square-integrable real statistic depending only on that matching. For τ a transposition of an independent uniform distinct pair of positions,
\[
 \operatorname{Var}F(\pi)\le (L/2)\,\mathbf E(F(\pi)-F(\pi\tau))^2. \tag{2.1}
\]
Here is an elementary proof, avoiding a spectral-gap citation. Reveal the permutation in a uniformly random order of its positions, independent of π, and decompose its variance into orthogonal martingale increment variances conditional on this reveal order. At any step with m remaining positions and current revealed position i, conditional on the previous values, let g(a) be the expected F given the value a at i. The variance of this increment is
\[
 \frac12\mathbf E[(g(A)-g(A'))^2\mid\text{past}],
\]
where A,A' are independent uniform remaining values. Couple a uniform completion conditioned on A with a completion conditioned on A' by swapping position i with the position holding A'. The latter completion is uniform by a bijection of completions. Jensen bounds the displayed expression by one half the expected squared difference of F on these coupled completions. Equivalently, the second position is uniform over the m remaining positions, with zero difference if it equals i. Averaging over the random reveal order, conditional on distinctness, the two positions form an independent uniform distinct pair relative to the original uniform π, because the second value A' is sampled uniformly and its position therefore uniform. The bound for each step is at most half E[(F(π)-F(πτ))²]. Summing at most L terms proves (2.1).

If τ swaps positions belonging to the same pair, the graph does not change. Otherwise it switches two edges. Apart from an irrelevant orientation designation, the original and switched pairings are ab,cd and ac,bd on four uniformly selected distinct half-edges; each of the four endpoint vertices is distinct with probability 1−O_r(1/N). The remaining matching is uniform conditional on those four labels and the old two pairs. Denote the graph with both old pairs deleted by G_0, and original and switched graphs by G_1,G_2.

Thus it suffices to show for every fixed k and B>0
\[
 \mathbf E\left|\partial_B^k\log Z_{G_1}(B)-\partial_B^k\log Z_{G_2}(B)\right|^2\to0. \tag{2.2}
\]
Spin-flip handles B<0.

## 3. The four-root positive-field cavity limit

For any fixed depth h, with probability tending to one the four endpoint vertices a,b,c,d in G_0 have disjoint tree neighborhoods through depth h, with each root having r−1 descendants, every non-leaf thereafter r−1 children, and no other degree defect. This is elementary deferred exploration of a uniform pairing: a depth-h exploration exposes O_{r,h}(1) half-edges, and at each step the partner is uniform among Θ(N) remaining half-edges. The chance to hit a previously exposed vertex or another root before completion is O_{r,h}(1/N), by a union bound. r=1 leaves four isolated endpoints and is even simpler.

Fix real B>0. On these tree neighborhoods, the Ising root free-boundary magnetization and the root plus-boundary magnetization converge to the same number m_c as h→∞. For r≥2 this follows from the cavity field map
\[
 F(H)=B+(r-1)\operatorname{atanh}(\tanh\beta\tanh H),\quad H\ge0.
\]
For β=0 the map is constant. For β>0 it is increasing and concave on [0,∞), strictly concave for H>0 when r−1>0 (differentiate: its derivative is (r−1)t(1−tanh² H)/(1−t² tanh² H), t=tanhβ∈(0,1), strictly decreasing on H>0). It starts above zero and is bounded by B+(r−1)β, so it has a unique positive fixed point H*. Starting at B and at +∞ gives monotone sequences converging to H*, as the first iterate at infinity is finite. The limiting root magnetization is tanh H*. For r=1 it is tanh B.

For each root v in G_0, the actual magnetization is squeezed between these free and plus tree values. The lower bound follows from the Griffiths second inequality: at nonnegative fields/couplings, increasing a coupling cannot decrease the single-spin mean, so delete all edges that connect the tree to the rest of the graph. For the upper bound condition on the spins at the boundary of the tree and use monotonicity in boundary spins (FKG/Holley): all-plus is the largest boundary condition.

More is true: their joint law converges in probability, as a function of the random matching, to the product of four spins of common mean m_c. For every subcollection A⊂{a,b,c,d}, FKG positive association gives
\[
 \mu_{G_0,B}(\sigma_v=+\ \forall v\in A)\ \ge\
 \prod_{v\in A}\mu_{G_0,B}(\sigma_v=+).
\]
For the opposite bound, condition on the boundary spins of the disjoint neighborhoods. Their interiors are independent under this conditioning and each root's probability of + is bounded by its plus-boundary tree value. (One may condition on all spins outside these interiors, including the boundaries.) Therefore the joint all-plus probability is at most the product of those plus-boundary values. The lower bound is at least the product of free-boundary probabilities. First N→∞ for fixed h and then h→∞, giving the claimed product convergence for every subset. Inclusion–exclusion determines the entire joint spin distribution. This works also in a field and temperature where infinite-tree minus-boundary and plus-boundary Gibbs states differ: the lower comparison was free, not minus, and B>0 is crucial.

With the convention of four distinct endpoints (probability tending to one), the exact insertion identity reads
\[
 \frac{Z_{G_1}(B)}{Z_{G_0}(B)}
 =\mu_{G_0,B}\left(e^{\beta(\sigma_a\sigma_b+\sigma_c\sigma_d)}\right),
 \quad
 \frac{Z_{G_2}(B)}{Z_{G_0}(B)}
 =\mu_{G_0,B}\left(e^{\beta(\sigma_a\sigma_c+\sigma_b\sigma_d)}\right).
\]
Because the limiting joint law is iid, both finite expectations converge in probability to
\[
 (\cosh\beta+m_c^2\sinh\beta)^2>0.
\]
Their logs are bounded in absolute value by 2β even in the exceptional cases. We conclude, for every fixed real B>0,
\[
 \Delta_N(B):=\log Z_{G_1}(B)-\log Z_{G_2}(B)\longrightarrow0
 \quad\text{in probability}. \tag{3.1}
\]

## 4. Uniform complex analytic bound for a local edge insertion

We invoke the classical multivariate Lee–Yang circle theorem: for a finite ferromagnetic Ising model with arbitrary nonnegative couplings, in the variables w_i=e^{-2z_i}, the partition polynomial after extracting exp(Σ z_i) has no zeros if every |w_i|<1. This holds for disconnected graphs and with zero couplings (by the usual theorem or continuity); loops are harmless constants. In particular Z is nonzero on the product of half-planes Re z_i>0.

Fix any δ>0. For complex fields with Re z_i≥δ, every single-spin expectation is holomorphic and uniformly bounded in graph size and all nonnegative couplings:
\[
 |\langle\sigma_i\rangle|\le C_\delta:=1+\frac{2e^{-2\delta}}{1-e^{-2\delta}}.
\]
Indeed fix all other fields; the partition polynomial is affine in w_i, say a+bw_i, and has no root in |w_i|<1. If b≠0 its root w_* satisfies |w_*|≥1; if b=0 the derivative is zero. The logarithmic derivative of Z with respect to z_i equals 1−2w_i b/(a+bw_i); in the nonconstant case |w_i b/(a+bw_i)|≤ |w_i|/(1−|w_i|). The constant coefficient is nonzero because w_i=0 belongs to the open polydisc. This proves the bound.

For distinct i,j,
\[
 \langle\sigma_i\sigma_j\rangle=
 \partial_{z_j}\langle\sigma_i\rangle+
 \langle\sigma_i\rangle\langle\sigma_j\rangle.
\]
By Cauchy's derivative estimate in the z_j-disc of radius δ/2 (holding other fields fixed), the pair expectation has modulus at most 2C_{\delta/2}/δ+C_\delta². For i=j it is identically 1. These bounds hold uniformly over all finite graphs, all nonnegative couplings, and all complex fields with Re z_i≥δ. In particular they apply when the common field is z with Re z≥δ.

Insert one edge of strength β by varying its coupling J from 0 to β. Differentiating with respect to J at fixed common field z gives the pair expectation. Hence
\[
 L_e(z)=\int_0^\beta \langle\sigma_i\sigma_j\rangle_{J,z}\,dJ
\]
is holomorphic in Re z>0, bounded by β times the above constant on each Re z≥δ, and for real positive z agrees exactly with log Z_after−log Z_before. Analyticity of the integral follows from local uniform bound and holomorphic integrand (or finite-dimensional differentiability and Morera). This defines the log-ratio branch without any ambiguity. For two distinct insertions (including parallel and loop possibilities), telescope. Taking the difference for the old and new pairings, Δ_N extends holomorphically to the right half-plane and satisfies a graph- and N-uniform bound there on each closed narrower half-plane:
\[
 \sup_{\Re z\ge\delta}|\Delta_N(z)|\le 4\beta\max(1,2C_{\delta/2}/\delta+C_\delta^2). \tag{4.1}
\]
The bound also covers the rare non-distinct endpoint configurations.

## 5. Normal family gives every derivative

For fixed B>0 and integer k≥0, (3.1) and (4.1) imply Δ_N^{(k)}(B)→0 in probability and in L². Here is a detailed probabilistic normal-family argument. From any subsequence, extract a further subsequence along which (3.1) holds almost surely simultaneously for the countable positive rationals, by the usual diagonal subsequence principle; the random graphs can be realized on any common probability space, e.g. their product. For each sample point in this probability-one event, the functions form a locally uniformly bounded holomorphic family on Re z>0. Montel and identity theorem imply that the entire extracted subsequence converges locally uniformly to zero: every locally uniformly convergent sub-subsequence vanishes on the positive rational set with an interior limit point. Cauchy's integral formula gives convergence of every derivative at B. The subsequence criterion proves convergence in probability for the original sequence. Cauchy's formula applied on the disc of radius B/2 together with (4.1) also bounds |Δ_N^{(k)}(B)| deterministically by a constant depending only on β,B,k. Consequently convergence is in L².

This proves (2.2). Inserting it into (2.1) gives Theorem A for B>0, then B<0 by spin flip, since Z_G(−B)=Z_G(B). Finally M_G(0)=0 exactly on every finite graph by the same symmetry; this establishes its graph variance statement for all B, including critical/ordered zero field.

## 6. Averaged quenched CLT and variance convergence

In the source's U^{qu}, Theorem 1.3 gives the random quenched CLT centered at the actual graph-dependent expectation M_G(B), and its Theorem 1.1 gives convergence of finite-volume susceptibility χ_G=N^{-1}Var_{μ_G}S to χ along locally tree-like regular graph sequences. These results apply to random regular configuration multigraphs: fixed-radius bad-vertex fractions tend to zero almost surely by the standard configuration-model local-tree convergence (in probability is enough via subsequences). Uniform sparsity and the degree moments are automatic. r=1 is independent finite edge components. The source's Theorem 1.5 already treats r=2 directly. In particular the conditional characteristic functions of (S−M_G)/sqrt N converge in probability to exp(−t²χ/2), are bounded by one, and hence their graph averages converge as well. Theorem A shows (M_G−E_Q M_G)/sqrt N→0 in L²; Slutsky yields the averaged quenched CLT with deterministic mean E_Q M_G=P_N S.

For completeness the variance limit also follows separately, not just by weak convergence. For B>0 the Griffiths–Hurst–Sherman inequality says the magnetization per spin is concave as a function of nonnegative field. Thus 0≤χ_G(B)≤M_G(B)/(NB)≤1/B, using M_G(0)=0. Spin flip handles B<0. At B=0 and (r−1)tanhβ<1, the standard high-temperature path bound gives a uniform finite susceptibility bound
\[
 \chi_G(0)\le1+\frac{r\tanh\beta}{1-(r-1)\tanh\beta}.
\]
To see the latter, the even-subgraph expansion gives correlations by a sum over odd-endpoint subgraphs divided by the even-subgraph partition. In every numerator subgraph for distinct endpoints choose a simple path connecting them and remove its edges; the remaining subgraph is even. Dropping its disjointness constraint against the chosen path bounds the ratio by the sum of products (tanhβ)^{length} over simple paths (parallel edges distinguish paths, loops cancel). Summing over all endpoints is bounded by the count r(r−1)^{ell−1} of nonbacktracking half-edge paths, for ell≥1. At β=0 the bound is immediate. Uniform integrability and the source's susceptibility convergence therefore yield E_Q χ_G→χ throughout U^{qu}. By total variance identity (1.25) of the source, the remaining term Var_Q(M_G)/N tends to zero by Theorem A. This completes Theorem B.

## 7. Remarks and precise boundaries

1. Conditioning the configuration model on simplicity preserves the graph-fluctuation conclusion for fixed r: simplicity probability has a positive limiting lower bound, so Var(M_G|simple)≤E[(M_G−E M_G)^2|simple]≤Var(M_G)/P(simple)=o(N), and similarly for all fixed derivative orders at B≠0. The source CLT and susceptibility limits remain valid. No change in model weighting is needed; this is uniform simple r-regular graph.
2. Method extends to a finite number of random matching switches if the endpoint cavity laws are identical and asymptotically independent; we only prove the regular case, and not all degree distributions.
3. The local edge perturbation takes place at real nonnegative coupling. Lee–Yang is used in external fields, not complex temperature. The conclusion does not require a quantitative mixing rate or a finite-size asymptotic expansion.
4. The graph variance of S mean at B=0 is exactly zero regardless of graph degree distribution; a CLT in the ordered zero-field regime is a separate matter.
