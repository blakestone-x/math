# The first open dimension of the crossing-antichain conjecture: exact threshold two and all larger mixed thresholds

Research manuscript, 2027-01-01. Analytical proof; independent cold and scoped source checks recorded below.

## Abstract

Felsner, Krawczyk and Micek conjectured in 2010 that a family of mutually incomparable integer vectors in w dimensions, with no two vectors having both a positive coordinate difference at least k and a negative one at most −k, has size at most k^{w−1}. Lasoń, Micek, Streib, Trotter and Walczak established the conjecture for w≤3 in 2014 and identified an obstruction to directly extending their proof to dimension four. We solve the first missing parameter pair k=2,w=4 by a purely analytic compression argument. After compressing one coordinate, each adjacent pair of levels of the same parity is joined by a two-step path. Such a bridge forces one of its endpoint levels to be a singleton, and the two levels together contain at most four vectors. Three levels are possible only with sizes 1,2,1; four or more are impossible. Hence each parity contains at most four vectors and the total is at most eight. The exact result also establishes every mixed four-dimensional threshold (2,k_2,k_3,k_4), with k_i≥2, by the residue-restriction mechanism of the original paper. No computation is required for the proof.

## 1. Definitions and exact result

For integer vectors A,B in Z^w write A≤B if A_i≤B_i for all coordinates. Call them k-crossing if there exist i,j with A_i−B_i≥k and B_j−A_j≥k. A k-crossing-free antichain is a family in which distinct vectors are incomparable and not k-crossing. Let f(k,w) be the maximum cardinality of such a family. For mixed positive integer thresholds k_1,…,k_w, the pair is forbidden if some A_i−B_i≥k_i and B_j−A_j≥k_j. Write f(k_1,…,k_w;w) for the maximum cardinality.

Theorem 1. f(2,4)=8.

Theorem 2. For every 2≤k_2≤k_3≤k_4,

	f(2,k_2,k_3,k_4;4)=k_2 k_3 k_4.                         (1)

Thus the mixed-threshold conjecture of the original source is settled throughout the first previously open dimension whenever the smallest threshold is two. The smallest threshold one is the elementary residue case (credited below). We do not claim all k≥3 in dimension four, or dimensions w≥5 at threshold two.

The source [L] is Lasoń–Micek–Streib–Trotter–Walczak (JCTA 128 (2014), 41–55, arXiv:1205.1824v3), whose Conjecture 1 credits Felsner, Krawczyk and Micek. Their Theorem 2 proves f(k,w)=k^{w−1} for w≤3, while their Theorem 3 gives for w=4,k=2 the upper bound 12. Their Conjecture 14 is the stated mixed extension, and Proposition 15 proves a residue-restriction mechanism from the uniform to the mixed conjecture. The 2025 Rényi Emléktábla problem sheet and Trotter's maintained research-problem page still list the w≥4 question with w≤3 established.

## 2. Compression and short paths (antecedent method, specialized and proved)

Take any 2-crossing-free antichain in Z^4 of cardinality N. Among all families of this size, translated to have fourth coordinate nonnegative, choose one minimizing the sum of fourth coordinates. This is possible by the well-ordering of the nonnegative integers. We use only this single-coordinate compression, not simultaneous minimization of all coordinates. Write A=(a,h), with a∈Z^3 the projection to the first three coordinates and h=A_4.

On the members of the compressed family define a directed graph with these edges:

* a short edge A→B when A_4=B_4+1 and A_i≤B_i for every i≤3;
* a long edge A→B when B_4=A_4+1 and A_i−B_i≥2 for some i≤3.

Every vertex has a directed path to a vertex of fourth coordinate zero. Indeed, if a vertex had no such path, the set R of all vertices reachable from it would have every fourth coordinate positive and would have no outgoing edge to its complement. Decrease by one all fourth coordinates in R, leaving other coordinates unchanged. Pairs inside R or outside R retain their original comparison and crossing status. For A∈R and B outside, the only way to create a new comparability (including equality) is to make the shifted A≤B where this failed originally; then A_4=B_4+1 and A_i≤B_i for i≤3, which is a short edge out of R. A new 2-crossing must have B_4−A_4 originally equal to one and A_i−B_i≥2 in some other coordinate, which is a long edge out of R. The opposite comparability or crossing cannot be created by decreasing A_4. Both are impossible by reachability. Thus the shift preserves cardinality and all required properties, with fourth coordinates still nonnegative and a strictly smaller sum, contradiction.

