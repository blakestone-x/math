# Gaussian fluctuations of pattern multiplicity in a typical permutation

## 1. Results

Take a uniform permutation $\pi$ of length $n=k+m$ and independently a uniform $k$-subset of its positions. Its pattern is the relative order of the sampled entries. Let $M$ count all $k$-subsets with that same pattern, including the sample. Put
$$
 X=\log_2 M,\quad \mu=\mathbb E X,\quad
 \lambda=\frac{4m}{k},\quad E_0=\frac{m}{k^2}+\frac{m^2}{k^3}.
$$
The deterministic center $\mu$ averages over both permutation and mask. Write $\Phi$ for the standard normal distribution function.

**Theorem 1 (typical-host law).** As $k\to\infty$ with $k=o(m)$ and $m=o(k^2)$,
$$
 \sup_{x\in\mathbb R}\left|
 \Pr\!\left\{\frac{X-\mu}{\sqrt\lambda}\le x\,\middle|\,\pi\right\}
      -\Phi(x)\right|\longrightarrow 0
 \quad\text{in probability over }\pi.                         \tag{1}
$$
Moreover
$$
 \frac{\mathbb E[X\mid\pi]-\mu}{\sqrt{\lambda}}\longrightarrow0
 \quad\text{in }L^2,\qquad
 \frac{\operatorname{Var}(X\mid\pi)}{\lambda}\longrightarrow1
 \quad\text{in }L^1.                                          \tag{2}
$$
In particular the unconditional normal limit holds and $\operatorname{Var}X\sim\lambda$. We have $\mu=\lambda+O(E_0)$; if $m=o(k^{5/3})$ one may replace $\mu$ by $\lambda$ in (1)–(2). We make no such substitution in general.

**Theorem 2 (local approximation).** Let $J$ count successful maps moving just one selected label as defined below. For absolute constants $c,C>0$, all sufficiently large $k$ and $0\le m\le ck^2$,
$$
 \mathbb E|X-J|+\operatorname{Var}(X-J)\le C E_0 .             \tag{3}
$$
Also, with $P$ Poisson of mean $\lambda$ and total variation defined as the supremum over events,
$$
 d_{\rm TV}(\mathcal L(J),\mathcal L(P))\le C m/k^2,\qquad
 d_{\rm TV}(\mathcal L(M),\mathcal L(2^P))\le C E_0 .          \tag{4}
$$
The second estimate in (4) gives convergence when $m=o(k^{3/2})$. The fluctuation result (1) continues well beyond this range. The crucial estimate in (3) concerns the variance, not the uncentered second moment.

## 2. The representation and a small-witness bound

Use $n$ independent uniform points in the unit square with distinct labels. Sorting the second-coordinate ranks by first coordinate yields a uniform permutation. For calculations on one mask we can fix a set $S$ of $k$ labels by exchangeability. The position-matching bijection from $S$ to a new occurrence must be increasing in both coordinate orders. Such maps, including the identity, are called successful. A **single** is a successful map fixing all but one selected label; the remaining arrow lands on an omitted label. Thus $J$ counts these maps, not all pairs of masks sharing $k-1$ labels.

We use the companion *Sparse recurrence of permutation patterns: real moments, uniqueness and large deviations*, §§2–3 (theorem SHA-256 cdd96b240aa6feb8cc36cb82ce9062088a67490eb32801e2c257f1eac33b5e64). We recall the exact inputs.

* For a successful map, remove the fixed labels and the unused outside labels. Its active labels consist of its moving domain $A$ and used outside labels $B$. A run in either order is the active content of a nonempty occupied gap of the fixed labels. The bipartite graph of these two run lists joins opposite runs sharing an active vertex. A nonidentity map is connected if this graph is connected.
* Make a graph $\mathcal G$ whose vertices are the connected maps; distinct vertices conflict if their moving domains intersect, their outside sets intersect, or a moving selected point of each is consecutive in either selected order. Then $M$ is the number of independent sets of $\mathcal G$. In fact each occurrence decomposes into its run components. Recombining compatible components preserves their separated moving blocks in both selected orders. For one map, connectivity is equivalently connectivity of the moving selected vertices under the two selected-order adjacencies: each run contains one consecutive block of these vertices, and an outside vertex belongs in both orders to the same runs as its source.
* For a tuple of $h$ successful maps, take the common fixed set $F$, the union $A$ of moving domains and union $B$ of used outside labels. Write $a=|A|$, $b=|B|$, $u=a+b$, $f=k-a$. The components of the bipartite run graph relative to $F$ are clusters. A cluster consisting of just two active vertices is a free pair. For fixed $h,j\ge1$, the expected count of ordered tuples with exactly $j$ clusters, none free, even with a fixed polynomial weight in $u$, is $O(E_0^j)$. We use only $h=2,4$, $j=1,2$, so $c$ can be chosen for all these bounds at once.
* Conditional on the occurrence of a specified labeled tuple template (active orders, run cuts and maps), in each coordinate the occupied gaps of $F$ are a uniform subset of its $f+1$ gaps and the order of the fixed labels is uniform, independently. The two coordinates make these choices independently. This follows directly from the placement count in the companion, equation (6). This is a statement for a prescribed tuple, not conditioning that no other maps occur.

