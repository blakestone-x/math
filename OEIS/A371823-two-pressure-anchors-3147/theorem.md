# Two pressure anchors and a two-thirds logarithmic deletion window (3147)

## 1. Statement

Use the same model as [3142](sources.md). From a fixed nonempty permutation seed, insert successive maxima, allowing all cyclic shifts throughout or forbidding them throughout. Choose any word maximizing $D$, the number of distinct standardized subsequences of all lengths including the empty one. Maximizing ties are arbitrary. For the actual chosen linear row $p_m$ let $b_m$ be the least sum of absolute differences in position and value over distinct sites (infinite for a singleton), $d_m=D(p_m)/2^m$, and $\ell=\log_2$. Write
$$
      \epsilon_m=2(d_{m+1}-d_m)_+,\qquad E=\{m:\epsilon_m>m^{-7/8}\}.
$$

**Theorem.** For every interval $I$ of $N$ consecutive row indices and every integer $M\ge2$,
$$
      \#\{m\in I\setminus E:b_m\le M\}
           \ll \frac{N M^{3/2}}{\ell(2N)}.                                  \tag{1}
$$
The same bound holds **without** $E$ in the prefix through $N$. Constants may depend on the seed only.

In particular for **each** nonnegative integer-valued $r(m)=o((\ell m)^{2/3})$, on a set of rows of natural density one, **simultaneously** for all $1\le k\le r(m)$, the $\binom mk$ deletions of $k$ entries give distinct patterns. Take $M=\max(2,1+\max_{m\le N}r(m))=o((\ell N)^{2/3})$ and use [Bevan, Homberger and Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25): the condition for $1\le k<m$ is $b_m\ge k+2$. For example $r(m)=\lfloor(\ell m/\ell\ell m)^{2/3}\rfloor$ eventually gives $O(N/\ell\ell N)$ exceptions through $N$.

Relative to 3142, the factor $M^2$ in its profile is replaced by $M^{3/2}$. We need a constant number of pressure anchors for each of two persistent classes instead of all the high labels of the first and last rows. Arcs in neither class require many interior splits, not just one. Two occupancy thresholds trade the total number of visits against the visits near these anchors.

This covers [OEIS A371822](sources.md) under either maximizing tie interpretation noted in 3142. It gives **neither** eventual success nor success at every row after six for [A371823](sources.md). There is no new individual row calculation or claim about one-step insertions from arbitrary parent circles.

## 2. Extending the pressure range

A directed arc is its clockwise route on the current oriented circle. Its cost is its length in edges plus the absolute difference of its endpoint labels. It is **visible** if the current linear cut does not cross it. The larger endpoint label is called its root. In a row outside $E$ with
$$
                  L/2<b_m\le L,\qquad L\le4(\ell m)^{2/3},                  \tag{2}
$$
for sufficiently large integers $L$, every visible arc of cost **at most $2L$** has its root within circular distance $R=10000L$ of one of the $q=32L$ highest labels. We give the parameter transfer in detail because 3142 states a narrower range.

Apply [3142 §§2–5](sources.md) at the breadth lower scale $L$, testing prescriptions and arcs up to $2L$. Take $B=(2L)^2$. Its guard and one-bit inputs (4)–(5) from [2361 §§2–3](sources.md) are unchanged:

