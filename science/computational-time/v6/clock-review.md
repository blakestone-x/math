# Two obstructions to measuring proper time by directed paths

**Internal audit and new candidate results, 20 December 2026.** The sparse directed network of [local.md](../v5/local.md) has two separate requirements. Enough sites must have neighbors. Enough opportunities must also exist for paths from a particular sender to converge on a particular receiver. The second issue can leave a nonzero lower limit on the worst clock error even when the mean degree exceeds every constant times $\log n$. Sections 2 to 5 give a proposed proof, using specified results of the earlier drafts. The claims concern a random graph experiment with a supplied geometry.

## 1. Assessment of the earlier arguments

I found no counterexample to the stated leading limits in [local.md](../v5/local.md), [critical.md](../v5/critical.md) or [lapse.md](../v5/lapse.md) under their actual assumptions. The following points matter to a publication version.

- The constant in front of the limiting time can be derived from the Laplace transform of the cone. In dimension $d$ including time, with $v_{d-1}$ the volume of the spatial unit ball, put $A=(\Gamma(d)v_{d-1})^{1/d}$. Integrating the cone sections against $e^{-\lambda s}$ gives $(A/\lambda)^d$. The zero of the growth exponent in Section 3 below is $c=\mathrm e A/d$, the constant in local.md. This normalization uses $p_n\to0$.
- The short-block branching lower bound can be based on an explicit thinning of the residual Poisson process as in Section 4. This avoids treating overlapping search regions as independent. After a failed search keep the previous endpoint. Consume the failed block completely. A subsequent fresh block still has unexposed positions and marks.
- The high-degree argument in critical.md needs the two preselected endpoint groups only on the bounded $m_n/\log n$ branch. On the large branch apply the single-endpoint comparison *before* exposing endpoint marks. After exposure, remaining sites almost surely lack precisely those incident edges being sought. The proof is sound when read as these two separate experiments. The sharp consistency argument below can also use the earlier large-range theorem on every subsequence where $m_n/\log n$ diverges.
- The variable-field receipt correction in lapse.md includes the drift divergence. Indeed at time separation $s$, a sender $y$ reaches $y+s(w+B^{-1}u)$ for $\|u\|<1$. With $F=fa/|\det B|$, pushing $F(t-s,y)$ forward and integrating over the symmetric $u$-ball gives the first-order correction $-s(\partial_t F+\nabla\cdot(Fw))$ times the ball volume. At $m_n\asymp\log n$ the neglected term $m_nr_n^2=m_n^{1+2/d}/T_n^2$ tends to zero under the earlier scale assumption. That argument cannot simply be reused at every smaller $T_n$.
- In the spherical example the vanishing of the continuum pair response in all timelike directions is already equivalent to Ricci flatness. Indeed $\mathrm{Ric}(u,u)=S/3$ for all unit timelike $u$ implies $\mathrm{Ric}=-(S/3)g$ by polynomial identity, hence $S=0$ by tracing in dimension four. The equation $(rv^2)'=0$ then selects the familiar Schwarzschild family in the chosen radial coordinates. The one-way boundary is a deterministic inequality for allowed jumps. In the shell $R/2\le r\le R$, any positive time step $s<R/(2\sqrt2)$ has $r-v(r)s>0$ and $|x'|<r+(1-v(r))s\le r$. A bounded speed prevents jumps across the entire shell from deeper inside. This is a useful consistency check. A compact slab has supplied temporal orientation, an imposed velocity field and no asymptotic exterior. Nothing here establishes an astrophysical event horizon, a singularity, dynamical gravity or an independent observation of gravitational redshift.

## 2. Necessary and sufficient conditions in the flat slab

Use the unit time slab and unit spatial torus, with independent uniform sites, future displacements obeying $0<s\le r_n$ and $|y|<s$, and independent retention probability $p_n$. Let $d\ge2$ be fixed, $p_n,r_n\to0$ positive, and write
$$
 T=(np_n)^{1/d},\qquad m=np_n r_n^d,\qquad
 \kappa=v_{d-1}/d,\qquad
 E_n=\max_{i,j}|L_n(i,j)/(cT)-\tau(i,j)|.
