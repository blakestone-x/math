# Paying for double mixed neighbors at angles above thirty degrees

**Theorem.** Retain the geometric assumptions of the [shortest-distance support budget](../arbitrary-support-budget-1253/theorem.md), including its cyclic arc assumptions, but require only the following metric conditions after normalizing the diameter to one:
\[
 \Delta=d^2-R^2>\mu,\qquad 1-R>\mu,\qquad
 c=\frac{1+\mu^2-d^2}{2\mu}\ne\frac{\sqrt3}{2}.
\]
With the notation below,
\[
 M_\mu\le N-q+r_*+5t-3a\le N+5t-3a ,
\]
where \(r_*\) is the number of maximal cyclic runs of one or two occupied junctions, set to zero if all or none are occupied. Thus at full support the minimum and diameter are both rare. The new case is \(c<\sqrt3/2\). The equality case is **not** claimed.

There are \(h\ge3\) strict hull vertices \(H\), all diameter-active. The remaining sites \(I\) have diameter \(R\) with \(1>d>R\) the three largest distances and \(\mu\) the minimum positive distance. A contact is a hull-inner pair at \(d\). Each center in \(H\) has nonempty contact list on its own short arc of the radius-\(d\) disk intersection. Any two centers share at most one contact site, an occupied junction, and no inner site has more than two centers. There are \(q\) empty junctions and \(t\) unsupported sites of \(I\), of which \(a\) realize \(R\) in \(I\).

## Charges and slots

By the nested-support argument of batch 1253, using only \(\Delta>\mu\), a minimum pair within either class has comparable contact sets. Therefore supported inner minima can occur only among the \(N-h-t-q\) consecutive-contact slots, by short-arc monotonicity. Let \(f\) count the slots longer than \(\mu\). Each of the \(m\) hull-hull minima marks a different occupied junction, with a singleton list on at least one side. If \(VW=\mu\) marks \(S\), any other contact \(T\) of \(V\) satisfies
\[
 \Delta\le WS^2-WT^2-VS^2+VT^2
 =2(W-V)\cdot(T-S)\le 2\mu\,ST .
\]
Thus \(ST>1/2>\mu\), because \(\mu\le R<1-\mu\). Every slot touching a marked junction is lost.

For a center \(U\), fix a diameter partner \(V\). All inner minimum neighbors of \(U\) must be contacts of \(V\) since their distances to \(V\) exceed \(R\). There are at most two by circle intersection, and the cosine of their unsigned angle to \(UV\) is \(c\). Let \(b,z\) be the numbers of centers with two and zero inner minimum neighbors, respectively. The mixed count is \(h+b-z\). As in batch 1253 the unsupported sites account for at most \(6t-3a\) further inner minimum pairs. It therefore suffices to prove
\[
             b+m\le f+z+r_* .
\]

## A double consumes a distinct lost slot

For each center \(U\) with two inner minimum neighbors \(S,T\), the rays to them make angles \(\pm\theta\) with \(UV\), where \(0<\theta<\pi/2\) and \(\cos\theta=c\). Since \(ST=2\mu\sin\theta\ge\mu\), the excluded equality gives \(\theta>\pi/6\) and \(ST>\mu\). On the circle about \(V\) of radius \(d\), the points within \(\mu\) of \(U\) form the short arc between \(S,T\): the dot-product threshold is positive since \(1+d^2-\mu^2>0\). Its interior is strictly closer than \(\mu\) and empty. Therefore \(ST\) is a lost consecutive slot at \(V\). Charge it to \(U\).

These \(b\) charges are distinct. A slot specifies its center \(V\); the charged \(U\) is on the perpendicular bisector of \(ST\), the same line as \(V\), at distance one from \(V\). The two candidates on that line are two units apart, so the configuration can contain at most one. Even the choice of a diameter partner for a double is unique, since different centers cannot share both contacts.

## If a marked slot is already taken

Suppose such a slot \(ST\) at \(V\) touches a junction marked by \(VW=\mu\). We claim that **\(V\) itself has no inner minimum neighbor**. Otherwise take one, say \(Y\). It satisfies \(UY=d\) by the same forcing rule. In coordinates \(U=(0,0),V=(1,0)\), reflect if necessary so that
\[
 Y=(1-\mu\cos\theta,-\mu\sin\theta).
\]
Choose the member of \(S,T\) above the axis and call it \(X=(\mu\cos\theta,\mu\sin\theta)\). Thus \(X\ne Y\), and
\[
 R^2\ge XY^2=1-4\mu\cos\theta+4\mu^2=2d^2-1+2\mu^2 .
\]
It follows that
\[
 \mu<\Delta\le 1-d^2-2\mu^2=2\mu\cos\theta-3\mu^2
 <\sqrt3\mu-3\mu^2,
\]
so \(\mu<(\sqrt3-1)/3<1/4\). But the marked-junction inequality above gives \(\Delta\le2\mu\,ST\le4\mu^2<\mu\), impossible. This proves the claim.

## Disjoint run payments

If every junction is occupied, no singleton is possible. If none is occupied no contact is shared. Either case has \(m=0\) and \(b\le f\). Otherwise break the occupied junctions into maximal cyclic runs, each preceded by a different empty junction. Marks occur only at run ends because the two lists at an interior junction both have at least two contacts.

* On a run of length at least three, assign each marked end to the arc connecting it to the next junction **inside the run**. These are different arcs.
* On a two-junction run, assign at most one mark to the connecting arc, choosing one if any mark is present. On a one-junction run make no assignment.

The unassigned marks number at most \(r_*\le q\). All assigned arcs are distinct, even across runs. For each assignment use the lost slot at the marked end if it was not charged to a double. If it was charged, use instead the absent mixed pair at the center of that arc, as just proved. Each arc has a different center, so these payments are injective among the \(z\) centers and never repeat a slot. This proves \(b+m\le f+z+r_*\), as needed.

The argument uses no classification or enumeration. The exceptional cosine would allow \(ST=\mu\), so the first charge need not be to a lost slot.
