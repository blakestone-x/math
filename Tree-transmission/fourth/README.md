# Fourth place and the rank of the end fork

12 December 2026 · AI-assisted proof proposal for independent review

[Nine-page manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Tree project](../README.md)

The transmission of a vertex is the sum of its distances to all vertices. Total transmission irregularity $\mathcal A$ sums the absolute differences of transmissions over unordered pairs. Rank counts distinct values, and tree shapes are taken up to isomorphism.

Put $m=\lfloor n/2\rfloor$. Attaching a leaf to the path on $n-1$ vertices at distance $i$ from a center toward the nearer end gives the tripod $T_i=(1,m-1-i,n-m-1+i)$. The final placement is the end fork $F=(1,1,n-3)$.

## Fourth place

For $n\ge15$ the path, $T_0$ and $T_1$ occupy the first three places uniquely. The fourth-place trees are exactly the following.

| Order | Fourth place |
|---|---|
| Even $n\ge16$ | $T_2$ |
| Odd $15\le n\le21$ | $F$ |
| $n=23$ | $T_2$ and $F$ |
| Odd $n\ge25$ | $T_2$ |

At 23 vertices the two winners have arms $(1,8,13)$ and $(1,1,20)$. Each loses 344 from the path. For all $n\ge15$ the exact fourth value is $\mathcal A(P_n)-\min\{G(T_2),n^2-9n+22\}$, with the finite sum for $G$ on pages 1 and 5. The [full census](census.txt) covers every earlier order. Fourth place first exists at six vertices, and the only earlier fourth-place tie is at twelve.

## Every tree at least as good as the fork

For $n\ge15$, start with the path and proceed through $T_0,T_1,\ldots$ in strict descending order until reaching the fork's score or going below it. No later tree apart from the fork can return to that score. There is no other shape at or above the fork. Its rank grows as $(2/\sqrt3)n^{1/4}+O(1)$.

The first tree outside the path and the tripods with a unit arm appears at rank $\sqrt{n/2}+O(1)$. Its path deficit is $2n^2-(16/3)n^{3/2}+O(n)$. In particular every fixed rank $j\ge2$ eventually belongs uniquely to $T_{j-2}$.

## What can be compared simultaneously

Write $D_k$ for the sum of the $k$ largest transmissions minus the sum of the $k$ smallest. For $n\ge17$ every tree $X$ outside the path and all tripods with a unit arm satisfies

$$
 D_k(P_n)-D_k(X)\ge\min\{2\lfloor k^2/4\rfloor,\,2n-12\},\qquad 1\le k\le m.
$$

A fork at each end attains the cap at large indices. At $n=16$ the tripod $(2,6,7)$ loses 18 at $k=7$ instead of the predicted 20. The proof combines the cost of a large split with a separate excess charge for positive labels near the middle of the final chain.

After excluding the path, $T_0,T_1,F$, the tree $T_2$ maximizes all $D_k$ for even $n\ge22$. At odd $n\ge25$ it maximizes every $D_k$ except $D_2$, and also maximizes $D_2+D_3$. The four-arm tree $(1,1,m-2,m)$ has losses $4,7,12$ at indices $2,3,4$, whereas $T_2$ loses $5,5,10$. Thus the direct simultaneous comparison fails. For a weighted sum supported on these three indices, with nonnegative weights, $T_2$ is optimal exactly when $w_2\le2(w_3+w_4)$ at odd orders from 25. Pages 6–7 prove this by tracking the increments omitted by two long routes.

## Reproduce the checks

Run with C++17, Python 3.10 or later with assertions enabled, and Tectonic to rebuild the manuscript.

~~~sh
g++ -O3 -std=c++17 -Wall -Wextra -pedantic exact.cpp -o /tmp/tree-fourth
/tmp/tree-fourth | diff -u exact.txt -
python3 -B check.py | diff -u check.txt -
python3 -B census.py | diff -u census.txt -
tectonic proof.tex
~~~

- [Exact recurrence](exact.cpp) and [output](exact.txt) compute each minimum tail gap outside the path and unit-arm tripods at orders 12 through 63. The program roots at a branching vertex, keeps both sign counts, and handles three long arms separately. Each margin is a lower bound on the total gap beyond the fork, using possibly different optimizers at different indices.
- [Moving leaf and route checks](check.py) and [output](check.txt) compare (5) with direct distances at every placement from orders 15 through 100. Orders from 64 onward are supplementary. The six rows of route minima check the small rearrangement on page 6.
- [Independent census](census.py) and [output](census.txt) generate 32,508 unrooted trees through order 16 by leaf extension and deduplication at the center. Direct distances reproduce all overlapping tail optima from the recurrence.

## Sources and scope

[Tamura, Palacios and Petojević](https://arxiv.org/abs/2612.03860) relate the invariant to hitting-time asymmetry and pose the path comparison, which [trureturing](https://www.trureturing.org/research/tamura-palacios-petojevic-conjecture-7-2/) reports proved. This proposal uses the project's [second-place](../irregularity/README.md) and [third-place](../third/README.md) methods. It makes no priority claim. Independent human review and formal verification remain open.

**Next question.** Which tree first breaks the one-leaf pattern? The asymptotic rank leaves the exact maximizing shape outside this family unresolved. Compare two central leaves with branches of length two, keeping track of the middle-tail changes.
