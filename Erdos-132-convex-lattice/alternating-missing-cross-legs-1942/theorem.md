# Alternating missing cross legs: paying for multiple third contacts

Let n distinct planar sites have largest and second-largest
distinct distances D>1 and 1, and entire diameter graph f≥4
disjoint edges and any number of isolated vertices. Index
the a=2f active diameter endpoints T_i cyclically with
mates U_i=T_(i+f). For i modulo f, jump i has unordered
cross legs U_i T_(i+1) and T_i U_(i+1). Call a jump full
if both legs are unit, deficient if exactly one is unit.

**Theorem.** Suppose the jumps alternate full and deficient
around the f-cycle (thus f even). If 1 occurs on more than
n unordered pairs, the third-largest distinct distance d
exists and occurs on at most n−1 pairs. No orientation
condition on the missing legs is needed.

Consequently the [separated-gaps theorem](../separated-missing-cross-legs-1939/theorem.md)
holds without its extra interior-contact hypothesis:
when the e≥1 deficient jumps are pairwise nonadjacent and
all other jumps full, either e<f/2, or they alternate.

## Where an extra contact can occur

Write A for the active set, K_r for the intersection of
the radius-r closed disks centered at A, K=K_1, p=D²−1,
δ=1−d². By the [circumradius barrier](../diameter-matching-circumradius-barrier-1926/theorem.md),
D≤sec(π/8)<1.084, 0<p<.172 and d≥D/√2>1/√2. We need
only treat

    δ>3p,                                                    (1)

since otherwise the interior-contact hypothesis is automatic.

As in the separated-gaps theorem, K has one positive closed
arc C_B per B in A, meeting its cyclic neighbors at junctions.
It has diameter below one. Let j,s,t count the sites at
junctions, in open arcs (singles), and interior to K,
respectively. A populated arc contains a site, including
possibly a junction. By unit richness

    n=a+j+s+t,        j≥t+e+1.                              (2)

Each of the t interior sites lies in K_d and has no d-neighbor
in K. The purpose here is to pay for contacts in excess of
two into A from such sites. No assumption that all circles
have positive arcs in K_d is made.

For an interior site Y with k≥3 d-contacts into A put Y at
the origin. Their vectors of length d lie in an arc of
angular span at most π/2 since any two have distance ≤D≤√2d:
take one as reference, then the extremes in the interval
[−π/2,π/2] are themselves at separation ≤π/2. Call the
k−2 nonextreme contacts lost centers at Y. Let L,R be the
two extreme contacts and B any lost center. The direction
of B lies strictly between those of L,R. These choices use
the actual tight contacts, not a putative list of surviving
neighbors after shrinking. In particular they apply if many
contacts coincide in the same shrink event.

If W is distinct from Y and

    |WB|≥max(|WL|,|WR|),

then W·B≤min(W·L,W·R). Consequently W points in the
closed sector between −(L+B) and −(B+R): on the circle of
directions the closest of L,B,R to −W must include B.
Its dot products with L and R are both strictly negative,
since the span is at most π/2 and the bisectors are strictly
internal. Thus |WL|,|WR|>d. There are three consequences:

1. A lost center B cannot be tight at another Y' in K_d:
   apply the comparison to W=Y'. So each loss is used once.
2. C_B is unpopulated. Indeed any site W on it would have
   |WB|=1 and therefore |WL|=|WR|=1 as well, impossible
   since K has no triple junction.
3. Any active unit neighbor W of B must be the diameter
   mate of L or R. Otherwise |WL|,|WR|≤1 and W would have
   at least three active unit neighbors. This is impossible
   by active order: only the two neighbors of W's mate
   can be at unit distance from W.

These conclusions also cover any intervening centers which
are not tight. In particular an active unit neighbor forces
its mate to be an **extreme**, not merely a contact chosen
next to B from a reduced arc list.

## A projection bound

Suppose |WL|=D, |WB|=1, |WR|≤d. Write

    B=(d,0),   L=d(cos α,−sin α),   R=d(cos β,sin β),
    W=(u,v),

