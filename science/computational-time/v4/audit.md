# Identical finite intervention tests can hide incompatible clocks

**Main obstruction.** Fix any number $k\ge2$ of sites an observer can test jointly, any error tolerance $0\le\epsilon<1$, and any dimension $D\ge3$. On the very same uniform Lorentz order, two processes can agree exactly on every test using at most $k$ sites and still have inequivalent limiting clocks. One gives ordinary Minkowski time separation. The other violates the reverse triangle inequality required of time separation. Each site takes one bit and returns one bit. Every comparable pair has a signaling strength of at least one quarter. The construction uses correlated random choices of which receivers get a signal. It does not apply to the deterministic all-predecessor rule.

For a concrete example, in four dimensions the two halves of a vertical interval cost 50% and 50% of the whole in one model. In the other they cost about 54.015% and 54.015%. This discrepancy persists for every fixed $k$, allowing the process pair to depend on $k$ and $\epsilon$. It concerns optimal costs for separate tasks, with a fresh run for each task.

## 1. Setup and a finite limitation

Take the reference diamond $W$ between $o=(0,0)$ and $e=(1,0)$ in $\mathbb R\times\mathbb R^{D-1}$. The strict order is $u\prec v$ if their time difference exceeds their spatial distance. Draw independent uniform sites in $W$. A site receives a bit $Y_v$, may store private records and returns a bit $X_v$. All calls are classical at the interface. Inside, labs may use entanglement and joint final measurements. In one batch all inputs must be supplied before observing any returns in that batch. The simulator can use private quantum memory and adaptive classical schedules. It calls each lab once. Its error is the worst trace distance between the target and simulated joint private states, over lab strategies. Other computations are free. Unused sites in a restricted experiment return zero and have their records ignored. We may delete them. These are the rules of the one-bit model in the preceding release [1].

An elementary issue arises even before changing the process. For any strict finite order on $j\ge2$ sites, deterministic predecessor parity can be simulated in $j-1$ batches with error at most $1/2$. Merge the first two sites of a topological order and guess the missing bit fairly if needed. The guessed input is correct with the ideal state as a full component of weight at least one half, since the earlier site receives its correct input and the guess is independent. Equivalently the correction matrix has rank at most one. Thus at error tolerance at least $1/2$, the chance of requiring *all* $j$ rounds vanishes for every cone. The earlier extremal theorem as an operational statement expressly assumes error below this threshold. This finite distinction is consistent with the large-network fixed-error result.

## 2. A branch lemma

Let every site have a fixed color from a finite palette. A hidden branch selects a subset $S$ of colors, once for the entire run, independently of the labs. The matrix $A_S$ implements
$$
Y_v=\mathbf 1_{\{\mathrm{color}(v)\in S\}}\bigoplus_{u\prec v}X_u.
$$
A receiver of a selected color is called active. Returns from inactive sites still enter every active successor's parity. There are no output flags and no disclosure of $S$ to any lab. A simulator knows the order, coloring and process law.

Conditional on locations, colors were drawn independently from continuous, strictly positive probabilities $q_i(x)$ summing to one, then **frozen**. The two processes under comparison share this same realization. For a nonempty branch write $p_S=\sum_{i\in S}q_i$, and let $\rho=1/|W|$. Write
$$
T_S(a,b)=\sup_\gamma\int_\gamma(\rho p_S)^{1/D}
\sqrt{dt^2-\|d\mathbf x\|^2}
$$
over future causal paths in the subinterval $I=(a,b)$. Denote by $c_D$ the longest-chain constant at unit affine intensity. The following branch properties hold almost surely, for each fixed strict interval.

1. The exact branch cost is at most one plus the height of the active sites. First call all inactive sites with zero input and then layer the active order. The active height divided by $N^{1/D}$ tends to $c_D T_S(a,b)$ as the total sample size $N$ in $W$ grows.
2. For each fixed $\alpha<1$ with $\alpha>0$, every simulator using at most $\alpha c_D N^{1/D}T_S(a,b)$ rounds has vanishing chance to satisfy all branch equations in the fresh-bit test. In this test every lab stores its input, generates a fresh independent fair output and also stores it.

