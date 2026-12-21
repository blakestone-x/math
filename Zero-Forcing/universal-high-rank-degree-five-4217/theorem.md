# A universal high-rank band for the minimum-degree-five Boyer problem

Let \(G\) be a finite simple graph of minimum degree at least five. The ordinary Boyer coefficient comparison, and the comparison after an arbitrary single actor is suppressed against the path with one endpoint suppressed, both hold at every integer rank \(k\ge .48n\). Together with [4155](../uniform-degree-five-468-band-4155/theorem.md), the possible uncovered ranks lie in \(.468n<k<.48n\). This is a universal band, not a restriction on the structure of the graph, and not the full conjecture.

## Complementary switch families at mixed rows

Let \(A,B\) be a maximum cut with smaller shore \(B\); fix a maximum cross matching of size \(m\). Let \(I,L,D\) be the matched endpoints in \(B\) of internal degree zero, one, and at least two, with counts \(i,l,d\). We may assume none of the all-rank criteria of [4193](../crossing-cover-reduction-4193/theorem.md) or [4201](../shore-fort-deletions-4201/theorem.md) applies. Then \(m>.468n\), \(|A|<.532n\), and \(i>.068n\). The whole smaller shore has more than \(.136n\) internal leaves by 4201. Fewer than \(.032n\) smaller-shore vertices are unmatched, hence \(l>.104n\).

Call a row of \(A\) mixed if it has neighbors in both \(I\) and \(L\cup D\); let \(h\) be the number of mixed rows. In both constructions below use the independent-switch comparison of 4193 and its entropy shadow as in [4189](../all-five-regular-4189/theorem.md). Here are the relevant details, including which blockers are omitted. Form \(N=\lceil n/2\rceil\) blocks, using the \(m\) matched pairs and \(N-m\) unused vertices of \(A\) as singletons. Only designated active pairs may switch to their \(B\)-end. Join all pairs of active neighbors within one chosen crossing triple of each row of \(A\). Each active leaf designates its unique internal neighbor and each active \(D\)-vertex two distinct internal neighbors; join to them if active. In general one must also prevent an active isolated \(B\)-vertex from switching together with an active \(L\)-vertex whose \(A\)-mate it sees. If there are no such active pairs, prior rule 3 has no edges. An independent switch set yields failed transversals: take all of \(A\) except mates of switched \(L\) and add switched vertices of \(B\). Blue \(A\)-actors have two white crossing witnesses; switched leaves have white mate and white internal witness; switched \(D\) have two white internal witnesses; switched isolated vertices see zero whites. The formal transversal and all its subsets lie in this larger stalled set.

* If \(h\le h_0 n\), freeze only the matched leaves whose \(A\)-mate is mixed. This freezes at most \(h\) switches, removes every opposite isolate–leaf blocker, retains every isolate and leaves \(M=m-x\ge m-h\) active. The edge bound is \(e\le3|A|+2M-2i\le1.46n+2M\).
* If \(h>h_0 n\), form two families, one with only \(I\) active and another with only \(L\cup D\) active. Neither has opposite isolate–leaf blockers. Choose the **same** triple at every row in both families, with at least one vertex of each class at every mixed row (a third distinct neighbor exists in a maximum cut). Summed triangle blockers of the two induced graphs cost at most \(3|A|-2h\): a mixed triple contributes at most one pair lying in either of the two active classes. The internal witnesses cost at most \(l+2d=2m-l-2i\). Thus \(e_1+e_2\le1.356n-2h+2m\).

