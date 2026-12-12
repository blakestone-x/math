# Chiral fully-whiskered pentagon: no eighteen-site eight-distance extension

## Statement and scope

Let C_j=(cos(2*pi*j/5),sin(2*pi*j/5)), j=0,...,4. Let W be a point and let W_j be its five rotations through multiples of2*pi/5 about O=(0,0). Suppose H={C_j,W_j:0<=j<=4} consists of ten distinct points, has diameter D=2*cos(pi/10), satisfies |W-C_0|=D, and determines exactly eight positive distances.

**Theorem.** Every planar set S containing H and determining at most eight positive distances is contained in the union of H, O, and the five rotations of the reflection of W in the x axis. Consequently |S|<=16. In particular H has no eighteen-point eight-distance extension.

This is an extension obstruction. It does not assert that H itself is unrealizable or that all sixteen covering positions are simultaneously admissible.

The accompanying eight source words are the full-eight-rank words of h10 C5 retry10-10, indices3,4,5,6,10,11,12,13. The checker verifies the complete45-pair metric symmetry i -> i+2 and the fully-whiskered diameter graph (even core sites with edges from2k to2k+4 and2k+5, modulo10). In any noncollinear realization a metric permutation is a plane isometry: fix its action on three noncollinear anchors and use uniqueness from three distances for all other sites. This permutation has order5. Convex order of the even core sites makes it rotation through72 degrees, up to orientation reversal. Normalize their radius to1 and choose source site0 as C_0. Source site5 is W and is at diameter distance from C_0. Thus every realization of those eight words satisfies the theorem's premises. The fifteen six-rank words are handled in the separate symmetric-pentagon packet; no seven-rank word occurs in this residual list.

## Coordinates and complete parameter coverage

Put q=sqrt(5), ss=sin^2(72 degrees)=(5+q)/8, c0=(3+q)/2 and write W=(x,y), Z=y*sin(72 degrees). Its squared radius is R=x^2+Z^2/ss. Since D^2=(5+q)/2, the diameter equation gives

    R=2x+c0,
    ss*(x^2-2x-c0)+Z^2=0.                         (1)

Set x0=-(1+q)/4 and z0=q/4; this is a point on the conic(1). For a real parameter u define

    E=1+ss*u^2,
    X=x0*E-2*(ss*(x0-1)*u^2+z0*u),
    Znum=z0*E-2*(ss*(x0-1)*u+z0),
    Rnum=2*X+c0*E.

Then x=X/E, Z=Znum/E satisfies(1), as checked identically. E is strictly positive for real u.

Here is why no geometric case is lost. The line x-x0=u*(Z-z0) meets the conic at (x0,z0) and the displayed point. If Z differs from z0, choose u=(x-x0)/(Z-z0). The base point (x0,z0) itself is attained at the finite tangent parameter u=-z0/(ss*(x0-1)). The sole point of the conic potentially omitted by finite u is (2-x0,z0). But averaging |W-C_j|^2<=D^2 over the five core vertices gives R+1<=D^2, hence by(1), x<=0. The omitted point has x=2-x0>0 and is impossible. This argument uses no restriction to one chirality and no unproved parameter interval.

Let C_j=cos(2*pi*j/5) and T_j=sin(2*pi*j/5)/sin(72 degrees); both belong to Q(q). In scaled coordinates (physical x, physical y*sin72), the core and leaf positions, with denominator E, are

    (C_j*E, ss*T_j*E),
    (C_j*X-T_j*Znum, ss*T_j*X+C_j*Znum).

Their squared norms have numerators E and Rnum respectively. The five reflected-leaf covering positions have numerators

    (C_j*X+T_j*Znum, ss*T_j*X-C_j*Znum).

Together with the ten hull sites and the origin, these are sixteen covering positions. They need not all be distinct or admissible, which only strengthens the upper bound.

## The eight old squared lengths

With l=(5-q)/2 and b=(5+q)/2 the complete old palette, each divided by E, is

    l*E, b*E, l*Rnum, b*Rnum,
    b*E+2*(1-C_j)*X-2*T_j*Znum,  j=1,2,3,4.       (2)

The checker verifies all ten coordinate norms and all45 hull pair distances exactly, as polynomial identities, and checks that their distinct formal values are precisely these eight expressions. Since the physical hull has exactly eight positive distances, none of(2) vanishes and no two coincide at an admissible parameter.

## Exhaustive three-anchor saturation

An extra site Q has all its distances to H in the eight old values, since H already uses the whole permitted palette. Assign its squared distances to core anchors j=0,1,2. There are exactly8^3=512 assignments, independent of all other ranks.

Writing Q=(U/E,V/(E*sin72)), subtraction of its first anchor equation from the second and third gives a nonsingular linear system. In the checker's notation, for assigned length numerators a,b,c,

    A=2*(1-C_1), B=-2*T_1,
    C=2*(1-C_2), F=-2*T_2,
    U=(F*(b-a)-B*(c-a))/(A*F-B*C),
    V=(A*(c-a)-C*(b-a))/(A*F-B*C).

The determinant is nonzero because these three core vertices are noncollinear. The first anchor equation is the degree-at-most-four polynomial

    H=ss*(U-E)^2+V^2-ss*a*E=0.                    (3)

Once(3) holds, Q's squared norm is (a-E+2U)/E; denote the numerator by rad. For any remaining hull site with scaled coordinate numerators (hx,hy) and squared norm numerator hn, its squared distance to Q has numerator

    value=(rad+hn)*E-2*(U*hx+V*hy/ss)

over E^2. Membership in the old palette is the exact polynomial equation

    product_{L in (2)} (value-L*E)=0.             (4)

The checker successively takes polynomial gcds of(3) with(4) for the other two core anchors and all five leaves. At every stage it removes factors supported only where E, an old length numerator, or an old-palette difference vanishes. Those parameters are impossible under the premises. Repeated factor removal preserves every admissible root. In the event of an identically-zero initial equation, the first nonzero product constraint starts the gcd; a zero product imposes no constraint.

Finally, for each of the sixteen covering positions (v/E,w/(E*sin72)), remove common factors of U-v and V-w from the surviving polynomial. Such factors certify equality to that covering position, rather than an exclusion. A coordinate identity with a covering position can be accepted immediately. This root-covering logic is valid over Q(sqrt5), and therefore at every real parameter in its fixed positive-sqrt5 embedding. No numerical root finding, unverified sign choice, or finite-field lifting is used.

## Exact replay and conclusion

Run `python3 check.py` with SymPy installed. Arithmetic after construction is entirely in the native polynomial ring Q(sqrt5)[u]. The source word data is local `hull-words.json`; no repository or network access is needed.

The complete512-case result is:

-20 coordinate identities with covering positions;
-102 assignments whose first equation has only forbidden roots, or is a nonzero constant;
-390 other assignments exhausted by the remaining distance conditions and covering-position factors;
-zero uncovered assignments.

Assertions check these counts and the zero residual set. Hence every additional site is among the sixteen stated positions, proving the theorem. No search budget or partial computation enters this result.
