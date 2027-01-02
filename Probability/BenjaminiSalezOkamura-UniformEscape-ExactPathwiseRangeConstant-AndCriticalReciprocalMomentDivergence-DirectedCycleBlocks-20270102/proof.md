# Exact sharp pathwise range constant and critical reciprocal exponential moment under uniform escape

January 2, 2027. Complete mathematical proof. A distinct quantitative sharpness companion to the December 28 range-envelope theorem, not a new solution of the expected-range conjecture.

## 1. Exact parent and new statement

For a time-homogeneous Markov chain on a countable state space \(E\), write
\(R_t=|\{X_0,\ldots,X_t\}|\) and \(T_x^+=\inf\{t\ge1:X_t=x\}\).
Fix \(0<\epsilon<1\), put \(q=1-\epsilon\) and \(\lambda=-\log q\). Consider chains satisfying
\[
                    \inf_{x\in E}P_x(T_x^+=\infty)\ge\epsilon .
\]
The exact parent [R], published December 28, 2026, proves for every such chain, every starting state and every \(0<a<\lambda\),
\[
 \sup_{x,t}E_x\exp\!\big(a(t+1)/R_t\big)<\infty,
 \qquad
 \liminf_t\frac{R_t\log\log t}{t+1}\ge\lambda\quad\text{a.s.},
 \qquad
 \limsup_t\frac{R_t}{t+1}\ge\epsilon\quad\text{a.s.}                \tag{1}
\]
It also proves a sharp-order simple undirected vertex-expanding clique/tree example with lower envelope at most six, but explicitly does **not** assert optimality of the numerical \(\lambda\)-dependent constant or the reciprocal exponential moment at \(a=\lambda\). Its general theorem applies to countable Markov chains without reversibility. All these results are prior, not claimed here as new.

**Theorem.** For every uniformly escaping countable chain as above and every \(z\ge1\), there is a universal-in-chain constant \(C_\epsilon<\infty\) depending only on \(\epsilon\) such that
\[
 \boxed{\sup_{x,t}P_x((t+1)/R_t\ge z)\le C_\epsilon e^{-\lambda z}.}           \tag{1a}
\]
This upgrades the parent's subcritical exponential tail to the exact critical exponent without a polynomial prefactor. Moreover, for every prescribed \(0<\epsilon<1\), there is a single explicit **irreducible** countable-state time-homogeneous Markov chain with
\[
 P_x(T_x^+=\infty)=\epsilon \quad\text{for every state }x
\]
such that, from every fixed starting state,
\[
 \boxed{\liminf_t\frac{R_t\log\log t}{t+1}=\lambda,\qquad
        \limsup_t\frac{R_t}{t+1}=1 \quad\text{a.s.}}                 \tag{2}
\]
and
\[
             \boxed{\sup_{t\ge0}E_x\exp\!\big(\lambda(t+1)/R_t\big)=\infty.}       \tag{3}
\]
Thus the exact universal lower-envelope constant in (1) is \(\lambda\), and the exact universal exponential integrability interval for the reciprocal range ratio is \(0<a<\lambda\); the endpoint is excluded even for one chain and fixed initial state. In fact, for this irreducible chain and every fixed initial state,
\[
 e^{-\lambda z}\le\sup_{t\ge0}P_x((t+1)/R_t\ge z)\le C_\epsilon e^{-\lambda z}
 \qquad(z\ge1).
 \tag{3a}
\]
So the exact exponential order, including a constant-factor tail, is sharp. The examples are nonreversible directed chains, not simple undirected graphs. We make no assertion about optimal numerical constants or critical moment divergence in the narrower reversible graph class. Sections 2–5 give a simpler one-way construction, while §6 establishes the full result irreducibly and with the same exact escape probability from every state.

The original Benjamini–Salez source [BS] concerned expected range under vertex expansion, not these pathwise numerical constants. Its revised analysis of uniform escape and last exits, and its later withdrawal due to known results, are explicitly credited in [R]. The present note supplies exact attainability only.

## 2. Directed cycles: a chain with prescribed escape at every state

