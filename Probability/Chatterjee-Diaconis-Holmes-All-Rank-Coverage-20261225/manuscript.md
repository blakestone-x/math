# Uniform leave-one-out coverage for every k-th nearest-neighbour rank: distribution-free rank-adaptive maximal bounds

Candidate extension for independent mathematical review, 25 December 2026. This is a companion to the first-nearest-neighbour Aldous conjecture proof [2]; it is not counted as a second resolution of that original conjecture. Internal proof checks are not external referee acceptance or settled research priority.

## Abstract

For an iid sample in an arbitrary metric probability space, compare the empirical leave-one-out distribution of k-th-nearest-neighbour distances with the random conditional population distribution of a new observation's k-th-nearest-neighbour distance to the sample. We establish a finite-sample, distribution-free expected squared supremum bound $O(k/n)$ for any individual rank $k$, uniform over all radii, and $O(K(1+\log H)/n)$ simultaneously over any prescribed set of $H$ ranks contained in $\{1,\ldots,K\}$. In particular simultaneous ranks $k\le K$ cost $O(K\log(K+1)/n)$. The proof strengthens the paired-colour method of the first-neighbour result: group all low neighbourhood degrees into one prefix, decouple matching pairs once for that prefix, then apply independent-sign interval maxima and a finite rank union. The high-degree remainder is exponentially small because the number of red neighbours in a balanced matching representation is a sum of independent fair signs plus complete matched pairs. This extends the uniform statistical guarantee to choosing both radius and neighbour rank after observing the same sample. The rank dependence cannot be removed entirely, even for a two-point probability space. No optimal growing-rank rate or exponential tail for the original estimator is asserted.

## 1. Statement and previous bounds

Let $(S,d)$ be a metric probability space with law $\mu$, with all distances and coverage events jointly measurable; the Borel setting of a separable metric space suffices. Let $X_1,\ldots,X_n$ be independent with law $\mu$. For $1\le k\le n$ and radius $r\ge0$, define
\[
U_{n,k}(r)=\left\{x:\sum_{j=1}^n1_{\{d(x,X_j)\le r\}}\ge k\right\},
\quad
W_{n,k}(r)=\sum_{i=1}^n1_{\{\sum_{j\ne i}1_{\{d(X_i,X_j)\le r\}}\ge k\}}.
\]
Duplicates are counted with their sample multiplicity. In particular, when $k=n$ the leave-one-out count is zero. The same definitions work for any jointly measurable finite nonnegative, not necessarily symmetric dissimilarity $d(x,y)$; no geometric inequality is used below.

**Theorem 1.** There is an absolute finite constant $C$ such that for every $n\ge1$, $1\le K\le n$, and every nonempty deterministic rank set $\mathcal K\subseteq\{1,\ldots,K\}$ of cardinality $H$,
\[
\mathbb E\left[\max_{k\in\mathcal K}\sup_{r\ge0}
   |W_{n,k}(r)/n-\mu(U_{n,k}(r))|^2\right]
\le \min\left\{1,\frac{C K(1+\log H)}{n}\right\}.            \tag{1}
\]
Thus $H=1$ with $K=k$ gives a bound $Ck/n$ uniform in radius for each single rank; all $k\le K$ gives $CK(1+\log K)/n$. The logarithm is natural. The deterministic rank set may be chosen before observing data; since the resulting bound is simultaneous, any data-dependent choice of rank within that set and radius inherits it. It is particularly useful when $K=K(n)=o(n/\log n)$, as the simultaneous squared error then tends to zero.

Chatterjee, Diaconis and Holmes [1, §2.5.2, Theorem 2.14 and following Remark] establish the pointwise radius bound for $k=1$ and explicitly ask the uniform-in-radius $O(1/n)$ question attributed to Aldous. The companion [2] gives a candidate complete answer using a balanced-colour maximal inequality. The present theorem is a rank generalization of that method, not a new attribution claim about the first-neighbour result.

