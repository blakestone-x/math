# Constant-factor decreasing conductances can turn transient static networks into an almost surely recurrent walk

Two independent mathematical/source audits passed ([A](audit-main-a.md), [B](audit-both-b.md)); priority provisional.

**Internally audited full negative answer to Li–Park Question 7.4, with a fixed planar graph of maximum degree four.** Source: Rupert Li and Jiyun Park, *Recurrence and transience of random walks on monotonically changing environments*, arXiv:2609.28848v2 (25 September 2026), §7 Question 7.4, https://arxiv.org/html/2609.28848v2#S7 . The question asks whether a discrete-time walk in deterministic decreasing edge conductances \(c_t\downarrow c_\infty\), with \(c_\infty\ge\alpha c_0\) for some fixed \(\alpha>0\) and irreducible transient limiting network, must itself be transient almost surely. The precise model is the discrete-time transition \(c_t(x,y)/\pi_t(x)\), where \(\pi_t(x)=\sum_y c_t(x,y)<\infty\). Their Thm.1.9 and Remark5.4 disprove decreasing transience without fixed-factor comparability and explicitly leave the constant-factor case open. Their Thm.1.10 addresses the opposite decreasing recurrence direction, a distinct result. The present answer retains the fixed-factor condition and all networks are statically transient.

## 1. Theorem

For every \(0<\alpha<1/6\), there exist a fixed countable, connected, planar simple graph of maximum degree four and deterministic discrete-time positive conductances \(c_t\) on its edges such that:

* each edge either stays constant or changes once by the multiplier \(\alpha\);
* \(c_t\downarrow c_\infty\ge\alpha c_0\), with every vertex's total conductance finite at every time;
* every frozen network \(c_t\), including \(c_0,c_\infty\), is irreducible and transient;
* nevertheless the actual time-inhomogeneous walk, from the root (indeed from any fixed starting vertex), visits every vertex infinitely often almost surely.

In particular the answer to Li–Park Question 7.4 is negative. No claim about arbitrary \(\alpha\ge1/6\) or conductances uniformly bounded above is made. The graph has uniformly bounded combinatorial degree, but its fixed weights at holding rooms are allowed to be large, as in the source model. The proof is discrete-time only.

The mechanism is a series of reset corridors. Each corridor is statically difficult to traverse from an outward-transient rail to a return rail. A deterministically timed sequence of once-only conductance decreases makes the chance of traversing its whole length before retreating decay as the corridor length to the power \(-\alpha\), instead of the usual inverse length. These enhanced reset probabilities form a divergent sum. Static pendant rooms synchronize the walk to the deterministic epochs. The use of holding rooms is directly credited to Li–Park §6.1 Lemma6.2; the reset corridor with product gambler's-ruin success and almost-sure eventual synchronization are the new construction ingredients.

## 2. Fixed graph and all static weights apart from rooms

Use two parallel rays, the main rail \(b_0,b_1,b_2,\ldots\) and the return rail \(r_0,r_1,r_2,\ldots\), identified only at root \(b_0=r_0=o\). For every \(n\ge0\), the edge \(b_n b_{n+1}\) has constant conductance \((n+1)^2\). Every edge \(r_n r_{n+1}\) has constant conductance 1.

For each \(n\ge1\), attach a disjoint corridor from \(b_n\) to \(r_n\), introducing \(m_n=4(n+1)^6\) internal vertices
\[
 v_{n,1},\ldots,v_{n,m_n}.
\]
The first \(m_n\) edges of the corridor, namely \(b_n v_{n,1}\) and \(v_{n,k-1}v_{n,k}\) for \(2\le k\le m_n\), have initial conductance
\[
 C_n=(n+1)^2.
\]
The last edge \(v_{n,m_n}r_n\) is static with conductance
\[
 W_n=\frac1{4(n+1)^4}.
\]
Thus \(m_n=C_n/W_n\), exactly an integer. We will decrease the conductance of each of the first \(m_n\) edges at the scheduled epoch of its later internal endpoint, from \(C_n\) to \(\alpha C_n\). The last edge never changes. All rails stay static.

