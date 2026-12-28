# Log-log upper distance concentration on principal congruence covers of the modular surface

Two independent internal mathematical audits passed; external review and historical priority provisional. Stronger follow-up to exact Gaussian cutoff candidate 17121B, [Gaussian-TV-Profile.md](Gaussian-TV-Profile.md). This note improves its crucial critical orbit estimate from exp(o(sqrt(log q))) to polylogarithmic by a second average. It thereby reaches the specific stronger distance question in Golubev–Kamber 2019, not merely the Polson–Sokolov book profile.

Source Golubev–Kamber arXiv:1712.10149 https://arxiv.org/pdf/1712.10149 introduction p4 (PDF p3 zero-index), asks for SL2(Z) whether there is a constant C such that stationary mass above distance R_X+C log R_X from x_0^(q) goes to zero, where R_X=log area and projections have injectivity radius at least r0 as in Theorem1.3. Remark8.4 (PDF p19) explicitly says prior improved multiplicity density falls slightly short of such concentration. Their proof Thm8.1 yields (1+ε)R_X unconditional; Theorem1.2 Brownian Ramanujan cutoff and §4 radial law prior. Related Polson–Sokolov 2026 Open27.4 direct https://vsokolov.org/books/langlands/results.html. We claim neither first coarse cutoff nor general lattice conjecture, only candidate exact sharp-enough O(loglog area) upper gap for modular all-level congruence family. Current source/registry search in parent context found no exact match; Dedicated current WRS/Diderot, conventional and specialist-index searches of the stronger loglog question found no matching result. Related prior: Golubev–Kamber 2023 Forum Math Sigma §2.4 treats the same determinant count with power losses; Jana–Kamber 2024 [*On the local L²-bound of the Eisenstein series*](https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/on-the-local-l2bound-of-the-eisenstein-series/C71B7BCA0E8621CC7DC4997B16182494), §1.3 Theorem 4 Eq1.5, squarefree-level count with (Rq)^ε, and §1.2 polylog Eisenstein bounds. These do not provide the all-level critical weighted orbit estimate shown here. Historical priority remains provisional.

Notation as parent: q≥3, V_q=(π/6)q³∏(1−p^-2), R=log V_q, uniform area U_q, Γ_q principal congruence image PSL. For any fixed base injectivity lower bound r0>0 and start x_q projecting to base modular thick part, uniformly over such starts:
 
 P(d_{X_q}(x_q,U_q)>R+C log R)→0,
 
 P(d_{X_q}(x_q,U_q)<R−h)≤C'e^{-h} (0≤h≤R).
 
In particular this answers the literal GK stronger modular distance question affirmatively in the stated principal modular congruence family, as checked in two mathematical audits. More precisely, fixed δ embedded near start, spherical operator A_r and normalized δ-ball f_q satisfy sup_{r≥R+C log R} V_q||A_r f_q−1/V_q||²₂→0. The Brownian exact Gaussian profile from parent follows unchanged, and all-start compact uniform version is also valid. No worst-unbounded cusp, optimal C, loglog lower gap or intrinsic exact law claimed.

## 1. Second average of discriminant arithmetic factors

Use exact algebra and primary bounds from parent §1, re-stated to specify change. Integer matrix γ≡I mod q coordinates 1+qA,qB,qC,1+qD, determinant A+D=qk and BC=F_k(A)=−A²+qkA+k. For matrix Frobenius norm ≤T (1≤T≤C_0 q³) put U=C_2(1+T/q); count |k|≤C_3 T/q² where T≥1 and constants absorb T+1. k=0 matrix count ≤C(1+T/q)log²(2q), by divisor-three sum on −A² and BC=0 cases. Nonzero k discriminant Δ_k=k(q²k+4)≠0, |Δ_k|≤q^{C_4}, and per k count bounded
 C U log²(2q) E(Δ_k), E(D)=∏_{p|D}(1−p^{−1/2})^{−2}.
This was proved by divisor hyperbola over A, complete-square root count ρ(d)≤C τ(d)√gcd(d,Δ), and harmonic divisor convolution. In particular E(D)≤exp(C√log q/loglog q)=E_q for all relevant k. The single average over A is parent proof.

Here is stronger second average. Fix ε>0. Claim uniformly for q^ε≤K≤C_3 q and bounded q power |Δ_k| (all 1≤|k|≤K satisfy),
  (1/K)∑_{1≤|k|≤K} E(Δ_k)≤C_ε.                 (1)
By enlarging constants handle bounded q; let q→∞. Take y=(log q/loglog q)² (real cutoff, q large enough). Primes p>y dividing Δ_k number ≤log|Δ_k|/log y; their product contribution has logarithm at most
 C log|Δ_k| /(√y log y)≤C' 
since log|Δ_k|≤C_4 log q and √y log y∼2log q. Thus E(Δ_k)≤C' ∏_{p≤y,p|Δ_k}(1+C_5 p^{-1/2}), using (1−p^−1/2)^−2≤1+C_5 p^−1/2 uniformly all p≥2. Write resulting finite product as sum over squarefree d whose primes ≤y of a_d 1_{d|Δ_k}, a_d=C_5^{ω(d)}/√d. For every prime p, equation k(q²k+4)=0 in F_p has at most 2 roots: if p|q then reduces to 4k except p=2 and q even, where identically zero gives exactly 2 roots (still ≤2); otherwise actual degree2. Chinese remainders give ≤2^{ω(d)} roots for squarefree d. For d≤K, integer interval [−K,K] has ≤C K/d per residue, so normalized mean of 1_{d|Δ_k}≤C 2^{ω(d)}/d. The weighted total over d≤K therefore ≤C∏_p(1+2 C_5/p^{3/2})<∞.

