# An operational volume from the minimum number of intervention rounds

**Research draft.** A final label from a known route can be sampled by a balanced tree. To ask what work is necessary, open the circuit at sites where a separate experimenter may intervene. Here is an exact finite tradeoff and a limiting construction. The central result uses a single classical bit each way per site. The comparison class may use arbitrary private memories, quantum circuits and classically adaptive choices of which sites to invoke together. We do not allow a coherent superposition of schedules.

**Fixed-error result.** Section 6 gives a deterministic rule without route selection. Every site receives the parity of its predecessors' output bits and emits one bit. For continuous positive sampling densities on a Lorentzian diamond in dimension at least three, the minimum rounds at any fixed allowed error below one recover the curved time-separation function uniformly after calibration.

**A second limit.** For an order sampled uniformly from the qubit effects, certain explicit intervention processes have an optimal worst-case simulation error $\epsilon_r(I)$ on each interval $I$. In a regime specified below,
$$
\left[-\frac{r}{n}\log_2(1-\epsilon_r(I))\right]^{1/4}
\longrightarrow \sqrt{\det(B-A)}
$$
for $I=(A,B)$, simultaneously for every interval inside the sampling window. The right-hand side is also the limiting normalized longest chain. No metric is used to build the intervention processes once the finite order is available. The comparison is between two functionals of the same order. A physical law implementing those interventions is an additional assumption.

## 1. What is being simulated?

Take finitely many named laboratories. A laboratory receives a classical record $Y_v$, keeps any private data it wishes and returns a symbol $X_v$. The environment cannot inspect or modify private data. The laboratories can have arbitrary prearranged randomness or entangled states, and their retained systems can be jointly measured at the end. They do not communicate during the experiment except via the specified ports. All interfaces in this note are classical, equivalently implemented by dephasing channels.

A simulator calls each laboratory exactly once. In each of at most $r$ rounds it chooses a batch of unused laboratories and delivers all their inputs before receiving any of their outputs. The batch and inputs may depend on previous observations, private randomness, measurements and arbitrary quantum memory. Choices of batch membership are classical. Apart from the labs' specified records, no timing information is supplied to them. There is no postselection and no ability to reset or duplicate a lab. Other computations by the simulator are free. Error is the supremum over the laboratory strategies of the trace distance $\tfrac12\|\rho-\sigma\|_1$ on their final joint state. Write $\epsilon_r$ for its infimum over simulators and $S_r=1-\epsilon_r$.

A useful lower-bound test has every lab store its input and emit a freshly sampled independent uniform symbol, also storing a private copy. In this test, even a simulator with arbitrary quantum memory can be described by ordinary conditional distributions over its classical actions given past returns. Future fresh symbols are independent of the simulator. A hidden common cause cannot predict these particular interventions. All upper bounds below are valid for arbitrary allowed labs.

The standard context includes quantum combs [1], process matrices and recovery of non-signaling layers [2], and circuits with classical control of causal order [3]. Those frameworks motivate the simulation model. The arguments below concern the round requirement of specified interfaces, with no assumption of Markovianity for the simulator.

## 2. Linear records. Exact minimax law

Let each site return one or more coordinates over a finite field of size $q$, and let the required records be
$$
Y=AX.
$$
The row blocks are the inputs to the sites, the column blocks their outputs. The matrix $A$ has some strictly causal ordering, so that the target always has an ordinary realization. For a schedule $\pi=(B_1,\ldots,B_r)$, with empty batches allowed, let $L_\pi$ be the matrices whose row block at any site uses only columns of sites in strictly earlier batches. Write $U_i=B_1\cup\cdots\cup B_i$, $U_0=\varnothing$ and $V_i=U_{i-1}^{\,c}$, the sites still unused at the start of round $i$.

