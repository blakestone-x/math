# A six-vertex diameter path forces a second rare distance at twenty points

**Theorem.** Let $S$ consist of twenty distinct points in the plane.
Suppose its entire diameter graph, apart from isolated sites, is a
single path $P_1,\ldots,P_6$. Then two different positive distances
each occur on at most twenty unordered pairs.

We make no assumption about the hull. This is not a theorem for
every six-active-site graph or for all twenty-point sets.

Suppose the conclusion fails. Write $\mu$ for unordered pair counts.
The diameter $D$ occurs five times and each other length at least
twenty-one times. Normalize the second length in descending order
to one; each length strictly below one is called low. There are
**at most seven low lengths**, since $5+9\cdot21>\binom{20}2$.
The six path sites are active; the fourteen others are inactive.
Every pair incident to an inactive site has length at most one.
A **cut** is a unit pair of inactive sites.

Use [T, the two-cut theorem](https://github.com/blakestone-x/math/blob/66f2e3746203dd74eb40f648cba36ad52abdfc2c/Erdos-132-convex-lattice/n20-bare-six-vertex-diameter-path-two-cuts-2259/theorem.md)
when at least two cuts occur. We prove the other two cases here.
We refer to the local arguments of [A, the path analysis](https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md),
not its nineteen-site conclusion or any nineteen-site count
forcing cuts. [The checker](verify.py) uses exact integer and
rational arithmetic.

## 1. No cuts: the fourteen-site core

The active vertices are strict, since each is farthest from a mate.
Their cyclic order is $1,3,5,2,4,6$ up to reversal. Indeed every
two disjoint diameter edges cross by strict diagonal sums; of the
$5!$ orders beginning at site 1 only this order and its reverse
pass those tests. An active unit edge noncrossing with a disjoint
diameter would force both diagonals of those four vertices to
be diameters: their sum exceeds $D+1$. The given diameter and
those two diagonals would then form three consecutive path edges,
so the unit pair spans three steps. Of the other nonedges only
$P_1P_5,P_2P_6$ cross every disjoint diameter. The checker
enumerates the order and these tests. Thus at most five active
unit edges occur, so at least sixteen unit **spokes** must run
between active vertices and the inactive set $W$.

Every distance in $W$ is low. We use the computer-assisted
classification of [Amit and Claude, *The Largest Planar
Seven-Distance Sets*, v3](https://hexagonmath.org/pdf/2610.00534v3),
Theorem 22 and the paragraph on extensions near the end of §9.3 (p. 17). It applies
to fourteen sites with **at most** seven distances. Besides a
regular 14-gon, a regular 15-gon minus one vertex, and a regular
13-gon with its center, every possibility up to similarity is a
fourteen-site subset of one of their three triangular-lattice
parents $E_1,E_2,F$.

For the three circular cases the center lies in the interior of
$\operatorname{conv}W$ (all successive angular gaps are below
$\pi$). It cannot be active, nor can it itself receive a spoke
from an active site: every spoke endpoint in $W$ is a strict
vertex of $W$, exposed in the unit disk about the opposite end.
At any active site its unit circle therefore meets the relevant
circumcircle in at most two points. This allows only twelve spokes.

For the lattice cases, the number of strict vertices is at most
nine. In the paper's triangular coordinates, let
$H=\{(a,b)\in\mathbb Z^2:a^2+ab+b^2\in\{0,1,3\}\}$. The
parents in §§1 and 8 are
$$
\begin{aligned}
 E_1&=H\cup\{(-2,0),(-2,2),(0,-2)\},\\
 E_2&=H\cup\{(-2,0),(0,2),(2,-2)\},\\
 F&=(H\setminus\{(-1,-1),(-2,1)\})\cup\{(2,0),(0,2),(-2,2),(2,1)\}.
\end{aligned}
$$
Both coordinates in $H$ have absolute value at most two by
completing the square. The checker counts hull vertices by
integer cross products over all $120+120+15$ fourteen-site
subsets. An oriented side is counted precisely when every
other point is weakly to its left, with collinear points
between the two chosen ends. The maxima are $8,9,6$.

Here is the spoke budget, including possible multiple contacts.
The intersection of the six active unit disks contains $W$ and
has interior. Each boundary circle contributes at most one
closed arc, possibly empty or a singleton: each other disk
restricts it to an arc shorter than a semicircle, or less.
Nontrivial arcs do not overlap on any open interval. Let $b$
count the points of $W$ with spokes, so $b\le9$. These points
are on the boundary of that intersection, in cyclic order.
A circle with $k\ge1$ of them uses $k-1$ successive boundary
gaps between them along its arc. No gap is used twice. Thus
there are at most $b+6\le15$ spokes, again impossible.

## 2. One cut: establish the common short level first

Now there is exactly one cut. Write
$$
 m=\min\Delta(S),\quad p=D^2-1,\quad \sigma=D-1,\quad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3w ,
$$
where $\Delta(S)$ is the set of positive distances. Take $B$
to be the inactive sites with a unit partner (a support), $I$
the remaining sites, $i=|I|$, $b=14-i$. Let $j$ count sites
off the cut in $B$ with two active supports. Let $k_A$ count
missing unit marks among the three chords $P_lP_{l+3}$, and
$k_C$ missing active contacts among the four outer cut slots.

The [component ledger](https://github.com/blakestone-x/math/blob/77d2aa0b4b0e0b8d2b6040609a3b7c0154a19ecb/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md)
as in T §1 with $g=1$ gives
$$
  \mu(1)-20=j-i-k_A-k_C,\qquad 4\ge j\ge1+i+k_A+k_C.       \tag{1}
$$
There is one occupied jump, a single nontrivial diameter component
and no straight-step defect. Equivalently add $3-k_A$ active
unit pairs, $4-k_C$ outer contacts, one cut, and $b-2+j$
remaining pairs.

We detail the changes to A and T. Orient path edge vectors
$v_l=(-1)^{l-1}(P_{l+1}-P_l)$ from odd to even. By A §1 the
cut separates the two index classes. Reflecting and orienting
the cut vector $k$ suitably, the successive directions
$v_1,\ldots,v_5,k,-v_1$ turn positively through a total of
$\pi$. This uses crossing with **one** cut and the active order,
not a turn between cuts. The four path turns
$\theta_2,\ldots,\theta_5$ lie in $(0,\pi/3)$; their spans
$z_l=P_{l-1}P_{l+1}=z(\theta_l)$, where $z(u)=2D\sin(u/2)$,
are below one by the same-side cut lens. We use point pairs
also for lengths. The two turns at the cut are $\eta_5,\eta_1$.
Exchanging heads as in A §1 gives
$$
 \eta_l\ge\gamma=\arccos((3-D^2)/(2D)),\qquad
 \theta_l+\theta_{l+1}\ge2\tau=2\arccos((1+1/D)/2)
$$
for the respective indices. Thus $4\tau+2\gamma\le\pi$ and
$D<1.172$ by monotonicity and the rational check. Here
$D\le2$ via any inactive site. For successive path turns
$u,v$ the three-step chord has square $D^2-H(u,v)$, where
$$
 H(u,v)=2z(u)z(v)\cos((u+v)/2)
       =2D^2(\cos u+\cos v-1-\cos(u+v))\ge p.               \tag{2}
$$
This strictly increases in each variable. A mark means equality.

As in A §1, the $j$ double contacts have distinct selected
pivots $l$ with supports $P_{l-1},P_{l+1}$: the positive
disk arcs occur in center order, and the supports are on the
same side of the cut. The double $X_l$ lies on the internal
bisector at distance
$f(z_l)=\sqrt{D^2-z_l^2/4}-\sqrt{1-z_l^2/4}\in(\sigma,w)$
from $P_l$. This uses just $D<1.18$ and one cut. Hence $m<w$.
The [supported forest test](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md)
applies as in T: $D<5/4$, no leaves share a mate, and $m<w$.
As shown in its §1, all active separations exceed $w$, each active vertex has at
most one minimum neighbor, and $i=0$ would give a rare minimum.
Thus $1\le i\le3$, $j\ge2$.

We specify which short-arc tests of A §2 and T §2 are used.
Support normals expose $B$ strictly, and for two supported
points separated by $h$ the normals differ by at most $D+h$
in norm. Since $w<2\sigma/\sqrt3<.199$, we have
$D+2m<\sqrt3$. This suffices for the boundary-edge and
single-cluster tests: minimum pairs in $B$ are boundary edges
of its convex polygon; each site of $I$ has at most three
minimum neighbors in $B$.

Only if $m<\sigma$ do we need the adjacent-cluster test:
then $D+3m<1.688<\sqrt3$, so sites of $I$ attaining three
such neighbors are independent in the minimum graph on $I$.
No active site has a minimum neighbor in this regime.
For $i=1,2$ the count is at most $b+3i+\binom i2\le19$.
For $i=3$ we have $b=11$; the full minimum boundary cycle
is impossible because each arc between cut endpoints needs
at least six edges ($5m<1$). If there are $e$ minimum pairs
in $I$, at least $\max(0,e-1)$ sites of $I$ lack a third
contact in $B$, by vertex cover on three sites. Thus
$\mu(m)\le10+9+e-\max(0,e-1)\le20$. Consequently
$\sigma\le m<w$.

Now $w<2m/\sqrt3$. T §2's short-level count uses no second
cut: at most $3\cdot14-3-b\le28$ pairs of length at most $w$
among inactive sites by planarity, and at most twelve more
by the active mate cones. Two such lengths would need 42 pairs.
Thus all selected displacements equal $m>\sigma$. Since $f$
is strictly increasing, all selected turns take a common value
$x$, with
$$
                  \cos(x/2)=(p+m^2)/(2Dm).                   \tag{3}
$$

## 3. A midpoint debit and a strict bound on the minimum

We first restrict the turn words **without** using saturation
of the active minimum count. Reversal is allowed.

* For $j=2$ all three hinges are marked by (1), so strict
  monotonicity in (2) gives $(x,y,x,y)$, including equality.
  No order between $x,y$ is assumed yet.
* For $j=3$ there is at most one missing mark. If the omitted
  pivot is terminal in the turn list, write $(x,x,x,y)$.
  The first two identical hinges must be marked, so $y\ge x$.
  For an internal omission write $(x,y,x,x)$. The first two
  equal hinges are marked and $y\le x$.
* For $j=4$ all turns are equal and at least one mark is present.

In particular, with $U=\sum_{l=2}^5\theta_l$,
$$
 \cos\theta_2+\cos\theta_5\le\cos\theta_3+\cos\theta_4,
 \qquad H(x,v)=p\ \text{for some } v\ \text{with }2(x+v)\le U.
                                                                    \tag{4}
$$
Use $v=x$ for the terminal omission or all equal, and $v=y$
otherwise.

Let $M_1,M_5$ be the terminal diameter midpoints and $C$ the
cut midpoint. From
$2(M_5-M_1)=v_1-2v_2+2v_3-2v_4+v_5$, the component of
$2(M_5-M_1)/D$ along $v_3/D$ is
$$
 \cos(\theta_2+\theta_3)-2\cos\theta_3+2
 -2\cos\theta_4+\cos(\theta_4+\theta_5)\le-p/D^2
$$
by (2) on the outer hinges and (4). Thus
$|M_5-M_1|\ge p/(2D)$. Put $u_5=v_5,u_1=-v_1$.
The two vectors $(k+u_l)/2\pm(C-M_l)$ have lengths at most
one because each joins a cut endpoint and an active vertex.
Averaging their squares gives
$$
 2|C-M_l|^2\le D(\cos\gamma-\cos\eta_l)\le D(\eta_l-\gamma).
$$
Since $|M_5-M_1|^2\le2\sum_l|C-M_l|^2$, we obtain
$$
             4\tau+2\gamma+p^2/(4D^3)\le\pi,\qquad D<1.169. \tag{5}
$$
The added term is increasing for $D>1$, as is seen by
differentiating $D-2/D+D^{-3}$.

**Claim.** $m<m_0=.1742$. Suppose otherwise. The inequality
$p=w^2+\sqrt3w>m_0^2+\sqrt3m_0$ forces $D>1.154$.
Set $t=(x+v)/2$ with $v$ from (4). Then $t\le(\pi-2\gamma)/4$.
For $r=\cos t$ put
$$
 R_D=(1+\sin\gamma)/2,\quad \lambda_D=p/(4D^2),\qquad
 r^2\ge R_D,\quad \cos(x-t)=r+\lambda_D/r.
$$
The last identity follows from $H(x,v)=p$. Both $R_D$ and
$\lambda_D$ increase with $D$ here ($\gamma<\pi/2$), and
$r+\lambda/r$ increases with $r$ for $r^2\ge1/2$, $\lambda<1/4$.

Use each closed interval $[d,d']$ from $1.154$ to $1.169$
of width $.0001$. Let $R$ be the lower bound for $R_d$
obtained by rounding $\sin\gamma(d)$ down to a multiple
of $10^{-8}$. Set $A_*=R+\lambda_d$ and
$B_*=2((d'^2-1+m_0^2)/(2d'm_0))^2-1$. Cosine addition gives
$$
 A_*-\sqrt{(1-R)(1-A_*^2/R)}\le\cos x\le B_* .
$$
Indeed $\cos(x-t)\ge A_*/\sqrt R$, and (3) increases with
$D$ and decreases with $m$ since $m<1$ and $m^2<p$.
The checker verifies on all 150 intervals that
$A_*^2<R$, $A_*>B_*$ and
$(A_*-B_*)^2>(1-R)(1-A_*^2/R)$, a contradiction.

## 4. Why a thirteen-edge minimum cycle still fails

Suppose the whole boundary of $B$ consists of minimum edges.
At each vertex $Z$ take a support $Q$ at distance one. Each
neighbor lies within one of $Q$, so its ray from $Z$ makes an
angle of cosine at least $m/2$ with $ZQ$ by the cosine rule.
Thus the interior angle is at most $2\arccos(m/2)$ and the
exterior turn is at least $\alpha=2\arcsin(m/2)$.

Take the shorter boundary path between the cut endpoints,
with $s\le\lfloor b/2\rfloor\le6$ edges. For two of its
oriented edges $j$ steps apart, both arcs in the full cycle
of edge directions have at least $j$ turns, since $b-j\ge j$.
Their minor angular difference is therefore at least $j\alpha$
(and $j\alpha\le\pi$). Take the squared norm of the edge sum
and bound each scalar product:
$$
 1\le m^2\left(s+2\sum_{j=1}^{s-1}(s-j)\cos(j\alpha)\right)
     =4\sin^2(s\alpha/2).
$$
The equality is the squared geometric sum with
$m=2\sin(\alpha/2)$. Hence $s\alpha/2\ge\pi/6$ and
$m\ge2\sin(\pi/36)>.1742$, impossible. It is the unit chord,
not the total turning angle, that forces this lower bound.

There are at most $b-1$ minimum pairs within $B$. When $i=1$,
$$
                  21\le\mu(m)\le6+(13-1)+3=21.               \tag{6}
$$
Every active site then has a minimum neighbor.

## 5. The final words and the wider numerical range

Apply the mate restrictions proved in A §3 after its equation
(7), using (3), $m<w<2m/\sqrt3$ and the diameter path.
Sites sharing a mate cannot have the same minimum neighbor.
A supported minimum neighbor of an internal pivot has only
its mates as supports and is not a cut endpoint. A matched
unselected pivot has turn strictly less than $x$.

In §3's $j=2$ case (1) forces $i=1$, so the unselected turns
are strictly smaller by (6). In the terminal omission for
$j=3$, strict $y>x$ would cost the last mark, also forcing
$i=1$ and contradicting (6). The surviving words are therefore
$$
   (x,y,x,y)\quad\text{or}\quad(x,y,x,x),\qquad
              0<y\le x,\qquad H(x,y)=p .
$$
Pivots 2 and 4 can be taken selected, using reversal if needed.
For equal turns there are at least three selected, including
two consecutive ones.

We use A §5's explicit distance constructions, but replace
its smaller bound on $p$. Reset notation to
$$
 t=(x+y)/2,\quad r=\cos t,\quad s=\sin t,\quad
 a=z(x),\quad b_0=z(y),\quad c=1-2ms/b_0,\quad
 Q(z)=\sqrt{m^2+cz^2}.
$$
Then $p=2ab_0r<.367$, $b_0\le a$, and $P_1P_5=2ar<1$
by the same-side cut test. Since $4t\le U<\pi$, $r>.70$.
As in A §5,
$$
 s\le(a+b_0)/(2D)<(1/(2r)+p)/(2\sqrt{1+p}).
$$
The right side increases in $p$. Iteration at $.367$ gives
the successive upper bounds $.464,.400,.392,.390$ for $s$
and lower bounds $.885,.916,.919,.920$ for $r$. Thus
$a<.544$, $x<.56$ and $t<.41$. The identities in A §5 give
$$
 \frac m{b_0}
 =\frac{2ar}{D\cos(x/2)+\sqrt{1-a^2/4}}
 <\frac1{\sqrt{4-a^2}}<.53.
$$
Therefore $c>.58$, $cb_0>m$, and $m<2b_0s$ (substitute
$ar=2D\cos(x/2)s-b_0$ in this identity to reduce to $ms<b_0$).
It follows that $Q(z)<z$ for $z\ge b_0$ and $4cr^2>1$.
Hence the numerical chain
$$
 m<cb_0<Q(b_0)<b_0<Q(2b_0r)<2b_0r
$$
holds, with at least the first four realized in both words
by A §5. For $(x,y,x,x)$ with $y<x$, the rest of A §5.1
uses $\cos(x+t)>\cos(.97)>.53$ and $2x+y<\pi$.
It gives
$$
         b_0<a<X_2P_6<P_2P_6<2ar<1
$$
and thus eight low lengths.

For alternating turns, all six chain entries occur and
$X_2P_5=L=\sqrt{1-cp}$ by A §5.2. To separate the upper end,
$t\ge\tau$ and $c\le1-m/D<1/D$, since $s\ge\sin(y/2)$
and $m>\sigma$. Consequently
$$
 (2b_0r)^2\le2pr\le p(1+1/D)<1-p/D<L^2<1 .
$$
Indeed $p(1+2/D)$ is increasing and below one at $D=1.169$.

If $x=y$, the consecutive selected pivots give distance
$cD=(1-m^2)/D$ by the common-circle construction in A §5.2.
We have
$$
 (cD)^2>\frac{(1-m_0^2)^2}{1.169^2}>
 (1.169^2-1)(1+1/1.169)>p(1+1/D),\qquad
 L^2-(cD)^2=(1+c)m^2>0 .
$$
This is the eighth low length. If $x>y$ in the alternating
case then $j=2$, $i=1$. Pivots 3 and 5 have distinct
minimum neighbors by (6) and the shared mate 4. At least
one neighbor is supported; it has one mate as support,
not both. For its distance $T_*$ to the other mate,
A §5.2's angle computation gives
$$
 0<\frac{1-T_*^2}{p}
 =\frac{m\sin((x-y)/2)}{2Dr\sin(x/2)}
 <\frac{m}{2Dr}<.10<c .
$$
Thus $L<T_*<1$. Again eight different low lengths contradict
the pair count. This proves the theorem. $\square$

The scalar checks use the classical bounds $333/106<\pi<22/7$
and alternating Taylor bounds on $[0,1]$. Run Python 3 on
[verify.py](verify.py) and compare with [replay.txt](replay.txt).
The seven-distance classification is an external input, not
reproved by the hull computation. No external review or priority
claim is made.
