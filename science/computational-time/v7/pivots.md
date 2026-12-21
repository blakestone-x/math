# Almost every vertex is compulsory or almost none are

**Candidate theorem.** Consider independent forward edges of probability $q$ on a root and $N$ ordered arrivals. Fix a target of $j$ edges from the root, ending anywhere. An arrival is *pivotal* if the graph reaches that target and deleting this vertex and all incident edges makes the target impossible. The root is excluded. Let $P_j$ count pivotal arrivals.

Take $q\to0$, $T=Nq\to\infty$, $j\to\infty$, with
$$
  \mathrm eT-j-\tfrac32\log j\to x\in\mathbb R,\qquad
               \log(1/q)/\sqrt j\to b\in(0,\infty).
$$
As in the [critical-window proof](../v6/critical-window.md), write $Q(b)$ for the probability that a standard unit Brownian excursion stays below $b$, and $G$ for the limiting survival function of the unrestricted centered tree minimum. Put
$$
                s=x+\log Q(b),\qquad \gamma=-G'(s)>0.
$$
Then
$$
                    P_j/j\ \Rightarrow\ \mathrm{Bernoulli}(\gamma).       \tag{1}
$$
Conditional on reaching the target, the parameter becomes $\gamma/(1-G(s))$. Thus, among successful graphs, the proportion of a length-$j$ path shared by **all** such paths has a two-point limit. This is about the actual graph, including all possible alternative edges. A single chosen spanning tree would give a different deletion experiment.

There is also a trajectory law using only the ordered graph. Rank earlier reachable vertices in decreasing order of their maximum depth from the root, breaking ties by earlier arrival. For a pivotal arrival $i$ let $I_i$ be the best rank connected into it. With $\Pi_i$ the indicator of pivotality, omit zero terms from the next sum. As random finite measures,
$$
  \frac1j\sum_{i=1}^N\Pi_i\,\delta_{(i/N,\,\log I_i/\sqrt j)}
       \ \Rightarrow\ B\int_0^1\delta_{(u,\mathcal E_b(u))}\,du,       \tag{2}
$$
where $B$ is Bernoulli with parameter $\gamma$ and $\mathcal E_b$ is an independent standard excursion conditioned on maximum at most $b$. We derive (2) by comparing an exact deletion identity with an upper bound based on all surviving trajectories. The matching constants eliminate the need to assume uniqueness of the winning path.

## 1. Expected pivotal mass from the first arrival

Write $r_N$ for the probability of reaching length $j$ with $N$ arrivals at the same $q$. Deleting any one fixed arrival gives exactly the $(N-1)$-arrival law. Consequently
$$
               \mathbb E\Pi_i=r_N-r_{N-1}\quad(1\le i\le N).
$$
Condition on the edge from the root to the first arrival. Without it that arrival is unreachable. With it the state is two vertices of depths zero and one. Let $r_*$ be the success probability from these two initial vertices with $N-1$ subsequent arrivals. We have the exact identity
$$
                     (r_N-r_{N-1})/q=r_*-r_{N-1}.                 \tag{3}
$$

We use the [ranked Yule coupling and two barriers](../v6/critical-window.md) and the [joint restricted minimum result](../v6/race.md), including the [weighted cutoff](../v6/prefix.md). These are dependencies of the argument. They give $1-r_{N-1}\to G(s)$ and
$$
                             1-r_*\to G(s)G(s+1).
$$
For the latter, start two independent full trees at time zero with initial generations zero and one, marking against their combined ranks. The expected number of possible competitors in the lower-barrier argument increases by at most a factor $1+\mathrm e$ since shifting initial generation by one costs $\mathrm e$ in the exponential counting estimate. The upper-barrier argument still counts at most $N-1$ new marked births and uses fresh full descendants. The two fixed starting positions are below both barriers. The full-tree tests have independent outcomes, with target generations $j,j-1$ and centered deadlines tending to $x,x+1$, respectively. A fixed additive change of the barrier does not affect its limiting ratio to $\sqrt j$. The same deadline comparison applies since $Nq^2\to0$.

