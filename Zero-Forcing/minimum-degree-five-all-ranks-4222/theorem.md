# The Boyer comparison at every rank for minimum degree at least five

**Theorem.** Let \(G\) be a finite simple \(n\)-vertex graph with minimum degree at least five. For every \(k\), \(G\) has no more zero-forcing \(k\)-sets than the \(n\)-vertex path. The same holds if any one actor in \(G\) is suppressed (it can be colored but cannot force), against the path with one endpoint suppressed. This settles the full minimum-degree-at-least-five case of the coefficient comparison of [Boyer et al.](https://arxiv.org/abs/1801.08910), not the unrestricted conjecture.

The [universal low band](../uniform-degree-five-468-band-4155/theorem.md) covers \(k\le .468n\). For \(k>n/2\) the suppressed path's failure target is zero. For the remaining ranks it suffices to find \(\binom{n-k}{k}\) ordinary failed sets, which also fail after suppression. On the endpoint-suppressed path, any seed containing the other endpoint or an adjacent pair forces; all other seeds stall. Thus its failed count is \(\binom{n-k}{k}\). Endpoints of the range where needed can also be handled by a whole stalled shore as below. The [earlier upper band](../universal-high-rank-degree-five-4217/theorem.md) alone left the middle gap; the argument here covers the entire upper range above .468.

## Retain both sides of the nonleaf switch

Choose a maximum cut \(A,B\) with \(|B|\le|A|\), and a maximum crossing matching. Write \(N=\lceil n/2\rceil\). Choose as base representatives the matched \(A\)-ends and enough unmatched vertices of \(A\) to make \(N\), as in [4193](../crossing-cover-reduction-4193/theorem.md). Classify matched \(B\)-vertices into internal isolates \(I\), internal leaves \(L\), and internal degree-at-least-two \(D'\), and use \(S=I\cup D'\) for the nonleaf class. Within any designated active subset of pairs, use the 4193 blockers:
* at each \(A\)-row choose three distinct crossing neighbors (a maximum cut and minimum degree five guarantee three);
* join all active vertices in each such triple pairwise; each active internal leaf also joins to its sole internal neighbor if active, and each active \(D'\) vertex to two distinct internal witnesses if active;
* disallow an active isolate together with a switched leaf whose \(A\)-mate is adjacent to that isolate, unless this situation has already been removed by the chosen active family.

A switch set independent in the blocker graph produces a stalled blue set containing the base \(A\)-representatives, except mates of switched leaves, together with the chosen \(B\)-ends. In fact take *all* of \(A\) except those leaf mates. Each blue \(A\)-actor still sees at least two whites in its designated triple. Each switched leaf has its white mate and an internal white witness. A switched \(D'\) actor has two internal white witnesses. A switched isolate sees no white neighbor by the last blocker. The blue set is proper: if any \(A\)-vertex remains blue, its triple leaves whites; the leaf mate exclusions themselves give whites if none remains. Any subset of this stalled set fails because the white complement is a fort. In particular the \(A\)-mate of a switched nonleaf can still be included in a counted seed, even together with the \(B\)-end.

Write \(b,j\) for the numbers of selected nonleaf and leaf switches. For a fixed switch set, choosing all of its \(B\)-ends and any \(k-b-j\) of the \(N-j\) available base \(A\)-ends gives
\[
 \binom{N-j}{k-b-j}
\]
failed seeds. There is no multiplicity across switch sets: membership in \(B\) recovers the switch set exactly. If any independent switch set has \(N+b\ge n-k\), its one stalled set already suffices. Otherwise every such set has \(b\le n-k-N-1\). For \(k>.468n\), inserting the \(b\) nonleaf choices changes \(\binom Nk\) by a product of ratios
\[
 \frac{k-i+1}{N-k+i}\ge \frac{.436}{.064}=6.8125=:X,\qquad 1\le i\le b.
\]
Indeed the numerator is at least \(2k+N-n+2\) and the denominator at most \(n-2k-1\); use \(N\ge n/2\). If there are \(a n\) active leaf switches available, subsequently removing the \(j\le an\) mates changes the count by factors
\[
 \frac{k-b-i+1}{N-i+1}
 =1-\frac{N-k+b}{N-i+1}\ \ge\ 1-\frac{.064}{.5-a}=:Y,\qquad 1\le i\le j.
\]
The relevant numerator counts are nonnegative because \(a\le .4\) in the nontrivial case below. Together these give \(F_k/\binom Nk\ge Z_J(X,Y)\), where \(F_k\) is the number of ordinary failures and \(Z_J\) is the independent-set polynomial of the active blocker graph with fugacities \(X,Y\) on the two types. In a leaf-only family we may also use the ordinary domain shadow, as detailed below.

## Weighted independent-set bound

Put \(f(z)=\log(1+z)/z\), with its continuous value \(f(0)=1\). For any finite graph with vertex fugacities \(\lambda_v\ge0\), the [Sah–Sawhney–Stoner–Zhao univariate bound, Theorem 1.7](https://arxiv.org/html/1805.04021#S1) implies
\[
 \log Z_J(\boldsymbol\lambda)\ge
 \sum_v \lambda_v f\!\left(\sum_{u\in N[v]}\lambda_u\right).
\]
To see this, for a common fugacity \(\epsilon>0\) replace each vertex \(v\) by a clique of \(r_v\) true twins and replace every original edge by all edges between its cliques. The new independence polynomial equals \(Z_J((\epsilon r_v)_v)\) at \(\epsilon\); the closed degree for each twin is \(\sum_{u\in N[v]}r_u\). Let \(\epsilon\to0\) and \(\epsilon r_v\to\lambda_v\). This is the closed-neighborhood-weight form, not the different multivariate expression of [Lee–Seo](https://arxiv.org/abs/2602.02450). The representation \(f(z)=\int_0^1(1+t z)^{-1}dt\) shows it is decreasing and convex. In an active graph with two types of normalized counts \(s,a\) and normalized undirected edge counts \(e_{SS},e_{SL},e_{LL}\), Jensen gives
\[
 \frac{\log Z_J}{n}\ge
 sX f\!\left(X+\frac{2e_{SS}X+e_{SL}Y}{s}\right)
 +aY f\!\left(Y+\frac{e_{SL}X+2e_{LL}Y}{a}\right).
\]
Use just the first term if \(a=0\). The \(S\)-only version deletes all leaf actives and uses \(sX f(X+2e_{SS}X/s)\).

For a leaf-only family with normalized count \(l\) and at most \(e_L n\) edges, use the earlier domain argument: a uniformly chosen \(k\)-subset of the \(N\) blocks has mean \(lnq\) active vertices and at most \(e_L n q^2\) active edges where \(q=k/N\). Independent sets of switches within each domain produce distinct failed transversals, and domains do not collide. The unweighted SSSZ bound, then Jensen on the logarithmic average and the convex perspective of \(f\), give
\[
 n^{-1}\log(F_k/\binom Nk)\ge lq f(1+2e_Lq/l).
\]
This expression increases with \(q\), since \(q f(1+Dq)\) does. We use \(q\ge .91\) for all nontrivial cases: for even \(n\), \(q>.936\); for odd \(n\ge47\), \(q>.936n/(n+1)>.91\). For odd \(n\le45\) the only integer \(k>.468n\) up to \(n/2\) is \(\lfloor n/2\rfloor\), where the whole \(A\) is stalled and its \(k\)-subsets already give \(\binom{n-k}{k}\). For even \(n\le30\), the only rank in that range is \(n/2\), also immediate. Thus assume \(n\ge32\).

## Structural bounds shared by the three certificates

Assume none of the all-rank criteria of [4193](../crossing-cover-reduction-4193/theorem.md) and [4201](../shore-fort-deletions-4201/theorem.md) applies. The matching size exceeds \(.468n\), \(|A|<.532n\), and there are more than \(.068n\) matched isolates. There are more than \(.136n\) internal leaves in \(B\), so with fewer than \(.032n\) unmatched \(B\)-vertices the matched leaf count satisfies \(.104<l<.4\) after normalization; the upper bound follows since the old no-isolate family has fewer than \(.4n\) pairs. Here and below lower-case densities are divided by \(n\).

Keep the original matched leaf count \(ln\), and freeze nonleaf switches until their count is \(\lceil .468n\rceil-ln\), retaining at least \(\lceil .068n\rceil\) isolates. The resulting actual nonleaf density is at least \(s=.468-l\), and its active \(D'\)-density is at most \(d=.432-l\) (integer rounding contributes at most \(1/32\)). Classify \(A\)-rows by neighbors in the *original* matched nonleaf and leaf groups, before freezing. Let \(h\) be the mixed-row density and \(p\) the pure nonleaf-row density (at least one original nonleaf and no original leaf). Pure leaf rows have density at most \(v=.532-h-p\), where we may harmlessly pad this number by rows touching neither and the slack from \(|A|\le.532n\). Distinct original matching mates give
\[
 p\ge s-h,\qquad v\ge l-h .
\]
At a mixed row choose one triple with both original types, and let \(t\in[0,h]\) count mixed triples with two original nonleaf members. When a triple has one of each and a vertex of neither type, give it to the other bucket; it contributes no same-type pairs. The edge upper bounds below only get weaker when originally chosen vertices are frozen.

For the unified certificate freeze all leaf switches whose mate row is mixed, and further freeze down to exactly \(an=\max(0,l-h)n\) active leaves. This removes every isolate–omitted-mate conflict: a leaf's mate sees that original leaf, so if it sees a matched isolate it belongs to a mixed row. Use the common triples in this family and in its nonleaf-only restriction. Normalized blocker bounds are
\[
 \begin{aligned}
 e_{SS}&\le 3p+t+2d,\\
 e_{SL}&\le 2h+a,\\
 e_{LL}&\le 3v+h-t+a/2 .
 \end{aligned}
\]
Only mixed rows contribute to \(e_{SL}\), at most two each. Any internal leaf–nonleaf witness edge is already the active leaf's sole internal edge, regardless of whether the \(D'\) endpoint independently designated it, so costs at most \(a\) total. Internal leaf–leaf edges form a matching. Internal \(S\) witnesses cost at most \(2d\). For the separate leaf-only family retain all \(l n\) original matched leaves and use either these same triples or ones preferentially choosing one original nonleaf when possible. The latter have at most one leaf pair for at least \(s n\) rows (use distinct mates of retained nonleaves) and at most three elsewhere. Thus
\[
 e_L\le\min(3v+h-t+l/2,\ 1.596-2s+l/2).
\]

## Exact four-parameter comparison

On the compact domain
\[
 .104\le l\le .4,\quad 0\le h,p,t\le .532,\quad
 t\le h,\quad p\ge .468-l-h,\quad .532-h-p\ge\max(0,l-h),
\]
at least one of the following three quantities exceeds \(0.076610\):
1. the leaf-only shadow with \(q=.91\);
2. the weighted nonleaf-only shadow;
3. the unified weighted shadow.

In making these tests use \(s=.468-l\) as the lower nonleaf count and \(d=.432-l\) as the upper witness density. This is conservative in each expression: at fixed upper edge counts, reducing \(s\) reduces its prefactor and increases the argument of the decreasing \(f\); the \(L\)-term and its edge bounds need no increase in \(s\). The exact certificate `check.cjs` bisects the four-parameter box into 9,493 visited boxes (4,746 splits), rejecting 345 leaves on necessary constraints, and closing the others by leaf-only (2,157), nonleaf-only (1,208), or unified (1,037) lower bounds. It uses only BigInt and outward fixed-point bounds, taking extrema boxwise for every edge expression and each fugacity. Logarithms are bounded below by the positive odd-power series for \(2\operatorname{arctanh}z\) on a mantissa in \([1,2]\), with powers of two separated and truncation/floors only downward. No graph enumeration or floating-point decision is used. The included source specifies the domain, edge maxima, monotone use of \(f\), and every rounding direction.

Finally with \(r=k/n\) the path benchmark satisfies
\[
 n^{-1}\log\frac{\binom{n-k}{k}}{\binom Nk}
 \le\Phi(r):=\int_0^r \log\frac{1-r-u}{1/2-u}\,du .
\]
This follows by comparing \(N\) to \(n/2\) and bounding the left Riemann sum by the integral of the increasing integrand. The value decreases on the relevant range (and is continuous at the midpoint). The exact power guard inherited from 4193 gives \(\exp\Phi(.468)<53981/50000\); the checker also verifies \(\log(53981/50000)<0.076610\) via a positive Taylor lower bound for the exponential. Thus the stronger failure benchmark holds at every required rank.

**Verification and limits.** Independently reconstructed the restored-mate counting, edge-budget cases and all finite-rank reductions. Two fixed-point implementations checked the profile comparison with the same final subdivision counts; the companion exact replay is one of them. [German](https://arxiv.org/abs/2605.10836) gives a distinct split-decomposition reduction. The new ingredient here is counting the optional retained mates and combining the resulting unequal fugacities with the independently bounded leaf-only shadow. We do not claim the theorem when degree five holds only for the eligible actors and the suppressed vertex can have smaller degree, nor do we claim the full conjecture or external peer review.
