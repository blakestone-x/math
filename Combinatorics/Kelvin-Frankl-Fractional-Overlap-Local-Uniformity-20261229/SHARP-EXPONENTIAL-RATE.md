# Sharp exponential rate of average local-bit uniformity

**Additive companion to the bounded-overlap Frankl local-uniformity theorem (#89).** This sharpens its quantitative average bound, not its scope as a restricted union-closed result.

## Statement

Let $d\ge2$, $r\ge1$ be fixed integers. Let $\mathcal H$ be any finite nonempty family of distinct nonempty generator sets, with each point belonging to at most $d$ generators, each distinct pair intersecting in at most $r$ points, and minimum generator size at least $k$. Write
$$
a=1-2^{-(d-1)},\qquad \gamma=-\frac{\log a}{r}>0.
$$
Choose a distinct generated union uniformly, and let $Y_e$ be its canonical selection bit (one if the union contains $e$). Define
$$
D(\mathcal H)=\frac1{|\mathcal H|}
 \sum_{e\in\mathcal H}\left|\Pr(Y_e=1)-\frac12\right|.
$$
For sufficiently large $k$ depending only on $d,r$, uniformly over all such families, **without any maximum generator size restriction**,
$$
D(\mathcal H)\le e^\gamma[1+(d-1)k]e^{-\gamma k}.
$$
Moreover, the exponential rate is optimal:
$$
\boxed{\displaystyle
\lim_{k\to\infty}-\frac1k\log
 \sup_{\mathcal H:\,\min|e|\ge k}D(\mathcal H)=\gamma .}
$$
The supremum also retains the fixed degree and overlap restrictions above. For $s$ independent uniformly sampled generator indices, identifying duplicate indices, the expected total variation distance of the queried canonical bits from independent fair bits is at most $s$ times the same upper bound.

## Proof of the upper bound

Start with independent fair generator bits $X_e$. The bad event $B_e$ is that $e$ is omitted while every point in $e$ is covered by other selected generators. Avoidance of all $B_e$ is exactly closure of a selection under taking every generator contained in its union. Closed selections are in bijection with distinct generated unions, including the empty union. Thus the canonical law is the independent-bit law conditioned on avoiding all bad events.

Conditional on $X_e=0$, the point-coverage events for the points of $e$ have probabilities at most $a$. Each other bit appears in at most $r$ point-coverage events. The classical generalized Hölder (Finner/read-$r$) inequality therefore gives
$$
p_e=\Pr(B_e)\le \tfrac12 a^{|e|/r}=\tfrac12 e^{-\gamma|e|}.
$$
This also covers a private point, when $p_e=0$.

Use the lopsided dependency neighborhood of intersecting generators from #89; the number of neighbors of $e$ is at most $(d-1)|e|$. For $0<\rho<1$ set
$$
x_e=e^{-\rho\gamma|e|},\qquad x_*=e^{-\rho\gamma k}.
$$
Assume $(d-1)\log(1/(1-x_*))\le(1-\rho)\gamma$. Then
$$
x_e\prod_{f\sim e}(1-x_f)
 \ge x_e(1-x_*)^{(d-1)|e|}
 \ge e^{-\gamma|e|}\ge p_e.
$$
The same asymmetric lopsided-local-lemma conditioning argument as in #89 gives $\Pr(B_e\mid\bigcap_{f\in A}\overline B_f)\le x_e$ for any index set $A$ excluding $e$. The nonneighbor condition follows from opposite monotonicity: conditional on $X_e=0$, $B_e$ increases in the other bits in its variable support, whereas nonneighbor bad-event avoidance decreases in the shared bits; the nonneighbor avoidance does not depend on $X_e$.

For a query $J$ of bits, let $T(J)$ be all generators equal to or intersecting a queried generator. Query events are independent of the avoidance of bad events outside $T(J)$. Conditioning on those first, then using the LLL bounds sequentially on $T(J)$, gives domination of the canonical query law $\mu_J$ by the fair-bit law $\nu_J$:
$$
\mu_J(E)\le\frac{\nu_J(E)}{\prod_{f\in T(J)}(1-x_f)}.
$$
Since $\nu_J\ge c\mu_J$ with $c=\prod_{f\in T(J)}(1-x_f)$, their TV distance is at most $1-c\le\sum_{f\in T(J)}x_f$.

The closed neighborhood relation is symmetric. Consequently the average singleton TV is at most
$$
\frac1{|\mathcal H|}\sum_{f\in\mathcal H}
[1+(d-1)|f|]e^{-\rho\gamma|f|}
\le [1+(d-1)k]e^{-\rho\gamma k},
$$
where the last function is decreasing for size at least $k$ whenever $k\ge1/(\rho\gamma)$. The same neighborhood sum bound and linearity of expectation imply the stated sampled-query estimate.

For $k\ge2$, choose $\rho=1-1/k$. Then $x_*=e^{-\gamma(k-1)}$, and the required LLL inequality holds eventually: for $x_*\le1/2$,
$$
(d-1)\log\frac1{1-x_*}\le2(d-1)e^{-\gamma(k-1)}\le\gamma/k.
$$
The monotonicity threshold also holds eventually. Substitution proves the upper bound.

## Exact sharp-rate family

For $q\ge2$ let $k'=qr$. Form a central generator $e$ from $q$ pairwise disjoint groups $G_j$ of $r$ points each. For every $j$ and $h\in\{1,\dots,d-1\}$ introduce an auxiliary generator
$$
 f_{j,h}=G_j\cup P_{j,h},
$$
where each private set $P_{j,h}$ has $k'-r$ points and all private sets are pairwise disjoint and disjoint from $e$. All generators are distinct and have size $k'$; shared group points have degree exactly $d$, private points degree one, and pairwise intersections are empty or of size $r$.

Auxiliary bad events are impossible due to their private points. The central bad event requires the central bit zero and at least one auxiliary selected in each group. Thus
$$
p=\Pr(B_e)=\tfrac12 a^q.
$$
Avoidance is precisely $B_e^c$. The exact canonical central probability is $1/[2(1-p)]$, so its deviation from $1/2$ is $p/[2(1-p)]$. For an auxiliary, conditional selection under $B_e$ has probability $1/(2a)$; thus its canonical probability and deviation are
$$
\frac{1/2-p/(2a)}{1-p},\qquad
-\frac{p(1-a)}{2a(1-p)}.
$$
Every singleton therefore has TV distance at least
$$
c_d e^{-\gamma k'},\qquad
 c_d=\min\{1/4,(1-a)/(4a)\}>0.
$$
In particular the average has this lower bound. Taking $k'=r\lceil k/r\rceil$ for large $k$ gives $k\le k'<k+r$, so the supremum is at least $c_d e^{-\gamma(k+r)}$. Together with the upper bound, taking logarithms and dividing by $-k$ proves the rate limit.

## Interpretation and attribution

* The result determines the sharp exponential rate, not the optimal polynomial prefactor.
* It concerns **average** singleton TV and expected sampled-query TV; a uniform worst-index statement with no maximum size condition is still false (the windmill examples in #89).
* The construction attains the exponential rate even with equal generator sizes along multiples of $r$. It is not a counterexample to Frankl's union-closed sets conjecture, nor a theorem for unrestricted families.
* The Finner inequality and asymmetric lopsided local lemma are classical; the canonical-selection method is credited to Cinna Davis as in #89. The contribution is an optimized quantitative choice of LLL parameters and an exact matching exponential-rate example. No separate novelty or priority claim is made.
* The second prior-art gate on 29 December 2026 included the rolling 30 September–29 December window, current canonical-selection and bounded-overlap sources, the Finner and conditional-LLL literature, and older graph-generated degree-two work. No exact matching rate statement was located; this is a quantitative companion, not an independent resolution of the general conjecture.

* Independent exact audit: 27 fixtures with d=2–4, q=2–4, r=1–3, covering 30,216 bit vectors and 216 exact probability/bias identities, all passed. The additional 90-day refresh credits Davis's 21 December Lean result for d=3, r=1, k≥15 and its canonical method; no matching general exponent was found. These checks do not replace the general proof.
