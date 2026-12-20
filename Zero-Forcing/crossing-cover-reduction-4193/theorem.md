# A matching-cover reduction for all-rank zero forcing at minimum degree five

**Theorem.** Let \(G\) be a nonempty finite simple graph of minimum degree at least five. Choose a maximum cut \(A\sqcup B\) with \(|B|\le |A|\), and let a maximum crossing matching have \(m\) pairs. Orient each pair as \((a,b)\) with \(b\in B\) and label its type \(I,L,D\) according as \(b\) has zero, one, or at least two neighbors in \(B\). A pair is hazardous if it is of type \(I\) and \(d_G(b)>5\), or is of type \(L\) and \(d_G(a)>5\). The path comparison holds at every rank, both ordinarily and with any one actor suppressed, if any of the following hold:
* \(m\le .468n\);
* some collection of at least \(.40n\) matched pairs contains no type \(I\) or contains no type \(L\);
* there are at least \(.41n\) nonhazardous matched pairs.

In particular a counterexample must have **every** such cut and maximum crossing matching with \(m>.468n\), more than \(.068n\) matched \(B\)-isolates, more than \(.068n\) matched internal \(B\)-leaves, and more than \(.058n\) hazardous pairs. The last condition also implies more than \(.058n\) vertices of degree at least six. These are simultaneous necessary conditions; there is no upper bound on maximum degree or total degree excess in the stated classes.

## 1. A crossing cover is a fort

In any cut in which each vertex outside a nonempty crossing vertex cover has at least two crossing neighbors, that cover is an ordinary fort: each exterior vertex has all of its crossing neighbors inside the cover. This applies to every crossing vertex cover of the maximum cut used here, since each vertex has at least \(\lceil d_G(v)/2\rceil\ge3\) crossing neighbors. By the bipartite matching–cover theorem, a minimum crossing cover has cardinality \(m\); in this maximum cut it is nonempty. A fort of size at most \(.468n\) proves the high ranks by avoidance: any seed of size \(k>.468n\) disjoint from the fort fails and there are at least \(\binom{n-k}{k}\) such seeds if \(k\le \lfloor n/2\rfloor\). The low ranks follow from [4155](../uniform-degree-five-468-band-4155/theorem.md).

The endpoint-suppressed path has exactly \(\binom{n-k}{k}\) failing seeds (no adjacent pair and the other endpoint excluded); above \(\lfloor n/2\rfloor\) this count is zero. Counts of ordinary failing seeds also lower-bound counts after any suppression.

## 2. Switch the three internal-degree types differently

