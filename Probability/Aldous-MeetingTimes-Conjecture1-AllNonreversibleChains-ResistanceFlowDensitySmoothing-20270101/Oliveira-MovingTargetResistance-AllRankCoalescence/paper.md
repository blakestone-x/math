# Moving-target and all-rank coalescence bounds for arbitrary nonreversible finite chains

Blake Stone — January 1, 2027

## Abstract

We extend Oliveira's 2012 coalescence-time theorem and moving-target lemma from reversible to arbitrary finite irreducible continuous-time Markov chains, with the symmetric resistance diameter \(R\) replacing the reversible hitting-time scale. For any finite initial number of independent coalescing walkers, let \(C_k\) be the first time at which at most \(k\) clusters remain. We prove the uniform bound \(E C_k\le b+320R/k\), where \(b\le2R\) is the time at which each transition distribution dominates half of the stationary law. In particular full coalescence, and the consensus time of the corresponding voter model, are \(O(R)=O(NH)\), with \(N\) the number of states and \(H\) the largest single-chain mean hitting time. The proof uses the resistance comparison and uniform density smoothing of our preceding solution to Aldous's 1991 meeting-time conjecture, a nonreversible moving-target killed-semigroup bound, and Oliveira's allowed-kill multiscale coupling. A strengthened unconditional avoidance inequality permits direct survival counting and integration, without conditioning on a simultaneous good event in all the blocks or restarting the schedule. No reversal symmetry, rate floor or stationary-mass floor is required.

## 1. Definitions, statements and prior work

Let \(Q\) be an irreducible finite continuous-time generator on \(V\), with stationary probability \(\pi\), \(N=|V|\ge2\), adjoint \(Q^*\) in \(L^2(\pi)\), and symmetric conductances \(c_{ij}=(\pi_iq_{ij}+\pi_jq_{ji})/2\). As in [S], set
\[
 \mathcal E(f)=\sum_{\{i,j\}:c_{ij}>0}c_{ij}(f_i-f_j)^2
       =-\langle f,Qf\rangle_\pi=-\langle f,Q^*f\rangle_\pi,
 \qquad
 R=\max_{i,j}\sup_{\mathcal E(f)>0}\frac{(f_i-f_j)^2}{\mathcal E(f)}.
 \tag{1}
\]
The conductance sum is over unordered edges once; \(\pi\) is a probability, not an unnormalized vertex measure. This is the resistance diameter of the additive reversible symmetrization. The preceding paper [S] proves
\[
 R\le2(N-1)H,\qquad
 \left\|\frac{\nu e^{tQ}}{\pi}-1\right\|_{L^2(\pi)}^2
                   \le \frac R{2t}\quad(t>0)
 \tag{2}
\]
for every initial probability \(\nu\), with \(H=\max_{i,j}E_i T_j\) in the original chain. The density quotient is coordinatewise. The second estimate uses only the resistance bound and applies to \(Q^*\) with exactly the same \(R\). The first follows from the expected directed commute occupation and cycle-removal flow argument in [S, Lemma 2]. Both inputs are used with their exact normalizations.

Write \(p_t(i,j)=(e^{tQ})(i,j)\). Define the minorization time
\[
 b=\inf\{t\ge0: p_t(i,j)\ge\tfrac12\pi_j\ \hbox{for every }i,j\in V\}.
 \tag{3}
\]
We will prove \(0<b\le2R\); the condition is attained and holds at every subsequent time. This is not assumed equivalent to the total-variation mixing time for nonreversible chains.

A system of coalescing walks starts with \(m\ge1\) particles at any fixed list of states \(x_1,\ldots,x_m\in V\), with possibly repeated states. Particles move independently according to \(Q\) while distinct, and when they meet they merge, proceeding subsequently as one particle with generator \(Q\). Let \(K_t\) be the number of remaining particles and \(C_k=\inf\{t\ge0:K_t\le k\}\) for integer \(k\ge1\). Starting from repeated states is equivalent to merging at time zero.

**Theorem 1.** For every initial list and every integer \(k\ge1\),
\[
 \boxed{\displaystyle E C_k\le b+320\,R/k.}
 \tag{4}
\]
More precisely, for \(w\ge16\),
\[
 \boxed{\displaystyle P(C_k>b+16wR/k)\le 3e^{-w/8}.}
 \tag{5}
\]
The right side can trivially be replaced by its minimum with one. Thus \(E C_1\le322R\le644(N-1)H\). These constants are not asserted optimal. The bounds have no dependence on the number \(m\) of initial walks. If instead the independent raw walkers start with possibly different initial probability laws each dominating \(\pi/2\), equations (4),(5) hold with \(b=0\); in particular this is true for independent stationary initial positions.

