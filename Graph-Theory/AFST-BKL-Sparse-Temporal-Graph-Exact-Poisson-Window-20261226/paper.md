# Sparse random temporal graphs: exact Poisson extreme counts, integer longest-path/trail window, and temporal arrival law

Mathematical manuscript, 26 December 2026. Two independent internal cold mathematical audits passed; original research priority provisional. Not formally verified or externally peer reviewed. Exact frozen audit source SHA256: b29366362111f1e145d78d5c202f7cb44344a96a524d985949ba83df489fdbe9.

## 1. Source, prior, scope

Angel–Ferber–Sudakov–Tassion, *Long monotone trails in random edge-labelings of random graphs*, arXiv:1808.07351v2, https://arxiv.org/pdf/1808.07351 , §1 printed pp.2–3, Theorems1.1–1.2 prove sharp first-order lengths for np≫log n (for paths also p=o(1)). Their very sparse remark gives (1+o(1))log n/loglog n for p=c/n with fixed c>1 using a long graph path and independent subpaths. No integer fluctuation law there. Their explicit open question for constant p∈(0,1) remains outside this theorem; no claim to solve it.

Broutin–Kamčev–Lugosi, *Increasing paths in random temporal graphs*, arXiv:2306.11401, https://arxiv.org/pdf/2306.11401 , Ann. Appl. Probab. (2024), studies the same timestamp model at np∼c log n and obtains first-order length laws, including global longest, using legal/typical paths and overlap counts. Their §3.2 Lemmas7–8 count shared path components and estimate order-interleavings, crediting related earlier Addario-Berry et al. methods. Those overlap ideas and all first-order prior are explicitly credited. The present distinct result is an exact Poisson/lattice fluctuation and arrival-process law below the logarithmic degree scale, not a claim of first-order novelty in any previously studied regime. Burova–Calvillo arXiv:2611.32717 extends first-order temporal laws in inhomogeneous graphon settings at log-degree scale; no general graphon assertion here. Classical dependency-graph Stein–Chen bounds (Arratia–Goldstein–Gordon, Ann. Probab. 17 (1989), 9–25) are used as standard tools.

Direct primary source and later BKL exact overlap sections read; conventional exact searches found these and no matching sparse Poisson integer-window theorem. Live repo code searches for 1808.07351 and 2306.11401 both returned zero at main near 756c3d95; phrase temporal increasing paths retrieved unrelated temporal-ordering FPT work. External specialist archive coverage incomplete; priority provisional.

## 2. Model and exact theorem

Give each unordered pair e of [n] an independent U_e uniform on [0,1]. At time p retain edges with U_e≤p and order by their timestamps. Conditional on G(n,p) this is exactly the uniformly random edge ordering of the source. An oriented simple path of length k is an ordered sequence (v_0,...,v_k) of distinct vertices; it is increasing at p if U_{v_0v_1}<...<U_{v_{k-1}v_k}≤p. For k≥2 at most one orientation of a given underlying simple path can be increasing. Thus the count X_k(p) of oriented increasing k-paths counts each qualifying underlying path once. At k=1 the two orientations coincide in their event, so we treat edges separately. A trail is an ordered walk with no repeated edge, as in source, and need not have distinct vertices.

Let
\[
 d=np,\qquad
 \mu_k=\frac{(n)_{k+1}p^k}{k!},
\]
where (n)_{k+1}=n(n−1)...(n−k). Let L_path(p), L_trail(p) be maximum increasing path/trail lengths (zero when no edge). Let k≥2, k=O(log n), d/k→0. Then:

(i) **Poisson rare-path law.** If μ_k=O(1),
\[
 d_{\rm TV}(\mathcal L(X_k(p)),{\rm Poisson}(\mu_k))\longrightarrow0.
\]
The same holds for increasing trail count, because the expected number of length-k increasing trails with a repeated vertex is o(1) under this bounded-mean assumption. Here oriented trails also have unique increasing orientation for k≥2.

