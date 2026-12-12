# Three finite nonregular C9 classes:59,291,325

All numbering refers to the [canonical rank-reduction packet](../n18-eight-c9-rank-1007/theorem.md); the seven pre-batch residual words are copied with their original indices in `finite-classes.json`. These closures concern extensions to eighteen points with at most eight distances, not intrinsic impossibility of the nine-point hulls.

## Symmetry and six-circle models
Classes59 and291 have rank-preserving rotation i->i+3. Every rank-preserving permutation is realized by a Euclidean isometry: choose three noncollinear sites, use SSS, then the three-distance uniqueness of every other site. The order-three orientation-preserving map is rotation by120 degrees. Rank-preserving reflections are i->2-i for59 and i->1-i for291. The six-site circle is proved by equal-diagonal/equal-opposite-side isosceles-trapezoid tests and merging blocks sharing three sites; its center is the order-three rotation center.

In coordinates (x,y/sqrt(3)), write the two circle orbits as (c,d),(c,-d), with c^2+d^2/3=1. Their order-three rotations use R(x,y)=(-(x+y)/2,(3x-y)/2).
For59 the base triple of sites0,1,2 is (c,d),(s,0),(c,-d).
For291 it is (c,d),(c,-d),R^2(s,0).
Remaining sites are their rotations R and R^2. The sign/rotation conventions include either orientation by reflection. Strict convex cyclic order permits choosing c>0 and the appropriate signed d,s; the algebraic saturation below covers all conjugate embeddings anyway.

## Class59
All six consecutive chords of its proved six-site circle (indices0,2,3,5,6,8) have rank2. A convex cyclic equilateral hexagon is regular: equal chord steps around the circle have equal positive central angle, and the six steps close. Normalize this circle to radius1. Its sites may be put at0,60,...,300 degrees. Site1 lies on the bisector at30 degrees, with signed radius s. The diameter rank6 is4 in squared units, while site1 has diameter distance to site6 (angle240 degrees). Hence s^2+sqrt(3)s-3=0. The negative root has3s^2>4, contradicting that rank5 (within the orbit of site1) is below diameter4. Thus s=(sqrt(15)-sqrt(3))/2.

After rotating, use coordinates (a,b*sqrt(3)) over Q(sqrt(5)):
site0=(1,0), site1=(3(sqrt(5)-1)/4,(sqrt(5)-1)/4), site2=(1/2,1/2), followed by120-degree rotations. sat59.py checks every prescribed rank equality and all six distinct squared lengths exactly.

Any additional point to a six-distance nine-point core has at most two new anchor distances. Among any fixed seven anchors, either three distances are old, or three distances are the same new value. In the former case, subtracting squared-distance equations gives a unique candidate from an old-length assignment to a noncollinear triple. In the latter, the point is that triple's circumcenter. All triples of the first seven anchors are noncollinear, checked by the35 nonzero determinants and full7560=35*6^3 trials.

sat59.py enumerates these possibilities and tests the full core. There are89 distinct candidates, of which4 non-core points use at most two new distances. Exact compatibility search gives at most4 simultaneous additions. Therefore class59 has at most13 points with at most eight distances.

## Class291
Its rank equalities yield these three equations directly (model.py also derives them by exact symbolic substitution):
3c^2+d^2=3,
s^2-2cs+2cd-2c^2=0,
3s^2=3c^2+2cd+d^2/3.
Put q=c^2, v=cd, w=cs. Then v^2=3q(1-q), w=(1-4q+8v)/6, and
(16-88q)v-200q^2+172q+1=0.
The denominator11q-2 cannot vanish: at q=2/11 this equation's constant part is nonzero. Thus
v=-(200q^2-172q-1)/(8(11q-2)),
w=-(244q^2-191q+1)/(6(11q-2)),
and substitution into v^2=3q(1-q) gives
(208q^2-128q+1)(304q^2-296q+1)=0.
Neither factor has q=0. This proves exhaustive algebraic coverage by two irreducible quadratic fields, without numerical root selection.

Rotate site0 to(1,0) in coordinates(a,b*sqrt(3)). Then site1=(2q-1,-2v/3), site2=(-(w+vw/q)/2,-w/2+vw/(6q)); rotate these by120 degrees for the rest. The scripts currently encode v,w as polynomial reductions from the same equations; exact rank checks verify the model. Both embeddings of each quadratic field are covered because every zero/nonzero and equality decision is in the abstract field.

The seven-anchor dichotomy above gives7560 old assignments plus35 circumcenters in each field. For304q^2-296q+1:102 candidates,10 eligible additions, maximum3 compatible. For208q^2-128q+1:113 candidates,13 eligible additions, maximum4 compatible. Thus every class291 realization has at most13 points with at most eight distances. Checkers: sat291.py and sat291b.py, with exact replay outputs.

## Class325
The forced circle contains sites0,...,7. Removing site8 from the diameter cycle leaves the equal-chord path [4,0,5,1,6,2,7,3]. Successive equal chord steps on a circle have the same signed angular step (changing direction would immediately repeat the previous site). For path offsets1,...,7, the ranks are [8,1,7,3,5,5,3]. Equality at offsets5 and6 gives cos(5theta)=cos(6theta), hence theta=2pi*k/11 (the zero-step alternative is excluded). Distinctness and the known convex cyclic order of labels0,...,7 select k=5 or its reflected equivalent6. Equivalently, put zeta=exp(2pi*i/11); the eight sites are its powers [5,4,3,2,0,10,9,8]. This cyclic order may also be checked directly for each of the ten possible nonzero k modulo11.

Site8 is an intersection of the two diameter-radius circles centered at sites3,4. In the real degree-five cyclotomic field K=Q(zeta+zeta^-1), use coordinates a+b*zeta and norm a^2+t*a*b+b^2. Put h=V3-V4, m=(V3+V4)/2, D=|V3-V7|^2, J(a,b)=(-t*a-2b,2a+t*b). Then
V8=m+sqrt(Q)*Jh, Q=(D-|h|^2/4)/((4-t^2)|h|^2).
The two signs cover both intersections. sat325.py verifies X^2-Q is irreducible over K and works in the quadratic extension, thereby covering both embeddings. All nine-site rank equalities and eight distinct squared distances are verified exactly.

Since all eight permitted distances are already used, every added point's distances to sites0,1,2 are old. The512 assignments determine at most one site each by noncollinear trilateration. Exact replay leaves six existing sites and no new point. Thus class325 cannot be extended at all with only eight distances.

## Scope
Together with466 exact rank-class exclusions and the parent's independently handled class361, these finite closures leave the four one-parameter seven-distance families134,293,343,344. They are not closed by this packet. No sampled parameter check is used as proof.
