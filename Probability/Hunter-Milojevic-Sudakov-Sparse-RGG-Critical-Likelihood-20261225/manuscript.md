# Exact sparse critical-window likelihood and optimal detection for spherical random geometric graphs

Internally audited mathematical result, December 25, 2026. Two independent skeptical mathematical reviews passed the exact v1 proof, with the overlap-case prose clarification below. Priority remains provisional; no human expert acceptance or formal verification claimed. The new target is the nontrivial critical window at vanishing edge density, not the previously proved zero-one detection threshold or the previously proved constant-density critical window. The proof uses the actual published-preprint one-step inequality of Hunter–Milojević–Sudakov (HMS), retaining its negative quadratic triangle term, together with a uniform-integrability argument. No extension to all polynomial mean degrees is asserted.

## 1. Model and result

Let \(\mathbb Q_n=G(n,p)\) be the Erdős–Rényi graph on labeled vertices \([n]\). Let \(\mathbb P_n=G(n,d,p)\) be the spherical geometric graph obtained from iid uniform \(x_i\in S^{d-1}\) by connecting \(i,j\) when \(\langle x_i,x_j\rangle\ge c_{p,d}/\sqrt d\), with \(c_{p,d}\) chosen for exact marginal edge probability \(p\). These are the models in HMS arXiv:2607.22480v1, https://arxiv.org/html/2607.22480v1, §§1–2. Write \(\Phi,\phi\) for the standard normal cdf and density, \(z_p=\Phi^{-1}(1-p)\), \(a=\phi(z_p)\), and \(b=a/[p(1-p)]\). For adjacency entries \(A_{ij}\), define the signed triangle statistic
\[
 T_n=\sum_{i<j<k}(A_{ij}-p)(A_{jk}-p)(A_{ik}-p),\qquad
 Z_n=\frac{T_n}{\sqrt{\binom n3[p(1-p)]^3}}.
\]
The likelihood ratio \(L_n=d\mathbb P_n/d\mathbb Q_n\) exists because \(0<p<1\).

**Theorem.** There is an absolute \(A_0\) such that, for sequences
\[
 p=p_n\to0,\qquad p\ge n^{-1/5}(\log n)^{A_0},\qquad
 \frac d{n^3p^3(\log(1/p))^3}\longrightarrow c\in(0,\infty),
 \tag{1}
\]
set \(\sigma_n=b^3\sqrt{\binom n3[p(1-p)]^3/d}\) and \(\sigma=2/\sqrt{3c}\). Then \(\sigma_n\to\sigma\), and
\[
 \log L_n=\sigma_n Z_n-\sigma_n^2/2+o_{\mathbb Q_n}(1)
         =\sigma_n Z_n-\sigma_n^2/2+o_{\mathbb P_n}(1).
 \tag{2}
\]
The equality is an asymptotic probabilistic assertion with separately vanishing errors under each law. In particular
\[
 \begin{array}{c|cc}
 &\mathbb Q_n&\mathbb P_n\\ \hline
 Z_n &N(0,1)&N(\sigma,1)\\
 \log L_n&N(-\sigma^2/2,\sigma^2)&N(\sigma^2/2,\sigma^2)
 \end{array}
 \tag{3}
\]
lists the corresponding limiting distributions. The total variation and optimal sum of type-I and type-II errors are
\[
 {\rm TV}(\mathbb P_n,\mathbb Q_n)\to2\Phi(1/\sqrt{3c})-1,\qquad
 \inf_{\psi}\{\mathbb Q_n(\psi=1)+\mathbb P_n(\psi=0)\}
 \to2\Phi(-1/\sqrt{3c}).
 \tag{4}
\]
The explicit signed triangle test \(\psi=1_{\{Z_n>\sigma_n/2\}}\) attains the asymptotic optimum. The laws are mutually contiguous.

For comparison, in the constant-edge-density setting Mao–Wee (arXiv:2610.15272v1 Theorems 2.2–2.3) already prove the log-likelihood and optimal signed-triangle testing error in the dense critical window \(d/n^3\to\lambda\in(0,\infty)\). We do not claim that antecedent. Du–Mao–Sun–Wu–Xu (arXiv:2610.08517v1) already resolve the sharp threshold for indistinguishability throughout the polynomially growing sparse mean-degree regime: their divergence vanishes above the critical scale. The present theorem instead gives the exact finite nontrivial error within the critical scale for the narrower regime (1).

