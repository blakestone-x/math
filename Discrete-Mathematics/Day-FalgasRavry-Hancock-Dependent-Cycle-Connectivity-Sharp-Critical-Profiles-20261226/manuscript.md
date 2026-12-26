# Sharp critical-window connectivity profiles on cycles with arbitrary fixed dependence range

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [prior-audit.md](prior-audit.md), [formal-audit.md](formal-audit.md). Frozen pre-status SHA-256 bd76be947dee6fc9cbfb56d249dd85ecef46f78ed76f34943de99ce4d2fed55e. Historical candidate wording describes pre-audit state. Priority provisional; no external peer review or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate, 26 December 2026. Exact asymptotic answer (not exact finite solution) to the cycle part of the Day–Falgas–Ravry–Hancock connectivity program; no external acceptance or first priority claim.

Primary source: A. Nicholas Day, Victor Falgas–Ravry, Robert Hancock, *Long paths and connectivity in 1-independent random graphs*, Random Structures & Algorithms 57 (2020), 1007–1049, DOI 10.1002/rsa.20972, arXiv:1909.13771v2 https://arxiv.org/pdf/1909.13771. Section 11.5, Problems 11.20–11.22 (journal Problem 61 and ensuing higher-dependency/min–max questions), explicitly seeks exact cycle connectivity functions beyond the known n≤5. The source defines k-independence in Definition 1.1 and connectivity lower function in Definition 1.13; it explicitly considers corresponding maximal profile with all edge marginals at most p. Source §8 gives a Markov lower bound for n≥6, and notes finite exact optimization is nonlinear for n≥6. This note gives both exact asymptotic profiles in the entire near-complete critical window p=1−c/n, for every fixed dependency range k, and classifies every possible subsequential limiting law of the number of closed edges. It does not answer the full finite Problems 11.20–11.22.

Prior: general rare-event independent-block/compound-Poisson limits and Poisson approximation are classical. The proof here is elementary and does not claim a new general Poisson approximation theorem; it derives a specific complete limiting set and optimization for the source extremal functions. Independent conventional searches of exact source name, Problem61, cycle f_{1,C_n}, 1-dependent rare-edge compound Poisson and current later work returned source, Falgas–Ravry–Pfenninger's Z²×K_N percolation/long-path theorem (different object), and ordinary dependent percolation sources; not an equivalent near-complete connectivity profile. The public paper text at https://pmc.ncbi.nlm.nih.gov/articles/PMC7702180/ gives journal Problem61 and questions after it. Live repo exact source ID 1909.13771, authors and 1-independent connectivity searched zero at main 2db7925541913395f57e477050afe95bae61ebec before derivation. Not exhaustive priority clearance.

## 1. Statements and definitions

Label the n edges of the simple cycle C_n cyclically. In the source k-independence convention, sets of distinct edges at graph distance at least k (minimum graph distance between endpoint vertices) are independent as random subsets; equivalently on a long cycle, any two edge-index sets with cyclic index distance strictly greater than k are independent. The latter convention follows because two edges with cyclic index distance d≥1 have endpoint distance d−1. For k=1, this means vertex-disjoint edge sets are independent. Throughout k is a fixed nonnegative integer, n→∞, and there is no stationarity or rotation-invariance assumption.

Let f_{k,n}(p) be the infimum connectivity probability among k-independent random spanning subgraphs of C_n with every edge open with probability at least p, and F_{k,n}(p) the supremum among those with every edge open with probability at most p. A cycle spanning subgraph is connected exactly when at most one edge is closed.

**Theorem 1 (complete rare closed-edge law).** Suppose every edge has the same closed marginal q_n, and c_n=n q_n→c∈[0,∞). Over all sequences of k-independent measures, the set of possible weak subsequential limits of the total number of closed edges is exactly
\[
\left\{\operatorname{Law}\left(\sum_{j=1}^{k+1}j P_j\right):
P_j\ \text{independent Poisson}(\lambda_j),\
\lambda_j\ge0,\quad\sum_{j=1}^{k+1}j\lambda_j=c\right\}. \tag{1}
\]
Every member is realizable along the entire sequence by an explicit independent-block construction with exactly the prescribed edge marginals. The approximation to some compound Poisson law from this family with mean c_n is uniform over the measure for bounded c_n, with total variation error O_{k,C}(n^{-1/2}) when c_n≤C and n large. This is a classification of possible limits, not the assertion that every sequence converges without extracting a subsequence.

