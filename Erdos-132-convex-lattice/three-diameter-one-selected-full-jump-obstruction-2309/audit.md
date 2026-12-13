# Independent check of the two-mode local obstruction (2309)

**PASS for the frozen local theorem and its stated corollary.** This
is internal mathematical and computational checking, not a formal proof,
an external report, or an all-forest rarity result. I did not author
the submitted argument or program.

* theorem.md bf9244a408fbf6bb81dc396c67fd1c5214604524da07d6d5efaf836d67898c30
* turns.cpp c06613449ecebb97afe9605b1a1c4c945bb70ff05c8f100aa9d87104d7669e09
* replay.txt fdc8c2e92b9dcf3f2c1711f8117d8f9d9df9ea75b40f2efadf4525a61ce54762
* concatenation in sorted filename order fa32ddc44923301e5406611181cb6782e114cffb283e47c0e7ed301ddcc68a17

## Seven actual sites

Take W at the origin and N=(x,0), with R,S above the base. Subtracting
the squares at W,N gives R=((x+y)/2,h), S=((x−y)/2,h),
h²=1−(x−y)²/4 and D²=1+xy. This is forced by the exchanged radii,
not a restriction on D. Each opposite intersection choice for X is
too far from the other row, since the vertical distance alone would
be at least √3. Writing J for the positive quarter-turn, the vector
e=WZ/z in these coordinates is
(z R/2 + √(D²−z²/4) JR)/D². Indeed the chord of the radius-D circle
at R has positive offset along R and, by the cyclic order W,R,Z,
positive signed coefficient along JR. The projection of V on e is
(z²−xy)/(2z) by the prescribed WV and ZV. W,V,Z is positively
oriented, forcing the **negative** perpendicular sign for V. This
recovers both modes of the source, including the signs in ZN² and
ZS² and the unselected opposite distances from X. There are twelve
low pairs, of which the two unselected opposite entries agree; using
one shared interval is valid. No extra measured length was assumed
low on any of the twelve other sites.

## Rank and population verification

The ratios imply separation ≥1/128 and squared separation ≥1/16384.
An increasing chain in the strict interval graph needs a distinct low
rank for each vertex; its seven-edge rejection and the weighted rank
increments are justified by the squared ratios ≤4. Touching intervals
do not yield a strict edge. Disjoint measured intervals identify actual
squared values in a fixed realization, even if their intervals
overestimate them. The checker appends **both** 1 and D² in each of
its population cases. With seven known lows the two-circle choices
from X,V cover every possible extra site. Testing the other five
distances may overcount only. With six lows there is at most one
unrepresented low value. If at least two of X,V,Z have known
distances, the X,V reading suffices exactly when both are known;
otherwise one later cyclic pair is known and the third distance must
be the missing one. With just one known distance the other two
are equal; the tested line is exactly their perpendicular bisector
and the circle is about the third anchor. With no known anchor
distance one extra allowance suffices, including collinear triples.
A forced missing entry cannot be discarded as known merely because
intervals overlap. Other uncertain entries are tested only when
disjoint from every known interval. This weakens the test safely.

For a fixed realization each pair of actual known values, sign and
anchor choice specifies at most one point. Zero radicands may be
counted twice. Merging enclosing boxes by a strict diagonal test below
the lower separation gives capacity one. Counting a point in several
unmerged boxes overestimates capacity, never underestimates. The
twelve-site threshold leaves all upper-rank and repeated-rank choices
available. The anchor guards defer unsafe divisions, including on
boxes with coincident-center uncertainty.

The author's interval arithmetic uses bounded 64-bit endpoints and
128-bit products; the signed floor shifts are valid in GCC C++20.
The largest additions and interval widths fit before the bound checks.
The positive reciprocal rounds out; the integer square-root loops
certify the floating seed. Clipping coordinates preserves actual sites
since D≤√2 and the first base is centered. Every subdivision covers
the shared faces with closed intervals. I rebuilt the exact source
with GCC 14.2 in C++20 mode with assertions, and separately with
undefined-behavior sanitization; both transcripts matched replay.txt
byte for byte.

## Independent complete replay

I wrote independent.cpp, using scale 2^36 rather than 2^34 and W as
origin. It checks both opposite low distances separately, intersects
direct and expanded ZN,ZS enclosures, and bounds the rank DAG with a
final jump to the fixed unit rank. It uses V,Z as the **first** base,
of known squared length D², cycling through V,Z,X in the six-low
case. The coordinate clipping box is [−3/2,3/2]² about W. Its merge
test is a squared diagonal comparison on integer rectangle widths.
The initial cube is [1/128,1]³, with closed octants. The two modes
terminated at depths 15 and 12 with zero undecided boxes; exact
category counts are in independent.txt. Run with assertions:
```sh
g++ -std=c++20 -O3 independent.cpp -o independent
./independent | diff -u independent.txt -
```

## Forest interface

I checked the pinned 1016 note (ea53aabc) and the cited files on
math/main at a22f529878fbd6b333eb2129e6d0b18d18bf226e:
1832 (d525ccc3; methodological antecedent), 1319 (b6e798c7),
1867 (ce051bc8), 1964 (64dc5b7e), and 2255 (b01140e3);
prefixes are git blob IDs. In fact the palette interface alone
also follows by counting 171 pairs and padding by halvings.

Reading a terminal leaf W toward the separator makes (W,R) the
last cell. Its only preceding same-column cell is (Z,R), because
R has degree two. Z must be a nonleaf; hence its other cell
immediately preceding is (Z,V), even if V is itself an interior
leaf. The first switch mark and both full legs give exactly WV,
WS, NR. At a half-period seam the coordinates interchange rather
than simply repeating. Because the blocks of a forest are distinct
and at least three in number, these two blocks meet at only one
jump per half-period. The original active mark rule permits no
other cross-block unit (1964 also supplies that rule when few
inactive sites are present). WZ and VR are low by the diameter of
another component across their common-mate spokes. The advancing
coordinates and the two required crossings of ZV put V strictly
between N and R in W,N,V,R,S,Z. Three components provide D≤2/√3,
so the active bounding-box center is strictly inside the unit
intersection. A selected side therefore has exactly its named
contacts by 2255, giving the hypotheses on X in each respective
mode. This check does not presume an induced matching or a
restricted distance pattern among the twelve remaining sites.
