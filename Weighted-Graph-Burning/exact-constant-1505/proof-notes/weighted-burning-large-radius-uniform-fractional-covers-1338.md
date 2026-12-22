# Uniform fractional rooted discrete covers for every k≥16 via exact metric random covers

Sequel to 1330 and 1333. Proves all remaining large-radius endpoint statements R_k for k≥16, reduces exact C*=4/√15 to R_3,...,R_15. Uses Wu–Lu arXiv:2608.18967v1 Theorem 1.3 (primary HTML lines65–67): every finite metric tree of length L≥2r has a probability distribution on finite ball covers with expected radius measure at most (L/r²) Lebesgue on [0,r]. This is a recent stated theorem, externally credited. Fresh independent audit requested.

Recall R_k: for every rooted tree H of order m with targets I={v:dist(root,v)≥k−1}, a probability distribution on covers of I by ordinary graph balls of radii 0,...,k−1 exists, with expected number of balls of each radius ≤16m/(15k²). We prove it for all integer k≥16.

Put R=k−1/2, λ=16m/(15k²). Give H unit edge lengths. It suffices to obtain a probability distribution of continuous ball covers of targets whose expected radius measure is dominated by λ times Lebesgue on [0,R]. Round a center to a nearest vertex (distance≤1/2) and give its discrete ball radius floor(s+1/2). Any originally covered graph vertex has integer distance to rounded center ≤s+1/2, hence still covered. The continuous radius intensity has no atoms, so exactly s=R has zero expected count and almost surely does not occur; discrete radius ≤k−1. For each discrete r its preimage interval within [0,R] has length≤1, giving expected count≤λ. Remove redundant balls, if needed, to obtain finite cover profile with ≤m balls. The radius map, nearest-vertex choice (fixed deterministic tie rule) and redundant deletion are measurable for finite covers.

If targets empty, done. Else m≥k. For m≥2k, full tree length L=m−1≥2R, so Wu–Lu gives expected intensity ≤L/R² ≤m/R²≤λ; last inequality is 15k²≤16(k−1/2)², i.e. k²−16k+4≥0, holding k≥16.

Now k≤m≤2k−1. Let h be continuous metric radius of the hull of target set in H, i.e. half its diameter D_I (h=0 for singleton). For x,y targets with LCA depth d, union of paths from root has edge count D(x,y)+d, and depth(x)+depth(y)=D(x,y)+2d≥2(k−1). Therefore m−1≥D+d≥k−1+D/2, so h≤m−k. In particular 0≤h≤L/2 with L=m−1, and h≤k−1<R. A single ball at the center of target hull of any radius s≥h covers all targets.

For h>0, apply Wu–Lu to full H at scale h (L≥2h) and give its random cover law total mass λ h²/L, so expected radius intensity at most λ ds on [0,h]. For h=0 omit this term. Also give the single-ball law at target-hull center with radius s∈[h,R] the continuous measure λ ds. Both laws consist exclusively of covers of I. Their combined total mass
 M0=λ(h²/L+R−h)
is at least1: h²/L−h decreasing on [0,L/2], so using t=m−k,
 m(h²/L+R−h) ≥ m(t²/(m−1)+k−1/2−t)
 = k²−m/2+t²/(m−1) ≥ k²−k ≥(15/16)k².
(The k≥16 hypothesis is exactly enough for last coarse bound.) Divide combined measure by M0≥1 to make probability; the expected radius intensity remains bounded by λ ds on [0,R] (two intervals overlap only at h, no atoms). Thus continuous cover law exists and rounding proves R_k.

Combining audited 1333 endpoint reduction (ordinary ratio cutoff means q≤16; sufficient R_k k≤17) with R_1, R_2 and all k≥16 now leaves exactly R_3,...,R_15 as a sufficient finite set of rooted fractional-cover conjectures. No claim these intermediate cases hold, no claim exact C*. For small m this mixture specifically avoids unjustified use of Wu–Lu theorem at length below 2R. Primary reference Wu–Lu, Exact random covers of metric trees: balanced rounding, duality, and sharp thresholds, arXiv:2608.18967v1 Thm1.3. Their §5 diameter-dependent extension uses a related continuous mixture; our target-depth diameter bound, small-tree mass computation, and discrete endpoint application are the new combination. Novelty provisional.