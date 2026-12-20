# Three regimes for the depth of a noisy quantum process

**Candidate result.** A path of $n$ independently accessible quantum laboratories has $n-1$ identical links. Preserve the joint private records under arbitrary interventions. How many sequential batches of calls are necessary? Under the precise assumptions below, the answer for fixed nonzero error can grow linearly, logarithmically, or remain bounded. The third case admits an **exact** bounded-round implementation at every path length, even for an arbitrarily small fixed admixture of complete depolarization into the identity channel. The bound can depend very strongly on the channel. The proof uses a randomized partition into runs and a deferred correction on the last wire of each run.

The lower bounds allow a specified class of coherent superpositions of batch schedules. They use the zero-error channel exclusion theory of Duan, Severini and Winter [1], with a direct finite construction. The upper bounds use ordinary randomized schedules. These results concern open processes, with unrestricted external computation and memory. They supply no bound on physical gate depth, memory cost or the cost of preparing ancillary states.

## 1. Statement and interpretation

Use a finite-dimensional memoryless quantum channel $\mathcal N$ with input dimension $d$. Restrict its output to the support of $\mathcal N(I)$, of dimension $b$. All ideals arrive in that space. Larger laboratory ports can be handled by inclusion on upper bounds and local projection with fallback into the support on lower bounds. Use unnormalized Choi convention
$$
 J=\sum_{ij}\mathcal N(|i\rangle\langle j|)\otimes |i\rangle\langle j|,
 \qquad \operatorname{Tr}_{\rm out}J=I_d .
$$
Call a **replacer component** present if $J\ge c\,\sigma\otimes I_d$ for some density matrix $\sigma$ and $c>0$. This is exactly the ability to decompose $\mathcal N$ as a convex mixture with a positive probability of a channel that discards the input and produces a fixed state. Equivalently its support contains $u\otimes\mathbb C^d$ for some nonzero output vector $u$. To see the converse, lower-bound $J$ on its support by its least positive eigenvalue. A rank-one $\sigma$ suffices.

Each edge of a directed acyclic graph carries $k$ independent uses of $\mathcal N$ in parallel. Laboratories may share entanglement, act jointly on all incoming systems, emit one system per outgoing channel use and keep arbitrary private records. A simulator calls each lab exactly once and has no access to the private records. It may use arbitrary auxiliary quantum computation between batches. No lab output from a batch can be used to supply any input to that batch. There is no postselection. The error is the supremum, over lab strategies, of the trace distance of final joint private states, with trace distance normalized to lie in $[0,1]$. Let $R_n(\epsilon)$ denote the minimum number of batches for error at most $\epsilon$ on a path of $n$ labs. Classical adaptive schedules and the coherent model specified in Section 2 obey the same following bounds.

**Theorem 1.** For every fixed $0<\epsilon<1$, as $n$ tends to infinity:

- If there is **no replacer component**, for every fixed $k\ge1$, $R_n(\epsilon)=\Theta(n)$. For any specified $\epsilon$ one can choose a constant $k$ giving $R_n(\epsilon)=n$ for every $n$. This last statement extends to the exact height of every finite directed acyclic graph, counting vertices in a longest directed path.
- If a replacer component exists and **$J$ is singular**, then $R_n(\epsilon)=\Theta(\log n)$ for every fixed $k\ge1$.
- If **$J$ has full rank**, $R_n(0)=O(1)$ for every fixed $k\ge1$. In particular this holds for every channel $(1-p)\operatorname{id}+p\,\mathcal D$ with $p>0$ and $\mathcal D$ completely depolarizing.

For either singular case, $R_n(0)=n$ for every $k\ge1$. In fact the exact cost on any finite acyclic graph with singular links is its height. All constants may depend on the channel, the bundle size and the tolerance. The middle and last upper bounds are for paths. They need not hold in networks with many parallel routes.

**Example with no perfect one-bit transmission.** The qubit channel choosing $X,Y,Z$ Pauli conjugation uniformly shrinks the Bloch vector by a factor $-1/3$. Every one-use output on an ordinary unassisted input is positive definite. The channel can even be implemented by measuring a uniformly chosen Pauli basis and preparing the opposite eigenstate. Its Choi support is the orthogonal complement of a maximally entangled vector, which excludes every subspace $u\otimes\mathbb C^2$. A Bell measurement with four possible labels always excludes the true mask in the test below. Thus one copy suffices for linear growth at every fixed $\epsilon<1$. On a path, adding any positive amount of complete depolarization changes this growth to bounded exact round count.

