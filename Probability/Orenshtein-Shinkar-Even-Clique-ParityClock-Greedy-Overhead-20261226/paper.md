# Even-order clique greedy walk: exact odd-degree clock and logarithmic overhead obstruction

26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen source SHA256: c94202399fbe92da57593d889d5da4d4a25a1129b4b2f26ba6debac82c712c91. Priority provisional; no outside peer review or complete formal verification claimed. We establish the even-order complement of the previously studied odd-order clique, and disprove the parity-unrestricted reading of Orenshtein–Shinkar Conjecture 4.2 / §4.3 Question 1. The odd-order \(O(n)\) conjecture explicitly stated in their Remark 2.3 remains a separate correct assertion, solved in the companion proof. We do not claim that the authors intended the false even-order interpretation: their motivation in §4.1 is even vertex degree, but the literal displayed Conjecture 4.2 and Question 1 do not explicitly restrict \(n\).

## 1. Primary source and prior

Tal Orenshtein, Igor Shinkar, *Greedy random walk*, Combinatorics, Probability and Computing 23 (2014), 269–289, DOI 10.1017/S0963548313000552, arXiv:1101.5711v4, direct primary https://arxiv.org/pdf/1101.5711. Definition §1: greedy rule chooses a previously untraversed incident edge whenever one exists, and otherwise a uniformly random neighbor. Rule \(R_{\rm RAND}\) chooses uniformly among available untraversed edges. Theorem 2.2 gives the \(O(n\log n)\) overhead on all complete graphs; Remark 2.3 p7 explicitly conjectures \(O(n)\) under \(R_{\rm RAND}\) for odd order \(n\), i.e. even vertex degree. §4.1 Conjecture 4.2 p17 displays expected edge cover time \(|E|+\Theta(n)\), without parity restriction in the statement, and §4.3 Question 1 repeats the same question for complete graphs under \(R_{\rm RAND}\). The preceding discussion starts with the even-degree observation that a greedy phase returns to its phase start, so one may read their intent as odd order only. We resolve the even-order case that the literal wording otherwise encompasses.

Separate research manuscripts on odd order concern the exact odd-order law only and are not counted as additional discoveries here. The present parity-clock argument is distinct. Direct targeted current search for even-order clique, odd-degree, logarithmic overhead and source conjecture found the original work and related regular/random-graph literature but no matching proof. Public repository commit search for Orenshtein returned zero; internal exact odd manuscript checked and excludes this case. Priority remains provisional. The standard geometric/coupon-collector law is classical and credited as such; the new structural point is that the odd unused-degree count of the actual walk is an exact such clock.

## 2. Result

For even \(n\ge4\), let \(H_n=C_E(K_n)-\binom n2\), the number of repeat-edge steps before edge cover. For the actual \(R_{\rm RAND}\) walk, and even for every greedy-edge selection rule followed by the source's uniform random repeat-edge steps,
\[
\frac{n-1}{2}\sum_{j=1}^{n/2-1}\frac1j
\le\mathbb E H_n\le(n-1)\sum_{i=1}^{n-1}\frac1i.
\tag{1}
\]
Hence
\[
\mathbb E C_E(K_n)=\binom n2+\Theta(n\log n)
\quad(n\ {\rm even}),
\tag{2}
\]
uniformly in the starting vertex and every such rule. This is an order-sharp distinction from the \(n\) odd theorem. In particular the unqualified \(\Theta(n)\) overhead conjecture fails along even \(n\).

There is a stronger exact decomposition. Write \(m=n/2-1\) and let \(G_j\), \(1\le j\le m\), be independent geometric random variables supported on \(1,2,\ldots\) with success probabilities \(2j/(n-1)\). Then the accumulated repeat-edge count up to the first time (at a phase end) at which no odd residual degrees remain has law
\[
S_n\ \stackrel{d}{=}\ \sum_{j=1}^{m}G_j,
\qquad H_n\ge S_n\ \text{on the same walk}.
\tag{3}
\]
This is only a lower clock for the full overhead; even residual components can require further phases after all residual degrees become even. We do not claim equality of the overhead with this clock or an exact leading coefficient for the full even-order overhead. The clock itself satisfies
\[
\frac{2S_n}{n-1}-\log m\Longrightarrow \text{standard Gumbel}.
\tag{4}
\]
In particular \(H_n/(n\log n)\) is asymptotically bounded below by \(1/2\) in probability in the sense that for every \(\eta>0\), \(\Pr(H_n/(n\log n)\ge1/2-\eta)\to1\).

## 3. Parity invariant at the end of each greedy phase