In particular the attained fourth-coordinate values form a consecutive interval from zero: a path from a largest value to zero, changing the fourth coordinate by exactly one each step, visits every intervening height. For any attained height h≥2, there is a directed path of two **short** edges from some vector at height h to one at height h−2. To see this, choose a shortest path, minimizing over all starting vertices at height h and all ending vertices at zero. It has length at least two. If one of its first two edges is long, then either it begins by ascending to h+1 and must later revisit h, or it descends once and ascends to h on the second edge. In either case the suffix starting at that later height-h vertex is shorter, contradiction.

Along a short edge the three projected coordinates are nondecreasing, and at least one strictly increases, since otherwise the endpoints would be comparable. Along a two-short-edge path from X to Y, the height drops by two. Since the family is 2-crossing-free, every projected coordinate difference Y_i−X_i is at most one. Thus

	Y_i−X_i∈{0,1} (i≤3), and at least two of them equal one.     (2)

There cannot be a four-short-edge path. Its height drops by four and at least four unit increases occur among the three nondecreasing projected coordinates, so one increases by at least two, producing a 2-crossing.

These are precisely the relevant short/long compression devices of [L, Claims 8–9], with the elementary specialization k=2. The next two sections supply the new use of the three remaining coordinates. The original paper explicitly points out in §6.6 why simply repeating its earlier counting proof for w=4 and general k does not work.

## 3. Two neighboring levels of one parity

Fix a parity s∈{0,1}, and consider the occupied levels with fourth coordinate s+2j, for j≥0. They are consecutive because the occupied heights form an interval. A pair of neighboring levels, lower L and upper U, can be viewed as two nonempty finite families of projected triples in Z^3. There is, by Section 2, a two-short-edge path from some X∈U to some Y∈L, satisfying (2). We call this a bridge; the intermediate vector need not have the same parity.

Since any A∈L and B∈U differ by two in the fourth coordinate (B_4−A_4=2), 2-crossing freeness implies

	A_i≤B_i+1 for each i≤3.                                  (3)

Set

	M_i=max_{A∈L} A_i,       m_i=min_{B∈U} B_i,
	C={i:M_i=m_i+1}.

Thus M_i≤m_i+1, and at an inactive coordinate i∉C we have M_i≤m_i by integrality. At active coordinates define

	S_A={i∈C:A_i=M_i},      T_B={i∈C:B_i=m_i}.

For every cross-level pair A,B the coordinates where A_i>B_i are exactly S_A∩T_B, with difference one there. This follows from (3) and the bounds M_i,m_i. They have at least one such coordinate because otherwise the two original vectors would be comparable (the lower-level vector would be ≤ the upper-level vector in every coordinate).

Now specialize to the bridge endpoints X∈U,Y∈L, for which Y≥X coordinatewise. At an inactive coordinate,

	Y_i≤M_i≤m_i≤X_i≤Y_i,

so all four values are equal. At an active coordinate, the possibilities for Y and X are exactly

	i∈S_Y∩T_X:       Y_i=m_i+1, X_i=m_i;
	i∈T_X\S_Y:       Y_i=X_i=m_i;
	i∈S_Y\T_X:       Y_i=X_i=m_i+1.

An active coordinate cannot lie outside the union S_Y∪T_X, because there Y_i≤m_i<X_i. Hence

	S_Y∪T_X=C,       |S_Y∩T_X|≥2,                            (4)

where the last inequality follows from (2). There are only three projected coordinates. Therefore the total number of coordinates in the two disjoint exclusive sets T_X\S_Y and S_Y\T_X is at most one.

Any A∈L other than Y must exceed Y in some projected coordinate by incomparability at the same height. The only coordinates where this is possible are T_X\S_Y: the other coordinates are already at their lower-level maxima M_i, by the explicit list and the inactive equality. If T_X\S_Y is empty, it follows that L consists of Y alone. If it is nonempty, it contains just one coordinate j, and every other A∈L must have A_j=m_j+1=M_j. These other vectors have a common fourth coordinate and common j-coordinate. Deleting these coordinates leaves mutually incomparable, 2-crossing-free pairs of integer coordinates, so there are at most two of them: the elementary f(2,2)=2. Therefore |L|≤3.

Symmetrically any B∈U other than X has some coordinate strictly smaller than X, and that coordinate must lie in S_Y\T_X. If that set is empty, U is a singleton; if nonempty, it consists of one coordinate fixed at m_i among the other B's, so there are at most two such other B's. Thus |U|≤3.

Because the two exclusive sets together have size at most one, at least one is empty. We have proved:

