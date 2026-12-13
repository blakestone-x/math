# Weak-gap order-nineteen forests: arbitrarily arranged single-edge components

**Theorem.** Let nineteen distinct planar points have a diameter
graph that is a forest with $h\ge3$ nontrivial components. At least
one is a tree of graph diameter at least four edges. Each other
component with an edge is either such a tree or a single edge
$K_2$. Normalize the largest two distinct distances to $D>1$ and
one, respectively. Assume

* no two diameter isolates are at unit distance;
* the minimum distance satisfies
  $m\ge\sqrt{D^2-1/4}-\sqrt3/2$.

Then two distinct distances each occur on at most nineteen unordered
pairs.

There is no restriction on the hull or on the cyclic arrangement
of these components. We extend the
[separated-edge argument](../n19-weak-no-cut-long-component-forests-with-isolated-edges-2311/theorem.md)
by four local tests at blocks of consecutive single edges. No
two-edge or three-edge tree is included.

## 1. A group inequality

Suppose the conclusion fails. The diameter is rare by acyclicity;
every smaller distance has at least twenty pairs. As in
[2309 §2](../three-diameter-one-selected-full-jump-obstruction-2309/theorem.md),
there are nine distances, with consecutive ratios through one
at most two:
$$
    0<\lambda_1<\cdots<\lambda_7<\lambda_8=1<D,\qquad
    \lambda_{i+1}\le 2\lambda_i\quad(1\le i\le7).
$$
Distances below one are called low; they are at least $1/128$.

Use the original counts and terminal budgets in
[2311](../n19-weak-no-cut-long-component-forests-with-isolated-edges-2311/theorem.md).
We recall the interface, as the presence of consecutive $K_2$'s
changes the grouping but not those counts. The cyclic rolling
diameter list modulo the coordinate exchange has one block per
component, with a simultaneous jump between blocks. A jump has
two possible crossed unit marks, and two ordinary sides between
corresponding ends. Write $j_J$ for the number of these sides
selected by an actual isolate with unit contacts to both ends,
and $b_J$ for the number of missing crossed marks. All ordinary
sides are low: with $h\ge3$ two components meet only once. Every
pair of mates at a pivot is also low by crossing against a diameter
of a different component. By the disk visibility and weak-gap
argument in 2311, each isolate has at most two active unit neighbors;
each double selects one ordinary side, at most once per side. These
facts do not need the separation of the single edges.

Suppression of the $u$ intermediate mates in fans describes each
long tree by a longest path. The original list repeats the single
advances within a fan. Write $b$ for missing internal marks at
changes of single-advance type, $\ell$ for the number of long
trees, $a$ for the number of active sites and $i$ for isolates
without unit support. Each long tree of graph diameter $t$ gives
$t-2$ possible internal marks; single edges give none. Thus the
original active unit count is $a-u-\ell-b-\sum b_J$. Adding the
isolate contribution $19-a-i+\sum j_J$ gives
$$
               \sum_J(j_J-b_J)\ge\ell+u+b+i+1 .                 \tag{1}
$$
At each long end let $c=u_e+b_e$, with $u_e$ the insertion count
at its terminal pivot and $b_e$ the missing-mark indicator at the
first change inwards. These budgets sum to at most $u+b$, even
at $t=4$ where the two internal positions are still different.
By 2309 §2, a full jump ($b_J=0$) with a selection incident to
this end forces $c\ge1$: budget zero gives a degree-two terminal
pivot with the first three-edge chord marked. The tested literal
third edge is allowed to use an intermediate leaf.

Separate the jumps into $\ell$ groups, one from each long block
to the next, with $k$ intervening $K_2$ components and $k+1$
jumps. This includes a group from a long tree to its other end
when it is the sole long tree. Write $C$ for the two end budgets
of a group added together. We prove
$$
             \sum_{J\ \text{in group}}(j_J-b_J)\le1+C.         \tag{2}
$$
For $k=0,1$ use the single and paired groups of 2311. The
arguments there involve only that group: the two long blocks in a
paired group are different since $h\ge3$, and the six auxiliary
sites are selected on the original set. No separation is required
away from the group. For $k\ge2$ a necessary count is
$$
          \sum_{J\ \text{in group}} j_J
              \le 14-2k-u_{\rm left}-u_{\rm right},             \tag{3}
$$
since a long block contributes at least five retained vertices,
the $k$ edge blocks another $2k$, and the two insertion sets
are disjoint. Consequently $k\le7$ and $k=7$ cannot violate
(2). We give the tests for $2\le k\le6$.

## 2. The local picture and rules

For two consecutive jumps of the group write the three oriented
diameters as
$$
             (Z,T),\quad(W,R),\quad(N,S).
