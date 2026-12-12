# The thirty-degree case: paying by the ends of each arc

**Theorem.** Use the geometric assumptions of the [two-layer support budget](../arbitrary-support-budget-1253/theorem.md) with normalized diameter one, second length \(d\), inner diameter \(R\) the third-largest length and minimum \(\mu\). Replace the metric test there by
\[
 \Delta=d^2-R^2>\mu,\qquad 1-R>\mu,\qquad
 (1+\mu^2-d^2)/(2\mu)=\sqrt3/2 .
\]
Call an occupied junction **long** if the separation \(\ell\) of its two centers satisfies \(2\mu\ell\ge\Delta\). If \(g\) is the number of long junctions, then
\[
                  M_\mu\le N+5t-3a+g,\qquad g\le6 .
\]
Thus full support and no long junctions suffice for two rare distances, including whenever all occupied junctions have center separation at most \(1/2\). We do not claim rarity with an arbitrary positive surcharge.

Here \(H\) consists of all \(h\ge3\) strict hull vertices, all diameter-active, and \(I\) the remaining sites. Contacts are hull-inner pairs at length \(d\). Each hull center has a nonempty list of contacts on its own short circular arc of the radius-\(d\) disk intersection. Consecutive arcs meet at distinct junctions, two centers can share at most one contact site and no site belongs to three lists. Write \(q\) for the empty junction count, \(t\) for unsupported inner sites and \(a\) for those unsupported sites on inner diameter pairs. There are \(N\) sites altogether.

## Counts

The nested-support argument in batch 1253 uses only \(\Delta>\mu\): minimum pairs in the same class have comparable contact sets, since two exclusive opposite-class contacts would give \(2\Delta\le 2\mu\) by subtraction of squared lengths. Thus a hull minimum marks an occupied junction with at least one singleton list; let \(m\) count these marks. No long junction is marked: \(\mu\le R<1-\mu\) gives \(2\mu^2<\mu\).

There are \(N-h-t-q\) slots, meaning consecutive pairs within a contact list. All supported inner minimum pairs must occur in slots by nesting and strict chord monotonicity. Write \(f\) for the number of slots longer than \(\mu\). An occupied junction \(S\) of centers \(V,W\) which is not long forces every slot touching it to be lost, that is, longer than \(\mu\). Indeed for any other contact \(T\) of \(V\),
\[
 \Delta\le WS^2-WT^2-VS^2+VT^2
        =2(W-V)\cdot(T-S)\le2\ell\,ST.
\]

At each center \(U\) choose a diameter partner \(V\). Its inner minimum neighbors must contact \(V\), since \(1-\mu>R\). Hence they lie at angles \(\pm 30^\circ\) to \(UV\) and there are at most two. If \(b,z\) count centers with respectively two and zero such neighbors, the mixed count is \(h+b-z\). Unsupported inner sites cannot participate in mixed minima, and the angular bound of batch 1253 charges at most \(6t-3a\) inner pairs to them. It remains to show
\[
                     m+b\le q+f+g+z .
\]

## Where the double mixed pairs can go

Every diameter degree is at most two. Otherwise order three neighbors on the radius-one circle at a strict hull center in its open semicircle of rays. The middle neighbor has a contact in \(I\), whose radius-\(d\) disk contains the two flanks. Its intersection with the radius-one circle is a short arc by \(d<1\), making the middle neighbor strictly closer than \(d\), impossible.

If \(U\) has two inner minimum neighbors \(S,T\), its diameter partner \(V\) is unique since both sites contact every such partner. We have \(ST=\mu\), so they are consecutive on \(V\)'s short arc, and their slot is not lost. For each \(V\) write \(k(V)\) for the number of such centers \(U\) with partner \(V\); the sum is \(b\).

If \(k(V)=2\), then \(V\) has no inner minimum neighbor. Otherwise from \(V\) both distinct diameter partners would make angles of magnitude 30 degrees with the ray to that neighbor. They would therefore be at angle 60 degrees to each other and themselves form a diameter, contradicting uniqueness of their respective partners. Thus
\[
 b\le z+\#\{V:k(V)>0\}.
\]

## Half-unit accounting

Give each arc a half unit for each incident empty or long junction, and a whole unit per lost slot in its own list. The sum is \(q+g+f\). Charge each arc half a unit for each incident mark. In addition charge it one unit if \(k(V)>0\).

* A singleton list has \(k(V)=0\) and at least one empty end, so can pay for at most one possible mark.
* A nonsingleton with \(k(V)=0\) has at most one unit due. If marked at either end, that end supplies a lost slot.
* For \(k(V)>0\), the list contains an unlost slot. At each end that is empty or long, the half unit there pays half the extra unit and no mark is present. Each other end has a lost slot supplying half the extra unit and, if needed, half for a mark. When both ends supply lost slots they must be different: otherwise the list has just one slot, lost, contrary to the unlost slot.

This pays \(m+\#\{V:k(V)>0\}\) and proves the inequality. Finally the cyclic center order on the boundary is the hull order: at an interior point of a center’s arc its outward unit normal strictly minimizes its dot product over the centers at that center, by expanding the remaining disk inequalities. These normals turn in cyclic order around the convex boundary, just as the minimizing normal cones do around the hull. The \(g\) long junctions correspond to distinct sides of the convex hull, each longer than \(1/2\) since \(\Delta>\mu\). The hull perimeter is at most \(\pi\) by integrating twice the width over directions and dividing by two. Thus \(g\le6\).

This argument is analytic. Its local counting convention deliberately allows a surcharge even at long junctions where no payment is ultimately needed.
