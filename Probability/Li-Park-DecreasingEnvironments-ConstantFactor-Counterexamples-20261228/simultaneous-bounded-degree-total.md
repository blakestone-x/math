# Uniformly bounded conductance and degree do not prevent almost-sure decreasing-environment transience

Two independent mathematical/source audits passed ([A](simultaneous-audit-a.md), [B](simultaneous-audit-b.md)); priority provisional.

**Internally audited simultaneous full answer to Li–Park's Remark6.5 (bounded degree and uniformly bounded total conductance) and final §7 question (almost sure transience) in the decreasing-recurrence setting.** Source Rupert Li and Jiyun Park, *Recurrence and transience of random walks on monotonically changing environments*, arXiv:2609.28848v2 (25 September 2026), https://arxiv.org/html/2609.28848v2#S6.SS2 and https://arxiv.org/html/2609.28848v2#S7 . Their Theorem1.10 gives a decreasing fixed-factor one-drop environment with every static network recurrent and the actual walk transient with probability at least \(1-\delta\). Their Remark6.5 explicitly asks whether either bounded degree or uniformly bounded total conductance is possible; the final paragraph of §7 asks for almost-sure transience. We answer all three requirements simultaneously. The opposite static-transient/dynamic-recurrent Question7.4 is different and has the separate reset-corridor proof SHA dd4aac97093bb54b21e27ef1e7365c4fa83123b41fb11e6f8b20487836599141. This note supersedes the weaker degree-five solution using very large room conductances (SHA ed9c667aff107b60d99c44058254e8ab0f02a8a338447433dad1a74183007d6b); the current stronger graph uses only edge conductances at most one, and total conductances at most five.

## 1. Statement

For every fixed \(0<\alpha<1/2\), there exists a fixed connected countable simple graph of maximum degree five and deterministic discrete-time conductances \(c_t\), such that:

* every edge has positive weight at most one and changes at most once by multiplier \(\alpha\);
* \(c_t\downarrow c_\infty\ge\alpha c_0\), and \(\sup_{t,v}\pi_t(v)\le5\);
* every fixed-time network, including the limiting network, is irreducible and recurrent;
* the actual time-inhomogeneous random walk, from root or any fixed starting state, visits every vertex only finitely often almost surely.

We give a direct bounded-degree shortcut construction, with a new bounded-weight implementation of holding rooms. Long subdivided shortcuts have summable static effective conductances, preserving recurrence, while phased decreases amplify their dynamic crossing probabilities. Successful record-doubling trials thin the number of actual base records in each dyadic scale enough that macroscopic backtracking becomes summable. A finite binary tree with unit edges implements a long temporary holding room: when its depth exceeds the scheduled time horizon, its excursion return probability before the deadline is bounded by that for the infinite binary tree; after the deadline the finite room is exited almost surely. Summable total primary conductance makes these holding defects summable without any large edge weight. The deterministic synchronization idea itself is credited to Li–Park Lemma6.2; their graph, large room weights and Lyapunov estimate are different.

## 2. Fixed primary graph and all edge weights

The base vertices are \(b_n\), \(n\in\mathbb N_0\), with root \(b_0\). Put \(a_n=(n+1)^{-5}\). Each rail edge \(b_nb_{n+1}\) has constant conductance \(a_n\). For every \(n\ge1\) introduce a corridor from \(b_n\) to \(b_{2n}\) with \(m_n=(n+1)^2\) distinct internal vertices \(v_{n,1},\ldots,v_{n,m_n}\). The corridors are internally disjoint. Each of the first \(m_n\) edges of corridor \(n\) (from \(b_n\) through \(v_{n,m_n}\)) has initial conductance \(a_n\), and later drops once to \(\alpha a_n\) at the scheduled epoch of its later internal endpoint. Its final edge from \(v_{n,m_n}\) to \(b_{2n}\) is static of conductance \(a_n\).