**Theorem 1.** The optimal error obeys
$$
S_r=q^{-k_r}, \qquad
k_r=\min_\pi\min_{B\in L_\pi}\operatorname{rank}(A-B)
=\min_\pi\sum_{i=1}^r d_i(\pi),
$$
$$
d_i(\pi)=\operatorname{rank} A_{U_i,V_i}-\operatorname{rank} A_{U_{i-1},V_i}.
$$
In particular, adapting the schedule cannot improve this optimum, even when nonlinear simulators with hidden quantum memory are permitted. The rank identity is a block triangular completion formula of the kind studied in [4]. We give a proof to fix the convention. No claim of efficient optimization over schedules is needed.

**Proof of completion formula.** In $A-B$, row batch $i$ has specified entries exactly on columns $V_i$. The new row rank added to previous rows is at least $d_i$, by projection onto those columns. To attain it, choose $d_i$ of the new restricted rows as a basis modulo the span of the previous restricted rows. Complete these basis rows arbitrarily. Complete every remaining new row by a linear combination of the previous rows and the new basis rows agreeing on $V_i$. This is allowed because all other columns are free. Induction proves equality for a fixed schedule.

**Simulating with a low-rank correction.** Choose $B$ attaining $k_r$. Sample $Z$ uniformly from the image of $A-B$ once and implement $Y=BX+Z$ in the corresponding fixed schedule. For any final transcript $(x,y)$ with $y=Ax$, the requisite offset is $(A-B)x$, of probability $q^{-k_r}$. More precisely, for any laboratory strategy let $\sigma_{x,y}$ be the unnormalized private state produced by applying the tensor product of the lab instruments for local inputs $y_v$ and local returns $x_v$ to their shared initial state. The order of multiplication of distinct local maps does not matter. The ideal state is the sum of $\sigma_{x,Ax}$ over $x$. The simulated sum contains this entire positive operator with weight $q^{-k_r}$ and additional positive terms. Normalizing the remainder bounds the error by $1-q^{-k_r}$. This argument is why entanglement among testers is permitted.

**Adaptive converse.** Use the fresh-symbol test. After the simulator chooses the next batch and commits its records, privately test the equations for the added rows before revealing the fresh symbols of the batch to the simulator. These mathematical tests can condition on the full latent return vector, without disclosing it. On histories where all earlier equations held, given the prior returns and classical actions so far, the still unrevealed symbols are uniform on an affine space whose coefficient matrix is $A_{U_{i-1},V_i}$. Indeed earlier successful tests impose exactly those linear equations, with contributions of observed columns moved to the right-hand side. The simulator's past action probabilities depend only on already observed returns. The new rows either contradict those equations or cost a further factor $q^{-d_i}$ in the fraction of solutions.

For a schedule chosen adaptively it would be incorrect simply to condition on its eventual value. Instead let $M_i$ be the indicator of all tests passing through step $i$, multiplied by $q^{d_1+\cdots+d_i}$. Conditional on the past, the previous paragraph gives $\mathbb E M_i\le\mathbb E M_{i-1}$ upon averaging. One can expose the hidden pass indicators for this analysis, even though they are not provided to the simulator. On each successful completed history the exponent is at least $k_r$. Thus the accepting probability is at most $q^{-k_r}$. The ideal always passes, proving the opposite bound on trace distance. $\square$

**Height threshold.** If the dependency relation of nonzero blocks contains a chain of $h$ vertices and no longer directed path, then $k_r=0$ exactly for $r\ge h$. Otherwise the optimal error is at least $1-1/q$. In particular the single-bit target $Y_v=\sum_{u<v}X_u\bmod 2$ on a finite partial order has that exact threshold. This target has one bit each way regardless of the number of predecessors. The result counts lab invocations in series, without counting the elementary gates computing a parity.

## 3. Two exact finite cases

**All predecessor records.** First allow a large input record. At $v$ deliver the separately labelled symbols of every strict predecessor of $v$. For a fixed schedule a source is bad if at least one successor is called no later than that source. In the rank-increment sum a source contributes once, at the first batch demanding its value while it is still unseen. Equivalently, each specified nonzero entry in the restricted rows is a copy of a coordinate. Distinct demanded unseen sources give independent coordinate rows. Thus $k_r$ is the minimum number of bad sources.

