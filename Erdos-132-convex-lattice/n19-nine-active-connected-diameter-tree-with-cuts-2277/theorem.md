# Nine active sites in one long diameter tree with a cut

**Theorem.** Let $S$ consist of nineteen distinct planar sites,
whose diameter graph apart from isolates is a tree on **nine**
vertices of graph diameter at least five (in edges). Suppose a
pair of diameter isolates realizes the second-largest distinct
distance. Then at least two distinct lengths occur on at most
nineteen unordered pairs each.

More precisely normalize the second-largest distance to one.
Let $D$ be the diameter, $m$ the minimum, and
$$
 p=D^2-1,\qquad \sigma=D-1,\qquad w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
If $\mu(1)\ge20$, some length in $[m,w]$ is realized and
has unordered multiplicity at most nineteen. The diameter itself
has multiplicity eight. No hull size, number of distances or
minimum-gap inequality is assumed. This note does not treat
the case with no cut.

## 1. Unit ledger and scale

Assume $\mu(1)\ge20$. Let $A$ be the nine active sites (diameter
endpoints), $B$ the inactive sites with a unit neighbor and $I$
the rest. A support is any unit neighbor. A cut is a unit pair of
inactive sites; $C\subset B$ consists of all sites in cuts.
Use lowercase letters for cardinalities, so $b+i=10$ and $c\ge2$.
Let $g\ge1$ be the number of cut components on $C$.

We use the order, disks and cut count of
[2273 §1](../n19-long-retained-tree-many-actives-strict-cuts-2273/theorem.md),
through its inequality (1), **before** using its lower bound of
ten active sites. Those steps use only the one-tree order with
at least six retained vertices from
[2265 §§1–2](../connected-diameter-trees-weak-minimum-gap-2265/theorem.md)
and [its cut geometry](../connected-diameter-trees-weak-minimum-gap-2265/cuts.md).
Here are the exact consequences.

* Omitting the strictly intermediate fan mates (all leaves) gives
  a retained induced path $P_1,\ldots,P_r$, where $r-1$ is the
  original graph diameter. Thus $6\le r\le9$ and $u=9-r$ leaves
  were omitted. The two increasing rows of odd and even indices
  are consecutive blocks in cyclic order up to reflection.
  The cut participants are strictly exposed in the two ordinary
  gaps between the rows. All unit counts below use the original
  set, not a pruned configuration.
* The retained active unit disks all have positive arcs on their
  common intersection, in center order, without triple contacts;
  other active disks hold strictly. The same-row gaps are the
  $r-2$ seams $P_{l-1}P_{l+1}$ of spans $z_l<1$. A site in
  $B\setminus C$ has one or two active supports. The doubles
  among them, numbering $j$, occupy distinct seam junctions:
  their supports are opposite them across any cut, hence in one
  row. The junction at seam $l$ has distance
  $f(z_l)=\sqrt{D^2-z_l^2/4}-\sqrt{1-z_l^2/4}$ to the pivot
  $P_l$. Here $\sigma<f(z_l)<w$, and $f$ increases strictly.
* In the presence of a cut, active units number $e\le r-3$
  (the turn candidates only), cut-to-active units number at most
  four, and cuts number $c-g$. Hence
$$
 \begin{aligned}
 20\le\mu(1)&\le(r-3)+4+(c-g)+(b-c)+j,\\
 u+i+g&\le j\le \min(r-2,b-c),\qquad
 2i\le1+r-c-g .
 \end{aligned}                                                     \tag{1}
$$
In particular $j>0$, so $m<w$. Since $r\le9$ we have $i\le3$.

Use also the strip argument of 2273 §2. All successive diameter
vectors from the odd to the even row turn monotonically within
a strip of angular width $\pi-2\beta$, where
$\beta=\arccos((3-D^2)/(2D))$, by exchanging endpoints with
the fixed cut in either orientation. Successive turns are in
$(0,\pi/3)$. Every two consecutive ones $x,y$ have product at
least $\tau^2$, with $\tau=\arccos((1+1/D)/2)$: the three-edge
hinge with two-step chords $s=2D\sin(x/2),t=2D\sin(y/2)$ and
end distance $d_0\le1$ gives
$$
 p\le D^2-d_0^2
    =2st\cos((x+y)/2)=:H(s,t).
