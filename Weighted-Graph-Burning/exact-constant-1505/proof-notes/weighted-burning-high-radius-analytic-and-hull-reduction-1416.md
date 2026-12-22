# Analytic high-radius endpoint reduction: unconditional R15, conditional R13/R14

This completes R15 with an elementary analytic proof using Wu–Lu's exact metric cover theorem (arXiv:2608.18967v1 Thm1.3), and proves R13 and R14 assuming all smaller endpoint inequalities R_j. It also proves the uniform rooted small-tree endpoint for all k≥10, and gives a finite small-hull criterion for intermediate k. No claim full C* until all missing radii established.

Notation: k≥1, λ=16/(15k²), S=Σ_{r=0}^{k−1}p_r, 0≤p0≤...≤p_{k−1}, S>0. It suffices to exhibit for every such price vector a cover of all depth≥k−1 targets in rooted H of order m at cost≤λmS. Nonnegative unordered prices reduce by enlarging radii with cheapest nested price; finite convex separation as 1333.

## 1. Improved uniform small-tree lemma for k≥10
For k≤m≤2k−1 let t=m−k, L=m−1, R=k−1/2, and h=diam(I)/2 for target set I (singleton h=0; empty trivial). The root-to-two-target paths yield h≤t and h≤L/2 as in 1338. Apply Wu–Lu to full metric H at scale h if h>0, give its random cover law total mass λm h²/L, then add single-ball cover law at target hull center with radius s∈[h,R] and density λm ds. Combined law has expected radius measure bounded by λm ds on [0,R] and total mass λm(h²/L+R−h). It is at least1 since
 m(h²/L+R−h) ≥ k²−m/2+t²/(m−1)
 = k² + (m−1)/2−2(k−1)−1/2+(k−1)²/(m−1)
 ≥ k²−(2−√2)(k−1)−1/2 ≥15k²/16.
The last inequality holds at k=10 and improves thereafter (loss linear, RHS gap quadratic); e.g. 2−√2<3/5, so loss≤(3/5)(k−1)+1/2<3k/5≤k²/16 for k≥10. Normalize law to probability; rounding centers to nearest vertex and radii floor(s+1/2) maps each unit interval to corresponding discrete r, upper endpoint R has zero mass. Expected count per radius ≤λm. For m<k no targets. This strengthens 1338's small-size range from k≥16 to k≥10.

## 2. Metric weighted-price cutoff for complete covers
For any m-piece with m≥2k, length m−1≥2R. Wu–Lu random cover at R=k−1/2 and nearest-vertex rounding gives expected price ≤ (m−1)(S−p0/2)/R², because the first radius interval has length 1/2, all other intervals length1. Thus there is a complete cover at cost≤λmS if
 (1−1/m)(1−λx/2) ≤ C, where x=p0/(λS), C=λR².
Put X=2(1−C)/λ. If x≥X, all m≥2k pass, and §1 handles smaller rooted trees for k≥10. If x≤1 singleton cover passes all trees. Otherwise 1<x<X and complete cover passes whenever
 m≤U(x)=(2−λx)/(λ(X−x)).
Note U increasing, and U−1=2C/[λ(X−x)].

## 3. Unconditional R15
Here X=11/8 and U(1)=3367/3=1122 1/3. For 1<x<X repeatedly choose deepest rooted subtree of size≥30; all child subtrees have b≤29. If piece m≤U, §2 completely covers it. Otherwise root radius14 covers all vertices of depth≤14. Each child branch remaining targets have depth≥14 relative to child, hence at most max(0,b−14)≤15b/29 vertices, cover by singletons. Residual price per child ≤(11/8)(15/29)λbS=165λbS/232. Root price ≤S= (3375/16)λS, so total piece cost ≤λS[3375/16+165(m−1)/232]≤λmS for m>3367/3 (check substituting threshold, positive coefficient 67/232). Remove entire piece, continue. Remainder size≤29 is covered by §1 for original rooted targets. Every removed piece complete, so no boundary loss. This proves R15 without assuming smaller R_j.

## 4. General prefix and adaptive root-piece reduction
Assume all R_j for j<k. If any prefix sum S_j=Σ_{r<j}p_r≤(j/k)²S, then split original root tree at depth k−j: targets lie in distinct descendant rooted subtrees with their local depth≥j−1. Apply R_j price bound separately, sum orders≤m. Thus R_k at this p. In remaining prices, S_j≥j² S/k² for each j<k, so monotonicity gives
 p_r≤(S−S_r)/(k−r)≤(k+r)S/k², for all r=0..k−1.
