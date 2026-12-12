# Empty junctions pay for hull minima, even with smooth contacts

**Theorem.** Under the geometric and metric hypotheses of the [shortest-distance support budget](../arbitrary-support-budget-1253/theorem.md), the minimum distance occurs on at most
\[
             N-q+r+5t-3a\ \le\ N+5t-3a
\]
pairs. Here \(r\) counts runs of exactly one occupied junction, plus runs of exactly two occupied junctions with **no** intermediate contact along their connecting arc. Set \(r=0\) if all junctions are occupied or all are empty. In particular **full support suffices**, with any number or placement of smooth contacts and singleton centers. This is a sufficient condition for two rare distances, not a solution for arbitrary configurations.

## Assumptions and inherited counts

Normalize diameter to one. There are \(N\) sites, of which the \(h\ge3\) strict hull vertices \(H\) are all diameter-active. The other sites \(I\) have diameter \(R\), with \(1>d>R\) the three largest distances. Write \(\mu\) for the shortest positive distance. Assume
\[
 \Delta=d^2-R^2>\mu,\qquad 1-R>\mu,\qquad
 (1+\mu^2-d^2)/(2\mu)>\sqrt3/2 .
\]
The intersection of the closed radius-\(d\) disks at \(H\) has interior and a boundary of \(h\) positive circular arcs shorter than semicircles, one per center in cyclic order, with \(h\) distinct junctions of successive arcs. Each center has a nonempty list of contacts (sites of \(I\) at distance \(d\)); no site has more than two supporting centers. Doubles occupy junctions and different centers share at most one contact. Write \(j\) for the number of occupied junctions, \(q=h-j\), and \(t\) for the number of unsupported sites in \(I\), including \(a\) incident to an inner pair at distance \(R\).

As in batch 1253, all hull-inner distances are \(d\) or at most \(R\), and minimum pairs within either class have nested sets of opposite-class contacts. Indeed exclusive contacts at both ends would give \(2\Delta\le 2\mu\) by subtracting the four squared distances. Hence a minimum pair of supported inner sites shares a center and must be consecutive on that center's arc by strict chord monotonicity. Call each consecutive pair in a list a slot. The number of slots is
\[
     N-h-t+j-h=N-h-t-q .
\]
Write \(f\) for the **actual** number of slots of length strictly greater than \(\mu\), not a sum of possibly overlapping obstructions.

Mixed minimum pairs number at most \(h\): at each hull vertex a diameter partner must be at distance \(d\) from every inner minimum neighbor, so all candidates make angles of magnitude less than 30 degrees with that diameter ray and there is room for at most one. Unsupported sites cannot take part in a mixed minimum. Inner pairs incident to unsupported sites contribute at most \(6t-3a\), by 60-degree separation of nearest-neighbor rays and the open semicircle restriction at an inner diameter endpoint, exactly as in batch 1253.

## A lost slot at a hull minimum

Let \(UV=\mu\) be a hull minimum. Nested nonempty contact sets and uniqueness of a shared contact imply that one list is a singleton and that the common contact \(X\) is their occupied junction. Distinct hull minima mark distinct junctions. If \(Y\ne X\) is any contact of \(U\), then \(VY\le R\), and
\[
 \Delta\le VX^2-VY^2
  = VX^2-VY^2-UX^2+UY^2
  =2(V-U)\cdot(Y-X)\le2\mu\,XY .
\]
In particular \(XY>1/2>\mu\); indeed \(R\ge\mu\) and the first and third metric assumptions give \((1+\sqrt3)\mu<1\). The same holds on the other arc. Thus **every slot touching a marked junction is lost**, regardless of whether the neighboring contact is single or double.

## Charging by occupied runs

Let \(m\) count hull minima. If \(q=0\), all centers have both endpoints occupied, hence none is a singleton and \(m=0\). If \(j=0\), no pair of centers shares a contact and again \(m=0\).

Otherwise split occupied junctions into maximal cyclic runs, each preceded by a different empty junction. Only the two end junctions of a run can be marked, since both lists at an interior junction have at least two contacts. Charge a mark at an end of a run of length at least two to the slot touching it on the arc going **into** the run. All such slots are lost by the preceding calculation. Charges on different runs use disjoint arcs. Within a run of length at least three the two possible charges use different arcs too. On a two-junction run they are different slots unless the connecting arc has no intermediate contact. Thus at most one mark lacks a separate lost slot on each run counted by \(r\), including the one-junction case. Consequently
\[
             m-f\le r\le q.
\]
Adding the counts gives
\[
 M_\mu\le (N-h-t-q)-f+m+h+6t-3a
         \le N-q+r+5t-3a .
\]
At full support the minimum is rare, as is the distinct diameter by the planar diameter bound. The incidence witness in batch 1253 still supplies the same metric assumptions.

The proof is analytic. The optional checker exhausts the run charging on small cyclic patterns, allowing all end marks even when some would fail the singleton condition.
