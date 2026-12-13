# A five-witness threshold for three diameter junctions

Call a distance **low** if it is below one. Let a finite set of
distinct planar sites have diameter $D>1$, all smaller distances
at most one, and every low distance in a list
$$
       0<\lambda_1<\cdots<\lambda_7<\lambda_8=1,\qquad
       \lambda_{j+1}\le 2\lambda_j\quad(1\le j\le7).
$$
Only positive distances between distinct sites are considered; the
list entries need not all occur. Take six sites $B,P,K,F,Q,O$
in cyclic order satisfying
$$
                 BF=PQ=KO=D,\qquad BP,FQ,PK<1 .
$$
Other diameters among these six are allowed. Require three
further sites $X,Y,W$, mutually low and at distance at most
one from each of the six letters, with **exact** unit contacts
among those letters given by
$$
                 X:B,P;\qquad Y:F,Q;\qquad W:P,K .
$$

**Theorem.** Suppose there are at least five further sites
(fourteen sites in all, or more). If $D\le6/5$ **or** both
$BQ,PF\le1$, neither $BQ$ nor $PF$ can be one.
There are no additional restrictions on those five sites.
Their distances to one another, to the three measured sites
and to the six letters can even be diameters.

Four further sites do not suffice, even if the three displayed
diameters are the **only** diameters, the seven sites outside
the letters are mutually low, and each of these seven lies
within one of every letter.

Thus for an **induced** matching on the six letters there is
no scale restriction. The same applies to a noninduced matching
if both tested cross distances are at most one. If one tested
cross distance is $D$ and the other is one, the obstruction at
$D\le6/5$ needs **no** further sites at all beyond the original
nine. The scale hypothesis in this last case cannot simply be
dropped, even with the five further sites (§6). We do not
assert that $6/5$ is the best possible endpoint.

