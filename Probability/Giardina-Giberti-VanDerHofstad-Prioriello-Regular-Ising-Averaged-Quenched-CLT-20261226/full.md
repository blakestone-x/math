# Full positive-field averaged quenched Ising CLT for bounded deterministic degree sequences

**Review status:** Two independent internal mathematical audits passed. Original frozen source SHA256 `c6d6ee790d815813fc0c9a836354a304ccf2ca178975a60ab689c91b73a9a94f`. No external peer review or settled priority.

Independently internally audited proof, 26 December 2026. Further companion to the regular-model theorem (exact SHA256 0d602d3ceaa258992ea0f716cad059a31fb27c2db1aeaffdecc151b0a66856e2) and sharp bounded-degree variance-order dichotomy (exact SHA256 f088e305b9f476d5710e90cb0802a4e1a09d838a70a29960c4d11dcf77d235f2). Independent internal mathematical audits passed for this argument and preceding positivity proof. External priority remains provisional.

Primary C. Giardinà, C. Giberti, R. van der Hofstad and M. L. Prioriello, *Quenched central limit theorems for the Ising model on random graphs*, J. Stat. Phys.160 (2015), 1623–1657, arXiv:1412.5081 §1.6.3 predicts equal random/averaged quenched CLT variances for regular configuration model and strictly positive added graph variance limit for unequal degrees. Their Theorems1.1,1.3 establish thermodynamic susceptibility and graph-conditioned centered CLT on locally tree-like uniformly sparse graphs in the stated uniqueness parameter set. Theorems1.5 and1.6 already give the averaged CLT for CM(2) and mixed CM(1,2). We complete the positive-field conjecture and the missing averaged quenched Gaussian law for arbitrary bounded **deterministic** degree sequences with converging frequencies. We do not assume the graph mean already satisfies a CLT: this is proved by a reveal-edge martingale, with conditional quadratic variation evaluated via finite local exploration replicas. Prior regular and mixed (1,2) results credited; no claim about source's separate critical or ordered zero-field fluctuation questions.

**Source scope correction.** The source configuration construction §1.2 takes d_j≥1. Our allowing degree-zero vertices is a broader model, not a counterexample to their positive-degree model. In the broader model the graph-variance limit is zero when only one positive degree has positive limiting mass, even with a positive isolated fraction. Deterministic degree fractions converging to one positive type with sublinear unequal-degree exceptions also give zero. Thus "unequal" must mean at least two positive degrees with nonvanishing limiting fractions for strict positivity in the limit. At B=0 or β=0, graph-conditional mean magnetization is graph independent. No positive claim in those degenerate cases.

## 1. Main theorem

