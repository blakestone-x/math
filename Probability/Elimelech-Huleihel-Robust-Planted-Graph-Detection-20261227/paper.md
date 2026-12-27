# Robust detection of planted subgraphs: closing the sublogarithmic gap under polynomial separation, and the near-linear biclique transition

27 December 2026. Candidate mathematical source answer, requiring independent audits and external priority review. The source's existing Theorem 1(1) is **not refuted**. Its notation for polynomial separation is crucial. This manuscript proves its remaining sublogarithmic gap in the inherited polynomially separated setting and determines a different sharp transition when only ordinary sublinear size is imposed.

## 1. Exact source and scope

Dor Elimelech and Wasim Huleihel, *Robust Detection of Planted Subgraphs in Semi-Random Models*, IEEE Transactions on Information Theory 72(9) (2026), 6976–6992, DOI 10.1109/TIT.2026.3705301. Exact accessible primary version arXiv:2508.02158v2 (17 June 2026), 38 pages, https://arxiv.org/pdf/2508.02158v2. Author publication lists https://www.wasimh.sites.tau.ac.il/publications and https://sites.google.com/view/dorelimelech/home/publications confirm journal publication. The journal PDF is not directly accessible through current tools; cite the exact v2 numbering, not unverified journal equation numbers.

The source's p4 Notation explicitly defines a_n≪b_n to mean polynomially smaller in n, i.e. limsup log_n a_n < liminf log_n b_n. In particular k≪n means k≤n^{1−δ} for some fixed δ>0 eventually, **not merely** k=o(n). Section 3.1 Theorem 1(1), p7 Eq(8), proves robust strong detection is impossible if μ(Γ)=o(log |v(Γ)|/loglog |v(Γ)|) and |v(Γ)|≪n. Its proof p19 Eq(53), using Proposition 2 Eq(51), is consistent with this definition. There is no flaw or counterexample asserted to that theorem.

The displayed summary in §3.1 p11 item 3 identifies the gap
$$
\Omega\!\left(\frac{\log |v(\Gamma)|}{\log\log |v(\Gamma)|}\right)
\le \mu(\Gamma)\le o(\log |v(\Gamma)|)
$$
and conjectures statistical impossibility in it. Remark 2, p21 Eqs(70)–(72), further discusses the gap. The summary does not repeat all size assumptions; we resolve it **in the polynomially separated setting of Theorem 1(1)**. If intended without any size separation, the assertion is instead false, as the exact near-linear examples below demonstrate. We do not attribute that broader interpretation to the authors. Our result strengthens the source impossibility from a positive risk lower bound to risk converging to 1.

## 2. Model, risk, and main statements

Fix constants 0<q<p<1 independent of n. Let Γ_n be a deterministic simple graph on k_n≤n vertices with no isolated vertices. Write maximum subgraph density μ(Γ)=max_{H nonempty subgraph} |e(H)|/|v(H)|, source Definition 1. Under H0 the pre-adversarial graph is G(n,q), and an adversary may delete arbitrary edges. Under H1 the labeled planted copy of Γ is uniform over its copies in K_n, independently protected edges are Bernoulli(p), all other edges Bernoulli(q), and the adversary may delete arbitrary edges only outside the planted edge set. The adversary may be randomized and unbounded; these are the exact source §2 Eqs(1)–(3). Risk R(ψ) is worst-case sum of type-I and type-II errors, independently optimizing the two adversaries; R* is its infimum over binary tests, Eqs(4)–(6). Constant tests give R*≤1.

**Theorem A (full intended gap).** If for some δ>0, k_n≤n^{1−δ} eventually, and μ(Γ_n)=o(log n), then R*→1. In particular this holds throughout the source's sublogarithmic density regime μ(Γ_n)=o(log k_n) with source k_n≪n, including the entire item 3 gap. No bound on the maximum degree of Γ_n is needed. The proof in fact establishes an explicit common-neighbor feasibility condition beyond polynomial separation.

**Theorem B (unbalanced biclique transition).** Let Γ_n=K_{d_n,b_n}, with d_n≥1, b_n≥1, d_n+b_n≤n and d_n=o(log n). Put N_n=n−d_n and
$$
\Theta_n=\frac{b_n p^{d_n}}{N_n q^{d_n}}.
$$
Then
* if liminf Θ_n>1, robust strong detection is possible and R*→0;
* if limsup Θ_n<1, robust detection is asymptotically powerless and R*→1.

