# Aldous's uniform nearest-neighbor coverage conjecture: a distribution-free, finite-sample theorem by paired-color interval decoupling

**Candidate manuscript for independent mathematical audit.** 25 December 2026. No external referee acceptance or settled research priority is claimed.

## Abstract

Chatterjee, Diaconis and Holmes, in *Estimating the size of a set using cascading exclusion* (arXiv:2508.05901v4, §2.5.2), prove a pointwise mean square bound for the difference between the empirical leave-one-out nearest-neighbor distance distribution and the population coverage function of a sample. The subsequent Remark attributes to David Aldous the open conjecture that the expected squared supremum over all radii is $O(1/n)$, with a universal constant independent of the metric space, sampling law and sample size. We establish that entire conjecture. The key is a distribution-free maximal inequality for a deterministic ordered family of directed neighborhoods, colored by a uniform balanced red/blue split. Conditioning on a random perfect matching converts the balanced colors into independent pair orientations. A randomized partition of the pairs decouples the color of a vertex from its first $d$ neighbors, leaving an independent-sign interval process; the cost of decoupling is polynomial in $d$, while survival without a red neighbor costs $2^{-d}$. The exceptional terms where the matched partner itself is a neighbor are controlled by exact perfect-matching second moments. A ghost sample and the ordinary empirical CDF inequality finish the proof.

## 1. The precise theorem and source question

Let $(S,d)$ be a metric probability space, with probability law $\mu$, and let $X_1,\ldots,X_n$ be independent samples with law $\mu$. As usual, the distances and coverage events considered are assumed measurable (in particular this holds for Borel sampling on separable metric spaces). Define, for all $r\ge0$,
\[
 U_n(r)=\bigcup_{j=1}^n\{x:d(x,X_j)\le r\},\qquad
 W_n(r)=\sum_{i=1}^n 1_{\{\min_{j\ne i}d(X_i,X_j)\le r\}} .
\]
For $n=1$ the empty minimum has value $+\infty$. No nonatomicity, distinct-distance condition, dimension bound, compactness, or uniform ball-mass assumption is imposed.

**Theorem 1 (uniform coverage).** There is a finite absolute constant $C$ such that for all $n\ge1$,
\[
 \mathbb E\left[\sup_{r\ge0}
 \left|\frac{W_n(r)}n-\mu(U_n(r))\right|^2\right]\le \frac{C}{n}.
\tag{1}
\]
For example $C=100000$ suffices in the estimates below; no optimization of the constant is asserted.

The primary source is Chatterjee--Diaconis--Holmes [1], latest version v4, dated 27 April 2026. Theorem 2.14 on printed pp.25--26 states the pointwise $7/n$ bound, with precisely these definitions (closed balls, leave-one-out nearest neighbor). The subsequent Remark on printed p.26 explicitly identifies the supremum version (1) as Aldous's conjecture and an open problem. Our theorem answers the unmodified supremum question; no claim is made of preserving their sharper pointwise constant.

We prove a purely finite combinatorial inequality, which also applies to directed neighborhood systems with arbitrary distinct or tied lengths.

## 2. A balanced-color maximal inequality

Let $N=2n$, $V=\{1,\ldots,N\}$. For each $i$, prescribe a list of the other $N-1$ vertices, in an arbitrary deterministic order. Let $A_i(r)$ denote a prefix of this list, with the prefix length $D_i(r)$ nondecreasing in $r$ and with each attained degree occupying a deterministic interval of the totally ordered parameter set. This includes any row-wise distances sorted by distance and then index in case of a tie. In the metric application the interval is left-closed and right-open, possibly empty or unbounded. All statements can be interpreted on the finite ordered set of distinct neighborhood configurations, so no continuity assumptions on the abstract parameter are needed.

