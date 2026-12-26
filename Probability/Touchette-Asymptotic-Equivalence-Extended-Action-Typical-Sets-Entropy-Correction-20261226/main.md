# Asymptotic equivalence with unequal supports and multiple typical action values: exact exponential-event criteria and entropy correction

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `e1f89c1022007c1cdba65c021892a4acfec21c32b27f18d51d6a7edd68a34b61`. No external peer review or settled priority.

Independently internally audited mathematical proof, Dec 26 2026. Primary H. Touchette, *Asymptotic equivalence of probability measures and stochastic processes*, J. Stat. Phys. (2018), arXiv:1708.02890, https://arxiv.org/pdf/1708.02890. Section III Theorem3 proves equality of typical sets assuming common support, joint LDP and unique zero of both action-rate functions; Remarks7 and8 (PDF index10, lines524–536) explicitly ask what happens with multiple action typical values or unequal supports. We give an exact support-free measure-level criterion and complete joint-rate projection classification, including sharp examples demonstrating all allowed partial overlap patterns. In addition Theorem4 (PDF index9, lines465–502) claims asymptotic equivalence under the same hypotheses implies both normalized relative entropies converge to zero. This forward implication is false as literally stated: the proof's equation (46) assumes convergence in mean from the LDP unique zero, which need not hold without uniform integrability. We give a counterexample satisfying even good joint LDP with common domain and unique zero, the corrected equivalence, and a bounded regularized entropy characterization allowing singular parts. No accepted erratum or absolute priority claim.

Direct source-ID internal repository 1708.02890 search before analysis had no result; conventional exact title and Remark7/8/different support/entropy-equivalence queries found source and general large deviation/information literature but no exact combined correction. The event comparison inequalities and likelihood ratio tail decomposition are elementary standard tools (the positive-part divergence is often called hockey-stick or E_γ divergence, familiar in information theory/privacy; credit this existing mechanism, not invent a new divergence). The source's finite-action fluctuation symmetry and contraction principle are prior. Our contribution is the exact necessary-and-sufficient event criteria with support generality, the complete projection answer to both remarks and explicit limitation/correction of Theorem4 under its stated assumptions.

## 1. Setup and two exact measure-level equivalence criteria

For each n let P_n,Q_n be arbitrary probability measures on the same measurable space \((\Omega_n,\mathcal F_n)\), and speed a_n>0 tending to infinity (source a_n=n). Take dominating finite measure R_n=P_n+Q_n, densities p_n=dP_n/dR_n, q_n=dQ_n/dR_n (so p_n+q_n=1 R_n-a.e.). Define the extended action with source sign convention
\[
 W_n=\frac1{a_n}\log(q_n/p_n)\in[-\infty,\infty],
\]
with W_n=−∞ on P-only mass, +∞ on Q-only mass; the R_n-null set elsewhere defined arbitrarily. For an event sequence A=(A_n), define extended logarithmic limsup
\[
 \Lambda_P(A)=\limsup_n a_n^{-1}\log P_n(A_n)\in[-\infty,0],
\]
likewise Λ_Q; log0=−∞. A sequence has zero exponential upper rate when Λ=0, irrespective of whether probabilities tend to zero subexponentially or oscillate.

**Theorem A.** The following three conditions are equivalent:
1. For every event sequence, Λ_P(A)=0 iff Λ_Q(A)=0.
2. For every δ>0,
\[
 \limsup_n a_n^{-1}\log P_n(W_n<-\delta)<0,\qquad
 \limsup_n a_n^{-1}\log Q_n(W_n>\delta)<0. \tag{1}
\]
(Equivalently, W has exponential concentration at0 under both laws, because the opposite tails automatically decay exponentially.)
3. For every subsequence and every observable on that subsequence satisfying good LDPs under both laws at the same speeds, its two zero-rate typical sets agree. In fact (2) gives this even without a joint LDP involving W or common support.

There is also an exact full-rate version: the following are equivalent:
1'. For every event sequence, Λ_P(A)=Λ_Q(A).
2'. For all δ>0 both limsups in (1) equal −∞ (superexponential own-side likelihood tails).
3'. For every subsequence and observable satisfying good LDPs under both laws, the entire two rate functions agree.