Assume \(m>.468n\), so \(|B|\ge m>.468n\) and \(|A|<.532n\). Let \(X\) be the \(B\)-endpoints of a chosen collection of \(m'\) disjoint crossing pairs, and let \(a(b)\) be the mate of \(b\in X\). Put \(N=\lceil n/2\rceil\). Use these \(m'\) two-vertex blocks plus \(N-m'\) unused vertices of \(A\) as singleton blocks; \(|A|\ge N\).

Build a simple blocker graph \(J\) on \(X\):
1. For every \(a\in A\), designate any three \(B\)-neighbors, and join all pairs of the designated vertices in \(X\).
2. Each \(b\in X\) of type \(L\) designates its unique internal neighbor as a witness, and type \(D\) designates two distinct internal neighbors. Join \(b\) to every designated witness that is in \(X\).
3. Join a type-\(I\) endpoint \(b\) to every type-\(L\) endpoint \(c\) for which \(b\) is adjacent to \(a(c)\).

For any independent switching set \(S\subseteq X\), the corresponding transversal picks \(b\) from a pair indexed by \(b\in S\), and \(a(b)\) otherwise. It lies in a larger proper stalled set: color all \(A\) blue except mates of \(S\cap L\), and also color \(S\) blue. Every blue \(A\)-vertex sees at least two white designated neighbors by rule 1. Every switched leaf has its own white mate and one distinct internal white witness. Every switched type-\(D\) vertex has two white witnesses. Every switched isolate has no white neighbors: its white \(A\)-neighbors would have to be mates of switched leaves, forbidden by rule 3. The larger blue set is proper because \(A\ne\varnothing\) and every designated triple contains white vertices. Its complement is a fort; any seed selected from the transversal fails by avoiding that fort, regardless of whether the seed itself stalls immediately.

Writing \(i,l,j\) for the numbers of types \(I,L,D\) in \(X\), rules 1–2 use at most \(3|A|+l+2j\) edges. If type \(I\) or type \(L\) is absent then rule 3 contributes nothing and \(e(J)\le 3|A|+2m'\). If all pairs in \(X\) are nonhazardous, rule 3 has degrees at most four on both sides: an isolate has its own mate outside the leaf-mate set, and the \(A\)-mate of a leaf has the leaf itself as an other neighbor. Thus
\[
 e(J)\le 3|A|+l+2j+4\min(i,l)\le 3|A|+\tfrac52m'.
\]
The last bound follows from \(l+4\min(i,l)\le \tfrac52(i+l)\) (split at \(i=l\)) and \(2j\le\tfrac52j\). High degrees of type-\(D\) endpoints and mates do not enter this estimate.

## 3. Independent-switch entropy against the path, including odd orders

For any \(k\)-domain of the \(N\) blocks, every independent set of the associated induced blocker graph gives a distinct failed \(k\)-seed by choosing the corresponding vertex in each selected block. Different domains are disjoint as seed classes. Applying the [switch-shadow argument of batch 4187](../blocker-switch-cuts-4187/theorem.md), with [Sah–Sawhney–Stoner–Zhao, Theorem 1.4](https://arxiv.org/html/1805.04021), and \(q=k/N\), gives
\[
 n^{-1}\log\!\left(F_k/\binom Nk\right)\ge (m'/n)q f(2e(J)q/m'),\qquad f(d)=\log(d+2)/(d+1).
\]
For completeness, domain selection gives expected induced vertex count \(m'q\) and edge count \(e(J)q(k-1)/(N-1)\). Jensen on the logarithm of the mean count and on the convex perspective of \(f\) proves the display, using \((k-1)/(N-1)\le q\) and the fact that \(f(d)=\int_0^1(1+(1+d)t)^{-1}\,dt\) decreases and is convex.

The comparison is automatic if \(n\) is odd and \(k=\lfloor n/2\rfloor\): the whole \(A\) is stalled by the cut, and its \(k\)-subsets alone supply at least \(\binom Nk=\binom{n-k}{k}\) failures. For odd \(n\le45\) this is the only possible rank \(k>.468n\) up to \(\lfloor n/2\rfloor\). For odd \(n\ge47\) in the band, \(q>.936n/(n+1)>.91\), and for even \(n\) we have \(q>.936\). Thus use \(q_0=.91\) in either case. For fixed \(D\ge0\), \(qf(Dq)\) increases in \(q\) by its integral formula. For either edge bound \(e(J)/n\le1.596+c(m'/n)\) with \(c=2\) or \(2.5\), the entropy lower bound also increases as \(m'/n\) increases. Hence we may evaluate it at \((m'/n,c)=(.40,2)\) or \((.41,2.5)\).

For these respective cases let \(D=2q_0(1.596+c(m'/n))/(m'/n)\). Exact rational arithmetic gives \(D+2>129/10,1363/100\), respectively, and \((m'/n)q_0/(D+1)>3058/100000,2952/100000\), respectively. Both yield an exponent greater than \(\log(53981/50000)\), via the integer checks
\[
 129^{3058}50000^{100000}>10^{3058}53981^{100000},\qquad
 1363^{2952}50000^{100000}>100^{2952}53981^{100000}.
\]
For comparing the benchmark, \(N/n\ge1/2\), so in the product \(\binom{n-k}{k}/\binom Nk\) replace denominator factors \(N/n-u\) by \(1/2-u>0\). Applying the increasing left-Riemann sum bound of [4187](../blocker-switch-cuts-4187/theorem.md) to this larger expression gives \(n^{-1}\log\) of the benchmark ratio at most
\[
 \Phi(r)=(1-r)\log(1-r)-(1-2r)\log(1-2r)-\tfrac12\log(1/2)+(\tfrac12-r)\log(\tfrac12-r),\quad r=k/n.
\]
At \(r=1/2\) the bound holds with the continuous convention. \(\Phi\) decreases on the band, and the exact power guard from [4191](../all-five-regular-4189/near-regular.md) is
\[
 266^{266}16^{16}50000^{500}<32^{32}250^{250}53981^{500},
\]
so \(\exp\Phi(.468)<53981/50000\). This proves the claimed comparisons.

If the comparison fails, apply the certificate to each maximum matching of each maximum cut. In particular dropping all isolates or all leaves cannot leave \(.40n\) pairs, and dropping all hazards cannot leave \(.41n\). Since \(m>.468n\), the advertised simultaneous quantitative constraints follow. Every hazardous pair identifies one different high-degree endpoint, since matching blocks are vertex-disjoint.

**Prior work and scope.** [Boyer et al.](https://arxiv.org/abs/1801.08910) pose the conjecture. [Curtis et al.](https://arxiv.org/abs/2208.12899) give small-rank minimum-degree comparisons and [German](https://arxiv.org/abs/2605.10836) gives a different split-decomposition reduction. Batches 4187 and 4189 give the blocker-shadow framework and a two-type restored-mate rule, respectively. The maximum crossing matching in 4189 was used through Hall deficiency for a regular graph, whereas a small maximum crossing matching itself yields a fort by the cover argument here. The three-type switch removes conflict costs from all degree-two-or-higher internal vertices, no matter how high their total degrees. Targeted source and repository checks found no subsuming cut-cover obstruction, but no exhaustive priority claim is made. The conditions still do not cover all minimum-degree-five graphs, or a low-degree exceptional suppressed root.

For example, start with any sufficiently large 5-regular graph and add every missing edge inside a set of at most .058n vertices. The new comparison follows because at most that many vertices have degree above five, even when the total excess is quadratic. No claim is made that those particular examples have no other certificate. Run `node check.cjs` for exact entropy power guards, the odd-order inequalities, and a finite replay of the elementary two-type edge bound; the proof does not rely on any census.


**Independent internal audit.** A distinct referee independently reconstructed the crossing-cover fort, mixed switch shadow, odd and even rank transfers and numerical guards, and replayed the checker. No external peer review.