(ii) **All means, exact absence.** If μ_k→∞, the ratio X_k(p)/μ_k→1 in probability. For every sequence of such parameters, even with oscillating mean,
\[
 \Pr(L_{\rm path}(p)<k)=e^{-\mu_k}+o(1),\qquad
 \Pr(L_{\rm trail}(p)<k)=e^{-\mu_k}+o(1).
 \tag{1}
\]
No trail relative concentration when its mean is extremely large is needed.

(iii) **Entire sublog-memory degree range.** Suppose p=o(log n/n) and n²p→∞. Let k_n be the smallest integer k≥2 with μ_k≤1. Then for k_n≥3 the maximum length L, for either paths or trails, belongs with probability 1−o(1) to {k_n−2,k_n−1,k_n}, with exact probabilities
\[
\begin{aligned}
 \Pr(L=k_n-2)&=e^{-\mu_{k_n-1}}+o(1),\\
 \Pr(L=k_n-1)&=e^{-\mu_{k_n}}-e^{-\mu_{k_n-1}}+o(1),\\
 \Pr(L=k_n)&=1-e^{-\mu_{k_n}}+o(1).
\end{aligned}
\tag{2}
\]
The formula holds along all subsequences on which k_n≥3; if k_n=3 the lower bound L≥1 uses the guaranteed-edge assumption. If k_n=2, the only possible nonnegligible lengths are 1,2 with probabilities e^-μ2 and 1−e^-μ2. In every case k_n=o(log n), μ_{k_n+1}=o(1), and the mean ratio across adjacent thresholds tends to zero. In particular along subsequences with μ_{k_n}→θ>0, support is asymptotically {k_n−1,k_n} with exact Bernoulli mixture; with μ_{k_n}→0 but μ_{k_n−1}→a finite θ≥1, support is {k_n−2,k_n−1}; with μ_{k_n}→0, μ_{k_n−1}→∞, L=k_n−1 whp. Thus discrete two-point/singleton phases determined by exact factorial means, not a continuous limiting fluctuation mistakenly centered at a noninteger. For p=c/n all c>0, k_n∼log n/loglog n, and the full lattice law is (2), extending the source's first-order c>1 remark. When n²p stays bounded, no two-edge path/trail occurs whp, and exact L=0/1 probabilities are asymptotically exp(−n(n−1)p/2) and its complement. This covers also n²p→0. These claims permit arbitrary varying p below the log-degree scale, including bounded extreme length.

(iv) **Temporal point process of first appearances.** For any integer sequence 2≤k=o(log n) define
\[
 p_*=\left(\frac{k!}{(n)_{k+1}}\right)^{1/k}.
\]
In the shared timestamp process on the complete graph, each oriented k-path that is increasing in the complete ordering appears at time \(\max_{e\in P}U_e\). Assign its appearance the mark
\[
 Y_P=k\log(\max_{e\in P}U_e/p_*).
\]
Then the random point measure of these marks converges vaguely in distribution on R to a Poisson point process with intensity e^t dt. Same for increasing k-trails, and the two processes agree on every fixed compact set with probability tending to one. If T_k is the first time any increasing k-path exists (take ∞ when none exists), then
\[
 \Pr\{k\log(T_k/p_*)>t\}\longrightarrow \exp(-e^t).
 \tag{3}
\]
This is a reflected Gumbel on the logarithmic time scale, also for varying bounded k≥2. For fixed k it equivalently states a Weibull time law \(\Pr(T_k/p_*>x)\to e^{-x^k}\), x>0. The same first-appearance statement holds for trails. Neither (1) nor (3) is claimed in the regime k∼c log n, where overlaps can create nonvanishing clusters.

## 3. Exact dependency and overlap count

An indicator I_P for a specific oriented path satisfies E I_P=p^k/k!, since its k independent edge labels are all ≤p with uniform relative order. Indicators on edge-disjoint paths are independent, regardless of shared vertices. Use the dependency neighborhood of all paths sharing at least one edge with P, including P itself.

