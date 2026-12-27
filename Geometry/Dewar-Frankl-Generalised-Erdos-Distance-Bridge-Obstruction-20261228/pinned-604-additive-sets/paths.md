# When the sharp exponent holds for a path of bridges

27 December 2026 · Proposed extension of the [equal-distance matrix paper](../beyond-bridgeless/operator.tex)

This supplement uses the incidence lemma for two nested line families in §2 of that draft and the rich-point estimate in §3. Graphs with nonsingleton components additionally use [the dense bridgeless drawing theorem](../beyond-bridgeless/dense.tex). These are separate proof candidates. For paths on points the latter theorem is unnecessary.

## Motion counts and the conclusion

Let $P$ have $n\ge2$ planar points. Set $L=\log(2n)$. Use ordered pairs of points and positive edge lengths. For one orientation of plane isometries let $M_h$ count those taking at least $h$ but fewer than $2h$ points back into $P$, for dyadic $h$ from 2 to $n$. Write

$$
 \tau_h=h^2M_h/n^3,\qquad S_a=\sum_h\tau_h^a,\qquad
 Q=\#\{(x,y,x',y')\in P^4: |x-y|=|x'-y'|>0\}.
$$

Either orientation works. We have $\tau_h\ll1$ by the full line-family tail in [the hinge note](hinges.md), and $S_1\asymp Q/n^3$. Take the symmetric matrix on $P^2$ defined by

$$
 A_{(x,x'),(y,y')}={\bf1}_{|x-y|=|x'-y'|>0}.
$$

Our estimate is

$$
              \|A\|_{2\to2}\ll n(\sqrt L+ S_{1/3}).                  \tag{1}
$$

Consider a fixed connected simple graph with $v$ vertices and $b$ bridges. Suppose contracting the components remaining after deletion of the bridges gives a path. For any family of at least $\delta n^v$ injective drawings, the number of distinct labeled edge-length lists is at least a constant depending on the graph and $\delta$ times

$$
 \begin{cases}
 n^{v-1} & b=0,\\
 n^{v-1}/S_1 & b=1,\\
 \displaystyle\frac{n^{v-1}}
 {(L+S_{2/3}^2)(\sqrt L+S_{1/3})^{b-2}} & b\ge2 .
 \end{cases}                                                       \tag{2}
$$

In particular the proposed sharp lower bound $n^{v-1}/L^{b/2}$ up to constants holds in the following cases.

* **Two bridges.** $S_{2/3}=O(\sqrt L)$, implied by $Q=O(n^3 L^{1/4})$. The contraction is automatically a path for every connected graph with exactly two bridges.
* **Any path of bridges.** $S_{1/3}=O(\sqrt L)$, implied by $Q=O(n^3/\sqrt L)$.
* **One bridge.** $Q=O(n^3\sqrt L)$ suffices by the direct first moment.

The constants also depend on the displayed big-O constants. These implications use $S_a\le O(L^{1-a})S_1^a$ for $0<a<1$ and $\tau_h\ll1$. The two-bridge criterion is sharper than using (1) twice. The one-bridge statement here concerns arbitrary dense families and assumes no unrestricted sharp ordinary-distance theorem. A square grid need not satisfy these criteria.

## Proof of (1)

Use the $n^2$ ordered-match lines from [the geometric setup](hinges.md), reflecting the second copy for the other orientation. Distinct lines intersect exactly at positive comparisons, and the full multiplicity $k$ at any intersection is at most $n$. We use the following inputs, as in the matrix paper.

1. For $s$ lines inside a family of size $m$ the number of incidences of that larger family with the intersection points involving a selected line and another member is $O(m\sqrt s+ns)$.
2. For an arbitrary $s$ lines the count of points incident to at least $t$ of them for $t\ge t_0$ is $O(s^{3/2}/t^2+ns/t^3+s/t)$, with $t_0$ a fixed sufficiently large power of two.

Order a test vector by decreasing absolute value, replacing entries by their absolute values. Use rank blocks $[s,2s)$ for dyadic $s$, truncating the last while keeping its nominal size for upper estimates. Majorize the entries in each by $b_s/\sqrt s$, taking the exact block maximum. Then $\sum b_s^2\le3\|f\|_2^2$ by charging the preceding block. In the resulting quadratic form, divide the number of intersections between blocks $s,m$ counted with ordered line multiplicity by $\sqrt{sm}$. We bound this quadratic form in the $b_s$.

**Small block multiplicities.** At any point let $r_s$ be its multiplicity in block $s$. For $s\le m$ count contributions where at least one of $r_s,r_m$ is below $t_0$. These cost at most $O(m\sqrt s+ns)$ before normalization by input 1 applied to the union with block $s$ selected. Indeed at an actual comparison at least one line is in block $s$ and the product is at most $t_0$ times the union multiplicity. On a diagonal block count only distinct lines. The normalized terms are $O(\sqrt m+n\sqrt{s/m})$. The first has Frobenius norm $O(n\sqrt L)$ since $\sum_{m\ {\rm dyadic}}m=O(n^2)$ and there are $O(L)$ blocks. The second has row and column sums $O(n)$ by geometric summation. Transpose to include the other half.

**Splitting large block multiplicities.** For each block $s$ and dyadic $t_0\le t\le n$, partition the points with $t\le r_s<2t$ into two groups of sizes at most

