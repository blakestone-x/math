# Exact optimal open-loop sequential testing: time-varying schedules, a finite phase linear program, and the limits of fixed action mixtures

AI-assisted research manuscript. No external peer review or established priority claim. This paper concerns statistical testing and abstract sensing actions, not a physical detection system.

## 1. Prior problem and precise correction scope

Nguyen, Wainwright and Jordan, *On optimal quantization rules for some problems in sequential decentralized detection*, IEEE Transactions on Information Theory 54(7) (2008), 3285–3295, DOI 10.1109/TIT.2008.924647, arXiv:math/0608556, §4–5, showed that a fixed stationary quantizer need not be optimal and that alternating and finite-period quantization can improve the first-order Bayes coefficient. Their Lemma 2 and Theorem 3 are important prior mechanisms. A separate companion addresses their nonbinary randomized-quantization and infinite-stationary-class questions. Here we characterize the *optimal arbitrary deterministic nonadaptive time schedule*, not just stationary or periodic rules.

A second primary source is M. Naghshvar and T. Javidi, *Sequentiality and Adaptivity Gains in Active Hypothesis Testing*, arXiv:1211.2291 (2012), IEEE Journal of Selected Topics in Signal Processing (2013), DOI 10.1109/JSTSP.2013.2261279. Their arXiv PDF §II-B, p.2, lines 195–214 explicitly allows randomized sensing distributions to vary with time and defines nonadaptive by independence from past observation outcomes. Theorem 2, Eq.(6)–(7), p.4, gives a fixed-mixture formula for the optimal sequential nonadaptive risk. Appendix B, Eq.(29) onward, p.9, interprets a nonadaptive policy as choosing actions according to a single fixed λ∈Λ(A); this is not the unrestricted time-dependent class literally described in §II-B. We show by an explicit binary finite-action example that the claimed lower bound cannot apply to that larger class. The fixed-mixture coefficient itself is correct in its natural restricted setting and is credited to that work. Our precise contribution is the exact larger-class coefficient, extending rather than disputing the fixed-mixture result. The correction attribution here is to the directly inspected arXiv formulation; we do not claim an accepted erratum or a verified verbatim correspondence of every journal line.

Chernoff's classic adaptive experiment-selection theory and subsequent controlled-sensing work are prior. For example Nitinawarat, Atia and Veeravalli, *Controlled Sensing for Multihypothesis Testing*, arXiv:1205.0858, concerns fixed-sample open-loop/causal control and adaptive sequential testing. None of the adjacent sources inspected gives the phase optimization below for arbitrary c-dependent nonadaptive schedules. Direct WRS queries for NWJ open-loop and nonadaptive time-varying quantization were zero on December 25, 2026; the subsequent source-specific direct WRS search also returned no matching pages (audit record). Priority remains provisional.

## 2. Model and main theorem: arbitrary nonadaptive schedules

Fix a finite number M≥2 of hypotheses i=1,...,M with strictly positive priors π_i summing to one. A finite set A of observation actions is available. Under hypothesis i, taking action a yields an observation with law \(P_i^a\); conditional on the hypothesis and deterministic action sequence the observations are independent. For each a require mutual equivalence of the M laws and finite pairwise relative entropies
\[
  d_{ij}(a)=D(P_i^a\|P_j^a)<\infty,\qquad i\ne j .
\]
For each pair i≠j assume some action distinguishes them, so at least one \(d_{ij}(a)>0\); equivalence and finiteness imply the same for the reverse direction. Observation spaces may differ by action, with the action identity available to the decision-maker. A deterministic schedule \(a_1,a_2,\ldots\) is chosen before observing data, possibly depending on the sample cost c. The stopping time N and terminal decision \(\widehat i\) may depend on observed samples and independent decision randomness. The Bayes risk is
\[
  J(c)=c\sum_i\pi_i E_i N+\sum_i\pi_i P_i(\widehat i\ne i)
\]
for sequential tests with finite expected N under every hypothesis. Let \(J_{\rm ol}^*(c)\) be the infimum over all such deterministic open-loop schedules and tests. A random schedule chosen independently of the hypothesis and observations cannot lower this infimum: revealing its entire independent seed at time zero only increases information, and conditional on that seed its risk is bounded below by the deterministic-schedule infimum. This covers random precommitted schedules even if their actions have arbitrary dependence across time. No action choice may use the data or the stopping history other than through the fact that sampling has ended.

