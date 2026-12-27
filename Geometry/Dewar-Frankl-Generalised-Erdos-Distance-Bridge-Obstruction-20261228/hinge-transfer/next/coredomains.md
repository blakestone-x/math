# Two restricted vertices in a bridgeless drawing

**Proposed auxiliary lemma for independent review.** This note uses the path and cycle arguments of [Dense families of planar distance drawings](../../beyond-bridgeless/dense.pdf) ([source](../../beyond-bridgeless/dense.tex)), including the uniform ordered-pair weak pinned theorem cited there. The extra estimates below concern two designated vertices that can range over a relatively small subset. No bound on collinearity is assumed.

## 1. Statement

Let $F$ be a fixed connected simple bridgeless graph on $w$ vertices, with distinct designated vertices $u,v$. Write $P$ for a set of $n$ points in the plane and $L=\log(2n)$. Fix $D>0$ and $0<\epsilon<1$. For large enough $n$ there is a set $P_0\subseteq P$, $|P_0|\ge (1-\epsilon)n$, with the following property for **every** $X\subseteq P_0$ of size $s\ge n/L^D$.

There is a family of injective drawings of $F$ with $u,v$ in $X$ and all other vertices in $P$, of size at least

$$
 (1-\epsilon)s^2 n^{w-2}.
$$

For either of $u,v$, fixing its position and the full ordered edge-length record leaves at most $C n/s$ members of the family. The constant depends only on $F,\epsilon$. The size threshold may also depend on $D$. The choice of family can depend on $X$.

The only need for $P_0$ is to extend branches attached directly at $u$ or $v$ off the chain of blocks between them. If there are no such branches, take $P_0=P$. In particular this holds for a 2-connected graph.

For a useful matrix consequence, index rows and columns by $P^2$. The entry at $((x,x'),(y,y'))$ counts ordered pairs of family members with the same record and with respective ordered terminal positions $(x,y),(x',y')$. Its row and column sums are at most $C n^{w-1}$. Indeed the first drawing at a fixed first pin has at most $s n^{w-2}$ possibilities and the second at most $Cn/s$. Use the other pin for columns. Thus the Euclidean operator norm is at most $C n^{w-1}$, independent of $s$.

## 2. Paths and cycles with different vertex domains

Temporarily let each vertex range independently over either $P$ or $X$. A fraction of assignments always refers to the product of the prescribed domain sizes. Use the small exponent $e$ and thresholds $d_i,\sigma,T$ of §§2–3 of the dense drawing paper, with the common graph size bound $N=\max(3,w)$.

For any ordered pair of domains, we can discard $o(1)$ of its ordered pairs and leave at most $n^e$ choices of the second entry per first entry and distance. When both domains agree, this follows immediately from the uniform weak pinned theorem with exponent $e/2$. For unequal domains partition $P$ into $O(n/s)$ sets of size at most $s$. Apply the theorem with exponent $e/2$ to the union of $X$ and each part, keeping the designated role of the part even where it overlaps $X$. Each union has between $s$ and $2s$ points, so the total cost is $O(n/s)o(s^2)=o(ns)$. The radial cap summed over parts is $O((n/s)(2s)^{e/2})\le n^e$. This proves the assertion in both orders. Require all directed pairs of positions to pass these tests and all entries to be distinct.

The open-path and cycle-comparison conclusions of §§2–3 of the dense drawing paper apply after deleting a further $o(1)$ fraction in the prescribed product. Here are the needed changes in those proofs.

* At each step of a competing path the next entry must be retained in its own domain. This gives the same $n^e$ bound. For the cycle's set $D_a$ of equal-radius pairs, require both pin-to-target pairs to be retained. Then $|D_a|\le n^{1+e}$. The geometric argument on this subset is unchanged.
* Use the full $P$ for rich curves and motion lists. Apart from the initial pair exclusions, all exceptional counts in those sections save a fixed power of $n$ against the unrestricted product $n^m$ on $m$ vertices. For example the backward path test saves $d_i-2\sigma-5\sum_{h<i}d_h-Ne>0$, the exceptional completions save at least $\rho-Ne>0$ with $T=n^{1-\rho}$, and the plane exclusions save at least $d_1-3\sigma>0$. The unrestricted count of points on two rich curves is $O(n^{10d_N})$. The losses remain negligible on dividing by a product at least $n^m/L^{Dm}$.

In particular an open path of $j$ edges in this family has at most $2^j$ drawings per ordered pair of endpoints and path record. For a cycle pinned at $a=x_0$, the comparison conclusion used below is that either $a,x_{k-2}$ share a rich line, or the two drawings satisfy

$$
 y_t=U\left(\prod_{i\in I,\ i>t}^{\searrow}s_{L_i}\right)x_t,\qquad 0\le t\le k-1. \tag{1}
