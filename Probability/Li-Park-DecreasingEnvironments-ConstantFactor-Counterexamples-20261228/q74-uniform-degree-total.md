# Uniformly bounded conductance and degree in the constant-factor decreasing-transience counterexample

Two independent internal mathematical/source audits passed ([A](q74-uniform-audit-a.md), [B](q74-uniform-audit-b.md)); priority provisional.

**Stronger companion to the full negative answer to Li–Park Question 7.4.** Source Rupert Li and Jiyun Park, *Recurrence and transience of random walks on monotonically changing environments*, arXiv:2609.28848v2 (25 September 2026), §7 Question7.4, https://arxiv.org/html/2609.28848v2#S7 . The question imposes deterministic decreasing conductances with limit bounded below by a fixed positive multiple of the initial conductances, and asks whether irreducibility and transience of the limit imply actual almost-sure transience. The exact source does not require a uniform bound on vertex totals; this companion achieves such a bound as well as bounded combinatorial degree. It builds on the separately frozen planar degree-four reset-corridor proof SHA dd4aac97093bb54b21e27ef1e7365c4fa83123b41fb11e6f8b20487836599141 and the bounded-weight binary-tree room technique of the opposite decreasing-recurrence editorial SHA fc98421e51b8a9455718022215db72374ef16c6bedeadf9960eb658d9a716a96. The former uses a planar spine and large static room weights; the present construction uses branching rails and unit-tree rooms, and does not assert planarity.

## 1. Theorem

For every fixed \(0<\alpha<1/8\), there is a connected countable simple graph of maximum degree five, with deterministic discrete-time conductances \(c_t\), such that:

* every edge has positive weight at most one, remains constant or decreases once by multiplier \(\alpha\);
* \(c_t\downarrow c_\infty\ge\alpha c_0\), and \(\sup_{t,v}\pi_t(v)\le5\);
* the random walk corresponding to every frozen network, including \(c_0,c_\infty\), is irreducible and transient;
* the actual time-inhomogeneous walk from any fixed starting vertex nevertheless visits every vertex infinitely often almost surely.

No lower bound uniform over all initial edge weights is asserted. The construction is discrete-time, and not claimed planar. This is a stronger instance of the already answered source question, not a new source-problem count.

## 2. A spherically symmetric branching skeleton

