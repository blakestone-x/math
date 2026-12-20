# From parallelism alone to a test of time geometry

**Central synthesis.** Imagine a list of sites with one accessible datum for every pair. Can these two sites be called in parallel while preserving their private records to error strictly below one half? The data contain no coordinates, arrow, durations, clock readings or units. Within a class of random orders one can recover the ordering up to reversal and decide asymptotically whether the cost of interventions has Lorentzian geometry. This requires a model of which interventions are possible. Neither the model nor the observed data explain the existence of causal dependence.

## 1. Model and conclusions

Assume independent sampling from an open bounded order interval of a proper convex cone of unknown finite dimension $D\ge2$. The density may be any Lipschitz probability density bounded away from zero on its closure. The cone defines the latent relation $a\prec b$ when $b-a$ is in its interior. We assume access to the two-site restrictions of the **all-predecessor** bit process of processes.md. Sites outside the chosen pair can equivalently return zero with their records ignored. Each site receives the parity of its predecessors' returns. A simulator calls each lab once, in classically chosen parallel batches. The labs may store private records for a final joint test. The cost is rounds, with the other computation free.

**Theorem.** Under these assumptions the infinite array of answers determines almost surely the following information.

1. The order on every finite prefix, up to one simultaneous reversal. Each prefix can be recovered with a finite, random amount of additional data, with a verifiable stopping condition.
2. The ambient dimension, and whether the cone is linearly Lorentzian. These are limiting identifications. Within the model, only a Lorentz cone attains the upper endpoint of the two-predecessor statistic of tip.md in the recovered dimension.
3. On a Lorentz cone in $D\ge3$, the relative least numbers of rounds on intervals at any fixed global error tolerance $0\le\epsilon<1$ converge uniformly to the time separations of a conformally flat metric, in units of the full window. In a uniform window this is the Minkowski separation ratio. For $D=2$ the direct argument gives the result at $\epsilon<1/2$.
4. With uniform sampling, all laws of the finite undirected arrays together identify the cone and the window up to an invertible affine map. This statement also holds for non-Lorentz cones.

A pair of comparable sites always has a fresh-bit test that detects an incorrect order of calls with probability at least one half if they are called together. Incomparable sites may be called together exactly. This is the two-site case of the finite rank law. Thus the observed graph with an edge for a pair requiring serial calls is precisely the undirected comparability graph. Using only the immediate-predecessor matrix of a larger network with all other returns set to zero would lose transitive pairs. That distinction matters.

## 2. Why an orientation can be inferred

We prove a deterministic fact. Let $S$ be any dense subset of the open window $W$. Join $x,y$ in $S$ exactly when comparable. If two edges share a vertex and the other endpoints are nonadjacent, both edges must point toward the shared vertex or both away in any transitive orientation. Otherwise transitivity would require the absent third edge. Call this a forcing step. It is a standard rule in comparability graph theory [1].

**Lemma.** Any two edges of this graph are connected by finitely many forcing steps, possibly using other vertices in $S$.

**Proof.** For the proof alone use the latent orientation. The set
$$
\mathcal E=\{(a,b)\in W^2:b-a\in\operatorname{int} K\}
$$
is nonempty and convex, hence connected. At each of its points choose a small open product neighborhood $U\times V\subset\mathcal E$. Shrink it so that there is a point $c\in S$ incomparable to all points in $U$ and strictly below all points in $V$. Likewise choose $d\in S$ above all points in $U$ and incomparable to all points in $V$. To see existence, take a small nonzero displacement outside $K\cup(-K)$ at each endpoint. Such a displacement exists in dimension at least two by using the kernel of a strictly positive functional. Incomparability with a strict margin and the original strict relation persist on open neighborhoods. Density supplies the two witnesses.

For $a,a'\in U\cap S$ and $b,b'\in V\cap S$, the edges
$$
(a,b),\quad(c,b),\quad(a',b),\quad(a',d),\quad(a',b')
$$
are joined by forcing steps. Thus one neighborhood uses a single forcing class. Whenever two such neighborhoods intersect, their open intersection contains an edge with endpoints in $S$ by density. The classes therefore agree on overlaps. Connectedness makes the class global. $\square$

An independent sample is dense almost surely by a countable basis of positive-mass open balls. Choose a seed edge from the first prefix containing an edge and orient it arbitrarily. Propagate the rule. For a requested prefix stop once every one of its edges has been forced from that seed, allowing witnesses from later samples. Finite paths for the finitely many edges are all present eventually. An edgeless requested prefix is immediate. The genuine latent orientation or its full reversal agrees with the choice, so there are no contradictions. The procedure supplies no preferred physical arrow.

**An obstruction to a stronger conclusion.** Under uniform sampling the reflection $x\mapsto e-x$ preserves the full probability law and every undirected input bit while reversing every strict comparison. For any rule using only that array, even with independent randomization, the chance of orienting the first seed edge in the latent direction is exactly one half if it must choose a direction. Pair each realization with its reflection and use the same random seed. Exactly one answer is correct. A seed exists almost surely. Thus infinite precision and infinitely many such observations cannot select an absolute arrow in this model.

