# The pivot boundary of repeated permutation patterns at bounded excursion

A permutation mask is a subset of sites in a permutation $P$, read in position order. Its type is the standardized subsequence; the empty type is included. A mask is unique if no other mask has its type; otherwise it is repeated. A **pivot** $(Y,z)$ changes a repeated mask $Y$ into a unique mask by adding one omitted site $z$. The question here is how many such edges can start at masks admitting a nearby alternative of the same type.

The relevant distance compares prefix counts in both position order and value order. Bounded discrepancy allows arbitrarily many label replacements. We bound the number of these edges by the total variability of type-wise prefix ranks, with an additional exponentially small breadth term. No assumption of a greedy trajectory is made.

## The finite theorem

For a permutation on $m\ge1$ labels, let $U=2^m$, $\mathcal T$ be the set of types, and $d=|\mathcal T|/U$. Write $b$ for the minimum sum of position and value distances between distinct labels, infinite for a singleton. For each mask $Y$ let $B_g(Y)$ count its sites in the first $g$ positions and $C_h(Y)$ its sites among the smallest $h$ labels. Use all gaps from 0 through $m$. Let
$$
 \begin{aligned}
 W_p &= \sum_{a\in\mathcal T}\sum_g
                \left(|\{B_g(Y):a(Y)=a\}|-1\right),\\
 W_v &= \sum_{a\in\mathcal T}\sum_h
                \left(|\{C_h(Y):a(Y)=a\}|-1\right).
 \end{aligned}
$$
For integer $K\ge1$, let $F_K$ count pivots for which there exists a different mask $Y'$ of the same type with
$$
      \max\left\{\max_g |B_g(Y)-B_g(Y')|,\,
                  \max_h |C_h(Y)-C_h(Y')|\right\}\le K.
$$

**Theorem.** Fix $K\ge1$ and $0<c\le1$. There are $\eta_{K,c}>0$ and $C_{K,c}<\infty$ such that every finite permutation with $d\ge c$ and $W_p\le\eta_{K,c}U$ satisfies
$$
      F_K \le C_{K,c}\left[
           \log_2(2m)(W_p+W_v)+(m^{-5}+2^{-b/4})U\right].
$$
In particular this bounds all pivots admitting an alternative that replaces at most $K$ labels. The [separation examples](excursions.md) show why the converse restriction would be weaker.

### Proof

Match same-type masks in selected position order. Write $E_t$ for the number of pivots admitting some alternative with at most $t$ unequal matched pairs. A pair has span the union of its two closed intervals, of size $r_e$, and let $\mu=\sum_e 2^{-r_e}$ over all unordered pairs of sites.

1. The [bounded-change argument](decorations.md), equation (1), with $t=4K+3$ bounds $E_t$ by a constant times $\log_2(2m)(W_p+W_v)+m^{-5}U$. Use its smallness threshold for $\eta_{K,c}$.
2. Under the same hypotheses, §4 of that argument bounds the expectation $\lambda$ of the full decoration count on a fair mask by a constant depending only on $K,c$. For every pair $e$ there are two ordered, one-pair list choices. Each full event selects the two endpoints and omits every other site in their span; it has probability $2^{-r_e}$. These are **full bonds**, not one-endpoint exchange events. The alternative prescription selecting just a specified endpoint and omitting all other span sites has the same probability because each prescription fixes every bit on the closed span. Summing over all unordered pairs with one prescribed orientation gives $\mu$ for either convention. Counting both ordered full decorations gives $2\mu\le\lambda$ without any independence assumption, so $\mu\ll_{K,c}1$.
3. The [connected-cover argument](excursions.md), equation (1), gives $F_K\le E_{4K+3}+C_K 2^{-b/4}\mu U$ without a density or rank assumption. Substitution proves the theorem.

The two arguments are included in full. In particular we need no external bound on the mean number of bonds.

## Consequence and limitation

On any sequence of hosts with density bounded below and $W_p+W_v=o(U)$, for each fixed $K$ the number $F_K$ is $o(U\log_2(2m))$. If a separately proved lower bound supplies $\gg U\log_2(2m)$ pivots, then only a vanishing fraction of those edges admit an alternative of excursion at most $K$. This is not a uniform estimate for growing $K$. No such lower bound is assumed for arbitrary permutations, and no limiting density or deletion conjecture is resolved here.

For context and the separate finite diagnostics, see [notes and reproduction](dependencies.md).