$$
The middle one is a $K_2$. The cyclic order up to reversal is
$W,N,T,R,S,Z$. The three diameters belong to distinct components.
All four pairs between the two outer edges are low. For $h>3$
their blocks are not adjacent; for $h=3$ and $k\ge2$ there are
two single edges and one long tree, so one of the outer edges
is terminal in the long tree. Its other terminal edge, used at
the third jump, is disjoint from this one, even before any extra
leaves. Thus no possible mark at that third jump has both ends
among the two measured outer edges.

There are at least $k+2$ induced disjoint diameters available
including these three: take all $k$ edges and both terminal
edges of one long tree, choosing a long tree represented among
the three when applicable. If the two outer edges were both from
long trees there would be only one intervening single edge, which
is not this case. Terminal edges of a tree with $t\ge4$ are
induced since no path edge joins them. Directions of disjoint
diameters follow their cyclic order modulo $\pi$: with the
first ends followed by the corresponding other ends in the same
order, crossing chords oriented from first ends to other ends
have positive cross product for each increasing pair. The two
measured gaps are consecutive in this direction list, with no
other chosen edge inside either gap. The projective gaps sum
to $\pi$, and each is at least $2\psi$, where
$\psi=\arccos(1/D)=\arctan\sqrt p$ and $p=D^2-1$, by exchanging
heads (the two resulting lengths are at most one). Thus
$$
 p\le\tan^2(\pi/(2k+4)),\qquad
 \begin{array}{c|c}
 k\ge2 &p\le 3-2\sqrt2<.172\\
 k\ge3 &p\le 1-2/\sqrt5<.106\\
 k\ge4 &p\le 7-4\sqrt3<.072 .
 \end{array}                                                    \tag{4}
$$

Use letters $F,A,B$ for a jump with respectively zero, one or
two missing marks, and subscript it by its selection count.
The following are exclusions up to reading the group in either
direction.

* **FH.** An $F_2$ cannot be adjacent to a jump having a mark.
* **HF.** An $A_2$ cannot be adjacent to a full jump.
* **FF.** For $k\ge3$, two consecutive full jumps have no
  selections.
* **LAST.** For $k\ge4$, suppose the right jump $WR\to NS$
  is full and selected on at least one side. If the left jump
  selects $WZ$, then $RZ$ cannot be low. Apply also after
  interchanging both rows. The claim concerns the crossed leg
  joining the **outer** selected endpoint $Z$ to $R$.

These rules use the geometry and interval proof in §§3–4 below.
A further test uses [2291 Theorem 1](../six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md).
If the two jumps have at least three selections in total, any
jump with two selections must lack both marks, **unless** the
triple of edges touches a long end with at least three insertions
at that end. Indeed name the six letters in cyclic order
$Z,W,N,T,R,S$. When $ZW,TR,WN$ are selected use these roles
in this order in 2291, forbidding $ZR,TW$. For $ZW,TR,RS$
start at $T$ instead. Reverse to start at $N$ or $S$ when
the right jump is double-selected. The three measured doubles
have only their stated contacts and are mutually low. Of the
ten sites outside the nine measured, the only forbidden diameter
mates of letters are at most one more retained mate and $u_e$
insertions if a long end is present; if $u_e\le2$ this leaves
even seven eligible sites. They are low to the measured doubles
by exact contacts and no cuts. Thus the six required auxiliaries
are available. In particular there is no exception in an entirely
single-edge triple.

## 3. Geometry for the four exclusions

All coordinate choices below are determined by the indicated
lengths and order. Write $J$ for a positive quarter-turn and
$L(x)=\sqrt{1-x^2/4}$. The code uses **S0** for the point $S$.

### FH, FF and LAST

Put the full jump on the right, with $WS=NR=1$. This is
possible by reversal for FH, and by taking the selected jump
as the right one for FF. Swapping coordinates in the rolling
list is a cyclic half-period exchange. With
$x=WN,\ y=RS,\ h=L(x-y),\ a=(x+y)/2$, we have
$$
     W,N=(\mp x/2,0),\qquad R,S=(\pm y/2,h),\qquad p=xy.
$$
As in 2309, a selected $WN$ gives $X=(0,L(x))$ and a selected
$RS$ gives $X=(0,h-L(y))$. Opposite contacts $XR=XS$ or
$XW=XN$ respectively are low.

For **FH** assume $RZ=1$ by swapping rows if necessary; both
right sides are selected, giving the first $X$ and the other
point $Y=(0,h-L(y))$. For **FF** take $WN$ selected, with
point $X$, and both $RZ=WT=1$. In both cases write $z=WZ$,
$w=p/z\le RT\le1$ by Ptolemy on $Z,W,T,R$. Then
$$
 \begin{aligned}
 E&=\frac{(z+w)(R-W)/2+L(z-w)J(R-W)}{D^2},\\
 Z&=W+zE .
 \end{aligned}
