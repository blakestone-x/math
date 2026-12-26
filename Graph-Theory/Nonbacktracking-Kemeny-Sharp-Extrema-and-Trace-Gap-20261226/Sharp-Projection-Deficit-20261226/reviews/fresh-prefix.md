# Independent check of the fixed-prefix construction

I obtain the proposed bounded term. Here \(K\ge2\) is fixed, and an internal prefix edge joins two internal vertices of the prefix. An edge entering a slot belongs to the binary contribution.

## Tracking the constants

Let \(b\) count internal prefix vertices. The full branching skeleton has \(I=t-K+b\) internal vertices, \(M=n-3t-I=n-4t+O(1)\) regular vertices on its terminal arms and total degree \(N=2(n+t-1)\). The nonattachment vertices in a triangle have original inward currents \(1/2-2/N,1/2\), so their gap is at most \(2/N^2\) each. The total triangle gap is \(2t/3+o(1)\).

For the arms with balanced lengths \(m\), put \(P=M/2-\sum g_{\rm arm}\). Expanding the exact path currents gives
\[
 P=\frac{2\sum m^2+14M}{N}-\frac{8\sum m^3}{3N^2}+o(1)
  =n/t-9+7-4/9+o(1)=n/t-22/9+o(1).
\]
In particular, the cubic term contributes at constant order.

An internal vertex of degree \(d\) with incident side masses \(a_i\) has gap
\(1-1/d-\sum_i a_i(1-a_i)+O(d/N)\).
The branch-to-arm sides sum to \(1+o(1)\) in the product term, since their masses sum to \(1-O(t/N)\) and their maximum tends to zero. The internal edges are counted twice. Use
\[
 \sum_{\rm internal}(1-1/d)= I/2+(t-2)/6-\sum A(d)
\]
from the tree degree sum. Thus the deficit is
\[
 2t/3+P+4/3+\sum A(d)+\sum_{\rm internal\ edges}2a(1-a)+o(1).
\]
This explains the constant \(-22/9+4/3=-10/9\), independent of \(b\).

For internal edges one may use the descendant leaf proportion \(s/t\) in place of \(a\). The error per edge is \(O(s/n)\) by bounded arm rounding and the \(O(s)\) vertices of the descendant branching skeleton. Summing gives \(O(t\log t/n)=o(1)\). On the fixed internal prefix edges take the limit of each proportion to obtain the prescribed contribution to \(B\).

For a balanced binary slot with \(m\) leaves, the sum of descendant leaf counts over internal nodes is
\(m\lfloor\log_2m\rfloor+2(m-2^{\lfloor\log_2m\rfloor})\). This expression interpolates linearly between powers of two, so averaging the rounded slot sizes gives the same expression at \(t/K\). The sum of squared counts is \(2m^2+O(m)\), since the discrepancy from \(2m^2\) starts at \(-2\) per leaf and gains zero or one at each split. Thus the binary contribution is
\[
 2\log_2(t/K)+4(1-1/x)-2\log_2 x-4/K+o(1),
 \qquad x=(t/K)2^{-\lfloor\log_2(t/K)\rfloor}.
\]
Using \(2\log_2t=\log_2 n+\log_2(3/2)+o(1)\) and rounding the continuous optimum yields the stated expansion.

## Exact optimization at 32 slots

The standalone script `prefix_partitions.py` examines every integer partition of each size into at least two parts, 43,787 partitions in total. For a nonroot subtree of size \(s>1\) with \(k\) children, its cost is the sum of optimal child costs plus \(A(k+1)+2s(K-s)/K^2\). A singleton costs zero. At the root use \(A(k)\) and omit the incoming edge. This exhausts the rooted shapes by induction. For each optimal partition, children of equal size give multisets of optimal child shapes.

I find \(B=31601/8448\), yielding a saving of \(20143/8448=113/48+85/2816\) against the complete binary value \(49/8\). Exactly three unordered rooted shapes attain this cost. Their root partitions are \((3^{10},2)\), \((29,1,1,1)\) and \((30,1,1)\). They all give the same unrooted tree, with its center of degree eleven connected to ten vertices that each carry three slots and one vertex that carries two. The three possible root types are the center, a degree-four group vertex or the degree-three group vertex.

This verifies a fixed-prefix upper construction and optimization over the 32-slot prefix class. It leaves open optimization over other families and the behavior of the global bounded remainder.