Call these primary vertices; enumerate them in order
\[
 w_0=b_0,\quad
 (b_1,v_{1,1},\ldots,v_{1,m_1}),\quad
 (b_2,v_{2,1},\ldots,v_{2,m_2}),\quad\ldots . \tag{1}
\]
At each nonroot primary vertex \(w_j\), attach a finite full binary tree \(R_j\) by an edge from \(w_j\) to its root. The depth \(L_j\) (number of edges from that room root to its leaves) will be chosen deterministically below. All tree edges and attachment edges have static conductance one. There is no room at \(w_0\). Our primary projection \(\bar X_t\) identifies every vertex of \(R_j\) with its primary owner \(w_j\); a base visit means this projection is a base vertex \(b_n\). Corridor interiors are not base visits.

Each base vertex has at most two rail neighbors, one outgoing corridor, one incoming corridor, and one room attachment, so degree at most five. Corridor interiors have degree three including their room attachment. Room vertices have degree at most three, and the root has degree one. No loops or multiple edges are used. All edge conductances are at most one, hence \(\pi_t(v)\le5\). The graph is connected.

Let \(D_j\) be the sum of initial conductances of primary-to-primary edges incident to \(w_j\). Crucially,
\[
 \sum_{j\ge0}D_j
 =2\sum_{n\ge0}a_n+2\sum_{n\ge1}(m_n+1)a_n<\infty, \tag{2}
\]
since the corridor sum is \(O(\sum n^{-3})\). Static recurrence holds independently of all deterministic room depths and epoch choices. For cutoff \(f_N(b_i)=(1-i/N)^+\), interpolate linearly between base endpoints along each corridor and set the function on every room equal to its primary value. Its support is finite because there are finitely many affected corridors, each finite, and finitely many attached finite rooms. It equals one at the root. Its initial Dirichlet energy is
\[
 \sum_{i\ge0}a_i(f_N(b_{i+1})-f_N(b_i))^2+
 \sum_{i\ge1}\frac{a_i}{m_i+1}(f_N(b_{2i})-f_N(b_i))^2\to0
\]
by dominated convergence, since the weights in both sums are summable and every fixed endpoint difference tends to zero. Rooms contribute zero. Thus \(c_0\) is recurrent by Dirichlet's principle; decreasing conductances preserve recurrence of all frozen networks, and all remain irreducible.

## 3. Finite binary-tree holding rooms and deterministic epochs

Fix positive summable \((\epsilon_j)\), e.g. \(2^{-j-10}\), and set \(T_0=0\). Having chosen \(T_j\), attach the binary room of depth
\[
 L_j=T_j+1,\qquad j\ge1.
\]
This is a finite deterministic graph construction. For all times \(t\in[T_j,T_{j+1})\), the conductance environment includes all edge drops with indices at most \(j\): when \(w_j=v_{n,k}\) its corridor edge immediately towards \(b_n\) decreases to \(\alpha a_n\); base epochs make no change. Transition arriving at \(T_{j+1}\) uses conductances of the preceding stage.

**Room holding estimate.** Suppose the primary vertex \(w_j\) is reached at any (possibly random stopping) time \(t<T_j\). Conditional on any history at that arrival, the probability of ever taking a primary-to-primary departure from \(w_j\) before \(T_j\), before which the walker only alternates between \(w_j\) and its room, is at most \(2D_j\).

Indeed, at each visit to \(w_j\) before the deadline the conditional probability of choosing a primary edge on the next step is at most \(D_j/(1+D_j)\le D_j\), since the room edge has conductance one and the primary incident sum is at most \(D_j\). If it enters the room, it starts at the room root. During the remaining time until \(T_j\), no trajectory from the room root can reach a leaf: the depth \(L_j=T_j+1\) is greater than the available number of discrete steps. Thus the law until returning to \(w_j\) or reaching the deadline is exactly that of unit-weight simple random walk on the corresponding infinite full binary tree with distinguished parent \(w_j\). From the tree root (distance one from \(w_j\)), radial distance increases with probability \(2/3\), decreases with probability \(1/3\), so the probability of an eventual return to the parent in that infinite tree is \(1/2\). This follows from ordinary gambler's ruin on \(\{0,\ldots,R\}\) with these probabilities and \(R\to\infty\), or the harmonic function \(2^{-d}\). In particular the conditional probability of a room return before the deadline is at most \(1/2\).

