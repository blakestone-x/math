# Almost-sure transience in Li–Park's decreasing-recurrence construction

Two independent mathematical/source audits passed ([A](audit-opposite-a.md), [B](audit-both-b.md)); priority provisional.

Companion to the separate new reset-corridor counterexample to Li–Park Question 7.4 (the opposite decreasing-transience direction), exact frozen SHA dd4aac97093bb54b21e27ef1e7365c4fa83123b41fb11e6f8b20487836599141. Source: Rupert Li and Jiyun Park, *Recurrence and transience of random walks on monotonically changing environments*, arXiv:2609.28848v2 (25 September 2026), https://arxiv.org/html/2609.28848v2#S7 . The final paragraph of §7 explicitly leaves open whether the decreasing-recurrence counterexample of their Theorem1.10 can be strengthened from transience of probability at least \(1-\delta\) to almost-sure transience. In §6 their construction already supplies the correct static recurrent networks, fixed-factor one-drop conductances, holding rooms, and a summable frozen backtracking bound.

**Theorem (positive answer to the final source question).** There is a fixed connected countable weighted graph and a deterministic decreasing conductance environment \(c_t\downarrow c_\infty\ge\alpha c_0\), for some fixed \(\alpha>0\), such that each edge changes at most once and every frozen network is irreducible and recurrent, yet the actual walk is transient almost surely, for every fixed starting state. In fact its primary coordinate tends to infinity almost surely. The graph is the same possibly infinite-degree weighted graph as Li–Park's §6 construction; only the deterministic epoch choices are strengthened, and the proof uses eventual rather than globally perfect synchronization. No bounded-degree or uniformly bounded-total-conductance claim here.

## 1. Exact source construction and imported frozen estimate

The primary vertices are \(\mathbb N_0\). For every \(0\le i<j\), put an edge of initial conductance \(a_{j-i}=(j-i)^{-5/2}\). At a deterministic time \(T_j\) decrease that edge by a fixed multiplier \(0<\alpha\le\alpha_*\), where \(\alpha_*>0\) is the constant from source Lemma6.1. Every vertex \(j\ge1\) has an attached pendant room \(u_j\) of static conductance \(M_j\); the root has no room. Write \(\bar X_t=j\) when \(X_t=j\) or \(X_t=u_j\), with \(\bar X_t=0\) at root. Initial total primary conductances are uniformly bounded by \(D=2\sum_{k\ge1}k^{-5/2}<\infty\), independent of arbitrary finite room weights.

The source's Lemma6.3 proves every frozen network is recurrent; one may verify it directly by the cutoff \(f_N(i)=\max(1-i/N,0)\) extended with \(f_N(u_i)=f_N(i)\), so attached room edges contribute zero. For \(k\le N\) there are at most \(N\) nonzero differences of size at most \(k/N\), while for \(k>N\) at most \(N\) differences of size at most one. Thus the initial energy is bounded by
\[
 \frac1N\sum_{k=1}^N k^{-1/2}+N\sum_{k>N}k^{-5/2}=O(N^{-1/2}),
\]
which goes to zero, proving recurrence by Dirichlet's principle. Decreasing conductances preserve static recurrence by Rayleigh monotonicity. All static networks connected because weights positive. This argument holds for any finite choices of room weights or epoch lengths.

The essential frozen estimate is source Lemma6.4, https://arxiv.org/html/2609.28848v2#S6.SS2 . At phase \(n\) (time interval \([T_n,T_{n+1})\)), write \(D_n=\lfloor n/3\rfloor\), \(m_n=n-D_n\). Starting from primary state \(n\), including its room, the frozen walk satisfies
\[
 P^{(n)}\{\tau_{[0,m_n]}<\tau_{[n+1,\infty)}\}\le(D_n+1)^{-5/4}. \tag{1}
\]
The stopping sets refer to primary coordinates. This bound is independent of room sizes and epoch duration. We import Lemma6.4 verbatim in mathematical content, crediting the source; it is the bounded supermartingale argument using their \(V(d)=(d+1)^{5/4}\) and the estimates of Lemma6.1. Their proof applies exactly to the weights above, because rooms create no increment in the primary-coordinate test function.

## 2. Strengthened deterministic epochs: eventual synchronization almost surely

Choose a positive summable deterministic sequence \((\epsilon_j)\), say \(2^{-j-10}\), and \(T_0=0\). Given \(T_n\), choose \(M_n\ge D(T_n+1)/\epsilon_n\) if \(n\ge1\). Whenever at base \(n\) before \(T_n\), the conditional probability of a primary departure (rather than moving into its room) is at most \(D/M_n\). Thus the event \(H_n\) of any such departure before \(T_n\) has probability at most \(\epsilon_n\), by a direct union bound over integer times. On \(H_n^c\), if the walk is at primary \(n\) at some time before \(T_n\), then it remains at primary \(n\) until this epoch. This is the source holding-room technique, with a summable event estimate.

