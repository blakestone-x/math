# Appendix 1. What can a clock learn from its past?

A computation forks. One branch performs 100 elementary steps, the other 50. At the last step they join. A designer who knows the whole computation can schedule all steps to last between one and two ticks, with the two branches ending together. A clock built only from the dependencies already encountered faces a different problem. At step 49 the branches have indistinguishable histories. If each link advances the clock by at least one tick, a single timestamp at reunion must put at least **51 ticks on the short branch’s last link**. This gap persists even if clocks can inspect arbitrarily large pasts.

## Model and three observables

Take a finite partial order of dependencies. Its Hasse diagram retains a directed link $u\to v$ exactly when $u<v$ and there is no intervening event. This is an explicit modeling choice. A wire that bypasses intermediate dependencies is lost if we keep only the order. A route is a sequence of links, with length measured in links. We assume no manifold, metric, speed, or embedding. Directed precedence, distinguishable events, the choice of elementary links and, where specified, a least event $o$ are inputs. In particular, this starting point already includes an order of dependence.

* A counter carried along a route $P$ can record $\ell(P)$ by incrementing on each link. Its record is additive under concatenation. Two routes may arrive with different records.
* The interval height $D(x,y)$ is the maximum of $\ell(P)$ over routes from $x$ to $y$, with $D(x,x)=0$. For $x\le y\le z$, concatenating maximizers gives $D(x,z)\ge D(x,y)+D(y,z)$. Equality holds precisely when some maximizing route from $x$ to $z$ passes through $y$. A longer subroute could otherwise replace the allegedly maximizing segment.
* An event clock gives one real number $T(v)$ per event. Every route from $x$ to $y$ integrates its link differences to $T(y)-T(x)$ by cancellation. For an order rooted at a least event $o$, the depth $h(v)=D(o,v)$ is an event clock with $h(o)=0$ and $h(v)=1+\max_{u\to v}h(u)$. All its link jumps are at least one. Any clock with $T(o)=0$ and jumps at least one dominates $h$, by summing along a longest route. Thus depth is the unique pointwise least such clock.

If a route clock gives the height of its own endpoint interval for **every** route, every single link must count one. By additivity it counts route length. The desired equality holds exactly when all saturated chains in each interval have equal length, the Jordan–Dedekind condition. For a rooted order this is also equivalent to $h(v)-h(u)=1$ on every link. Indeed a route from $o$ to $u$ followed by $u\to v$ must then have length $h(v)$, and the converse follows by summation. In that case $D(x,y)=h(y)-h(x)$ for every comparable pair.

The five-event order with routes $o\to a\to z$ and $o\to b\to c\to z$ refutes universal equality. Height from $o$ to $z$ is three, while the route through $a$ counts two. Depth jumps by two on $a\to z$, even though $D(a,z)=1$. Any common endpoint reading approximating both route counts has absolute error at least $1/2$ on one route. Replacing the two lengths by $p,q\ge2$ gives the sharp error $|p-q|/2$ at that reunion by the midpoint rule.

Without a least event even equal lengths within each interval need not give a global unit clock. Take links $a\to b\to c$, $d\to c$, $d\to e$, $a\to e$. Every comparable pair has a unique route. Unit jumps through $c$ imply $T(d)=T(a)+1$, while the links into $e$ imply $T(d)=T(a)$.

## Which assumptions identify depth?

Dependence on the past, order invariance, concatenation of differences and agreement with a unit counter on isolated chains do not pick a unique rule. For each $\gamma\ge0$ set $T_\gamma(o)=0$ and

$$
T_\gamma(v)=1+\max_{u\to v} T_\gamma(u)
 +\gamma\,\mathbf{1}\{\text{at least two incoming links at }v\}.
$$

All these rules use the same kind of incoming messages, and all agree on chains. On the diamond of two length-two routes they read $2+\gamma$ at reunion. Attaching a separate length-two branch to the root produces two events of equal depth and different readings when $\gamma>0$. Even an arbitrary relabeling of depth cannot reproduce those readings.

