# A six-vertex diameter tree of diameter four and one edge: cuts at arbitrary order

Let $S$ be a finite set of $n$ distinct planar points. Apart from
isolates, suppose its diameter graph consists of a tree on six
vertices of **graph diameter four**, and a separate edge. Thus
on a longest path of five vertices the tree has one extra leaf,
attached to the middle or to an internal neighbor of an end.
Write $D$ for the diameter and normalize the second largest
distinct length to one. Write $\mu$ for unordered multiplicities.
Diameter endpoints are **active**; all other sites are **inactive**.

A **cut** is a unit pair between inactive sites. A **selected seam**
is an inactive site at unit distance from two distinct diameter
neighbors of a common pivot.

**Theorem.** Assume there is a cut and there is no selected seam.
The third largest distinct length $d$ exists, and
$$
             \mu(1)>n\ \Longrightarrow\
                    \mu(1)=n+1,\qquad \mu(d)\le n .
$$
Consequently two distinct lengths each occur on at most $n$ pairs.
There is no extra hypothesis on order or hull size. In particular,
the absence of selected seams holds if the minimum length satisfies
$$
              m\ge w:=\sqrt{D^2-1/4}-\sqrt3/2,
$$
including equality.

We give a direct count. It uses the local geometry of
[2304](../n19-diameter-four-tree-edge-high-hull-weak-with-cuts-2304/theorem.md)
and the cut-strip method of
[2298](../two-four-vertex-diameter-paths-no-seams-with-cuts-all-orders-2298/theorem.md),
not the fixed-order enumeration in 2304. Unlike the minimum-gap
test in 2304 §5, our last step uses a forced *active* contact to
rule out two excesses at once. We make no claim here with a selected
seam or without a cut.

## 1. Saturation and notation

There are eight actives and at least two inactives, so $n\ge10$
and $\mu(D)=6$. Inactive sites are within one of every site.
Divide them into the cut endpoints $C$, the other unit-supported
sites $E$, and the unsupported sites $I$. Use $c=|C|,i=|I|$.
Call a distance **high** at one or above and **low** otherwise.

Here is the original-site accounting in 2304 §1, with variable
$n$. By [1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md)
the actives and cut sites form a strictly convex polygon $H$;
a cut crosses every diameter and every disjoint unit pair. The
diameter cells between the ordered chains on the sides of a cut
are coordinatewise ordered. Their simultaneous advances, called
jumps, separate the components. Cuts can occur only in paired
opposite gaps at jumps.

Label the middle mate of the three-mate fan $0$. It is a leaf by
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md).
Suppressing it **only in the order** leaves the path $12345$
and the edge $67$. The mate of $0$ is $r\in\{2,3,4\}$. Digits
written together denote pairs. Up to reversal, the retained cyclic
order and the diameter run before restoring $0$ are
$$
             1,3,5,6,2,4,7;\qquad 12,32,34,54,\ 67.
$$
Indeed the path alternates the moving index on the two chains.
Restore $0$ just before $r+1$ in the polygon, inserting $0r$
between $(r-1)r$ and $(r+1)r$ in the run. The paired jump gaps
are $(62,71)$ and $(56,47)$; by reversing the path and polygon
and labeling the separate edge, take the first occupied.

Let $q\in\{1,2\}$ count occupied jumps and $g\ge q$ count
components of the cut graph on $C$. The rules of 1960 give $c-g$
cuts, at most $4q$ active-to-cut-site unit pairs (arms), and at
most $6-2q$ active unit pairs. Indeed the active slots consist
of the two cross legs of each vacant jump plus the switches
between unlike successive single steps on the original run:
$$
\begin{array}{c|ccc}
 r&2&3&4\\ \hline
 \text{switches}&04,25&10,05&14,20 .
\end{array}
$$
In particular the sides of the active polygon and of the retained
polygon are low, so $d$ exists.

The intersection $K$ of the active unit disks has interior by the
midpoint of two inactives. By 2255 §2 exactly the seven retained
centers supply positive arcs and no three are tight together.
The arcs follow their cyclic center order by strict exposure at
the reversed contact normals. Thus each $E$ site is a single
with one unit support or a double with consecutive retained
supports. There is one geometric junction per consecutive pair.

