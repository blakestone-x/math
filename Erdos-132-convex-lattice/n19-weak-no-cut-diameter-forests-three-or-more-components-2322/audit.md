# Independent referee record for 2322

**PASS, for the exact theorem and checkers below.** Nineteen distinct planar sites only; the whole diameter graph is a forest with at least three nontrivial components, there are no unit pairs of diameter isolates, and the minimum is at least the stated threshold, equality included. No assertion for cuts, the opposite gap, fewer components or other orders. This is a separate internal adversarial check, not formal verification or external peer review. I did not author or contribute to the candidate; my work on the distinct with-cuts cases did not enter it.

SHA-256 on the original bytes, without this audit:

* ledger.txt 8585867c1dc32ac36321443ee44a03a794ec18c3a75bd07c29df7546b2ba56b0
* replay.txt ef9993c4ecf84201b6fa54e64ae64933b31005f120520eb721706f5a4cdb792a
* theorem.md 00443f171f9491822dd8873ec8f6328306265244d7aeeb6468cd3cb685805352
* turns.cpp 6af687833d7143c14a8480aa7094460d48e6096077420d72051f59d49c58d8d5
* verify.py ce9992df2c2a08a3e05514cc72e04fca3b028e1d0673e6c34fb13b0ec7a935cf
* concatenation in that order 6697e8ec152f00bf0ecfa075b3923b732ee00b3f6cd72e77a91fccfb1d2c438a

## Scope and the original diagram

I checked the absolute citation pins for 2183 (blob 95f54b56), 2086 (a58718b4) and the 1016 note (ea53aabc), and the relative citations on math/main at af665a01c97e6e1b093da8dd421caeca35f26ec4: 1319 (b6e798c7), 1867 (ce051bc8), 1964 (64dc5b7e), 2255 (b01140e3), 2291 (1a167cb6), 2302 (e7df9cf8), 2309 (373f794a) and 2319 (9226d982). The first two star results cover all stars including K2, respectively exactly three and at least four components. The additional cited 2157, 2172, 2180 are comparisons only. The palette interface follows even without an exact nine-distance reduction: the diameter is rare, so at most seven lows are possible by the 171 pairs; 1319 bounds every rich upward step, with initial halvings available if needed.

The cyclic word uses a coordinate exchange at the half-period, not literal repetition of the two step labels. Its simultaneous steps separate components in the forest. The active-only mark argument also holds for fewer than two isolates: see 1964 §2; it is not necessary to invoke the full 1867 theorem outside its stated inactive count. In a fan an intermediate mate has no second diameter; shortening each run retains every nonleaf with both extremes. A component of graph diameter t≥2 therefore has t−1 runs and t−2 different internal opportunities; a missing one is charged on the **actual** outer pair of the three consecutive cells. For t=1 there are none. At h≥3 distinct blocks meet at most once per half-period. Ordinary sides cannot be marked. Mates of a pivot are strictly below one: a diameter in another component crosses both spokes; the resulting noncrossing mate chord would otherwise force the two cross-component diagonals to sum to more than two.

The four-direction bound uses two vertex-disjoint diameters in the nonstar and one in each of two other components. Swapping heads gives gap ≥2ψ between components and ≥2τ inside a component: both swapped lengths D would create a four-cycle. The weaker two-cross-gap count suffices. At 28/25 the cosine of τ+ψ is (1325−√51993)/1568 < 7/10; both angles increase with D. Thus p<.255 for all tests, including h=3. For h≥5 the separate induced matching gives p≤1−2/√5<.106.

The active unit intersection has interior since the bounding-box center has radius ≤D/√2<1. The 2255 arc theorem therefore applies. A retained seam's span is <1, so its only possible unit intersection in the pivot disk lies strictly closer to the pivot than the weak threshold, still impossible at equality. A double selects one actual ordinary side. With no isolate units the exact excess is J−B−β−u−b−i. No original leaf or isolate is dropped in this identity.

At a full doubly selected jump next to a nonsingle-edge block, take its last single advance and the jump itself. Reversal and coordinate exchange give exactly the 2302 seven-site ordering; the actual previous mate may be an intermediate leaf, the two doubles have only their stated contacts and are mutually low. At a full singly selected end with t≥3 and no extra terminal leaves, an intact first switch would give the 2309 literal four-cell reading, in either orientation. Thus each such end uses a terminal leaf insertion or missing first mark. At t=3 the two ends may consume the same mark, so charging at most one is essential. At t≥4 they are distinct. This proves both lower bounds on J−B and their maximum; they are not added. No charge is made at t=2.

## Consecutive jumps through a single edge

The three measured edges belong to distinct components. For h=3 an outer block is a nonstar and its terminal diameter at the third jump is disjoint from the measured terminal diameter even at t=3 with extra leaves. Hence no measured outer pair can be marked there. For h>3 the outer blocks are nonadjacent. This verifies all four outer lows, a stronger fact than just the absence of an outer diameter.

