# A fair-mask bound for the largest one-site pivot count in each type

## 1. Statement

A host is a permutation of length $m\ge2$, with sites $z$ numbered in position and value by $x(z),y(z)\in\{1,\ldots,m\}$. A mask $Y$ is a subset of the sites. Its type is its standardized subsequence in position order. Include the empty type. A mask is unique if no other mask has its type; a type with at least two witnesses is repeated. A **pivot** at $z$ is a repeated-type mask $Y$ omitting $z$ for which $Y\cup\{z\}$ is unique among all masks.

Let $N_z(a)$ count pivots at $z$ of base type $a$. It is zero for nonrepeated types. Put $U=2^m$. For gaps $0\le g\le m$ let $B_g(Y)$ and $C_g(Y)$ count the selected sites in the first $g$ positions and among the smallest $g$ values, respectively. Write
$$
\begin{aligned}
 R_g(a)&=\{B_g(Y):Y\text{ has type }a\},&
 V_g(a)&=\{C_g(Y):Y\text{ has type }a\},\\
 p(a)&=\sum_g(|R_g(a)|-1),&
 v(a)&=\sum_g(|V_g(a)|-1),\\
 W_p&=\sum_a p(a),& W_v&=\sum_a v(a).
\end{aligned}
$$
These are costs for the number of distinct ranks, not for the difference between extreme ranks. All type sums use only types present in the host; logs are natural.

**Theorem 1 (one site per type).** For every real $t\ge1$,
$$
 \sum_a\max_z N_z(a)
 \ \le\ 16t\sqrt{W_pW_v}+2m(m+1)^3e^{-2t}U.                    \tag{1}
$$
In particular $t=52\ln(2m)$ gives
$$
 \sum_a\max_z N_z(a)
 \ \le\ 832\ln(2m)\sqrt{W_pW_v}+m^{-100}U.                    \tag{2}
