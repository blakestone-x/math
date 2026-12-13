# Pruning a double star at the two highest subdiameter ranks

Let a finite planar point set have at least three distinct distances,
normalized with largest three D>1>d, and have at least two nontrivial
components in its diameter graph. Write m for the minimum and put

    p=D²−1,   δ=1−d²,   w=√(D²−1/4)−√3/2.

Consider a whole double-star component with adjacent pivots U,Q
and pendant lists of sizes r,s≥1 respectively. Pendant means a
diameter mate having no further diameter mate. Thus the component
has diameter edges UQ, UP_i (1≤i≤r) and QV_j (1≤j≤s), and no
others. List the pendants starting with the one farthest from the
other pivot and ending at the nearest. Retain U,Q,P₁,V₁, deleting
the other u=r+s−2 vertices, so the component becomes a path
on four vertices. A list with at least two pendants is called
pruned. All references to ranks and distances are to the original
set, including when several components are pruned at once.

**Lemma.** The only possible lost unit at this component is
P_r V_s when u>0. Let Δ count all lost pairs at one or d
incident to a deleted vertex of this component, once per pair.
Let a be the number of pruned lists (0, 1 or 2). Then

    Δ ≤ 2a + c_a,       (c₀,c₁,c₂)=(0,2,3).               (1)

The candidate exceptions to Δ≤2u are exactly the following
unordered sizes, in the sense that no others can violate it:

| sizes | possible upper bound | excess above 2u |
|---|---:|---:|
| 2,1 | 3 | 1 |
| 2,2 | 7 | 3 |
| 3,2 | 7 | 1 |

This is **not** an assertion that those upper bounds are attained.
The bound in the first line improves (1) because there is only
one removed pendant pair across the two lists.

If in addition

    m≤w,           δ/m+m>√3,                                (2)

let g_U,g_Q count minimum pairs of pendant siblings at U,Q
respectively, and G=(g_U−1)₊+(g_Q−1)₊, where t₊=max(t,0).
Then

    (2u−Δ)₊ ≥ 2G.                                           (3)

In particular G=0 in every actual excess case. This lemma
assumes neither a bound on the multiplicities nor preservation
of the third distinct distance under pruning.

## 1. Order and exterior losses

Every mate ray from U lies in an interval of width at most π/3
by the diameter bound. The short arc of mates has Q as an end:
indeed QV₁ crosses each UP_i strictly, so each P_i is strictly
on the same side of the line UQ as V₁. Likewise all V_j are on
that same side. Here disjoint diameters cross by the strict
diagonal-sum inequality and strict exposure at diameter
endpoints.

Consequently use coordinates

    Q=(0,0),     U=(D,0),
    P_i=D(1−cos α_i,sin α_i),    V_j=D(cos β_j,sin β_j),

with both positive angle lists strictly decreasing and bounded
by π/3. In fact their maxima are <π/3 since QP₁,UV₁≤1.
By [2156 §1](../short-sibling-pruning-credit-2156/theorem.md)
two mates of a common pivot in this component are at distance
strictly less than one, using the diameter in a different
component. Thus no same-row pendant pair is unit. Nor can
a same-row pair involving a deleted pendant be at d: each
such distance is strictly less than the chord of the two
extreme mates, which is subunit and at most d. Here the
extreme mates at U are P₁,Q, and at Q they are V₁,U.

For a site X outside this component, all its distances to
these vertices are ≤1. The strict convexity calculation of
2156 §1 on the arc P₁,…,P_r,Q applies at once, since **both
endpoint distances to X** are at most one. Thus XP_i<1 for
2≤i≤r. If XP_i=d, convexity between adjacent mates implies
a farther neighbor, hence a unit to an extreme mate. The
possibilities are exactly of the forms

    XP₁=1, XP₂=d       or       XQ=1, XP_r=d,                (4)