At any time let the residual graph have the original vertex set and precisely the edges not yet used. Its unused degree is the degree in this residual graph. Let \(O\) denote the number of odd residual degrees at a phase boundary. A greedy phase is a maximal contiguous trail of newly used edges, ending at a vertex whose unused degree has become zero. A simple or repeat-edge phase consists of the repeated-edge steps until an active vertex (positive residual degree) is reached, which triggers the next greedy phase. The edge cover process stops with the final greedy phase. Since the graph is finite, each greedy trail has finite length, and while any edge remains a repeat-edge phase eventually hits an active vertex almost surely (on a clique the waiting time is geometric with a positive success parameter).

A trail removed from the residual graph changes degree parities only at its two endpoints if they differ; if the trail closes, every degree parity is unchanged. This is true even if a vertex is visited many times along the trail, because each interior incidence contributes one arrival and one departure; no edge is repeated within a greedy phase.

When a greedy phase starts at a vertex of odd residual degree, it cannot close: a closed maximal trail would end at the same vertex with degree zero, while a closed trail preserves its original odd parity. Thus it ends at a distinct vertex, whose residual degree becomes zero. Its parity must therefore have been odd before the phase (distinct endpoint flips parity). The two initially odd vertices become even, and every other vertex keeps its parity. Hence \(O\) decreases exactly by 2.

If a greedy phase starts at a vertex of positive even residual degree, there are two possibilities.
* It closes at that same vertex, preserving every degree parity, so \(O\) is unchanged.
* It ends at a distinct vertex, which becomes exhausted. This endpoint was initially odd. The initially even starting vertex becomes odd; the initially odd terminal vertex becomes even. Thus \(O\) is unchanged.

Therefore odd-start greedy phases are EXACTLY the transitions that reduce \(O\), each by two. Even-start phases leave it unchanged. Repeat-edge steps never modify the residual graph. Initially \(K_n\) with \(n\) even has \(O=n\); the first greedy phase starts at an odd vertex automatically, without a preceding repeat step, so after it \(O=n-2\). At complete edge cover \(O=0\). Consequently each even positive value \(2j\) with \(j=m,m-1,\ldots,1\) occurs exactly once as the constant odd-count stage between successive odd-start phases. An odd-count stage can include arbitrarily many intervening even-start greedy phases.

## 4. Exact conditional geometric clock

Fix a stage with \(O=2j>0\), immediately after the preceding odd-start phase has ended. Its current vertex is exhausted, hence has residual degree zero and is not among the \(2j\) odd vertices. At any repeat-edge step before the next odd-start phase, the current vertex is likewise exhausted. Conditional on the entire actual history (including all previous greedy choices), its next vertex is uniform over the other \(n-1\) vertices, of which exactly \(2j\) presently have odd residual degree. The odd set itself may change in intervening even-start phases, but its cardinality \(2j\) is unchanged and the current repeat-step vertex is never in it. Thus at every attempted repeat-edge step the conditional probability of hitting an odd vertex is exactly
\[
p_j=2j/(n-1).
\]

Such a hit immediately triggers the next odd-start greedy phase, the only mechanism changing \(O\), and therefore ends the current stage for purposes of counting repeat steps. If the attempted repeat step hits an exhausted vertex, there is another repeat step next; if it hits an active even vertex, a finite even-start greedy phase intervenes, at whose end \(O\) is unchanged and the process is again at an exhausted vertex. Neither failure can cover all edges since positive odd count implies an edge remains. Consequently a next repeat-step attempt is guaranteed to occur after each failure.

The number of repeat steps \(G_j^{\rm act}\) in this stage, including the successful step, is geometric conditional on the entire history up to its start:
\[
\Pr(G_j^{\rm act}>k\mid \mathcal F_{\rm stage\ start})=(1-p_j)^k,\quad k=0,1,\ldots.
\]
To see this, apply the conditional failure probability successively at the stopping times of the repeat-step attempts, skipping the intervening finite greedy intervals. Thus the displayed conditional law holds regardless of the selection rule on untraversed edges; future greedy decisions can affect the identities of odd vertices but not the cardinality or the exact conditional hit probability. The source rule chooses uniformly at random at repeat steps conditional on the past, as used here.

Since the parameter depends only on the deterministic stage index \(j\), this conditional law is the same for every possible stage-entry history. Iterating conditional expectations over the actual stopping times at stage ends shows that the sequence of stage repeat counts \(G_m^{\rm act},G_{m-1}^{\rm act},\ldots,G_1^{\rm act}\) is mutually independent. More explicitly, any event in the earlier stage counts is measurable at the later stage entry and the conditional distribution of its next count is the same fixed geometric law. This proves the product law by induction. Their sum equals exactly the number of repeat steps up to the first phase-end stage with \(O=0\), because there are no repeat steps before the initial maximal greedy phase, and every subsequent repeat step before \(O=0\) lies in exactly one of these stages. The final odd-start phase itself has no repeat steps. Additional residual circuits may remain, so (3) follows.

