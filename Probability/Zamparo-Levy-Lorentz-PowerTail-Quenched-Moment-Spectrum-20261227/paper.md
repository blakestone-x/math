# Infinite-mean Lévy–Lorentz gas: deterministic logarithmic quenched moment spectrum under power-tail regularity
Candidate for independent mathematical and priority review, Dec 27 2026. No publication or first-priority claim.

## 1. Source and theorem scope

Marco Zamparo, *Large fluctuations and transport properties of the Lévy–Lorentz gas*, Ann. Inst. Henri Poincaré Probab. Statist. 59(2) (2023), arXiv2010.09083v4 https://arxiv.org/pdf/2010.09083, PDF p8 (physical page 8), explicitly asks whether infinite mean scatterer spacing suffices for quenched superdiffusion and conjectures a deterministic quenched moment exponent even at infinite mean. In the same paragraph a sample-dependent leading constant is suggested. Its Theorem6 gives all q finite-mean quenched diffusive moments. Its annealed regular variation results concern finite mean and are prior. The live repository already includes an exact negative answer in the unrestricted infinite-mean class, via irregular spacing distribution with incompatible quenched ballistic and diffusive subsequences: https://github.com/blakestone-x/math/tree/85f781f034fcdbd3da6a25936f34dbaac4705b64/Probability/Zamparo-Infinite-Mean-Levy-Lorentz-Quenched-Power-Law-Counterexample-1205 . The present theorem identifies a substantial positive class, disjoint in hypothesis from that counterexample. It proves exact logarithmic power exponents for all positive moment orders, but not a sample-dependent asymptotic multiplicative coefficient, tight normalization at t^{1/(1+alpha)}, or exact leading slowly varying factors. Under alpha<1 it proves actual mean square displacement divided by t tends to infinity in almost every environment. Alpha=1 is included at logarithmic exponent level only, with no assertion whether the ratio diverges.