Theorem 1 is an extension of R. I. Oliveira [O, Theorems 1.1 and 1.2 in the actual September 9, 2010 preprint], who proved the stronger scale \(H/k+t_{\rm mix}\) for **reversible** generators, including partial-coalescence times and arbitrary initial lists. His moving-target Lemma 1.1 and allowed-kill Proposition 3.2 are immediate methodological antecedents and fully credited. For general nonreversible generators the \(N\) factor on the worst hitting-time scale cannot be discarded even for just two initial walkers (Aldous [A, Example 2] and [S, §6]), so the general bound is on the right worst-case order for \(k=1\). We do not claim a first reversible coalescence theorem or sharp all-\(k\) constants.

**Theorem 2 (nonreversible moving-target bound).** Let \(h:[0,T]\to V\) be an arbitrary deterministic càdlàg path and let \(X\) evolve according to \(Q\). Then
\[
 P_\pi(X_t\ne h(t)\ \forall t\in[0,T])\le e^{-T/R}.
 \tag{6}
\]
More generally, if the initial law \(\nu\) satisfies \(\nu\ge\pi/2\) coordinatewise, then
\[
 P_\nu(X_t\ne h(t)\ \forall t\in[0,T])\le e^{-T/(8R)}.
 \tag{7}
\]
These inequalities need neither reversibility nor an assumption on the target's speed. By conditioning they also apply to any independent random target path with càdlàg sample paths; no such claim is made for targets adapted to the same moving walk.

## 2. Minorization and moving-target killing

### 2.1. Pointwise minorization from the density estimate

Write \(d_t^x(z)=p_t(x,z)/\pi_z\). Let \(\widehat d_t^y(z)\) be the corresponding \(Q^*\)-density started from \(y\). By the adjoint relation, \(\widehat d_t^y(z)=p_t(z,y)/\pi_y\). Thus the semigroup composition and stationarity give
\[
 \frac{p_{2t}(x,y)}{\pi_y}
   =\sum_z\pi_z d_t^x(z)\widehat d_t^y(z)
   =1+\langle d_t^x-1,\widehat d_t^y-1\rangle_\pi.
\]
Both centered norms are bounded by \(\sqrt{R/(2t)}\) by (2). Therefore
\[
 \left|\frac{p_{2t}(x,y)}{\pi_y}-1\right|
         \le R/(2t).
 \tag{8}
\]
At \(t=R\) the desired lower bound is \(1/2\), proving \(b\le2R\). Also \(b>0\) since \(p_0(x,y)=0\) for \(x\ne y\) and \(\pi_y>0\). The defining condition as a function of time is closed by continuity on a finite state space, and monotone in time: applying a further stochastic transition to all distributions preserving \(\pi\) preserves a common lower bound of \(\pi/2\). Thus the infimum is attained, and all later marginals from any given starting state satisfy the condition. This is the point where we apply the smoothing theorem to **both** time orientations without assuming they coincide.

### 2.2. Avoidance for a fixed target state

For \(v\in V\), let \(\mathcal K_t^{(v)}\) be the \(Q\)-semigroup killed on reaching \(v\). Extend its functions by zero at \(v\). For a real function \(f\) with \(f(v)=0\), the resistance inequality (1) gives
\[
 |f_i|^2\le R\mathcal E(f)\ \ (i\in V),\qquad
       \|f\|_{L^2(\pi)}^2\le R\mathcal E(f).
\]
The killed generator is the principal submatrix with its original diagonal. Its negative quadratic form on the zero-extended functions equals \(\mathcal E(f)\). Thus, differentiating the squared norm along the killed flow gives \(d\|\mathcal K_t^{(v)}f\|_2^2/dt\le -(2/R)\|\mathcal K_t^{(v)}f\|_2^2\). In particular
\[
          \|\mathcal K_t^{(v)}\|_{2\to2}\le e^{-t/R},
 \tag{9}
\]
with norm taken on zero-extended functions. The statement remains true as a map from the full \(L^2(\pi)\) space by first projecting away the value at \(v\), an operation of norm one. Everything here is for the actual nonreversible killed semigroup.

### 2.3. Moving target, composition, and arbitrary initial laws