Iterating the conditional bound at successive returns to \(w_j\), up to first primary departure or deadline, the probability of reaching the \(k\)-th further primary visit is at most \(2^{-k}\). Summing the departure hazard gives
\[
 P(\text{premature departure}\mid\text{arrival history})\le
 D_j\sum_{k=0}^\infty2^{-k}=2D_j. \tag{3}
\]
This uses no conditioning on subsequent behavior or global timing events. The time-dependent primary weights do not affect the unit-edge law inside the room. The finite tree in the actual graph is essential: after release, room excursions still end almost surely in finite time, although their means may be large.

Define \(H_j\) as the event of some primary departure from \(w_j\) before \(T_j\). Starting at the first visit to \(w_j\) before the epoch, the preceding bound yields \(P(H_j)\le2D_j\) (if an arbitrary initial state is already in the room, first wait for a visit to \(w_j\); prior to that no primary departure can occur). By (2), these probabilities are summable. On \(H_j^c\), when the primary coordinate equals \(w_j\) before its epoch, it cannot leave that primary coordinate until \(T_j\).

**Epoch choice.** Let \(P_j=\{w_0,\ldots,w_j\}\). Having fixed \(T_j\) and current and earlier finite rooms, freeze the prescribed network state at phase \(j\). Choose the positive integer duration \(T_{j+1}-T_j\) sufficiently large that the first visit to a primary vertex outside \(P_j\), from any start in \(P_j\) or any of their room vertices, occurs by the duration with probability at least \(1-\epsilon_j\). This distribution is already determined, because before first outside-primary entry only the finitely many existing prefix rooms are visited. It is almost surely finite: from every state in that finite set a positive-probability finite path exits, so a minimum over finitely many such probabilities and maximum path lengths gives a geometric tail. Future room depths cannot affect this stopped law.

Also impose these additional finite hitting-time bounds with probability at least \(1-\epsilon_j\), uniformly from the current primary vertex or any of its room vertices:

* At \(w_j=b_n\), \(n\ge1\), the first departure to a distinct primary vertex occurs by the deadline.
* At \(w_j=v_{n,k}\), the first hit of either \(b_n\) or the next corridor vertex (terminal \(b_{2n}\) for \(k=m_n\)) occurs by the deadline.

The relevant frozen domains before hitting these boundaries are finite, as the prefix rooms have all been chosen. Every state reaches a boundary almost surely by the same finite-state argument. Hence enlarging the finite duration suffices. The recursion is deterministic, uses only finite known room data and frozen transition probabilities, and never observes the realized walk. All room graphs can be regarded as fixed at time zero after this deterministic recursive definition. Every depth and epoch is finite. During a stage the actual process agrees with the frozen transition law through the arrival at the next epoch.

**Almost-sure eventual synchronization.** Let \(F_j\) be the event that at \(T_j\) the primary coordinate lies in \(P_j\), and remains in \(P_j\) through \(T_{j+1}\), inclusive. The exit-time requirement and Markov property imply \(P(F_j)\le\epsilon_j\). Since both \(\sum_jP(F_j)<\infty\) and \(\sum_jP(H_j)\le2\sum_jD_j<\infty\), only finitely many defects occur almost surely. For all sufficiently large \(j\), if at \(T_j\) the primary coordinate is some future \(w_k\) with \(k>j\), absence of \(H_k\) keeps it there through \(T_{j+1}\le T_k\). Otherwise absence of \(F_j\) gives a visit to a future \(w_k\) by \(T_{j+1}\); if this visit occurs earlier than the deadline, absence of \(H_k\) holds it until that deadline, and if exactly at deadline it is already future. Thus irrespective of early defects,
\[
 \operatorname{index}(\bar X_{T_j})\ge j\quad\text{eventually almost surely}. \tag{4}
\]
This is the same eventual finite-prefix synchronization as our earlier proof, now with bounded unit-edge rooms instead of large attachment conductances.

