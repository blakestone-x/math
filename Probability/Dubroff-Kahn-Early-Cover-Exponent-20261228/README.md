# How fast can a graph be covered?

**28 December 2026 · Research proposal · Independent review pending**

[Read the paper](Early-cover.pdf) · [Editable source](Early-cover.tex) · [Proof review and prior work](Audit.md) · [Reproduce the checks](verify.sh)

A walker starts at any vertex of a connected simple graph and chooses a uniformly random neighbor at each step. How should one design the graph to give the walker the greatest chance of finishing early? At time zero the start already counts. Let $T$ be the number of steps to see every vertex.

The proposal gives the entire limiting distribution of the fastest cover near $n\log n$. For example, at $\lfloor n\log n\rfloor$ steps the largest possible chance of having finished tends to $1/e$. Giving the walk $n$ extra steps raises that limit to $\exp(-1/e)$. The complete graph achieves both limits. If a vertex may have at most three neighbors, the same two probabilities are reached at twice those times.

## Proposed extremal results

Write $p_n(C)$ for the maximum of $\Pr_x(T\le\lfloor Cn\rfloor)$ over graphs and starts of order $n$. All logarithms are natural.

| Regime | Claim | Paper |
|---|---|---|
| Fixed $C\ge1$ | $I(C)=\lim_n -n^{-1}\log p_n(C)$ exists. It is continuous, convex, strictly decreasing and positive, with $I(1)=\log 2$. | Theorems 1 and 8 |
| Large $C$ | $I(C)\sim e^{-C}$. At $C=1$ a path gives the rate. At large $C$ the leading term agrees with the complete graph. | Theorem 7 |
| $C=C(n)\to\infty$, $C\le\log n+O(\log\log n)$ | $-\log p_n(C)\sim n e^{-C}$, including sequences on which the right side tends to zero. | Theorem 10 |
| Window $n(\log n+z)$, fixed $z$ | The largest chance of covering tends to $\exp(-e^{-z})$. The infimum of the expected cover time is $n(\log n+\gamma_{\rm E}+o(1))$, where $\gamma_{\rm E}$ is Euler's constant. | Theorem 10 |
| Fixed maximum degree $d\ge3$ | Multiply the window and expectation by $(d-1)/(d-2)$. The optimum is attained asymptotically at every large order, including the orders where a $d$-regular graph cannot exist. | Theorem 17 |

Theorem 10 also treats finite irreducible reversible chains whose largest and smallest stationary weights differ by at most $n^A$ for fixed $A$. Self-transitions are allowed. Either choice of best or worst starting point gives the same asymptotic optima there and in Theorem 17. The degree-capped logarithmic probability estimate is proved for $(\log n)^{-A_2}\le e^{-z}\le D_0\log n$ with fixed $A_2,D_0\ge1$. The unrestricted growing-time range is wider.

A separate result, Lemma 20, concerns individual visits on **any** chain in the polynomial stationary weight class. For each fixed $a>0$, the expected number of states visited fewer than $\log n-15(\log n)^{3/4}$ times by cover is $O_a(n/(\log n)^a)$, allowing constants to depend on the stationary weight exponent. This says nothing about a lower bound of that order for every state. The last discovered state has just one visit.

## Two questions of Dubroff and Kahn

Numbers refer to [the authors' version 2, pages 2–3](https://arxiv.org/pdf/2109.01237v2#page=2). Their [2025 paper](https://doi.org/10.1214/24-AOP1699) established exponential smallness at every fixed linear deadline on arbitrary simple graphs. The new proposals are the quantitative dependence and a partition that works directly.

- **Question 1.8** asks how the exponential constant depends on $C$. Theorem 1 gives an explicit finite inequality. The proposed best asymptotic exponent $I(C)$ is equivalent to $e^{-C}$ as $C\to\infty$.
- **Question 1.5** asks for a partition into large parts with many targets having small incoming trace transitions. Theorem 9 gives it for every threshold $\delta>0$. The discarded fraction and the fraction of unusable targets within each retained part may both be made arbitrarily small. Both incoming and outgoing off-diagonal probabilities are controlled. The trace retains self-transitions.

The partition argument is short and independent. A degree cutoff controls transitions returning from low-degree neighbors to a high-degree set. Within comparable-degree sets, each bisection that separates a large transition increases the sum of self-return probabilities by a definite amount. This sum never exceeds $n$.

## How the longer proof works

1. **Close a path without retracing it.** Mark one stationary reset in a random loop. The total intensity of marked spanning loops is an exact multiple of the probability in question. A direct parity count and an entropy estimate give an explicit first bound.
2. **Count all visits.** Inclusion-exclusion gives a signed Gaussian product for the event that all sites occur somewhere in the loop collection. A covariance split and two Gaussian Hölder inequalities retain the leading constant. The reset costs a polynomial factor, which matters in the last window.
3. **Keep the path length.** Reveal the endpoints of blocks of the original walk. The interiors are conditionally independent. A comparison for independent random sets of visits, Lemma 12, estimates the coverage probability even when it is exponentially small.
4. **Account for vertices forced by endpoint data.** Smoothing the conditional occupations and reversing time give a bound in terms of ordinary return probabilities. For a site set selected from the coarse record, much shorter blocks estimate its time cost. The simultaneous estimate in Lemma 13 handles the selection.
5. **Account for a degree cap.** The regular tree forces a minimum amount of repeated visiting. A comparison for pairs keeps adjacent targets from behaving like one target. Random regular expanders supply the examples, using prior work of Hartung and Klippel.

[Proof review](Audit.md) lists the places where these arguments could fail if the quantifiers, exceptional sets or normalization were changed.

## Verification and scope

Run `bash verify.sh` from this directory with Python 3.10 or newer. It reruns the standard-library checks and compares saved transcripts. The optional `python3 scalar_sweep.py` uses SciPy for floating-point quadrature. To typeset the manuscript use `latexmk -pdf -interaction=nonstopmode -halt-on-error Early-cover.tex` with TeX Live including TikZ, Latin Modern and microtype.

| Evidence | Saved results |
|---|---|
| Gaussian identities, loop counts, parity and concatenated walks | [Exact arithmetic](checks.txt) |
| Traces and bisections on all connected labeled graphs through order five | [23,169 trace matrices](trace_checks.txt) |
| Coverage by independent sets with shared and mutually exclusive hits | [24,608 conditional comparisons](sets_checks.txt) |
| Endpoint conditioning, shared boundaries, time reversal and complete-graph probabilities | [537 bridge laws](block_checks.txt) |
| Return counts, degree deficits, pairs, regular graphs and subdivisions | [48,792 return sums](degree_checks.txt) |
| Scalar saddle and tail regimes | [693 numerical probes](scalar_sweep.txt) |

These checks do not prove the asymptotic statements. The paper is an AI-assisted proof proposal for the Blake Stone math project. No external review or worldwide priority determination is implied. Exact optimization for large fixed $C$, the next term in $I(C)$, and a classification of near-optimal graphs remain open here.

Related work in this checkpoint includes [sharp surface cover times](../Dembo-Peres-Rosen-Zeitouni-Planar-Cover-Time-Conjecture-Counterexamples-20261228/Sharp-Surface-Law/README.md) and [tori and random interlacements](../Sharp-Early-Cover-Tori-and-Interlacements-20261228/README.md).