## 2. The retained deterministic compensation from HMS

We explicitly depend on HMS Lemmas 2.11, 2.13, 4.1–4.4 and their proof of Proposition 3.1. Their graph regularity event \(\mathcal E\) (Definition 2.10, conditions i–iv, fixed sufficiently large \(K^{\mathcal E}\)) controls degrees/codegrees, interval signed row products, adjacency operator norm and absolute rooted signed triangles. Their latent-coordinate event \(\mathcal F\) (Definition 2.12) controls the Bartlett truncation and projection events. Both have probability \(1-o(1)\) under the spherical model by Lemmas 2.11, 2.13 provided \(p\ge n^{-1/3}\operatorname{polylog}(n)\), \(d\ge Cn^2 p\operatorname{polylog}(n)\) and \(n\le d/2\). Under (1) all these hold even for an arbitrarily small fixed positive \(c\), since \(d/(n^2p)\asymp np^2(\log(1/p))^3\) dominates every fixed logarithmic power. We fix the absolute regularity constant furnished by Lemma 2.11, independent of the critical ratio.

Write \(\lambda_{ij}=b(A_{ij}-p)\) as in HMS. Let \(N_4\), \(N_\diamond\) denote signed counts of all unlabeled four-cycles and diamonds (the graph on four vertices with five edges), respectively, with each signed factor \(A_e-p\). Put
\[
 V_n=\sum_{i<j<k}\lambda_{ij}^2\lambda_{jk}^2\lambda_{ik}^2,\quad
 B_n=\kappa_4 N_4/d+\kappa_\diamond N_\diamond/d.
\]
Here \(\kappa_4,\kappa_\diamond\) are exactly the constants in HMS Proposition 3.1; in terms of \(a,b\),
\[
 \kappa_4=b^4-2a^6/[p^5(1-p)^5],\qquad
 \kappa_\diamond=b^5(z_p-b(1-2p)).
\]
Mills ratio implies both are \(O((\log(1/p))^3)\), a deliberately coarse bound sufficient here. Let \(\mathbb P_n'\) be the subprobability law of the spherical graph on the intersection of \(\mathcal E\) and the latent event \(\mathcal F\); its density ratio \(L'_n=\mathbb P'_n/\mathbb Q_n\) has mean \(\mathbb P_n'(\Omega)=1-o(1)\), and \(0\le L'_n\le L_n\).

The key consequence of the exact one-step estimate in HMS is the strengthened upper envelope
\[
 L'_n(H)\le
 \exp\{ b^3 T_n(H)/\sqrt d-V_n(H)/(2d)+B_n(H)+\delta_n\},
 \qquad |\delta_n|\le\widetilde O(nR_{n,d,p}),
 \tag{5}
\]
where one may take \(\delta_n\ge0\) deterministic, uniformly in \(H\), and the error function is
\[
 R_{n,d,p}=\frac{n^{3/2}p^{1/2}}d
 +\frac{n^3p^2+n^{5/2}}{d^{3/2}}+\frac{n^4p^2}{d^2}.
\]
Here is the exact modification of their proof. HMS Lemma 4.4 (display starting at line 773 of HTML v1) bounds the one-step exponential expectation by the exponential of the signed triangle increment at vertex \(s\), the *negative* term
\[
 -\frac1{2d}\sum_{s<i<j\le n}\lambda_{si}^2\lambda_{sj}^2\lambda_{ij}^2,
 \tag{6}
\]
the four-cycle/diamond contributions, and \(\widetilde O(R_{n,d,p})\). The authors explicitly discard (6) in the discussion after Lemma 4.4 because their purpose is indistinguishability above the threshold. The combinatorial reorganizations of the other three terms following that lemma are identically unchanged if (6) is retained.

In the backward induction of HMS Lemma 4.1, insert the deterministic factor \(\exp[-V(H_s)/(2d)]\) in the right side, where \(H_s\) is the induced graph on vertices \(s+1,\dots,n\), and \(V(H_s)\) is the squared-triangle sum restricted to its triples, using the same \(p,d\). At \(s=n-1\) this factor is one, and the original induction base is unchanged. At each step it factors out of the conditional expectation since \(H_s\) is prescribed. Apply the original one-step estimate 4.4 without dropping (6). Its sum is exactly \(V(H_{s-1})-V(H_s)\), so the induction verifies the proposed extra factor at the preceding step. No hypothesis on latent coordinates, conditional distributions, or graph regularity has changed; no new lower bound on the step estimate is needed. At \(s=0\) this yields (5) on \(\mathcal E\), and outside \(\mathcal E\) the subprobability ratio is zero, so (5) holds everywhere. This argument uses precisely the source's induction; the negative term itself is prior HMS, not a newly derived local correction.

Under (1), for \(A_0\) sufficiently large compared to the fixed logarithmic powers implicit in HMS,
\[
 \widetilde O(nR_{n,d,p})
 =\widetilde O((\sqrt n p^{5/2})^{-1}+(n p^{9/2})^{-1}
                    +(n p^4)^{-1})=o(1).
 \tag{7}
\]
The suppressed logarithmic denominator factors from \(d\) can only improve this bound. This is also HMS §3.1's own displayed error comparison, valid here because its implied constants may depend on the fixed critical ratio \(c\). All dimension assumptions needed by Lemma 4.4 and the induction hold. The factor (6) is not negligible at the critical scale, and is what will normalize the limiting likelihood envelope to mean one.

## 3. Null signed triangle and squared-triangle limits

Under \(\mathbb Q_n\), write \(Y_{ij}=(A_{ij}-p)/\sqrt{p(1-p)}\). These variables are independent, centered, variance one. For each fixed integer \(r\ge2\), \(\mathbb E|Y_{ij}|^r\le C_r p^{1-r/2}\) for \(p\le1/3\). Thus \(Z_n\) is the sum of \(Y_{ij}Y_{jk}Y_{ik}\) over unordered triples, with normalization \(\binom n3^{-1/2}\).

For completeness, its moments give \(Z_n\Rightarrow N(0,1)\) whenever \(np\to\infty\). In the \(r\)-th moment expansion, use the simple support graph formed by the union of the \(r\) triangles, with \(v\) vertices, \(e\) distinct edges. Nonzero expectation requires each edge multiplicity at least two, so \(e\le3r/2\). Every vertex lies in a triangle, hence minimum degree at least two in the support graph, so \(v\le e\). For each fixed isomorphism/ordering pattern, there are \(O_r(n^v)\) tuples, and the normalized absolute contribution is bounded by
\[
 C_r n^{v-3r/2}p^{e-3r/2}=
 C_r n^{v-e}(np)^{e-3r/2}.
\]
There are finitely many patterns for fixed \(r\). All contributions vanish unless \(v=e=3r/2\). In that equality case every edge occurs exactly twice, every component has degree exactly two and is a cycle; every component contains a full triangle, so every component is a 3-cycle. Thus \(r\) is even and the tuples consist of \(r/2\) pairwise vertex-disjoint triangles each repeated twice. Their product expectation is exactly one. The number of such ordered tuples divided by \(\binom n3^{r/2}\) tends to the number \((r-1)!!\) of pair partitions, since finitely many independently chosen triangles are disjoint with probability tending to one. For odd \(r\) the limit is zero. These are standard normal moments, determining its law. This proves the claimed CLT without a dense-graph CLT assumption.

Also under \(\mathbb Q_n\), \(\mathbb EV_n=\binom n3 b^6[p(1-p)]^3=d\sigma_n^2\). The variance of \(V_n\) is at most
\[
 C b^{12}(n^3 p^3+n^4 p^5).
\]
Indeed two triangles' squared products are independent if they share no edge, identical-triangle second moments are at most \(Cb^{12}p^3\), shared-one-edge product moments at most \(Cb^{12}p^5\), and centered covariance is bounded in absolute value by twice the product moment bound (or compute it by independence of all other edges). Thus relative variance is \(O((np)^{-3}+(n^2p)^{-1})=o(1)\). As \(a/p\sim z_p\sim\sqrt{2\log(1/p)}\), the critical scale (1) gives
\[
 \sigma_n^2=\frac{\binom n3 a^6}{d p^3(1-p)^3}\longrightarrow
 \frac{8}{6c}=\frac4{3c}.
 \tag{8}
\]
Consequently \(V_n/d-\sigma_n^2\to0\) in null probability.

The signed counts \(N_4,N_\diamond\) under \(\mathbb Q_n\) are centered and orthogonal across distinct edge sets, because a product having an edge to the first power has zero expectation. Hence their variances are \(O(n^4 p^4)\) and \(O(n^4 p^5)\), respectively (each unlabeled copy once). With the bounds on \(\kappa_4,\kappa_\diamond\), their contributions to \(B_n\) have rms at most
\[
 O\left(\frac{n^2p^2(\log(1/p))^3}{d}\right)=O(1/(np)),\quad
 O\left(\frac{n^2p^{5/2}(\log(1/p))^3}{d}\right)=O(1/(n\sqrt p)).
 \tag{9}
\]
Thus \(B_n=o_{\mathbb Q_n}(1)\). The positive envelope on the right side of (5), defined for *all* graphs (whether or not \(\mathcal E\) holds), is
\[
 U_n=\exp\{\sigma_n Z_n-V_n/(2d)+B_n+\delta_n\}.
\]
By (7)–(9) and the CLT it follows that \(U_n\Rightarrow U=\exp(\sigma Z-\sigma^2/2)\) under \(\mathbb Q_n\), with \(Z\sim N(0,1)\) and \(\mathbb EU=1\).

Crucially this distributional result alone does not control the mean of \(U_n\); its extremely rare high values need not have bounded expectations. We do not assert uniform integrability of \(U_n\) or interchange its exponential moments. Instead we will prove uniform integrability of the genuine subprobability ratios by alternative-model tightness.

## 4. Alternative-model tightness in the fixed critical window

We make explicit why the estimates needed from HMS Appendix A.3 remain valid for every fixed \(c>0\), rather than only the large-ratio regime in the statement of their Lemma 3.3.

First, the triangle moment estimates cited in HMS A.3 hold whenever \(d\gg(\log(1/p))^4\). In particular their Theorem A.3, explicitly from Bok–Li–Yu Proposition 6.1, gives triangle expectation \(p^3\Theta((\log(1/p))^{3/2}/\sqrt d)\) for the signed product on a triple. Pairwise independence of distinct edges follows by conditioning on the one common latent vector if incident. Consequently if \(\Pr(\text{triangle})=p^3(1+\Delta)\), then \(\Delta=\Theta((\log(1/p))^{3/2}/\sqrt d)\). HMS A.3 lines 1459–1464 cite the signed-triangle variance bound (their references [23] and [6], the latter equations (B.3)–(B.6)):
\[
 {\rm Var}_{\mathbb P_n}T_n
 \le O(n^3p^3(1+\Delta)+p^5\Delta^2 n^4+p^6\Delta n^4).
\]
We use this previously established bound, not its proof. By (1), \(\Delta=O((np)^{-3/2})\) with constant depending on \(c\). Thus \(\mathbb E_{\mathbb P_n}T_n=O(n^{3/2}p^{3/2})\) and variance \(O(n^3p^3+np^2+n^{5/2}p^{9/2})=O(n^3p^3)\). It follows that \(Z_n=O_{\mathbb P_n}(1)\). Only tightness, not the alternative CLT or exact mean, has been used.

For four-cycle and diamond signed counts, HMS's proof explicitly needs only
\[
 \eta=(\log d)^{3/2}/\sqrt d=O((np)^{-1})
 \tag{10}
\]
and the fixed finite connected-subgraph estimate HMS Theorem A.4 (credited to Bangachev–Bresler Theorem 1.1 with Proposition 1.2): for a constant-size connected simple graph \(F\),
\[
 \left|\mathbb E_{\mathbb P_n}\prod_{e\in E(F)}(A_e-p)\right|
 \le C_F p^{|E(F)|}\eta^{\lceil(|V(F)|-1)/2\rceil},
 \tag{11}
\]
provided \(p\ge n^{-1+\gamma}\), \(p\le1/2\), \(d\ge n^\gamma\) for some fixed \(\gamma>0\). These hypotheses hold in (1). Also \(\log d=O(\log n)\); the bound (10) follows since
\[
 (np)\eta=O\left(\frac{(\log n)^{3/2}}
              {\sqrt{np}(\log(1/p))^{3/2}}\right)=o(1),
\]
using \(np\ge n^{4/5}\), even for slowly vanishing \(p\). The fixed value \(c\) affects constants only.

Here are the details of the HMS overlap computation, to clarify no unproved critical-ratio assertion is imported. If two copies of an \(m\)-edge graph share \(r\) edges, let \(D\) be their symmetric difference edge set. Linearize every repeated edge using \((A_e-p)^2=p(1-p)+(1-2p)(A_e-p)\). Each resulting signed product is over \(D\cup S\) for some subset \(S\) of repeated edges, with prefactor bounded by \(p^{r-|S|}\). Factor over vertex-disjoint components and apply (11). The resulting total absolute moment is bounded by \(C p^{2m-r}\eta^{\rho(D)}\), where \(\rho(D)=\sum_C\lceil(|V(C)|-1)/2\rceil\), summing over its nonempty connected components. This exponent is monotone when edges are added, because merging components cannot decrease the sum; adjoining isolated vertices contributes zero. Thus one can take \(S=\emptyset\) for the smallest exponent. For each ordered pair type, the available bounds on union vertex count \(v\) and lower \(\rho(D)\) are:

| Graph | Shared edges r | Additional split | v upper | rho lower |
|---|---:|---|---:|---:|
| C4 |4|identical|4|0|
| C4 |2| |5|2|
| C4 |1| |6|2|
| C4 |0|vertex disjoint|8|4|
| C4 |0|meeting|7|3|
| diamond |5|identical|4|0|
| diamond |4| |4|0|
| diamond |3| |5|2|
| diamond |2| |5|1|
| diamond |1| |6|2|
| diamond |0|vertex disjoint|8|4|
| diamond |0|meeting|7|3|

For C4, sharing three edges forces equality; two shared edges leave a four-cycle difference, one shared edge leaves connected union of the two residual paths on at least five vertices. Edge-disjoint meeting cycles have at least six vertices (sharing three would force a shared edge). For diamonds, if three edges shared, the common vertices must be exactly a triangle (four common vertices with only three common edges would require seven distinct possible edges on four vertices); the symmetric difference consists of the two residual paths of length two through the distinct fourth vertices: it is either a four-cycle (the two common-side endpoints agree) or a path of length four on five vertices (one common-side endpoint agrees). Both give the same lower bound \(\rho\ge2\) used in the table. Sharing two implies at least three common vertices; one leaves connected residual graph (the diamond has no bridges). Edge-disjoint diamonds cannot fit on five vertices because if they shared three vertices, at least one of the three edges on those vertices would be shared (each diamond has at least two edges among any three vertices). Therefore edge-disjoint meeting diamonds have at least six vertices. These bounds justify the table, including deliberately weak rho for some cases. They are the same overlap cases as the prior HMS Appendix A.3, not a claim to new moment estimates.

Multiplying each row by \(O(n^v)\) possible ordered copies and the factor \(p^{2m-r}\eta^{\rho(D)}\), then using (10) and \(p\le1/3\), gives
\[
 \mathbb E_{\mathbb P_n}N_4^2=O(n^4p^4),\qquad
 \mathbb E_{\mathbb P_n}N_\diamond^2=O(n^4p^5).
 \tag{12}
\]
For instance C4 row \(r=1\) is \(O(n^6p^7\eta^2)\le O(n^4p^5)\), disjoint row \(r=0\) is \(O(n^8p^8\eta^4)=O(n^4p^4)\); diamond row \(r=2\) is \(O(n^5p^8\eta)=O(n^4p^7)\), and disjoint row is \(O(n^8p^{10}\eta^4)=O(n^4p^6)\). All other rows are no larger. In particular (9) applies under the alternative too, and \(B_n=o_{\mathbb P_n}(1)\). This completes exactly the needed alternative tightness without any requirement that the critical ratio \(c\) be large.

## 5. A likelihood-envelope argument forces the limiting equality

We now have \(0\le L'_n\le U_n\) everywhere, \(\mathbb E_{\mathbb Q_n}L'_n\to1\), and \(U_n\Rightarrow U\) with \(\mathbb EU=1\). To show convergence of the true density ratio, dropping the nonpositive term \(-V_n/(2d)\) from (5) gives
\[
 L'_n\le \exp\{\sigma_n Z_n+B_n+\delta_n\}.
\]
Under \(\mathbb P_n\), \(Z_n\) is tight, \(B_n,\delta_n\to0\) in probability, and \(\sigma_n\) bounded. For any \(K>0\),
\[
 \mathbb E_{\mathbb Q_n}[L'_n\,1_{\{L'_n>e^K\}}]
 =\mathbb P'_n(L'_n>e^K)
 \le\mathbb P_n(\sigma_n Z_n+B_n+\delta_n>K).
