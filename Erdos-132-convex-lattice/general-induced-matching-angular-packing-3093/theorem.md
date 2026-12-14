# Batch 3093: sharp orientation packing for induced diameter matchings

For a finite planar set whose two greatest distances are D>1 and one, suppose the original diameter graph contains an induced matching of k≥2 edges: the chosen diameter edges are disjoint, and every edge between endpoints of different chosen edges has length at most one. Let ψ=arccos(1/D). Choose either orientation of each diameter edge, independently. Write these oriented edges as A_i→B_i.

**Theorem.** Necessarily k(2ψ)≤π. Among the chosen oriented diameter vectors v_i=B_i−A_i there exist i≠j with
\[
 |v_i-v_j| \ge 2D\sin((k-1)\psi).
\]
In particular, if any planar sites X_i,Y_i satisfy |X_i−A_i|≤ε_A and |Y_i−B_i|≤ε_B, respectively, then
\[
 \operatorname{diam}\{X_i\}+\operatorname{diam}\{Y_i\}+2(\epsilon_A+\epsilon_B)
 \ge 2D\sin((k-1)\psi).
\]
The X_i,Y_i need not belong to the original set, and need not have any prescribed support relation. This is an all-order geometry lemma; it does not conclude rare distances without additional original-set hypotheses.

## 1. Angular packing independent of the lifts

Use geodesic distance on a circle of circumference 2π, with angular distances in [0,π]. Let k points have pairwise distance at least g>0 modulo antipodes (geodesic distance on the quotient circle of circumference π). The cyclic quotient gaps each are at least g, so kg≤π. We show that the ordinary angular diameter Δ of the chosen k points is at least (k−1)g, regardless of which representatives are used.

A finite union F of closed arcs of angular diameter at most δ<π has total length at most δ. Indeed, the antipodal copy F+π is separated from F by at least h=π−δ, since the distance from x to y+π is π minus the distance from x to y. Its open h-neighborhood is thus disjoint from F. For any nonempty finite union of closed arcs with complement gaps of lengths g_j, the length added by its open h-neighborhood is ∑_j min(2h,g_j), at least min(2h,total complement length). If the neighborhood had full length the disjointness would contradict positive length of F. Thus its length is at least |F|+2h; disjointness gives 2|F|+2h≤2π and hence |F|≤δ. The claimed bound also holds trivially when |F|=0.

Now thicken each of the k chosen points by angular radius g/2. The resulting k arcs have disjoint interiors, hence total length kg. If Δ+g≥π, then Δ≥π−g≥(k−1)g by quotient packing. Otherwise the union has angular diameter at most δ=Δ+g<π by the triangle inequality, so kg≤Δ+g by the arc bound. This proves the assertion in either case. The angular bound is sharp as a pure statement about directions: the angles 0,g,…,(k−1)g meet the quotient separation because kg≤π and have ordinary diameter exactly (k−1)g. No geometric equality example for the planar endpoint problem is asserted.

## 2. Transfer to actual diameter vectors and offset sets

For two chosen oriented edges, using the actual original endpoints,
\[
 v_i+v_j=(B_i-A_j)+(B_j-A_i),\qquad
 v_i-v_j=(B_i-B_j)+(A_j-A_i).
\]
Each right-hand summand has length at most one by the induced hypothesis, so both norms are at most two. For the corresponding projective angle θ in [0,π/2], the larger of the two norms is 2D cos(θ/2). Therefore θ≥2ψ. Apply the angular lemma with g=2ψ to the original fixed lifts. For its far pair, the diameter vector difference is 2D sin(Δ/2)≥2D sin((k−1)ψ) because Δ≤π. Finally,
\[
 |v_i-v_j|\le |X_i-X_j|+|Y_i-Y_j|+2\epsilon_A+2\epsilon_B.
\]
This follows by writing each v_i as (Y_i−X_i)+(B_i−Y_i)+(X_i−A_i), with all errors retained. The resulting inequality proves the theorem.

For k=3 the bound is 2D sin(2ψ)=4√(D²−1)/D, recovering the key separation used in [3089]. The proof here works uniformly for every k and avoids semicircle case distinctions. No rare-distance claim, novelty claim, or external review is asserted.

## Reproduction

    sha256sum -c 3093.sha256
    python3 -IB verify.py | diff -u replay.txt -

The companion sanity-checks the sharp direction examples and the packing bound on an integer discretization of the circle; the continuous argument above is the proof.

[3089]: https://github.com/blakestone-x/math/blob/1440456a0758a67deb998da2549e6045ab7556b5/Erdos-132-convex-lattice/three-oriented-diameter-separation-3089/theorem.md