For r=0 use S_0=0 (p0≤S/k). In λS units p_{k−1}≤P=15(2k−1)/16.

Also if any p_r≤λ(r+1)S, choose threshold ceil(p_r/(λS))≤r+1; if p_r=0 free cover. Deepest subtree of size≥threshold has height≤r (children sizes≤threshold−1), one root ball radius r covers all at allowed cost. Remove and repeat; leftover order<threshold≤k has no rooted targets. Therefore remaining prices satisfy p_r≥λ(r+1)S.

For fixed threshold q=ceil(p_{k−1}/(λS)), which is ≤ceil(P) and ≥k+1 in hard prices, deepest subtree of size≥q has children of size b≤q−1. If m<2k, whole piece radius≤k−1 (diam≤m−1≤2k−2) covers cheaply by q definition; if m≥2k and m≤U pass by §2. Otherwise use root radius k−1 and cover remaining targets of each child (depth≥k−1 relative child), so only branches b≥k matter.

Let Pbar=min(q,P), upper bound on root price in λS units. Suppose for each such b the residual target cover costs ≤β_max(x) λbS, where
 β_max(x)=1−(Pbar−1)λ(X−x)/(2C).
Then at m>U, total price ≤λS[Pbar+β_max(m−1)]≤λmS, since (1−β_max)(U−1)=Pbar−1. Delete whole piece and repeat. Remainder size<q≤2k−1 is handled by §1 for k≥10. Thus this branch inequality suffices for R_k for each price interval q−1≤p_top/(λS)≤q (when equality choose actual ceiling, or threshold q still affordable if p_top≤qλS; boundary handled by adjacent intervals).

## 5. Elementary branch diameter/count inequality suffices k13 and k14
Let rooted branch of order b=k+t≤ceil(P)−1, with s≥1 targets depth≥k−1. Then s≤t+1 (at least k−1 nontarget ancestors on any target path). If s≥2 choose diameter-achieving targets x,y with LCA depth d. If d≤k−2, their root path union contains 2k−3−d non-target vertices, whence d≥k−3−t+s. Their distance ≤b−1−d≤2t+2−s. If d≥k−1, distance ≤t≤2t+2−s. Thus a ball of discrete radius r≤t+1−floor(s/2)≤k−1 covers all targets. For s=1 take radius0. Using prefix bound p_r≤(15/16)(k+r)λS, and singleton cover, residual density relative to λbS is at most
 β=min(a x,B), a=s/b, B=15(b+1−floor(s/2))/(16b) for s≥2; B=15k/(16b) for s=1.
We may use root bound Pbar=P and fixed threshold ceil(P) (its subtree <2k case still covers radius k−1 since m≥ceil(P)≥p_top/(λS)). It remains to prove
 2C(1−min(a x,B))−(P−1)λ(X−x)≥0 for 1≤x≤X.
This is max of two affine functions, so minimum at x=1, X, or B/a in interval. Exact rational finite arithmetic over b=k..ceil(P)−1 and s=1..b−k+1 gives:
 k13, X=35/8, P=375/16, bmax23, 164 endpoint checks, minimum 7471/359632>0 (b19,s7,x255/112).
 k14, X=3, P=405/16, bmax25, 179 checks, minimum 12731/54880>0 (b20,s7,x135/56).
 k15, X=11/8, P=435/16,bmax27, 182 checks, minimum 61393/91125>0 (b27,s13,x11/8), though §3 independent.
These tiny exact checks can be reproduced by the explicit formula (or checker). Therefore R13 and R14 follow once smaller R_j established. This is not yet a complete proof if R8..R12 open.

## 6. Finite target-hull criterion for remaining k≥10
For b≤q−1 and nonempty target set, replace branch by its target hull (minimal subtree containing all targets), centered at their common LCA (root of hull). Projection of any center outside hull onto hull cannot increase distances to targets, so it suffices to cover inside hull. Let j=max(0,k−1−depth(LCA)). In hull targets precisely vertices at depth≥j, all leaves are targets, and if j>0 root has ≥2 children. If hull order n, then b≥n+k−1−j (for j=0 LCA depth≥k−1). Set bmin=n+k−1−j. If s≥1 then j≤(q−1)−k, because n≥2j+1 for j>0. Thus enumerate n≤q−k+j, j=0..q−1−k. Cover cost threshold λ bmin S β_max stronger than actual b, since β_max positive (as in k≥10 cases). Every such hull comes from minimal branch by appending stem, so a finite exact rooted shape enumeration suffices for branch inequality. For exact LP price test, put Q=15k²,D=4(2k−1)²,Z=16(Pbar−1) integer. Desired residual cost≤λ b S β_max is homogeneous cap with denominator 2QD and coefficients 2b[16D−Z(Q−D)] on each p_r plus b Z Q on p0. Use exact DP of 1357 to find minimum cost profile; test all hard price region (prefix, low-price thresholds, q interval, metric-invalid) by retaining price cone where each previously found profile cost is ≥cap. At strict interior price (LP max positive common slack) if profile price≤cap add its halfspace; if no strict interior remains, no strict bad price in the original open hard region. Exact LP primal and dual certificates and all integer operations verified. Boundaries of hard region solved by earlier analytic alternatives or continuity across q intervals; no need a price cone vertex enumeration. Actual successes/failures reported separately.

