# A sparse local communication network recovers curved proper time

**Candidate theorem.** Give each site a small neighborhood of feasible changes, with direction and shape varying from site to site. Keep random links only inside a shrinking range. Even when the fraction of feasible links kept goes to zero, a directed graph with just over logarithmic degree can recover every endpoint time separation uniformly, including which macroscopic pairs cannot signal. The clock is the number of sequential batches needed to retain independent interventions. The coefficient is explicit. A local version of the experiment has a one-way boundary and nonzero vacuum tidal curvature.

The smooth base, local transport rules, independent samples and direction of admissible change are inputs here. The theorem makes a continuum limit precise. In particular it does not derive the smooth base, the arrow, a gravitational field equation or its physical interpretation. The reconstruction of an individual record cone from mixer data is separate.

## 1. Model and result

Use a compact slab $M=[0,1]\times\mathbb T^{d-1}$, $d\ge2$, with a flat coordinate atlas for the spatial torus. Any fixed periods will do. Write $z=(t,x)$, where $t$ specifies a direction and an ordering coordinate for the construction. On $M$ take smooth data consisting of a spatial vector $w(z)$, an invertible real $(d-1)$-square matrix $B(z)$, a positive density $f$ of integral one in coordinates, and a positive multiplier $a(z)$. Assume smooth extension slightly beyond the two ends. Given two nearby sites, put $s=t'-t$ and $y=x'-x$ in the local lift. The eligibility test at the sender is
$$
  0<s\le r_n,\qquad \|B(z)(y-w(z)s)\|<s.                       \tag{1}
$$
There is a finite uniform speed bound $|y|\le C s$, so for small ranges (1) has no lift ambiguity. The rule need not be transitive. In four dimensions (1) says that a local change with scalar coordinate $s$ and three coordinates $B(y-ws)$ is positive definite in the two-component mixer representation. The field relating nearby records to one another is additional input. The test uses no geodesic distance, global order oracle or clock reading along a path.

Draw $n$ sites independently with density $f$. On each eligible ordered pair flip an independent coin of success probability $p_n a(z)$, which is below one eventually. Keep the successful links. Write
$$
 T_n=(n p_n)^{1/d},\qquad m_n=n p_n r_n^d .
$$
Assume
$$
 p_n\to0,\qquad r_n\to0,\qquad T_n/\log n\to\infty,\qquad
 m_n/\log n\to\infty.                                        \tag{2}
$$
For instance $p_n=n^{-1/2}$ and $m_n=\log n\log\log n$ work. Away from the end, expected out-degree is comparable to $m_n$ with constants depending only on the local data. With probability one the maximum degree is $O(m_n)$ eventually by binomial upper tails and a union bound. No compatibility across different sample sizes is needed.

For distinct vertices let $L_n(i,j)$ count the maximum number of edges on a directed path from $i$ to $j$, zero if there is no such path. Put $L_n(i,i)=0$. Write $v_k$ for the ordinary volume of a Euclidean unit $k$-ball. Form
$$
 \begin{split}
 c_d&=\frac{\mathrm e}{d}\big(\Gamma(d)v_{d-1}\big)^{1/d},\\
 g&=\left(\frac{fa}{|\det B|}\right)^{2/d}
       \left[-dt^2+\|B(dx-w\,dt)\|^2\right].
 \end{split}                                                 \tag{3}
$$
Let $\tau_g$ be the maximum proper time of a future causal path, with value zero for unrelated pairs. The convention is negative squared norm on timelike vectors.

**Theorem 1.** With probability one,
$$
 \max_{1\le i,j\le n}
 \left|\frac{L_n(i,j)}{c_d T_n}-\tau_g(z_i,z_j)\right|\longrightarrow0.       \tag{4}
$$
In particular any two actual sites whose limiting separation stays bounded below by a positive constant will communicate in the required direction eventually. Points with a strict spacelike margin eventually have no such path in either direction. A finite sample imposes no guarantee of exact agreement close to a null relation.

