# Gaussian graph-density transition, lattice correction and quasirandom graphs of random binary polytopes

Blake Stone — independent research with substantial AI assistance, December 25, 2026.

## Result

Let \(P_n\) be the convex hull of selected vertices of the \(n\)-cube \(\{0,1\}^n\), and \(G_n\) its graph, with vertex count \(L_n\), adjacency matrix \(A_n\) (zero diagonal), and edge density \(\Delta_n\) among distinct unordered vertex pairs. Consider either of two models:
- include each cube vertex independently with probability \(p_n\); or
- select a uniformly random subset of exactly \(N_n\) vertices, putting \(p_n=N_n/2^n\).

Suppose \(\log_2 p_n=-n/2+O(\sqrt n)\). Define \(r_n\) as the unique real solution in \([n/3,2n/3]\) of
\[
 p_n2^{r_n}=2(r_n-1).
\]
For all large \(n\) it exists and is unique there: the ratio \(p_n2^r/[2(r-1)]\) is strictly increasing on that interval, tends to zero at the lower end and to infinity at the upper end. Put
\[
 m_n=\lfloor r_n+1/2\rfloor,\quad s_n=\sqrt n/2,\quad
 x_n=(r_n-n/2)/s_n,\quad
 b_n=\Phi\left(\frac{p_n2^{m_n}-2(m_n-1)}{\sqrt{2p_n2^{m_n}}}\right),
\]
where \(\Phi,\varphi\) are the standard normal CDF and density.

**Theorem 1 (Density and lattice correction).** In both models,
\[
 \Delta_n=\Phi(x_n)+\frac{\varphi(x_n)}{s_n}
 \left(m_n-r_n+\frac12-b_n\right)+O_{\mathbb P}(n^{-1}).
\]
The same formula, with deterministic \(O(n^{-1})\) error, holds for the expectation. In particular if
\[
 \frac{\log_2 p_n+n/2}{\sqrt n}\longrightarrow a\in\mathbb R,
\]
the density tends in probability and mean to \(\theta=\Phi(-2a)\).

**Theorem 2 (Full dense graph limit).** In the same regime, set \(\theta_n=\Phi(x_n)\). For every fixed finite labeled graph \(H\) on \(j\) vertices,
\[
 t_{\mathrm{ind}}(H,G_n)-\theta_n^{|E(H)|}(1-\theta_n)^{\binom j2-|E(H)|}
 \xrightarrow{\mathbb P}0 ,
\]
where \(t_{\mathrm{ind}}\) denotes the fraction of ordered distinct \(j\)-tuples inducing precisely \(H\). Moreover
\[
 \frac{\|A_n-\theta_n J_{L_n}\|_{\rm op}}{L_n}\xrightarrow{\mathbb P}0,
\]
where \(J_{L_n}\) is the all-ones matrix. Thus the graphs converge in cut distance to the corresponding constant graphon whenever \(\theta_n\) converges, and are asymptotically quasirandom throughout this window. Degrees are asymptotically equal to \(\theta_n L_n\) in mean-square over vertices; cuts between macroscopic subsets have the corresponding edge counts uniformly. No assertion about every single vertex's degree or microscopic edge expansion is made.

Kaibel–Remshagen (KR), arXiv:math/0306246, Theorem 1, established the graph-density threshold at the exponential scale in the fixed-size model. Babecki–Elling–Ferber (BEF), arXiv:2507.03212 and BLMS 2026, Theorem 1.3, proved a simpler Bernoulli threshold and near-completeness below the threshold. KR Proposition 2 already gives the projected antipodal-edge absorption approximation used below (and explicitly discusses potential structural applications); we credit it. These results concern exponential-slack thresholds and local absorption, not the joint finite-subgraph, spectral/cut, or lattice-corrected graph density conclusions here. This is a companion to the sharp **complete-graph** threshold result, not a second resolution of the original exponential-density threshold.