Put $\Delta=X-J$. A witness is an ordered pair $(P,Q)$ with either
1. $P$ a connected nonsingle and $Q$ the identity; or
2. $P$ a single and $Q$ any connected map conflicting with $P$.

Here $Q$ in the second case may itself be a nonsingle. Each witness has one nonfree cluster. Indeed each connected map remains within a cluster on adding more colors: some fixed separators may be removed but retained runs cannot split. Conflict forces the two maps into the same cluster by a shared active vertex or adjacent moving selected points. Two distinct singles in a conflict cannot use only the same two active vertices. Likewise two witnesses together give a four-tuple with one or two clusters, none free.

For an arbitrary set of vertices removed from $\mathcal G$, the change in $\Delta$ on passing to the induced graph of remaining vertices is bounded in absolute value by the number of witnesses whose **first** map was removed. Here the statistic on a graph means the binary logarithm of its independent-set count minus its number of singles. Deleting a vertex divides the independent-set count by a factor between one and two. An isolated single divides the count by exactly two, so has zero effect on $\Delta$. Other singles each have a conflict witness in the original graph, while nonsingles have a witness of the first kind. Summing over deletions proves the assertion. Deleting everything and using the tuple bound gives
$$
 \mathbb E|\Delta|=O(E_0),\qquad
 \Pr(M\ne2^J)=O(E_0),                                        \tag{5}
$$
since absence of witnesses implies equality.

## 3. Variance by reversible deletion

We show $\operatorname{Var}\Delta=O(E_0)$ by comparing each point configuration to the one with a specified label $z$ deleted. Write $\Delta_{-z}$ for the statistic on that smaller configuration with the same selection statuses for remaining labels. Independence gives
$$
 \operatorname{Var}\Delta\le \sum_z\mathbb E(\Delta-\Delta_{-z})^2.       \tag{6}
$$
For example expose the points successively. In the martingale difference for $z$ one may subtract $\Delta_{-z}$ from the final variable without changing this difference, since the deleted statistic is independent of the point at $z$ jointly with the already exposed points. Each squared difference has expectation at most $\mathbb E(\Delta-\Delta_{-z})^2$ by orthogonal projection. This is the Efron–Stein argument.

**Omitted label.** Deleting an omitted $z$ removes exactly the vertices using it as a target and changes nothing else in the graph. Hence $|\Delta-\Delta_{-z}|$ is bounded by the number of witnesses whose first map uses $z$. In the square of this count, both witnesses use $z$, so the four-tuple has one nonfree cluster. Summing over omitted $z$ costs at most $u$ choices per tuple; the expected sum is $O(E_0)$.

**Selected label.** Removing a selected $z$ may also *create* new maps and change conflicts. In the original model call a connected map touched if its moving domain contains $z$ or any of its immediate selected neighbors in either order. In the reduced model call it touched if its moving domain contains an immediate selected neighbor of the insertion location of $z$ in either order (at the ends there may be only one such neighbor).

The two untouched induced graphs are identical under deleting or restoring the fixed arrow at $z$. For the nontrivial direction, an arrow of a reduced untouched map cannot cross the insertion location. Otherwise on the side of its source the nearest selected point to that location is the source or a selected point strictly between source and target. Such an intervening point cannot be fixed by monotonicity, contradicting that the map is untouched. Inserting the fixed point therefore respects all comparisons. Selected-order adjacencies among moved vertices can only change for the two neighbors of the inserted point. Connectivity and all conflicts among the untouched maps thus agree in the two graphs. Singles correspond to singles.

By deleting touched vertices **on each side** of this identification we obtain
$$
 |\Delta-\Delta_{-z}|\le T_z+\widetilde T_z,                 \tag{7}