Here good LDP means the usual full open/closed bounds with compact level sets on a Polish observable space; restriction to good is natural in the source and enough for the equivalences. Necessity of (3) or (3') explicitly quantifies over **subsequences**: if the laws coincide on infinitely many n but differ on others, full-sequence LDP-only comparisons alone may miss that difference.

**Proof.** For every n, δ≥0 and any event A_n, elementary likelihood comparison on the common support gives
\[
 P_n(A_n)\le e^{a_n\delta}Q_n(A_n)+P_n(W_n<-\delta),
 \quad
 Q_n(A_n)\le e^{a_n\delta}P_n(A_n)+Q_n(W_n>\delta). \tag{2}
\]
This is true including singular mass: on W_n≥−δ, p≤e^{aδ} q; on W_n<−δ use the remaining P mass. Opposite tails satisfy \(P_n(W_n>\delta)\le e^{-a_n\delta}\) and \(Q_n(W_n<-\delta)\le e^{-a_n\delta}\), by the same density ratio (respective laws give zero mass to their impossible singular endpoint).

Suppose (1). If Λ_P(A)=0 and Λ_Q(A)<0, take δ>0 sufficiently small so δ+Λ_Q(A)<0. Equation (2), logarithm limsup of sum bounded by maximum of the two limsups (a_n→∞), contradicts Λ_P=0, since the own-side tail rate is strictly negative. Reverse gives equivalence. Necessity: if first limsup in (1) is zero for some δ>0, choose A_n={W_n<−δ}; then \(Q_n(A_n)\le e^{-a_n\delta}P_n(A_n)\), so Λ_Q≤−δ<0 while Λ_P=0. Reverse similarly. This proves (1)–(2) equivalence. Conditions with strict negative bound persist on every subsequence. For superexponential tails, (2) gives Λ_P≤δ+Λ_Q for every δ>0 (including Λ_Q=−∞), then send δ↓0 and reverse. Necessity if a tail limsup finite uses the same A_n with Λ_Q≤Λ_P−δ strictly (Q may be zero). Thus (1')–(2').

To deduce typical-set statement from event property, for any m with rate J_P(m)=0, every open ball around it has liminf logarithmic probability 0 under P by LDP lower bound. Hence by (1), Q upper logarithmic limit on that ball is zero. LDP closed upper bound on its closure gives \(\inf_{\overline B}J_Q=0\). Shrink ball: lower semicontinuity yields J_Q(m)=0 (choose m_k→m with J_Q(m_k)→0). Reverse. For full-rate equality use shrinking balls and the standard local identity
\[
 \lim_{\epsilon\downarrow0}\limsup_n a_n^{-1}
  \log P(M_n\in B(m,\epsilon))=-J_P(m)
\]
from full LDP upper/lower and lsc (also liminf version). Shared event rates imply equal local rates. For necessity from all-subsequence observable property, on a failing event choose subsequence realizing the finite own-law limsup, with rate zero for case1; refine further so logarithmic rates of A_n and its complement under both laws converge in compact extended negative half-line. The Bernoulli observable 1_{A_n} on this subsequence has full LDP under both laws with good rates on {0,1}, given by the negatives of these limits (normalization gives inf0). The point1 then has zero rate in one but not the other for case1, or different finite/infinite rates for case1', contradiction. This proves all equivalences. \(\square\)

Both equivalence relations are transitive by their event formulations. Under the source common support and good joint LDP with unique action zeros at0, (1) follows directly from LDP upper on closed action sets away from0 and goodness; hence Theorem3 is recovered and generalized without requiring any joint action LDP or common support if (1) is instead verified directly.

### Equivalent bounded-test certificate

The prior E_γ (hockey-stick) divergence is \(H_\lambda(P,Q)=\int(p-\lambda q)_+dR=\sup_A[P(A)-\lambda Q(A)]\) for λ≥1; maximizing set is p>λq. For δ,ε>0,
\[
 (1-e^{-a_n\epsilon})P_n(W_n<-\delta-\epsilon)
 \le H_{e^{a_n\delta}}(P_n,Q_n)
 \le P_n(W_n<-\delta),
\]
by bounding \(p-e^{a\delta}q\) on the two respective tail sets. Consequently replacing the own-law tail quantities in (1) or (2') by the respective hockey-stick divergences at e^{aδ} gives equivalent criteria (vary δ over every positive number; for lower direction take δ/2). This includes singular support exactly. It provides a standard bounded quantitative certification and identifies which sort of likelihood approximation is needed for exponentially typical behavior, as opposed to merely high-probability behavior.

## 2. Exact typical-set structure for the joint action LDP (source Remarks7 and8)

Let M_n take values in a Polish metric space \(\mathcal M\). Suppose the pair (M_n,W_n) has good full LDP under P_n and Q_n on \(\mathcal M\times[-\infty,\infty]\), the latter with its compactified topology, with rate functions K_P,K_Q. No common-domain assumption. Then at every **finite** w and every m,
\[
 K_P(m,w)=K_Q(m,w)+w,                                     \tag{3}
\]
with ∞+finite=∞. At the singular endpoints,
\[
 K_P(m,+\infty)=+\infty,\qquad K_Q(m,-\infty)=+\infty.       \tag{4}
\]
No general additive equality involving infinities is asserted. Equation (3) extends the source finite-action symmetry to different supports.

For proof take a shrinking product neighborhood B(m,ε)×(w−ε,w+ε) for finite w. It lies on the overlap of supports up to null sets. On it \(e^{-a_n(w+\epsilon)}q_n\le p_n\le e^{-a_n(w-\epsilon)}q_n\). Apply logarithmic limsup and the local LDP identity (as in §1); shrink ε, obtaining (3), including infinite values both sides. For (4), P(W_n>M)≤e^{-a_n M} for any M>0; if K_P(m,+∞) finite, LDP lower on a neighborhood of (m,+∞) where w>M gives that K_P value ≥M; M arbitrary. Reverse for Q.

By contraction to M and compact action coordinate, zero of its marginal rate is attained over W (choose minimizing sequence, use compact action and lsc). Define
\[
 C=\{m:K_P(m,0)=0\}=\{m:K_Q(m,0)=0\},
\]
\[
 A_P=\{m:\exists w\in[-\infty,0),\ K_P(m,w)=0\},\qquad
 A_Q=\{m:\exists w\in(0,+\infty],\ K_Q(m,w)=0\}.
\]
Then the exact typical sets are
\[
 E_P=C\cup A_P,\qquad E_Q=C\cup A_Q,\qquad
 E_P\cap E_Q=C\cup(A_P\cap A_Q).                            \tag{5}
\]
Indeed K_P,K_Q≥0, so (3) and (4) prohibit P zeros at positive action and Q zeros at negative action; at zero they agree. Formula (5) follows. The entire finite-action joint-rate domains agree by (3), regardless of supports at finite n; additional typical values can live at singular endpoints unilaterally. This is the precise answer to Remark8: finite-action symmetry alone is not enough to force total equality if singular or nonzero-value modes contribute projected zero-rate points.

Consequences answering Remark7:
- If 0 is a zero of either marginal action rate, joint goodness ensures it is attained at some m (extract subsequence from compact zero-level-near set). Then C≠∅ and 0 is a zero under both laws. Thus in these hypotheses the action zero cannot be present as a typical value under only one. It need not be a concentration value in probability. There is guaranteed overlap but equality is governed exactly by (5).
- If 0 is the only action zero under P, then E_P=C⊂E_Q; possibly strict. The same in reverse. If sole zero under both, equality, even with unequal supports.
- If C empty, (5) still permits overlap (a macro value can receive a P-only nonzero-action mode and a different Q-only mode), or no overlap. If C nonempty, additional nonzero modes can yield equality or partial overlap; no further universal inclusion exists.

These possibilities are sharp. For any prescribed nonempty finite typical macro subsets E_P,E_Q of a finite space and any C⊂E_P∩E_Q, realize exactly these three sets with common finite support: for each m∈C create a microstate of weights (P,Q)=(1,1); for each m∈E_P\C create a microstate labelled m of weights (1,e^{-a_n}); for each m∈E_Q\C create another microstate labelled m of weights (e^{-a_n},1); optional other macro labels put weights (e^{-a_n},e^{-a_n}). Normalize the P and Q weights separately. Both normalizers are Θ(1) since both typical sets nonempty. The finite microstate actions converge to 0,−1,+1,0 respectively, and their exponential probability rates to the corresponding 0 or1. The joint LDP follows immediately on the finite mixture of converging atoms (on ambient finite macro × compact action), good under both. Its projected zero-action core is exactly C, and E_P,E_Q as prescribed. Thus all partial/equal/disjoint relations allowed by (5) actually occur, even without singular supports.

To see that convergence W_n→0 in probability under both laws **alone** does not cure extra nonconcentrating action-zero-rate modes, take speed n and three micro/macro states c,a,b with P(a)=e^{-√n}/4, P(b)=e^{-n}/4, P(c)=remainder; Q(a)=e^{-n}/4, Q(b)=e^{-√n}/4, Q(c)=same. Actions converge to −1 at a, +1 at b, 0 at c. Both measures concentrate at c, W_n→0 in probability, yet their good joint LDP typical sets are {a,c} and {b,c}; P action zero rates at −1,0, Q at +1,0. This is an exact demonstration of the source's partial-overlap remark. For unequal supports and genuine singular zero modes, choose P and Q each supported on a common c with a fixed positive probability and on distinct exclusive a and b with remaining fixed positive probability. Then C={c} and singular modes at ∓∞, giving partial overlap. Conversely singular masses of order e^{-n} with both remaining mass on c satisfy (1), even though ordinary relative entropy in both directions is infinite. They have extended-action unique zeros at0 and typical-set equality.

## 3. Theorem4 correction: probability equivalence versus entropy

Let p,q have common support (as source). Define the scaled own log-likelihoods \(L^P_n=a_n^{-1}\log(p_n/q_n)=-W_n\) under P and \(L^Q_n=W_n\) under Q. Negative tails obey
\[
 P_n(L^P_n<-x)\le e^{-a_n x},\quad
 E_{P_n}[(L^P_n)^-]\le 1/a_n,\quad x>0,
\]
and likewise under Q. This uses only density comparison and works even if own log-likelihood +∞ on singular mass. With common support, normalized divergences are exactly the expectations \(D(P_n\Vert Q_n)/a_n=E_P L^P_n\) and \(D(Q_n\Vert P_n)/a_n=E_Q L^Q_n\), possibly infinite but never undefined due finite negative part.

The implications requiring no LDP or uniqueness:
- If both normalized relative entropies tend zero, then scaled likelihood ratios tend zero in L¹ under their own laws (positive part expectations equal normalized divergence plus negative part), hence W_n→0 in probability under both.
- Conversely if W_n→0 in probability under both, both normalized divergences tend zero **iff** the sequences of positive parts \((L^P_n)^+\) under P and \((L^Q_n)^+\) under Q are asymptotically uniformly integrable, in the precise sense
\[
 \lim_{K\to\infty}\limsup_n E_P[(L^P_n)^+1_{(L^P_n)^+>K}]=0
\]
and analogously for Q. (Ordinary uniform integrability additionally asks finitely many individual early moments finite; asymptotic version is exact for limits.) To prove, for each fixed K bounded truncation expectation tends0 by convergence in probability; then tail condition gives positive expectation→0; negative expectation≤1/a. Conversely if positive means tend0 tail condition immediate. This is the precise correction to the source's forward implication and its unlicensed (46) convergence in mean. Good LDPs do not themselves bound extremely large magnitude on superexponentially tiny events.

**Counterexample satisfying the actual Hypotheses1 and Theorem3.** On {0,1} take speed n and \(P_n(1)=e^{-n^2}\), \(Q_n(1)=e^{-n^2}e^{-n e^{2n^2}}\), complements at0. Both have the same support and are mutually absolutely continuous. Take macro M_n as the state label. At1, W_n=−e^{2n²}; at0, W_n=n^{-1}\log[(1-Q_n(1))/(1-P_n(1))]\to0. Under both laws the joint variables (M_n,W_n) satisfy a good full LDP on {0,1}×R with identical rate K zero only at (0,0) and infinity elsewhere: the rare atom has P and Q superexponentially small probabilities, and main atom approaches (0,0). Thus Hypotheses1 holds (including common finite-rate domain), both action rates have unique zero0, W→0 in probability even uniformly exponentially, and the source asymptotic equivalence is satisfied. Nevertheless
\[
 D(P_n\Vert Q_n)/n
 = e^{-n²}e^{2n²}
 +(1-e^{-n²})n^{-1}\log[(1-e^{-n²})/(1-Q_n(1))]
 \to+\infty.
\]
The second term tends zero. The reverse divergence is nonnegative and at most \(-n^{-1}\log(1-P_n(1))\to0\) since the rare-event log ratio there is negative. The source claims both vanish; the first does not. The counterexample even has superexponential own-likelihood tails at each fixed δ, so full event-rate equivalence does not imply convergence of scaled entropy without tail-magnitude control. Every finite n has finite usual entropy.

If one chooses to call convergence W→0 in probability alone “asymptotic equivalence”, without the source good unique-action-zero assumptions, it is not transitive. Example with A={1} on two-point space and P(A)=1/2, Q(A)=e^{-√n}/4, R(A)=e^{-n}/4: P and Q possess scaled likelihood tending zero under both (all log ratios O(√n)); Q and R also possess it because their only O(n) discrepancy is the vanishing-probability A; but P and R fail on P mass1/2 at A. This does **not** refute the source Remark4 with its unique-zero LDP hypotheses, which imply the transitive stronger condition (1). It clarifies extension when those assumptions are removed.

## 4. Bounded regularized entropy characterization with arbitrary supports

For fixed b>0 let \(\varepsilon_n=e^{-b a_n}\), and mix a vanishing fraction of the first law into the reference:
\[
 \widetilde Q_n=(1-\varepsilon_n)Q_n+\varepsilon_nP_n,\quad
 \widetilde P_n=(1-\varepsilon_n)P_n+\varepsilon_nQ_n.
\]
Then regardless of unequal supports,
\[
 W_n\to0\text{ in probability under both laws}
 \quad\Longleftrightarrow\quad
 \frac{D(P_n\Vert\widetilde Q_n)}{a_n}\to0,\ \
 \frac{D(Q_n\Vert\widetilde P_n)}{a_n}\to0.                 \tag{6}
\]
One fixed b>0 suffices; all b then follow. This extends the normalized entropy idea to cases where ordinary divergences are infinite. It characterizes the probability-scale equivalence only, not exponential-event equivalence (1).

For P, extended L=L^P_n≥−∞ with L=+∞ on P-only mass, regularized scaled log-likelihood is
\[
 L_{\rm reg}=-a_n^{-1}\log[(1-e^{-b a_n})e^{-a_n L}+e^{-b a_n}].
\]
It satisfies
\[
 \min(L,b)-(\log 2)/a_n\le L_{\rm reg}
 \le \min(L,b)-a_n^{-1}\log(1-e^{-b a_n}),
\]
by bounding the sum between \((1-e^{-b a_n})e^{-a_n\min(L,b)}\) and \(2 e^{-a_n\min(L,b)}\). On L=+∞ the equality L_reg=b holds. Impossible L=−∞ has P mass zero. Moreover negative part of L_reg has expectation≤1/a_n by the same likelihood-tail inequality under P versus \widetilde Q. Positive part is bounded by b (regularized density ratio≤e^{b a_n}). Therefore if L→0 in P-probability, L_reg→0 and bounded positive parts plus negligible negative mean give normalized divergence→0. Conversely divergence→0 implies L_reg→0 in P-probability via its positive part expectation, and the uniform approximation to min(L,b) gives L→0 in P-probability (negative own tails already exponential, and for any threshold 0<δ<b, L>δ implies min(L,b)>δ). Same under Q. This proves (6).

Together Theorem A, the exact projections (5), and corrected entropy criteria address both source open remarks and the distinct Theorem4 gap, while separating convergence in probability, zero exponential-rate equivalence, full rate-function equivalence, and normalized entropy. These distinctions cannot be collapsed: examples above demonstrate the strict implications and non-equivalent supports.
