# Independent review: weak gap and a cut, two multiedge trees

**PASS on 2317** for the stated nineteen-point class, including equality at the minimum threshold. This is a nonauthor internal review, not a formal guarantee or external peer review. The result does not include a separate single-edge component.

Source SHA-256:

    theorem.md 0b68c39875b73813f08cd424c6080d2a7c7fc598f85bf0ce23a823c724b99991
    verify.py  d1f9fd929f83313c384d33e020216f9e528339de0acbf9827659b81f9c8a03e0
    replay.txt b45a07f0e6143794c26e694b9ec287c87db91ba9bf5358fefa0ceaa428b5e004

Alphabetic concatenation: f3371eb9bcb8dba86b98891c1e7efa08de547551729905a4c297a1430d377a18. The supplied replay matches. I checked the local theorem in 2309 at 6fcdf6ab and the linked 1319, 1960, 2255 and 2215 interfaces at 1571b6dc.

## Geometric checks

* The forest has $a-2$ diameter edges. Thus a counterexample requires every other distance to have multiplicity at least twenty; the pair count and upward rich ratio give the required seven available low slots by prepending halves if needed. No exact palette cardinality is assumed.
* In 1960 the multiedge-component count is two **on the original graph**. Expanding the original slots gives at most $a-2-u-2r$ active units, at most $4r$ arms, exactly $c-g$ cuts and $19-a-c-i+j$ other unit contacts. Subtracting the unused slots gives (1). By 2255 the strict intermediate mates only affect which center circles have arcs. Removal inside the runs cannot change either jump. The remaining sibling gaps are strictly low on one side of a cut; their only possible junction placement displaces their pivot by strictly less than $w$, including when $m=w$. Both unit spokes of a non-cut double must cross every cut. Therefore $j\le4-2r$ yields full saturation with one occupied jump, connected cut graph (not necessarily one cut), two genuine ordinary doubles and no restored leaves or unused slots.
* For two three-vertex paths, 2215 allows both stars. Otherwise, with the longer selected run first, its terminal odd/even rail blocks give $Z,W,N$ and $V,R,S$ on the two sides of the cut. Exchange the rail names if needed. This gives precisely the cyclic reading $W,N,V,R,S,Z$. The switch is $WV$, the legs are $WS,NR$, and there are exactly four displayed diameters within the six letters. In cyclic order $W,R,S,Z$, opposite sides $WR,ZS$ have sum strictly smaller than diagonals $WS,RZ$, yielding $ZS<1$. In $W,N,V,R$ the sides $WR,VN$ have sum strictly below $WV+NR=2$, so $VN<2-D<1$. The six other low pairs are within rails.
* The selected seventh site belongs to $E$, has exactly two active supports, and is low to the other four measured actives. The resulting four diameters, five units and twelve low pairs are exactly those of the local theorem, not its no-cut corollary. The complement is $(a-6)+(19-a-1)=12$. The other double, cut ends and remaining active vertices remain in that count; **both upper ranks** are allowed to and among those twelve sites.

## Independent checks

Run

    g++ -std=c++20 -O3 -Wall independent.cpp -o independent
    ./independent
    python3 -IB independent.py

and compare the concatenated output to [independent.txt](independent.txt). The discrete diagnostic varies actual marks, arms and components before any pruning. All 55 surviving size and count rows give a single saturation profile. With the two paths labeled directly, their parity classes give four forward rail readings per ordered size pair. Filtering every opposite-rail nondiameter by the strict diagonal test recovers the full mark set. All 45 ordered size pairs yield 180 diagrams and 360 selected-side readings, with both low cross slots always present.

I also independently checked the 2309 **local obstruction** rather than relying only on its published statement. This adapts my prior 2302 audit's interval engine to anchors $X,V,Z$, the additional signed circle intersection for $V$, and both choices of $X$. It uses $2^{-40}$ units, direct interval division, $s=\sqrt{1/D^2-k^2}$, direct norms, a sorted rank DAG, a reverse separated-interval scan and a conservative rectangle merger when **both** side lengths are at most $1/192$ ($2/192^2<1/128^2$). A preliminary test without merging had loose capacity upper bounds at depth twenty; the stated safe merger resolves them. The independent two-mode run covers all $[1/128,1]^3$ without an extra diameter cutoff, in 1,939,162 visits through depth fifteen with zero open leaves.