with α,β>0, α+β≤π/2, reflecting if necessary. Subtract
|WB|² from the other two squared distances:

    p  = 2d[u(1−cos α)+v sin α],
    −δ ≥ 2d[u(1−cos β)−v sin β].

Since u≥d−1, elimination gives

    p sin β/sin α
       ≥ δ−2d(1−d) sin β (tan(α/2)+tan(β/2))
       ≥ δ (cos β − sin β tan(α/2)).                        (3)

Here 2d(1−d)≤δ. For α+β≤π/3 the last bracket is at least
cos(α+β)≥1/2. For β≤π/3 and α+β≤π/2 it is

    cos(β+α/2)/cos(α/2) ≥ cos(5π/12) > 1/4.                 (4)

## Only the good center can be lost

At a vertex of the f-cycle label the incident deficient
jump by T,Q and their mates U,V, with |TV|=1 and |UQ|<1.
Write P,T,Q consecutive and P',U,V for their mates. The
other incident jump is full: |TP'|=|UP|=1. The bad center
is T (its mate U misses a unit leg), the good center U.
All vertices have this description after relabeling.

If B=T is lost, its two unit neighbors P',V force L,R to
be P,Q in some order. Then α+β≤π/3 since |PQ|≤d,
and |P'Q|,|VP|≤d by active order (index difference f−2).
Apply (3) in both directions. One of sin β/sin α and its
reciprocal is at most one, so δ≤2p, contrary to (1).

If B=U is lost, P is its active unit neighbor, so name
the extremes L=P', R as yet unspecified. We show that
|PR|≤d and |UR|≤d.

* The three contact vertices P',U,R lie in active order
  P',U,…,R around the polygon, on the minor arc of their
  d-circle with U in between. The short cap between P'R
  and this arc contains every intervening active vertex
  on that polygon chain: all are in the disk and on U's
  side of the chord by strict convexity. Thus R cannot be
  the other active neighbor of P', for then the cap would
  contain all of A and have diameter |P'R|≤d, impossible.
  Here the cap diameter follows from chord monotonicity
  and convex hull. As P's only possible active unit neighbors
  are the neighbors of P', this excludes |PR|=1. Its only
  diameter mate is P', so |PR|≤d (including R=P for now).
* The only possibilities for |UR|>d are R=T or P, since
  |UQ|<1. Neither is possible. Indeed write x=|TP|, y=|UP'|.
  The full trapezoid of T,P,U,P' has xy=p, with bases x,y
  and height H=√(1−(x−y)²/4)>√3/2, by the two equal legs
  and two equal diagonals. Either triangle formed by P',U
  with T or P has sides y,1,D and area yH/2. Its circumradius
  D/(2H)<D/√3<d excludes either tight triple.

Consequently β≤π/3. Since y=2d sin(α/2), (3)–(4) give

    δ y < 4dp sin β/cos(α/2) ≤ 4dp,                         (5)

using α+β≤π/2. In particular there is at most one lost
center at each opposite pair of arcs, even across all Y.

## One lost center saves one ordinary charge