One additional principle suffices in the model of clocks updated by a symmetric function $F$ of a nonempty finite multiset of predecessor readings. Require $F(\{t\})=t+1$, monotonicity under increasing any one input, monotonicity under adding an input, and neutrality under duplicating an existing input. If the largest input is $M$, retaining only one maximum gives the lower bound $M+1$. Increasing all inputs to $M$ and deleting duplicates gives the upper bound $M+1$. Hence the update is exactly the depth recursion. The neutrality axiom rules out a cost for joining duplicate inputs. Such a cost is a dynamical question. The dependency order by itself supplies no empirical answer.

## A sharp bound for clocks based on past information

Fix an integer $H\ge2$ and a real $K\ge1$. Consider all finite rooted orders of height at most $H$ admitting a real assignment $S$ with $S(o)=0$ and

$$
1\le S(v)-S(u)\le K\qquad(u\to v).
$$

Call this a *planned* assignment because it may use the entire order. No duration data are given to the clock. A *past-based* assignment fixes $T(o)=0$ and a reading at $v$ determined solely by the isomorphism type of its principal past $\{x:x\le v\}$, with its induced order. The rule may know $H,K$ and have unlimited memory. It has no labels distinguishing identical pasts, future links or external schedule. Assume a minimum increase of one per link to fix the scale. This stipulates a positive minimum progress per dependency. It does not derive that minimum from physics.

**Theorem.** Among past-based rules on this class, the smallest possible worst jump on a single link is

$$
B^*(H,K)=H-\max\{2,\lceil H/K\rceil\}+1 .
$$

Depth attains this optimum. Optimality under this criterion does not assert uniqueness.

**Upper bound.** For a link $u\to v$ put $d=h(v)$. If $d=1$, the jump is one. If $d\ge2$, $u$ cannot be the least element, because a longer chain would intervene on the link. Hence $h(u)\ge1$. A longest route to $v$ and a longest route to $u$ followed by this link give

$$
d\le S(v)\le K(h(u)+1).
$$

Consequently $h(v)-h(u)\le d-\max\{2,\lceil d/K\rceil\}+1$. This bound is nondecreasing in $d$, since the ceiling increases by at most one per unit increase of $d$. Setting $d=H$ gives the claim.

**Lower bound.** Set $m=\max\{2,\lceil H/K\rceil\}$. Take two internally disjoint chains of lengths $H$ and $m$ sharing just their root and sink $z$. Both lengths are at least two, so all indicated steps are covers. A planned assignment uses steps $1$ and $H/m\le K$, respectively. Let $x,y$ be the vertices $m-1$ links from the root on the long and short branches. The two principal pasts are identical as orders. Thus $T(x)=T(y)$. Along the long branch, $T(z)-T(x)\ge H-m+1$. The same difference must be charged to the single link $y\to z$. This proves equality. The proof works even when identical pasts only have to agree within each individual graph.

**Consequences.** For every fixed $K>1$ the optimum grows as $(1-1/K)H+O(1)$. Even orders admitting nearly uniform planned jumps can force arbitrarily large jumps in past-based clocks. If readings are randomized, have finite expectations, respect the minimum jump almost surely and have the same marginal distribution on isomorphic pasts, the expected short final jump satisfies the same lower bound. Apply the proof to the mean readings. The deterministic upper bound still applies.

A limited view ahead cannot remove the obstruction. Suppose a clock sees the induced order on its full past together with all vertices reachable from it in at most $r$ forward links, with no information about links leaving this view. For $0\le r\le m-1$, compare the two vertices $m-1-r$ links from the root. If distinct, each view is the same marked chain ending just before reunion. If they coincide, their readings agree automatically. At least $H-m+1+r$ ticks remain on the long branch, and the short branch has $r+1$ links left. Some jump is therefore at least $1+(H-m)/(r+1)$. This is a lower bound for this specific information model.

## Testing a proposed clock on a finite family

