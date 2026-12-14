# A cyclotomic obstruction on every long reciprocal arc

Let a finite set of distinct planar points determine the actual positive
distances $\lambda_1<\cdots<\lambda_K$. Suppose that the minimum occurs
on more unordered pairs than there are points and that the diameter graph
has a component other than a star or an isolate. Let $F$ be the list,
in convex order, of all sites farthest from **some** source in the closed
convex hull, including ties. The source need not be a site. Two sites
are reciprocal if each is farthest from the other, again allowing ties.

**Theorem.** For a reciprocal pair of any rank $7\le j<K$, each of its
open arcs in $F$ contains at most $j-2$ targets. Consequently
$|F|\le 2j-2$. No hypothesis bounds how many ranks lie above $j$.

This is a target-set bound, not a count of all hull sites or a rarity
theorem. The previous [2492][a] handles the top two ranks below the diameter
for $K\ge9$.
The new point is that even arbitrarily many higher ranks cannot
accommodate the joint diameter and reciprocal geometry of the candidate
regular chain. We use the local rank arguments of [2486][f] and
[2454][s]. The proof below is independent of chart restrictions on
distances greater than the reciprocal length.

## 1. The remaining regular chain

Fix a reciprocal pair $U,V$ of rank $j$, and set $L=UV$. Write
$P_1,\ldots,P_a$ for one open arc, $P_0=U$, $P_{a+1}=V$.
We specify the local reductions, since a result with a bound on $K$
would not suffice on its own.

* [2486 §§1–2][f] apply verbatim to this rank. All points lie in the
  two $L$-disks at $U,V$ and every diameter crosses $UV$. There are at
  least two diameter endpoints on each open arc. Internal interval
  ranks strictly increase under proper inclusion and are less than
  $j$; at either end there is a strictly increasing prefix below $L$
  followed by any contacts at $L$. In particular the distances to
  distinct diameter endpoints on that arc are strictly ordered, since
  each has a diameter mate on the opposite arc. The total turn at the
  open-arc vertices is less than $\pi$. These facts give $a\le j$,
  with $a=j$ impossible by the saturated-chain proof of 2486 §2.
  That proof only uses ranks at most $j$, including the bound
  $\lambda_2/\lambda_1\le 2\cos(\pi/12)$ from minimum richness.
* Suppose $a=j-1\ge6$. If both ends have at least two contacts on this
  arc, then for $a=6,7$ the two exact searches of [2486 §4][f] apply:
  their inputs are just the ranks up to $j$ among these $a+2$ sites,
  the open-arc and endpoint comparisons, the two diameter endpoints
  and the minimum ratio bound. In particular the same initial range
  $1/625\le(\lambda_1/L)^2\le1/9$ follows from those hypotheses.
  For $a\ge8$ use [2454 §§2,4][s], with its chain parameter $a$ and
  length unit $L$ here. The open chain has $a-1\ge7$ steps with
  full rank at most $a$, hence is regular with rank $i+1$ on spans
  $i\ge2$. Neither end has three contacts (its circle would contain
  the entire open chain contrary to the ordered diameter endpoints).
  The two terminal contacts at each end and $UV=L$ now give exactly
  the unequal-radius sinusoid test of 2454 §4: for $3\le i\le a-2$
  the increasing low prefix and $UP_i>P_1P_i$ give ranks $i+1,i+2$
  as the two possibilities, with nondecreasing offsets. Equation (1)
  there allows at most two of each, and the remaining $a=8$ word
  forces $15\alpha>\pi$ and $17\alpha<\pi$ for the same half-step.
* If one end has at most one contact then the chain extending the
  open arc by that end has strict rank inclusion, full rank at most
  $a+1$, hence all span-$i$ ranks at most $i+1$. For $a\ge7$ invoke
  [2454 §2][s] on its seven-step windows. This rules out two contacts
  at the other end: its radius-$L$ circle would contain the first
  endpoint and its first two neighbors, thus all open vertices. Apply
  the same argument from both ends; the overlapping chains are regular
  with the same circle and step. For $a=6$, use [2486 §3][f] **only
  through the exact local reconstruction**, including its fourteen
  directed exceptional words. That reconstruction uses only the same
  comparisons up to rank seven; with one end having multiple contacts
  it excludes all words, and with neither it forces regularity by the
  seven-step proper subinterval test. We do not use its subsequent
  shift ceiling.

Thus the only case left has $P_0,\ldots,P_{a+1}$ on a circle in order
with equal angular steps, and each proper span $i\ge2$ has rank $i+1$.
Scale the radius to one. From $P_0P_a=P_0P_{a+1}=L$ and the single
traversal, the step is $2\gamma$ where
$$
 q=2a+1\ge13,\qquad \gamma=\pi/q .