Thus there is a sharp multiplicative boundary at b_n/(n−d_n)=(q/p)^{d_n} in this family. We make no critical-window claim when Θ_n→1. This holds without the polynomial separation assumption. The upper test enumerates all d_n-subsets and is not claimed polynomial time when d_n diverges.

Consequently there are graphs with even strongly sublogarithmic density and k_n=o(n), but not k_n≪n in the source's notation, for which robust detection succeeds. The source's polynomial-separation assumption cannot simply be relaxed to ordinary sublinearity.

## 3. Full sublogarithmic gap: common-neighbor universality

The degeneracy D of a finite graph is the maximum of the minimum degree of its nonempty induced subgraphs. Every induced subgraph has average degree at most 2μ, so D≤floor(2μ). Iteratively delete a minimum-degree vertex, then reverse the removal order: each vertex has at most D earlier neighbors in the resulting order. This is the elementary degeneracy ordering.

For a host G(n,q), and any fixed set S of s vertices, s≤D, let C(S) denote the number of vertices outside S adjacent to every vertex in S. Distinct candidate vertices inspect disjoint unordered edges to S, hence
$$
 C(S)\sim\operatorname{Bin}(n-s,q^s).
$$
The empty S has C(S)=n. Put M=(n-D)q^D. For s≤D, the mean is at least M, since both factors are nonincreasing in s. The binomial lower-tail Chernoff bound gives
$$
 {\mathbb P}\{C(S)<M/2\}\le \exp(-M/8).
$$
There are at most (D+1)n^D sets of size at most D. Hence with probability at least
$$
 1-(D+1)n^D e^{-M/8},                                    \tag{1}
$$
every such S has at least M/2 common neighbors. This uniform event implies deterministically that **every** graph with at most floor(M/2) vertices and degeneracy at most D is a non-induced subgraph of the host. To see this, follow its degeneracy order. At each step take S to be the already assigned images of its earlier neighbors, size≤D. There are at least M/2 possible host vertices (outside S), and strictly fewer than the total requested graph size already used, so at least one candidate is unused. Choose it. Additional edges are harmless because embeddings are non-induced. This proves the universality assertion even for unbounded maximum degree and any shape, without probabilistic conditioning on earlier choices.

Under Theorem A, D=o(log n), so
$$
 \log M=\log n+ D\log q+o(1)=(1-o(1))\log n.
$$
Thus M=n^{1-o(1)}≫D log n+log(D+1), and M/2≫k_n by the fixed polynomial slack. Equation (1) tends to one and Γ_n is contained with probability tending to one. The proof actually applies whenever k_n≤M/2 and M/[(D+1)log n]→∞; more generally a fixed positive relative slack k_n≤(1−ε)M suffices by replacing M/2 and the Chernoff constant.

The source's Proposition 1, p18 Eq(50), proves exactly for these adversarial constraints
$$
 R^*\ge {\mathbb P}\{G(n,q)\text{ contains }\Gamma_n\}.       \tag{2}
$$
For completeness its argument is simple: conditional on containment, choose uniformly a copy in the null graph. Invariance of the null law and of the containment event under all label permutations implies that this chosen copy is marginally uniform over all labeled copies of Γ in the complete graph (the permutation action on copies is transitive). Delete everything else and thin its edges independently with probability p. This is an admissible H0 random adversary. Under H1 delete all non-planted edges, an admissible H1 adversary. Conditional on null containment the two resulting laws are identical. On noncontainment choose any permissible null output. Total variation between these two adversarial laws is at most probability of noncontainment; any binary test has sum of errors at least one minus this total variation. This yields (2), credited to the source; no novel adversarial reduction required.

Applying (2) gives R*→1 since R*≤1. This establishes the full source conjectured sublogarithmic gap within its inherited polynomial size regime. The use of uniform common neighborhoods avoids the logarithmic loss of the expectation-threshold bound in source Proposition 2. We do not claim improved expectation-threshold theory, a new degeneracy lemma, or a general criterion at μ=Θ(log k_n).

## 4. Biclique transition: upper bound by maximal common neighbors

For clarity suppress n subscripts on d,b,N. Without adversarial deletions, under H0 each particular d-set S has C(S)∼Bin(N,q^d). Let λ=N q^d. Since d=o(log n), λ=n^{1-o(1)} and λ/(d log n)→∞. Choose η>0 with Θ_n≥1+3η eventually when liminf Θ_n>1. Use the monotone test
$$
 \psi(G)={\bf1}\!\left\{\max_{|S|=d} C_G(S)\ge (1+\eta)\lambda\right\}.