Taking means in (3) yields the lower bound in (1). In particular a lower bound of order \(n\log n\) is forced by parity alone, including under adversarial or optimized choices of untraversed edges, provided repeat steps remain uniform.

## 5. Matching order upper bound (credited source)

For clarity we reproduce the standard argument from Orenshtein–Shinkar Theorem 2.2 in the clique convention without self-loops. At the end of each greedy phase before all edges are covered, at least one previously active vertex has become exhausted, namely the phase endpoint. It was active at the immediately preceding first-time traversal (or an endpoint touched by the phase), and exhausted vertices cannot become active again. The number \(a\) of active vertices before successive repeat-edge phases therefore decreases strictly. It starts at at most \(n-1\) just after the first phase. While the repeat walk is at exhausted vertices and the active set has size \(a>0\), each next step enters the active set with constant conditional probability \(a/(n-1)\), because the current vertex is outside the set. Thus the expected number of repeat steps in that phase, conditional on its entering history, is \((n-1)/a\). Summing over the strictly decreasing positive integers \(a\) gives the upper bound in (1):
\[
\mathbb EH_n\le(n-1)\sum_{a=1}^{n-1}1/a.
\]
This argument holds all n, parity irrelevant, and the source already proves it to order \(O(n\log n)\). We do not claim priority for the upper bound.

Combining this with the exact parity clock yields (2), since \(H_m\sim\log m\) for the ordinary harmonic sums. The lower bound does not provide a matching leading constant with this upper bound (their leading coefficients differ by a factor 2); exact O(1)-normalized fluctuations of the full even-order overhead are not asserted.

## 6. Classical coupon-clock limit for the lower random time

For a self-contained statement of the law of \(S_n\), consider \(m=n/2-1\) real coupons, each selected at each independent trial with probability \(2/(n-1)\), and a single null outcome of probability \(1/(n-1)\). These probabilities sum to one. The time to collect every real coupon has the same law as \(\sum_{j=1}^mG_j\), since with \(j\) coupons missing the next trial obtains a new coupon with probability \(2j/(n-1)\); successive geometric waiting times are independent by the stopping-time argument, or iid sampling. This is merely an independent representation of the clock already proved.

Let \(t_n(c)=\lfloor (n-1)(\log m+c)/2\rfloor\) for a fixed real \(c\). If \(W_n(c)\) is the number of missing real coupons at this trial count, then for any fixed integer \(k\ge1\),
\[
\mathbb E (W_n(c))_k
=(m)_k (1-2k/(n-1))^{t_n(c)}\longrightarrow e^{-kc}.
\]
Indeed the logarithm of the last factor is \(-k(\log m+c)+O_k(\log n/n)\), and \((m)_k/m^k\to1\). Thus \(W_n(c)\Rightarrow\mathrm{Poisson}(e^{-c})\), by the standard factorial-moment method. Since the random variables are nonnegative integer-valued, the probability of zero converges. Collection by time \(t_n(c)\) is exactly the zero-missing event, hence \(\Pr(2S_n/(n-1)-\log m\le c)\to e^{-e^{-c}}\). This proves (4). Tightness of the centered, normalized lower clock implies \(S_n/(n\log n)\to1/2\) in probability, and the asserted stochastic lower bound for \(H_n\) follows from (3).

## 7. Combined parity conclusion and scope

The earlier private odd-order result establishes \(\mathbb E H_n=c_*n+o(n)\) along odd n under \(R_{\rm RAND}\), with \(c_*>0\), by an even-degree circuit decomposition and full limit law. The present theorem does not rely on that result, and demonstrates that the unqualified all-order linear overhead statement cannot hold: odd- and even-order cliques exhibit distinct order of overhead. If the intended conjecture is interpreted as odd n only, this is its sharp even-order complement rather than a disproof of that restricted assertion.

This proof is an actual discrete-time parity invariant, not a simulation or limiting heuristic. The repeat-step transition is exactly the original complete-graph simple walk from exhausted vertices. No assumption that the simple skeleton is contiguous in the odd-degree graph is made: greedy intervals are explicitly skipped in the clock and may begin and end at different vertices. No claims about random regular graphs, arbitrary underlying graphs, exact leading constant of the full even-order overhead, or the full even-order distribution. Two independent mathematical audits passed. Priority remains provisional.