For clarity the full-tree identity relating these constants is
$$
      G(z)=\int_0^\infty e^{-t}G(z-\mathrm e t)G(z+1-\mathrm e t)\,dt .
$$
This follows by splitting the unrestricted tree at its first birth and using bounded convergence on the centered generation-$j$ and generation-$(j-1)$ minima. Changing variables and differentiating yields $\mathrm e G'(z)=G(z)G(z+1)-G(z)$. In particular,
$$
      (r_N-r_{N-1})/q\longrightarrow \mathrm e\gamma,\qquad
                         \mathbb E P_j/j\longrightarrow\gamma .    \tag{4}
$$
This step uses an exact first-edge identity, avoiding differentiation of an unknown error term in a distributional limit.

## 2. Which trajectories can contain a pivotal vertex?

The Yule coupling picks one best incoming edge at each reachable arrival. Fill in the unused edges according to the graph law conditional on that choice, with lower-ranked and unreachable predecessors tested independently. The chosen paths are genuine graph paths. Call the chosen paths to every marked generation-$j$ particle by the final arrival the successful genealogies. There is at least one exactly when the graph succeeds. Any pivotal vertex lies on **every** successful genealogy. The converse need not hold.

Write $V_k=\mathrm e X_k-k$ for the position at generation $k$ on such a genealogy with birth times $X_k$. Its trajectory is $f(t)=V_{\lfloor jt\rfloor}/\sqrt j$. For any fixed Borel set $A$ of trajectories whose boundary has zero excursion probability, let $a$ be its probability under $\mathcal E_b$. The chance of **no** successful genealogy in $A$ tends to
$$
                                G(s+\log a),                      \tag{5}
$$
with value one at $a=0$. Indeed [the early-birth set comparison](../v6/race.md) sandwiches the marked particles between full particles under barriers $(1\pm\epsilon)\log(1/q)$ at deterministic deadlines $T\pm o(1)$. Restrict those sets to $A$ and use the trajectory minimum comparison, then send $\epsilon$ to zero. This works for every fixed finite union of cells. The required trajectory transform follows from [Chen, Madaule and Mallein](https://arxiv.org/abs/1507.04506), with the preceding supplement addressing infinite offspring.

We need three uniform controls. In the following estimates the exceptional event can have probability $o(j^{-3})$. First, if birth $k$ on a successful genealogy is arrival $i$, then
$$
     |X_k-iq|\le1,\qquad
                |V_k-\log I_i|\le C\log j .                       \tag{6}
$$
Here $I_i$ is defined for every reachable arrival by the same ranking rule. The first inequality follows from the maximal variance bound $Nq^2$ on all combined arrival times. For the second, bin $\log I_i$ in $[l,l+1)$ with integer $0\le l\le\log N=O(\sqrt j)$. If $V_k<l-D\log j$, at least $e^l$ full particles of generations at least $k-1$ must have appeared by $(k+l-D\log j)/\mathrm e$. A negative deadline is impossible. For a nonnegative deadline the expected count is at most $C_0 e^l j^{-D}$ by the full-tree first moment. Sum Markov bounds over $k,l$.

Conversely, marked births whose parent has rank below $e^{l+1}$ occur at total rate at most $e^{l+1}$. For one such birth through $T+1$ with $V_k>l+D\log j$, $k\le j$, the expected number of full generation-$j$ descendants by $T+1$ is at most $C_1 j^{3/2-D}e^{-l}$ by conditioning at birth. Count the particle itself if $k=j$. Summing over the expected number of candidate births and all $l$ proves (6), for example with $D=12$ and a slightly larger $C$. These arguments use no conditioning on final success.

Second, simultaneously over successful genealogies and all $k,k'$,
$$
 |V_k-V_{k'}|\le C_2\big(\sqrt{|k-k'|\log j}+\log j\big).          \tag{7}