$$
The binomial upper-tail bound for a fixed η gives
$$
 {\mathbb P}_{0}\{\psi=1\}\le n^d\exp(-c_\eta\lambda)=o(1).
$$
The test is increasing under adding edges, so arbitrary null deletions only reduce the rejection event.

Under H1 choose the actual planted d-side S (if the two sizes equal pick either reference side). For each of its b opposite planted vertices, all d cross-edges are retained with probability p^d independently of other opposite vertices. They are protected from deletions. Thus every permitted H1 output has C_G(S) at least a Bin(b,p^d) random variable under the pre-adversarial law. Its mean is b p^d≥(1+3η)λ, and the chance it falls below (1+η)λ is at most exp(−c'_η λ) by the binomial lower-tail bound (or monotonicity in its mean). Both error estimates hold uniformly over the admissible adversaries. Therefore R(ψ)→0. This is a common-neighbor count, not a spectral or global-edge-count test.

## 5. Biclique transition: lower bound by matching complete incidence patterns

Assume now Θ_n≤1−ε for some fixed ε>0 eventually. We construct admissible adversarial distributions that are asymptotically identical. This improves on the sufficient full-containment reduction (2), since H1 protected edges are only a p-thinned biclique.

Fix a reference d-set of host centers, ordered 1,...,d. For each of the N=n−d other host vertices, its adjacency vector toward these centers is iid with law Q=Bernoulli(q)^{⊗d} under the pre-adversarial null G(n,q). Independently generate b ordered desired incidence vectors, iid P=Bernoulli(p)^{⊗d}; these are precisely the retained cross-edge patterns of a planted biclique against the H1 adversary deleting all background edges. For each binary vector σ∈{0,1}^d, let X_σ count its appearances among host vectors and Y_σ among desired vectors. Their individual laws are binomial with means x_σ=N Q(σ) and y_σ=b P(σ); counts within each population need not be independent, which is not needed.

The exact pointwise likelihood ratio satisfies
$$
 \frac{P(\sigma)}{Q(\sigma)}
  =\left(\frac pq\right)^{|\sigma|}
   \left(\frac{1-p}{1-q}\right)^{d-|\sigma|}
  \le \left(\frac pq\right)^d.
$$
Indeed p/q>1 and (1−p)/(1−q)<1. Consequently y_σ≤(1−ε)x_σ for every σ. Also
$$
 x_\sigma\ge N \min(q,1-q)^d=n^{1-o(1)}.
$$
With probability 1−o(1) simultaneously every σ satisfies X_σ≥(1−ε/3)x_σ and Y_σ≤(1−2ε/3)x_σ. For the first bound use the standard lower-tail Chernoff estimate exp(−ε² x_σ/18), and for the second use the binomial mgf
$$
 {\mathbb P}\{Y_\sigma\ge (1-2\varepsilon/3)x_\sigma\}
 \le \exp\bigl(-t(1-2\varepsilon/3)x_\sigma
               +y_\sigma(e^t-1)\bigr)
 \le e^{-c_\varepsilon x_\sigma}
$$
for a sufficiently small fixed t>0: the first derivative of the exponent divided by x_σ at t=0 is at most −ε/3. Union over 2^d=n^{o(1)} vectors has vanishing failure probability. With these inequalities the actual integer capacities X_σ dominate demands Y_σ for every σ.

On the success event, inject the b ordered desired vectors into distinct host noncenter vertices of exactly the same pattern, using any deterministic rule. On failure choose an arbitrary injection of the b desired leaves into the N available host vertices (possible by b+d≤n). In both cases construct a graph H on the n host labels by keeping only the edges from each of its d reference centers to the assigned b leaves according to those **desired** incidence vectors, with all other edges absent. On the success event H is literally a subgraph of G(n,q). On failure H need not be a subgraph; this is why we use a distinct admissible null output O defined by O=H on success and O=empty graph on failure. Thus O⊆G always.

Finally take an independent uniform random permutation π of all n vertex labels and apply it to the triple (G,O,H). The law of πG is still G(n,q), and πO⊆πG pointwise, hence the conditional law of πO given πG is an admissible randomized null adversary. The law of πH is exactly the protected p-thinned uniform planted biclique with all other edges deleted. Indeed, conditional on all originally sampled desired vectors and on the host G and resulting assigned ordered labels, π maps the ordered d centers and b assigned leaves uniformly to distinct labels, with the same distribution for every fixed injection. This conditional labeling law is constant and independent of the desired vectors; they retain their original independent Bernoulli(p) entries unconditionally. On success or failure the injection has the same number of distinct labels, so the claim concerns the unconditional law and does not bias incidence patterns by a successful embedding event. Uniform ordered embedding induces uniform unlabeled copy because all copies have the same number of labeled preimages, also when d=b.

Under this explicit coupling outputs πO and πH coincide with probability 1−o(1). Thus their total variation is o(1); the latter marginal equals the output of the fixed admissible H1 adversary deleting all outside edges. Every test has risk at least 1−o(1) on this pair of adversarial laws. This proves the lower half of Theorem B and the sharp multiplicative boundary.

## 6. Why the size condition matters: examples

For d≤b, the maximum density of K_{d,b} is exactly db/(d+b). For any nonempty subgraph using i≤d,j≤b vertices of the two sides, its edges number at most ij, and ij/(i+j) is nondecreasing in either positive i,j. The full biclique attains the maximum. If d≪b merely in the ordinary ratio sense this density is asymptotic to d.

Take for example b=⌊n/log n⌋ and d=⌈(loglog n)^2⌉ for n sufficiently large. Then k=d+b∼n/log n=o(n), while log_n k→1, so **not** source k≪n. Its maximum density is μ∼d=o(log k/loglog k) (strongly sublogarithmic), yet
$$
 \Theta_n\sim\frac{(p/q)^d}{\log n}\to\infty.
$$
Theorem B gives robust strong detection. The same conclusion with density in the exact source displayed gap follows by d=⌊log n/loglog n⌋, b=⌊n/log n⌋. These examples both have d=o(log n). The first even has db=o(n), so does not follow from the source SDP criterion for bicliques in Example 3, p16 Eq(35), which requires db≥C n. Scan complexity n^{O(d)} is not a polynomial-time claim. A broad parametrization is any d→∞ with d=o(log n), b=⌊n(q/p)^{d/2}⌋: b=o(n), b=n^{1-o(1)}, Θ_n→∞. Conversely b=⌊n(q/p)^{d}c⌋ for fixed 0<c<1 gives Θ_n→c, hence powerless detection although the graph may have similar divergent degree/density scales.

These conclusions demonstrate necessity of keeping the size-separation qualification in the source sublogarithmic impossibility result. The actual Theorem 1(1) and derivation Eq(53) are consistent and not contradicted. If one reads the p11 summary independently of the inherited size qualification, its universal sublogarithmic impossibility conjecture is false; if read in the natural polynomially separated regime of the cited theorem, Theorem A proves it in full. No extrapolation to varying p,q, d comparable to log n, exact critical window, or computational lower bounds.

## 7. Prior and reproducibility boundaries

The existing source Proposition 1 (containment-based indistinguishability) is explicitly credited and independently rederived above. The degeneracy ordering, uniform Chernoff common-neighborhood event, scan test and TV coupling are elementary standard tools; we claim neither general graph universality originality nor a new inequality. The precise application resolves the source's stated remaining sublogarithmic gap and yields the separate exact bipartite phase for near-linear planted sizes.

Source's own Example 3 p16 demonstrates robust SDP success at db≥C n; it does not give the near-linear multiplicative θ boundary or the arbitrary-graph gap proof. Related prior Rotenberg–Huleihel–Shayevitz, *Planted Bipartite Graph Detection*, IEEE TIT 70(6),4319–4334 (2024), treats dense/sparse vanilla independent background detection, not this adversarial H0/H1 minimal-output coupling. Same author's *Recovery of Planted Subgraphs*, arXiv:2607.00897v1 July 2026 §3.4.1 treats exact recovery, different task, with a permitted edge-addition adversary inside the planted graph. Huleihel *Fundamental Limits of Query-Based Subgraph Detection*, arXiv:2607.17118v2 Nov2026, treats restricted-query access. No overlap with their distinct tasks asserted. Pith's indexed machine review (6 Aug2026) objects to the abstract's unspecified null model; the actual source §2 provides a precise arbitrary-deletion null, which our proof uses. That review did not give this degeneracy argument or near-linear phase and is not cited as an established mathematical disproof. No author correction found in current conventional source ID/title/DOI and related-paper searches.

Direct arXiv v2 full theorem, notation, conjecture, Proposition 1, Proposition 2 and Example 3 inspected. Live internal repository code searches before work and at freeze for 2508.02158, Elimelech Huleihel robust detection, Robust Detection Planted Subgraphs all returned zero. Indexed specialist archive query for exact source ID did not return a matching solution; direct specialist completeness not established and priority remains provisional. No external contact, public edit, formal certification or historical first-priority claim.