A seam (two such centers with a common mate) has span $z<1$.
In the midpoint frame with ends $(\pm z/2,0)$, pivot $P=(0,h_D)$
and $h_t=\sqrt{t^2-z^2/4}$, its junction is $J=(0,h_1)$, as the
other choice violates the disk at $P$. Hence
$$
              PJ=h_D-h_1<w,\qquad TJ<TP\le1
                         \quad(T\text{ inactive}).             \tag{1}
$$
The offset increases strictly with $z$ and every inactive has
height at most $h_1$. This proves the sufficiency of $m\ge w$
since any inactive double uses retained supports. The three seam
junctions $13,24,35$ are absent under our no-seam hypothesis.
An $E$ double cannot use an occupied gap since its two unit edges
must both cross a cut there. Thus the number $j$ of $E$ doubles
is at most $4-2q$.

Suppose $\mu(1)>n$. Then
$$
 n+1\le\mu(1)\le(6-2q)+4q+(c-g)+(n-8-c-i)+j\le n+2-q-i.
$$
All bounds are equalities: $q=g=1$, $i=0$, $j=2$ and every arm
and active slot is used. So $\mu(1)=n+1$. The doubles are
$A=J_{56},B=J_{47}$. Write $S_v$ for the ordered list of singles
at $v=1,\ldots,7$ and $s_v=|S_v|$. We have
$$
                      n=10+c+s,\qquad s=\sum_v s_v .
$$
The polygon $H$ reads
$$
       1,3,5,6,\ X,\ 2,4,7,\ Y
       \qquad \text{with }0\text{ inserted just before }r+1.
$$
Here $X,Y$ are the nonempty forward lists of cut sites. Subscripts
$f,e$ denote first, last. The arms are
$6Y_f,2Y_e,7X_f,1X_e$, even with singleton lists, and $46,57$
are unit. The $c-1$ cut cells advance from first-first to
last-last with one index increasing by one at each step:
coordinatewise order follows by crossing, and both index ranges
are exhausted in exactly $c-2$ steps.

## 2. Local rules independent of populations

Put $p=D^2-1$ and $\delta=1-d^2$. The induced diameters
$12,45,67$ give $D\le2/\sqrt3$: in each projective direction
gap $\theta$, exchange the heads of the two diameter vectors
so $2D\cos(\theta/2)\le2$, and sum the three gaps. All four
cross lengths of $12,67$ are low, giving $D\le\sqrt2\,d$ by
the midpoint identity. In particular $D^2<1+d^2$.