each with at most one X by the two-circle sign test of 2156
§1 (UX≤D and the tested chord <1). They concern a single
deleted point when r=2 and then may count the same pair.
The reflected argument at Q gives the other two exterior
possibilities. In particular none is a unit at a deleted
site and there are at most two exterior d losses per pruned
list. This argument does not apply to the V_j as exterior
targets of P_i, since QV_j=D; those pairs are counted next.

## 2. The interior rectangle

Put x_i=QP_i, y_j=UV_j. Then

    (P_i V_j)² = D²−2 x_i y_j cos((α_i+β_j)/2).

The distance strictly increases with either index, since the
subtracted product increases strictly with either angle by the
positive cosines of α_i+β_j/2 and β_j+α_i/2. None of these
pairs is a diameter. Thus only the maximum P_r V_s can be a
unit. When it is below one, it is the only entry which could
be at d. When it equals one, the only possible d entries are

    P_{r−1} V_s   (r≥2),             P_r V_{s−1}   (s≥2).

Every other entry is strictly below a subunit entry. With one
pruned list this gives at most two lost pairs; when the single
pruned list has size two the next entry is retained and there
is just one possible loss. With two pruned lists we have at
most three losses. This proves (1) and gives the displayed
exception list by comparison with 2(r+s−2). If both lists
are pruned and Δ=7, all four exterior tests are attained as
distinct losses and the three displayed top entries are at
one,d,d respectively.

All these counts are valid for simultaneous pruning in any
number of such components. In particular an exterior witness
in (4) cannot itself be deleted in another component, since
it has an exterior unit there. No lost pair is used to claim
two different deductions.

## 3. Short siblings

Assume (2). For r≥2 put

    e=[P₁P₂=m],       f=[P_{r−1}P_r=m],

and likewise e′,f′ for s≥2, setting the indicators of
unpruned lists to zero. Chord monotonicity makes minimum
sibling pairs consecutive. The shared-unit test of 2156 §2
holds for any two pendant siblings, including when m=w.
It has two different consequences here:

* If e=1 then XP₁=1 would force XP₂=1. For an exterior X
  this is impossible. Thus the first exterior test in (4)
  is lost. Likewise e′ loses its own test.
* If f=1, a unit P_r V_s would force P_{r−1} V_s=1,
  impossible by strict increase. The same conclusion follows
  from f′=1. In the rectangle this reduces the bound to one
  instead of two or three, **once** even if both tests apply.

Even at r=2, where e=f, these are different tests, on an
exterior pair and on the interior rectangle. They do not
count two forbidden rectangle units.

For t≥3 pendants with indicators E,F the number g of minimum
sibling pairs satisfies g≤t−3+E+F. Thus

    (g−1)₊ ≤ t−3+EF.                                        (5)

For t≤2 there is no contribution to G. We verify (3) explicitly.

* If a=0 or both sizes are at most two there is nothing to
  show. With a=1 and r≥3, s=1, the bounds above give
  2u−Δ≥2(r−3)+e+f≥2G by (5). The other case reflects.
* With r,s≥3 they give
  2u−Δ≥1+2(r−3)+2(s−3)+e+e′+2 max(f,f′).
  The last three terms are at least 2ef+2e′f′, proving (3).
* With r≥3,s=2 the lower bound is
  2(r−3)−1+e+e′+2 max(f,f′). If e=f=1 this is at least
  2(r−3)+2. If just one is one, it is at least 2(r−3).
  If neither, g_U≤r−3, so G≤(r−4)₊; this also suffices
  after taking the positive part. Reflect for r=2,s≥3.

In applying this to the [sibling payment](../sibling-minimum-overload-payment-2150/theorem.md),
G is precisely the sum of the remainders (g−2)₊ and one
allowance for each pivot no longer free because g≥2. That
minimum-graph argument is on the original set. Inequality
(3) estimates only unspent **rank** allowance, using no
minimum edge as an extra paid slot. One must still pay any
positive Δ−2u separately. No top-rank sum bound or global
rarity claim is made here.