Let \(d_1,\ldots,d_N\in\{0,\ldots,D\}\) deterministic, D fixed, total stubs \(L_N=\sum_i d_i\) even. Assume empirical fractions \(N^{-1}\#\{i:d_i=j\}\to p_j\) for every j, and mean limit \(\ell=\sum_j j p_j>0\). Under \(Q_N\) pair stubs by a uniform perfect matching, obtaining a configuration multigraph; loops and multiple edges allowed. Let \(P_N\) be the averaged quenched law: first sample graph under \(Q_N\), then spins under its Ising measure with a fixed bounded ferromagnetic coupling β≥0 and external field real \(B\ne0\). Write
\[
 M_G(B)=\partial_B \log Z_G(B)=\mu_{G,B}(S_N),\qquad S_N=\sum_i\sigma_i.
\]

There is a finite deterministic \(\sigma_G^2=\sigma_G^2(p,\beta,B)\ge0\) such that
\[
 \frac{\operatorname{Var}_{Q_N}M_G(B)}N\longrightarrow \sigma_G^2,\qquad
 \frac{M_G(B)-E_{Q_N}M_G(B)}{\sqrt N}
     \Longrightarrow N(0,\sigma_G^2).                       \tag{1}
\]
The variance is strictly positive iff β>0 and at least two distinct positive degrees have positive limiting frequencies (assuming B≠0). The regular and broadened {0,r} limiting supports therefore have σ_G²=0. The value depends only on the limiting deterministic degree frequencies and β,B, not the particular sequence realizing them. We provide an implicit finite-pattern approximation:
\[
 \sigma_G^2(p,\beta,B)= \frac\ell2
       \lim_{H\to\infty}\int_0^1 q_H(u;p,\beta,B)\,du,
 \tag{2}
\]
where each \(q_H\) is explicitly defined by bounded finite replica-tree sampling in §5. Existence of the limit in (2) is part of the proof. No numerical convergence rate or closed elementary expression asserted.

In the same parameter regime, with susceptibility \(\chi=\chi(\beta,B,p)\) from the source, the joint averaged quenched law satisfies
\[
 \left(\frac{S_N-M_G(B)}{\sqrt N},
        \frac{M_G(B)-E_{Q_N}M_G(B)}{\sqrt N}\right)
  \Longrightarrow (Z_1,Z_2),                               \tag{3}
\]
where \(Z_1,Z_2\) are independent centered Gaussians of variances \(\chi,\sigma_G^2\). Consequently
\[
 \frac{S_N-E_{P_N}S_N}{\sqrt N}\Longrightarrow
      N(0,\chi+\sigma_G^2),\qquad
 \frac{\operatorname{Var}_{P_N}S_N}{N}\longrightarrow
       \chi+\sigma_G^2.                                     \tag{4}
\]
All claims in (1)–(4) are for configuration matching with deterministic degree counts and nonzero fixed field. B<0 follows by spin flip, β=0 is the iid-spin result; we prove β>0 and B>0. On zero field the graph-mean part in (1) is trivially exactly zero, and the source's high-temperature conditional CLT gives averaged weak convergence in its assumptions, but this paper does not address susceptibility uniform integrability there beyond the regular predecessor. We do not assert a corresponding full theorem for the graph law conditioned on simplicity or random degree counts. For \(\ell=0\) the graph-mean variance is o(N) by the switch upper bound in the preceding manuscript; the present nondegenerate martingale proof assumes \(\ell>0\).

## 2. Uniform local approximation of one switch's magnetization difference

We use the analytic switching comparison proved in the regular parent: for finite ferromagnetic graphs, the log-partition difference \(\Delta(z)=\log Z_{G}(z)-\log Z_{G'}(z)\) for a single switch extends holomorphically to \(\Re z>0\), uniformly bounded in all graph sizes and on every strictly narrower closed half-plane. This follows from the multivariate Lee–Yang no-zero polydisc, uniform one-spin bound at positive real part, pair bound by Cauchy's formula, and integration of the four real nonnegative coupling insertion/deletion terms. In particular
\[
 |M_G(B)-M_{G'}(B)|\le C_{\beta,B}                    \tag{5}
\]
uniformly for any switch, loops and coincidences included. We also use the positive-field tree completion comparison from the audited sharp-order predecessor §3: at fixed real B>0, free and plus cavity fields on any bounded-degree tree converge uniformly as depth grows. Indeed for \(f(h)=\operatorname{atanh}(\tanh\beta\tanh h)\), it is increasing concave with f(0)=0. After the first layer finite fields lie in \([B,B+(D-1)\beta]\). The ratio excess between upper/lower nonnegative fields contracts by factor at most \(1-B/[B+(D-1)\beta]<1\) at each layer, as shown there. Finite leaves have no further boundary correction. GKS gives free lower in any ferromagnetic graph having the corresponding rooted tree neighborhood, FKG boundary monotonicity gives plus upper; for several disjoint root interiors, conditioning on exterior spins yields the product upper for any all-plus subset, and FKG product lower. This gives uniform convergence of joint root distribution to the corresponding product of finite free cavity laws as the depth increases, by inclusion–exclusion.

Fix integer H≥1. For a switch deleting old edges \(ab,cd\) and inserting \(ac,bd\) (the names may be permuted), inspect the four depth-H rooted neighborhoods in the common base graph \(G_0\) after both edges are deleted. If endpoints not distinct, neighborhoods overlap, or an interior explored neighborhood is not a tree, define \(f_H(G,G')=0\). Otherwise let \(m_a(z),m_b(z),m_c(z),m_d(z)\) be the root magnetizations in the four disjoint finite free-boundary trees (all couplings β, common field z). Define the real number \(f_H(G,G')\) as the field derivative, at B, of the log ratio
\[
 \log\frac{(1+t m_a m_b)(1+t m_c m_d)}
               {(1+t m_a m_c)(1+t m_b m_d)},\qquad t=\tanh\beta.
 \tag{6}
\]
This is a deterministic function of the marked finite neighborhoods and pairing. The finite graph obtained by taking four separate finite trees and adding the old or new pair edges gives exactly this log-partition difference by product insertion identity. Therefore it has the same holomorphic extension and bound, and its derivative is bounded by the same constant C in (5), independently of H. The zero proxy also obeys the bound.

On the good neighborhood event the four-root product comparison at every fixed real positive field bounds the difference between the actual switch log difference and (6) by a number tending uniformly to zero as H→∞, independently of size and completion of the graph, though depending on the field. The exact insertion expectations are within \([e^{-2\beta},e^{2\beta}]\), so logs preserve uniform convergence. Subtract the two holomorphic extensions, each uniformly locally bounded. If their first derivatives at B were not uniformly close as H→∞, choose a contradictory sequence of graphs and H's; real convergence at every positive field plus Montel/identity theorem forces the difference functions to converge locally uniformly to zero and the derivative to zero by Cauchy's formula. Thus for some deterministic \(\eta_H\to0\),
\[
 |M_G(B)-M_{G'}(B)-f_H(G,G')|\le \eta_H
 \quad\text{on the good depth-H event}.                      \tag{7}
\]
In particular (7) is uniform over all bounded-degree neighborhood templates, not just a given fixed infinite tree. This uniformity is essential: the patterns in the martingale are random and change with N. We do not need an explicit analytic convergence rate.

For uniform matching and two uniformly selected distinct old edges, its deleted-edge base graph has good depth-H neighborhoods except with probability \(O_{D,H}(L_N^{-1})\). Indeed the four stub labels are uniformly distinct; repeated endpoint vertices have probability \(O_D(L_N^{-1})\); condition on old two pairs and expose O_{D,H}(1) partners, each uniform from the remaining stub pool, with chance O_{D,H}(L_N^{-1}) to close or overlap. All assertions follow by union bound. On bad event use the uniform real bound (5). Hence for this sampling law,
\[
 E|M_G(B)-M_{G'}(B)-f_H(G,G')|\le \eta_H+O_{D,H,\beta,B}(L_N^{-1}).
 \tag{8}
\]

## 3. Exact reveal-edge martingale and resampling formula

Suppress N for notation and let \(m=L/2\). Generate the uniform matching by repeatedly choosing an ordered distinct unmatched pair \(a,b\) uniformly, revealing their edge, until m edges have been revealed. This is a uniform matching with its edges in independent uniform random order and independent random orientations. Let \(P_j\), \(j=0,\ldots,m\), denote the partial matching after j edges, retaining labels; \(\mathcal F_j\) records all revealed ordered pairs. Conditional on \(\mathcal F_j\), the remaining set U is known and its matching is uniform; the conditional expected magnetization depends only on \(P_j\), not orientations or reveal history. Define \(F(G)=M_G(B)\) and martingale \(Z_j=E[F(G)\mid\mathcal F_j]\).

At step \(j+1\), conditional on the next ordered pair \(a,b\), sample \(b'\) independently uniformly from \(U\setminus\{a\}\). Take a uniform completion G conditional on \(a\) paired to b. If \(b'=b\) set \(G'=G\); otherwise let c be the partner of \(b'\) in G and replace pairs \(a b,b' c\) by \(a b',b c\) obtaining \(G'\). Conditional on a,b,b' and the past, this is a bijection from completions with \(a b\) to completions with \(a b'\): given \(G'\) with \(a b'\), reverse using partner of b. Consequently \(G'\) is uniform conditional on \(a b'\). Averaging b' gives uniform remaining matching without further conditioning (the partner of fixed a is uniform). Thus the martingale difference on observing \(a,b\) is exactly
\[
 D_j(P_j,a,b):=Z_{j+1}-Z_j
 =E_{b',G}[F(G)-F(G')\mid P_j,a,b].                          \tag{9}
\]
Its magnitude is bounded by C in (5). The same representation gives bounded approximation
\[
 D_{j,H}(P_j,a,b)=E_{b',G}[f_H(G,G')\mid P_j,a,b],            \tag{10}
\]
taking \(f_H(G,G)=0\) when b'=b. At the final step with only one possible partner, both increments vanish.

The unconditional resampling pair of distinct old edges in (9) is uniform ordered distinct edges of the completed matching, independently of j in its distribution. Indeed given a uniform matching, the revealed j edges form a uniform j-subset, next edge is uniform among remaining, and conditional b'≠b the second edge is uniform among other remaining edges, with orientation uniform through the selected stub. Integrating out the uniform j-subset yields uniform ordered distinct old edges overall. The event b'=b can only remove a contribution, which is zero there. Therefore (8) and conditional Jensen imply for all \(0\le j<m\)
\[
 E|D_j-D_{j,H}|\le \eta_H+O_H(L^{-1}),                       \tag{11}
\]
uniformly in j for fixed H (with β,B,D fixed). In particular the near-final steps, when there are few unmatched stubs, do not need a different error estimate; the unconditional switch samples the same uniform old edges.

Let the predictable variance terms be
\[
 h_j(P_j)=E_{a,b}[D_j(P_j,a,b)^2\mid P_j],\qquad
 h_{j,H}(P_j)=E_{a,b}[D_{j,H}(P_j,a,b)^2\mid P_j].
\]
Each lies in [0,C²]. Using |D²−D_H²|≤2C|D−D_H| and (11),
\[
 E|h_j-h_{j,H}|\le 2C\,[\eta_H+O_H(L^{-1})].                 \tag{12}
\]
The crucial step is convergence of the averaged predictable variance for fixed H. It is not necessary that \(D_{j,H}\) itself be a martingale difference.

## 4. A finite colored-matching replica exploration lemma

We state and prove the exact local convergence needed for the predictable variance.

Fix H and an integer r of independent replicas per group and g groups, all fixed as N varies. At step j with \(j/m\to u\in(0,1)\), sample a shared uniform partial matching \(P_j\). For each of the g groups independently conditional on \(P_j\), sample an ordered distinct pair \(a,b\) uniformly from U (unmatched stubs). Within each group sample r independent \((b',G)\) as in (9) conditional on the same a,b and \(P_j\). Across groups these samples are independent given \(P_j\). For each replica inspect the finite marked depth-H neighborhoods of its four switching roots in the base graph obtained by deleting the two switched edges; degenerate b'=b is a special null-switch outcome. A pattern records the finite labelled-root structure up to isomorphism (original degree labels, parent removed stubs, old vs new pair designation; any other finite labels such as stub positions can be retained or omitted). It does not retain ambient vertex identities. One can optionally track which discoveries are shared across replicas via the common partial matching and shared root labels.

**Lemma.** For fixed H,r,g and \(u\in(0,1)\), the joint distribution of all these finite patterns converges to a deterministic distribution depending only on u and limiting degree fractions p. Within each group, the r patterns have the joint dependence induced by shared \(P_j\) and shared a,b. Across the g groups, the limiting pattern collections are independent and identically distributed. The lemma holds along every sequence \(j=j_N\) with \(j/m_N\to u\).

**Proof.** Here is a deferred-decision construction, giving an explicit finite sampling description of the limit and avoiding any assumption of independent neighborhoods conditional on a large partially revealed graph.

A uniform partial matching \(P_j\) can be generated by choosing exactly 2j stub labels uniformly as red, matching the red set uniformly, and leaving U white. This is exactly the law from the reveal order. Given this partial matching, each replica's white matching is independent uniform conditional on its group-specific pair a,b, while its red matching is common to all. Within each group the root a,b are sampled (distinct) from white stubs and shared across replicas. Each replica chooses independent b' uniformly white except a. Because the white fraction tends to \(1-u>0\), the probability any b'=b or any two of these finitely many root choices coincide unintentionally in stubs or vertices is O(1/L); across distinct groups a,b choices also have this negligible accidental collision probability. Shared a,b inside one group are intentional. Conditional on b'≠b, its partner c in the replica's white matching is uniform among remaining white labels other than a,b,b'. Expose this partner, thereby fixing two white pairs in that replica. Again unintended vertex collisions with all previously chosen roots (except intentional shared a,b) have probability O_D(1/L). Delete the two prescribed pairs in the replica's base graph. All other red and replica-specific white pairs remain uniform conditional on the exposed labels and statuses, with red matching exposed jointly when necessary.

The finite local exploration now exposes neighborhoods in each replica, following red edges from the same common matching and white edges from the designated replica-specific matching. Maintain the identities of discovered vertices and their original stub-degree labels, the color of every stub at each discovered vertex, all red pairs already exposed, and all white pairs exposed separately in each replica. Reusing an already exposed pair, especially red in another replica, gives exactly the same partner. Reusing a vertex through a previously exposed red connection is intentional and must not be regarded as independent new sampling. The total number of queries/discoveries required is bounded by a constant depending only on D,H,r,g, since the total number of roots and replicas is fixed and each exploration is finite radius in a degree-bounded graph. Mark the specifically deleted pairs absent within their own replica, so their labels are not queried as available edges in that replica.

We verify the transition laws for new queries. Conditional on all statuses learned so far, and all finite red/white matching revelations (including the root choices), the undiscovered stub statuses are a uniform color assignment subject to the remaining specified total red count. This follows from the original uniform red subset: every finite selection of white roots or red/white partners has conditional probability determined only by the counts of the respective color and remaining pairs in that matching, provided the displayed labels have the required colors. Those counts are fixed once the exploration history is specified, independent of the unseen color allocation; hence the likelihood is constant across unseen admissible allocations. Matching partners, when first queried, are uniform over remaining compatible labels in their own matching (and, for a fresh root selection, uniform over white labels except the specified exclusions); the red and white pairings retain their respective uniformity by standard uniform matching conditioning. A previously discovered vertex has at most D stubs, and only finitely many vertices have been discovered. For every new unknown partner or root label the number of such previously discovered candidate stubs is O(1), whereas the number of remaining same-color compatible labels is at least \(\min(u,1-u)L-o(L)\) minus O(1). Thus an unintended hit of a previously discovered vertex has probability O(1/L). This estimate is uniform for j/m in a compact interior interval, and simply tends to zero for every considered sequence j/m→u. We keep deliberate red or already matched edge reuse as exact prescribed transitions; only newly sampled fresh labels have the small collision probability.

Among stubs of entirely undiscovered vertices the numbers of degree-d stubs are \(d p_dN+o(N)-O(1)\), so by exchangeability of unseen colors and the fact that the queried partner has a specified color, its degree tends in law to the size-biased distribution
\[
 \nu(d)=d p_d/\ell,\quad d\ge1.
\]
The same is true of a fresh root stub. Its chosen stub color is fixed by the query. Conditional on this and finitely many earlier observations, the remaining d−1 stub colors at the new vertex are a finite hypergeometric sample from a population with red proportion tending to u. Thus they converge jointly to independent Bernoulli(u) colors. Their asymptotic law does not depend on their original degree except the fixed count d−1, nor on previous discovered data. When a root or partner already has a specified status by construction, its own chosen color is retained (white for all four original switching-root stubs); other stub colors follow the same conditional hypergeometric rule. Orientation or arbitrary order of a finite vertex's stubs can be retained, since degrees bounded and the uniform sampling treats all labels symmetrically. Every new random partner/root query therefore has this limiting transition rule, whereas previously exposed common red edges and previously matched white edges in that replica have deterministic reproduction. These observations prove convergence of the finite exploration process by induction over its bounded number of queries, ignoring the exceptional unintended collisions whose probability goes to zero.

For clarity, one may construct the limiting finite exploration directly using abstract fresh vertices: every fresh root/partner creates a new vertex with original degree drawn independently from \(\nu\), its queried stub color fixed and other stub colors independently red with probability u. Shared roots in a group are created once. Prescribed initial deleted white pairs are marked in their own replica (a,b shared in group, b',c replica-specific). Whenever a new red edge is traversed, create its fresh red partner as above, save it in the common red matching data, and reuse it exactly if another replica queries that same red edge. Whenever a new white edge in a replica is traversed, sample fresh white partner and save that pairing in that replica only. When a vertex has a different replica's white pairing already exposed, do not reuse it in the current replica, which has an independent pairing. The same underlying discovered vertex always retains its colors across replicas. Stop at the prescribed depth in each replica. This terminates after O_{D,H,r,g}(1) steps and defines all desired patterns. It includes the intended correlations between replicas in a group (e.g. their overlapping red neighborhoods of a,b), not independent product root laws conditional on P_j.

For different groups, roots are disjoint and local exploration does not meet earlier groups except on vanishing unintended-collision event. A common red edge could only connect groups if a newly sampled partner hits a vertex already discovered in the other group, covered by the collision estimate. Hence deterministic reuse of exposed edges never connects groups in the limit. All new fresh degree/color draws are independent in the limiting transition rule, since deleting/removing or learning finitely many labels does not change the limiting fractions. Thus different groups' limiting exploration processes are independent, with the same law. This proves the desired factorization. \(\square\)

Care is required that this lemma uses *finite* H throughout each N-limit, and does not approximate all remaining vertices by a tree; no bound on the size or independence of the actual shared partial components is assumed. Its proof is a finite-decision statement even if a giant component of \(P_j\) exists.

## 5. Deterministic predictable-variance limit

Fix H. Given \(P_j,a,b\), take two independent resampling/completion replicas, and call their local proxies \(f_H^{(1)}, f_H^{(2)}\). By (10),
\[
 D_{j,H}(P_j,a,b)^2
   =E[f_H^{(1)}f_H^{(2)}\mid P_j,a,b].
\]
After averaging the shared a,b, we get
\[
 h_{j,H}(P_j)=E[f_H^{(1)}f_H^{(2)}\mid P_j].                \tag{13}
\]
This identity is exact, including when either replica has a null switch. It is the reason replicas share the same next edge: they represent a square of the conditional expected increment, not a mean of squared raw switch differences.

For u∈(0,1), define \(q_H(u;p,\beta,B)\) to be the expectation of the product of the two local proxy functions (6) on the limiting finite patterns of one group of two replicas in §4, with H fixed. It is deterministic and bounded by C². The local proxy derivative at B depends only on its finite tree pattern and on fixed β,B, hence is a fixed bounded function of a finite possible pattern alphabet (D,H fixed; degrees and root order bounded; absolute ambient labels omitted). By §4 and (13), for every sequence j/m→u,
\[
 E h_{j,H}\to q_H(u).
\]
The second moment of h has a similar conditional-expectation representation: use two independent groups of two replicas conditional on \(P_j\), each with its own independently sampled a,b. Thus \(E h_{j,H}^2\) is the expected product of their four proxies. By group factorization in §4,
\[
 E h_{j,H}^2\to q_H(u)^2.
\]
Consequently \(h_{j,H}\to q_H(u)\) in L², for every such j sequence. In particular \(0\le q_H(u)\le C^2\). Its measurability follows either directly from the finite limiting sampling rules (finite sums/products of the Bernoulli(u) and degree probabilities) or as the pointwise limit of the deterministic step functions \(E h_{\lfloor um\rfloor,H}\) for u∈(0,1). Define arbitrary bounded values at endpoints 0,1, immaterial for integration.

Let
\[
 V_N=\frac1N\sum_{j=0}^{m-1}h_j(P_j),\qquad
 V_{N,H}=\frac1N\sum_{j=0}^{m-1}h_{j,H}(P_j),\qquad
 c_H=\frac\ell2\int_0^1q_H(u)\,du .
\]
For each interior u and \(j=\lfloor um\rfloor\), we just proved L¹ convergence to q_H(u). Since h and q are uniformly bounded, apply dominated convergence to the integral of \(E|h_{\lfloor um\rfloor,H}-q_H(u)|\) over 0<u<1 (this is for the step function on each interval [j/m,(j+1)/m)). As m/N→ℓ/2, this gives
\[
 E|V_{N,H}-c_H|\longrightarrow0 \quad(H\text{ fixed}).
 \tag{14}
\]
No uniformity as u approaches 0 or 1 is required; boundedness takes care of these intervals. From (12),
\[
 \limsup_N E|V_N-V_{N,H}|
 \le C\ell\,\eta_H.                                       \tag{15}
\]
Together (14),(15) show that the real constants c_H are Cauchy as H→∞: bound |c_H−c_{H'}| by the sum of the L¹ distances through V_N and take limsup, obtaining ≤Cℓ(η_H+η_{H'}). Let their limit be \(\sigma_G^2\). It is in \([0,\ell C^2/2]\) and by (14),(15),
\[
 V_N\to\sigma_G^2\quad\text{in }L^1.
 \tag{16}
\]
This establishes the implicit integral formula (2) and shows its dependence only on limit p and parameters, because every q_H was specified by those data. It also gives a genuine variance limit: martingale orthogonality yields
\[
 \operatorname{Var}_{Q_N}(F)=\sum_{j=0}^{m-1}E h_j(P_j),
 \qquad
 N^{-1}\operatorname{Var}_{Q_N}(F)= E V_N\to\sigma_G^2 .
\]
The sharp-order dichotomy of the preceding companion now implies σ_G²>0 precisely for β>0, B≠0 and ≥2 positive limiting degree types; otherwise its zero upper bound gives σ_G²=0. This proof of the limit itself does not use positivity, only switches and finite replica exploration.

## 6. Martingale CLT and graph-mean fluctuations

The array of martingale differences \(N^{-1/2}(Z_{j+1}-Z_j)=N^{-1/2}D_j\) has uniformly vanishing deterministic increment bound C/√N from (5),(9), hence satisfies the conditional Lindeberg condition for every fixed threshold. Its total predictable quadratic variation is exactly V_N, tending to the deterministic constant σ_G² in probability by (16). The ordinary martingale central limit theorem with deterministic limiting conditional variance thus yields
\[
 \frac{Z_m-Z_0}{\sqrt N}\Longrightarrow N(0,\sigma_G^2).
\]
Here \(Z_m=F(G)\), \(Z_0=E_{Q_N}F\), giving (1). In the zero-variance case this is also immediate from the already established variance limit, without invoking a nondegenerate CLT theorem. All martingale differences are square-integrable; F is bounded by N, and matching reveal is finite. One may use the standard Hall–Heyde martingale array CLT (deterministic limiting quadratic variation, conditional Lindeberg); convergence to deterministic variance makes no additional independence/stable convergence condition necessary for the one-dimensional distribution assertion.

This step avoids any unjustified approximation of the total magnetization by a sum of independent local magnetizations. Only *switch increments* were localized, and replicas represent squares of conditional means in the exact reveal-edge martingale.

## 7. Averaged quenched limit and actual susceptibility

The source configuration local weak limit for bounded deterministic degrees is the usual rooted Galton–Watson tree with root degree law p and subsequent size-biased degree law \(\nu\); local exploration for one and two uniform root vertices proves empirical neighborhood convergence in probability, and uniform sparsity/strongly finite mean are automatic. For completeness, the finite exploration proof is like §4 with one uncolored matching, root sampled uniformly among N vertices, remaining partners size-biased; two roots asymptotically independent by the finite collision estimate, yielding second-moment concentration of empirical local frequencies. Along any subsequence extract a further subsequence with almost sure convergence for all fixed rooted neighborhood patterns, so the source almost-sure locally tree-like hypotheses can be applied to that subsequence; equivalently use the theorem in probability. If degree-zero is allowed, isolated vertices are deterministic separate spin factors and the source's strictly positive-degree theorem may be applied to the nonisolated vertices (their fraction→1−p_0>0 because \(\ell>0\)); normalize variances by total N and add independent isolated spin contributions. This gives the same susceptibility limit as the rooted mixed p tree with isolated roots, with no need to assume source explicitly permits degree0. The remaining positive-degree sequence converges to renormalized positive p, bounded uniformly.

At every fixed B≠0 the source's random quenched CLT states that the conditional characteristic function of \(U_N=(S_N-M_G(B))/\sqrt N\) tends in probability (with respect to graph randomness) to \(e^{-\chi t^2/2}\). The two-root local argument and the cited source apply to our random multigraphs (loops and parallel edges have vanishing local root frequency by bounded degree). Let \(W_N=(M_G(B)-E M_G(B))/\sqrt N\). From (1), \(W_N\Rightarrow N(0,\sigma_G^2)\). For all real t,s, conditional expectation gives
\[
 E_{P_N} e^{itU_N+isW_N}
 =E_{Q_N}\left[e^{isW_N}\mu_{G,B}(e^{itU_N})\right].
\]
The conditional characteristic function is bounded by1, so its difference from the deterministic quenched limit tends to zero in L¹. Hence the last expectation converges to
\(e^{-\chi t^2/2}e^{-\sigma_G^2s^2/2}\)
using (1) for W. Lévy's theorem gives the independent joint Gaussian limit (3), and \(U_N+W_N=(S_N-E_{P_N}S_N)/\sqrt N\) gives the averaged distribution limit.

For the variance statement at B>0, the finite-graph GHS inequality gives concavity of M_G(B) in B≥0. Since M_G(0)=0, its derivative is bounded by \(M_G(B)/B\le N/B\); that derivative is the conditional variance of total spin. Therefore \(0\le N^{-1}\operatorname{Var}_{\mu_{G,B}}S_N\le1/B\) uniformly over all graphs, including isolated vertices. By source thermodynamic susceptibility convergence in probability (Theorem1.1) and bounded convergence, its graph expectation tends to χ. The total-variance identity of source Eq(1.25) and variance convergence in (1) prove the second statement of (4). At negative B use spin flip. This argument does not infer variance convergence solely from weak convergence.

## References and novelty scope

- Giardinà–Giberti–van der Hofstad–Prioriello arXiv:1412.5081, exact §1.6.3, conditional CLT Theorem1.3 and susceptibility Theorem1.1; CM(2) and CM(1,2) averaged CLTs prior, their variance formulas not claimed new. Configuration setup has positive degrees, which our broader zero-degree remark properly distinguishes.
- Dembo–Montanari arXiv:0804.4726, local tree ferromagnetic comparison and related source thermodynamics; classical Lee–Yang, GKS/FKG/GHS and the original paper's framework credited.
- Standard martingale CLT (Hall–Heyde, *Martingale Limit Theory and Its Application*, 1980, martingale array CLT with conditional Lindeberg and deterministic limiting variance). The exact coupling (9), finite replica representation (13), and local switch approximation from preceding proofs are the ingredients establishing its hypotheses here.
- Prior Barbour–Röllin, *Central limit theorems in the configuration model*, Ann. Appl. Probab.29 (2019), arXiv:1710.02644, prove CLTs for bounded local additive statistics. Magnetization is not assumed local additive here; our proof uses localized switch gradients and their squared conditional means instead. No novelty asserted for the general local-statistics theory.
- Prior conventional author/source/variance/conjecture searches yielded source, mixed CM(1,2) and related annealed regular results, different free-energy graph fluctuations, but no exact bounded deterministic positive-field averaged-quenched CLT and graph-variance limit; specialist priority remains provisional. Source ID repo already searched before predecessor. No external peer review, new physical measurement, or accepted first-solution claim.
- All parameters and degrees bounded/fixed as above. No unbounded-degree, random degree counts, annealed graph weighting, or zero-field critical/ordered result claimed.
