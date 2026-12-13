# Audit of the two nonstar trees obstruction (2302)

**PASS.** Independent nonauthor mathematical and computational review of both the seven-site obstruction and the stated weak/no-cut application at order nineteen. No strict-gap, unrestricted forest or general conjecture claim. This is internal review, not formal verification or external peer review.

Source SHA-256:

    theorem.md 139b82a162b85836a5ed0086fc40272b2baf9c31bc8bf0f1e10e5de804cff07e
    turns.cpp  ba3561d7b1a30fdce038d09d38d4d6a31cb9181966e0f921762a7959b6c1e2cf
    replay.txt fd32f1077cd03b26924b08343ae3468656d83f996470bd598355605fcd1c50f9

Alphabetic concatenation: 085437f7a0e8396d69d1ed69c5e2cac0a2db7709602eb84415282e050b41b002. The submitted checker reproduces its replay under GCC C++20 at -O3 and also at -O2 with undefined-behavior sanitization and standard-library assertions.

## Geometry and ranks

1. In the chosen orientation the equal diagonals and crossed unit legs force reflection across the perpendicular bisector of $WN$. The larger distance from $W$ puts $R$ on the right. Subtracting squares gives $D^2-1=xy$. In particular $D\le\sqrt2$ without a separate directional bound. The alternate intersections for the two unit doubles miss an opposite disk since the relevant heights sum to at least $\sqrt3$. The determinant of $RW,RZ$ is negative in the indicated cyclic order. Rotating $(-a,-h)$ clockwise by the short angle and subtracting that vector gives $(ak-hs,hk+as)$, exactly as tested.
2. The 21 measured pairs consist of three diameter edges, six prescribed unit edges, two optional slots at most one, and ten compulsory lows. The latter include two duplicates by reflection. The ten tested slots are precisely the eight nonredundant compulsory lows and two optional ones. Expanding squared distances to $Z$ verifies the signs of both $u$ terms and the two height terms. Replacing a possibly unit optional slot by the already measured $x^2$ can only relax the exclusion. The half-chord control yields the stated seven nonoverlapping low bands, so an obstruction from ranks alone would be suspect.
3. Each strict interval link implies an actual rank increase. The extra factor-four steps use squared distances and only strict gaps. The graph walk starts at one link and appends six more, hence rejects only with eight distinct ordered lows. Each rank relaxation is valid independently, even if the loop stops early.
4. The application may use the cited 1016 nine-distance reduction. In fact the required hypothesis follows without its exact-count conclusion: ten or more distances require at least nine rich lengths, impossible on 171 pairs. If there are fewer than seven lows, prepend halvings to the increasing list through one using 1319. The local theorem requires membership, not attainment of all entries.

## Population test

The greedy separated intervals designate particular measured values in any fixed realization. They are genuinely different lows, even though one interval can contain several numerical possibilities. The unit and diameter values are **both** added. For seven lows, each remaining site has a known ordered pair at $X,Y$; each pair and sign yields at most one point. For six, there is at most one unknown low. Every site with two known distances has an anchor reading with those two known, and in the second or third reading the omitted distance can be required missing if the first reading was unavailable. For exactly one known distance the two equal missing ones place the point on the bisector. The signed projection from the third center onto that bisector gives the formula in the packet. Three unknown distances permit at most the circumcenter. This enumeration allows every upper-rank incidence, including a diameter to any anchor, further measured site or auxiliary.

The forced intersection for unrecognized or stipulated missing values is a necessary condition only; no common missing value across different auxiliary points is imposed. Merger uses a strict squared diameter below $1/16384$ for the entire combined rectangle. A wide unmerged box still has capacity one for its fixed algebraic label and sign. At capacity twelve the implementation need not retain more candidates. The indexing reserves exactly one place for the circumcenter in the six-low branch. At tangency both signs are retained. Coordinates within $D\le\sqrt2$ of $W$ lie in the clipping box. No assumption $D\le1.12$ is needed or used.

I checked signed product rounding, positive reciprocal bounds, corrected roots, sign-changing squares, the separation test, the low-base defer and the closed eight-child split. In C++20 the signed right shift rounds down; the negated shift rounds up. Products are widened before multiplication. The constructors used on the finite calls and the checked endpoint bounds leave room for additions and sign changes. The actual replay has no open leaf.

## Original-tree interface

The original half-period consists of two runs by 1964 §§1–3. In each, a repeated single-coordinate step inserts a leaf inside a fan, not a terminal jump. At least two nonleaves in each tree retain degree two after pruning, so the retained path has at least three edges. Each nonrepeated switch gives at most one extra active mark in addition to the four possible legs. The original bound $e\le a-u-2$ thus debits every missing leg. Distinct terminal edges ensure ordinary sides are not crossed legs. The other component's diameter excludes unit or diameter chords between mates by strict diagonal sums. Two cross-component direction gaps force $D<\sqrt2$ for the active-disk interior; 2255 §2 eliminates precisely the strict inner mates from the visible list. At the weak boundary the displacement of a seam double from its pivot is still strictly below $w$.

Consequently $j\ge3+u+i+b$ gives a fully marked and doubly selected jump. At its arriving edge the terminal leaf is the coordinate which just advanced. The immediately preceding mate is available on the original word, including when it is a pruned leaf. The next advance in both coordinates yields the cyclic order and separates $Z$ from $N,S$ by component. The selected doubles have **exactly** their two active supports and, by no cuts, a mutually low distance. Thus all hypotheses hold. Exactly $(a-5)+(19-a-2)=12$ sites remain. Their original ranks and minimum separation apply, regardless of whether any are additional diameter endpoints.

## Independent computations

Run

    g++ -std=c++20 -O3 -Wall independent.cpp -o independent
    ./independent
    python3 -IB orders.py

and compare the concatenated output to [independent.txt](independent.txt).

My second interval certificate uses a $2^{-40}$ grid, signed floor division with direct denominator endpoints, $s=\sqrt{k(2-k)}$, direct squared norms instead of the expanded $Z$ formulas, a sorted rank DAG, disjoint extraction in the reverse order, and **no cell merging**. The capacity filter simply overcounts every viable formula and sign. It closes the full cube in 380,265 visits, depth fourteen, with 23,595 bound, 280,104 rank and 29,033 capacity leaves and zero open. Neither a tight $D$ cutoff nor any hull hypothesis enters.

The discrete diagnostic generates both original run words over $8\le a\le16$ ($j\ge3$), allowing one restored leaf ($u\le1$). It computes eligible marks independently by strict opposite-diagonal tests. The 1,428 raw word readings give 3,408 ledger assignments with 5,520 full-jump witnesses, 224 using a restored $Z$. Every witness has the stated order, rank requirements and twelve-site complement. Counts are for necessary data, not realized configurations.