Let $N$ be the nonmaximal elements. Write $a_j(N)$ for the maximum size of a union of $j$ antichains of $N$, with $a_0=0$. The exact law is
$$
k_r=|N|-a_{r-1}(N).
$$
Indeed good nonmaximal sources lie in the first $r-1$ batches, each such batch of good sources being an antichain. Conversely, place a maximizing subset in the first $r-1$ batches by increasing longest-chain rank inside that subset. Its internal height is at most $r-1$ because each chain meets each covering antichain at most once. Place all remaining sites last. Every selected source is good. This proves the formula. It connects the entire accuracy curve to the classical Greene–Kleitman antichain invariants [5].

**A partition into chains.** Take one field symbol each way and deliver at each site the sum of all previous symbols in its own chain, ignoring other chains. If the chain lengths are $\ell_1,\ldots,\ell_c$, the exact law is
$$
k_r=\sum_{j=1}^{c}\left\lfloor\frac{\ell_j-1}{r}\right\rfloor.
$$
For one chain of length $\ell$, its strict prefix-sum matrix $A$ has $\operatorname{rank}(A^r)=(\ell-r)_+$. Indeed $A=J(I-J)^{-1}$ where $J$ is the subdiagonal shift. Every $B\in L_\pi$ satisfies $B^r=0$. Expanding $A^r-B^r=\sum_{i=0}^{r-1} A^i(A-B)B^{r-1-i}$ yields $r\operatorname{rank}(A-B)\ge(\ell-r)_+$. Rounding up gives the desired lower bound. Split into consecutive blocks of length $r$ except possibly the last. Run these blocks in parallel, computing only within-block prefix sums. The residual matrix is constant by rows on each block and zero on the first, so its rank is at most the stated number. For multiple chains the restricted ranks in Theorem 1 add across the chains for every schedule. Their separate minimizing schedules can run in parallel. This proves the formula even when the simulator can mix data from different chains.

## 4. A single bit in each direction suffices for the volume limit

We construct a process with all comparable pairs capable of signaling and with tightly controlled approximation cost. This is an existence construction. It is not the unique possible way of implementing a given order.

Let $P$ have $n\ge1$ vertices, height $h$ counted in vertices, and width $w$ (maximum antichain size). By Dilworth's theorem it has a partition into $w$ chains. For a specified chain, remove its vertices from that partition, drop empty pieces, and add the specified chain. This uses at most $w+1$ chains. Make one such partition containing a longest chain, and one for each strict comparable pair containing that pair as a two-element chain. There are at most $M=1+n(n-1)/2$ branches. The target randomly chooses the distinguished partition with probability $3/4$, sharing the remaining probability positively among all pair branches. If there are none, use the distinguished partition alone. On that branch run the chain prefix target of Section 3 with $q=2$. The branch is internal. A mixture with an arbitrary number of hidden branches is also allowed to the simulator.

Every comparable pair can signal. With all other returns fixed at zero, changing the source bit changes the receiver bit on every branch where they share a chain and on no other branch. Incomparable pairs have no such influence. The target has an $h$-round implementation by ranks. For $r<h$, even a simulator of the mixture must have error at least $1/4$. Test the distinguished branch equations with independent fair intervention bits. The ideal passes with probability at least $3/4$, and Theorem 1 limits a simulator to $1/2$ since that branch has a chain of length $h$.

For a subset $I$ of $m$ sites, restrict each partition to $I$ without changing its selection probability. This is equivalent to fixing exterior returns to zero and ignoring exterior records. Use only the sites of $I$ as intervention ports, and write $S_r(I)$ for this experiment's optimum.

**Theorem 2.**
$$
\frac{m}{r}-w-1-\log_2 M
\ \le\ -\log_2 S_r(I)\ \le\ \frac{m}{r}.
$$

**Proof.** For each restricted partition $j$, its exponent $k_j$ by Section 3 is between $m/r-w-1$ and $m/r$. Simulate the branch mixture by sampling the same weights and simulating each branch with its own optimal schedule. Convexity gives $S_r(I)\ge \sum_j p_j2^{-k_j}\ge 2^{-m/r}$. For the converse, use the fresh fair-bit test and accept if *any* of the restricted branch equations hold. The ideal passes with probability one. Any simulator passes with probability at most $\sum_j2^{-k_j}\le M 2^{-m/r+w+1}$ by the separate converses and the union bound. This gives the result even for a completely hidden branch. $\square$

