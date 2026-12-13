# 1958: independent internal analytic review — FINAL PASS

Exact target all1958/theorem.md SHA-256
a6d858568fdef6a2b16d510a053fcde8dcf40393b4a80d3683e7c71c67acb683.
Reviewed against 1926, 1942 (9baefc73…) and my separate 1955
inventory audit (target cec15741…). Scope: f≥4 independent diameter
edges. The K_d contact theorem needs no leg premise. The rare third
rank conclusion still needs at least one unit leg per jump.
No implication about formal or external review.

## The three-contact lemma

1. The two-step cross-vector argument in 1926 uses only the full
   diameter matching, not any unit-leg assumption, to give
   d≥D cos(π/f)≥D/√2. Therefore any two tight rays differ by at
   most π/2. Cutting at one of them puts all rays in a closed
   semicircle; the two extremes are within π/2 as well. Equality
   gives no wrap ambiguity. For any intermediate tight B the
   angle LBR is at least 3π/4 and <π, so
   2yz≤y²+z²<LR²≤D².
2. I independently recover the cap wording as a conditional.
   The mate of index i is i+f by convex crossing. Thus LR=D if
   and only if the chain length from L to R is exactly f.
   If the chain through B had MORE than f steps then LR<D,
   yet that chain would contain a diameter pair (take L and the
   f-th successor). The part of the d-disk on B's side of LR
   is a minor cap of diameter LR, so this is impossible. This
   does not assert LR<D for a chain of f steps. The other chain
   contains the mate T strictly in its interior, because B
   is internal to a chain of length ≤f. Thus BT is an interior
   angle ray. The equal-radius rays to L and R straddle BY.
3. A leg BL of length 1 would require f−1 steps from L to B
   along this chain by strict order from a mate. Accordingly
   LR=D and BR=z is a side, z≥p. This gives
   cos(angle LBR)=(z²−p)/(2z)>−1/2, contradicting the
   ≥3π/4 angle directly. Neither BL nor BR can be a diameter
   by the step bound. Hence y,z≤d.
4. If TL≤d, subtracting y/(2d) from
   (D²+y²−d²)/(2Dy) gives
   (D−d)(Dd+d²−y²)/(2Ddy)≥(D−d)/(2y)>0.
   Thus γ=angle LBY−angle LBT=angle RBT−angle RBY is
   positive and ≥(D−d)/(2y) in radians. The latter angle
   pair lies in [π/3,π/2) since TR≤1<D and z≤d.
   Subtracting the lower bound (D²+z²−1)/(2Dz) from
   z/(2d) gives (D−d)z/(2Dd)−p/(2Dz), strictly below
   (D−d)z/(2Dd). Using the sine minimum √3/2 gives
   yz>√3 Dd/2≥√(3/8)D²>D²/2, impossible. Therefore TL=1,
   and TR=1 by interchange, since B is T's only diameter mate.
   The two possible active unit neighbors of T are just the two
   immediate flanks of B. This leaves room only for B between
   the extremal tight contacts, including for non-site Y.

## Removing the interior-contact assumption in the retained-leg case

5. For δ≤3p the 1926 barrier and 1955 apply. For δ>3p
   consecutive full jumps are excluded; a full opposite receipt
   would require δ<p/√3. The 1955 ledger remains valid because
   no charge except the 2t interior cap used survival at radius d.
   The one-leg strict comparison still gives diam(K)<1, all
   actual K-pairs ≤d and no d-neighbor in K at an interior site.
6. Every extra interior contact is one lost middle center. At
   Y=0 if WB≥max(WL,WR) for W≠0 then −W points between
   the two adjacent bisectors. At width π/2 the bisectors
   are still strictly inside the extreme rays, so W has strictly
   negative scalar products with both extremes. Therefore WL,WR>d.
   This forbids the same loss at another point of K_d. A selected
   site on C_B would have both distances equal to 1 as well,
   an impossible triple unit junction. Loss requires a good
   center, at most one in a mate pair since each vertex touches
   a deficiency.
7. At an exterior loss the local theorem already fixes the
   extremes P',V. Thus |PV|≤d by the f−2 offset, |PP'|=D,
   |PU|=1 and y=|UP'| is a side. These are precisely the
   hypotheses of the projection in 1942; that calculation yields
   δy<4dp, since the rays span ≤π/2 and the R-side angle
   is ≤π/3. Its full trapezoid gives w=|UX1|≤y/√3. The
   resulting derivative bound
   2√(12/11)/(√3(1+1/√2))<.72 contradicts angle PUT>.80p.
   The remaining VP and X0P cannot be charged together; no
   neighboring jump beyond the exterior vertex enters this proof.
8. At a doubled loss with U good the smaller active legs UP,UQ
   are both ≤d. The unit radial step from T toward U is strictly
   within d of P,Q. Tilt monotonicity excludes both mixed junction
   flanks X0P,X1Q and prevents two equal-d charges from a T-single.
   Both next chords are strictly below d, and C_U is empty.
   Thus ordinary cost ≤S, leaving two independent spares.
9. With TV=1 put T=(0,0), V=(1,0), and Q,U above the
   line, with convex order T,Q,U,V. The mate angles relative
   to TV,VT are strictly in (0,π/3), since the opposite short
   sides UV,TQ are below one and D>1. If X=X0 then XQ=1
   and for W=V+(Q−V)/D, the identity
   1−XW²=[p−(D−1)VX²]/D<p implies XW>d. Strict decrease
   in the second angle forces Z outward. The reflected case
   handles Z=Z0. The junctions at this jump are on the
   baseline side of their radial steps, not outward.
10. If both singles are nonoutward, the closed unit arc from
   V to the T-radial step is disjoint from line UQ: all points
   U+λ(Q−U) for λ>0 lie strictly on the Q side of the ray
   TU's line by determinants, while λ≤0 has norm from T
   at least D since TU>TQ and the squared norm is convex.
   Hence X is strictly on the TV side; by reflection Z is too.
   All four mixed distances XQ,XU,ZQ,ZU are subunit by
   open-arc support and therefore ≤d. So XZ and UQ would be
   two disjoint noncrossing diameters, impossible. This handles
   equality to either radial tilt, not just the open sectors.
11. At an outward T-participant the tilt is toward Q.
   If UP=1 the opposite radial step is farther than d from P
   by the displayed deficit formula, and X is farther still.
   Thus UP<1, so the vertex is doubled. Baseline monotonicity
   forces X to minimize the baseline angle among all selected
   T-arc sites, putting ALL of them strictly toward Q. An
   outward assignment for the other incident deficient jump
   would require the opposite tilt on the same arc, impossible.
   This pays each forward demand at a distinct doubled vertex,
   including a possible simultaneous loss by step 8.
12. Reverse demands require two bad singles, good relative to
   the present deficient jump, hence at split vertices. Those
   have neither loss nor outward assignment. Consistent cyclic
   orientation assigns these reverse demands injectively. The
   remaining inequality a+s+e+2t≤n−1 is exactly j≥t+e+1.
   The proof does not extend this ledger to a missing pair of
   legs at the same jump.
