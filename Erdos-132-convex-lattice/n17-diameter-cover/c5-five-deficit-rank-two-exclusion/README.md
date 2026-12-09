# No rank-two split witness for a five-distinct-deficit subcubic diameter pentagon

**Theorem.** Let a planar set have at most eight distances, a subcubic diameter graph of vertex-cover number at least four, and a diameter five-cycle with five distinct turn deficits. Select three consecutive trunk supports and one leaf at each, as guaranteed by the [odd-trunk witness lemma](../c5-nonregular-shape-and-finite-support.md). The two novel columns of these three leaves' endpoint splits cannot have rank two. This is an n-independent exclusion of the rank-two chart of the [dimension reduction](../c5-five-deficit-dimension/README.md), not an exclusion of the remaining single-column rank-one chart.

Normalize the diameter to one. The rim means the vertices in ordinary convex order; the star traverses the same vertices by rim step two. The five distinct positive deficit angles are below U=π/3, sum to π, and are the chord angles of the five old rim sides. Both novel labels occur when their split columns have rank two, and are below the largest old angle since each is a smaller addend in some split. By [the affine rank-two reduction](../c5-five-deficit-rank-two-affine/README.md), the unchosen rim sides must be the two neighbors of the maximum old rim side. We use all its strict affine constraints and add an independent exact local metric gate.

## 1. One local function covers the old rim and two kinds of leaf incidences

Write `ℓ_t=2sin(t/2)`, `S_t=ℓ_t²`, and
```
F(a,b)=3−2cos a−2cos b+2cos(a+b)
      =1−2ℓ_aℓ_b cos((a+b)/2).
```
This is strictly decreasing in each argument for 0<a,b<U, since for example `F_a=−4 sin(b/2) cos(a+b/2)<0`. It is symmetric. The rank gate stores a required identity `F(a,b)=S_c` as the two sorted input ranks and the output rank. Equal input pairs require equal output ranks; if one sorted pair is coordinatewise no larger with a strict inequality, its output rank must be strictly larger.

**Old rim sides.** Angle θ_i for rim side i is the deficit of its common unit-spoke center V_(i−2). The three consecutive star edges from V_i through V_(i+2),V_(i+4) to V_(i+1) have their turns at the hosts of rim side i−1 and i+1, respectively. Their same-signed turns give `S_(θ_i)=F(θ_(i−1),θ_(i+1))`. Applying the rank gate to these five identities leaves one rim rank order up to rotation and reversal: `0,3,2,1,4` (zero-based integer ranks).

**Leaf-to-trunk comparator.** On rim side i the leaf W lies between endpoints L,R on a unit arc centered at host O=V_(i−2); a,b are its angular distances from L,R, respectively. A comparator X that precedes L in rim order, namely V_(i−1), has old radius ℓ_μ about O with μ=θ_(i−2). The far endpoint R is unit distance from X. Its angular deviation from the OX ray is therefore `arccos(ℓ_μ/2)=π/2−μ/2`. Moving towards L by b decreases this deviation by b. Subtracting the cosine-rule formulas at W and at R gives
```
|XW|²=1+ℓ_μ²−2ℓ_μ sin(μ/2+b)=F(μ,b).
```
For the other comparator V_(i+2), the mirrored formula is `F(θ_(i+2),a)`. Thus each selected leaf supplies two such identities in addition to the affine long-label inequalities.

**Leaf-to-leaf along consecutive star hosts.** If the two hosts are adjacent in the diameter star, the path leaf–host–host–leaf has three unit edges. Its intermediate turn magnitudes are π−a and π−b, where a,b are the appropriate split angles towards the other host. If the signed turns were opposite, the endpoint square would be
```
3−2cos a−2cos b+2cos(a−b)
=1+2ℓ_aℓ_b cos((a−b)/2)>1,
```
impossible. Thus their signs are the same (both positive or both negative) and the endpoint square is F(a,b). This identity applies to the two selected leaf pairs with consecutive star hosts, not to the third pair. The latter still obeys both mutual angular contraction inequalities of the affine gate.

## 2. A sum-versus-spread gate leaves one fully labeled profile

Put `T=a+b` and `z=|a−b|/2`. Then
```
1−F(a,b)=4(cos z−cos(T/2)) cos(T/2).
```
For admissible arguments, this increases strictly in T at fixed spread z, because its derivative is `2sin(T/2)(2cos(T/2)−cos z)>0` for 0<T<2U; it strictly decreases with increasing spread at fixed T. If two sorted pairs interlace in opposite directions (one has strictly smaller lower rank and strictly larger upper rank), that outer pair has strictly larger spread. If its F output rank is no larger than the inner pair's, the outer pair must also have strictly larger total angle sum. This gives a strict linear inequality in every such case. No inference of this kind is made from a merely incomparable metric interval.

Two optional linear contractions are also included in the checker. If a row `F(a,b)=S_c` has c≤b, then `a+b>U` (otherwise `F(a,b)−S_b=1−2cos a+2cos(a+b)>0`), and `b>1/2` radians, since `1≤4sin(b/2)sin(a+b/2)<2b`. In normalized angle units this is the relaxed strict bound b>21/44. The analogous lower bound holds for a when c≤a.

The exact affine checker restricts the split ledger to the one rim order and generates all possible old/new ranks and orientations. There are 11,421 rank-two split assignments, 2,637 sorted possible, 1,541 adjacent-sum possible, 84 passing individual leaf constraints including the F rank gate, and 51 with the long labels jointly possible. It then includes the three mutual leaf labels and checks the F rank and sum-versus-spread inequalities in the same common strict linear cell. Exactly one fully labeled profile survives. In zero-based sorted palette ranks, its two novel labels are 0 and 3, the old rim word is `1,5,4,2,6`, and the split identities are
```
θ_4=θ_0+θ_2,   θ_5=θ_1+θ_3,   θ_6=θ_2+θ_3.
```
Its actual leaf ranks and all thirteen required F rows are emitted by the checker; no rank assignments are inferred from numerical geometry.

## 3. The final angle cell is impossible, even without closing coordinates

Write the first four normalized angles as a,b,c,d with units π/3. The seven angles are `(a,b,c,d,a+c,b+d,c+d)`; the old sum gives `a+2b+3c+2d=3`. Thus `d=(3−a−2b−3c)/2`. Each of a,b,c is in [0,1/2] since c<d and c+d<1. The paired Node certificate covers this closed three-dimensional box by outward fixed-point interval subdivision. It rejects a box when strict angular order or aperture is impossible, or whenever a required F identity fails. For the latter it uses the equivalent equality
```
2 cos(angle_k)−1 = 2ℓ_(angle_i) ℓ_(angle_j) cos((angle_i+angle_j)/2)
```
on the radian angles. Machin's identity gives an outward unit-angle enclosure, and alternating rational Taylor bounds enclose sine and cosine. The subdivision has overlapping children and every unresolved depth or work cap throws. This last check requires no extra point, N17 ratio, extension argument, or trunk-coordinate approximation.

**Replay:** run `python verify.py` to see the rank ledger, then `python verify.py --json | node verify-angle.js` to send the exact sole labeled branch into the angle cover. The latter visits 747 boxes, maximum depth 18, with 77 order exclusions and 297 F exclusions; all terminal boxes are discharged.