$$
Indeed $E$ is a unit vector with $(R-W)\cdot E=(z+w)/2$ by
$RZ=1$, and the positive sign follows from the orientation
of $W,R,Z$. For FF the left trapezoid gives $w=RT$ and
$T=R-wE$. The two half-gaps have sines $a/D,(z+w)/(2D)$
and cosines $h/D,L(z-w)/D$ respectively. This follows by
subtracting the similarly oriented diameter vectors (norms
of their differences are $x+y$ and $z+w$). Their sum is at
most $\pi/2-3\psi$ by the other three or more gaps. Taking
cosines gives the additional FF gate
$$
            D\big(hL(z-w)-a(z+w)/2\big)
                    \ge \sqrt p(3-p).                         \tag{5}
$$

For **LAST** write $Y$ for the double on $WZ$ and $c=WZ$.
Here $RZ<1$. The angle $\gamma=\angle RWZ$ satisfies
$$
  \cos\gamma\ge (p+c^2)/(2Dc)>c/2,
$$
since $p>(D-1)c^2$. The ray $WZ$ is counterclockwise from
$WR$. At $W$, the ray $WY$ is clockwise from $WZ$ by
$\arccos(c/2)$: the other choice makes angle more than
$\pi/3$ with $WR$ (the sum is below $\pi$), impossible
since $RY<1$. So $WY$ is strictly clockwise from $WR$ by
an angle below $\pi/3$. Its unit chord $z$ is in $[0,1]$.
Put
$$
 \begin{aligned}
 E&=((1-z^2/2)(R-W)-zL(z)J(R-W))/D,\\
 Y&=W+E,\qquad Z=W+(c^2/2)E+cL(c)JE.
 \end{aligned}
$$
The primary squared slots include
$RY^2=(D-1)^2+Dz^2$, $NY^2=1+x^2-2xE_x$ and
$SY^2=y^2+RY^2+2y(E_x-a)$. Test each of the two choices
for $X$ separately. This chart needs only the left endpoint
$Z$ besides the full right jump and the two doubles.

### HF

Use cyclic letters $B,P,K,F,Q,O$ with diameters $BF,PQ,KO$.
Here $PQ$ is the single edge. Put the double-selected half-marked
jump on the left, full jump on the right. By exchanging both
rows take $BQ=1$, $PF$ low. Let $X,Y$ select $BP,FQ$.
Use the primary chart of
[1832, Coordinates](../three-diameter-three-junction-mark-obstruction-1832/theorem.md)
with $a=BP,b=FQ,u=p/(ab)\in(0,1]$ by Ptolemy:
$$
 \begin{aligned}
 i&=(a-ub)/2,\quad j=(b-ua)/2,\quad
 g=\sqrt{1-i^2},\quad q=\sqrt{1-j^2},\\
 Q&=(0,0),\quad B=(1,0),\quad P=(1-ai,ag),\quad F=(bj,bq).
 \end{aligned}
$$
For $X$, put $t=(a/2+i)/(L(a)+g)$ and $M=(1+t^2)/4$.
Then
$$
 X=((ub)^2 M/2,\ (ub/2)(L(a)+at/2)),\qquad QX^2=(ub)^2 M.
$$
Exchange $a,b$ and reflect about first coordinate $1/2$ for
$Y$. These are the left intersections on oriented sides
$BP,FQ$: the six induced endpoints each have a mate violating
only their own disk among the six, and their unit intersection
has interior as above, so the contacts follow the same order
as in 1832. The formulas also give
$PF^2=1-2ab(gq-ij-u)$ and $XY^2=1-2X\cdot(Y-B)$.
For $r=PK,w=p/r=QO$ the full right jump gives
$$
 E=((r+w)(Q-P)/2-L(r-w)J(Q-P))/D^2,\qquad
 K=P+rE,\qquad O=Q-wE ,
$$
as in FF with the negative sign since $P,K,Q$ turn positively.

## 4. Exact interval replay

Use the ordered-chain and population filters of
[2309 §1](../three-diameter-one-selected-full-jump-obstruction-2309/theorem.md)
in [turns.cpp](turns.cpp). Here is the precise substitution.
The primary domains are $[1/128,1]^3$ in FH and FF for
$x,y,z$, and $[1/128,1]^2\times[0,1]$ for $a,b,u$ in HF
or $x,y,z$ in LAST. Apply (4) via its outward rational upper
bounds $.172$ in FH,HF, $.106$ in FF, $.072$ in LAST.
Apply (5) in FF. Intersect $w$ with $[0,1]$ in FH and
$[1/128,1]$ in FF and HF. Use closed intervals throughout.

