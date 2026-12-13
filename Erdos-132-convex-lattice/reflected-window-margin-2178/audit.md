# Independent referee: reflected window comparison (2178)

**PASS** for the stated local PV=d comparison, including x=.28, D=1.054 and the closed allowed half-plane. This nonauthor internal audit does not classify any diameter graph or establish any global multiplicity result.

SHA-256, frozen content verified:
* theorem.md d4dac291ff48323699515a1fc94910e941578fb551a6441673a113be701a0cdd
* verify.py 5870e618c0273f47404cd58cde1fc7674d5bb03cb8d408cfd89980c4ff68f19a
* replay.txt c5760bc1ae5b31da429c4a6e4d860e7de57fdb6759e92c4d9feec73769079e1e
* raw concatenation in this order e4573edcc4f455508c66d46c72aa024deb1b3d0327c0b922596d74ec59c4cc91

## Independent derivation

Orient VQ as zero at V with positive angle toward U. The tilt of VU is π/2−β/2>ω. VP is strictly on the other side of VQ since the argument of QP is π/2−α/2>β. All three comparison rays from V to P,Y,C make acute angles with VQ because their distances to Q are all less than D. The separate cosines based at VP are ≥1/(2d) for VY, and ρ/(2d) for VC by PC=PV=d. Here 0<ρ<1 (D>1). Thus t<t_C, with sums of tilts strictly below π. QY≤1 gives t≤ω. On this interval t+β/2<π/2, so the constraint UY≤d gives t≥φ uniquely by the increasing sine branch. In particular (δ+y²)/(2y)>y/(2D) and φ>0: the closed boundary ray cannot give equality. The cosine law gives CY²=1+ρ²−2ρ cos(t_C−t), decreasing on [φ,t_C]. It suffices to compare at φ even if PY≤d fails at that endpoint.

In complex notation Q=0, V=D exp(iβ), U=D, C=exp(iθ). Reflection z→exp(iβ) conjugate(z) sends C to exp(i(β−θ)) and V−exp(i(β+φ)) to D−exp(−iφ). With a=β−θ, subtracting the squared difference from d² gives
−δ−σ²+2σ cosφ−4(D−cosφ)sin²(a/2)+4 sin(a/2)cos(a/2)sinφ.
Division by σ gives exactly (2), in particular the squared-T term retains one factor σ. Both sine arguments β+α/2 and θ+α/2 are acute. The cosine of their mean is m, and twice m times sin((β−θ)/2) equals b−c=σ(1+D−x²−δ)/(2Dx); thus the rationalized code t is T. Also 2xy cos((α+β)/2)=p+δ gives the code r=y/p, and subtraction of β/2 gives the stated sf,cf from f=(k/r+y)/2. At σ=0, g=m=√(1−x²/4), r=(1+k)/(2xg), T=(2−x²)/(4xg), f=kxg/(1+k), u=0. In particular all these denominators are positive and f≤1/2; (2) extends to 2√(1−f²)+k(2−x²)/(1+k)−2k with no loss of directions, including k=0 and k=1. There is no assertion at D=1.

## Verification and adjoining range

I inspected the integer arithmetic, positive reciprocal gate, outward upper and lower floors including negative products, isqrt enclosure, initial integral endpoints, midpoint construction, failed tests, guards and strict pruning. The submitted diagnostic replayed byte-for-byte under python3 -IB. I then used the submitted program only to collect the actual leaf boxes, independently checking that their interiors are pairwise disjoint and they lie in the original box with exact total volume 243/6250. As a finite union of closed boxes this also covers every boundary. I recomputed each leaf using rational interval arithmetic, enclosure by multiples of 2⁻⁷⁰ only at square roots, and an exact interval square. All 34 excluded boxes already fail x²+δ≤1; none requires a domain-based deletion. The 485 strict boxes give a minimum certified lower endpoint at least .20013624, strictly above .2. This is a finite enclosure result, not an optimization claim.

strict 485 excluded 34 max_depth 20
519 nonoverlapping interiors, total volume 243/6250
[('strict', 485), ('x', 34)] lower bound floored at 10^-8: 20013624
coordinate frames: 4630 actual ray tests: 3868

The coordinate checks compare the original, unreflected Euclidean distances against (2) and are supplemental only. The independent rational diagnostic needs the frozen verify.py in its working directory to retrieve the submitted tiles.

I checked the interface with the earlier reference-tilt technique in 2130 §§2–3 and its proposed x≤.28 companion. For the latter at D≤1.054, p<.111, the lower bound (2−.28²−.111)/(2·1.054·.28)>3 gives β−θ>3σ when PV=d. The derivative bound (2/√3)/√.139−1/(2·1.054)<2.7 suffices, since γ−acos√(D²−1/4) starts at zero. With the extra small-x hypotheses VC,QY>w the comparison through the virtual w-ray has the required direction and gives CY<d. The two regimes share the entire x=.28 endpoint wherever both apply; the 2178 result does not need the extra minimum-separation hypothesis. This interface check is not a signoff on the PV=1 argument or any downstream packet.