The two sides are useful when $m/r$ greatly exceeds the width. No requirement that any particular simulator reveal its schedule or branch was used. The mixture's $1/4$ guarantee at full height was proved for the global set. For a particular interval one can build a new distinguished branch containing its own longest chain if that individual guarantee is desired.

## 5. The geometric limit

Let the ambient real dimension be $D\ge2$ and $C$ a closed pointed convex cone with nonempty interior. Take a bounded order interval $W$ of positive volume, with $x<y$ when $y-x$ is interior to $C$. Form $P_n$ from the first $n$ independent affine-uniform draws in $W$. For any given $P_n$ use the preceding construction, choosing its partitions in any fashion meeting the conditions above.

**Width bound.** Almost surely $w(P_n)=O(n^{1-1/D})$. To see this choose a linear coordinate $t$ along an interior direction, with transverse coordinates $z$ in $\mathbb R^{D-1}$. There is a finite $L$ such that positive differences satisfying $\Delta t>L\|\Delta z\|$ lie in the interior of the cone. Thus on any antichain, $t$ is an $L$-Lipschitz function of $z$ on its projection. It extends to a full transverse bounding box by taking the infimum of $t_i+L\|z-z_i\|$ over the antichain.

Use a grid of mesh $1/s$, $s=\lceil n^{1/D}\rceil$, in the transverse box. At a chosen corner of each cell round the extended function down in units $1/s$. Its first value has $O(s)$ possibilities by boundedness. Along a fixed spanning tree of adjacent cells each subsequent value differs from its parent by a bounded integer. There are at most $\exp(O(s^{D-1}))$ possible profiles. Each profile confines all antichain points to a strip of vertical thickness $O(1/s)$ per cell, of total volume $O(1/s)$. Its count is stochastically bounded by a binomial with mean at most $C_0n/s$ for a fixed constant. The probability of at least $K s^{D-1}$ points is at most $(eC_0/K)^{K s^{D-1}}$ for large $K$, by a union bound over subsets of the required size (round up if needed). Take $K$ large enough to dominate the profile count. The resulting probabilities are summable in $n$, proving the bound.

**Uniform interval counts.** Almost surely, uniformly in all subintervals $I=(A,B)\subseteq W$, their fraction of sampled sites tends to $|I|/|W|$. For completeness, in the same coordinates the positive cone above each lower endpoint is the strict epigraph of an $L$-Lipschitz function. Pointedness ensures a finite lower threshold along each vertical line and the interior direction gives existence and the Lipschitz bound. The upper cone gives the corresponding strict hypograph. On a fixed mesh in the bounding box, cells touching either graph lie in a set of volume $O(1/s)$ uniformly. Finite unions of cells satisfy the strong law simultaneously at each fixed mesh. Inner and outer cell approximations clipped to $W$ therefore sandwich all intervals, and sending integer $s$ to infinity proves the assertion.

**Corollary.** For any positive integer sequence $r_n=o(n^{1/D})$, almost surely
$$
\sup_I\left|-\frac{r_n}{n}\log_2 S_{r_n}(I)-\frac{|I|}{|W|}\right|\longrightarrow0 .
$$
The error from replacing the sample fraction by the operational exponent is at most $r_n(w+1+\log_2 M)/n$ by Theorem 2. The same conclusion holds for the all-predecessor record model with $\log_q$, since at most $w$ points are maximal and any union of $r_n-1$ antichains has size at most $(r_n-1)w$.

For qubit effects $W=(0,I_2)$ and $D=4$. Congruence by $\sqrt{B-A}$ multiplies affine volume by $(\det(B-A))^2$. Taking fourth roots in the corollary yields the claimed limit. The normalized longest-chain law in the accompanying prior research follows from order symmetry and uniform scaling. It gives the same limit. For arbitrary cones the two shape functions need not agree. The volume result is proved here independently of a longest-chain limit.

