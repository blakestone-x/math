# Activating leaf switches neutralizes dense max-cut hazards

Let (G) be a finite simple graph on (n) vertices of minimum degree at least five. Fix a maximum cut (A,B), (|B|le |A|), and a maximum crossing matching with (m) blocks, with the notation of batch 4193: (X) denotes matched (B)-endpoints, (a(b)) the mate, and (I,L,D) the zero-, one-, and at-least-two-internal-neighbor types. Write (d_L(i)=|{c\in L: i\sim a(c)}|). Set (s=\lceil\sqrt n\rceil). For (n\ge 6400), the ordinary and arbitrary one-actor-suppressed path comparisons hold at every rank provided at most (n/20) matched isolates satisfy
$$
  0<d_L(i)<36s.
$$
In particular no upper bound on the number of isolate/leaf collision edges is needed. For fixed positive η, a collision graph whose nonzero isolate degrees are at least ηn, apart from at most (n/20) isolates, satisfies the criterion for sufficiently large (n). This result does not handle the intermediate-density collision regime in general.

## Activation lemma

As before, if (m\le .468n), the minimum crossing cover is a small fort and 4193 applies, so assume (m>.468n). For each (a\in A) fix a triple of crossing (B)-neighbors. This exists since each vertex of the maximum cut has at least three crossing neighbors. Let (Q) be any set of matched isolates that will be frozen off. Take any (R\subseteq L) that is independent in (G[B]), hits each fixed triple in at most one point, and gives each positive-degree isolate outside (Q) at least two distinct neighbors among the mates (a(R)). Denote by (H) the number of triples hit by (R), counted with multiplicity over (A).

Permanently switch the blocks of (R), so their (B)-vertices are blue and their mates are white. Fix the following matched switches outside (R) to be off:
1. All of (Q).
2. All vertices in the other two positions of any triple hit by (R), when matched.
3. Every neighbor in (G[B]) of a vertex of (R), when matched.
4. Every (D)-vertex with fewer than two (B)-neighbors outside (R), and every (L\setminus R) vertex with its unique (B)-neighbor in (R).

