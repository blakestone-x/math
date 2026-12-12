# Eight centers and full support are impossible in the three-mark row

**Theorem.** Consider a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 with nine strict hull vertices and
exactly three pairs among them at the second-largest length. The row
`c=8, t=0, j=7` is impossible: if exactly eight hull vertices have
spokes, not all ten other sites are supported.

We use the [eight-center reduction](../n19-h9-three-second-pair-eight-center-full-support-reduction-1371/theorem.md).
Normalize the second length to one. Call a unit hull pair a mark,
a unit hull-to-inner pair a spoke, and the seven lengths strictly
below one low. The remaining length is the diameter D. Label the
hull cyclically from 0 through 8, with 8 the sterile vertex (no
spokes). The centers 0 through 7 have positive short contact arcs
in this order on the intersection of their closed unit disks.
Seven of the eight junctions between consecutive centers are
occupied by inner sites; call the vacancy the gap. Each occupied
junction has exactly the two indicated spokes. All inner pairs
are low. We will need no information on which arcs carry the
other three inner sites.

The previous reduction left thirty labeled possibilities with 8
diameter-active. The two diameter-inactive open lines in that
receipt were already excluded by its last geometric argument.
The present certificate discharges the thirty active lines; it
does not cover other occupancy rows.

## Two local tests

In both tests B,P,F,Q occur in clockwise order on the hull (after
reflection if necessary), BF=PQ=D, BQ=PF=1, a=BP and b=FQ are
low. Thus the full-pair formulas of the
[full-mark test](../n19-h9-two-second-pair-full-marks-excluded-1347/theorem.md)
apply. In particular D²=1+ab. Write
```
 l(x)=sqrt(1−x²/4),    L=l(a−b),
 t_x=(2a−b)/(4(L+l(a))),    t_y=(2b−a)/(4(L+l(b))).
```
Let J be counterclockwise rotation by 90 degrees. For an occupied
junction X on the unit circle about H, use the following two
operations, with chord r:
```
 next(H,X,r) = X−(r²/2)(X−H)−r l(r) J(X−H),
 turn(H,X,r) = H+(r²/2)(X−H)+r l(r) J(X−H).
```
The first moves forward to the next junction along H's arc.
The second gives the next center meeting H at X: the outward
normal X−H turns clockwise there. These are the chord formulas
for clockwise rotations through angles less than π. Going
backward reverses the sign of the J term; write prev and back
respectively. No consecutive junctions need be consecutive sites.

The script `masks.py` reads the preceding receipt and checks all
hull distances at the level of diameter, mark or low in each
six-vertex selection. Its columns give the diameter edges, gap,
marks, test, six labels, one more occupied junction and any
additional mark within the selection. In particular the checker
verifies that the other center of this extra junction is outside
the six labels. Thus the extra site has low distances to **all**
selected sites except its known supporting center.

### Wing: eight labels

The word BPFQAS has clockwise hull order B,P,A,F,Q,S. The only
additional diameter is BA, and the only possible additional mark
is SP. The chosen junctions Y,Z,W are at FQ, QS, SR respectively,
where SR is the two-digit junction column. We use **no** junction
at BP or AF. In particular we do not assign a point to the gap or
a spoke to the sterile vertex, which is B or P here.

Use the bisector coordinates of the full-mark wing with primary
variables a,b,g=FA,w=YZ. For clarity the exact formulas are
```
 s=g/(2D),  c=sqrt(1−s²),  H=(a+b)/(2D),  k=L/D,
 u=Hc+ks,   v=kc−Hs,       e=(u,v),       f=(v,−u),
 B=0,  F=(Dc,−g/2),  A=(Dc,g/2),  P=ae,  Q=F−be,
 Y_0=e/2+t_y f,     Y=aY_0,     Z=next(Q,Y,w).
```
Here e points along BP; the FQ unit intersection is the one
within B's disk. None of these formulas depends on occupancy at
BP. The twelve primary low lengths are
```
 BP FQ PY FA AQ AP AY YZ BZ AZ FZ PZ.
```
Indeed PY²=a²(1/4+t_y²), AQ²=g²+b²+2gbv,
AP²=1−2agv, AY²=1−2ag(Y_0)_y. In particular PY<BP,
v and (Y_0)_y are positive, and the sign of AP²−AY² is
the sign of (Y_0)_y−v.

For r=QS set S=turn(Q,Z,r). Append its distances to B,P,F,Q,A,Y,
except that in the marked case require SP=1 instead of including
it as low. Next use r'=ZW to set W=next(S,Z,r'). Append W's
seven low lengths to B,P,F,Q,A,Y,Z.

