# Second-distance degree at most eight at each unique-diameter endpoint

**Theorem.** In an18-point planar set with exactly nine positive distances and at most one distance occurring on at most18 unordered pairs, let AB be the diameter and d the second-largest distance. Then each of A,B has at most eight neighbors at distance d. Consequently at least three of the19 d-pairs avoid both A and B.

## Counting and the nine-neighbor saturation case

There are153 pairs. The planar diameter bound is at most18 pairs. Each of the other eight distances must occur at least19 times; hence the diameter D is unique and each nondiameter occurs exactly19 times.

Normalize d=1 and place A at the origin. Every d-neighbor of A is on the unit circle, and its distance to B is at most1. As |AB|=D>1, these neighbors occupy a closed arc of angular width2 arccos(D/2)<2pi/3. They are all diameter-inactive, so their mutual distances are at most1. The extreme angular separation on this arc is therefore at mostpi/3. The chord function is strictly increasing on this interval.

If k such neighbors exist, distances from one extreme neighbor to the other k-1 give k-1 distinct nondiameter lengths. Thus k<=9. If k=9, these eight distances exhaust the entire nondiameter palette, including its maximum1; the arc span is consequently exactlypi/3.

Write its angular parameters0=t0<t1<...<t8=pi/3. The eight positive parameters give all allowed positive angular differences. The seven differences ti-t1, i=2,...,8, are positive, distinct, and smaller than t8, so increasing order identifies them with t1,...,t7. Hence ti=i*pi/24. The neighbors are precisely nine equally spaced unit-circle points on a60-degree arc. Their eight positive pair lengths are

    ell_j = 2 sin(j*pi/48),  1<=j<=8; ell_8=1.

The following exact saturation check shows that the only point distinct from these anchors whose nine distances to them all belong to this eight-length palette is their circle center A. But B is distinct from A and all anchors, and all its distances to them are nondiameter lengths. This is a contradiction. Therefore k<=8, symmetrically at B. At most16 d-pairs meet A or B, leaving at least19-16=3 inactive d-pairs.

## Exact finite saturation calculation

Rotate the arc so its middle anchor is(1,0), with extreme anchors(sqrt3/2,-1/2) and(sqrt3/2,1/2). Let u,v,w be a proposed point Q=(x,y)'s squared distances to these three anchors. Each lies among the eight values

    L_j = 2-zeta^j-zeta^(-j), zeta=exp(2pi*i/48), 1<=j<=8.

Subtracting the three distance equations uniquely determines doubled coordinates

    X=2x=(u+w-2v)(2+sqrt3), Y=2y=u-w.

The middle-anchor equation is (X-2)^2+Y^2=4v. For the anchor at angle k*pi/24, -4<=k<=4, its squared distance multiplied by4 is

    X^2+Y^2+4 - 2X(zeta^k+zeta^(-k))
                  - 2Y(-i)(zeta^k-zeta^(-k)).

Here sqrt3=zeta^4+zeta^(-4), and i=zeta^12. Test all8^3=512 triples. The integer-polynomial checker `degree-exact.py` reduces modulo the minimal polynomial Phi48(x)=x^16-x^8+1. Nine triples satisfy the exact middle-anchor equation; exactly one survives the remaining anchor distances: u=v=w=L8=1, X=Y=0. No floating-point approximation or unproved denominator clearing is involved.

## Independent modular certificate

`degree-modular.py` repeats the necessary-condition sieve in F_1009 with primitive48th root13, independently of polynomial arithmetic. The only surviving triple is again ranks(8,8,8). The reduced palette is injective, including zero. Thus the actual triple must be u=v=w=1, not merely congruent to an unknown triple. These three actual circle equations uniquely give the original center. This injectivity step is essential: the argument does NOT infer actual zero coordinates merely from zero residues.

The modular specialization is legitimate because the displayed doubled-coordinate formulas and all tests are integral polynomial expressions in zeta; the only coordinate denominator is2, invertible modulo1009. The primitive-root and Phi48 identities are asserted in the checker.

Run `python3 degree-exact.py` and `python3 degree-modular.py`. Both use only the Python standard library. This lemma applies globally to the exactly-nine-distance branch; it makes no eight-distance or full18-point exclusion claim.