Call these vertices the primary vertices. Enumerate them in the following order:
\[
 w_0=o,\quad
 (b_1,v_{1,1},\ldots,v_{1,m_1},r_1),\quad
 (b_2,v_{2,1},\ldots,v_{2,m_2},r_2),\quad\ldots . \tag{8}
\]
A primary vertex \(w_j\) with \(j\ge1\) has one new pendant room \(u_j\) attached by a single edge of constant conductance \(M_j>0\), to be fixed deterministically below. There is no room at the root. Write \(\bar X_t\) for the primary vertex of \(X_t\), assigning \(u_j\) to \(w_j\).

The graph is planar: draw the two rays as parallel sides of a subdivided ladder, with the corridors as nonintersecting rungs, and attach the pendant rooms locally. Every \(b_n,r_n\) for \(n\ge1\) has two rail neighbors, one corridor neighbor and one room (degree four); internal corridor vertices have two corridor neighbors and one room (degree three); the root has the two rail neighbors; room vertices have degree one.

All frozen network assignments constructed below are transient. In fact the unit flow along the main rail, starting from the root and assigning zero flow on all other edges, has energy
\[
 \sum_{n=0}^\infty (n+1)^{-2}<\infty.
\]
This is independent of all corridor changes and room weights. The standard electrical criterion therefore gives transience, and all edges remain positive so each frozen network is irreducible. All vertex totals are finite because the combinatorial degree is at most four and each individual conductance will be finite.

## 3. Deterministic holding-room and epoch construction

Choose once and for all a strictly positive summable deterministic sequence \((\epsilon_j)_{j\ge0}\), for example \(\epsilon_j=2^{-j-10}\). We recursively define deterministic integers
\[
 T_0=0<T_1<T_2<\cdots
\]
and static room conductances \(M_j\) for \(j\ge1\). At time \(T_j\), if \(w_j=v_{n,k}\) is an internal corridor vertex, decrease once the edge immediately behind \(v_{n,k}\) on the corridor (towards \(b_n\)), from \(C_n\) to \(\alpha C_n\). At any other epoch no edge changes. Precisely the conductance at time \(t\in[T_j,T_{j+1})\) includes all changes of indices at most \(j\), so the transition from time \(T_j\) uses the decreased edge if appropriate. The time intervals are half-open in conductance, and arriving at the next scheduled vertex at its epoch is permitted.

Let \(D_j\) be the sum of initial conductances on primary-to-primary edges incident to \(w_j\); this is a known finite deterministic number before rooms and schedule are chosen. Having chosen \(T_j\), choose a finite room weight
\[
 M_j\ \ge\ \frac{D_j(T_j+1)}{\epsilon_j}, \qquad j\ge1. \tag{9}
\]
The weights of remaining future rooms are not yet needed. For the actual walk, at any time \(t<T_j\) with \(X_t=w_j\), the conditional probability of taking a primary-to-primary edge is at most \(D_j/M_j\), because primary incident conductances never exceed their initial values. Therefore the event
\[
 H_j=\{\exists\,t<T_j:\ X_t=w_j,\ X_{t+1}
 \text{ is a primary vertex different from }w_j\}
\]
has probability at most \(\epsilon_j\), by summing the transition probabilities over at most \(T_j\) integer times. This bound also holds conditionally on an arrival at \(w_j\) at any stopping time before \(T_j\): applying the conditional union bound from that arrival gives at most \(T_jD_j/M_j\). Thus on \(H_j^c\), if the walker is at \(w_j\) or \(u_j\) at any time smaller than \(T_j\), its primary vertex stays \(w_j\) until time \(T_j\).

To choose \(T_{j+1}\), temporarily freeze the network in its prescribed state at epoch \(T_j\), and let \(P_j=\{w_0,\ldots,w_j\}\). Starting from any primary vertex in \(P_j\) or its room, the first visit to a primary vertex outside \(P_j\) is almost surely finite. Indeed, before such visit the process lies in a finite set, and from every constituent vertex some path of positive probabilities reaches outside. Taking the minimum of finitely many such path probabilities and maximum of their lengths gives a geometric tail bound on the time to leave. The conductances of future rooms play no role before first entry to a future primary vertex, since those rooms can only be reached by first visiting their primary vertices. Hence this exit-time distribution is already determined by the weights assigned so far. Choose \(T_{j+1}-T_j\) large enough that, uniformly over these finitely many starts, the frozen probability of failing to visit a primary vertex outside \(P_j\) by that elapsed time is at most \(\epsilon_j\).

Impose one further finite hitting-time condition on this duration when \(w_j\) is on a main rail or inside a corridor:

