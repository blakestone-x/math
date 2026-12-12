# The third-largest total transmission irregularity of a tree

12 December 2026 · AI-assisted proof proposal for independent review

[Seven-page paper](proof.pdf) · [Editable LaTeX](proof.tex) · [Independent checks of second place](second-audit.md) · [Tree project](../README.md)

For a tree, sum distances from each vertex to all vertices. Total transmission irregularity adds the absolute differences between these sums over unordered pairs. With $m=\lfloor n/2\rfloor$, the three largest distinct values for $n\ge15$ occur uniquely up to isomorphism at

1. the path,
2. the tripod $(1,m-1,n-m-1)$,
3. the tripod $(1,m-2,n-m)$.

The last two trees come from attaching a leaf to the path on $n-1$ vertices. Move the attachment one step from a center toward the nearer end to go from second place to third. At order 16 the three totals are 2688, 2594 and 2592. [All small orders and ties](census.txt) include two third-place winners at each of orders 8 and 10.

## Simultaneous comparison

Let $D_k$ be the sum of the $k$ largest transmissions minus the sum of the $k$ smallest. For $n\ge16$, exclude the path, the second-place tree and the end fork $(1,1,n-3)$. The third-place tree simultaneously maximizes every $D_k$ among the remaining trees. Thus it maximizes every nonnegative weighted combination on that class. The exact loss from the path, with $U=\lfloor k^2/4\rfloor+\mathbf1_{n\equiv k\pmod2}\lfloor k/2\rfloor$, is

$$
\Lambda_k=\begin{cases}
\min\{U,n-2+2\mathbf1_{2\mid k}\},&n\text{ even},\\
\min\{U+2\mathbf1_{2\mid k},n+1\},&n\text{ odd}.
\end{cases}
$$

The loss in total irregularity is $\sum_{k=1}^m(2-\mathbf1_{2k=n})\Lambda_k$. At $n=15$ that formula still gives the third-place gap, 92, but the simultaneous assertion fails. The tripod $(1,2,11)$ has $D_7=194$, exceeding 193 for $(1,5,8)$.

The key reduction excludes all shapes except a path with one extra leaf. While the attachment moves, the original vertices stay in a fixed order by transmission. Inserting the leaf in the upper tail gives a discretely concave deficit, so its minimum occurs at an endpoint.

## Exact checks

The analytic proof handles $n\ge64$. The finite part uses standard-library Python 3.10 or later with assertions enabled.

~~~sh
python3 -B census.py | diff -u census.txt -
python3 -B check.py | diff -u check.txt -
tectonic proof.tex
~~~

- [Direct enumeration](census.py) gives [81,134 trees at orders 4 through 17](census.txt). Rooted multisets at the centroid, or unordered pairs of equal halves, cover each shape once. Distances use breadth-first search.
- [Branch recurrence](check.py) gives [864 lower bounds](check.txt) at orders 16 through 63. The scores printed are minima after dropping the sign quotas, so they may underestimate actual losses. Every excluded shape is covered by the three branch types and final degree cases on page 7. Direct distances test every tripod with a unit arm in this range.
- At odd order the relaxed $k=2$ bound can be too weak. At $n=17$ it gives 2 instead of 3. Page 6 uses routes to the top two vertices for this index at every odd order.

[Tamura, Palacios and Petojević](https://arxiv.org/abs/2612.03860) identify the invariant with hitting-time asymmetry on trees and give the positive combination of tails in Theorems 4.1 and 6.2. Their Conjecture 7.2 concerns the maximum at the path, which [trureturing](https://www.trureturing.org/research/tamura-palacios-petojevic-conjecture-7-2/) reports proved. This work extends the [sharp gap per index](../proof.pdf) and the [second-place classification](../irregularity/README.md). Searches under both names of the invariant found no earlier third-place result. Priority and independent review remain unconfirmed.

**Next question.** For fourth place, when does a second outward step beat the end fork? The upper-insertion endpoint and the first two tail sums must both be considered. The argument here does not rank those trees.
