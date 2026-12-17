# Independent proof audit: ordered colorings and nonlinear arithmetic Kakeya exponents

**17 December 2026 · PASS, internal mathematical review.** I read the complete `theorem.md`, SHA-256 `624d03c93ed603428001bb8c2b934862e1f38d9a2c0620f17e224c620a6cf4f3`. This is an analytic audit of the two theorems as stated, not a formal proof or external peer review.

## Normalization and lower bound

The exponent is the one in [Pohoata–Zakharov, equation (3)](https://arxiv.org/pdf/2411.13395v1#page=2). The origin and all \(n+m\) singleton directions are present, so affine span is automatic. A common denominator clears every finitely supported rational law without changing entropies. The additional \(V/Q\) term is on the left, and its coefficient is the excess over dimension, not the full exponent.

There are \(mQ+1\) scalar blocks in the lower construction. The first contributes \(m\log N\) to the joint output, the others \(mQd\log N\); each measurement vanishes in at least one block. A radix strictly bigger than each possible signed digit range makes coordinate and measurement packing injective. Thus the ratio tends to \(d+1/Q\) for \(m\ge1\). No assumption of independence is made in the upper proof.

## Split and conditioning audit

* Total correlation of a concatenation equals the two total correlations plus the mutual information of the sublists. A shared **tuple** costs its joint entropy, not the sum of its marginal entropies. The manuscript lower bounds that joint entropy with a fixed core chain followed by a fixed additional-coordinate chain. Omission of earlier conditioning variables only raises the terms. Appending or ignoring unused list entries for a lower bound is legitimate even for identical random variables.
* In the template a nonempty retained set has a unique last class and a single last vertex. At the first split, the zero child really is the residual depth-\(s\) template. The positive child, after dropping the nonrepresentative singletons **only in its internal estimate**, has the residual depth-\((s-1)\) template at the shifted base \(X+Y_a\). The nonrepresentative singleton \(A_i\) is still available for recovering \(D_e\) at the parent intersection. A split footprint meets that first class just once, so the transformed variable \(D_e+Y_i-Y_a\) accounts for its entire positive half.
* In the child chain, condition further on all original core coordinates and all earlier original additional coordinates. This determines the smaller conditioning tuple and every shift, so the child contribution is at least the indicated original conditional entropy. This argument still works with several footprints on the same set, since their labels and fixed order remain distinct. Empty footprints can be removed, with zero requested coefficient. At depth one no shared later core variables are needed. The coefficient identities are \(1+2(2^{b-1}-1)=2^b-1\) and \(1+b_s(p-1)+b_{s-1}(p-1)=b_s(p)\) for \(s\ge2\).
* In particular there is no hidden use of the false principle that conditioning can decrease one joint entropy by the sum of the drops in both its marginals. That issue would matter when a single added label sees two coinciding masks. Here shared components are decoded at actual disjoint list splits, and successive charges are distinct summands of the iterated total-correlation identity.

## Balancing and examples

The sign separation argument is valid for arbitrary real weights. On a positive-weight set of size at least \(p_*\), restricting a selected proper ordering can only lower positions; if necessary a refinement to \(p_*\) classes leaves all these loads strictly below the target. Appending the other vertices as singleton classes then gives the desired sign for each remaining term. With fewer positive vertices, the mean of the remaining final segment is at least the full mean. This proves exact convex-hull membership, not merely one-sided feasibility. The entropy chain is fixed independently of the sampled order. The expected list size is \(1+Qd\), and its joint entropy is always \(U+V\).

For a fractional coloring of weight at most four the first-hit construction has expected failures at most three per vertex, and removing empty rounds cannot increase positions. The shift-graph examples have the required independent sets by the bit test, and the strictly distinguishing color sets \(P_a\) give \(N\le2^k\). For \(K_8\) minus an edge, 27 forced core edges and eight forced singleton tests already overspend the decreasing-weight budget at \(1/4\).

## Extra-triple theorem

For the distinguished triple, the two core counts in the first split are \(1+1+6+15=23\) and \(1+1+6+1=9\). I checked the additional variables by type:

1. An edge within \(L\) gets all three charges in the zero-child complete graph.
2. An \(r,i\) edge with \(i\in L\) gets the first common \(D_e\), a singleton residual in child zero, and the low/high intersection in child one.
3. An \(r,b\) edge gets the first common \(D_e\), the separate anchor split using \(X,A_b\) in child zero, and the low-list pair in child one.
4. A \(b,i\) edge with \(i\in L\) gets \(D_e-Y_r\) in the second intersection and a \(Y_b\)-difference pair in each of its two sublists. The high shift is \(D_e+Y_i-Y_r-Y_k\), including the case \(i=k\), and is known modulo \(D_e\) upon conditioning on \(Y\).

The high sublist recovers \(Y_b\) via the **actual extra test** \(A_{rkb}\) and \(A_{rk}\). The mixed list has core coefficients \(0,2,6\) on the distinguished roles, \(1,\ldots,5\) on the others. The all-singleton order has \(0,6,7\) and the same five ordinary coefficients. Uniform role permutations and probabilities \(4/5,1/5\) therefore give each coordinate mean three and expected count \(33+4m\). All computations use fixed original chain entropies and are valid regardless of footprint symmetry.

**Scope.** The \(36+1/4\) result with all 28 different pair footprints in Theorem 2 requires at least one extra core triple. It is not a resolution for the configuration without that triple or for arbitrary simplicial complexes. No material gap found.
