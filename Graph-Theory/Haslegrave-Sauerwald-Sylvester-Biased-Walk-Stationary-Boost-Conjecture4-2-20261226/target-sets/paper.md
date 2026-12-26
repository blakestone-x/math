# All target sets: common stationary boost with exact conditional preservation

Companion to the main all-graph stationary-boost theorem, exact frozen file Haslegrave-Sauerwald-Sylvester-Biased-Random-Walk-Conjecture4-2-All-Graphs-Sharp-Stationary-Boost-Exponent-Maximum-Potential-Review-20261226.md, 21956 bytes, SHA256 631be19d591749c5b668bd866bbb9ab6ddea22bec9009ea427c90da8a7d62dd3. Same mathematical program; not a separate named problem. 26 December 2026. Two independent internal cold mathematical and primary-source audits passed. Exact frozen audit source SHA256: b2dc68e5ca2e40d63c8f3df837ce6b5f386751cd7483571d520f44bf15ed17ac. Priority remains provisional; no external peer review or complete Lean verification claimed.

The primary stationary single-target conjecture is Haslegrave–Sauerwald–Sylvester, arXiv:2006.02475v2, §4.1, Conjecture 4.2. Their distance-weight construction Eq. (14), Proposition 4.5, and the later Olesker–Taylor–Sauerwald–Sylvester arXiv:2412.13109, p.7 and Lemma 4.2, give earlier weighted stationary boosting toward targets. The latter uses distance-decay weights toward an unvisited set in a regular expander, supporting a cover-time argument. We claim no priority for using weighted chains or boosting a set. The nonlinear maximum-potential construction gives a different, graph-uniform guarantee and exact preservation of the conditional stationary distribution on the set. We do not assert a new cover-time result or a mixing-time bound for this new policy.

## Statement

Let \(P\) be any finite irreducible reversible transition matrix with stationary law \(\pi\), and a controller may choose a state in the support of the current row with probability \(\epsilon\), otherwise using \(P\). Fix a nonempty proper target set \(A\), and put \(p=\pi(A)\). For every \(0<\epsilon<1\), an admissible randomized stationary *reversible* policy with stationary law \(\pi_h\) satisfies

\[
\frac{\pi_h(x)}{\pi(x)}=\frac{\pi_h(A)}{\pi(A)}
\quad\text{for every }x\in A,\qquad
\pi_h(\cdot\mid A)=\pi(\cdot\mid A).
\tag{1}
\]

The common factor is at least the following bounds divided by \(p\), where \(q=\pi_h(A)\):

\[
q\ge C_\epsilon p^{1-\epsilon},
\quad C_\epsilon=(1-\epsilon)[1-(1-\epsilon)^{1/\epsilon}]^\epsilon.
\tag{2}
\]

For \(0<\epsilon<1/2\), let \(\theta=\epsilon/(1-\epsilon)\) and
\[
r_*=\sup_{0<a<1/2}\frac{\log((1-a)/a)}{\log((a+\theta)/a)}.
\]
For any \(r>r_*\), \(q\ge c_{\epsilon,r}p^{1-1/r}\) for a positive graph-independent constant. For \(\epsilon=1/2\), \(q\ge c\log\log(1/p)/\log(1/p)\) for small \(p\) and an absolute positive constant. For \(\epsilon>1/2\), \(q\ge(2\epsilon-1)/(2\epsilon)\). The exponent, boundary order and positive limiting constant remain sharp over finite simple connected undirected graphs and *all* nonempty proper target sets as \(p\to0\), since singletons are among the admissible sets and the main manuscript provides matching simple graphs for those. No sharpness for target sets of any prescribed growing cardinality is asserted.

## Proof

Define \(h_x=1\) for \(x\in A\) and, off \(A\), solve
\[
h_x=(1-\epsilon)\sum_y P_{xy}\max(h_x,h_y).
\tag{3}
\]
The right-hand side with boundary coordinates fixed is a sup-norm contraction of constant \(1-\epsilon\) on the cube. Its unique fixed point is strictly positive by monotone iteration starting with \(1_A\) and propagating positivity along a path of positive transition probabilities to \(A\). At every point off \(A\), \(h_x\le1-\epsilon\).