For each permutation \(\sigma=(i_1,\ldots,i_M)\) of the hypotheses, define a linear program with variables \(x_{r,a}\ge0\), r=1,...,M and a∈A:
\[
\begin{split}
 \text{minimize }&\sum_{r=1}^M
       \left(\sum_{s=r}^M\pi_{i_s}\right)\sum_{a\in A}x_{r,a},\\
 \text{subject to }&
   \sum_{q=1}^r\sum_{a\in A}x_{q,a}d_{i_r j}(a)\ge1
          \qquad (r=1,\ldots,M,\ j\ne i_r).
\end{split}\tag{1}
\]
Let \(V_{\rm ol}\) be the smallest value of these M! programs. Feasible finite solutions exist, for example by using every action long enough in phase 1. All coefficients in the objective are positive, so each optimum is attained (restrict to the compact objective sublevel of any feasible solution). Also \(V_{\rm ol}>0\) since all KL rates are finite and at least one first-hypothesis constraint demands positive duration.

**Theorem 1.**
\[
 \lim_{c\downarrow0}\frac{J_{\rm ol}^*(c)}{c\log(1/c)}=V_{\rm ol}. \tag{2}
\]
An asymptotically optimal schedule can be approached arbitrarily closely by at most M deterministic phases of action counts proportional to \(\log(1/c)\), followed by a fixed finite periodic fallback, with the actions in each phase chosen in advance. The final decision and stopping rule are the only data-dependent operations. The phase durations may depend on cost c; this dependence is essential to the distinction from scheduled repetition of a fixed block.

The theorem continues to hold for an arbitrary action family with finite uniform bounds on the absolute pairwise mean logarithms and uniformly integrable signed pairwise log likelihood increments under every hypothesis, in the following finite-dimensional form. Replace each phase's finite action count vector by duration \(t_r\ge0\) and a rate vector \(v_r\) in the closed convex hull C of all attainable \(M(M-1)\)-dimensional KL rate vectors. Replace Σ_a x_{r,a} by t_r and Σ_a x_{r,a}d_{ij}(a) by \(t_r(v_r)_{ij}\) in (1). The value is understood as the infimum (in fact attained for compact C). Upper constructions can use finite approximating action mixtures. Finite actions under the stated finite KL hypotheses meet these assumptions automatically.

## 3. A uniform deterministic-hitting lower bound

Put \(L=\log(1/c)\). Under true i, for each j≠i define the signed log likelihood process \(S_{ij}(n)\), the sum of the first n log likelihood increments for i relative to j using their actual deterministic actions. Its mean is
\[
  A_{ij}(n)=\sum_{l=1}^n d_{ij}(a_l).
\]
These means are nondecreasing in n.

For every fixed H<∞ and δ>0, uniformly over deterministic schedules (including cost-dependent schedules),
\[
 P_i\!\left(\max_{1\le n\le\lfloor HL\rfloor}
           |S_{ij}(n)-A_{ij}(n)|>\delta L\right)\to0. \tag{3}
\]
Here is a direct proof needing only uniform integrability of the log increments. For one pair, write its increments as \(Z_l\). Truncate them to \(Z_l^{(B)}=Z_l1_{\{|Z_l|\le B\}}\) and center. The truncated centered increments are independent with variance at most \(4B^2\). Kolmogorov's maximal inequality gives a bound \(O_H(B^2/(\delta^2 L))\) for their centered partial sums to exceed δL/2 in absolute value. The maximum residual centered partial sum is at most \(\sum_{l\le HL}(|Z_l-Z_l^{(B)}|+E_i|Z_l-Z_l^{(B)}|)\); its expectation is bounded by \(2HL\,u(B)\) where \(u(B)=\sup_a E_i[|Z(a)|1_{\{|Z(a)|>B\}}]\to0\). Markov's inequality gives bound \(4H u(B)/\delta\). First take L→∞ for fixed B, then B→∞. This proves (3), and a finite union handles all hypothesis pairs. For finite actions, uniform integrability holds because all the finitely many logs are integrable: positive log part finite by finite KL, and the negative part bounded in expectation by the corresponding likelihood-ratio integral.