**Theorem 2 (sharp lower and upper connectivity profiles).** For k=0 standard independent edges give both limits (1+c)e^{-c}. For every fixed k≥1 and c_n=n(1-p_n)→c finite,
\[
\begin{aligned}
f_{k,n}(p_n)&\longrightarrow
\min\{e^{-c/2},(1+c)e^{-c}\},\\
F_{k,n}(p_n)&\longrightarrow
\begin{cases}
(1+c)e^{-c},&0\le c\le1/k,\\
(1+1/k)\exp(-(c+1)/(k+1)),&c\ge1/k.
\end{cases} \tag{2}
\end{aligned}
\]
The infimum is the same for every positive fixed dependency range. There is exactly one positive crossover c*=2.51286... defined by log(1+c*)=c*/2: below it all adjacent pairs synchronize to be worst, above it independent single-edge failures are worst, and exactly at it either realizes the limit. For the maximum, once c>1/k, a nontrivial mixture of singleton and length-(k+1) fully synchronized blocks is better than either pure strategy, in the limiting sense. For c≤1/k independent edges maximize the limit.

The convergence errors in (2) are O_{k,C}(n^{-1/2}+|c_n−c|) when c_n,c≤C. More intrinsically the finite profiles differ from their displayed limiting functions evaluated at c_n by O_{k,C}(n^{-1/2}). Outside the window both profiles tend to1 if c_n→0 and both tend to0 if c_n→∞ (for fixed k), so the critical-window statement describes the entire nondegenerate probability scale. None of these are claims of exact finite n formulas.

## 2. Uniform independent-block reduction

Work first with equal marginal q=q_n. Let X_i=1 if edge i is closed, else0. Assume k≥1 fixed; k=0 follows directly by iid Bernoulli. Choose L=floor sqrt n, and for n sufficiently large split the cyclic ordered edges into retained consecutive intervals of length at most L, with deleted gaps of k consecutive edges between neighboring retained intervals. A concrete procedure: start by deleting k edges, retain next min(L,remaining) edges, delete next min(k,remaining) edges, and repeat to the end, treating a final shorter retained interval if present. If the final retained interval ends against the initial gap, that gap is already k edges long. There are O(n/L+1) gaps, at most k(n/L+2) discarded edges, and no two retained intervals have cyclic index distance ≤k across any intervening full gap. Thus all retained random edge configurations are mutually independent by the source definition, applying independence to one interval and the union of all others inductively. This is stronger than pairwise independence and is needed below.

Write S for total closures and Y_B for closure count in retained interval B. Then
\[
\Pr(S\ne\sum_B Y_B)\le q k(n/L+2),\qquad
\mathbb E S-\sum_B\mathbb E Y_B\le q k(n/L+2). \tag{3}
\]
The first is a union bound on any closed discarded edge, the second the expected number discarded. Both errors O_{k,C}(L^{-1}) for c_n≤C and L≤n.

For each retained interval B, let U_B count unordered pairs of its closed edges whose ordinary index difference is at least k+1. Since L≤n/2 for large n, any such pair also lies at cyclic distance≥k+1, hence has joint closed probability q² exactly. Thus
\[
\mathbb E U_B \le |B|^2 q^2/2,\qquad
\sum_B\mathbb E U_B\le nL q^2/2. \tag{4}
\]
If Y_B=m≥k+2, then U_B≥m−k−1: list the m closed edges in increasing order; the first and each from position k+2 onwards have index difference≥k+1. In particular U_B≥1 and m ≤ (k+2)U_B for every m≥k+2, since m≤(k+2)(m−k−1). Consequently
\[
\sum_B \Pr(Y_B\ge k+2)\le nLq^2/2,\quad
\sum_B\mathbb E[Y_B;Y_B\ge k+2]\le (k+2)nLq^2/2. \tag{5}
\]
This is important: a mere probability error is not sufficient for identifying the limiting mean; (5) controls even very large counts. It works without stationarity or any assumption on the joint law of adjacent edges.

