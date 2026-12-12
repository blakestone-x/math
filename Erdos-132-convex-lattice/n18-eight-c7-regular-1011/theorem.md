# Regular-heptagon diameter cycles with eight distances

## Scoped classification
Let X be a finite planar set with at most eight distinct positive distances. Suppose its diameter graph contains the seven vertices of a regular heptagon as a diameter cycle and has vertex-cover number at least five. Then, up to similarity, X is exactly one of two ten-point configurations described below. In particular, an eighteen-point exactly-eight-distance Erdős–Pach counterexample cannot have a regular-heptagon diameter cycle.

This does **not** exclude an arbitrary, nonregular diameter C7.

For the n18 application, the cover-at-least-five input is `Erdos-132-convex-lattice/n18-diameter-cover/eight-distances-cover4-994/theorem.md`, pinned for example at commit `ae70a7db364a53a985926b17724ac79c82a9fc00`. The generic fact that every diameter edge outside an odd diameter cycle is a leaf attached directly to the cycle is proved in `Erdos-132-convex-lattice/n18-eight-lowhull-1009/theorem.md`, commit `c29b46bddbe66711108ef7c68a8cc7fb24c57c15`. The proof below needs no bound on the overall hull size and no n17 result.

## 1. Every diameter leaf is a midpoint
Normalize the heptagon's circumradius to one. In complex coordinates put V_j=exp(2*pi*i*j/7), j=0,...,6. Its three positive lengths are l_r=2 sin(r*pi/7), r=1,2,3. Its diameter is D=l_3=2 cos(pi/14), and its diameter edges join j to j+3 modulo seven.

Consider a further diameter leaf P attached to V_0=1. Write P=1+D exp(i*theta). Distances from P to every V_j are at most D.

**Exact allowed arc.** The vector V_j-1 has length 2 sin(j*pi/7) and argument phi_j=pi/2+j*pi/7. For j=1 or6, the condition |P-V_j|<=D becomes cos(theta-phi_j)>=l_1/(2D)=sin(pi/14). Its half-width is therefore 3*pi/7. The two allowed angular intervals intersect exactly in

    13*pi/14 <= theta <= 15*pi/14.

Their endpoints are V_3 and V_4, already occupied. Hence a new leaf has theta in this open interval.

**No other old length occurs on the open arc.** For j=1,...,6,

    |P-V_j|^2=D^2+|V_j-1|^2-2D|V_j-1| cos(theta-phi_j).

The derivative is 2D|V_j-1| sin(theta-phi_j). It is strictly positive for j=1,2,3 and strictly negative for j=4,5,6 throughout the open arc: the respective angular differences lie strictly in (0,pi) or (-pi,0). Endpoint distances, at theta=13*pi/14 and 15*pi/14, are respectively

    j=1: (l_2,l_3); j=2: (l_1,l_2); j=3: (0,l_1);
    j=4: (l_1,0);   j=5: (l_2,l_1); j=6: (l_3,l_2).

Thus every distance to V_1,...,V_6 lies strictly between consecutive old length levels. The only old length among P's seven heptagon distances is |P-V_0|=D.

Equality of two distances from P to regular-heptagon vertices places P on their chord's perpendicular bisector. All such lines pass through the origin and are the seven radial axes of arguments m*pi/7 modulo pi. If P lies on none of these axes, its seven heptagon distances are distinct: one is old and six are new, giving nine distances together with the original three. This is forbidden.

There is exactly one radial-axis intersection inside the allowed open arc. Indeed the polar argument of P increases strictly with theta, since

    d(arg P)/dtheta = D(D+cos theta)/|1+D exp(i theta)|^2 > 0

because D>1. Its endpoint polar arguments are 6*pi/7 and 8*pi/7. The sole radial-axis argument strictly between them is pi, attained at theta=pi. Hence P=1-D. Rotating proves that every diameter leaf is

    L_j=-(D-1)V_j,

and at most one leaf attaches to each cycle vertex.

## 2. At most three leaves, with two possible parent patterns
The exact checker below verifies that every four-element subset of the seven possible L_j, together with all seven V_j, determines exactly nine distances. Therefore X has at most three diameter leaves.

