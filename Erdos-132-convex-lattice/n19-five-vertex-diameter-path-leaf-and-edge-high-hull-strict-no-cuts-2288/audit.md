# Independent nonauthor audit — 2288

**Verdict: PASS**, on the exact theorem, checker, and replay listed
below. This is an internal adversarial mathematical audit and
independent computation, not an external referee report or formal
verification.

* theorem.md 6f4688e46a7549ac9172addc823c4f4bf5169f3e3368ef5c6f15388f509cbb69
* verify.py 4705dea6b4ff8bf9c0f733a75de4146ad1bb515f2162e7a32b2e6bdab2ae4080
* replay.txt 6a43ab29fd8217a78e63379f5435942fb094a92d6476cb5e5bfad0e7a4b2dcc8

Scope: nineteen sites, at least ten strict hull vertices, one P5 with
a sixth leaf at any internal pivot, one disjoint diameter edge and
the remaining sites diameter isolates, no unit pair among isolates,
and strict minimum gap. I did not co-develop these arguments or
the four charts; prior related contributions were the local public
inputs 2221 and the paired-base method of 2229. I checked 1030, 1319,
1838, 2106 and those two inputs; no held inputs are required.

1. Six diameter pairs leave room for at most seven low labels;
1319 controls every ratio up to the unit level, and padding by
halvings is legitimate. In either orientation the three named disjoint
diameters are induced and give the 2/sqrt(3) scale. For C the other
matching has size four with two cross-component gaps and two internal
ones; at D=28/25 the cosines are 25/28 and 53/56, and
(1325-sqrt(159*327))/1568 < .7. This indeed forces 7m<1, 8m<D.
The disk argument discards no site. For a retained mate with a second
mate, expanding the square at the proposed interpolant gives
FZ²=1+t VZ² and FW²≤1−t+t²D²<1, as needed. No center is skipped in
reading doubles off the seven-letter order.

2. At H=10 both extra strict vertices are in the eleven isolates,
not deleted as non-interior. The no-cut condition makes the whole
eleven mutually low; the chosen triples and seven additional sites
satisfy the *local* 1838 test with the six letters in each reading.
Extra diameters are allowed there; assignment of a different support
would require degree three, already excluded by 1030. Thus the
displayed implications are sound. My independent enumeration
generates every applicable cyclic triple implication, not only
the author's sufficient 4/7 readings. This stronger screen uses
8/11 distinct implications and retains 52 C and 13 S masks
instead of 74 and 19, with the same four S chart keys.

3. The 2221 mixed theorem (a) allows two nontrivial components and
these bounds including all inactive sites. In particular neither
ordinary double is matched. The no-cycle and internal cover bounds
give (3), excluding i=0; for C the four matching diameters need
separation at least seven positions with both ends matched. When
i=2, k=1 this reserves 0,1,7,8. Every middle position 2 through 6
is within six steps of every position, precluding a matched
support of either ordinary double. At k=2, q=7, paths of size
7 and 8 violate the required separations. The three written
cycles have literal edge words MMDDD, MDMMM and DMMDD in order
and no common vertex; no single unmatched letter can make all
the other vertices bichromatic. The independent backtracker also
finds no placements in the one- or two-path ledger, through
65,009 partial placement nodes.

4. S has only one possible active short sibling chord. Counting
all eleven isolates, ten are exposed there; the planar bound plus
the closed mixed bound give 20+1+16<40. Thus every selected seam
has the same pivot offset m and the same span z, including the
seam across the omitted disk. This does not assert that the
sibling chord equals m. The m and p lower cutoffs follow from
1/128 and sqrt(3)/128>1/75. All five inputs are available in each
completion, covering all 28 pairs including the six diameters.
The normal signs are those of strict crossing versus noncrossing.
The additional formula follows by projecting the pivot-to-target
vector onto the pivot-to-midpoint direction. Its five targets per
seam are active letters other than pivot and both supports, including
the removed disk center when applicable. All are actual lows.

5. The exact author replay matched, 7,776 calls and maximum
quadtree depth 11. I checked the outward product, quotient, square
and root arithmetic, positive denominators, closed bisection,
and the palette pruning by strictly disjoint intervals. My independent
checker (run with python3 -IB independent.py) chooses its own
completion lists by known bases, uses symmetric Heron discriminants,
a 46-bit mesh, alternating one-axis splits and reverse-endpoint
palette packing. It eliminates the same four charts in 75,278
binary-tree visits, maximum depth 30, with no open box. This
cross-check does not recertify the separate public 1838 interval
input. The different visit counts are expected.
