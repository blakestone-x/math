# Half-ratio boundary and a third winning convergent

Dec 18, 2026. Companion to [3810](../exact-two-convergent-rotation-cutoff-3810/theorem.md), independently cold audited. Definitions M_d, p,q,Q,k, r, δ,L,A,σ and H_n are those of 3810. Set H=max(floor(k/2)+1,k−(q−r)+2). Assume standard successive nearest-integer convergents and r≥2.

**Theorem.** If N' = max(M_q,M_r,M_p) and H_{N'}(σ)≥H, then the exact eventual translation-rigidity cutoff is N'. In some infinite families of varying irrational slopes with p/q→1/2, M_p is strictly larger than both other scales: the third candidate is essential even for k=q. Conversely for every fixed irrational slope, along q→∞, p/q→1/2, k=q+s with fixed integer s≥0 and a/q→c>0 (where Q=aq+p), the original dual formula R=max(M_q,M_r) holds eventually. This includes both sides and equality of the sharp normalized crossover.

## Transfer and exact arc thresholds

For the first result the lower witness lemma of 3810 applies separately to each of d=q,r,p. Its collision upper proof needs only n≥M_q,M_r and H_n(σ)≥H, not that the starting ambient size equals one of those two scales. By nesting, the assumed guard persists for n≥N'. This proves the claimed exact threshold.

For later use, at any convergent denominator d with successor S, set β=||Sθ||/||dθ|| and J_i=iS+ceil(iβ)d for i≠0. The exact generic length-||dθ|| arc occupancy satisfies
\[
 H_n(\|d\theta\|)\ge j\quad\Longleftrightarrow\quad
       n\ge j S+\lceil j\beta\rceil d
 \qquad(j\ge2,\ n\ge d).
\]
This is the occupancy formula proved in the golden appendix of 3810: just after a left exit z the right endpoint receives z+d if in range; the strict interior offsets are exactly J_i. When z+d is in range, fewer than j total would force some missing negative J_−t and positive J_(j−t), contrary to n≥jS+ceil(jβ)d≥ their difference. When z+d is out of range, no positive J step fits, and j labels fit exactly when z+J_−j≥1. The worst such z is n−d+1, giving the threshold d−J_−j=jS+ceil(jβ)d. This also proves failure below the threshold by testing that exit.

## Fixed slope at the half-ratio boundary

With k=q+s and p/q→1/2, A=0 eventually, so σ=δ. Let B=Hq+ceil(H L/δ)p be the exact guarded size by the occupancy formula with d=p, S=q.

If p<q/2, then r=p and put m=k−p+2. Since p<q/2 and s≥0, H≤m−1 (each of its two constituent terms is at most m−1). Because M_p≥mq+(ceil(m L/δ)−1)p, we have M_r=M_p≥B+q−p. Thus the original dual guard holds.

If p>q/2, put t=2p−q=p−r and m_r=k−r+2=p+s+2. The successor to r is p, and ||rθ||=δ+L. Therefore in the short-arc formula
\[
 M_r=m_rq-(u+\epsilon)r,\qquad
 u=\lfloor m_r L/(\delta+L)\rfloor,\quad \epsilon\in\{0,1\}.
\]
Indeed its angular ratio is δ/(δ+L), so the correction is ceil(m_r δ/(δ+L))−ε=m_r−u−ε, where ε=1 is the fractional record case. Hence the original dual guard holds whenever either M_q≥B or
\[
 (m_r-H)q\ \ge\ \lceil H L/\delta\rceil p+(u+\epsilon)r.
\]
Here m_r−H=min(t,ceil((t+s)/2)+1). When a/q→c>0 both rounded coefficients on the right remain bounded (L/δ=1/(a+||Qθ||/L)). Thus t→∞ suffices. For a fixed irrational slope with p/q→1/2 and p>q/2, eventually q=p+r and p=r+t are both coefficient-one steps, since p/r→1, so t itself is the preceding convergent denominator and tends to infinity. Together with the earlier case, this proves the fixed-slope exact formula. In varying slopes it also covers t→∞. No assertion of exactness is made for arbitrary bounded t when neither dual nor three-scale guard holds.

## An infinite family with a genuinely third winning scale

For each large integer u let
\[
 \theta_u=[0;u,1,1,\lfloor(2u+1)/5\rfloor,1,1,\ldots].
\]
The relevant denominators are r=u, p=u+1, q=2u+1, Q=aq+p, a=floor(q/5). Put k=q. Then A=0, H=u+2=m_p, and β=L/δ=1/(a+\alpha), where \alpha=(\sqrt5-1)/2. Consequently m_p β→5/2. For all large u the ceiling is 3 and its fractional part is near 1/2, hence not a record minimum (the first fraction β tends to zero). Thus
\[
 M_p=(u+2)q+3p=B.
\]
The exact H-arc occupancy already holds at M_p.

At r the ratio is 1−1/(a+\alpha+1), and m_r=u+3. Its product with m_r has fractional part tending to 1/2 and ceiling m_r−2, since m_r/(a+\alpha+1)→5/2. It is not a record either: a prior positive index close to 3(a+\alpha+1)/4 has fractional part tending to 1/4 and is less than m_r. It follows that
\[
 M_r=(u+3)q-2u,\qquad M_p-M_r=3u+2.
\]
Meanwhile M_q=2Q+q, which is asymptotic to (2/5)q², while M_p is asymptotic to q²/2. Thus the three-scale theorem yields the exact finite threshold M_p, strictly larger than both dual candidates, for every sufficiently large u. Here p/q→1/2 and a/q→1/5. This family varies the slope; it does not contradict the fixed-slope result above.

An exact quadratic-field fixture with u=20 gives (p,q,Q,k)=(21,41,349,41), (M_q,M_r,M_p)=(739,903,965). The companion checker finds generic minimum H_965(δ)=22, the required H, and constructs a nontranslation collision at 964 by swapping ranks along p with exactly 41 deletions. This is not exhaustive enumeration of all deletion sets; the upper bound is the symbolic argument.

Run [the exact checker](third-winner-check.cjs) for the earlier gate and witness; see [the main theorem](theorem.md) for the full bounded-imbalance regime.
