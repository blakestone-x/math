# A multiscale bound for the pivot boundary of permutation patterns

## 1. The obstruction

A host is a permutation of length $m\ge2$. Its sites have two orders, position $x$ and value $y$, both numbered from one. A mask is a subset of the sites; its type is the standardized subsequence in position order. A witness of a type is any mask with that type. A type is repeated if there are at least two witnesses. A pivot at $z$ is a witness of a repeated type that omits $z$ and becomes unique among **all** masks upon adding $z$. Let $N_z(a)$ count pivots of type $a$ at $z$, taking zero for nonrepeated types.

Here is the issue with summing over sites. Large variability of two counts can allow many different pivots at one site. A separate estimate at each site might pay for many such contributions with the very same ambiguous gaps. We instead show that if a gap has a large rank difference, nearby selected sites must admit counterparts displaced in a prescribed direction and distance range. We charge the sites where this fails in either direction. The result is a bound over **all** type-site pairs with an explicit weight, and an unweighted bound on all pairs of bounded local sparsity. There is no assumption of bounded overlap.

Put $U=2^m$. For $o\in\{x,y\}$ write $\bar o$ for the other order. Use all gaps $0,\ldots,m$, with
$$
 B^o_g(Y)=\#\{w\in Y:o(w)\le g\},\qquad
 A^o_g(a)=\{B^o_g(Y): Y\text{ has type }a\}.
$$
Define
$$
 p_o(a)=\sum_g(|A^o_g(a)|-1),\qquad
 W_o=\sum_a p_o(a).