* $B\le64(\ell m)^{4/3}$ is still polylogarithmic. Thus $4096\cdot2^{80}B^3\le m$ for large $m$. For $B^{10}\le j\le m+1$, $t=\lfloor j^{4/5}\rfloor$ is at least $2^{80} B^3$ for large $L$ and $4096t\le m$ for large $m$; $O((B+\ell j)^{3/2}j^{2/5})=o(j)$ uniformly. The other cutoffs from 3142 §2 start at $\sqrt{P_0}/2\ge B^8/2$ with $P_0=2^{\lceil16\ell B\rceil}$ and need run only to $O(B\sqrt m)<m$. The discarded fraction $O(2^{-B}+B^{3/2}m^{3/4}(B+\ell m)^{3/2}\epsilon_m)$ remains $O(2^{-B}+m^{-1/10})$.
* For $Q=2P_0^2$, the backward bound (6) of 3142 for at most $2L$ bits now costs $Q^{2L}$. Its binary logarithm is $O(L\ell L)=o(\ell m)$ by (2), also $o(B)$. Hence the discarded fraction for reaching any bad guard type is still $o(1)$, since the input fraction for that estimate is $O(B^4(\epsilon_m+2^{-B})+m^{-1/10})$.
* Use the **same** decoder steps $\lfloor L/256\rfloor,\lfloor L/16\rfloor$ from 3142 §3, since the separation used for two possible targets is $L/4$, not $2L/4$. With up to $2L$ specified sites the region still has size $O(B^4)=O(L^8)$. The list size remains $L^{Ck/L}$ for $k$ omissions. Discard maximal maps with $k>256L$ now. The mask union bound $\sum_{k>256L}e^{-k/16}$ is $O(e^{-16L})$; $2^{2L}$ times this bound or the missed-list cost $O(B^3 2^{-B})$ is $o(1)$. The total list size for $k\le256L$ is polynomial in $L$. Thus 3142 (10) gives at least $(c/2)2^{-s}L^{-C'}2^m$ types for any vector on any $s\le2L$ sites, with fixed positive seed density lower bound $c$.
* In 3142 §5 use the top $32L$ centers and gap radius $8192L$. A conflicting old extension with a top-band maximum at a farther center forces more than $256L$ crossings, unless some witness has at most $256L$ selections in the tested interval on that side. The estimate (11) becomes
$$
          O(B^4(\epsilon_m+2^{-B})+e^{-16L}+2^{-32L}+e^{-8192L/8})
                      =O(2^{-16L}),
$$
since $\ell m\ge (L/4)^{3/2}$. The unrotated insertion comparison bounds the ambiguous-type fraction at such a gap by the same order. Switching endpoints of any visible arc of cost at most $2L$ gives a lower bound $(c/2)2^{-2L}L^{-C'}$ at the gap after the earlier position, a contradiction for large $L$. Moving from the center gap to its label and to the root costs at most $2L+1$ extra edges. This proves the asserted pressure bound.

These are uniform estimates for the actual row. In particular the pressure input will apply to **other visible arcs** in that row, even if not shortest there.

## 3. Time blocks, bins and a weighted distance

Assume $M<(\ell N)^{2/3}$; otherwise (1) is trivial. Let $L\le 2(\ell N)^{2/3}$ be a sufficiently large dyadic integer. In $I$ select rows $m\ge\sqrt N$ outside $E$ with $L/2<b_m\le L$. They satisfy (2). Put $H=\lfloor(\ell N)/16\rfloor$; then $H>10R$ uniformly for large $N$. Split $I$ into successive blocks of $H$ rows, shortening the last if needed. Split the linear word of the terminal row $n=\max I$ into bins of $H$ consecutive labels **in position order**, with at most one shorter bin. These bins are fixed, and recuts do not affect the induced circular order on old labels.

As in [3142 §6](sources.md), discard any time block containing the larger label of some terminal pair whose circular position distance is at most $H$ and label difference at most $2H$. There are $O((1+3H)^3 2^{3H})$ such directed short arcs by 2361 §4 (12), so at most $O(\sqrt N)$ discarded rows. An entry is a label born in a remaining block. Distinct entries of the same block are more than $H$ apart in the terminal circle. So are an entry and any earlier label within $2H$ of it in value. In particular there is at most one entry of the block per bin.

Fix a remaining block $[u,v]$ containing a selected row. Its old set $A=\{1,\ldots,u-1\}$ is present throughout. Let $P_u(a)$ count entries whose bin contains at most $a$ sites of $A$. For any integer $1\le a\le6R$,
$$
                         \sum_u P_u(a)\ll aN/H.                             \tag{3}
$$
Indeed any full bin ever counted has at least $H-a$ labels born in $I$, so at most $N/(H-a)$ such bins are possible, plus the short bin. Each counted entry increases that bin's old occupancy at every subsequent block by at least one relative to its occupancy before this entry. At most one entry per bin per remaining block and monotonicity therefore allow at most $a+1$ in total per bin. This is independent of $n/N$.

Use the pseudometric $\delta$ on the terminal circle giving each incident edge half a unit for each endpoint in $A$. Distances are shorter path lengths, bounded above by the circular distance in any row in this block containing the two labels. Indeed the old interior letters of each terminal arc were already present there.

For any fixed anchor and $1\le a\le6R$, the number of entries of this block within $\delta$-distance $2R$ of it whose bins have **more** than $a$ old sites is at most
$$
                              2+4R/a.                                       \tag{4}
$$
If the circumference $|A|\le4R$, use the total number of bins with more than $a$ old sites. Otherwise shortest arcs from the anchor lie on a single arc of length at most $4R$ by taking the furthest reach on each side. Ordered along this arc, the entries are in distinct bins. The entire bin of each except possibly the first and last lies strictly between those extreme entries. All its old points count fully toward this length. This proves (4), including arcs past the cut and ties from zero edge lengths.

## 4. Two-anchor principle

Let $f,l$ denote the first and last selected rows of the block. Pay directly for selected $m<f+q$ (at most $q$). For each remaining selected $m$ designate **one** visible arc $e_m$ of cost at most $L$; such an arc exists by its linear breadth. Let $x_m$ be the root. We only need a pressure witness $z$ among the top $q$ at time $m$; it need **not** witness the designated arc. Every such $z$ is an entry since $z\ge m-q+1>f$, and any given $z$ serves at most $q$ rows.

Classify the designations:

1. **Old:** $x_m\le f$.
2. **Surviving:** $x_m>f$ and the same directed arc has cost at most $2L$ at $l$.
3. **Dying:** $x_m>f$ and its cost at $l$ is greater than $2L$.

Only designated rows in each class are considered in selecting its anchors. A row is not required to satisfy the defining inequality of another class.

**Old.** If the class is nonempty, take the latest old designation, with root $x_*$, as first anchor. If any old designation has $\delta(x_m,x_*)>4L$, take the latest of those, at index $j$, with root $x_j$, as second anchor. For each old designation at $m\le j$ both anchor arcs exist and have cost at most $L$ at $m$: they had both endpoints by $f$, their designations are no earlier than $m$, and directed lengths are nondecreasing under subdivision. They cannot both cross the actual cut there. Indeed two arcs of cost at most $2L$ crossing a common edge have roots at circular distance at most $4L$ and hence at most that far in $\delta$. Thus one anchor arc is visible and §2 gives a witness $z$ within $R$ of that anchor in $\delta$. For old designations after $j$, or all of them if there is no second anchor, the designated root is within $4L$ of $x_*$. Use the visible designated arc at $m$ itself. In all cases a witness is within $2R$ of one of at most two fixed anchors. In particular the argument does **not** require the first old arc to survive through $l$.

**Surviving.** Take instead the **earliest** designation in this class and the earliest whose root is more than $4L$ from the first in $\delta$, if any. At every designation in this class at or after the second index, both anchor arcs have already been born and both have cost at most $2L$, since this holds at $l$. Again they cannot both be hidden. Before that index, or without a second anchor, use the designated arc whose root is within $4L$ of the first. This supplies a witness within $2R$ of one of at most two fixed anchors. No arc is used before its birth.

**Dying.** Choose a maximal subset of these roots at pairwise $\delta$-distance greater than $4L$, recording one corresponding designation for each. The subset covers all dying roots within $4L$, so a witness from their own designated arcs lies within $2R$ of a chosen root. There are at most
$$
                              P_u(6R)/L                                     \tag{5}
$$
chosen roots. In fact, from its designation to $l$ the cost of each chosen arc increases from at most $L$ to more than $2L$. It has at least $L$ distinct internal splits after the designation, since each such split increases the length by one. At each of the first $L$ splits, with new label $t$, the path between the two original endpoints has length at most $2L$ just after splitting. Thus $\delta(t,x_m)\le 2L$. Also $t$ differs by at most $H+L\le2H$ from **each** original endpoint: the root was born in the block and the other endpoint differs from it by at most $L$. Hence its terminal bin lies strictly inside the original directed arc, since both original endpoints have terminal circular distance greater than $H$ from $t$. This bin has at most $2L$ sites of $A$ because the old set was already present at the split. So $t$ counts in $P_u(6R)$. The charged entries cannot be shared by two chosen roots, by the triangle inequality and the strict separation. This proves (5). No claim is made that the final cost of a dying arc is bounded above.

## 5. Balancing the two thresholds

Use $a=\lceil\sqrt L\rceil$. All serving entries with at most $a$ old sites in their bins are counted by $P_u(a)$, with **no anchor multiplicity**. By (4)–(5) all other serving entries number at most
$$
                (2+4R/a)\big(4+P_u(6R)/L\big).
$$
Thus the selected rows in this block number at most
$$
            q+q\left(P_u(a)+(2+4R/a)\big(4+P_u(6R)/L\big)\right).
$$
Sum over at most $\lceil N/H\rceil$ blocks and apply (3) at **both** thresholds. The bound, including discarded blocks, is
$$
 O\!\left(\sqrt N+\frac{Nq}{H}\left[1+a+(1+R/a)(1+R/L)\right]\right)
                        =O(N L^{3/2}/\ell(2N)).
$$
Sum geometrically over the dyadic scales up to the first power of two at least $M$. The bounded initial scales use a single fixed threshold in 2361 (1); at most $\sqrt N$ earlier rows have been skipped. This proves (1), with bounded $N$ absorbed by the constant. By the bounded sum of $\epsilon_m$ from 3142 §2, $\sum_{m\in E}m^{-7/8}<\infty$ uniformly, so the prefix costs only an extra $O(N^{7/8})$.

The proof needs only the actual maximizing-word comparison and density inputs of 3142, not any assumed sparsity of hidden arcs along a subsequence. See [sources.md](sources.md) for references and diagnostics. No priority, formal verification or external review is claimed.
