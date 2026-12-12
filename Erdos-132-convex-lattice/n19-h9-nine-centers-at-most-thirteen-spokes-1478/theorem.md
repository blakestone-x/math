# Nine centers on nine hull vertices force at most thirteen spokes

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132, if all nine strict hull
vertices have second-length contacts to nonvertices, there
are at most **thirteen** such contacts (spokes), and hence
at least **seven** second-length hull pairs (marks).

This closes the fourteen-spoke row, not the remaining
lower-spoke cases or smaller center counts.

## Setup and incidences

Normalize the second-largest length to one, write D for the
diameter, p=D²−1 and m for the minimum. By
[1379](../n19-h9-at-least-four-second-pairs-1379/theorem.md),
[1417](../n19-h9-four-second-pairs-six-centers-necessary-1417/theorem.md)
and [1431](../n19-h9-five-second-pairs-nine-center-excluded-1431/theorem.md)
there must be at least six marks. Then
[1452](../n19-h9-six-or-more-marks-nine-centers-at-most-fourteen-spokes-1452/theorem.md)
gives at most fourteen spokes, and for equality
[1476](../n19-h9-nine-centers-fourteen-spokes-45-labels-1476/theorem.md)
leaves only 45 labels.

Use the fourteen-spoke conclusions of 1476. All ten nonvertices
are supported: six have one spoke, four have exactly two, at
occupied junctions. Pairs of nonvertices have only low lengths,
i.e. below one. The seven low lengths lie in [1/128,1), and
the weak gap gives
```
      m ≥ w = p/(sqrt(3/4+p)+sqrt(3/4)).
```

For each remaining label the checker verifies the following
incidences. Use clockwise order, reflecting if necessary.
There are eight different hull letters
```
                    B P R E F Q S A
```
in this order, with AB, BP, EF, FQ sides. On the six letters
B,P,E,F,Q,A the only diameters are BF,PQ,EA, and the only
marks are BQ,PF,BE and possibly AF. The only occupied
junctions on pairs of these six centers are BP at X and EF
at V. Moreover RS is a fourth diameter, and the eight letters
induce at most five diameter edges.

Choose **any** Q-spoke to W and **any** A-spoke to Z. Each of
W,Z has low distances to the other five of the six displayed
centers: a second unit contact among these would require an
occupied junction involving Q or A there. In particular W,Z
are distinct from one another and from X,V, since X and V
already have both their contacts. All six pairwise distances
among X,V,W,Z are low. Neither W nor Z needs to be a single;
a second support outside the six is harmless.

## An angular constraint from the fourth diameter

Put
```
          δ=2 acos(1/D),    ε=2 acos((D+1)/(2D)).
```
As in sparse four of 1431, p<.21. Indeed any two of the four
diameters have line angle at least ε and, absent a joining
diameter on their endpoints, at least δ. Orient the vectors
so their sum has length 2D cos(γ/2) for the smaller line angle
γ. Rewriting the sum with endpoints exchanged bounds it by
D+1 or 2 respectively, since at most one joining edge occurs
in total. The four gaps modulo π therefore give 3δ+ε≤π; at
D=1.1 already δ>.85 and ε>.60 as checked in 1431.

There is a local strengthening:
```
             (P−Q)·(E−A) ≤ D² cos(δ+ε).
```
Indeed P,R,E,Q,S,A occur clockwise. The three directed
vectors Q−P, S−R, A−E turn clockwise in that order through
less than π in total. For each earlier and later vector, the
later starting vertex is strictly left of the earlier directed
chord and its endpoint strictly right, by alternating endpoints
in clockwise order. Thus each ordered pair has negative cross
product, which also keeps the whole turn below π. The two
successive turns are each at least ε, and at least one is
at least δ since there is only one possible extra diameter.
Taking the cosine proves the bound. The checker uses
```
       cos δ=(1−p)/(1+p),   cos ε=(D+1)²/(2(1+p))−1,
```
and the nonnegative sines.

## Coordinates