$$
Sum over all types present, including the empty one. In the notation of [2551](https://github.com/blakestone-x/math/blob/ceaf4f369eda0ca41640563caa678b263f7445d7/OEIS/A371823-fair-mask-one-site-aggregate-2551/theorem.md), $W_x=W_p,\ W_y=W_v$. We include all arguments here; the earlier one-site result is context, not a premise.

### Supported scales

Fix an integer $L\ge1$. At each type $a$ and site $z$ use
$$
  r_o(z)=|A^o_{o(z)}(a)|,\qquad
  D_o(z)=\max A^o_{o(z)}(a)-\min A^o_{o(z)}(a).
$$
Usually $a$ is suppressed. Use the scale list
$$
 \mathcal R=\{(1+i/8)2^k:0\le i<8,\ k\ge0,\ i,k\text{ integers}\}
                \cap[256L,m].
$$
A scale $R$ is **active** in order $o$ at $z$ if two ranks of $A^o_{o(z)}(a)$ have positive difference in $[R,9R/8)$. Define
$$
 \rho_R=\lfloor R^2/(1024L)\rfloor,\qquad
 I_z^o(R)=\{j\in\{0,\ldots,m\}: |j-o(z)|\le\rho_R\},
$$
$$
 H_z^o(R)=\min\bigl(m,4(L+\max_{u:\,o(u)\in I_z^o(R)}D_{\bar o}(u))\bigr).
$$
The set in the maximum contains $z$. Say that an active scale is **supported** if for each $\sigma\in\{-1,1\}$ there exists a host site $w$ with
$$
     3R/2\le \sigma(o(w)-o(z))\le11R/4,\qquad
     |\bar o(w)-\bar o(z)|\le H_z^o(R).                           \tag{1}
$$
No selection requirement is imposed on these peers. Write $h_o(z)$ for the maximum size of a set of supported scales in this order at this site such that successive scales in increasing order have ratio at least two. Use zero for an empty family. A supported scale is a condition on the two marginal rank sets and the host geometry, not on the number of pivot pairs.

### Finite bounds

Set
$$
 P=\sum_a\min(p_x(a),p_y(a)),\qquad
 \mathcal B_L=2^{26}L^2 P+2^{10}m^7 2^{-L}U.
$$

**Theorem.** The following two sums are each at most $\mathcal B_L$, where $P\le\min(W_x,W_y)$:
$$
 \sum_{a,z}\sum_{\substack{o=x,y\\r_o(z)\ge2}}
                          4^{-h_o(z)}r_o(z)^2,                     \tag{2}
$$
$$
 \sum_{a,z} \omega(a,z) N_z(a),\qquad
   \omega(a,z)=
     \max_{o=x,y}\left(4^{-h_o(z)}\frac{r_o(z)}{r_{\bar o}(z)}\right).
                                                                    \tag{3}
$$
In particular the pivot bound holds with weight $4^{-h_o(z)}$ when $o$ is the order with more ranks (either order on a tie), or with weight $2^{-h_x(z)-h_y(z)}$. These follow by taking the richer term or the geometric mean in (3).

**Fixed-sparsity corollary.** For every integer $q\ge0$ take any family of pairs $(a,z)$ for which at most $q$ other host sites $w$ satisfy both
$$
 |x(w)-x(z)|\le4(L+\max_u D_x(u)),\qquad
 |y(w)-y(z)|\le4(L+\max_u D_y(u)),                               \tag{4}
$$
with diameters evaluated for that type. The unweighted sum of $N_z(a)$ on this entire family is at most $4^{\lfloor q/2\rfloor}\mathcal B_L$. Indeed, every supported scale has $R\le D_o(z)$, so its two peers lie in (4). In one order the signed displacement intervals for scales separated by a factor of two are disjoint, since $11/4<2(3/2)$. Thus $2h_o(z)\le q$. The same unweighted conclusion with factor $4^b$ holds on any family having $h_o(z)\le b$ for the richer order, whether or not (4) has few peers.

**Conditional consequence for host sequences.** Put $L=128\lceil\log_2(2m)\rceil$, so the last term of $\mathcal B_L$ is at most $m^{-100}U$. On any sequence of hosts satisfying
$$
 P=o\left(\frac{U}{L\log L}\right),                              \tag{5}
$$
where $m\to\infty$ and unmarked logs are natural, the bound is $o(UL/\log L)$. In particular it suffices to have this smallness for $W_x$ alone. Thus all pivots at pairs with richer-order depth at most $\lfloor\log_4(\log L)\rfloor$ together number $o(UL)$. The same holds for all pairs with $h_x+h_y\le\log_2(\log L)$. If a separate argument gives at least $cUL$ pivots with fixed $c>0$, then all but a vanishing fraction lie outside both these families. We do not assume that such a sequence exists or verify (5) on any particular trajectory. This does not bound the unrestricted **unweighted** sum at the scale in (5), or settle a greedy conjecture.

## 2. Two tests for fair masks

For each order $o$, sign $\sigma$, $R\in\mathcal R$ and integer $H\in[0,m]$, let $E(o,\sigma,R,H)$ be the set of host sites $z$ for which **no** site $w$ satisfies (1) with this sign and with $H$ replacing $H_z^o(R)$. These are deterministic sets; they do not depend on a type. Increasing $H$ can only shrink the set.

A mask is good if both tests below pass:
1. In either order, on every interval of $\ell\ge1$ consecutive sites, its selected count differs from $\ell/2$ by at most $\sqrt{L\ell}$.
2. In every consecutive site interval in order $o$, if at least $L$ sites belong to $E(o,\sigma,R,H)$, at least one of those sites is selected. This must hold for **every** choice of the parameters.

In a uniform mask the bits are independent and fair. The centered count on an interval has exponential moment $\cosh(\lambda/2)^\ell\le\exp(\ell\lambda^2/8)$ by the power series. Markov at $\lambda=\pm4\sqrt{L/\ell}$ gives failure probability at most $2e^{-2L}$ there. With both orders the first test costs at most $2m(m+1)e^{-2L}$. Each nonvacuous second test at fixed parameters and interval costs at most $2^{-L}$. There are at most $8m$ scales, two orders, two signs, $m+1$ thresholds and $m(m+1)/2$ intervals per order, so the second test costs at most $16m^2(m+1)^2 2^{-L}$. Total failure probability is at most $68m^4 2^{-L}$.

Declare a type exceptional if **any** witness fails either test. Its other witnesses need not be bad. There are at most $68m^4 2^{-L}U$ exceptional types, by choosing one bad witness per such type. Their contribution to (2) is bounded by $2m(m+1)^2$ per type, hence by the last term of $\mathcal B_L$ in total. We handle (3) from (2) in §6.

## 3. From one large difference to a sparse set of unsupported centers

Fix a nonexceptional type $a$. Match any two witnesses in selected position order. This also matches them in selected value order, since their standardized permutations are equal.

Suppose that $(o,z,R)$ is active. Take two witnesses $Y_+,Y_-$ realizing the indicated positive difference. At every $j\in I_z^o(R)$ the difference
$$
              \delta(j)=B^o_j(Y_+)-B^o_j(Y_-)
$$
lies in $[15R/16,19R/16]$. Indeed its change from the center is at most $2\sqrt{L\rho_R}\le R/16$ by the first test. In particular the interval cannot contain gap 0 or gap $m$, where the difference vanishes. It has full size $2\rho_R+1\ge R^2/(1024L)$.

Suppose a site $u$ with $o(u)=j$ in this interval is selected in $Y_+$. Its mate $w$ in $Y_-$ is strictly later in order $o$, because its selected rank is $B^o_j(Y_+)>B^o_j(Y_-)$. The selected count in $Y_-$ after $u$ through $w$ is exactly $\delta(j)$. Conversely, if $u$ is selected in $Y_-$, its mate in $Y_+$ is earlier and the count in $Y_+$ after that mate through $u$ is $\delta(j)$. For the positive displacement magnitude $\ell=|o(w)-o(u)|$ either way,
$$
           |\ell/2-\delta(j)|\le\sqrt{L\ell}.
$$
If $\ell\le3R/2$, then $\ell/2+\sqrt{L\ell}\le (3/4+\sqrt{(3/2)/256})R<15R/16$. If $\ell\ge11R/4$, then $\ell/2-\sqrt{L\ell}$ is increasing there and at the endpoint it is at least $(11/8-\sqrt{(11/4)/256})R>19R/16$. Neither is possible.

In the other order, let $\ell'$ be the displacement magnitude. The selected count in the target witness on the interval between the two through-gaps equals the absolute difference of the two prefix counts at $\bar o(u)$, by equality of selected ranks at matched sites. This statement also allows zero prefix difference with nonzero displacement. Thus
$$
       \ell'/2\le D_{\bar o}(u)+\sqrt{L\ell'}
                 \le D_{\bar o}(u)+\ell'/4+L.