An elementary fixed finite informative action cycle, and a finite coarse quantization at the fusion center as used in the upper proof below, yield some finite upper bound \(J_{\rm ol}^*(c)\le C_1 cL\) for all sufficiently small c. For a lower bound it therefore suffices to consider tests with risk at most \(C_2cL\), for a fixed C_2>C_1. In particular for each hypothesis \(P_i(\widehat i\ne i)\le C_2cL/\pi_i\).

By equivalence and the stopped likelihood ratio identity, for any pair i≠j,
\[
 P_i(\widehat i=i,\ S_{ij}(N)<(1-\delta)L)
 \le e^{(1-\delta)L}P_j(\widehat i=i)
 \le (C_2/\pi_j)L e^{-\delta L}. \tag{4}
\]
The stopped identity here requires no optional-stopping theorem for an unbounded likelihood process: sum the change-of-measure identity over the events N=n, where the RN derivative of the first n observations is exactly exp(S_ij(n)); decision randomization independent of the hypotheses can be included in the observation space. Finite expectation ensures N<∞ almost surely under each hypothesis.

Fix δ∈(0,1/2) and \(a=1-2\delta\). Define the deterministic cumulative-rate hitting times
\[
 T_i=\inf\{n\ge0:\ A_{ij}(n)\ge aL\text{ for all }j\ne i\}
\]
with infimum of an empty set equal to ∞. If \(N<\min(T_i,\lfloor HL\rfloor)\), then some j has \(A_{ij}(N)<aL\). Except on the event of wrong decision and the finite union of events in (4), every \(S_{ij}(N)\ge(1-\delta)L\). Thus such early stopping forces an upward centered fluctuation >δL for one pair before time HL, which by (3) has probability o(1) uniformly in schedules. Therefore
\[
 P_i(N\ge \min(T_i,\lfloor HL\rfloor))\ge1-o(1). \tag{5}
\]
Take H>C_2/min_i π_i+1. If any T_i>floor(HL) along infinitely many such tests, (5) would imply \(J(c)/(cL)\ge\pi_i H(1-o(1))>C_2\) eventually (with a finite union over i), contradiction. Hence all T_i≤floor(HL) for sufficiently small costs among these tests, and
\[
 \frac{J(c)}{cL}\ \ge\ (1-o(1))\sum_i\pi_i T_i/L. \tag{6}
\]

Sort T_i in a nondecreasing order σ, breaking ties arbitrarily. In phase r, between times \(T_{i_{r-1}}\) and \(T_{i_r}\), where \(T_{i_0}=0\), count how many times action a was used and divide by L to obtain \(x_{r,a}\). The resulting vector satisfies all the constraints of (1) with right side a rather than 1. The objective is exactly \(\sum_i\pi_i T_i/L\) by interchanging the sums. Dividing the variables by a yields feasibility for (1), hence this weighted time is at least a V_ol. The same argument uses phase duration and average rate in C for infinite action families; a zero duration has zero contribution. Equations (6) and a↑1 as δ↓0 prove the lower limit in (2). No assumption on individual convergence of the action frequencies or on the distribution of N beyond finite expected length was made.

## 4. Constructive upper bound with arbitrary finite-KL actions

Fix a feasible program (1) and δ>0. We first justify an optional observation coarse-graining: for any finite collection of mutually equivalent probability laws with finite relative entropies, a common finite measurable partition can approximate all the pairwise relative entropies arbitrarily closely from below. This follows from the classical variational representation \(D(P\|Q)=\sup_g(E_P g-\log E_Qe^g)\) over bounded simple functions: one may truncate the log RN derivative and approximate by simple functions, then use the common refinement of their level sets and the finite-space variational identity/data processing. To see the truncation convergence explicitly, if R=dP/dQ, the function clipped to [−B,B] tends to log R in L¹(P) by finite KL and integrability of its negative part, while \(E_Q e^{\mathrm{clip}(\log R)}\to E_Q R=1\) by dominated convergence with bound \(R+1\). Uniform simple approximation of each clipped function gives bounded simple witnesses. Thus, for the finite family of actions/hypotheses used in a given design, the fusion center can apply predetermined finite partitions to produce finite-valued observations with everywhere finite bounded log likelihood increments on occupied cells. Given positive program slack δ, choose the partitions so close that the loss in every cumulative phase endpoint constraint, after multiplying by 1+δ, is smaller than δ/2. Only finitely many constraints and finitely many action times per unit L are involved, so a fixed small KL approximation error suffices. For already finite-output experiments no coarse-graining is required.