$$
Use
$$
 u_i=2\cos(2i\gamma),\qquad A_i=2-u_i=4\sin^2(i\gamma)
 \qquad(1\le i\le a).
$$
For $i\ge2$ we have $A_i=\lambda_{i+1}^2$ in these units.
In particular every actual squared distance between $A_2$ and $L^2$
inclusive is an $A_i$. We do **not** assume the rank of $A_1$.

Take a path of three edges in the nonstar component (the graph is
acyclic by 2486 §1). Its two internal vertices are on opposite arcs.
Let $Q$ be the internal vertex on the opposite arc. Among its neighbors
on our arc choose two consecutive ones including the other internal
vertex. This is possible because all intermediate targets are mates too,
as proved in 2486 §1. Write them as $P_b,P_{b+1}$ with $1\le b<a$.
One has another diameter mate $T\ne Q$ on the opposite arc.

Put $D=\lambda_K>L$. The regular vertex opposite the short side
$P_bP_{b+1}$ has index $b+a+1$ modulo $q$. In coordinates on the
perpendicular bisector with the circle center at zero and the side
midpoint positive, that regular vertex has coordinate $-1$ and sees
both mates at $L$. The actual $Q$ lies on this bisector, on the
inner side of the side-line by convexity, at coordinate $-c$ with
$c>1$, since its distance to both is $D$. A step $i$ from the
regular opposite vertex gives squared distance to $Q$ equal to
$$
                 Y_i=1+c^2-cu_i=(c-1)^2+c A_i.
$$
The steps to the endpoints $U,V$ are $a-b,b$ respectively. Thus **all**
integer steps between $\min(b,a-b)$ and $\max(b,a-b)$ occur and
have $Y_i\le L^2$ (use monotonicity and the longer of the two
endpoint distances). Also $Y_i>A_i$.

## 2. The doubling obstruction

Let $\zeta=\exp(2\pi\mathrm i/q)$ and $E=\mathbb Q(\zeta+\zeta^{-1})$.
For every integer $d$ prime to $q$, the substitution $\zeta\mapsto
\zeta^d$ induces a real automorphism $\sigma_d$ of $E$ carrying
$u_i$ to $u_{di}$; here and below trigonometric indices may be
extended periodically. To recall the elementary justification, for
a prime $p\nmid q$ the monic integral minimal factors $f,g$ of
$\zeta,\zeta^p$ divide $X^q-1$. If different, $f\mid g(X^p)$
gives a common factor of their reductions modulo $p$, impossible
since $X^q-1$ is square-free there. This also applies to any
primitive root; composition and residues give the substitutions
for all units. The recurrence for $\zeta^i+\zeta^{-i}$ expresses
it in the real generator, and the inverse substitution preserves
that field too.

If $b\ne a-b$, let $i=\lfloor a/2\rfloor$. Both $i,i+1$ are among
the steps just obtained, so
$$
  Y_i=A_k,\quad Y_{i+1}=A_l,\qquad i<k<l\le a.
$$
Subtracting gives $c=(u_k-u_l)/(u_i-u_{i+1})\in E$.
Since $q$ is odd, apply $\sigma_2$ and use $u_{2r}=u_r^2-2$:
$$
     c'=\sigma_2(c)=c\,\frac{u_k+u_l}{u_i+u_{i+1}} .
