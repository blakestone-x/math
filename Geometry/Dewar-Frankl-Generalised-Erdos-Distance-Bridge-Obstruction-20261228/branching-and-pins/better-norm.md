# A weighted bound for comparisons with both motion multiplicities restricted

**Research note for review.** The inputs here are §§9.1, 9.3–9.5 of [Price, version 1](https://hexagonmath.org/2612.03581v1), the incidence bounds in [the operator manuscript](../beyond-bridgeless/operator.tex) and the rank estimates in [the short-scales note](../hinge-transfer/short-scales.md). We use Price's arguments for strips and partition boundaries with different parameters. The extra step is a two-family bound inside the open cells. The scalar count alone does not give the norm below.

## Statement

Write $L=\log(2n)$, $F\ge L^{100}$, $S\le\sqrt n$ and $F^{3000}\le K\le SF^{50}$. Suppose $P$ has at most $n$ points in the unit disk, with

$$
 |P\cap B(z,u)|\le nF u^{1.35}\quad (1/S\le u\le1).
$$

For a motion $g$ write $P_g=\{x\in P:gx\in P\}$, $k_g=|P_g|$. For $|x-y|=|x'-y'|>0$, let $g,h$ be the two isometries of opposite orientations sending $x$ to $x'$ and $y$ to $y'$, with either convention for which is direct. Index a matrix $A$ by $P^2$, placing a 1 at row $(x,x')$, column $(y,y')$ for these comparisons subject to

$$
 k_h\le K,\qquad k_g\le n F^{200}/K,\qquad
 |P\cap\operatorname{line}(x,y)|\le B,\qquad 2\le B\le F^{1/8}. \tag{1}
$$

One may retain an arbitrary subset of these entries. If all row and column sums are at most $ne^U$, $1\le U\le L$ (always true with $U=L$), then

$$
 \boxed{\displaystyle
 \|A\|_{2\to2}\ll n\big(\sqrt U+(1+\log L)(1+\log F)^2\big).} \tag{2}
$$

For $F=\exp((\log L)^{O(1)})$ this is $O(n\sqrt L)$ without a row hypothesis. The estimate is uniform under restriction of the point set with the same reference parameters, recomputing the multiplicities there. It uses the *same matching of endpoints* to specify the matrix indices and the motions. Interchanging the orientations of the two motions is harmless. Interchanging only the target endpoints while keeping the matrix indices fixed would require another argument.

## A local incidence estimate

Use real projective three-space and a generic affine chart preserving the incidences. Let two disjoint families of distinct lines have sizes at most $s\le m$ respectively, allowing upper bounds in place of actual sizes. Let $\Pi$ be a finite collection of planes, each containing strictly fewer than $\sqrt s$ lines of the union. Count pairs of meeting lines of different colors whose span belongs to $\Pi$, with total multiplicity at the meeting point at most $V\le\sqrt s$. We claim a bound

$$
 \ll (1+\log V)^2\left(m\sqrt s+\sum_{\pi\in\Pi} k_\pi\right), \tag{3}
$$

where $k_\pi$ counts the lines of the union in $\pi$. We may assume $V\ge2$.

Fix dyadic multiplicities $[a,2a)$ and $[b,2b)$ of the two colors at the meeting point, measured **before** any deletions. We bound the cost without the logarithms for this pair of ranges.

At a deletion step take a plane or a regulus (a doubly ruled nonplanar quadric) and remove all lines of both colors contained in it. Pairs within that batch contribute zero in a plane whenever the deletion threshold is at least $\sqrt s$, as all thresholds below are. In a regulus each plane contains at most two of its lines, by restriction of the quadratic. So within-batch pairs spanning a plane in $\Pi$ can be charged to the incidences of removed lines with those planes. Their total over all steps is at most $\sum k_\pi$.

For pairs between that batch and lines still remaining, count even pairs whose spans are outside $\Pi$. Each line still remaining meets the surface in at most two points. At the prescribed original multiplicities the cost is $O(am+bs)$ per step. At a point with fewer than half of either original color remaining at the end, the residual cross-color pairs are at most the pairs between deleted lines of that depleted color and surviving lines of the other color. These were covered by the per-step bound, irrespective of span. It thus suffices to count residual points retaining at least half of both colors.

We use two incidence inputs for the residual lines.

* With $d$ lines, at most $H$ coplanar, the number of points incident to at least $t\ge t_0$ lines is $O(d^{3/2}/t^2+Hd/t^3+d/t)$, by [Rudnev, Theorem 2](https://arxiv.org/abs/1902.05791), for an absolute $t_0$.
* If the union now has at most $H$ lines on any plane or regulus, the number of incidences of union lines with points where a first-color line meets another union line is $O(m\sqrt s+Hs)$. This is Lemma 3 of [the operator manuscript](../beyond-bridgeless/operator.tex), applied to the first family nested in the union of size at most $2m$. In that proof the parameter bounding lines in a plane or on a regulus is used in [Rudnev, Theorem 3](https://arxiv.org/abs/1902.05791) and for the real plane factors of the interpolating polynomial. Both uses permit $H$ here. No global concurrence bound enters that lemma. One can enlarge $H$ to at least $\sqrt{2m}$ in the applications below at constant cost.

**Case $b/a\le m/s$.** Delete whenever a plane or regulus contains more than $a\sqrt s$ lines of the first color. There are at most $\sqrt s/a$ steps, with total cross cost

$$
 O((am+bs)\sqrt s/a)=O(m\sqrt s).
$$

When $a\ge2t_0$, the residual first family has plane cap $a\sqrt s$. Its points of multiplicity at least $a/2$ number $O(s^{3/2}/a^2)$ by the first input, since $a\le \sqrt s$. Multiplication by $4ab$ gives $O(m\sqrt s)$.

When $a<2t_0$, also delete whenever the second color has more than $m/\sqrt s$ lines on a plane or regulus. There are at most $\sqrt s$ extra steps and $am+bs=O(m)$. The union now has cap $O(m/\sqrt s)$ on planes and reguli. The second input gives $O(m\sqrt s)$ incidences, each used at most $2a=O(1)$ times.

**Case $b/a>m/s$.** For $b\ge2t_0$, use threshold $b\sqrt m$ on the second color. There are at most $\sqrt m/b$ steps, costing $O(s\sqrt m)$ in cross pairs. For residual points the first input on the second family gives $O(m^{3/2}/b^2)$ points, hence $O(m^{3/2}a/b)=O(s\sqrt m)$ pairs. For $b<2t_0$ both multiplicities are bounded, and $m/s=O(1)$. Delete whenever either color has more than $\sqrt s$ lines on a plane or regulus. The $O(\sqrt s)$ steps cost $O(m\sqrt s)$ in cross pairs, and the second input finishes as before. Summing over the dyadic choices proves (3).

## Restricted families of match lines

First keep only comparisons in (1) with $k_g\ge F$. We claim that the number between prescribed families of match lines of sizes at most $s,m$ is

$$
 \ll (1+\log F)^2m\sqrt s+n^3L^{-60},
 \qquad n^2L^{-20}\le s\le m\le n^2 . \tag{4}
$$

The lines are indexed by $(x,x')$, as in Price §9.1. We can suppose the families disjoint by independently coloring every index red or blue, retaining red in the first family and blue in the second. Each desired pair of distinct lines survives with probability $1/4$.

Set

$$
 Q=K/F^{201},\qquad V=F^{1000}.
$$

We recall the estimates needed for the changed parameters.

**Strips.** For $m_h=k_h>V$, $m_h\le K$, set $\epsilon=C_0 F^{201}/m_h$, $r=10\epsilon$, $a_0=F^{-100}$, for the large absolute $C_0$ of Price §9.3. Then $1/S\le r\le a_0$ and $V/(2m_hr)\ge1/a_0$ for large $n$. Discard comparisons where the strip of half-width $C_0/Q$ about $xy$ contains more than $V$ points of $P_h$. Its width is bounded by the width with $\epsilon$ in place of $C_0/Q$. By the projection estimate in Price §9.4 with exponent $0.2$, the cost summed over $h$ is

$$
 \ll F^{-201}\!\!\!\sum_{V<k_h\le K}\!\!\! k_h^2
 + F^{-20}\sum_h\sum_{x\ne y\in P_h} (|x-y|+1/S)^{-1.2}
 \ll n^3 L(F^{-201}+F^{-19}).
$$

The first sum uses Guth–Katz. The second uses Price §9.5, where paired bounded-overlap covers at scale $u$ and the disk hypothesis give at most $O(n^3 L F u^{1.35})$ matched pairs of length at most $u$ for $1/S\le u\le2$. Summation uses $1.35>1.2$.

**Cells.** In each of the two bounded motion charts of Price §9.3 multiply **two** degree-$\lceil Q\rceil$ partition polynomials from [Guth's theorem for varieties](https://arxiv.org/abs/1410.8871v2), one per prescribed family, and use the same grid factors as in that section. Each new open cell is contained in an open cell for each family separately. Thus $O(Q^3)$ relevant open cells meet at most

$$
 s'=C s/Q^2,\qquad m'=C m/Q^2
$$

lines of the respective colors per cell, with the same sufficiently large constant $C$. Any two motions in a relevant cell differ by at most $C_0/Q$ on the unit disk.

**Boundary.** On the boundary Price's order-of-vanishing argument still uses a polynomial of degree $O(Q)$. At the $O(Q)$ possible points per line where the point order exceeds the line order, the cost is $O(n^2 Q\cdot n/(QF))=O(n^3/F)$, by the cap on $k_g$. At the other boundary comparisons the relevant lines lie in a common tangent plane, so their sources are collinear. This costs at most

$$
 O\left(B\sum_{k_g\ge F} k_g\right)
 \ll B n^3 F^{-1}.
$$

Here the rich-motion bound $\#\{g:k_g\ge t\}\ll n^3/t^2$ for $t\ge2$ is summed dyadically. The strip and boundary costs are $O(n^3L^{-60})$ in all for $F\ge L^{100}$ and $B\le F^{1/8}$.

**Dual lines.** For an open cell pass to the dual lines of Price §§9.1 and 9.3. The spans of interest are planes corresponding to the assigned motions $g$ in the cell. Each contains at most $n/(QF)<\sqrt{s'}$ lines. At a dual intersection corresponding to $h$, each selected incident line has source $z\in P_h$ with $|hz-gz|\le C_0/Q$. As $g^{-1}h$ is reflection about $xy$, the strip bound gives multiplicity at most $V$. Also $V\le\sqrt{s'}$ for sufficiently large $n$, since $Q\le\sqrt n F^{-151}$ and $F^{2950}\le\sqrt n$. We can now apply (3). Summing $m'\sqrt{s'}$ over the cells costs $O(m\sqrt s)$. The sum over planes of their occupancies is $O(n^3 F^{-1})$ because each motion was assigned once. The orientation reversal follows by reflecting the target point set, just as in Price §9.3.

This proves (4).

## Summing rank blocks

The omitted low-richness part $k_g<F$ contributes $O(n(1+\log F+\sqrt U))$ by §§2–3 of [the short-scales note](../hinge-transfer/short-scales.md). Its proof applies to any submatrix supported on those meetings with both marginal sums at most $ne^U$. The argument below also describes the rank summation used there.

In a bilinear form take nonnegative unit vectors and sort each separately into blocks of ranks $s,\ldots,2s-1$ for powers of two $s$, truncating the last block. The block maximum times $\sqrt s$ has sum of squares at most 3 over blocks, by comparison with the preceding blocks. It suffices to bound the operator norm of the matrix of pair counts divided by $\sqrt{sm}$ on these blocks. Use either order to arrange $s\le m$.

For $s\ge n^2 L^{-20}$, (4) gives each normalized entry $O(n(1+\log F)^2)$ and there are only $O(1+\log L)$ such ranks per side. For $s<n^2L^{-20}$ use the unrestricted estimate of [the hinge manuscript](../hinge-transfer/hinges.tex), §2. The normalized entry divided by $n$ is

$$
 \ll L(sm/n^4)^{1/4}+(s/m)^{1/6}+(m/n^2)^{1/6}.
$$

The first term is $O(L^{-4})$ over $O(L)$ ranks per side. The second is summable geometrically in the difference of the rank indices. If $\log(m/s)>4U$, replace the entire estimate by $e^U\sqrt{s/m}\le(s/m)^{1/4}$ from the marginal sums. In the remaining band the third term has squared Frobenius norm $O(U)$ by summing first over the $O(U)$ choices of the smaller index, then geometrically in $m$. For the low-richness part the first term has $1+\log F$ in place of $L$ on **all** ranks and costs $O(1+\log F)$ by geometric summation. This proves (2).

## Uses and limitations in the compression argument

Write $W=\log L$, $F=\exp(W^{6100})$. Here are checks of some later costs, conditional on the cited intermediate arguments of Price v1. Use $B=L^{0.02}$ after removing the rich-line segments as in [path compression §4](../hinge-transfer/next/pathcompression.md). Fix a small $0<c<1/2$. In the following discussion a *tail* means $k_g\le\exp(L^c)$ or $k_g\ge n\exp(-L^c)$ for one orientation. For a motion matching the row and column indices, the short-scales estimate bounds the norm of such a tail by $O(n\sqrt L)$. Any $O(n^3L^{-2})$ individual comparisons, in either order, have norm $O(n\sqrt L)$ as well. Indeed in the rank summation use the minimum of $O(n^3L^{-2})$ and the unrestricted bound. For the first term, low ranks $s<n^2L^{-20}$ work as before. For the others put $z=\sqrt{sm}/n^2$. The first normalized term divided by $n$ can now be bounded by $O(\min(L\sqrt z,L^{-2}/z))=O(1)$, and there are only $O(1+\log L)$ such ranks. The other two terms are unchanged.

* **Sparse grids, §§10.4–10.8.** In §10.4 the initial exclusion costs $O(n^3L^{-9})$. The other dyadic costs sum to $O(n^3 L F^{O(1)} R^{-0.04})$, negligible at $\log R\ge L^{0.04}$. In §10.5 the mismatched repeated occurrences cost $O(n^3 L^{-24})$ and the singleton term divided by $n^3$ is $O(R^{1.42+0.48}/n)=O(R^{-0.10})$. In §10.6 choose $D_1$ large enough that $L F^{O(1)-D_1/2}\le L^{-10}$. The residual exclusion in §10.5 is (1) with $S=K=R$, required in **both target orders**. In §10.8, if all eligible motions in one orientation lie on the stated short list of arcs, apply (2.7) of Price on the middle dyadic motion ranges, separating the tails. Here $J_1\le e^{10H_0}$, $J_2=O(1)$ and $\lambda\le F^{O(1)}e^{-1.35H_2}$. Since $H_0=o(H_2)$ and $H_2=o(L^c)$, even the sum over $O(L)$ middle ranges costs $O(n^3L^{-10})$, including translations by their first moment. This test only needs the matching in order.
* **Large characteristics, §§15.4 and 16.1.** With Price's polynomial parameter $S=L$, in §15.4 the exclusions besides (1) with $K=\sqrt n F^{50}$ are the $O(n^3 L^{-29})$ term and a high tail $k_g>n/L^{10^6}$. In §16.1 only the in-order matching is required. Its additional costs per group are $O_b(n^3(L/F^5+L^{-14}+L/R^{0.1}))$ with $R\ge L^A$, negligible for sufficiently large fixed $A$. To use the estimate on a family rather than a random comparison, allow several references at a length. After the segment deletions let its initial class size be $m_i$. While some reference in that class has at least $m_i L^{-10}$ admissible partners among the uncovered members, choose it and cover those partners. At most $L^{10}$ choices per class suffice. The uncovered family has at most $L^{-10}\sum_i m_i^2=O(n^3 L^{-9})$ admissible internal comparisons. All other comparisons in it have the exclusions just described. Thus its full comparison matrix has norm $O(n\sqrt L)$. On the covered segments the extra log list cost is only $O(W)$, absorbed in the §16.1 count.
* **Witnesses and heights.** In §18.1 the same middle-range calculation with Price (2.7) uses $J_1,J_2\le L^{A+2T+10}$, $\lambda\le L^{-100(A+2T+20)}$ in that notation. This gives $O_A(n^3 L^{-10})$ in the middle, but the witnesses can use either target order for the tails. In §21.3 the list of size $\exp(O(L^{2\tau}))$ costs $O(n^3\exp(-L^{3\tau}/2))$ below $n\exp(-L^{3\tau})$ by the translation first moment. Above it we have an in-order high tail in one of the two orientations when $3\tau<c$.

These are operator estimates for **specified exclusions**. They do not by themselves give an area or probability estimate for arbitrary sets of forbidden comparisons. For instance, if the full matrix of a family has norm $O(n\sqrt L)$ and normalized energy $q$, [the repeated-path inequality (3)](../separated-bridges/long-path.md) at the conjectural exponent $k/2$ gives $\alpha^{2k}\ll_G q/\sqrt L$. Hence a power saving in area follows for that family if also $q\ll L^{1/2-\epsilon}$.

**Unresolved change of order.** At fixed matrix indices $(x,x'),(y,y')$ the swapped test uses $x\mapsto y'$, $y\mapsto x'$. It interchanges the two target indices between the row and column, a partial transpose. This need not preserve the norm. For example on pairs of indices the operator that sends $(i,j)$ to $(j,i)$ is a permutation of norm one. Its partial transpose is the all-ones matrix on the $n$ diagonal pairs, of norm $n$, extended by zeros. This example only illustrates the linear algebra and is not a geometric counterexample. Scalar costs survive the interchange. The proof of (4) partitions prescribed match lines, and those two line families are no longer prescribed independently after the interchange. In particular the two-order requirement in §§10.5–10.6 and the two-order tails in §18.1 prevent a conclusion for all paths by this argument.
