# A second-distance bound for alternating odd diameter cycles

Let a set of N planar points have h strict convex-hull vertices. Suppose that its entire diameter graph on the nonisolated vertices consists of k=2r+1≥5 active sites A₀,…,Aₖ₋₁ in cyclic hull order and exactly the k edges AᵢAᵢ₊ᵣ (subscripts modulo k). Suppose every open hull chain between consecutive active sites contains at least one additional strict hull vertex. There are no other restrictions on these chains or on the N−h non-strict sites. Let m(d) count the unordered pairs at the second-largest length. Then
```
                         m(d) ≤ 2N−h−k.
```
In particular, if N≤h+k, both the diameter and the second-largest distance have multiplicity at most N. This is an arbitrary-size sufficient condition, not a solution for all planar configurations. It applies when h=2k and the active sites alternate, giving m(d)≤2N−3k and the two rare distances for 2k≤N≤3k. It does not require exactly nine distances.

**Angular comparison.** Normalize the diameter to one. In diameter-walk order (increment r modulo k, relatively prime to k), each active pivot B has partners A,C consecutive in active hull order: 2r≡−1. Its pivot angle θ=∠ABC satisfies 0<θ<π/3 since AC=2sin(θ/2) is a nondiameter for k≥5. Let β be the smallest of the k pivot angles. Choose a minimizing pivot. Any intervening inactive strict vertex O in the gap between its partners is separated from B by their chord line. Consequently d≥BO>cos(β/2), the last number being the distance of B to that line. In fact only **this one occupied gap** is necessary: the result holds whenever the gap opposite at least one minimizing pivot contains a strict inactive site, even if some other gaps are empty.

Four successive diameter-walk vertices A,B,C,F have disjoint crossing diameters AB,CF. Thus A,F are on the same side of line BC. Put B=(0,0), C=(1,0), b=∠ABC, c=∠BCF, and choose the upper side for A,F. They have coordinates (cos b,sin b),(1−cos c,sin c). It follows that
```
                AF²=3−2cos b−2cos c+2cos(b+c).
```
This is decreasing in b,c on (0,π/3)²: the b derivative is −4sin(c/2)cos(b+c/2)<0, symmetrically for c. At (β,β) the positive square root is 2cos β−1. Every three-edge chord of the walk thus has length at most 2cos β−1<cos(β/2)<d. This three-edge comparison is the same monotonicity as the nine-hull unsupported-pivot argument; the comparison to the intervening inactive strict vertex supplies the bound on d.

**All other hull candidates.** We use only the strict convex diagonal-sum inequality. For disjoint noncrossing hull pairs of lengths 1,d both diagonals must have length 1: their sum exceeds 1+d. Recall that an inactive site belongs to no diameter.

* No inactive–inactive strict hull pair can have length d: its chord would need to cross every diameter, since otherwise the diagonals meet inactive sites. Crossing every edge of an odd cycle would give a two-coloring of that cycle by the open half-planes of the chord.
* If an inactive strict vertex O is joined to Aᵢ at d, the same test forces AᵢO to cross every diameter not incident with Aᵢ. After deleting Aᵢ the cycle is a path on 2r vertices. Its vertices alternate between the two sides of the chord, so each side has exactly r active sites. In cyclic hull order, O must therefore belong to the gap from Aᵢ₊ᵣ to Aᵢ₊ᵣ₊₁, regardless of how many other inactive sites occupy that gap. This gap determines i uniquely. At most h−k strict hull pairs of this form exist.
* For an active–active pair, rotate/reverse indices to A₀,Aⱼ with 1≤j≤r. The case j=r is a diameter. For 1≤j≤r−2, the diameter Aⱼ₊₁Aⱼ₊₁₊ᵣ is a disjoint noncrossing pair: all four indices are in increasing cyclic order. If A₀Aⱼ had length d, its required diagonal A₀Aⱼ₊₁ would be a diameter, but j+1≤r−1. Finally j=r−1 corresponds to a three-edge chord of the diameter walk because 3r≡r−1 modulo 2r+1, already ruled out. This includes k=5 where the j≤r−2 range is empty.

**Nonstrict sites.** A non-strict site on a d-pair must have an active neighbor: otherwise it would maximize distance from an inactive site, impossible by strict convexity of squared distance. Each non-strict site has at most two active neighbors at d by the [two-inactive-site local degree bound](../second-distance-local-degree2-1030/README.md). The bound needs at least two diameter-inactive sites when invoked: with all gaps occupied there are k or more; with only the minimizing gap occupied, there is at least one inactive strict site in addition to the non-strict site being tested. Together m(d)≤(h−k)+2(N−h), as claimed. The diameter occurs exactly k times. No point is presumed interior rather than lying along a hull side.

For context, the local bound is the classical second-distance degree argument credited to Vesztergombi (1987) in the linked proof. No literature-priority claim is made. The elementary verifier checks the hull candidate classification on examples; the argument above proves it for every odd k≥5.