Construct deterministic phases in the chosen order σ: take each action a exactly \(\lceil(1+\delta)L x_{r,a}\rceil\) times in phase r (zero count when x=0), in any fixed order within the phase. For an arbitrary compact rate-hull problem, replace each \(v_r\) by a finite convex mixture of actual action rate vectors sufficiently close to it, which is possible by the definition of the closed convex hull, and use its finite occupation counts; the phase slack absorbs this approximation too. After the last phase, repeat a fixed finite list of informative actions, including at least one distinguishing action for every pair. Its coarsenings are chosen to retain positive pairwise KL in that cycle.

Use the first time at which some candidate i has \(S_{ij}(n)\ge L\) for all j≠i as the stopping time, and declare that candidate. Under true i, any wrong declaration j has \(S_{ji}(N)\ge L\), so the stopped likelihood identity bounds its probability by \(e^{-L}=c\); total error probability under any hypothesis is at most (M−1)c.

Let n_r be the end of phase r. At n_r, all cumulative drifts for true hypothesis i_r relative to its competitors are at least \((1+\delta/2)L\) by construction. All chosen action log increments are bounded by one fixed finite M_0 (only finitely many actions/coarsenings), and total phase length is O(L). Chebyshev or a bounded-increment concentration bound gives \(P_{i_r}(\exists j:S_{i_rj}(n_r)<L)=o(1)\). If the stopping time has not occurred by n_r then such an event must happen. Hence \(P_{i_r}(N>n_r)=o(1)\).

To justify the expected-length conclusion, not just a high-probability one, after the last scheduled phase every pairwise log likelihood is in \([-M_0 n_M,M_0 n_M]\), with n_M=O(L). The fallback cycle has finite fixed length and strictly positive block mean for every ordered pair under its true hypothesis, because it includes an informative action. Its block increments are independent with a uniform finite bound. Conditional on any history up to n_M, once s≥C_3L fallback blocks have elapsed, all pairwise expected log likelihoods of the true hypothesis exceed L by a fixed positive multiple of s (choose C_3 larger than the ratio of the O(L) initial deficit to the minimum positive cycle drift). Hoeffding's inequality and a union bound give conditional probability at most C_4 exp(−C_5 s) that a true-hypothesis likelihood comparison is still below L at that block endpoint. If stopping has not occurred then a comparison is below L. Summing the tail gives a uniform conditional expected remaining length O(L). In particular finite expected length is established and, by conditioning on history at n_M and using the event N>n_r,
\[
 E_{i_r}N\le n_r+(n_M-n_r+O(L))P_{i_r}(N>n_r)
            = n_r+o(L).
\]
Thus \(J(c)/(cL)\) has upper limit at most \(1+\delta\) times the chosen program objective, since n_r/L equals \((1+\delta)\sum_{q≤r,a}x_{q,a}+o(1)\) and errors O(c) vanish after normalization. Let δ↓0 and take the best program. This completes the proof, including the finite-KL assumption without uniform bounded observation ratios.

## 5. Binary closed expression and nonadaptive schedules with arbitrary quantizers

