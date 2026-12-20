# A Brownian excursion correction for the longest path from vertex one

**Abstract.** In an ordered graph on $n$ vertices, retain every forward edge independently with probability $p$. We study the maximum number of edges in a path starting at vertex 1. At $np\sim c\log^2(1/p)$, the candidate limit law is the height of a rate-one Yule tree after an explicit negative shift in its time parameter. The shift is the logarithm of a Brownian excursion probability divided by $\mathrm e$. The comparison holds in total variation, which retains the lattice effect in the height. We derive the shift by sandwiching surviving genealogies between two height barriers and applying the trajectory Laplace transform of Chen, Madaule and Mallein. This paper addresses the transition between the regimes in the survey of Foss, Konstantopoulos, Mallein and Ramassamy [1]. The proof is a research draft for independent review.

## 1. The proposed law

Take $p=p_n\to0$, $T=np\to\infty$ and $L=\log(1/p)$. Let $R_n$ be the maximum length in edges of any directed path starting at 1. The other endpoint is free. In a continuous-time tree a root is born at time zero. Each individual gives birth forever, according to its own independent Poisson process of rate one from birth. Write $F_t$ for the highest generation born by time $t$, with root generation zero.

For a standard Brownian excursion $\mathcal E$ of duration one, put
$$
 Q(x)=\Pr\{\max_{0\le s\le1}\mathcal E_s\le x\},\qquad
 \Delta(c)=-\frac1{\mathrm e}\log Q\left(\frac1{\sqrt{\mathrm e c}}\right)
 \quad(0<c<\infty),\qquad \Delta(0)=0 .
$$

**Theorem.** If $T/L^2\to c\in[0,\infty)$, then
$$
             d_{\rm TV}\big(\mathcal L(R_n),
                         \mathcal L(F_{T-\Delta(c)})\big)\to0 .       \tag{1}
$$
For positive $c$ the shift is strictly positive and cannot be dropped. At $c=0$ the conclusion strengthens the point probability comparison (67) in [1]. Since $L=\log n-\log T\sim\log n$ here, one may equivalently use $T/(\log n)^2$ in the hypothesis. Throughout we use the maximum starting at a prescribed vertex. The freely started maximum has a different finite-sample correction.

In particular, let $j=\mathrm e T-\tfrac32\log T+O(1)$ be an integer sequence with $x_j=\mathrm e T-j-\tfrac32\log j\to x$. If $G$ is the continuous survival function of the limiting centered branching-walk minimum below, then
$$
          \Pr(R_n<j)\to G(x-\mathrm e\Delta(c)).
                                                                    \tag{2}
$$
The finite shift acts on the argument of a continuous law before evaluation at integer thresholds. Rounding the shift to a whole generation would in general be wrong.

## 2. Embedding the graph and counting marked individuals

We use the ranked tree coupling of [1]. Mark the root. At a birth, rank all currently marked individuals by decreasing generation, resolving ties by birth order. If the parent is marked and has rank $i$, mark its child with probability $(1-p)^{i-1}$ using a fresh independent uniform. All other children remain unmarked. The entire unmarked background tree is generated independently of these uniforms. There are finitely many births by bounded time almost surely since the expected number of individuals at generation $j$ born by time $s$ equals $s^j/j!$, by iterated integration.

The marked population records the depths of reachable vertices of the graph. In fact a newly arriving vertex picks the highest ranked reachable predecessor $i$ with probability $p(1-p)^{i-1}$ and, when there are $m$ marked individuals, fails to be reachable with probability $(1-p)^m$. Each reachable arrival has depth one more than its chosen predecessor. At arrival rate $1/p$ the rates for all reachable transitions coincide with the marking construction. Add dummy arrivals at rate $(1-p)^m/p$ using an independent clock between changes. The combined marked and dummy rate is exactly $1/p$, by independent thinning while the marked state is fixed. Consequently the highest marked generation $R(t)$ at the time $S$ of the $(n-1)$st combined arrival has law $R_n$. The expected number of marked individuals by deterministic time $s$ is at most $1+s/p$.

We will use $s=T\pm p^{1/4}$. The mean of $S$ is $(n-1)p$ and its variance is $(n-1)p^2$. Since $T=O(L^2)$, Chebyshev gives $|S-T|\le p^{1/4}$ with probability tending to one. No independence from the background tree is used.

## 3. A minimum with an ancestral barrier

Write $X(u)$ for a birth time and $V(u)=\mathrm e X(u)-|u|$ for position at generation $|u|$. The one-generation displacements form a Poisson point process with intensity $dy/\mathrm e$ on $[-1,\infty)$. This is the boundary normalization because
$$
     \int_{-1}^\infty (1,y,y^2)e^{-y}\,dy/\mathrm e=(1,0,1).