This is a local obstruction, not a solution to the full planar
rare-distance problem. The ring examples use the side-junction
idea of K. Vesztergombi, [*On large distances in planar sets*](https://doi.org/10.1016/0012-365X%2887%2990027-6),
Discrete Mathematics 67 (1987), 191–198; compare the first two
layers in [2089](../top-three-rank-obstruction-2089/theorem.md).
In particular §6 uses that odd-order construction at seven.
We make no priority claim. The proof uses the chart of
[1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md)
and its noninduced extension in
[1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md).
The two important changes in the population test are allowing
the two high labels at **every** auxiliary incidence and enclosing
the unknown circumcenter together with the other possible positions.

## 1. A thirteen-site construction

Let $r=(\sqrt{33}-3)/6$, so $r^2+r=2/3$ and
$.457<r<.458$. Take the origin and two regular hexagons
$$
 A_k=\frac{1}{\sqrt3}(\cos(k\pi/3),\sin(k\pi/3)),\qquad
 Z_k=r(\cos(k\pi/3+\pi/6),\sin(k\pi/3+\pi/6))
 \qquad(0\le k<6).
$$
The outer squared distances are $1/3,1,4/3$ at offsets one,
two and three. The corresponding inner values are
$r^2,3r^2,4r^2$. Center distances square to $1/3,r^2$.
Between rings the cosine law gives
$$
         1/3+r^2+\{-r,0,r\}=\{1-2r,1-r,1\}.
$$
Thus the only diameters are opposite outer pairs and
$D=2/\sqrt3$. Each $Z_j$ is at one from exactly
$A_{j+3},A_{j+4}$, using indices modulo six. Set
$$
 (B,P,K,F,Q,O)=(A_0,A_1,A_2,A_3,A_4,A_5),\qquad
 (X,Y,W)=(Z_3,Z_0,Z_4).
$$
Both $BQ$ and $PF$ are one; $BP,FQ,PK$ are outer sides.
The four other sites are $Z_1,Z_2,Z_5$ and the origin.
All seven nonletters are mutually low since $2r<1$.

An admissible list, written in **squares**, is
$$
     1-2r,\quad r^2,\quad 1/4,\quad 1/3,\quad
     1-r,\quad 3r^2,\quad 4r^2,\quad 1 .
$$
It is strictly increasing and successive ratios are less
than four by $.457<r<.458$ and $r^2=2/3-r$.
The unused entry is $1/4$, i.e. length $1/2$. In this order
and then the diameter, the pair counts are
$12,12,0,12,12,6,3,18,3$. The exact
[checker](example.py) uses the basis $A_0,A_1$ with squared
norm $(x^2+xy+y^2)/3$ and the relation for $r^2$.

## 2. Five cases and a six-parameter chart

Suppose a forbidden unit occurs. Use the direct reading if
$BQ=1$; otherwise swap $B,P$ and $F,Q$ simultaneously and
reverse the orientation. The table uses the names **after**
this change. In all rows $BQ=1$, the supports of $X,Y$
are unchanged as unordered pairs, and $BP,FQ$ are low.
Extra diameters among the letters are permitted throughout;
in particular only rows 0–2 are possible for an induced matching.

| Mode | Order | W supports, with low span | PF | u domain |
|---|---|---|---|---|
| 0 FULL | B P K F Q O | P K | 1 | 1 |
| 1 HALF | B P K F Q O | P K | low | [0,1] |
| 2 FRONT | B P O F Q K | B K | low | [0,1] |
| 3 FORK | B P K F Q O | P K | D | [0,2] |
| 4 REFLECTED FORK | B P O F Q K | B K | D | [0,2] |

The letters are strictly exposed by the diameter disks at
their mates. Orient the displayed order counterclockwise.
The intersection of their six unit disks has interior, by
the midpoint of two distinct measured sites. At each measured
point the two prescribed unit constraints are transverse
and the other four are strict. The corresponding arcs thus
have positive length. Each arc is connected and shorter than
a semicircle by the other equal disks' short-arc cuts.
The negative radius normal at a tight point strictly exposes
its center among the letters, by subtracting the squared
distance inequalities. Hence contributing arcs follow the
cyclic letter order and the outward normals turn positively
by less than $\pi$ at a double. The double is the left unit
intersection of its ordered pair. This reasoning does not
require every letter to contribute an arc.

Set $a=BP,b=FQ,u=(D^2-1)/(ab),w=XW$. For $PF\le1$,
Ptolemy on $BPFQ$ gives $D^2\le ab+1$. In FULL,
reflection across the perpendicular bisector of $BP$
interchanges $F,Q$ since their distances to the base ends
are interchanged and both are on the same side. This
isosceles trapezoid is cyclic, so $u=1$.
Write
$$
 Q=(0,0),\quad B=(1,0),\quad
 i=(a-ub)/2,\quad j=(b-ua)/2,\quad
 g=\sqrt{1-i^2},\quad k=\sqrt{1-j^2}.
$$
Subtracting the squared distances gives
$$
 P=(1-ai,ag),\qquad F=(bj,bk),\qquad
 PF^2=1-2ab(gk-ij-u).
$$
In modes 3,4 the last identity with $PF^2=D^2$ gives
$u=2(gk-ij)\le2$ by Cauchy–Schwarz. Thus in every
case $D^2=1+abu\le3$.
In 3,4 only, also impose $25abu\le11$ from $D\le6/5$.
Let $J$ be positive quarter turn and define
$$
 l(t)=\sqrt{1-t^2/4},\qquad
 T(v,t)=(1-t^2/2)v+t l(t)Jv .
$$
The left unit intersection at $BP$ is
$X=(B+P)/2+l(a)J(P-B)/a$. The code uses its rationalization
$$
 h=(a/2+i)/(l(a)+g),\qquad M=(1+h^2)/4,\qquad
 X=((ub)^2M/2,\ (ub/2)(l(a)+ah/2)).
$$
Indeed $g-l(a)=(ub/2)h$ and the denominator is positive.
In particular $QX^2=(ub)^2M$. Exchange $a,b$ and reflect
in the line of abscissa $1/2$ for $Y$.

Put $(U,V,\epsilon)=(P,B,1)$ in 0,1,3 and
$(B,P,-1)$ in 2,4. With $s=UK$ (the parameter named
`r` in the source), the two prescribed short turns give
$$
 W=U+T(X-U,\epsilon w),\qquad
 K=W+T(U-W,\epsilon s).
$$
The first traverses the shared supporting arc, the second
the normal turn at $W$, with both reversed in the reflected
readings. Finally
$$
                 O=K+D T(W-K,z),\qquad -1\le z\le1,
$$
because $OW^2=(D-1)^2+Dz^2<1$. Thus the chart covers
all possible readings. The box ranges for $a,b,w$ are
$[0,1]$, for $u$ as tabulated and for $s$ the interval
$[1/128,1]$ from the ratio hypothesis.

## 3. Measured rank tests

Use squared intervals for these mandatory low slots:
$$
      BP,\ FQ,\ QX,\ FX,\ BY,\ PY,\ XY,\ QW,\ VW,\ FW,\ XW,\ YW .
$$
Also require $PF$ low in 1,2 and duplicate $BP$ in its
slot otherwise. In 3,4 explicitly test interval compatibility
with $u=2(gk-ij)$. The other expanded expressions used are
$$
 XY^2=1-2X\cdot(Y-B),\qquad
 VW^2=1-2aw(l(a)l(w)-aw/4).
$$
These follow from $BX=QY=1$ and the signed rotation formula.
Extend first by $UK,KX,KY$, then by $OW,OX,OY$.
The seven additional slots $KV,KF,KQ,OU,OV,OF,OQ$
can be low, unit **or diameter**. If the squared interval
contains one or intersects the interval for $D^2$,
duplicate $BP$ at the K stage or omit the slot at the O
stage. Otherwise require it low. This relaxation cannot
reject a true realization.

Low intervals must meet $[1/16384,1]$. A strictly smaller
interval forces a strictly smaller rank. If the lower
endpoint of the larger exceeds $4^j$ times the upper endpoint
of the smaller, it forces at least $j+1$ steps of increase.
A walk with seven strict steps, or a propagated rank
difference of at least seven, is impossible. The primary
and O stages use all these tests; the K stage uses only
the new bounds and strict walks. Each trial starts from
the unmodified preceding stage, not from a different
trial's optional assignments.

## 4. Counting five arbitrary sites

No population test is used at all in modes 3 and 4. In the
other modes, at a terminal O trial, sort the measured low
slots by increasing upper endpoint. Greedily keep the first
and then each interval strictly to the right of the preceding
kept one. Eight disjoint intervals are impossible; fewer
than six or a nonpositive first lower endpoint defer testing.
For exactly six, also defer at primary depths below thirteen.

Fix a particular realization in the box. The chosen intervals
represent distinct actual squared low values in that realization.
Call these values together with $1,D^2$ the **known** values.
No auxiliary distance will be required to be low. At seven
selected slots all distances are known. At six slots any
unknown squared distance must be the same remaining low value,
which belongs to $[1/16384,1]$.

Use the anchors $X,W,Y$. For a cyclic reading $A,B',C$
of the anchors let $d=|B'-A|$, $e=(B'-A)/d$. If the
lower bound on any needed $d$ is below $1/256$, defer.