Set Z_B=Y_B if Y_B≤k+1, and zero otherwise. Then Z_B are independent with values 0,...,k+1. By (3)–(5) coupling them on the same underlying sample gives
\[
d_{\mathrm{TV}}(\operatorname{Law}S,\operatorname{Law}\sum_B Z_B)\le
O_k(nq/L+nLq²), \tag{6}
\]
and their mean sum differs from nq by a nonnegative amount of the same order. Each has nonzero probability u_B≤E Y_B=|B|q. Set p_{Bj}=\Pr(Z_B=j) and λ_j^{(n)}=\sum_B p_{Bj} for j=1,...,k+1.

## 3. Elementary multivariate Poisson approximation

For completeness, one categorical variable Z with P(Z=j)=p_j, j=1,...,k+1, P(Z=0)=1-u where u=∑p_j, corresponds to a vector C which is zero or a single unit-coordinate e_j. Compare C with independent Poisson vector Q with means p_j. Q's probability of zero is e^{-u}, of e_j is e^{-u}p_j, and of count≥2 is 1−(1+u)e^{-u}. The total variation distance between C and Q is at most 2u², by e^{-u}−(1−u)≤u²/2, u(1−e^{-u})≤u² and P(Poi(u)≥2)≤u²/2. This holds for all u∈[0,1]. Independent comparison for each block, summing the joint TV errors by product coupling, then mapping vectors to weighted sums, gives
\[
d_{\rm TV}\left(\operatorname{Law}\sum_B Z_B,\operatorname{Law}\sum_{j=1}^{k+1}jP_j^{(n)}\right)
\le 2\sum_B u_B²\le2nL q², \tag{7}
\]
where the P_j^{(n)} are independent Poisson with means λ_j^{(n)}. Their weighted mean is ∑_B E Z_B≤c_n, differing by
\[
\Delta_n=c_n-\sum_j j\lambda_j^{(n)}=O_k(nq/L+nLq²).
\]
To place the parameter vector exactly in the simplex of mean c_n, add Δ_n to λ_1. This changes its compound Poisson law in TV by at most 1−e^{-Δ_n}≤Δ_n via an independent added singleton Poisson. From (6)–(7), for c_n≤C, L=floor sqrt n, the total error is O_{k,C}(n^{-1/2}). This proves the uniform claim, including c_n=0.

The mean-c_n parameter simplex is compact uniformly in bounded c_n. Any sequence has a subsequence of approximate parameter vectors converging to λ with ∑ jλ_j=c. Independent Poisson laws are continuous in their finite parameter vectors in TV (same additive Poisson coupling coordinatewise; sum of parameter differences). Thus every subsequential weak limit belongs to (1). Conversely for fixed λ in (1) with c>0, split the n consecutive edges into disjoint groups: approximately fraction a_j=jλ_j/c of the edges in groups of length j, all j≤k+1. For example use floor(a_j n/j) groups of length j for j≥2 and all leftover edges in singleton groups. The group count for j=1 is n minus ∑_{j≥2}j floor(a_j n/j)=a_1 n+O_k(1), and j≥2 count is a_j n/j+O(1). For each group independently declare all edges closed with probability q_n and otherwise all open. Every edge has exactly marginal q_n. Two k-distant edge sets cannot meet the same group because any two indices in one group differ by at most k along cycle; hence model is k-independent. Its total closures are exactly a weighted sum of independent binomials, number of groups of each size times Bernoulli(q_n). The means converge to λ_j, the elementary categorical estimate or usual law of rare events gives independent Poisson limits. When c=0 any equal-marginal measures converge to zero by E S=c_n. Thus (1) completely characterized.

For later use, this same construction is uniform in a mean-c_n vector: when c_n>0 take a_j=jλ_j/c_n as above, then binomial group means differ from λ_j by O_k(q_n), Poisson approximation error O(nq_n²), hence all vectors realizable up to O_{k,C}(1/n). For c_n=0 simply all open. This verifies the quantitative sharp extremal error, not just pointwise realizability.

## 4. Solve the limiting connectivity optimization

For independent Poisson P_j with means λ_j, having total number of closures at most1 is equivalent to all P_j≥2 counts being zero and P_1≤1. Hence objective
\[
g(\lambda)=e^{-\sum_{j=1}^{k+1}\lambda_j}(1+\lambda_1),\qquad
\sum_{j=1}^{k+1}j\lambda_j=c. \tag{8}
\]
Here and below “P_j≥2 counts” means the counts indexed by j≥2, not P_j taking value≥2.

