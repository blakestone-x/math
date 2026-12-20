# A clock from the minimum number of intervention rounds

**Research draft, 19 December 2026.** A long computation can sometimes be replaced by a short one with identical final observations. How much depth remains necessary if independent devices can change the computation while it runs? We solve a finite simulation problem exactly and use it to construct a conditional clock. In a family of random quantum networks, the minimum number of rounds at any fixed error below one converges after calibration to relativistic time separation. Even a nonzero fraction of saved rounds makes the optimal error tend to one.

The model supplies systems, a rule for possible composition, independently addressable devices and a probability law. It does not supply an elapsed duration or physical coordinates. The operational interface is a real assumption. We also give an interface on the same route for which the linear depth disappears.

## 1. A finite network and a precise cost

Take a finite set of laboratories. Each has one input port for each possible incoming link and one output port for each possible outgoing link. A link $e$ has payload dimension $d_e\ge2$. At its receiving end a classical flag says whether the payload arrived. The graph of possible links has no loops from a lab to itself. A hidden draw $F$ of probability $p_F$ selects an acyclic set of active links. Different draws can have different orders. Each active link is an identity channel from its sender to its receiver. On an inactive link the sender output is discarded and the receiver gets a fixed dummy and a zero flag. The probabilities are given, independent of the laboratory operations. Additional classical input labels specifying the branch are allowed if they are fixed by $F$.

**Interface.** Each lab is used once. It may apply an arbitrary quantum channel to its inputs and its share of a prior joint state. It returns the outgoing payloads and keeps a private quantum record. The joint initial state of the labs is independent of the simulator. An outside verifier can later collect all private records. The laboratories have no separate communication during the run. They have no clock reporting when they were called. The ideal network channels define the joint record state by ordinary circuit composition, averaging over the hidden draw.

**Simulator.** It knows the network law. It can redesign everything outside the labs, choose a classical schedule adaptively, use arbitrary quantum memory, auxiliary operations, parallelism and shared randomness, and prepare entangled inputs. All labs in one batch receive their inputs before any of their outputs are available. Later batches may depend on earlier outputs. Each lab is called exactly once in at most $r$ batches on every branch, with $r\ge1$. No access to private records, repeated attempts with the same lab, discarding unsuccessful runs or coherent control of which lab is called is permitted. Unused inputs are permitted, but the lab can record them. Classical flags can be regarded as dephased in a fixed basis on reception.

Define $\epsilon_r$ as the infimum over these simulators of the worst, over all allowed lab preparations and channels, of half the trace norm of the difference of the two joint private record states. This is a maximum distinguishability gap, on a scale from zero to one. Local gate count and synthesis time do not enter this round cost.

## 2. An exact formula

A schedule $s$ assigns each lab an integer in $\{1,\ldots,r\}$. Write
$$
C_r(F)=\min_s\prod_{\substack{e=(i,j)\in F\\s(i)\ge s(j)}}d_e^2.
$$
Empty products equal one. The minimum is over all assignments, with no requirement to follow the target order. In particular a link within one batch incurs the same cost as a reversed link.

**Theorem 1.** The optimal error is
$$
1-\epsilon_r=\max\left\{\sum_F x_F:\ 0\le x_F\le p_F,\quad
                         \sum_F C_r(F)x_F\le1\right\}. \tag{1}
$$
Thus a finite fractional knapsack problem, once the schedule costs are known, gives the best accuracy even against arbitrary classically adaptive quantum scheduling. Equal costs can be grouped together. This statement does not claim that finding a minimizing schedule is computationally easy.

**Achievability.** Fix $F$ and a minimizing schedule. Use the actual channel on every forward link. For each active link that is not forward, discard the sender output and supply an independent maximally mixed state at the receiver, still with the live flag. Set the rest of the flags as in $F$. This circuit can run in $r$ batches. On dimension $d$ the completely depolarizing channel is the uniform mixture of the $d^2$ shift and phase conjugations, including the identity. This follows directly by averaging the phases to remove off-diagonal entries and the shifts to average the diagonal.

