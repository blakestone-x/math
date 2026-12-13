# Virtual transitions and the two remaining center patterns of a pure matching

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose the
strict hull has nine vertices, the entire diameter graph
on its endpoints consists of four disjoint edges, and five
vertices are centers (they have a contact at the second
length with a nonvertex). Up to rotation and reflection
of the **eight diameter endpoints**, the centers and
occupied junctions must be one of
```
       Centers       Occupied pairs
        01235         01 12 23
        01245         01 12 45.
```
These are necessary conditions. In particular there
cannot be five consecutive centers in this octagon.
The ninth hull vertex is not indexed in the display.
This does not treat extra diameter edges or exclude
either of the displayed patterns.

## Virtual transitions

Use [1783](../n19-h9-five-centers-pure-matching-three-doubles-1783/theorem.md)
throughout, including its rank budgets. The second length
is one, the diameter D>1 and the seven low lengths are
λ₁<⋯<λ₇. Diameter partners are opposite in the octagon.
All ten nonvertices are supported, there are exactly
three occupied transitions, and seven hull pairs have
unit length. Write K for the intersection of the unit
disks at the eight endpoints; all eight arcs are positive,
in endpoint order. The supported sites are in strict convex
position on its boundary.

Here are monotonicity rules across **vacant** transitions,
where an intervening arc endpoint need not itself be a site.
Use counterclockwise indices modulo eight.

* An endpoint b+4 sees distances strictly increasing along
  the three successive arcs b+1,b+2,b+3, including their
  endpoints. An actual nonvertex X supported by b sees
  distances strictly increasing from X along the rest of
  arc b and those same three arcs. These comparisons also
  hold with order and index direction reversed.
* To justify the first assertion, take P on the index
  list b+1,b+2,b+3 (P denotes the disk center). Apply
  the first ray proof of [1778](../n19-h9-at-least-five-contact-centers-1778/theorem.md)
  at P to the diameter with ends b+4,b, in that cyclic
  order after P. For any point Y of the closed P arc we
  still have distances at most one to both ends. Thus
  PY lies strictly after the ray to b+4, and its angle
  to that ray is less than π/2 by the unit-disk test.
  In detail, PY makes an acute angle with each endpoint
  ray by the cosine law, and makes a smaller angle with
  the ray to b than the angle between the two endpoint
  rays, by the strict comparison in 1778. This locates
  PY unambiguously in the common angular interval.
* For the assertion about X, distances first increase
  by chords along its own arc. Put B=b, V=P+4. When
  PX<1 we have PB≤1 and the cyclic order B,P,V, so
  apply the second ray proof of 1778. At B the point X
  is actual. At P all three rays towards X,B,Y lie
  within the open half-plane facing V: their endpoints
  have distance at most one to V while PV=D. Thus the
  angular comparison there has no wrap ambiguity, even
  for virtual Y. The same inequalities BY≤1, BX=1
  imply that PY is strictly after PX. When PX=1,
  X is the junction at b,b+1 and P=b+1; use chords
  starting at X on that arc instead. Strict comparisons
  concatenate because adjacent arcs share their endpoint.

When we compare ranks, only actual distances below one
receive ranks; intervening virtual points are not counted.

We also use the following convexity check for observer
lists. Suppose a consecutive chain of targets follows
an interval of these arcs, possibly through a vacancy,
and all selected observers belong to all disks tracing
the target interval. Then each successive target chord
is an edge in the polygon of the union, provided no
other selected point of K intervenes on the chain and
the observers in K are boundary sites. Indeed the
intersection of just the tracing disks is strictly
convex and the chain is still part of its boundary.
The cap between a target chord and its intervening
boundary arc belongs to K, since it is the convex hull
of that arc. Thus points outside K cannot lie in it, and
no other selected K-boundary site lies in that cap by
strict convexity. The same assertion holds for a single
tracing disk. To apply a pairwise rank budget one still
checks that each observer is extreme in the polygon
in question. A disk containing the selected sites exposes
any one of them on its circle by the tangent there.

## If the centers were consecutive

Assume the centers are 0,1,2,3,4. Number their supported
sites Y₁,…,Y₁₀ in boundary order, starting on 0.
Write Jᵢ for the transition i to i+1; of J₀,J₁,J₂,J₃
exactly one is vacant. By reflection assume it is J₂
or J₃. Let a count sites on arcs 0 and 1 together,
including J₁, and b count those on 3 and 4 together,
including J₂ if occupied. Then
```
                 a+b+n₂=10,
```
where n₂ counts singles on arc 2.