Choose a uniformly random $n$-subset of $V$ to be red, and the other $n$ vertices blue. Write $\sigma_i=+1$ for red and $-1$ for blue, and define
\[
 F(r)=\sum_{i=1}^N \sigma_i\,1_{\{\sigma_j=-1\;\forall j\in A_i(r)\}} .
\]
**Theorem 2 (deterministic balanced-color bound).** Uniformly in the prescribed lists and nested prefixes,
\[
 \left\|\sup_r |F(r)|\right\|_{L^2}\le C_0\sqrt{N}
\tag{2}
\]
for an absolute $C_0$. We may take
\[
 C_0=\frac{\sqrt{32 e}+\sqrt2}{(1-2^{-1/2})^2}<126 .
\tag{3}
\]

### 2.1. Matching representation and degree stratification

Draw a uniform perfect matching $M$ of $V$. Independently for each matching edge, orient its colors with a fair independent coin, assigning one endpoint red and the other blue. This gives exactly a uniform balanced red set: the distribution is invariant under every permutation of $V$ and has precisely $n$ red vertices.

For $0\le d\le N-1$, write $A_{i,d}$ for the first $d$ vertices on the list of $i$, and $J_{i,d}$ for the parameter interval on which $D_i(r)=d$ (possibly empty). Define
\[
 H_{i,d}=\prod_{j\in A_{i,d}}1_{\{\sigma_j=-1\}},\qquad
 F_d(r)=\sum_i\sigma_i H_{i,d}1_{\{r\in J_{i,d}\}}.
\]
An empty product is one. Then $F=\sum_d F_d$ identically. Every sample path has finitely many configurations and all suprema below are finite maxima over those configurations.

Fix $d$ and the matching temporarily. Classify $i$ as **bad** if its matched partner lies in $A_{i,d}$. Otherwise it is **good**. If $A_{i,d}$ contains both endpoints of any matching edge, then $H_{i,d}=0$ deterministically; ignore such vertices in both classes. A remaining good vertex has its $d$ list vertices in $d$ distinct matching edges different from the edge containing $i$.

Let $G_d(r)$ and $B_d(r)$ be the two class contributions, so that $F_d=G_d+B_d$.

### 2.2. Good contribution: random partition and interval maximal inequality

For a fixed $d$, independently of all orientations and matching, tag each matching edge with probability $q=1/(d+1)$ (take $q=1$ for $d=0$). For each remaining good vertex $i$ retain its term if its own matching edge is tagged and all $d$ matching edges of $A_{i,d}$ are untagged. This retention probability is exactly
\[
 \alpha_d=q(1-q)^d
\]
for $d\ge1$, and $\alpha_0=1$. In particular,
\[
 \alpha_d^{-1}\le e(d+1)
\tag{4}
\]
since $(1+1/d)^d\le e$.

Write $G_d^{\rm tag}(r)$ for the retained sum. Conditional on $M$ and all the orientations, each original term has the same retention probability; linearity gives, simultaneously in $r$,
\[
 G_d(r)=\alpha_d^{-1}\mathbb E_{\rm tag}G_d^{\rm tag}(r).
\]
Jensen's inequality for the squared supremum norm gives
\[
 \mathbb E_\sigma\sup_r|G_d(r)|^2
 \le \alpha_d^{-2}\mathbb E_{\sigma,\rm tag}\sup_r |G_d^{\rm tag}(r)|^2.
\tag{5}
\]
All expectations in (5) are initially conditional on $M$.

Now condition on $M$, the tags and every orientation on untagged edges. For retained terms, $H_{i,d}$ is then a deterministic zero or one, and $J_{i,d}$ is deterministic. Only the orientations of tagged matching edges remain random, independently and fairly. Thus the retained sum is a sum of independent pair signs times fixed interval indicators, except that the two endpoints of one tagged pair may both appear, with opposite signs.

