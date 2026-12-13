# Independent audit of exact gap-123 local theorem (1701)

**PASS**, for the stated six spoke centers and the exact induced
matching and three center marks. This is not an exclusion of all
three-mark labels. Frozen inputs audited:

- theorem.md 6999aa4523a0437fb7245d832d3ca8d822d5eb94d486fa11cc5e1ac3ba59c684
- ranks.cpp fbbec92bd58f151b2367e63ec83d612147b0553594d90017eaad07bab0021b49
- replay.txt dd33bcf59d06e796a526f0864fb804815d7b6f35083bc679628426922f8794ff

Independent reconstruction:

1. In clockwise B,P,E,F,Q,A the starts are BE=0, PF=1,
   QB=4. Reflection and rotation permute the cyclic gaps 1,2,3
   through all six orderings. Only BQ,PF are opposite starts.
   For the three induced matched diameter lines one angle is
   at most 60 degrees; their oriented vector sum has length at most
   two by the two nonmatching cross lengths, giving p≤1/3.
2. Equal diagonals BF=PQ and legs BQ=PF make the vector between
   the midpoints of BP and QF perpendicular to both the sum and
   difference of their directed vectors. Thus the bases are
   parallel, ordered alike and centered, giving exactly L and
   p=ab. The clockwise BP and FQ junctions have the given signs.
   sqrt(3)/2 ≤ l(a),l(b),L ≤ 1 and L>min(l(a),l(b)) yield
   0<XY<1 even for two active hull occupants. Other-center distances
   are low by junction uniqueness in K; no center belongs to K.
   Any hull occupant is a noncenter, hence low to every nonvertex.
3. The clockwise rays at B place BE before BF, hence the positive
   turn from F/D with h≤1 by EF<1. E has a nonvertex contact U by
   hypothesis, and no extra support, F, or P are the only three
   options, by arc order and absence of triple contacts. U is
   distinct from both junctions by EX,EY<1. It is low to each
   independently of their hull status. At E the chord joining
   the unit directions to B,U is UB, giving both signed rotations.
   In mode 4 the A-vector uses the full radius D, both signs,
   and AB²=(D−1)²+D t²; hence |t|≤1. Exactly B,P,F,Q,X,Y,U
   are low to A; E is excluded. No extra contact at a center
   beyond the one chosen at E has been assumed.
4. The two rationalized squares follow from
   l(a)−L=−b(2a−b)/(4(l(a)+L)) and the exchanged identity.
   Their fractions have absolute value below 1/√12, so both
   strict rank edges hold. The initial ten, six contact and
   seven extension quantities fit all arrays. A unit at F or
   P is required to meet one and its fixed slot is a duplicate
   BP², never that putative unit treated as low. No variable
   slot indexing; the descendants inherit only valid comparisons.
   The rank walk counts seven strict steps, the factor-four
   lower increments and remaining steps to unit are safe.
5. Seven disjoint intervals pin all seven squared low values;
   remaining nonvertices number at least seven even when all
   X,Y,U are nonvertices. Their distances to X,Y,U are low,
   and to B,P,F,Q,E at most one. XY vertical upward gives
   the stated height from subtracting the two circle equations
   and both signs for the abscissa. Dropping the comparison
   to A is safe. A box narrower than the first-rank lower
   bound in squared diagonal contains at most one site, even
   if boxes overlap. Nonpositive uncertain divisors and wide
   boxes do not trigger a rejection. Both closed halves are
   used throughout; checked 128-bit outward arithmetic, corrected
   square roots and assertion-enabled indexing matched the proof.

Cold command on an independent copy:

    g++ -std=c++20 -O3 -Wall -fsanitize=undefined -fno-sanitize-recover=undefined ranks.cpp -o ranks
    ./ranks > actual.txt
    diff -u replay.txt actual.txt

UBSan exit clean; no difference. Primary terminal counts 201,468,
198,493 and 183,835 respectively total 583,796, with **zero open**.
The intermediate contact passes 3,150, 2,725 and 631 are not
terminal unresolved boxes. The sixth-center test rejects 32,917
mode-4 extensions. Independent output digest matches replay.txt
above.