For analysis, the same channel acts in the acyclic target graph. Replacing a link by this discard-and-prepare operation cuts its dependence on its sender. Its placement in the simulation yields exactly the same joint state as in the target graph with those channels replaced, even with initially entangled labs. Expanding their mixtures shows that the simulated record state contains the ideal $F$ record state with coefficient at least $1/C_r(F)$ in a convex decomposition.

Choose this simulation with probability $C_r(F)x_F$ and use any allowed circuit with leftover probability. For every lab strategy the ideal and simulated states share a positive subnormalized component of trace $\sum_F x_F$. Their trace distance is at most $1-\sum_F x_F$. This procedure does not know which component of the channel mixture was realized.

**Converse.** Use the same test labs for every simulator. Record all incoming flags and store the payloads privately without disturbing them. For each outgoing link supply half of a fresh maximally entangled pair, keeping the other half privately. Pair creation is independent across all links and independent of the incoming systems. In particular the lab emits the halves even when its own inputs are inactive. After the run, read the flags and test every claimed live link by the rank-one projection onto the maximally entangled vector of its two private halves. Invalid flag patterns or any failed test give a rejection. For valid flags and all tests successful, report $F$. Under the target this gives distribution $p_F$ and never rejects. Let $q_F$ be the simulator's probabilities for these reported outcomes.

We show
$$
\sum_F C_r(F)q_F\le1. \tag{2}
$$
To see why adaptivity does not evade the bound, analyze a test at the moment a batch returns its outputs. For each outgoing link whose receiver has already received its input, including in this batch, its flag has been recorded. If that flag is live, test that receiver payload against the sender's newly retained half. Before this test the fresh private half is maximally mixed and independent of the receiver payload. The success probability is exactly $1/d_e^2$ for every state of the payload, even conditioned on the schedule so far, all flag observations already made and earlier test results. Indeed the Bell projector has partial trace $I/d_e$. The other half just emitted has not yet been processed by the simulator. One may perform these tests in succession for this batch because the pairs are fresh and distinct.

Start with weight one. For every such test multiply by $d_e^2$ on success and set the weight to zero on failure. Leave it unchanged otherwise. Its expectation stays one by conditional expectation over a bounded number of tests. The test results are never supplied to the simulator. Testing private registers earlier in this calculation gives the same joint statistics as waiting until the end, since subsequent simulator operations do not touch these registers. This argument permits entanglement and measurement-dependent future scheduling. Conditioning on the complete future schedule at the start would be invalid.

On every accepted outcome $F$, the final weight is the product for the realized schedule and is at least $C_r(F)$. Other outcomes have nonnegative weight. This proves (2). The total variation distance of the reported distributions is $1-\sum_F\min(p_F,q_F)$, a lower bound on the trace distance. The choices $x_F=\min(p_F,q_F)$ are feasible by (2). This proves (1).

**Consequences.** For a deterministic graph, $\epsilon_r=1-C_r(F)^{-1}$. With qubit payloads a single necessary cut already costs error $3/4$. For random graphs and every number $a\ge1$,
$$
1-\epsilon_r\le \Pr\{C_r(F)<a\}+a^{-1}. \tag{3}
$$
Above the largest active height, or at it, a topological layering gives zero error. Height here counts vertices on a longest directed path. If there are $M$ edge-disjoint active paths with more than $r$ vertices, each schedule must cut at least $M$ distinct qubit links, so $C_r(F)\ge4^M$.

The one-link cost $1/d^2$ has a known probabilistic simulation precedent [1]. The claim here is the optimization of deterministic approximation for this entire class of networks, with a common test and adaptive schedules. Ordinary quantum networks and combs are standard [2]. We do not assign any universal cost to different simulation interfaces.

## 3. A lossy chain and the ten-round comparison