### Joint: twenty-two labels

The word BPFQSC specifies consecutive centers S,B,P,C on the
first side. The only diameters within the six are BF,PQ; the
additional mark is absent, CQ or SF. Z,X,W are occupied junctions
at SB,BP,PC. No junction at FQ is needed. At least one of the
two outer continuations is available: a junction beyond W on C
or before Z on S with its other center outside these six. The
receipt records such a junction; the interval checker allows both
choices, requiring only one to pass.

Take h=XZ≤w=XW by reflecting and swapping B,P and F,Q as well as
S,C if necessary. This exchanges the two optional mark locations
and the two extra junction choices. The primary variables are
a,b,h,w. Use the joint coordinates of the
[nine-center test](../n19-h9-three-second-pair-fully-supported-nine-center-excluded-1367/theorem.md),
not its opposite-junction assumptions:
```
 B=(0,0),  P=(a,0),  F=((a+b)/2,−L),  Q=((a−b)/2,−L),
 X=(a/2,−l(a)),   W=next(P,X,w),   Z=prev(B,X,h).
```
As there the primary low lengths are
```
 BP FQ FX XW BW FW QW XZ PZ FZ QZ WZ.
```
In particular QX=FX and FX²=b²(1/4+t_x²). With
c(r)=l(a)l(r)−ar/4 and s(r)=(l(a)r+a l(r))/2, one has
```
 W=X+w(−c(w),s(w)),       Z=X+h(c(h),s(h)),
 BW²=1−2aw c(w),
 FW²=FX²+w²+bw( c(w)+2t_x s(w)),
 QW²=FX²+w²+bw(−c(w)+2t_x s(w)),
 WZ²=w²+h²+2wh(c(w)c(h)−s(w)s(h)).
```
For PZ,QZ,FZ use the reflected BW,FW,QW formulas with h.
Use FX<FQ, QW<FW, FZ<QZ, FW>XW and QZ>XZ. In the last two
comparisons the factor c(r)+2t_x s(r) is positive because
c(r)≥1/2, 0≤s(r)≤1 and t_x≥−1/(4 sqrt(3)); the code adds the
edge when it certifies this sign. A certified negative sign cannot
occur on a feasible box.

This time **both** outer centers are added in the same test.
Use C=turn(P,W,PC) followed by S=back(B,Z,BS). Append all
distances from C to B,P,F,Q,X,Z and from S to B,P,F,Q,X,W,C
as low, except for the optional mark, which must have squared
length one. For the final point use either next(C,W,r) or
prev(S,Z,r), appending its eight low lengths to the nine previous
sites except the rotation center. Thus even an extra junction
located on the side of an optional mark does not require
treating that mark as low.

## Exact replay

All primary variables start on [0,1]. As in the previous tests
the consecutive factor-two bound for rich lengths puts every
low length in [1/128,1]. Indeed a larger ratio after a rich
length would split the set into equivalence classes under distance
at most that length, making its pairs diameter pairs within their
classes and bounding their total by nineteen. Reject disjointness
from the stated closed ranges; for a mark reject if the squared
interval misses one. Reject any chain of eight strictly ordered
low lengths, using disjoint squared intervals and the stated
comparisons. Among primary lengths additionally propagate zero-based
rank lower bounds: on an edge x<y, if 4^k x²<y² then at least
k+1 ranks are gained. A rank of seven is impossible.

At primary depth d bisect all four coordinates simultaneously
unless already rejected. At d≥7, also try all indicated mark
choices and bisect the first additional center chord through depth
d+2. For the wing at that final center depth, try the extra
junction. For the joint test at the final center depth, try the
second center chord through depth fourteen, and at its last
depth when d≥12 also try the extra junction choices. Each extra
junction trial bisects through depth fourteen. All these secondary
chords start on [1/128,1]. Passing at an intermediate extension
stage never accepts a primary box: it allows further subdivision.
Primary depth limits are eleven for the wing and fourteen for the
joint test. Bisections are closed; integer endpoints in units of
2^(−34), signed 128-bit products and exact comparisons correcting
integer square roots give outward enclosures. A floating seed
does not decide any rejection.

With assertions enabled and Python 3 and GCC C++20:
```sh
python3 masks.py ../n19-h9-three-second-pair-eight-center-full-support-reduction-1371/receipt.txt > actual.txt
g++ -std=c++20 -O3 verify.cpp -o verify
./verify >> actual.txt
diff -u receipt.txt actual.txt
```
The two searches close with 8,154,316 and 6,233,701 primary leaves
respectively, zero unresolved in either. Since the thirty label
assignments all require one of the two local patterns, the
eight-center fully supported row is excluded.