We have a≤5. Indeed 6,7 and the first site after those
a see all a sites strictly increasing **in reverse**.
That first later site has support 2 or 3 (arc 3 has
a site), so the rules apply; the three observers
cannot have six common increasing targets by 1783.
The reflected argument gives b≤5, whether or not J₂
is occupied. At the other end of the inequality,
5 and the last arc-1 contact before J₁ see the list
starting at J₁ increasing. Such a contact exists by J₀.
By the bisector budget, 11−a≤6. Thus a=5. Furthermore
there is no single on arc 1, since two contacts there
before J₁ together with 5 cannot have six common
increasing targets. Thus
```
              Y₄=J₀,   Y₅=J₁.
```

In the reverse direction, 7 sees all sites from the
end of arc 2 back through 0 increasing. If J₂ is
occupied the list starts there. The length
11−b is at most seven, so b≥4. If J₂ is vacant,
J₃ is occupied and sees the same reverse list as 7
from the last site on 2 (including J₁ if necessary)
through 0. Its length 10−b is at most six, so again
b≥4.

If b=5 then n₂=0. The five targets Y₆,…,Y₁₀ lie on
arcs 3 and 4. They have four increasing observers
Y₄,5,Y₅,6, which is impossible by 1783. Indeed all
observers belong to both tracing disks, so the cap
check applies; 5 and 6 are globally extreme, Y₄
is exposed by 0, and Y₅ by at least one of 1,2
when at most one of 5,6 is selected.

We must have b=4 and n₂=1. There is no single on
arc 3. If J₂ is occupied, such a single and 7 would
see the same seven targets. If J₂ is vacant, such
a single, J₃ and 7 would see the same six. Hence
```
         Y₆ is the single at 2,
         Y₇ is J₂ or J₃,       Y₈,Y₉,Y₁₀ are on 4.
```

## A strict difference test

Use the following three increasing rank rows:
```
           observer    targets
     U       Y₄        Y₅,…,Y₁₀
     V       5         Y₅,…,Y₁₀
     W       Y₅        Y₆,…,Y₁₀.
```
Here U,V,W name rows, not sites. The first two rows
agree in at most one position by 1783: the target arcs
2,3,4 are traced by disks containing both observers,
and 0 exposes Y₄. Likewise V (without its first entry)
and W agree in at most one position: now 2 exposes Y₅.
Also W_i<U_{i+1}, since the distances from each later
target decrease along arc 1 from Y₄ to Y₅ by the
reversed nonvertex rule, using a support 2,3 or 4.

It follows that W starts 1,2,3. Indeed W_i≤i+1 since
U_{i+1}≤i+2. Otherwise W₃=4 and W₄=5. Thus U₄≥5
and U₅≥6, so V must be the one starting 1,2,3,4,5.
Then W₃=V₄ and W₄=V₅, impossible.

The same reasoning applies to the reverse rows
```
     U′      Y₇        Y₆,…,Y₁
     V′      7         Y₆,…,Y₁
     W′      Y₆        Y₅,…,Y₁.
```
Indeed the target disks 2,1,0 contain 7; Y₇ is exposed
by 2 or 4 even with 7 present, and Y₆ by 2. Distances
to each Y₅,…,Y₁ strictly decrease along the reverse
chain from Y₇ to Y₆, using the forward rule from its
support 1 or 0 across any intervening vacancy.
Consequently W′ starts 1,2,3 as well. In particular
U₂=W′₂=2.

Now U must be the row starting 1,2,3,4,5: its omission
is at least three, and the two omissions differ by at
least five. So V₂,V₃,V₄ are 3,4,5. In fact Y₄,5,Y₅
occur in this order in the counterclockwise polygon
with Y₆,…,Y₁₀. The point on ray 1 to 5 at unit
distance from 1 is interior to arc 1. Indeed the open
segment from 1 to 5 is strictly inside every endpoint
disk other than those at 1 and 5 by strict convexity,
and the point is strictly inside the disk at 5 too
since D−1<1. The latter follows already
from any third nonpartner being within one of both
ends, with strict triangle inequality. Thus this point
is on the open minor arc from Y₄ to Y₅, and 5 lies
strictly beyond their chord on the arc side. This
gives the claimed insertion order; all sites here
are extreme by the disk checks above.

By the strict diagonal sum, the difference in distances
from Y₄ minus those from 5 strictly decreases along
the common targets. Comparing columns 2 and 4 gives
```
                  λ₃−λ₂ < λ₅−λ₄.
```
But the difference from 5 minus that from Y₅ likewise
decreases. Use Y₇ and Y₈ (columns 3 and 4 of V):
```
                  λ₄−λ₂ > λ₅−λ₃,
```
contrary to the first inequality. This excludes
consecutive centers.

Finally three occupied octagon edges on five
nonconsecutive centers give two runs. Their sizes
are 4+1 or 3+2, with all internal edges occupied.
The three other endpoints split 1+2 between the
two gaps. Rotation and reflection yield exactly
the displayed patterns.