For a deterministic sequence of positive integers \(N_i\), \(i\ge1\), take the disjoint states
\[
 E=\{(i,j): i\ge1,\ 1\le j\le N_i\}.
\]
For \(j<N_i\) the next state is deterministically \((i,j+1)\). From \((i,N_i)\) the next state is \((i+1,1)\) with probability \(\epsilon\), and \((i,1)\) with probability \(q\). The transition probabilities do not depend on time, and all forward choices are as given. This defines a countable Markov chain with outdegree at most two. The singleton \(N_i=1\) case is included: its only internal transition is a self-loop of probability \(q\).

From any state \((i,j)\), the chain reaches the last state of that cycle without revisiting its starting state. At the first decision at the last state, a forward transition leaves the cycle forever; a wrap returns to the starting state along the deterministic cycle. The probability of no return is therefore exactly \(\epsilon\), including starts at the last state or in a singleton cycle. All states have the required uniform escape.

Start initially at \((1,1)\). Let \(G_i\) count the number of complete sweeps of cycle \(i\) before advancing to the next cycle. The variables \(G_i\) are independent geometric variables on \(1,2,\ldots\), with
\[
 P(G_i\ge g)=q^{g-1},\qquad E G_i=1/\epsilon.
\]
This can either be constructed with independent Bernoulli decisions for all cycles and returns, or follows by the strong Markov property at successive cycle entrances. Every entrance time is finite a.s. because each \(G_i\) is finite and each \(N_i\) finite. Define
\[
 S_i=\sum_{h\le i}N_h,\quad S_0=0,\qquad
 \tau_i=\sum_{h<i}N_hG_h .
 \tag{4}
\]
Then \(\tau_i\) is the first entrance at \((i,1)\), \(E\tau_i=S_{i-1}/\epsilon\), and the chain lies in cycle \(i\) for integer times \(\tau_i\le t<\tau_i+N_iG_i=\tau_{i+1}\). At any such time \(R_t\le S_i\). At the end of its first complete sweep, \(t=\tau_i+N_i-1\), every state in cycle \(i\) has been visited, regardless of future decisions, so \(R_t\ge N_i\). Starting instead from any fixed \((i_0,j_0)\) only shortens the initial time and the number of distinct earlier states. For all stages \(i>i_0\) we still have independent geometric \(G_i\), \(E_x\tau_i\le S_{i-1}/\epsilon\), \(R_t\le S_i\) while in cycle \(i\), and \(R_{\tau_i+N_i-1}\ge N_i\). We will use only these inequalities, so the conclusion holds from every fixed initial state.

## 3. The moment blocks

We construct the positive integer sequence indefinitely by alternating two finite types of blocks. Start with \(N_1=1\). For each integer \(b\ge2\), first append a moment block of exactly \(b\) cycles, using a deterministic integer horizon \(T_b\) chosen as follows. If \(s\ge1\) is the cumulative size before this block, define the successive tentative sizes recursively by
\[
 N_i=\left\lceil 2\sqrt{T_b S_{i-1}}\right\rceil,\qquad S_i=S_{i-1}+N_i
 \tag{5}
\]
through its \(b\) cycles. For fixed \(s,b\), we can choose \(T_b\) arbitrarily large so that
\[
 S_{\mathrm{last}}\le \epsilon T_b/8,\qquad
 N_{\mathrm{first}}\ge b^3 s .
 \tag{6}
\]
Indeed, as the integer \(T\to\infty\), before the block \(S_{i-1}/T=s/T\to0\). Each step satisfies
\(S_i/T\le S_{i-1}/T+2\sqrt{S_{i-1}/T}+1/T\), which tends to zero by induction over the fixed \(b\) steps. The first size in (5) tends to infinity, giving the second inequality. We may also insist \(T_b>T_{b-1}+1\). Choose, for example, the smallest integer exceeding the preceding horizon satisfying (6), with \(\epsilon\) regarded as the given real parameter. This specifies deterministic sizes. No random sample is used to define the chain.