For $m$ labs in a line let the first $L$ be live and the remainder inactive, with $1\le L\le m$. More precisely the live links are the first $L-1$ consecutive links. If $L=\ell$, the minimum number of cut links is $\lfloor(\ell-1)/r\rfloor$. Cutting breaks the path into increasing runs of at most $r$ vertices. Conversely, repeat the round labels $1,\ldots,r$ along the path to attain the bound. For qubits put $s_j=\Pr(L\ge j)$ and set $s_j=0$ for $j>m$. Equation (1) becomes
$$
\epsilon_r=\frac34 \max_{k\ge1}\sum_{j=1}^k 4^{j-k}s_{jr+1}. \tag{4}
$$
Indeed for any $\lambda\ge0$ the dual objective for error is $\mathbb E\min(\lambda C_r,1)-\lambda$. Its maximum occurs at a breakpoint $\lambda=4^{-k}$ or zero. Summing its successive increments over the tails gives (4). Equivalently fill the cheapest capacity first in (1).

For 1,024 live intervention slots and ten batches the overlap $1-\epsilon_{10}$ is exactly $4^{-102}$, about $3.89\cdot10^{-62}$. This number assumes perfect links. For a lossy example with $s_j=(1-(j-1)/1024)^4$, the error instead follows (4). The simulator must make a distinct call to each of the 1,024 unknown labs, but it can call them in parallel. The bound concerns how well this parallelization can work.

**Which interface is being preserved?** Suppose only a final loss label from a known measurement with 1,024 strictly positive effects $D_j$ summing to $I$ is required. At a binary tree node let $G$ be the sum of its leaf effects. For child sum $H$ use amplitude $\sqrt H G^{-1/2}$. These amplitudes give a legal instrument and telescope to $\sqrt{D_j}$ at each leaf. The balanced tree has depth ten, optimal when no other randomness can supply the label [3]. The tree preserves all final label statistics, including on entangled inputs. It cannot implement the independent interventions specified in §1. These resources are different, and neither count is an elapsed time in seconds.

## 4. A signal that survives precisely in proportion to volume

Specialize to ordinary complex qubit filters. A checkpoint has a surviving amplitude map $K$ and a loss effect $X=I-K^\dagger K$. Relabeling the surviving output by a unitary is immaterial. In the interior $0<X<I$, use $K_X=\sqrt{I-X}$. Appending a strictly contractive filter $L$ to reach $Y$ is possible precisely when $Y-X$ is positive definite. Indeed
$$
L=K_Y K_X^{-1},\qquad I-L^\dagger L=(K_X^{-1})^\dagger(Y-X)K_X^{-1}.
$$
These are algebraic comparisons of possible circuit extensions. Independent Haar two-qubit gates with a clean binary auxiliary and two equal output blocks give independent uniform loss effects in the window $\mathcal W=(0,I)$ [4]. More generally we allow independent effects with density $\rho$ relative to affine volume.

**The carrier.** Let $s=(|01\rangle-|10\rangle)/\sqrt 2$. The four-qubit singlet sector is a known encoded qubit [5]. Two independent vectors are $s_{12}s_{34}$ and $s_{13}s_{24}$, with qubits returned to standard order. Their overlap has magnitude $1/2$. On their span every square matrix $L$ obeys
$$
L^{\otimes4}\big|_{\rm code}=(\det L)^2 I_{\rm code}.
$$
This follows from $L^{\otimes2}s=(\det L)s$. Encode one arbitrary qubit in this span, apply four copies of the extension, and declare a live link only if all four survive. On success decoding implements the identity on the payload, including when it is entangled with another system. Otherwise discard everything, including the detailed failure pattern, and emit a dummy with a zero flag. The success probability is independent of the input and equals
$$
p(X,Y)=|\det L|^4=\frac{R(Y)}{R(X)},\qquad R(X)=\det(I-X)^2 . \tag{5}
$$
Thus disjoint bundles of four filters realize independent erasure links even with entangled inputs. Coarse failure with discarded payload has complementary effect $(1-p)I$ on the code, so it reveals no further information to subsequent labs.

For a uniform fresh checkpoint $Z$, $R(X)=\Pr(X<Z<I)$. The change of variables $Z=X+\sqrt{I-X}\,U\sqrt{I-X}$ has Jacobian $\det(I-X)^2$ on two-by-two Hermitian matrices. In an eigenbasis the two diagonal coordinates scale by the respective eigenvalues of $I-X$, while the two off-diagonal coordinates together scale by their product. Hence (5) is also a conditional volume ratio. Every path from $X$ to $Y$ has the same probability of complete transmission, however many links it contains. For nonuniform sampling (5) still holds for the carrier, while the volume statement refers to uniform affine volume.