$$
The right side increases strictly in either chord and at fixed
$xy$ is maximized at equal turns, as in
[2230 §1](../n19-h9-connected-nine-active-strict-2230/mixed.md).

For $r\ge7$, five turns give $D<1.14,\ w<.16$ by 2273 §2.
For $r=6$, pairing the four turns gives $4\tau+2\beta\le\pi$,
so $D<1.174,\ w<.1962$: at $D=1.174$ the increasing angles
$\tau,\beta$ exceed $.387,.808$, respectively.

## 2. Contact tests common to the two cases

By [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
before its sibling-separation assumption, $D<5/4$ in a forest
allows active separations at most $w$ only for sibling leaves.
Write $v$ for the number of pivots $P_l$, $3\le l\le r-2$,
with at least one omission. A minimum chord between sibling
leaves must be consecutive in their short fan. At a terminal
pivot with $t$ omissions there are $t+1$ leaves, and at each
interior split there are only $t$. Thus at most $u-v$ active
minimum pairs occur.

The minimum graph on $B$ is a union of $k\ge1$ paths, counting
isolates. Indeed [2273 contacts §2](../n19-long-retained-tree-many-actives-strict-cuts-2273/contacts.md)
uses only $D+m<\sqrt3$ to show that every such edge joins
consecutive vertices of $B$ in strict convex order: the unit
normals $X-U$ of the sites $X\in B$ at any supports $U$ strictly
expose them among all inactives. For a minimum chord with $B$
sites on both sides the normals would differ in angle by over
$120^\circ$, impossible. A cycle would use the entire boundary,
putting the ends of any cut within $\lfloor b/2\rfloor m\le
5m<1$ of each other.

Call a site **attached** if at minimum distance from an active
site. No $C$ site is attached, by the direct cut-angle test in
2273 contacts §1, which uses just $m<w<2\sigma/\sqrt3$.
For later use, if $PX=m$, $P$ active, $X$ inactive, then
$m\ge\sigma$ by any mate $U$ of $P$. Also
$$
   RX=1,\quad PR\le1\quad\Longrightarrow\quad UR=D.             \tag{2}
$$
Indeed otherwise $UX\in[D-m,1]$, $UR\le1$ give
$\angle UXR\le\pi/3+(m-\sigma)/\sqrt3<\pi/3+.08m$.
But $\cos\angle UXP\le(m^2-p)/(2m)<-\sqrt3/2$, whereas
$\angle PXR\le\arccos(m/2)\le\pi/2-m/2$.

We recall the following cap test, including its precise witness
requirement. For a diameter $UR$, assume another diameter has
both endpoints within one of both $U,R$. Then an inactive
$X$ cannot be at distances in $[D-w,1]$ from both $U,R$.
Indeed [2218 §2 and §5](../strict-gap-connected-nonagon-single-level-2218/theorem.md)
use $D<1.2,\ w<2\sigma/\sqrt3$: such an $X$ lies within
$1.65(w-\sigma)<\sigma$ of a unit-circle intersection $J$
at $U,R$. But every point $Z$ in the convex hull of the
inactive sites satisfies $JZ\ge\sigma$. Contracting the witness
about $J$ by $1/(1+JZ)$ would otherwise give a segment longer
than one in the three unit disks at $J,U,R$, impossible by
[2120 §1](../sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md).
To obtain the witness, remove from the retained path the endpoints
there of $UR$ and their retained neighbors. At most four
consecutive vertices are removed, or just three if an omitted
leaf is used. A remaining path edge suffices. This works at
every diameter if $r\ge7$, and at all except possibly $P_3P_4$
if $r=6$.

## 3. Six retained sites

Here (1) forces $g=1,\ i=0,\ b=10,\ j=4,\ e=3$. All four seams
are selected as sites in $B\setminus C$. This supplies a
replacement for the missing central cap test.

Suppose $PX=m$ as in (2), and let $R$ be any support of $X$.
If $PR\le1$, then $UR=D$ by (2); $UX\ge D-m,\ RX=1$,
so this diameter must be the central pair $P_3P_4$ by §2.
Each central vertex lies in the middle of its row: $P_3$ is
flanked by $P_1,P_5$ and $P_4$ by $P_2,P_6$. Thus **both**
ends of either central arc are among the four selected seams.

For any **double** $X$ with supports $R,R'$ one can
bypass the cap entirely. If $P$ is nonleaf, a support not
a mate of $P$ must by (2) be a mate of two distinct mates of
$P$, making a four-cycle. Thus both supports are mates of
$P$. If $P$ is a leaf with mate $U$, each support lies among
$U$ and its mates by (2). It is impossible for one support to
be $U$: the other would be at diameter from it while the support
pair is a seam. Thus the supports are the two retained mates
of $U$, giving $UX<w$, impossible. Hence every attached double
is matched only to its own pivot (unique by acyclicity).

For a **single** $X$ the central exception really is impossible.
If $R$ is its sole support and $PR\le1$, the arc at $R$
has both endpoints selected as proved above and $X$ is strictly
between them. Each is at least $m$ from $X$. The arc therefore
continues through at least $\alpha=2\arcsin(m/2)$ on either
side of $RX$, within the interval of half-angle $\arccos(D/2)$
about $RU$. By the clearance comparison of
[2271 §3](../n19-six-retained-tree-many-actives-strict-no-cuts-2271/theorem.md)
this gives
$$
 1-XU^2\ge Dm\left(2\sqrt{1-D^2/4}\sqrt{1-m^2/4}-Dm/2\right)
 > m > 1-(D-m)^2 ,
$$
a contradiction. This local test uses only the two actual
endpoints and the stated diameter mate, not selection of
ordinary junctions. Thus $PR=D$ for any attachment of a single
$X$. Two such attachments would be separated by squared distance
$4m^2-(p-m^2)^2<m^2$, impossible.

Now
$$
       \mu(m)\le 3+(b-c)+(b-1)\le20 .
$$
Equality requires all three possible active minimum pairs, so
$v=0$; it also requires all four doubles to be attached.
Hence $m=f(z_l)$ on all four, forcing identical spans $z$ and
$m>\sigma$. But all three turn candidates are units since $e=3$.
The turn between $P_3,P_4$ gives $H(z,z)=p$ as there are no
interior omissions. At least one terminal fan, say at $P_2$
after reversal, has omissions. The actual candidate at the turn
between $P_2,P_3$ uses the last mate before $P_3$ in the former
fan, giving a strictly shorter chord $x<z$ to $P_3$ while the
adjacent span stays $z$ (the local order in 2271 §1). This gives
$H(x,z)<p$, impossible. Thus $\mu(m)\le19$.

## 4. Seven or more retained sites: only one short length

Suppose $r\ge7$ and every realized length at most $w$ has
multiplicity at least twenty. We first check the domain of the
local minimum arguments, then the consequence of having so few
short pairs.

By 2273 contacts §§1,3, inactive sites have at most one active
minimum neighbor each. Sites of $I$ have at most three minimum
neighbors each among $A\cup B$, and those attaining three are
independent at distance $m$. These proofs use the cap at every
diameter, $D<1.14$, $m<w<.16$, and allow inactive supports;
they do not use $a\ge10$. As $i\le3$, the sites of $I$ together
account for at most $3i+\Delta$ incident minimum edges, where
$\Delta=[i=3]$. Indeed those falling short of three cover the
minimum edges in $I$, so there is at most one more internal
edge than the total shortfall, and no excess if $i\le2$.

For $m<\sigma$ mixed active-inactive minimum edges are
impossible by the mate triangle, giving
$\mu(m)\le u+(b-1)+3i+\Delta=18-r+2i+\Delta<20$.
Assume now $\sigma\le m<w$. We count all pairs of length at
most $w$, termed short, as in 2218 §5.

* Active short pairs number at most $u$. Only sibling leaves
  qualify, and a fan chord spanning at least two steps is at
  least $\sqrt3m>w$ by the sine addition formula on a fan of
  angle at most $\pi/3$.
* Each inactive site has at most one **retained** short active
  neighbor. This uses the two comparisons of 2218 §5: with a
  common diameter mate two such neighbors have separation at
  most $w$, impossible by the retained active separation. Without
  a common mate use the cap proved at every diameter and $D<1.2$.
  More explicitly if the two mates are within one of each other,
  Ptolemy forces the angle between the two short rays at least
  $2\pi/3+2w$, whereas the mate rays are at most $\pi/3+.2w$
  apart and each short ray is within $\pi/6$ of its reversed
  mate ray. If the mates are at diameter, the near-unit cap
  test of §2 applies. Neither comparison concerns unit supports.
  Each omitted leaf has at most two short inactive neighbors:
  they would lie in a cone of angle less than $\pi/3$ about
  the mate ray, at radii in $[\sigma,w]$. Three give two within
  $\pi/6$ and squared separation at most
  $(w-\sigma)^2+4w^2\sin^2(\pi/12)<\sigma^2$.
* Inactive short pairs give a plane graph since $w<\sqrt2m$
  and one angle in a crossing quadrilateral would be at least
  $\pi/2$. No edge can pass through a site. All $b$ supported
  sites are strict vertices of this ten-site layer, so there
  are at most $30-3-b=17+i$ edges by triangulation.

The total is at most $u+10+2u+17+i=27+3u+i<40$, so $m$ is
the only short length. In particular the $j$ selected seams
are **all matched** to their own pivots at distance $m$,
and $m>\sigma$.

## 5. Charging path incidences

Let $\theta$ count the unattached sites of $B$; these include
$C$, so $\theta\ge c$. Counting all minimum pairs using §§2,4,
$$
 20\le (u-v)+(b-\theta)+(b-k)+3i+\Delta,\qquad
 k+\theta+v\le u+i+\Delta .                                      \tag{3}
$$

For a matched seam, a minimum neighbor in $B$ is of one of the
following types.

* **In $C$.** The [endpoint test](endpoints.md) proves that
  this is possible only at seam pivots $P_2,P_{r-1}$, with at
  most $h$ such incidences in total, where $h=2$ for $c=2$
  and $h=4$ for $c\ge3$.
* **Unattached, outside $C$.** At most $2(\theta-c)$ incidences
  are available, by the path degree bound.
* **Attached.** We use the local slot argument of
  [2230 §§5–6](../n19-h9-connected-nine-active-strict-2230/mixed.md).
  Such a neighbor must be a single matched to a leaf sharing
  a diameter mate with the seam pivot. For precision the inputs
  to that local argument are as follows. Both sites are outside
  $C$, so their supports are all active. Each has just one
  attachment and they are distinct by the active cone in
  2106 §1. Every support of an attached site is a mate of its
  attachment, by (2) and the near-unit cap at every diameter.
  The supports across the minimum edge cannot be at diameter:
  the one-step cap test of 2230 §2 uses only $m<2\sigma/\sqrt3$,
  $D<1.174,\ m<.1962$, and the cap at the convex combination
  of the two sites, available by §2 above. Thus the equal
  signed normal rotations and common-mate test of 2230 §5.1
  apply with $\sigma<m<w$. The further-mate projection in §5.2
  uses just that scale, the actual matched seam and acyclicity.
  In particular it does not use any global hull count or the
  absence of cuts elsewhere.

  Write $L$ for the number of these last incidences. For a
  fixed seam and shared mate there is at most one such single:
  the unit circle at that mate is clipped by the other support
  disk to a short arc ending at the seam. A mate at $P_2$
  or $P_{r-1}$ has just one neighboring nonleaf pivot, and any
  other mate with a leaf must be an interior split with two
  neighboring nonleaf pivots. Thus $L\le2+2v$. If $v=0$,
  each attached single can pay at most once since its leaf
  has a unique mate and that mate must be terminal.

The $j$ matched seam sites have total missing degree at most
$2k$ in the path forest on $B$. Hence
$$
 2j\le2k+h+2(\theta-c)+L,\qquad L\le2+2v .                     \tag{4}
$$
In particular (1),(3),(4) give
$$
 u+i+1\le j\le u+i+\Delta+1-c+h/2 .
$$
But $c-h/2\ge1$, so $i=3$ is necessary.

Now $b=7$ and (1) gives $r\ge 5+c+g\ge8$. If $r=8$, we
have $c=2,\ g=1,\ j=5$, with no singles. Then $L=0,\ \theta=2$
and $k\le3$ by (3), contradicting $10\le2k+2$ in (4).

If $r=9$, then $u=v=0,\ c=2$ or $3$, $j\ge4$, and
$k+\theta\le4$. There is at most one single outside $C$,
so $L\le1$. But (4) gives
$8\le2j\le8-2(c-h/2)+1\le7$. This last contradiction
proves the theorem. $\square$

[verify.py](verify.py) checks the scalar guards and finite
ledger only. Replay with `python3 -IB verify.py | cmp - replay.txt` against
[the transcript](replay.txt).
