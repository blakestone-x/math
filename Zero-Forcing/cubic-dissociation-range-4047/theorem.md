# A fifth of the coefficient range for every cubic graph

Let \(z(G;k)\) count the ordinary zero-forcing sets of size \(k\) in a finite simple \(n\)-vertex graph. [Boyer et al.](https://arxiv.org/abs/1801.08910) conjecture that \(z(G;k)\le z(P_n;k)\) for every graph and every coefficient, where \(P_n\) is the path.

**Theorem.** If \(G\) is cubic (not necessarily connected), the comparison holds for every \(k\le \lfloor n/5\rfloor+1\). If connected \(G\) also has a bridge whose removal separates off a component of order \(m\), it holds for every \(k\ge\lfloor m/2\rfloor\). In particular, it holds for **all coefficients** of a connected cubic graph with a bridge separating off at most \(2n/5\) vertices. Neither the remaining cubic range nor the full conjecture is claimed.

## 1. Count stalled sets, not forcing processes

A *dissociation set* induces maximum degree at most one; its induced edges form a matching. In a cubic graph every such set is stalled: each of its blue vertices has at least two white neighbors. Let \(D_{k,j}\) count size-\(k\) dissociation sets with \(j\) induced edges in a graph of maximum degree at most three, \(D_k=\sum_jD_{k,j}\), and let \(J\) count the edges in a uniformly sampled one of these sets when \(D_k>0\).

For a given \(k\)-set with \(j\) edges, at most \(4j\) outside vertices neighbor one of the \(2j\) matched endpoints. At most \(3(k-2j)/2\) outside vertices see two or more of the other selected vertices. Avoiding both obstructions guarantees a valid one-vertex extension. Counting each size-\((k+1)\) set by its \(k+1\) possible deletions gives
\[
(k+1)D_{k+1}\ \ge\ D_k(n-5k/2-\mathbb E J).
\tag{1}
\]

## 2. Switching controls the induced matching

From a set counted by \(D_{k,j}\), delete either endpoint of any matched edge. There are \(2j\) choices. The remaining set \(S\) has \(k-1\) vertices and \(j-1\) internal edges, so at most \(3(k-1)-2(j-1)\) edges leave it. Thus there are at least \(n-4k+2j+2\) vertices outside \(S\) with no neighbor in it. The deleted endpoint is not one of them: its partner remains. Adding one of these candidates gives a set counted by \(D_{k,j-1}\). In reverse, there are at most \(k-2j+2\) isolated choices to remove, at most \(k-2j+1\) other isolated vertices to designate as the former partner, then at most three neighbors of that partner to restore. These records distinguish all forward and reverse switches. Thus
\[
 2j(n-4k+2j+2)D_{k,j}
 \le 3(k-2j+2)(k-2j+1)D_{k,j-1}.
\tag{2}
\]

For \(1\le k\le n/5\), let \(w_0=1\) and define positive weights \(w_j\) for \(0\le j\le\lfloor k/2\rfloor\) by equality in (2). Write \(W\) for the matching-size variable with probabilities proportional to \(w_j\). Then \(D_{k,j}/w_j\) is nonincreasing. Normalizing the two sequences, mass under \(J\) can exceed mass under \(W\) only in an initial interval. Thus \(\mathbb E J\le\mathbb E W\) (equivalently, use nonpositive covariance of \(j\) with the decreasing ratios in the \(W\)-law).

## 3. The comparison law is real rooted

With \(c=(n-4k)/2+2\), the weight polynomial is
\[
  \sum_jw_j z^j={}_2F_1(-k/2,(1-k)/2;c;3z).
\]
Indeed its consecutive coefficient ratios are the defining ratios of the weights. Reorder the first two parameters as \(-a,b\), where \(a=\lfloor k/2\rfloor\), and put \(t=3z\). [Pfaff's transformation](https://dlmf.nist.gov/15.8#E1) writes it as \((1-t)^a\,{}_2F_1(-a,c-b;c;t/(t-1))\). Up to a nonzero constant the second factor is the [Jacobi polynomial](https://dlmf.nist.gov/18.5#E7) \(P_a^{(\alpha,\beta)}(1-2t/(t-1))\), with \(\alpha=c-1>-1\), \(\beta=-b-a=-1/2\) for even \(k\), \(+1/2\) for odd \(k\). Its zeros in the variable \(t/(t-1)\) lie strictly in \((0,1)\) by [Jacobi orthogonality](https://dlmf.nist.gov/18.16#ii). These give \(a\) negative zeros of the original degree-\(a\) polynomial. After normalizing at \(z=1\), each linear factor is the probability generating function of a Bernoulli variable. Hence \({\rm Var}(W)\le \mu:=\mathbb E W\). This also holds when \(a=0\).

Summing the exact weight recurrence, with the next term zero past \(\lfloor k/2\rfloor\), gives
\[
  2(n+2k-1)\mu-8\mathbb E W^2=3k(k-1).
\]
In particular \(F(\mu)\le3k(k-1)\), where \(F(x)=2(n+2k-5)x-8x^2\). Put \(\mu_0=k/2-k^2/(n-k)\). For \(k\ge2\), \(h=n/k\ge5\), the derivative of \(F\) on \([0,k/2]\) is positive since its minimum is \(2(n-2k-5)>0\). Substitution gives
\[
 F(\mu_0)-3k(k-1)
 =k^2(h-5)\frac{(h-1)^2+2}{(h-1)^2}
   +\frac{2k(6-h)}{h-1}\ \ge 0.
\]
For \(5\le h\le6\) both terms are nonnegative; for \(h\ge6\) the first is at least \(k^2\), and the second is greater than \(-2k\). Thus \(\mathbb E J\le\mu\le\mu_0\). The conclusion for \(k=1\) is direct because \(J=0\).

## 4. Compare coefficients and use bridges

In a path a set fails precisely when it avoids both endpoints and contains no adjacent pair (apart from the order-one case, which is immediate). Its failed coefficient is \(B_k=\binom{n-k-1}{k}\). For \(1\le k\le n/5\) and \(n\ge5\),
\[
  (k+1)\frac{B_{k+1}}{B_k}
  =\frac{(n-2k-1)(n-2k-2)}{n-k-1}
  \le\frac{(n-2k)^2}{n-k}.
\]
For example, separately compare \(n-2k-1\le n-2k\) and \((n-2k-2)/(n-k-1)\le(n-2k)/(n-k)\). Using (1), \(n-5k/2-\mu_0=(n-2k)^2/(n-k)\), so starting with \(D_0=B_0=1,\ D_1=n\ge B_1\), induction gives \(D_k\ge B_k\) up to \(\lfloor n/5\rfloor+1\). Since these dissociation sets stall in a cubic graph, this proves the first assertion.

For the second assertion, let \(A\) be the order-\(m\) side of a bridge and \(a\) its unique vertex incident with the bridge. Every vertex has degree three inside \(A\) except \(a\), which has degree two. Take a maximum cut of \(A\), with its smaller side white. Each blue vertex other than \(a\) has at least two white neighbors, because moving a vertex across a maximum cut cannot improve that cut. Make \(a\) blue and its two neighbors in \(A\) white. If \(a\) was already blue, the maximum-cut condition ensures at least one of the neighbors was white, so at most one white is added. If \(a\) was white, recoloring it removes one white while adding at most two. No surviving blue vertex other than \(a\) loses a white neighbor: any neighbor of \(a\) inside \(A\) has become white. The whites therefore form a nonempty fort in the full graph: \(a\) is outside the fort, so the bridge has no endpoint in the fort on the \(A\) side, and all other vertices outside \(A\) see zero fort vertices. Its size is at most \(\lfloor m/2\rfloor+1\). Every \(k\)-set avoiding a fort fails, so for \(k\ge\lfloor m/2\rfloor\) at least \(\binom{n-k-1}{k}\) sets fail. If \(m\le2n/5\) this range meets the first range. \(\square\)

## 5. Stability under a small proportion of degree defects

For \(0<\varepsilon<7/60\) and \(n\ge\max(600,2/\varepsilon)\), suppose \(G\) has minimum degree at least three and at most \(t\le\varepsilon n/1000\) vertices of degree at least four. Then the path comparison holds for every \(k\le(1/5-\varepsilon)n\).

Delete the \(t\) high-degree vertices to obtain the induced subcubic graph \(H\) of order \(m=n-t\). Every dissociation set of \(H\) is stalled in \(G\). Write \(B_j(m)=\binom{m-j-1}{j}\). Consider \(n/12\le k\le(1/5-\varepsilon)n\). For each \(j\) from \(\lceil k/2\rceil\) to \(k-1\), apply Sections 1–4 to \(H\) at rank \(j\); \(5j\le m\). In Section 3 the displayed excess is at least \(j(m-5j-2)\), by bounding the first term below by \(j(m-5j)\) and the second by \(-2j\). The derivative of the quadratic is at most \(2(m+2j)\) on \([0,j/2]\), giving a slack of at least \(j(m-5j-2)/(2(m+2j))\) in the upper bound \(\mu_0\) on \(\mathbb E J\). Here \(m-5j-2\ge3\varepsilon n\) and \(m+2j\le7n/5\), so the slack is at least \(\varepsilon j\).

The growth factor \(D_{j+1}(H)/D_j(H)\) therefore exceeds \(B_{j+1}(m)/B_j(m)\) by a multiplicative factor of at least \(1+\varepsilon/25\): the slack \(\varepsilon j\) is added to a path ratio multiplied by \(j+1\) that is at most \(m\le n\), and \(j\ge n/25\). At least \(n/25\) steps occur since \(k\ge n/12,\ n\ge600\). Starting with \(D_{\lceil k/2\rceil}(H)\ge B_{\lceil k/2\rceil}(m)\), we obtain \(D_k(H)/B_k(m)\ge\exp(\varepsilon n/1250)\) using \(\log(1+x)\ge x/2\) for \(0\le x\le1\). On the other hand,
\[
 \frac{B_k(m)}{B_k(n)}
 =\prod_{i=0}^{k-1}\left(1-\frac{t}{n-k-1-i}\right)
 \ge\exp(-2t/3)\ge\exp(-\varepsilon n/1500),
\]
using \(n-2k\ge3n/5,\ k\le n/5\), and \(\log(1-x)\ge-2x\) for \(0\le x\le1/2\). Multiplying gives the desired comparison. All smaller \(k\) follow from the [general minimum-degree-three comparison through \(n/12\)](../linear-coefficient-band-min-degree-three-4045/theorem.md).

## Provenance and replay

The zero-forcing first-action setting is that of [Curtis, Gan, Haddock, Lawrence and Spiro](https://arxiv.org/abs/2208.12899); the fort viewpoint and large failed sets are used by [Ufferman and Swanson](https://arxiv.org/abs/2202.03821). The new comparison here is a fixed-size dissociation switch followed by a real-rooted matching-size law, and not a claim to solve the full conjecture or a priority claim. The switch counting works on subcubic graphs, while stalledness uses the original ambient minimum degree of three. The [cubic dissociation partition-function upper bound](https://doi.org/10.3934/math.2023507) is a different result and does not imply these coefficient lower bounds. The exact regression covers 271 small cubic graphs, then 24,850 reference distributions for orders up to 500. It is a regression check, not part of the deductive proof. Internal independent audit is not external peer review.

Run the exact regression with Node.js: [check.cjs](check.cjs).