$$
             C s^{3/2}/t^2,\qquad C s\,g(t),
             \qquad g(t)=n/t^3+1/t .
$$

This follows from input 2 by assigning the entire range to the larger bound and doubling the constant. Write $p_s,q_s$ for $r_s$ on the two respective groups and zero elsewhere, combining all these disjoint ranges. Make the choice once per block. Summing over intersection points, the remaining contribution is bounded by

$$
 2\left\|\sum_s b_s p_s/\sqrt s\right\|_2^2+
 2\left\|\sum_s b_s q_s/\sqrt s\right\|_2^2 .
$$

Indeed one may include identical lines at these points, then use $(a+b)^2\le2a^2+2b^2$.

**First group.** The normalized matrix is Gram, so its norm is at most its trace. Sorting by full scale $h$ as well as $t$, the trace is at most

$$
 C\sum_h\sum_{t\le 2h}\sum_s
                   \min\{s^{1/2}, t^2 M_h/s\}.
$$

Indeed the points in a fixed block and two scales number at most both $Cs^{3/2}/t^2$ and $M_h$. The dyadic sum in $s$ is $O((t^2 M_h)^{1/3})$, by splitting at $s=(t^2 M_h)^{2/3}$ and ignoring terms with $M_h=0$. The dyadic sum in $t$ is therefore $O((h^2M_h)^{1/3})$. Sum over $h$ to get $O(n S_{1/3})$.

**Second group.** For fixed dyadic $t,u$ in blocks $s,m$ respectively the entry is at most

$$
 Ctu\,\frac{\min\{s g(t),m g(u)\}}{\sqrt{sm}} .
$$

Both row and column sums over the block indices are $O(tu\sqrt{g(t)g(u)})$. In fact divide by this quantity to get, up to constants, the minimum of the square root of $s g(t)/(m g(u))$ and its reciprocal. This sums geometrically in either index. By the row and column bound and the triangle inequality the operator cost is at most $O((\sum_t t\sqrt{g(t)})^2)=O(n)$ since $\sum_{t\ {\rm dyadic}}(\sqrt{n/t}+\sqrt t)\ll\sqrt n$. Collecting the estimates proves (1).

## Proof of (2)

Use the component truncation in §6 of the matrix paper. For clarity, order the components along the path. For each component of size $w_i$ retain all but $\delta n^{w_i}/(2(b+1))$ local drawings, so that prescribing its local lengths and either terminal location leaves $O_{G,\delta}(1)$ retained drawings. This uses the dense bridgeless theorem twice, once per terminal. At an end repeat its sole terminal. If $b=0$ use any vertex twice. The two terminals may coincide. For singleton components use all placements. At least $\delta n^v/2$ given drawings survive by the union bound.

Let $K_i$ count pairs of retained component drawings with the same local record, indexed by entry pair and exit pair. Divide by $n^{w_i-1}$. Row and column sums of the resulting matrices are $O_{G,\delta}(1)$ by first choosing one drawing and then its competitor. They have bounded operator norm and singleton matrices are the identity. Dropping restrictions between components other than positive equal bridge lengths, the collision count is at most

$$
      n^{v-1-b}\,\mathbf1^t K_0 A K_1\cdots A K_b\mathbf1 .
$$

For $b=0$ the matrix product contributes $O(n^2)$ and for $b=1$ it contributes $O(Q)$. For $b\ge2$ use entrywise nonnegativity and the end row and column bounds, so that the vectors beyond the first and last bridge are bounded entrywise by constant multiples of $D=A\mathbf1$. Cauchy–Schwarz and (1) give at most

$$
 C_{G,\delta}\|D\|_2^2\,\|A\|^{b-2}
 \ll_{G,\delta} n^{b+2}(L+S_{2/3}^2)(\sqrt L+S_{1/3})^{b-2}
$$

for the matrix expression, using (8) in [the hinge note](hinges.md). Cauchy–Schwarz on the surviving multiplicities proves (2).

## Choosing the orientation separately at each comparison

There is a useful further sufficient condition. Select any collection of direct motions and any collection of reverse motions. Compute $S_{1/3}^+$ and $S_{1/3}^-$ using only the selected motions of each kind, but measuring richness on all of $P$. Suppose at most $R$ ordered positive comparisons have neither motion selected. Then

$$
 \|A\|\ll n(\sqrt L+ S_{1/3}^++S_{1/3}^-)+\sqrt R .
$$

Indeed in the proof of (1) one can restrict to any set of intersection points. The same estimates apply with the new counts $M_h$. Sum these two nonnegative matrices and the uncovered entries, which have Frobenius norm $\sqrt R$. This dominates $A$ entrywise. Using this bound directly at all $b$ steps gives the sharp support lower bound whenever $R=O(n^2 L)$ and $S_{1/3}^++S_{1/3}^-=O(\sqrt L)$.

For example, it suffices that outside $O(n^2L)$ comparisons **at least one of the two motions** has richness at most $\exp(C\sqrt L)$. Select all such motions in each orientation. There are $O_C(\sqrt L)$ eligible scales and each contributes $O(1)$.

In general $S_a=O(L)$ for fixed $a>0$, recovering the earlier path estimate. This argument does not control branching contractions or remove the profile condition. Grids have $S_1\gg L$, explaining why the unrestricted operator bound cannot save the desired logarithm.