This conclusion is stable if the local eligibility set of velocities $(x'-x)/s$ is squeezed between (1) with the right side multiplied by $1\pm o(1)$ uniformly, and if the multipliers have uniform relative error $o(1)$. The same proof allows deterministic sandwiches in a common independent pair-mark coupling.

**Operational version.** For a reachable pair, keep the endpoints and all sites reachable from the first and able to reach the second. Let each site receive the parity of its immediate incoming neighbors' returned bits in this restricted graph. A round commits all inputs of a chosen batch before observing the outputs. Call each site once. Each site may retain joint private records of its input and output for a final check. Exact simulation is possible in $L_n+1$ rounds by layering. On a shorter schedule the first premature call requires an unknown independent fair return if the labs generate and record fresh bits. A verifier checks the parity equalities at the end and detects a failure with probability at least one half, also for adaptive classical schedules. Thus at smaller worst-case error the optimum is $L_n+1$. Report zero for an unreachable pair. The extra unit vanishes in (4). This rule uses fixed binary interfaces. Alternatively use the balanced passive construction of v4/mixer.md, Section 8, with ports padded to the maximum degree rather than to $n$. For a fixed alphabet the detector then needs only $O(\log m_n)$ bits. Both constructions count rounds of interaction with laboratories, allowing free auxiliary computation.

## 2. A local connection lemma

The issue in (4) is to hit two *specified* vertices despite range loss, while achieving the optimal rate all the way between them. Here are details for the flat ingredient; see also bonds.md for its unlimited-range analogue.

Use a homogeneous Poisson process of intensity $1/p$ in standard Lorentz coordinates with edge probability $p\to0$. Take endpoints at $0$ and $(T,0)$, include them as extra sites and restrict to their open diamond for all intermediates. Here $T/\log n\to\infty$, $T=O(n)$ and $\log(1/p)=O(\log n)$. Allow edges only over first-coordinate spans at most $R$, where $R^d/\log n\to\infty$. We need the lemma when $T$ is comparable to $(np)^{1/d}$. For each fixed $\epsilon>0$ there is a path with at least $(c_d-\epsilon)T$ interior vertices except with probability smaller than $n^{-A}$ for every fixed $A$, for all sufficiently large $n$. All estimates are uniform over fixed compact ranges of the comparison constants. The same statement applies after a bounded linear coordinate transformation if the range is reduced by the corresponding fixed speed factor.

**Short segments.** Fix $v<c_d$. From any vertex preceding a fresh axial diamond of a sufficiently large fixed width $b$, with all links into that diamond allowed by range, one can obtain at least $vb$ new vertices with arbitrarily high fixed probability for all small enough $p$. To see this, first remove the range bound inside the diamond. Explore children by independent thinning of the unrevealed Poisson points. After examining at most $k$ parents the child intensity on the next eligible region lies in $[(1-p)^k,1]$. Excluding the previously discovered vertices only loses a probability at most $k^2p$ for links among them up to the cutoff of $k$ discoveries or examinations. Thus for fixed cutoff the new-children process converges to the tree of independent unit-intensity Poisson offspring in each parent's future. It is enough to truncate that tree at the depth required and then a sufficiently large finite total size.

In the tree, the expected number of $j$th generation children within an axial diamond of width $b$ is
$$
 J_j(b)=\int_{\Delta_i\in K,\ (b,0)-\sum_{i=1}^j\Delta_i\in K}
          \prod_{i=1}^j d\Delta_i,
$$
where $K$ is the future Lorentz cone. For $v<u<c_d$ one has $J_j(j/u)>1$ for some large $j$. In fact exponentially tilt each increment with density proportional to $e^{-\lambda s}$ on $K$. The normalizer is $Z=\Gamma(d)v_{d-1}/\lambda^d$, and the mean is $(d/\lambda,0)$. Choose $\lambda$ just above $du$ so $Ze^d>1$. With probability tending to one the sum is within $\eta j$ of its mean, inside the diamond for small $\eta>0$. Undoing the tilt gives a lower bound $(Z e^{d-\lambda\eta})^j(1-o(1))$. Now concatenate successive diamonds of width $j/u$ in the tree, retaining generation $j$ within each block from every surviving parent. This is a supercritical Galton–Watson process. A fixed large seed diamond supplies many independent children of the initial vertex and amplifies survival as close to one as desired. Taking enough blocks absorbs the seed cost. This proves the short segment statement.

**Preventing a break at finite range.** Choose
$$
             S=\min(R/10,(\log n)^{(1+1/d)/2}).
$$
Then $S^d\gg\log n$ and $S=o(T)$. Reserve a final part of width $o(T)$ for the endpoint operation below. Divide the preceding portion into consecutive diamonds of width $S$ along the axis. At the beginning of each use a small fraction $\zeta S$ as a seed diamond. From the endpoint in the preceding block there is a direct edge to at least one seed except with probability $\exp(-v_{d-1}(\zeta S)^d/(d\,2^{d-1}))$. This follows from Poisson thinning and the exact diamond volume. Sum this probability over all blocks. A seed advances the current vertex even if every later attempt in that block fails. Within the remaining portion take successive fixed diamonds of width $b$ as above, keeping the previous endpoint after failed attempts. Reveal only edges into and within fresh diamonds. The latest endpoint is always within range since even two consecutive large blocks have combined width at most $2S$. Conditional short-block success probabilities can be made at least $1-\zeta$. There are $(1-\zeta)T/b+o(T)$ attempts. A binomial lower-tail estimate gives enough successes except with probability $e^{-c T}$, by taking $v$ close to $c_d$ and $\zeta$ small. One may stop at a missing seed and complete the concentration experiment with fresh dummy Bernoulli trials. This avoids conditioning on future successes.

**Hitting the terminal.** Build successive frontiers in fresh consecutive diamonds. From $m$ distinct reachable sites of a prior frontier the new count in a diamond of volume $V$ is Poisson with mean
$$
             (V/p)[1-(1-p)^m]\ \ge\ (1-e^{-1})V\min(m,1/p).    \tag{5}
$$
Start with one last vertex of the preceding segment. Insert a diamond of width $S$ to get at least $c S^d$ reachable sites with failure $e^{-c' S^d}$ for fixed positive constants. The target frontier size is $\lceil1/p\rceil$. If $1/p\ge(\log n)^2$, retain at most the target size. In successive sufficiently large **fixed** width diamonds, (5) gives at least twice the retained number capped at the target except with probability $\exp(-c''\min(S^d,(\log n)^2))$ at each step. Allow $\lceil\log_2\lceil1/p\rceil\rceil+1$ steps, maintaining the target once reached. The total width is $O(\log n)=o(T)$. If $1/p<(\log n)^2$, instead take this many diamonds of width $S$ and use (5) starting even from one. Failure at each step is at most $e^{-c'''S^d}$, and the width is $O(S\log\log n)=o(T)$ since $T$ is comparable to $(np)^{1/d}$. Finally a width-$S$ diamond yields at least $c S^d/p$ reachable candidates except with exponentially small failure in $S^d/p$. Their independent bonds hit the terminal except with probability $e^{-cS^d}$. The unused alignment width below $S$ can be left between the main blocks and the terminal construction. Every edge used spans at most $3S$. All failure bounds are superpolynomially small. The lemma follows.

## 3. Passing to a variable field

For a constant patch with density lower bound $f_0$, multiplier lower bound $a_0$ and an inner fixed cone with parameters $w_0,B_0$, transform displacements by
$$
             (s,y)\longmapsto(s,B_0(y-w_0s)).
$$
With a Poisson sample of intensity $(1-\zeta)n f_0$ in the patch, additionally dilate by $T_n((1-\zeta)f_0 a_0/|\det B_0|)^{1/d}$. This gives intensity $1/(p_n a_0)$ and bond probability $p_n a_0$ after thinning. A determinant-one boost takes a strictly interior chord to the axis. On chords in a compact timelike family bounded away from zero and the null directions, all changes of variables and their inverses before dilation are uniformly bounded. A time range of a constant times $r_n T_n$ in the final coordinates is thus allowed. We have exactly the previous lemma under (2). Only chords whose entire fixed-cone diamond lies inside the patch are used. For fixed conditioned endpoint sites, coupling a Poisson sample of mean $(1-\zeta)n$ from $f$ below the other $n-2$ sites fails with probability exponentially small in $n$. This proves the lower comparison for actual random endpoint pairs, uniformly by a union bound over at most $n^2$ choices. The factor $1-\zeta$ can tend to one after the limit.

**An upper comparison.** In a patch use upper bounds $f_1,a_1$ and a slightly wider constant cone $w_1,B_1$. A path staying in the patch with $k$ interior sites between two prescribed sample sites has conditional expected count at most
$$
 p_n a_1
 \left[
 \frac{c_d T_n}{k}
 \left(\frac{f_1a_1}{|\det B_1|}\right)^{1/d}
 \sqrt{s^2-\|B_1(y-w_1s)\|^2}
 \right]^{dk}.                                               \tag{6}
$$
Indeed sum over ordered distinct indices with joint density bounded by $f_1^k$, imposing $k+1$ edges. Drop the range and patch restrictions after replacing the cone. In the axial coordinates of the transformed chord of duration $l$ the integral is at most $J_k(l)\le e^{\lambda l}Z^k$ with $\lambda=dk/l$. This gives (6). No such path exists outside the comparison cone. For every fixed positive additive tolerance times $T_n$, (6) bounds the probability of exceeding the predicted count by $\exp(-c T_n)$ uniformly, summing the bound for all larger $k$ up to $n$. More precisely for $k$ beyond the threshold one has $k\log(k/k_0)\ge k-k_0$, where $k_0$ is the numerator inside the bracket. A polynomial factor for the choices is harmless. If the endpoints themselves are connected by a single edge add one to pass to edge counts.

**Continuum facts used in gluing.** The slab admits a temporal coordinate with compact spatial slices and uniformly bounded coordinate speeds. Future paths can be parametrized by $t$. In this setting causal paths with converging endpoints have uniformly convergent subsequences, extending constantly outside each time domain for compactness. A uniform limit of paths satisfying the velocity ellipsoids up to a vanishing enlargement is causal. Freeze a slightly larger ellipsoid on any short interval, average velocities by convexity and pass to the limit, then shrink to points of differentiability. Similarly the limiting length dominates the limsup of integrated local lengths. For clarity, the integrand on the allowed ellipsoid is
$$
       F_z(v)=\left(\frac{fa}{|\det B|}\right)^{1/d}
                   \sqrt{1-\|B(v-w)\|^2}.
$$
It is concave in $v$. On a fixed small time partition replace the varying ellipsoids by a common outer ellipsoid on each piece using the speed bound and uniform continuity. Its length integrand bounds the original up to a uniform additive error tending to zero. Jensen bounds the integral on each piece by the length of its averaged velocity. Send the path index to infinity, then refine the time partition. The limiting path's averaged velocities approach its derivative almost everywhere, and bounded convergence gives the assertion. Equivalently one can compare with the continuous positive-part extension of the square root on bounded velocities, with an error vanishing as the enlargement shrinks. Endpoint portions of vanishing time width contribute vanishing length.

For positive separation, a maximal causal curve exists by this compactness argument and is timelike by the local maximizing property of geodesics in convex normal neighborhoods [3]. In detail a positive-length subarc has timelike-related ends locally, and replacement by a maximizing geodesic forces the entire subarc to be timelike. Overlapping normal neighborhoods propagate the same property to the whole maximizer. The time coordinate ensures the local replacement stays in the slab. Small perturbations of the endpoints of a finite strictly timelike polygonal approximation therefore preserve near-maximal length. This gives lower semicontinuity. Together the two arguments give continuity of $\tau_g$ including at null displacements.

**Uniform lower bound.** For any fixed positive tolerance the endpoint pairs with separation at least that tolerance form a compact set. At each pair approximate a maximizing timelike path by finitely many short chords. Choose small patches and constant ellipsoids strictly inside the local ellipsoids throughout each patch. The chords remain strictly timelike in the smaller cones and their entire inner diamonds fit. To arrange this, use the positive timelike margin along the smooth path, take patch diameters going to zero, and chord widths a sufficiently small fixed fraction of the patch diameter. Shrink the cones by a factor tending to one more slowly than the variation on the patch. The sum of frozen chord lengths with local lower density factors approaches the path length by continuity. Allow sufficiently small open neighborhoods for every intermediate vertex and for the two endpoints. All choices in their closures still work to the prescribed accuracy, with a positive margin. By compactness only finitely many such lists are needed. Intermediate neighborhoods all contain sample points eventually, by exponential bounds. The lower comparison holds for **every** sample pair in these adjacent neighborhoods. Thus one can choose the intermediate sites after seeing the graph, and join the paths without any independence assumption between adjoining comparisons.

**Uniform upper bound.** Divide the slab into a fixed number of time slices of width at most $\Delta$. In each slice the portion of a directed path lies in a patch of diameter $O(\Delta)$, using a finite spatial cover with enlarged patches. Ignore at most one crossing edge per division. Use (6) within each patch from first to last site, with arbitrarily small fixed additive tolerances. Join these sites by chords and include every crossing edge as its own straight segment. The resulting polygon has uniformly bounded speed. Its velocities satisfy the true ellipsoids widened by $o_{\Delta}(1)+o_n(1)$, and the sum in the upper bound divided by $c_d T_n$ is at most its length in these widened cones up to a vanishing additive error as the mesh shrinks. This follows from uniform continuity of the positive-part extension just described. For each of a countable sequence of meshes all patch comparisons hold eventually almost surely by the summable bounds. If uniform convergence from above failed, take a subsequence of offending endpoints converging by compactness, and use successively finer meshes with total additive tolerance going to zero on a further subsequence. The preceding semicontinuity argument gives a causal limit with length exceeding $\tau_g$, a contradiction. A pair outside the closed causal relation cannot be a limit of connected pairs by the same polygon compactness argument. This finishes (4).

## 4. How sparse is possible?

Uniform recovery for all endpoint pairs fails if $p_n\to0$, $r_n\to0$ and $m_n=o(\log n)$. Consider a small fixed early open set and a late one such that every pair across them has separation at least $b>0$. Both contain linearly many sites eventually. For all early sites the number of eligible neighbors is at most $C(n r_n^d+\log n)$ eventually, by conditional binomial tails and a union bound. Given all positions, each early site has probability at least
$$
              \exp[-C'(m_n+p_n\log n)]=n^{-o(1)}
$$
of having no outgoing edge. These events use disjoint directed coins across senders, so at least one early site is isolated in the outgoing direction eventually almost surely. This rules out (4) and any uniform recovery by actual transmission. The supplement critical.md establishes the sharp leading constant in probability and derives the critical error distribution in a flat slab.

The total number of retained edges under the example following (2) is $O(n\log n\log\log n)$ almost surely. No fraction bounded away from zero of all comparable pairs is needed. A graph with still fewer links may support statistical recovery from selected windows even when it cannot transmit between arbitrary endpoints, as shown in bonds.md.

## 5. A one-way boundary with tidal gravity

Here is a concrete four-dimensional specialization. Take constant $fa=1$ (rescale the positive constant $a$ to accommodate the coordinate volume), $B=I$, and a stationary radial drift $w=-v(r)\hat r$ in a Euclidean annulus in a sufficiently large spatial torus, where $r=|x|>0$. Extend the field smoothly away from a closed subannulus. The limit has line element
$$
      g=-dt^2+(dr+v(r)dt)^2+r^2d\Omega^2.                    \tag{7}
$$
This is a familiar form of a spherical metric [4]. There is a simple way to select the vacuum profile *within this restricted architecture*. Suppose the local two-site comparability response of gravity.md, equation (5), vanishes in every timelike direction in the limiting geometry. With signature $(-,+,+,+)$, that condition is $\mathrm{Ric}(u,u)=S/3$ on the unit timelike hyperboloid. By homogeneity and polarization $\mathrm{Ric}=-(S/3)g$, and tracing gives $S=0$, hence vacuum Ricci flatness. The test is an additional equilibrium principle applied to the continuum order. At constant $fa$ the sampling measure is proportional to the volume of (7) here because the coordinate determinant in Cartesian coordinates is $-1$ and $f$ is chosen constant. The relevant pair probability concerns comparability in the limiting order, not a raw Bernoulli edge.

Write $F=1-v^2$. Where $F\ne0$, a local change $dT=dt-(v/F)dr$ diagonalizes (7) to $-F dT^2+dr^2/F+r^2d\Omega^2$. Direct contraction gives the mixed Einstein tensor
$$
    G^T{}_T=G^r{}_r=\frac{rF'+F-1}{r^2},\qquad
    G^\theta{}_\theta=G^\phi{}_\phi=F''/2+F'/r .
$$
These formulas extend in the regular coordinates because the two radial-time eigenvalues coincide. They also hold on an open set $F=0$ by perturbing the constant profile there. The constraint is therefore $(rv^2)'=0$, and conversely it kills both entries. On a connected region with inward drift,
$$
                      v(r)=\sqrt{R/r},\qquad R\ge0 .
$$
The positive family is Schwarzschild in ingoing Painlevé–Gullstrand coordinates. Its curvature square is $12R^2/r^6$ even though the Ricci tensor vanishes. For example the sectional-curvature contraction in diagonal coordinates gives $F''{}^2+4(F'/r)^2+4((1-F)/r^2)^2$, extending across $F=0$. The result selects a family, not a mass or a source. The outward sign also solves the vacuum equations without the inward convention.

**A finite-graph prediction.** Suppose $R>0$ and the chosen profile holds throughout $R/2\le r\le 3R/2$. At any sender in $[R/2,R]$ a link of small enough width has
$$
 |x'| \le |r-v(r)s|+\|y+v(r)\hat r s\| < r-v(r)s+s\le r .
$$
Uniform smallness follows from bounded $v$ on the shell. A jump from below $R/2$ cannot cross $R$ directly by the global speed bound. Consequently **no retained path starting at $r\le R$ can escape the sphere** once the range is small enough, regardless of the random deletions. Strictly outside it the maximal radial outward velocity is $1-\sqrt{R/r}>0$, and any strictly slower outward timelike segment of fixed positive extent in the shell is attained asymptotically between nearby sites by (4). These are local one-way and redshift properties, even with a regular core. This construction makes no assertion about an astrophysical singularity or an event horizon defined relative to future infinity in the compact slab.

## 6. What is observable?

An observer given the directed network can compute all the $L_n$ without coordinates. A common unit may be set by any reference pair with positive limiting separation. By (4) and continuity this gives all ratios for sequences of vertices tending to prescribed points. To estimate curvature use eleven marked sequences that in the limit form the generic small configuration in gravity.md, Section 9. At each fixed configuration scale first take the graph limit, then shrink the configuration. Equivalently along a sufficiently slow diagonal choose sites so that errors in squared times are $o(h^4)$ as the scale $h$ decreases. The latter condition is stronger than mere pointwise consistency at a fixed scale. The theorem gives no practical finite-size rate for that diagonal. Theorem 4 of gravity.md also reduces the required external labels to one center and four suitable fixed timelike references in a normal neighborhood.

The physical ambiguity has an exact form. In local coordinates $\sqrt{|\det g|}=fa$. If the feasible cones are fixed, only the product of sampling density and link activity determines this clock. Doubling the emission density while halving the link probability at the same place preserves (3), subject to normalizing the densities. Thus access to the clock alone cannot separate those microscopic causes. Independent access to event counts can.

## Sources and limits

The short-block proof uses the sparse path method developed in bonds.md. Longest-chain clocks have a long history. See [1] S. Surya, [The causal set approach to quantum gravity](https://doi.org/10.1007/s41114-019-0023-1), Section 4.3, and [2] J. Cristina, [Minkowski space is locally the Noldus limit of a Poisson process causet](https://arxiv.org/abs/1603.09199). The standard local geodesic property used in Section 3 can be found in [3] B. O'Neill, *Semi-Riemannian Geometry with Applications to Relativity*, Chapter 10. For the physical interpretation of (7) see [4] A. Hamilton and J. Lisle, [The river model of black holes](https://arxiv.org/abs/gr-qc/0411060). The pair response used in Section 5 is from [5] M. Roy, D. Sinha and S. Surya, [The Discrete Geometry of a Small Causal Diamond](https://arxiv.org/abs/1212.0631), with coefficients given in the companion note. No prior work is claimed to verify the new sparse, finite-range theorem.
