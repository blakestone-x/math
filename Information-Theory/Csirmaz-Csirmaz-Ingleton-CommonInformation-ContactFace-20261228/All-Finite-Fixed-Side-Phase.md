# All finite common-information sources: exact near-edge contact phase and sharp second-order excess

Internally audited companion; independent cold mathematical/source review and director reconstruction passed. Not a full answer to fair-bit Conjecture 2.

Dependencies: the parent exact15866B general finite-contact theorem, exact8725B whole supporting-plane finite union, and exact10982B biased-bit fixed-side strip (same lane). This generalizes that strip to every finite common-information source, including a new exact qualitative phase where the ordinary and stabilized envelopes actually coincide near the axis, not merely to first order.

Primary source: L. and E. P. Csirmaz, arXiv:2612.04559v3 (22 Dec2026), https://arxiv.org/pdf/2612.04559v3 , Def1 Eq(5), Def2 Eq(8), §7 fair-bit four-atom conjectured formula. The source already credits T. Correia and S. Riis with fair-bit stabilization strictness (v3 p27 footnote1; Correia ref12 DOI10.5281/zenodo.25021542, full note inaccessible here). No first-resolution claim for that result, no full Conj2 claim. Source paper conjecture has only fair-bit law, whereas here all finite laws and all fixed interior side parameters are classified. Earlier title/source-ID/current registry screen for this program found no exact general finite common-source theorem; precise priority remains provisional.

## 1. Statement

Let Z be finite with positive law p=(p_1,…,p_m), m≥2, H=H(p)>0 (natural logs). Let z_p(x,y) denote the ordinary lower Ingleton envelope for (Z,Z) in the source convention. The same applies to any finite A,B with Z a deterministic function of both and A⊥B|Z, by the parent envelope equivalence. Their stabilized envelope is max(H−x−y,0).

For an ordered pair e≠g, let s=p_e+p_g and a=p_e/s, and put
`δ_{eg}=s h(a)>0,quad F_{eg}(q)=H−s[h(aq)−a h(q)]` for 0≤q≤1.
The function F_{eg} is strictly decreasing and continuous from H at q=0 to H−δ_{eg} at q=1. For fixed y∈(0,H), define
`q_{eg}(y)=1` if y≤H−δ_{eg}, and otherwise define it as the unique q∈(0,1) solving F_{eg}(q)=y. Put
`q_*(y)=max_{e≠g}q_{eg}(y),quad c_p(y)=−log q_*(y),quad y_c=H−min_{e≠g}δ_{eg}.`

Then precisely:

- If y≤y_c, the ordinary envelope equals the stabilized value H−x−y for every sufficiently small x≥0. In fact an explicit finite witness with conditional independence given Z realizes this plane contact.
- If y>y_c, then c_p(y)>0 and, as x↓0,
`z_p(x,y)=H−x−y+[c_p(y)+o(1)] x/log(1/x).` (1)
In particular the plane-contact phase is sharp. The same statement holds exchanging x and y.
- Equivalently formula (1) holds for every fixed y∈(0,H), interpreting c=0 in the exact-plane phase. There is no uniform claim when y approaches H or the transition as x→0.

For m=2, δ_{eg}=H and y_c=0, so every fixed interior y is in the positive-gap phase; the earlier biased-bit coefficient reduces to the same one because
`H−[h(p_e q)−p_e h(q)]=(1−p_e q)h(p_g/(1−p_e q)).`

## 2. Shannon slack and the two-state obstruction inside an arbitrary law

For any finite auxiliary law with H(Z|C)=x and H(Z|D)=y, exact chain rule gives
`Δ=I(C;D)−(H−x−y)=H(Z|C,D)+I(C;D|Z)≥0.` (2)
Equality versus upper-bound coordinates is immaterial by independently erasing one auxiliary to raise its conditional entropy to the desired coordinate without increasing mutual information; the source Eq(8) is the lower-envelope convention. Closure is handled explicitly below.

Write Q_i for the law of D given Z=i. Given distinct e,g and any D-event A, let t=Q_e(A), u=Q_g(A). There is the robust coarse-tag bound
`H(Z|D)≤ H−s[h(a t+(1−a)u)−a h(t)−(1−a)h(u)].` (3)
Indeed data processing gives I(Z;D)≥I(Z;1_A). Let B=1_{Z∈{e,g}}. The chain rule
`I(Z;1_A)=I(B;1_A)+s I(Z;1_A|B=1)+(1−s)I(Z;1_A|B=0)`
shows this is at least the weighted two-state mutual information, which is the displayed bracket times s. This bound is sharp for fixed t,u by choosing a binary D-tag with Q_e(1)=t, Q_g(1)=u, and Q_i(1)=a t+(1−a)u for every other state i: then the tag is independent of B and of Z conditional on B=0, and the two-state term remains. In particular at u=0 the maximal possible H(Z|D) is exactly F_{eg}(t), not simply an upper estimate.

For 0<q<1, derivative of h(aq)−a h(q) is a[h'(aq)−h'(q)]>0, since h' strictly decreases and aq<q. This proves monotonicity and the stated inverse conventions.

