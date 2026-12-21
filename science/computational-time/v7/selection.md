# The same third-order term for two forms of particle selection

Let $C(p)$ denote the limiting number of edges per vertex of the longest path in the independent-edge ordered graph. Write $N\ge2$, $L=\log N$, $W=L+3\log L$ and $\kappa=\pi^2/2$. Consider two particle systems.

- **Continuous time.** Begin with $N$ particles at position zero. Every particle gives birth at rate one, independently, to a child one unit to its right. Remove the leftmost particle at each birth, with ties broken by a fixed rule. Let $c_N$ be the speed of the rightmost position.
- **Discrete generations.** Begin with $N$ particles at zero. Each particle produces an independent Poisson point process of children with intensity one on the half-line strictly to its right. From the union keep the $N$ leftmost children for the next generation. Let $u_N$ be the speed of the leftmost position in distance per generation.

**Proposed corollary.** There is an absolute constant $K$ such that for all large $N$,
$$
 N C(1/N)\ \le\ c_N\ \le\ \frac1{u_N}
      \ \le\ \mathrm e\left(1-\frac{\kappa}{W^2}+\frac{K}{L^3}\right).       \tag{1}
$$
This comparison uses the [descending-record bound](records.md), independently of any third-order lower estimate. The additional graph lower estimate follows by taking expectations in [the competing-forest bound, equation (1)](forest.md), using the free-start height as an upper bound on the rooted height and letting $n\to\infty$ at fixed $p=1/N$. This gives
$$
 N C(1/N)\ge\mathrm e(1-\kappa/W^2-O(L^{-3})).                       \tag{2}
$$
Together these bounds give all three quantities in (1) the same expansion
$$
       \mathrm e\left(1-\frac{\pi^2}{2L^2}
                     +\frac{3\pi^2\log L}{L^3}+O(L^{-3})\right).    \tag{3}
$$
In particular the corresponding expansion of $\mathrm e u_N$ has the opposite signs for the second and third terms.

## 1. A comparison by ranks