For d>K simply bound normalized number of k by2. Rankin with θ=1/log y:
 ∑_{d>K} a_d ≤ K^{−θ}∏_{p≤y}(1+C_5 p^{θ−1/2}).
Here p^θ≤e, so log product≤C∑_{p≤y}p^{−1/2}≤C √y/log y (Chebyshev+partial summation) ≤ C log q/(loglog q)². Meanwhile θlog K≥ ε log q/log y≥ c ε log q/loglog q. Hence tail bound tends to zero. This proves (1) without estimates of primes in progressions, short interval K arbitrary fixed power of q, and uniformly composite q. The crucial use of y=(log q/loglog q)^2, not log²q, creates one loglog margin between savings and Rankin loss.

For high T≥q^{2+ε}, ensure integer range K=ceil(C_3 T/q²)≥q^ε (increase C_3 if needed). Then (1) bounds sum of per-k factors by C K, so total nonzero-k count ≤C log²(2q) T²/q³ (as U≈T/q and K≈T/q²). For low T<q^{2+ε}, retain crude E_q but number of nonzero k≤2 C_3 T/q² (floor, no +1; this is zero if C_3T/q²<1). Therefore bound nonzero-k count ≤C log²(2q)E_q(1+T/q)T/q². If any nonzero k occurs, T≥q²/C_3, hence 1+T/q≤C T/q. In all cases bound by C log²(2q) E_q T²/q³. Separate k=0 indispensable. Choose ε=1/2 below.

## 2. Critical weighted orbit sum improves to polylog

At fixed compact lifts z,w, norm/displacement comparisons as in parent §1 give T≈e^{j/2} per radius shell [j,j+1] (multiplicative constant depending compact set). Decompose each shell into k=0 (defined by representative congruent I, trace 2+q²k), and nonzero k. Count k=0 inside radius j+1 ≤C log² q(1+e^{j/2}/q), total weighted exp(−j/2) sum over j≤2R+1 ≤C log² q(1+R/q). For nonzero k, if T<q^{5/2}, weighted shell count ≤C log² q E_q e^{j/2}/q³. Geometric sum to this threshold ≤C log² q E_q q^{−1/2}=o(1), since E_q=q^{o(1)}. For T≥q^{5/2}, weighted count ≤C log² q e^{j/2}/q³, sum to j≤2R+1 ≤C log² q e^R/q³≤C log² q. Thus for z,w in compact K,
 ∑_{γ:d(z,γw)≤2R} e^{−d(z,γw)/2}≤C_K log²(2q).                  (2)
This is a weighted bound precisely at critical scale; no global lattice asymptotic or arbitrary radius claim. Compact z,w ensure original Frobenius T upper bound C_K q³ so all earlier constants apply.

## 3. Spectral consequence and uniform thick-base starts

Use the same exact midpoint overlap estimate parent §2: ball averaging B_R has squared kernel K_R(z,w)≤C e^{−R−d/2}1_{d≤2R}. Unfold quotient sum and integrate f_q supported within δ-ball above compact K. From (2),
 ||B_R f_q||²₂≤C log²(2q)/V_q.
 
Complementary spherical parameters s≥s_*=1/4 by classical Selberg3/16; ball multiplier β_R≥e^{−sR}; sphere uniform bound C(r+1)e^{−sr}; tempered bound C(r+1)e^{−r/2}. Constant removed. Exactly parent §3 then gives
 V_q||A_r f_q−1/V_q||²₂≤ C(r+1)²[log²(2q)e^{−2s_*(r−R)}+e^{−(r−R)}||f_q||²₂].
For r≥R+C_6 log R and fixed C_6>8 (e.g. 12), right side tends to0 uniformly because for r≥R+h, polynomial times exponential decreases eventually and log q≈R. (With s_*=1/4 complementary exponent half, prefactor O(R^4), C_6>8.) Tempered requires C_6>2. Thus Cauchy–Schwarz TV→0. Support of A_{R+C_6 logR} f_q contained within quotient radius R+C_6 logR+δ, so stationary outside tiny. Absorb δ into slightly larger C.

Uniform over initial points projecting to base thick part of injectivity radius≥r0: that thick part is compact, represented by lifts in compact subset K⊂H (standard fundamental domain truncated at bounded cusp height). By normality Γ_q⊲PSL2(Z), moving any starting lift by a modular element changes its image by a quotient isometry, preserves stationary law and mixing/distance. Thus choose all lifts in K. The δ-ball embedded uniformly by base injectivity≥r0. All constants in norm/displacement count and overlap are uniform there. A single fixed lift at an elliptic base point can also be handled as in parent (upstairs groups torsionfree; discreteness) if desired. Lower distance tail is ball volume/V_q. This proves the literal GK stronger upper distance statement in its modular scope.

The parent exact Gaussian cutoff proof now uses this improved O(log R) radial mixing gap. Same fixed-point start or uniformly thick starts; smoothing universal fixed-time heat uniform by homogeneity. No need change CLT. This second average is a strictly stronger result than parent and can be integrated into final unified paper.

## Prior guard
Parent credits Golubev–Kamber, Sarnak–Xue, classical spherical calculus, Selberg gap and hyperbolic radial law, and checks direct source/book. This addendum's sharper question explicitly appears in GK Remark8.4 and introduction; their stronger cited density estimates may have been improved since. Need direct specialist search on improved logarithmic density/SX counting and exact all-level distance before novelty. No first ratio cutoff or first arithmetic counting claim. No public edits.

[Audit 1](Audit-LogLog-Energy.md) · [Audit 2](Audit-LogLog-Prior.md).