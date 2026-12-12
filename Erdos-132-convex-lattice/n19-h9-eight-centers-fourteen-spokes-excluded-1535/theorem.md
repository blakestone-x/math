# Eight centers exclude fourteen spokes at nine hull vertices

**Theorem.** In the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices and eight centers, there cannot be fourteen
spokes. Thus with at least six marks there are **at most
thirteen spokes**, by
[1499](../n19-h9-eight-centers-six-marks-at-most-fourteen-spokes-1499/theorem.md).
This does not exclude the lower spoke counts.

## Reduction

Use the 21 necessary labels of
[1534](../n19-h9-eight-centers-fourteen-spokes-double-full-chain-1534/theorem.md).
The strict hull has cyclic labels 0 to 8. Normalize the
second length to one. A mark is a unit hull pair and a
spoke a unit pair from the hull to one of the ten
nonvertices. Centers 0 to 7 have spokes; vertex 8 has
none. Fourteen spokes require at least six marks, and
the input already forces exactly six. The ten nonvertices
are six sites with one support and four junctions, each
having exactly its two indicated consecutive center
supports. All other pairs involving a nonvertex are low
(below one).

There are seven low lengths in [1/128,1), each with
successor at most twice as large. For diameter D, p=D²−1
and minimum m, we have

    m ≥ sqrt(3/4+p)−sqrt(3/4).

Use the packing bounds of
[1528](../n19-h9-eight-centers-fourteen-spokes-lift-and-outer-subcases-1528/theorem.md).
Each word assignment checks the whole diameter graph for
four disjoint edges whose eight endpoints induce at most
five edges, giving p<.21. For wing1 and arms they induce
just four, giving p<.172.

Read all cyclic orders clockwise after reflection if needed.
A word checks **all** high pairs among its listed hull
vertices; unlisted pairs are low. An occupied junction
is a nonvertex except for the explicit transfer below.
Center order need not imply strict hull adjacency.

## Opposite: eight labels

These words use the local opposite-flanks certificate of
[1447](../n19-h9-five-second-pairs-eight-center-74-labels-1447/theorem.md),
not its five-mark conclusion. In each case 8 has no
diameter and has just the two marks to 3 and 4, a vacant
center pair. As in
[1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md),
vertex 8 itself lies at that extra junction of the eight
center disks: it lies in all eight, with equality at
precisely those two consecutive centers. It has low distances
to the ten nonvertices and all other centers.

The printed word BPFQER uses centers in clockwise order
B,P,E,F,Q,R, with BF=PQ=D, BQ=PF=1. The only further
permitted high pairs are optional marks BE and PR;
in particular ER is low. BP, EF and QR are occupied,
allowing that extra junction. For each word, 8 is outside
the six letters. These three junctions have just the
specified distances to the six and low mutual distances,
as needed for both the primary and reconstruction steps
of 1447. For the last extension there, E has a diameter
partner outside the six since it is an active center
and no diameter at E occurs within the six. This partner
cannot be 8 and is low to all three measured junctions,
including 8 if used. The reflected argument works at R
as well. Thus the signed circle search of 1447 applies
with the same .21 bound, regardless of the total number
of other sites. That test uses no count of other sites,
no other spoke and no other constraint on the number of
marks. No extra numerical search is claimed for these
eight labels.

## Wing: eleven labels

The printed order is BPFQEWU. Require clockwise B,P,F,Q
with BF=PQ=D and BQ=PF=1. Use actual junctions X at BP
and H at EF (unordered here), and EU=D. The further
conditions are:

| Mode | EF in clockwise center order | Additional clockwise triple | Mark | Additional diameter | Count |
|---|---|---|---|---|---:|
| wing0 | E then F | E,F,U | FU | PW or QW | 9 |
| wing1 | F then E | Q,E,U | QU | FW | 2 |

In particular Q can be sterile. Write J for a counterclockwise
quarter-turn and

    l(z)=sqrt(1−z²/4),    T(v,z)=(1−z²/2)v+z l(z) Jv.

Use the full-pair frame of 1534. Put a=BP, b=FQ, p=ab,
L=l(a−b). Then

    B=(0,0), P=(a,0), F=((a+b)/2,−L), Q=((a−b)/2,−L),
    X=(a/2,−l(a)),    Y=(a/2,−L+l(b)).

Y is auxiliary only. Write d=YH. As in 1528, HQ<1
puts the unit F-contact H strictly left of the bisector
of FQ. Hence it follows Y counterclockwise around F
through less than π. Thus

    c=l(b)l(d)−bd/4,         s=(b l(d)+d l(b))/2,
    H=Y−d(c,s).

The seven primary entries are BP,FQ,FX,HQ,BH,PH,XH.
For x=(2a−b)/(4(L+l(a))), y=(2b−a)/(4(L+l(b))),
k=a²(1/4+y²) and r=l(a)+l(b)−L, use

    FX²=b²(1/4+x²),          HQ²=1−2bdc,
    BH²=k+d²+ad(−c+2ys),    PH²=k+d²+ad(c+2ys),
    XH²=r²+d²−2drs.

Use FX<FQ as in 1534 and BH<PH by the bisector.