$$

Here $U$ is an isometry fixing $a$, $s_{L_i}$ is reflection in the unique rich line through $x_i$, and larger indices act on the left. The full product fixes $a$. Richness here has the power thresholds of the cited proof.

## 3. Rotations with different pin and target domains

Let $A,B$ each be $P$ or $X$, with sizes $p,q$. For a fixed $0<\tau<1$, choose $\eta>0$ sufficiently small in terms of $\tau$. Omit pins on lines containing at least $\eta q$ points of $B$ for this estimate only. Among the remaining retained pairs in $A\times B$ discard at most $\tau pq$ additional pairs. For a rotation $g$ about $a\in A$, put

$$
 m_B(a,g)=\#\{x\in B:(a,x)\text{ retained},\ gx\in B\}.
$$

Omitted pins contribute zero. We claim that the deletions can ensure

$$
 \sum_{a\in A}\sum_g m_B(a,g)^2\ll_\tau n q^2 . \tag{2}
$$

Only rotations with a match enter the sum. The identity costs at most $p q^2$.

First bound the number of points of $B$ on the line $ax$ by $K=\lceil K_0\max(1,q/p)\rceil$. For lines with $k\le |B\cap\ell|<2k$, $k\ge2$, the Szemerédi–Trotter theorem bounds their number by $O(q^2/k^3+q/k)$. Apply the same theorem to their incidences with $A$, then multiply by $2k$. Summing over dyadic $k$ from $K$ up to $\eta q$ bounds the cost by a constant times

$$
 \frac{p^{2/3}q^{4/3}}{K}
 + p^{2/3}q^{2/3}(\eta q)^{1/3}
 + p\eta q + \frac{q^2}{K^2}+q\log(2q).
$$

After division by $pq$ the first and fourth terms are $O(1/K_0)$ and the second and last tend to zero uniformly. Choose $K_0$ large and $\eta$ small to spend at most half the budget. We can discard all pairs with line population at least $K$.

For dyadic $1\le R\le\sqrt q$, put

$$
 t_R=\left\lceil D_0\max(1,\sqrt{p/q})R^{3/4}\right\rceil .
$$

Here $D_0\ge2$ is fixed after $K_0$. For large $n$, $t_R\le\sqrt p$. Lines with at least $t_R$ points of **$A$** have $O(p^2/t_R^2)$ incidences with $A$ by Szemerédi–Trotter. Remove all pairs at pins incident to more than $A_0 R^{1/8}p/t_R^2$ such lines at any scale. The summable series of $R^{-1/8}$ over dyadic $R$ gives a cost of $O(pq/A_0)$. Choose $A_0$ sufficiently large, then $D_0^2>8A_0(K_0+1)$.

Consider a nonidentity rotation with $q/(2R)<m_B(a,g)\le q/R$. For a fixed rotation about $a$, the bisector of $x,gx$ is the line $ax$ turned through half the rotation angle modulo $\pi$. Thus at most $K$ retained targets give any one bisector. The number whose bisector has at least $t_R$ pins in $A$ is at most

$$
 K A_0 R^{1/8}p/t_R^2\le q/(4R).
$$

Every remaining target pair $(x,gx)\in B^2$ allows fewer than $t_R$ pins, each determining the rotation. The first moment at this scale is therefore at most $2t_R q^2$, and the second is $O_\tau(q^3\max(1,\sqrt{p/q})R^{-1/4})$. Summing gives $O_\tau(n q^2)$ since $\max(q,\sqrt{pq})\le n$. For multiplicities at most $\sqrt q$ the first moment is at most $pq n^e$ by summing over unrestricted images $gx$ and applying the radial cap to the retained sources $x$ at the resulting distance. Their second moment is $\le p q^{3/2} n^e=o(nq^2)$. This proves (2).

## 4. One cycle

For a cycle of length $k\ge3$, let the pin range over $A$ of size $p$ and allow at most one other vertex to have domain $X$. All other nonpin domains are $P$. Write $B_i$ for the domain of vertex $i$, $q_i=|B_i|$ and $V=p\prod_{i=1}^{k-1}q_i$. For any fixed $\delta>0$ we can keep at least $(1-\delta)V$ assignments so that the number per pin and record is $O_{k,\delta}(n/p)$.

It suffices first to keep $(1-\delta/2)V$ assignments with sum of squared multiplicities at most $C(n/p)V$. Delete classes whose multiplicity exceeds $2C n/(\delta p)$ to finish. Begin with the cycle family in §2 above and the good open path from dropping the closing edge. Orient the cycle so that $B_{k-1}=P$, which is possible even for a triangle.

Call a line heavy if it contains at least an $\eta$ fraction of $P$ or of $X$. There are $O_\eta(1)$ such lines, by counting pairs in each domain. We distinguish the following cases.