[Mallein and Ramassamy, Lemmas 7.2 and 7.3 and the proof of Lemma 7.1](https://arxiv.org/pdf/1610.04043#page=21) give the existence of $c_N$ and $C(1/N)\le w_N=c_N/N$, where $w_N$ is the speed per update for the infinite-bin model with a uniform choice among the $N$ rightmost particles. In that model a choice of rank $i$ appends a new particle one unit to the right of the particle of rank $i$, counting from the right. The graph law corresponds to a geometric rank with parameter $1/N$. Since $1-(1-1/N)^k\le\min(k/N,1)$, the uniform update chooses a rank at least as far to the right in a monotone coupling. The top $N$ particles under the uniform update evolve exactly as in the first system at birth times, with a Poisson rate $N$ of births.

For the second system, existence can be seen directly. Use independent Poisson lists of displacements for each generation and starting rank, ordered left to right. The update map on sorted coordinates is monotone and commutes with translations. Starting with $N$ zeroes, the largest coordinate over a given interval of generations is therefore subadditive under concatenation of intervals of the same array of lists. It is integrable since at one step the largest retained position is at most the previous minimum plus the $N$th displacement from the first parent, which has a gamma distribution. Kingman's subadditive ergodic theorem gives a finite deterministic speed. The spread at each step is at most that same displacement, hence is sublinear almost surely by summable tails. Thus the minimum has the same speed $u_N$. Its positivity will also follow from the lower bound on $u_N$ in Section 3.

## 2. Selection by time versus selection by generation

In the continuous process label each individual by generation (its integer position) and its birth rank within that generation, breaking ties at time zero arbitrarily. There are **at most $N$ births in each generation**. Indeed, while any individual below a level $j$ remains, a birth at or above $j$ increases the number at or above $j$ by one, and that count never decreases. Once all particles are at or above $j$ there are no more parents at $j-1$.

Assign to each individual at birth an independent rate-one Poisson list of future birth ages indexed by this label. Use only ages reached before its removal. These lists are fresh when assigned. Use the identical array of lists for the discrete process, where the entries are now displacements and individuals are indexed by increasing rank of position within their generation.

By induction the $k$th position in a discrete generation is at most the $k$th birth time in the corresponding continuous generation whenever that birth exists. Indeed, match the parents by rank. Each actual continuous child is matched to a distinct point of the discrete candidate list at an earlier or equal position. Taking the first $N$ candidate points in sorted order preserves the comparison since there are at most $N$ continuous births in the generation. This argument does not require conditioning on the final list of surviving ranks.

The first time generation $j$ appears in the continuous process divided by $j$ tends to $1/c_N$, since the front advances by single steps and $c_N>0$. The comparison proves $u_N\le1/c_N$.

## 3. A descending record estimate in the generation model

Take the parameters of [the record calculation, Sections 1–3](records.md) with strip width $w=L+3\log L+C_0$, $\gamma=\kappa/w^2-A/w^3$, $b=e^\gamma$, $\beta=1/2$ and $q=w^{-3}$. The constants $A,C_0$ are fixed successively and may be increased. For a child at position $X_i$ in generation $i$ use coordinate $\mathrm e X_i/b-i$. Consider a segment of length $h$ from an actual retained individual at any generation to a descendant at its next strict descending record. Denote by $y_h$ the coordinate change on the segment, and give it weight $e^{-\beta y_h-qh}$.

Conditional on the retained configuration through the starting generation, count witnesses as follows. If the intermediate relative coordinates never exceed $w$, keep the whole segment. Ignoring selection in its descendant tree gives an upper bound. The expectation is bounded by (5)–(6) of the record calculation since the mean measure over successive unselected displacements is the product of Lebesgue measures. This term is bounded by a constant strictly below one for $A$ sufficiently large.

Otherwise retain the index $i$ of the last intermediate coordinate above $w$, the particle there and the subsequent $d=h-i$ edges. The coordinate $x$ at $i$, relative to the start, lies in $(w,w+1)$ because the next jump is bounded below by $-1$. At generation $i$ relative to the start there are at most $N$ retained particles to test, whether or not they descend from the specified starting particle. For each, conditional on the configuration through that generation, the subsequent descendants are dominated by an unselected tree. Using the notation $B_d$ of the record calculation, their total expected witness weight for this type is bounded by
$$
 N\sum_{i\ge1}e^{-qi}
 \sup_{w<x<w+1}
 \left[e^{-x}\sum_{d\ge1} e^{(\gamma-q)d}
  \mathbb E\!\left(e^{(1-\beta)(x+S_d)}\mathbf1_{B_d(x)}\right)\right]
       \le C N w^3 e^{-w}.
$$
The inner sum is uniformly bounded by disjoint first-crossing events up to $w^2$ and the killed walk bound (3) thereafter. The displayed bound is at most $C(w/L)^3 e^{-C_0}$. Increase $C_0$ so that the two types together have expected weight at most $\theta<1$ uniformly for large $N$.

Keep only actual retained segments or suffixes in each witness, even though unrestricted trees were used to bound their expectations. Each witness ending in a specified generation is observable by that generation. Conditioning at its endpoint and summing nonnegative terms therefore bounds the expected total weight of lists of $m$ consecutive witnesses by $N\theta^m$, accounting for $N$ initial roots. A path at generation $h$ with
$$
            h>\frac{\mathrm e}{b(1-q/\beta)} X_h+z
$$
must have a descending record at or before $h$ whose witness list has weight larger than $e^{(\beta-q)z}$, by telescoping at the first minimum along the path. Hence the probability of any such path for any $h$ is at most $N\theta e^{-(\beta-q)z}/(1-\theta)$. Let $z$ grow for fixed $N$, then divide the resulting almost sure bound by $h$ and let $h$ grow. This yields
$$
            u_N\ge b(1-q/\beta)/\mathrm e>0 .
$$
Expanding the reciprocal proves (1).

## 4. Rank distributions and prior results

By the same rank coupling, any independent identically distributed rank law with cumulative probabilities between $1-(1-1/N)^k$ and $\min(k/N,1)$ at every $k$ has speed per update between $C(1/N)$ and $c_N/N$. Thus its speed multiplied by $N$ has (3) conditional on (2). See [Mallein and Ramassamy, Theorem 1.1 and equation (3.3)](https://arxiv.org/abs/1610.04043) for the infinite-bin speed and comparison.

In the linked preprint [Theorem 1.6 and the following paragraph](https://arxiv.org/pdf/1610.04043#page=6) prove a two-term graph expansion with remainder $o(p/L^2)$ for $L=\log(1/p)$, then predict the coefficient of $p\log L/L^3$ subject to additional assumptions. [Lemma 7.3](https://arxiv.org/pdf/1610.04043#page=22) gives the two-term continuous selection speed with remainder $o(L^{-2})$ for $L=\log N$. The related selection prediction in [equation (7.11)](https://arxiv.org/pdf/1610.04043#page=27) uses a denominator $(L+3\log L+o(\log L))^2$. The $O(L^{-3})$ in (3) would give a bounded error inside that shifted denominator for these models. Neither this comparison nor the graph result identifies the coefficient of the remaining $L^{-3}$ term. This result concerns specific systems with Poisson reproduction and associated rank laws. It does not establish a universal correction for all branching random walks or for Brownian particle selection.

## 5. Only a local estimate on rank probabilities is needed

A wider class follows from the same forest estimate. Let $F_N(k)$ be the cumulative distribution of an independent rank choice at each update. Suppose for some fixed $A\ge1$ and every $1\le k\le N$,
$$
        k/N-A(k/N)^2\le F_N(k)\le k/N.                              \tag{4}
$$
The lower inequality places no restriction once $k/N\ge1/A$. Then the speed per update multiplied by $N$ again has expansion (3), with constants allowed to depend on $A$. For instance assign mass $1/N$ to each rank $1,\ldots,\lfloor N/2\rfloor$ and put all remaining mass at rank $N^2$. It satisfies (4) for $A=3$ and large $N$.

The uniform rank law still gives the upper bound. For the lower bound give the actual process a Poisson update clock of rate $N$. At each tick a comparison process can append a child from eligible parent $i$ with probability $g_i/N$, where $g_i=(1-2Ai/N)_+$, doing nothing with the leftover probability. Indeed $\sum_{i\le k}g_i/N\le F_N(k)$ up to the last positive term by summation, and thereafter by monotonicity. Couple the choices by a common uniform. Whenever the comparison appends from rank $i$, the actual process chooses rank at most $i$. If the actual sorted positions dominate the comparison positions at the outset, the same is true after each update, because its chosen parent is at least as far right. Removing ineligible comparison particles when ranking candidates only decreases their ordered positions relative to the full list.

Start from one current leader as a lower bound. Compare to the window construction in [Sections 1–6 of the forest argument](forest.md). For the initial padding let only that particle reproduce, saving its children but keeping them ineligible until the end of the padding. Their number in $2M$ time units is Poisson of mean $2Mg_1\ge3M/2$ for large $N$. Use $M$ of them as seeds reset to their parent's position. For each prescribed window thereafter the eligible birth rates are $g_i$, realized by marking births in the full forest with probability $g_i$ at eligible rank $i$. This is the same thinning construction since summing these rates never exceeds $N$. A first failed mark now costs at most
$$
                  1-g_i\le 2A/N+(2A/N)(i-1).
$$
The second term gives the competition bound of the forest note with $p$ replaced by $2A/N$. Summing the first term over target paths and their steps costs at most $C_A M w^3/N$ in expectation by the first moment there. Thus at stage $s$ with $M=s^6$, $w=W-s$ and $s\le\lceil D_0\log L\rceil$, the probability of no hit remains at most $C_A e^{-c_A s}$. This follows from the forest bound for the second term, the full-tree success probability and the exponentially small extra cost in $L$.

To concatenate use an observable event of the actual process. At a tick of stage $s$ at block time $t$, stop if the actual leader has advanced by at least $\mathrm e(t-2s^6)/b_s-1$, where $b_s=\exp(\kappa/(W-s)^2)$. A hit in the comparison window implies this test at its birth tick. Thus each failure probability is bounded separately, with no need for simultaneous realizations of the comparison forests. On total failure end at the cap $0.8L^3$ of the forest construction. Every block lasts at least $0.4L^3$. At a successful stop the speed $\mathrm e\exp(-\kappa/W^2)$ times elapsed time exceeds the gain by at most $C(1+s^6)$. Summing against the preceding stage's failure bound and using the cap on total failure gives bounded expected positive shortfall per block, uniformly over initial configurations. Use fresh ticks at successive stops until the remaining time is below the cap. At time $t$ the expected total shortfall is at most $C_A(1+t/L^3)+O(L^3)$. Divide by $t$ and send it to infinity first. The front gain is bounded by the Poisson tick count, so the almost sure speed also gives the limiting expected speed per unit time. This proves the claim.
