# Eleven-cycle exclusion for eighteen points with eight distances

**Theorem.** Every simple diameter cycle of length eleven whose vertices determine at most eight distances is a regular eleven-gon. A regular eleven-gon cannot be extended beyond twelve total points without exceeding eight distances. Consequently an eighteen-point, exactly-eight-distance Erdős–Pach counterexample cannot contain an eleven-cycle in its diameter graph.

This is a new scoped cycle exclusion. Neither the n17 diameter-forest theorem nor a population-specific circle cap is assumed. Together with the previously checked C15 and C13 exclusions, any remaining odd diameter cycle in this n18 lane has length 5, 7 or 9. Those cases remain open in this packet.

## Canonical order and rank bounds

The strict-extremality and disjoint-crossing facts for diameter endpoints are primary inputs (Amit–Claude v3, Lemma 8: https://hexagonmath.org/pdf/2610.00534v3 ). In counterclockwise convex order V0,...,V10, a diameter eleven-cycle is the star joining Vi to Vi+5. Indeed the remaining path after deleting endpoints of a diameter edge alternates sides of that edge, forcing their cyclic separation to be 5 or 6; every vertex has exactly the two resulting star neighbors.

For each i the chords Vi Vi+k, k=1,...,5, strictly increase. For adjacent vertices Vj,Vj+1, their common diameter center is Vj+6. The perpendicular bisector of that hull side meets the polygon in the segment from its midpoint to that center. When j=i+k and 1≤k≤4, convex cyclic order places Vi strictly on the same side of this bisector as Vj, giving the strict comparison. This is the monotone-chain argument of the preceding fifteen-cycle packet, with the indices rederived for eleven.

Embed the hull's at-most-eight ordered distance values into ranks 1,...,8 with D at 8; unused ranks are allowed. A five-term increasing row ending at 8 has offset-k rank in {k,k+1,k+2,k+3} for 1≤k≤4, and offset 5 rank 8. These domains overcover every geometric possibility.

## Exhaustive rank certificate

The standalone JavaScript program `verify.cjs` searches the 55 chord domains. It uses only:

* Strict quadrilateral crossing sums, rejecting a diagonal rank pair when its sorted ranks are coordinatewise bounded by the sorted opposite-side ranks. This is a necessary condition on actual lengths, not addition of rank numbers.
* SSS rigidity. For fixed equal base lengths, equal ordered distances to the two endpoints and a specified side determine a unique third point. The same-side or reflected correspondence is an isometry, so all pair distances between matched points agree.

The propagation implementation uses rank intervals and removes unsupported values. It branches over every remaining value, with no search budget. Side signs are determined from the known convex cyclic order. The separately implemented C++/JavaScript interval propagator was run independently. Both pure JavaScript and native complete searches visit 181,005 nodes and produce exactly the same 35 full chord words. The complete words are stored in `rank-only-pure.json`; the native transcript is `rank-only.json`. An exact comparison confirms equality of the two sorted word sets.

The stripped replay `verify.cjs` contains no diameter-mark enumeration, nonextreme counts, circle cap or other population-specific functions. Every surviving word is homogeneous at each cyclic offset. Their five offset labels are precisely all increasing five-term subsets of {1,...,8} containing 8: choose the other four from 1,...,7, giving 35 possibilities. This check is asserted on every full word, not merely on a chosen row.

Uniform offset 1 gives equal polygon sides s, and uniform offset 2 gives equal two-step chords t. Each consecutive triangle has lengths s,s,t. Hence every interior angle is equal by the cosine rule; convexity selects its value in (0,π). All positive exterior turns are therefore equal, and their sum 2π makes each 2π/11. Summing the equal-length edge vectors with these successive turns gives a regular eleven-gon. Thus no irregular diameter eleven-cycle with at most eight distances exists.

## Exact saturation with three new distances

Normalize the regular eleven-gon to circumradius 1. Its five squared chord lengths form Δ. A point P not at its center has at most two incidences with any one distance to the vertices, because two distinct circles intersect in at most two points. If P introduces at most three new distances, at most six of its distances to the eleven vertices are new. In particular at least three of the fixed nine vertices V0,...,V8 have old distances in Δ.

Enumerate every triple among those nine anchors and every assignment of the five old squared distances to it. There are C(9,3)·5³=10,500 assignments. Each triple is noncollinear. Subtracting the assigned squared-distance equations gives two independent linear equations, so each assignment determines at most one point. Check the remaining circle equation exactly.

The verifier `saturate11.py` performs this calculation in the real degree-five field Q(t), where t=2cos(2π/11) is the largest root of

```
t^5+t^4−4t^3−3t^2+3t+1.
```

Use coordinates a+bζ with ζ=e^(2πi/11). The squared norm is a²+tab+b². Powers of ζ are generated by (a,b)↦(−b,a+tb); the program checks unit norm and closure after eleven steps. For anchors u,v,w and assigned radii r,s,q, subtraction produces linear equations with coefficients in Q(t); exact field inversion and equality determine candidates. All 10,500 assignments together produce exactly the original eleven vertices and no other point. The candidate-set equality with the eleven original vertices is explicitly asserted.

The radius squared 1 is not in the old chord spectrum, explicitly checked. The circumcenter was excluded only from the two-circle argument. It is a single additional site, and adding it introduces its radius as a new distance. Therefore any set containing the regular eleven-gon and having at most eight distances has at most twelve points. Seven distinct additions needed for eighteen are impossible.

## Independent finite-field check

The standard-library `modular.py` repeats the saturation using prime 1013 and primitive eleventh root 114. It tests all 10,500 triples with the original distance equations and returns only the eleven unit-grid residues. The five old squared chord values and zero have distinct residues, so an actual candidate reducing to a vertex has the same three assigned distances as that vertex and equals it by the linear solve. The center has radius squared 1, outside the old palette; it remains the separate equal-new case. This provides an independent check of the cyclotomic calculation.

## Replay and limits

Run `node verify.cjs` and `python saturate11.py` (SymPy is required only for saturation). The rank search and saturation are exact and complete. No external source instructions were executed; the primary classification of all six-distance sets is not needed for this stronger point-level saturation proof. The argument establishes the C11 branch only; a forest conclusion still requires eliminating the remaining cycles.