## 3. Exact low-side phase: q_*(y)=1

Choose e,g with δ_{eg} minimal so that y≤H−δ_{eg}. Take D_0 a binary tag with Q_e(1)=1, Q_g(1)=0 and Q_i(1)=a for i outside the pair. By §2, H(Z|D_0)=H−δ_{eg}≥y, and D_0 distinguishes e and g perfectly. If needed extend D_0 by an independent flag that, with suitable fixed probability, additionally reveals Z. This makes H(Z|D) exactly y (a linear fraction of its original value), while D still distinguishes e and g.

Independently of D conditional on Z, take C revealing Z except that state e is relabeled g with a small probability ρ/p_e, where ρ>0 is the total error mass. Then I(C;D|Z)=0 by construction; also H(Z|C,D)=0 because all uncertainty given C is between e and g, and D distinguishes them. Moreover
`H(Z|C)=(p_g+ρ) h(ρ/(p_g+ρ))`
can attain every sufficiently small nonnegative x (continuous strictly increasing from zero for small ρ). The Shannon equality (2) gives exact plane contact. If H−δ_{eg}=0 and y=0 the optional extra flag is unnecessary; here y>0 anyway. The proof gives actual finite witnesses and is consistent with the earlier finite union-of-rectangles supporting-face classification. It also shows why this phase is possible for m≥3 but never at interior y for a bit.

## 4. Uniform local dual estimate in the positive-gap phase

Now fix y>y_c, so all q_{eg}(y)<1 uniformly over the finitely many ordered pairs. Work at any C-row c and let g be a maximum-posterior state, with posterior weights u_i=P(Z=i|C=c). Set r=1−u_g=Σ_{e≠g}u_e, and q_e=q_{eg}(y)>0. Let R_i be the conditional law of D given Z=i and C=c; ignore terms with u_i=0. The contribution of this row to Δ is
`ell=H_u(Z|D,C=c)+Σ_i u_i KL(R_i||Q_i)≥0.`
For r=0 no lower estimate beyond zero is needed. For r>0 set λ_e=u_e/q_e for positive u_e, and M(d)=max(Q_g(d), max_{e≠g:u_e>0} λ_e Q_e(d)). Expanding entropies and using R=Σu_i R_i, the same Gibbs argument as in the biased-bit companion gives
`ell≥H(u)+Σ_{e≠g:u_e>0} u_e log λ_e−log Σ_d M(d).` (4)
Indeed H_u(Z|D)=H(u)+Σu_i H(R_i)−H(R); adding the KL terms cancels Σu_i H(R_i). On the g-term Q_g≤M, on each other term Q_e≤M/λ_e; Gibbs gives the −log ΣM remainder.

For each active e define A_e={d:Q_g(d)<λ_e Q_e(d)}. Then Q_g(A_e)≤λ_e and, by (3) and uniform continuity of finite binary entropy expressions, y≤F_{eg}(Q_e(A_e))+o(1) uniformly as r→0 (all λ_e≤Cr), hence
`Q_e(A_e)≤q_e+o(1).` (5)
The error is uniform across all Q and C channels, since only the fixed finite law p, interior y and λ_e→0 enter. It is uniform also when y belongs to a sufficiently small compact interval around the fixed y in the positive phase, by continuity of the inverses and their strictly interior values.

Since each excess over Q_g is bounded by the sum of positive individual excesses,
`Σ_d M(d)≤1+Σ_e λ_e Q_e(A_e)≤1+r(1+o(1)).`
Using H(u)=−(1−r)log(1−r)−Σ_{e≠g}u_e log u_e in (4) yields exact cancellation of the log u_e terms and
`ell≥−Σ_e u_e log q_e+o(r)≥[c_p(y)−o(1)] r.` (6)
This is the core universal small-error local estimate.

## 5. Uniform positive cost of ambiguous rows

For y>y_c, there is a positive uniform overlap between every two reference channels Q_e,Q_g:
`Σ_d min(Q_e(d),Q_g(d))≥η>0.` (7)
If this failed for some pair (finite number of pairs), consider A={d:Q_e(d)>Q_g(d)}. Then Q_e(A)≥1−overlap and Q_g(A)≤overlap. Along overlap→0, (3) implies y≤F_{eg}(1)+o(1)=H−δ_{eg}+o(1)≤y_c+o(1), contradiction. This also gives uniform η when y varies in a small compact interval above y_c.