Here are details of the reduction to the predecessor parity theorem [1, Chapter 3, Sections 2 and 6]. A fixed active subsequence is an independent sample with density $\rho p_S/\int_W\rho p_S$ and its count divided by $N$ tends to $\int_W\rho p_S$. This gives the height claim. In the fresh-bit test the maximal probability of satisfying $Y=A_SX$ in $r$ rounds is bounded by $2^{-b_r(A_S)}$. The exponent minimizes $\operatorname{rank}_{\mathbb F_2}(A_S-B)$ over schedules and matrices $B$ using only strictly earlier batches. To recall why adaptation is covered, consider a successful prefix with committed rows $U$ and as yet unseen return columns $V$. Given the revealed returns, successful equations leave the unseen returns uniform on an affine subspace with matrix $(A_S)_{U,V}$. Committing a batch of additional rows $J$ costs at least the rank increase from rows $U$ to $U\cup J$ on $V$ in independent guesses. Weighting successful prefixes by two to the cumulative rank increase gives a nonincreasing expectation. The sum on each completed schedule is its minimal completion rank, by completing a basis of each new row block modulo previous restricted rows and filling the other rows by their linear combinations.

Deleting inactive rows and columns from **every** schedule and completion gives a valid completion on the active suborder. Its target is the full predecessor-parity matrix on that suborder. Hence the rank exponent is bounded below by the active exponent. The fixed-error theorem of [1] makes the latter diverge at the stated budgets. The argument works in every branch simultaneously since the palette is finite. In particular the simulator need never announce a branch.

Two useful consequences follow for any finite mixture of branches. If a collection of branches of total mass at least $1-\epsilon$ can each be simulated exactly at a given budget, the mixture can be simulated with error at most $\epsilon$ by implementing those branches and replacing the rest arbitrarily. Conversely, suppose a collection of total mass **greater than** $\epsilon$ has vanishing fresh-bit acceptance probability per branch at a proposed budget. Accept if the transcript satisfies *any* equation system in this collection. The ideal passes with at least its total mass. A simulator passes with probability tending to zero by the union bound, so this budget is eventually insufficient. These two arguments give an exact asymptotic quantile rule whenever the relevant branch masses straddle the tolerance strictly on the lower-bound side.

## 3. Two hidden laws with the same local experiments

Use $M=4k$ colors. Separate them into two groups of size $2k$. For a constant $0<a<1$, assign each color in the first group probability $(1+a(1-2t))/M$ at time $t$, and each in the second group probability $(1-a(1-2t))/M$.

On the $k+2$ integers $\mathcal J=\{k,k+1,\ldots,2k,4k\}$ set
$$
\lambda_j=\left(\prod_{\ell\in\mathcal J,\ell\ne j}(j-\ell)\right)^{-1}.
$$
For each polynomial $P$ of degree at most $k$, $\sum_j\lambda_jP(j)=0$. This is the coefficient of degree $k+1$ in its Lagrange interpolation formula. Normalize the positive and negative parts separately by their equal total mass, giving probability laws $\nu_+$ and $\nu_-$. The largest node $4k$ has positive sign and the next $2k$ negative sign. Thus $\nu_+$ includes full activity. The other law has largest count $2k$.

For a base experiment of either sign draw $j$ from its law and select a uniformly random $j$-element color subset. For $l\le k$ specified distinct colors, the probability of a particular activation pattern with $b$ ones, conditional on $j$, equals
$$
\frac{(j)_b(M-j)_{l-b}}{(M)_l}
$$
using falling factorials. This is a polynomial in $j$ of degree at most $l$, so both laws give it identical probability. This is ordinary moment matching for exchangeable binary variables [2]. The construction requires matching between two laws. The activation bits within either law can be correlated.

Add the same probability $s$ of a full-activity branch to each experiment, using its base experiment with the remaining probability $1-s$. For $\epsilon=0$ choose $s=0$. Otherwise let $w>0$ be the smallest positive probability of an individual color subset in either base law and choose $s<\epsilon$ so close to $\epsilon$ that
$$
s+(1-s)w>\epsilon .
$$
This always exists. For small $w$ it can require fine tuning.

For any set of at most $k$ sites, its distinct colors number at most $k$. Its entire restricted deterministic mapping given the activation bits depends only on those bits and the order. The two induced **processes** coincide after averaging, even for entangled lab preparations and arbitrary private records. This also holds if unobserved returns are fixed to known constants other than zero. It does not assert equality for conditioning on extra records from a larger run, or for observing larger subsets jointly.