**The network postulate.** Draw $n$ checkpoints. Connect each strict cover $X<Y$ by one independent flagged link (5). A cover means no sampled checkpoint strictly between them. At each vertex the independent lab has one payload per incident port. It can act jointly across ports and retain records. Each outgoing port uses its own system. No copying of a quantum state is asked for. There is no chosen global route or global timing schedule. This rule promotes possible extensions to a specific network of open communication channels. It is an extra physical choice, and vertex degree, hardware and local processing are not bounded here.

## 5. A fixed-error clock without selecting a route

For an interval $A<B$ of effects take the induced network of sampled vertices strictly inside, discarding outside links. Covers between retained points are unchanged by order convexity. Let $H_n$ be its height before link losses, and $D_n(\varepsilon)$ the fewest rounds with error at most $\varepsilon$ for the random link law conditional on the sampled points. Fix $0\le\varepsilon<1$ independently of $n$. We allow arbitrarily high but fixed error.

Use coordinates $X=tI+\mathbf x\cdot\sigma$ only to analyze the resulting order. Then $\det(dX)=dt^2-|d\mathbf x|^2$ and the comparison above is $dt>|d\mathbf x|$. Here $\sigma$ denotes the three Pauli matrices. Coordinate volume $dt\,d^3\mathbf x$ fixes the density convention. Write
$$
\mathcal T_\rho(A,B)=
\sup_\gamma \int \rho(\gamma)^{1/4}
  \sqrt{\dot t^2-|\dot{\mathbf x}|^2}\,du, \tag{6}
$$
where $\gamma$ ranges over increasing absolutely continuous paths from $A$ to $B$ with nonnegative quadratic increment. The parameter $u$ only describes a curve. Let $\kappa_4$ denote the positive flat chain constant in these volume units.

**Theorem 2.** If $\rho$ is continuous and strictly positive on the compact interval, with iid sampling from a probability density on the window, then
$$
n^{-1/4}H_n\ \longrightarrow\ \kappa_4\mathcal T_\rho(A,B),
\qquad n^{-1/4}D_n(\varepsilon)\ \longrightarrow\
\kappa_4\mathcal T_\rho(A,B) \tag{7}
$$
almost surely for nested iid samples. The endpoints may include zero and identity when the density extends continuously and positively there. More strongly, fix $0<\alpha<1$. With sampling probability tending to one the optimal simulation error for any $r\le\alpha\kappa_4 n^{1/4}\mathcal T_\rho(A,B)$ is at least
$$
1-\exp\left[-c_\alpha (n/\log n)^{3/4}\right] \tag{8}
$$
for some constant $c_\alpha>0$ depending also on the interval and density. The bound concerns the operational error conditional on the checkpoints. With a change of constants the exceptional sampling probability can be made summable.

**First limit and upper bound.** The flat cone height theorem is a special case of random order results [6,7]. The accompanying proofs in depthshape.md and curvature.md give the homogeneous and continuous-density statements. Briefly, compare local point samples with constant-density samples by thinning a common Poisson process. For an upper bound divide a chain into thin fixed time slabs, compare within each slab using its first and last vertices, and join their chords. Uniform continuity of the fourth root of the density controls the error in (6). For the lower bound concatenate chains in successive small intervals along a trial curve. The reverse triangle inequality for the quadratic length and refinement of the partition give its full weighted length. Finally sandwich fixed sample size between nearby Poisson means. Topological layering implements the entire network in $H_n$ rounds conditional on any active subgraph, so $D_n(\varepsilon)\le H_n$.