Choose a rooted infinite tree \(\mathcal T\) in which every vertex at depth \(n\) has the same number \(d_n\in\{1,2\}\) of children, and let \(N_n\) be the number of vertices at depth \(n\). We arrange
\[
 c_1(n+1)^{22}\le N_n\le c_2(n+1)^{22} \tag{1}
\]
for fixed positive constants. Explicitly take \(d_0=1\); in each dyadic depth interval \([2^h,2^{h+1})\) let \(d_n=2\) at the first \(\min(22,2^h)\) integers \(n\) and \(d_n=1\) otherwise. For all sufficiently large intervals there are exactly 22 branch levels per interval. Then \(N_n=2^{\#\{j<n:d_j=2\}}\) and (1) follows, since the exponent differs from \(22\lfloor\log_2 n\rfloor\) by a bounded constant. Levels are finite.

Take two copies of this tree, called the base tree and return tree, identified only at their common root \(o\). Each base edge from depth \(n\) to \(n+1\) has static conductance \(C_n=(n+1)^{-20}\). Each return edge from depth \(n\) to \(n+1\) has static conductance \(R_n=(n+1)^{-24}\).

For each base vertex \(v\) at depth \(n\ge1\), join it to its matching return-tree vertex \(\hat v\) by a disjoint corridor with \(m_n=K(n+1)^8\) internal vertices \(v^{(1)},\ldots,v^{(m_n)}\), where \(K\) is a sufficiently large fixed positive integer to be chosen in §6. Its first \(m_n\) edges, from \(v\) through \(v^{(m_n)}\), initially have conductance \(C_n\) and drop once to \(\alpha C_n\) at their prescribed later-internal-endpoint epochs. The last edge \(v^{(m_n)}\hat v\) stays static at
\[
 W_n=\frac{R_n}{K(n+1)^4}=\frac1{K(n+1)^{28}}.
\]
Note \(m_n=C_n/W_n\) exactly. Different corridors have disjoint internal vertices.

All vertices of the two trees and the corridors are called primary vertices. A primary vertex \(v\ne o\) receives a finite full binary tree room, attached at its root by a single edge from \(v\). Every edge of every room and its attachment has static conductance one; the room's depth (number of edges from its root to its leaves) will be finite and chosen deterministically. No room at \(o\). Define primary projection \(\bar X_t\) by identifying each room with its primary owner. Every nonroot base vertex or return vertex has at most two children, one parent, one corridor and one room attachment, hence degree at most five. Internal corridor vertices have degree three after attaching their room. Room vertices have degree at most three; the common root has at most four children across both copies. All weights at most one, thereby \(\pi_t(v)\le5\).

Every frozen network is transient, uniformly in all subsequent choices. Send the unit flow to infinity entirely along the base tree, dividing it equally among all level-\(n\) edges. Conservation holds because every vertex at a given level has the same child count. Its energy equals
\[
 \sum_{n\ge0}\frac1{N_{n+1}C_n}\le C\sum_{n\ge0}(n+1)^{-2}<\infty
\]
by (1). All these base conductances stay unchanged. The electrical finite-energy criterion gives static transience; every frozen network is connected and positive on all edges.

## 3. Finite primary groups and deterministic epochs

Order primary vertices by finite **groups**, not individually. Group zero is the root \(o\). For each depth \(n\ge1\), in succession list:

1. the group of all base vertices at depth \(n\);
2. for \(k=1,\ldots,m_n\), the group of all \(k\)-th internal vertices of corridors whose base endpoints have depth \(n\);
3. the group of all return vertices at depth \(n\).

Each group is finite by (1). Write \(G_j\) for group number \(j\ge0\), and \(P_j=\bigcup_{i\le j}G_i\) for the finite prefix. A primary vertex in \(G_j\) has group index \(j\), its room vertices copy that index. The stages corresponding to the groups at depth \(n\) constitute its block; there are \(m_n+2\) groups in that block. Let \(D(v)\) denote the initial sum of primary-edge weights incident to primary vertex \(v\). At depth block \(n\ge1\), every primary vertex has
\[
 D(v)\le4n^{-20};
\]
indeed the base parent edge is \(n^{-20}\), its children/corridor are smaller; internal corridor edges are at most \((n+1)^{-20}\); return parent/child/corridor weights are no larger than \(n^{-24}\). This bound is crucial: let
\[
 d_j^*=\sup\{D(v): v\in G_k,\ k>j\},\qquad
 d_j=\sup_{v\in G_j}D(v).
\]
Then
\[
 \sum_j d_j^*+\sum_j d_j<\infty, \tag{2}
\]
because each depth \(n\ge1\) contributes at most \(m_n+2=O_K(n^8)\) stages with \(d_j,d_j^*\le4n^{-20}\); the root terms are finite. We deliberately do not sum over individual vertices, whose level multiplicities grow rapidly.

Choose a positive summable deterministic sequence \(\epsilon_j\), for example \(2^{-j-10}\). Set \(T_0=0\). Having chosen integer \(T_j\), attach to every vertex of \(G_j\), \(j\ge1\), a finite full binary tree room of depth \(T_j+1\), all edges unit. This is a deterministic definition of a fixed graph (all future rooms will likewise be present at time zero after the recursion). At time \(T_j\), if \(G_j\) consists of the \(k\)-th internal corridor vertices at some depth \(n\), decrease across *all* those corridors the edge immediately behind that vertex towards the base endpoint, from \(C_n\) to \(\alpha C_n\). All other group epochs leave primary edge weights unchanged. Only these prescribed once-only decreases take place. During \([T_j,T_{j+1})\) the prescribed stage-\(j\) primary conductances stay frozen; transitions arriving at \(T_{j+1}\) use the preceding stage.

**Conditional holding estimate.** If at some time \(t<T_j\) the walk is in any vertex of a room belonging to a primary vertex \(v\in G_j\), or is at \(v\) itself, the conditional probability of taking a primary departure from \(v\) (to another primary vertex) before \(T_j\) is at most \(2D(v)\). Indeed at any visit to \(v\) the primary-departure hazard is at most \(D(v)/(1+D(v))\le D(v)\). On entering its room, the root-to-leaf depth \(T_j+1\) exceeds the remaining number of steps; before deadline the excursion cannot see a leaf, and exactly agrees with walk in an infinite full binary tree until returning to the parent \(v\). Its return probability from the room root is \(1/2\), by the biased distance chain (outward probability \(2/3\), inward \(1/3\)). Thus the probability of a further primary visit after a room excursion, before the deadline, is at most one half. Sum the departure hazards over the resulting geometric bound to obtain \(2D(v)\). For an initial state anywhere deeper inside the room, first wait until reaching \(v\) (if before deadline), and apply the same estimate there. The claim also holds conditionally on arrival at a stopping time, because the tree is static and the primary-edge hazard is uniform over time and past history. It bounds the chance of exiting that primary coordinate by any earlier deadline at most \(T_j\). Every room is finite, so after its epoch a frozen walk leaves it almost surely in finite time.

**Choosing durations.** Having fixed \(T_j\) and all rooms of groups up to \(j\), use the stage-\(j\) frozen network. Starting at any vertex whose primary coordinate lies in \(P_j\), first visiting any primary vertex outside \(P_j\) is almost surely finite: before such a visit the walk stays in the finite set consisting of the prefix and all its already-fixed finite rooms, and each state has a finite positive-probability path to outside. Any future room's depth is irrelevant before the first visit to its owner. Choose finite integer \(T_{j+1}-T_j>0\) so that failure to visit an outside primary by this elapsed time has probability at most \(\epsilon_j\), uniformly over that entire finite collection of starting states.

Impose also these finite hitting-time conditions under the same frozen law, uniformly over all current group vertices and their rooms:

* If \(G_j\) is a base level, starting at any base vertex in this group or its room, the first jump to a distinct primary vertex occurs by the duration with probability at least \(1-\epsilon_j\).
* If \(G_j\) is an internal corridor group, starting at any such vertex or its room, the first visit to its own base endpoint or to its next corridor vertex (which is the return endpoint for the last internal group) occurs by the duration with probability at least \(1-\epsilon_j\).

These stopped laws involve only finite collections of already assigned rooms before hitting the boundary. Each stopping time is almost surely finite in the frozen network (the relevant segment or single-room domain is finite with a path to the stopping boundary). There are finitely many current starts, and durations can be enlarged to meet both requirements. At return groups and root no extra condition is needed. This completes a deterministic recursion defining all room depths and all epochs, involving no realized trajectory. Every edge drop occurs at one finite epoch.

## 4. Summable stage defects for eventual holding of future groups

Unlike the large-room proof, we cannot union bound holding errors over every individual vertex in exponentially or polynomially wide levels. Instead use one defect event per deterministic stage, following the actual walk.

At stage \(j\), if the primary state at \(T_j\) belongs to some future group \(G_k\), \(k>j\), mark a defect if the primary state changes from that particular vertex before or at \(T_{j+1}\). By the conditional holding estimate and \(T_{j+1}\le T_k\), its conditional probability is at most \(2d_j^*\).

If the primary state at \(T_j\) is in \(P_j\), mark a defect if it fails to visit any primary vertex outside \(P_j\) by \(T_{j+1}\), or if after the *first* such visit it changes primary vertex again by \(T_{j+1}\). The first failure probability is at most \(\epsilon_j\) by the duration choice; conditional on the first outside-primary arrival, that vertex is in a future group \(k>j\) and the second failure probability is at most \(2d_j^*\) by the conditional holding estimate, since the deadline is at most its release epoch. If the first arrival happens exactly at the deadline there is no second failure.

Thus the unconditional probability of the stage defect, in either case, is at most \(\epsilon_j+2d_j^*\), a summable sequence by (2). By first Borel–Cantelli only finitely many defects occur almost surely. On this probability-one event, for every sufficiently late stage \(j\):

* if the walk starts at a future primary vertex it remains at that very primary vertex through the next epoch;
* if it starts in the prefix, it visits some future primary vertex by the next epoch and remains there after that first visit through the deadline (unless the first visit is exactly at the deadline, when it is already there).

In particular the primary group index at \(T_{j+1}\) is at least \(j+1\), irrespective of earlier failures. This yields
\[
 \operatorname{groupindex}(\bar X_{T_j})\ge j\quad\text{eventually a.s.} \tag{3}
\]
It also gives the following stronger path property needed below: for all sufficiently late times, a first visit to a primary vertex whose release epoch lies in the future is held until that release epoch. To verify, if the arrival occurs strictly inside a stage before its deadline and its group index exceeds the stage index, it is either the first entry to a future group from the prefix (and so held) or the stage already began at a future primary (in which case no change of that primary is permitted). If arrival occurs exactly at an epoch, use the next stage. Successive stages then keep this same primary vertex as long as its group index is in the future. Thus the stage-wise holding property joins continuously until the release epoch. This entire argument concerns the probability-one eventual absence of finite-stage defects, and does not condition on an infinite future event in any probability calculation.

## 5. Enhanced reset probability at a scheduled base depth

Let \(\theta_n\) denote the epoch of the base group at depth \(n\), \(\theta_{n,k}\) the epoch of the kth internal group of that depth, and \(\psi_n\) the epoch of the return group. By construction
\[
 \theta_n<\theta_{n,1}<\cdots<\theta_{n,m_n}<\psi_n<\theta_{n+1}.
\]
Let \(E_n\) be the event of visiting a return-tree primary vertex at depth \(n\) during \([\theta_n,\psi_n]\). The intervals are disjoint for distinct \(n\).

Condition on \(\mathcal F_{\theta_n}\) and on the primary state being some base vertex \(v\) of depth \(n\) (actual state may lie anywhere in its room). Starting there, we estimate the probability of an orderly reset trial that chooses the corridor from \(v\) to \(\hat v\), then visits its successive internal vertices before retreating to \(v\), each by their own scheduled epoch and held until that epoch, finally reaching \(\hat v\) by \(\psi_n\).

At the entrance stage, under the frozen stage law, the first departure to a distinct primary vertex chooses its primary neighbors proportionally to the primary conductances. Starting in any room only delays this, since rooms are finite and return almost surely, and repeated room excursions at the owner produce the same primary-departure ratios. The outgoing corridor has weight \(C_n\); the parent edge has weight \(C_{n-1}\), and up to two child edges each weight \(C_n\). Since \(C_{n-1}/C_n\le2^{20}\) for \(n\ge1\), the probability of choosing the corridor is at least
\[
 p_*=(2^{20}+3)^{-1}>0.
\]
At internal stage \(k<m_n\), all \(k\) edges behind are now \(\alpha C_n\), the next edge is \(C_n\). The frozen primary birth-death behavior on this path gives the usual resistance gambler's-ruin probability \(k/(k+\alpha)\) to hit the next endpoint before the base endpoint \(v\), from the kth internal vertex or any of its room states. At the last stage the forward edge is \(W_n\); since \(m_n=C_n/W_n\), the corresponding probability is \(1/(1+\alpha)\). These formulas follow by voltage increments proportional to edge resistances; rooms have no impact on the primary absorption law in a frozen stage.

Each stage-duration error loses at most \(\epsilon_j\) by the requirement in §3, and conditional holding after each successfully reached future internal vertex costs at most \(2d_{j+1}\) (its group follows immediately). The final return endpoint needs no holding to count as success. Multiplying conditional stage lower bounds, with the product-error inequality that replacing factors \(p_i\in[0,1]\) by \((p_i-\delta_i)^+\) reduces their product by at most \(\sum\delta_i\), gives
\[
 P(E_n\mid\mathcal F_{\theta_n})\ge
 \left[\frac{p_*}{1+\alpha}\prod_{k=1}^{m_n-1}\frac{k}{k+\alpha}-e_n\right]^+
 \ge [c_{\alpha,K}(n+1)^{-8\alpha}-e_n]^+
\]
on the stated base-depth event. Here \(e_n\) can be taken as the sum over the depth block of \(\epsilon_j+2d_j\); its sum over \(n\) is finite by (2), and \(c_{\alpha,K}=p_*e^{-\alpha}K^{-\alpha}/(1+\alpha)>0\), using \(\log(1+\alpha/k)\le\alpha/k\) and the harmonic-sum bound. In particular the conditional lower bounds \(p_n=[c_{\alpha,K}(n+1)^{-8\alpha}-e_n]^+\) have divergent sum for \(8\alpha<1\). This computation is conditioned solely on the actual epoch state and its past, not on a future synchronization event.

## 6. Return tree succeeds in reaching the root uniformly often

Return-tree primary vertices, their room attachments, and their incident corridor-end edges all have static weights. Ignore room excursions while on this tree. At any positive depth \(j\), the probability of choosing the corridor edge on the next distinct-primary jump is at most \(W_j/R_{j-1}\le 1/[K(j+1)^4]\). Conditional on not taking the corridor edge, the walk uses only the return-tree edges with their usual weighted transition ratios. Couple its primary depth, up to either corridor departure or root hit, to the radial birth-death walk of the static return tree, by considering a possible kill with the preceding probability at every positive-depth visit, otherwise making the return-tree step. This couples exactly because branching and conductances depend only on depth.

For the radial birth-death chain, the edge conductance from depth \(j\) to \(j+1\) may be taken as
\[
 B_j=N_{j+1}R_j,
\]
since the actual ratio of child to parent conductance at a depth-\(j\) vertex is \(d_j^{\rm tree}R_j/R_{j-1}\), equal to \(B_j/B_{j-1}\); here \(d_j^{\rm tree}\) is the child count in §2. By (1), \(B_j\) is bounded between positive constants times \((j+1)^{-2}\). The radial chain hits zero almost surely: its resistance to infinity \(\sum_j B_j^{-1}\) diverges, and the gambler's-ruin probability of hitting a high level before zero tends to zero from every fixed start. Its expected visits to \(j\ge1\) before zero starting at depth \(i\) are
\[
 G(i,j)=(B_{j-1}+B_j)\sum_{k=0}^{\min(i,j)-1}B_k^{-1}
 \le C j. \tag{5}
\]
To derive this exact expression, the probability of first visiting \(j\) before zero is the resistance fraction \(R(0,\min(i,j))/R(0,j)\), with \(R(0,l)=\sum_{k<l}B_k^{-1}\); for \(i\ge j\) this is one by recurrence. From \(j\), probability of hitting zero before a positive return to \(j\) equals \([(B_{j-1}+B_j)R(0,j)]^{-1}\), by taking the downward first step then gambler's ruin (the upward branch returns to \(j\) almost surely). The geometric visit count gives the formula. For the inequality, \(B_{j-1}+B_j=O(j^{-2})\), while the resistance sum is \(O(j^3)\).

A union bound over visits of the un-killed return radial chain, using (5), gives
\[
 P(\text{take any corridor edge before hitting root})
 \le \sum_{j\ge1}\frac{Cj}{K(j+1)^4}.
\]
The constant \(C\) here depends only on the fixed return tree and its weights, not on \(K\), since these are independent of corridor construction. Choose once and for all an integer \(K\) large enough to make this last bound less than \(1/2\); this determines all \(m_n\) and corridor end weights used above. Conditional on no corridor departure before the un-killed chain's root hit, the real path reaches the root in finite time almost surely (the number of radial steps is finite a.s.; every room delay is finite almost surely). It also cannot stay in the positive return tree forever without either hitting root or departing to a corridor, by this same coupling.

Consequently any entrance to the positive return tree or one of its rooms, at any time and given any past, has probability at least \(1/2\) of reaching root before a corridor departure. As in the previous reset-corridor proof, infinitely many return-tree visits imply infinitely many root visits almost surely: after any fixed time \(N\), if no further root visit occurs, infinitely many return-tree visits would require infinitely many completed failed episodes (since one infinite episode without root or departure has probability zero); repeated conditional probability bounds give at most \(2^{-k}\) for \(k\) consecutive failures. Let \(k\to\infty\) then take the countable union over \(N\). Thus
\[
 \{o\text{ has finitely many visits}\}
 \subseteq
 \{\text{positive return-tree primary vertices and rooms have finitely many visits}\}
 \quad\text{a.s.} \tag{6}
\]

## 7. Dynamic recurrence almost surely

Work on the probability-one eventual no-defect event of §4 and the implication (6). Suppose the root were visited only finitely often. Then after some finite random time the walk visits neither root nor any positive return-tree primary vertex or room. The finitely many primary vertices visited up to that time have bounded depth block indices.

After that time, any walk path among the remaining vertices can change base depth only by adjacent base-tree edges, unless it enters a corridor from a base vertex; such a corridor has only that base endpoint and one now-forbidden return endpoint, so it does not permit a jump to any other base vertex. Every entry to a new depth block via the base tree passes through its own base level. By (3), primary group indices grow without bound at the deterministic epochs. Thus for every sufficiently large depth \(n\), some base vertex at depth \(n\) must be first visited by its epoch \(\theta_n\): at that epoch the primary group index is at least the base group at depth \(n\), and after the last root/return visit any such primary state requires an earlier visit through base depth \(n\). Its first arrival occurs after the last forbidden-time cutoff for sufficiently large \(n\), since only finitely many vertices were seen before then.

If the first base-depth-\(n\) arrival occurs before \(\theta_n\), the eventual stage-wise holding property (§4) keeps that specific primary vertex and its room until its release epoch (the arrival is in a future group; for large \(n\) it occurs after the random finite initial stage defect cutoff). If arrival occurs exactly at the epoch it is already there. Consequently on the finite-root event,
\[
 \bar X_{\theta_n}\text{ is a base vertex at depth }n
 \quad\text{for all sufficiently large }n. \tag{7}
\]

Apply conditional Borel–Cantelli to events \(E_n\) of §5 with filtration \(\mathcal F_{\theta_n}\), noting \(E_n\) is measurable at \(\psi_n<\theta_{n+1}\). Their conditional probabilities are at least \(p_n\) on the depth-start event, and \(\sum_n p_n=\infty\). By (7), on the supposed finite-root event the sum of conditional probabilities diverges. Conditional Borel–Cantelli yields infinitely many \(E_n\) almost surely there. They give return-tree visits at infinitely many distinct times, contrary to (6). Thus the walk visits the root infinitely often almost surely.

Finally, for any fixed vertex \(z\), choose a finite path from root to \(z\). On any visit to root the conditional probability of following that path is uniformly bounded below by the product of \(\alpha c_0(x,y)/\pi_0(x)>0\) along its edges. Taking root visits separated by at least the path length and applying repeated conditional trials gives infinitely many visits to \(z\) almost surely. Countable intersection over vertices proves recurrence in the precise sense asked in Question7.4. The argument works from arbitrary fixed start, since the pathwise stage property (3) and conditional trial bounds do not depend on the initial state, and all finite histories concern only finitely many depth blocks.

## 8. Scope and attribution

Li–Park's Theorem1.9 and Remark5.4 explicitly left fixed-factor decreasing transience open; their Lemma6.2 directly supplied the static room synchronization idea. Our separate planar reset-corridor proof resolves Question7.4 already with bounded degree and unbounded room weights. The present stronger proof uses a polynomial-width transient base tree and recurrent return tree to keep each level's primary conductance tiny while preserving static transient flow, an amplified return-corridor success product, finite unit binary-tree rooms, and finite grouping to ensure **stage-level** summability rather than summability over all vertices. The electrical, birth-death, and Borel–Cantelli inputs are standard. Direct current v2 and open registry entry verified in the parent program, with no exact prior matching source ID in the live repository prior to this program. No novelty settled or external acceptance implied. Independent mathematical/source audits passed. This is the same named Question7.4 resolution program, not an additional result count; the stronger uniform-total and degree scope is distinct from the planar feature of the earlier proof.

