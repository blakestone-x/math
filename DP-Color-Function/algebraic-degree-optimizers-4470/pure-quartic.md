# Quintic optimizer: first nonrational coefficient can generate a non-Galois pure quartic field

**Theorem (independently internally audited).** There is a finite connected simple graph of clique π1=C6 whose ordinary DP-color normalized count on multiples6 has rational asymptotic coefficients through rank59 and first nonrational coefficient at rank60 generating Q(4th-root 2). More generally any positive rational D<1 of degree-four fourth root gives Q(D^(1/4)) as coefficient field. This goes beyond multiquadratic [the multiquadratic theorem](multiquadratic.md) and cubic-field [the quartic optimizer](pure-cubic.md).

Use exact exhaustive disjoint face marks a,b and balanced modules of odd L=13,d0=12 from [the quartic optimizer](pure-cubic.md). Put X=δ_a−r, λ=D0/C0~−t^12. A hub of k modules at identified marks with signs σ_i has normalized action factor E∏(1+σ_i λ X)=1+Σ e_j(σ)λ^j μ_j, where μ_j=E X^j=r(1−r)^j+(1−r)(−r)^j, μ1=0. Each degree j≥2 has top coefficient (−1)^(j−1)(j−1). Exact conditional factor proven [the quartic optimizer](pure-cubic.md); no path shift here initially.

## 1. Quintic seed with exact quartic top cancellation

Take one 9-arm hub with sign counts 3 positive,6 negative; sign polynomial (1+x)^3(1−x)^6=(1−x)^3(1−x²)^3 has e2=0,e3=+8,e4=−6,e5=−6. Take four more hubs each with 3 positive,1 negative, so e2=0,e3=−2,e4=−1 and no e5. All arms same λ. Because first variable term of each bracket at λ³, log squares start λ⁶; aggregate log through rank60 (=5d0) is
 −10 λ⁴ μ4 −6 λ⁵ μ5,
cubic terms cancel identically, not just leading t-coefficient.

Now use opposite-pair product gadget from [the quartic optimizer](pure-cubic.md) at path length zero: two balanced marked modules joined by identifying marks have normalized factor 1+λ² Cov, same-mark covariance μ2=r(1−r), opposite mark −μ2. One of each gives product 1−λ⁴ μ2², log through rank60 =−λ⁴ μ2² (square starts λ⁸). Add 30 such products. Total normalized log through rank60 becomes
 λ⁴(−10 μ4−30 μ2²)−6λ⁵ μ5 = −10λ⁴ μ2−6λ⁵ μ5,
using exact identity μ4=r(1−r)^4+(1−r)r^4=μ2−3μ2². Thus all degree≥3 terms at rank<60 absent, and only a quadratic residual at ranks≥48. At rank60 quintic top coefficient +24 because λ leading−t^12 and μ5 top coefficient+4. This exact cancellation avoids the obstacle of aligning quartic helper at every rank: all quartic terms vanish identically in λ, not merely at initial coefficient.

## 2. Tune all lower degrees

For each rank k=48,...,59, cancel the residual quadratic/linear using ordinary pair helper with path length k−24 and unary cycle length k+1, with integer scaling to match rational coefficient denominators. They start exactly rank k and introduce no degree≥3 through rank60 (pair bracket degree2, log square ≥96; unary higher powers start ≥96 for quadratic).

At rank60 cancel quartic and cubic terms using both signs of exact-rank helpers:
- positive quartic: two four-arm hubs of opposite sign patterns (+++−) and (---+) each arm path length3, so λ_3 first rank15, log quartic first60, positive top coefficient6.
- negative quartic: opposite-pair product with connecting path length6, each pair first rank2d0+6=30, product first60 with negative quartic top coefficient−1.
- either cubic sign: single four-arm hub (+++−) or all-flipped, each arm path length8, giving λ_8 first rank20, log first cubic rank60, top coefficient±4.
These helpers have no earlier variable term, by exact symmetric/covariance cancellation [the quartic optimizer](pure-cubic.md). Then pair/unary at rank60 adjust quadratic and linear. Choose final coefficient C(r⁵−5D r) with C>0 and desired rational D∈(0,1), using common integer scaling to clear all ratios and target denominators; quintic unchanged except positive scaling (no helper introduces quintic at rank60). This is finite effective tuning.

## 3. Realize and minimize

As [the quartic optimizer](pure-cubic.md), stage separate c4 even test, rank6 balanced odd7 score for C6 marks a=g³,b=g²,c=g^5 before any optimizer's nonnull cycles (L13). Long bridges >60, long generator loops, collar cutoff60, finite-group linear repair guarantee exact minimizing actions. On q multiples6 rank-gap tests force c-fixed zero and exhaustive disjoint a,b profiles; pure orbit types sizes3,2 approach any r grid. All coefficient conditions above apply on face. Uniform remainder and grid approximation give first irregular rank60 from minimum of C(r⁵−5D r), achieved r=D^(1/4), value −4C D^(5/4). Choose D=1/2, fourth root generates Q(4th-root 2), degree4 (X^4−2 Eisenstein at2) and not multiquadratic since not Galois. Lower coefficients rational; normalized ordinary count same first irrational part plus rational shift.

Independent cold audit passed sign expansions, exact opposite-pair cancellation, residual rank tuning, staged minimization and field generation. The elementary identity μ4=μ2−3μ2² and all-q conditional hub formulas are key. No general any-degree theorem yet.