$$
The site can be chosen separately and adversarially for each type. The [single-type construction in 2534](https://github.com/blakestone-x/math/blob/828ddff74415ce0df5b4da3bd6c8ee82b3d96921/OEIS/A371823-sharp-one-site-pivot-bound-2534/theorem.md) gives nearly quadratic growth in a single type's rank budget. In contrast, (2) costs at most a logarithm times the sum of the host's two rank budgets, apart from a negligible fraction of all masks. We make no assumption on density or breadth.

Theorem 2 below treats many sites per type under an overlap condition. We do **not** prove (2) with an unrestricted sum over all sites, or draw any conclusion about the actual greedy sequence.

## 2. Exceptional types and local cost

For a fixed type $a$ abbreviate
$$
                 r_z=|R_{x(z)}(a)|,\qquad s_z=|V_{y(z)}(a)|.
$$
The slots of a pivot are the two counts through $z$ in the two orders. They specify the enlarged type: insert after the first count with relative value one more than the second count. Uniqueness recovers the enlarged mask; the inserted position then recovers the actual host site and, by erasing it, the base mask. Thus for fixed $a$ the slot-pair map is injective **even over different insertion sites**. This gives the two bounds
$$
               N_z(a)\le r_zs_z,\qquad
               \sum_z N_z(a)\le(m+1)^2 .                       \tag{3}
$$

Call a mask bad if in either host order some nonempty consecutive interval of length $\ell$ contains a selected count differing from $\ell/2$ by more than $\sqrt{t\ell}$. Call a type exceptional if **any** of its witnesses is bad, whether or not that witness participates in a pivot.

**Exceptional-type estimate.** The number of exceptional types is at most $2m(m+1)e^{-2t}U$, and their combined number of pivots, summed over **all** sites, is at most $2m(m+1)^3e^{-2t}U$.

Indeed a uniform mask has independent fair membership bits. The centered count on a fixed interval has exponential moment at $\lambda$ equal to $\cosh(\lambda/2)^\ell\le e^{\ell\lambda^2/8}$, by comparing power series. Markov with $\lambda=\pm4\sqrt{t/\ell}$ bounds the two tails together by $2e^{-2t}$. There are $m(m+1)$ intervals counting both orders. The number of exceptional types is at most the number of bad masks, since each mask belongs to just one type. Apply the second bound in (3).

**Local cost.** In a nonexceptional repeated type, take a position gap $g$ with $r=|R_g(a)|\ge2$. Let $d$ be the difference of its extreme ranks. Define the gap interval
$$
             J_p(g)=\{j\in\{0,\ldots,m\}: |j-g|<d^2/(4t)\}.
$$
Both witnesses achieving the extremes are good. In passing to a gap $j$ the difference of their counts changes by at most $2\sqrt{t|j-g|}$, by applying the interval test to each mask. Thus **every** gap in $J_p(g)$ is ambiguous, meaning its rank cardinality is at least two. Neither end gap can be included, as the witnesses have the same size. In particular there is no truncation of this open interval, even at a gap near an end. Its cardinality is $2\lceil d^2/(4t)\rceil-1\ge d^2/(4t)$. Since $d\ge r-1\ge r/2$,
$$
             r^2\le16t\,|J_p(g)|\le16t\,p(a).                  \tag{4}
$$
If $r=1$, the bound $r^2\le16t\,p(a)$ still holds: distinct masks cannot have identical paths of prefix counts. The identical argument in value order defines $J_v(g)$ for ambiguous gaps and gives $|V_g(a)|^2\le16t\,v(a)$ at every gap.

Now (3) and (4) give $\max_z N_z(a)\le16t\sqrt{p(a)v(a)}$ outside the exceptional types. Sum and use Cauchy–Schwarz, adding the exceptional-type estimate only once. This proves (1); substitution gives (2) since $2m(m+1)^3(2m)^{-104}\le m^{-100}$.

## 3. Many sites: an overlap bound

At each nonexceptional repeated type choose an arbitrary subset $Z_a$ of sites. For its sites with $r_z,s_z\ge2$ write
$$
                  J_z^p=J_p(x(z)),\qquad J_z^v=J_v(y(z)).
$$
Let $\lambda_p(a)$ be the largest number of these position intervals containing a common gap, and define $\lambda_v(a)$ analogously. Both are zero for the empty family.

**Theorem 2 (bounded overlap).** At each such type,
$$
 \sum_{z\in Z_a} N_z(a)
 \le 3p(a)+2v(a)+16t\sqrt{\lambda_p(a)\lambda_v(a)p(a)v(a)}.    \tag{5}
$$
Consequently if $\lambda_p(a)\lambda_v(a)\le K^2$ at all these types, $K\ge0$, their combined contribution plus **all** pivots on exceptional types is at most
$$
           3W_p+2W_v+16tK\sqrt{W_pW_v}+2m(m+1)^3e^{-2t}U.
$$

For sites with both cardinalities at least two, (4) bounds the sum of $r_z^2$ by $16t\lambda_p(a)p(a)$: each charged gap is ambiguous and used at most $\lambda_p(a)$ times. Use the value version for $s_z^2$, then (3) and Cauchy–Schwarz. This gives the square-root term of (5).

If exactly one cardinality exceeds one, (3) costs at most twice the excess in that order. Different sites have different gaps through them in each order, so the total cost here is at most $2p(a)+2v(a)$. If both are one and there is a pivot, any other witness must contain $z$, since an alternative omitting $z$ would give a second mask with the same enlarged type. The two masks therefore have different counts immediately **before** $z$ in position, since their counts agree immediately after. Charge the sole possible pivot to that preceding gap. These preceding gaps are distinct, giving the additional $p(a)$. This proves (5) and the combined bound.

## 4. An alternative condition using only one order at a time

Here is a version allowing unbounded overlap in either order separately. It pinpoints one way that a remaining obstruction must be organized. Work inside one nonexceptional repeated type on a chosen family $Z$ of sites with $r_z,s_z\ge2$ and $N_z(a)>0$. Give each site weights
$$
           w_z^p=N_z(a)/r_z^2,\qquad w_z^v=N_z(a)/s_z^2 .
$$
For a subfamily $F\subseteq Z$ and $z\in F$, put
$$
       M_o(z,F)=\sum_{u\in F:\ J_u^o\cap J_z^o\ne\varnothing} w_u^o,
                         \qquad o\in\{p,v\},
$$
including $z$ itself. For $K\ge0$ the following alternatives cover all cases:
* Some nonempty $F\subseteq Z$ has **both** $M_p(z,F)>K$ and $M_v(z,F)>K$ at every $z\in F$.
* $\sum_{z\in Z}N_z(a)\le16tK(p(a)+v(a))$.

Indeed, if the first condition fails, repeatedly remove a site having $M_o\le K$ in at least one order for the current family, assigning it to that order. At any gap the sites assigned to its order and covering it have total weight at most $K$: at the first removal among them, every other such interval is still present and meets the removed one. By (4), a site assigned to position satisfies $N_z(a)\le16t\, w_z^p|J_z^p|$; sum first over gaps, all ambiguous, to obtain $16tKp(a)$. The same argument gives $16tKv(a)$ in value order.

This last test is sufficient for a bound when the indicated subfamily is absent. Presence of the subfamily alone does not imply a large pivot count.

See [sources and finite checks](reproduction.md).