## 6. A fixed-error clock with one deterministic parity at each site

Here is a stronger result about required rounds. It uses a different process from Section 4. There is no random partition, selected path, activation flag or auxiliary register. Each site supplies one bit and receives one bit. The two allowed rules are

$$
Y_v=\bigoplus_{u<v} X_u
\qquad\text{or}\qquad
Y_v=\bigoplus_{u\lessdot v} X_u ,
$$

where $u\lessdot v$ means $u<v$ with no sampled point strictly between. Either rule is fixed once for the entire order. An empty sum is zero. These tasks allow full private records and independent interventions as in Section 1. No restriction is placed on the number of bits the environment combines to compute one parity. In particular one bit at each port does not imply one wire or one elementary gate per vertex.

Take a finite closed Lorentzian order interval $W$ of positive volume in dimension $D\ge3$, with order $x<y$ when $y_0-x_0>|\mathbf y-\mathbf x|$. Assume the probability density $\rho$ in these coordinates is continuous and strictly positive on $W$. Sample the first $n$ points of an iid sequence. For a queried interval $I=(a,b)$ within $W$, use the sites in $I$ with the same rule. The matrices on subintervals are principal submatrices of the full matrix, even for the cover rule, since all points between two retained sites are retained. Equivalently one can set every exterior return to zero and ignore the exterior records.

Write $D_n^{\oplus}(\varepsilon;I)$ for the least number of rounds with worst-case error at most $\varepsilon$, using zero for the empty set of sites. Define $\mathcal T_\rho(a,b)$ as the supremum of
$$
\int_\gamma \rho(x)^{1/D}\sqrt{dx_0^2-|d\mathbf x|^2}
$$
over absolutely continuous future causal curves connecting the endpoints, zero at null or identical endpoints. Let $\kappa_D$ denote the unit-affine-intensity longest-chain constant of curvature.md, Section 1.

**Theorem 3.** Under either deterministic parity rule, for each fixed $0\le\varepsilon<1$, almost surely
$$
\sup_{I=(a,b)\subseteq W}
\left| n^{-1/D}D_n^{\oplus}(\varepsilon;I)-
          \kappa_D\mathcal T_\rho(a,b)\right|\longrightarrow0 .
$$
In fact, for a fixed strict interval and $0<\alpha<1$, almost surely for all sufficiently large $n$ every $1\le r\le\alpha\kappa_D n^{1/D}\mathcal T_\rho(a,b)$ has
$$
\epsilon_r(I)\ \ge\ 1-2^{-c_\alpha (n/\log n)^{(D-2)/D}},
$$
where $c_\alpha>0$ may also depend on the interval, density and dimension. In the qubit order $D=4$ the exponent is proportional to $\sqrt{n/\log n}$. For uniform qubit effects, normalizing the round count by its value on the entire window gives $\sqrt{\det(b-a)}$. The condition $D\ge3$ is used for a diverging number of independent rank constraints. No assertion of failure in dimension two is made.

**A deterministic rank certificate.** Let $A$ be the binary dependency matrix of either rule. Suppose that for a fixed schedule there are $k$ edges $u_i\lessdot v_i$ with the following properties.

1. The batch of $u_i$ is no earlier than that of $v_i$.
2. For distinct indices $i,j$, no endpoint of the $i$-th edge is comparable to any endpoint of the $j$-th edge, and the edges share no vertices.

Order the edges by nondecreasing receiver batch, breaking ties arbitrarily. Every completion $A-B$ in Section 2 has rank at least $k$. Indeed the minor with rows $v_i$ and columns $u_j$ has diagonal ones and is lower triangular. For $j>i$ the batch of $u_j$ is at least the batch of $v_j$, which is at least the batch of $v_i$. Thus $B_{v_i,u_j}=0$ and incomparability gives $A_{v_i,u_j}=0$. The entries below the diagonal may be arbitrary. This certificate may depend on the schedule. Theorem 1 converts a bound valid for each schedule into a single operational lower bound against adaptive simulators. It does not require the tester to observe the schedule.

