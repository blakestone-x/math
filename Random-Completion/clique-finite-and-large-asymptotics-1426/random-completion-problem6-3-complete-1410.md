# Random completion Problem 6.3: sharp finite-size expansion and large-clique asymptotic

Complete candidate answer to both questions of Zhao–Wang–Zhou, *Extremal Gain of Graph Copies under Random Completion*, arXiv:2612.25514v1, §6 Problem6.3, https://arxiv.org/html/2612.25514v1. Primary asks sharp uniform in p bounds on finite vs limit normalization for each fixed r, and asymptotic formula for the optimal number of parts and limiting gain as r→∞ fixed p. Prior gate searches 22 Dec by title, Problem6.3, Poisson occupancy and phase transitions found no matching solution. Uses primary structural Theorem1.4, finite bound Lemma5.13 and endpoint Proposition5.14. Standard occupancy Poisson and birthday estimates themselves classical, credited as technique. No phase-ordering Conjecture6.2 claim.

## 1. Statements

Notation as primary: T_s(n) balanced complete s-partite graph; ψ_{r,s}(p)=E[p^M 1_{M>=1}], M=sum_i binom(A_i,2) for r iid uniform box choices among s boxes. A(p)=max_{s>=r−1}ψ_{r,s}(p), A_n(p)=M_{K_r,p}(n)/binom(n,r). Let S_r be fixed finite common bound on extremizing s from primary Lemma5.13, and index set S={r−1,...,S_r}.

Define ψ^D_{r,s}(p) by the same collision statistic but forcing balls 1 and 2 into the same uniform box, the remaining r−2 iid uniform independently. Let h_s(p)=binom(r,2)(ψ_{r,s}(p)−ψ^D_{r,s}(p)).

Then for fixed r>=3, as n→∞:
A_n(p)= max_{s∈S}[ψ_{r,s}(p)+h_s(p)/n] + O_r(p/n²), uniformly p∈(0,1).    (1)

In particular |A_n(p)−A(p)|=O_r(min(p,1−p)/n); this rate is sharp as a uniform bound, including both endpoint regimes: constants b,c>0 and N depending only on r give lower ≥b p/n for 0<p<c and ≥b(1−p)/n for 1−c<p<1, n>=N. More precisely the exact sharp uniform leading constant is
 lim_n n sup_{0<p<1}|A_n(p)−A(p)| = sup_{0<p<1}|g_r(p)| >0,   (2)
where g_r(p)=max_{s∈argmax_{S} ψ_{r,s}(p)} h_s(p).
This is an explicit finite-polynomial formula for each r; no need assume a prescribed phase diagram. At a fixed p, n(A_n−A)→g_r(p). The uniform n^-2 expansion is stronger than pointwise g_r because a window of width ~1/n near phase transitions can change the winning template.

For every fixed p∈(0,1), any maximizer s_r(p) as r→∞ satisfies
 s_r(p) ~ p r²/[−2 log(1−p)],
and
 lim_{r→∞} A(p)= p(1−p)^((1−p)/p).    (3)
In (3) A(p) uses the varying r as in its definition.

## 2. Exact first-order finite-size expansion

Fix r and s∈S, n>=S_r. Let n_i balanced sizes of T_s(n), w_i=n_i/n. For iid uniform vertices X_1,...,X_r in [n], define collision statistic M counting equal part-pairs, and G=p^M 1_{M>=1}, so 0<=G<=p even when actual vertices repeat. Conditioned on all sampled vertices distinct, E G is exactly Φ_{K_r,p}(T_s(n))/binom(n,r) by primary Eq5.1 counting.

Let E_{ij}={X_i=X_j}, C=binom(r,2). Each event has probability1/n, and any two distinct pair-equality events (even sharing a vertex) have joint probability1/n² by independent uniform sampling. Union expansion with bounded G:
 P(all distinct)=1−C/n+O_r(n^-2),
 E[G 1_{all distinct}] = E G −(C/n) E[G | X_1=X_2] + O_r(p/n²).
The conditional expectation is the weighted-box analogue ψ_r^D(w,p), since one common vertex uniform and other iid vertices independent. E G = weighted-box ψ_r(w,p).
Dividing gives
 A_{n,s}(p)=ψ_r(w,p)+(C/n)(ψ_r(w,p)−ψ_r^D(w,p))+O_r(p/n²).    (4)

Both weighted occupancy functions are symmetric polynomials in w: sum over r (or r−1 independent) choices of box labels, each coefficient p^M 1_{M>=1} in [0,p]. Derivatives of any fixed order on simplex bounded O_{r,S_r}(p). At w_i=1/s all first derivatives equal by symmetry, so their linear contributions cancel along Σ_i(w_i−1/s)=0. Since each deviation <=1/n, Taylor gives
 ψ_r(w,p)=ψ_{r,s}(p)+O_r(p/n²), ψ_r^D(w,p)=ψ^D_{r,s}(p)+O_r(p/n²).
Use (4) and the primary common finite bound S_r (both finite and limiting optimizers), taking max over this finite set. Since uniform error persists under maximum, (1) follows. In particular initial uniform difference O_r(p/n).

## 3. Near-one refinement and sharp rates

By primary Proposition5.14, s=r−1 uniquely maximizes limiting ψ for p sufficiently near1; indeed ψ_{r,r−1}(1)=1, while all other s∈S have ψ<1. Finite set and continuity give a strictly positive separation throughout a fixed interval 1−c<p<=1, so by (1) for all sufficiently large n the finite optimizer is also this s throughout the interval.