$$
So $\ell'\le H_z^o(R)$ by the choice of this local maximum and the trivial bound by $m$.

Consequently no site of $E(o,+1,R,H_z^o(R))$ in the interval is selected by $Y_+$, and none of the corresponding negative-sign set is selected by $Y_-$. Since **both** witnesses pass the second test, each of these sets has fewer than $L$ sites in the interval.

For fixed $o,R,j$, count all active but unsupported centers $z$ for which $j\in I_z^o(R)$. Split them at $j$ into the sites with $o(z)\le j$ and those with $o(z)>j$. In either nonempty part choose a center $z_*$ minimizing $H_z^o(R)$. All other centers of the part lie in $I_{z_*}^o(R)$, since their through-gaps are on one side of $j$ and within $\rho_R$ of it. Failure of a sign at their own threshold implies failure of that sign at the smaller threshold $H_{z_*}^o(R)$. The two tests just proved at $z_*$ therefore bound the part by $2L$. Thus the total load on $j$ for this order and scale is at most $4L$. This step does not assume a common pair of witnesses across centers.

## 4. Charging scales to one order

We give the estimates charging the position order. They also hold charging the value order, by interchanging the orders (the pattern becomes its inverse, and the same witnesses are matched). Both mask tests and the supported-scale definitions respect this exchange.

