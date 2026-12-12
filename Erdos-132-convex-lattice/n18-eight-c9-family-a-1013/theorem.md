# Global C9 classes134 and293: every eight-distance extension has at most16 sites

## Statement

Let H be a strictly convex nine-point realization of either canonical rank word134 or293, copied in `words.json` from the batch1007 C9 class list. These cores use exactly seven positive distances. If a planar set S contains H and determines at most eight positive distances, then |S|<=16. In particular neither class extends to an eighteen-point eight-distance counterexample.

This is an extension theorem, not a claim that the nine-point cores themselves are unrealizable. It does not require a ten- or eleven-point hull, and covers every real parameter of both classes. The result deliberately allows candidate additions that might fail other constraints. No simultaneous compatibility claim about all sixteen positions is needed.

## Exhaustive geometric model

Both complete36-pair rank words preserve the permutations

    R(i)=i+3 modulo9,     sigma(i)=2-i modulo9.

These statements are checked directly. Every metric permutation of a noncollinear plane configuration extends uniquely to an isometry: match three noncollinear anchors, then use uniqueness from three anchor distances for every other point. R is an order-three rotation; choose orientation so it is120 degrees. Sigma is an involutive orientation-reversing isometry and is reflection in a line through the rotation center. It fixes site1 and swaps sites0 and2. The three R-orbits therefore have the following complete model in coordinates representing the physical point (x,y/sqrt3):

    V0=(c,d), V1=(s,0), V2=(c,-d),
    V_(i+3)=Rot(V_i),
    Rot(x,y)=(-(x+y)/2,(3*x-y)/2).

The six sites with indices0,2,3,5,6,8 lie on one circle about the common rotation center O. Since they are distinct points, that circle has positive radius and no three are collinear. Signed c,d,s are allowed; no orientation or arc restriction is silently imposed.

The source words give equal diameter ranks to pairs(0,4) and(0,5). Their squared-distance difference is

    2c^2-2cd-cs+ds-s^2.

Thus every realization obeys

    s^2+(c-d)s+2cd-2c^2=0.                       (1)

Conversely the polynomial coordinate model below checks every rank equality of both words, not just this necessary equation. Only necessary conditions are needed for the upper bound.

### The c=0 case

If c=0, equation(1) becomes s(s-d)=0. If s=0, sites1,4,7 all coincide at O, impossible. Otherwise s=d, in which case

    |V0-V1|^2=|V0-V2|^2=4d^2/3.

Those two pairs have distinct ranks in both words (rank1 versus rank2 for134, rank1 versus rank3 for293). This is impossible. Therefore c is nonzero.

### Rational parametrization with no missing branch

Divide all coordinates by c, a valid nonzero similarity even when c is negative, and put u=s/c. Equation(1) becomes

    (2-u)*(d/c)=2-u-u^2.

The value u=2 would give0=-4, so it is impossible. Set

    E=2-u, dnum=2-u-u^2, snum=u*E.

Multiplying the normalized coordinates by the nonzero scale E gives the polynomial model

    V0=(E,dnum), V1=(snum,0), V2=(E,-dnum),

and their two120-degree rotations. Every original realization occurs in this model up to similarity; no root selection, real interval, or algebraic conjugate is discarded.

The squared metric in these coordinates is N(x,y)=x^2+y^2/3. The checker verifies all36 rank equalities in both source words and that the six asserted circle sites have equal squared norms. Let L1,...,L7 in Q[u] be the seven distinct squared-length polynomials obtained from the rank groups of134. Class293 has the same palette with two ranks interchanged. At an admissible parameter all seven values are positive and pairwise distinct.

## Why five circle anchors cover every additional point

Fix the five circle sites with indices0,2,3,5,6. Because H already uses seven of the eight allowed positive distances, an extra site Q has at most one new distance to H. If Q has three old distances among these five anchors, choose that anchor triple and the three assigned old values. Otherwise at least three of its five distances are all the same new value. Three distinct points on the common circle are noncollinear, so their unique circumcenter is O. Thus this second alternative gives only the single candidate O.