Use the [one-gap ordinary table](../one-missing-cross-leg-1932/theorem.md),
with its enlarged adjacency. At the vertex T,U the budget
is 2+S for S singles on its arcs. Its charges are active
next chords P'Q,VP; active flanks P,Q from C_T and P',V
from C_U; adjacent junction pairs and the enlarged adjacency
between a T-single and J(P',U). Each of the latter types
requires both arcs populated. We prove that if U is lost,
the table uses at most 1+S.

C_U is unpopulated, and |P'Q|<|UQ|≤d by strict active
order at Q. If C_T has a single, the ordinary row with at
most one arc populated gives ≤2 already. When there is
no single, write X₁=J(P,T), X₀=J(T,Q). We claim that no
charge X₁Q is possible.

Suppose X₁ is selected with |X₁Q|=d. Put w=|UX₁|≤d.
In the full trapezoid, using the junction on the inner
side of TP (the other intersection is outside U's disk),

    w² = y²/4 + (H−√(1−x²/4))² ≤ y²/3.

Indeed the difference of the radicals has absolute value
|2xy−y²|/[4(H+√(1−x²/4))] ≤ y/(2√3) since 0<x,y<1.

At U both UX₁ and UQ lie on the same side of UT, opposite
UP, by the cut-interval sign of the one-gap proof.
Moreover UX₁ lies beyond UQ on that side. In detail,
∠PUX₁=acos(w/2)>π/3, while ∠PUQ≤π/2 by |UP|=1 and
|PQ|≤d. If ∠PUX₁≤∠PUQ, the difference is less than π/6,
making |X₁Q| strictly shorter than max(w,|UQ|)≤d.
Now |UQ|≤d and w≤d imply ∠X₁UQ≥acos(w/(2d)), since
(w²+z²−d²)/(2wz) is increasing for 0<z≤d. Therefore

    ∠PUT < ∠PUQ ≤ asin(w/(2d))−asin(w/2)
        ≤ √(12/11) w δ / [2d(1+d)]
        < .72p.

For the derivative bound, w/(2d)≤1/(2√3) as y≤d.
For the last estimate use (5), w≤y/√3 and
2√(12/11)/(√3(1+1/√2))<.72. But |UP|=1 and x≥p
give

    sin(∠PUT/2) = √(x²−(D−1)²)/(2√D)
                ≥ p√(1−1/(D+1)²)/(2√D),

so ∠PUT>.80p since 1<D<1.084. This is a contradiction.

Thus with no single the only possible ordinary charges are
VP and X₀P. They cannot both occur, by active control in
the one-gap proof: if |VP|=d the only possible C_T site
is X₁. This proves the spare.

## No double payment

We now account for the e deficient jumps. By (1) there
are no full opposite junction receipts: each would force
δ<p/√3 by the full trapezoid estimate in the separated-gaps
proof. This excludes a possible simultaneous request at
either endpoint of a deficient jump.

For each lost center reserve one ordinary spare as above.
This pays every interior contact beyond 2t. In addition
each deficient jump may use one extra unit regardless of
ordinary budgets. It has at most two extra charges: UQ
itself, and a special pair X,Z at d, with X a T-single or
X₀ and Z a V-single or Z₀=J(U,V). These facts and exhaustion
of all d-pair types are exactly the separated-gaps argument,
which uses the interior contact hypothesis only for the 2t
term. If both charges occur, a further unused spare is needed.

* With zero lost centers on these two vertices use the
  one-gap spare recovery directly.
* With one loss, say U, Z must be a V-single since C_U
  is empty. If X=X₀ the one-gap endpoint/single proof gives
  a spare at V,Q, which has no loss. If X is a T-single
  use the argument in the next paragraph.
* With two losses both X,Z must be singles, as C_U,C_Q
  are empty. These and the preceding two-single case have
  |UQ|=|XZ|=d. By the one-gap four-point comparison at least
  one of |XQ|,|ZU| is not d: otherwise the equal-radius
  intersections give X+U=Q+Z, contrary to the first-coordinate
  order on TV. Take the vertex of this nontying single.
  If it has no loss, the ordinary equality condition gives
  a spare because the single fails to tie both flanks.
  If it has a loss and S≥2, its ordinary count ≤2 leaves
  two spares. If it has a loss and S=1, the sole single
  permits no active next chord, no adjacent charge is possible,
  and with the opposite arc empty the occupied arc contributes
  at most one active charge. To see the last assertion, the
  failed flank cannot instead be at d from the other endpoint:
  distance to that flank is strictly monotone along the arc,
  the unit endpoint excluded, and the single is between the
  endpoints. If the single is below d, the opposite endpoint
  is strictly closer still. Again there are two spares.

These requests do not overlap across jumps: alternation
puts each cycle vertex on precisely one deficient jump.
Hence the total is at most

    μ(d) ≤ a+s+e+2t ≤ n−1

by (2), proving the theorem without the extra contact
condition. This does not cover adjacent deficiencies or a
jump missing both legs.