Finite random graphs may have several forcing classes. In orientation_check.py, one seed forced all edges in 6 of 12 four-dimensional Lorentz samples of size 64, in 11 of 12 of size 256 and in 12 of 12 of size 512. For the four-dimensional orthant the corresponding counts were 12, 11 and 12. Across the 24 orders with 512 sites, the orientation of 351,586 edges agreed with the generating order up to a global reversal within each sample. The code uses the undirected graph for inference and the latent order only for validation. The proof gives no bound on the number of extra witnesses needed.

## 3. Identifying the cone and the duration law

Apply the tip selection of tip.md to the recovered prefix of size $N$ with, for example, $m=\lfloor\sqrt N\rfloor$. Both orientations satisfy the hypotheses, since the map $x\mapsto e-x$ reverses an interval $(0,e)$ and preserves the positive Lipschitz class. The limiting first statistic is the strictly decreasing sequence $1/\binom{2D}{D}$. The limiting second is the upper endpoint (1) in tip.md exactly for Lorentz cones. Either orientation therefore gives the same classification even if the two nonextremal statistics differ. With the stated rate, compare the absolute gap to $1/\log N$ after selecting the nearest first statistic, breaking ties toward the lower dimension and using dimension two by convention if $p_N=0$. This is a pointwise consistent test, with no uniform finite discrimination guarantee over arbitrarily small departures from the Lorentz cone.

For an almost sure version apply (2) and its proof along $N=2^j$. For example require errors less than $j^{-2}$. Expected shell proportions and normalized count fluctuations are exponentially small in $j$ up to polynomial factors, as are the Bernstein exceptions by increasing its constant. The tuple variances are $O(2^{-j/2})$. Markov and Chebyshev give summable failure probabilities. Use both orientations on the same probability-one event. This proves the claimed determination from the array and avoids any selection bias due to stopping. The recovered prefix is exactly the first $N$ points up to reversal regardless of how many witnesses were needed.

An independent characterization in scan.md uses only probabilities of requiring all $k$ rounds. For each fixed $k\ge2$ the Lorentz cone uniquely minimizes their supremum over uniform subwindows at fixed dimension, up to linear equivalence. The case $k=2$ already suffices. The local version applies to the same varying densities as this chapter. This result rules out all other proper cone shapes if one adds that minimization principle. No dynamical explanation for the principle is assumed or established.

For a positive result take linear coordinates identifying $K$ with the standard Lorentz cone. Let $\rho$ be the probability density in these coordinates. For endpoints $a,b$ write
$$
T(a,b)=\sup_\gamma\int_\gamma
\rho(x)^{1/D}\sqrt{dt^2-\|d\mathbf x\|^2},
$$
over future causal curves from $a$ to $b$. Theorem 3 of processes.md yields almost surely, uniformly on subintervals $I=(a,b)$ of $W$,
$$
\frac{R_N(\epsilon;I)}{R_N(\epsilon;W)}
\longrightarrow\frac{T(a,b)}{T(W)}
\qquad (D\ge3).
$$
Here $R_N$ is the minimal number of rounds for the indicated input-output process on that interval. For error below one half it equals the height exactly. The same height argument gives the flat two-dimensional statement and the continuous-density extension by the subdivision argument of curvature.md. For the data themselves, take endpoints in the dense sample. Their intervening sites are identified from the oriented graph. Under reversal the interval sets are unchanged, and reversing both the process and its schedule transposes the finite rank optimization, preserving its minimum. The continuous formula uses the latent coordinates to describe what the observed limit equals.

For a uniform window this ratio is
$$
\sqrt{\frac{(\Delta t)^2-\|\Delta\mathbf x\|^2}
{(\Delta t_W)^2-\|\Delta\mathbf x_W\|^2}}.
$$
For the separate qubit construction of depth.md the numerator is $\det(b-a)$ and the full-window denominator is one. The identification of dimension four needs either the data or additional premises about devices. Geometry alone does not select it.

Finally suppose two uniform models have identical laws of every finite undirected array. The countable arrays then have identical laws. Recover one orientation measurably as above and flip it with an independent fair coin. The resulting order has the original law because the uniform law is invariant under reversal. Theorem 4 of finiteclock.md gives affine equivalence. The converse follows by the change of variables formula.

## 4. Scope and prior work

The inference uses independent observations from a cone window. The interventions introduce a directed input-output distinction and the simulator definition introduces serial composition. The ordering is hidden from the reconstruction procedure. The existence of an order is part of the generating model. The observer sees pair costs and may require many observations. No experiment on physical time has been performed.

The strongest potential failure in application would be to count only terminal answers. In that situation simulated calls can often be removed, and the array in the theorem need not be available. A second failure would be correlated observations or geometry outside the cone model. A third would be a physical clock coupled differently to work. None is excluded here.

[1] M. C. Golumbic and A. N. Trenk, [Comparability invariance results](https://doi.org/10.1017/CBO9780511542985.009), background on transitive orientations. The elementary forcing argument is included above. The remaining mathematical ingredients, their literature and their assumptions appear in the named chapters. The synthesis is a candidate result for independent review.