## 4. Synchronized base records and accelerated forward trial

Write \(\theta_n\) for the epoch at \(b_n\) and \(\theta_{n,k}\) for the epoch at \(v_{n,k}\); \(\theta_n<\theta_{n,1}<\cdots<\theta_{n,m_n}<\theta_{n+1}\). The terminal \(b_{2n}\) is in a future block.

Call \(n\) an actual base record if the running maximum of indices of base vertices visited attains value \(n\) for the first time. As in the previous construction, on the eventual good event every sufficiently large actual record \(n\) is first reached by \(\theta_n\): (4) says that at this time the primary index is at least that of \(b_n\), and entering any such primary vertex requires a visit to a base vertex of index at least \(n\) (if it is an internal vertex of a corridor of origin \(k\ge n\), both endpoints \(k,2k\ge n\)). The only possible exception is a fixed initial state at some such internal vertex, irrelevant for sufficiently large \(n\). Since an actual record \(n\) cannot first occur after a visit to a higher base index, its first arrival occurs by \(\theta_n\). Absence of the holding defect at \(b_n\) holds it until release, so the running base maximum at \(\theta_n\) is exactly \(n\). Define
\[
 I_n=1_{\{\bar X_{\theta_n}=b_n,\ \max(\text{base indices visited by }\theta_n)=n\}}. \tag{5}
\]
The maximum of an empty set may be taken as \(-1\). Almost surely every sufficiently large actual record has \(I_n=1\), and any \(I_n=1\) is an actual base record. This indicator is measurable at \(\theta_n\).

Condition on \(\mathcal F_{\theta_n}\) and primary state \(b_n\). Define \(Q_n\) to be the orderly corridor trial: on first primary departure choose current corridor \(n\), hit \(v_{n,1}\) by its epoch and hold until release, subsequently reach every next corridor vertex before retreating to \(b_n\) and by its planned epoch (held until release), and finally reach base \(b_{2n}\) before retreating to \(b_n\), by time \(\theta_{n+1}\). This event is measurable at \(\theta_{n+1}\), and no intervening distinct base visit occurs before its terminal \(b_{2n}\). If \(I_n=1\), it makes the next actual base record \(2n\).

At the entrance stage the first primary departure from \(b_n\) chooses the current corridor with probability bounded below by an absolute positive constant \(p_*\). The current outgoing edge has weight \(a_n\); the other primary edges have weights \(a_{n-1},a_n\), and at most one incoming old corridor edge of weight \(a_{n/2}\) if \(n\) is even. Each of those is at most \(2^5 a_n\) (since \((n+1)/(n/2+1)\le2\) and \((n+1)/n\le2\)). Thus we may take \(p_*=1/(2+2\cdot2^5)>0\). Large finite rooms only delay the departure; in the frozen stage the distribution of the first primary departure is the relative primary-edge weights, by geometric repetition of room excursions (each returns almost surely).

At internal stage \(k\), \(1\le k\le m_n\), the \(k\) edges behind all have conductance \(\alpha a_n\), and the next edge has conductance \(a_n\), including the last static edge. The frozen gambler's-ruin probability to reach the next endpoint before \(b_n\), starting at \(v_{n,k}\) or any of its room states, is \(k/(k+\alpha)\): the cumulative resistance behind equals \(k/(\alpha a_n)\), and the next edge resistance equals \(1/a_n\). Static room excursions return almost surely and have no effect on transition ratios among primary neighbors.