$$
The process is nonlattice, survives surely, and has infinitely many children as permitted in [2,3]. Both sums of weights $e^{-y}$ and $y_+e^{-y}$ have finite second moments by Poisson integration, so the logarithmic moment assumptions hold. In particular the path variance parameter is one.

Put $m_j=\tfrac32\log j$, $W(u)=V(u)-m_j$ at generation $j$, and $M_j=\min_{|u|=j}W(u)$. By Aïdékon [2], $M_j$ converges in law to $M$ with survival function $G(x)=\mathbb E\exp(-C_* Z_\infty e^x)$, where $C_*>0$ and the limiting derivative martingale satisfies $0<Z_\infty<\infty$ almost surely. Thus $G$ is continuous and strictly decreasing. Define $M_j(a)$ by minimizing over those particles whose ancestral positions, including the final one, never exceed $a\sqrt j$. An empty minimum is $+\infty$.

**Barrier lemma.** For each fixed $a>0$,
$$
                     M_j(a)\ \Rightarrow\ M-\log Q(a).             \tag{3}
$$
The result holds as well for moving $a_j\to a>0$ by monotonicity and continuity, and for $a_j\to\infty$ with zero shift.

**Proof.** With fixed $\beta>1$ let $Z_{j,\beta}(a)$ be the sum of $\exp[-\beta W(u)]$ over those particles. Use $\infty$ for the unrestricted case. Proposition 4.1, equation (4.2), of Chen, Madaule and Mallein [3] gives the Laplace limit
$$
 \lim_{j\to\infty}\mathbb E e^{-s Z_{j,\beta}(a)}
 =\mathbb E\exp[-C_\beta Z_\infty s^{1/\beta}Q(a)]\quad(s>0).
$$
Indeed the theorem takes the expectation of the $1/\beta$ power of a bounded nonnegative test of the rescaled trajectory. Apply it to continuous upper and lower approximations to $s$ times the barrier indicator. The path supremum is continuous in the Skorokhod topology and the excursion maximum has a continuous distribution. This justifies the approximation. The same formula without the factor $Q$ holds for the unrestricted sum. Thus at each fixed $\beta$ the restricted limiting sum is distributed as $Q(a)^\beta$ times the unrestricted limiting sum. Both are strictly positive and finite.

For infinitely many children an unweighted cutoff in the preprint proof needs care. The [supplement on prefixes](prefix.md) proves a weighted bound and derives this transform directly from Proposition 3.1 for the trajectory tests used here.

To pass from sums to minima without assuming a joint marked point process, put $B_{j,\beta}(a)=-\log Z_{j,\beta}(a)/\beta$. For $\beta>2$ and nonempty restricted set,
$$
 B_{j,\beta}(a)\le M_j(a)
       \le\frac{\beta B_{j,\beta}(a)+\log Z_{j,2}(\infty)}{\beta-2}.
$$
These follow by retaining a minimal term and by extracting the largest factor of power $\beta-2$. The unrestricted difference $M_j-B_{j,\beta}(\infty)$ is bounded above by $(2 M_j+\log Z_{j,2}(\infty))/\beta$. Tightness therefore gives convergence of the unrestricted limiting $B$ to $M$ as $\beta\to\infty$, taking $j\to\infty$ first. The limiting restricted $B$ is the same law translated by $-\log Q(a)$, so it too is tight as $\beta$ grows. For each fixed $\beta$ the probability of an empty set vanishes by the positive Laplace limit law. Applying the two inequalities again now gives (3), first sending $j$ to infinity and then $\beta$ to infinity. No uniformity in the low-temperature parameter is required.

For clarity the normalization of the excursion law is
$$
       Q(x)=\frac{\sqrt{2\pi}\,\pi^2}{x^3}
          \sum_{l=1}^\infty l^2\exp[-l^2\pi^2/(2x^2)] .
$$
One obtains it by expressing the excursion as the positive bridge limit, using the ratio of time-one killed heat kernels from $z$ back to $z$ on $(0,x)$ and on the positive half-line as $z\downarrow0$. The numerator has sine coefficients $(2/x)\sin^2(l\pi z/x)$ and the denominator is $(1-e^{-2z^2})/\sqrt{2\pi}$. The continuous formula first holds at continuity points and hence everywhere by monotonicity. See [4] for the classical excursion maximum.

## 4. Why the effective barrier is exactly $L$

Take a fixed $0<\eta<1$ and $s=T\pm p^{1/4}$. Write $A_j(b,s)$ for existence of a full-tree individual of generation $j$ born by $s$ with every ancestral position at most $bL$. For the integer sequences of (2) we claim
$$
 \Pr(A_j(1-\eta,s))-o(1)\le\Pr(R(s)\ge j)
                   \le\Pr(A_j(1+\eta,s))+o(1).                  \tag{4}
$$