\]
The upper limit of the right side tends to zero as \(K\to\infty\). Thus the \(L'_n\) are uniformly integrable along the sequence (finitely many initial indices have finite support anyway). Also \(\mathbb E_{\mathbb Q_n}|L_n-L'_n|=1-\mathbb P'_n(\Omega)\to0\); the same uniform integrability holds for \(L_n\).

Now take any subsequence of the joint law of \((L'_n,U_n)\) under \(\mathbb Q_n\). Both marginals tight, so take a further subsequence converging jointly to \((L',U')\). Since \(0\le L'_n\le U_n\), the closed-constraint limit has \(0\le L'\le U'\) a.s. Uniform integrability of \(L'_n\) implies \(\mathbb EL'=1\). The marginal \(U'\) has law \(U\) with mean one. Therefore \(L'=U'\) almost surely. This gives \(L'_n-U_n\to0\) in null probability along the full sequence. The same holds for \(L_n\) by its \(L^1\) closeness. Since \(U_n\Rightarrow U>0\) a.s. and is bounded away from zero in probability in the tightness sense, continuity of log after restricting to compact positive intervals yields
\[
 \log L_n-\log U_n=o_{\mathbb Q_n}(1).
\]
Explicitly, the probability of \(U_n<\epsilon\) or \(U_n>M\) can be made arbitrarily small by choosing \(\epsilon,M\), and on that interval the small ratio difference makes log difference small. Any zero value of \(L_n\) likewise has null probability tending to zero. Combining with the null conclusions in §3 and (7) gives the first expansion (2).

The same convergence in probability holds under \(\mathbb P_n\) because uniform integrability of \(L_n\) implies \(\mathbb P_n\) is contiguous with respect to \(\mathbb Q_n\): for any events of vanishing null probability, split the density integral at a large fixed likelihood cutoff and use its uniformly small tail. Conversely since the null likelihood ratio limit is a.s. positive, if \(\mathbb P_n(E_n)\to0\), then
\[
 \mathbb Q_n(E_n)\le \mathbb Q_n(L_n\le\epsilon)+\epsilon^{-1}\mathbb P_n(E_n);
\]
taking upper limits and \(\epsilon\downarrow0\) gives mutual contiguity. This proves the alternative error in (2).

Under the null, \((Z_n,L_n)\Rightarrow(Z,e^{\sigma Z-\sigma^2/2})\). For every bounded continuous \(g\), uniform integrability gives
\[
 \mathbb E_{\mathbb P_n}g(Z_n)=\mathbb E_{\mathbb Q_n}[L_n g(Z_n)]
 \longrightarrow \mathbb E[e^{\sigma Z-\sigma^2/2}g(Z)].
\]
The latter law is \(N(\sigma,1)\) by completing the square. Thus (3) follows under the two models. Finally \({\rm TV}=\frac12\mathbb E_{\mathbb Q_n}|L_n-1|\) converges by the same uniform integrability to \(\frac12\mathbb E|e^{\sigma Z-\sigma^2/2}-1|\). Splitting at \(Z=\sigma/2\) gives \(2\Phi(\sigma/2)-1\), yielding (4). The Neyman–Pearson identity for simple hypotheses gives the optimal sum of errors. The explicit triangle test has limiting individual error probabilities \(\Phi(-\sigma/2)\) by the two CLTs; hence it achieves that optimal sum. No Gumbel, finite-sample exact likelihood, or further sparse-window claim.

## 6. Prior and scope

* Z. Hunter, A. Milojević, B. Sudakov, *Distinguishability threshold for random geometric graphs*, arXiv:2607.22480v1, https://arxiv.org/html/2607.22480v1 . Exact dependent results: Definitions 2.10, 2.12; Lemmas 2.11, 2.13, 4.1, 4.2, 4.4; Proposition 3.1 coefficients/error; Appendix A.3 triangle and signed fixed-pattern moments. Their Lemma 4.4 already proves the negative triangle-square term and their following paragraph explicitly drops it. The new argument retains it across the induction and uses its asymptotic likelihood calibration; the prior estimates themselves are not claimed new. We have not proved a two-sided pointwise estimate uniformly over every admissible graph, a stronger question discussed after their Proposition 3.1.
* C. Mao and T. L. H. Wee, *Optimal detection of geometry in random graphs and kernel matrices at critical thresholds*, arXiv:2610.15272v1, https://arxiv.org/html/2610.15272v1, Theorems 2.2–2.3 explicitly assume constant \(p\). Their exact dense profile and signed triangle optimality are prior; the novelty here, if historical priority is confirmed, is the vanishing-density fixed critical profile under (1).
* H. Du, C. Mao, N. Sun, Y. Wu, J. Xu, *Resolution of the Detection Threshold Conjecture for Random Geometric Graphs in the \(d>n\) Regime*, arXiv:2607.02013, and *Sharp detection thresholds for random geometric graphs with polynomial average degrees*, arXiv:2610.08517v1, https://arxiv.org/abs/2610.08517 . The latter establishes KL divergence goes to zero for all fixed polynomial lower bounds on mean degree when \(d\gg(np\log(1/p))^3\); we neither claim this threshold first nor cover their full density regime.
* Bubeck–Ding–Eldan–Rácz, *Testing for high-dimensional geometry in random graphs*, Random Struct. Algorithms 49 (2016) 503–532, arXiv:1411.5713, original signed triangle test; Liu–Mohanty–Schramm–Yang, *Testing thresholds for high-dimensional sparse random geometric graphs* (STOC 2022), refined sparse detection scale and variance; Bok–Li–Yu and Bangachev–Bresler explicitly credited via the exact HMS Appendix A.3 references [6] and [4] for prior graph moment estimates. The method of moments, tightness, uniform integrability, contiguity and Neyman–Pearson are standard tools, not claimed novel.
* Direct WRS catalog screening by a separate agent, 12,447 works, December 25: exact HMS and Mao–Wee identifiers 2607.22480 and 2610.15272 and queries “sparse random geometric graph critical likelihood signed triangle,” “spherical random geometric graph critical window total variation profile,” and “Hunter Milojevic Sudakov critical signed triangle likelihood” all returned zero matching works. Conventional searches and latest exact source pages found the dense and zero-one threshold priors described above, not the present sparse fixed-ratio profile. This is provisional only, not a guarantee of historical novelty.

## 8. Independent mathematical review

The exact v1 mathematical manuscript was 23,532 UTF-8 bytes, SHA256 56df70e4dd31f19b02d86c3e73d422260571e3c994c32e061e23e0e9be67cecf. Two separate skeptical internal reviews passed:

- Predual2 independent cold audit, 9,601 bytes, SHA256 477e428e072e2f6890dbecc7ec8c60df60577c9047828e2d6d0c5c95c74d4293.
- Taranenko2 independent cold audit, 8,037 bytes, SHA256 7a3b7ab24fa4f548c96094a0420966f50021c0b199683b5db5686f29ec63adb3.

Both auditors identified the same prose-only clarification in the diamond overlap with three shared edges: the symmetric difference is either C4 or P5. Both have the same lower bound on rho as already used in the exact table, so no bound, theorem or proof estimate changes. The corrected v2 retains the mathematical argument. No Lean formalization, external referee acceptance, or guarantee of historical priority is claimed.
