# The geometry of selected pivots

Use the notation and ordered rows of [the proof](theorem.md). The calculations use only
\[
             1<D<\sqrt2,\qquad 0<d<1,\qquad d^2\le2-D^2 .
\]
In particular there is no matching-size lower bound here. The local antecedents [2081, scan §1](../high-deficit-arbitrary-diameter-forests-2081/scan.md) and [2054, geometry §1](../high-deficit-one-diameter-hinge-2054/geometry.md) use stricter small-chord hypotheses in other settings. We give the estimates at the weaker scales needed here.

## 1. All the relevant supports

Let $K$ be the intersection of the closed unit disks centered at the active sites. Every inactive site belongs to $K$. For a pivot $U$, let $P,Q$ be its extreme mates, $x=PQ$. Then $0<x\le1$: the mates cannot themselves be diameter neighbors in a forest. Write
\[
 \begin{gathered}
  P=(-x/2,0),\quad Q=(x/2,0),\quad U=(0,H),\\
  H=\sqrt{D^2-x^2/4},\qquad A_*=\sqrt{1-x^2/4},\qquad
  J=(0,A_*),\quad t=H-A_*=\frac{p}{H+A_*}.
 \end{gathered}                                                    \tag{4}
\]
Here $t$ is a local offset, not a path length. The fan lies on the short diameter-radius arc from $P$ to $Q$: its directions are in hull order within a sector of width at most $\pi/3$, since all pairwise distances are at most $D$. Every unit disk containing $P,Q$ contains all intermediate mates strictly, because it cuts their $D$-circle in an arc shorter than a semicircle. Thus suppressing the intermediate leaves does not change $K$; their disks are never tight in $K$.

The unit disk about $J$ covers **every site**, with strictness except at $P,Q$. Here is the verification.

* We have $0<t<1/\sqrt3<1/D$ since $p<1$ and $H+A_*>\sqrt3$. Any $Y$ within one of $P,Q$ has second coordinate at most $A_*$, so $YJ<YU$. If $YU=D$ then $Y$ is a mate and the preceding short-arc observation applies instead.
* An additional diameter neighbor $V\ne U$ of $Q$ satisfies $y=UV\le1$ by absence of triangles. Put $x=2D\sin(\alpha/2)$, $y=2D\sin(\beta/2)$, so $0<\alpha,\beta<\pi/3$. Segment $QV$ crosses $PU$. Thus in (4) the ray $QV$ is the rotation from $QU$ towards the side containing $P$, and the second coordinate of $V$ equals $D\cos(\alpha/2+\beta)$. This gives
\[
 \begin{split}
 VJ^2&=y^2+t^2-2yt\sin((\alpha+\beta)/2)\\
     &\le y^2(1-t/D)+t^2\le1-t/D+t^2<1 .
 \end{split}
\]
Reflect the argument at $P$. This treats every exceptional site.

In particular the two circles at $P,Q$ have a strict transverse junction at $J$. Every retained center which is a mate of a pivot hence has a positive boundary arc in $K$. The remaining centers $W$ have only leaf mates. Take the unit step from $W$ towards one such mate $R$. It lies strictly inside the disk at $R$ and those of all nonmates other than $W$ by strict convexity along $WR$. For a further mate $Y$ its squared distance to this step is
\[
                     (D-1)^2+RY^2/D\le(D-1)^2+1/D<1 ,
\]
where the strict inequality follows from $D^2-D-1<0$. This gives a positive arc here too.

For precision, these witnesses also give nonempty interior of $K$ (move slightly inwards from a point with one tight constraint). Each retained circle has one positive boundary arc: every other disk cuts its circle in a short arc, and all the cuts contain a common point. At a multiple contact their outward normals lie in an open semicircle by the interior point. A third tight normal strictly between two others would prevent its own circle from contributing a positive arc: on either tangent side near that contact one of the extreme inequalities fails, contradicting connectedness of its feasible arc. Thus at most two disks are tight. At a contact $X$ on the circle centered at $W$, the vector $X-W$ strictly exposes $W$ in the negative direction among the centers, since
\[
          (X-W)\cdot(Z-W)\ge |Z-W|^2/2\quad(Z\ne W).
\]
The normal directions along the boundary therefore give these arcs in the cyclic order of their centers. Each transition is between consecutive retained centers and occurs once (we use this for at least three retained centers). Every $E$ site thus has one active partner or uses one such transition.

At a seam, the transition is precisely $J$ of (4). This junction cannot be a site when there is an intermediate mate $L=(s,-b_*)$. In that case $0<b_*\le D-H$ and
\[
                 JL^2=1-2tb_*\ \in\ (d^2,1)
\]
because $2b_*\le2(D-H)<H+A_*$ (use $D-H=x^2/[4(D+H)]$) and $t(H+A_*)=p\le\delta$. Hence **only degree-two pivots can be selected**.