Use symmetric edge flow \(w_{xy}=\pi_xP_{xy}\max(h_x,h_y)\). Its row sum equals \(\pi_x\) on \(A\), and equals \(\pi_x h_x/(1-\epsilon)\) off \(A\) by (3). Consequently the resulting transition matrix \(P'\) equals \(P\) on \(A\), and satisfies \(P'_{xy}\ge(1-\epsilon)P_{xy}\) everywhere: off \(A\), use \(\max(h_x,h_y)\ge h_x\). Hence \(P'=(1-\epsilon)P+\epsilon B\) for a supported stochastic matrix \(B\), is irreducible, and is reversible. Its stationary distribution is normalized row sums, so

\[
q=\pi_h(A)=
\frac{p}{p+(1-\epsilon)^{-1}\sum_{x\notin A}\pi_x h_x}.
\tag{4}
\]
Equation (1) follows immediately because every row sum on \(A\) is the original \(\pi_x\).

For clarity the exact norm argument transfers without any structural change. Write \(a_x=P_x(h_y>h_x)\) and \(b_x=P_x(h_y<h_x)\). Off \(A\), \(a_x>0\) and
\[
(a_x+\theta)h_x=\sum_{h_y>h_x}P_{xy}h_y.
\]
Conditional Jensen for \(r\ge1\) yields
\[
h_x^r\le\frac{a_x^{r-1}}{(a_x+\theta)^r}
\sum_{h_y>h_x}P_{xy}h_y^r.
\tag{5}
\]
At \(r=1/\epsilon\), the coefficient at right is at most \(c=(1-\epsilon)^r<1\), by maximizing \(a^{1-\epsilon}/(a+\theta)\) at \(a=1\). Summing with weights \(\pi_x\) off \(A\) and exchanging endpoints by reversibility gives
\[
\sum_{x\notin A}\pi_xh_x^r
\le c\sum_y\pi_yh_y^r b_y
\le c\sum_y\pi_yh_y^r.
\]
Every strict-lower neighbor is off \(A\), so the endpoint exchange counts exactly the strict-lower transitions, including across the boundary. Therefore \(\sum_x\pi_xh_x^r\le p/(1-c)\). Hölder in (4) proves (2).

For general \(r\ge1\), multiply (5) instead by \(\pi_x(a_x+\theta)^r/a_x^{r-1}\), sum off \(A\), and use the same endpoint exchange together with \(b_x\le1-a_x\). Because \(\sum_{y\in A}\pi_yh_y^rb_y\le p\), this yields
\[
\sum_{x\notin A}\pi_x h_x^r
\left[\frac{(a_x+\theta)^r}{a_x^{r-1}}-(1-a_x)\right]\le p.
\tag{6}
\]
This is precisely the master inequality from the parent theorem with root mass replaced by \(p\). For \(r>r_*\), the bracket has strictly positive infimum \(d_{\epsilon,r}\) over \(0<a\le1\), giving \(c_{\epsilon,r}=(1-\epsilon)(1+1/d_{\epsilon,r})^{-1/r}\). At \(\theta>1\), take \(r=1\) and bound the bracket below by \(\theta-1\), giving \(q\ge(2\epsilon-1)/(2\epsilon)\) from (4). At \(\theta=1\), \(r=1+\delta\), bound the bracket below by \(2a+\delta\log(1/a)\ge \delta(1+\log(2/\delta))\), and choose \(\delta=1/\log(1/p)\). This gives the stated sharp boundary order exactly as in the parent. No limiting graph geometry or rate of mixing enters.

## Deterministic policy for aggregate mass

There exists a deterministic stationary admissible policy with total target mass at least \(q\), although exact individual conditional preservation in (1) is asserted only for the constructed randomized reversible policy. Here is a direct finite-state argument. For \(K=P'\) and its stationary law \(\pi_h\), let \(g(x)=1_A(x)\) and \(q=\pi_h(g)\). The Poisson equation
\[
H-KH=g-q
\]
has a finite real solution \(H\): the nullspace of \(I-K\) consists of constants by the maximum principle for a finite irreducible chain, and its left-nullspace is spanned by \(\pi_h\), so the centered right-hand side belongs to its range. This does not require aperiodicity. At each state choose a supported neighbor maximizing \(H\), and let \(L\) be the deterministic-choice kernel \((1-\epsilon)P+\epsilon B_{\rm det}\). Then \(LH\ge KH\), so \(g-q=H-KH\ge H-LH\). Integrating under the unique stationary distribution \(\pi_L\) (irreducibility follows from baseline domination) gives \(\pi_L(A)-q\ge0\). This is standard average-reward policy improvement; no novelty claim for it.

The claim concerns stationary target mass, not the probability of a fixed-time event under adaptive policies, and does not claim a polynomial computation bound for the real fixed-point solution or controlled-chain mixing. It also applies to self-loops in the abstract reversible kernel convention. On ordinary graphs the simple graph extremizers and their source attribution remain those of the parent proof. Two independent cold internal audits passed; priority provisional.