## 1. Quantitative local adjacency estimate

Take two selected cube vertices at Hamming distance \(d\). Only other cube vertices in their smallest cube face can obstruct their adjacency: after mapping the varying coordinates to signs with endpoints \(\pm\mathbf 1\), the endpoints form an edge iff zero is \emph{not} in the convex hull of the witness projections onto \(\mathbf 1^\perp\). This is the standard exact edge criterion of KR Lemma 1 and BEF Lemma 2.6: any convex combination along the open diagonal must use vertices of its cube face, and in that face strict separation of the projected witnesses from zero gives an exposing functional for the diagonal. For the Bernoulli model and conditioning only on these two endpoints, \(M\) witnesses are binomial with parameters \(2^d-2,p_n\); given \(M\), the witnesses form a uniform subset. Write \(q_d\) for the missing-edge probability.

KR Proposition 2 proves the asymptotic absorption formula at a specified witness count. We need an exponentially small error for witness counts \(1\le u\le C d\), with fixed \(C\), and record the argument explicitly. Set \(D=d-1\). For \(D\) iid uniform sign columns \(v_i\), their projections onto \(\mathbf 1^\perp\) are independent iff \([\mathbf 1,v_1,\ldots,v_D]\) is nonsingular. Multiplying rows of an iid sign matrix by their first entries proves that this matrix has the same singularity probability as an iid sign matrix of order \(d\). By Tikhomirov's exponential singularity theorem (Annals 2020), it is at most \(e^{-c d}\) for some absolute \(c>0\) and all large \(d\). Excluding the two endpoint sign vectors changes the joint distribution by at most \(D\,2^{1-d}\). Thus the probability of dependence of any specified \(v\le D\) projected iid vectors is at most \(e^{-c'd}\), by adjoining further independent columns to reach \(D\). Projected nonzero lines are distinct except on an event of probability \(O(u^2 2^{-d})\), because two nonconstant sign vectors have parallel projections iff they are equal up to sign.