**Packing for a fixed interval.** We detail the geometric input, which uses the method in depth.md, Section 5. Set $\ell=(C\log n/n)^{1/D}$ with $C$ a large constant. Almost surely eventually there are at least $c\ell^{-(D-1)}$ disjoint saturated paths with more than $\alpha\kappa_D n^{1/D}\mathcal T_\rho(a,b)$ vertices each, satisfying all the following extra properties. Each step has coordinate time width at most $2\ell$. All vertices of a path are within spatial distance $4\ell$ of a translate of the same 1-Lipschitz spatial graph at the corresponding time. Translation vectors for distinct paths are separated by at least $20\ell$.

To verify this, choose a polygonal timelike curve with weighted length above the prescribed fraction with strict slack. Approximation by short chords preserves the required lower bound by uniform continuity of $\rho^{1/D}$ and the reverse triangle inequality. Mixing the spatial graph slightly toward the straight endpoint chord makes every slope strictly subluminal. Trim both ends a little, then take a small fixed ball of spatial translations preserving containment in the strict interval and a common length margin. A $20\ell$-spaced grid in this ball supplies order $\ell^{-(D-1)}$ translates. Subdivide each straight piece into equal time lengths in $[\ell/2,\ell]$. Each open diamond between consecutive subdivision points lies within $2\ell$ of the translated graph. The corresponding two-segment diamond lies within $4\ell$, by the unit speed bound. Thus the cells within and between paths are disjoint apart from boundaries. Each cell has mass at least $c_0\ell^D$ by the finitely many strictly timelike slopes and positive density minimum. With $C$ large the union bound for empty cells is summable.

For a fixed small $\eta>0$, call a cell with displacement $z$ good if its height is at least
$$
(1-\eta)\kappa_D n^{1/D}(\inf_{\rm cell}\rho)^{1/D}
\sqrt{z_0^2-|\mathbf z|^2}.
$$
Couple to a Poisson prefix of mean $(1-\xi)n$ with $(1-\xi)^{1/D}>1-\eta$. The chance of exceeding $n$ is summable. In the prefix, thin each cell to its minimum density. Its mean count grows at least as a positive constant times $\log n$. Each cell shape becomes the unit diamond by a translation, a Lorentz transformation and a dilation. The homogeneous height limit of curvature.md thus gives probability of failure tending to zero uniformly in cells, using the slack in $\xi$. Counts and configurations of distinct prefix cells are independent. For any fixed small $\beta>0$, the probability of more than a $\beta$ fraction failing is at most $\exp(-c_\beta n/\log n)$ eventually, by the binomial tail bound. This summable estimate transfers to the full sample by monotonicity. Hence eventually at least a $1-\sqrt\beta$ fraction of paths have failure fraction at most $\sqrt\beta$. The height thresholds form Riemann sums uniform over translations, each term at most a constant times $n^{1/D}\ell$. Choose $\eta$ and $\beta$ small relative to the length margin. Concatenate longest chains in every cell along each such path, retaining at least one point even in bad cells. The total vertex count exceeds the required threshold. Between any consecutive chosen vertices insert intervening points until every step is a cover. These points lie in one cell or its two-cell diamond because no cell was empty. This proves all the stated geometric properties.

**Forcing simultaneous constraints.** For any proposed schedule with at most the prescribed number of rounds, each of those paths has a cut edge whose sender batch is no earlier than its receiver batch. Choose one per path. Partition the bounded coordinate time range into $O(1/\ell)$ slabs of width $\ell$. Some slab contains the senders of at least $c'\ell^{-(D-2)}$ chosen edges. All endpoints of these edges have times in a range of width at most $3\ell$. For endpoints from distinct paths their spatial separation is at least
$$
20\ell-4\ell-4\ell-3\ell=9\ell,
$$
by translation spacing, the tube bounds and the common graph's speed bound. These endpoints are incomparable. The rank certificate therefore applies to this many edges simultaneously. Theorem 1 proves the asserted error bound. The paths are used only in the proof. The implemented rule simply sums the specified bits.