Fix ε>0. If row error r≥ε, the most likely state g has u_g≥1/m and at least one other state e has u_e≥ε/(m−1). Under the row reference joint law (prior u, channels Q_i), the Bayes classification error is at least the overlap between those two weighted channels:
`E_ref = Σ_d [Σ_i u_i Q_i(d)−max_i u_i Q_i(d)] ≥ Σ_d min(u_e Q_e(d),u_g Q_g(d)) ≥ η min(1/m, ε/(m−1)) = b_ε>0.`
The pointwise inequality holds even if a third state is maximizing. The row actual joint law using R_i has KL distance Σu_i KL(R_i||Q_i)≤ell from the reference, so total variation ≤sqrt(ell/2). The Bayes error difference is bounded by TV (each classifier's error event has this bound, then minimize). Thus actual error ≥b_ε−sqrt(ell/2). For any finite posterior vector v, H(v)≥−log(max_i v_i)≥1−max_i v_i, so row conditional entropy is at least the actual error. Hence ell≥b_ε−sqrt(ell/2), which implies a strictly positive lower bound depending only on ε,p,y; for example if ell<b_ε²/2, then sqrt(ell/2)<b_ε/2 and ell≥b_ε/2. Therefore
`ell≥κ_ε:=min(b_ε²/2,b_ε/2)>0quad	ext{when }r≥ε.`

## 6. Integrating the local bounds

As x↓0 consider arbitrary finite witnesses at y or y_n→y in the positive-gap phase. To prove the desired liminf for Δ divided by x/log(1/x), it suffices to analyze subsequences where that ratio is bounded, since other subsequences already exceed the finite proposed constant. Thus assume Δ=O(x/log(1/x)). Since Δ=E ell, §5 gives P(r≥ε)=O_ε(x/log(1/x)) at any fixed ε>0. The C-conditional entropy contributed by those rows is bounded by log m times their probability, hence o(x). Good rows therefore carry entropy x(1−o(1)).

Let e_ε=E[r 1_{r<ε}]. The posterior entropy of each good row is at most h(r)+r log(m−1), by first separating g from all other states and maximizing conditional entropy among the latter. The function h(t)+t log(m−1) is concave on [0,1] and vanishes at 0, so Jensen on r1_{r<ε} yields
`x(1−o(1))≤h(e_ε)+e_ε log(m−1).`
Since e_ε≤ε and also tends to zero (indeed r≤H(u)), the right side is asymptotic to e_ε log(1/e_ε); thus e_ε≥(1−o(1)) x/log(1/x). Given ξ>0, choose fixed ε sufficiently small in (6) so that ell≥(c_p(y)−ξ)r on good rows, uniformly for y_n near y by continuity. Then
`Δ≥(c_p(y)−ξ)e_ε≥(c_p(y)−ξ)(1−o(1))x/log(1/x).`
Let first x↓0, then ξ↓0 to conclude the sharp lower bound on excess.

## 7. Matching finite witness and positive coefficient

Choose an ordered pair e,g attaining q_*(y), put q=q_{eg}(y)∈(0,1), s=p_e+p_g, a=p_e/s. Define D as binary tag with Q_e(1)=q,Q_g(1)=0, and Q_i(1)=aq for every other state i. The equality case of (3) gives H(Z|D)=F_{eg}(q)=y. Take C revealing Z except on the event Z=e,D=1, where it is relabeled g with an independent probability ρ/(p_e q) (ρ small positive). Then C can be ambiguous only between e and g, and on C=g the tag D distinguishes them: if D=1 and C=g, necessarily Z=e, whereas actual Z=g cannot have D=1. Other C values reveal their states. Hence H(Z|C,D)=0.

Once again x=H(Z|C)=(p_g+ρ) h(ρ/(p_g+ρ))∼ρ log(1/ρ), strictly increasing near ρ=0 (derivative log((p_g+ρ)/ρ)), so every sufficiently small x is attained and ρ∼x/log(1/x). Conditional on each Z-state other than e, C is deterministic, so only state e contributes conditional MI. With s'=ρ/p_e, its error indicator has probability s' and can be one only when D=1. Directly
`I(C;D|Z)=p_e[h(s')−q h(s'/q)]=ρ log(1/q)+O(ρ²),`
using h(t)=t log(1/t)+t+O(t²) with fixed q. By (2), this is exactly Δ. Its leading coefficient −log q=c_p(y), proving the upper bound matching §6. For two states this specializes the previously frozen four-atom witness.

## 8. Closure and scope

All above lower estimates are uniform over finite auxiliary alphabet sizes and for y_n in a small compact interval about an interior y>y_c. For a target sequence x_j↓0 and points (x_j,y,z_j) in the closed ordinary region, choose one finite witness for each j with all three coordinates within o(x_j/log(1/x_j)) of those values, possible by the source definition of closure. Its first coordinate is asymptotic to x_j, second tends to y, and Shannon slack differs by o(x_j/log(1/x_j)). The finite lower bound just proved applies to this diagonal sequence and transfers to the closed lower envelope. The upper witnesses and exact low-phase witnesses are actual finite laws. Coordinate upper bounds rather than equality are handled by independent auxiliary erasures as in §2 and source Eq(8).

Thus the whole near-edge qualitative phase and sharp positive-gap second-order coefficient are classified for all finite common-information laws. This neither asserts a global formula at non-small x nor treats moving y near H or the transition y_c. Earlier supporting-plane exact finite union and zero-height biased-bit corner are distinct companion results; all within one source program, no new exact original conjecture count. No Lean verification asserted.
