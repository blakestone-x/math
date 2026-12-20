# Zero forcing at minimum degree five with no short cycles through low-degree vertices

**Theorem.** Let \(G\) be a finite simple graph of minimum degree at least five. If no vertex of degree five, six, or seven lies on a triangle or a four-cycle, the path dominates its ordinary zero-forcing polynomial coefficientwise. In particular every graph of minimum degree at least five and girth at least five satisfies the bound at every rank. No global maximum-degree, bipartiteness, or connectedness requirement is imposed. This does not prove the unrestricted conjecture.

Let \(F_k\) count failed initial blue \(k\)-sets. The path failed count is \(\binom{n-k-1}{k}\) for \(0<k<n/2\); \(k=0\), \(k\ge n/2\), and the empty graph need no comparison. The [uniform minimum-degree-five range](https://github.com/blakestone-x/math/blob/6270c51e61cbb4765ba1d0f764623725174378e8/Zero-Forcing/bipartite-minimum-degree-five-4055/theorem.md) supplies \(k/n\le349/1000\). If all degrees are at least eight, use the [minimum-degree-seven theorem](https://github.com/blakestone-x/math/blob/e40a5c59d2c847e95f2ed76875dede558a288cd9/Zero-Forcing/absolute-minimum-degree-seven-4052/theorem.md). Otherwise take a degree-five-through-seven vertex; no short cycle through it means its neighbors' other neighbors are distinct and outside its closed neighborhood. Thus \(n\ge1+5+5(5-1)=26\).

## 1. A tunable survivor density

Take a Bernoulli-\(p\) initial blue set \(S\), and let \(C_i\) be its blue vertices with exactly \(i\) white neighbors. Let \(a_d=p^d[d-(d-1)p]\) be the probability of membership in \(C_0\cup C_1\) at degree \(d\); it decreases with \(d\) by nested neighborhood tests. Fix a degree threshold \(D\). Independently mark each vertex of degree \(d>D\) with probability \(q_d=1-\mu/(p-a_d)\). In our parameter choices \(p-a_{D+1}>\mu>0\), so all marks are well-defined.

Delete all \(C_0\), all high-degree \(C_1\), and all marked blue vertices. Call those the guards. Also delete a low-degree \(C_1\) if it has no guard neighbor. Each blue survivor has at least two white neighbors after the deletion, because a surviving \(C_1\) gains a newly white guard neighbor. Their set \(T\) and every subset of \(T\) therefore fail. It is proper for positive order because if \(S\) is the whole graph then all are \(C_0\). Each high-degree vertex survives with probability exactly \(\mu\).

For a vertex \(v\) of degree \(d\le D\le7\), condition on it being blue with a specified sole white neighbor \(w\). Every other neighbor \(u\) (of degree \(e\)) is blue. The \(e-1\) unknown neighbors used to decide whether \(u\) is a guard are outside \(N[v]\) by absence of triangles through \(v\); these groups are mutually disjoint by absence of four-cycles through \(v\). Guard decisions use these states and independent marks, so their failures multiply. When \(e\le D\), guard failure probability is \(b_e=1-p^{e-1}\). When \(e>D\), the conditional eligibility for \(C_0\cup C_1\) has probability \(c_e=p^{e-2}[p+(e-1)(1-p)]\). The identity \(p c_e-a_e=(e-1)p^{e-1}(1-p)^2\ge0\) gives guard failure \((1-q_e)(1-c_e)\le\mu/p\), so put \(b_e=\mu/p\).

For each \(w\) the product of the \(d-1\) failure bounds is at most the average of their \((d-1)\)-st powers. Summing over \(w\), each neighbor occurs in \(d-1\) such averages. Thus the survival probability is at least the sum over edges \(v\to u\) of
\[
 f(d,e)=\frac{p-p^{d+1}}{d}-p^d(1-p)b_e^{d-1}.
\]
For \(d>D\), the outgoing edge contribution is instead exactly \(\mu/d\). For each row below, the exact checker verifies \(f(d,e)+f(e,d)>\mu(1/d+1/e)\) for \(5\le d\le D\), \(d\le e\le D+1\), writing \(f(D+1,d)=\mu/(D+1)\). The last edge check in each degree row is equivalent to \(f(d,D+1)>\mu/d\), and therefore applies to *all* \(e>D\) because the low score uses the common value \(b_e=\mu/p\). High-high edges attain \(\mu(1/d+1/e)\) exactly. Summing gives \(\mathbb E|T|\ge \mu n\).

| \(p\) | \(\mu\) | \(D\) | rank interval \(k/n\) | \(m\) |
|---:|---:|---:|---:|---:|
| .55 | .445 | 5 | [.349,.415] | .424 |
| .60 | .464 | 6 | [.415,.440] | .444 |
| .66 | .485 | 6 | [.440,.460] | .465 |
| .72 | .503 | 7 | [.460,.480] | .484 |

## 2. Transfer to a uniform sample

For \(X=|S|\) and \(\ell=\lceil pn\rceil\), form \(S'\) by uniformly trimming \(S\) to \(\ell\) if \(X>\ell\), or augmenting it uniformly from outside if \(X<\ell\). The output \(S'\) is a uniform \(\ell\)-subset by exchangeability, regardless of the graph. Keep \(T'=T\cap S'\); all subsets of \(T'\) are still stalled. Also
\[
\mathbb E|T'|\ge \mu n-\mathbb E(X-\ell)_+
 \ge\mu n-\tfrac12\sqrt{np(1-p)}.
\]
Indeed \((X-\ell)_+\le(X-pn)_+\), and a mean-zero variable has positive-part mean equal to half its mean absolute value, which is at most half its standard deviation.

For fixed \(K\) of size \(k\), \(K\subseteq T'\) implies \(K\subseteq S'\), an event of probability \(\binom{\ell}{k}/\binom nk\). Only failed \(K\) contribute. With any lower bound \(\mathbb E|T'|\ge M\) and \(M\ge k-1\), summing and applying Jensen yields
\[
\frac{F_k}{\binom nk}\ \ge\ \frac{\binom{M}{k}}{\binom{\ell}{k}}.
\]
The real-binomial function here is extended by zero below \(k-1\); it is convex and nondecreasing, since differentiation on \(x\ge k-1\) gives sums of nonnegative products of the factors \(x-i\), with nonnegative right slope at the join.

For \(n\ge150\) the coupling bound is at least \(M=mn\) for the indicated \(m\). Put \(r=k/n\) and \(L=p+1/150\), so \(\ell/n\le L\). The ratio of the resulting failed-count lower bound to the path failed count has logarithm at least
\[
 \sum_{i=0}^{k-1}\log\frac{(m-i/n)(1-i/n)}{(L-i/n)(1-r-(i+1)/n)}
 \ \ge\ n\big[E(r)+mH(r/m)-LH(r/L)\big]-\log\frac L{L-r},
\]
where \(H(u)=-u\log u-(1-u)\log(1-u)\) and \(E(r)=(1-2r)\log(1-2r)-2(1-r)\log(1-r)\). For clarity, use left sums for the decreasing \(\log(m-t)\) and \(\log(1-t)\), right sums for the increasing \(-\log(1-r-t)\), and a left sum for the increasing \(-\log(L-t)\). The last left sum is at most its endpoint variation below its right sum. Integrating the four terms gives the stated expression.

Each table interval is cut into bins \([a,b]\) of width \(1/1000\). Since \(E\) increases, and \(r/m,r/L>1/2\) so the corresponding entropies decrease, each bracket is at least \(E(a)+mH(b/m)-LH(a/L)>1/50\). The checker verifies these 131 positive margins with outward rational logarithms. It also checks \(L/(L-b_{\rm row})<4\); the logarithmic penalty is less than \(2\), so the ratio exceeds one at \(n\ge150\).

## 3. Upper and finite comparisons

For \(r\ge.48\), use the last row's \((p,\mu,D)\) directly without uniformizing. Then \(p^kF_k\ge\mathbb E\binom{|T|}{k}\ge\binom{\mu n}{k}\). To compare products pair indices \(i\) and \(j=k-1-i\). The numerator pair is at least \(\mu n(\mu n-k)+ij\), and the path pair at most \((n-k)(n-2k)+ij\). Since \(p^2\le1\), it suffices that \(\mu(\mu-r)\ge p^2(1-r)(1-2r)\). The difference is concave and is positive at .48 and .5 by exact rational checks. The central self-pair for odd \(k\) is treated by the positive square root.

For \(26\le n<150\) the checker verifies all 1,607 remaining parameter pairs with \(.349\le k/n<1/2\), no graph census. It tries the same four rows with either the exact product comparison for the uniform coupling (round the square-root loss outward to the next thousandth) or the direct Bernoulli comparison. The first method discharges 879, the second 728. This proves every remaining coefficient.

**Verification and scope.** Standalone checker: Node.js, no dependencies. Certifies 21 edge types, 131 integral-margin intervals, 1,607 finite parameter pairs, and two high-rank endpoints with exact integer or outward rational arithmetic. The coupling is the new ingredient enabling the middle ranks: it replaces the crude \(p^k\) inclusion factor with the exact uniform \(\binom{\ell}{k}/\binom nk\). The conditioned local neighborhoods and adaptive guard calculation generalize the earlier degree-six alteration, not a claim of external review. Prior context: [Boyer et al.](https://arxiv.org/abs/1801.08910), [Curtis et al.](https://arxiv.org/abs/2208.12899), [German v2](https://arxiv.org/html/2605.10836v2), and the in-repo [minimum-six four-cycle theorem](https://github.com/blakestone-x/math/blob/6ba8f94cb0f3eee6bced096f608d51d879f114be/Zero-Forcing/minimum-six-four-cycle-free-4068/theorem.md). Targeted check Dec 20 did not surface a matching minimum-five girth-five theorem. The exact middle-range coupling, local edge scores and finite arithmetic were independently reconstructed and replayed. No historical priority claim.