$$
The denominator is nonzero. On the one hand
$(c'-u_{2i}/2)^2=u_{2i}^2/4+1-u_{2k}\le4$, so $|c'|\le3$,
and likewise $c\le3$.

On the other hand $u_k+u_l\le u_{i+1}+u_{i+2}<0$. By the cosine
sum formula, since $2i+1=(q\pm1)/2$,
$$
 \frac{|u_k+u_l|}{|u_i+u_{i+1}|}
 \ \ge\ \frac{\sin(3\gamma/2)}{\sin(\gamma/2)}
 \ =\ 1+2\cos\gamma .
$$
Indeed in the plus case the numerator in this lower bound first
has $5\gamma/2$ in place of $3\gamma/2$. Moreover
$$
 (c-1)(c-1+A_i)\ge A_{i+1}-A_i
   =4\sin\gamma\cos(\gamma/2)>2\gamma,
$$
using $\sin\gamma\ge2\gamma/\pi$, $\cos(\gamma/2)>.99$.
The second factor on the left is at most six. Thus
$|c'|>(1+\gamma/3)(3-\gamma^2)>3$ since $0<\gamma<1/4$.
This excludes the asymmetric case.

## 3. A second actual diameter mate pins the field

Now $a=2b,\ q=4b+1$. Reverse the order if needed so that
$TP_b=D$. Put $S=\sin(\gamma/2)=\cos(2b\gamma)$,
$C=\cos(\gamma/2)$, $s=\sin\gamma=2SC$, $B=\cos\gamma$.
Use coordinates
$$
 U=(-C,-S),\quad V=(C,-S),\quad Q=(0,-c),\quad
 P_b=(-s,B),\quad P_{b+1}=(s,B),\quad T=(X,-Y).
$$
Thus $Y>S$ by the opposite arc. The comparisons
$TP_{b+1},TP_{b-1}\le TP_b$ give respectively $X\ge0$ and
$X\cos2\gamma\le Y\sin2\gamma$, using
$P_{b-1}=(-\sin3\gamma,\cos3\gamma)$.
Equality $X=0$ would force $T=Q$. Hence $T$ is to the right of
$Q$ with angular displacement $0<\epsilon\le2\gamma$ from the
downward axis. Its norm $t$ satisfies
$$
 1+t^2+2t\cos(\epsilon-\gamma)=D^2=1+c^2+2cB ,
$$
so $t\le c$, $Y<c$, $X\le c\sin2\gamma$. In particular
$$
                    QT\le2c\sin\gamma .                 \tag{1}
$$
In fact the vectors from $P_b$ to $Q,T$ lie in the same open
quadrant (positive horizontal, negative vertical) on a circle of
radius $D$, and the latter horizontal coordinate increases from
$s$ to at most $s+c\sin2\gamma$. At that upper value the point
is $(c\sin2\gamma,-c\cos2\gamma)$, on the circle by the preceding
equation. Chord distance from $Q$ thus increases to the bound (1).

Write $v=UQ=VQ=\sqrt{A_k}$ for $b<k\le a$. The strict endpoint
ordering for actives gives $UT>v>VT$: $T$ lies to the right
of $Q$ on the lower boundary (a graph over $UV$).
In particular $k<a$. We check that both new lengths are in the
known chord list. Since $v^2=1+c^2-2Sc$,
$$
   VT\ge v-2s(S+\sqrt{v^2-1+S^2}) .                     \tag{2}
$$
The right side increases in $v\ge\sqrt2$ since the subtracted
derivative is at most $2s\sqrt2<1$.
For $q\ge17$ use $v>\sqrt2,\ \gamma<.185,\ S<.093$ to obtain
$VT>1.414-.37(.093+1.005)>.74>2\sin2\gamma$.
For $q=13$, $v\ge2\cos(5\pi/26)>1.64$,
$S<.121,\ \gamma<.242$, so $VT>1.64-.484(.121+1.306)>.94>
2\sin2\gamma$. Numerical guards are checked below. Hence
$$
         UT^2=A_l,\quad VT^2=A_r,\quad 2\le r<k<l\le a .
$$

Here $S,B,C^2\in E$, without asserting $C\in E$.
Since $4XC=A_l-A_r$, we have $XC,X^2,Xs\in E$, and so
$(Y-S)^2=A_r-(X-C)^2\in E$. Also $(c-S)^2=A_k-C^2\in E$.
Now
$$
 0=TP_b^2-QP_b^2
  = A_l-A_k+2X(s-C)+2(B+S)(Y-c),
$$
giving $Y-c\in E$. It is nonzero, so subtracting the two squares
gives $Y+c-2S\in E$ and thus $Y,c\in E$.

For every unit $d$ modulo $q$, $\sigma_d(C^2)=\cos^2(d\gamma/2)>0$
when $d$ is odd; for even $d$ one must instead use
$\sigma_d(C^2)=(1-\cos(d\gamma))/2>0$, since $B=-u_a/2$.
Equivalently $C^2=A_a/4$, whose conjugates are positive.
Take the positive square root of this image and divide
$\sigma_d(XC)$ by it to reconstruct a real horizontal coordinate;
use $\sigma_d(Y-S)$ as the vertical coordinate relative to the
baseline, with sign reversed if needed. This gives a genuine
triangle (possibly degenerate) with lengths
$2|\sin(dl\gamma)|,2|\sin(dr\gamma)|,2|\sin(da\gamma)|$ by the
squared distance identities. In particular
$$
 \left|\,|\sin(dr\gamma)|-|\sin(dl\gamma)|\,\right|
                         \le|\sin(da\gamma)| .            \tag{3}
$$
Separately $A_k=1+c^2-2Sc$ gives
$(c-S)^2=A_k-1+S^2$. Nonnegativity under $\sigma_d$ implies
$$
              |\sin(2bd\gamma)|\le 2|\sin(kd\gamma)| .   \tag{4}
$$

## 4. All possible reduced moduli

Write $g=\gcd(k,q)$ and $R=q/g$. First, $g\ne1$. Otherwise apply
(4) to $d=k^{-1}$ modulo $q$. The least absolute residue of $2bd$
would be one or two, since $\sin3\gamma>2\sin\gamma$ for
$\gamma<\pi/6$. But $2b\equiv\pm k,\pm2k$ is impossible:
$b<k<2b$ and $q=4b+1$. Thus $q=13$ is already excluded.

Next $k<q/3$. Otherwise $v\ge\sqrt3$, and for $q\ge17$ (2) gives
$$
 VT>\sqrt3-3.03\gamma>
 \sqrt2-\frac{5\sqrt2}{4}\gamma
 \ \ge\ 2\sin\big((b-1)\gamma\big) .
$$
Indeed $2(.093+\sqrt{2+.093^2})<3.03$, the middle inequality
uses $\gamma<.185$, and the last is the tangent bound at
$\pi/4$. Thus $r\ge b$. For $b\le r\le k-1$,
$\sin(2r\gamma)\ge\sin((2k-2)\gamma)$, because the peak at
$\pi/2$ is closer to $2b\gamma$ than to $2(b+1)\gamma$.
Also $\sin(2l\gamma)\le\sin((2k+2)\gamma)$. The left side of
(3) for $d=2$ is therefore at least
$$
 -2\cos(2k\gamma)\sin2\gamma\ge\sin2\gamma>\sin\gamma,
$$
whereas the right side is $\sin\gamma$.

Since $1/4<k/q<1/3$, the odd reduced denominator $R$ is at least
seven. Take **all** units $d$ with $kd\equiv g\bmod q$. Such units
exist: prescribe the inverse of $k/g$ modulo $R$ and avoid zero
modulo each prime of $g$ not dividing $R$ by the Chinese remainder
theorem. By (4) the points $2bd/q$ modulo one all lie in one closed
arc of length
$$
 W=\frac2\pi\arcsin(2\sin(\pi/R)).
$$
For $R\ge13$ this is below $1/3$; for $R\ge9$ it is below $1/2$;
and for $R=7$ it is below $5/7$. The first two follow from
$2\pi/13<1/2,\ 2\pi/9<1/\sqrt2$. For the third, use
$2\sin(\pi/7)<\cos(\pi/7)=\sin(5\pi/14)$, since
$2(22/49)<1-(22/49)^2/2$.

For any prime power $p^e$ exactly dividing $g$, vary one admissible
$d$ by $tq/p^e$, $0\le t<p^e$. This preserves its value modulo
$R$ and every prime divisor of $q$ other than $p$. Since $2b$ is a
unit modulo $q$, the corresponding fractions form an equally spaced
$p^e$-grid. If $p\mid R$ none is lost; otherwise exactly one residue
class of $t$ modulo $p$ is lost and this is also one residue class
of grid indices. Thus the maximum gap in the surviving cyclic grid
is at most $2/p^e$. In particular $W\ge1-2/p^e$.

As $g>1$, the first width bound rules out $R\ge13$. For $R=9,11$
the second forces $g=3$. For $R=7$ the third gives $g=3,5,15$.
Keeping $q\equiv1\bmod4$ leaves exactly
$$
 \begin{array}{c|ccc}
 q&21&33&105\\ \hline
 b&5&8&26\\
 k&6&9&30
 \end{array}
$$
where we used $q/4<k<q/3$ and the exact gcd.
For $q=33$ choose $d=7$: the least absolute residues of $kd,2bd$
are $3,13$, and $13/33>1/4>W/2$. For $q=105$ choose $d=11$:
these residues are $15,47$, and $47/105>5/14>W/2$.
Both contradict (4).

Finally $q=21$ gives $v=2\cos(3\pi/14)>1.54$, $\gamma<.15$.
By (2), $VT>1.54-.30(.075+1.174)>1.14>2\sin4\gamma$,
forcing $r=5$. For $l\ge8$ take $d=2$ in (3):
$$
 \sin(10\gamma)-\sin(2l\gamma)
 \ge \cos(\gamma/2)-\sin(5\gamma)>\sin\gamma .
$$
For $l=7$ take $d=4$; the difference of the absolute sines is
$\sqrt3/2-\sin\gamma>\sin(2\gamma)$, again impossible.
This exhausts the symmetric case, proving the theorem. $\square$

## Exact checks

For all the decimal inequalities **verify.py** uses rational
arithmetic, $\pi<22/7$, and alternating Taylor upper bounds for
sine and lower bounds for cosine on $[0,1]$. It independently
lists the finite CRT exceptions after the unbounded reduction and
checks the two rejecting units. Run **python3 -B verify.py** and
compare the [transcript](replay.txt).

[f]: https://github.com/blakestone-x/math/blob/66dc35da522c6859bd6af1b739dd938d5007f858/Erdos-132-convex-lattice/virtual-farthest-target-rank-seven-eight-arcs-2486/theorem.md
[s]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/rich-minimum-nonstar-cut-arc-rank-bound-2454/theorem.md
[a]: https://github.com/blakestone-x/math/blob/57da6e4ff89f456a4767146a5b221072c78386a8/Erdos-132-convex-lattice/virtual-farthest-target-second-and-third-rank-deficit-2492/theorem.md