**Many disjoint paths near the maximum.** We give details because a single longest path can be lost with appreciable probability. Denote the positive value of (6) by $T$. Choose a piecewise linear path, parametrized by $t$, of weighted length greater than $\alpha T$ with slack. Its spatial speed can be taken strictly less than one on each piece. Indeed approximate a trial curve by chords with the local continuity estimate just used, then mix the spatial coordinates at each time with a small proportion of the straight path with the same endpoints. The endpoints are strictly ordered. Trim short initial and final portions. The resulting graph lies in a compact subset of the open interval, and its weighted length still exceeds $\alpha T$. Small fixed spatial translations keep it inside that subset enlarged slightly and retain a common positive slack by continuity. In particular $R$ is bounded below there.

Let $\ell=(C\log n/n)^{1/4}$ with a sufficiently large fixed $C$. Pack a fixed small three-dimensional ball of translations with a grid of spacing $20\ell$, obtaining at least $c\ell^{-3}$ translated paths. Split each straight piece into equal time segments of lengths in $[\ell/2,\ell]$ for large $n$. Take the order interval between each consecutive pair of subdivision points. Each such cell lies within spatial distance $2\ell$ of its translated path at the same time, by the speed bound. Any order interval spanning two consecutive cells stays within $4\ell$ by the same argument. Tubes for distinct paths are therefore disjoint.

Each cell has probability mass at least $c_0\ell^4$ with $c_0>0$ uniform over all paths and cells. This uses the finitely many strictly timelike slopes, the positive lower density and the scaling of interval volume. There are $O(\ell^{-4})$ cells in total. The chance of an empty one is bounded by $O(\ell^{-4})\exp(-n c_0\ell^4)=o(1)$ for large $C$.

In each cell the height exceeds
$$
(1-\eta)\,\kappa_4 n^{1/4}
   \big(\inf_{\rm cell}\rho\big)^{1/4}\sqrt{\det(\Delta X)}
$$
with probability tending uniformly to one, for any fixed $\eta>0$. To see uniformity, thin the iid points in the cell down to the constant density given by its infimum. The resulting count is binomial with mean bounded below by a positive multiple of $\log n$. Conditional on its size, this subcloud is uniform. All such diamonds are affinely order-equivalent to the unit diamond by congruence. The ordinary uniform height limit and binomial concentration apply uniformly because the minimum mean diverges. This argument only bounds each individual bad-cell probability.

For a summable bound, couple to a Poisson prefix of mean $(1-\xi)n$ from the same iid sequence, where $\xi$ is small enough that $(1-\xi)^{1/4}>1-\eta$. Except with probability exponentially small in $n$ this prefix is contained in the sample. The preceding estimate holds in that prefix too, using its Poisson count and the slack in the inequality. All its cell counts and configurations are independent across the disjoint cells. For any fixed small fraction $b>0$, the chance that over $b$ of all cells are bad is at most $\exp(-c_b n/\log n)$ for all large $n$, by a binomial tail bound with the maximum cell failure probability tending to zero. Each translated path uses the same cell count. Thus at least a fraction $1-\sqrt b$ of paths have bad fraction at most $\sqrt b$. The same lower bounds hold for the full sample. Increase $C$ so the earlier empty-cell bound is summable. The displayed deterministic contributions form uniform Riemann sums, each bounded by a constant times $n^{1/4}\ell$. Choose $\eta$ and $b$ sufficiently small relative to the slack. Concatenating a longest chain in each cell, including at least one point in any bad cell, gives more than $\alpha\kappa_4 n^{1/4}T$ vertices on each good path. Consecutive chosen vertices are comparable. Saturate every gap by adding points until every consecutive pair is a cover. The inserted points lie between points from the same or adjacent cells, hence remain in the disjoint tubes. This proves the required packing for the actual cover graph.

**From packing to distinguishability.** Conditional on the sampled graph choose one saturated chain in each good tube. The probability all its links are active telescopes by (5) and is uniformly bounded below by a constant $p_*>0$, since the tubes stay inside a compact interior region. The selected chains are disjoint, so these events are independent conditional on the graph. A binomial lower-tail bound gives at least a fixed positive fraction of $c\ell^{-3}$ fully active paths except with probability exponentially small in $\ell^{-3}$. For every hidden branch containing this many paths, any $r$-round schedule cuts at least one distinct link per path. Apply (3) with $a$ equal to four to the power of that many paths. Absorbing fixed factors proves (8), and then (7).

