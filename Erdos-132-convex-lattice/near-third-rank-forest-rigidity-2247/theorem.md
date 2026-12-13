# Exact local rigidity from the near-third-rank forest bound

Use [2243](../near-third-rank-forest-joint-bound-2243/theorem.md), called F below, including its notation. Briefly D>1>d are the three largest distinct distances of n planar sites after scaling, D+d≥2, and the diameter graph has h≥2 nontrivial components, all trees, with at least one nonstar if h=2. All ranks and multiplicities μ are original. Suppress strict inner mates at every pivot to describe h reduced paths on t core vertices. Let b count the trees with at least two edges and q the occupied jumps. Write f for missing cut arms, s for singly supported E sites, z for core sites without any actual unit neighbor among isolates and k_O for inner mate counts. Define

    Δ = 2n+t+b+15h+12q−z−f−(s−12h)₊−2Σ_O (k_O−2)₊−μ(1)−μ(d),
    B = Δ+z+(s−12h)₊.

Thus Δ≥0 by F (2). Set p=D²−1, δ=1−d², and

    θ = acos((1+1/D)/2),       R=D/(2 cos(θ/2)),
    w(x)=D cos(x/2)−√(1−D² sin²(x/2)).

The function w is the inward offset for the unit junction of a pivot of angle x. By F, D<6/5, so θ is strictly between 0 and π/6 and in the domain of w. Call the following equality the **resonance**:

    δ/p = 1−w(θ)/R.                                               (1)

**Theorem.** On each reduced diameter path P₀,…,P_m take the rows j=2,…,m−2 (empty if m<4). With at most B exceptions **total**, these rows have the following structure.

* The pivots j−1,j,j+1 have no inner mates. Both neighboring junctions J_{j−1},J_{j+1} are actual E sites. The two chords P_{j−2}P_{j+1}, P_{j−1}P_{j+2} are unit, and
  J_{j−1}P_{j+2}=J_{j+1}P_{j−2}=d.
* The three pivot angles at j−1,j,j+1 are α,β,α for one global ordered pair (α,β), if there are any such rows. At resonance α=β=θ. Every run of l consecutive nonexceptional rows then gives l+4 consecutive core sites on a circle of radius R advancing by angle π−θ, up to reflection, and (l+2)θ<π.
* Off resonance no two successive rows are nonexceptional. In this case
     
      μ(1)+μ(d) ≤ 2n+t/2+b+(35/2)h+12q−f−2Σ_O(k_O−2)₊
                 ≤ 2n+t/2+(61/2)h.                              (2)

  This includes d=2−D. At resonance, if t−2h+B>0, one has
     
      θ ≤ π(B+h)/(t−2h+B).                                      (3)

This is a stability result about the joint bound, not a guarantee of two rare ranks. It does not assert that separate runs have the same center.

## 1. Counting lost rows

Use the oriented core-to-neighbor slots in F §2. Fix an assignment as there: each E-to-H pair at d is charged once to a support M and a neighboring target N. A slot at M is omitted from (6) of F if M is among the z, or if it is excluded by an actual depth-one charge r in F. The counts r,r₀ there mean that exactly 2(t−z)−r+r₀ slots remain. Write U for the number of these remaining slots not spent. Thus F (6) has slack U and F (7) can be decreased by U. Exclusions in opposite orientations are distinct: at a seam M,N an r charge for one orientation does not withhold the other unless it too has an r charge.

Let s₀ be the number of singles supported on the rows tested here. None meets an I site at d. In fact a row at Y=P_j has both neighboring path vertices X=P_{j−1}, Z=P_{j+1} pivots. Its unit arc has endpoints J_X,J_Z, regardless of loads, by F §1. Each endpoint is strictly closer to an I site than the corresponding pivot is by the height comparison, hence strictly within d. The same holds throughout the arc by angular comparison: the I site and that unit arc belong to the unit-disk intersection K, so their rays from Y share the open semicircle toward a diameter mate. This argument only concerns I, so a margin of two steps suffices.

Consequently the middle-single term min(s,12h) in F (10) can be replaced by min(s−s₀,12h). This saving is independent of U: one counts actual contacts with I, the other E-to-H positions. We have shown

    Δ ≥ U+min(s,12h)−min(s−s₀,12h),
    U+s₀+z ≤ B.                                                 (4)

Declare a tested row bad if its support vertex is among z, it supports a single, or it has an unused remaining slot. All these events together occur on at most B rows by (4); other tested rows are called good. In fact, for the final use of (3), if the actual number of bad rows is g then g≤B.

## 2. A good row

Let Y=P_j be good and continue the notation X,Z above. At Y the H neighbors are P_{j−2},P_{j+2}, joined to Y by seams with pivots X,Z respectively. No arm can occur there because both sides are seams. Thus at least one of its unit neighbors is an E double, either J_X or J_Z.

At a **selected** seam neither orientation can have been excluded by r. Indeed r would require a unique inner leaf B′ and a configuration M,B′,N at the pivot O, with PM=D, PB′=1, PN=d, PO≤1 in the notation of F §2. But [2219, fan §2, selected junction](../connected-four-edge-backbone-with-leaves-2219/fan.md) gives PN<J_O B′≤d. The local hypotheses there are checked in F for these very r positions.

