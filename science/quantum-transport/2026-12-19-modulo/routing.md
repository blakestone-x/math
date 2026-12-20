# Pairing the actual crossings in any dimension

An interval gate $G_{\tau,\alpha,\beta}(x)$ is a transposition $\tau$ on $\alpha\le x<\beta$ and the identity outside that interval. A gate affects two coordinates. The following construction uses all changes of the optimum and adds no auxiliary changes.

## 1. A factorization for two orderings

Let $U(x),V(x)$ be paths of permutation matrices on $m$ letters, with columns listing the labels in rank order. Each event swaps adjacent ranks in just one path. Take all event positions distinct. Both paths run from the same ordering to the same final ordering and each follows a shortest sequence of adjacent swaps between these endpoints. Let $N$ be their common length.

**Proposition.** The product $U(x)V(x)^{\mathsf T}$ factors into exactly $N$ interval gates. Every gate pairs one original event from each path, every event is used once, and the gate labels, order and pairings depend only on the initial labels, interleaving and adjacent ranks. This is the minimum number of interval gates.

The length of a shortest adjacent-swap path equals the number of pairs whose relative order must change. Each such pair needs at least one swap. Conversely, repeatedly swapping adjacent pairs out of final order reduces the number of disagreements by one at each step until it reaches zero. Therefore each shortest path swaps each disagreeing pair exactly once and no other pair.

Suppose the earliest event $\alpha$ occurs in $U$, interchanging labels by the transposition $\tau$. By the common endpoints and shortest paths, $V$ must interchange these very labels at some later event $\beta$. Form $G=G_{\tau,\alpha,\beta}$ and replace $V$ by $V'=GV$. The event at $\beta$ disappears. At $\alpha$, $V'$ now makes the same swap as $U$. At other events the adjacent ranks remain identical to the original ones since left multiplication merely relabels the list. The length and endpoints of $V'$ agree with those of $V$, so $V'$ is still shortest.

The two paths now have a common first step. Discard it by using the common ordering just after that step as the new initial ordering. Each suffix is shortest and the product $U V'^{\mathsf T}$ is unchanged on the entire line, including the initial segment where it is identity. We have factored
$$
                  U V^{\mathsf T}=(U V'^{\mathsf T})G .
$$
If the earliest event belongs to $V$, replace $U$ by $U'=GU$ instead, obtaining $U V^{\mathsf T}=G(U' V^{\mathsf T})$. Continue inductively to length zero. At each step the two removed events are opposite families, and all remaining event positions and adjacent ranks stay in their original families. Each of the $2N$ events changes the original product. Since a single interval gate has only two possible changes, $N$ gates are necessary.

## 2. Application to directional routing

Different initial orderings $U_-,V_-$ are allowed if the two paths perform the same permutation of ranks overall. Put $S_-=U_- V_-^{\mathsf T}$ and replace $V$ by $S_-V$. The normalized paths now share endpoints, and
$$
              U V^{\mathsf T}=\big(U(S_- V)^{\mathsf T}\big) S_- .
$$
In particular two lists of affine keys each with pairwise different slopes and all their crossings distinct satisfy these hypotheses. Each list reverses completely by shortest adjacent swaps. The paths can have different adjacent-swap sequences. A maximal directional assignment from two such rank lists has $m(m-1)$ changes and requires just $m(m-1)/2$ interval gates in this model.

At a single change all but one ideal factor are fixed permutations. Allowing phases on these fixed permutations and any two-port unitary on the changing pair gives in probability a mixture of the two adjacent routings. Thus each local error can still be assessed at its own reward crossing. The proposition concerns the routing and supplies no assumption about independent thermodynamic controls.

The [recursive check](sorting.py) reads the [certified four-mode crossing order](../2026-12-19-directional-maximum/rank_cost.txt), constructs the six gates and tests all thirteen assignments. The [output](sorting.txt) gives one factorization. Pairings need not be unique. The [direct six-gate check](pair.py) verifies another choice for the same word.

This is an AI-assisted mathematical derivation for independent review.