$$
Here $L_n$ counts retained edges in a longest path, zero if absent. The flat torus proper time $\tau$ uses the shortest spatial lift and is zero for pairs outside the causal future.

**Claim 1.** Uniform consistency $E_n\to0$ in probability holds if and only if both
$$
                 T/\log n\to\infty,\qquad
                 \kappa m-\log n\to+\infty                    \tag{1}
$$
hold. In particular a large expected degree alone is insufficient.

**Proof.** Necessity of the first condition follows from the point-to-point count in Section 3. If $T\le B\log n$ on a subsequence, select a fixed interval of strictly positive separations $0<a<b<1$ with $ABb<1$. For a prescribed pair there the connection probability tends uniformly to zero. With probability tending to one some sampled pair of this type is disconnected. For example take $\lfloor n/2\rfloor$ disjoint label pairs. A positive fraction have separation in this interval by independence of their positions. The expected fraction both in the interval and connected tends to zero, so Markov's inequality suffices without independence of their paths.

Now assume $T/\log n\to\infty$. Along a subsequence with $\kappa m-\log n$ bounded above, pass to a further limit of $\kappa m/\log n$. If the limit is less than one, isolation rules out consistency by Section 3 of critical.md. At limit one the directional isolation argument of Section 1 of lapse.md applies with
$$
                 \Lambda_n(b)=2(1-b)n e^{-\kappa m}
                       \quad(0<b<1)
$$
for large $n$. Its upper bound on $\Pr(E_n\le b)$ with any fixed margin $0<\eta<\min(b,1-b)$ is then bounded away from one. Conversely, given (1), every subsequence admits a further subsequence with limiting degree ratio one or strictly above one, including infinity. At one the lower bound of lapse.md tends to one at every fixed $0<b<1$ because $\Lambda_n(b-\eta)\to0$. Above one apply Theorem 1 of critical.md. This proves (1).

## 3. A nonzero separation threshold at logarithmic depth

Suppose now
$$
  T/\log n\longrightarrow\gamma\in(0,\infty),\qquad
  \liminf m/\log n>0,\qquad t_0=1/(A\gamma).
$$
Then $p_n=n^{-1+o(1)}$. For $\tau>t_0$ define $u(\tau)$ as the unique root in $(1/\mathrm e,1)$ of
$$
                  \mathrm e\,\tau u\log(1/u)=t_0.
$$

**Claim 2.** Conditional on two specified positions of fixed positive separation $\tau<t_0$, the communication probability tends to zero. For $\tau>t_0$,
$$
                   L_n/(cT)\longrightarrow \tau u(\tau)
                       \quad\text{in probability}.             \tag{2}
$$
This is a pointwise law. No claim is made at equality or about uniform convergence to (2) over all sampled pairs.

**Upper bounds.** Conditional on the endpoint positions, the expected number of paths with $k\ge1$ intermediate sites is at most
$$
          C_d p_n\left(\frac{cT\tau}{k}\right)^{dk}.           \tag{3}
$$
This is equation (6) of local.md. Drop range restrictions, lift the paths to straight-coordinate cones and sum over the bounded number of possible endpoint lifts. Each path travels spatial distance at most one. Every lifted proper time is at most $\tau$. A direct link costs at most $p_n$. The maximum log factor on the right excluding $C_dp_n$ is $AT\tau$, attained for real $k=cT\tau/\mathrm e$. The sum over all $k$ is bounded by $C'_d p_n(1+T)e^{AT\tau}$, using geometric decay for $k>2cT$. This also proves the bound required in Section 2 because $p_n=T^d/n$.

At $k$ near $vT\tau$ the exponential factor has log near $T\tau\lambda(v)$ with
$$
                  \lambda(v)=dv\log(c/v).
