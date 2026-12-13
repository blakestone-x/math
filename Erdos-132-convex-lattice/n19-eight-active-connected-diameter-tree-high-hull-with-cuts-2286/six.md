# Six retained vertices

Use the notation and conclusions of [the theorem](theorem.md)
through §3 with $r=6$. We have two omitted leaves and $i\le1$.
Recall $D<1.144,\ m<.163,\ F\le8$, and the two sides of
**any fixed cut** correspond to the two active rows.

## 1. No unsupported site

When $i=0$ we have $b=11$, hence
$$
         20\le \mu(m)=\varepsilon+F+b-k\le 2+8+10 .
$$
Thus $k=1$, every active site is attached to a distinct member
of $B$, and both omissions are at terminal pivots since
$\varepsilon=2\le2-v$.

If there is one omission at either end, the rows both have size
four. There are just three unattached sites in $B$, including
both cut endpoints. Hence on **each** open side there are at
most four attached sites and one more site of $B$. This
contradicts $k=1$ by the cut-arc test of the theorem.

If both omissions are at the same end, there are three sibling
leaves at a terminal pivot $U$. Both consecutive leaf chords
have length $m$, since these are the only two possible active
minimum pairs. Write the leaves in their angular order about $U$.
Successive angular gaps equal $\gamma=2\arcsin(m/(2D))$.
Each leaf's attachment lies on the unit circle about $U$ by
support transfer. Thus its ray from $U$ has offset $+\kappa$
or $-\kappa$ from the leaf ray, with
$0<\kappa<\gamma/2$ as in [contacts §4](contacts.md).
Consequently the three new rays retain their order. Equal offsets
at a consecutive pair give chord $m/D<m$, and inward offsets
give the still smaller chord with angle $\gamma-2\kappa$.
Each pair therefore requires offsets $-\kappa,+\kappa$ in
increasing order. This gives opposite requirements at the
middle leaf. No assertion about adjacency of the images among
other sites is needed.

## 2. One unsupported site

When $i=1$, (1) forces $j=4,\ e=3$. All four retained turns
equal $\lambda$ and all three actual candidates are marked.
Since an omission strictly shortens a subturn at a neighboring
hinge, strict monotonicity in (2) gives
$H(\lambda,\lambda)>p$. Thus the split pivots must meet every
one of the pairs $(2,3),(3,4),(4,5)$. With two omissions this
requires two distinct pivots, at $\{3,4\}$ or, up to reversal,
at $\{2,4\}$.

For $\{3,4\}$ there are no possible sibling pairs. For
$\{2,4\}$ the two subturns at $4$ must be equal: their respective
hinges with $3$ and $5$ are marked and both neighboring turns
are $\lambda$. Thus each subturn is $\lambda/2$, and the same
equation at $(2,3)$ forces the last subturn at $2$ to be
$\lambda/2$, leaving its first subturn also $\lambda/2$.
The only possible sibling chord therefore has length
$y=2D\sin(\lambda/4)$. But
$$
 p=H(\lambda,\lambda/2)< 4y^2,\qquad
 p>\sqrt3m>4m^2 .
$$
The first comparison uses $Z(\lambda)=2y\cos(\lambda/4)$;
the last uses $m<.163$. So $y>m$.

In either case $\varepsilon=0$ and
$$
          20\le \mu(m)\le F+b-k+3\le8+9+3 .
$$
Once more $k=1$ and all eight active sites have distinct
attachments in $B$. The remaining two sites of $B$ are exactly
the ends of the cut. The original rows have at most five sites
each, from three retained vertices and at most two omissions.
Thus both open cut arcs contain at most five sites each,
contradicting the cut-arc test. $\square$