For any cycle \(i\) in this block, (4) and (6) give
\(P(\tau_i\le T_b)\ge3/4\) by Markov's inequality. Conditional on \(\tau_i\le T_b\) and its past, the probability that the chain has not yet left cycle \(i\) at time \(T_b\) is exactly
\[
 q^{\lfloor(T_b-\tau_i)/N_i\rfloor}\ge \exp(-\lambda T_b/N_i).
\]
Thus the event \(A_i=\{\tau_i\le T_b<\tau_{i+1}\}\) has probability at least \((3/4)e^{-\lambda T_b/N_i}\). These events for different \(i\) in the block are disjoint, since the chain occupies exactly one cycle at a fixed time. On \(A_i\), \(R_{T_b}\le S_i\). Consequently
\[
\begin{split}
 E\exp\!\left(\lambda(T_b+1)/R_{T_b}\right)
 &\ge \sum_{i\text{ in block}}P(A_i)e^{\lambda(T_b+1)/S_i}\\
 &\ge \frac34\sum_{i\text{ in block}}
                  \exp\!\left(-\frac{\lambda T_b S_{i-1}}{N_i S_i}\right)\\
 &\ge \frac34 b\,e^{-\lambda/4}.
 \tag{7}
\end{split}
\]
For the middle inequality use \(S_i=N_i+S_{i-1}\) and discard the positive \(1/S_i\) in the exponent. In the last, (5) gives \(N_iS_i\ge N_i^2\ge4T_bS_{i-1}\). The lower bound is uniform in the sizes of all previous blocks, however large they are. It proves (3) since \(b\to\infty\). From another fixed initial state the same calculation works for every sufficiently late block by the inequalities following (4). There is no assumption that the occupancy events at a common deterministic time are independent; their disjointness is exactly what permits their contributions to add.

The same moment blocks give the limsup in (2). Let \(i\) be their first cycle and \(s=S_{i-1}\). By (6),
\[
 P(\tau_i>N_i/b)\le b s/(\epsilon N_i)\le 1/(\epsilon b^2).
\]
The sum is finite over blocks. Almost surely for every sufficiently late block its first entrance time is at most \(N_i/b\). At \(t=\tau_i+N_i-1\) its first sweep is complete, so
\[
 \frac{R_t}{t+1}\ge\frac{N_i}{\tau_i+N_i}\ge (1+1/b)^{-1}\longrightarrow1.
\]
These are times tending to infinity and \(R_t/(t+1)\le1\) always. This proves the exact limsup, without any conditioning on the subsequent lifetime of the cycle.

## 4. The envelope blocks

After each moment block append a finite envelope block of consecutive indices \(i=k,\ldots,m\), with deterministic lengths
\[
                         N_i=i\,S_{i-1}.
 \tag{8}
\]
Then \(S_i=(i+1)S_{i-1}\), \(S_i/N_i=1+1/i\). Let \(s=S_{k-1}\) denote cumulative size when entering this block. Choose its endpoint \(m\) large enough that the terminal half-index set \(I_b=\{\lceil m/2\rceil,\ldots,m\}\) satisfies
\[
 I_b\subset[k,m],\quad \min I_b\ge b^2,\quad
 \log s\le i\log(i+1)\ (i\in I_b),\quad
 \sum_{i\in I_b}i^{-1+1/b}\ge b^2.
 \tag{9}
\]
Such an integer \(m\) exists: for fixed \(k,s,b\), the first three inequalities eventually hold and the last sum grows at least a positive multiple of \(m^{1/b}\). Choose any deterministic \(m\) with these properties, e.g. the smallest admissible integer. This specifies the second block type. In particular all stages are finite, the sequence extends indefinitely, and the selected indices in successive envelope blocks tend to infinity.

For \(i\in I_b\) the deterministic size estimate from (8),(9) is
\[
 \log S_i=\log s+\sum_{h=k}^i\log(h+1)
                  \le 2i\log(i+1).
 \tag{10}
\]
Now take
\[
 g_i=\max\!\left(1,\left\lceil
                 \frac{(1-1/b)\log i}{\lambda}\right\rceil\right).
\]
For all sufficiently late blocks \(g_i=\lceil(1-1/b)\log i/\lambda\rceil\) throughout \(I_b\), and independently over \(i\),
\[
 P(G_i\ge g_i)=q^{g_i-1}\ge i^{-1+1/b}.
\]
By (9), the probability that no such successful cycle exists in the terminal half of an envelope block is bounded above by
\(\prod_{i\in I_b}(1-i^{-1+1/b})\le e^{-b^2}\).
Summability shows that almost surely every sufficiently late envelope block contains a successful cycle \(i\in I_b\). From any fixed initial state this still holds in all late blocks, by (4).