On this distinct-line event, intersect the lines with a generic transversal affine hyperplane of dimension \(D-1\). Fűredi's 1986 Lemmas 2.2 and 3.1 (also the ingredients identified immediately before KR Proposition 2) say that the number of unoriented separated partitions is between the general-position number \(\sum_{i=0}^{D-1}\binom{u-1}{i}\) and that number minus the sum of affinely dependent subset counts of sizes \(2,\ldots,D\). These dependencies are exactly linear dependencies of the corresponding projected vectors, since rescaling them into a common affine hyperplane preserves this equivalence. Independent random signs give two oriented choices per separated partition, with denominator \(2^u\), by strict separation from zero. Averaging the degeneracy error is at most \(2^{1-u}\sum_{v=2}^D\binom uv e^{-c'd}\le2e^{-c'd}\). Distinct-line and iid-repeat errors also decay exponentially for \(u=O(d)\). Consequently with or without replacement, uniformly for \(1\le u\le Cd\),
\[
 \Pr(0\text{ in projected witness hull})
 =\Pr(\operatorname{Bin}(u-1,1/2)\ge D)+O(e^{-c_C d}).
 \tag{1}
\]
This is a quantitative version of the already prior local formula, not a new claim about its underlying rank or arrangement theorem.

For \(n/3\le d\le2n/3\), let \(\lambda=p_n2^d\). The ratio \(\lambda/[2(d-1)]\) is increasing with \(d\). Since \(m_n-r_n\in[-1/2,1/2]\), for \(d\le m_n-1\) in this range we have \(\lambda\le (1-\varepsilon)2D\), for a fixed absolute \(\varepsilon>0\) and all sufficiently large \(n\). To see this use the ratio at \(m_n-1\), bounded by \(2^{-1/2}(r_n-1)/(m_n-2)\to 1/\sqrt2\) in upper bound. In particular \(\lambda=O(d)\). By Chernoff bounds \(M\le C d\) except with exponentially small probability for fixed \(C\) large, and the first term in (1) averaged over \(M\) is bounded by \(\Pr(\operatorname{Bin}(2^d-2,p_n/2)\ge D)\): adding one additional Bernoulli trial to \(\operatorname{Bin}(M-1,1/2)\) only increases the tail, and the resulting thinning of \(M\) is exactly the indicated binomial. For \(M=0\) missing-edge probability is zero. The thinned mean is at most \((1-\varepsilon)D\). A Chernoff bound and (1) therefore give
\[
 q_d=O(e^{-c_0 n}),\qquad n/3\le d\le m_n-1.
 \tag{2}
\]

For \(d\ge m_n+1\) in this range, the ratio is at least \(2^{1/2}(r_n-1)/m_n\), hence \(\lambda\ge (1+\varepsilon)2D\) for all large \(n\) (decrease \(\varepsilon\) if necessary). The binomial \(M\) exceeds \(\lceil(2+\varepsilon)D\rceil\) except with exponentially small probability (choose \(\varepsilon>0\) small enough for a strict gap). Conditional on this, the first \(\lceil(2+\varepsilon)D\rceil\) witnesses in random order are a uniform subset, and already contain zero in their projected hull with probability \(1-O(e^{-c_0 n})\) by (1) and a binomial Chernoff bound. Additional witnesses can only increase obstruction. Therefore
\[
 1-q_d=O(e^{-c_0 n}),\qquad m_n+1\le d\le2n/3.
 \tag{3}
\]

At \(d=m_n\) we have \(\lambda\asymp n\). With probability \(1-O(e^{-c n})\), \(M\) lies between fixed positive multiples of \(n\). Average (1) over \(M\) and replace \(\operatorname{Bin}(M-1,1/2)\) by \(\operatorname{Bin}(M,1/2)\). The resulting error in the tail is at most one half of the largest point mass of \(\operatorname{Bin}(M-1,1/2)\), which is \(O(n^{-1/2})\) in this range. The thinned binomial has mean \(\lambda/2+O(p_n)\) and variance \(\lambda/2+O(n p_n)\). Berry–Esseen for binomial sums with variance of order \(n\) gives
\[
 q_{m_n}
 =\Phi\left(\frac{p_n2^{m_n}-2(m_n-1)}
                    {\sqrt{2p_n2^{m_n}}}\right)+O(n^{-1/2})
 =b_n+O(n^{-1/2}).
 \tag{4}
\]
The integer tail convention and continuity correction for the thinned binomial itself affect only its \(O(n^{-1/2})\) error, sufficient here.

A uniformly chosen ordered distinct pair of cube vertices has distance distributed as \(B\sim\operatorname{Bin}(n,1/2)\) conditioned on \(B>0\), differing by \(O(2^{-n})\) in total variation. The distance is between \(n/3,2n/3\) except with probability exponentially small. In particular (2)--(4) and \(\Pr(B=m_n)=O(n^{-1/2})\) show that the conditional adjacency probability for a uniformly chosen pair in the Bernoulli model, given that its endpoints are included, is
\[
 \beta_n=\Pr(B<m_n)+\Pr(B=m_n)(1-b_n)+O(n^{-1}).
 \tag{5}
\]

## 2. Local fixed-size comparison and concentration of density

Let \(V=2^n\). For either model, condition on a fixed finite collection of \(v\) distinct named cube vertices being selected. In the fixed-size model the other vertices form a uniform subset of size \(N_n-v\). Couple this with independent Bernoulli selections of the other vertices with probability \(p_n=N_n/V\): choose a uniform random ordering of the other \(V-v\) vertices, select its initial \(N_n-v\) entries for the fixed-size model, and its initial \(K\) entries for the Bernoulli model, where \(K\) is independent binomial \(\operatorname{Bin}(V-v,p_n)\). The latter selection then has exactly the independent Bernoulli law. For any deterministic set \(W\) of other vertices, the probability that a differing inclusion occurs in \(W\) is at most
\[
 \frac{|W|}{V-v}\,\mathbb E|K-(N_n-v)|
 \le\frac{|W|}{V-v}(\sqrt{N_n}+v).
 \tag{6}
\]
This follows by conditional expected number of differing entries in \(W\), as the random ordering is exchangeable and the differing rank interval has the displayed random length. For a fixed finite number of typical pairs with \(d_i\le n/2+n^{3/5}\), their witness face union has size at most \(C 2^{n/2+n^{3/5}}\), while \(N_n=2^{n/2+O(\sqrt n)}\). Thus (6) is exponentially small, uniformly for those distances. This applies to arbitrary joint edge marks on such faces. Atypical distances \(|d-n/2|>n^{3/5}\) have probability \(O(\exp(-c n^{1/5}))\) for any uniformly sampled pair by the usual binomial concentration. In particular the expected density in the fixed-size model differs from (5) by less than any inverse power of \(n\), since a uniformly sampled ordered pair in a uniformly selected size-\(N_n\) set is a uniform ordered distinct cube pair.

For completeness we show that the random density has fluctuations smaller than any polynomial scale. For two independently sampled uniform ordered cube pairs, their minimal faces \(F_1,F_2\) are independent uniform random cube faces given dimensions \(d_1,d_2\), since cube isometries act transitively and each face of a given dimension has the same number of antipodal pairs. Consequently
\[
 \mathbb E(|F_1\cap F_2|\mid d_1,d_2)=2^{d_1+d_2-n},
 \qquad
 \Pr(x\in F_i\mid d_i)=2^{d_i-n}
\]
for a uniform vertex \(x\) independent of that face. For typical dimensions, the probability that a cross endpoint lies in the other face is exponentially small on average (and endpoint coincidences are included among such exceptional cases). For disjoint endpoints without such containment, conditional on their joint inclusion in the Bernoulli model, the edge marks depend only on the remaining independent Bernoulli indicators on the respective witness faces. Replacing the shared face-vertex indicators of the second face by independent copies couples the edge marks to independent ones with their respective original conditional probabilities. The probability of a changed copied indicator is at most \(2p_n|F_1\cap F_2|\). Averaging the latter bound in the typical dimensions gives
\[
 O(p_n 2^{2n^{3/5}})=2^{-n/2+o(n)} .
\]
The cross-containment error is likewise exponentially small. Including atypical dimension probabilities, the averaged probability of both edge marks, conditional on all distinct endpoints being selected, differs from the product of the separately averaged conditional mark probabilities by \(O(\exp(-c n^{1/5}))\); unconditional independent sampling of two pairs is allowed to have coincident endpoints with probability \(O(1/V)\), negligible here. The fixed-size model satisfies exactly the same conclusion by (6) applied to the union of the two typical witness faces.

For the fixed-size model, the square of the graph density is the conditional probability of both marks when two ordered vertex pairs are sampled independently in the random selected graph. They share endpoints with probability \(O(1/N_n)\), which can be discarded. Otherwise their four endpoints are uniform distinct cube vertices by permutation symmetry, and conditional on their identities their mark law is the fixed-size model conditioned on those endpoints. The previous averaged covariance estimate therefore gives \(\operatorname{Var}(\Delta_n)=O(\exp(-c n^{1/5}))\). In particular \(\Delta_n-\beta_n=o_{\mathbb P}(n^{-A})\) for every fixed \(A>0\).

For the Bernoulli model, write \(M_n\) for the number of ordered selected adjacent pairs, and normalize temporarily by \(p_n^2 V(V-1)\). Its expectation is exactly \(\beta_n\). In the second moment expansion, any two ordered pairs sharing one endpoint have total contribution \(O(V^3p_n^3)/(p_n^4V^2(V-1)^2)=O((Vp_n)^{-1})\), and identical endpoint sets give \(O((Vp_n)^{-2})\), both exponentially small. For four distinct endpoints, the covariance comparison just proved gives the same \(O(\exp(-c n^{1/5}))\) second moment error. Therefore the temporary normalized variable differs from \(\beta_n\) by \(o_{\mathbb P}(n^{-A})\) for every fixed \(A\). The actual selected count \(L_n\) satisfies \(L_n/(Vp_n)=1+o_{\mathbb P}(n^{-A})\) for every \(A\), by binomial variance or Chernoff concentration. Replacing the denominator by \(L_n(L_n-1)\) then gives the same superpolynomial concentration of \(\Delta_n\). The mean difference is also superpolynomially small: both actual density (between zero and one) and \(\beta_n\) are bounded, and the preceding variance and size-concentration bounds give a superpolynomially small exceptional probability for any fixed inverse-polynomial tolerance. The convention for graphs with fewer than two vertices is immaterial, because that event is exponentially rare. This proves all concentration statements used with (5).

## 3. Explicit lattice correction

For a symmetric binomial \(B\sim\operatorname{Bin}(n,1/2)\), standard Stirling expansion plus midpoint summation give, with \(s=\sqrt n/2\), uniformly for central integers \(m\) with \(|m-n/2|=O(\sqrt n)\),
\[
 \begin{aligned}
 \Pr(B<m)&=\Phi((m-1/2-n/2)/s)+O(n^{-1}),\\
 \Pr(B=m)&=s^{-1}\varphi((m-n/2)/s)+O(n^{-1}).
 \end{aligned}
 \tag{7}
\]
Here is a derivation to specify the error order. For \(|z_j|=|j-n/2|/s\le n^{1/12}\), Stirling gives
\[
 \Pr(B=j)=s^{-1}\varphi(z_j)
   \left(1+O((1+z_j^4)/n)\right);
\]
the entropy expansion at \(1/2\) is symmetric so has no cubic term, and the first omitted term in the exponent is \(O(z_j^4/n)\); the prefactor error is \(O((1+z_j^2)/n)\). Outside that range Chernoff and Gaussian tails are exponentially small in \(n^{1/6}\). The total error summed over the central range is \(O(n^{-1})\), because the Gaussian fourth-moment Riemann sums are uniformly bounded. The Gaussian density sum is midpoint integration over cells of width \(1/s\), ending at \(z_m-1/(2s)\) for the event \(B<m\). Its error is \(O(s^{-2})=O(n^{-1})\): the integral of \(|\varphi''|\) is finite, so the midpoint error over all cells is bounded by a constant times the squared cell width times that integral. This proves (7).

The equation for \(r_n\) gives \(r_n=-\log_2p_n+\log_2(2(r_n-1))=n/2+O(\sqrt n)\), and \(x_n\) is bounded. Since \(m_n-r_n\) is bounded, expand the first CDF in (7) about \(x_n\) by Taylor's theorem; the replacement of the second density argument by \(x_n\) costs \(O(n^{-1})\) after multiplication by \(s^{-1}\). Substituting (7) into (5) gives
\[
 \beta_n=\Phi(x_n)+s_n^{-1}\varphi(x_n)
           (m_n-r_n+1/2-b_n)+O(n^{-1}).
\]
Section 2 proves that the mean and random density have the same formula with their respective error orders. If \((\log_2 p_n+n/2)/\sqrt n\to a\), the equation for \(r_n\) gives \(x_n\to-2a\) since the logarithmic term is \(O(\log n)\), proving Theorem 1. Choosing the nearest integer \(m_n\) covers the exceptionally close lattice boundary without any assumed equidistribution of its fractional part; when separated from the boundary the normal term \(b_n\) becomes zero or one asymptotically.

## 4. Joint subgraph law and spectral quasirandomness

For any fixed \(j\), first sample \(j\) independent uniform cube vertices. Write their sign coordinates \(\xi_{i,t}\in\{-1,1\}\), independent over vertices \(i\) and coordinates \(t\). For each pair \(i<k\),
\[
 Z_{ik,n}:=\frac{d(v_i,v_k)-n/2}{\sqrt n/2}
 =-\frac1{\sqrt n}\sum_{t=1}^n \xi_{i,t}\xi_{k,t}.
\]
The vector of coordinate contributions over all \(\binom j2\) pairs is iid in \(t\), centered, with identity covariance: each component is a sign of variance one; for two distinct unordered pairs the expectation of the product is zero, since at least one independent vertex sign appears to the first power. This remains true when pairs share one endpoint. By the multivariate CLT, the distance vector converges jointly to independent standard normals. The probability any sampled vertices coincide is \(O(j^2/2^n)\), so the same limit holds for a uniform ordered distinct tuple.

Condition now on these distinct endpoints all being selected in the Bernoulli model. The probability an endpoint other than a pair's own lies in that pair's minimal face tends to zero, by the same face-symmetry bound \(2^{d-n}\) as before, together with typical dimensions. Outside this exceptional event, the conditional selected-witness law for each pair separately remains the original iid Bernoulli witness law. By (2)--(3), every pair with distance at most \(m_n-1\) is an edge with probability \(1-O(e^{-c n})\) and every pair with distance at least \(m_n+1\) is a nonedge with the same high probability, on typical dimensions. The critical integer distance \(m_n\) has probability \(O(n^{-1/2})\) in a uniform pair. Union bounding over the fixed number of pairs, their entire adjacency pattern therefore agrees with the distance-threshold rule \(d<m_n\) except with probability \(o(1)\). No joint independence of the actual witness indicators is asserted or needed. For the fixed-size model, use (6) on the union of all typical pair faces to obtain the same agreement.

Along any subsequence on which \(x_n\to x\), we have \((m_n-n/2)/s_n\to x\); the independent limiting Gaussian coordinates show that the induced adjacency pattern on the conditioned uniform distinct tuple tends in distribution to independent edges of probability \(\Phi(x)\). Thus the finite-tuple approximation with parameter \(\theta_n\) holds by the subsequence criterion even without convergence of \(x_n\).

The graph-level assertion for a fixed induced pattern follows by a second moment calculation. In the fixed-size model, the expectation of its normalized distinct-tuple count is the conditioned uniform distinct tuple probability just computed. Its second moment uses two ordered uniformly sampled tuples in the selected graph; they overlap with probability \(O(1/N_n)\). Conditional on disjointness, their combined endpoints are a uniform distinct \(2j\)-tuple, whose induced law has just been shown to approach independent edges of parameter \(\theta_n\). In particular the two prescribed induced patterns are asymptotically independent. Thus the normalized count has variance tending to zero and the stated expected limit.

For the Bernoulli model normalize the count of ordered inducing selected \(j\)-tuples first by \(p_n^j(V)_j\), where \((V)_j=V(V-1)\cdots(V-j+1)\). Its expectation is the uniform conditioned tuple probability. In its second moment, pairs of tuples sharing \(b\ge1\) endpoints have total normalized contribution \(O((Vp_n)^{-b})=o(1)\): their number is \(O(V^{2j-b})\) and endpoint inclusion probability \(p_n^{2j-b}\) bounds their event probability. The disjoint tuple contribution uses the combined \(2j\)-tuple law as above, yielding variance tending to zero. Since \(L_n/(Vp_n)\to1\), replacing the denominator by \((L_n)_j\) preserves convergence in probability. This proves the stated induced-count assertion in both models.

For the spectral conclusion put \(C_n=A_n-\theta_n J_{L_n}\). It is real symmetric. Expand
\[
 L_n^{-4}\operatorname{tr}(C_n^4)
 =L_n^{-4}\sum_{i_1,i_2,i_3,i_4}
   (C_n)_{i_1i_2}(C_n)_{i_2i_3}(C_n)_{i_3i_4}(C_n)_{i_4i_1}.
\]
Repeated vertex indices account for \(O(1/L_n)\) in absolute value because each matrix entry has modulus at most one. For four distinct vertices the normalized sum is a bounded polynomial test of their induced four-vertex pattern. By the induced-count statement, it converges in probability to its value for independent Bernoulli edges of parameter \(\theta_n\), which is zero because the four distinct cycle-edge factors are independent and each centered. Therefore \(L_n^{-4}\operatorname{tr}(C_n^4)\to0\) in probability. Since \(\|C_n\|_{\rm op}^4\le\operatorname{tr}(C_n^4)\), the spectral conclusion follows. The normalized cut norm is at most \(\|C_n\|_{\rm op}/L_n\) by Cauchy–Schwarz applied to indicator vectors of subsets. The mean-square degree assertion follows from \(\|C_n\mathbf1\|_2^2/L_n^3\le\|C_n\|_{\rm op}^2/L_n^2\). This proves Theorem 2.

## References and priority scope

- V. Kaibel and A. Remshagen, *On the graph-density of random 0/1-polytopes*, arXiv:math/0306246 (2003), Theorem 1 (fixed-size exponential-slack density threshold), Lemma 1 (exact diagonal edge criterion), Proposition 2 (projection/arrangement absorption approximation, already in broader witness-count range), Theorems 3–4 (local absorption threshold), and Section 4 (structural questions). Direct primary source: https://arxiv.org/pdf/math/0306246.
- C. Babecki, T. Elling and A. Ferber, *When is the graph of a random 0/1 polytope a clique?*, BLMS 58 (2026), e70456, DOI10.1112/blms.70456, arXiv:2507.03212. Theorem 1.3 (Bernoulli edge-density exponential threshold), Theorem1.4 (uniform degrees below exponential scale), and distinct complete-clique exponential threshold Theorem1.6. The present density-window theorem concerns macroscopic degrees and cuts, not every vertex. Their exact clique threshold at exponent δ is refined in the separate companion exact SHA50afb16445dcb10770a78a806f0d9b4f54acb22fa27aa2df689d40e6e9a99a93.
- Z. Fűredi, *Random polytopes in the d-dimensional cube*, Discrete Comput. Geom. 1 (1986), 315–319, Lemmas 2.2 and 3.1. Direct primary PDF: https://www.renyi.hu/~furedi/PUBS3/furedi_054_random_in_d_cube.pdf.
- K. Tikhomirov, *Singularity of random Bernoulli matrices*, Annals of Mathematics 191 (2020), 593–634, arXiv:1812.09016. The exponential singularity bound is cited directly and used to strengthen the error estimate in the prior absorption approximation.
- Classical Chernoff, Berry–Esseen and multivariate central limit theorems, and elementary midpoint summation.

Direct indexed literature checks on December 25, 2026 for Kaibel–Remshagen Gaussian critical density, random binary-polytope graph density window and quasirandomness returned the original KR/BEF sources and adjacent expansion papers, not this joint graph limit or lattice-corrected density formula. Separate direct WRS identifier search math/0306246 and 2507.03212, title/summary "random 0/1 polytope graph density critical window" and full text "Kaibel Remshagen Gaussian edge density" returned no matching new work, independently checked. Novelty is provisional pending further external scrutiny. This is a candidate proof, not a human-peer-reviewed or Lean-formalized result.

**Additional attribution.** Fűredi (1986), Section 4 Final Remarks, explicitly anticipated an exponentially small approximation error conditional on the stronger Komlós singularity estimate; Tikhomirov supplies that exponential input. KR Proposition 2 is the prior absorption approximation; the quantitative error and global/window consequences are the focus here.