## 2. Why interference between schedules does not defeat the test

This is a batched version of the causal-correlation argument for quantum-controlled circuits [2]. A coherent simulator has a direct sum of orthogonal sectors at each call layer, indexed by $(S,A)$ where $S$ is the set of already invoked laboratories and $A$ is a batch disjoint from $S$. The remaining systems carry arbitrary quantum memory and the port states. Calls act coherently and in parallel in each sector, leaving the sector index in place during the calls. Each intervening isometry maps sectors with common completed set $S'=S\cup A$ into the direct sum of sectors $(S',B)$ for the next batch. It may interfere amplitudes from different paths to that set. Retain any discarded environments. Begin with $S=\varnothing$ and end with all labs called. Empty batches allow padding. Private lab implementations can be taken isometric, including their records. This class includes classical adaptive schedules and coherent reordering with recombination. We make no claim about arbitrary process matrices or models permitting multiple invocations.

Use the following particular labs. Preassign independent uniform classical labels $x_v$, possibly vectors of independent labels. A lab first produces a private outcome $y_v$ using an instrument independent of its own label. It then uses $x_v$ to prepare or process its outgoing systems, without changing its stored outcome. Ancillas shared across labs are independent of the labels. A verifier collects all labels and outcomes only after the calls.

**Batch lemma.** The resulting joint law of $(x,y)$ under any such coherent simulator is attainable by a classical stochastic prediction algorithm with the same batch limit. At each batch it selects unused sites and predicts all their $y$ before learning any of their $x$. This representation is for the specified test statistics.

**Proof.** Fix the external labels and purify the circuit. At the start of a call layer project the vector in sector $(S,A)$ onto specified private records $y_S$. Its squared norm depends only on $x_S,y_S$ and the sector and layer. No uncalled label has been used. Project also onto newly produced $y_A$ immediately after their instruments. The resulting squared norm still depends only on $x_S$ among the labels. Subsequent label-dependent isometries in that batch preserve this norm. Summing over $y_A$ recovers the original norm. The instruments may share entanglement, since the incoming measurements are completed before any local label-dependent step, with local operations on different sites commuting.