At such a successful cycle choose the time \(t=\tau_i+g_iN_i-1\). The chain is still in cycle \(i\) even if \(G_i=g_i\); its last sweep exits only at the next time. Therefore \(R_t\le S_i\), \(t+1\ge g_iN_i\). The function \(\log\log t/(t+1)\) is decreasing for all sufficiently large \(t\), directly by differentiation. Thus
\[
 \frac{R_t\log\log t}{t+1}
 \le \frac{S_i}{N_i}\,
                 \frac{\log\log(g_i N_i-1)}{g_i}.
 \tag{11}
\]
For large \(b\), \(i\ge b^2\), \(S_i/N_i=1+1/i\), and
\(g_i\ge(1-1/b)\log i/\lambda\). Also \(g_i=O_\epsilon(\log i)\) and \(N_i\le S_i\); (10) yields
\[
 \log\log(g_iN_i-1)\le \log i+\log\log(i+1)+O_\epsilon(1).
\]
The right-hand side of (11) is therefore at most
\[
 \frac{\lambda}{1-1/b}
     \left(1+\frac1i\right)
     \left(1+O_\epsilon\!\left(\frac{\log\log(i+1)}{\log i}\right)\right)
                          =\lambda+o(1)
\]
uniformly for \(i\in I_b\) as \(b\to\infty\). This argument needs no upper bound on the random time \(\tau_i\), thanks to monotonicity of the function in (11). Along the successful times, which tend to infinity, we get the upper half of the exact liminf (2); the prior universal lower (1) supplies the reverse inequality. This proves the equality.

For clarity, the envelope blocks alone are not needed for (3), and the moment blocks alone are not needed for the lower bound in (1). Their alternation is what realizes all three sharp conclusions in one chain, from every fixed start, despite arbitrary disparities in cumulative sizes before a block.

## 5. Exact pure exponential tail, universally

This estimate does not require the constructed cycles. Let \(\sigma_i\) be the first discovery time of the \(i\)-th distinct state of an arbitrary chain having escape probability at least \(\epsilon\) everywhere. Let \(L_i^\infty\) count its total visits, including the discovery visit, from \(\sigma_i\) onward, with value zero if never discovered. Conditional on a finite \(\sigma_i\) and its past, the strong Markov property makes \(L_i^\infty\) geometric on positive integers with success parameter at least \(\epsilon\), because every return restarts the same return experiment. No independence between the \(L_i^\infty\) is asserted. For any integer \(r\ge0\),
\[
 E[(L_i^\infty-r)_+]\le\sum_{h=r+1}^\infty q^{h-1}=q^r/\epsilon .
 \tag{12}
\]
This is the same discovery-time ingredient used in [R], but now apply a stop-loss bound to a **fixed** number of discovered states, not the random range at the final time.

Fix \(t\ge0\), \(z\ge2\). Set \(m=\lfloor(t+1)/z\rfloor\); if \(m=0\), the desired event is impossible. Otherwise \(y=(t+1)/m\ge z\). On \(R_t\le m\), all \(t+1\) visits at times up to \(t\) are among the first \(m\) discoveries, so
\(\sum_{i\le m}L_i^\infty\ge t+1\). Hence
\[
 \sum_{i\le m}(L_i^\infty-r)_+\ge t+1-mr=m(y-r).
\]
Take \(r=\lfloor y\rfloor-1\), giving \(1\le y-r<2\). Markov's inequality and (12) give
\[
 P((t+1)/R_t\ge z)=P(R_t\le m)
 \le \frac{m q^r/\epsilon}{m(y-r)}
 \le \epsilon^{-1}e^{2\lambda} e^{-\lambda y}
 \le \epsilon^{-1}e^{2\lambda}e^{-\lambda z}.                       \tag{13}
\]
For \(1\le z<2\) the same right-hand side is at least one. This proves (1a), with \(C_\epsilon=e^{2\lambda}/\epsilon\), including every starting state and every integer time. In contrast to the parent's bound \(C_a z e^{-az}\) for \(a<\lambda\), there is neither an exponent loss nor a polynomial loss. No claim is made for the optimal constant \(C_\epsilon\).

As a simple matching lower bound, the first state of the one-way chain belongs to singleton cycle \(N_1=1\). For \(t=\lceil z\rceil-1\), not advancing during the first \(t\) transitions has probability \(q^t\ge e^{-\lambda z}\) and gives \(R_t=1\). Thus the two estimates match the exponential order with constant factors. Critical moment divergence cannot be deduced from this single rare event, as its contribution may be merely constant; it was established instead in (7).

## 6. Exact all-state escape and sharpness for one irreducible chain

