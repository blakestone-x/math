# Density-one prolificity of the actual greedy rows

Consider the maximum-insertion process of
[OEIS A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq)
starting at any fixed finite nonempty permutation. At each step
maximize the number of distinct standardized subsequences of all
lengths, allowing arbitrary cyclic shifts (or, throughout, no shifts).
Ties can be resolved arbitrarily. Include the empty pattern when
computing the density $d_m=2^{-m}D(p_m)$. All conclusions below apply
to the **actual chosen linear word**.

**Theorem.** For each fixed positive integer $k$, the rows with fewer
than $\binom{m}{k}$ distinct patterns obtained by deleting $k$ entries
have natural density zero. In particular
[OEIS A371823](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq)
has $T(m,m-2)=\binom m2$ on a set of indices of density one.

More precisely, put $w_m=m^{3/4}(1+\log_2 m)^4$. The exceptional rows
are contained in the union of a set $E$ with
$\sum_{m\in E}1/w_m<\infty$ and a set of upper Banach density zero
(i.e., $o(T)$ occurrences uniformly over intervals of $T$ consecutive
indices). In particular the longest consecutive run of failures
through $m$ is $o(w_m)$.

This still allows infinitely many exceptions. It is not a proof
of the all-row conjecture for $m>6$, nor of eventual prolificity.

## 1. Inputs and terminology

By [Bevan, Homberger and Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3),
a row of length $m>k$ is $k$-prolific exactly when all linear
position-plus-value distances are at least $k+2$.
On an oriented circle call an arc short at threshold $M$ if its
clockwise length in edges plus the absolute difference of endpoint
labels is at most $M$. For $m>2M$ the orientation is unique if there
is any such arc for a given pair. It is visible if it does not
cross the actual cut, so its length is its linear position distance.
It suffices to count rows with a visible short arc at $M=k+1$.

Use two inputs proved in [Stable prescriptions and a common recut,
§3](theorem.md):

* For each fixed $M$ there are at most $J_M$ short arcs at any row,
  bounded uniformly even counting those crossing the cut. Enlarge the
  bound for the finite initial segment. This needs only that the
  densities are bounded below by a positive constant.
* There is a set $E$ with $\sum_{m\in E}1/w_m<\infty$ such that, in
  any interval of $T$ rows, each fixed pair present throughout has a
  visible short arc in at most $O(T/\log(2+T))$ rows **outside $E$**,
  uniformly in the pair and interval. This is the localization and
  history estimate before adding back the exceptional rows.

The second input alone concerns fixed labels: a fresh pair could
in principle take over at each step. The next observation deals
with this issue. It uses just the first input and the insertion rule,
not the score comparisons or a choice of cut.

## 2. A branching obstruction to frequent short births

For fixed positive integers $K,l$, count the directed arcs of length
exactly $l$ at the instant their later endpoint $n$ is inserted, with
endpoint label difference at most $K$. Count arcs, not just rows, and
only use rows larger than the seed and $2l$. Write $Y_{K,l}(I)$ for
the number so born in an interval $I$. We claim that

$$
 \beta_{K,l}:=\limsup_{T\to\infty}\ \sup_{|I|=T}
       \frac{Y_{K,l}(I)}{T}=0.
 \tag{1}
$$

There are at most two such births per step, one in each direction
from the new letter, so always $\beta_{K,l}\le2$.

Fix a positive integer $H$. A born arc persists without change until
the first insertion into one of its edges. If there is no such
insertion within the next $H$ steps, it occurs unchanged for at
least $H$ rows from its birth. For births in $I$ of length $T$,
all these rows are in the right-enlarged interval $I^+$ of length
$T+H$. At every row at most $J_{K+l}$ arcs can be so present, hence
there are at most $J_{K+l}(T+H)/H$ such slow births.

For $l=1$ each of the other births is an edge that splits within
$H$ steps. That split produces **two** new edges incident with the
new letter, both with endpoint differences at most $K+H$. No
insertion splits two different edges. Consequently

$$
 2Y_{K,1}(I)\le Y_{K+H,1}(I^+)+2J_{K+1}(T+H)/H.
$$

Let $\beta^*=\sup_K\beta_{K,1}\le2$. First take the interval limsup
for fixed $K,H$, obtaining
$2\beta_{K,1}\le\beta^*+2J_{K+1}/H$. Now send $H$ to infinity
at fixed $K$, and only then take the supremum in $K$. Thus
$2\beta^*\le\beta^*$, proving (1) for edges.

For $l>1$ the first split creates two subarcs of positive lengths
summing to $l+1$, at least one of them shorter than $l$.
It has the new letter as an endpoint and the label difference is
at most $K+H$ for a split within $H$ steps. At that insertion
there are at most $l$ length-$l$ arcs through the split edge in
the preceding row. Thus

$$
 Y_{K,l}(I)\le l\sum_{j=1}^{l-1}Y_{K+H,j}(I^+)
                  +J_{K+l}(T+H)/H .
$$

Take the interval limsup for fixed $K,H$, use induction on $l$ and
then let $H$ grow. This proves (1). In particular the number of
births of short arcs at any fixed threshold is $o(T)$ uniformly:
sum over the finitely many lengths $1\le l<M$, taking $K=M$.
The finite seed and any excluded initial rows do not affect (1).

## 3. From fixed pairs to all pairs

Fix a large integer block length $L$. Divide a long interval of $T$
rows into consecutive full blocks of that length, dropping at most
$O(L+M)$ rows for boundary effects and the first $2M$ rows or seed.
In each block, any short arc between labels already present just
before the block was short then: oriented lengths never decrease.
There are at most $J_M$ such arcs to track. By the second input
the total number of nonexceptional rows with any of them visible
over all blocks is at most

$$
 C J_M T/\log(2+L).
$$

Every other short arc in a block was born there and was then short.
Each such birth can account for at most $L$ rows of that block.
Their total contribution is at most $L\,o(T)$ by (1), uniformly
in the interval. Hold $L$ fixed when taking the interval limsup
after division by $T$, then let $L$ tend to infinity. The rows with
a visible short arc outside $E$ therefore have upper Banach density
zero, as asserted.

Finally $|E\cap[1,m]|=o(w_m)$ by monotonicity of $w_m$ and the
summable tail. Since $w_m=o(m)$, the natural density conclusion
follows. In any sufficiently long run of failures at least half
the rows must be in $E$, giving the stated run bound.

## Reproduction and limits

Run `python3 -I -B births.py` and compare [the replay](births-replay.txt).
It checks the split charges on branched and moving insertion histories
and the cut-independent birth bookkeeping, not the asymptotic theorem.
The score is not needed to test these combinatorial steps. The
literature and previous-work scope of [the companion proof](theorem.md)
apply here. No external review or historical priority is asserted.