It is consequently sufficient to examine exactly

    binomial(5,3)*7^3 = 3430

old-distance assignments to noncollinear circle-anchor triples, together with O. There is no need to guess or solve separately for the one possible new length.

## Exact symbolic saturation of one assigned triple

For anchors a,b,c and assigned squared lengths Aold,Bold,Cold, subtract the first squared-distance equation from the other two. Write

    A=2(b_x-a_x), B=2(b_y-a_y)/3,
    C=2(c_x-a_x), F=2(c_y-a_y)/3,
    den=A*F-B*C,
    v=N(b)-N(a)+Aold-Bold,
    w=N(c)-N(a)+Aold-Cold,
    X=F*v-B*w, Y=A*w-C*v.

Then Q has scaled coordinates(X/den,Y/den), where the physical y-coordinate is the latter divided by sqrt3. The determinant den is nonzero in every admissible realization because the three circle anchors are noncollinear. Its zero factors can therefore be discarded.

The first anchor distance gives the exact polynomial condition

    H=N(X-a_x*den,Y-a_y*den)-Aold*den^2=0.        (2)

For each of the six remaining hull sites j let

    value_j=N(X-Vjx*den,Y-Vjy*den),
    P_j=product_{L in old palette}(value_j-L*den^2).

At a root of(2), value_j/den^2 is Q's squared distance to site j. For every pair of remaining sites j,k impose

    P_j*P_k*(value_j-value_k)=0.                  (3)

This is precisely the necessary at-most-one-new condition: either j has an old distance, or k has an old distance, or their two new distances are equal. Conversely, imposing it for all pairs ensures that all non-old values among the remaining sites are equal. The assigned three values are already old, so no pair involving those anchors is needed.

The checker works exactly in Q[u]. It repeatedly takes gcds of(2) with the pair-product constraints(3), reducing products modulo the current polynomial when possible. The following factors are removed as impossible: E, any old length L, any difference of two old lengths, and den. At each stage every admissible root survives unless already ruled out. If(2) is identically zero, the first nonzero constraint starts the gcd; an identically-zero constraint imposes no condition.

It then removes factors of the two coordinate equalities

    X-Vjx*den=0, Y-Vjy*den=0

for each existing hull site, and similarly X=Y=0 for O. Such a removed root has been covered by an existing site or O, rather than excluded. Coordinate identities with those sites can be accepted immediately. Repeated gcd-factor removal is sound even for multiple roots: every root removed lies in the indicated forbidden locus or covering position.

## Complete outcome and safe cardinality bound

The exact replay checks all3430 assignments, with totals

-130 coordinate identities with a hull site or O;
-654 initially constant or forbidden-only cases;
-2640 additional cases exhausted by pair constraints and hull/O coordinate coverage;
-six residual assigned triples;
-zero identically unconstrained residual branches.

For completeness, all six residual branch polynomials are the same monic quartic

    u^4+8u^3-48u^2+32u+16.

The six triples, their assigned old indices, and exact coordinate numerators and denominators are printed in `replay.txt`. The proof does not require excluding any real root of this quartic. For any one fixed geometric parameter u, each residual assigned triple determines at most one point by its nonzero anchor determinant. Hence the union of all six residual branches contributes at most six additional points. Every other possible addition is O or an existing hull site. Therefore

    |S| <= 9 + 1 + 6 = 16 < 18.

This is a uniform bound, including every exceptional parameter. Candidate overlap or incompatibility can only lower it. In particular there is no inference from a finite collection of sampled real parameters, no sign-dependent numerical algebra, and no assumption that the candidate points coexist.

## Reproducibility

Files: `theorem.md`, `check.py`, `words.json`, `replay.txt`.
Run `python3 check.py` with SymPy installed. All polynomial arithmetic is exact native Q[u] arithmetic. The checker reads only the supplied source words, checks the geometric-model identities, performs the complete3430-case saturation without a search budget, asserts the counts and the six quartic residuals, and prints a final PASS. No network or repository access is required.
