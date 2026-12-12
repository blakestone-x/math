# Thirteen-cycle exclusion for eighteen points with eight distances

**Theorem.** Every simple diameter cycle of length thirteen whose vertices determine at most eight distances is a regular thirteen-gon. A regular thirteen-gon cannot be extended beyond fourteen total points without exceeding eight distances. Consequently an eighteen-point, exactly-eight-distance Erdős–Pach counterexample cannot contain a thirteen-cycle in its diameter graph.

This is a new scoped cycle exclusion. Neither the n17 diameter-forest theorem nor a population-specific circle cap is assumed. Together with the previously checked C15 exclusion, any remaining odd diameter cycle in this n18 lane has length 5, 7, 9 or 11. Those cases remain open in this packet.

## Canonical order and rank bounds

The strict-extremality and disjoint-crossing facts for diameter endpoints are primary inputs (Amit–Claude v3, Lemma 8: https://hexagonmath.org/pdf/2610.00534v3 ). In counterclockwise convex order V0,...,V12, a diameter thirteen-cycle is the star joining Vi to Vi+6. Indeed the remaining path after deleting endpoints of a diameter edge alternates sides of that edge, forcing their cyclic separation to be 6 or 7; every vertex has exactly the two resulting star neighbors.

For each i the chords Vi Vi+k, k=1,...,6, strictly increase. For adjacent vertices Vj,Vj+1, their common diameter center is Vj+7. The perpendicular bisector of that hull side meets the polygon in the segment from its midpoint to that center. When j=i+k and 1≤k≤5, convex cyclic order places Vi strictly on the same side of this bisector as Vj, giving the strict comparison. This is the monotone-chain argument of the preceding fifteen-cycle packet, with the indices rederived for thirteen.

Embed the hull's at-most-eight ordered distance values into ranks 1,...,8 with D at 8; unused ranks are allowed. A six-term increasing row ending at 8 has offset-k rank in {k,k+1,k+2} for 1≤k≤5, and offset 6 rank 8. These domains overcover every geometric possibility.

## Exhaustive rank certificate

The standalone Python program `verify13.py` searches the 78 chord domains. It uses only:

* Strict quadrilateral crossing sums, rejecting a diagonal rank pair when its sorted ranks are coordinatewise bounded by the sorted opposite-side ranks. This is a necessary condition on actual lengths, not addition of rank numbers.
* SSS rigidity. For fixed equal base lengths, equal ordered distances to the two endpoints and a specified side determine a unique third point. The same-side or reflected correspondence is an isometry, so all pair distances between matched points agree.

The propagation implementation uses explicit finite domains and removes unsupported values. It branches over every remaining value, with no search budget. Side signs are determined from the known convex cyclic order. The separately implemented C++/JavaScript interval propagator was run independently. Both complete searches visit 7,198 nodes and produce exactly the same 21 full chord words. The complete words are stored in `result.json`; the native transcript is `fast.json`. An exact comparison confirms equality of the two sorted word sets.

Every surviving word is homogeneous at each cyclic offset. Their six offset labels are precisely all increasing six-term subsets of {1,...,8} containing 8: choose the other five from 1,...,7, giving 21 possibilities. This check is asserted on every full word, not merely on a chosen row.

Uniform offset 1 gives equal polygon sides s, and uniform offset 2 gives equal two-step chords t. Each consecutive triangle has lengths s,s,t. Hence every interior angle is equal by the cosine rule; convexity selects its value in (0,π). All positive exterior turns are therefore equal, and their sum 2π makes each 2π/13. Summing the equal-length edge vectors with these successive turns gives a regular thirteen-gon. Thus no genuinely eight-distance irregular diameter thirteen-cycle exists.

## Exact saturation with two new distances

Normalize the regular thirteen-gon to circumradius 1. Its six squared chord lengths form Δ. A point P not at its center has at most two incidences with any one distance to the vertices, because two distinct circles intersect in at most two points. If P introduces at most two new distances, at most four of its distances to the thirteen vertices are new. In particular at least three of the fixed seven vertices V0,...,V6 have old distances in Δ.

Enumerate every triple among those seven anchors and every assignment of the six old squared distances to it. There are C(7,3)·6³=7,560 assignments. Each triple is noncollinear. Subtracting the assigned squared-distance equations gives two independent linear equations, so each assignment determines at most one point. Check the remaining circle equation exactly.

The verifier `saturate13.py` performs this calculation in the real degree-six field Q(t), where t=2cos(2π/13) is the largest root of

```
t^6+t^5−5t^4−4t^3+6t^2+3t−1.
```

Use coordinates a+bζ with ζ=e^(2πi/13). The squared norm is a²+tab+b². Powers of ζ are generated by (a,b)↦(−b,a+tb); the program checks unit norm and closure after thirteen steps. For anchors u,v,w and assigned radii r,s,q, subtraction produces linear equations with coefficients in Q(t); exact field inversion and equality determine candidates. All 7,560 assignments together produce exactly the original thirteen vertices and no other point. The candidate-set equality with the thirteen original vertices is explicitly asserted.

The circumcenter was excluded only from the two-circle argument. It is a single additional site, and adding it introduces its radius as a new distance. Therefore any set containing the regular thirteen-gon and having at most eight distances has at most fourteen points. Five distinct additions needed for eighteen are impossible.

## Replay and limits

Run `python verify13.py` and `python saturate13.py` (SymPy is required only for saturation). The rank search and saturation are exact and complete. No external source instructions were executed; the primary classification of all six-distance sets is not needed for this stronger point-level saturation proof. The argument establishes the C13 branch only; a forest conclusion still requires eliminating the remaining cycles.
