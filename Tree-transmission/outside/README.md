# Two leaves at the center

12 December 2026 · AI-assisted proof proposal for independent review

[Nine-page manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Tree project](../README.md)

For every $n\ge21$, the unique tree with greatest total transmission irregularity outside the path and tripods having a unit arm is **a path on $n-2$ vertices with two leaves attached at the same central vertex**. Its four arms have lengths

$$
1,\quad 1,\quad \lfloor(n-3)/2\rfloor,\quad \lceil(n-3)/2\rceil .
$$

The cutoff is sharp. At 20 vertices the tripod $(2,8,9)$ scores 6,244, beating this construction by 14. The table on page 8 gives all earlier orders. The only ties within the outside family occur at orders 9 and 13. At 14 the winning tripod also ties a unit-arm tripod.

## Exact rank

A vertex transmission sums distances from that vertex. The score $\mathcal A$ sums absolute transmission differences over unordered pairs. Rank counts distinct scores from largest down. For $n\ge21$ write $B_n$ for the winner above, $m=\lfloor n/2\rfloor$, $T_i=(1,m-1-i,n-m-1+i)$ and $F=T_{m-2}$. Let $J$ count the offsets $0\le i<\lceil\sqrt n\rceil+1$ at which $T_i$ beats $B_n$.

The exact rank is $3+J$, reduced by one if the end fork $F$ ties one of these $J$ trees. They form a strictly ordered initial segment, so binary search suffices. The path, the segment and the fork are the entire list ahead. A unit-arm tripod shares the winning outside score precisely when $T_J$ does. This happens at $n=27$ and 86, with ranks 7 and 10. The [previous estimate](../fourth/README.md) was $\sqrt{n/2}+O(1)$.

## Why diameter matters

The outside family consists exactly of trees of diameter at most $n-3$. For diameter at most $n-4$ and $n\ge112$, each difference between the sums of the largest and smallest $k$ transmissions loses at least

$$
3\min\{\lfloor k^2/4\rfloor,n-10\}
$$

from the path. The proof charges each branch for vertices outside a longest downward route. Summing excludes all shorter diameters. For diameter $n-3$, moving a group of attachments against fixed optimal coefficients eliminates every site except those near the center or at the last feasible position. The final comparisons use the full score. Tail-by-tail optimality fails. For example, at odd orders the centered winner loses one at the first tail whereas shifting both leaves one step can lose zero.

**Correction during review.** In (6) the coefficient of $U$ inside the subtracted term is $a-(2t-1)/2-\chi$. The earlier draft omitted $tU/2$ from the contribution of the fixed vertices. Since $\chi=1$ requires $t=1$, the revised lower bound still excludes every intermediate position. The theorem, cutoffs, ranks and numerical tables are unchanged.

## Reproduction

Run from this directory with C++17, Python 3.10 or later with assertions enabled, and Tectonic.

~~~sh
g++ -O3 -std=c++17 -Wall -Wextra -pedantic diameter.cpp -o /tmp/tree-diameter
/tmp/tree-diameter | diff -u diameter.txt -
g++ -O3 -std=c++17 -Wall -Wextra -pedantic audit.cpp -o /tmp/tree-audit
/tmp/tree-audit < diameter.txt | diff -u audit.txt -
python3 -B census.py | diff -u census.txt -
python3 -B check.py | diff -u check.txt -
tectonic proof.tex
~~~

- [Height recurrence](diameter.cpp) and [transcript](diameter.txt) give the order followed by the minimum loss at each tail for diameter at most $n-4$, orders 7–111. Different tails may use different trees.
- [Independent recurrence](audit.cpp) and [output](audit.txt) partition by branch sizes and reproduce all 3,016 entries from 17 through 111.
- [Direct census](census.py) and [output](census.txt) generate 32,508 unrooted trees through 16 and recover the other 55 entries.
- [Placement and rank checks](check.py) and [output](check.txt) cover 109,234 placements at diameter $n-3$ for orders 5–111, the 19 central comparisons, and rank cutoffs through 441. Pairs in the placement output are zero-based spine sites, triples are arm lengths. The margin is a lower bound for the loss of shorter-diameter trees relative to the winner.

## Sources and limits

[Tamura, Palacios and Petojević](https://arxiv.org/abs/2612.03860) relate the invariant to hitting-time asymmetry and pose the path comparison, which [trureturing](https://www.trureturing.org/research/tamura-palacios-petojevic-conjecture-7-2/) reports proved. The proof uses the project’s [nonpath comparison](../proof.pdf) and [fourth-place analysis](../fourth/proof.pdf). No priority claim is made. The proof and its finite computation await independent human review and formal verification.

**Next question.** Determine all orders where a unit-arm tripod ties $B_n$. The crossing criterion gives an exact finite test at each order. It leaves the global pattern unresolved.
