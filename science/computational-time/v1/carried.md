# Supplement. When do two traveling clocks recover computational depth?

This question is distinct from the limiting shape of a maximum over potential histories. Here the instruments follow one actual route, process one local input per arrival, and never revise a recorded pulse. No rankings, embedding, coordinates, or background durations occur in the model. The result concerns a specified pair of idealized pulse generators, with a nonphysical observer allowed to compare all possible routes as a separate mathematical test.

## Model

Take a deterministic sequence of finite dependency posets. For integer $m$ tending to infinity, let $\mathcal P_m$ be any nonempty finite family of paths made of links. Suppose each path has length $m\le l(P)\le Cm$ in links for fixed $C$. Use the set $S(P)$ of vertices visited **after** leaving its starting vertex. Thus $|S(P)|=l(P)$. All common visited vertices of any two paths occur in the same order. Let $H(P)$ be the maximum chain length in links between its endpoints.

Assign every vertex two independent fair bits $a_v,b_v$, independently across vertices. All counterfactual routes use the same two fields. On visiting a vertex $v$ after departure,

* A emits $2a_v$ units.
* B stores one bit $z$, initially zero. It emits $2(b_v\mathbin{\mathrm{XOR}}z)$ units and replaces $z$ by $b_v$.

Write $A(P),B(P)$ for accumulated units. A pulse can be logged locally without consulting any master clock. The generators have bounded memory. A total displayed exactly up to $2Cm$ requires $O(\log m)$ bits or an external record. The units give both devices mean one per link, which is an explicit calibration. The two generators have different update rules but the same output law along each fixed path. This does not constitute a derivation for atomic clocks or arbitrary noise models.

## Theorem 5

Let $N_m(\delta)$ be the largest number of paths whose visited sets have pairwise symmetric differences of size at least $\delta m$. The following are equivalent.

1. $\max_{P\in\mathcal P_m}|A(P)-B(P)|/m\to 0$ in probability.
2. Both $\max_P|A(P)-l(P)|/m$ and $\max_P|B(P)-l(P)|/m$ tend to zero in probability.
3. For every fixed $\delta>0$, $\log N_m(\delta)=o(m)$.

If all paths start at one vertex and the number of outgoing links is uniformly bounded, condition 3 is equivalent to $\log|\mathcal P_m|=o(m)$. Paths here are distinct vertex sequences, without multiplicities.

For both clocks to approximate **endpoint depth** uniformly to error $o(m)$ in probability it is necessary and sufficient to have condition 3 and also

$$
\max_{P\in\mathcal P_m} (H(P)-l(P))=o(m).
$$

### Proof

**3 implies 2.** On a fixed path B's sequence of output bits is uniform because cumulative XOR inverts its input-output transformation. For each device, the sum minus length therefore has the law of a sum of $l(P)$ independent fair signs. A standard exponential moment estimate using $\cosh t\le e^{t^2/2}$ bounds the probability of an error larger than $u m$ by $2e^{-u^2m/(2C)}$.

Use a maximum packing at scale $\delta m$. Each route is within symmetric difference $d<\delta m$ of some representative (including itself). Unmatched vertices contribute at most $2d$ to the change in either total. A common vertex can have different preceding input bits in the two B calculations only if the gap before it, back to the preceding common vertex or the initialization, contains an unmatched vertex. These gaps are disjoint, so there are at most $d$ additional changed pulses. Thus the change in A's total is at most $2d$, the change in B's at most $4d$, and the length changes by at most $d$. For any $u>0$ choose $5\delta<u/2$. A union bound makes the probability of a centered error larger than $um$ anywhere at most $4 N_m(\delta)\exp[-u^2m/(8C)]$, which tends to zero.

**2 implies 1** by the triangle inequality.

