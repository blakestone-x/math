# Independent check: eight diameter endpoints on a nonagon

**Pass**, limited to the stated exactly-nine-distance nineteen-point
case with nine strict hull vertices and eight diameter endpoints.
The conclusion is at most seven second-length hull pairs.

Reviewed SHA-256:
```
0e1838dc6bf9520f1384223ceddff174860d03929acef9495f0a37709a6c048e  theorem.md
3ce9b3eac7385670289c0084a2da22f640af7a64a8d573fc9f069dabdd15d7ac  matching.cpp
e7fbaea080958d478ed2820b9d764145b56bb12bad7812f64d41685a68ff8dd9  scan.py
bdb299bc5cdd04788b732b6ad18b475b6181c427fa44e146e0d46da727e08d6f  replay.txt
```

* 1592 excludes at least nine marks here. I compared all sixteen
  original diameter and mark lists to the −1 rows of 1748, independently
  decoded each word including the insertion of T, and recovered the
  four active lists with multiplicities 4, 4, 3, 5. In each the two
  supports and opposite gap agree with the mode mask. With a unique
  diameter partner per active site, the positive-arc and distinct
  right-junction arguments of 1737 apply without requiring an actual
  nonvertex contact on each disk. The four direction gaps of 1739
  give the stated p cutoff.
* For adjacent trapezoids I obtain the same left sign for K and
  the same mixed squares by using (Q−P)·v=(g+h)/2. Mode 0 puts
  A right of BK and Y left of BA. In mode 1 the YR to YA clockwise
  turn lies strictly inside the YR to YB turn. The two cosine-law
  squares use the chords of the turn and of its complement within
  that angle, respectively. Sorting g,h loses no assignment because
  both orders are tested. Mode 2 puts A right of BF. In mode 3
  reflection k↦1−k preserves all six active marks and four diameters,
  interchanges KY and RA, and preserves the opposite-gap relation;
  all eight supports are tried. The clockwise rotation at P and
  the positive J term in v follow from the order P,Q,R and the sign
  det(v,R−Y)<0, respectively.
* I checked the eighteen low active pairs in each mode, the strict
  opposite-side test for T, the extra base test from c(x)>c(x−y),
  and the loop over two additional distinct junctions. It includes
  their mutual low even when each separately passed with T.
  Closed interval subdivisions, rank bounds, clipping and integer
  root corrections preserve possible configurations. A cold GCC
  C++20 UBSan run with assertions matched the full Python and C++
  replay byte for byte: 32,067,722 leaves, zero open.

This is an internal review of a computer-assisted argument, not
formal verification or exclusion of the remaining lower mark counts.