A càdlàg path into a finite discrete state space has only finitely many changes on every compact interval: any infinite set of change times would have an accumulation point, contradicting the eventual constancy implied by its left or right limit. Hence a deterministic such \(h\) is piecewise constant on \([0,T]\), with finitely many switching times. On each constant segment use the killed semigroup (9) for its state. At each switch there is a projection excluding the new target state, of operator norm at most one. The Markov property composes these maps to give the time-inhomogeneous survival operator with \(L^2\) norm bounded by the product of \(e^{-\Delta/R}\) over the segment lengths, i.e. \(e^{-T/R}\). Precisely, on a half-open segment one may pass to its terminal limit in the killed semigroup; a jump of the finite-rate chain at a specified deterministic switching time has probability zero. At a switch impose the avoidance of the new state. A left endpoint or final isolated value is handled by its projection. These endpoint projections do not weaken the norm bound.

Pairing the survival operator applied to the constant-one function with an initial density \(d=\nu/\pi\) and using Cauchy–Schwarz yields
\[
 P_\nu(X_t\ne h(t)\ \forall t\in[0,T])
       \le \|d\|_{L^2(\pi)} e^{-T/R}.
 \tag{10}
\]
For \(\nu=\pi\), this is (6). The same upper bound holds for avoidance on a half-open time interval of length \(T\), by monotone limit over its shorter closed intervals. This observation is useful at scheduling endpoints below.

Suppose \(\nu\ge\pi/2\). It is a mixture \(\nu=\frac12\pi+\frac12\nu'\) for a probability \(\nu'\). Thus (6) and the trivial probability bound give
\[
       P_\nu(\hbox{avoidance over length }T)\le \tfrac12(1+e^{-T/R}).
 \tag{11}
\]
For \(u=T/R\le2\), concavity of \(1-e^{-u}\) on \([0,2]\) gives \(1-e^{-u}\ge u/4\) (indeed \((1-e^{-2})/2>1/4\)). Hence (11) is bounded by \(1-u/8\le e^{-u/8}\).

For \(u\ge2\) we use a different upper bound which does **not** need minorization of \(\nu\). Ignore possible earlier meetings on \([0,R/2]\). At time \(R/2\) the unconditional marginal density has \(L^2\) norm at most \(\sqrt2\) by (2), since its centered variance is at most one. Apply (10) to the remainder of the deterministic target path, whose length is \(T-R/2\); the Markov property at the deterministic burn time gives avoidance probability over the whole original interval at most
\[
 \sqrt2\,e^{-(u-1/2)}
        =e^{(\log2)/2+1/2-u}\le e^{-u/2}\qquad(u\ge2).
 \tag{12}
\]
The last inequality uses \((\log2)/2+1/2<1\le u/2\). Combining the short- and long-interval bounds proves (7). In particular the minorization fraction does not create a nonvanishing error floor for long intervals. This is the quantitative improvement used in our multiscale schedule. Theorem 2 follows. \(\square\)

## 3. A rigorous allowed-kill domination

We recall the useful allowed-kill mechanism of [O, §3.4 and Proposition 3.2] and give its coupling explicitly in the nonreversible setting. Start independent raw trajectories \(X^a\), \(1\le a\le m\), each with generator \(Q\) and its own specified initial position (or independent initial law). All raw trajectories continue even after their labels have been declared dead. At any time the deterministic schedule specifies which ordered pairs of labels are allowed to kill. We only use schedules with lower labels killing higher ones. If two live labels \(a<b\) coincide and \((a,b)\) is an allowed pair, label \(b\) is immediately killed. Multiple possible killers can be handled by a deterministic choice of one live permitted killer; when a simultaneous chain of permitted killings exists, resolve them in increasing-label order. A killed label never returns, and collisions where no killing is permitted have no effect. On our schedules the killers are never themselves permitted victims in the same interval, so there is no ambiguity at all.

Let \(L_t\) be the set of remaining live labels and \(S_t^A=\{X^a_t:a\in L_t\}\) their occupied set. Denote by \(S_t\) the occupied set in the true coalescing system; we claim a coupling with
\[
                         S_t\subseteq S_t^A \quad\text{for every }t\ge0.
 \tag{13}
\]
This is a statement about occupied sets; distinct live labels in the auxiliary system may share a site. It implies \(K_t=|S_t|\le |L_t|\).

