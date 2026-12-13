# Internal mathematical audit: middle contact beyond a right angle (2208)

**PASS for the precise corrected theorem below.** This is a nonauthor mathematical check, not formal verification, external peer review or a novelty claim.

* For D≤6/5 and δ≤p we have d²≥14/25 and D²<3d². Unwrapping the rays about one of them puts the extremes less than 4π/3 apart. Their minor angle is less than 2π/3, so the unwrapped span is also strictly below 2π/3. This is a condition on the d-neighbors only, not coverage of the set by the pin's d-disk.
* The revised first comparison gives **WT<max(WL,WR)** for W≠Y and max(WL,WR)≤d, since s+t>1 multiplies the strictly positive |W|²+d²−max(WL,WR)². This excludes a middle maximum even if all three distances are strictly below d. The revision changes only this assertion and its dot-product proof.
* For the second comparison W can be arbitrary, not necessarily a site or a unit witness. Assuming WR≤d and WT≥max(1,WL,WR), the inequality (1−s)W·T≥t|W|²/2 is impossible for s≤1. For s>1 the Cauchy bound conflicts with |W|≥1−d. The only use of the actual ranks there is for LR and TR, whose endpoints are sites: A+C≥π implies LR>√2d>1, so LR=D and TR≤1. The tangent-product bound gives d²≤.61; .80·1.24>.995² and 2·.782·.205/2.195<.148<1−.782. Reflection handles the other endpoint. In the site corollary it is then legitimate to split into WT≤d or WT≥1. This extends the cited local comparison of 2000 §3, not its global count.
* In the six-edge path the 01,23,56 gap test has only one possible extra cross diameter, 12. The rational Taylor guards force D<6/5. If D>√2d then δ≤p forces D²>4/3; in the absence of a unit 03 the two new bounds 2 and D+d are both strictly below √3D. Thus all three projective gaps would exceed π/3. Reversal gives the other terminal diagonal; no equality case is used.
* I verified opposite signs and negative derivative on the stated root interval, the positive branches in √3(1−p−p²)=√p(1+p−2p²), and every entry of the squared-distance table. Independently, scaling by 2√p(1−p−p²) gives polynomial horizontal coordinates and √p times polynomial vertical coordinates. All 21 squared distances reduce exactly modulo p⁴−p³−3p²−p+1 to the six stated classes after scaling, without assuming irreducibility. The groups are strictly ordered; p²+2p>1 and p<1/2 give the required strict scale failure. This is an example at the ratio, not an example of an obtuse pin or a counterexample to rarity.

SHA-256, UTF-8 with final LF:

- theorem.md: fd341cb1f3be596bbad9cc1b3cc9a81733742daf0ad39c388ed92fc7d3c5ecd9
