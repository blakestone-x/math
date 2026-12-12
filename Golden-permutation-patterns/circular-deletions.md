# Circular one-deletion patterns and the first non-Farey greedy row

A circular permutation is an oriented order of the labels \(1,\ldots,n\), considered up to rotation but not reflection. For a deleted label \(i\), standardize the remaining labels in their original cyclic order and rotate the result to start at its smallest label. A **bond** is a pair of consecutive values \(i,i+1\) that are neighbors on the circle. Let \(b\) be the number of bonds, counting each pair once.

## Exact circular one-deletion count

**Theorem.** Let \(E\) mean that deletion of \(1\) and deletion of \(n\) give the same circular pattern. The number of distinct circular one-deletion patterns is
\[
 n-b-\mathbf 1_{\{E,\ b<n-1\}}.
\]
More particularly, for \(i<j\) other than \((1,n)\), the two deletions agree exactly when \(i,i+1,\ldots,j\) form a contiguous increasing or decreasing run around the circle.

**Proof.** The rank-preserving correspondence from the labels remaining after deleting \(i\) to those remaining after deleting \(j\) takes \(x\) to \(x-1\) for \(i<x\le j\) and fixes all labels outside \([i,j]\). If the circular patterns agree, this correspondence preserves cyclic order. For a non-extreme pair there is at least one fixed outside label. Cut immediately before a fixed label. Every gap between fixed labels must map to itself as a linear interval. Therefore \(x\) and \(x-1\) for every \(i<x\le j\) lie in the same gap. It follows that all of \([i,j]\) is one contiguous block. Within that block the correspondence is increasing in positional order, so comparing \(i+t\) with \(i+t+1\) gives the same direction as comparing \(i+t-1\) with \(i+t\) whenever both comparisons exist. Thus the block is a monotone run. Conversely, deleting either endpoint of such a run gives the same standardized circular pattern.

The graph on labels with edges for bonds is a subgraph of the path \(1,\ldots,n\), hence it has \(n-b\) components. Its connected vertices are precisely the pairs joined by a chain of bonds, which on a circle makes a monotone run. The only additional deletion equivalence can join the components of \(1\) and \(n\) via \(E\). Those components already agree if and only if \(b=n-1\). This gives the formula. \(\square\)

## The exceptional pair is exactly the rotation-order family

**Theorem.** Property \(E\) holds if and only if the circular order is obtained by sorting the fractional parts
\[
 0,\alpha,2\alpha,\ldots,(n-1)\alpha
\]
for some \(\alpha\in(0,1)\) with these parts distinct. The labels are \(1,\ldots,n\) respectively. The number of such circles is \(\sum_{d=1}^{n-1}\varphi(d)\), with \(\varphi(1)=1\). The sorting orders of fractional parts and their Farey-interval enumeration are the known Sós family: see [Bockting-Conrad, Kashina, Petersen and Tenner, Sós Permutations](https://arxiv.org/abs/2007.01132). The assertion here is the characterization by one particular deletion collision.

**Proof.** Circle translation by \(\alpha\) maps the points with labels \(1,\ldots,n-1\) to the points with labels \(2,\ldots,n\), preserving cyclic order, which proves one direction.

For the converse choose ordered points representing the given circle, with label \(1\) at coordinate \(0\) mod \(1\). Property \(E\) means that the correspondence \(i\mapsto i+1\), for \(i<n\), preserves cyclic order. Extend this map monotonically over the intervening arcs. It gives a circle homeomorphism and hence a strictly increasing lift \(F:\mathbb R\to\mathbb R\) with \(F(x+1)=F(x)+1\), normalized by \(F(0)\in(0,1)\). The coordinate of label \(k+1\) is \(F^k(0)\) mod \(1\).

Put \(a_k=\lfloor F^k(0)\rfloor\), for \(1\le k<n\). All these iterates have nonzero fractional part. For any \(k,\ell\) in that range, iterating the strict inequalities \(F^k(0)>a_k\) and \(F^\ell(0)<a_\ell+1\) gives
\[
 \ell a_k < F^{k\ell}(0) < k(a_\ell+1).
\]
Indeed, integer shifts commute with \(F\), so each iteration adds the corresponding integer strict bound. Thus the intervals \((a_k/k,(a_k+1)/k)\) have a common point \(\alpha\). In particular \(\lfloor k\alpha\rfloor=a_k\). For \(0\le i<j<n\), put \(a_0=0\). The comparison
\[
 \{F^j(0)\}>\{F^i(0)\}
 \quad\Longleftrightarrow\quad
 F^{j-i}(0)>a_j-a_i
 \quad\Longleftrightarrow\quad
 a_{j-i}\ge a_j-a_i
\]
uses the monotonicity and integer equivariance of \(F^i\). The same last test compares \(\{j\alpha\}\) with \(\{i\alpha\}\). Therefore \(\alpha\) reproduces the required circular order.

For completeness, on an open Farey interval of order \(n-1\) no two parts coincide, so the ordering is constant. Conversely, the ordering fixes the integers \(\lfloor k\alpha\rfloor\): the step from \(k-1\) to \(k\) adds one exactly when \(\{k\alpha\}<\alpha\), detectable as label \(k+1\) preceding label \(2\) in the order starting at label \(1\). Two different Farey intervals are separated by a fraction with denominator \(d\le n-1\), at which \(\lfloor d\alpha\rfloor\) changes. They therefore give different circles. Counting the intervals proves the stated total. \(\square\)

## An irreversible transition in the greedy construction

For the greedy rows in this repository through row 14, the circle is of Sós type. At 14 the full slope interval is \((3/5,8/13)\). The next verified row, written from label \(1\), is
\[
 (1,6,11,3,8,13,5,10,2,15,7,12,4,9,14).
\]
Deleting \(15\) leaves a canonical order beginning \(1,6,\ldots\); deleting \(1\) and standardizing leaves one beginning \(1,14,\ldots\). This row is therefore not of Sós type.

This failure is irreversible for every continuation of that greedy circle: any Sós circle restricted to its smallest 15 labels still comes from the same slope, whereas later insertions of new maxima preserve the cyclic order of the first 15 labels. In particular, **in every later row of this greedy path, its circular one-deletion count is exactly \(n-b\)**. This rules out the exceptional circular collision for all future rows, not just the verified finite prefix. It does not exclude bonds or settle the linear, two-deletion target [A371823](https://lefttosolve.com/p/oeis-a371823).

One useful higher-deletion localization follows from the same fixed-label idea. Suppose a circle has circular Manhattan breadth at least \(d+2\) and two distinct \(d\)-deletion sets \(A,B\) give the same circular pattern. No common surviving label \(x\) can have the same rank in both words: cutting before it would turn the collision into a linear \(d\)-deletion collision, despite the linear breadth being at least the circular breadth. This contradicts the [linear breadth theorem of Bevan, Homberger and Tenner](https://arxiv.org/abs/1608.06931). Consequently
\[
 |A\cap[1,x-1]|\ne |B\cap[1,x-1]|\qquad(x\notin A\cup B).
\]
In particular every value below the first symmetric difference or above the last lies in \(A\cap B\). This is a necessary localization of possible circular collisions, not a higher-deletion classification.

## Reproduction

Run [verify_circular_deletions.js](verify_circular_deletions.js) with Node. It directly checks all canonical circles up to nine labels, all pairs of one-deletions, and the exact Farey-interval comparison. It also recovers the documented greedy prefix by restricting the [verified row-26 circle](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Golden-permutation-patterns/row-26.md) to its smaller labels. Integer arithmetic suffices throughout the script. These finite checks audit the exact claims; the proofs above are not bounded by the checker.