Let J be counterclockwise quarter-turn, and put
```
     l(t)=sqrt(1−t²/4),    T(v,t)=(1−t²/2)v+t l(t) Jv.
```
This rotates v by signed angle 2 asin(t/2). Use a=BP, b=FQ,
h=EF and the full-pair frame of
[1469](../n19-h9-nine-centers-six-marks-fourteen-spokes-72-labels-1469/theorem.md):
```
 p=ab,   L=l(a−b),
 B=(0,0), P=(a,0),  F=((a+b)/2,−L),  Q=((a−b)/2,−L),
 X=(a/2,−l(a)),      Y=(a/2,−L+l(b)).
```
Y is auxiliary, **not a site**. Since FQ is a hull side,
X must lie above or on its horizontal line. Thus l(a)≤L,
so b≤2a. Also, as in 1469,
```
    FX²=b²(1/4+t²),    t=(2a−b)/(4(L+l(a))),    FX<FQ.
```
The next two sites are
```
 u=(p/h+h)/(2D),    v=(−u F + sqrt(1−u²) JF)/D,
 E=F+h v,           V=F+(h/2)v+l(h) Jv.
```
Indeed |E|=1 gives F·v=−Du, and E precedes F in the clockwise
fan at B, so the JF component is positive. Since EF is a
clockwise hull side, its inward perpendicular is Jv, fixing V.

Extend by W, A, then Z:
```
 W=Q+T(Y−Q,−z),        0≤z≤2,
 v' = T(E,r),          A=E−D v',     0≤r≤1,
 Z=A+T(v',s),                         −1≤s≤1.
```
For W, FW<1 forces the horizontal component of W−Q to exceed
b/2. Its direction therefore lies on the clockwise short
arc starting at Y−Q=(b/2,l(b)). At E, the ray toward A
precedes that toward B in its clockwise fan of width less
than π, so EA points counterclockwise from EB. The chord
parameter r is in range since AB²=(D−1)²+D r²<1. Finally
v'=(E−A)/D, and EZ²=(D−1)²+D s²<1 permits both signs
in the stated interval.

## Exact verification

From this directory, using Python 3.10+ and GCC C++20 with
assertions enabled:
```sh
python3 masks.py ../n19-h9-nine-centers-fourteen-spokes-45-labels-1476/receipt.txt > actual.txt
g++ -O3 -std=c++20 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
```

The assignment lines give diameter edges, vacancies, marks
(read each in pairs), then the word BPEFQARS, then the AF
mark bit. The 45 distinct rows split as 27 low AF and 18
unit AF. AF is bounded by m≤AF≤1 but **never** included
in the low-length comparison list. The fixed slots are
appended in this order:
```
   1–11:  BP FQ FX EF EP EQ EX VB VP VQ VX
  12–17:  WB WP WF WX WE WV
  18–23:  AB AP AQ AX AV AW
  24–31:  ZB ZP ZF ZQ ZX ZE ZV ZW
```
Accordingly, comparisons inherited on subdividing an
extension interval always refer to the same letter pairs.

The numerical checker uses outward intervals in units of
2^(−34), 128-bit products and integer correction of all
square-root seeds. Each squared low length must meet
[max(w²,1/16384),1], including the top endpoint for the
relaxation. Disjoint intervals and FX<FQ give strict order
edges. A chain of eight low levels is impossible. At every
stage apply the rich factor-two test as in 1469: if even
multiplying a smaller squared length by 4^g cannot reach
a larger one, their ranks differ by more than g. Propagate
these lower bounds from low rank zero, rejecting a rank of
seven or more, or a length too small to reach unit rank
seven in the remaining steps.

Bisect the primary cube a,b,h in [1/128,1] simultaneously
in all three coordinates to depth fourteen. At primary
depth j≥7, test z by closed bisection through depth j+3;
at its terminal intervals test r through depth fifteen.
At j=14 additionally test s through depth thirteen at
the terminal r intervals. These extension depths start at
zero on the full stated intervals. A surviving extension
permits further primary subdivision; an extension exclusion
requires that all its choices fail.

Of 295,849 terminal primary boxes, 37,321 fail bounds,
145,444 fail strict comparisons, 66,047 fail factor-two
ranks and 47,037 fail extensions. None remain open. This
excludes all 45 labels. Since at least twenty pairs must
have unit length, the thirteen-spoke bound now requires
at least seven marks.