Items 3 and 4 together fix at most (|R|) blocks: item 4 is a subset of item 3, since every vertex of (R) has exactly one (B)-neighbor. Thus at least (m'=m-|Q|-2|R|-2H) live blocks remain (slightly conservatively).

On the live blocks use just rules 1 and 2 of batch 4193. For a triple untouched by (R), join pairs of live vertices in the triple. For every live leaf designate its unique (non-R) witness; for every live (D)-vertex designate any two internal witnesses outside (R), joining the corresponding live blocks if applicable. There are at most (3|A|+2m') edges, here and below with (m') equal to the actual number of live blocks.

For an independent set (S) of live switches, form the original transversal across all (m) blocks, using switched (B)-vertices of (S\cup R), and (A)-endpoints elsewhere. Extend to (N=\lceil n/2\rceil) blocks using unmatched (A)-vertices. The full transversal sits inside the proper blue set obtained by restoring all (A)-vertices except the mates of (R\cup(S\cap L)), with blue (B)-vertices exactly (S\cup R). Each blue (A)-vertex has two white triple vertices (by freezing for hit triples, and by independence otherwise). Each planted leaf in (R) has a white mate and its distinct white internal witness by item 3 and the independence of (R); every live switched leaf has its mate and the internal witness white; each live switched (D)-vertex has both internal witnesses white. Each live switched isolate either has no neighbor among any leaf mate, so sees zero white neighbors, or has at least two among the permanently white (a(R)). No other blue (B)-vertices exist. Properness follows since A is nonempty and the construction leaves white vertices in every fixed triple. Thus all seeds in the usual switch shadow fail ordinarily. The planted blocks contribute singleton choices (of their (B)-endpoint) exactly as frozen off blocks contribute singleton choices of their (A)-endpoint; the original blocks remain disjoint so there is no collision between domains. Apply 4193 Section 3 with (m'\ge .40n) and coefficient (c=2), including its odd-order bounds.

## Probabilistic activation

Choose each leaf independently with probability (p=(4s)^{-1}). A bad internal pair in (R) or a triple hit at least twice has total union-bound probability at most
$$
 (|L|/2+3|A|)p^2<(1/4+1.596)/16<.116,
$$
because (|L|\le n/2), (|A|<.532n), and (s^2\ge n). For a fixed high-degree isolate, the number of selected neighboring leaf mates is binomial with mean μ = p d_L(i) ≥ 9. Its probability of at most one is at most \((1+2\mu)e^{-\mu}\), since \(p\le1/2\). This decreases for \(\mu\ge1/2\), and \(19e^{-9}<19/7500\) by \(e>27/10\) and \((27/10)^9>7500\). Let U count the high-degree isolates that miss activation, and put these in Q along with the original at most n/20 intermediate-degree isolates. Thus E U ≤ (19/15000)n. By linearity,
\[
 E(2|R|+2H+U) \le (2|L|+6|A|)p+(19/15000)n < (4.192/(4s)+19/15000)n.
\]
For s≥80 this is at most \((.0131+19/15000)n\). Markov bounds the probability of cost greater than .018n by less than .799. Adding the earlier bad-pair/triple probability (<.116) leaves a favorable outcome. The number of live switches is then greater than .468n−.05n−.018n=.40n, as required.

## Prior art

[Boyer et al., arXiv:1801.08910](https://arxiv.org/abs/1801.08910) pose the path-extremal problem. [German, arXiv:2605.10836v2](https://arxiv.org/abs/2605.10836) uses split decomposition and does not subsume this cut criterion. Batch 4152 closes minimum degree six; 4189 closes 5-regular, 4191 covers near-regular, and 4193 originally forbids every switch collision between (I) and (L). The new step is permitting arbitrarily many such collisions by planting two permanently white mates at each high-conflict isolate, rather than handling such pairs by deletion or counting their edges in a blocker. This is not the general degree-five case. No external priority claim or peer review.


## Infinite separating family
Take an even integer h≥4, set n=10h, and split each side into 2h high and 3h low vertices. On each high side, pair h of its vertices by a matching (these are internal leaves), leaving h high isolates. Each internal pair is disjoint from all others. Include all cross edges between the high groups. Pair the two low groups by a perfect crossing matching. Each low vertex additionally joins the same four high isolates of the opposite side. All low vertices have degree exactly five and all high vertices have degree at least 7. The intended cut is unique up to interchange: after orienting an alternative cut so that at most 2h high vertices moved, if i,j high vertices moved from respective shores then the lost high-high crossing edges number 2h(i+j)−2ij≥h(i+j); the new internal-high crossing edges are at most i+j, since the internal graph is a matching. No other type can gain as all other edges crossed originally. If all high vertices stayed, a moved low vertex loses its four high incidences, while no edge can gain. Thus any move strictly worsens the cut.

Use the crossing perfect matching consisting of low mates and a high perfect matching matching corresponding high isolates and corresponding high leaves. The low isolates have degree zero into leaf mates, and each high isolate sees all h leaf mates. Hence the new theorem applies for sufficiently large h. Every maximum crossing matching is perfect, and each shore has h=.1n internal leaves and .4n isolates, including .1n hazardous high isolates, so 4193's three sufficient tests all fail for all choices. The degree-count test 4174 fails as n5=.6n, n7=.4n; 4189, 4191 and 4152 likewise do not apply. This does not assert that no other existing method covers the family.


## Constant activation threshold for bounded triple load

Fix a designation of the A triples as in the activation lemma. For each leaf block c let h(c) be the number of designated triples containing c (multiplicity by A), and let w(c)=2+2h(c). For an integer W≥2, call c cheap if w(c)≤W. The all-rank conclusion also holds if all but at most .05n matched isolates either have no leaf-mate neighbor at all or have at least 576 W³ distinct cheap leaf-mate neighbors. No minimum order assumption is needed.

Form a conflict graph on cheap leaves, joining two if they share a designated A triple or are internally adjacent in B. Its maximum degree is at most W−1 (each designated triple contributes at most two, and the internal adjacency at most one). Independently mark each cheap leaf with probability p=1/(32W), then let R be the marked leaves with no marked neighbor in this graph. R automatically satisfies both conflict guards. For any high-coverage isolate, greedily choose a distance-at-least-three set in its cheap leaf-mate neighborhood, of size at least k/W² when it has k cheap neighbors: each chosen vertex removes at most 1+(W−1)+(W−1)(W−2)≤W². Membership of those leaves in R depends on disjoint closed neighborhoods, so these survival indicators are independent and each survival probability is at least p(1−p)^(W−1)≥p/2 by the union bound. Their count stochastically dominates a binomial with the same number of trials and probability p/2, whose mean is at least k/(64 W³)≥9. Thus the expected number U of missed high-coverage isolates is at most (19/15000)n, by the same tail estimate. Freeze them off together with the original exceptions.

The activation cost 2|R|+2H equals the sum of w(c) over c∈R, because R hits each fixed triple at most once. Its expected value is at most Wp|L|≤n/64. Since \(1/64+19/15000<.018\), some outcome satisfies the total budget, yielding the activation lemma. This extends to bounded-load collision graphs with an absolute (not growing in n) lower degree threshold at each nonzero isolate except the allowed exceptions; it does not cover tiny nonzero degrees or arbitrarily heavily loaded candidate leaves in general.


## Linear threshold under mean conflict load

Fix the A triples and form the conflict graph K on all matched leaves, with adjacency if two share a designated triple or are joined within B. Let W≥2 be real. The comparison also holds if all but .05n matched isolates either have no leaf-mate neighbors, or have d≥8000W leaf-mate neighbors whose mean degree in K is at most W. The degree bound is on the mean over each relevant neighbor set, not on any individual leaf. There is no lower-order restriction.

Mark each leaf independently with probability p=1/(200W), and keep in R exactly those marked leaves with no marked K-neighbor. Both conflict guards are automatic. At each qualifying isolate, let M be its initial mark count with mean μ=pd≥40, and let Z count its marks discarded due to conflict. By a union bound per leaf, E Z ≤ p² times the sum of K-degrees of its d neighboring leaves, hence E Z≤μ/200. Moreover E(2^(−M))=(1−p/2)^d≤e^(−μ/2), so P(M<μ/2)≤e^(−(1−ln 2)μ/2)≤e^(−.15μ)<1/380. Here ln 2<.7 follows from e^.7>2 by the first five terms of the exponential series; and e^6>380 follows from e>27/10. If M≥μ/2 and fewer than two marks survive, then Z≥μ/2−1≥19μ/40. Markov bounds this probability by 1/95. Thus each qualifying isolate misses activation with probability at most 1/380+1/95.

As before, freeze such missed isolates. The expected freeze cost beyond the original .05n exceptions is at most
\[
  p(2|L|+6|A|)+(n/2)(1/380+1/95)
   < n\left(4.192/400+1/152\right)<.018n .
\]
Indeed the total leaf load sums to at most 2|L|+6|A| and W≥2. The activation lemma gives the result. This can replace the separate bounded-maximum argument if only the linear load regime is desired; the bounded-maximum argument has a smaller degree threshold for small W.

## Reproduction and audit

Run `node check.cjs` for 20,877 valid planted templates, 123,910 live switch sets, and exact numerical guards. A separate referee reconstructed the activation mechanism and ordinary/rooted entropy transfer, independently checked 22,777 switch transversals including 1,248 with a live activated isolate, and audited the separating family. The sharpened miss budgets and mean-load extension were subsequently checked by a second reconstruction and exact arithmetic. No external peer review.
