# Independent internal review: additive bounds for two rich distances

**Verdict: pass.** Reviewed `theorem.md`, SHA-256 `61f7faef330ca993e9407b89704466df5cdbce745857af52bff9b6b6ec4059bb`. I reconstructed the necessary slack argument from [2128](../two-rich-distance-matching-stability-2128/theorem.md), SHA-256 `5530fcb1d9c688d38f8e8be39e1fb7f1041f3c2ed6e860275085f59025ec9651`, and independently checked the attainment construction. This is a mathematical audit, not formal verification, external peer review or a novelty claim.

## Counting and the partner correction

For a cover of size $t$, the number of unordered paths of length two with ends among the pins is at most $8\binom t2$. Count by middle vertex. Outside the cover, $\binom d2\ge2d-3$; inside, $\binom d2\ge d-1$. The degree sums into the pins are respectively the number of cross edges and twice the number of internal edges. Thus the path count is at least $2E-3n+2t\ge n+4+2t$, giving the stated bound.

For a maximum matching, take the selected endpoints $V$, partners $W$ and unmatched vertices $U$ as in the paper. Two distinct unmatched neighbors at opposite ends of one matched edge would give an augmenting path. Hence a partner of a pin having two or more unmatched neighbors has none, and every other partner has at most one. Two partners of good pins cannot be adjacent since each of their pins has at least two choices, so distinct unmatched neighbors can be chosen for an augmentation. Consequently $W$ has at most $(m-1)B$ internal edges and at most $B$ into $U$. With $B=0$, the pins form a cover.

For $B>0$ I obtain
$$
 e(V,U)=n-2m+4m(m-1)-D-Q,\qquad
 e(V)+e(V,W)\le2m+D/2.
$$
The latter follows by using $d/2\le(1+\binom d2)/2$ on $V$ and $d\le(3+\binom d2)/2$ on $W$, since these vertices together consume at most $D$ common-neighbor slots. The bad-pair count separately forces $D\ge7[B(m-B)+\binom B2]$. Summing the edge estimates gives the stated slack inequality without counting the same deficit twice. For the concave lower bound in $B$, the endpoint margins over $2m+2$ are $(m-11)/2$ and $(3m^2-15m-8)/4$. Both are nonnegative for $m\ge11$. Completing the square gives $4(m-3/4)^2\ge n+25/4$.

## Rigid blocks and possible unintended contacts

The Boolean construction has $\binom83+\binom84=126$ sites. Each color supplies $4\binom73=140$ distinct edges, since each triple and containing quadruple determines the added vector. All subset-sum inequalities persist for small positive perturbations. For each fixed order there are finitely many inter-block pairs; their initial separations are positive and below $1.1$. Thus the two circle branches persist, opposite signs starting more than $1.5$ apart. At positive perturbation the assignment is determined by the two measured ranges. Strict size conditions persist on a product of small open sets of rigid motions.

I checked the avoidance argument also for two pairs that use exactly the same two blocks. After excluding coincidences with pins by a translation of a defining block not containing the third pin, let $P$ be a pin in the second pair but not the first. Its mate $Q$ belongs to a different block. If $P$ shares a block with one first-pair pin $A$, a small rotation about $A$ keeps the first satellite $Y$ and $Q$ fixed and moves $P$ on a positive-radius arc. Otherwise $P$ has an open disk of motion. Coincidence with $Y$ requires a prescribed range from $P$ to $Y\ne A$. A contact requires the second satellite to lie at the intersection of circles centered at $Q$ and $Y$, which are distinct. At most two positions per contact length result, and a candidate equal to the pivot is already excluded by the no-pin condition. Thus no forbidden equality occupies an open set, including when the pairs also share one pin. Finitely many open dense exclusions suffice. Extra edges meeting pins do not harm the cover.

## Exact orders and partial packets

Since $\sum s_i^2\le126t$, the site count before deletion is at least $4t^2-503t$. At $t=z+64$, $z=\sqrt n/2$, its margin over $n$ is $9z-15808\ge2192$ in the stated range, and rounding up increases the margin. All pins can be retained. After removing whole packets and then $r\le7$ more satellites, the retained defining incidences at each label number at least $n-t-r$: each removed satellite costs at most two, and a whole packet supplies exactly eight at each label. This implies the paper's weaker $n-t-14$ bound. The $140k$ internal edges per label are disjoint from the defining incidences; the resulting margin $14k-l-14\ge85$ is strictly positive. The example therefore works for every integer $n\ge16\,000\,000$. It proves a bounded additive error, not the exact additive optimum.