**1 implies 3.** Suppose on a subsequence $N=N_m(\delta)\ge e^{\alpha m}$ for fixed positive $\alpha,\delta$. For a maximum packing use its incidence vectors $t_P=\mathbf1_{S(P)}$. They have sup norm one and Euclidean distances at least $\sqrt{\delta m}$. The Bernoulli Sudakov minoration of Talagrand, as stated in [Bednorz and Latała, Theorem 2.7](https://annals.math.princeton.edu/wp-content/uploads/annals-v180-n3-p08-p.pdf#page=10), gives, for independent fair signs $\varepsilon_v=2a_v-1$ and an absolute $c>0$,

$$
\mathbb E\max_{P\text{ in packing}}(A(P)-l(P))
=\mathbb E\max_{P\text{ in packing}}\sum_v t_P(v)\varepsilon_v
\ge c\min\{\sqrt{\delta m\log N},\delta m\}\ge c' m .
$$

Choose the maximizing route using only field A with a deterministic rule for ties. Conditional on A, the expected B total on it is its length. Thus $\mathbb E\max_P|A(P)-B(P)|\ge c'm$. Since the normalized maximum is bounded by $2C$, this contradicts 1. In fact, by Theorem 2.5 in the same reference, the maximum centered A total concentrates about its expectation on scale $O(\sqrt m)$, since every vector has squared norm at most $Cm$. Conditional on the selected route, B has the fixed-route tail bound. Consequently disagreement of order $m$ occurs with probability tending to one along this subsequence. Choosing the maximizing route after observing A is a mathematical witness. It need not be accessible to a traveler.

**Bounded branching.** One direction follows from $N_m(\delta)\le |\mathcal P_m|$. For the converse fix a reference route. Write $D$ for the degree bound, $M=\lfloor Cm\rfloor$, $J=\lfloor\delta m\rfloor$. A neighboring route is specified by deleting $a$ vertices from the reference, inserting $b$ new positions, and specifying their outgoing-link choices from the preceding vertex, starting at the common source. The retained vertices occur in their original order. For $a+b\le J$, the number of such routes is bounded by

$$
\sum_{a+b\le J}\binom M a\binom M b D^b
\le D^J\sum_{j=0}^J\binom{2M}{j}.
$$

For small fixed $\delta$ its logarithm divided by $m$ has limsup at most $\delta\log D+\delta\log(2eC/\delta)$ by $\binom{2M}{J}\le (2eM/J)^J$. Cover by packing balls and let $\delta\downarrow0$. This proves the equivalence.

**Endpoint depth.** If both totals approximate depth, then they agree, hence 3 holds and both approximate length. By subtraction the deterministic length gap must be sublinear. The converse follows by addition.

## A fixed route, a chosen route and all routes

Start at one vertex. Split into two incomparable events, then merge at a third vertex, and repeat this diamond $r$ times. There are $2^r$ complete routes. Every one has length and endpoint depth $2r$. On any one route chosen independently of the bits, both readings divided by $2r$ tend to one. The same holds for an online policy whose choice of the next vertex uses only past observations and independent randomness, since a newly visited pair of inputs remains fresh. For lengths in $[m,Cm]$ that are stopping times, extend fresh inputs artificially after stopping and union bound the fixed-length tails over the possible lengths.

Now select in each diamond the middle vertex with larger A input, breaking ties by a fixed ordering. Its input is one with probability $3/4$. The common merger input remains fair. By the law of large numbers $A/(2r)\to5/4$, while $B/(2r)\to1$ because the B field is independent of selection. The rule needs access to alternatives before committing. It witnesses a failure of simultaneous agreement and says nothing adverse about clocks on routes chosen without that information.

A positive example is a series of $r$ blocks of length two where only $\lfloor\sqrt r\rfloor$ blocks split, the others being chains. The logarithm of the route count is $O(\sqrt r)$ and all routes are longest. Both clocks approximate depth uniformly, including on the most unfavorable routes.

## What this proves about time

Statistical agreement does not need background spacetime. It can follow from local records, independence and control over which histories are compared. Applying this result to any fixed number of longest routes chosen independently of the bits in the two-ranking model transfers its endpoint time law to these pulse totals after scaling. Choosing those routes can still require global knowledge. The theorem does not explain why a physical observer takes such routes. A single uniformly sampled random field per device, a specified notion of event and a fixed amplitude per pulse are substantive assumptions. A mere relabeling of events or deletion of intermediate records cannot be silently treated as a physical invariance.