Let $Q_o(j)$ count scales $R\in\mathcal R$ for which $A^o_j(a)$ has a pair of ranks at distance in $[15R/16,19R/16]$.

For a nonempty finite set $A$ of real numbers the number of scales in the list for which a pair has difference in $[R/2,2R]$ is at most $64(|A|-1)$. Indeed, if a pair qualifies, the consecutive gaps $d$ of the sorted set between those two ranks are all at most $2R$ and sum to at least $R/2$. Charge the scale by
$$
                \frac2R\sum_{d\le2R}d
$$
using all consecutive gaps with multiplicity. For each of the eight geometric progressions forming the list, a particular gap $d$ pays at most $\sum_{R\ge d/2}2d/R\le8$ by geometric summation. This proves the count. In particular
$$
                        \sum_j Q_x(j)\le64 p_x(a).
$$

The key point for the other order is to pay with $p_x(a)$ again, not with $p_y(a)$. At any gap $j$ with $Q_y(j)>0$, the vertical rank diameter is at least $240L$, so $j\ge240L$. Take a maximal subset $A'_j\subseteq A^y_j(a)$ with all pairwise distances $>16L$. Every rank is within $16L$ of one chosen rank. Replacing both ends of an original difference changes it by at most $32L\le R/8$ for qualifying scales. Thus $Q_y(j)\le64(|A'_j|-1)$ by the same count.

Choose one witness per rank of $A'_j$. Each selects at least $8L-\sqrt{16L^2}=4L$ labels among the last $16L$ through $j$ in value order; call that list $J_j$. Two such witnesses selecting the same site $u$ in this list have distinct selected value ranks there, since that rank is within $[c-16L,c]$ for the chosen rank $c$ through $j$. Consequently their selected **position** ranks there are distinct as well.

Write
$$
          b_u=(|A^x_{x(u)-1}(a)|-1)+(|A^x_{x(u)}(a)|-1).
$$
If $b_u=0$ and a witness selects $u$, all witnesses select it at the same position rank and hence at the same value rank. Then their counts through $j$ differ by at most $16L$, which is impossible here. Thus a used label has $b_u\ge1$, and belongs to at most $|A^x_{x(u)}(a)|\le2b_u$ of the chosen witnesses. It follows that
$$
             4L |A'_j|\le2\sum_{u\in J_j} b_u.
$$
Each site occurs in at most $16L$ lists, and $\sum_u b_u=2p_x(a)$. Summing over these gaps gives $\sum_{j:Q_y(j)>0}|A'_j|\le16p_x(a)$. In particular
$$
           \sum_{o,j} Q_o(j)\le(64+64\cdot16)p_x(a)
                                      \le 2^{11}p_x(a).           \tag{6}
$$

For every active but unsupported triple, each gap of its interval has the corresponding scale counted in $Q_o(j)$. The load bound in §3 and (6) now give
$$
 \sum_{\substack{o,z,R\\\mathrm{active,\ unsupported}}} R^2
      \le 1024 L\sum_{\mathrm{same\ triples}} |I_z^o(R)|
      \le 2^{23} L^2 p_x(a).                                     \tag{7}
$$

### Short-range transfer for the small terms

We also have the coarser comparison
$
                         p_y(a)\le20L p_x(a).                      \tag{8}
$
For any gap $j$, look at the last $4L+1$ labels through $j$ in value order, truncating at the beginning. For $j\ge4L+1$ every witness selects at least one of these, since $\ell/2>\sqrt{L\ell}$ at $\ell=4L+1$. For a shorter prefix a witness may select none. Thus every positive count through $j$ is the selected value rank of the last selected label in this list.