$$
where $T_z$ counts original witnesses with first map touched and $\widetilde T_z$ counts reduced witnesses with first map touched. It is enough to bound both sums of second moments. All following sums over witnesses count all choices of a second map in a conflict, not a distinguished choice depending on the rest of the sample.

**Original witnesses.** In $\sum_{z\in S} T_z^2$ a four-tuple with one cluster contributes for at most $5u$ possible $z$ (active selected points and neighbors), giving expected count $O(E_0)$. For two clusters, the first and second witnesses occupy distinct clusters. Their selected vertices cannot be consecutive across clusters in either selected order: a fixed separator intervenes. A common touched $z$ must therefore be in $F$.

For a fixed labeled template with $v,w$ occupied gaps, suppose $f\ge k/2$. In one order a fixed point touching both clusters has an occupied gap immediately before and after it. The expected number of such gap pairs is $v(v-1)/(f+1)$ for the first order, and $w(w-1)/(f+1)$ for the second, by uniform gap selection. To touch the two witnesses using different orders, $z$ must belong to both sets of fixed labels adjacent to occupied gaps. The sets have sizes at most $2v,2w$ and independent uniform label assignments, so the expected intersection size is at most $4vw/f$. Together the bound is $O(u^2/k)$. When $f<k/2$, even the trivial bound $k$ is $O(u^2/k)$. Thus the expected sum for two clusters is $O(E_0^2/k)$ by the weighted tuple bound.

**Reduced witnesses.** Fix $z\in S$, use the reduced model with $k-1$ selected and $m$ omitted points, and sum over its planted witness pairs. Condition only on the relative orders of the $k-1$ selected and $b$ used outside labels of a given term. In each coordinate the independent inserted $z$ has uniform rank in $k+b$ slots, independently between coordinates. This use of ranks is unconditional on spacings. All predicates defining the two witnesses depend only on those retained relative orders.

There are at most $2a(b+1)$ slots in each order producing a neighbor of some active selected point: either adjacent selected gap of such a point has at most $b$ intervening outside labels. In the one-cluster case the probability of a touch is at most $4a(b+1)/(k+b)$. In the two-cluster case a single order cannot touch both clusters, since their active selected points are not consecutive. Both orders must give a touch, with probability at most $[2a(b+1)/(k+b)]^2$. Multiplying by the $k$ possible deleted labels and applying the weighted tuple bound in the reduced model gives $O(E_0+E_0^2/k)$ in total. The reduced error scale is comparable to $E_0$ and we decrease $c$ if necessary.

Since $E_0/k=O(1)$ in our range, these estimates, (6) and (7) establish the variance claim in (3). In particular any change from resampling a selected point is covered on both sides through the common deleted configuration; counting just destroyed maps would not suffice.

## 4. The singles: moments and total variation

Condition on the selected points, ordered by abscissa, with second-coordinate ranks $\sigma_i$. Let $u_i,v_i$ be the sorted abscissae and sorted ordinates, with endpoints 0 and 1 adjoined. An omitted point can replace index $i$ alone precisely within
$$
 R_i=(u_{i-1},u_{i+1})\times(v_{\sigma_i-1},v_{\sigma_i+1}).
$$
For one omitted point let $T$ count its successful single replacements; $T\in\{0,1,2\}$. Write
$$
 W_0=\sum_i |R_i|=\mathbb E[T\mid S\text{ locations}],\qquad
 W_2=\Pr(T=2\mid S\text{ locations}).
$$
We have
$$
 \mathbb E W_0=\frac{4k}{(k+1)^2},\qquad
 \operatorname{Var}(W_0)=O(k^{-3}),\qquad
 \mathbb E W_2=O(k^{-2}).                                    \tag{8}
$$
For the last bound only positions adjacent in both selected orders can share a rectangle area, of conditional mean $1/(k+1)^2$ given the rank permutation for each such pair. The expected number of these pairs is at most two.

For the first two bounds, use independent rate-one exponentials $A_i,B_i$ for $1\le i\le k+1$, normalized by their sums $S_A,S_B$ for the two spacing vectors, independently of $\sigma$. This is the usual uniform simplex law of the spacings; the sums are independent of the normalized vectors. Then
$$
 S_A S_B W_0=\sum_i (A_i+A_{i+1})(B_{\sigma_i}+B_{\sigma_i+1}).
$$
Conditional on $\sigma$ each summand has mean four and second moment 36. It shares a variable with at most four other summands, so the variance of the sum is $O(k)$, also unconditionally because the mean is fixed. Since $\mathbb E S_A S_B=(k+1)^2$, independence and the variance of the product give (8).