The extra time requirements in §3 cost at most \(\epsilon_j\) in each conditional stage probability; conditional holding after a successful hit of an internal endpoint costs at most \(2D_{j+1}\) by (3). No terminal holding at \(b_{2n}\) is needed. The tower property and the elementary product-error bound (replacing factors \(p_i\in[0,1]\) by \((p_i-\delta_i)^+\) reduces their product by at most \(\sum\delta_i\)) show
\[
 P(Q_n\mid\mathcal F_{\theta_n})\ge
 [p_*\prod_{k=1}^{m_n}k/(k+\alpha)-e_n]^+
 \ge[c_\alpha(n+1)^{-2\alpha}-e_n]^+,
\]
on \(\{\bar X_{\theta_n}=b_n\}\), where
\[
 e_n=\sum_{j:\ w_j\text{ in block }n}(\epsilon_j+2D_j),\quad
 c_\alpha=p_*e^{-\alpha}>0,\quad \sum_n e_n<\infty. \tag{6}
\]
Every internal endpoint holding error occurs once in its block, and all trial-stage deadline errors occur once. The product lower bound uses \(\log(1+\alpha/k)\le\alpha/k\) and \(\sum_{k=1}^{m_n}1/k\le1+\log m_n\). This is a conditional estimate at the actual epoch with no conditioning on the future global good event.

## 5. Expected synchronized-record count on each dyadic scale

For dyadic block \(J_s=[2^s,2^{s+1})\cap\mathbb N\), the events \(\{I_n=1\}\cap Q_n\), \(n\in J_s\), are pairwise disjoint: a successful trial from synchronized record \(n\) visits base \(2n\ge2^{s+1}\) by \(\theta_{n+1}\), so later base epochs within \(J_s\) cannot satisfy the maximum condition in (5). This remains true for arrival exactly at deadline.

From (6) by conditional expectation,
\[
 P(I_n=1,Q_n)\ge c_\alpha 2^{-2\alpha(s+1)}E I_n-e_n.
\]
Summing in \(J_s\) and using disjointness gives
\[
 c_\alpha 2^{-2\alpha(s+1)}\sum_{n\in J_s}E I_n
 \le 1+\sum_{n\in J_s}e_n .
\]
Consequently
\[
 \sum_{n\ge1}E I_n/n
 \le C_\alpha(1+\sum_n e_n)\sum_{s\ge0}2^{(2\alpha-1)s}<\infty. \tag{7}
\]
The inequality is unconditional; we have not conditioned on eventual synchronization. This is the quantitative sparsity of synchronized base records that makes retreat probabilities summable.

## 6. Macroscopic retreat bound in a weighted stage

Fix \(n\ge4\), \(\ell=\lfloor n/2\rfloor\), \(u=n+1\). During scheduled block \(n\), all old shortcut corridors of origin \(i<n\) have finished their decreases. On an auxiliary weighted base trace graph, keep the main rail weights \(a_j\), and replace each such old corridor by its series effective conductance
\[
 \kappa_i=\left(\frac{m_i}{\alpha a_i}+\frac1{a_i}\right)^{-1}
 =\frac{a_i}{m_i/\alpha+1}\le a_i/m_i .
\]
Omit current and future shortcuts. Let \(f_n(j)\) be the probability for this frozen trace walk to hit base \([0,\ell]\) before \([u,\infty)\). It is harmonic on the finite intermediate interval, with boundary values one and zero.

We claim \(f_n(n)\le C/n\), uniformly in \(n\). At any base \(j\in(\ell,n]\), old shortcut conductances come from origin \(i=j\) (if \(j<n\)) or \(i=j/2\) (if \(j\) even), hence \(n/4\le i\le n\). All \(a_i=(i+1)^{-5}\) for indices in this interval, and all rail weights along \([\ell,u]\), are within fixed constant factors of \(a_n\). Also \(m_i=(i+1)^2\ge c n^2\). Therefore the probability of choosing any old shortcut at an intermediate base vertex is at most \(C/n^2\); conditional on taking a rail edge, the step has exactly the probabilities of the weighted main rail without shortcuts.