For any fixed undirected edge, the number of oriented length-k simple paths containing it is exactly \(2k(n-2)_{k-1}\): choose its position and orientation, then distinct remaining vertices. A union bound over the k edges of P gives a fraction at most \(2k^2/(n(n-1))\) of all (n)_{k+1} paths in its neighborhood. Thus in Stein–Chen notation
\[
 b_1=\sum_P\sum_{Q\sim P}EI_P\,EI_Q
 \le \mu_k^2\,\frac{2k^2}{n(n-1)}.
 \tag{4}
\]

We derive a more precise overlap bound for the conditional expected number of other successful neighbors of P. If P,Q have exactly ℓ common edges, 1≤ℓ≤k−1, put r=k−ℓ≥1 for their number of nonshared edges each and s for the number of runs of shared edges along P. Then 1≤s≤min(ℓ,r+1). In order that both events occur, the shared edges must occur in the same order on the oriented paths. Each run, a connected segment of the underlying simple path graph, must also be consecutive on Q: two incident common edges in a simple path Q cannot be separated without revisiting their common vertex. Runs have disjoint vertices (there is at least one omitted connecting edge between any two P-runs, and P is simple), so consecutive runs on Q must be separated by at least one unshared edge. Each nonsingleton run is oriented as in P by the common relative order, and each singleton has at most two orientations; bound total by 2^s.

Choose the set of ℓ common edges in P with s runs. There are
\(\binom{\ell-1}{s-1}\binom{r+1}{s}\) choices: positive run lengths sum to ℓ, and distribute r nonshared positions with positive gaps between runs and nonnegative exterior gaps. The run order on Q is already fixed. Place them among its r unshared edges in at most \(\binom{r+1}{s}\) ways by the same positive-gap count. These shared runs specify ℓ+s distinct vertex slots of Q, leaving at most \(k+1-\ell-s=r+1-s\) slots with arbitrary vertices; allow all n choices per slot (overcounting non-distinct labels or extra shared edges only increases count). Hence the number of candidate Q for joint positive event is at most
\[
 2^s\binom{\ell-1}{s-1}\binom{r+1}{s}^2 n^{r+1-s}.
 \tag{5}
\]
This bound includes both possible global endpoint orientations through the run orientation choices, without an extra factorial because common edge order is forced. If ℓ=k, P and Q with same undirected edges are identical or opposite; opposite orientation cannot jointly occur for k≥2 and identical indicator is excluded from b_2.

There are k+r distinct edges in P∪Q when ℓ=k−r. Uniform relative ordering of their labels conditional all retained. If common order differs, probability zero. Otherwise an admissible total order is an interleaving of the two lists of r unshared edges, preserving each list order, with insertion of the shared edges forced. To see injectivity, for each shared edge the sets of unshared edges before and after it are prescribed by the two path orders; a merged unshared sequence can allow it only at the unique gap after all prescribed predecessor unshared edges and before all prescribed successors. Consecutive shared edges in the same gap have fixed shared order. Thus number of admissible total orders ≤\(\binom{2r}{r}\le4^r\). Consequently
\[
 \Pr(I_Q=1\mid I_P=1)
 \le p^r\frac{k!}{(k+r)!}4^r
 \le \left(\frac{4p}{k}\right)^r .
 \tag{6}
\]
The conditional probability integrates all actual shared timestamps; no unjustified independence of labels after conditioning. This is the key saving uniform even if almost all edges are shared. The count uses shared EDGE components, not all intersections of vertex sets, and permitting extra common vertices cannot invalidate the upper bound.