Independent audit requested; this proof is separate from full Yu C* question. Primary Wu–Lu Thm1.3 and rounding (1338), Yu arXiv:2612.24508v1 Q5.1. No external peer review claimed.
## 7. R12 finite certificate completed
Standalone weighted-burning-adaptive-target-hull-checker-1416.js. Invoke node ...js 12. Uses exact BigInt fraction-free primal simplex on nonnegative difference variables y_i=(k−i)(p_i−p_{i−1}), p_{−1}=0, constrained Σ y≤1. All homogeneous price inequalities transform to integer lines by multiplying by lcm(1,...,k). To find STRICT interior, add variable t≥0 and constraints each transformed line ≥t, y_i≥t; maximize t. At optimum independently verify exact primal solution and exact dual feasibility (nonbasic slack reduced cost gives dual multiplier, basic slack dual 0), equal objectives. Hence t=0 certifies no strict interior. All price cone coefficients and profile thresholds exact. Origin feasible, no phase I. Bland pivot and explicit iteration bound. Every claimed optimum has an exact rational primal/dual certificate, irrespective of solver implementation.

For each q=k+1,...,ceil(P) (earlier cheap top condition handles q≤k), add q−1≤p_top/(λS)≤q, all prefix lower bounds, all p_r≥λ(r+1)S and metric-invalid x≤X. If any of these fail, one of prior analytic cases applies (or neighboring q). For each finite hull shape target count s and exact radius h, first insert singleton and one-ball cover profiles' cost≥cap constraints into the bad-price cone. Then while strict interior exists, solve hull minimum DP exactly at interior p. A profile costing≤cap adds additional cost≥cap halfspace; if profile strictly >cap, reject criterion. If profile identically equal cap or strict interior impossible, pass. Any true bad price with strict hard inequalities must lie in strict interior of all accumulated cost≥cap lines (unless identical zero, which already proves pass), because it strictly exceeds cap for every profile. True bad prices on q boundaries are handled by continuity in one neighboring q interval or by prior analytic boundary cases. All tested prices are strict in all hard inequalities.

Canonical hull generation: gen(n,j) all unordered rooted trees of order n whose minimum leaf depth is at least j, recursive child multisets with threshold max(j−1,0), unique stable IDs. Filter j>0 requires root at least two children, since hull root LCA; compute target count and exact diameter via finite distances; b=n+k−1−j. Enumerate j=0..q−1−k, n≤q−k+j. This covers every minimal hull for charged branch size≤q−1. Root hull order1 and j0 included. Cost cap threshold positive for k12 (C near1 and β_max>0 on x≥1), so using b_min gives stronger bound. All geometry and DP counts exact.

Completed Node.js 12 run:
q=13: checked1 lpCalls1 maxCuts0 quick1 types1
q=14: checked3 lpCalls3 maxCuts0 quick3 types4
q=15: checked8 lpCalls8 maxCuts0 quick8 types13
q=16: checked20 lpCalls20 maxCuts0 quick20 types40
q=17: checked51 lpCalls53 maxCuts1 quick49 types126
q=18: checked129 lpCalls147 maxCuts1 quick111 types382
q=19: checked333 lpCalls374 maxCuts2 quick297 types1172
q=20: checked866 lpCalls1064 maxCuts2 quick681 types3536
q=21: checked2278 lpCalls2775 maxCuts3 quick1863 types10649
q=22: checked6039 lpCalls6852 maxCuts3 quick5357 types31847
All PASS. Thus R12 follows if R_j for j<12 established; then analytic R13,R14 and independent R15 complete k≥12. For comparison, same stronger residual bound FAILS at k11 q14 (root hull 4 vertices, j1, b13, s3, h2, optimal singleton cost) and k10 q12 (root hull 2 vertices,j0,b11,s2,h1). These are not counterexamples to R_k, only insufficient local bound. No claim these smaller k solved by this method.