**Calibration.** With uniform gates the maximizing path in (6) is straight by the reverse triangle inequality. Normalizing by the cost in the whole window gives, for each fixed interval and each fixed allowed error,
$$
\frac{D_n(\varepsilon;A,B)}{D_n(\varepsilon;0,I)}
\ \longrightarrow\ \sqrt{\det(B-A)}
=\sqrt{(\Delta t)^2-|\Delta\mathbf x|^2}.
$$
Finite collections of marked intervals can be calibrated together. A constrained route uses the sum of the separately measured interval costs if its segments are required to run in succession. Nothing in (7) equates the cost of an unconstrained parallel union of tasks to that sum.

## 6. How many ports and private records are necessary?

**Restricted test.** For a fixed fraction $\alpha<1$, choose $k$ of the long disjoint paths obtained above before drawing active flags. For the moment $k$ is a constant. We need only compare the live flags and payloads on these paths. In fact a lab can read one classical bit on its tested incoming port and send a fresh independent fair bit on its tested outgoing port, keeping both privately. Other ports can be ignored. Accept if at least $kp_*/2$ selected paths are fully live and every measured live link transmits its bit correctly. Under the target the rejection probability is at most $\exp(-kp_*/8)$ by the binomial lower-tail bound.

Under a simulator with the proposed shorter schedule, any fully live tested path contains a cut link. On each cut link with a live flag the receiver's classical record has already been fixed when the sender produces the fresh bit. Apply the weight argument from §2 on just the tested paths with multiplier two for a successful guess. It bounds the simulated acceptance probability by $2^{-kp_*/2}$. Thus for any fixed $\varepsilon<1$, choose $k$ large enough to make the acceptance gap exceed $\varepsilon$. The witness inspects only $O(k n^{1/4})$ bits and flags on typical samples by the upper height theorem. It still requires post-run comparison and selection of the paths from the known network. It uses no measurement of physical time or joint quantum memory. It proves the same limiting lower bound even for a purely classical version of the open communication test.

**A single sparse wiring for all intervals.** Suppose the density extends positively and continuously to the closed unit window. Order the $n$ iid points by their sample indices, which are independent of their positions in the order in the sense of exchangeability. Use the first $2L_n$ as $L_n=\lceil\log^2(n+1)\rceil$ consecutive pairs for large $n$. Build the full cover graph once. For each pair $(a,b)$ with $a<b$, take a longest directed path of still unused vertices in its open interval, using only edges of the original cover graph. If no vertices are available, skip it. Reserve the vertices of the chosen path, keep just its links, and go to the next pair. Tie breaking uses only sample indices. All other links are omitted. This procedure sees the partial order, with no interval query, transmission draws, target density or geometric coordinates. Path computation is an offline design cost. It is not included in the round count.

The resulting graph has at most one incoming and one outgoing qubit per lab and $O(n^{1/4}\log^2 n)$ retained links almost surely eventually. Despite that restriction, the limit (7) for the required rounds holds simultaneously and uniformly in absolute error on every marked subinterval, with intervals specified by the original checkpoint order. This last qualification matters. The sparse graph by itself need not determine the original order.

**Proof.** Fix $A<B$ and a strict fraction of its duration. Choose an interior interval with endpoints $A',B'$ having more than that duration fraction. One can trim a near-optimal strictly timelike polygon as in §5. There are open neighborhoods of potential anchors strictly between $A,A'$ and $B',B$ respectively. Each fresh ordered pair lies in the two neighborhoods with fixed positive probability, so a positive fraction of $L_n$ pairs do so almost surely eventually by an exponential tail bound. No independence of the anchors from the cover graph is needed.

In $(A',B')$ the packing argument of §5 gives at least $c(n/\log n)^{3/4}$ disjoint original cover paths above the required length. Prior choices have used at most $L_n H_n(0,I)$ vertices. This is of lower order than the number of candidate paths. Therefore an intact path remains for each favorable anchor pair. The greedy path selected for that pair is at least as long. It lies entirely in $(A,B)$, and by choosing the anchor neighborhoods with compact closures in the interior, its complete survival probability is bounded below by a positive constant. The selected paths are disjoint. Apply the restricted test to any fixed number of them. This proves the lower limit for this interval, and the full graph height supplies the upper limit.