We record the elementary estimate used at this point. If $\xi_1,\ldots,\xi_m$ are independent fair signs and $J_1,\ldots,J_m$ are deterministic intervals in a finite totally ordered parameter set, then
\[
 \left\|\sup_r\left|\sum_{\ell=1}^m\xi_\ell 1_{\{r\in J_\ell\}}\right|\right\|_2
 \le 4\sqrt m .
\tag{6}
\]
Indeed, discard empty intervals. At any parameter the sum is the sum of signs whose intervals have begun minus the sum of signs whose intervals have ended. Order independently the interval starts and ends (break ties arbitrarily). Each cumulative sequence is a partial-sum martingale of independent signs in a deterministic order, and its maximal absolute value has $L^2$ norm at most $2\sqrt m$ by Doob's inequality. Intervals with no observed end can be omitted from the end sum. Minkowski gives (6); tied starts/ends only restrict the set of partial sums.

Choose one deterministic endpoint of each matching edge as the positive orientation reference and the other as the negative reference. Split the retained nonzero terms into these two reference classes. Each class contains at most one term for any matching edge, so (6) applies separately (the deterministic minus sign for the second class is harmless). If $L_0,L_1$ are their respective counts, the conditional maximal norm is at most
\[
 4(\sqrt{L_0}+\sqrt{L_1})\le4\sqrt{2L},
 \quad L=L_0+L_1 .
\]
Consequently the conditional squared maximal norm is at most $32L$.

For each good vertex, the retention event has probability $\alpha_d$ and, conditional on retention, the $d$ distinct neighbor-edge signs are fair independent, so the probability that every listed neighbor is blue is $2^{-d}$. Therefore $\mathbb E_{\rm tag,\sigma}L\le N\alpha_d 2^{-d}$. The independence of the retained own-edge signs is used only after conditioning, and no independence between different vertex retention events is necessary. Combining this calculation with (5) proves, for each fixed matching and hence unconditionally,
\[
 \left\|\sup_r |G_d(r)|\right\|_2
 \le \sqrt{32N\,2^{-d}/\alpha_d}
 \le\sqrt{32 eN(d+1)2^{-d}}.
\tag{7}
\]

### 2.3. Bad contribution: the matched partner exception

For $d=0$ no vertex is bad. Fix $d\ge1$ and let
\[
 M_d=\#\{i:\ M(i)\in A_{i,d}\},
\]
where $M(i)$ is the partner of $i$. This random variable depends only on the matching, not its orientations. A remaining bad vertex has the partner of $i$ among its $d$ distinct neighbors and the other $d-1$ neighbors in distinct matching edges. (If two of the latter formed a matching pair, the term would be zero and was ignored.) Thus, conditional on the matching, its activation probability $\Pr(H_{i,d}=1\mid M)$ is exactly $2^{-d}$, since all $d$ neighbor colors are specified on different independent matching edges. For ignored vertices this probability is zero.

Set $T_d=\sum_{i\ {\rm bad}}H_{i,d}$. We have $\sup_r|B_d(r)|\le T_d\le M_d$, and therefore
\[
 \mathbb E_\sigma\!\left[\sup_r|B_d(r)|^2\mid M\right]
 \le \mathbb E_\sigma[T_d^2\mid M]
 \le M_d\mathbb E_\sigma[T_d\mid M]
 \le M_d^2\,2^{-d}.
\tag{8}
\]
Here $T_d$ includes all bad vertices, even those with empty parameter intervals; this can only enlarge the upper bound.

A simple exact matching estimate is
\[
 \mathbb E_M M_d^2\le4d^2+4d .
\tag{9}
\]
For its proof, $\mathbb E M_d=Nd/(N-1)\le2d$. In the ordered factorial moment $\mathbb E M_d(M_d-1)$, split the ordered distinct vertices $i,j$ according to whether they are matched to one another. In that case the event requires $j\in A_{i,d}$ and $i\in A_{j,d}$, and there are at most $Nd$ ordered choices. Each specified partner edge occurs with probability $1/(N-1)$, for a total at most $2d$. Otherwise the two partner edges are disjoint. There are at most $d^2$ choices of the two partners for each ordered $i,j$, each possible specified pair of disjoint matching edges occurs with probability $1/[(N-1)(N-3)]$ when $N\ge4$; impossible overlapping pairs contribute zero. The resulting total is at most $Nd^2/(N-3)\le4d^2$. Adding the diagonal expectation proves (9). For $N=2$, direct inspection gives $M_0=0$, $M_1=2$, satisfying the same bound.

