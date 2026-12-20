# Every 5-regular graph satisfies the Boyer path-extremal comparison

**Theorem.** Let $G$ be any finite simple 5-regular graph. Then for every $k$, the number of zero-forcing $k$-sets of $G$ is at most that for the path of the same order. Moreover, with any one vertex of $G$ suppressed as a forcing actor, the resulting count is at most that for the path with an endpoint suppressed. Connectivity is not required, and there are no girth or factor assumptions. This settles the entire 5-regular case, not all graphs of minimum degree five.

### Path benchmark and thinning

Write $n=2N>0$ (even by regularity), $r=k/n$, and $q=k/N$. The path with an endpoint suppressed has exactly $\binom{n-k}{k}$ failed seeds: a failed seed uses neither the other endpoint nor an adjacent pair. Thus it is enough to produce this many failed seeds in the stronger ordinary game. For $r\le117/250$ use the prior [universal degree-five band](../uniform-degree-five-468-band-4155/theorem.md) in the relevant game. For (k>N) the benchmark is zero. We treat $117/250<r\le1/2$.

Take a maximum cut $A\sqcup B=V(G)$ with $|B|\le |A|$. Each vertex has at least three crossing neighbors. Write (b=|B|/N). If $b\le117/125$, then $B$ is already a nonempty fort of size at most ((117/250)n): every exterior vertex has at least three neighbors in $B$. The avoiders of such a fort supply the desired benchmark throughout the remaining band.