Given the selected locations, $J$ is a sum of $m$ independent copies of $T$. Hence
$$
 \mathbb E J=\frac{4km}{(k+1)^2},\quad
 \operatorname{Var} J
   =m\,\mathbb E(W_0+2W_2-W_0^2)+m^2\operatorname{Var}(W_0)
   =\lambda+O(E_0).                                         \tag{9}
$$
Together with (3), Cauchy–Schwarz yields $\mu=\lambda+O(E_0)$ and $\operatorname{Var}(X)=\lambda+O(E_0+\sqrt{\lambda E_0})$.

For completeness, replacing $T$ by $\mathbf1_{T\ge1}$ costs at most $m\,\mathbb E W_2$ in total variation by coupling. Conditional on the selected points the resulting count is binomial with success probability $p=W_0-W_2$. Replacing each Bernoulli by a Poisson of mean $p$ costs at most $p^2$ by direct comparison of the masses at zero and one. Increasing the resulting Poisson mean from $mp$ to $mW_0$ costs at most $mW_2$ by independent increments. The total expected cost so far is $O(m/k^2)$.

To remove the random mean, let $Q_s$ be the Poisson mass vector at mean $s$. For $s>0$,
$$
 Q_s''(j)=Q_s(j)((j-s)^2-j)/s^2,\qquad \|Q_s''\|_1\le 2/s.
$$
For $b>0,a\ge0$ the Taylor remainder in $\ell^1$ is therefore
$$
 \|Q_a-Q_b-(a-b)Q_b'\|_1
   \le (a-b)^2\int_0^1\frac{2(1-t)}{(1-t)b+ta}\,dt
   \le 2(a-b)^2/b .
$$
One can apply scalar Taylor to each coordinate and sum absolute bounds. For $m>0$ take $a=mW_0$, $b=\mathbb E a$. The linear term disappears on averaging and the cost is $O(m/k^2)$ by (8). Replacing $b$ by $\lambda$ costs at most $|b-\lambda|=O(m/k^2)$. This proves the first assertion of (4); (5) proves the second. For $m=0$ both are identities.

## 5. Two samples in the same host

Now assume $k=o(m)$ and $m=o(k^2)$. Thus $\lambda\to\infty$ and $E_0=o(\lambda)$. Choose two independent uniform $k$-subsets $S,S'$ of the labels independently of all locations. Even conditional on the full point configuration their position sets are independent uniform masks. Let $J,J'$ be their single counts and put $r=|S\cap S'|$. We have $r/k\to0$ in probability since $\mathbb E r=k^2/n$.

