# Adjacent empty jumps: a one-unit transition loss

Let a finite set of n distinct planar points have largest two
distinct distances D>1 and one. Suppose the entire diameter
graph consists of f≥4 disjoint edges and isolated sites, with
no unit pair of isolated sites. Call the a=2f endpoints active,
write d for the third-largest distance, and assume

    δ=1−d² ≥ p=D²−1.

A vertex of the f-cycle is a diameter pair. A jump between
successive vertices T,U and Q,V in the cyclic matching order
joins successive active sites T,Q with mates U,V. Its legs are
TV and UQ (pair names denote lengths). A jump is full, single
or empty according as two, one or neither of its legs are unit.
Let h,e count the single and empty jumps, and let

    c = #{i mod f : jumps i−1 and i are both empty}.

Each such shared vertex counts once: a proper run of r empty
jumps contributes r−1, while the all-empty cycle would give f.

**Theorem.** For unordered-pair multiplicity μ,

    μ(1)>n   ⇒   μ(d) ≤ n−[μ(1)−n]+c ≤ n−1+c.

Consequently whenever c≤1, the set has two distinct lengths
of multiplicity at most n. Indeed D has multiplicity f; either
one or d provides the other rare length. This includes one
two-jump empty run, any number of isolated empty jumps and
arbitrary remaining single and full jumps. For c>1 the
same conclusion follows when μ(1)−n≥c, not in general from
this estimate alone.

## 1. Import and allocation

We use the notation and local estimates in the
[isolated-empty theorem](../high-deficit-isolated-empty-jumps-1991/theorem.md), specifying
the changes when two empty jumps meet. In particular the
circumradius barrier there gives d and D≤√2 d. Write K for
the intersection of closed unit disks centered at the active
sites A. Its positive closed support arcs C_T in active order
meet at junctions J(T,Q). Count selected junctions j, selected
sites on open arcs (singles) s, and sites I inside K, t. Every
pair outside A has length ≤d, and every Y in I is within d
of every site. In particular

    n=a+j+s+t,    μ(1)=a−2e−h+2j+s.

At T,U write P,T,Q and P′,U,V in active order, with P,P′ mates.
Use

    X₁=J(P,T), X₀=J(T,Q), Z₁=J(P′,U), Z₀=J(U,V).

Measure tilt at T from TU and at U from UT, positive to the
Q side in both cases. The endpoint tilts of X₁,Z₀ are positive,
those of X₀,Z₁ negative. Use the active cyclic lift before
identifying mates, so these labels and all their reflections
are local also at the seam.

Use precisely the basic and special lists of §1 of the cited
theorem. In particular a T-single with Z₀ is special across
the right jump if UQ<1, not a second basic expense, and
likewise at each other missing leg. The lists are unchanged:
active order, junction locality and the two-baseline product
comparison require no nonadjacency assumption. A T-single
can see only the two opposite junctions and singles at P′,U,V
among the boundary sites at d. If both jumps are empty, both
opposite-junction possibilities are special. Thus basic
adjacencies at such a vertex are only X₁Z₀, X₀Z₁ and
opposite singles. No full-jump opposite receipt is possible
at δ≥p. The usual next active chords have a unique middle
vertex also for f=4.

Charge 2t plus marks for contacts involving I as there.
Explicitly, at a Y in I with over two d-neighbors mark
the intermediate neighbors on the arc between the extreme
ones L,R, of span ≤π/2. For such an intermediate B,

    W≠Y and WB≥max(WL,WR)  ⇒  WL,WR>d.

In particular a marked site can be marked only once.
Subtract each internal I–I pair at d once from the degree
sum. Only a reciprocal mark costs extra there. It belongs
to an empty jump with neither leg at d and with no special;
at most one such pair per jump, by the crossing and nesting
argument cited in §1 (one d-lens and its opposite active gaps,
with no condition on neighboring jumps).