Let $y$ count vertices of $B$ with two internal neighbors. The subgraph they induce has maximum degree at most two, so greedy selection gives an independent subset of size at least (y/3), including in the presence of triangles. The [sharp maximum-cut thinning lemma](../maximum-cut-path-side-4159/theorem.md#sharper-constant) gives an ordinary fort of size at most (|B|-44y/343). Thus assume
$$
b>117/125,\qquad y/N<(b-117/125)\,343/44.
$$
We stress that the thinning hypothesis refers to the actual maximum cut, not to a regular factor in a larger graph.

### Match all kinds of $B$-vertices

Take a maximum matching across the cut, of size $m$, and let $X\subseteq B$ be the matched $B$-endpoints, with $a(s)$ their distinct $A$-mates. For any $U\subseteq B$, write (u=|U|) and $v=|N_{\mathrm{cross}}(U)|$. At most $y$ vertices of $U$ have crossing degree three, so $5v\ge 4u-y$. Every $A$-vertex outside the neighborhood has at least three neighbors in $B\setminus U$, giving $3((2-b)N-v)\le 5(bN-u)$. Consequently
$$
u-v\le \min\{(u+y)/5,\;((8b-6)N-2u)/3\}\le ((8b-6)N+2y)/13.
$$
The final inequality follows by intersecting the increasing and decreasing affine bounds, and is valid even if the intersection lies outside the permitted range of $u$. Hall's defect formula gives
$$
\frac mN\ge\frac{5b+6-2y/N}{13}
  \ge \frac{769}{1000}+\frac45(1-b).
$$
For the last inequality, at (b=1) the lower bound after substituting $y/N\le (b-117/125)343/44$ is (27506/35750>769/1000), and its slope in (1-b) is ((343/22-5)/13=233/286>4/5).

### Restored switches and a failure shadow

Build $N$ blocks: the $m$ matched pairs and arbitrary singleton blocks from the unused vertices of $A$. This is possible because $|A|\ge N$. Call $s\in X$ isolated or nonisolated according to whether it has an internal neighbor in $B$. Write $i$ for the number of isolated $s\in X$.

Define a simple blocker graph $J$ on $X$ by three rules.
1. For each vertex of $A$ pick three of its crossing neighbors, using as many vertices in $B\setminus X$ as possible. Join all pairs of chosen neighbors that lie in $X$.
2. For each nonisolated $s\in X$, fix one witness in $N(s)\cap B$ and join $s$ to it if it lies in $X$.
3. Join each isolated $s\in X$ to every nonisolated $t\in X$ with $s$ adjacent to $a(t)$.

Let $I$ be independent in $J$. Use the usual transversal of taking the $B$-vertex from each matched pair indexed by $I$, and otherwise taking its $A$-vertex. That transversal need not itself be stalled. But it is contained in the following **larger blue set**: include all $A$-vertices except the mates of the *nonisolated* elements of $I$, and include all elements of $I$ as blue. In particular, mates of isolated switched vertices have been restored to blue. This set is proper and stalled. Every blue $A$-vertex has at least two designated crossing neighbors still white by rule 1. A blue nonisolated $s\in I$ has both its own white mate and its distinct white witness by rule 2. A blue isolated $s\in I$ has no white neighbors: it has no internal $B$-neighbors and rule 3 ensures no adjacent $A$-vertex stayed white. If the blue set were all of $V(G)$, the first case would contradict the existence of a vertex of $A$. By monotonicity under adding initial blue vertices, every subset of this stalled set is a failed seed.

Write $e=|E(J)|$. If there are $t$ unmatched $B$-neighbors at an $A$-vertex, rule 1 contributes at most $\binom{\max(3-t,0)}{2}$ edges there, i.e. saves at least (3t/5) over three (for $0\le t\le5$). Each unmatched $B$-vertex has at least three crossing incidences. Thus rule 1 uses at most (3(2-b)N-(9/5)(bN-m)) edges. Rule 2 uses at most (m-i). Rule 3 has maximum degree four on either side: an isolated $s$ has its own $A$-mate unavailable to nonisolated switches, and a nonisolated $t$ has one nonisolated $B$-neighbor at $a(t)$, namely $t$ itself. Hence it uses at most $4\min(i,m-i)$. The last two bounds sum to at most (5m/2), by splitting at (i=m/2). Overall,
$$
e/N\le 6-\frac{24}{5}b+\frac{43}{10}\frac mN .
$$

For any $k$-element domain of blocks, every independent set of its induced blocker graph gives a distinct $k$-seed by taking the appropriate one vertex of each selected block. Different domains cannot collide. The [switch-shadow bound of batch 4187](../blocker-switch-cuts-4187/theorem.md#an-entropy-bound-on-the-shadow) thus applies without change: with (F_k) the number of ordinary failed seeds and $f(d)=\log(d+2)/(d+1)$, it gives
$$
\log(F_k/\tbinom Nk)\ge mq f(2eq/m).
$$
For completeness, Sah–Sawhney–Stoner–Zhao's [Theorem 1.4](https://arxiv.org/html/1805.04021#S1) bounds the logarithm of each induced independence count below by its vertex count times $f$ of its average degree. Apply Jensen first to the logarithm of the mean count, then to the convex perspective of $f$, since $f(x)=\int_0^1(1+(1+x)t)^{-1}dt$. Under uniform choice of the domain the expected vertex and edge counts are (mq) and (eq(k-1)/(N-1)), and $(k-1)/(N-1)\le q$. Here $N\ge3$, since $G$ is simple and 5-regular. This also shows why one may use full stalled supersets without multiplicities: the counted seeds still come from the original transversals.

### Exact worst cut ratio and guard

For $D\ge0$, (qf(Dq)) increases with $q$ by the integral formula, so use (q_0=117/125). Set (x=1-b), (M=769/1000+(4/5)x), and
$$
d(x)=\frac{234}{125}\left(\frac{43}{10}+\frac{6/5+(24/5)x}{M}\right).
$$
Increasing the matching ratio in the bound on $e$ decreases the argument of $f$ and increases the prefactor. Thus
$$
n^{-1}\log(F_k/\tbinom Nk)\ge \frac{117}{250}M f(d(x)).
$$
Its weakest value is at (x=0): $d$ is increasing since ((24/5)(769/1000)>(4/5)(6/5)), and $Md'(x)\le (234/125)(24/5)$ by differentiating the quotient. As (d(0)>1097/100), we have ((4/5)(1+d(x))>(234/125)(24/5)). Differentiate (M/[1+(1+d(x))t]) for every $0\le t\le1$ to obtain a positive derivative, proving the claim via the integral.

At (x=0), (d(0)=10545678/961250). By direct rational comparison,
$$
d(0)+2>1297/100,\qquad
 (117/250)(769/1000)/(1+d(0))>601/20000 .
$$
The integer inequality
$$
1297^{601}25^{20000}>100^{601}27^{20000}
$$
therefore gives $F_k/\binom Nk>(27/25)^n$. As in [batch 4187](../blocker-switch-cuts-4187/theorem.md#compare-with-the-path), the log of the path benchmark divided by $\binom Nk$ is at most $n\Phi(r)$, where
$$
\Phi(r)=(1-r)\log(1-r)-(1-2r)\log(1-2r)
       -\tfrac12\log(1/2)+(\tfrac12-r)\log(1/2-r)
$$
with $0\log0=0$. This is the integral bound on the increasing left-sum integrand $\log[(1-r-u)/(1/2-u)]$ between (0) and $r$. The bound extends to (r=1/2), where the ratio is 1. Its derivative is $\log[2(1-2r)/(1-r)]<0$ on the relevant open interval. The exact previously used guard (266^{266}16^{16}25^{500}<32^{32}250^{250}27^{500}) gives $\exp\Phi(117/250)<27/25$. This proves the failed-seed comparison and hence the theorem. The same seeds fail after suppressing any actor, so the same high-rank count applies in the rooted game.

**Prior art and limits.** The underlying conjecture is the path-extremal question of [Boyer et al.](https://arxiv.org/abs/1801.08910), distinct from unimodality. [Curtis et al.](https://arxiv.org/abs/2208.12899) establish small-size comparisons, and [German](https://arxiv.org/abs/2605.10836) treats distance-hereditary graphs and gives a splitting reduction. This proof uses the earlier degree-five low band, maximum-cut thinning, and the switch-shadow entropy estimate. The new step is allowing *isolated* matched vertices to switch by restoring their $A$-mates in a larger stalled set, which makes it possible to use a thick unrestricted matching rather than one restricted to nonisolated vertices. No external peer review or universal minimum-degree-five claim is made. Run `node check.cjs` for exact integer guards and finite replays of the restored-switch shadow. The proof does not rely on finite graph replays.

**Internal checks.** A separate reviewer independently passed the Hall calculation, isolate–nonisolated conflict count, stalled-superset argument, uniform ratio monotonicity and guard. The checker replayed 49 regular graphs, 361 maximum cuts, and 16,620 distinct per-domain seed cases (within each cut and rank); 109 cuts and 1,465 seed cases exercised isolated switches, including 384 cases using both switch types.