Couple the trace chain to this weighted birth-death walk on \([\ell,u]\), started at \(n\) and absorbed at either endpoint, until either a shortcut is selected or the rail walk is absorbed. The probability of a shortcut before rail absorption is at most \(C/n^2\) times its expected absorption time, by the union bound over the corresponding killed path.

For a rigorous weighted-rail estimate, write \(r_i=1/a_i\), \(R(x,y)=\sum_{i=x}^{y-1}r_i\) for integer \(x<y\), and \(\pi(j)=a_{j-1}+a_j\) for interior vertices. The probability starting at \(n\) of lower absorption equals \(r_n/R(\ell,u)\le C/n\), since all resistances in this interval are comparable. The killed Green function (expected visits to \(j\in(\ell,n]\) before absorption) starting at \(n\) is
\[
 G(n,j)=\pi(j)\,R(\ell,j)\,\frac{r_n}{R(\ell,u)}
 \le\pi(j)r_n\le C . \tag{8}
\]
Indeed the probability starting at \(n\) of hitting \(j\) before \(u\) is \(r_n/R(j,u)\) by resistance gambler's ruin. Starting at \(j\), probability of absorption at either endpoint before the next positive return to \(j\) is
\[
 \pi(j)^{-1}\bigl(R(\ell,j)^{-1}+R(j,u)^{-1}\bigr)
\]
by considering the first step left or right and then the resistance gambler's-ruin probability. Taking its reciprocal gives the expected visits from \(j\), and multiplying the first-hit probability gives (8). Consequently expected absorption time from \(n\) is \(\sum_{j=\ell+1}^{n}G(n,j)\le Cn\). The shortcut coupling and lower absorption probability imply \(f_n(n)\le C/n\).

Extend \(f_n\) to a bounded \([0,1]\)-valued actual-graph test function \(F_n\): set its values at bases equal to \(f_n\); interpolate along every old corridor linearly in cumulative resistance between endpoint values (harmonic extension); set it equal to \(f_n(n)\) on every internal vertex of the current corridor \(n\to 2n\), whose terminal base has value zero; copy each primary value to its entire finite room. Give future corridor interiors arbitrary bounded values, since both their endpoints exceed \(n\), so they cannot be reached from \(b_n\) before an upper-base visit.

Starting from \(b_n\) or any of its room vertices at \(\theta_n\), stop on first visit to a base vertex at most \(\ell\), at least \(u\), or at the deadline \(\theta_{n+1}\). During the stopped period \(F_n(X_t)\) is a supermartingale. At intermediate base vertices, the primary edge fluxes of the weighted main rail and old corridor harmonic extensions sum to zero by the trace harmonic equation; the only current edge at base \(n\) has equal test values. Inside old corridors it is harmonic. Inside current corridor all primary-neighbor test differences are zero except the last edge to the upper terminal \(b_{2n}\), whose difference is nonpositive, regardless of the changing weights. At every room state the function has equal values on its neighboring states. Dividing the weighted potential increment by the positive actual total conductance preserves its sign. No future corridor state is accessible before the upper-base stop. Thus bounded optional stopping and the starting value \(f_n(n)\) give
\[
 P(\text{hit base }\le\ell\text{ before base }>n
       \text{ by }\theta_{n+1}\mid\mathcal F_{\theta_n})
 \le C/n
 \quad\text{on }\{\bar X_{\theta_n}=b_n\}. \tag{9}
\]
This holds in the actual switching model, including premature room departures; it does not assume any good-timing event.

## 7. Almost-sure escape of the actual walk

