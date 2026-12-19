# Exact three-scale cutoff in the high-ratio next-one rotation corridor

December 19, 2026 UTC. Independently cold-audited. Pure orbit pattern combinatorics. Use the notation and denominator-wise endpoint lemma of [3810](https://github.com/blakestone-x/math/blob/72169e19e9ed8060673f59c95187fe50e7e76634/A374411/exact-two-convergent-rotation-cutoff-3810/theorem.md) and generic arc occupancy from [3819](https://github.com/blakestone-x/math/blob/72169e19e9ed8060673f59c95187fe50e7e76634/A374411/full-half-ratio-three-convergent-3819/theorem.md). See [3825](https://github.com/blakestone-x/math/tree/823a3404c56dbe342dfc1f070e28b0de7b22409e/A374411/finite-three-scale-middle-rotation-cutoff-3825) and [3832](https://github.com/blakestone-x/math/tree/823a3404c56dbe342dfc1f070e28b0de7b22409e/A374411/high-ratio-two-scale-cutoff-3832) for adjacent finite corridors. [OEIS A374411](https://oeis.org/A374411) is context, not a source for the theorem.

**Theorem.** Let r,p,q,Q be strictly increasing consecutive convergent denominators with nearest-integer errors, where r=q−p≥2, p>2r and Q=q+p. For k=q+s with 0≤s<p integer, the exact eventual translation-rigidity cutoff is
\[
R_\theta(k)=N:=\max(M_q,M_p,M_r).
\]
No conclusion is asserted here for r=1 or s≥p.

Here \(R_\theta(k)\) is the least \(N\) for which, for every \(n\ge N\), any equal circular order patterns on subsets of \(\{1,\ldots,n\}\) omitting \(k\) labels differ only by a translation. The pattern sorts the angles \(j\theta\bmod1\) and records their relative numeric ranks in cyclic order. For a convergent denominator \(d\) with successor \(S\), use
\[
L_d=\|d\theta\|,\quad \alpha_d=L_S/L_d,\quad
m_d=k-d+2,\quad J_j^{(d)}=jS+\lceil j\alpha_d\rceil d,\quad
M_d=\max_{1\le j<m_d}(J_{m_d-j}^{(d)}-J_{-j}^{(d)}).
\]
Write \(H_n(a)\) for the minimum occupancy of length-\(a\) arcs whose endpoints are off the ambient orbit.

Write δ=||pθ||, L=||qθ||, β=L/δ, z=1−β, and choose the orientation in which p,q have signed errors −δ,L. The hypothesis Q=p+q gives 1/2<β<1 and ||Qθ||=δ−L. Also L_r=δ+L and δ^{-1}=q+βp. In particular 3δ<1/2, as q≥7. Set m=k−r+2=p+s+2, m_p=s+r+2, m_q=s+2. For each d, the exact occupancy rule is that H_n(L_d)≥j iff n≥J_j^{(d)}, where J_j^{(d)}=jS+ceil(jα_d)d, S is the next convergent and α_d=L_S/L_d. From M_d≥m_d S+(ceil(m_d α_d)−1)d we have M_d>J_{m_d−1}^{(d)} since S>d. Therefore n≥N implies H_n(δ)≥m_p−1, H_n(L)≥m_q−1.

## Hard occupancy gate

Let m=2t+e with e∈{0,1}, and suppose H_N(δ)≤t. Put ε=z/(2−z), α=1/(2−z)=(1+ε)/2. The exact M_r=m p+C_r r has C_r=max over 1≤j<m of ceil((m−j)α)+floor(jα). We have C_r≥t+1: it is at least floor(mα), and if mα<t+1 then frac(mα)=e/2+(t+e/2)ε>ε=frac(2α), so the choice j=2 attains ceil(mα)=t+1. (Here m≥7 and ε∈(0,1/3).) Thus N≥tQ+ep+r. By occupancy N<J_{t+1}^{(p)}=(t+1)Q−floor((t+1)z)p. For e=0 that gives floor((t+1)z)<2; for e=1 it gives floor((t+1)z)<1. Consequently z<2/(t+1) when e=0 and z<1/(t+1) when e=1.

Set g=floor(k/3)+1. If e=0, k=2t+r−2 and t≥r+2 by p+s≥2r+1 and parity; hence g≤t−1. So g z/(1−z)<2 and J_g^{(q)}≤(t−1)Q+2q=tQ+r≤N. If e=1, k=2t+r−1 and t≥r+1, so g≤t. Then g z/(1−z)<1 and J_g^{(q)}≤tQ+q≤N. It follows in both cases that 3H_n(L)>k for all n≥N.

## General collision setup

Assume equal patterns of size n−k at n≥N and write e_i for the displacement at matched numeric rank i. Their range is at most k, as the difference of two monotone omission counts in [0,k]; more explicitly, between any two ranks each omission count increases by [0,k]. Adjacent numeric-rank jumps of magnitude d produce d consecutive deleted labels in whichever subset has the larger numeric jump. In a common cyclic angular order, any difference E of successive displacements is the signed difference of corresponding angular gap lengths modulo one. If the gaps are all ≤3δ, the difference has magnitude <3δ<1/2 and thus is exactly the nearest-integer error of E. Write (E,nearest integer numerator) in the unimodular basis at p,q, giving E=ip+bq with error −iδ+bL. For E>0, i≥1 forces b≤0 since E≤k<p+q, and i≤−1 forces b≥1; negate for E<0. Thus in every nonzero change the error magnitude is |i|δ+|b|L. The larger retained gap has strictly greater length than this error magnitude, and can pay the corresponding disjoint generic arcs for deletion counts. Distinct larger gaps within a subset pay disjoint charges. A run of d≤q consecutive deleted labels intersects any generic δ- or L-arc in at most one label, by convergent separation for numeric differences <q. A nonconstant displacement gives at least one nonzero matched gap difference, by irrationality; since the total angular gap sums agree, each subset must have at least one larger matched gap.

## Finish when H_N(δ)≤t

By the established 3H_n(L)>k every retained gap is ≤3L. Charge each difference at least |i|+|b| generic L-arcs in the larger subset; each subset can pay at most two. Cyclic closure gives p∑i+q∑b=0. The total coefficient norm is ≤4, p≥5 and q≥7, so both sums are zero. Expanding each change in signed unit coordinate steps makes a closed lattice walk of length at most four, with the actual displacement values a subset of its vertices mapped by (i,b)↦ip+bq plus a common shift. Any coordinates along only one axis yield only integer multiples of p (or q); if nonconstant, a numeric run of that step size and a longer gap in the same subset allow the endpoint lemma at the step denominator. A walk using both axes has exactly one positive and one negative unit move per axis. If it has four distinct actual vertices then their p/q rectangle spans p+q>k, impossible. If it has two actual vertices, their difference is p,q,r or p+q up to sign, where p+q is impossible and the others give the corresponding endpoint lemma. If there are three actual noncollinear vertices, they are three corners of a unit axis-aligned square, and up to translation/reflection their displacement values are {0,p,q}; the other numeric possibility spans p+q and is impossible. The isolated 0 forces a numeric jump of at least p in some subset U. With four actual changes, all steps are units, so both signs of the p movement occur and U has gap excess δ. With three actual changes they form the triangle with signed displacements p,r,−q (up to reversal and sign); the two errors of the p and −q steps have the same sign, and the r step the opposite sign. Whichever subset is U, it has excess δ or L_r, and a sufficient numeric run to invoke the endpoint lemma. No nontranslation survives.

## Finish when H_N(δ)>t

Put h=H_N(δ) so 2h>m and 3h>k (since m≥2r+3 and k=m+r−2). Gaps are ≤3δ. Charge each angular change |i| disjoint δ-arcs in the longer subset, each subset paying at most two. Cyclic closure gives ∑i=0 mod q, and since ∑|i|≤4<q actually ∑i=0. Only total costs 0,2,4 occur.

* Cost zero: displacements have one residue mod q. A numeric run of q in one subset (nontranslation) plus a larger matched gap in that subset gives the endpoint lemma at q, because actual displacement span is <2q.
* Cost four with an odd i: cyclically start coefficients at their minimum level; since their positive sum is two, partial levels lie in {0,1,2}. Both parity clusters occur, and the circular numeric distance of the odd residue p mod q from either 0 or 2p mod q is r. Some consecutive numeric ranks cross parity with jump ≥r. Its subset has two charged δ-arcs and a numeric run of r, costing at least 2h+r−2>k.
* Cost four only even: the coefficient changes are +2,−2, yielding two displacement residues at separations 2r and q−2r=p−r. A numeric jump ≥p−r would give a run of p−r labels, fewer than q; cost 2h+p−r−2≥2h+r−2>k. If 2r≥p−r, no numeric changes are left. If 2r<p−r then 4r<q and the only possible nonzero jumps are ±2r; they alternate because the residues cannot be revisited with the same sign, leaving exactly two actual displacement values. A run ≥2r in one subset and a larger gap in that subset give an excess 2L_r (indeed 2L_r=2(1+β)/(q+βp)<2/p<1/2). The endpoint lemma at r accepts this multiple.
* Cost two: exactly one ±1 of each sign, so each subset has one charged δ-arc and the two residues are separated by p or r. If no numeric jump ≥p occurs, then all nonzero jumps are ±r, alternate, and give precisely two actual values and the endpoint lemma at r. If some numeric jump ≥p occurs, fix its subset U and choose a run of p consecutive deleted labels. Its uniquely charged gap has excess δ+jL with 0≤j≤2: for |i|=1 the signs are opposed and only p−jq of absolute value ≤k are possible. For j=0 use the endpoint at p, and for j=1 at r. For j=2, |p−2q|=q+r implies s≥r≥2. Charge disjoint generic δ,L,L arcs within that longer gap. The numeric run intersects each at most once; total deletions ≥p+h+2H_n(L)−3≥p+(s+r+1)+2(s+1)−3=k+2s>k. Thus impossible.

All cases give upper rigidity. The lower bound is supplied by the maximizing denominator's last-size swap from 3810 (n=N−1).

## Exact example with third scale essential

For [0;10,2,1,1,12,1,1,…] with tail all ones, (r,p,q,Q)=(10,21,31,52), k=51, and (M_q,M_r,M_p)=(1206,1133,1622). Run **node check-high-ratio.cjs**. The exact BigInt arithmetic replay verifies the required occupancy gate and the last-size collision in 160 finite windows (21 hard-occupancy cases; chosen maximizing scale q in 45, r in 76, and p in 39). It separately verifies the n=1621 fixture. It is not an exhaustive upper proof; that is the gap argument above.