$$
For the full generation-$j$ particles born by $T+1$, the expected number violating this bound is at most $C_3 j^{3/2}$ times its violation probability for a walk with steps distributed as a rate-one exponential minus one. This is the exponential many-to-one identity of [the prefix argument](../v6/prefix.md), using $e^{V_j}\le C_3j^{3/2}$. For this walk the log moment generating function of one step is $-t-\log(1-t)\le2t^2$ on $|t|\le1/2$. The exponential Markov inequality in both directions bounds a displacement of magnitude at least $z$ over $d$ steps by $2\exp[-c\min(z^2/d,z)]$. Take $C_2$ large and sum over at most $(j+1)^2$ pairs.

Third, at a fixed $u\in(0,1)$ take the slot window
$$
    W_j(u)=\{i:|i/N-u|\le w_j/(2j)\},\qquad w_j=(\log j)^2.
$$
Write $Z_j(u)=w_j^{-1}\sum_{i\in W_j(u)}\Pi_i$. Uniformly over all windows, $Z_j(u)\le1+o(1)$ on the good event. Indeed for two births $d$ generations apart in the window, (6) and (7) imply
$$
      d\le (\mathrm e T/j)w_j+O(1)+C_2(\sqrt{d\log j}+\log j).
$$
Hence $d\le(1+o(1))w_j$. Every pivot lies on any successful genealogy. Also, if a pivot $i$ is in this window then on **each** successful genealogy its generation $k$ obeys $|k-uj|=O(\sqrt j)$ by (6), since $I_i\le N$. Using (7) again gives
$$
                 |f(u)-\log I_i/\sqrt j|=o(1) .                 \tag{8}
$$
These errors are deterministic uniform bounds on the good event. Off it $Z_j(u)\le j/w_j$, so discarding the event costs $o(1)$ in expectation. By (4), $\mathbb E Z_j(u)\to\gamma$ at each interior $u$.

## 3. Saturation of the bound

At an interior $u$, partition possible values of $f(u)$ into a finite grid of intervals with mesh $\eta$ on $[0,b]$, extending the end intervals to infinity in their respective directions. Let $a_l$ be the corresponding probabilities under $\mathcal E_b$. The interior coordinate distribution has a density by the killed heat kernel representation. By (5), the probability that cell $l$ is the **only occupied cell** among successful genealogies tends to
$$
                         G(s+\log(1-a_l))-G(s).                 \tag{9}
$$
A cell is occupied if at least one successful genealogy has that value. As $\eta\downarrow0$, the largest $a_l$ tends to zero, so the sum in (9) tends to $\gamma$. More precisely the summands are $\gamma a_l+o(a_l)$ uniformly as the mesh shrinks.

For a fixed grid, the chance of any successful value within a vanishing distance of a grid boundary tends to zero. Bound that chance first with a fixed small band by (5), then shrink the band. Therefore (8) implies that a positive $Z_j(u)$ requires exactly one occupied cell except on an event of vanishing probability. Since $Z_j(u)\le1+o(1)$ on the good event, and its expectation tends to $\gamma$, it follows that
$$
  \lim_{\eta\downarrow0}\limsup_{j\to\infty}
    \mathbb E\big|Z_j(u)-\mathbf1_{\{\text{one occupied cell at }u\}}\big|=0 .
$$
The upper comparison using chosen genealogies has become tight even though the actual graph can have additional paths.

Take finitely many interior coordinates. Partition by the vector of their cells. Exactly one occupied vector implies exactly one occupied marginal cell at each coordinate. Both probabilities tend to $\gamma$ in the same iterated limit, by (9) applied to the vector and to the marginal. Their events therefore coincide up to vanishing probability. The vector probabilities in (9) also show that, on that event, the coordinates have limiting distribution $\mathcal E_b$ on the chosen times. The extreme intervals cause no difficulty since all successful values lie within $o(1)$ of $[0,b]$ by (6).

Consequently for any bounded continuous $g$ on $[0,1]\times[0,b+1]$, the local sums
$$
      w_j^{-1}\sum_{i\in W_j(u)}\Pi_i\,g(i/N,\log I_i/\sqrt j)