We now use exactly the deterministic sequence of cycle lengths \(N_i\) and blocks constructed in §§3–4 (with the margin \(\epsilon T_b/8\) in (6)). Only the transitions out of the last vertices change. Define an embedded birth–death chain of level indices \(i=1,2,\ldots\) with forward probability \(p_i=1-r_i\) and backward probability \(r_i\) at each jump, where \(r_1=0\) and \(0<r_i<1/4\) for \(i\ge2\). Specify these numbers shortly. Denote its escape probability from \(i\) after a jump by \(e_i\). It satisfies
\[
 e_i\ge p_i\prod_{j>i}p_j\ge1-\sum_{j\ge i}r_j,                     \tag{14}
\]
because taking only forward jumps guarantees no level return; the product is the probability of these independent conditional forward choices along the deterministic ascending path, and \(1-\prod(1-r_j)\le\sum r_j\). We choose the \(r_i\) so that the upper tail on the right is always small. In particular \(e_i\ge3/4\), every level is transient, and every finite initial interval is eventually left forever. Indeed the geometric return count at each state follows from the strong Markov property, and a finite union of such states is visited only finitely often. Every higher level is eventually hit, since jumps have size one and the walk cannot stay forever in a finite initial interval.

If a direct formula is desired, the embedded escape probabilities are determined by the absolutely convergent series
\[
 e_i=p_i\left(1+\sum_{n=i+1}^\infty
                       \prod_{j=i+1}^{n}r_j/p_j\right)^{-1}.
 \tag{15}
\]
To verify it, the probability of escaping after the first level jump comes only from the forward direction: from \(i-1\), if that state exists, the chain hits \(i\) a.s. as just shown. The gambler's-ruin probability from \(i+1\) of hitting a finite \(L>i+1\) before \(i\) is the reciprocal of \(1+\sum_{n=i+1}^{L-1}\prod_{j=i+1}^n(r_j/p_j)\), by subtracting the two consecutive harmonic equations (equivalently \(p_j(h_{j+1}-h_j)=r_j(h_j-h_{j-1})\)) and summing with boundary values \(0,1\). The finite hitting event decreases as \(L\to\infty\) to never hitting \(i\), because the embedded walk visits every higher level a.s. Since \(r_j/p_j\le1/3\), the series converges. This proves (15).

For each cycle set total per-sweep exit probability
\(\theta_i=\epsilon/e_i\) and internal wrap probability \(q_i=1-\theta_i\). From its last vertex move to the first vertex of the next cycle with probability \(\theta_i p_i\), move to the first vertex of the preceding cycle with probability \(\theta_i r_i\) (absent at \(i=1\)), or wrap to its own first vertex with probability \(q_i\). All other transitions remain deterministic. The resulting full chain is irreducible: at each cycle one can access its first or last vertex and then jump to either available adjacent level with positive probability; a finite path of such jumps reaches any desired cycle and then any desired state. All \(q_i>0\) by the choices below, so even returning from a later position to an earlier one in a cycle is possible. It is not reversible.

From any state of cycle \(i\), before the first decision at its last vertex no return to that state occurred. A wrap forces a return; an exit returns to the original state if and only if the embedded level walk later returns to \(i\), because every entry into that level is at its first vertex and it deterministically traverses the given state before its next decision. Therefore the original-state escape probability is exactly
\(\theta_i e_i=\epsilon\) for **every state**, not merely a lower bound or infimum. This includes singleton and last-vertex starts.

We arrange the tiny backward probabilities to preserve the precise critical exponential rate in the chosen moment blocks. For every index define a deterministic tolerance
\[
 \eta_i=\begin{cases}
       \min\{2^{-i},N_i/T_b\},&i\text{ in moment block }b,\\
       2^{-i},&\text{otherwise}.
       \end{cases}
\]
All these numbers are positive and \(\eta_i\le1\). Put \(c_\epsilon=\min\{1/4,q/4,q/(4\epsilon)\}\), and for \(j\ge2\) choose
\[
          r_j=c_\epsilon\,2^{-j}\min_{1\le h\le j}\eta_h.
\]
Together with \(r_1=0\), they are explicit strictly positive backward probabilities where needed, each below \(1/4\), with \(\sum_{j\ge i}r_j\le c_\epsilon\eta_i\). Thus (14) gives \(e_i\ge3/4\), \(\theta_i\ge\epsilon\), and
\[
 0\le\theta_i-\epsilon\le 2\epsilon c_\epsilon\eta_i\le q/2,\qquad
 0\le\lambda_i-\lambda\le
 \frac2q(\theta_i-\epsilon)\le\eta_i,\qquad
 \lambda_i=-\log q_i .                                                \tag{16}
\]
In the first inequality use \(1/e_i\le2\); the second follows from the derivative \(1/(1-\theta)\le2/q\) over the interval just established. In particular \(q_i\ge q/2>0\). The embedded rates can be chosen after the entire deterministic size list is fixed; no dependence on the realized chain path occurs.