For uniformity the upper bound uses compact-uniform height convergence. For a lower bound, apply the fixed-interval result on a countable dense set of strict endpoint pairs. Any smaller interval contained in a queried one retains all its selected paths. The function $\mathcal T_\rho$ is continuous on the compact set of weakly ordered pairs. To see this, use the flat upper bound at null separations and trim interior paths for lower semicontinuity. For the upper limit on a sequence of varying endpoints, extend near-optimal paths constantly outside their time domains, extract a uniformly converging spatial subsequence by the speed bound, and bound lengths by sums of chord durations times the maximum density root on each corresponding short path piece. At fixed partition the bound passes to the limit by continuity, clipping the end pieces. As the mesh shrinks, chord velocities converge almost everywhere to the limiting derivative and the bounded sums converge to the limiting path length. Thus the upper limit is no larger than the supremum in (6).

For any $\delta>0$, the pairs of duration at least $2\delta$ form a compact set. Each admits a strictly interior interval with dense-set endpoints of duration within $\delta$ from below, and by continuity this remains true with $2\delta$ in a neighborhood. A finite subcover gives uniform lower bounds. Other intervals need only nonnegativity. Let $\delta$ decrease to zero. The same reasoning applies to the full graph. This proves the uniform assertion.

## 7. What could falsify this mechanism?

**Change the records.** Remove the lab interface and demand only terminal labels of a known measurement. The balanced tree in §3 defeats the serial lower bound. If the verifier cannot access the stored references or can inspect only a small local part of a large network, the error criterion changes. Even the restricted witness requires comparing records distributed across selected paths. No bound on the physical cost of this readout is asserted.

**Change the physical losses.** A fixed extra probability of losing each link breaks the telescoping survival estimate. A particularly clear obstruction is a single long chain with independent fixed survival probability $p<1$ on each link, stopped at its first loss. Truncating the live prefix at $r$ changes the law by at most $p^r$, uniformly in length. For fixed nonzero error, a bounded round count then suffices. This is a statement about that stopped line. Whether a more connected network tolerates such loss is a different question.

**Interpretation.** The derivation gives a required number of interaction rounds under a precise operational test. It uses directed composition, a choice of wiring on covers, independent link resources and the usual laws of quantum theory. It supplies no physical seconds, metric field dynamics, reason why nature uses this network or account of conscious passage. The same mathematical structure can be described statically. These distinctions matter when deciding what the result establishes about time.

## Primary sources and scope of the claim

[1] D. Genkina, G. Chiribella and L. Hardy, [Optimal probabilistic simulation of quantum channels from the future to the past](https://arxiv.org/pdf/1112.1469). Ideal-channel factor $1/d^2$.

[2] G. Chiribella, G. M. D'Ariano and P. Perinotti, [Theoretical framework for quantum networks](https://arxiv.org/abs/0904.4483). Circuit composition and programmable slots.

[3] E. Andersson and D. K. L. Oi, [Binary search trees for generalized measurement](https://arxiv.org/abs/0712.2665).

[4] T. Heinosaari, M. A. Jivulescu and I. Nechita, [Random positive operator valued measures](https://arxiv.org/pdf/1902.04751), Theorem 5.9 and Corollary 5.14.

[5] D. Bacon, J. Kempe, D. A. Lidar and K. B. Whaley, [Universal fault-tolerant computation on decoherence-free subspaces](https://arxiv.org/pdf/quant-ph/9909058), Eq. (4).

[6] B. Bollobás and G. Brightwell, [Box-spaces and random partial orders](https://doi.org/10.1090/S0002-9947-1991-0986685-9). Uniform height limits.

[7] E. Bachmat, [Discrete spacetime and its applications](https://arxiv.org/abs/gr-qc/0702140). Background on curve length and discrete orders.

The exact flagged-network optimization, its four-filter implementation and the many-path fixed-error limit are the research claims submitted here for scrutiny. The references establish ingredients. They do not independently verify this synthesis or establish priority.