* With known squared distances $s,t$ to $A,B'$ try
  $$
    A+h e\ \pm\sqrt{s-h^2}\,Je,\qquad h=(d^2+s-t)/(2d).
  $$
  In the seven-slot case just use the first reading and
  all nine choices independently for each of $s,t$.
  Check compatibility of the remaining distances to the
  third anchor and the six letters with the known list.
  Each surviving ordered choice and sign determines at
  most one position. If there are fewer than five, reject.
* With six slots, use all eight known choices at each free
  known incidence. When at least two anchor distances are
  known the preceding formula still works; in the second
  or third reading require the remaining anchor distance
  to be missing, since the all-known case is covered by
  the first reading. If only the squared distance $s$ to
  $C$ is known, the other two are equal. Project $C$ onto
  the perpendicular bisector to obtain the choices
  $$
    C-h e\ \pm\sqrt{s-h^2}\,Je,\qquad
    h=(C-(A+B')/2)\cdot e .
  $$
  Require both distances to $A,B'$ missing.
* With all three anchor distances missing the only possible
  site is a circumcenter; distinct collinear anchors permit
  none. In the first reading put $u_0=B'-A,\ v_0=C-A$,
  $L=2(Ju_0)\cdot v_0$. Subtracting squared distances
  gives the candidate
  $$
       A+\frac{|v_0|^2Ju_0-|u_0|^2Jv_0}{L}.
  $$
  If the **whole** closed interval for $L$ lies in
  $[1/64,\infty)$ or $(-\infty,-1/64]$, enclose this
  position with outward interval operations, negating
  both numerator and denominator in the second case.
  Require all three anchor distances missing. Otherwise
  do not divide: simply add one untested position to the
  population bound.

A negative upper radicand excludes that formula choice.
Coordinates may be clipped to $[-2,2]$ because $Q$ is the
origin and $D\le\sqrt3$. With six selected slots, test
all three anchors and all six letters. For distances
forced missing by the formula, or not overlapping **any**
known interval, intersect their squared intervals with
one another and $[1/16384,1]$. An empty intersection
excludes the choice.

For the six-slot count insert each surviving coordinate
rectangle, including the circumcenter if enclosed, into
a list. If the bounding rectangle of this candidate and
an existing entry has squared diagonal **strictly below**
$1/16384$, replace the entry by that bounding rectangle.
Otherwise try the next entry, adding a new one if none can
be merged. A single unmerged formula has capacity at most
one site in any fixed realization, since the inputs it
uses to determine a position are known there. Each merged
rectangle has capacity at most one by minimum separation.
Coverage is preserved, and inserting a rectangle never
decreases the count. Stop storing at five. The resulting
count plus the untested allowance, if any, must reach five.

Enclosing the circumcenter matters near the two hexagons:
an upper bound that always adds it separately can count
the very same position once via known distances and again
as the location where all three anchor distances are missing.

## 5. Exhaustion and reproduction

The [C++ source](turns.cpp) is complete. Its
[diff](delta.diff) is against the [1838 source](https://github.com/blakestone-x/math/blob/f196da350964c0326a3d28a24d208aecae734571/Erdos-132-convex-lattice/n19-h9-five-centers-strict-gap-excluded-1838/turns.cpp),
SHA-256 `1db5208443e4409f6a74a29c53c844ceab490ad6ee5d02c1a907f227e0658d72`. Compile with GCC C++20 and assertions:
```sh
g++ -std=c++20 -O3 turns.cpp -o turns
./turns | diff -u replay.txt -
python3 -IB example.py | diff -u example.txt -
python3 -IB heptagon.py | diff -u heptagon.txt -
```

Closed intervals have integer endpoints in units $2^{-34}$.
Products use signed 128-bit intermediates, with shifts for
floor, negated floor for ceiling and upward rounding of the
positive reciprocal. Floating square-root seeds are corrected
by exact integer comparisons. Endpoints are range checked.
Strict disjointness is required to infer order or rule out a
candidate value, and a possible zero radicand is retained.

Bisect all four primary ranges simultaneously, through depth
19 starting at zero. In FULL the $u$ box must contain one
and the formula then uses exactly one. From primary depth
$i\ge7$ try the K extension with $i+2$ halvings of $s$.
At terminal K boxes try O with twelve halvings of $z$ if
$i<13$, otherwise $i+2$. Every split covers both closed
halves; an extension rejects a primary box only if **every**
trial closes. A surviving extension permits further primary
subdivision. At primary depth nineteen any surviving box
is reported open.

The [replay](replay.txt) gives zero open boxes in each of
the five modes. The respective extension-rejection counts
are 52421, 136904, 114060, 76591 and 4627. Thus the stated exclusion follows.
$\square$

## 6. Why the noninduced fork needs a scale condition

Here is the seven-vertex two-layer construction. Write $D=2\cos(2\pi/7)$,
$R=1/(2\sin(2\pi/7))$ and
$$
 z=\frac{1}{2\cos(\pi/7)}=\frac1{\sqrt{2+D}},\qquad
 m=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4},\qquad t=1-m/R .
$$
Take the fourteen points
$$
 A_j=R(\cos(6j\pi/7),\sin(6j\pi/7)),\quad Z_j=tA_j,
 \qquad 0\le j<7.
$$
Outer offsets 1,2,3 in these indices have lengths $D,z,1$
respectively by the sine chord formula; inner offsets have
lengths $tD,tz,t$. Projecting one end of an outer chord of
length $q$ gives $G(q)=\sqrt{m^2+tq^2}$. In particular
$G(D)=1$ exactly: $A_j$ and $Z_j$ are on the perpendicular
bisector of $A_{j-1}A_{j+1}$, whose length is $z$. Moving
inward by $m$ decreases the height on this bisector from
$\sqrt{D^2-z^2/4}$ to $\sqrt{1-z^2/4}$. This movement is
toward the midpoint since the two neighbors are symmetric
on the opposite side of the origin.

The increasing **actual** list is
$$
         m,\quad tz,\quad G(z),\quad z,\quad
         t,\quad tD,\quad G(1),\quad 1,\quad D .
$$
For an exact order and ratio check, $D$ is the positive
root of $x^3+x^2-2x-1$ by the sum of the seventh roots of
unity. There is just one positive root by the coefficient
signs, and substitution gives $1.24697<D<1.24699$.
Using $R=1/\sqrt{4-D^2}$, the first seven lengths lie,
respectively, in
$$
 (.254,.256),\ (.332,.335),\ (.499,.502),\ (.554,.556),\
 (.600,.603),\ (.748,.752),\ (.815,.818).
$$
These enclosures, obtained with integer square-root bounds
in [heptagon.py](heptagon.py), give the strict ordering and
all consecutive ratios below two. The counts at the nine
lengths are $7,7,14,7,7,7,14,21,7$.

Take the cyclic reading (up to reversal)
$$
     (B,P,K,F,Q,O)=(A_0,A_2,A_4,A_1,A_3,A_5),\qquad
     (X,Y,W)=(Z_1,Z_2,Z_3).
$$
The $Z_j$ have unit contacts precisely at $A_{j-1},A_{j+1}$
and are mutually low. All three prescribed diameters occur,
$BP,FQ,PK$ have length $z$, and $BQ=1$, **$PF=D$**.
Five further sites remain: $A_6,Z_0,Z_4,Z_5,Z_6$.
This violates the proposed unrestricted-scale exclusion
with a noninduced matching and unrestricted auxiliary sites.
It is not an induced counterexample: even $A_6$ has diametral
neighbors among the six. Nor does it establish an optimal
upper endpoint for the scale condition.