A boundary mark on C_T requires U as an extreme: otherwise
the comparison at T would force TL=TR=1, giving three
intersections of the unit circle at T with the d-circle at Y.
Assign a marked junction to just one of its supports, either
one. Assign an active mark U to C_T. A boundary contact at
d from I is possible on each side of the radial step only at
the farthest selected position on that side: the radial step
is strictly inside the d-disk at Y by convexity on TU, and
the feasible arc on the T-circle is short and connected.
This gives one candidate **per side**, not necessarily one
per arc. A side with a nonempty jump gives none, by the
strict one-leg junction comparison.

Budget h+2e for the jump expenses, as in §2 there, passing
the excess to outward singles:

* On a single jump only a forward special together with
  a missing leg at d needs one assignment.
* For an empty jump let b count legs at d. Unless reciprocal,
  the expense is b plus its number of specials, at most two
  specials and then with a common junction. For b=2 pass
  each special; for b=1 with two specials pass only the
  reading whose **other** leg equals d. No other assignment
  is required. A reciprocal fits within two by itself.

In particular, whenever the C_T to C_V reading is passed
to a T-single X, UQ=d. This choice is legitimate: in the
two-special case one junction faces two singles and both
are outward by the radial test, one at either end of the
jump. For two single participants the crossing argument
using UQ=d still gives an outward end. The product comparison
says that X is nearest to this jump among the selected
sites of C_T; being outward means X has positive tilt and
therefore **all** these sites have positive tilt. As in
the cited proof T must be twice bad, that is UP,UQ<1.
A center cannot receive assignments from both directions.

Every vertex not meeting two empty jumps is thus charged
at most 2+S, with S the number of its singles, including
basic expenses, marks and outward assignments. Indeed
§§3–4 there use the two incident jumps, not the statuses
of jumps beyond them: ordinary vertices have no boundary
contact with I, and at a vertex with one empty jump there
is still at most one candidate per arc and at most one
twice-bad center. The mixed angular exclusions use only
their indicated incident legs and the actual inactive
pair bound. The active-mark test at an ordinary vertex
when δ>3p uses the three-active-contact lemma for arbitrary
matchings. The only global angular restriction in that
test, absence of consecutive full jumps at δ>3p, is
independent of where the empty jumps occur.

## 2. A vertex between two empty jumps

Here

    UP, TP′, UQ, TV ≤ d.

Neither next chord P′Q,VP can be at d by strict active order.
The radial step of C_T is strictly within d of both P,Q by
strict convexity, since TP,TQ≤d as well. A positive T-single
can charge at most P, a negative one at most Q, by strict
angular monotonicity. The junction X₁ cannot charge Q,
nor X₀ charge P. The reflected assertions hold on C_U.

If C_U is empty, no active T-mark is possible: the comparison
at U would require two unit neighbors of U, and the only
ones could have been on C_U. There are at most two boundary
marks on C_T. If U is marked then both its extremes are on
C_T, one on either side by the candidate rule. There cannot
also be a boundary mark there: for either candidate X,
the equations YU=YX=d determine at most one Y in I, as
two solutions are separated by √(4d²−UX²)>1 (UX≤d).
U and X cannot both be marked at that Y because the boundary
mark requires U extreme. An assignment at T restricts all
sites to one strict sign, leaving at most one mark and
excluding the active mark. Thus the cost is at most S+2.
This treats either or both arcs empty by symmetry.

Now let both arcs be populated. Neither active site can be
marked: e.g. an active U-mark forces both extremes to be
boundary sites on C_T and then a site of C_U contradicts
the mark comparison, since all inactive pairs are ≤d.

All selected tilts on the two arcs must have a common strict
sign. Indeed if X on C_T has nonnegative tilt and W on C_U
has nonpositive tilt then UX and UW lie on opposite closed
sides of UT, acute to it. For the radial unit step B from U
toward T, this gives

    XW ≥ XB ≥ 2−D > √(1−p) ≥ d,

since (2−D)²−(1−p)=2(D−1)². Use also the reflection.
Orient the common sign positive. All marks are now at
the positive maxima, at most one per arc. Each arc has
at most one assignment, to its minimum tilt. Write k for
the marks and l for the assignments here, k,l≤2.

