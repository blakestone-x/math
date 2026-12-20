# The ordinary and rooted degree-five bands reach 46.8 percent

Let \(G\) have \(n\) vertices and minimum degree at least five. Its ordinary zero-forcing coefficients obey Boyer's path comparison at every integer rank \(k\le .468n\). For the endpoint-rooted path comparison, the same band holds if every eligible vertex has degree at least five, with no degree condition at the one suppressed root. More precisely, for \(.409n<k\le .468n\) there are at least \(\binom{n-k}{k}\) failed seeds under either convention. The arbitrary ordinary and rooted degree-five all-ranks statements are not asserted.

Use [4080's ordinary](../minimum-five-local-four-cycle-4080/uniform-low.md) and [rooted](../minimum-five-local-four-cycle-4080/rooted-low.md) comparisons through .409n. For larger ranks use the matching and parity methods of [the eligible-degree-six theorem](../eligible-minimum-degree-six-4154/theorem.md), with the following degree-five changes. Write \(d=n-2\nu(G)\) for the unmatched count in a maximum matching.

## The matching case and a general mixture estimate

Use independent blocks from a maximum matching. Set \(p=53/100\); for each matched pair take colors BW, WB, BB with probabilities \(1-p,1-p,2p-1\), and color each unmatched vertex blue independently with probability \(p\). Write \(S\) for the initial blue set and delete every eligible blue vertex with fewer than two initially white neighbors to obtain \(T\). The root, if present, is never deleted. Any fixed \(K\subseteq V(G)\) is contained in \(S\) with probability at most \(p^{|K|}\), since \(2p-1\le p^2\). Every subset of \(T\) stalls under the relevant rule because each surviving eligible vertex sees at least two white neighbors; \(T\) is proper at all nontrivial orders.

For four or five vertices chosen outside the conditioned block, the probability of all blue is at most \(p^j\) (\(j=4,5\)), and the probability of at most one white is at most \(p^{j-1}(j-(j-1)p)\). Indeed replace full correlated pairs bitwise by independent sampling, one pair at a time. If \(R\) counts whites elsewhere in the chosen set, the change in the at-most-one probability is \((1-p)^2[\Pr(R=1)-\Pr(R=0)]\ge0\). The one-white to zero-white odds add over rest blocks, and are at least \((j-2)(1-p)/p>1\), as a whole correlated pair has odds \(2(1-p)/(2p-1)\ge 2(1-p)/p\).

At a matched eligible vertex use four neighbors besides its mate. If the mate is white, a deletion requires all four chosen neighbors blue; if blue, deletion requires at most one chosen neighbor white. This gives survival at least \(m=p-(1-p)p^4-(2p-1)p^3(4-3p)=.4713871251\). At an unmatched eligible vertex choose any five neighbors; survival is at least \(u=p-p^5(5-4p)=.409559698016\). Root survival \(p\) is at least either value. Thus \(\mathbb E|T|\ge M=(n-d)m+du\) for any deficiency. For the failed count \(F_k\), the containment estimate and convexity of the real binomial coefficient (extended by zero below \(k-1\)) imply \(p^k F_k\ge\binom{M}{k}\).

If \(d\le .05n\), then \(M>.468n\). Put \(\mu=.468\). In the two rank-ratio ranges \([.409,.44]\) and \([.44,.468]\), conservatively bound \(1-k/n\) by \(b=.591\) and \(b=.56\), respectively. The product ratio \(\binom{\mu n}{k}/[p^k\binom{n-k}{k}]\) has log at least \(\sum_{i=0}^{k-1}\log((\mu-i/n)/(p(b-i/n)))\). The integrand in \(i/n\) is decreasing, so the left sum is bounded below by \(n\) times its integral from \(0\) to \(k/n\), with the integrable endpoint at \(\mu\). Each integral is concave as a function of its upper endpoint; the rational interval checker verifies all four end values exceed .03. This proves the matching case at every order.

## The parity-fort case

Assume \(d>.05n\). Tutte–Berge gives \(A\subseteq V(G)\) of size \(s\) for which \(G-A\) has \(q=s+d\) odd components. The binary map from component indicators to the \(s\) neighbor-count parities at \(A\) has kernel dimension at least \(d\). Every nonempty kernel word gives a fort consisting of the union of its indicated components, since exterior vertices in \(A\) see even counts and exterior vertices outside \(A\) see zero. After shortening the \(d-j\) largest odd components, for \(1\le j\le d\), the surviving code has dimension at least \(j\) and vertex support at most
\[
 B=n-s-\big\lceil(d-j)(n-s)/q\big\rceil.
\]
Indeed the removed components account for at least their proportional share of the actual odd-component mass \(L\), and \(L-\lceil (d-j)L/q\rceil\) is nondecreasing in \(L\le n-s\). Averaging the nonzero binary codewords bounds the fort size by \(\lfloor 2^jB/[2(2^j-1)]\rfloor\).

If \(n\ge200\), take \(j=3\) and write \(x=s/n\). The removed support fraction, including \(A\), is at least
\[
 x+\frac{.035(1-x)}{x+.05}
  =x+.05+\frac{.03675}{x+.05}-.085
  \ge 2\sqrt{.03675}-.085>.29.
\]
The first bound follows from \(d-3\ge .035n\) and monotonic increase of \((d-3)/(s+d)\) with \(d\) at fixed \(s\). The fort bound is consequently at most \((4/7)(.71n)<.409n\); its avoiders suffice for every \(k>.409n\).

For \(6\le n<200\), enumerate parameters \(s,q\) with \(0\le s<n,\ d=q-s>.05n,\ d\equiv n\pmod2\), and \((q-1)b_0+1\le n-s\), with \(b_0\) the least positive odd integer at least \(6-s\). At most one odd component can be an isolated-from-other-eligible-vertices singleton root; every other odd component has at least \(b_0\) vertices because a vertex in a component of order \(l\) has degree at most \(s+l-1\). This guard is also valid in the ordinary game. For each tuple try parity-fort bounds with \(1\le j\le\min(d,8)\). At each remaining integer rank \(.409n<k\le .468n\) not already reached by a fort, the checker verifies either the first legal actor union bound or the exact matching mixture inequality above. The union bound gives at most \(5n\binom{n-6}{k-5}\) successful seeds: a vertex of degree \(e\) can act initially for \(e\binom{n-e-1}{k-e}\) seeds, which decreases for \(e\ge5\) and \(k\le n/2\) by the ratio \((e+1)(k-e)/(e(n-e-1))\le1\) over positive terms. In the mixture test use the actual \(d\), verify \(M>k-1\), and multiply the rational factors in \(\binom{M}{k}/[p^k\binom{n-k}{k}]\) exactly. The checker verifies 271,069 possible separator tuples and 115 distinct exact residual product tests. This is a parameter check, not a graph census. Smaller permissible orders are immediate.

## Scope and provenance

The uniform low comparison at .409 is from [4080](../minimum-five-local-four-cycle-4080/rooted-low.md). The new band uses the matching alteration and parity-fort construction from the eligible-minimum-degree-six theorem; it does not solve the missing high band for arbitrary eligible-minimum-degree-five graphs. [Boyer et al.](https://arxiv.org/abs/1801.08910) give the conjecture; [Curtis et al.](https://arxiv.org/abs/2208.12899) and [German](https://arxiv.org/abs/2605.10836v2) give the primary random-set and structural comparisons. In targeted prior lookup, no overlapping fixed degree-five .468 band was found; prior repo all-ranks results for specific higher-girth or low-overlap classes remain separate.


[Cut-fort corollary](cut-fort.md). Run `node check.cjs` for exact finite and analytic guards. The arguments and numerical bounds were independently checked internally; no formal verification or external review is claimed.