**Pin on a heavy line.** On one fixed line there are $O(n^2)$ triples $(a,x,y)$ with $x,y\in P$ and $|a-x|=|a-y|$. For distinct $x,y$ the pin is determined unless the line is their bisector, when reflection determines $y$ from $x$. The diagonal also costs at most $n^2$. Apply this to $x=x_{k-1},y=y_{k-1}$. Choose the remaining original entries in $\prod_{i=1}^{k-2}q_i$ ways at most. The competitor is then determined up to $2^{k-1}$ choices by the open path with endpoints $a,y_{k-1}$. This costs $O_{k,\eta}((n/p)V)$.

**Pin on no heavy line.** Exclude originals where the pin and another entry share a rich line. The pin lies on at most one such line, so this costs at most $(k-1)\eta V$. Formula (1) now applies. For each nonempty $I$, let $i=\max I$. After fixing all original entries other than $x_i$, the product of the other selected reflections sends $a$ to a determined $a'$. If $a'=a$, the last line would contain the pin, already excluded. Otherwise this last line is forced to be the bisector of $a,a'$. If it is not heavy, discard the fewer than $\eta q_i$ choices there. This costs at most $2^{k-1}\eta V$ over all $I$. If the line is heavy, (1) gives $y_i=Ux_i$. For fixed $a,y_i$ each heavy line gives at most two possibilities for $x_i$, by circle intersection. Each such triple allows at most two $U$, and for fixed $I$ the other original entries determine all remaining images. This costs $O_{k,\eta}(V)$ comparisons.

**Empty reflection product with $I=\varnothing$.** Impose (2) on both $(a,x_1)$ and $(a,x_2)$, at an additional cost at most $2\tau V$. Exclude collinear triples $(a,x_1,x_2)$ at cost at most $\eta V$. Split each pin-record class by orientation sign of the triple. Its squared size is at most twice the sum of the two squared sizes. In equal-sign comparisons with $I=\varnothing$, $U$ is a rotation. After the other original entries are chosen the images are determined. By Cauchy–Schwarz and (2), the number is at most

$$
 \left(\prod_{i=3}^{k-1}q_i\right)
 \sum_{a,g}m_{B_1}(a,g)m_{B_2}(a,g)
 \ll_\tau n\prod_{i=1}^{k-1}q_i=(n/p)V .
$$

All deletions in the nonheavy case can be made on the original family before counting either type of comparison. First take $\tau$ small in terms of $k,\delta$, then $\eta$ sufficiently small, then $n$ large. This proves the cycle assertion.

## 5. Assembly

Use the block decomposition of $F$. Since there are no bridges, every nontrivial block is 2-connected. Take the unique chain of blocks from $u$ to $v$ in the block-cut tree, including only blocks on the route between these vertices. Within each block on the chain, choose a cycle containing its two connection vertices. Such a cycle exists by 2-connectivity. The connections are the consecutive articulation vertices, with $u,v$ at the ends of the chain. Complete the block by open paths with two distinct old endpoints. Indeed any remaining component has at least two distinct neighbors in the old set, since a unique one would disconnect the block upon deletion. Extra edges can only further restrict the possible drawings.

Proceed from $u$ toward $v$, applying §4 with pin the entering connection vertex. Only the first cycle has its pin in $X$. Only the last cycle has another prescribed vertex in $X$. The two cycles can coincide. Thus only one factor $O(n/s)$ occurs, while all other cycle and open-path bounds are constant. For a given pin and full record the multiplicities multiply by proceeding in order. Apply the same construction in reverse and intersect the retained families for the two directions.

Group the off-chain blocks attached at each chain vertex into a single rooted bridgeless graph there. At roots other than $u,v$, impose the ordinary dense drawing theorem with that root as pin. Such an attachment has all its entries, including its root, in $P$, so a small ordinary loss suffices. For an attachment at $u$ or $v$ on $h$ vertices, take the ordinary theorem with loss $\zeta^2$. All but $\zeta n$ possible roots have at least $(1-\zeta)n^{h-1}$ retained assignments with uniformly bounded multiplicity at the root. Remove the exceptional roots for these at most two attachments before choosing $X$. This defines $P_0$ and gives $|P_0|\ge(1-2\zeta)n$. The loss at either attachment is now at most $\zeta$ in the relevant product for every $X\subseteq P_0$.

Any local loss fraction bounds the same fraction in the full product by choosing the other entries freely. The number of restrictions is bounded in terms of $F$. Choose their losses and $\zeta$ small enough that the sum is at most $\epsilon/2$ and $2\zeta\le\epsilon$. Global coincidences cost $O_F(1/s)=o(1)$ in fraction. The remaining injective family has the stated size and the two multiplicity bounds, since every off-chain attachment costs only a fixed factor once its root is placed.