If X₁Z₀=d, there are no singles. Indeed any T-single
would be strictly nearer the right jump on C_T than X₁,
hence farther from Z₀ by the product on TV. Similarly
a U-single would be farther from X₁ by the product on UP.
The other junction pair is absent by sign. So with either
arc lacking singles the total cost is at most S+3:
at most two marks and one assignment or one junction
adjacency, besides at most S single flanks.

## 3. Two positive lists of singles

Write m,n′ for their nonzero sizes and S=m+n′.
Let F be the number of active flank charges at these singles;
by monotonicity at most one per arc, to P and V respectively.
Let r count d-pairs of opposite singles. On either arc a
d-participant must be at an extreme of the **whole selected
list** of that arc, not just the singles: to a fixed opposing
site the maximum distance is at an extreme, strictly above
all intermediate values, by the acute angular coordinates.
Consequently r≤3: even the two-by-two matrix cannot be full,
since two of its pairs would be noncrossing disjoint diameters
of four points on the strictly convex K.

We need three savings.

1. An assigned T-single X cannot have XP=d. Indeed such
   assignment is to the right by the positive sign, so
   UQ=d. Write b=UP, w=UX, both ≤d. If XP=d then

       cos ∠PUX=(b²+w²−d²)/(2bw) ≤ b/(2d) ≤ cos ∠PUQ

   using monotonicity in w and PQ≤d. So UX is at least
   as far in positive tilt as UQ, which is strictly beyond
   Z₀. Thus for every U-single W,

       XW > XZ₀ ≥ d,

   where the second comparison uses the passed special
   XZ=d with Z on C_V and the product maximum at Z₀,
   even if Z₀ was not selected. This is impossible.
   Reflect for assignments on C_U.
2. If X ties two U-singles at d, it also misses its flank.
   The direction UX bisects the distinct positive tilts
   of their U-rays. Yet XP=d would give for either such W

       cos ∠PUX < (b²+1−d²)/(2b) ≤ cos ∠PUW

   by w<1, b≤d and WP≤d. This contradicts bisection.
   Use the reflected rule as well.
3. Suppose C_T carries a mark, its positive junction X₁
   is not selected, and C_U receives an assignment.
   The mark is then a single X with YU=YX=d. Neither
   junction of the left jump is selected (Z₁ has negative
   tilt), so its assignment to C_U requires **both** legs
   at d. In particular UP=d. Then XP=d would make P,Y
   the two common points of the d-circles centered at U,X,
   with separation √(4d²−UX²)>1, impossible. Thus F has
   no contribution on C_T, since X is its largest tilt.
   Reflect for the other arc.

By 1 the unused single positions after flanks and assignments
number H=S−F−l≥0. We claim r+k≤3+H, enough for S+3.
This is immediate for r≤1.

* If r=3 both lists have at least two singles and neither
  positive junction is selected. For k=0 there is nothing
  to prove. For k=1 and l≤1, H≥4−2−1=1. For k=1 and l=2,
  saving 3 gives F≤1, again H≥1. For k=2 saving 3 gives
  F≤2−l, hence H≥2.
* If r=2 only k=2 needs checking. By symmetry m≥2,
  with X₁ absent because both T-single extreme positions
  participate (if only the other list has two participating
  sites, rename that list as the T-list). If C_T receives
  no assignment it has a spare. If both arcs receive assignments
  then saving 3 leaves the T-list with no flank and a spare.
  Otherwise C_T alone receives an assignment. The U-list
  has a spare unless n′=1 and that single charges a flank;
  but its two ties then forbid that flank by 2.

This proves the claim, and hence the vertex bound including
adjoining assignments. Summing S+3 at the c shared vertices
and S+2 elsewhere, with 2t and the jump budgets once, gives

    μ(d) ≤ a+s+2t+2e+h+c = n−[μ(1)−n]+c,

as required. No estimate on the diameter of the continuous K
was used.