For this s, all r-ball assignments have M>=1. Replace G by G−1 in §2: now |G−1|=1−p^M<=C(1−p), so every error in union expansion and Taylor has factor (1−p) instead of p; constant shift cancels in differences. Thus A_n−A=h_{r−1}(p)/n+O_r((1−p)/n²), and |A_n−A|=O_r((1−p)/n) on this interval. Combined with O_r(p/n) elsewhere, this proves O_r(min(p,1−p)/n) globally (away from1 the two factors differ by at most a fixed constant).

Moreover let q=1−p small, g(M)=p^M when s=r−1. Taylor p^M=1−Mq+O_r(q²). E M=C/s for iid boxes, and E_D M=1+(C−1)/s (forced first pair, every other pair still same-box probability1/s). Therefore h_s(1−q)=C(1−1/s)q+O_r(q²), a strictly positive linear term since s>=2. This proves sharp near-one lower uniformly in sufficiently large n.

Near zero, Proposition5.14 gives unique s0=s_r^(0) with leading p coefficient strictly separated. Hence for p sufficiently small, limiting optimizer s0 beats other ψ by at least a positive constant times p, and (1) implies finite optimizer also s0 uniformly in the same interval for sufficiently large n. For fixed s,
 P_D(M=1)=(s−1)_(r−2)/s^(r−2)>0 (all other balls distinct and different from the forced box).
 P(M=1)= (C/s) P_D(M=1).
Thus h_s(p)=C[(C/s)−1] P_D(M=1) p+O_r(p²).
At s0, C/s0>1: for r=3, s0=2<C=3; for r>=4 primary explicit s0=ceil((r−2)(3r+1)/6), and C−(r−2)(3r+1)/6=(r+1)/3>1, so ceiling still <C. Hence h_{s0}(p) has strictly positive linear coefficient. Combined with (1) proves sharp near-zero lower.

For fixed p, only active s survive in max (1) for all sufficiently large n (nonactive gaps fixed >0), giving n(A_n−A)→g_r(p). To prove sharp uniform leading constant (2), extend all finite ψ,h continuously to p=0,1 and define g similarly there. Both endpoint g=0: at0 all ψ,h=0; at1 unique active r−1 and h=0. The lower limit of n sup|A_n−A| is >=sup|g| by fixed p convergence. For upper limit, if p_n approaches p* along any subsequence, choose an index s_n attaining the corrected max in (1) and take further subsequence s_n=s*. Since the correction bounded, s* must maximize ψ at p*. Then
limsup n(A_n(p_n)−A(p_n)) <= h_{s*}(p*) <= g(p*) <= sup g.
For the opposite sign, (1) always gives n(A_n(p)−A(p)) >= g(p)−O_r(1/n) (choose an active maximizer of h), so its negative is bounded by −inf g+o(1). This gives (2). Positivity follows either endpoint expansion above at a fixed small positive p. The finite polynomials ψ and h can be calculated from occupancy sums, and active sets from real roots of their differences; thus this is an exact finite formula for sharp constant, not an unknown infinite variational problem.

## 4. Large r: birthday/Poisson optimization

Fix p∈(0,1), write q=1−p. For any r,s, define pair indicators I_{ij} of equal boxes. Then M=Σ I_{ij}, λ_r=E M=C/s where C=binom(r,2). Distinct pair indicators pairwise independent even when pairs share a ball (joint event forces three balls equal, probability1/s²). Therefore Var M<=λ_r.

If s/r²→∞, λ_r→0, ψ<=P(M>=1)<=λ_r→0. If s/r²→0, λ_r→∞ and Chebyshev gives P(M<λ_r/2)<=4/λ_r, so ψ<=E p^M<=4/λ_r+p^(λ_r/2)→0.

For s/r²→c∈(0,∞), λ_r→λ=1/(2c), and M→Poisson(λ). For completeness, the j-th factorial moment for fixed j counts ordered j-tuples of distinct unordered pairs. Their graph of pairs on ball indices has v vertices and b nonisolated connected components, all of size≥2. Event all those equalities holds iff each component's balls share a box, with probability s^{-(v−b)}. For each fixed such shape, number of assignments is O_j(r^v); since s~c r², contribution O_j(r^{2b−v}) tends to zero if some component has >2 vertices. The remaining pairs are disjoint, counted by (r)_{2j}/2^j; their contribution is (r)_{2j}/(2^j s^j)→λ^j. Thus all factorial moments converge to the Poisson moments. The factorial moment method yields convergence in law (ordinary moments are finite linear combinations; Poisson determinate via finite moment generating function; tightness already follows bounded first moment). Consequently
 ψ=E[p^M 1_{M>=1}] → exp(−qλ)−exp(−λ),
using bounded function on nonnegative integers (or continuous extension).

The function F(λ)=exp(−qλ)−exp(−λ) for λ>0 positive tends to0 at both ends and has unique maximum:
 F'(λ)=−q exp(−qλ)+exp(−λ)=0 iff exp(−p λ)=q.
 Thus λ*=−log q/p and F(λ*) = p q^(q/p)>0.
Choose integer s~r²/(2λ*) (eventually >=r−1) to obtain this positive liminf for maximum. For any maximizing sequence s_r, every subsequence must have s_r/r² bounded away from0 and infinity (otherwise the preceding vanishing regimes contradict positive liminf). Take any further convergent subsequence of ratios. Its limit c gives F(1/(2c)); maximality forces this to be at least F(λ*) and hence equal by uniqueness. Thus every subsequential limit equals 1/(2λ*), proving both assertions (3).

The argument uses only the primary structural reduction for finite bounds; large-r asymptotic directly from occupancy. This is not a proof of Conjecture6.2 (all-r monotone neighboring phase transitions). Independent audit requested, novelty provisional.