Let \(\tau_i\) now be the first entrance of the full chain into cycle \(i\) from an initial state in an earlier cycle, and \(G_i^{(1)}\) be the number of full sweeps of cycle \(i\) during that first visit before its first exit. Conditional on \(\tau_i\) and its past it is geometric with survival \(q_i^{g-1}\); this follows from successive identical exit-or-wrap decisions. First entrances into every higher cycle are finite a.s. by the embedded transience above and finite per-visit lifetimes. At the first entrance no stage above it has yet been reached (nearest-neighbor level jumps), so during this first visit we have \(R_t\le S_i\) and after its first sweep \(R_{\tau_i+N_i-1}\ge N_i\).

We also have the uniform deterministic first-entry expectation bound
\[
                           E_x\tau_i\le 2S_{i-1}/\epsilon .           \tag{17}
\]
Indeed for each earlier level \(j<i\) the total number of visits of the embedded chain to that level, starting from any state, has expectation at most \(1/e_j\le 2\). Each full visit has expected physical duration \(N_j/\theta_j\le N_j/\epsilon\), conditional on its entrance and history; if the initial state is partway through a sweep its remaining first-visit duration is no larger. By conditioning at each visit entrance and summing nonnegative expected holding times (Tonelli), total expected physical time spent at level \(j\) before the first entrance of \(i\) is at most \(2N_j/\epsilon\), even after discarding the restriction "before \(\tau_i\)". No level \(j\ge i\) is visited before that first entrance. Summation gives (17). This does not assume occupation times of distinct levels are independent.

The moment block proof now adapts without loss of its order. In moment block \(b\), (6) and (17) give \(P(\tau_i\le T_b)\ge3/4\). Conditional on that entrance and its past,
\[
 P\big(T_b<\tau_i+N_iG_i^{(1)}\mid\mathcal F_{\tau_i}\big)
 =q_i^{\lfloor(T_b-\tau_i)/N_i\rfloor}\ge e^{-\lambda_i T_b/N_i}
 \quad(\tau_i\le T_b).
\]
The events of occupying cycle \(i\) during its first visit at \(T_b\) are mutually disjoint, as before. On them \(R_{T_b}\le S_i\). Using (16) and the moment-block tolerance,
\[
 E_x e^{\lambda(T_b+1)/R_{T_b}}
 \ge \frac34\sum_{i\text{ in block}}
        e^{-\lambda T_b S_{i-1}/(N_iS_i)}e^{-(\lambda_i-\lambda)T_b/N_i}
 \ge\frac34 b\,e^{-\lambda/4-1}.                                    \tag{18}
\]
This establishes (3) for the irreducible chain, from every fixed starting state. The exact limsup one follows identically by (17) and the first-cycle condition \(N_i\ge b^3 S_{i-1}\) in (6): the failure probability \(P(\tau_i>N_i/b)\le2/(\epsilon b^2)\) is summable, and its first sweep visits \(N_i\) new states.

For the envelope, use the exact same block sizes and sweep thresholds \(g_i\) of §4. At the first entry to any \(i\in I_b\), the conditional probability of \(G_i^{(1)}\ge g_i\) is
\[
 q_i^{g_i-1}\ge i^{-1+1/b} e^{-\eta_i(g_i-1)}
                  \ge \tfrac12 i^{-1+1/b}
\]
for all large \(b\), uniformly since \(g_i=O_\epsilon(\log i)\) and \(\eta_i\le2^{-i}\). These first-visit events need not be independent. However the event at \(i\) is measurable by the next first entrance \(\tau_{i+1}\): if this entrance occurs before the proposed first stay has continued for the necessary \(g_i-1\) sweeps, the first stay already ended and the event is false; otherwise its status is known. The status is also known at the first exit from \(i\) if that occurs early and backwards. Since all first entrances are finite, iterated conditioning over the ordered indices in \(I_b\) bounds the no-success probability by
\(\prod_{i\in I_b}(1-\tfrac12i^{-1+1/b})\le e^{-b^2/2}\).
Borel–Cantelli hence gives successful cycles in each sufficiently late envelope block. At \(t=\tau_i+g_iN_i-1\) the first stay has not yet exited, so the same monotone bound (11) and deterministic (10) give liminf at most \(\lambda\). The universal lower (1) gives equality exactly. This proves both identities (2) irreducibly.