Here is a direct construction for the piecewise constant finite schedules that we use. Each true particle is assigned one live auxiliary label at its position, called its representative. The representative labels are distinct. At the initial time, choose one representative per distinct starting site and merge all true particles already there. Move each true particle by the jumps of its representative raw trajectory. If its jump arrives at another true occupied site, merge them and choose one of their two live representatives by a deterministic rule. If a currently representative label is removed by an allowed killing, its killer is live at the same site, so switch the true particle's representative to that label. If a genuine particle was already represented there, there is just one merged true particle. When several decisions share an instant, first keep the representatives at their newly updated locations, merge coincident true particles, and at each removed representative use a still-live label at that site. An allowed killing always leaves at least one live label at its site. This gives (13) recursively. No true particle moves because of a representative switch alone: the old and new representatives have the same position.

To verify the law of the true process in this construction, take the natural filtration of the independent raw trajectories including the deterministic schedule and the choices just specified. All representative choices are measurable with respect to that filtration at their switching times; no future part of a raw path is used. On every bounded time interval the finite family of finite-rate independent chains has finitely many jumps almost surely; simultaneous raw jumps have probability zero, and there are finitely many deterministic schedule changes. The representatives of different true particles are always distinct raw labels. Conditional on the present history, the jump intensity of a representative located at \(u\) to state \(v\ne u\) is \(q_{uv}\), regardless of the chosen label. A nonrepresentative jump or a deterministic schedule switch cannot move a true particle; it can only change its representative, with no change of true location. Thus the true occupied-set process has exactly the usual coalescence generator: each occupied \(u\) sends its particle to \(v\) at rate \(q_{uv}\), removing \(u\) and merging if \(v\) is already occupied. More formally the intensity identities imply the martingale problem for that finite-state generator on nonempty subsets, which uniquely determines its law. They can also be read directly from the elementary first-jump construction and strong Markov property of the independent vector of raw trajectories. The generator argument uses no reversed paths or reversibility. In particular the coupling is valid for our general \(Q\). This proves (13).

## 4. A descending multiscale schedule and direct survival counting

Fix \(k\ge1\). If \(m\le k\) there is nothing to prove, so assume \(m>k\). Partition the labels into consecutive blocks \(A_0,A_1,\ldots,A_M\), with
\[
 |A_i|=2^i\quad(i<M),\qquad 1\le|A_M|\le2^M,
\]
so that lower-index blocks consist of lower labels. Such a partition is obtained by successive powers of two until all \(m\) labels are exhausted. We first run the auxiliary process with no permitted killings for the deterministic time \(b\) from (3). Then every raw marginal at every later time dominates \(\pi/2\) by §2.1. If the initial raw laws are independent and already dominate \(\pi/2\), we can take this initial time to be zero because the domination persists under the semigroup. Independence of all raw label paths is retained throughout; the live/dead indicators alone are dependent.

Choose a block cutoff \(j\) as follows. For \(k=1\), take \(j=0\). For \(k\ge2\), take the largest nonnegative integer \(j\) such that
\[
                    2^{j+1}-1\le k/2.
 \tag{14}
\]
This exists since \(k\ge2\). If \(j\ge M\), the initial number of labels would be at most \(2^{j+1}-1\le k/2\) (and the analogous conclusion is immediate if \(k=1\)), contrary to \(m>k\). Hence \(j<M\). For \(k\ge2\), maximality in (14) gives
\[
             2^j>k/8,\qquad 2^j\le k/2.
 \tag{15}
\]
The upper bound also follows from \(2^j\le k/4+1/2\le k/2\). For \(k=1\), we have \(2^j=1\).

For a real parameter \(w\ge16\) run successive phases in the descending order \(r=M-1,M-2,\ldots,j\). During phase \(r\), of deterministic length
\[
                     \ell_r=\frac{wR}{2^r},
 \tag{16}
\]
the only allowed killings are by labels in \(A_r\) against labels in \(A_i\) with \(i>r\). After the last phase the schedule may be taken to permit no further killings; only its history up to that time matters. Each phase can be treated as half-open in time with its prescribed starting endpoint; any killing at a subsequent switch only helps. Every label in \(A_r\) is alive throughout its entire killing phase. Indeed, all earlier phases used blocks with strictly larger indices as killers, and could kill only further higher-index blocks, never \(A_r\). During its own phase \(A_r\) is not a permitted victim. No condition on the paths of these killers is needed to make them remain alive.