$$
converge in finite-dimensional laws jointly over test functions and interior times to $B g(u,\mathcal E_b(u))$. This follows by uniform continuity, (8), and the common cell event. To integrate over $u$, set all sums to zero on the exceptional event of Section 2. The remaining sums are bounded uniformly. Every joint moment of the integrals converges by integrating the corresponding finite-dimensional moments and using dominated convergence. These moments determine their bounded laws. Integrating a window gives weight $1/j$ to every pivot except in the two end strips, whose combined omitted mass is $O(w_j/j)$ by the uniform window count. Removing the exceptional-event truncation changes the laws by $o(1)$ in total variation. This proves (2) by testing random measures on a compact space. Taking $g=1$ gives (1). Since $P_j=0$ upon failure, conditioning the limit on success gives the stated conditional parameter.

## 4. A single extra head recovers the excursion marginal

Replace the probability into one slot $i$ by $p>q$ with $\log(1/p)/\sqrt j\to a\in(0,b)$. Write $G_i(p)$ for the success probability gained over deleting that slot, now indexing by the arrival itself. Let $G_1(p)$ be the gain at the first slot. The exact formula (1) of [the finite calculation](finite-placement.md) has a direct interpretation here. In the original homogeneous graph, conditional on the slot being pivotal, the distribution of $I_i$ has weights proportional to $q(1-q)^{r-1} b_r$. Indeed one can keep all old edges while inserting the vertex at rank $r$, and the difference of the success indicators is precisely pivotality. Lower-ranked incoming connections cannot affect that vertex's best depth. Thus
$$
   \frac{G_i(p)}{G_1(p)}=
    \mathbb E\left[\left(\frac{1-p}{1-q}\right)^{I_i-1}
                         \ \middle|\ \Pi_i=1\right].
$$
Averaging over the slots of $W_j(u)$ amounts to averaging the weighted local pivotal sum divided by $\mathbb E Z_j(u)$, since each slot has the same pivotal probability. The weight converges uniformly to one on $\log I_i/\sqrt j\le a-\epsilon$ and to zero on $\log I_i/\sqrt j\ge a+\epsilon$. The intermediate band has negligible limiting mass as $\epsilon\downarrow0$. The local limit therefore gives
$$
   \frac1{|W_j(u)|}\sum_{i\in W_j(u)}\frac{G_i(p)}{G_1(p)}
                  \longrightarrow \Pr(\mathcal E_b(u)\le a).
$$
This prediction concerns an average over a vanishing relative window with many arrivals. No exact-slot limit or convergence rate is asserted. Unlike a formal derivative of a fixed-width limit, the argument compares the effects of single insertions before taking the limit. It has no dependence on the proposed many-layer approximation.

## 5. Direct deletion tests

A [separate diagnostic](pivot_check.py) enumerates all six-vertex graphs. At $q=1/2$ it checks the equal pivotal probabilities and the rank formula for $p=3/4$ at all slots and thresholds, reweighting every possible pattern of edges into the test slot. It also checks 163,840 individual vertex deletions against a faster rule.

For that rule compute the maximum depth $d_u$ from the root and the longest path length $r_v$ from each vertex to an arbitrary endpoint. Slot $i$ can be avoided if some earlier vertex reaches the target, or if there is an edge $u\to v$ with $u<i<v$, $u$ reachable and $d_u+1+r_v\ge j$. This exhausts paths avoiding $i$, since an ordered path continuing past the slot must cross it in one jump. A sweep of the resulting open intervals identifies all pivotal vertices on a successful graph in linear time in its size.

Three independent-edge simulations at $b\approx0.8$ and $x\approx3.3$ give the following counts.

| Arrivals | Target | Graphs | Successful | At most 20% pivotal | Between | At least 80% pivotal |
|---:|---:|---:|---:|---:|---:|---:|
| 590 | 24 | 3,000 | 860 | 334 | 373 | 153 |
| 3,898 | 44 | 900 | 202 | 91 | 80 | 31 |
| 31,187 | 75 | 240 | 63 | 29 | 17 | 17 |

The last three columns count only successful graphs, with percentages relative to the target length. Even in the largest setting 17 of 63 successful graphs fall in the middle. This is an asymptotic proposal with no estimated rate. The data do not justify an all-or-none approximation at these sizes.