The squared low slots are listed by their pair labels:
$$
\begin{array}{c|l}
 {\rm FH}& WN,RS,XY,WY,XR,WZ,ZN,ZS,ZX,ZY\\
 {\rm FF}& WN,RS,WZ,XR,XZ,XT,ZN,ZS,TN,TS,RT\\
 {\rm HF}& BP,FQ,QX,FX,BY,PY,PF,XY;\
                 PK,QO,XK,YK,XO,YO,BK,BO,FK,FO\\
 {\rm LAST}& WN,RS,RY,XR\ \text{or}\ XW,XY,YN,YS;\
                    WZ,ZN,ZS,ZX,ZR .
\end{array}
$$
In HF and LAST, after the semicolon are the slots added with
the final parameter $r$ or $c$ respectively. For the other two
tests there is no further parameter. All slots really are low
by the assumed marks and selections, the active cross-pair
rule in §2 and the absence of unit pairs between isolates.

Reject a low square missing $[1/16384,1]$, or any forced
increasing chain of eight low ranks. Strictly separated
intervals enforce links, and a squared ratio strictly above
$4^j$ enforces at least $j+1$ rank steps. The population
test extracts strictly disjoint low intervals greedily in
order of upper endpoint as in 2309. With seven known lows,
together with one and $D^2$, any auxiliary point is determined
up to two circle choices by its squared distances to the first
two anchors. Test the other measured distances for membership
in the known list. With six known lows, at most one low rank
is missing. Use all cyclic anchor pairs with known distances,
or for two missing distances intersect their perpendicular
bisector with the known circle of the remaining anchor.
All forced missing slots of that point must admit a common
squared value. Allow a further one point for a circumcenter
when all three are missing. As in 2309, an enclosing rectangle
of diagonal strictly below $1/128$ can merge boxes since it
has capacity one. All auxiliary distances are allowed the full
palette, including **both** upper ranks. Coordinates may be
clipped to $[-2,2]$ since $W$ in the first frame has first
coordinate in $[-1/2,0]$, and $Q=0$ in HF, with $D<\sqrt2$.
No population restriction is used with fewer known lows.

The anchor triples are $X,Y,Z$ in FH and LAST, $X,T,Z$ in FF,
and $X,Y,K$ in HF. The other measured sites are $W,N,R,S$
in the first three cases and $P,B,F,Q,O$ in HF. Consequently
the population threshold **need** is twelve except in HF
where it is eleven. All remaining sites count, even omitted
leaves or other active endpoints.

Bisect each primary axis per level from depth zero, stopping
by depths 15,14,12,15 in FH,FF,HF,LAST respectively. From
depth $d\ge6$ in HF, $d\ge7$ in LAST, also try the full
$[1/128,1]$ for the extra chord with $d+1$ bisections,
checking low constraints on the way and population at the
end. Reject by this extension only if every trial closes.
FH and FF start the population test at depth eight. Defer
the six-known case until depth ten. As in 2309 the verifier
uses outward integer intervals with unit $2^{-34}$, signed
128-bit products and exact floor-root correction of floating
seeds. Run GCC C++20 with assertions and Python 3 without
optimization:
```sh
g++ -std=c++20 -O3 turns.cpp -o turns
./turns | diff -u replay.txt -
python3 -B verify.py | diff -u ledger.txt -
```
The [interval replay](replay.txt) has zero open leaves in
all five runs, including both LAST modes.

## 5. Group ledger

The [short enumeration](verify.py) uses nine states $(j,b_J)$
per jump. It tries words of $k+1$ states within (3), initially
omitting the insertion correction, applying FF, FH and HF
to each adjacent pair. It rejects a forbidden triple of
selections from §2 on an internal pair. At the two end pairs
such a violation instead requires at least three insertions
there. Impose these corrections in (3) and use as each end's
lower budget the maximum, not sum, of this requirement and
the 2309 requirement of one for a selected full end jump.
Keep a word only if its net is at least two plus these
lower budgets. In particular this cannot lose a violation
of (2). The two end pairs may overlap in a jump for $k=2$;
their insertion and terminal charges concern distinct pivots,
not that shared jump.

The [ledger](ledger.txt) leaves only four words, all at $k=4$:
$$
\begin{array}{ccccc}
 A_1&F_1&A_1&F_1&A_1\\
 A_1&F_1&A_1&F_1&B_2\\
 A_1&F_1&B_2&F_1&A_1\\
 B_2&F_1&A_1&F_1&A_1 .
\end{array}
$$
Choose a selected side of the middle jump. At least one crossed
leg is low, and its endpoint on the selected side belongs to
one of the two adjacent edge blocks. Take that endpoint as
$Z$, the other selected endpoint as $W$; the mate $R$ of
$W$ has $RZ$ low. Read across $WR$ to the next jump (reversing
if necessary), one of the two $F_1$ entries. By LAST this is
impossible. Thus (2) holds for every group. Summing it gives
at most $\ell+u+b$ in (1), a contradiction. $\square$