With at least three selections and u≤2, among ten sites outside the six letters and three selected doubles there are at most two further retained mates and u omitted ones. At least six eligible sites remain; mutual diameters among them are allowed. All are low to the doubles. Reading Z,W,N,T,R,S for the two left selections and WN, or exchanging the two halves for RS, gives precisely the slots of 2291; reverse for a doubled right. The rule is not used with u>2.

The use of 2319 is local geometry only, not its long-tree or group hypothesis. For FF the two measured gaps are consecutive among one edge from each block: disjoint crossing chords in the corresponding order have increasing projective directions. At least three further gaps each cost 2ψ. Taking the cosine of the sum of the two measured half-gaps gives the stated FF bound since sin(3ψ)=√p(3−p)/D³. This bound is never used for TWO.

## Independent interval reconstruction

I rebuilt the seven exclusions in independent.cpp with integer grid 2^36. For all except HF translate W to the origin. Then N=(x,0), R=((x+y)/2,H), S=((x−y)/2,H). Full legs and the swapped diameters give H=L(x−y), p=xy. A selected side has the inward intersection; the alternate point misses the opposite unit disks. If RZ=1, the projection of Z on R is (z²+p)/2 in dot-product units. Orientation gives the positive perpendicular component, hence

    D² Z = (z²+p)R/2 + √(z²−(z²−p)²/4) JR.

I intersect this enclosure with the unit-direction formula using w=p/z. Ptolemy gives w≤RT; when both legs are unit, w=RT, T=R−wE. In TWO the inward normals to ZW and TR have signs −JE and +JE respectively, yielding exactly the two branches. WN's extra selection gives X. In each branch the added low pair to the opposite row is YR or YW, respectively. Both XY and all tested non-contact distances are low.

For HF use Q=0, B=(1,0). From the unit intersections at BP, with i=(a−ub)/2, the coordinates of X are also (1−ai/2−L(a)g, ag/2−L(a)i). Since g−L(a)=(a/2−i)(a/2+i)/(g+L(a)), the cancellation-free coordinates in the theorem follow. The second point follows by exchanging a,b and reflection. Ptolemy places u in [0,1]. At the full adjacent jump the sign is negative relative to J(Q−P) because P,K,Q turn positively. I intersect the direct PF and XY squares with the expanded identities. For LAST the ray WZ is counterclockwise from WR and the cosine-law bound puts its deviation strictly below arccos(c/2). The other unit choice gives deviation from WR above π/3 and below π, impossible at R. This yields the clockwise parameter z in [0,1], including closed endpoints in the computation, and the positive rotation from WY to WZ.

I checked the literal low slots, including the fourth axes PK for HF and WZ for LAST. The seven runs use p≤.255 for TWO1,TWO2,FH,HF and p≤.106 for FF,LAST1,LAST2. In TWO and HF eight measured sites leave eleven others; all remaining charts measure seven and require twelve. There is no extra no-cut filter on population slots.

The submitted integer endpoints, signed floor shifts in C++20, 128-bit products, upper reciprocals and adjusted floor roots enclose the needed values. A strict order in disjoint intervals forces a rank increase, with an additional step for each strictly exceeded squared ratio threshold. My independent checker also includes the final forced step to the unit rank and clips measured squared ranges to [1/16384,1]. Closed subdivisions cover all shared faces. With seven known lows the first two anchor circles and both signs cover all choices; with six, cycle the anchors, using the bisector of two missing distances or one allowance for three missing distances. All forced missing entries of a site must share the same low rank; overlap with a known interval may instead be allowed. Both upper ranks occur in every population test. Narrow circumscribed boxes count at most one site by the 1/128 separation, and each fixed pair of true known distances and sign represents at most one point. Counting ambiguous or duplicate choices separately can only relax the test.

The original Python and C++20 cold replays matched both transcripts byte-for-byte. A separate undefined-behavior-sanitized build reproduced the C++ transcript. The independent checker reports zero undecided boxes at all seven charts; see independent.txt. Its primary depths in order are 13,14,14,12,8,12,12.

## Independent word coverage

cycles.py generates **uncompressed** graph diameters in every starting position. It charges t+1 active vertices plus one selection for each t≥2, and an additional active letter and selection per insertion. It builds entire selection and missing-leg vectors by sums before applying local restrictions as cyclic masks. In particular there is no omission at a wrap through an edge. A terminal resource uses separate indices at t≥4 and one shared index at t=3. In LAST, any missing leg meets any selected side of the central jump in one endpoint. Reading through the single edge at the other endpoint toward its adjacent selected full jump puts the missing leg exactly at RZ. Both orientations are therefore covered.

This independently gives 1,493 uncompressed order/u pairs, representing 19,934 step words after weighting by leaf distributions and starting letters, and exactly the reported 250 compressed starts. The twelve categories, including every inserted all-short and mixed category, agree. Among full-state candidates on the uncompressed orders, 105 at h=5 and 12 at h=6 survive the earlier tests; all are excluded by LAST. No other candidate remains.

Independent reproduction (ordinary Python 3, GCC C++20 with assertions):

    python3 -IB cycles.py | diff -u cycles.txt -
    g++ -std=c++20 -O3 independent.cpp -o independent
    ./independent | diff -u independent.txt -