**Lower bound.** On the smaller-barrier event choose a qualifying genealogy from the full tree before looking at any marking uniforms. Its generation-$i$ birth occurs by $s_i=(i+(1-\eta)L)/\mathrm e$. At that birth, if its parent is marked, the parent's rank is at most the number $N_i$ of individuals in the full tree at generations at least $i-1$ born by $s_i$. Using $z^h/h!\le e^{\mathrm e z-h}$ gives
$$
             \mathbb E N_i\le\sum_{h\ge i-1}e^{\mathrm e s_i-h}
                                    \le C e^{(1-\eta)L}.
$$
Conditionally on the tree the chance of a first lost mark anywhere in this selected genealogy is at most $p\sum_{i=1}^j N_i$. Indeed the next uniform is independent of previous marking choices. The unconditional cost is at most $C j e^{-\eta L}=o(1)$ since $j=O(L^2)$. This proves the lower bound without trying to preserve every genealogy.

**Upper bound.** Count marked births $u$ through time $s$ at generations $i\le j$ with $V(u)>(1+\eta)L$. At its birth a marked individual has an independent future *full* descendant tree. Conditional on its birth time $x$ and the history up to birth, the expected number of generation-$j$ descendants by $s$ is
$$
 \frac{(s-x)^{j-i}}{(j-i)!}\le
       e^{\mathrm e s-j-V(u)}
       \le C T^{3/2}e^{-(1+\eta)L}.
$$
The case $i=j$ counts the individual itself. Sum this bound by conditioning separately at each birth, without conditioning on future marks or the final count. Since the expected marked population is at most $1+s/p$, the chance that **any** of these individuals has such a descendant is $O(T^{5/2}e^{-\eta L})=o(1)$. A marked path of generation $j$ must therefore respect the larger barrier with high probability. This rules out alternative successful genealogies, which a bound for a single fastest particle would not control.

## 5. From the two barriers to total variation

Along a subsequence with $x_j\to x$ one has $L/\sqrt j\to1/\sqrt{\mathrm e c}$, interpreted as infinity for $c=0$. The event $A_j(b,s)$ is $M_j(bL/\sqrt j)\le \mathrm e s-j-m_j$. Apply the barrier lemma to both bounds, sandwich the random time $S$ by $T\pm p^{1/4}$, and send $\eta\downarrow0$. Continuity yields (2). The unrestricted minimum theorem applied at time $T-\Delta(c)$ gives the very same limiting probability.

Both integer-valued heights are tight about $\mathrm e T-\tfrac32\log T$. For example take thresholds given by the integer part of this center plus or minus a large fixed integer. Every subsequence has a further subsequence on which the fractional part converges, and the two limiting tails just obtained are uniformly small as that integer grows. Within any fixed such window the differences in point probabilities tend to zero by differencing the distribution functions and the same subsequence argument. Summing first on the finite window and then controlling both tails proves (1).

For $c>0$ the factor $Q$ lies strictly between zero and one. At an integer threshold obtained by rounding the center, $x_j$ stays in a compact set. Strict decrease of $G$ separates the shifted and unshifted probabilities uniformly there. Hence the unshifted comparison has total variation bounded away from zero along that regime.

## 6. Scope and priority

This is a statement about a random ordered graph with a prescribed start. It uses a time parameter in a probabilistic coupling and gives no microscopic derivation of physical time. No finite-size rate follows. For $c\to\infty$ the excursion formula gives $\mathrm e\Delta(c)=(\pi^2/2)\mathrm e c-(3/2)\log c+O(1)$ after the fixed-$c$ limit. It would be unjustified to apply this expansion directly to a growing $c_n$. The companion moving-strip argument treats a separate range of larger $T$.

The reference survey explicitly formulates the two regimes on either side and suggests a Brownian-excursion mechanism. The proposed advance here is the two-barrier argument and the resulting explicit law at the intervening scale, using the published trajectory transform. Independent verification of these steps and a broader priority search remain necessary.

[1] S. Foss, T. Konstantopoulos, B. Mallein and S. Ramassamy, [Last passage percolation and limit theorems in Barak–Erdős directed random graphs and related models](https://doi.org/10.1214/24-PS28), *Probability Surveys* 21 (2024), especially [pp. 120–122](https://pure.hw.ac.uk/ws/portalfiles/portal/141236438/24-PS28.pdf#page=55).

[2] E. Aïdékon, [Convergence in law of the minimum of a branching random walk](https://arxiv.org/abs/1101.1810), Theorem 1.1.

[3] X. Chen, T. Madaule and B. Mallein, [On the trajectory of an individual chosen according to supercritical Gibbs measure in the branching random walk](https://arxiv.org/abs/1507.04506), Proposition 4.1, equation (4.2).

[4] J. Pitman and M. Yor, [The law of the maximum of a Bessel bridge](https://doi.org/10.1214/EJP.v4-52), *Electronic Journal of Probability* 4 (1999), formula (5), dimension three.