We use the following specific local facts of
[2304 §§2–4](https://github.com/blakestone-x/math/blob/6f357d49cd0f73811ca39e4a99819866fdbeaf82/Erdos-132-convex-lattice/n19-diameter-four-tree-edge-high-hull-weak-with-cuts-2304/theorem.md).
We detail the interfaces since neither a bound on $c,s$ nor the
minimum-gap hypothesis may be imported into the present proof.

* The vacant trapezoid $5,6,4,7$ has equal diagonals $D$, unit
  legs $46,57$, and actual opposite unit junctions $A,B$ with
  $AB\le d$. The calculation of 2304 §2, (3)–(4), gives
  $\delta<2p/3$ and $d>2-D$. When $c=2$ the occupied trapezoid
  $6,2,7,1$ would have equal legs $d$ if both $16,27$ tied.
  Its junctions are then the two cut endpoints, separation one,
  forcing $\delta>4(p+\delta)/9$ by the same identity. Thus at
  most one of those two legs ties. These comparisons require
  only the displayed scale and the two actual pairs of junctions
  in the respective uses.
* At any pin the high targets in $H$ form a consecutive block
  (listed below). A target in $H$ at $d$ must immediately flank
  the block. At an **inactive** pin only, one may also skip
  $0$ when it is such a flank, testing the next position as well.
  For pairs within $H$ apply this in both directions. Indeed the
  visibility and exterior tests of 2304 §3 use only $D^2<1+d^2$,
  (1), the opposite witnesses for $56,47$ and the four arm sides,
  and a common cut partner for consecutive sites on a cut list.
  All are present here. All vertices are visible at scale $D$
  and all but possibly $0$ at scale one. The acute scan starts at
  a diameter for an active pin, a unit otherwise. Even for exterior
  pins the ends of facing sides are strictly too near, so the
  remaining order is the polygon order. No estimate here spends
  an extra skip merely because a list has more than one site.
* At an active $v$ use its unit rays in order from its successor
  towards its predecessor in the angle of $H$. Distance to the
  successor increases strictly along the list, distance to the
  predecessor decreases strictly. By 2304 §3 the extensions just
  before and after the diameter block come first and last,
  respectively; between them come the double with the predecessor,
  $S_v$, and the double with the successor, omitting absences.
  In particular two entries within $d$ of a target force every
  intermediate entry strictly within $d$, since the $d$-disk
  clips the unit circle by a short arc. The angle and extension
  tests hold here: at either extension the relevant neighbor
  of $v$ is a diameter mate of that extension or is its cut
  partner in the first or last cell. This can also be read
  from the tables below.
* Inside $E$ only $AB$ can tie. To specify the use of 2304 §4:
  the neighboring seam-junction distances are $<2-D<d$ by its
  (7) applied to consecutive triples of retained path edges.
  Its terminal comparison uses the actual arm pairs
  $(X_e,Y_e)$ on $12$ and the actual double pair $(A,B)$ on
  $54$, all in the same strict polygon order and with the same
  unit contacts as here. $Y_e$ precedes every single at $2$
  because it sees $X_e$ at one and these singles see $X_e$
  below one. This is true also when a list is a singleton.
  Thus the signed argument there gives $TJ<d$ for every seam
  junction and every $T\in E$. It uses (1) and the listed local
  arms, not a minimum bound on any two sites. On each retained
  unit arc the singles are strictly bracketed by the seam
  junction, ordinary double or actual cut arm on each side as
  appropriate. All these bounds are within $d$ of $T$ (allow
  distance zero to $T$ itself). Short-arc clipping excludes any
  tie in $E$ involving a single.

For explicit bookkeeping here are the blocks in $H$ at active
pins. Within entries the order is cyclic.
$$
\begin{array}{c|ccc}
v\backslash r&2&3&4\\\hline
0&24&135&24\\
1&X_e2&X_e20&X_e24\\
2&Y_e1035&Y_e13&Y_e130\\
3&24&204&24\\
4&0356&356&13056\\
5&247&047&47\\
6&47Y_f&47Y_f&47Y_f\\
7&56X_f&56X_f&56X_f
\end{array}
$$
At a cut pin the block is its opposite cut interval, extended
by the relevant arms. At an $E$ pin the block is its support
or pair of supports. The unit lists at the active pins are
$$
\begin{array}{c|ccc}
v\backslash r&2&3&4\\\hline
0&4&1\,5&2\\
1&X_e S_1&X_e S_1\,0&X_e S_1\,4\\
2&Y_e S_2\,5&Y_e S_2&Y_e S_2\,0\\
3&S_3&S_3&S_3\\
4&0\,S_4 B6&S_4 B6&1\,S_4 B6\\
5&2\,S_5 A7&0\,S_5 A7&S_5 A7\\
6&4A S_6 Y_f&4A S_6 Y_f&4A S_6 Y_f\\
7&5B S_7 X_f&5B S_7 X_f&5B S_7 X_f
\end{array}
$$
Here each $S_v$ denotes the full list, possibly empty.

## 3. The cut strip and the block count

Count only pairs of length $d$. First take the strip between
$(6,X,2)$ and $(7,Y,1)$. It contributes at most $c-1$. For
$c=2$ this is the two-leg exclusion above. For $c>2$, as in
[2298 §3](../two-four-vertex-diameter-paths-no-seams-with-cuts-all-orders-2298/theorem.md),
neither leg $16,27$ can tie: the two active flank tests would
require both lists singleton. At the first end the only possible
active-to-cut ties are $6Y_2,7X_2$ using position indices if
present. At the cut end the former requires $Y_2$ adjacent by
a cut to $X_f$ and the latter requires $X_2$ adjacent by a cut
to $Y_f$. They require incompatible first steps. The same
argument at the last end allows at most one tie there. A
cut-to-cut noncut cell must flank a cut interval in both
coordinates. Its two neighboring cut cells are comparable,
differ by one in each coordinate and force the staircase
through the other corner of that unit square. These vacancies
inject into turns, of which there are at most $c-3$. No test
within the strip skips past $0$: it is on neither closed list.
Thus the bound follows even for one singleton list.

We next account for all remaining pairs **except** those internal
to $E$, already bounded by one. Before treating the singles, the
following table gives all possible remaining pairs by flanks alone:
$$
\begin{array}{c|l}
 \text{all }r& 4X_f,\ 5Y_f,\ X_f A,\ Y_f B,\ 3X_e,\ 3A\\ \hline
 r=2\ \text{additional}&0X_e,\ 14,\ 26,\ 2B,\ 37\\
 r=3\ \text{additional}&06,\ 0Y_e,\ 0B,\ 14,\ 25,\ 2B,\ 37\\
 r=4\ \text{additional}&07,\ 0A,\ 25,\ 2B,\ 4Y_e
\end{array}
$$
To read it, use mutual immediate flanks for two actives.
Outside the strip a cut pin can reach only the neighbor just
beyond its opposite arm, with the extra skip if that neighbor
is $0$. Thus $X_f$ can reach $4$, $Y_f$ can reach $5$,
$X_e$ can reach the successor of $1$ (also $3$ if that
successor is $0$), and $Y_e$ similarly uses the successor of
$2$; impose the active flank in return. At $A$ use the
predecessor of $5$ and successor of $6$, at $B$ the predecessor
of $4$ and successor of $7$, again permitting the extra skip.
If $f=e$ the two end tests still refer to different neighbors.

Delete $4X_f,5Y_f$: the lists at $6,7$ put $A,B$ respectively
after $4,5$ and within $d$ of the respective successors
$X_f,Y_f$. Delete $26$ for $r=2$ and $06$ for $r=3$: in
the list at $4$, $B$ precedes $6$ and is within $d$ of the
respective predecessor $2,0$. Likewise delete $37$ for
$r=2,3$ and $07$ for $r=4$ via $A$ before $7$ in the list at
$5$, with predecessor $3,3,0$ respectively. Finally delete
$2B$ for $r=3,4$: in the list at $7$, $B$ lies strictly
between $5$ and $X_f$, both within $d$ of $2$ in these rows.

Assign the residue to seven columns, allowing also two unassigned
pairs per row:
$$
\begin{array}{c|ccccccc|c}
 r\backslash v&1&2&3&4&5&6&7&\text{unassigned}\\ \hline
 2&0X_e&-&-&2B&3A&X_f A&Y_f B&14,\ 3X_e\\
 3&3X_e&0Y_e&-&0B&3A&X_f A&Y_f B&14,\ 25\\
 4&3X_e&4Y_e&-&-&0A&X_f A&Y_f B&25,\ 3A
\end{array}
$$
Each displayed column pair is a **fallback**: it can tie only
if $S_v$ is empty. In columns $1,2$ the indicated arm precedes
$S_v$ and the target is the successor. In columns $4,5$ the
double follows $S_v$ and the target is the predecessor. In
columns $6,7$ the double precedes $S_v$ and the target is the
successor. A single in the column sees that target within $d$,
so strict monotonicity excludes the fallback. In particular
the occupied and vacant jump allowances are not used twice.

Now include all single-to-$H$ ties in their own columns. In a
nonempty column $v$ the only targets are its two neighbors in
$H$, except that at $v=r-1,r+1$ the single may also look past
$0$ to the other extreme of the fan. Each immediate target
gives at most one tie by strict monotonicity. The extra target
gives at most $\min(2,s_v)$ ties by circle intersection. Thus
each column costs at most $1+s_v$, with possible excess **one**
only at each of the two extremes and only for $s_v=1,2$.
In either excess case some single there must tie both $0$
and the opposite extreme: both immediate targets must be used
and **every** single must tie the extra target.

If at most one column exceeds its budget, adding the strip,
inside-$E$ count, columns, excess and unassigned pairs gives
$$
                   \mu(d)\le(c-1)+1+(7+s)+1+2=n.
$$
Even two excesses would require **both** unassigned pairs
to tie for $\mu(d)>n$. This last joint requirement is crucial.

## 4. An active obstruction to simultaneous excess

Suppose there are two excesses and both unassigned pairs tie.
Let $P=r$, $L=0$ and let $U,V$ be the extremes $r-1,r+1$,
in either order. There are actual singles $Z,T$ with
$$
                ZU=TV=1,\qquad ZL=ZV=TL=TU=d.                \tag{2}
$$
There is also an active point $M$ such that, choosing the order
of the extremes appropriately,
$$
                MV=D,\qquad ML=1,\qquad MU=d .               \tag{3}
$$
Indeed the following are literal pairs from the diameter run,
switches and unassigned column, respectively:
$$
\begin{array}{c|ccc|ccc}
r&U&V&M&MV&ML&MU\\\hline
2&1&3&4&43&40&41\\
3&4&2&1&12&10&14\\
4&5&3&2&23&20&25
\end{array}
$$

We recall the equal-angle step of 2304 §5, before its use of
minimum separation. Write $\alpha,\beta$ for the successive
angles at $P$ between $U,L,V$, so
$0<\alpha+\beta<\pi/3$ by $UV<1$. From (2) the rays $PZ,PT$
bisect the gaps $L,V$ and $U,L$ respectively; the opposite
directions would give distances greater than $D$. Put $x=PZ$,
$y=PT$. From $ZU=1$ and $x\le1$, with $\theta=\alpha+\beta/2$,
$$
 x^2-2D\cos\theta\,x+p=0,\qquad
 x=\frac{p}{D\cos\theta+\sqrt{1-D^2\sin^2\theta}} .
$$
Indeed $\cos\theta>1-1/(2D^2)>D/2$ from $1<D\le2/\sqrt3$,
so the quadratic is negative at one. The formula increases
strictly with $\theta$ in this range; for $y$ interchange
$\alpha,\beta$. By subtracting squares,
$$
 \delta=4Dx\sin((\alpha+\beta)/2)\sin(\alpha/2)
       =4Dy\sin((\alpha+\beta)/2)\sin(\beta/2).
$$
If $\alpha>\beta$ then $x>y$ and the first product is larger;
similarly for the reverse. Thus $\alpha=\beta=u<\pi/6$.

We now use (3) instead of a lower bound on $ZT$. With
$\theta=3u/2<\pi/4$, the denominator in $x$ exceeds
$1/\sqrt2+1/\sqrt3>1$, so $x<p$. Also $2D\sin u=UV<1$.
Consequently
$$
        x<p<2p\cos(u/2)/D
               <2D\cos(u/2)(1-4\sin^2 u).
$$
This implies the strict ratio
$$
 R:=\frac{\delta}{p}
   =\frac{4D\sin u\sin(u/2)}{2D\cos(3u/2)-x}
   <\frac{1}{1+2\cos u}.                                    \tag{4}
$$
Indeed $(1+2\cos u)\sin(u/2)=\sin(3u/2)$, and
$\cos(3u/2)-2\sin u\sin(3u/2)=\cos(u/2)(1-4\sin^2 u)$.

Set $P$ at the origin, $L=(D,0)$, and choose $U,V$ at polar
angles $-u,+u$. Write $M=(a,b)$. Subtracting squares in (3)
gives
$$
     4D(1-\cos u)a=p-\delta,\qquad
                -4D\sin u\, b=p+\delta .
$$
Thus $a>0>b$ and the polar angle of $M$ is $-\psi$ with
$0<\psi<\pi/2$. But (4) yields
$$
 \tan\psi=\frac{1+R}{1-R}\tan(u/2)
       <\frac{1+\cos u}{\cos u}\tan(u/2)=\tan u.
$$
Hence $MV=PV=D$ forces
$PM=2D\cos(u+\psi)>D$ since $u+\psi<2u<\pi/3$.
This is impossible. The last simultaneous excess is excluded,
proving the theorem. $\square$

The argument is analytic. For a finite diagnostic of the tables,
fallback tests and terminal implication run **python3 -IB verify.py**
with assertions and compare [replay.txt](replay.txt). No order
cutoff is inferred from this diagnostic. The linked local geometry
was checked at
[commit 6f357d4](https://github.com/blakestone-x/math/tree/6f357d49cd0f73811ca39e4a99819866fdbeaf82/Erdos-132-convex-lattice).