The important change from source Lemma6.2 is to choose the duration of phase \(n\) using **all** starts in the finite primary prefix \([0,n]\) and their rooms, not just \(n,u_n\). Under the frozen phase-\(n\) network the first visit to \([n+1,\infty)\) is almost surely finite from every such start: before the first such visit one is in a finite set, and each state has a positive-probability finite path to a larger vertex; taking minima over finitely many starts gives a geometric tail. Future room weights do not affect this stopped law since the walk stops before any move from a future primary vertex. Choose the finite deterministic integer \(T_{n+1}-T_n>0\) so that the probability of failing to visit \([n+1,\infty)\) by the elapsed time is at most \(\epsilon_n\), uniformly over this finite collection of starts. No realized path is used in choosing any time or conductance.

Let \(F_n\) be the event that \(\bar X_{T_n}\le n\) and the primary walk stays in \([0,n]\) throughout \([T_n,T_{n+1}]\). By the Markov property at deterministic time \(T_n\) and the frozen stage law, \(P(F_n)\le\epsilon_n\). Both holding and phase-exit defects have a summable probability bound; hence only finitely many occur almost surely.

For all sufficiently large \(n\) on this event, \(\bar X_{T_{n+1}}\ge n+1\), without any induction hypothesis on \(\bar X_{T_n}\). If \(\bar X_{T_n}\le n\), absence of \(F_n\) ensures a visit to some \(k>n\) by \(T_{n+1}\); if before that deadline, \(H_k^c\) keeps the primary coordinate there until the deadline, since \(T_k\ge T_{n+1}\). If \(\bar X_{T_n}>n\), say \(k\), absence of \(H_k\) keeps primary state \(k\) until \(T_{n+1}\le T_k\). This proves
\[
 \bar X_{T_n}\ge n\quad\text{eventually almost surely}. \tag{2}
\]
Early mistakes are irrelevant; each sufficiently late phase catches up any lagging trajectory by the full-prefix condition.

## 3. Summable actual-stage backtracking implies a.s. transience

For \(n\ge3\), define \(B_n\) to be the event that \(\bar X_{T_n}=n\), and during the phase up to and including \(T_{n+1}\) the walk visits primary \([0,m_n]\) before its first visit to primary \([n+1,\infty)\) after \(T_n\). Given the filtration at \(T_n\) and the state being \(n\) or its room, the transitions through the deadline use exactly the frozen phase-\(n\) conductances. Therefore the probability of \(B_n\) is at most the right side of (1); the finite-time event is contained in the corresponding frozen eventual-backtracking event, and the estimate is not conditioned on any synchronization event. The sum
\[
 \sum_{n\ge3}P(B_n)\le \sum_{n\ge3}(1+\lfloor n/3\rfloor)^{-5/4}<\infty.
\]
By first Borel–Cantelli, only finitely many \(B_n\) occur almost surely.

Take a realization with eventual absence of \(F_n,H_n,B_n\) and eventual (2). For every sufficiently large phase \(n\), if \(\bar X_{T_n}>n\), that future primary vertex is held until \(T_{n+1}\), so the coordinate exceeds \(n\) throughout the phase. If \(\bar X_{T_n}=n\), absence of \(F_n\) ensures hitting a primary vertex \(k>n\) by the next epoch. Absence of \(B_n\) ensures that before this first upward hit the primary coordinate never enters \([0,m_n]\), hence stays above \(m_n\ge 2n/3\). After the upward hit, absence of \(H_k\) keeps it there until the next epoch (or it arrives exactly at that epoch). Thus for every sufficiently large \(n\),
\[
 \min_{T_n\le t\le T_{n+1}}\bar X_t\ge 2n/3.
\]
Since \(T_n\) strictly increases to infinity, this proves \(\bar X_t\to\infty\) almost surely. Every primary vertex and every room is therefore visited only finitely many times. This is the demanded almost-sure strengthening of the source counterexample, with all static networks still recurrent and each edge dropping once by the fixed factor \(\alpha\).

The proof works for an arbitrary fixed starting state, because the defective stage events are bounded uniformly over the whole finite prefix, and the eventual argument does not assume the initial vertex is the root.

## 4. Source scope and priority

The exact source final paragraph of §7 explicitly asks for this stronger almost-sure counterexample. The graph, static recurrence calculation, fixed-factor one-drop rule, holding-room idea and summable frozen Lyapunov estimate are all from Li–Park's Theorem1.10 and Lemmas6.1–6.4. The new step is the full-prefix deterministic schedule yielding eventual synchronization rather than a globally perfect event, and working with unconditional actual-stage backtracking probabilities rather than conditional estimates on that event. It is an improvement of their own construction, not a claim of a new general transience mechanism. The source's different Remark6.5 asks about uniformly bounded degree or uniformly bounded total conductance in the decreasing-recurrence example; that remains unaddressed here. The separate reset-corridor manuscript addresses the opposite Question7.4 and does have a planar bounded-degree construction, but cannot be substituted for this static recurrent example.

Direct current source v2, lines 643–646, verifies this as a distinct explicitly stated question. The live repository exact arXiv query 2609.28848 had no prior matching result before the current program; focused current prior search returned the source and its open problem listing rather than any a.s. strengthening. Nevertheless the proof is a small but substantive prior-derived correction of the synchronization mechanism, and no priority claim is made without independent review. This is a companion to the broader dynamic-conductance source program; preserve exact assumptions and distinguish from Question7.4.