Combine (5),(6) and put \(\tau=4d/k\). For each fixed P,
\[
 \sum_{Q\sim P,Q\ne P}\Pr(I_Q=1\mid I_P=1)
 \le\sum_{r=1}^{k-1}\tau^r
 \sum_{s=1}^{\min(k-r,r+1)}
   2^s\binom{k-r-1}{s-1}\binom{r+1}{s}^2 n^{1-s}.
 \tag{7}
\]
For s=1 the inner summand is 2(r+1)^2. For s≥2 bound it by
\[
 2(k+1)^2[2(k+1)^3/n]^{s-1}.
\]
Because k=O(log n), this geometric sum over s≥2 is O((k+1)^5/n), uniformly in r. Since d/k→0, τ≤1/2 eventually, and
\(\sum_{r\ge1}(r+1)^2\tau^r=O(\tau)\), uniformly on that interval. Thus (7) is O(τ) and
\[
 b_2=\sum_P\sum_{Q\sim P,Q\ne P}E[I_PI_Q]
 \le C\mu_k\,d/k .
 \tag{8}
\]
Constants absolute for sufficiently large n along stated sequences. This argument explicitly handles the dangerous nearly identical paths r small, for which merely bounding relative order of the r new edges by 1/r! loses the needed factor k^-r.

## 4. Poisson and extreme count consequences

The standard dependency-graph Stein–Chen theorem, with b_3=0, gives
\[
 d_{\rm TV}(\mathcal L(X_k),{\rm Poisson}(\mu_k))
 \le C\min(1,1/\mu_k)(b_1+b_2)
 \tag{9}
\]
for μ_k>0, and trivial equality when p=0. Hence (4),(8) prove (i) for bounded means. If μ_k→∞, independently
\[
 \operatorname{Var}X_k\le \mu_k+b_2
 \le\mu_k(1+C d/k)
\]
by independence outside neighborhoods and dropping negative covariance. Thus X_k/μ_k→1 in L². Every possible sequence of means has from each subsequence a further subsequence with bounded means or tending to ∞; in either case \(\Pr(X_k=0)-e^{-\mu_k}\to0\). Absence of a length-k increasing path equals L_path<k by taking a contiguous subpath of any longer path. This proves path assertion (1).

For trails, consider every vertex sequence of length k+1 with repeated vertex but distinct consecutive-edge identities (discard loops/edge repeats). The number is bounded by \(\binom{k+1}{2} n^k\) by choosing a repeated pair of slots. Each distinct-edge trail has probability p^k/k!. Therefore their expected increasing count is at most
\[
 \binom{k+1}{2}n^k p^k/k!
 =O(k^2/n)\mu_k,
\]
using \((n)_{k+1}/n^{k+1}=1+O(k^2/n)\) for k=O(log n). For bounded μ this tends to zero, proving total-variation coupling of trail and path counts. For μ→∞, an increasing path exists whp and is a trail, so trail absence probability→0 as well. Contiguous subtrails again imply exact maximum event. This proves all statements (i),(ii).

## 5. Entire sparse-degree range and integer phases

Suppose d=o(log n), nd=n²p→∞. Define k_n=min{k≥2:μ_k≤1}; it exists for all large n (take k=n or k=ceil(log n) in this sparse setting). For any fixed ε>0 choose k=ceil(ε log n). The bound μ_k≤n(ed/k)^k from k!≥(k/e)^k tends to zero because d/log n→0. Therefore k_n=o(log n).

We also have d/k_n→0. If d→0 this is immediate. If d is bounded below on a subsequence and bounded above, for every fixed k, μ_k∼n d^k/k!→∞, so k_n→∞. If d→∞ and k_n≤C d along a subsequence then (since k_n=o(log n)) the lower bound \(\mu_{k_n}\ge (1-o(1))n(d/k_n)^{k_n}\) using k!≤k^k gives log μ≥log n−O(d)→∞ (if C≤1 this is even stronger). Contradiction. These cases by subsequences exhaust all d. Hence adjacent thresholds k_n+j also satisfy d/(k_n+j)→0 whenever they are ≥2, for each fixed j.