**Limit and uniformity.** Topological layering uses the height in rounds, giving the upper limit by the compact-uniform height theorem of curvature.md. For a lower limit intersect the probability-one packing events over a countable dense family of interior strict endpoint pairs and rational fractions $\alpha<1$. The rank optimum is monotone under restriction to a subinterval, since restricting any matrix completion and schedule gives a valid completion and schedule there with no greater rank. Thus the required round count can only increase with interval inclusion.

For clarity, $\mathcal T_\rho$ is continuous on the compact set of weakly ordered endpoint pairs. The upper flat chord estimate gives continuity at null pairs. Trimming a near-optimal strictly timelike polygon gives lower semicontinuity on strict pairs. For upper semicontinuity take near-optimal spatial graphs on converging time domains, extend them constantly at both ends, and pass to a uniformly convergent subsequence by the Lipschitz bound. On each piece of a fixed time partition bound the integral by flat chord length times the maximum density root on that piece. These bounds pass to the limit and converge under mesh refinement to the limiting curve's integral by almost-everywhere differentiability and bounded convergence. Constant extensions outside the original domains are excluded by clipping the partition to each time domain.

Every interval of duration at least $2\delta$ contains a strictly interior dense-family interval with duration within $\delta$ from below. By continuity it serves for all sufficiently nearby endpoint pairs with error $2\delta$. A finite subcover provides a uniform lower estimate. The remaining intervals require only nonnegativity. Sending $\delta$ to zero proves uniform convergence. $\square$

**Significance and restriction.** This example gives agreement of the minimum-round clock with the curved longest-chain clock at fixed error even when all sites have identical bit alphabets, messages combine by linear parity and the network has no latent route choice. Allowing all-to-all comparison or cover identification and free computation between batches is substantive. Directed influence and an opportunity to intervene remain assumptions.

## 7. Limits and evidence

The logarithm is taken on the **conditional** optimum after specifying the finite order. Averaging $S$ over randomly selected orders before taking its logarithm is a different quantity. On large intervals the optimum similarity can be exponentially small. Direct empirical estimation of the exponent by counting successes can be impractical. The exact and bounded formulas give mathematical access to it.

The construction needs real opportunities to intervene, classical dephasing, and verifiable private records. Matching the distribution of a final label alone need not preserve any of them. The target is programmed using a partial order, which can itself be obtained from filter extension. Growing network size, free computations between rounds and a per-port round model are modeling choices. The theorem shows a route from a bare order to information-processing tasks with unavoidable serial depth and a measurable mathematical volume. It does not show why nature must implement those tasks, why an observer experiences passage or how a metric sources gravity.

**Reproduction.** The standard-library program process_check.py performs a direct dynamic search over batches and possible record predictions without using the rank formula. For binary strictly lower triangular maps on up to four sites it agrees with the rank optimum for all 285 matrix and round-budget combinations. It also checks 1,971 naturally ordered poset and budget combinations for the full-record law and 21 chain cases against exhaustive schedules. These verify finite instances only.

## Literature and status

1. G. Chiribella, G. M. D'Ariano and P. Perinotti, [A theoretical framework for quantum networks](https://arxiv.org/abs/0904.4483), for networks with open slots.
2. C. Giarmatzi and F. Costa, [A quantum causal discovery algorithm](https://doi.org/10.1038/s41534-018-0062-6), for reconstructing causal layers and latent memory from a process matrix.
3. J. Wechs, H. Dourdent, A. A. Abbott and C. Branciard, [Quantum circuits with classical versus quantum control of causal order](https://arxiv.org/abs/2101.08796), for the distinction between classical schedules and coherent causal routing.
4. H. J. Woerdeman, [Minimal rank completions for block matrices](https://doi.org/10.1016/0024-3795(89)90695-2), for the classical triangular completion problem.
5. D. B. West, [“Poly-unsaturated” posets. The Greene–Kleitman theorem is best possible](https://doi.org/10.1016/0097-3165(86)90118-4), for the chain-partition characterization of maximum unions of antichains.

The proposed operational tradeoffs and the one-bit mixture construction require independent mathematical review. The classical ingredients have substantial prior literature. No claim of publication priority is made.