$$
It decreases strictly for $v>c/\mathrm e$. The upper root $v=cu(\tau)$ has $\gamma\tau\lambda(v)=1$. Above this root by any fixed positive amount, (3) sums to $o(1)$ by the same tail argument. For a useful separate bound over all pairs, $k\log(k/k_0)\ge k-k_0$ at $k_0=cT\tau>0$. Sum (3) for $k>k_0+(1+\delta)\log n/d$ and take a union over all $n^2$ pairs. Since $n^2p_n=n^{1+o(1)}$, for every $\eta>0$,
$$
  \Pr\left\{\max_{i,j}\big(L_n(i,j)/(cT)-\tau(i,j)\big)
                   >t_0/\mathrm e+\eta\right\}\to0 .         \tag{4}
$$
The extra endpoint edge costs only $1/(cT)$. Noncausal pairs have no paths.

## 4. Proof of the matching lower bound

For a fixed speed $v>0$ and compact range of separations in $(0,1]$ with $\inf_\tau\gamma\tau\lambda(v)>1$, we show the following. Given any fixed additive tolerance $\eta>0$, some fixed degree cutoff $D_0$ suffices to obtain, with probability tending to one, **simultaneously** for all pairs in that range with initial out-degree and terminal in-degree at least $D_0$,
$$
                      L_n/T\ge v\tau-\eta.                   \tag{5}
$$
A prescribed pair has both required degrees with probability tending to one, since each relevant end has its full eligible range eventually and mean degree at least a positive constant times $\log n$. Taking $v$ arbitrarily close to the upper root from below proves (2).

**A bounded branching experiment.** In an axial diamond of width $b=j/v$ in rescaled coordinates use intensity $1/p_n$ and retention probability $p_n$. A root precedes the diamond and all used hops must fit the range. In the independent unit-intensity offspring tree, the expected number of generation-$j$ leaves inside this diamond is $J_j(b)$ as in local.md. For every $\nu<\lambda(v)$ it exceeds $\exp(\nu b)$ for sufficiently large fixed $j$. Indeed, for increments in the strict future cone tilt by $e^{-\theta s}$ with $\theta$ just above $dv$. The tilt normalizer is $(A/\theta)^d$. The sum divided by $j$ converges to $(d/\theta,0)$, strictly inside the width-$1/v$ diamond. On a small neighborhood of the mean, reversing the tilt gives the lower log rate per width arbitrarily close to $v[d\log(A/(dv))+d]=\lambda(v)$.

Fix $0<\nu<\lambda(v)$ with the same strict margin $\inf_\tau\gamma\tau\nu>1$. Choose the block width as above. Thin the tree to a fixed intensity $1-\delta$ sufficiently close to one, then truncate the number of examined parents and retained children per root at some fixed large $K$. The bounded output $Y$ still has $\mathbb E Y>e^{\nu b}$. This follows by the factor $(1-\delta)^j$ in the mean and convergence under truncation in the finite-depth tree. One may for instance stop a breadth-first search once its budget is exceeded, assigning output zero on overflow.

This experiment can be embedded for up to $n^\beta$ roots in a single fresh diamond for every fixed $\beta<1$. After each query discard all discovered children from the pool of undiscovered sites. Conditional on the history the latter pool remains Poisson, of intensity at least $p_n^{-1}(1-p_n)^{K n^\beta}$, by successive independent marking and restriction to the queried cone regions. A new query therefore supplies Poisson child intensity at least $(1-p_n)^{K n^\beta}>1-\delta$ on its eligible region, since $p_n n^\beta\to0$. Thin further to exactly $1-\delta$, keeping the rest of the discovered points unused. This produces independent offspring experiments across roots, with distinct output sites. Undiscovered positions need never be exposed. The same argument applies in reversed time. Thus from $M\le n^\beta$ distinct roots the next block supplies at least $e^{\nu b}M$ leaves, rounded up, except with probability at most $e^{-c_1 M}$ by bounded-variable concentration, for some fixed $c_1>0$. Cap the retained number at $\lfloor n^\beta\rfloor$.