* If \(w_j=b_n\), \(n\ge1\), require that starting from \(b_n\) or its room, the first jump to a distinct primary vertex occurs by the elapsed time with probability at least \(1-\epsilon_j\).
* If \(w_j=v_{n,k}\), require that starting from that vertex or its room, the first visit to either \(b_n\) or the next corridor vertex (which is \(v_{n,k+1}\) if \(k<m_n\), and \(r_n\) if \(k=m_n\)) occurs by the elapsed time with probability at least \(1-\epsilon_j\).

These times are almost surely finite in the frozen network: in the first case the finite room edge merely creates a geometric delay; in the second case the segment of corridor up to the stopping boundary plus its rooms is finite and every state can reach a stopping endpoint. The future boundary vertex's room is irrelevant until the hit itself. Thus the conditions depend only on already determined weights and can be fulfilled by enlarging \(T_{j+1}\). At the root and return-rail vertices only the previous exit condition is imposed.

This recursion chooses every \(T_j\) and \(M_j\) from deterministic graph data and frozen probabilities, not from the realized trajectory. All chosen values are finite. This is a legitimate fixed, fully nonadaptive conductance environment, exactly as required by Question 7.4. During each specified stage the actual walk agrees with that frozen transition law up to and including arrival at the next epoch, since transitions up to time \(T_{j+1}-1\) all use the current frozen weights. The choices also ensure that \(c_\infty\) exists pointwise; every scheduled decrease occurs at one finite time.

## 4. Almost-sure eventual synchronization (no conditioning on an infinite good event)

Define a stage defect
\[
 F_j=\{\bar X_{T_j}\in P_j,\quad
 \bar X_t\in P_j\ \forall\,t\in[T_j,T_{j+1}]\cap\mathbb Z\}.
\]
The deterministic exit condition and the inhomogeneous Markov property at time \(T_j\) give \(P(F_j)\le\epsilon_j\). This works regardless of the law of \(X_{T_j}\). Equation (9) gives \(P(H_j)\le\epsilon_j\). By the first Borel–Cantelli lemma, almost surely only finitely many events among \(F_j,H_j\) occur.

On that probability-one event, for all sufficiently large \(j\), the primary index of \(\bar X_{T_{j+1}}\) is at least \(j+1\). To see this, distinguish the two possibilities at time \(T_j\):

* If \(\bar X_{T_j}=w_k\) with \(k>j\), then \(T_j<T_k\), and \(H_k^c\) prevents exit from that vertex and its room until \(T_{j+1}\le T_k\). Hence the index at time \(T_{j+1}\) is \(k>j\).
* If \(\bar X_{T_j}\in P_j\), absence of \(F_j\) means the walker visits some future primary vertex \(w_k\), \(k>j\), by time \(T_{j+1}\). If the visit occurs before the deadline, absence of \(H_k\) keeps it at that primary vertex until the deadline, since \(T_{j+1}\le T_k\). If arrival occurs exactly at the deadline, its index is already \(k>j\).

All these defects have indices beyond a random finite bound, so all stated absences hold for sufficiently large \(j\), irrespective of any earlier mistakes. This yields
\[
 \operatorname{index}(\bar X_{T_j})\ge j
 \quad\text{eventually almost surely}. \tag{10}
\]
The reason to use the full finite-prefix condition, rather than require a fixed state at every epoch, is precisely that early defects then do not invalidate future synchronization. We will not condition a gambler's-ruin estimate on the global event (10); trial probability bounds are unconditional given their own starting states.

## 5. Corridor trial probability at a scheduled main-rail vertex

Let \(\theta_n=T_j\) for the index \(j\) of \(b_n\); let \(\theta_{n,k}=T_j\) for the index of \(v_{n,k}\), and let \(\psi_n=T_j\) for the index of \(r_n\). The enumeration gives
\[
 \theta_n<\theta_{n,1}<\cdots<\theta_{n,m_n}<\psi_n<\theta_{n+1}.
\]
Define \(E_n\) to be the event of a visit to \(r_n\) during the integer-time interval \([\theta_n,\psi_n]\). These intervals are disjoint across \(n\).

Condition on the filtration at \(\theta_n\), and on the primary state being \(b_n\) (actual state may be \(b_n\) or its room). We give a lower bound on the conditional probability of \(E_n\) by requiring one orderly corridor attempt, proceeding along the successive frontiers.