For \(q=k/N\), \(F_k\) the number of ordinary failed seeds, and \(f(u)=\log(u+2)/(u+1)=\int_0^1(1+(u+1)t)^{-1}\,dt\), the logarithmic shadow bound is
\[
 \log(F_k/\binom Nk)\ge M q f(2e q/M).
\]
Indeed for each size-\(k\) block domain, switches given by the independent sets of its induced blocker graph yield distinct failed seeds, and the means of induced active vertices and edges are \(Mq\) and at most \(eq^2\). The [Sah–Sawhney–Stoner–Zhao bound](https://arxiv.org/html/1805.04021#S1) and Jensen for the convex perspective of \(f\) prove the displayed inequality, as in 4189. Here in the two-family case the larger of the two logarithmic lower bounds is at least their average, hence at least \((m/2)q f(2(e_1+e_2)q/m)\) by the same perspective (no disjointness of the two families required). Both estimates increase in \(q\) at fixed \(e/M\) by the integral formula. The first increases in \(M\) when \(e\le1.46n+2M\); the second increases in \(m\) when \(e_1+e_2\le(1.356-2h_0)n+2m\). In each case the density substitution increases the prefactor and lowers the argument of \(f\).

## Exact comparison with the one-endpoint-suppressed path

For \(k>n/2\) the target failed count is zero. Otherwise the stronger rooted target is \(\binom{n-k}{k}\). Let \(r=k/n\) and
\[
 \Phi(r)=\int_0^r \log\frac{1-r-u}{1/2-u}\,du .
\]
Because \(N\ge n/2\), the logarithm of target divided by \(\binom Nk\), divided by \(n\), is at most the left Riemann sum of this increasing integrand. Its integral is decreasing in \(r\in[.48,1/2]\), by the derivative \(\log[2(1-2r)/(1-r)]<0\) (extend at \(1/2\) by continuity). For \(.48\le r<.481\) let \(g_r\) denote the integrand. It is convex, so midpoint Jensen on each cell and monotone slopes give the better bound
\[
 n^{-1}\log\!\left(\binom{n-k}{k}/\binom Nk\right)
 \le \Phi(.48)-[g_r((k-1)/n)-g_r(0)]/(2n).
\]
For indices at least one the midpoint improvement over a left endpoint is at least half the preceding full-cell increment, which telescopes; on the first interval it is nonnegative. For \(25\le n\le99\), \((k-1)/n\ge.44\) so the improvement is at least \(\log(1975/1560)/198\); for \(100\le n\le959\) use \((k-1)/n\ge.47\) and \(\log(1225/780)/1918\). In both, use \(r<.481\) and \(g_r(0)\le\log(26/25)\).

The following guards use \(M/n=.468-h_0\) or \(m/n=.468\) in the two switch-family formulas. Each \(B,\alpha\) entry means a lower bound \(\alpha\log B\) for the logarithmic shadow divided by \(n\). In each row both bounds exceed \(\log C\).
 
| Range | \(q_0\) | \(h_0\) | unified: \(B,\alpha\) | separated: \(B,\alpha\) | \(C\) |
|---|---:|---:|---|---|---:|
| \(25\le n\le99,\ .48\le r<.481\) | .923 | .161 | 14.47,.021030 | 9.77,.024620 | 1.05760 |
| \(100\le n\le959,\ .48\le r<.481\) | .950 | .161 | 14.835,.021078 | 9.990,.024700 | 1.05848 |
| \(n\ge960,\ .48\le r<.481\) | .959 | .1608 | 14.951,.021116 | 10.075,.024727 | 1.05875 |
| \(n\ge27,\ r\ge .481\) | .925 | .160 | 14.46,.021100 | 9.79,.024600 | 1.05700 |

The quotient \(q=k/N\) exceeds the tabulated lower bound from \(q\ge2rn/(n+1)\). Exact checks: \(\exp(50\Phi(.48))=13^{26}2^{24}/25^{25}<1.05871^{50}\), \(\exp(\Phi(.481))<1.057\), and subtracting either finite-size improvement above from \(\log1.05871\) makes the result smaller than the indicated \(\log C\). The companion checker uses exact integer powers and bounded rational logarithm series. When \(.48\le r<.481\) and \(n<25\), or when \(r\ge.481\) and \(n<27\), the only possible integer ranks are even midpoints; the smaller shore of a maximum cut is a fort of size at most \(n/2\), providing a failed midpoint seed and the target one. No graph census needed. All ordinary failures also fail after one actor is suppressed.

**Prior scope.** [Boyer et al.](https://arxiv.org/abs/1801.08910) pose the conjecture and [German](https://arxiv.org/abs/2605.10836) supplies the split-decomposition reduction. The two complementary uses of mixed rows are the additional ingredient: as rows at which all opposite switches can be eliminated with few frozen mates, or as witnesses which cannot spend full blocker budget in both separated shadows. Neither 4193's old all-rank thresholds nor exact shore closure is being claimed new. The exact replay checked 9,474 finite rank gates, four rational parameter profiles and twelve log guards. Internal independent audit reconstructed both witness-budget cases and the finite-size correction. No full minimum-degree-five theorem or external priority claim.