Labels with $b_u=0$ have deterministic membership, and if selected they have fixed value rank as well. At most one such label can be last, namely the last of the deterministically selected labels with $b_u=0$. If one is selected then a zero count is impossible; if none is selected, the zero count contributes at most one possibility. Each remaining candidate $u$ with $b_u>0$ supplies at most $|A^x_{x(u)}(a)|\le2b_u$ selected value ranks, since the type sends each selected position rank to one value rank. Hence $|A^y_j(a)|-1$ is bounded by twice the sum of $b_u$ over the list. Each label occurs in at most $4L+1$ lists. Summing gives $p_y(a)\le 4(4L+1)p_x(a)\le20L p_x(a)$.

## 5. Extracting separated scales

Fix an order and a site with rank cardinality $r\ge2$, and let $h=h_o(z)$. If $r<1024L\,2^h$, then $4^{-h}r^2\le2048L(r-1)$.

Otherwise start with its set of $r$ ranks. Bisect the closed interval between the smallest and largest at its midpoint, assigning a possible midpoint rank to just one side. Retain a side with at least half the ranks. Repeat for $h$ bisections, using the extreme ranks of the retained set at each step. The $h+1$ resulting diameters, including the initial one, decrease by factors of at least two and are all at least
$$
                  r/2^h-1\ge r/2^{h+1}\ge512L.
$$
Round each diameter $d$ down to the greatest scale $R$ not exceeding it. This scale exists and is at least $8d/9$, since the full list has consecutive ratios at most $9/8$ and $d\le m$. The scales are active: $d\in[R,9R/8)$, also when the next scale would exceed $m$. They remain separated by factors of at least two: doubling a later rounded scale gives a list scale no larger than the preceding diameter. Thus at least one of these $h+1$ scales is unsupported, by maximality of $h$. For such a scale
$$
             R\ge\frac{4r}{9\cdot 2^h},\qquad 4^{-h}r^2\le6R^2.
$$
Use one unsupported triple for each such order and site, without repetition. By (7), the large-cardinality terms of (2) at this type sum to at most $6\cdot2^{23}L^2 p_x(a)$. The smaller ones cost at most $2048L(p_x(a)+p_y(a))$ by the distinct through-gaps. By (8), altogether this is at most
$
                   (6\cdot2^{23}+2048\cdot21)L^2 p_x(a).
$
By exchanging the orders we can replace $p_x(a)$ here by $\min(p_x(a),p_y(a))$ separately at each nonexceptional type. Adding the exceptional-type term proves (2), with room to spare.

## 6. From ranks to pivots

For a fixed repeated type, the two through-counts at an omitted site determine the enlarged type by specifying where to insert a new entry and its relative value. If the result is unique, its mask and the inserted position recover the actual site and then the original mask. Hence even across different insertion sites for this type, pivot slot pairs are distinct. In particular $N_z(a)\le r_x(z)r_y(z)$.

Consequently $\omega(a,z)N_z(a)\le\max_o 4^{-h_o(z)}r_o(z)^2$. A nonsingleton maximizing term is already in (2). When exactly one marginal is a singleton and a singleton term is used, charge at most one to the other order's through-gap excess. If both are singletons and a pivot exists, every other witness must select $z$, since a different witness omitting $z$ would give a second occurrence with the same two insertion slots. Thus the position gap **preceding** $z$ is ambiguous, as the two through-counts agree but the membership bits differ. Charge the sole possible pivot there.

At a nonexceptional type the extra charges total at most $2p_x(a)+p_y(a)\le22L^2p_x(a)$ by (8), since the gaps are distinct within each category and order. The total coefficient $6\cdot2^{23}+2048\cdot21+22$ is less than $2^{26}$. Again we may exchange the orders separately at each type, using the preceding value gap in place of the preceding position gap as needed. At an exceptional type the direct bound $\omega(a,z)N_z(a)\le(m+1)^2$ suffices, with the same exceptional-type budget as in §2. This proves (3).

See the [scope and finite diagnostics](reproduction.md).