Fix a high label \(a\in A_i\) with \(i>j\). If \(a\) is still alive at the end of the schedule, then its raw trajectory avoided **every** raw trajectory of every killer in each block \(A_r\), \(j\le r<i\), during that block's phase. This follows because if \(a\) is alive at the end, it was alive throughout these earlier phases, and each such killer was certainly live whenever it could kill \(a\). A collision with any one is sufficient to prevent that survival.

Condition on the entire raw path of the target \(X^a\) over the schedule. It is now a deterministic càdlàg path on each phase interval. All other raw trajectories remain independent with their unconditional marginal laws. At the start of its phase every killer has a marginal law dominating \(\pi/2\). Theorem 2, on the half-open interval if necessary, bounds the probability that any specified killer avoids the target during that full phase by \(e^{-\ell_r/(8R)}\). Conditional on the target path these tests are independent across **different labels**: each label belongs to just one killer block and is tested in just its one phase. We have made no assertion of independence between tests against different targets. Each relevant killer block is full, of size \(2^r\), since \(r<i\le M\) and \(r<M\). Consequently
\[
 \begin{aligned}
 P(a\text{ survives all phases}\mid X^a)
 &\le\prod_{r=j}^{i-1}
                \exp[-|A_r|\ell_r/(8R)]\\
 &=\exp[-(i-j)w/8].
 \end{aligned}
 \tag{17}
\]
The bound is uniform in the conditioned path, hence also unconditional. This step is precisely the reason for using fresh killer blocks in descending order.

Let \(Z\) count the surviving live labels originally in blocks \(A_i\) with \(i>j\). Linearity of expectation and (17) give
\[
 E Z\le\sum_{i=j+1}^M2^i e^{-(i-j)w/8}
      \le2^j\sum_{l\ge1}(2e^{-w/8})^l
      \le 3\cdot2^j e^{-w/8}.
 \tag{18}
\]
The last bound uses \(w\ge16\), since \(2/(1-2e^{-2})<3\). The number of lower labels is at most \(H_j=2^{j+1}-1\). The total elapsed time \(t_*\) through the last phase satisfies
\[
 t_*\le b+\sum_{r=j}^\infty \ell_r=b+2wR/2^j
                    \le b+16wR/k,
 \tag{19}
\]
using (15) when \(k\ge2\) and the trivial \(2^j=1\) when \(k=1\).

For \(k=1\), the lower block has just one label, so more than one remaining live label requires \(Z\ge1\). Markov's inequality and (18) give probability at most \(3e^{-w/8}\). For \(k\ge2\), there are at most \(H_j\le k/2\) lower labels. Thus the probability that more than \(k\) total labels remain is at most \(P(Z>k-H_j)\le 2EZ/k\le3e^{-w/8}\), the last step using \(2^j\le k/2\). By the domination (13), the true coalescing number is no larger than the auxiliary live-label count at \(t_*\). It also never increases in time. Together with (19) these estimates give (5) for every \(w\ge16\). The schedule is permitted to depend on \(w\); the resulting probability bound is on the same original coalescence law for each \(w\), so there is no need for all the schedules to be coupled simultaneously.

Finally integrate the tail. The survival probability is at most one up to \(b+256R/k\). Thereafter use (5), change variable \(t=b+16wR/k\), and obtain
\[
 E C_k\le b+\frac{256R}{k}
                  +\frac{16R}{k}\int_{16}^\infty3e^{-w/8}\,dw
          = b+(256+384e^{-2})R/k
          < b+320R/k.
\]
This proves (4) and completes Theorem 1. The same derivation if \(b=0\) applies to the independent initial probability laws dominating \(\pi/2\). \(\square\)

## 5. Voter consensus, scaling and exact scope

For completeness consider the finite voter model in which at rate \(q_{ij}\) state \(i\) adopts the opinion at state \(j\), with independent Poisson clocks for each ordered pair \(i\ne j\). The usual graphical duality follows directly by tracing opinions backwards along those copying arrows: an ancestral lineage at \(i\) jumps to \(j\) along an arrow of rate \(q_{ij}\); lineages at distinct sites use disjoint outgoing clocks, and once they merge they share the same earlier ancestry. Since the clocks are independent stationary Poisson processes, reversal of the time interval preserves these prescribed intensities, and the ancestral set from all sites at any fixed time \(t\) has the law of our coalescing \(Q\)-walkers run for duration \(t\) from one per site. This is not a reversal of the stationary Markov walk \(Q\) into \(Q^*\), but reversal of the chronological order of the arrow process with the lineage following the displayed copying direction. If only one lineage remains, all opinions at time \(t\) agree. As consensus is absorbing, its time \(\mathcal T\) therefore satisfies \(P(\mathcal T>t)\le P(C_1>t)\). Equation (4) bounds \(E\mathcal T\) by \(322R\), uniformly in the initial opinions and without assuming that the copying rate matrix is reversible. This is the counterpart, with a general nonreversible scale, of Oliveira's reversible-graph Corollary 1.1.

