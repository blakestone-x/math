# The longest path from vertex one in sparse ordered graphs

**Candidate proofs for the two regimes of Conjecture 5.16.** The reference is S. Foss, T. Konstantopoulos, B. Mallein and S. Ramassamy, [Last passage percolation and limit theorems in Barak–Erdős directed random graphs and related models](https://doi.org/10.1214/24-PS28), *Probability Surveys* 21 (2024), 67–170. We use [the published numbering on journal page 122](https://pure.hw.ac.uk/ws/portalfiles/portal/141236438/24-PS28.pdf#page=57). The graph is ordered by the integers $1,\ldots,n$. Every forward pair is retained independently with probability $p=p_n\to0$, with $T=np\to\infty$. Write $R_n$ for the longest path **starting at 1**, measured in edges. Neither the terminal vertex nor the path is prescribed.

Let a tree grow from a root born at time zero. Each individual gives birth forever according to an independent rate-one Poisson process, starting at its own birth time. Let $F_t$ be the largest generation born by time $t$, counting the root as generation zero. Put $L=\log(1/p)$. The proposed results are

1. If $T=o((\log n)^2)$ then the total variation distance between the laws of $R_n$ and $F_T$ tends to zero. This implies the point-probability estimate (67) in the survey.
2. If $T/[L^2(\log L)^3]\to\infty$, then
$$
         L^2\left(1-\frac{R_n}{\mathrm e T}\right)
                            \to\frac{\pi^2}{2}
$$
in probability and in mean absolute deviation from the displayed constant. This implies (69) in the survey under its conjectured hypothesis $T/(\log n)^{2+\delta}\to\infty$ for some $\delta>0$.

The survey's two predictions are distinct from the unrooted question. This note treats the two outer regimes. The [critical-window argument](critical-window.md) covers finite limits of $T/L^2$. The range where this ratio diverges but does not dominate $(\log L)^3$ remains open here. The argument builds directly on the tree coupling and the Brownian-excursion heuristic of the survey. The contribution proposed for scrutiny in part 1 is controlling the ranks of the ancestors of a fastest particle without requiring the rest of the tree to be unchanged.

## 1. A coupling preserving the fastest genealogy

Keep a marked subset of tree individuals, initially just the root. Rank the marked individuals by decreasing generation breaking ties by earlier birth time. When the full tree produces a child of a marked parent of current rank $j$, mark the child with probability $(1-p)^{j-1}$ using a new independent uniform random variable. Children of unmarked parents remain unmarked. This is a version of the survey's embedding in Theorem 5.12. To interpret the resulting marked process, imagine graph vertices arriving at rate $1/p$ after the fixed vertex 1. A new arrival has the highest-ranked reachable neighbor $j$ with probability $p(1-p)^{j-1}$, for $1\le j\le m$ when there are $m$ reachable vertices. The new maximum depth at that vertex is the depth of this neighbor plus one. Otherwise it is unreachable forever. The transition rate for a new reachable child at rank $j$ is precisely $(1-p)^{j-1}$. Hence the marked tree records the reachable depths of this Poissonized graph.

One can couple the event count too. Add dummy arrivals at rate $(1-p)^m/p$ while $m$ individuals are marked. The sum of these rates and all marked birth rates is $1/p$. Exponential waiting and independent increments, or Poisson thinning until the next change, give interarrival times of rate $1/p$ and exactly the graph transition probabilities at each arrival. Thus at the $(n-1)$st arrival time $S$ the maximum marked generation has law $R_n$. The full tree is unchanged. Its population is finite on every bounded time interval, since the expected number of members of generation $j$ born by $t$ is $t^j/j!$. No independence of $S$ and the full tree is needed.

## 2. Extremal paths in the full tree

Write $X(u)$ for birth time and $V(u)=\mathrm e X(u)-|u|$ for a particle in generation $|u|$. Its offspring displacements on this scale have Poisson intensity $dy/\mathrm e$ on $[-1,\infty)$. The boundary-case conditions hold:
$$
 \int_{-1}^{\infty}(1,y,y^2)e^{-y}\,dy/\mathrm e=(1,0,1).
$$
The point process is nonlattice. The weighted sums of $e^{-y}$ and $y_+e^{-y}$ over offspring have finite second moments by Poisson integration, implying the logarithmic moment hypotheses. The offspring count is infinite, as permitted by the boundary framework, and survival is certain.

We use two published branching random walk results, citing the theorem numbers of their linked versions. [Aïdékon, Theorem 1.1](https://arxiv.org/abs/1101.1810) gives
$$
       \min_{|u|=j}V(u)=\tfrac32\log j+O_{\mathsf P}(1).
$$
[Chen, Theorem 1.1](https://arxiv.org/abs/1305.6723) gives convergence of the ancestral trajectory of a generation-$j$ minimizer, rescaled by $\sqrt j$, to a Brownian excursion. In particular the maximum ancestral $V$ is $O_{\mathsf P}(\sqrt j)$. The minimizer is almost surely unique because birth times are continuous and locally finite.

For deterministic $t\to\infty$ these imply
$$
             F_t=\mathrm e t-\tfrac32\log t+O_{\mathsf P}(1).
$$
Indeed $F_t\ge j$ if and only if $\min_{|u|=j}V(u)\le\mathrm e t-j$. Use the integer parts of the displayed center plus or minus a large fixed constant. In particular, when $t=o(L^2)$, with probability tending to one there is an individual attaining $F_t$ with its entire ancestral trajectory below $L/4$ on the $V$ scale. To justify the random generation, first trap $F_t$ in a fixed-width integer window up to arbitrarily small probability. Apply the path estimate separately to each deterministic generation in that window and take a finite union bound.

## 3. The ranks along that path

For a birth along this genealogy in generation $j$, its time is no later than $(j+L/4)/\mathrm e$. The rank of its generation-$(j-1)$ parent, if marked, is bounded by $B_j$, the full number of tree individuals of generation at least $j-1$ born by that deterministic time. For a fixed $b$ the expected generation-$h$ count by $b$ is $b^h/h!\le\exp(\mathrm e b-h)$, by the exponential series. Therefore
$$
              \mathbb E B_j\le
          \sum_{h\ge j-1}\exp(j+L/4-h)\le C e^{L/4}.
$$
Conditional on the full birth tree, choose a fastest genealogy without inspecting any marking uniforms. On the event above and $F_t\le 4t$, the conditional probability of losing that genealogy is at most $p\sum_{j\le4t}B_j$ by a union bound over the first failed mark and $1-(1-p)^{b-1}\le pb$. Averaging costs at most $Ctp e^{L/4}=o(1)$. The excluded events have probability tending to zero. The marked and full maxima therefore agree with high probability at deterministic $t\to\infty$, $t=o(L^2)$.

## 4. Returning to a fixed number of vertices

Under part 1's hypothesis, $L=\log n-\log T\sim\log n$ and $T=o(L^2)$. Take $h=p^{1/4}$. The mean and variance of $S$ are $(n-1)p$ and $(n-1)p^2$ respectively, so $\Pr(|S-T|>h)\to0$ by Chebyshev. The full tree has the same maximum at $T-h$ and $T+h$ with high probability. Indeed, for either endpoint, restrict this maximum to within a large fixed integer distance of $\mathrm e T-(3/2)\log T$, at cost arbitrarily small by tightness. If it changes, some birth in that fixed generation window occurs in $(T-h,T+h]$. At generation $j\ge1$ the mean birth density at $s$ is $s^{j-1}/(j-1)!\le\exp(\mathrm e s-j+1)$, which is $O(T^{3/2})$ for this window and these times. The expected count over the fixed window is $O(hT^{3/2})=o(1)$. First let $n$ tend to infinity, then enlarge the fixed window.

By Section 3 the marked maximum at $T-h$ agrees with the full one there with high probability. The marked maximum at $S$ is sandwiched between that value and the full maximum at $T+h$ on the high-probability event. Hence $\Pr(R_n\ne F_T)\to0$ in this coupling, proving the total variation assertion.

## 5. The second regime

Use equation (8) in [the finite-length argument](stone-iii.md) with $D=1$, $n-1$ uniform sites and the extra root. Sorting gives exactly the required graph. The scale is $t=\mathrm e(n-1)p$, since $U=\mathrm e$. Replacing $t$ by $\mathrm e np$ does not change the conclusion because $L^2/n\to0$ and $t/(\mathrm e np)=1-1/n$. Finally $L\le\log n$ eventually, so $T/(\log n)^{2+\delta}\to\infty$ implies the stated hypothesis. This proves the second conclusion subject to the companion argument. Both parts remain research drafts requiring independent expert review and a priority check.
