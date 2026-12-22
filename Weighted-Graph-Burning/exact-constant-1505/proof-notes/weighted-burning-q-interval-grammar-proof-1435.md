# R8 price-interval grammar checker and optional redundant-clause reduction

Source weighted-burning-q-interval-grammar-checker-1429.js. For q=10..15 fixed, assumes R1..R7 and small rooted R8 (1416 §8). Hard price region contains all p not already resolved by prefix R_j (S_j≤(j/8)^2 S), cheap single-ball deep-pruning (p_r≤λ(r+1)S), and metric-valid case x≥X (large m via Wu–Lu, small m via hull mixture). q interval q−1≤p_top/(λS)≤q. q9 is also hard interval; final hybrid 1428/1432 q9 PASS, or direct q9 source can test. Strict order/integer price boundaries pass by density and continuity of minimum profile cost on each fixed finite rooted tree.

Use exact base grammar proof 1357 at rational interior price of a cell, with useful shortcuts:
- If testing rooted residual target cover d=k−1 for T.m≤2k−1 and k≥8, small-tree theorem provides it for all prices, no clause needed.
- If T.m≥2k, actual metric length L=T.m−1 and charged mass m≥L (m=T.m for full tree, m=L for group), metric full-cover cost≤L*(S−p0/2)/(k−1/2)^2. To show ≤λmS, record exact clause with coefficients 16m(2k−1)^2−60k²L on all p_r plus30k²L on p0. This is sufficient for any target subset and valid across entire clause cone.
- Exclude singleton child types if attached singleton group cheap, and exclude any child group with a known cheap pair of its children. These are actual authorized pruning operations (leave root connected), recorded exact profile inequalities. Shape IDs sorted in stable order of irreducible list addition; finite fixed point still proves induction for all trees. Earlier waves overinclude shapes harmlessly.
- Exact LP price cone splitting rather than vertex clipping: choose strict interior p using positive slack LP in y difference coords. For each recorded clause, optimize its negative over current price cone with Σy≤1. If maximum≤0 (certified primal/dual), clause implied; else cut, push negative daughter, retain positive. If positive side has no strict interior, discard it (negative closed daughter covers). Every cut and every valid clause exact, no finite tree order restriction; grammar success closes ALL tree sizes as 1357.

Optional optimized weighted-burning-q-interval-grammar-reduced-1435.js reduces unnecessary clauses. Record only final-stage fixed-point enumeration clauses, not earlier wave decisions, since final list contains all accepted shape types and final proof covers every choice of its children; overinclusion harmless. Recheck residual target cover on EVERY listed type at closure, including earlier wave additions. Pairwise redundant linear clause removal: after transform to y≥0, clause a·y≥0 implies b·y≥0 if there exists c>0 such that b_i−c a_i≥0 componentwise. Determine rational interval for c by comparing each coefficient: a_i>0 gives positive upper b_i/a_i (must be positive); a_i<0,b_i<0 gives positive lower b_i/a_i; a_i<0,b_i≥0 gives no restriction; a_i=0 requires b_i≥0. Feasible iff positive upper ≥ max lower; exact BigInt cross-products. Remove implied clauses, tie-equivalent remove later index. Transitive implication handles chains, so requiring remaining clauses implies all original. This compression is exact (no floating cost), but running version not yet completed. No R8 claim without full PASS outputs.

As of 14:35 UTC direct native q12..15 all running, q10/11 assigned Thin. Full direct R8 optimized vertex grammar also running. No observed failures or actual R8 counterexamples, only earlier sufficient uniform branch threshold failure. Need final exact completion before C*=4/√15.

## Additional completed exact R8 sectors at 14:49–14:52 recovery
Same exact source 1429, hard price cone and all grammar/LP checks. Final native JSON:
q10 (Thin independently native): {"pass":true,"k":8,"q":10,"total":726,"totalStates":5190837,"maxGroup":16,"maxIrr":381,"maxTypes":76881,"maxClauses":70,"cuts":725,"lpCalls":25721}
q12: {"pass":true,"k":8,"q":12,"total":21667,"totalStates":33872691,"maxGroup":16,"maxIrr":241,"maxTypes":31550,"maxClauses":115,"cuts":21666,"lpCalls":790369}
q13: {"pass":true,"k":8,"q":13,"total":28601,"totalStates":31843827,"maxGroup":18,"maxIrr":192,"maxTypes":20218,"maxClauses":105,"cuts":28600,"lpCalls":887941}
q14: {"pass":true,"k":8,"q":14,"total":19897,"totalStates":16866975,"maxGroup":18,"maxIrr":182,"maxTypes":18164,"maxClauses":92,"cuts":19896,"lpCalls":541281}
q15: {"pass":true,"k":8,"q":15,"total":10370,"totalStates":6357050,"maxGroup":16,"maxIrr":154,"maxTypes":13100,"maxClauses":85,"cuts":10369,"lpCalls":219061}
q9 already passed exact hybrid 1432 trivial cheap branch case (checked=1, lpCalls=0, fast=1). Only q11 remains pending Thin's native processes. Thus R8 closes if q11 passes, and then all conditional higher endpoints yield exact Yu constant. No claim until final q11 output and independent audit.

## Final q=11 exact PASS (15:03 UTC, 22 Dec 2026)
Native Node execution of weighted-burning-price-universal-operation-LP-1450.js returned exactly:
```json
{"pass":true,"k":8,"q":11,"total":2831,"totalStates":8423279,"maxGroup":16,"maxIrr":326,"maxTypes":56479,"maxClauses":89,"cuts":2830,"lpCalls":89542,"hits":72,"implied":81787,"cheapHits":36522519,"cheapMiss":5239732,"cheapCache":95636,"opLPCalls":9892,"opLPPass":7062}
```
Joint LP proof and integration are in unified manuscript weighted-burning-extremal-constant-unified-review-1503.tex. All q9..15 intervals of R8 have now been proved, hence endpoint induction yields every radius, and the extremal constant is exactly 4/sqrt(15), subject final independent audit of the optimized checker. The result is internally checked/computer-assisted, not externally peer reviewed.