**Two fronts.** For a fixed ordered pair expose its neighborhoods by the mark-first procedure of critical.md. Reveal positions of other sites only when one incident uniform mark is at most $p_n$. For small fixed $\zeta>0$ the remaining sites dominate a Poisson sample of mean $(1-\zeta)n$ with exponentially small failure probability. Their positions and all marks that will be needed to connect to the inspected neighbors are fresh. Scale by $T'=(1-\zeta)^{1/d}T$ and apply a Lorentz boost taking a shortest-lift endpoint chord to the time axis. The new intensity is $1/p_n$. Boost norms are bounded on the chosen separation range. An axial range $R=c_2r_n T'$ is admissible for fixed small enough $c_2$ and satisfies $R^d\gtrsim\log n$, $R=o(T')$.

Set $S=R/20$. The transformed endpoint neighborhoods have diameter $O(r_n T')$. Cover each by a fixed number of cells of diameter $S/10$. With sufficiently large fixed $D_0$, select $K_0$ neighbors in a cell at each end, where $K_0$ is any fixed large integer. Use one representative per cell as the new endpoints and boost again to align their chord. This second boost has norm $1+o(1)$ and the new width is $T'\tau+O(r_nT')$. Choose $c_2$ with slack for this extra boost. Start and finish the used diamonds at distance $S$ inside the two representatives, so that the two groups are strictly comparable to their respective diamonds. The first and last seed diamonds have width $S$. Each has at least $C\log n$ sites reachable from, or able to reach, its group except with probability at most $n^{-10}$, for any desired fixed $C$ by increasing $K_0$. This uses the Poisson mean $|I_S|[1-(1-p_n)^{K_0}]/p_n$ with $|I_S|=v_{d-1}S^d/(d2^{d-1})$.

Divide the remaining axial length into equal numbers of width-$b$ diamonds from each end, leaving a gap of less than $2b$ at the center. Every required edge fits the range for large $n$. The diamonds project injectively to the torus individually since they have unscaled diameter $o(1)$. Their original coordinate time intervals are disjoint apart from boundaries by timelike ordering, also when the chord wraps in space. All are inside the slab. Use separate branching experiments from the two ends, with
$$
       1/2<\beta<\min\left(1,\inf_\tau
                    (1-\zeta)^{1/d}\gamma\tau\nu/2\right).
$$
This is possible for small $\zeta$. Each side has $T'\tau/(2b)+o(T)$ blocks, enough to reach the cap. Taking $C$ large yields failure at most $n^{-10}$ per block. Opposing final frontiers are separated in the correct order, and all cross edges fit the range. Their marks have never been queried. They fail to connect with probability at most $\exp(-p_n\lfloor n^\beta\rfloor^2)$, smaller than every negative power of $n$. A success gives at least $vT'\tau-o(T)$ edges since every short block contributes $j$ steps. Choosing $\zeta$ small and summing over $O(\log n)$ blocks and $n^2$ pairs proves (5). The failure estimates concern the joint event of available groups and failed transport. They do not condition the whole residual process on a rare degree event.

## 5. The worst error when the thresholds overlap

Assume $0<t_0<1$. Let $M_n$ be the largest of $1-t_i$ for sites of zero out-degree and $t_i$ for sites of zero in-degree, with empty maxima zero. If $\liminf\kappa m/\log n\ge1$, then
$$
                      E_n-\max(t_0,M_n)\to0
                         \quad\text{in probability}.           \tag{6}
$$
In particular $E_n\to t_0$ in probability if $\kappa m-\log n\to+\infty$. At $\kappa m=\log n+\xi+o(1)$ the limiting distribution has CDF
$$
 F(b)=\begin{cases}
 0&b<t_0,\\
 \exp[-2(1-b)e^{-\xi}]&t_0\le b\le1,\\
 1&b>1 .
 \end{cases}
$$
Convergence of probabilities is claimed at continuity points only. For instance, $d=2$, $p_n=2(\log n)^2/n$ and $r_n=1/\sqrt{2\log n}$ give a limiting atom of size $e^{-1}$ at error $1/2$. This is a prediction for the limit, without a practical convergence-rate guarantee.

**Proof.** Near-maximal disconnected pairs below $t_0$ exist by the disjoint pair argument of Section 2. The dense sample approximates the maximum loss of every isolated endpoint uniformly, giving the lower bound by $M_n-o_P(1)$ as well. The positive overshoot is bounded by (4). For separations in $[t_0+\epsilon,1]$, choose
$$
              v=c\max(1/\mathrm e,1-t_0/\tau).
$$
Then $v\tau/c\ge\tau-t_0$ and $\gamma\tau\lambda(v)>1$. For the second branch this uses $-\log(1-x)>x$ and $\mathrm e(1-x)\ge1$ at $x=t_0/\tau$. A finite cover by speed choices in (5) thus gives the required lower lengths to any fixed tolerance at high-degree pairs.

On the relevant time bulk, nonzero low-degree endpoints can move one edge toward their counterpart to reach the fixed degree cutoff with high probability, simultaneously for all pairs. Indeed, when $\kappa m/\log n\to1$ the conditional mean degrees are uniformly $(1+o(1))\log n$ by Bernstein's inequality, since each summand is at most $p_n=n^{-1+o(1)}$. Given one edge, the remaining outgoing counts of its endpoints are independent conditional on the positions. The probability both are below the cutoff is at most $n^{-2+o(1)}$. Summing the edge probabilities, $O(n\log n)$, excludes such adjacent low counts, and likewise for incoming counts. The argument applies on a slightly enlarged bulk so that the moves stay inside it. On subsequences with limiting ratio strictly above one, a binomial lower tail and a union bound suffice directly. A move changes positions by $O(r_n)$, so uniform continuity and (5) apply with vanishing loss. Smaller separations can lose at most $t_0+\epsilon$ on the negative side. This proves (6).

For fixed $0<b<1$, the expected count of zero-degree roles with loss greater than $b$ is $2(1-b)n(1-\kappa m/n)^{n-1}$. It vanishes in the supercritical case. At the critical window its factorial moments converge to those of a Poisson variable with mean $2(1-b)e^{-\xi}$. In fact for any fixed $k$ queried roles on distinct labels the one-extra-site avoidance probability is $1-k\kappa m/n+O_k(p_n m/n)$, uniformly even with overlaps. Raising it to the remaining sample count incurs log error $O_k(p_n m+m^2/n)=o(1)$, and internal edges contribute $1+O_k(p_n)$. Repeated labels for the two different roles have disjoint in and out neighborhoods and lose a factor $n$ in their count. This proves the CDF claim without assuming the earlier condition $T\gg\log n$.

## 6. Related work and disposition

The broad relationship between chain height and time has extensive precedent. [Bachmat, Theorem 1.1 and discussion](https://arxiv.org/pdf/gr-qc/0702140) explicitly describes passing from flat comparisons to curved domains by finite coverings and upper semicontinuity. [Cristina, Theorem 1](https://arxiv.org/abs/1603.09199) studies uniform causal distance convergence for Poisson sprinkling in Minkowski space. [Surya, Section 4.3](https://doi.org/10.1007/s41114-019-0023-1) places these questions in causal-set theory. The undirected soft geometric graph precedent for isolations governing connectivity is [Penrose](https://arxiv.org/abs/1311.3897). Related background on sparse paths on a line appears in [Mallein and Ramassamy](https://arxiv.org/abs/1610.04043). The geometric model here imposes a directed cone and a shrinking range, thins each eligible pair independently, and asks for errors in the full longest-path matrix.

For curved-space interpretation compare [Roy, Sinha and Surya](https://doi.org/10.1103/PhysRevD.87.044046) on small causal diamonds, [Hamilton and Lisle](https://arxiv.org/abs/gr-qc/0411060) on the Schwarzschild flow representation and the [analogue-gravity review](https://doi.org/10.1007/s41114-026-00064-9). These antecedents preclude claiming a first link between chain lengths and time or a first flow model of a horizon.

**Disposition.** The possible preprint contribution is the random-graph theory of simultaneous transmission and clock calibration. Check the two-front argument independently, especially the mark-first coupling and range accounting. The search here did not establish novelty or priority. No theorem in this note infers that nature realizes the model.