**Neighboring-level lemma.** For every pair of consecutive occupied levels of a fixed parity, at least one level is a singleton, and their combined size is at most four.     (5)

In the use of f(2,2)=2 above one can avoid invoking any general result: three incomparable pairs can be sorted by their first coordinate strictly increasing, with the second strictly decreasing, so the first and last differ by at least two in both opposing coordinates.

## 4. The only three-level configuration

Let r be the number of occupied levels of a fixed parity. If r=0 there is nothing to bound. If r=1, that level is a 2-crossing-free antichain of projected triples, hence contains at most four vectors by the known theorem f(2,3)=4 of [L]. If r=2, the neighboring-level lemma gives at most four total.

Suppose r≥3. Every internal level has two incident bridges, one from the immediately higher level down into it, the other from it to the immediately lower level. The endpoint of the first bridge and the starting point of the second must be distinct, because if they were the same vector their concatenation would give a four-short-edge path, which was excluded in Section 2. Consequently every internal level contains at least two vectors. If r≥4, two consecutive internal levels both contain at least two, contradicting (5). Hence r≤3.

We are left with r=3. The two extreme levels are singletons by (5); denote the bottom projected triple by B and the top triple by T. Let X be the middle starting point of the lower bridge, and Y its ending point from the upper bridge. They are distinct. By (2),

	B−X∈{0,1}^3,    Y−T∈{0,1}^3,
	|{i:B_i−X_i=1}|≥2,    |{i:Y_i−T_i=1}|≥2.              (6)

Because the extreme fourth coordinates differ by four, no 2-crossing implies B_i−T_i≤1 for each i. Since X,Y are distinct members of the middle level, they are incomparable. In particular there is some coordinate j with X_j>Y_j. By (6) and the preceding bound,

	X_j≤B_j≤T_j+1≤Y_j+1.

Integrality forces equality at all these bounds except X_j>Y_j:

	B_j=X_j=T_j+1,       Y_j=T_j.                           (7)

Thus j belongs to neither support set in (6). Each support set has at least two elements among three, so both supports are exactly the other two coordinates. In other words, for every i≠j,

	X_i=B_i−1,           Y_i=T_i+1.                          (8)

Let Z be any projected triple in the middle level. Comparing the middle height with each extreme height as in (3) proves

	B_i−1≤Z_i≤T_i+1 for every i.                             (9)

If Z were distinct from both X and Y, then incomparability with X would require Z_i<X_i in some coordinate, and by the lower bounds in (8)–(9) that coordinate must be j. Similarly incomparability with Y would require Z_i>Y_i in some coordinate, and the upper bounds force that coordinate to be j as well. Equation (7) then gives

	T_j=Y_j<Z_j<X_j=T_j+1,

impossible for an integer. This rules out every third middle vector. Since the two bridge endpoints are distinct, the middle level contains exactly two vectors. The level sizes are 1,2,1 and again the total for this parity is four.

In all cases there are at most four vectors of each fourth-coordinate parity. The entire compressed antichain therefore has size at most eight, and compression preserved the original size. The standard matching lower construction from [L] is

	{(a_1,a_2,a_3,−a_1−a_2−a_3): a_i∈{0,1}}.

Its eight vectors are pairwise incomparable because the coordinate sum is constant, and no pair is 2-crossing because only the fourth coordinate can differ by magnitude at least two. This proves Theorem 1.

The essential new observation is (4), obtained by intersecting a pair of three-element coordinate support systems at the actual bridge endpoints. When the dimension increases, the two exclusive sets can both be nonempty, so this argument does not imply the higher-dimensional conjecture.

## 5. Every mixed threshold with smallest coordinate two

We apply the residue-restriction reduction of [L, Proposition 15], giving the short proof in this case to specify the exact strength.

Let A be a (2,k_2,k_3,k_4)-crossing-free antichain, with k_i≥2. For each j=2,3,4 choose an arbitrary two-element subset R_j of the residue set {0,…,k_j−1}; retain only the vectors whose jth residue lies in R_j for all three j.

For j≥2 write an integer z uniquely as k_j q+r, with 0≤r<k_j. If r∈R_j, replace this coordinate by 2q+rank_{R_j}(r), where the two residues receive ranks 0 and 1 in increasing order. Leave the first coordinate unchanged. The replacement is strictly increasing on its domain, so preserves distinctness and all coordinate order comparisons. Moreover if two replacement values differ by at least two in a given direction, the original values differ by at least k_j in that direction. To check this, if the two quotients are equal their replacement difference is at most one; if the higher quotient exceeds the lower by one and the higher residue is smaller, their difference is exactly one; every remaining case has either quotient difference at least two or quotient difference one with higher residue at least lower. In both remaining cases the original difference is at least k_j. The first coordinate has threshold two already. Thus the transformed retained family is a 2-crossing-free antichain in Z^4, with at most eight members by Theorem 1.