## 8. Small hull proof improved to ALL k≥8
In §1 use actual target hull length L' instead of full tree L. Let d be LCA depth of all targets. If LCA target then d≥k−1; otherwise at least two branches from LCA reach depth k−1, so m−1≥d+2(k−1−d)=2k−2−d, giving d≥k−1−t. Hence L'≤m−1−d≤2t and hull metric radius h≤L'/2≤t. Apply Wu–Lu on the hull itself at scale h when h>0. The same two-law mixture now has total mass ≥λm(h²/L'+R−h)≥λ(k+t)(k−1/2−t/2)≥λ(k²−k/2)≥1 for k≥8. The quadratic in t is concave on [0,k−1], endpoints equal. Singleton h=0 also passes (m≥k). Thus uniform R_k for rooted order≤2k−1 holds for every k≥8. Strict slack for 1≤t≤k−2: mass≥λ(k²−k/2+(k−2)/2), so improved cap can be decreased by this factor. E.g. k8,9 mass≥1.04 in this interior range. This strengthened proof does not rely on k≥10.

## 9. Irreducible stem and hull constraints: R10 and R11 completed
The local residual condition of §6 need only hold for children of a deepest large piece when no one-ball-cheap rooted subtree remains anywhere. First repeatedly remove any nonempty rooted subtree having complete cover by one graph ball with price ≤λ·size·S. Then if any remaining subtree size≥q, choose deepest as §4. Every child and every descendant subtree therein is one-ball-irreducible, yielding extra necessary price constraints in the branch residual test.

For actual child order b, hull n, threshold j, its known ancestor stem length d0=k−1−j (actual stem length d≥d0, equality if LCA non-target). Thus E=b−(n+d0)≥0 bounds all extra vertices outside this minimal stem+hull skeleton. Enumerate every b from n+d0 through q−1 (cannot merely test smallest b after adding irreducibility constraints). For each r=1,...,d0, the suffix stem with r ancestors and whole hull has c=n+r known vertices, and skeleton diameter max(hull diameter,hull height+r). Actual descendant subtree at this ancestor has size≥c and at most E extra vertices, so diameter at most skeleton diameter+E (each added tree vertex increases diameter at most1). Its one-ball cover radius R0=ceil((skeleton diameter+E)/2)≤k−1. If p_R0≤λcS, this actual descendant subtree would be cheap and removable, contradiction. Hence necessary p_R0≥λcS, strict in genuinely irreducible case. Likewise for each rooted subtree of target hull, known c, diameter D0: extra ≤E if root vertex non-target, exactly0 if root target (all descendants target and belong hull). Add price lower bound p_ceil((D0+extra)/2)≥λcS. Include full child bound p_ceil((b−1)/2)≥λbS. All are exact homogeneous linear constraints. These strengthen price region but cannot exclude any truly irreducible child, and the pruning algorithm may always remove cheap rooted subtrees first. This is the structural repair of earlier local branch counterexamples.

Standalone exact checker weighted-burning-irreducible-stem-hull-checker-1422.js, same certified exact LP and finite hull method. Output:
k11 q12: checked1 lpCalls1 maxCuts0 quick1 types1
q13: checked4 lpCalls4 maxCuts0 quick4 types4
q14: checked12 lpCalls12 maxCuts0 quick12 types13
q15: checked32 lpCalls32 maxCuts0 quick32 types40
q16: checked83 lpCalls83 maxCuts0 quick83 types126
q17: checked212 lpCalls212 maxCuts0 quick212 types382
q18: checked545 lpCalls545 maxCuts0 quick545 types1172
q19: checked1411 lpCalls1411 maxCuts0 quick1411 types3536
q20: checked3689 lpCalls3689 maxCuts0 quick3689 types10649
All PASS.
k10 q11: checked1 lpCalls1 maxCuts0 quick1 types1
q12: checked4 lpCalls4 maxCuts0 quick4 types4
q13: checked12 lpCalls13 maxCuts1 quick11 types13
q14: checked32 lpCalls33 maxCuts1 quick31 types40
q15: checked83 lpCalls84 maxCuts1 quick82 types126
q16: checked212 lpCalls213 maxCuts1 quick211 types382
q17: checked545 lpCalls548 maxCuts1 quick542 types1172
q18: checked1411 lpCalls1413 maxCuts1 quick1409 types3536
All PASS. Thus R10, R11 conditional on all smaller R_j are complete. R8,9 same coarse root price bound fails local branch inequality at q10 and q11 respectively; no actual R_k counterexample. Continue sharper metric cutoff.
