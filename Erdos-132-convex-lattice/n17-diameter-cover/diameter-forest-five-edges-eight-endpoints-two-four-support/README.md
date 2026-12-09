# The two-label special support with a four-label alternative is also impossible

**Theorem.** Let eight distinct planar points have diameter one and diameter graph \(P_4+2K_2\). Partition the endpoints into the four edges of the diameter perfect matching. Each pair of matching edges has a *support*: the set of nonunit squared labels on its four cross pairs. The two outer edges of \(P_4\) are the special pair. It is impossible for its support \(S\) to have size two and for there to be just one other support \(T\) of size four. This is an endpoint-only theorem, regardless of possible overlap of the supports. In the [five-edge spectrum reduction](../diameter-forest-five-edges-eight-endpoints-rank/README.md) it excludes the seven-endpoint-distance, no-three-introducing branch \(S_2,T_4\). Together with the [three-label special support exclusion](../diameter-forest-five-edges-eight-endpoints-two-support/README.md), the only seven-distance no-three-introducing two-support case left is the disjoint \(S_3,T_3\) case.

## 1. Four-dimer layouts and the three possible cores

The \(T\)-pairs all have the same angle between their projected diameter directions, by the strict cross-square bound and the four-label Gram-factor uniqueness in the dimension theorem. Hence they have maximum degree two in the pair graph. Four \(T\)-pairs would give a four-cycle of equal angles and four equally spaced axes. The special axes would be opposite corners of that cycle, which cannot hold: the special \(P_4\) arc contains neither of the other matching axes by the [staircase direction order](../diameter-forest-staircase/README.md). There are therefore one, two, or three \(T\)-pairs. The at most degree-two placements, excluding the special edge, give 23 layouts. They are only necessary choices.

The graph consisting of the special edge and the ordinary \(S\)-pairs is connected. If it had a singleton component, its three incident pairs would all be \(T\). If it had two components of size two, all four pairs across the components would be \(T\). Both alternatives are excluded. There is in particular at least one ordinary \(S\)-pair.

Write \(x,y\) for the squared chords across the two positive turning gaps of \(P_4\), and \(z\) for its other nonunit square. Exactly two of \(x,y,z\) are equal. By reversing the path and reflecting the image if needed, the types are:
* Equal-gap case: \(u=x=y\), \(w=z\), with \(w=(1-u)^2\).
* Nonedge-gap case: \(u=x=z\), \(w=y\). The special Gram factor is \(u^2+uw^2-3uw-2u+1=0\).

Each ordinary \(S\)-cross array uses both labels \(u,w\). Its repetitions have four types: three \(u\)'s, three \(w\)'s, two adjacent \(u\)'s, or two opposite \(u\)'s. The ordinary Gram factor is uniquely determined by type, as is its squared angle numerator; the code checks all 14 placements and discards only affine factors of strict sign in the open unit box. Pair the two possible core equations with the four ordinary factors. Compute their exact nonzero resultants in both variables, discard endpoint factors, and cover all possible ordered pairs by rational root rectangles. Exact interval evaluations of both equations give three joint boxes, in squared labels \((u,w)\) approximately
\[
(0.198062264195,0.643104132108),\quad
(0.327313691976,0.568596130417),\quad
(0.302775637732,0.697224362268).
\]
The first is equal-gap with three repeated \(w\)'s in its ordinary \(S\)-pair; the second and third are nonedge-gap with, respectively, three \(w\)'s and opposite repeats. The exact rational grid brackets are in the receipt.

## 2. Complete reconstruction over each core

Normalize the first path edge to \((0,0),(1,0)\). Recover the next two unit directions from the gap squares using \(\cos\alpha=1-x/2,\cos\beta=1-y/2\) and the positive sine roots. The signed unit steps construct the four core points. Check the nonedge square against its assigned label. The special dimers are then known.

For each layout walk the connected graph of special and \(S\)-pairs from these two known dimers. For a pair from a known dimer direction \(r\) to a new one \(s\), enumerate all 14 assignments \((a,b,c,d)\) of the cross squares on \(S\) and both possible relative rotations. Their cosine is \((b+c-a-d)/2\). The midpoint displacement \(p\) is recovered uniquely from
\[
p\cdot r=(a+c-b-d)/4,\qquad p\cdot s=(c+d-a-b)/4,
\]
since two distinct diameters cannot be parallel. The checker intersects every computed cross-radius interval with its assignment, including checks to the other already positioned dimers. The two \(T\)-arrays when there are two \(T\)-pairs, or the three when there are three, must have the same four labels, so test all permutations against the first. The checker need not force the four intervals to be distinct; preserving this superset is safe. Discard cross intervals entirely outside \((0,1)\). Arithmetic uses rational intervals with outward rounding at scale \(10^{24}\), and square roots are enclosed by integer square roots. The two nonedge-gap cores leave no interval candidates.

## 3. The eight boundary collisions are exact

The equal-gap core leaves eight upper-bound survivors because an interval containing zero does not alone certify coincidence. Its core equation and the ordinary three-\(w\) equation give
\[
u^3-5u^2+6u-1=0,\qquad w=(1-u)^2.
\]
The polynomial for \(u\) has one root in \((0,1)\); setting \(C=1-u/2\) gives the root of \(8C^3-4C^2-4C+1=0\) in \((1/2,1)\), with exact field \(\mathbb Q(C)\). The checker replays the eight surviving direction/assignment routes in this field, scaling the second geometric coordinate by \(\sin\alpha\). The metric then weights that coordinate by \(1-C^2\). The two rotated unit directions of the original path have scaled coordinates \((C,1)\) and \((2C^2-1,2C)\). Each surviving ordinary \(S\)-assignment uses three \(w\)'s, and its exact rotation cosine \(c_\psi=(b+c-a-d)/2\) satisfies
\[
c_\psi^2+(1-C^2)(4C^2-1)^2=1.
\]
Thus \(4C^2-1>0\) is exactly the positive rotation sine divided by \(\sin\alpha\), with the chosen sign retained from the route. All further midpoint equations are linear over \(\mathbb Q(C)\). Every route has an exactly coincident pair of endpoints. Because the original endpoints must be distinct, none is admissible. This last check is exact field arithmetic, not a small-distance tolerance.

## Replay

Run `python3 verify.py | diff -u replay.txt -` with SymPy 1.14. The scope is the two-label special support and sole four-label alternative, not an ambient forest or marking census.