From (8)--(9) it follows that
\[
 \left\|\sup_r|B_d(r)|\right\|_2
 \le 2\sqrt{(d^2+d)2^{-d}}
 \le 2(d+1)2^{-d/2}.
\tag{10}
\]
The same upper bound is valid at $d=0$.

### 2.4. Sum over degrees

Minkowski, (7), and (10) give
\[
\begin{split}
 \left\|\sup_r|F(r)|\right\|_2
 &\le \sum_{d=0}^{N-1}\bigl(
 \sqrt{32eN}\sqrt{d+1}\,2^{-d/2}+2(d+1)2^{-d/2}\bigr)\\
 &\le \bigl(\sqrt{32e}+\sqrt2\bigr)\sqrt N
 \sum_{d=0}^\infty(d+1)2^{-d/2}\\
 &= C_0\sqrt N .
\end{split}
\]
Here $N\ge2$, $\sqrt{d+1}\le d+1$, and the geometric power-series sum is $(1-2^{-1/2})^{-2}$. This establishes (2)--(3). The proof was conditional on arbitrary deterministic lists, not any stochastic or geometric structure of the neighborhoods. In particular even hub vertices with large incoming degrees cause no problem; the retained signs are decoupled at the level of matching pairs rather than by an assumed local-degree dependency graph.

## 3. Ghost-sample proof of Theorem 1

Take independent samples $X_1,\ldots,X_n$ and $Y_1,\ldots,Y_n$ from $\mu$. Equivalently take $2n$ independent pooled observations $Z_1,\ldots,Z_{2n}$ and a uniformly balanced random red/blue split independent of the observations; conditional on every fixed choice of labels, the two groups are independent $\mu^n$ samples. Order within groups is irrelevant.

Condition on the pooled observations and use the lists sorted by increasing rowwise distance (excluding the index itself, not excluding duplicate locations), breaking ties by index. At radius $r$ take precisely the other indices of distance at most $r$. These are prefixes; all tied indices are included simultaneously. As $r$ increases each attained degree occupies a half-open interval, and any skipped degree interval is empty.

Let $I_R(r)$ count red indices with no other red index within radius $r$, and $I_B(r)$ count blue indices with no red index within radius $r$. Then the process of Theorem 2 satisfies
\[
 F(r)=I_R(r)-I_B(r).
\]
The leave-one-out covered count is $W_n(r)=n-I_R(r)$. Define the ghost coverage empirical distribution
\[
 \widehat C_n(r)=\frac1n\sum_{j=1}^n1_{\{Y_j\in U_n(r)\}}
              =1-I_B(r)/n .
\]
Consequently
\[
 F(r)/n=\widehat C_n(r)-W_n(r)/n.
\tag{11}
\]
By (2), uniformly conditional on all pooled observations and hence also unconditionally,
\[
 \left\|\sup_r|\widehat C_n(r)-W_n(r)/n|\right\|_2
 \le C_0\sqrt{2/n}.
\tag{12}
\]

Conditional on $X_1,\ldots,X_n$, the ghost distances
\[
 \min_i d(Y_j,X_i),\quad j=1,\ldots,n
\]
are iid real random variables with CDF $r\mapsto\mu(U_n(r))$. Their empirical CDF is $\widehat C_n(r)$. The Dvoretzky--Kiefer--Wolfowitz inequality with Massart's constant [2,3] gives, conditional on the red sample,
\[
 \Pr\!\left(\sup_{r\ge0}|\widehat C_n(r)-\mu(U_n(r))|>t
 \mid X_1,\ldots,X_n\right)\le 2e^{-2nt^2}.
\]
Integrating the tail (equivalently $\mathbb E Q^2=\int_0^\infty \Pr(Q>\sqrt s)\,ds$) gives the squared $L^2$ bound $1/n$. No continuity of the conditional CDF is needed. The radial supremum can also be taken over nonnegative rational numbers by right-continuity of closed-ball coverage CDFs and empirical CDFs, ensuring measurability in the usual setting.

