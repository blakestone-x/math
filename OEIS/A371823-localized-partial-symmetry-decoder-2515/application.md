# Application: sparse support forced at a far excursion

The [finite decoder](theorem.md) is independent of the following application. Here logs with subscript two have base two; $\ln$ is natural. Keep $U=2^m$, $b$ the breadth and $\xi=2^{-40}$.

## 1. Preserving an excursion through extension and restriction

Let two masks $Y,Y'$ in the same permutation have the same standardized type. Matching in selected position order preserves both orders. Suppose at some fixed gap of either order their prefix counts differ by at least $w>0$. The magnitude of the difference equals the number of matched pairs crossing this gap, since all cross in the same direction. Extend this precise matching to any maximal partial symmetry by adding pairs until none can be added. Its original pairs remain, and new crossings at that gap cannot cancel any old crossing by order preservation.

All the crossing pairs belong to one component of the intersection graph of moved spans, since their intervals contain both sites adjacent to the gap. Write $S$ for the union of the spans in that component. Keep its pairs and use the identity on all sites outside $S$.

* Every kept pair has both endpoints in $S$. No pair from another component has an endpoint there, since its span would meet $S$. No fixed pair can be in $S$, since that would violate order preservation with a moved pair. The added identity pairs preserve both orders with the kept pairs: sites outside $S$ lie outside every defining interval. Thus the restriction with identity elsewhere is a partial symmetry and still has all the crossings. Its domain contains $Y$, though the images of its sites outside $S$ need not agree with the original matching.
* This new map is maximal. Otherwise an attachable pair has both endpoints in $S$ and cannot span a site outside $S$, since the latter are fixed. It would also be attachable to the original extension. Indeed its endpoints are free there. Relative to any outside pair, the new span lies in $S$ whereas the outside span is disjoint from $S$; hence the defining intervals are disjoint in each order. The same holds for any outside fixed point. This contradicts maximality.
* The new map is connected. Its domain and image have equal omission count $k$, and each prefix count is its prefix length minus a number between zero and $k$. The preserved discrepancy therefore implies $k\ge w$.

This argument does not need the matching on the original two masks to be connected.

## 2. A host corollary

Take any sequence of hosts with density $d=2^{-m}$ times the number of distinct standardized subsequence types, including empty, at least a fixed $c>0$. For each $k\ge1$ set
$$
         B_k=\max\{b,\lfloor\tfrac12\log_2 k\rfloor\}.
$$
By [2461, (1), (5)] the sum of $2^{-r_e}$ over **all** host pairs is at most $C\ln(1/c)$, where $r_e$ is the size of the two-order span. Thus if $B_k>b$ the number of sites with a neighbor at total distance $<B_k$ is $O_c(2^{B_k})=O_c(\sqrt{k})$. Indeed a span is no larger than the total distance, as the two closed intervals share both endpoints. Hence $|H_{B_k}|\le k/B_k^2$ for large enough $k$ in this case. If $B_k=b$, $H_{B_k}$ is empty by the strict inequality. In both cases $B_k\ge B_*$ eventually as $k\to\infty$.

Let $w=w(m)$ satisfy $w/\ln m\to\infty$. Except for
$$
                 O(m^3 U\exp(-w/16))=o(U)                          \tag{A}
$$
pairs $(Y,z)$ of a mask and a host label, the following statement holds simultaneously. For every same-type alternative with any prefix count differing by at least $w$, every maximal extension of its matching restricted as in §1 to the crossing component has
$$
         k\ge w,\qquad s>k\exp(\xi B_k)\ge k^{1+\rho},
                     \qquad \rho=\xi/(3\ln 2).                     \tag{B}
$$
Indeed the final inequality uses $\lfloor\tfrac12\log_2 k\rfloor\ge\tfrac13\log_2 k$ eventually. A violation of the strict inequality is counted by Gate A or B applied with $B_k$ since $Y$ is contained in the restricted domain. Sum the bounds $4m U\exp(-k/16)$ over at most $m$ support sizes and over $k\ge w$ by the geometric series, then allow **all $m$ choices of label for each mask**. This gives (A) with no union over witnesses or gaps. In particular (B) implies $k<m^{1/(1+\rho)}$. The factor $m$ for the initial block root in the code is retained in (A), not omitted.