In fact the general stability inequality [1, Theorem 1.1] directly gives fixed-radius bounds for every rank, and we record this prior implication to avoid overstating the distinction. Fix a radius and let $p_x=\mu\{y:d(x,y)\le r\}$. Deletion of one specified sample point changes membership in a k-covered set only when exactly $k$ of the original points cover $x$ and the specified point is among them. By exchangeability the expected deletion change in mass from a sample of size $s$ is
\[
\delta_s=\frac{k}{s}\int \Pr(\operatorname{Bin}(s,p_x)=k)\,\mu(dx),
\]
interpreted as zero for $k>s$. Thus $\delta_s\le k/s$. Theorem 1.1 of [1], with its variance term at most $1/4$, gives fixed-radius mean square at most
\[
2\delta_n+4(n-1)\delta_{n-1}/n+1/(2n)\le (6k+1/2)/n
\]
for $n\ge3$. Moreover the elementary binomial maximum bound from Stirling's factorial bounds, $\sup_{0\le p\le1}\Pr(\operatorname{Bin}(s,p)=k)\le C'\sqrt{s/(k(s-k))}$ for $1\le k<s$, shows an $O(\sqrt{k}/n)$ prior pointwise bound when $k\le n/2$ (finitely many $n<4$ are harmless). This sharper pointwise bound does not give the squared-supremum bound (1). The object estimated in both [1] and (1) is random population coverage conditional on the sample, not its unconditional expectation.

## 2. Deterministic finite balanced-colour theorem