Apply the pointwise triangle inequality and Minkowski to (12) and this conditional empirical-CDF bound. We obtain
\[
 \left\|\sup_{r\ge0}|W_n(r)/n-\mu(U_n(r))|\right\|_2
 \le \frac{\sqrt2 C_0+1}{\sqrt n}.
\tag{13}
\]
The square of the numerator is less than $100000$ by (3), proving Theorem 1.

For $n=1$, the same argument works with the empty minimum convention, but the trivial bound by one is sufficient as well. No assumption about the absence of atoms is used at any step. All constants are finite-sample, distribution-free and independent of the number of distinct pooled distances.

## 4. Consequences and limitations

The original statistical calibration interpretation in [1] now has a uniform mean square bound over all radius thresholds, including a threshold chosen after examining the sample. Markov's inequality yields, for every $0<\delta<1$,
\[
 \Pr\!\left(\sup_{r\ge0}|W_n(r)/n-\mu(U_n(r))|>
 \sqrt{C/(n\delta)}\right)\le\delta .
\]
This is a polynomial-tail consequence, not a claim of a DKW sub-Gaussian tail for the leave-one-out estimator itself. The ghost empirical CDF is only a proof device, not an additional required sample in the final estimator. The theorem establishes the order conjecture without attempting the optimal universal constant or any stronger concentration-rate question.

The finite balanced-color lemma applies to arbitrary directed rowwise nested neighborhoods and does not require the metric triangle inequality; this is why the conjecture can be answered uniformly for metric spaces of arbitrary dimension and arbitrary sampling laws. The proof is elementary apart from standard Doob and DKW inequalities. Neither independent expert review nor formal proof verification has yet occurred; the theorem is presented as a complete candidate argument for independent scrutiny.

## 5. Literature and priority screen

The explicit primary problem is [1], arXiv:2508.05901v4, §2.5.2, Theorem 2.14 and subsequent Remark, printed pp.25--26. The quoted source is used solely to identify the statement; standard inequalities are credited below. Direct full-text WRS index query (12,635 paper versions, 25 December 2026) returned zero page and version matches for the conjunctions '2508 05901', 'cascading exclusion', 'nearest neighbor coverage aldous', and 'chatterjee aldous coverage'. The existing research repository search for 'cascading exclusion nearest coverage Chatterjee Aldous' returned no entries. The direct Hexagon search returned 0 works for each of '2508.05901', 'cascading exclusion' and 'nearest-neighbor coverage'; the broader 'Aldous' query gave six unrelated works. Evidence Press's directly fetched structured catalog (454 papers) had zero textual matches for 'cascading exclusion', '2508.05901', 'nearest-neighbor coverage', 'nearest neighbor coverage' and 'chatterjee diaconis holmes'. Searches of the ordinary public literature found the original open-problem statement and adjacent nearest-neighbor statistical work but no matching uniform theorem. This is a negative search, not a claim of established priority.

**References**

[1] S. Chatterjee, P. Diaconis and S. Holmes, *Estimating the size of a set using cascading exclusion*, arXiv:2508.05901v4 (27 April 2026), https://arxiv.org/abs/2508.05901.

[2] A. Dvoretzky, J. Kiefer and J. Wolfowitz, *Asymptotic minimax character of the sample distribution function and of the classical multinomial estimator*, Ann. Math. Statist. 27 (1956), 642--669. DOI: 10.1214/aoms/1177728174.

[3] P. Massart, *The tight constant in the Dvoretzky--Kiefer--Wolfowitz inequality*, Ann. Probab. 18 (1990), 1269--1283. DOI: 10.1214/aop/1176990746.

[4] J. L. Doob, *Stochastic Processes*, Wiley, 1953 (the classical $L^2$ maximal inequality for discrete-time martingales).