**Entrance.** In the frozen stage at \(\theta_n\), the first primary departure from \(b_n\) chooses its three available primary neighbors with probabilities proportional to their conductances; the fixed room only delays that departure. Since the corridor first edge still has conductance \(C_n=(n+1)^2\), its probability is
\[
 p_{n,0}=\frac{C_n}{n^2+(n+1)^2+C_n}\ \ge\ \frac13. \tag{11}
\]
The time condition imposed in §3 ensures departure by \(\theta_{n,1}\) except with conditional probability at most the corresponding \(\epsilon_j\). If it reaches \(v_{n,1}\) by that epoch, the conditional holding bound guarantees it stays at that primary vertex until \(\theta_{n,1}\) except with probability at most \(\epsilon_{j+1}\). Therefore entrance plus correctly timed arrival-and-holding has conditional probability at least \((p_{n,0}-\epsilon_j-\epsilon_{j+1})^+\), where \(a^+=\max(a,0)\). No assumption about earlier trajectory enters this estimate.

**Internal stages.** At \(\theta_{n,k}\), \(1\le k<m_n\), suppose the primary state is \(v_{n,k}\) (actual state may be its room). The \(k\) edges behind it all have conductance \(\alpha C_n\); the edge to \(v_{n,k+1}\) has conductance \(C_n\). Until hitting \(b_n\) or \(v_{n,k+1}\), the embedded sequence of primary-to-primary jumps is the static birth-death walk on this corridor segment. Visits to static pendant rooms have no effect on this spatial law, because at a fixed primary vertex the first primary departure chooses primary neighbors proportional to their conductances. The gambler's-ruin probability of reaching \(v_{n,k+1}\) before \(b_n\), starting at \(v_{n,k}\), is the resistance fraction
\[
 p_{n,k}=\frac{k/(\alpha C_n)}{k/(\alpha C_n)+1/C_n}
 =\frac{k}{k+\alpha}. \tag{12}
\]
For completeness the resistance formula follows by taking the harmonic function on this finite path with boundary 0 at \(b_n\) and 1 at the target: successive potential increments equal a common current times edge resistance, so the value at \(v_{n,k}\) is its cumulative resistance divided by the total.

The elapsed-time condition makes absorption occur by the next epoch except with conditional probability \(\epsilon_j\), and the holding estimate at the desired target then keeps the walker there until its epoch except with conditional probability \(\epsilon_{j+1}\). These are estimates on the actual stage law, because conductances are frozen during the stage. Thus the conditional success probability at this stage is at least \((p_{n,k}-\epsilon_j-\epsilon_{j+1})^+\).

**Last stage.** At \(\theta_{n,m_n}\), all \(m_n\) edges behind have conductance \(\alpha C_n\), and the last edge to \(r_n\) has fixed conductance \(W_n\). By the same resistance calculation and \(m_n=C_n/W_n\),
\[
 p_{n,m_n}
 =\frac{m_n/(\alpha C_n)}{m_n/(\alpha C_n)+1/W_n}
 =\frac1{1+\alpha}. \tag{13}
\]
Again the time condition bounds a failure to hit either boundary by deadline. Reaching \(r_n\) by \(\psi_n\) already realizes \(E_n\), so no terminal holding is needed, though including the harmless \(\epsilon_{j+1}\) yields a uniform formula.

Multiplying the conditional stage lower bounds by the tower property, on \(\{\bar X_{\theta_n}=b_n\}\) we obtain
\[
 P(E_n\mid\mathcal F_{\theta_n})
 \ge \left[\prod_{k=0}^{m_n}p_{n,k}-e_n\right]^+,\qquad
 e_n=2\sum_{j:\ w_j\text{ in block }n}\epsilon_j. \tag{14}
\]
The error bound follows because replacing factors \(a_i\in[0,1]\) by \((a_i-\delta_i)^+\) decreases their product by at most \(\sum_i\delta_i\), via telescoping, and each epoch error occurs at most twice in the block. In particular \(\sum_n e_n<\infty\).