For fixed $S',x_{S'},y_{S'}$, sum the new squared norms over all $(S,A)$ with $S\cup A=S'$. Orthogonality before the routing isometry and norm preservation give exactly the sum of the next layer's sector weights over the pending choices $B$. The isometry never touches the private records. Individual next-sector weights can involve interference, which this sum identity permits.

The classical algorithm divides each joint weight for $(S,A,y_S,y_A)$ by the total starting weight at $(S,y_S)$ to pick $A,y_A$ given $x_S,y_S$. Zero-weight states can be ignored. Induction using the sum identity reproduces the terminal law for every fixed vector of labels. Thus no actual schedule measurement has been inserted. $\square$

Consequently the fresh-symbol lower bounds for deterministic parity and binned passive routing in the earlier mixer construction survive this coherent schedule model. Each site privately records the classical input before emitting its fresh symbol. The same holds for the adaptive rank-test converse of the earlier linear process theorem, which depends only on this transcript.

## 3. Exclusion from a singular Choi matrix

A sender and receiver share a fresh maximally entangled pair of input dimension $d$ for each tested link. The sender applies a uniformly random shift-and-phase unitary $U_x$ to its half and emits that half. There are $d^2$ masks. The receiver measures its half together with the arriving payload, storing an outcome $y$ before encoding any outgoing masks. Edge resources are independent. Ideally the receiver state conditional on $x$ is
$$
 V_x(J/d)V_x^\dagger,\qquad V_x=I_b\otimes U_x^{\mathsf T}.
$$
The average over masks conjugating an operator $Z$ is $(\operatorname{Tr}_{\rm in}Z)\otimes I_d/d$, by averaging phases then shifts.

If $J$ is singular take a unit vector $w$ in its kernel. Use measurement effects $d^{-2} V_x|w\rangle\langle w|V_x^\dagger$ labelled $x$ and one remaining effect labelled $\bot$. Their sum without the remainder is at most identity. An informative outcome $y\ne\bot$ always satisfies $y\ne x$ on the ideal channel. The probability $s$ of an informative outcome is positive since the average receiver state is positive definite on the restricted output times reference. These events are independent across ideal links.

Call an edge **cut** if its sender is invoked no earlier than its receiver in the classical prediction representation. On an informative cut the prediction is committed before the sender's uniform mask is revealed. The conditional chance of passing that exclusion is $q=1-1/d^2$. For several fresh masks revealed in the same batch these probabilities multiply. If $C$ counts informative cuts and $G$ denotes no false exclusions anywhere, then
$$
                 \mathbb E_{\rm sim}[\mathbf 1_G q^{-C}]\le 1.       \tag{1}
$$
Indeed on each batch reveal the sender masks after the predictions, multiplying the running weight by $q^{-1}$ on each passed informative cut and zeroing it on failure. All cut predictions tested then are already known, and the fresh masks are independent given the classical prediction history. Dropping successes on other failed checks gives the inequality. The verifier never needs to see the cut set.

A shorter than height schedule forces a cut along a longest path. In an exact simulation no false exclusion may occur, so (1) forces $C=0$ almost surely. But all edges of the path are informative with positive ideal probability. In fact, if $h$ is the path height and $\epsilon$ is the error, then $\Pr_{\rm sim}(G)\ge1-\epsilon$ and $\Pr_{\rm sim}(G,C\ge1)\ge s^{h-1}-\epsilon$ by testing the event that all path edges are informative and all exclusions pass. Inserting these bounds in (1) gives $\epsilon\ge(1-q)s^{h-1}>0$, also ruling out an unattained zero infimum. This proves the exact assertion, using just one channel per link and ignoring other copies.

For a path of length $n-1$ and $r$ batches, split its edges into $\lfloor(n-1)/r\rfloor$ disjoint strings of $r$ consecutive edges. Each all-informative string forces an informative cut. In the ideal network the number of such strings is binomial with mean $\mu=\lfloor(n-1)/r\rfloor s^r$. The event that all exclusions pass and at least $\mu/2$ strings are informative has ideal probability at least $1-\exp(-\mu/8)$ and simulated probability at most $q^{\mu/2}$ by (1). Their difference lower-bounds the error. For $r\le c\log n$ with $c>0$ sufficiently small, $\mu$ diverges. This proves the logarithmic lower bound for every singular channel.

Conversely, a positive replacer component of weight $p$ gives a component of weight $p^k$ on each bundled link. Draw these independently. The probability of $r$ consecutive non-replacement links is at most $n(1-p^k)^r$. On the complement, each surviving path can be executed in at most $r$ batches. The simulator may output an arbitrary allowed $r$-batch implementation on the exceptional draws, incurring error at most their probability. This proves the logarithmic upper bound for every fixed positive tolerance.

## 4. A projection on private systems removes the need for bundling

Write $P$ for the support projection of $J$ and
$$
             \lambda=\|\operatorname{Tr}_{\rm in}P\|_\infty/d .
$$
The equality $\lambda=1$ holds exactly when there is a replacer component. Indeed the sum of the squared projections of $u\otimes e_i$ for a unit output vector $u$ reaches $d$ exactly if every such vector lies in the support. This criterion also appears in the exclusion theory of [1]. We use it in a different test that needs only one use per link.

For a finite graph let $K_r$ be the fewest cuts over all assignments of its sites to $r$ batches. The following is a quantitative lower bound for **every** schedule in Section 2, including coherent control:
$$
                 \epsilon_r\ge1-\lambda^{kK_r}.                     \tag{2}
$$
For a single copy, let each lab store each incoming payload untouched and emit half a fresh maximally entangled pair for each outgoing link, privately retaining the other half. It ignores the incoming payloads for this preparation. The final verifier tests $P$ on the two private systems belonging to each link. They occupy disjoint tensor factors. In the ideal process all tests pass with probability one.

We cannot assume an actual classical schedule here because the verifier performs joint measurements. Instead, on a sector with called set $S$, let $\Pi_S$ be the product of the private support projections for edges with both endpoints in $S$. This projector depends only on the set. A call layer makes a transition from $(S,A)$ to completed set $S'=S\cup A$. Write $c(S,A)$ for the number of edges with sender in $A$ and receiver in $S'$. These are precisely the newly completed cuts. For any entering vector $\psi_{S,A}$ and the prescribed batch-call isometry $U_A$,
$$
 \|\Pi_{S'}U_A\psi_{S,A}\|^2
       \le \lambda^{c(S,A)}\|\Pi_S\psi_{S,A}\|^2 .                  \tag{3}
$$
Indeed the old projector commutes through the new calls. Drop the other new projections to get an upper bound. On the specified cuts the retained halves are freshly created and maximally mixed, independent of all receiver payloads, after tracing out the outgoing halves. The private test effect on each receiver payload is therefore $\operatorname{Tr}_{\rm in}P/d\le\lambda I$. The product bound holds for an arbitrarily entangled collection of receiver payloads.

With $t$ layers remaining define $v_t(S)$ as the minimum number of **additional** cuts needed to finish, counting a cut when its sender is called. This depends only on $S$, since any edge from an uncalled sender to $S$ is necessarily a cut. For any feasible next batch,
$$
                 v_t(S)\le c(S,A)+v_{t-1}(S').
$$
Weight the entering squared norms $\|\Pi_S\psi_{S,A}\|^2$ by $\lambda^{v_t(S)}$ and sum them. By (3) this quantity cannot increase through the calls if the new weight is $\lambda^{v_{t-1}(S')}$. The intervening routing isometry preserves the sum at each $S'$ **even when histories interfere**. Indeed $\Pi_{S'}$ acts only on private registers, and both the weight and projection are identical on every sector reaching $S'$. Before the isometry the incoming sectors were orthogonal, and after the isometry the new sectors are orthogonal. We can restrict to feasible sectors since each laboratory must be used exactly once. The starting weighted norm is $\lambda^{K_r}$. At the end $v_0=0$ and the sum is the verifier's acceptance probability. The trace distance is at least the resulting acceptance gap. For $k$ parallel uses take $P^{\otimes k}$, giving the power in (2).

On a path $K_r\ge\lfloor(n-1)/r\rfloor$, by splitting the edges into disjoint strings of length $r$. This proves linear growth at every fixed error below one when $\lambda<1$, even for $k=1$. Choosing constant $k$ with $\lambda^k<1-\epsilon$ then forces exact height at tolerance $\epsilon$ on every finite graph. More generally on a graph of different channels one may minimize the sum of the weights $-\log\lambda_e$ over cuts in place of the constant times $K_r$, by the same argument.

**Clock consequence.** On sites from the passive mixer construction, use any subgraph of strict comparisons containing all covers. The theorem realizes the minimum-batch clock at any specified tolerance with fixed-size noisy quantum links. The earlier uniform height limit therefore gives the proper-time ratio. In fact a **single copy per edge** suffices for the limiting conclusion at every fixed tolerance below one. For each strict interval and any fixed fraction $\alpha<1$ of its limiting height, the packing in the earlier processes.md, Section 6 gives a diverging number of edge-disjoint cover paths above this threshold almost surely. A shorter schedule cuts at least one edge on each, so (2) tends to one. Applying that argument on a countable dense family of inner intervals yields the uniform limit by continuity, since all those witnesses persist in larger intervals. No extra coordination of link strengths or increasingly fine detectors is needed. The number of ports incident to a lab can grow. This construction still requires access to the channels, independent preparations and verification of private outcomes.

## 5. A probability law for separated runs

Fix $0<\theta\le3-2\sqrt2$. On a line of $m$ marked positions there is a random subset whose maximal consecutive runs have the following property. For any specified distinct intervals $I_1,\ldots,I_j$ separated by at least one omitted position, the probability that **each occurs as a whole maximal run**, possibly along with others, is $\theta^{\sum |I_i|}$.

To prove this, prescribe inclusion probabilities for collections of intervals by this formula, zero for incompatible collections, and one for the empty collection. Invert by inclusion-exclusion to obtain the probability of exactly each collection. For a compatible collection this is $\theta^{\sum |I_i|}$ times the product of the quantities
$$
 Z_t=\sum_{S\subseteq\{1,\ldots,t\}}(-1)^{\#\operatorname{runs}(S)}\theta^{|S|}
$$
over the available gaps of lengths $t$ after removing the prescribed intervals and their nearest neighbors. Indeed extra allowed runs occupy exactly those gaps. The empty set has zero runs. Splitting sequences by their last bit gives
$$
 Z_0=1,\qquad Z_1=1-\theta,\qquad
 Z_t=(1+\theta)Z_{t-1}-2\theta Z_{t-2}.
$$
The discriminant is $1-6\theta+\theta^2\ge0$. Both characteristic roots are positive and the larger root $z_+$ is at most $1-\theta$, by squaring $1-3\theta\ge\sqrt{1-6\theta+\theta^2}$. Inductively $Z_t/Z_{t-1}\ge z_+$ by the recurrence. Thus the inverted probabilities are nonnegative. Inclusion-exclusion gives total mass one and the desired marginals.

Here is the algebraic use of this law. Suppose one block of wires has desired Choi matrix $B+L$. Partition a sequence of blocks into the maximal selected runs and the individual unselected blocks. Use $B$ on the latter. On a selected run of length $l$ use the joint matrix
$$
                        B^{\otimes l}+\theta^{-l} L^{\otimes l}.     \tag{4}
$$
The unconditional joint matrix is exactly $(B+L)^{\otimes m}$. In the formal expansion, a term with $L$ precisely at a subset $S$ occurs when all the maximal runs of $S$ are maximal selected runs of the draw. Its conditional coefficient $\theta^{-|S|}$ cancels their inclusion probability. This identity alone does not imply physical implementability. Positivity, the temporal order of the marginal channels and their implementation are the next steps.

## 6. Deferring a joint correction to the final output

Use the following consequence of purification [3]. A joint channel of many wires has a distinguished last output. Suppose tracing that output gives exactly the channel of all earlier outputs, with unused inputs discarded. Suppose these earlier outputs can be supplied by a given schedule that retains purifications and environments. Then the last output can be produced, once **all** sender systems have been collected, by acting solely on the retained memory and any unused inputs.

For a direct proof, dilate the given earlier-output circuit to an isometry from all sender systems into earlier outputs and memory, routing unused inputs to memory. A dilation of the desired full channel, treating the last output also as environment, dilates this same marginal. The span of memory vectors obtained by pairing the first dilation with arbitrary earlier-output basis vectors and arbitrary input basis vectors has the same Gram matrix as the corresponding span in the second dilation. The two spans are therefore related by an isometry. Extend it with fresh environment space if necessary. Acting with it produces the desired last output. This relation holds as an equality of open multilinear circuit tensors even if earlier outputs have already been consumed by other labs. Connecting a channel tensor to the lab operations is a linear contraction in that joint tensor. The physical schedule described below separately ensures that the construction has no loop.

**A two-batch example.** Use a single wire as a block and let $D=I_b/b\otimes I_d$ be the completely depolarizing Choi matrix. If
$$
 \|D^{-1/2}(J-D)D^{-1/2}\|_\infty\le\theta,
$$
take $B=D,L=J-D$. All matrices (4) are positive by the tensor norm bound. Tracing the last output kills the correction since $\operatorname{Tr}_{\rm out}L=0$, giving the depolarizing marginal with the last input discarded. Supply all earlier receiver systems as halves of purifications of fixed states. In batch one call every lab except the last receiver of each selected run. All senders needed for the runs have then been called since distinct runs have a separating unselected edge. Produce the selected terminal inputs by the dilation argument and call those remaining labs in batch two. This implements the full product exactly. For a qubit depolarizing link $\lambda\operatorname{id}+(1-\lambda)\mathcal D$ the condition is $3\lambda\le\theta$ for $\lambda\ge0$. A chain with a nonconstant link cannot be simulated exactly in a single batch, since one lab can signal to the next in the ideal network.

## 7. Exact constant rounds for every full-rank link

Treat the fixed bundle as a single channel. The new $J$ is positive definite. Choose $0<p<1$ small enough that $F=J-pD$ is positive definite. Set
$$
 r_0=\|J^{-1/2} F J^{-1/2}\|_\infty<1,\qquad
 h=\|J^{-1/2}(J-D)J^{-1/2}\|_\infty.
$$
Fix a positive $\theta$ from Section 5. Choose an integer block size $s\ge2$, independent of path length, with
$$
                h\,\frac{r_0^{s-1}}{1-r_0^{s-1}}\le\theta.           \tag{5}
$$
For a block of $s$ consecutive wires put $T=F^{\otimes(s-1)}$ and $C=J^{\otimes(s-1)}-T$. Both are positive definite. Define
$$
 B=C\otimes J+T\otimes D,\qquad L=T\otimes(J-D).
$$
Then $J^{\otimes s}=B+L$. The baseline $B$ has a mixture implementation with at least one depolarizing wire in every block. To see it, expand $J=F+pD$ in the first $s-1$ positions. Write $C=\sum_z C_z$ over the nonempty replacement patterns $z$, where $C_z$ is a tensor product of $F$ and $pD$ with at least one $pD$ factor. Set $B_z=C_z\otimes J$, with one extra index $*$ for $B_*=T\otimes D$. Each $B_z$ is a product channel times a scalar probability $w_z>0$, using $F/(1-p)$ for the nonreplacement factors. The probabilities sum to one. The pattern $*$ cuts the last wire. On every depolarizing wire one may implement the isometry $|\psi\rangle\mapsto|\Phi_b\rangle_{Y E_1}\otimes|\psi\rangle_{E_2}$ with $|\Phi_b\rangle$ maximally entangled. Thus the receiver port $Y$ may be supplied before the sender is called, retaining $E_1$ immediately and the sender input as $E_2$ on arrival.

The important point is to keep the baseline cuts available even on a selected run. All matrices at one position commute since $D$ is scalar. Define
$$
 L_z=C_z C^{-1} T\otimes(J-D),\qquad L_*=0 .
$$
Then $\sum_z L_z=L$, including the zero term. The correction at **each pattern** has zero partial trace over the last output and satisfies
$$
            \|B_z^{-1/2} L_z B_z^{-1/2}\|_\infty\le\theta .
$$
For $z\ne *$ the first $s-1$ factors reduce after normalization to $C^{-1}T$. In their common eigenbasis the ratio of an eigenvalue of $T$ to that of $J^{\otimes(s-1)}$ is at most $r_0^{s-1}$. Dividing by one minus this ratio and using (5) proves the claim.

Draw the selected runs on the line of complete blocks using Section 5. Independently on each block draw the pattern with probabilities $w_z$. For an unselected block implement $B_z/w_z$. For a selected run of length $l$ with patterns $z_1,\ldots,z_l$ the desired joint matrix conditional on these patterns is
$$
       \frac{\bigotimes_{i=1}^l B_{z_i}+
                    \theta^{-l}\bigotimes_{i=1}^l L_{z_i}}
                  {\prod_{i=1}^l w_{z_i}} .                        \tag{6}
$$
It is positive by the norm bound. Tracing the last output removes the entire correction, giving the product baseline marginal with the final input discarded. This proves trace preservation and gives exactly the hypothesis of Section 6. Averaging over patterns restores (4). Averaging over runs restores the joint Choi tensor of independent original links.

**Scheduling.** Discard the ordinary precedence requirement at each baseline depolarizing wire. For a selected run, defer the final receiver input until all senders of that run have been called, retaining all environments of its prior baseline outputs for the correction (6). Add precedence edges from every such sender to the final receiver. All these edges point along the line. Every path using only ordinary edges has at most $2s-2$ edges, since every complete block contains a break. No path can use two added edges. Indeed after arriving at the terminal of one selected run the path must cross at least one unselected block before reaching any sender in a later selected run. That block has a break, and no added edge starts in it. Thus each path has at most $2(2s-2)+1$ edges. Layering by the longest path executes the complete blocks in at most $4s$ batches. Any incomplete tail can be appended in fewer than $s$ extra batches. If there are no complete blocks, the ordinary sequential circuit suffices.

This proves the explicit length-independent upper bound $5s$ with zero error. The simulator uses random classical choices, entangled ancillary states and potentially very large joint operations. It has no need for access to a laboratory's internal state. The bound is not uniform as the least Choi eigenvalue tends to zero. The asserted singular-versus-full-rank distinction does not require experiments to distinguish a tiny positive eigenvalue from zero at fixed finite $n$.

## 8. A two-round regime even on branching networks

There is a simpler extension for sufficiently noisy links on general directed acyclic graphs. Form an undirected graph on the wires. Two distinct wires are adjacent when the head of one is the tail of the other. Let $\Delta$ be its maximum degree. On each wire let $J_e$ be the Choi matrix and $D_e$ the completely depolarizing matrix. If
$$
     \|D_e^{-1/2}(J_e-D_e)D_e^{-1/2}\|_\infty
        \le \theta=\frac{1}{20(\Delta+1)}
$$
for every wire, two batches suffice **exactly**, however tall the original graph.

We need a random subset of wires such that any specified pairwise disjoint and nonadjacent connected sets occur together as whole selected components with probability $\theta$ raised to their total cardinality. As in Section 5, inversion gives a probability law provided
$$
         Z(W)=\sum_{A\subseteq W}(-1)^{\#\operatorname{components}(A)}
                                    \theta^{|A|}\ge0
$$
for all induced subgraphs on wire sets $W$. Indeed after specifying the components, the free set excludes them and their neighbors. For $\Delta=0$ independent choices work. Otherwise write $t=\Delta/(\Delta+1)$ and prove $Z(W)\ge t Z(W\setminus\{v\})>0$ by induction, starting at $Z(\varnothing)=1$. Classify subsets containing $v$ by the connected component $C$ containing it. With $N[C]$ its closed neighborhood,
$$
 Z(W)=Z(W\setminus\{v\})-
      \sum_{C\subseteq W\,\mathrm{connected},\ v\in C}
               \theta^{|C|} Z(W\setminus N[C]).
$$
For $|C|=j$ there are at most $(4\Delta)^{j-1}$ choices by exploring rooted ordered spanning trees, encoding their shapes by $2(j-1)$ traversal bits and choosing a neighbor for each child. The ratio of the smaller partition function to $Z(W\setminus\{v\})$ is at most $t^{-(\Delta+1)j}\le4^j$, by successively deleting vertices and using $(1+1/\Delta)^{\Delta+1}\le4$. Thus the relative subtraction is at most $4\theta/(1-16\Delta\theta)=1/(\Delta+5)\le1-t$.

For a selected component $C$ use
$$
        \bigotimes_{e\in C}D_e+
                  \theta^{-|C|}\bigotimes_{e\in C}(J_e-D_e).
$$
The norm bound gives positivity. For other wires use $D_e$. In each selected component some edge ends at a site with no selected outgoing edge, by acyclicity and the adjacency rule. Tracing that output kills the correction. Supply the other receiver ports by the purified depolarizing baseline. Call all sites having selected outgoing edges in the first batch, and every other site in the second. Between the two, use Section 6 for the outstanding terminal outputs. The expansion argument of Section 5 applied to connected components proves exact equality after averaging.

This sufficient noise level depends on the graph. It need not be uniform for sampled Lorentz orders, whose degrees can grow. It shows that a high graph height and a detectable nonzero signal on every edge cannot alone certify a high intervention cost, even for exact simulation.

## 9. Checks and limits

The companion script quantum_check.py verifies the run law and expansion on short paths, checks positivity and the correction trace for small examples, tests the scheduling bound including breaks at block boundaries, and checks a related many-copy exclusion calculation from the support criterion. For the latter, if $P_k=P^{\otimes k}$ and $D=d^k$, solve $\operatorname{Tr}_{\rm in}[(I-P_k)(X\otimes I_D)(I-P_k)]=DI$. After division by $D$ the left-hand map differs from the identity by norm at most $3\lambda^k$ on Hermitian matrices in operator norm. The two single-projection terms are bounded by $\lambda^k$ from the partial trace, and the positive double-projection map has the same bound by its value on identity. For $3\lambda^k<1/2$ the Neumann series gives $\|X-I\|<1$. Twirling the positive operator inside the partial trace by all masks and dividing each effect by $D^2$ gives a conclusive exclusion measurement. This additional test, related to [1], is unnecessary for the projection proof. These tests are numerical or combinatorial checks, not formal proof verification.

The contribution proposed for independent review is the depth classification, in particular the exact length-independent simulation and the use of exclusion tests with coherent batches. The conclusive exclusion criterion itself has strong prior work [1]. The batching argument is closely related to [2], and deferred outputs use the standard quantum-network dilation principle [3]. Backward channel simulation has earlier probabilistic formulations [4]. No priority claim is made. All bounds concern a finite set of open calls and respect the specified resource accounting. They do not identify an ambient time coordinate, microscopic locality or physical energy cost.

[1] R. Duan, S. Severini and A. Winter, [On zero-error communication via quantum channels in the presence of noiseless feedback](https://arxiv.org/abs/1502.02987).

[2] J. Wechs, H. Dourdent, A. A. Abbott and C. Branciard, [Quantum circuits with classical versus quantum control of causal order](https://arxiv.org/abs/2101.08796).

[3] G. Chiribella, G. M. D'Ariano and P. Perinotti, [Theoretical framework for quantum networks](https://arxiv.org/abs/0904.4483).

[4] D. Genkina, G. Chiribella and L. Hardy, [Optimal probabilistic simulation of quantum channels from the future to the past](https://arxiv.org/abs/1112.1469).