For integers k<n−1 the exact ratio is
\[
 \mu_{k+1}/\mu_k=((n-k-1)p)/(k+1).
\]
At the above adjacent thresholds the ratio tends to zero. Thus μ_{k_n+1}→0; if k_n≥4, μ_{k_n−1}>1 and μ_{k_n−2}→∞. For k_n=3, L≥1 whp because nd→∞ (no-edge probability (1−p)^{n(n−1)/2}→0). At k_n=2 similarly L≥1. Apply (1) at k_n−1,k_n,k_n+1 (and k_n−2 when ≥2) to obtain (2) by difference of successive CDFs. The asserted discrete subsequential phases then follow because adjacent mean ratio→0, and μ_{k_n}≤1<μ_{k_n−1} for k_n≥3. If p=c/n fixed c>0, Stirling at k=(1±ε)log n/loglog n gives log μ_k=log n−k log(k/(ec))+O(log k)+o(1)=(∓ε+o(1))log n, so k_n∼log n/loglog n. This confirms source first-order where applicable and extends fluctuation law across all c.

When n²p bounded, μ_2=(n)_3 p²/2=O(1/n)→0, so no increasing two-edge trail/path whp (two-edge trails are simple). The no-edge probability satisfies (1−p)^{n(n−1)/2}=exp(−n(n−1)p/2)+o(1) since n²p²→0. This establishes the remaining regime, and subsequence arguments cover oscillating n²p. No path count at k=1 is inadvertently treated as a Poisson count of oriented duplicates.

## 6. Temporal arrival-process limit

Fix 2≤k=o(log n), possibly constant. Define p_* as in theorem; then
\[
 \frac{np_*}{k}
 \le (1+o(1)) n^{-1/k},
\]
because k!≤k^k and (n)_{k+1}=n^{k+1}(1+O(k²/n)). Since log n/k→∞, the right side tends to zero. For every fixed real b, p_b=p_*e^{b/k} is below one for large n and np_b/k→0. Exactly μ_k(p_b)=e^b, and a path appears by p_b iff its mark Y≤b. Thus (1) at p_b proves (3), including possibility that no path ever appears (probability tends to zero as b→∞ by this bound).

For the full point process, let f≥0 be any continuous compactly supported function of real mark, with support in (−∞,b] for a fixed b. For each oriented path independently introduce an auxiliary uniform V_P independent of all edge labels. Retain a path if it is increasing in the full ordering, its mark Y lies in the support band, and \(V_P\le1-e^{-f(Y)}\). Conditional on all edge labels, the probability no paths are retained is exactly \(\exp(-\sum_P f(Y_P))\), where sum only over actual increasing paths. The retained indicators have the same edge-sharing dependency neighborhoods (auxiliary randomness independent), and are bounded by occurrence at p_b. Thus their b_1,b_2 are no greater than (4),(8) evaluated at p_b and tend to zero because μ=e^b bounded. Their mean is exactly
\[
 \int_{\mathbb R}(1-e^{-f(t)}) e^t\,dt
\]
for all sufficiently large n. Indeed the total expected count of marks ≤t equals μ_k(p_*e^{t/k})=e^t for all t in or below the support, so the expected intensity there is exactly e^t dt. Stein–Chen gives probability of no retained paths tending to exponential minus that mean. Therefore
\[
 E\exp(-\sum_P f(Y_P))
 \longrightarrow
 \exp\left[-\int (1-e^{-f(t)})e^t dt\right].
\]
These Laplace functionals characterize convergence to the locally finite Poisson point process in the vague topology (underlying space R, expected number in every compact uniformly bounded). This proof avoids assuming marks independent of neighboring path success. Repeated-vertex increasing k-trails occurring by p_b have expected O(k²/n)e^b→0, so path and trail mark processes agree on that compact with probability tending to one, establishing both limits.

For fixed k≥2, replace t by k log x in (3) to get Weibull survival. For varying k→∞, equation (3) is naturally a reflected-Gumbel law in logarithmic time (or k(T_k/p_*−1) by first-order expansion on tight marks). It is not the ordinary Gumbel for largest path length, whose lattice fluctuations are (2).

## 7. Scope and limitations

This is a full fluctuation law, count approximation, and first-appearance point process for the strict sublog-degree range of the source's temporal graph model. It does not resolve constant p asymptotically optimal path length, nor claim Poisson at d∼c log n where (8) need not vanish. All first-order prior and shared-edge overlap machinery as cited are credited. Two independent cold mathematical/source audits passed; no accepted result or priority guarantee.