The exact ideal product is bounded below by
\[
 \prod_{k=0}^{m_n}p_{n,k}
 \ge \frac1{3(1+\alpha)}\prod_{k=1}^{m_n-1}\frac1{1+\alpha/k}
 \ge \frac{e^{-\alpha}}{3(1+\alpha)}\,m_n^{-\alpha}
 = c_\alpha(n+1)^{-6\alpha}. \tag{15}
\]
For the middle inequality use \(\log(1+\alpha/k)\le\alpha/k\) and \(\sum_{k=1}^{m_n-1}k^{-1}\le1+\log m_n\); here \(c_\alpha=4^{-\alpha}e^{-\alpha}/[3(1+\alpha)]>0\). Since \(6\alpha<1\), the lower bounds \(d_n=[c_\alpha(n+1)^{-6\alpha}-e_n]^+\) have divergent sum. This is the essential amplification of the reset mechanism. The bounds are conditional solely on being at the correct primary vertex at the actual epoch, not on any global high-probability synchronization event.

## 6. Every entrance to the return rail has uniformly positive chance to hit the root

Ignore room excursions while the walker is on the return rail \(r_j\), \(j\ge1\). All edges incident to return-rail vertices are static. The next jump to a distinct primary vertex, starting from \(r_j\) or its room, chooses the corridor edge with probability \(W_j/(2+W_j)\le W_j/2\). Conditional on choosing a rail edge, it chooses left and right equally. Thus the primary walk on this rail up to the first visit to root or departure into a corridor can be coupled to simple symmetric random walk on the nonnegative integers absorbed at zero: at each positive visit to \(j\), kill it with probability \(W_j/(2+W_j)\), otherwise take its independent symmetric step. This describes the real post-entrance walk until exit or root, even when other conductances change elsewhere.

For symmetric simple random walk on the nonnegative ray started at \(i\ge1\) and killed at zero, the expected number of visits to \(j\ge1\) is \(2\min(i,j)\). Indeed the probability to visit \(j\) before zero is \(\min(i/j,1)\) by gambler's ruin and recurrence, and starting from \(j\) the probability of hitting zero before the next positive return to \(j\) is \((1/2)(1/j)\), since one must first step left and then reach zero before \(j\); the right-step branch returns to \(j\) almost surely. The geometric visit count has expectation \(2j\), giving the formula.

Using the coupling and a union bound over visits of the un-killed symmetric walk, the probability of leaving the rail before reaching root is at most
\[
 \sum_{j\ge1}\frac{W_j}{2}\,2\min(i,j)
 \le\sum_{j\ge1}jW_j
 =\frac14\sum_{j\ge1}\frac{j}{(j+1)^4}<\frac12. \tag{16}
\]
For the strict numerical inequality, \(\sum j/(j+1)^4\le\sum_{j\ge1}1/(j+1)^3<1\) by comparison with an integral or \(\sum_{k\ge2}k^{-3}\le\int_1^\infty x^{-3}dx=1/2\). Conditional on no corridor departure before the un-killed walk's first hit of zero, the real path reaches zero in finite discrete time almost surely: the un-killed symmetric hitting time is finite almost surely, and every intervening room delay is a finite geometric number of steps, because its fixed room weight is finite. Consequently from any return rail vertex or room, at any time, the conditional probability of reaching root before leaving the rail is at least \(1/2\), uniformly. The walk also cannot remain forever on the positive rail without either root hit or corridor departure, by the same coupling (even after conditioning on earlier history).

It follows that almost surely, infinitely many visits to the return rail imply infinitely many root visits. To justify rigorously, after any deterministic time \(N\) look at the first subsequent entrance to the positive return rail (counting its attached rooms). At each entrance, condition on the walk filtration; it either reaches root or departs into a corridor in finite time, and the conditional probability of the latter without a root hit is at most \(1/2\). By repeated Markov conditioning, the probability of \(k\) such consecutive failed rail episodes is at most \(2^{-k}\). If root is never visited after \(N\), infinitely many rail visits would entail infinitely many failed episodes, since staying there forever without root or departure has probability zero. This event thus has probability zero. Take the countable union over integer \(N\). Hence
\[
 \{o\text{ visited only finitely often}\}\subseteq
 \{\text{positive return rail (including rooms) visited only finitely often}\}
 \quad\text{a.s.} \tag{17}
\]

## 7. Contrary to frozen transience, the dynamic walk is recurrent almost surely

Work on the probability-one eventual synchronization and finite-defect event of §4, and the implication (17). Suppose for contradiction the root is visited only finitely often. Then after some finite random time the walk never visits either root or the return rail, including its rooms. The finitely many primary vertices seen before that time have bounded block indices in (8).

