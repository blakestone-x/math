# Exact nine-distance separation over the nonlinear (3,3) chart family

**Result.** Among the 1,103 mixed finite-core chart rows with both degrees at least two left after the [mixed-linear tranche](../forest-seven-edge-three-plus-three-mixed-linear-exclusion/README.md), 850 are excluded. The other 253 are undecided by this certificate. The 336 previously separable by a whole-chamber first-factor sign lie inside these 850; do not add their counts. The test works at the eight anchors, so it does not require classifying exterior points or asserting the full Erdős–Pach 17-point conjecture.

## Phase coordinates

Write r=i√3. For phases α,β>0, α+β<π/3 and α≠β, x=√3 tan(α/2) lies in (0,1). Let u=x/(1−x). From tangent subtraction one has tan((π/3−α)/2)=√3/(3+4u). With y=tan(β/2)/tan((π/3−α)/2) and v=y/(1−y), all these phases have u,v>0. Thus
z=(3(1+u)+ru)/(3(1+u)−ru),  w=((3+4u)(1+v)+rv)/((3+4u)(1+v)−rv).
The denominators cannot vanish at positive u,v. For any rational bidegree-(I,J) factor f, substitute z,w and clear denominators to I,J, obtaining A+rB with integer coefficients after removal of rational denominators. If either part is not zero and all its nonzero coefficients have one sign, f has no zero in the chart. Exact pair multiplication uses r²=−3.

## Covering the quadrant without missing boundary points

At each subdivision of one positive variable U, use two overlapping substitutions with T>0:
- U=51T/(100+49T), whose range is (0,51/49);
- U=(49+100T)/51, whose range is (49/51,+∞).

Their union contains all positive U, including both individual endpoints, since 49/51<51/49. Equivalently, in the bounded coordinate U/(1+U) this covers (0,1) by (0,.51) and (.49,1). Alternate the u and v axes ten times, producing 1,024 overlapping cells. At each recursive call, test both real and imaginary parts for a sign certificate. For a polynomial of degree d in the split variable, the coefficient multiplier from a monomial U^j to T^i in the cleared low child is 51^j binom(d−j,i−j)100^(d−i)49^(i−j) for j≤i≤d. For the high child it is 51^(d−j)binom(j,i)49^(j−i)100^i for 0≤i≤j. Both identities follow by binomial expansion. A factor's leaf mask conservatively contains every cell where that factor might vanish. Dropping the monomial factors, z±1, w±1, and z−w is sound on the physical locus.

## Exact nine-clique test

Reconstruct the canonical marked words and formal squared-distance polynomials of the [original finite reduction](../forest-seven-edge-three-plus-three-finite/README.md). All squared distances in one word are multiplied by the same nonzero z³w³, so distinct cleared values mean distinct physical squared distances. For each pair of different formal labels, factor their difference over Q and take the union of all irreducible-factor masks. On any leaf outside that union the two values cannot be equal. Build the graph on the formal labels for a given leaf with edges marking these *certified inequalities*. If it contains any clique of nine vertices, every physical parameter in this cell already has at least nine distinct distances among the eight anchors, impossible here. The exact deterministic clique recursion either includes a vertex together with its remaining neighbors or excludes it. An unsuccessful search is not used for exclusion.

Independently regenerate the 1,103 nonlinear first-factor finite charts exactly as in the previous census: among collisions of the first nine labels, retain irreducible factors of both degrees at least two, remove those whose lexicographic normal forms force a zero or an extra unit, and keep those with more than eight distinct normal forms. A chart is excluded if its first-factor mask has empty intersection with the cells which lack a certified nine-clique. Every physical point belongs to at least one leaf and would have to satisfy both tests on each leaf containing it; thus no valid phase is lost on an overlap or an internal boundary.

## Reproduction

Run python verify.py with SymPy 1.14; no external data are needed. Of 1,103 rows, 850 have empty intersection under the above tests. Chart counts are not counts of distinct angle pairs or geometric realizations. The remaining 253 are not certified to exist.