When $J$ is a site, it is inactive, not on a cut and has only $P,Q$ as unit partners. For any site $Y$ at one from $U$, we have $Y\ne P,Q,J$, hence $JY\le d$. Let $\theta$ measure the ray $UY$ from $UJ$. It satisfies
\[
 1+t^2-2t\cos\theta\le d^2,\qquad
 \cos\theta\ge\frac{p+t^2}{2t}=H>\frac H D=\cos(\alpha/2).        \tag{5}
\]
This includes $H\ge1$: if $H>1$ no such $Y$ exists. The ray is strictly between the two mate rays. There is no active site there by the consecutive mate order in the active polygon. Neither can a cut site occur there: it is strictly exposed, and its cut would have to cross both diameters $UP,UQ$, which is impossible for an end in the gap between consecutive mates. This proves the active and cut exclusions at a selected pivot.

## 2. The ordinary comparisons

Take a jump with four distinct vertices $P,Q,U,V$ in cyclic order, $PU=QV=D$, $UQ,PV\le1$. Neither $PQ<1$ nor $UV<1$ will be required.

If an $E$ double $X$ is supported by $P,Q$, its ray at $P$ lies strictly on the **opposite** side of $PU$ from $Q$. To see this use the unit step $R_P$ from $P$ toward $U$. Then $R_PQ<1$, by strict convexity if $PQ\le1$, and by
\[
                       R_PQ^2=(D-1)^2+UQ^2/D<1
\]
if $PQ=D$. With $Q$ above a horizontal $PU$, measure the direction to $X$ by a signed angle $\lambda$ from that baseline, and that to $Q$ by $\gamma\in(0,\pi)$. Since $XU\le1$, $|\lambda|\le\omega=\arccos(D/2)$. The equalities $XP=XQ=1$ require
\[
                     \cos(\lambda-\gamma)=PQ/2 .
\]
For $0\le\lambda\le\gamma$ the left side is at least $\cos\gamma>PQ/2$ by $R_PQ<1$; for $\lambda>\gamma$ it exceeds $\cos\omega=D/2\ge PQ/2$. Thus $\lambda<0$. This calculation includes the possible diameter **side** at the single jump of a three-edge path.

If $P$ is a selected terminal pivot, its other mate is strictly on the $Q$ side of $PU$: this mate immediately precedes $U$ in the opposite row since $PU$ is the last cell at that end. Hence the sign contradicts (5). Reversing or exchanging the rows proves that an ordinary $E$ double cannot use any selected terminal pivot.

If $Z$ is another $E$ double supported by $U,V$, its signed tilt at $U$ from $UP$ is positive, measured towards the same half-plane as $Q$, since $V$ is on the other side. Write the two positions in coordinates as
\[
 X=(\cos\lambda,\sin\lambda),\qquad
 Z=(D-\cos\kappa,\sin\kappa),\qquad -\omega\le\lambda<0<\kappa\le\omega .
\]
Then
\[
 XZ^2=D^2+2+2\cos(\lambda+\kappa)-2D(\cos\lambda+\cos\kappa)
 \ge (2-D)^2=1-p+2(D-1)^2>d^2 .
\]
Here $1-\cos(\lambda+\kappa)\le(1-\cos\lambda)+(1-\cos\kappa)$ because the arguments have opposite signs. Two distinct $E$ sites must have separation at most $d$. This proves the one-double limit at an ordinary pair of gaps.

## 3. Consecutive selections

Suppose two adjacent pivots $U,Q$ were both selected, with path $P,U,Q,V$ and both pivots of degree two. With $Q=(0,0), U=(D,0)$, the sites $P,V$ lie on the same side of $QU$ by the crossing of $PU,QV$; take it to be the upper side. Write $x=PQ$, $y=UV$, both at most one. The seam junction at $U$ has coordinates $(\cos\theta,\sin\theta)$ with
\[
          0<\theta=\arcsin(x/2)-\arcsin(x/(2D))
          \le\frac{(D-1)x}{2D\sqrt{1-x^2/4}}<\frac{D-1}{\sqrt3} .
\]
Indeed its ray at $Q$ lies inside the triangle and forms angle $\arccos(x/2)$ with $QP$, whereas $QU$ forms angle $\arccos(x/(2D))$ with $QP$. The other junction has coordinates $(D-\cos\phi,\sin\phi)$ with the same bound for $y$. The horizontal separation is at least
\[
                  2-D-\frac{\theta^2+\phi^2}{2}>d,
\]
since $(2-D)^2-d^2\ge2(D-1)^2$ and $0<2-D+d<2$. This contradicts both junctions being in $E$ and proves the final exclusion. $\square$