After this last root/return-rail time, any walk path among the remaining vertices uses only the main rail, the pendant rooms, and the interior dead-end portions of the reset corridors. Each such corridor can be entered from its own \(b_n\) only, because its other endpoint lies on the forbidden return rail. Thus the walk cannot reach any new larger block \(n\) without first visiting \(b_n\), and cannot skip main rail vertices on its way to larger block indices. By (10) primary indices at epochs tend to infinity. Consequently for every sufficiently large \(n\), the walker must have visited \(b_n\) no later than its own epoch \(\theta_n\): at that epoch its primary index is at least the index of \(b_n\), and any first arrival in that or a larger block after the last forbidden time must pass through \(b_n\). If the first visit to \(b_n\) occurs before its epoch, the absence of the corresponding late holding defect \(H_j\) keeps the walker at \(b_n\) or its room until \(\theta_n\); if arrival is at the epoch it is already at \(b_n\). Therefore on the hypothesized finite-root event,
\[
 \bar X_{\theta_n}=b_n\quad\text{for every sufficiently large }n. \tag{18}
\]

Now use the ordinary conditional Borel–Cantelli lemma with the filtration \(\mathcal G_n=\mathcal F_{\theta_n}\). The event \(E_n\) is \(\mathcal G_{n+1}\)-measurable because \(\psi_n<\theta_{n+1}\). By (14)–(15),
\[
 P(E_n\mid\mathcal G_n)\ge 1_{\{\bar X_{\theta_n}=b_n\}}d_n,
 \qquad \sum_n d_n=\infty .
\]
Thus on the event (18), \(\sum_n P(E_n\mid\mathcal G_n)=\infty\). Conditional Borel–Cantelli implies that infinitely many \(E_n\) occur almost surely on this event; it requires no independence of trials. In particular there would be infinitely many actual return-rail visits at distinct times, since the trial intervals are disjoint. This contradicts (17) and the hypothesized finite-root event. We conclude
\[
 P(o\text{ visited infinitely often})=1. \tag{19}
\]

Finally fix any vertex \(z\) of the full graph and any finite simple path from \(o\) to \(z\). The conditional probability of following it exactly after any visit to \(o\) is bounded below by the strictly positive constant
\[
 \prod_{(x,y)\text{ successive along path}}
 \frac{\alpha c_0(x,y)}{\pi_0(x)}
\]
because \(c_t\ge\alpha c_0\) and \(\pi_t(x)\le\pi_0(x)<\infty\). Starting at successively chosen visits to \(o\) separated by at least the path length (possible by (19)), repeated conditional trials with this lower bound ensure infinitely many visits to \(z\) almost surely. Taking a countable intersection over all vertices gives actual recurrence in the exact sense asked by Li–Park.

All estimates in §§3–7 in fact work from any fixed start, since finite-prefix exit conditions are uniform and eventual synchronization begins after the finite initial block is passed. This proves the theorem.

## 8. Source and priority

Direct current arXiv v2 (25 September 2026) explicitly retains §7 Question 7.4 at lines 643–645 of the HTML and points back to the no-constant-factor construction in Remark5.4. Lemma6.2 already introduces static holding rooms for deterministic synchronization on the ordered base; we credit that technique directly and use a finite-prefix extension with summability giving eventual synchronization almost surely. No new claim for their already solved increasing monotonicity conjectures, their original decreasing-transience counterexample without factor comparability, or the opposite decreasing-recurrence question. The present work answers precisely the constant-factor decreasing-transience question, and gives the stronger a.s. recurrence on a fixed bounded-degree planar graph.

Current live user repository queries for arXiv:2609.28848, decreasing transience constant factor, and Li–Park Question7.4 yielded no matching manuscript (only unrelated transience papers in broad search). Direct conventional and indexed specialist queries for the exact identifier, question, title, constant-factor decreasing transience, aiXiv and certXiv yielded the source, v2, and an open-problem registry entry https://www.emergentmind.com/open-problems/constant-factor-decreasing-transience stating the question, rather than a matching answer. This priority screen is provisional and should be independently repeated before public release. No external dissemination or author contact is authorized by this note. The proof requires independent mathematical and source review; no claim of outside acceptance or formal Lean verification is made.

