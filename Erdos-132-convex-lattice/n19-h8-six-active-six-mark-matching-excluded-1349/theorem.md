# Six active centers on eight hull vertices: the six-mark case fails

**Theorem.** Under the hypotheses and notation of the
[matching reduction](../n19-h8-six-active-low-contact-matching-1348/theorem.md),
type 5 is impossible. Hence e+u=5 and f=14. The ten
remaining hull labels are the four types 1 through 4 there;
they are not settled here.

Indeed the second distance has at least twenty pairs, so
f>=19−e−u. The only prior label with e+u>5 was type 5,
and f<=14 already.

## Three hull parameters

Normalize the second distance to 1. The cyclic hull order is
B,P,H,U,F,Q,C,V clockwise. The diameter pairs are BF,PQ,CH
of length D>1; the unit pairs are
```
       BU CU HV FV UV HQ PC PF BQ.
```
All other hull distances are low, on the seven ranks below 1.
Use the exact UV frame of 1348, whose B,C,F,H construction
depends only on BF=CH=D, the first five unit pairs, the low
lengths FU,HU,BV,CV and the hull order. In detail with
p=D²−1, w=FU, z=HU and L(s)=sqrt(1−s²/4), use
```
 M(a,r)=1/4+((2a−r)/(4(L(a)+L(a−r))))²,
 t=p/w,  v'=p/z,  y=t sqrt(M(w,t)),  c=v' sqrt(M(z,v')),
 U=(0,0), V=(1,0),
 B=V−y(y/2,L(y)),      C=V+c(−c/2,L(c)),
 F=w(w/2,L(w)),        H=z(z/2,−L(z)).
```
The proof there gives t,v' in [1/128,2]. Use the same
chord-addition expressions for FH,BC and the same normalized
deficits (1−BH²)/p, (1−FC²)/p, comparing them also in
reverse order. Both FH and BC are low here.

Let J₀ denote the positive quarter-turn. P and Q are now
both unit intersections:
```
 P=(F+C)/2−(L(FC)/FC) J₀(C−F),
 Q=(H+B)/2+(L(HB)/HB) J₀(B−H).
```
Indeed P is right of FC and Q left of HB. As in 1348 their
horizontal components are in [0,1], with P below UV and Q
above. Check PQ²=1+p. Apply the
[marked trapezoid identity](../n19-h8-six-active-three-marks-excluded-1336/theorem.md)
on both sides of PQ: BP·FQ=HP·CQ=p. In particular p<1.

## A local angular capacity bound

Four active-active units and UV leave at least fifteen
unit pairs from the six active centers to the thirteen
inactive sites. Subtracting the four at U,V leaves **at
least eleven contacts** to the nonhull sites. We upper
bound this sum, without assuming distinct endpoints at
different centers.

At any center A let O be its diameter partner and X a
nonhull site at AX=1. All distances from X to hull vertices
are at most 1, since X is diameter-inactive. In fact OX is
low: as in 1348 each unit contact to X crosses UV, whereas
A,O are on opposite sides of UV. Write R₀=(O−A)/D. A
signed chord parameter τ for the rotation from R₀ to X−A
gives
```
 X=A+(1−τ²/2)R₀+τ L(τ) J₀R₀,      OX²=(D−1)²+Dτ².
```
To see full coverage, the absolute chord squared is
2−2(X−A)·R₀ and the sign can be taken from the transverse
component. The second formula and OX<=1 imply τ²<=2−D<1.
Thus the closed interval [−1,1] suffices, including τ=0.

On that interval the unit direction has angle 2 asin(τ/2)
with derivative at most 2/sqrt(3). After nine bisections
each closed cell has width 1/256. At fixed hull parameters
any two positions in one cell have separation at most
2/(256 sqrt(3))<1/128. By the
[global ratio bound](../n19-h7-four-pair-final-full-flanks-1318/theorem.md)
the minimum separation is at least 1/128. So at most one
actual contact per center fits in each surviving cell,
even if the parameter interval represents many possible
hulls. A common endpoint kept in both cells can only
overcount. An actual double contact is counted separately
at its two centers, as required.

During this subdivision always include OX² in the low
rank test alongside the low hull distances. For each of
the other six hull vertices Z apart from A,O, require
1/16384<=XZ²<=1 and add it to the low ranks **only** if
its interval upper end is strictly below 1. In particular
a possible second unit contact is never assumed low.
Omitting an uncertain rank only weakens the test. A parent
cell eliminated by these bounds or rank comparisons cannot
contain a contact. A surviving depth-nine cell contributes
one slot whether or not realizable. The count can stop as
soon as the sum reaches eleven, in which case the hull box
is **not** rejected by this test.

## Replay

Run `g++ -std=c++20 -O3 ranks.cpp -o ranks && ./ranks`
with assertions enabled. The verifier uses the integer
interval conventions of 1348, endpoints in units 2^(−34),
128-bit products, outward rounding and exactly corrected
square roots. The starting hull box is [0,1]³ for p,w,z
(the unused fourth slot is not split). Clipping uses the
bounds above, component bounds for unit vectors and low
lengths in [1/128,1]. Each strict comparison of squared
lengths raises the rank by at least one, and a squared ratio
strictly above 4^j by at least j+1 under the global ratio
bound. Reaching zero-based rank seven excludes the box.

Bisect all three hull parameters keeping common faces.
The angular test starts after fifteen subdivision levels;
up to nineteen hull levels are allowed. The result is
143,683 terminal hull boxes, none unresolved. This proves
the stated exclusion.