For M=2 write an attainable rate pair as (x,y) and let C be the compact closed convex hull of all these pairs, \(a_*=\max_C x>0\), \(b_*=\max_C y>0\). If hypothesis 0 is treated as the first to finish, first-phase duration t with average (x,y) requires t≥1/x and the subsequent duration is at least \((1-ty)_+/b_*\). Conversely these two conditions suffice in the deterministic phase model. The risk coefficient is
\[
 t+\pi_1(1-ty)_+/b_*.
\]
This is strictly increasing in t (slope at least π0>0), so t=1/x. If y>x the reverse completion order using the same first average and maximal x tail has coefficient at most \(\pi_1/y+\pi_0/x<1/x\); hence the global minimum can restrict to x≥y for the order beginning with hypothesis 0, and symmetrically for the other order. The exact open-loop value is
\[
 V_{\rm ol}=\min\left\{
   \min_{\substack{(x,y)\in C\\x\ge y,\ x>0}}
       \left[\frac{\pi_1}{b_*}+
             \frac{\pi_0+\pi_1(1-y/b_*)}{x}\right],
   \min_{\substack{(x,y)\in C\\y\ge x,\ y>0}}
       \left[\frac{\pi_0}{a_*}+
             \frac{\pi_1+\pi_0(1-x/a_*)}{y}\right]
              \right\}. \tag{7}
\]
An empty domain contributes infinity. The minimization is linear-fractional with positive denominator. Its minimum occurs at an extreme point of the sliced compact set: the numerator of the inequality after subtracting the optimum times the denominator is a linear function, so the minimizing set is an exposed face; the objective tends to infinity at the excluded zero denominator, so the minimizing face avoids it. Such an extreme point either is an extreme point of C, or lies on the boundary x=y and on a supporting boundary of C (if C has nonempty interior, a point on the slice line in its interior cannot be extreme). In two dimensions it can be expressed as a convex combination of at most two extreme points on that supporting segment. Since extreme points of the closed convex hull of a bounded rate set lie in its compact closure, the first phase needs at most two actual action rate pairs, or arbitrarily close approximations thereof. The second phase uses a single action maximizing the remaining hypothesis's KL rate, or an approximation to its supremum.

Now specialize to the finite-output quantizer problem with arbitrary equivalent underlying \(P,Q\), both underlying KL divergences finite, and finite alphabet size K≥2. Each admissible action is a measurable randomized quantizer with fresh independent randomness, only the reported label observed; the chosen kernel schedule itself is known and independent of data. Attainable KL pairs are compact: weak-star compact kernel coordinates yield compact output pairs, and finite underlying dual KL makes relative entropy continuous there even when a column vanishes. For completeness, if attainable p_j,q_j→0, log-sum bounds \(p_j\log(p_j/q_j)\le\int k_j\log(dP/dQ)\,dP\), whose upper limit ≤0 by integrable positive part and p_j→0; the lower bound −q_j/e tends to zero. Reverse the hypotheses for the other entropy. Other columns use ordinary continuity. Thus the closed rate hull C is compact.

Uniform integrability needed in Section 3 holds here without a bounded underlying likelihood ratio. Let \(R=dQ/dP>0\) and Y the finite output of any kernel under P (including its independent randomizer in the probability space). The output likelihood ratio is \(r(Y)=E_P[R\mid Y]\). For \(Z=-\log r(Y)\), Jensen gives \(Z_+\le E_P[(\log(1/R))_+\mid Y]\). Conditional expectations of a single integrable nonnegative X are uniformly integrable across arbitrary conditioning sigma-fields: if \(W=E[X\mid\mathcal F]\), on W>K we have \(W\le K/2+E[X1_{\{X>K/2\}}\mid\mathcal F]\), hence \(E[W1_{\{W>K\}}]\le2E[X1_{\{X>K/2\}}]\). The negative part \(Z_-=(\log r(Y))_+\) has a uniform exponential upper tail under P because \(E_P r(Y)=1\), so \(P(Z_->t)\le e^{-t}\) and \(E[Z_-1_{\{Z_->K\}}]\le(K+1)e^{-K}\). Reversing the roles proves the analogous fact under Q. Finite underlying dual KL gives the integrable X in both directions. This proves the uniform log-increment condition of Theorem 1.

