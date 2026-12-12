# Four chain variants force exactly six marks

**Theorem.** In an exactly-nine-distance nineteen-point
counterexample to Erdős–Pach #132 with nine strict hull
vertices, eight centers and fourteen spokes, there are
**exactly six marks**. Only 928 necessary labeled masks
survive the tests here. This neither proves any mask
realizable nor excludes the fourteen-spoke row.

## Incidence tests

Use the 1,048 remaining masks of
[1513](../n19-h9-eight-centers-fourteen-spokes-at-most-seven-marks-1513/theorem.md).
Normalize the second length to one and write D for the
diameter, p=D²−1. Every distance smaller than D occurs
at least twenty times; the seven low lengths (below one)
are in [1/128,1) and have successive ratios, including
the step to one, at most two. The minimum satisfies

    m ≥ w = sqrt(3/4+p)−sqrt(3/4).

Label the strict hull cyclically 0 to 8. The centers
0 to 7 have unit contacts (spokes) to the ten nonvertices;
8 does not. Marks are unit pairs on the strict hull.
As in 1513 count as occupied only the four actual
nonvertex junctions. Each has precisely the two listed
center contacts. All nonvertex pairs are low.

Select counterclockwise B,P,K,F,Q,R up to reflection.
The only high pairs among these six are

    BF=PQ=KR=D,     BQ=PF=PR=KQ=1.

FQ is always a strict hull side. Use the following complete
lists of occupied junctions within the six, with further
requirements on the right. Read 'F spoke', for example,
as requiring F to be a center and taking any of its
spokes. The remaining letters need not all be centers.

| Mode | Occupied | Additional strict hull side | Extensions in order | Six marks | Seven marks |
|---|---|---|---|---:|---:|
| 0 | BP,QR | none | F spoke, K spoke | 12 | 16 |
| 1 | BP,QR,KF | PK | KF junction, extra hull vertex A | 8 | 2 |
| 2 | BP,PK | QR | F spoke, R spoke | 40 | 8 |
| 3 | BP | none | Q spoke, K spoke, R spoke | 28 | 6 |

Mode 0 requires four disjoint diameters inducing only
these four edges, giving p<43/250. In modes 1–3 the
diameter degrees are eight ones and a two, giving p<1/6
using the weak gap, as in 1513. In mode 1 KA=D and all
other pairs from A to the six are low. The scanner checks
each of these hypotheses. These are assignment counts
using the first applicable test.

In modes 0,2,3 each selected extra contact has only its
defining support among the six letters, as no occupied
junction within them uses its center. Thus all these
contacts and prescribed junctions are distinct. For
mode 1 all three junctions have both supports within
the six, so distances from A to all three are low.

## Four local certificates

Use the frame and orientation of 1513, writing
a=BP, b=FQ, c=PK, d=QR, l(x)=sqrt(1−x²/4), and J
for the counterclockwise quarter-turn. The full pairs
give ab=cd=p. Put

    P=(0,0), Q=(D,0),
    e=((a+b)/2,l(a−b))/D,    f=((c+d)/2,−l(c−d))/D,
    B=P+a e, F=Q−b e, K=P+c f, R=Q−d f,
    X=P+(a/2)e−l(a) Je.

X is the BP junction. The other primary site W is

    Q−(d/2)f−l(d) Jf      in modes 0,1 (QR),
    P+(c/2)f+l(c) Jf      in mode 2 (PK).

Each perpendicular is toward the left of the directed
center chord in counterclockwise order, as follows
from the turn between outward normals. Mode 3 has no
other primary site. The code computes an unused QR
intersection there; it enters **no** distance list and
its array position is replaced by the Q contact before
any use of that position.

Use b≤2a from X and the opposite supporting line FQ.
In mode 1 use c≤2d from W and PK. In mode 2 use d≤2c
from W and QR. These are the non-strict width clips
of 1513: e.g. the two base lines are l(a−b) apart,
so the depth l(a) of X cannot exceed that number.

Start with the twelve low lengths

    BP FQ PK QR BK BR FK FR FX QX KX RX.

In modes 0,1 add BW,PW,KW,FW,XW. In mode 2 add
BW,QW,FW,RW,XW. Source letters G,H denote K,R.

For a spoke from center S with paired diameter vertex V
in the list BF,PQ,KR, append

    U=S+T(V−S,z)/D,     T(v,z)=(1−z²/2)v+z l(z) Jv.

Use −1≤z≤1 since VU²=(D−1)²+D z²<1. Include all distances
to previous sites except the defining support. In mode 1
take S=F for the KF site and require KU=1 by interval
containment, omitting KU from the low list. In that mode
the last extension is instead

    A=K+T(R−K,z),

**without** division by D since KA=D; |z|≤1 as RA=D|z|<1.
Add all distances from A to earlier sites except KA.

After an extension by a nonvertex, if two earlier
nonvertices are available, apply 1513's finite-palette
completion test. The two anchors are X,W in modes
0–2, X and the Q contact in mode 3. Use the current
nonvertex extension as the third site. In particular
the test is **not** used on A. Seven strictly disjoint
squared-length intervals among known low entries
cover the palette and the first encloses m². With
fewer found make no rejection from this test. At
least seven nonvertices other than the three selected
ones must exist, even if another nonvertex has already
been placed. Try all 49 low radius pairs to the two
anchors and both circle-intersection signs, exactly
as in 1513. Require possible low distance to the third
site and possible low or unit distance to each of the
six hull letters. Reject when fewer than seven boxes
remain and all have diagonal certified below m.

## Replay

Run Python 3.10+ and GCC C++20 with assertions enabled:

    python3 -B ../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/masks.py --open > first.txt
    python3 -B ../n19-h9-eight-centers-fourteen-spokes-at-most-seven-marks-1513/scan.py --open < first.txt > input.txt
    python3 -B scan.py < input.txt > actual.txt
    g++ -O3 -std=c++20 chains.cpp -o chains
    ./chains >> actual.txt
    diff -u receipt.txt actual.txt

Use the same four width charts as 1513. With
h=max(a,b,c,d) in [1/128,1] take u,v in [0,1] and
(a,b,c,d)/h from (1,uv,u,v), (uv,1,u,v),
(u,v,1,uv), (u,v,uv,1). Require huv≥1/128.
Bisect all three variables simultaneously to
depth thirteen. From depth i≥7 try the first
extension through depth i+2; further extensions
use depth thirteen from their own starting interval
[−1,1] and begin at the preceding terminal intervals.
In mode 3 use the second extension only at i≥10
and the third only at i≥12. Possible extensions
allow further primary subdivision.

Outward integer arithmetic in units of 2⁻³⁴,
128-bit products, corrected square roots, weak-gap
and low bounds, strict comparison walks and
factor-two rank propagation are as in 1513. The
comparison slots are fixed for each mode and stage.
Numerical lines give mode, width chart, open, bounds,
chain, rank-gap and extension leaf counts, followed
by the count of palette rejections. All sixteen
charts have zero open primary leaves.

Use scan.py --ledger for all assignments or --open
for the 928 remaining six-mark masks. Fields are
profile, diameter pairs, vacancies, marks, test and
word BPKFQR (plus A in mode 1). All 32 seven-mark
assignments have been excluded.
