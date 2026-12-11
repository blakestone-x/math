# Diameter degree nine in a planar nine-distance set

**Theorem.** A planar set with at most nine distances and a vertex of diameter degree nine has at most twelve points. Consequently every hypothetical nineteen-point nine-distance counterexample to Erdős–Pach132 has maximum diameter degree at most eight, using the prior degree-ten saturation as well.

The theorem does not assume a unique diameter, a diameter forest, or an n18-specific hull reduction.

## Angular difference classification

Normalize the diameter to1 and its chosen degree-nine vertex to the origin. Its nine neighbors lie on the unit circle. Their pairwise distances are at most1, so they lie on an arc of angular span at most pi/3. Indeed, choose their angles relative to one neighbor in[-pi/3,pi/3]. The extreme angles differ by at most2pi/3<pi, and their chord restriction forces this difference to be at most pi/3. On this short arc, positive angular differences and chord lengths correspond injectively. The nine angles thus determine either eight or nine positive differences.

We use a precise integer difference-set bound: for a finite integer set A with minimum0, maximum l, gcd1 and cardinality n,
 |A-A| >= min(l+n,3n-3).
This is Lemma4 of Vsevolod F.Lev, *Large sum-free sets in Z/pZ*, Israel Journal of Mathematics154(2006),221–233, DOI10.1007/BF02773607. The paper credits the difference form to Freiman and derives it from Lev–Smeliansky[LS95,Theorem2]. Author-uploaded primary full text: https://www.researchgate.net/publication/250694692_Large_sum-free_sets_in_Z_p_Z . We use the stated integer lemma, not an unstated real-number inverse theorem.

Here is the exact passage from arbitrary real angles to integers. In R^9 impose all homogeneous rational linear equations a_i-a_j=a_k-a_l that hold for the actual ordered angles. Their solution space is rational, hence rational points are dense in it. Choose such a rational point preserving all the finitely many strict inequalities between unequal differences of the actual angles, including their order and signs. Clearing denominators, translating the minimum to0, and dividing by the integer gcd gives an integer set with exactly the same ordered difference-equality pattern. It has |A-A|<=19. The cited bound gives l<=10; also l>=8 because there are nine distinct integers.

classify.py exhausts all nine-element integer subsets with endpoints0,l for l=8,9,10 and at most nine positive differences. Exactly ten patterns remain:
1. {0,...,8};
2. {0,...,9} minus one of1,...,8;
3. {0,2,3,4,5,6,7,8,10}.

For each pattern it constructs the matrix of all equal-difference relations and checks rank7 exactly. Its real solution space is therefore two-dimensional, spanned by the constant vector and the displayed integer pattern. Because the original angles share exactly those relations, they are an affine image of that pattern, with positive scale. This justifies reversing the rational embedding; no commensurability assumption was made.

## Branch A: nine consecutive arc sites, span strictly less than60 degrees

Write the angles as j*theta for j=0,...,8, with0<theta<pi/24. The center plus the nine sites uses exactly nine distances: the eight chord lengths and the radius1, which exceeds every chord. Hence no added point may introduce another distance.

Put t=2cos(theta), zeta=exp(i*theta), and represent a point by a+b*zeta. Its squared norm is a^2+t*a*b+b^2; multiplication by zeta sends(a,b) to(-b,a+t*b). This gives the nine arc vertices as polynomial coordinate pairs in Q[t]. The nine squared-distance polynomials are the eight chords and1.

Any added point has old squared distances to the first three noncollinear arc vertices. There are9^3=729 assignments. Subtracting circle equations determines rational coordinate functions X(t)/D(t),Y(t)/D(t). The remaining first-circle equation is a polynomial F(t)=0. Membership of each further core distance in the old palette is expressed by a product of nine polynomial differences. verify.py takes the exact gcd over Q[t] of these equations, removing only factors that would make a palette length zero, two old lengths equal, or a denominator zero. Coordinate functions identical to existing core sites are discarded.

We have99/50<t<2: cos(theta)>1-theta^2/2 and pi<22/7 give2cos(theta)>2-(11/84)^2>99/50. Exact real-root counts on this interval discard irrelevant factors. The exhaustive computation leaves no generic additional point and only two candidate rows. Each is supported on the same irreducible polynomial
 t^9-9t^7+27t^5-30t^3+9t-1,
which has exactly one real root in(99/50,2). Each rational row gives at most one actual point at a fixed parameter. Thus at most two sites can be added to the ten-point core: the total is at most twelve. This bound already suffices; no compatibility or numerical root approximation is needed.

## Branch B: nine consecutive arc sites, span exactly60 degrees

Now theta=pi/24. The center and nine arc sites use only eight old distances because the endpoint chord equals the radius1; one new distance is allowed.

Choose the first five arc vertices as anchors. For any additional site, either three anchor distances are old, or three equal the only new distance. In the latter case it is the common circle center, already present. Enumerate all10*8^3=5120 old assignments and the anchor circumcenters.

Use circular coordinates(P,Q)=(z,conjugate(z)) and squared distance(P-a)(Q-b). Reduce a primitive48th root to2 modulo97. The checker verifies eight distinct nonzero old squared residues and invertible determinants for all anchor triples. After filtering distances to the full core, the only non-core residues are the adjacent arc vertices zeta^-1 and zeta^9.

These residues lift to exactly those actual points, not arbitrary collisions. In every old-triple assignment, the true distances from the indicated adjacent vertex to the three anchors are either old or the step-nine chord. The latter's residue54 is checked to lie outside the old spectrum and zero. Consequently an assigned old residue must represent the identical true old length; unique noncollinear trilateration then identifies the point. Circumcenter assignments yield only the actual center. Existing-core residues lift similarly using injectivity of the old spectrum together with zero.

Both adjacent arc vertices are forbidden by the diameter: each is9*theta=3pi/8 radians from the opposite endpoint, exceeding pi/3 and therefore giving a chord longer than1. Hence this branch has no added points and at most ten sites.

## Branch C: nine positive angular differences

The other nine integer patterns determine nine neighbor chord lengths. The full set has at most nine lengths and includes center-neighbor length1, so that length must be a neighbor chord. It is the largest possible chord; therefore the angular span equals pi/3.

For {0,...,9} minus one internal index, theta=pi/27 and the old palette consists of all nine chords of the complete ten-site arc. For each of the eight missing-index cases, mod-fixed.py reduces a primitive54th root to12 modulo109 and checks all729 assignments to three present anchors. Only existing-core residues and the missing tenth arc vertex remain. Every distance from that missing vertex to the anchors is old, so injectivity and unique trilateration lift it uniquely. The whole set has at most eleven points.

For {0,2,3,4,5,6,7,8,10}, theta=pi/30, and the chord-index palette is{1,...,8,10}. Reducing a primitive60th root to2 modulo61, the729 assignments leave only existing-core residues. Thus this branch has at most ten points.

In these finite-field checks all old residues and zero are distinct, and the relevant anchor determinants are invertible. A real candidate belongs to the cyclotomic field by its three old distances and the nonsingular linear system, so reduction is legitimate. Unknown-distance merging is permitted in Branch B and can only admit false positives. The explicit lift arguments eliminate any ambiguity from residue collisions.

## Replay and dependencies

    python classify.py
    python verify.py
    python mod-fixed.py

Python3 and SymPy are used for exact integer/rational polynomial arithmetic, matrix ranks, factorization and real-root counting. mod-fixed.py uses Python's integer arithmetic only. All branches and parameter endpoints are separated explicitly. The result bounds extensions of these local diameter configurations; it does not close the remaining n19 problem or h17 globally.