For planned clocks use the directed cover graph itself. To require a common past-based rule on a finite family, take the disjoint union of its cover graphs and identify all vertices of isomorphic principal past. Retain **every original link** between classes, even when another route now connects its endpoints. The quotient is acyclic since past cardinality increases strictly. Labelings of this quotient are exactly the rules on the observed past types. In the rooted case all roots are identified and the resulting labels may be shifted to start at zero.

For either graph, traverse each simple undirected cycle $C$ in either direction. Let $f_C,b_C$ count the links traversed with and against the arrows. Acyclicity makes both positive. The least real upper bound $B\ge1$ compatible with unit minimum jumps is

$$
\max\!\left(\{1\}\cup
 \left\{\max(f_C/b_C,b_C/f_C): C\text{ a simple cycle}\right\}\right).
$$

**Proof.** Positive and negative increments around any cycle must cancel, so $f_C\le B b_C$ and $b_C\le B f_C$. For sufficiency replace each $u\to v$ by arcs $u\to v$ of cost $B$ and $v\to u$ of cost $-1$. Each directed simple cycle has nonnegative cost by the bounds, including the two-arc reversal of cost $B-1$. Any closed walk splits into such cycles. Add a source with zero-cost arcs to every vertex. Shortest path costs are finite since cycles can be deleted without increasing cost. The two inequalities for shortest path costs on the paired arcs give exactly $1\le T(v)-T(u)\le B$. At $B=1$ this recovers the balanced-cycle criterion for a unit rank. On the two-branch example the planned bound is $H/m$. Identifying matching prefixes gives the larger bound $H-m+1$.

## Interpretation and checks

The theorem addresses synchronization of a **single event reading** with bounded progress. A physical clock may retain its own history at reunion. Route-dependent accumulated duration is compatible with every counterexample here. A longest-chain separation also remains viable as an extremal quantity. Recovering physical duration would require an independently specified clock process and a demonstrated correspondence between its readings and the chosen statistic. No geometry entered the proofs. No metric of spacetime, continuum limit, clock frequency in seconds or explanation of the direction of dependence follows from them.

The companion script `foundations_check.py` uses exact integer difference constraints after clearing denominators. It checked the upper bound for 22,023 feasible order-and-$K$ pairs out of 5,231 rooted orders in fixed topological numbering on 2 through 7 vertices, each tested at five values of $K$. It checked 780 two-branch examples with $2\le m\le H\le40$ before and after identifying matching pasts, testing feasibility at the stated optimum and infeasibility 0.001 below. These are finite consistency checks. The proofs cover arbitrary finite sizes.

## Prior results and scope of the contribution

* [P. Hell and J. Nešetřil, *Universality of directed graphs of a given height* (1989), Proposition 2.2](https://dml.cz/bitstream/handle/10338.dmlcz/107338/ArchMath_025-1989-1_7.pdf) gives the balanced-cycle characterization of unit ranks. [Y. X. Zhang, *Four Variations on Graded Posets*](https://dmtcs.episciences.org/articles/2492) distinguishes weak grading by a rank from the stronger maximal-chain condition.
* [L. Lamport, *Time, Clocks, and the Ordering of Events in a Distributed System* (1978), pp. 559–562](https://lamport.azurewebsites.net/pubs/time-clocks.pdf) treats dependency-respecting logical clocks, their nonuniqueness and the additional requirements on physical clocks.
* [G. Brightwell and R. Gregory, *Structure of random discrete spacetime* (1991)](https://doi.org/10.1103/PhysRevLett.66.260) discuss different lengths of saturated paths and longest-chain distances in a model sampled from a manifold. See the [authors’ preprint, pp. 4–6](https://ntrs.nasa.gov/api/citations/19900019113/downloads/19900019113.pdf). That sampling model has geometric input. The finite order arguments here do not require it.

The rank, longest-path and difference-constraint methods are standard. The sharp minimax comparison for equal pasts, its limited-foresight bound and the application of the cycle test to identified pasts are derivations presented here. No claim of publication priority is made.