Related primary prior: Bianchi, Cristadoro, Lenci and Ligabò, *Random walks in a one-dimensional Lévy random environment*, arXiv1411.0586 (J. Stat. Phys. 163 (2016), 22–40), finite mean quenched CLT and moments. Bianchi et al. infinite-mean annealed generalized CLTs and scaling law, as surveyed in Lenci, *Discrete- and continuous-time random walks in a one-dimensional Lévy random medium*, arXiv2112.08822v2 (https://arxiv.org/pdf/2112.08822), §3.3, are strong adjacent prior; the exponent 1/(1+alpha) itself is well known for the typical annealed scaling and is not claimed novel. Annealed higher-order moments can have different power exponents. The novelty candidate is the full almost-sure-environment quenched logarithmic spectrum, robust to slowly varying and subpower oscillatory tails, with stretched-exponential upper deviation of range and a constructive fixed-time lower bound. Direct conventional exact-source/quenched infinite-mean logarithmic exponent searches and indexed aiXiv queries returned Zamparo, the above survey and finite-mean work, no matching full quenched log-spectrum theorem. Exact source-ID and broad current-main search at indexed 85f781f found existing arbitrary-infinite-mean counterexample and environmental averaging papers, not this positive class. Specialist and direct author-list priority gate incomplete, provisional only.

## 2. Model and theorem

Let (Delta_j)_{j in Z} be i.i.d. strictly positive finite random variables (no positive deterministic lower bound), with
\[
\mathbb P(\Delta_1>x)=x^{-\alpha+o(1)},\qquad 0<\alpha\le1.
\tag{1}
\]
A regularly varying tail of index −alpha satisfies (1), but regular variation itself is unnecessary. The mean is infinite for alpha<1; for alpha=1 we permit finite or infinite mean (the finite mean case of the moment theorem is prior). Put scatterer locations Y_0=0, Y_j−Y_{j−1}=Delta_j. Let S_n be independent simple symmetric nearest-neighbor random walk on Z, S_0=0, and define collision times
\[
C_n=\sum_{i=1}^n \Delta_{J_i},\quad J_i=\max(S_{i-1},S_i),\qquad C_0=0.
\]
At actual time t, N_t=max{n:C_n≤t}; X_t interpolates Y_{S_{N_t}} to Y_{S_{N_t+1}} at constant absolute speed one. Almost surely under each strictly positive environment the collision clock diverges by infinite recurrence traversals of a fixed gap, so X is well-defined for all t≥0. Write P^omega,E^omega for law and expectation over the random walk at fixed environment; |X_t|≤t.

Set
\[
\gamma=\frac{\alpha}{1+\alpha},\qquad \beta=\frac1{1+\alpha}.
\]
There is an environment event of probability one such that for every q>0 simultaneously,
\[
\boxed{\lim_{t\to\infty}\frac{\log E^\omega |X_t|^q}{\log t}=q\beta.}
\tag{2}
\]
Moreover, on the same event, for each epsilon>0 there is c>0 and t_0(omega,epsilon) such that
\[
P^\omega\!\left(\sup_{0≤s≤t}|X_s|> t^{\beta+\epsilon}\right)
\le e^{-t^c},\qquad t≥t_0.
\tag{3}
\]
Consequently the upper log-displacement bound holds simultaneously for all times almost surely under the quenched law. In fact the running maximum has exact pathwise exponent
\[
\boxed{\lim_{t\to\infty}\frac{\log\sup_{0≤s≤t}|X_s|}{\log t}=\beta,\quad P^\omega\text{-a.s.}}
\tag{4}
\]
These conclusions do not assert an almost-sure lower bound on |X_t| itself, which can return to zero repeatedly, nor convergence in quenched probability of its normalized log exponent.

## 3. Full-environment estimates

For every fixed δ>0, almost surely
\[
\sum_{|j|≤n}\Delta_j\le n^{1/\alpha+\delta}\quad\text{eventually in }n.
\tag{5}
\]
Indeed choose p∈(0,alpha) with p≤1 sufficiently close to alpha that 1/p<1/alpha+δ. Assumption (1) gives E Delta^p<∞ by tail integration. Subadditivity of x^p and two-sided strong law for Delta_j^p yield sum Delta_j≤(sum Delta_j^p)^{1/p}≤C n^{1/p}. Constants absorbed by strict exponent slack.

For every δ∈(0,1/alpha) and ζ>0, almost surely for all large n every interval I of consecutive edge labels contained in [−n,n] with integer length b≥n^ζ contains a gap at least
\[
b^{1/\alpha-\delta}.
\tag{6}
\]
For tail (1) and sufficiently large b, probability one particular gap exceeds that threshold is ≥b^{-1+alpha δ/2}, since (1/alpha−δ)alpha=1−alpha δ and the o(1) can be bounded by half this slack. Probability no such gap among b independent labels ≤exp(−b^{alpha δ/2}). Union bound over at most (2n+1)^2 intervals gives a summable probability in n, so Borel–Cantelli proves (6). It also works for any fixed fraction of a large interval, giving a gap at least c b^{1/alpha−δ} in its central fraction. All sufficiently large integer sizes at once, not subsequential only. In particular for positive indices
\[
Y_{\lfloor n/2\rfloor}\ge n^{1/\alpha-\delta}
\tag{7}
\]
eventually (use (6) with smaller δ, fixed fraction, absorb constants); analogous negative bound. Take a common full event via all rational δ,ζ, which implies these bounds with arbitrary strict exponent slack. This event is independent of q and all later parameters.

## 4. Fast crossing is exponentially unlikely

Fix a small e>0, say e<gamma/10, and consider t large. Put b=floor(t^{gamma+e/2}) and m_t=floor(t^{gamma+e}/b), so m_t is of order t^{e/2} and H=m_t b comparable to t^{gamma+e}. We use the positive-index blocks [i b,(i+1)b], i=0,...,m_t−1; all indices and their mirrored negative counterparts lie in [−ceil(2t^{gamma+e}),ceil(2t^{gamma+e})]. By (6) for ζ sufficiently small and δ>0 sufficiently small, every central half of these blocks contains an edge (j−1,j) of gap at least c b^{1/alpha−δ}; j is away from both block ends by at least b/5 for all large t. Choose such an edge deterministically in the fixed environment.

Consider SSRW starting at left block end a, stopped at right block end a+b, with arbitrary excursions left allowed. The walk hits j a.s. by recurrence before right endpoint. At each visit to j coming from j−1, the probability of hitting a+b before next visit to j−1 is exactly 1/(a+b−j+1), by the usual simple symmetric gambler-ruin formula on [j−1,a+b]. If it instead hits j−1, it returns to j a.s. and the process repeats by strong Markov. Hence the number of rightward traversals of this edge before reaching block right end is geometric on positive integers with success parameter at most 5/b. In particular the probability that there are at least floor(b/10) such traversals is bounded below by a constant c_0>0 uniformly for large b. On that event the block crossing clock accumulates at least
\[
c_1 b^{1+1/\alpha-\delta}>t,
\tag{8}
\]
for large t, since (gamma+e/2)(1+1/alpha−δ)>1 by choosing δ small. Each block traversal from its first hit of left end to subsequent first hit of right end is disjoint in collision time from the analogous traversal for the next block, and the strong Markov property at the relevant hitting times ensures the conditional probability of the costly event is ≥c_0 regardless of previous skeleton history. No independence of gap coordinates after environment is fixed is needed. If the skeleton reaches H by clock time t, none of these m_t disjoint crossings can be costly. Therefore, with T_H=min{n:S_n=H},
\[
P^\omega(C_{T_H}≤t)\le(1-c_0)^{m_t}.
\]
Mirror the argument for −H using leftward crossings. A union bound gives
\[
P^\omega(C_{T_{\{\pm H\}}}≤t)\le 2 e^{-c_2 t^{e/2}}.
\tag{9}
\]
Even if at physical time t the particle is midway through an edge about to hit ±H, on the complement of (9) it lies inside physical interval [Y_{-H},Y_H] for every s≤t: leaving it would require reaching one endpoint first. Bound (5) then controls supremum of |X_s| by H^{1/alpha+δ}≤t^{\beta+e/\alpha+2δ} eventually after constants absorbed (choose δ smaller as needed). Given desired epsilon>0 take e>0 and δ>0 sufficiently small; then e/alpha+2δ<epsilon (if gamma+e≤1; otherwise take e even smaller). Equation (9) proves (3) with c smaller than e/2 to absorb factors.

We also need an exponentially good upper bound on actual collision count, with exponent slightly over 2gamma. Put n_* = ceil(t^{2gamma+4e}). On {N_t≥n_*}, the first n_* collision steps fit in time t. Either they hit ±H, which costs event (9), or they stay inside (−H,H). For simple SSRW the probability that n_* steps stay there is at most C exp(−c_3 n_*/H²). For elementary proof, uniformly in start inside interval, expected step-count exit time is at most H² (martingale S_n²−n or solving difference equation). Markov gives exit by 2H² with probability≥1/2, iterate strong Markov at deterministic time blocks of that length. Since n_*/H²≥c t^{2e}, we conclude
\[
P^\omega(N_t≥n_*)\le C_4 e^{-c_4 t^{e/2}}.
\tag{10}
\]
This requires no deterministic lower bound on spacings. It is obtained by either a fast long crossing or unusually long discrete confinement; neither alone would control the clock.

## 5. Fixed-time lower moment bound

Put L=floor(t^{gamma−e}), and let σ be the first skeleton hit of {−L,+L} from zero. It is finite a.s., and P(S_σ=+L)=1/2. Its expected physical clock can be bounded uniformly by
\[
E^\omega C_\sigma\le C L \sum_{|j|≤L+1}\Delta_j
\le C L^{1+1/\alpha+\delta}=o(t),
\tag{11}
\]
for δ small enough that (gamma−e)(1+1/alpha+δ)<1. To justify the first inequality, expected visits to any vertex y in (−L,L) before exit, starting anywhere, are at most 4L: after reaching y, at each departure there is probability at least (1/2)(1/(2L)) of hitting the nearer boundary before returning to y, by gambler's ruin, so visit count is stochastically geometric with mean≤4L. Each edge can be traversed only on departures from one of its adjacent vertices, giving expected count≤8L, and summing weighted lengths proves (11). Boundary edges are counted by departures inside. Markov gives
\[
P^\omega(S_\sigma=L,\ C_\sigma≤t/2)\ge 1/2-2E^\omega C_\sigma/t\ge 1/3
\tag{12}
\]
eventually.

After this hit, using independent future skeleton increments conditional on its stopped past, impose the event that the walk remains strictly greater than floor(L/2) for the next n_*+1 steps. Its probability is bounded below by c_5 min(1,L/sqrt(n_*+1))≥c_6 t^{-3e}. Here is the classical reflection argument: for integer height h≈L/2 above absorbing boundary, the survival probability for n steps equals the simple walk position probability in a consecutive integer interval of length 2h around zero (up to endpoint parity by reflection). If h≤sqrt n, at least h admissible parity values in that interval each have binomial probability ≥c/sqrt n, by Stirling uniformly over |position|≤2sqrt n; if h>sqrt n use monotonicity and h=floor(sqrt n). This proves the stated lower bound independent of environment. We need only lower polynomial probability, not a limiting law. By strong Markov the intersection of (12) and this future event has probability ≥(c_6/3)t^{-3e}.

On that intersection and N_t<n_* the actual time t occurs after C_σ (since C_σ≤t/2), and both indices of the edge interpolating X_t lie strictly above floor(L/2), because they fall within the imposed future n_*+1 step window. The physical particle then has X_t≥Y_{floor(L/2)}. Subtract probability (10), which is exponentially smaller than t^{-3e}. From (7) we obtain for all large t
\[
P^\omega(X_t\ge L^{1/\alpha-\delta})\ge c_7 t^{-3e}.
\tag{13}
\]
Thus for any q>0,
\[
\liminf_{t\to\infty}\frac{\log E^\omega |X_t|^q}{\log t}
\ge q(\gamma-e)(1/\alpha-\delta)-3e.
\]
Let e↓0 through a countable sequence and δ↓0 with the earlier strict exponent constraints. This tends to q gamma/alpha=q beta. The common full event from Section3 suffices for all q simultaneously; q enters only in this deterministic inequality. For upper, (3), |X_t|≤t and arbitrary epsilon>0 give
E^\omega |X_t|^q≤t^{q(\beta+epsilon)}+t^q e^{-t^c}.
Limit superior≤q beta after epsilon↓0. This proves (2), including strict superdiffusive mean square when alpha<1 because exponent 2/(1+alpha)>1.

## 6. Quenched almost-sure running maximum

For upper apply (3) at dyadic t=2^l and Borel–Cantelli under P^omega, then interpolate monotone running supremum between consecutive dyadic times; constants absorbed by arbitrary exponent slack.

For lower, at t=2^l, let L=floor(t^{gamma−e}). Estimate (11) gives P^\omega(C_\sigma>t)≤C t^{-a_e} with a_e=1−(gamma−e)(1+1/alpha+δ)>0. Dyadic series summable. Almost surely for all sufficiently large l the particle has reached either −L or +L by time t; by (7) and mirrored counterpart both have absolute physical displacement at least L^{1/alpha−δ}. Thus running maximum≥t^{(\gamma−e)(1/alpha−δ)+o(1)} eventually along dyadics. Monotone interpolation and countably many e,δ→0 prove (4). Note recurrent particle itself can return to zero, so (4) does not hold with running maximum replaced by instantaneous |X_t|. Fixed-time lower bound (13) was essential for moment statement, not deduced from running maximum.

## 7. Significance and limitations

The proof uses full environment almost-sure power estimates, many disjoint index barriers with geometric visit count, and a fixed-time survival coupling. It gives a positive class of the source conjecture even with nonregular oscillatory subpower tail factors, resolving all logarithmic q-moment exponents for that class. It does not contradict the live prior arbitrary-infinite-mean counterexample because that gap law violates (1). Nor does it prove universal scaling for all infinite-mean gap laws, an exact slowly varying or random coefficient, or typical fixed-time convergence in probability. Regularly varying alpha<1 indeed implies quenched asymptotic mean-square superdiffusion in the literal ratio sense. Alpha=1 only power exponent 1 for q=2; possible divergence of the normalized moment is a finer issue. Prior finite-mean results and annealed typical scale are explicitly credited. No first priority or external validation asserted.