Let σ=+1 in wing0 and −1 in wing1. For g=EF, v=H−F,

    e=(g/2)v−σ l(g) Jv,     E=F+g e.

Indeed rotate F−H at H through signed chord σg to get
E−H. The sign comes from the clockwise turn of the two
outward normals in center order, equivalently of their
negatives at the junction. Append EB,EP,EF,EQ,EX.

Now let A=F or Q respectively, h=EA and u=(E−A)/h
(so u=e in wing0). Because AU=1 and EU=D,

    C=(h−p/h)/2,    U=A+C u+σ sqrt(1−C²) Ju.

The cosine follows by squaring, and the sign follows
from the listed triple: F,E,U is counterclockwise in
wing0 while Q,E,U is clockwise in wing1. Append the
five low distances to B,P,F,Q,X,H excluding A.

Finally W has a diameter to S=P or Q in wing0, S=F in
wing1. With O its corresponding original partner Q,P,B,

    W=S+T(O−S,z),      −1≤z≤1.

This includes both signs as OW=D|z|<1. Append the seven
low distances to B,P,F,Q,E,U,X,H excluding S.

## Arms: the last two labels

Here B,P,K,V,U,F,Q,R are clockwise. Use

    BF=PQ=KR=D,    BQ=PF=PR=KQ=BU=RV=1.

The two measured nonvertices are the junctions at UF
and KV; **no junction at BP or any other chain base is
presumed**. Start with the hull portion of the chain
in 1534. In the same full-pair frame as above, now with
g=PK and h=QR=p/g, use

    v=((g+h)(Q−P)/2+l(g−h) J(Q−P))/(1+p),
    K=P+g v,    R=Q−h v.

The eight primary lows are a,b,g,h,BK,FR,BR,KF. As in
1534,

    BK²=a²+g²+2ag vₓ,       FR²=b²+h²+2bh vₓ,
    BR²=1−p−2ah vₓ,         KF²=1−p−2bg vₓ.

Use the two extensions in this order, denoting the new
hull letter by E and the new junction by Z:

| A | O | E | sign τ | clockwise supports of Z |
|---|---|---|---:|---|
| B | F | U | −1 | U,F |
| R | K | V | +1 | K,V |

For each, AO=D, AE=1. Put t=OE, q=(t+p/t)/2, y=A−O.
Then

    w=(q y+τ sqrt(1+p−q²) Jy)/(1+p),
    E=O+t w,     Z=O+(t/2)w−τ l(t) Jw.

Indeed w is unit and y·w=q by AE=1. The sign is negative
at F because F,B,U is clockwise, positive at K because
K,R,V is counterclockwise. Z is on the right of the
listed clockwise support chord by the same normal-turn
rule. At each stage append every low distance from E
and Z to the previously measured sites, omitting only
EA and ZO; EZ=1 is not entered. This adds ten then
fourteen low slots.

## Reproduction

Use Python 3.10+ and GCC C++20 with assertions enabled.
From the 39-label input.txt of 1534:

    python3 -B ../n19-h9-eight-centers-fourteen-spokes-double-full-chain-1534/scan.py --open < input.txt > first.txt
    python3 -B scan.py < first.txt > actual.txt
    g++ -O3 -std=c++20 verify.cpp -o verify
    ./verify >>actual.txt
    diff -u receipt.txt actual.txt

The scan prints profile, diameters, vacancies, marks,
first applicable test and word. All 21 distinct masks
must be assigned. The numerical lines report open,
bounds, chain, rank-gap and failed-extension primary
leaves. All open counts are zero.

Use the outward 2⁻³⁴ arithmetic with signed 128-bit
products and corrected integer roots of 1534. Check
low bounds, strict walks and factor-two rank gaps.
Clip lengths used as true low inputs to [1/128,1] when
forming the wing1 denominator EA and the arms length
QR. Clip the necessary cosine C to [−1,1]. Coordinate
bounds [−2,2] are safe for U and palette placements
since B is the origin and D<2.

Bisect simultaneously in closed halves through depth 14
with a,b in [1/128,1] and third parameter d in [0,2] for
wing, g in [1/128,1] for arms.

* Wing: from primary depth i≥6, bisect EF in [1/128,1]
  through i+1. At terminal intervals from i≥9, bisect z
  in [−1,1] through i, checking both S choices in wing0.
* Arms: from i≥5 bisect FU in [1/128,1] through i+1;
  at its terminal intervals from i≥8 do the same for KV.

Children in each extension retain the original order
graph before that extension. All admissible choices must
fail for the primary box to be discarded. From i≥12 at
terminal second-extension intervals, apply the two-anchor
palette check of 1534. Use the two actual nonvertices
as anchors. The six hull tests use B,P,F,Q,E,U in wing
and B,P,K,F,Q,R in arms. Seven strictly disjoint squared
low intervals selected by upper endpoint cover all low
values, the first covering m². Try all 49 ordered radius
pairs and both signs, requiring possible low or unit
distances to those six hull letters. Decline the check
with fewer than seven intervals, no positive first lower
bound, anchor separation lower bound below 1/256, or a
surviving placement box without certified diagonal below
m. Eight intervals already contradict the palette; when
the placement test applies at least eight boxes must
survive for the eight remaining nonvertices.