For any comparable pair, setting other returns to zero and toggling the earlier return changes the probability of a one at the later input by $p=s+(1-s)\mathbb E[j]/M\ge1/4$. Incomparable sites have no influence on one another. In a two-site test the best one-batch simulation error is exactly $p/2$. Guess the active parity by a fair bit with probability $p$ and supply zero otherwise. The simulated input distributions are within total variation $p/2$ of either target conditional distribution, also bounding the distance of the lab states by linearity on the first lab's classical output. Conversely an independent fair return cannot be known by the simulator in that batch. The excess match probability of the true input with that return is $p/2$, witnessed by the stored records. In particular, every pair reveals the correct undirected dependency at any tolerance below $1/8$.

## 4. The two limiting costs

Write $R_N^\pm(I)$ for optimal round costs at the chosen $\epsilon$. For the full branch let $T_{\rm full}$ use $p_S=1$. Almost surely, for each fixed strict interval,
$$
\begin{aligned}
\lim_N\frac{R_N^+(I)}{c_D N^{1/D}}&=T_{\rm full}(I),\\
\lim_N\frac{R_N^-(I)}{c_D N^{1/D}}&=\max_{|S|=2k}T_S(I).
\end{aligned}
$$
For the first limit use the full branch, whose total mass exceeds $\epsilon$. All others can be implemented in no more than the full height plus one. For the second limit, omit the common branch at cost $s\le\epsilon$. Each remaining branch is contained in some $2k$-subset, hence has no greater duration. To lower-bound the cost, apply the union test of Section 2 to the maximizing subset and the common branch together. Their total mass exceeds $\epsilon$ and the full branch is at least as hard asymptotically. If $s=0$ the maximizing subset alone suffices. Taking rational fractions tending up to one proves both limits. No number of labels grows with $N$ here.

For endpoints on the vertical axis the vertical path is optimal for each branch, since the density depends on time alone and any spatial velocity incurs a penalty. For $|S|=2k$ the active density fraction has the form
$$
p_S(t)=\tfrac12(1+\beta a(1-2t)),\qquad -1\le\beta\le1,
$$
where $-1,0,1$ all occur. On the whole interval the maximum is at $\beta=0$ by concavity of the $D$th root. On the first and second halves it is at $\beta=1$ and $\beta=-1$ respectively. With $m=(1/2,0)$, the second model thus satisfies
$$
\lim_N\frac{R_N^-(o,m)+R_N^-(m,e)}{R_N^-(o,e)}
=\frac{(1+a)^{1+1/D}-1}{a(1+1/D)}>1 .
$$
The first model gives one. At $D=4,a=3/4$ the second ratio is $1.0803048582$. Every time separation defined by the supremum of additive path durations satisfies the opposite inequality by concatenation. Therefore no such duration, even after a common unit change, represents the second cost. It fails because the most demanding branch can differ between the two subintervals. A single realized history incurs only its own branch's cost.

For the small concrete case $k=2$, the positive base counts are $3,8$ with masses $24/25,1/25$. Negative counts are $2,4$ with masses $2/5,3/5$. At $\epsilon=1/200$ no common branch is necessary. Both pair tests have $p=2/5$ and one-batch error $1/5$. More generally, the same construction with $s=0$ works simultaneously for all sufficiently small tolerances including zero, with a tolerance range that can shrink quickly in $k$.

## 5. An exact condition restoring a geometric clock

Consider any finite palette and any finite probability law on nonempty subsets as in Section 2, with strictly positive continuous color probabilities. Ignore zero-mass branches. For vectors indexed by branches define the weighted quantile
$$
Q_\epsilon(z)=
\min_{\mathcal B:\,\sum_{S\in\mathcal B}w_S\ge1-\epsilon}
\max_{S\in\mathcal B}z_S ,
$$
where $w_S$ are the branch probabilities. This operator is monotone, positively homogeneous and Lipschitz with constant one for the maximum norm, since these properties hold for the finite minimum and maximum. Set
$$
F_S=(\rho p_S)^{1/D},\quad F=Q_\epsilon((F_S)_S),\qquad
T(a,b)=Q_\epsilon((T_S(a,b))_S).
$$
Here $F$ applies the quantile separately at each point. Then $R_N(I)/(c_D N^{1/D})\to T(a,b)$ almost surely for each fixed strict interval. Indeed implementing the minimizing subfamily gives the upper bound by the branch lemma. The total mass of branches with $T_S\ge T$ is strictly greater than $\epsilon$, since otherwise the strictly smaller branches would be an admissible subfamily. Apply the union test to this mass for the lower bound. This argument covers exact ties.