When \(N\) states form a unidirectional rate-one cycle, the largest mean hitting time is \(N-1\) and the worst expected time for two walkers to meet is \(\frac12\lfloor N^2/4\rfloor\) by [A, Example 2] and the exact difference-chain calculation in [S]. Since full coalescence from those two initial states is identical to their meeting, the \(O(NH)\) worst order cannot be replaced by \(o(N)H\) uniformly in the nonreversible setting. We do not assert sharp dependence on \(k\) for every generator, nor that \(b\) is comparable to ordinary total-variation mixing for every nonreversible generator. The theorem gives explicit resistance and minorization controls, with \(b\le2R\), sufficient for the full conclusion.

## References and prior scope

[S] Blake Stone, *Aldous's 1991 conjecture on meeting times for arbitrary finite Markov chains*, January 1, 2027. Preceding manuscript, Lemma 2 and §3, deriving \(R\le2(N-1)H\) and uniform density smoothing respectively. Immutable repository proof: https://github.com/blakestone-x/math/blob/792e2a5d3f810dc62a30c38a6d4df3e05b9a7fba/Probability/Aldous-MeetingTimes-Conjecture1-AllNonreversibleChains-ResistanceFlowDensitySmoothing-20270101/paper.md .

[A] David J. Aldous, *Meeting times for independent Markov chains*, Stochastic Processes and their Applications **38** (1991), 185–193, DOI [10.1016/0304-4149(91)90090-Y](https://doi.org/10.1016/0304-4149(91)90090-Y), [author-hosted original](https://www.stat.berkeley.edu/~aldous/Papers/me38.pdf). Example 2 and Conjecture 1 p. 187 concern nonreversible meeting time. Conjecture 3(a) concerns reversible coalescence, later proved by Oliveira.

[O] Roberto Imbuzeiro Oliveira, *On the coalescence time of reversible random walks*, [arXiv:1009.0664v2](https://arxiv.org/abs/1009.0664), September 2010 preprint, published in Transactions of the American Mathematical Society (2012). We verified the actual [September 9 preprint PDF](https://www.stat.berkeley.edu/~aldous/260-FMIE/Papers/oliveira_10.pdf): Theorems 1.1 and 1.2 provide the reversible coalescence and partial-coalescence bounds, Corollary 1.1 the graph voter consensus bound, Lemma 1.1 the reversible stationary moving-target bound, Proposition 3.2 the allowed-killing domination (proof sketched), and §§4.2–4.6 the descending-block schedule. The permitted-kill architecture is Oliveira's prior contribution. Here we prove the replacement moving-target inequality for **all** finite irreducible generators on the resistance scale; (17) avoids the extra conditioning on many good stationary killers, and direct integration yields the explicit uniform all-\(k\) tail/mean. No first allowed-kill method or first reversible theorem is claimed.

[OP] R. I. Oliveira and Y. Peres, *Random walks on graphs: new bounds on hitting, meeting, coalescing and returning*, ANALCO 2019, [arXiv:1807.06858](https://arxiv.org/abs/1807.06858), DOI 10.1137/1.9781611975505.13. Provides similar results for lazy reversible discrete-time chains.

Related nonreversible work includes mixing-time bounds for moving large sets, mean-field coalescence under specified mixing hypotheses, and random DFA meeting asymptotics; these have different hypotheses or conclusions from (4)–(7). Grimmett–Holmes, *Coalescence in Markov Chains*, J. Theor. Prob. 39 (2026), DOI 10.1007/s10959-026-01500-w, concerns possible numbers of coalescence classes under arbitrary couplings (not independent movement until merger), not these time bounds. The exact Aldous/Oliveira proof sources, current targeted searches for arbitrary nonreversible coalescence, moving-target resistance, and all-rank coalescence, broad own-repository author and theorem terms, and raw WRS/AIRR searches revealed the cited reversible and mean-field antecedents but no matching general-generator resistance theorem. This is a scoped assessment; priority is not asserted independently of those searches.