Finally the irreducible chain attains (3a) from each fixed state. For fixed \(z\ge1\), take \(i\) the first cycle of increasingly late moment blocks \(b\) and choose \(t=\lceil z S_i\rceil-1\). Then \(S_{i-1}/N_i\le b^{-3}\), \(S_i/N_i\to1\), \(N_i\to\infty\) and \(\lambda_i\to\lambda\). By (17), \(P_x(\tau_i\le t)\to1\) as \(b\to\infty\). Conditional on this entrance, the probability that its first stay survives through \(t\) is at least \(e^{-\lambda_i t/N_i}\). During that event \(R_t\le S_i\) and \(t+1\ge z S_i\). Therefore
\[
 \sup_t P_x((t+1)/R_t\ge z)
 \ \ge\ \limsup_b P_x(\tau_i\le t)e^{-\lambda_i t/N_i}
 \ \ge\ e^{-\lambda z}.
\]
Together with (13) this proves (3a) exactly. The subcritical exponential moments in (1) follow also from (13); the endpoint fails by (18). All three sharp forms hold on the same irreducible chain with exactly prescribed escape at every state. Neither the case \(\epsilon=0\) nor the trivial \(\epsilon=1\) is asserted; and a sharp numerical lower constant within the narrower undirected or reversible class is still not established here.

## 7. References and exact prior boundary

[R] *Uniform transience: sharp almost-sure range lower envelope, reciprocal exponential tails and a vertex-expanding counterexample to pathwise linearity*, December 28, 2026, immutable https://github.com/blakestone-x/math/blob/4f50fda60a0826336116cf3ca24656889032e68f/Probability/Benjamini-Salez-Okamura-UniformEscape-Sharp-Pathwise-Range-20261228/README.md. Its Eqs. (1)–(4) explicitly prove the universal bound, reciprocal exponential tail and subcritical exponential moments, lower constant \(\lambda\) and upper example six, with no assertion of optimal numerical constant. The actual full source was reread. These are the exact parent facts, not rediscoveries.

[BS] Itai Benjamini and Justin Salez, *How fast does the range of simple random walk grow?*, arXiv:2602.11051 (2026). [R] credits their v3 Lemmas 2.1–2.2 and Theorem 1.1, and notes v4 was withdrawn because the expected-range main result was known. No new expected-range claim.

Kazuki Okamura, *Asymptotic estimates for multiple point ranges of transient random walks on graphs*, arXiv:2606.00648v1, https://arxiv.org/abs/2606.00648. Stronger return-time conditions and a.s. linear range are different hypotheses; the parent credits them. No claim here contradicts those laws or supplies a critical result under those stronger hypotheses.

Exact prior screening 16:23 UTC: fresh AIRR catalogue 5,406 titles/abstracts and complete cached WRS 14,045 titles (fresh request HTTP 403), separate statement-only queries uniform escape/transience/random walk/range/reciprocal/loglog/exponential moment and lower envelope/geometric cycles/countable chain/pathwise/sharp constant/escape probability/integrability; no exact result among the top candidates. Direct current searches on exact constant and critical reciprocal exponential integrability likewise found no matching statements. Own canonical tree identified [R] as the exact stronger order antecedent, read above, so no claim of its scope. The stronger exact pure exponential tail and irreducible all-state escape construction were also screened by direct current searches at 16:28 UTC; no matching exact statement surfaced. This is a scoped search result, not an exhaustive priority guarantee. Independent cold proof audits: root, combinatorics, and discovery each reconstructed the complete integrated 27,032-byte mathematical draft, including the pure tail, calibration, moment and envelope blocks, and fixed-state tail lower bound (16:34 UTC). All three returned HARD with no gap. Scope remains general nonreversible countable-state chains, not reversible graphs.