First count only replacements using one of the $m'=n-2k+r$ common omitted points. The lost counts for either sample are nonnegative with expectation at most $k\cdot 4k/(k+1)^2\le4$ by (8), hence negligible on scale $\sqrt\lambda$. Given the two label sets and all selected locations in their union, denoted by $\mathcal F$, the retained counts are sums of $m'$ independent identically distributed pairs $(T,T')$. For either coordinate the conditional mean is $W_0$ for its own sample. Uniformly for these two marginals, by (8),
$$
 \frac{m' W_0-\lambda}{\sqrt\lambda}\to0,\qquad
 \frac{k}{4}\operatorname{Var}(T\mid\mathcal F)\to1
 \quad\text{in probability}.                                \tag{10}
$$
Indeed $m-m'\le k$, $m(W_0-\mathbb E W_0)=O_{\Pr}(m/k^{3/2})=o_{\Pr}(\sqrt\lambda)$, and $m|\mathbb E W_0-4/k|=O(m/k^2)$. Also $k W_2\to0$ in probability, and $\mathbb E W_0^2=O(k^{-2})$.

The essential off-diagonal estimate is
$$
 k\,\mathbb E[TT'\mid\mathcal F]\to0\quad\text{in probability}.  \tag{11}
$$
To prove it, temporarily condition only on the two label sets with $r\le k/2$. For the same selected anchor in both samples there are $r$ choices, each of simultaneous success probability at most $4/(k+1)^2$ by the one-sample mean per label. For different anchors, condition on the common omitted point $y$ and the two anchors $x,x'$. In each sample at least $k-r-2\ge k/3$ selected points for large $k$ belong only to that sample and are not anchors. These two disjoint sets of independent points must avoid lying strictly between the relevant anchor and $y$ in either coordinate. For one obstacle point the probability is
$(1-|x_1-y_1|)(1-|x_2-y_2|)\le e^{-\|x-y\|_1}$,
and likewise for $x'$. The joint success probability is therefore bounded by
$\exp[-k(\|x-y\|_1+\|x'-y\|_1)/3]$.
Integrating over the two independent anchors at fixed $y$ gives at most $(6/k)^4$. There are at most $k^2$ ordered pairs of different anchors. The resulting bound $O((r+1)/k^2)$ gives (11) by Markov, $\mathbb E r/k\to0$, and $\Pr(r>k/2)\to0$.

Consequently the conditional covariance is $o_{\Pr}(1/k)$ by (8) and (11). For any fixed real linear combination $V$ of $T,T'$ with coefficients $a,b$, (10)–(11) yield
$$
 m'\operatorname{Var}(V\mid\mathcal F)/\lambda\to a^2+b^2
 \quad\text{in probability}.
$$
For clarity the conditional characteristic function at unit argument of $(V-\mathbb E[V\mid\mathcal F])/\sqrt\lambda$ equals
$$
 1-\frac{\operatorname{Var}(V\mid\mathcal F)}{2\lambda}
   +O_{a,b}\!\left(\frac{\operatorname{Var}(V\mid\mathcal F)}{\lambda^{3/2}}\right)
$$
by boundedness and Taylor expansion. Raising to the $m'$th power gives convergence in probability to $e^{-(a^2+b^2)/2}$, hence convergence of expectations by boundedness. Undo the negligible center and omission errors. The two normalized single counts, both centered by $\lambda$ and divided by $\sqrt\lambda$, thus converge jointly to independent standard normals. By (3), $(\Delta-\mathbb E\Delta)/\sqrt\lambda\to0$ in $L^2$ for each mask. Also $\mathbb E J-\lambda=O(m/k^2)$. Therefore the joint conclusion holds for $(X-\mu)/\sqrt\lambda$ and its second-mask version.

## 6. Passage to conditional laws

Set $Y=(X-\mu)/\sqrt\lambda$, and write $F_\pi(x)=\Pr(Y\le x\mid\pi)$. The two masks are independent conditional on $\pi$. The joint convergence just proved implies
$\mathbb E F_\pi(x)\to\Phi(x)$ and $\mathbb E F_\pi(x)^2\to\Phi(x)^2$ for every fixed $x$. Thus the conditional distribution functions converge pointwise in $L^2$. A finite grid of normal quantiles, monotonicity and the two tail intervals give (1).

By (3) and (9), $\mathbb E Y^2\to1$. Together with the unconditional weak limit this gives uniform integrability of $Y^2$ (truncate the square and use convergence of the bounded continuous truncations). For any bounded continuous function, its conditional mean converges to the normal integral in $L^2$ by the same two-mask argument. Apply this first to truncated $Y$ and then to truncated $Y^2$. Conditional Jensen bounds the squared $L^2$ error for truncating $Y$ by the unconditional second-moment tail. The $L^1$ error for truncating $Y^2$ is bounded by the same tail. We obtain $\mathbb E[Y\mid\pi]\to0$ in $L^2$ and $\mathbb E[Y^2\mid\pi]\to1$ in $L^1$, giving (2). Finally $E_0/\sqrt\lambda=O(\sqrt m/k^{3/2}+m^{3/2}/k^{5/2})$ tends to zero when $m=o(k^{5/3})$, as claimed.

## Sources and limits

The proof uses the connected-tuple count and independent-set representation from the companion named in §2, not a large-deviation-to-central-limit inference. The proportional-size behavior and the conditional host distinction are discussed in *How often does a random permutation pattern recur?* and [Distinct classical patterns in a uniform random permutation](https://github.com/blakestone-x/math/blob/e8d8dad777eb1eac69571bc30386680cc2876619/Random-Permutation-Patterns/mean-variance-and-limit-law-1619/theorem.md).

For comparison, [Janson, Nakamura and Zeilberger](https://arxiv.org/abs/1312.3955) study counts of specified fixed patterns; [Earnest, Godbole and Rudoy](https://arxiv.org/abs/1402.0137) concern the longest common pattern across permutations. The present random growing pattern is selected by an occurrence from one host. The limit is conditional in probability over hosts, not an almost-sure assertion or a limit for the number of distinct patterns of a typical host. Searches on 2026-12-12 for normal laws of pattern counts, growing patterns, common patterns, sparse subsequence multiplicity and quenched hosts found no matching result. No priority claim is made.

Run python3 -I -B verify.py and compare replay.txt for finite checks of the deletion and compatible-map arguments. These diagnostics do not replace the probabilistic proof.
