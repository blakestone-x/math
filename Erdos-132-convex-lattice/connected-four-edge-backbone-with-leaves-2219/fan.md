# Fan estimates

Use [the theorem's notation](theorem.md). Pair names denote distances, including when a geometric point is not a site. We restate the needed geometry because some related results assume a comparison between $\delta$ and $p$ that is not imposed here.

## 1. The unit boundary and inner leaves

For a pivot $U$ let $M,N$ be its extreme mates. Write
$$
 M=(-t/2,0),\quad N=(t/2,0),\quad U=(0,H),\quad H=\sqrt{D^2-t^2/4},
 \qquad a_b=\sqrt{b^2-t^2/4},\quad J_b=(0,a_b),\quad w_b=H-a_b ,
$$
where $t=MN\le1$ and $t/2<b\le1$. At $b=1$ the offset $w=w_1=p/(H+a_1)$ lies strictly between $\sigma$ and $1/\sqrt3$. Every point $Z$ in the unit lens at $M,N$ has height at most $a_1$ and therefore
$$
                         ZJ_1<ZU.                           \tag{3}
$$
The unit disk centered at $J_1$ covers every site, strictly except at $M,N$. For points of the lens this follows from (3) when $ZU\le1$, or from the short-arc argument of the main proof for inner mates of $U$. If $Z$ is another diameter mate of $N$ (or symmetrically $M$), put $v=UZ\le1$ and use the crossing of $NZ,MU$. Here $ZM\le1$ since an additional diameter would close a cycle. With $t=2D\sin(\theta/2), v=2D\sin(\psi/2)$ this gives
$$
 ZJ_b^2=v^2+w_b^2-2vw_b\sin((\theta+\psi)/2)
 \le v^2(1-w_b/D)+w_b^2.                                  \tag{4}
$$
At $b=1$ this is strictly below $1$, and in fact $ZJ_1<v$. Indeed
$$
 ZJ_1^2-v^2=w^2-2vw\sin((\theta+\psi)/2)<0:
 \qquad 4H v\sin((\theta+\psi)/2)
  = 2v^2+2D^2-ZM^2-ZN^2\ge 2v^2+p>2Hw.
$$
Here $2Hw=p+w^2$, and $w<v$ follows from $p\le2tv\cos((\theta+\psi)/2)$ and
$H+a_1>2\cos(\theta/2)$: writing $c=\cos(\theta/2)$, one has
$1-a_1/c\le1-a_1^2/c^2=t^2p/(4D^2-t^2)<\sigma$.
This is the local comparison of [1994 §2](../diameter-path-four-endpoints-1994/theorem.md).

Consequently the three specified pivot junctions are transverse two-disk contacts, each strictly inside every other core disk. The other unit-circle intersection is infeasible since $H+a_1>1$. Together the three junctions give all five core centers positive boundary arcs. For clarity, the intersection has interior by moving slightly inward from a transverse contact, and each feasible arc is connected since the other disks cut out short arcs with a common point. At a multiple contact the outward normals lie in an open semicircle by the interior point. A normal strictly between two others prevents its own circle from having a positive feasible arc there, a contradiction. At a boundary point $Z$ on the circle about $M$ the vector $M-Z$ strictly exposes $M$ among centers by expanding the disk inequalities. Thus normal order on the boundary gives the center order, with one junction per consecutive pair, as in [2101, geometry §1](../high-deficit-forest-induced-budget-2101/geometry.md). These arguments also apply to any common radius with the stated strict contacts. Hence the notation $X,J,L,Y,W$ in the main proof is justified.

Let $B=(l,-b_*)$ be an inner mate of $U$, so $|l|<t/2$ and $0<b_*\le D-H$. For every $Z=(z,y)$ in the unit lens, as in [2191 §1](../connected-diameter-double-stars-2191/theorem.md),
$$
 ZB^2-J_1B^2\le-t|z|-2lz+2b_*(y-a_1)\le0,
 \qquad J_1B^2=1-2wb_* ,
$$
with equality in the comparison only at $J_1$. Also
$$
 J_1B^2-\max(MB^2,NB^2)=1-t^2/2-t|l|+2a_1b_*>0.
$$
If $J_1$ is selected, $J_1B\le d$; thus $B$ has at most one isolate partner at $d$ and no same-fan partner there (use angular comparison to $M,N$).

**Even without selection** the entire inner list costs at most two pairs to isolates at $d$. Every such leaf must be first or last: a strictly intermediate one has a strictly larger isolate distance at one of the other leaves, impossible. If there are two or more leaves, the first can give such a pair only to an isolate at one from $M$ (compare to the next leaf and $M$); likewise at $N$. A single leaf requires one of these two supports. For a fixed leaf $B$ and support $M$ there is at most one possible isolate: in coordinates $M=(0,0)$, $B=(q,0)$, $U=(q/2,H')$ above the axis, it has first coordinate $(q^2+\delta)/(2q)$, and nonpositive height would give squared distance to $U$ at least $D^2+1-q>1$ since $q<1$. No unsupported isolate can use any of these pairs.

## 2. Two transfers for an old corner

Here use **local names**. Suppose $U$ has diameter mates $M,B,N$ in order, spanning angles $\tau=\angle MUB$ and $\theta=\angle MUN$ with $0<\tau<\theta\le2A$. Suppose $PM=D$, $PU\le1$, $PB=1$, $PN\le1$ and $PM,UN$ cross. Let $\psi=\angle PMU\le2A$. Then
$$
 p=\Phi(\tau,\psi),\qquad
 1-PN^2=8D^2\sin(\psi/2)\cos(S_0+\theta/2)\sin((\theta-\tau)/2),
 \qquad S_0=(\tau+\psi)/2 .
$$
The first formula uses the same-side placement of $B,N$ off $UM$. The cosine estimate in [2191 §3, unused far corner](https://github.com/blakestone-x/math/blob/08d295f715d4a2f75737d751636addacc5639a5d/Erdos-132-convex-lattice/connected-diameter-double-stars-2191/theorem.md) gives
$$
 \frac{\cos(S_0+\theta/2)}{\cos S_0}>
 \frac1{D(H_0+a_0)}\ge \frac{4D\sin^2(\theta/2)}{H+a_1},
 \quad H_0=\sqrt{D^2-1/4},\qquad a_0=\sqrt3/2.                \tag{5}
$$
That estimate uses only $1<D<\sqrt3$, the angular bounds and $p=\Phi(\tau,\psi)$. The second inequality here uses $2D\sin(\theta/2)\le1$.

* **Selected junction.** If $M,N$ are the extremes and $J_1$ is selected, $PN<J_1B\le d$. Indeed $1-J_1B^2=4Dw\sin(\tau/2)\sin((\theta-\tau)/2)$; substitute $w=p/(H+a_1)$ and use (5).
* **Missing-junction debit.** Irrespective of selection, if an isolate $Z$ has $NZ=1,MZ=d,BZ\le d$, then $PN<d$. Thus an old corner $PN=d$ disallows the whole indicated support-row slot. This is a replacement for that slot, not an additional saving.

To prove the second assertion let $UZ=r$ and measure the signed angle $\phi$ from $UN$ towards $UM$ to $UZ$. All these rays are in a common open semicircle. The comparisons $MZ<NZ$ and $BZ\le MZ$ give $\theta/2<\phi\le\theta-\tau/2$. Solving $NZ=1$ gives
$$
 r=p/f(\phi),\qquad f(v)=D\cos v+\sqrt{1-D^2\sin^2 v}.
$$
Indeed $f$ decreases to $f(2A)=D>1$, ruling out the larger root since $r\le1$. Thus
$$
 \delta=4Dr\sin(\theta/2)\sin(\phi-\theta/2)
 \le\frac{4Dp\sin(\theta/2)\sin((\theta-\tau)/2)}{f(\theta-\tau/2)}.
$$
The function $f(\theta-u)/\sin u$ decreases for $0<u\le\theta/2$: after positive factors the two derivative numerators are $-\cos\theta$ and $D^2\sin(\theta-u)\sin\theta-\cos u<0$, using $D\sin\theta\le\cos A$ and $u\le A$. Therefore
$$
 \frac{f(\theta-\tau/2)}{\sin(\tau/2)}\ge
 \frac{H+a_1}{\sin(\theta/2)}.
$$
Substitute $p=\Phi(\tau,\psi)$ in the bound for $\delta$ and use (5) to obtain $\delta<1-PN^2$, as required.

## 3. Separation from a selected load

Suppose **some** loaded pivot is selected. Using its inner mate in §1 yields
$$
 \frac{\delta}{p}\le\frac{2(D-H_0)}{H_0+a_0}
 =\frac1{2(D+H_0)(H_0+a_0)}<
 \begin{cases}
 .155 & 1<D\le1.3,\\
 .097 & 1.3\le D<\sqrt2 .
 \end{cases}                                               \tag{6}
$$
These rational caps follow at the two lower endpoints by monotonicity, using $a_0>.866$ and $H_0(1.3)=1.2$. In particular $d^2>.845$.

At **every** pivot, for $b=1$ or $d$, put $u=w_b$. We have
$$
                      u(1/D-u)>\delta.                     \tag{7}
$$
Indeed $u\ge\sigma$ and $u\le H_0-\sqrt{.75-\delta}$ by monotonicity in $t$. In the first range $u<.399$ since $\delta<.155\cdot .69$, and $.769-.399>.155\cdot2.3$. In the second $.3\le u<.516$ since $H_0<1.323$ and $\delta<.097$; the concave function $u(.707-u)$ exceeds $.097$ at both endpoints.

For $Z$ in the unit lens at $M,N$ and within one of $U$, interpolation of squared distances between $U$ and the midpoint of $MN$ gives
$$
 ZJ_b^2\le1-u a_b<1-\delta
$$
since $a_b>.80$, $u\ge\sigma$ and $\delta<.155(D+1)\sigma$. For additional diameter neighbors of either extreme use (4) and (7), giving the same strict bound. Thus **every** virtual pivot junction at radius one is strictly within $d$ of every isolate and of each core site other than its two supports. At radius $d$ each pivot junction is tight at its two supports and strictly inside the other three core disks. As in §1 all five core arcs of $K_d$ are positive, with no triple contacts. Consequently each unsupported isolate, being in $K_d$, has at most two core partners at $d$.

## 4. An unsupported pin without a selected-load assumption

Here assume $D^2<3d^2$, $d>1/\sqrt2$ and a triangle-free diameter graph. At a pin $O$ consider targets at $d$ each with an isolate unit witness. There are at most **four** such targets.

Indeed all contact rays lie in an arc of width below $2\pi/3$: each pair has smaller separation below this by the chord bound; unwrap around one ray and apply the same constraint to the two extremes of a range shorter than $4\pi/3$. For three ordered targets $A_1,B,A_2$, suppose $A_1A_2\le1$. Their arc then has width below $\pi/2$. Let $Z$ be the isolate witness of $B$. With origin $O$ one has $Z\ne0$ and $Z\cdot B\le\min(Z\cdot A_1,Z\cdot A_2)$. On that short arc $-Z$ must point between the two internal bisectors for $A_1,B$ and $B,A_2$, inclusive (intersect the two angular half-planes). Thus $ZA_1,ZA_2>d$, forcing both equal to one. This puts three distinct points on the two circles centered at $O,Z$ of radii $d,1$, impossible. Hence every nonconsecutive pair is a diameter; among five targets the first, third and fifth would form a diameter triangle. This is the short-arc test of [1994 §5](../diameter-path-four-endpoints-1994/theorem.md) with a four-target rather than a two-target conclusion.