Let $N=2n$ and give each vertex $i\in[N]$ an ordered list of all other vertices. For a totally ordered parameter $r$, take the prefix $A_i(r)$ of degree $D_i(r)$, nondecreasing in $r$. Across all rows there are finitely many distinct prefix configurations; maxima are over those configurations. Degrees may be skipped, so tied distances are permitted. Draw a uniform balanced red/blue colouring, sign $\sigma_i=+1$ on red and $-1$ on blue. Write
\[
F_k(r)=\sum_{i=1}^N \sigma_i\,1_{\{\#\{j\in A_i(r):\sigma_j=+1\}<k\}} .
\]
We prove
\[
\left\|\max_{k\in\mathcal K}\sup_r |F_k(r)|\right\|_2
\le C_0\sqrt{N K(1+\log H)}.                                \tag{2}
\]
No restriction on the number of tied configurations, incoming degree, symmetry of lists, or underlying geometry is imposed.

Use the same representation as [2]: choose a uniform perfect matching $M$, then independently flip a fair sign on each matching pair, one endpoint positive, one negative. The resulting distribution is uniform balanced because it is invariant under all permutations and exactly $n$ vertices are red.

We establish two auxiliary estimates, then apply a grouped-prefix and large-degree decomposition.

### 2.1. Interval sign maxima for finitely many ranks

Suppose first that $J_1,\ldots,J_L$ are deterministic intervals in the finite ordered parameter set and $\xi_1,\ldots,\xi_L$ independent fair signs. The process $\sum_i\xi_i1_{\{r\in J_i\}}$ is the difference of two cumulative sign sums ordered by the starts and ends of the intervals (omit missing endpoints or empty intervals). Breaking tied starts and ends arbitrarily makes every actual cumulative sum one of the partial sums of a deterministic order. Each has maximal $L^2$ norm at most $2\sqrt L$ by Doob. Thus the interval process has supremum norm at most $4\sqrt L$ in $L^2$.

Now suppose we have $L$ signed terms, grouped into matching pairs, each using a fair independent pair sign or its negative, and at most two terms per pair (one of each orientation). Each term has a possibly different deterministic interval $J_{i,k}$ for each $k\in\mathcal K$. For one rank $k$, split the two deterministic reference endpoints into two classes of sizes $L_0,L_1$ with at most one term per pair in each. Minkowski and the preceding Doob bound give
\[
\left\|Q_k\right\|_2\le4(\sqrt{L_0}+\sqrt{L_1})
\le4\sqrt{2L},\quad
Q_k=\sup_r\left|\sum_{i=1}^L\pm\xi_{M(i)}1_{\{r\in J_{i,k}\}}\right|.
\]
If $L=0$ the result is zero. Changing any one pair sign changes the entire signed sum by at most 4 at any $r$, hence changes $Q_k$ by at most 4. There are at most $L$ relevant independent pair signs. McDiarmid's bounded-difference inequality gives
\[
\Pr\{Q_k>4\sqrt{2L}+t\}\le e^{-t^2/(8L)}.
\]
This inequality holds for every deterministic interval family, with no assumption about their joint dependence across ranks. The union bound over $H$ ranks and integration of the squared positive-part tail yields
\[
\left\|\max_{k\in\mathcal K}Q_k\right\|_2
\le4\sqrt{2L}+\sqrt{8L(1+\log H)}
\le B\sqrt{L(1+\log H)}, \quad B=4\sqrt2+\sqrt8.             \tag{3}
\]
Indeed, integrate $\min\{1,H e^{-u/(8L)}\}$ on $u\ge0$ and split at $8L\log H$. Minkowski then adds the deterministic first term. This is the only cost for multiple ranks; for $H=1$ one can use just the Doob estimate.

### 2.2. Decoupling and exceptional partner counts

For an integer $t\in[1,N-1]$, let $A_{i,t}$ denote the first $t$ vertices of row $i$ and call $i$ good at $t$ if its own matching partner is not in $A_{i,t}$, otherwise bad at $t$. Let $M_t$ be the number of bad vertices. Regardless of the lists,
\[
\mathbb E M_t=Nt/(N-1)\le2t,\qquad
\mathbb E M_t^2\le N\mathbb E M_t\le2Nt.                    \tag{4}
\]
This is sufficient here; the stronger bound for fixed small degrees in [2] is unnecessary.

For a fixed $t$, condition on the matching and tag matching edges independently with probability $q=1/(t+1)$. A good vertex has its own matching edge distinct from all those containing members of $A_{i,t}$. Let $b_i$ be the number of distinct matching edges met by $A_{i,t}$ (complete matched pairs are allowed), so $b_i\le t$. Retain that good term provisionally if its own edge is tagged and all its $b_i$ neighbour edges are untagged. Its retention probability is $\beta_i=q(1-q)^{b_i}\ge\alpha_t=q(1-q)^t$. Independently thin the retained term with probability $\alpha_t/\beta_i$; the thinning coins are independent of all orientations and tags, with parameters determined by the fixed matching. Now every good term has exactly the same retention probability $\alpha_t$, satisfying
\[
\alpha_t^{-1}=(t+1)(1+1/t)^t\le e(t+1).                  \tag{5}
\]
The extra thinning is needed because different prefixes can contain different numbers of complete pairs.

For any deterministic class of good contributions whose activation depends only on colours in $A_{i,t}$, write $G_k(r)$ for the original sum and $G'_k(r)$ for the retained sum. Conditional on matching and all edge orientations, expectation over tags/thinning equals $\alpha_t G_k(r)$ simultaneously for all $r,k$. Jensen's inequality for the squared supremum norm gives, conditional on matching,
\[
\mathbb E_\sigma\left[\max_k\sup_r|G_k(r)|^2\right]
\le\alpha_t^{-2}\mathbb E_{\sigma,\mathrm{tags},\mathrm{thin}}
                 \left[\max_k\sup_r|G'_k(r)|^2\right].       \tag{6}
\]
Instead condition on matching, tags, thinning and all untagged edge orientations. Every retained activation that depends only on colours in $A_{i,t}$ is now a deterministic function of $r,k$. If for each rank its parameter support is an interval, (3) applies to the remaining tagged pair signs. The resulting conditional squared bound is $B^2 L(1+\log H)$, where $L$ is any bound on the number of retained vertices that can contribute for at least one rank and radius, determined by the conditioning. No independent retention events between vertices are required.

For high degrees, the following uniform activation estimate will be used for both classes. Conditional on any matching, if a prefix has $d$ neighbours and contains $a$ complete matched pairs, the number of red neighbours has the law
\[
R_{i,d}\ \overset{\mathrm{law}}{=}\ a+\operatorname{Bin}(d-2a,1/2). \tag{7}
\]
Each complete pair contributes exactly one red; each incomplete pair contributes an independent fair Bernoulli. This remains true if one of the incomplete pairs is the vertex's own pair (the bad class). If $d>4K$, then either $a\ge K$, making $R_{i,d}<K$ impossible, or $d-2a>0$. In the latter case the mean of (7) is $d/2$, and $R_{i,d}<K$ is a downward deviation of at least $d/4$. Hoeffding's inequality in the independent Bernoulli variables yields
\[
\Pr(R_{i,d}<K\mid M)\le
\exp\left(-\frac{2(d/4)^2}{d-2a}\right)
\le e^{-d/8}.                                               \tag{8}
\]
This bound does not assume the prefix contains distinct matching edges.

## 3. Grouped low-degree block

Set $D=\min\{N-1,4K\}$; $D\ge1$ since $N\ge2$. Define
\[
F_k^{\mathrm{low}}(r)=\sum_i\sigma_i
1_{\{D_i(r)\le D,\ R_i(r)<k\}},
\qquad R_i(r)=\#\{j\in A_i(r):\sigma_j=+1\}.
\]
All degrees up to $D$ are treated together. Classify vertices by goodness/badness at the single prefix length $D$; this classification is independent of the radius. For the good part use (5)–(6) with $t=D$. Under conditioning on the untagged orientations, every $R_i(r)$ with $D_i(r)\le D$ is known for retained vertices. The event $D_i(r)\le D,\ R_i(r)<k$ is the intersection of two initial intervals in the ordered parameter set: both degree and red count are nondecreasing. Consequently it is one deterministic interval for each $i,k$, even when there are tied thresholds. The crucial grouping means we pay only once for decoupling all low-degree prefixes, rather than summing each individual degree's bound.

The number $L$ of retained good vertices has expectation at most $N\alpha_D$, conditional on the matching, irrespective of their activations. Equations (3), (5) and (6) therefore give
\[
\left\|\max_k\sup_r|G_k^{\mathrm{low}}(r)|\right\|_2
\le B\sqrt{eN(D+1)(1+\log H)}.                            \tag{9}
\]
For the bad part its supremum over all ranks and radii is at most $M_D$ deterministically. Thus (4) gives
\[
\left\|\max_k\sup_r|B_k^{\mathrm{low}}(r)|\right\|_2\le\sqrt{2ND}. \tag{10}
\]
These inequalities are valid also when $D=N-1$, in which case all vertices are bad at $D$ and the good part is zero.

## 4. Large-degree remainder

For each $d>D$, define
\[
F_{k,d}(r)=\sum_i\sigma_i1_{\{D_i(r)=d,\ R_{i,d}<k\}},
\qquad R_{i,d}=\#\{j\in A_{i,d}:\sigma_j=+1\}.
\]
The degree interval $J_{i,d}=\{r:D_i(r)=d\}$ is deterministic (possibly empty). When $d>D$ exists, necessarily $D=4K$ and $d>4K$, so (8) applies. Classify goodness at prefix length $d$ and for the good part repeat the decoupling with $t=d$. Under conditioning, each term has interval $J_{i,d}$ for ranks $k>R_{i,d}$ and the empty interval otherwise. We may count as $L$ only those retained vertices with $R_{i,d}<K$, as no other vertex can contribute. Retention depends solely on the matching, tag and thinning coins, independent of orientations. By (8), conditional on matching the expected number of these terms is at most $N\alpha_d e^{-d/8}$. Thus (3), (5), (6) give
\[
\left\|\max_k\sup_r|G_{k,d}(r)|\right\|_2
\le B\sqrt{eN(d+1)(1+\log H)}\,e^{-d/16}.                 \tag{11}
\]
For the bad part, let $T_d=\sum_{i:\mathrm{bad\ at}\ d}1_{\{R_{i,d}<K\}}$. The supremum over ranks and radii is at most $T_d$. Since $T_d^2\le M_d T_d$, (8) gives $\mathbb E(T_d^2\mid M)\le M_d^2 e^{-d/8}$. Combining (4) yields
\[
\left\|\max_k\sup_r|B_{k,d}(r)|\right\|_2\le\sqrt{2Nd}\,e^{-d/16}. \tag{12}
\]
This does not assume independence between bad vertices.

Finally sum (9)–(12) using the pointwise triangle inequality and Minkowski. Both $D\le4K$ and $D+1\le5K$, and
\[
\sum_{d\ge0}\sqrt{d+1}\,e^{-d/16}<\infty
\]
(for instance it is bounded by $(1-e^{-1/16})^{-2}$). Since $K\ge1$, these estimates imply (2) with an explicit finite absolute $C_0$ by increasing a constant if necessary. All suprema refer to finite ordered configurations; no sample-dependent combinatorial complexity is introduced. The low and high block taggings can be separate auxiliary random experiments because each bound is on the original process's norm and their sum uses Minkowski, not joint tag independence.

## 5. From balanced colours to conditional population coverage

Pool $N=2n$ iid observations and condition on their values, assigning an independent uniform balanced red/blue split. The red group has the law of the original iid sample and the blue group the law of an independent iid ghost sample of size $n$; ordering within groups can be ignored. For each observation $i$ use the row-wise nondecreasing list of dissimilarities to the other observations, excluding only self index and breaking ties by index. All equal-distance neighbours enter the prefix simultaneously. The deterministic balanced-colour theorem applies conditional on this pooled data.

For red $i$, the count of red neighbours in $A_i(r)$ excludes itself. For blue $i$, the red-neighbour count includes all red observations within radius. Consequently, if
\[
\widehat C_k(r)=\frac1n\sum_{j=1}^n1_{\{Y_j\in U_{n,k}(r)\}}
\]
is ghost empirical coverage, then exactly
\[
F_k(r)/n=\widehat C_k(r)-W_{n,k}(r)/n .
\]
By (2),
\[
\left\|\max_{k\in\mathcal K}\sup_r
  |\widehat C_k(r)-W_{n,k}(r)/n|\right\|_2
\le C_0\sqrt{2K(1+\log H)/n}.                              \tag{13}
\]
Conditional on the red sample, for each fixed $k$ the $n$ ghost k-th-neighbour distances are iid real variables with conditional CDF $r\mapsto\mu(U_{n,k}(r))$. DKW–Massart gives conditional failure probability at most $2e^{-2nt^2}$ for each rank's supremum error exceeding $t$. The ghost observations may be dependent across ranks, but this is irrelevant to the union bound. Hence
\[
\Pr\left\{\max_{k\in\mathcal K}\sup_{r\ge0}
 |\widehat C_k(r)-\mu(U_{n,k}(r))|>t\mid X_1,\ldots,X_n\right\}
\le\min\{1,2H e^{-2nt^2}\}.
\]
Integration as before gives the conditional and unconditional squared $L^2$ bound $(1+\log(2H))/(2n)$. Combine with (13) by triangle and Minkowski, and increase the absolute constant to obtain (1). All differences are bounded by 1, giving the stated minimum. Suprema are measurable via right continuity of the finite empirical and conditional distance CDFs, using rational radii. The method requires no non-atomicity or Euclidean assumptions.

## 6. Why some rank dependence is necessary

The theorem does not assert its dependence on $K$ is sharp. However the original first-neighbour universal constant cannot hold uniformly over all individual growing ranks, even if $k<n$ and the metric space has just two points.

Take $n=2k$, $k\ge1$, and two distinct points at distance 1 with equal probability. At radius zero, on the event that each point occurs exactly $k$ times, population k-coverage is 1 and every leave-one-out observation has only $k-1$ other observations at the same location. Thus the leave-one-out k-coverage is zero and the squared error equals 1. Therefore
\[
\mathbb E\sup_r |W_{2k,k}(r)/(2k)-\mu(U_{2k,k}(r))|^2
\ge \binom{2k}{k}4^{-k}\sim 1/\sqrt{\pi k}.
\]
This rules out an absolute $c/n$ bound for all $k\le n-1$ along $n=2k$ with $k\ge2$. The example concerns the error for a genuine current sample, not an artificial point-counting convention. A lower bound matching the general estimate (1) for an intermediate growing-rank regime is not established.

## 7. Prior work and limits

The first-neighbour uniform conjecture appears exactly in [1, §2.5.2, following Theorem 2.14, printed p.26]. The paired-colour first-neighbour proof [2] is credited in full, including the random matching, pair tagging, independent-sign interval decomposition and ghost empirical CDF. The extension here is the grouped low-prefix argument with varying distinct-neighbour edge counts and common thinning, the uniform large-degree bound (8) allowing complete matched pairs, and the multiple-rank supremum. It is not an independent originality claim for the general method used in the first-neighbour companion. Standard Doob, Hoeffding, McDiarmid and DKW inequalities are classical.

The countable discrete case at radius zero is related to cumulative Good–Turing occupancy probability estimation; prior literature on fixed occupancy counts and missing mass includes [1, §2.1], [3] and [4]. We claim no priority on occupancy probability estimates, fixed-radius stability bounds, distribution-dependent k-nearest-neighbour classification or regression bounds, or conformal marginal calibration. The difference here is the simultaneous radii/ranks control of the conditional population coverage of the same full sample on arbitrary metric spaces, without a calibration split or dimension assumptions.

Direct WRS gate (25 December 2026) gave zero for exact arXiv 2508.05901; title/summary nearest neighbor coverage yielded one unrelated greedy edge-cover paper WRS-P007077; full-text nearest neighbor leave one out coverage and nearest neighbor calibration Chatterjee each zero. Internal repository exact 2508.05901 and k-nearest-neighbor calibration queries returned no matches, with broad nearest neighbor coverage unrelated. Direct Hexagon catalog search for k-nearest neighbor coverage returned zero works; broad nearest neighbor returned three unrelated records (tensor spectrum, random band matrix localization, Edwards–Anderson model). Direct EvidencePress structured catalog with 454 paper records returned zero exact matches for k-nearest-neighbor coverage, k-nearest neighbor coverage, nearest-neighbor coverage, nearest neighbor coverage, cascading exclusion and 2508.05901. Explicit ordinary literature searches for k-nearest-neighbour coverage, leave-one-out empirical conditional CDF, uniform radius calibration, Good–Turing occupancy mass and conformal kNN found the first-neighbour question and distinct nearby work, not a matching theorem. These are provisional negative searches. No external review or settled priority is claimed.

The bound concerns mean square of the supremum and the resulting polynomial Markov tail; it does not give an exponential concentration statement for the original estimator. No additional data are needed in the final estimator, as the ghost sample is a proof device.

## References

[1] S. Chatterjee, P. Diaconis, S. Holmes, *Estimating the size of a set using cascading exclusion*, arXiv:2508.05901v4 (27 April 2026; https://arxiv.org/abs/2508.05901), Theorem 1.1, §2.1 and §2.5.2.

[2] Companion candidate manuscript, *Aldous's uniform nearest-neighbor coverage conjecture: a distribution-free, finite-sample theorem by paired-color interval decoupling*, 25 December 2026, exact reviewed manuscript SHA-256 44bc86e1ab93f893fd5a5cbc278f0fd3522c3130782c3a1d638ae98697128a34. The original first-neighbour proof and its independent audit are separate artifacts.

[3] A. Painsky, *Convergence Guarantees for the Good-Turing Estimator*, Journal of Machine Learning Research 23(279), 1–37 (2022), https://www.jmlr.org/papers/v23/21-1528.html.

[4] A. Ben-Hamou, S. Boucheron, M. I. Ohannessian, *Concentration inequalities in the infinite urn scheme for occupancy counts and the missing mass, with applications*, Bernoulli 23(1), 249–287 (2017).

[5] J. L. Doob, *Stochastic Processes*, Wiley (1953).

[6] W. Hoeffding, *Probability inequalities for sums of bounded random variables*, J. Amer. Statist. Assoc. 58 (301), 13–30 (1963).

[7] C. McDiarmid, *On the method of bounded differences*, in Surveys in Combinatorics 1989, Cambridge University Press, 148–188.

[8] A. Dvoretzky, J. Kiefer, J. Wolfowitz, *Asymptotic minimax character of the sample distribution function and of the classical multinomial estimator*, Ann. Math. Statist. 27, 642–669 (1956).

[9] P. Massart, *The tight constant in the Dvoretzky–Kiefer–Wolfowitz inequality*, Ann. Probab. 18, 1269–1283 (1990).