Finally deterministic quantizer schedules achieve the same leading infimum as schedules of arbitrary kernels. Each kernel can be realized as a continuum mixture of deterministic rules φ_u by an auxiliary uniform u∈[0,1] and cumulative conditional-probability intervals. Integrating induced output laws over u reproduces the randomized output pair. Ordinary joint convexity of each KL gives a rate pair dominated coordinatewise by the mean deterministic-divergence pair, lying in the closed convex hull of deterministic pairs. Averaging again gives for every point in C a coordinatewise dominating point in the closed convex hull of deterministic pairs (closures cause no difficulty by compactness and bounded rates). Every phase constraint in (1) is monotone in all the KL rates, and the durations and objective are unaffected, so replacing phase averages by such dominating deterministic convex-hull points never worsens the optimum. Conversely deterministic rules are allowed, giving equality. The constructive upper bound uses fixed finite approximating mixtures, so deterministic scheduled quantizers (at most two approximating first-phase rules plus one tail rule in the binary problem by (7)) suffice to attain the asymptotic infimum. This is not an assertion that a deterministic stationary kernel exactly minimizes a finite-c Bayes risk.

## 6. An explicit counterexample to the fixed-mixture lower bound for all open-loop policies

Take two sensing actions A,B and binary observations under each. Let A have output laws \(P_0^A=(1/2,1/2)\), \(P_1^A=(1/6,5/6)\); for B interchange the two hypotheses, i.e. \(P_0^B=P_1^A,\ P_1^B=P_0^A\). These satisfy uniform bounded ratios (at most 3 in either direction), and both actions distinguish the two hypotheses. Their divergence pairs are \((a,b)\) and \((b,a)\), respectively, where
\[
 a=\tfrac12\log(9/5),\quad
 b=\tfrac16\log(5^5/3^6),\quad
 a-b=\tfrac23\log(27/25)>0.
\]
Take equal priors. The fixed-mixture coefficient in Naghshvar–Javidi Theorem 2 is
\[
 \min_{0\le\lambda\le1}\frac12\left[
  \frac1{\lambda a+(1-\lambda)b}
  +\frac1{\lambda b+(1-\lambda)a}\right]
 =\frac2{a+b}.
\]
Indeed the two denominators sum to a+b and strict convexity of reciprocal gives their optimal equality at λ=1/2. This is also the best coefficient of fixed-period schedules, since each has a fixed average rate pair.

In contrast, the deterministic schedule uses A for approximately \(L/a\) samples, then B for every subsequent sample. To ensure a rigorous strict-risk upper bound, multiply the first-stage length by a fixed factor \(1+\delta\), and let δ↓0 after taking c small. Under hypothesis 0 its drift hits L near the switch; under hypothesis 1 it has accumulated approximately \(bL/a\) before the switch and then accumulates at rate a. Theorem 1 or its constructive proof gives coefficient at most \((3a-b)/(2a^2)\). Formula (7) gives equality: for x≥y, y=a+b−x and b_*=a, so the first-order objective is \(1/a+(a-b)/(2ax)\), minimized at x=a. Symmetry gives the same other order.

The exact difference is
\[
  \frac2{a+b}-\frac{3a-b}{2a^2}
   =\frac{(a-b)^2}{2a^2(a+b)}>0.
\]
This is a strict contradiction to the fixed-mixture lower in the *literal class permitting arbitrary time-dependent nonadaptive action probabilities* of the cited arXiv §II-B and Thm2, and does not rely on any unbounded ratios or infinite action space. Restricting the theorem to a fixed action distribution (or stationary iid nonadaptive action selection with action labels known) removes the conflict. We do not claim a general fault in adaptive Chernoff theory or the fixed-sample controlled-sensing results. The correction and exact replacement coefficient (1) address precisely the larger nonadaptive sequential class.

For comparison, the standard adaptive-information benchmark for this binary example is \(1/a\), strictly below the open-loop coefficient; the three coefficients satisfy \(1/a<(3a-b)/(2a^2)<2/(a+b)\). In the quantized observation setting of the NWJ companion, the two actions arise as isolating the first and third categories of \(P=(1/2,1/3,1/6)\), \(Q=(1/6,1/3,1/2)\). The present controlled-action example uses only the two indicated experiments and does not require claiming that no other binary quantizer can alter the periodic optimum.

## 7. Limits

The result is an exact first-order Bayes-risk formula for open-loop sequential schedules in the specified independent-observation model. It does not give the exact finite-cost optimum, a general adaptive-policy coefficient on infinite action spaces, a non-equivalent observation theory, or a deployment guarantee. The finite M action LP and the binary finite-KL rate-hull result have rigorous proofs but remain internally reviewed research candidates. No human peer review or settled priority is asserted.