If J_X is selected, the Y→P_{j−2} slot is therefore a remaining slot, and it must be spent. The site supplying it cannot be J_X itself since J_X is unit from that target. Thus it must be J_Z. Reflecting proves both selections and both mixed d-ties, with no collision of charges: the two targets are distinct. Now P_{j+2} is within one of both supports of J_X, namely P_{j−2},Y, by the path and tree hypotheses, so the strict height comparison gives

    d = J_X P_{j+2} < X P_{j+2} ≤ 1.

Hence X P_{j+2}=1. Reflection gives the other unit chord. In any path of three consecutive diameter edges the chord joining its outer endpoints, when unit, precludes an inner leaf at either internal vertex. Indeed [2238 §2–3](../near-diameter-active-strip-classification-2238/theorem.md) puts the chord in a first cell; the unique connecting diameter path here identifies its turn since a jump connects different trees. The two steps to the outer endpoints must be immediate in the full mate lists. A hidden leaf on that side would intervene between the two path neighbors. Apply this at both unit chords to prove the claimed absence of loads.

## 3. Signed turns and global angle determination

Write the pivot angle at P_i as the smaller angle between its rays to P_{i−1},P_{i+1}. All are positive and strictly below 2 asin(1/(2D))<π/3 by sibling separation. Orient consecutive path edges forwards with alternating signs. Consecutive changes of direction have magnitude the intervening pivot angle and constant sign: for three successive edges the two outer edges cross, placing the two outer endpoints on the same side of the line of the middle edge. After a reflection and choice of the first vector's argument we may take these changes positive. Equivalently, with X=0, Y=D in complex coordinates and pivot angles α,β,γ at X,Y,Z, respectively,

    P_{j−2}=D exp(−iα),     Z=D(1−exp(iβ)),
    P_{j+2}=D(1−exp(iβ)+exp(i(β+γ))).

All scalar conclusions are unchanged by complex conjugation. The three-edge squared chord with internal angles x,y is D²−Φ(x,y) where

    Φ(x,y)=8D² sin(x/2) sin(y/2) cos((x+y)/2).

This follows by squaring the vector sum with alternating signs. The function increases strictly in either argument for positive angles below π/3, by cos(x+y/2)>0 and the reflected inequality. Thus Φ(α,β)=Φ(β,γ)=p proves γ=α.

The junction at X is J_X=w(α) exp(−iα/2), being on the bisector towards the two supports. Since X P_{j+2}=1, expansion gives

    δ = 2D w(α)[cos(α/2)−cos(α/2+β)+cos(3α/2+β)]−w(α)²
      = p−4D w(α) sin(α/2) sin(α+β),

using 2D w(α) cos(α/2)−w(α)²=p. Division by Φ(α,β)=p yields

    1−δ/p = (w(α)/D)[cos(α/2)+cot(β/2) sin(α/2)].               (5)

At fixed p, β strictly decreases with α along Φ=p. The bracket in (5) is positive and strictly decreasing in β; it increases strictly with α at fixed β since α+β<π. Also

    w(α)=p/[D cos(α/2)+√(1−D² sin²(α/2))]

increases strictly in this range. Therefore (5) and Φ=p pin the same ordered angles at every good row, with no branch ambiguity.

For equal angles x, Φ(x,x)=p is equivalent to D²(2 cos x−1)²=1, so the only candidate is x=θ. This θ is in the allowed range: cos θ>11/12 whereas cos(2 asin(1/(2D)))<2/3. Substitution in (5) gives precisely (1). The strict monotonicity proves the converse at any good row. Two successive good rows must interchange their angles by overlap, hence can occur only at resonance.

At resonance d>2−D: indeed w(θ)>D−1 directly from the fraction above, and R<(D+1)/2 since D<6/5 and cos(θ/2)>√3/2. Hence 1−δ/p>2(D−1)/(D+1), equivalent to d²>(2−D)². The value 1−w(θ)/R in (1) is also the junction-to-outer radius ratio on a regular run: the bisector points toward the circumcenter and w(θ)<p/√3<1/2<R.

## 4. Lengths of runs

Off resonance a path on v core vertices supplies max(v−4,0) tested rows, at least floor(max(v−4,0)/2)≥(v−5)/2 of them bad. Summing gives B≥(t−5h)/2, exactly (2) after substitution.

At resonance the l+4 path vertices covered by a run have l+2 consecutive equal bends. Their direction changes before adjusting signs are constant, of magnitude π−θ. Taking partial sums of the geometric progression of edge vectors gives a circle of radius D/(2 cos(θ/2)). A diameter of another tree strictly crosses every edge in the run. The path vertices therefore alternate between the two open sides of its line, so the adjusted edge directions lie in a single open semicircle. Their turns have the same sign, each of size θ<π/3, so they increase or decrease in a single real interval of width π without a wrap, giving (l+2)θ<π.

There are at most g+h good runs, covering at least t−4h−g good rows in all. Thus

    t−4h−g ≤ (π/θ−2)(g+h),
    t−2h+B ≤ (π/θ)(B+h),

where the last inequality uses g≤B and π/θ>1. This proves (3).

For instance if h=o(t) and μ(1)+μ(d)≥2n+t−o(t) along a sequence with t→∞, then B=o(t). Resonance must eventually hold and all but o(t) rows have the stated exact local pattern. Further θ=O((B+h)/t) and D−1=O(((B+h)/t)²) by (3) and 1−cos θ=(D−1)/(2D).