Define \(B_n\) as the event \(I_n=1\) and the lower-before-upper hit of (9) during the scheduled block. Since \(I_n\) is measurable at \(\theta_n\), by (9) and (7)
\[
 \sum_n P(B_n)\le C\sum_n E I_n/n<\infty .
\]
Hence almost surely only finitely many synchronized record blocks have a retreat to base at most half their record value before discovering a larger base.

On the eventual good event of §3, actual base records grow without bound: (4) forces visits to primary vertices of unbounded enumeration index, and entering high-index corridor interiors requires visiting a high base endpoint first (apart from the fixed initial vertex, which cannot account for unbounded indices). Thus unbounded base indices are visited. All sufficiently large actual base records \(n\) satisfy \(I_n=1\), with first visit at or before \(\theta_n\), as shown in §4. After the first visit to record \(n\), the walk stays held there until its epoch. The next strictly larger base record is reached no later than \(\theta_{n+1}\): at that epoch (4) forces a primary vertex of index at least that of \(b_{n+1}\), whose visit requires an earlier base visit of index at least \(n+1\). Consequently every base visit from the first arrival at a sufficiently large record \(n\) until the next actual base record occurs either in the initial holding period at \(n\), or in the same scheduled block up to its first upper hit. Since \(B_n\) no longer occurs for these records, every such base visit has index greater than \(\lfloor n/2\rfloor\). As the actual record values increase to infinity, base visit indices therefore tend to infinity almost surely (along the times of base visits).

This implies every vertex of the full graph is visited only finitely often. Each fixed base and its room receive only finitely many visits by the preceding conclusion. A fixed finite corridor can be entered only via one of its two base endpoints, each visited finitely often (or from the initial state). Every such finite-corridor episode ends almost surely by a visit to some endpoint: all its edge and room conductances are fixed-factor comparable to the initial positive weights, and from every vertex of that corridor or its attached finite rooms, a finite path to an endpoint has a strictly positive lower bound on its probability, uniform in time. Repeating this finite-state bound proves almost-sure exit in finite time even in the changing environment. Hence each fixed corridor interior and its rooms are visited only finitely often as well. The same reasoning includes an arbitrary fixed initial corridor or room. A countable intersection yields almost-sure transience in the literal source sense of visiting every vertex finitely often.

## 8. Scope, prior and review boundary

The exact original source v2, Remark6.5, states that a counterexample of decreasing recurrence having uniformly bounded degree or uniformly bounded total conductance is unknown to the authors. The final paragraph of §7 also explicitly asks for almost-sure transience rather than their Theorem1.10 positive-probability construction. The present graph gives all of these conditions simultaneously, \(\Delta\le5\), \(\sup_{t,v}\pi_t(v)\le5\), every edge decreases at most once by \(\alpha\), every frozen network recurrent, actual dynamic walk transient a.s. No claim is made about a uniform positive lower bound on all edge weights, arbitrary \(\alpha\ge1/2\), variable-speed continuous-time walks, or unweighted edge-deletion models.

Li–Park Lemma6.2 supplies the prior deterministic room synchronization idea, and their Lemmas6.1–6.4 the distinct previous decreasing-recurrence example. The current construction does not use their large weights or unbounded-degree primary graph; it substitutes binary finite unit-edge rooms and summability of total primary weights, long corridor amplification, dyadic record thinning, and a supermartingale robust to actual switching. Electrical criteria, resistor gambler's ruin, Green visit counts and martingale bounds are classical and not claimed new. Direct current primary source v2 and the open-problem registry are verified; focused current search for exact identifier and bounded-degree/total-conductance counterexamples disclosed the source and open question, not an exact solution. Live user repository exact ID 2609.28848 had no result before this program. Priority remains provisional, and the mathematical proof needs independent audit. This stronger editorial supersedes the earlier large-room degree-five proof, and is distinct from the opposite Question7.4 reset-corridor disproof. No public edits, outside contact, or external acceptance claimed.