Fix x=λ_1∈[0,c]. Among remaining means with weighted budget c−x, their unweighted sum is at least (c−x)/(k+1), attained using only size k+1, and at most (c−x)/2, attained using only size2. Thus for minimum connectivity (maximize exponent sum), it suffices to use singleton+double and minimize
\[
g_{\min}(x)=e^{-(c+x)/2}(1+x).
\]
Its log has second derivative −1/(1+x)^2<0, so minimum on closed interval occurs at an endpoint (strict concavity prevents interior minima). At x=0 and x=c the values are e^{-c/2} and (1+c)e^{-c}. The positive crossover is unique: h(c)=log(1+c)−c/2 is zero at c=0, strictly increasing up to c=1, strictly decreasing after1, and tends to −∞. Therefore for 0<c<c* all-pair synchronization uniquely minimizes in the limiting parameter simplex (only λ2 positive), for c>c* all independent singleton means uniquely minimize, and at c*=2.5128624... exactly both endpoints minimize. For c=0 trivial. This describes extremal limit laws, not uniqueness of underlying edge processes.

For maximum connectivity (minimize exponent sum), use singleton+size-(k+1), then maximize
\[
g_{\max}(x)=\exp(-(c+kx)/(k+1))(1+x).
\]
Derivative of log equals 1/(1+x)−k/(k+1), strictly decreasing, vanishing exactly at x=1/k. Thus optimizer x=min(c,1/k). At c≤1/k singleton budget all c, giving (1+c)e^{-c}. At c≥1/k, x=1/k and λ_{k+1}=(c−1/k)/(k+1), value (1+1/k)exp(-(c+1)/(k+1)). For c>1/k this is a unique interior x optimizer and beats both pure singleton/pair-sized strategies (for k>1 the maximally synchronized pure group size k+1). Again strictness only for limiting count laws, not unique finite measures.

Combining uniform approximation from §3 with bounded indicator event {S≤1} proves extremal lower/upper inequalities at c_n; matching constructions at each c_n with O(n^-1) accuracy prove reverse inequalities. Continuity of displayed functions and their locally bounded derivatives gives the asserted convergence error at finite c.

## 5. Source marginal inequalities and the other scales

The source f allows all open marginals r_e≥p, not just equality. As in its Remark1.3, independently thin each originally open edge with retention probability p/r_e (arbitrary zero-rate convention if p=r_e=0). This preserves k-independence since extra independent coins on disjoint sets and old configurations on k-distant sets are independent. New marginals exactly p, and resulting graph is a subgraph so connectivity probability no larger. Equality class subset, so infima equal. For F all open marginals r_e≤p apply independent augmentation to each closed edge with probability (p−r_e)/(1−r_e) (if r_e=1, necessarily p=1 already). Again preserves k-independence and connectivity can only increase; suprema equal. Thus no overlooked inhomogeneous edge-marginal competitors.

If c_n→0, Markov gives every equal-marginal law P(S≥2)≤c_n/2→0, so both profiles→1. If c_n→∞, choose m=floor(n/(k+1)) edges with cyclic distances≥k+1, e.g. indices 1,1+(k+1),...,1+(m−1)(k+1); wrap gap is n−(m−1)(k+1)≥k+1. Their closed indicators mutually independent Bernoulli(q_n). Connectivity implies at most one among them closed. Mean m q_n∼c_n/(k+1)→∞, and variance≤mean, so probability≤1 tends to0 by Chebyshev (meaning probability that the subcount is at most1). This applies to every equal-marginal law, hence both profiles→0 after reduction. It does not assert relative error or logarithmic rates in the vanishing regime. The k=0 case exactly binomial.

## 6. Scope and significance

This is a complete critical-window extremal law for every fixed dependence range, including corresponding maximum and minimum and all achievable count-limit laws. The worst-case crossover is independent of k≥1 while the best-case crossover is 1/k. These are rigorous nontrivial asymptotic features of the source open cycle optimization beyond its known n≤5 cases. The proof uses classic block Poisson approximation but extracts a finite-dimensional exact feasible simplex and solves both optimization problems. No exact finite solution of Problems 11.20–11.22 is claimed. No unrestricted varying k, two-dimensional torus, hypercube, infinite lattice percolation threshold, or asymptotic logarithmic claim when c_n→∞. Source's original Markov bound credited, no false novelty on Poisson approximation itself. Pending independent review and a fresh conventional priority check before any public claim.
