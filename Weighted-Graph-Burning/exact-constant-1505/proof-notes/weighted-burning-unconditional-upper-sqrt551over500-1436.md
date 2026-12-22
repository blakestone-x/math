# Unconditional improved Yu constant upper bound sqrt(551/500) < 1.05

Even if exact R8 remains computationally unresolved, earlier R1..R7 complete and analytic high-radius method imply the unconditional asymptotic bound
 4/√15 ≤ C* ≤ √(551/500) = 1.049761877... .
This is not the claimed exact lower constant; gap remains ~0.01697 (1.64% above lower). It improves Yu's stated asymptotic upper (~1.2153) substantially. Uses independently audited earlier rooted endpoint reduction 1333, small hull 1416 §8, R1..R7 proof; new exact arithmetic below.

Let a=551/500, a0=16/15. Define R_k(a) same as R_k but uniform count cap a m/k². For k≤7 already R_k(a0) and a>a0. Prove all k≥8 by induction, using stronger known a0 on lower j≤7 and a otherwise. Put λ=a/k², S=Σ prices, C=λ(k−1/2)², x=p0/(λS), X=2(1−C)/λ. Small trees order≤2k−1 are already R_k(a0) by 1416 §8 (all k≥8). For larger trees, metric price cover from 1416 §2 gives complete cover whenever x≥X, or m≤U(x)=1+2C/[λ(X−x)] in hard case 1<x<X. Singleton cover if x≤1. For k≥10, X=2k²/a−2(k−1/2)²≤1: at k10 X=1089/1102≈.9882<1, and polynomial strictly decreases for k≥10. Thus all R_k(a) k≥10 follow directly (no induction dependency beyond small hull lemma).

For k=8,9, the prefix split argument of 1333/1416 applies with known coefficient a_j=a0 for j≤7 and a otherwise. If S_j≤λ j²/a_j·S then rooted cover via R_j(a_j) on depth k−j descendant subtrees. Else for every r<k, price normalized bound
 p_r/(λS) ≤ B_r := [k²/a−r²/a_r]/(k−r)
using prefix S_r lower and monotonic tail; r=0 use r²=0. Thus root price normalized Pactual≤P=B_{k−1}. If p_top≤k λS, greedy deepest threshold ceil(Pactual)≤k all chunks cover by radius k−1, remaining root order<k target empty. Otherwise choose q=ceil(Pactual), k+1≤q≤ceil(P); deepest subtree threshold q, every child b≤q−1. Complete piece m<2k fits top radius at cost≤λ mS. For m≥2k and m≤U metric cover works.

For m>U, cover piece root by radius k−1, then each child branch of size b≥k has residual targets depth≥k−1 local, number s≤b−k+1 and diameter≤2(b−k)+2−s (1416 §5). Thus one ball radius r=b−k+1−floor(s/2) if s≥2, r=0 if singleton, covers them. Residual density relative to λ bS ≤β=min((s/b)x, B_r/b). Root price bound Pbar=min(q,P). It suffices
 2C(1−β)−(Pbar−1)λ(X−x)≥0
for every such q,b,s and 1≤x≤X, since then root surcharge paid by residual deficit, exactly as 1416 §4. This max of two affine functions has minimum at x=1, X or B_r/s (since (s/b)x=B_r/b at x=B_r/s), if inside interval. Exact rational finite arithmetic using explicit formula:
k8: X=4025/1102,P=107015/8816,ceilP13, 80 endpoint checks, minimum 334296327/22568960000>0 at q13,b12,s5,x87523/44080.
k9: X=2761/1102,P=8500/551,ceilP16, 182 checks, minimum 4826223439/18566496000>0 at q16,b13,s5,x38241/17632.
Every gap positive; remove whole piece, repeat until rooted remainder size<q≤2k−1, use small-hull lemma. Thus R8(a), R9(a) and all higher R_k(a) proved. No dependence on exact R8(a0) or R9(a0).

Finally adapt 1333 endpoint price interpolation with C'=√a in place of C0. For each q sector, trial τ0=C'√ρ, weighted capacity cost concave in ρ on admissible interval [a/(q+1)²,a/q²], endpoints covered by R_{q+1}(a) and R_q(a). For q1, the interval truncated by τ0≤1 is [a/4,1/a]; capacity cost at the upper endpoint equals p0/a+p1(1−1/a)≥p0 for ordered prices, covered by singleton bound R1. q0 trivial. Same separator/rounding argument 1330/1333 yields C*≤C' by M→∞. Small ρ regime already bounded above by a constant below C0 using Yu/Masinan as cited; whenever τ0≥1, the trivial n-round strategy gives ratio≤1/√ρ≤C'. No reliance on exact R8 computational run.

Exact tiny arithmetic checker weighted-burning-upper-551over500-checker-1436.js. Fresh audit requested. This is an unconditional fallback upper bound, not a solution of equality question.