**Gluing criterion.** Extend $T$ by zero on null and identical endpoint pairs. Write $T_F$ for the time separation obtained by integrating $F$ against the flat proper-time element and maximizing over causal curves. Then $T=T_F$ on all causal endpoint pairs if and only if for every cut at coordinate time $s$ strictly between the endpoints,
$$
T(a,b)=\sup_{z\in[a,b],\,z_0=s}\big(T(a,z)+T(z,b)\big).
$$
Here $[a,b]$ denotes the closed causal interval, including lightlike boundaries. In particular this cut law, together with the finite-branch hypothesis, recovers the specific metric $F^2(dt^2-\|d\mathbf x\|^2)$ without measuring its factor separately.

**Proof.** Any time separation defined by integrating and maximizing over these curves satisfies the cut law by splitting and concatenating paths. For the reverse implication let $\omega(h)$ be a common modulus of continuity of the $F_S$ and $F$ on the closed window. For a causal segment of coordinate-time width at most $\delta$ let $d$ denote the flat time separation of its endpoints. Every point in its diamond is within Euclidean distance $2\delta$ of the starting point $x$. Consequently each $T_S$ for this segment differs from $F_S(x)d$ by at most $\omega(2\delta)d$, using the straight chord for the lower bound and maximality of the flat chord for the upper bound. By the quantile bound the analogous estimate holds for $T$ with $F(x)d$. It holds for $T_F$ directly. Thus these two costs differ by at most $2\omega(2\delta)d$ on each such segment.

Partition the time interval into widths at most $\delta$. Iterating the cut law expresses the two costs as suprema over the same families of causal chains of cut points. Along each chain the sum of flat chord separations is bounded by the total coordinate-time width. The difference of the suprema therefore tends to zero with $\delta$. This proves equality. $\square$

**Maximum regime.** When $\epsilon<\min_S w_S$, the quantile is a maximum. Then $T(a,b)\le\sup_z(T(a,z)+T(z,b))$ already follows from splitting each branch's paths. The reverse triangle inequality alone is necessary and sufficient for a geometric clock. If all densities depend only on coordinate time, this happens exactly when some one branch attains the pointwise maximum everywhere. For necessity evaluate equality on the full vertical interval. A finite maximum of integrals equals the integral of the maximum only if a winning branch agrees everywhere with the maximum, by continuity. Sufficiency follows by pointwise dominance.

This gives a precise repair for the counterexample. Requiring a consistent cost for cutting and rejoining histories rules out the observed failure within this class. Such consistency is an extra assumption about the statistic, since a worst-case budget for an entire experiment need not equal the sum of separately optimized budgets.

## 6. Consequences of the audit

The comparison between cone orders in [1, Chapters 2 and 4] survives this objection. Its Laplace-transform identity, normalization by cap volume and use of the rearrangement deficit in [3] concern the same deterministic test in each window. I found no contradiction in that chain of reasoning. The forcing rule in Chapter 1 uses only undirected costs and a hypothesis of dense cone sampling. Its orientation statement and its global-reversal obstruction remain compatible with both processes above.

This example instead isolates an extra assumption needed for a universal physical interpretation. A fixed dependency relation and even exact intervention data on every bounded set of sites do not suffice, for any preselected finite bound. Some control of global correlations or of how sequential tasks compose is necessary. The examples have a shared hidden choice across the whole experiment. They do not rule out a clock theorem restricted to independent local randomness or to laws that exclude such shared variables. The large-$N$ statements use the analytic fixed-error result of [1]. The accompanying script audit_check.py checks moment matching, small examples and the integral computation, without proving that asymptotic input.

## References

[1] *Depth and geometry*, preceding research release, especially Chapters 1–4 and 14. The fixed-error estimate used above is a draft mathematical result of the same project.

[2] R. Peled, A. Yadin and A. Yehudayoff, [The Maximal Probability that k-wise Independent Bits are All 1](https://arxiv.org/abs/0801.0059). Classical discrete-moment methods for exchangeable binary variables. The current application uses matching moments between two activation laws.

[3] M. Christ, [A sharpened Riesz–Sobolev inequality](https://arxiv.org/pdf/1706.02007), Theorem 6. The independent prior theorem controls a geometric deficit. It does not address these intervention costs.

No publication priority or independent peer review is claimed.
