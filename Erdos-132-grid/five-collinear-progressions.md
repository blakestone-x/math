# Five collinear anchors, arithmetic progressions, and the seventeen-point rare-distance case

Let a *rare* distance in an \(n\)-point configuration mean one occurring on at most \(n\) unordered pairs. The following computer-assisted results concern **at most eight distinct positive Euclidean distances**.

1. If the configuration contains a five-term arithmetic progression on a line, it has at most **19** points. After fixing the five ordered anchors at \((0,0),\ldots,(4,0)\), there are exactly **117**, **16**, and **1** configurations of sizes 17, 18, and 19, respectively (without quotienting by the remaining symmetries). Each has precisely four rare squared distances: **9, 12, 13, 16**. All have squared-distance set \(\{1,3,4,7,9,12,13,16\}\). The unique largest configuration is the classical side-three hexagonal patch on the triangular lattice, not a new construction: see [Erdős and Fishburn, Fig. 4 and Table 1](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf).
2. If five collinear anchors contain a four-term arithmetic progression but are not themselves a five-term progression, the configuration has at most **12** points.
3. If five collinear anchors determine exactly five distinct distances on their line, their three possible normalized types (up to reflection) have sharp total-size bounds **12, 12, 9**, as tabulated below.

**Consequence.** A 17-point counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132) could have at most five points on a line by the [six-anchor bound](https://github.com/blakestone-x/math/blob/e8a0ef1649dd68880350a6f586d49c705130a614/Erdos-132-grid/six-collinear.md). If it has five, those five must determine at least **six** line distances and contain **no four-term arithmetic progression**. Indeed the diameter is rare by the planar diameter theorem, and eight nonrare lengths would already require \(8\cdot18>136\) pairs. Thus there could be at most eight lengths in total. Five anchors with only four line lengths form an arithmetic progression: after translating the minimum to 0 the anchor set is closed under positive differences, so repeatedly subtracting its smallest positive member forces precisely consecutive multiples. These results do not settle five arbitrary collinear anchors, the 17-point case, or the unrestricted problem.

## Exact ordered-palette search for fixed anchors

Run [verify_five_anchor_palettes.js](verify_five_anchor_palettes.js) with Node.js 18 or later; no packages. The unknown palette entries range over the **reals**. The computation is an exact arrangement-of-affine-subspaces proof, not a finite grid of distances.

Let the five fixed integer anchors have coordinates \(0=a_0<a_1<\cdots<a_4\), and let \(S\) be the set of their squared distances. Pad any smaller palette by unused positive reals so that there are exactly eight colors \(0<C_1<\cdots<C_8\). Enumerate the positions of the known members of \(S\) in this list; the other \(u=8-|S|\) entries are real variables.

For an added point \((x,y)\), put \(r_i=(x-a_i)^2+y^2\). The weak order of these five radii changes only when \(2x=a_i+a_j\). Checking all those breakpoints and one rational representative per complementary interval gives all possible weak orders, including ties. For each, assign the distinct ranks any increasing subset of palette indices. Each \(r_i\) is now an affine function of the \(u\) unknown colors. Subtract the first two circle equations and put \(b=a_1\). The entire candidate is described by
\[
  2b x=r_0-r_1+b^2,\qquad h=y^2=r_0-x^2,\qquad
  b r_i+(a_i-b)r_0-a_i r_1+b a_i(b-a_i)=0\quad(i=2,3,4).
\]
The last three equations cut out a rational affine subspace for the tuple. On every compatible palette this tuple produces at most two geometric points; if \(x,r_0\) are already constant we discard \(h<0\) and give a zero-height tuple weight one. Positive colors rule out the original anchors themselves. Rational row reduction and Fourier–Motzkin elimination check feasibility of the strict ordering of all colors on each subspace.

Search intersections of tuple subspaces, starting at the unrestricted palette space. A tuple is *active* on a flat if its equations hold identically there. Each other compatible tuple either gives a proper intersection or cannot appear there. Branch on each distinct proper intersection, deduplicating by reduced row space. If even the sum of weights of all compatible tuples falls short of the target number of added points, no deeper branch can hit the target. This covers all qualifying configurations: intersect the flats of their actual tuples successively; every tuple of that configuration is active at the final intersection.

For an AP of five, the threshold is twelve added points. Over the 70 orders of four old and four unknown colors, the program finds 2,100 feasible tuples and visits 1,961 flats. At 104 flats the active weight reaches twelve; 24 are positive-dimensional. **At every one of these flats the active point coordinates \(x\) and squared heights \(h\) are constant rationals**, even if some unused palette variable is free. The checker verifies this rather than assuming it. Enumerate subsets of the resulting points and retain only those using at most eight distinct squared distances including all anchor distances. Permitting unused colors to be chosen freely in this final check only relaxes the constraint; any retained subset is itself an actual eight-or-fewer-distance set.

Pair comparisons are exact. For signed heights \(\epsilon\sqrt h,\delta\sqrt k\) the squared distance is \((x-z)^2+h+k-\epsilon\delta\sqrt{4hk}\). Rational radicals are simplified. Otherwise the rational part, sign and positive rational radicand form a unique key: if two such expressions have different rational parts and are equal, isolating and squaring shows the supposedly irrational radical is rational. The code uses BigInt fractions and an integer square root.

Precisely one critical flat permits twelve or more additional points; it fixes the entire palette to \(\{1,3,4,7,9,12,13,16\}\). For this palette, circle intersections with the first two anchors, filtered against the other three, give exactly 20 signed candidate points. The final subset search counts configurations, including actual pair multiplicities. The sole 19-point configuration consists of the five anchors plus the seven positions below and their reflections across the anchor line:
\[
(1/2,\sqrt3/2),(3/2,\sqrt3/2),(5/2,\sqrt3/2),(7/2,\sqrt3/2),
(1,\sqrt3),(2,\sqrt3),(3,\sqrt3).
\]
For sizes 17 and 18 the counts above are anchored configurations, **not** counts up to similarity.

The same method, with thresholds small enough to certify both the upper bounds and witnesses, gives:

| Fixed integer anchors | Sharp maximum size |
| --- | ---: |
| 0,1,2,3,5 | 12 |
| 0,1,2,4,5 | 12 |
| 0,2,3,4,6 | 9 |
| 0,3,4,5,6 | 9 |
| 0,1,2,4,6 | 9 |

For five anchors determining five line distances, \(|A-A|=11=3|A|-4\); the two-summand \(3k-4\) theorem puts them in an arithmetic progression of at most \(11-5+1=7\) positions. See [Grynkiewicz, Eq. (1)](https://doi.org/10.1016/j.jnt.2020.03.007) and the [real-to-integer reduction](https://github.com/blakestone-x/math/blob/e8a0ef1649dd68880350a6f586d49c705130a614/Erdos-132-grid/seven-collinear.md). Enumerating five normalized anchors in \([0,6]\), the first three rows of the table are exactly the possible types up to reflection.

## A moving fifth anchor: \(0,1,2,3,t\)

Run the independent companion stage [verify_ap4_fifth.js](verify_ap4_fifth.js). This is needed because the parameter \(t\) may be an *arbitrary real number* distinct from the four fixed anchors. If six or more points lie on the anchor line, use the previous sharp bound 12. Otherwise it suffices to count **off-line** extensions of our five anchors.

Generically, the squared line palette \(S(t)\) consists of seven polynomials: \(1,4,9\) and \((t-i)^2\) for \(i=0,1,2,3\). Collisions among formally distinct members occur at thirteen rational parameter values (including invalid coincident anchors); normalize the valid exceptions to integer sets. Up to reflection they yield AP5 and four non-AP types already handled by the preceding table. At all other parameters only one additional squared-distance color is available. Since a circle about an added point meets the line at most twice, at least three of its five anchor radii are old. Pick two old radii \(r,s\in S\) at anchors \(a,b\). Set
\[
 D=2(b-a),\quad N=r-s+b^2-a^2,\quad x=N/D,\quad H=rD^2-(N-aD)^2.
\]
The squared height is \(H/D^2\); discard identically zero heights here. At an anchor \(c\), the squared radius times \(D\) is
\[
 T_c=Dr+(c-a)((c+a)D-2N).
\]
Both \(T_c\) and the scaled old radii \(Dw\), \(w\in S\), have degree at most three. The checker finds at least two formally distinct \(T_c\) outside the old list for every remaining assignment. With only one new color, either one of those two equals some old value, or they equal each other. Hence \(t\) is a root of one of finitely many explicit **nonzero** integer polynomials of degree at most three.

Factor these polynomials by the rational-root theorem. For each irreducible factor test identities by divisibility, dropping vanishing denominators, zero heights, and the line collisions already treated. Deduplicate the candidate values of \(x,h\) by cross multiplication modulo the factor. Count two signs even where height would be nonreal, which is a safe upper bound. Candidates using one new color must share that color; include the old-only candidates in every group. Across 76 factors with surviving candidates, the maximum weight is two added points. Thus noncollision configurations with only five points on the line have at most seven points total. This completes the AP4 case by the finite exceptions and the six-anchor bound. No priority or independent peer-review claim is made.