If at most two parents have leaves, a four-vertex cover of the diameter C7 can be chosen to contain both parents: deleting those at most two cycle vertices leaves paths with an independent triple. Its complement is the required four-cover. Thus cover number at least five forces exactly three leaves, whose parent set is not contained in any four-cover of the C7.

The checker explicitly enumerates all four-covers of the seven cycle edges (j,j+3), and all 35 parent triples. Exactly14 triples fail containment in every four-cover. Under rotations and reflections of the geometric heptagon they form two orbits of size seven, represented by

    {0,1,4} and {0,2,4}.

Each heptagon-plus-three-leaf configuration determines exactly eight distances. These two ten-point sets are the candidates in the theorem. The two parent patterns agree with the cycle-order description: the four nonparent cycle sites induce P4 or two disjoint edges.

## 3. Exact algebraic model and complete extension test
Put u=D=2 cos(pi/14). It is the largest real root of

    f(u)=u^6-7u^4+14u^2-7=0.

The irreducible polynomial is also obtained from T_7(u/2)=0 after removing the factor u. Work in K=Q(u), with this specified real embedding. Let C_0=1,C_1=u/2 and C_k=u*C_{k-1}-C_{k-2}; then C_k=cos(k*pi/14). Exact Cartesian coordinates are

    V_j=(C_{4j}, C_{|7-4j|}),  L_j=-(u-1)V_j.

Thus all squared coordinates and lengths lie in the degree-six field. The source `exact.py` constructs these coordinates and all pairwise squared lengths using exact field arithmetic, checks the cover/orbit census and all 35 four-leaf palettes, and handles both ten-point configurations without numerical approximation.

No further point of X can lie on a diameter edge: by the odd-cycle leaf lemma it would have to be another one of the seven L_j, but a fourth leaf already forces nine distances. Hence any additional point Q must be at a non-diameter distance from every vertex of the ten-point configuration. There are exactly seven available squared radii below D^2.

Choose the three fixed, noncollinear anchors V_0,V_1,V_2. Enumerate all 7^3=343 assignments of the seven squared radii to these anchors. Subtracting the first squared-distance equation from the other two yields a nonsingular 2x2 linear system for Q's two Cartesian coordinates. Solve it exactly by Cramer's rule and retain the solution only when its squared distance to the first anchor equals its assigned value. This exhausts all possible extra points.

For either parent pattern, exactly four candidate positions survive that first-radius test. After removing existing points and requiring every squared distance to the entire ten-point configuration to belong to its eight-element palette, none remains. Thus neither ten-point configuration admits any additional point while retaining its diameter graph and at most eight distances. Since every new diameter point was already excluded, both configurations are fully saturated in this scope.

## 4. Independent prime-field verification and safe specialization
`check-modular.py` independently repeats the decisive checks in F_1009, at all six roots of f:39,329,335,674,680,970. It verifies all 35 four-leaf palettes have nine distinct residues. For each ten-point model it verifies eight distinct nonzero palette residues and a nonzero Cramer determinant, enumerates all 343 radius assignments, and finds no admissible position other than existing model points. The specialization u=39 has two additional provisional Cramer candidates in the first pattern; both fail the full palette check. The other counts agree directly with the exact-field count.

Here is why this modular check is safe. Coordinates of the anchors and their squared palette values are polynomial expressions in u with powers of 2 as denominators, all units modulo1009. Every possible extra point is the unique Cramer solution for three old squared radii; the checked nonzero determinant makes its coordinates integral at each selected prime. Equalities of actual distances survive reduction. The eight palette values remain distinct, so if an extra point reduced to an existing model point, its three assigned anchor radii would equal that existing point's three actual radii, not merely their residues. The nonsingular characteristic-zero Cramer system would then make the two points identical. Therefore no genuine new point can be lost by removal of existing reduced positions. This supplies an independent exact audit, not a heuristic modular obstruction.

Replays:

    python exact.py
    python check-modular.py

The first needs SymPy; the second uses only the Python standard library. Neither uses floating-point geometry. Exploratory files `mod.py` and `real-scout.py` are not proof inputs.
