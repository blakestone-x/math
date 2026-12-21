# A direct proof for long paths from a prescribed vertex

**Proposed theorem.** On vertices $1,\ldots,n$ retain each forward edge independently with probability $p$. Let $R_n$ be the maximum number of edges traversed starting at 1, with the other endpoint free. Set $L=\log(1/p)$ and $\kappa=\pi^2/2$. If $p\to0$ and $np/(L^2\log L)\to\infty$, then
$$
                 L^2\left(1-\frac{R_n}{\mathrm e np}\right)
                          \longrightarrow\kappa \quad\text{in }L^1.     \tag{1}
$$
This would imply part 2 of [Foss, Konstantopoulos, Mallein and Ramassamy, Conjecture 5.16](https://pure.hw.ac.uk/ws/portalfiles/portal/141236438/24-PS28.pdf#page=57), interpreted in probability, since $L\le\log n$ eventually. The proof uses a published infinite-size speed, a short branching calculation, and concatenation. It does not use an estimate for the speed's remainder, a limit theorem for the extremal genealogy, or an overlap analysis for graph paths.

## 1. Two uses of concatenation

Write $B_m$ for the rooted height on one initial vertex and $m$ further vertices. Divide the further vertices into blocks. Starting from the current endpoint, take a longest path using only that endpoint and the next block, with deterministic tie breaking. The edges queried are fresh even if a block adds nothing. Thus $B_m$ dominates a sum of independent copies of the corresponding block heights.

For fixed $m,p$ concatenate $b$ such blocks. Their total length is at most the free-start height on $1+bm$ vertices. Divide expectations by $bm$ and send $b$ to infinity. By the fixed-$p$ speed law and bounded convergence,
$$
                    \mathbb E B_m\le m C(p).
$$
Use [Mallein and Ramassamy, equations (1.1) and Theorem 1.6](https://arxiv.org/pdf/1610.04043#page=6), which give
$$
                   C(p)=\mathrm e p(1-\kappa/L^2+o(L^{-2})).
$$
Consequently the liminf of the expectation on the left of (1) is at least $\kappa$.

For the other direction we prove the following lower bound, for each fixed $\epsilon>0$. Write $T=mp$ and assume
$$
       T/(L^2\log L)\to\infty,\qquad T\le 2L^2(\log L)^2.
$$
Then
$$
        \Pr\!\left(B_m<\left\lfloor\mathrm e T
                    (1-(\kappa+\epsilon)/L^2)\right\rfloor\right)
                     =o(L^{-2}).                                      \tag{2}
$$
Indeed, once (2) holds, divide $n-1$ future vertices into $\lceil(n-1)p/(L^2(\log L)^2)\rceil$ blocks as equal as possible. The two possible sizes satisfy the hypotheses of (2). The expected fraction of vertices in failed blocks is $o(L^{-2})$. The rounding cost relative to $\mathrm e np$ is also $o(L^{-2})$ because the minimum block value of $T$ is much larger than $L^2$. Concatenation therefore gives
$$
      \mathbb E\left[L^2\left(1-\frac{R_n}{\mathrm e np}\right)
                             -\kappa-\epsilon\right]_+\longrightarrow0 .
$$
Let $\epsilon$ decrease to zero and use the liminf expectation bound to control the opposite deviation. This proves (1).

## 2. A path in a tree

Use $j$ for the floor in (2). Fix small $\eta,\delta>0$, put
$$
 w=(1-\eta)L,\qquad b=j/w^2,\qquad
 \nu=(\kappa+2\delta)/w^2 .
$$
Here $b/\log L\to\infty$ and $b=O((\log L)^2)$. Start a tree with one individual at time zero. Each individual gives birth forever at rate one independently. For an individual born at time $s$ in generation $i$, use position $V=\mathrm e s-i$. The offspring displacements have Poisson intensity $dy/\mathrm e$ on $[-1,\infty)$. Multiplying this intensity by $e^{-y}$ gives the law of a rate-one exponential minus one. Thus the expected count of generation-$j$ paths satisfying any ancestral position test equals
$$
          \mathbb E[e^{S_j}\mathbf1_{\{\text{walk passes test}\}}],
$$
where $S$ starts at zero with these independent centered increments, by iterated integration.

Count paths in $N$ if $0\le V_i-\nu i\le w$ at every generation and $0\le V_j-\nu j\le1$. We use two walk estimates, proved below. For the walk $S_i-\nu i$ started anywhere in $[0,w]$, survival in this interval for $h$ steps has probability at most $C\exp(-(\kappa-\delta)h/w^2)$. Starting at zero the chance of passing the entire test, including the endpoint, is at least $\exp(-(\kappa+\delta)b)$. It follows that $\mathbb E N\ge e^{\delta b}$.

Given a counted path, integrate other paths by their generation $i<j$ of last common ancestry with it. More precisely, in the factorial integral for the chosen path the unused children at each ancestor form an independent copy of the original Poisson offspring process. This is the Poisson insertion formula, or follows by integrating the two distinct children at the split against product intensity and then their independent descendant trees. From that ancestor the expected number of alternative completions is at most
$$
        e^{\nu(j-i)+1} C e^{-(\kappa-\delta)(j-i)/w^2}
                     \le C' e^{3\delta b},
$$
since the remaining displacement cannot exceed $\nu(j-i)+1$. Hence $\mathbb E N^2\le\mathbb E N(1+C'j e^{3\delta b})$. Cauchy–Schwarz gives $\Pr(N>0)\ge e^{-3\delta b}$ for large $L$, using $\log j=o(b)$.

## 3. Walk estimates

In units of $w$ and on time scale $w^2$, the walk converges on fixed time intervals to standard Brownian motion by the invariance principle. The deterministic drift vanishes on this scale. For a large fixed $A$, the Brownian survival probability in $[0,1]$ up to $A$ is at most $C e^{-\kappa A}$ uniformly over starting points. In $(-1/2,1/2)$, survival with return to $(-1/8,1/8)$ has probability at least $c e^{-\kappa A}$ from every start in $[-1/8,1/8]$. Both follow by the killed heat kernel sine series, whose leading eigenvalue is $\kappa$ and whose leading eigenfunction is positive in the interior.

The bounds transfer to walk blocks of length asymptotic to $Aw^2$, with bounds $e^{-(\kappa-\delta/2)A}$ above and $e^{-(\kappa+\delta/2)A}$ below. First fix $A$ large and then let $w$ tend to infinity. Uniformity follows by taking convergent subsequences of scaled initial points and using the closed survival event above and open survival and return event below. Concatenating full blocks of $\lfloor Aw^2\rfloor$ steps and ignoring the remainder gives the required upper bound.

For the lower bound reserve $q=\lfloor c_0 w^2\rfloor$ last steps for a small fixed $c_0>0$. Split the first $j-q$ steps as evenly as possible into $\lfloor(j-q)/(Aw^2)\rfloor$ blocks. Apply the lower estimate on each, so the walk stays in $[-w/2,w/2]$ and reaches some $x\in[-w/8,w/8]$. In the last $q$ steps require a final value in $[1/4,1/2]$ and deviation from the linear interpolation at most $w/4$. This costs at most a polynomial factor. Indeed the sum of the $q$ uncentered exponentials must lie in an interval of length $1/4$ at $q+O(w)$, where its gamma density is bounded below by $c/w$ by Stirling's formula. Conditional on any such total, the probability of the bridge bound is at least $1/2$. To see this, before conditioning require all centered partial sums to stay within $w/32$, which has probability at least $1/2$ by the maximal inequality for small $c_0$. The bridge is then within $w/16$ and the total is at least $q/2$ for large $w$. The bridge divided by its total is independent of that total by the exponential proportions formula. Multiplying back by any required total at most $2q$ gives the stated bound.

Finally, cyclically rotate the full $j$ increments to start after a minimum partial sum. The new partial sums are nonnegative and bounded by $w+1/2$, since the final sum is positive. To get exactly $w$, perform the preceding centered construction with interval width $w-1$ in place of $w$, leaving $\nu$ unchanged. This has the same Brownian bounds and changes the exponent by $o(b)$. The union bound over all rotations and exchangeability lose at most a factor $j$. All polynomial losses have logarithm $o(b)$, proving the claimed lower estimate.

## 4. Amplification and graph transfer

Run the full tree first to time $d=10\delta b$. The population is geometric on the positive integers with parameter $e^{-d}$, by the pure-birth equations with total rate equal to population. Except with probability at most $e^{-d/2}$ there are at least $e^{d/2}$ individuals. Their future families, each counting only new births after $d$ and their progeny, are independent copies of the original tree. Each has probability at least $e^{-3\delta b}$ of adding $j$ generations as in Section 2. Thus the probability no family succeeds is at most $e^{-5\delta b}+\exp(-e^{2\delta b})=o(L^{-2})$. Choose $\eta,\delta$ small enough that
$$
          (\kappa+2\delta+10\mathrm e\delta)/(1-\eta)^2
                            <\kappa+\epsilon .
$$
A successful genealogy reaches generation at least $j$ by time $d+(j+\nu j+1)/\mathrm e\le T-1$ for large $L$.

Mark the root and rank the marked individuals by decreasing generation, with deterministic tie breaking. At a birth from a marked parent of rank $i$, mark the child with probability $(1-p)^{i-1}$ using a fresh uniform. Unmarked parents have unmarked children. When there are $z$ marked individuals add dummy arrivals at rate $(1-p)^z/p$. The total marked and dummy rate is $1/p$ and the probability of a new marked child with parent rank $i$ is $p(1-p)^{i-1}$. This is exactly the highest reachable predecessor rule on the graph. The highest marked generation after $m$ arrivals has law $B_m$. The arrival time has mean $T$ and variance $Tp$, so it precedes $T-1$ with probability $o(L^{-2})$.

Before looking at any marking uniforms choose a successful genealogy in the full tree if one exists. Every ancestor through absolute generation $i$ on this path has position at most $w+\nu j+\mathrm e d$ at its own generation, including those born before $d$. Retain only the first $j$ steps. At the $i$th birth its parent's rank if marked is bounded by the full population in generations at least $i-1$ by time $s_i=(i+w+\nu j+\mathrm e d)/\mathrm e$. The expected count is at most
$$
     \sum_{h\ge i-1}s_i^h/h!
        \le \sum_{h\ge i-1}\exp(\mathrm e s_i-h)
        \le C\exp(w+\nu j+\mathrm e d).
$$
A first lost mark costs at most $p$ times this rank bound. Summing and averaging over the tree bounds failure by $Cj\exp(-\eta L+O(b))=o(L^{-2})$. No conditioning on the arrival deadline is required. This proves (2).

The argument uses the ranked tree coupling discussed by Foss and coauthors, and the classical speed asymptotic with the infinite-size limit taken at fixed $p$. The uniform finite-root estimate is the step proposed for independent review.
