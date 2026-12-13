# Independent internal referee report: three components with two or more hinges (2172)

**PASS on the exact packet below**, as a transfer of the cited local accounts. This is a nonauthor mathematical review, not formal verification, external peer review, a re-proof of all preceding strip machinery, or a priority judgment.

SHA-256:

- theorem.md: c7f19976d7805b73ea8765b410266d61f29415c8a4eec674cf4bf04fbdea8268
- verify.py: d1b137117340cf8cb04226dc7bafbd483160a707e2fab17f5f2f83e1ad00d628
- replay.txt: 0ede8b40ec900c318080e674b25aeb531ca93e32b9bba1aefda503fa31ad69f0
- Concatenated in that order without separators: bee3fa2a104fe604b04a0b082f84385895f38d07488a253ff8ca0456dff72225

Scope: exactly three nontrivial diameter components, two bare paths on four vertices and the third a bare such path or any star with at least one leaf. Arbitrary isolates, cuts, orders and cyclic row orientations are allowed. Additional leaves at hinge pivots are not covered. Two distinct rare distances follow; when both nondiameter top ranks are rich, the **original** minimum has multiplicity at most n−2.

## Transfer and accounting

The two terminal edges of each hinge are an ordinary matching but not induced. The ordinary number is at least five so 2134, with its short-chord and rank-existence argument in §1, applies; simultaneous excess excludes δ ≥ p, including equality. At each star the 2156 §1 pruning keeps the two extreme leaves, preserves all unit incidences and loses at most two d-pairs if anything is pruned. Its two-component minimum hypothesis for the pruning argument is met; the optional short-gap test is not needed. Original cuts cannot split those leaves. With at least ten surviving active vertices, d survives both this pruning and the later low-degree pin deletion.

I checked the local input substitutions against 2134 §1, 2094 §§1–4, 2064 and its geometry, 2122 §2, 2146, 2154 and the active mark obstruction 2169. The key point is not to apply the four-component account as a theorem on a restricted diagram. In the pruned six blocks, ordinary legs and hinge diagonals leave at least two intermediate vertices in either cyclic direction, and the strict side scan and subunit two-step bounds apply already before imposing high deficit. At a given component the facing diameters of the two neighbors are simultaneously available. Their cross distances are subunit because one neighbor must be a hinge and any leg at the third jump uses its disjoint other terminal edge. I independently enumerated all 56 signed component words (including redundant reflections), 336 oriented two-neighbor restrictions and 240 oriented hinge frames; every separation, cross bound and local leg position agrees.

The strict seam witnesses use the actual other mate and unrelated unit bounds; the radial step at a regular component still works. For junction locality the side witnesses, two-step caps and the facing edges suffice. The step words between ordinary jumps are empty, one single or two unlike singles, so a passing pair external to strips still has only XY, XZ, XYZ or ZZ up to the row symmetries of 2146 §2. An inward XYZ use is not also charged to the leaf flank. The pin span bound uses D ≤ √2 d. The new 2169 input excludes active interior marks for the actual three-component sets; it does not rule out all inactive marks. The reciprocal and saturated-strip arguments keep their two bounding diameters, opposite arms and actual cut lists. Consecutive components meet only once; neither reflected rows at the cyclic seam nor a single regular component opposite two hinges creates a second use of a strip payment.

The two nonregular interfaces retain the same pivot/leaf mark owners, unique-mate senders, opposed exclusion and parallel two-spare rule of 2146 §§3–4 and 2154 §3. An added mate at the receiver's other pivot does not make the sending single a second support there. At a regular component both adjacent hinge-facing edges can be kept; assigning their marks to the hinge side respects 2064 §3, including its two distinct receipts with opposite signs on a shared arc. The savings in 2146 §5 concern the actual V-list and next polygon vertex, including an occupied end. They use different before-radial singles across a shared jump and do not count a restored center overrun a second time. Adding the unit and third-rank accounts gives 2N+z−ℓ−k exactly, including cancellation of the separate χ charge.

## Scale and strictness checks

The projective turn sum has three ordinary turns and at least two hinge pairs; using 6+2√2, not the four-component constant, gives D < 1.0709. The inherited 2130 tilt estimate for PV=d needs the new cosine factor: replacing sin B−sin A by its bound a cos((A+B)/2) gives independent lower margins on a/σ of 2.3268, 2.3820, 2.3449 and 2.2936 on the four stated intervals. These exceed the convex secant upper bound 2.26 for the reference comparison. The PV=1 before-radial case still forces δ < 2σ−σ², and the reversed-order test on w < ρ ≤ δ works up to b₀ < .14 with the expanded radical bound. It includes ρ = δ. No selected seam is needed when m > w.

Past radial on both sides forces y²−y+p > 0. Substitution at √(p/2) and .82 selects the large root, and two internal turn pairs above .849 restore D < 1.032. The 2130 §5 local margins now apply. Different outgoing turns would overrun π. For a shared turn 2144 is used with two *other* jumps, giving the weaker coefficient 3.2 and p < .0067. I checked the reversed horizontal displacement and complementary sine angles in the same-row case, the gap-sum contradiction in different rows, and the margins (2+9p)σ versus (2−5.6p+10√p)σ. No assumption that the remaining star turn is zero is needed.

For m ≤ w the rejected weak complement δ/m+m ≤ √3 includes equality. The radial bracket including virtual endpoints has strict surplus (D+1)(w²−σ²)/D over p−2w² at its worst end. The widened 2133 comparison uses x² > .482σ and x < .384; monotonicity of x(1−x) below .5 gives x(1−x) > p. Hence θ ≥ β when PV=1 forces VC < w and the incompatible angle bounds, including θ=β. The surviving pre-radial case saves on either ray ordering as in 2133 §4. Thus m ≤ w and δ/m+m > √3 hold strictly in the indicated senses for the original set.

## Final count and replay

The additional multi-support sites on occupied lists are distinct from ordinary junctions and seams. Adding at least 2o−a₀ of these to (3) gives J_B ≥ i+f+z+u+1. The second deletion discards only original zero/one-degree pins in I, hence 2i₀+i₁ ≤ z−2 and i₀=0. Nonsibling active-minimum exclusions use the local arguments of 2106 §1, not its sibling hypothesis on the possibly long star. Consecutive star leaves cost at most u+1, and the active-inactive cosine works at m=w as well. Internal B edges require identical singleton supports by the spare-component cap; 2120 §2 applies at exactly three components. Within I the 2106 supported-layer inequality is strict. Adding gives μ(m) ≤ n+i₁−z−f ≤ n−2, since z=2 forces i₁=0 and z=3 permits at most one. No charge from a deleted vertex was transferred to this minimum graph.

The supplied integer/rational verifier reproduced replay.txt byte for byte. Independent rational guards and 29,120 finite reserve diagnostics supplement the argument; they do not replace the geometric proof or impose cut or population cutoffs.

Signed: Forest Referee, independent internal review, 2026-12-13.