Summing this bound over all independent choices R_j gives

	|A| ∏_{j=2}^4 (k_j−1) ≤ 8 ∏_{j=2}^4 binom(k_j,2).

Indeed a vector's residue at coordinate j is contained in exactly k_j−1 two-element subsets. Cancellation yields |A|≤k_2k_3k_4. The matching lower construction from [L] takes 0≤a_j<k_j for j=2,3,4 and a_1=−a_2−a_3−a_4. All vectors have constant rank and only their first coordinate can reach the corresponding crossing threshold, so no pair is forbidden. This proves (1).

For completeness if the smallest threshold is one, the analogous one-residue restriction reduces all coordinates to threshold one, where each retained family has at most one vector; summing gives the known product of the other three thresholds. This is not newly claimed. The present advance is precisely the min-two slice of the mixed conjecture (in dimension four).

## 6. Source, attribution and limitations

[L] Michał Lasoń, Piotr Micek, Noah Streib, William T. Trotter and Bartosz Walczak, *An extremal problem on crossing vectors*, Journal of Combinatorial Theory Series A 128 (2014), 41–55, arXiv:1205.1824v3, actual full text https://arxiv.org/pdf/1205.1824 . Conjecture 1 is credited to Felsner, Krawczyk and Micek (2010). Theorem 2 solves w≤3; §4 Claims 8–9 provide the compression method, §5 Proposition 15 gives the residue-reduction equivalence, and §6.6 explicitly discusses the obstruction at w=4. The lower constructions used here are also from this paper. The support intersection lemma and the three-level theorem in §§3–4 are the new analytical argument.

[T] W. T. Trotter, *Selected Research Problems*, maintained author page updated January 23, 2024, section “An Extremal Problem for Vectors,” https://trotter.math.gatech.edu/rprob.html . The literal historical question and w≤3 status are recorded there.

[R] Rényi Emléktábla problem sheet, 2025, printed problem section p17, https://users.renyi.hu/~emlektab/emlektabla6problems.pdf , repeats the exact general crossing-vector conjecture and w≤3 known scope. Current and raw prior screens are scoped to this first missing pair and its direct mixed consequence.

This is a purely mathematical proof; no assumption about a finite search, compression heuristic, or SAT solver enters. A separate exact finite diagnostic independently confirms nonexistence of a size-nine family after rank compression, but it is not necessary to either theorem. For reproducibility, see the companion Python program `FelsnerKrawczykMicek-FourDimensionalTwoCrossing-ExactFiniteCertificate-Optimized-20270101.py`. Compress every coordinate of nine points by replacing distinct values with consecutive ranks 0,…,8. This preserves all strict comparisons, and cannot increase a coordinate difference. Translate a point of maximum coordinate sum to zero; every other point then has nonpositive sum, both positive and negative coordinates, and no opposite differences of magnitude at least two. Its negative coordinates are at least −8; its maximum coordinate is at most 3 (if some positive is at least two, all negative coordinates are at least −1 and the total is nonpositive). This yields 3,424 candidates. Two selected points must have distinct residues mod two, and their coordinate spans are at most eight. Coordinate permutations reduce the eight nonzero residue choices to 365 exact orbits. The program exhaustively branches over one candidate per residue, deleting a candidate only when it has no compatible value in another domain, its value is beyond a missing intermediate compressed coordinate level, or the parity counts make its mandatory intermediate levels impossible. All of these are necessary conditions; singleton domains with nonempty pair supports would yield a genuine witness. The actual integer-only run found all 365 orbits UNSAT, with 1,951,276 recursion nodes (114.28 seconds). A second, distinct exact integer-SMT encoding also returned UNSAT. These are diagnostics only; the proof in §§2–5 does not rely on them. The arbitrary-threshold, four-dimensional and threshold-two, higher-dimensional questions remain open in the present work.

Verification receipt: root, discovery and prior independently cold-reconstructed the exact mathematical proof (17,565 bytes) and all found no gap. Current direct primary source, author problem list and recent 2025 exact problem sheet were checked. Raw WRS 14,045 and AIRR 5,264 records, and own normalized repository snapshot eb5c316, contained no exact match in the targeted crossing-vector/antichain, author, and mixed-threshold queries. These are scoped searches, not absolute novelty guarantees.
