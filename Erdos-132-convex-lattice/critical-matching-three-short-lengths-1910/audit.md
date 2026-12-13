# 1910 independent verification — PASS

I checked general_132_persistent_2125/short3_v1:

* theorem.md f3ae98657635c6e6af21120f659f46111783128855252581444014310b4b63e5
* verify.py 9fec4d417bb304faff837d44f497d4e1b4f6b6ad6e4e43e49fb7d8de80f40a16
* replay.txt 800ce3ffa23d2b7a264682bedce0d4ef9468601aec6741521617df7279f0fc17

Ran python3 -B verify.py with an exact diff against replay.txt; strict
rational margin 249/1000000 and 33 permissible local charge rows match.
The finite checks are supplementary, not the geometric proof.

1. The gap formula gives p=√3Dm−m², D≤2/√3 by the three
   directions, and D(m) strictly increases through m_*.
   On m≤m_* the square-root loss is <.024m, giving p≥√3 m.
   Normals are valid separately on A and B. A B-chain between
   points at most 2m apart has normal cosine greater than −1/5.
   For three positive blocks the sum of the other two always has
   nonzero direction in the same sector; rotating a block to its
   worse endpoint cannot increase the norm, successively for all
   three. The lower quadratic x²+y²−2xy/5 has positive definite
   Hessian and nonnegative gradient at (2m,m). This excludes any
   such three-block short chain. The degree bound gives ≤2b.
2. For A, subtracting the two cross squares from the two diameter
   squares gives exactly 2(j−i)·(t_i−t_j)≥2p. Since G≤1 and
   g≤4m the shorter normal turn is well-defined, and the matched
   chain has the corresponding antipodal normal sector. At low
   m, projection followed by Cauchy yields gG≥4cos²(h)p>4m,
   impossible. At higher m the two successive full-line gaps give
   h≥2acos(1/D); hence g+G≥4√p/D. The endpoint checks for
   (1+4m)²−12√3m<0 on [.09,.184] apply by convexity. Thus the
   A-neighbor count of any B-site is at most two, since no triple
   is pairwise adjacent on a cycle with at least six vertices.
3. The signs u_i·e≤−U and u_j·e≥U come by expanding
   |j−t_i|², |i−t_j|²≤1. Likewise v_z−Du_i=(z−i)−(w_z−t_i)
   with norm ≤1+2m; the unit witness is not i or j and cannot
   be an extra diameter partner of either mate. Two strictly
   exposing normals have opposite signs on the separation.
   The convex combination perpendicular to it has norm in
   (0,1], because its dot with each of u_i,u_j is ≥C>0.
   Normalization preserves those inequalities. Angular subtraction
   with e and −e then bounds the absolute projected separation
   from below by m sin(asin C+asin U)=mF(C,U). Three such
   increments exceed (4−t)m by the certified margin.
4. C′≤D′/2−2 follows from 2−1.184√3/2>√3/2; U is convex as
   a function of t, with endpoint D/2 at t=p/m and the stated
   value at 4. On the rectangle, F_C≥√(2/3)−1/3 and
   0<F_U≤1. The t derivative of t+3F is at least
   1−3√3/(2t²)>0. At t=p/m, t′≤1/2, U′=D′/2≤√3/4,
   so the m derivative has the claimed strictly negative upper
   bound. The terminal inequality uses lower rational inputs
   monotonically for F; it is not interpolation from samples.
5. Each second mixed edge is charged to its unique adjacent A
   pair, at most three per side. Opposite lengths have product
   ≥p>8m², so a ≤2m side leaves zero possible charges on
   its opposite side. This yields the claimed 3(a+b), counting
   only H. The all-supported consequence uses three distinct
   lengths ≤2m and the independent diameter bound. The two-rank
   obstruction uses 1871's equilateral extension, 1894's unique
   mixed-support charge and the boundary minimum lemma; the
   reflected 150-degree angles give a 30-degree exterior turn.
   The packet neither includes missing sites in the count nor
   claims closure of the remaining two-rank case.
