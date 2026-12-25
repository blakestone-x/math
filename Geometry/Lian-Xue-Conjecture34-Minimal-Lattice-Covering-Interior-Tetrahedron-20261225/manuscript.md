# A three-dimensional counterexample to Lian--Xue Conjecture 3.4

Research manuscript, 2026-12-25. Mathematics independently reconstructed and checked in two internal AI-assisted audits (a reviewer and the research director), with exact integer checker replay. No external human referee acceptance, formal proof-assistant verification, or established novelty priority is claimed.

## 1. Statement and context

In Lian and Xue, *Minimal covering bodies and a Minkowski-type criterion for lattice coverings*, arXiv:2606.14584v3 (13 September 2026), Conjecture 3.4, the authors ask whether every translate of a full-dimensional lattice polytope contained in an inclusion-minimal lattice covering convex body must have all its vertices on the body's boundary. Their Proposition 4.1 constructs a different twelve-vertex minimal covering body for a lattice of index 84, using the Dougherty--Faber and Forcade--Lamoreaux 84-shape. We adapt the geometric shape but use an index-104 lattice, exact new covering and forced-minimality certificates, and an interior tetrahedron. The idea of characterizing inclusion-minimal covering bodies by necessary local points and tangent cones is also treated by Codenotti, Freyer, and Krivokuca, arXiv:2606.14442v1.

Theorem. There exist an inclusion-minimal convex covering body H and a full-rank lattice L in R^3 such that H contains a translate of a full-dimensional L-lattice tetrahedron wholly in its interior. In particular, Conjecture 3.4 is false, even with the stronger opposite conclusion that all four vertices can lie strictly inside.

This concerns inclusion minimality with L fixed, not least volume or minimum covering density.

## 2. Exact body and lattice

Let D = {x in R^3: x_i >= 0, sum_i x_i <= 1}, and U = {u in [0,1]^3: sum_i u_i >= 2}. Thus U is the inverted unit tetrahedron with vertices (1,1,1), (0,1,1), (1,0,1), (1,1,0).

Define
    H = 8D + U,
    L = { (a,b,c) in Z^3 : a + 32b + 57c = 0 mod 104 }.
The lattice has full rank and index 104 because the map Z^3 -> Z/104Z given by r(a,b,c)=a+32b+57c mod 104 is surjective (r(1,0,0)=1).

The body H has the following exact halfspace description:
    0 <= x_i <= 9                 (i=1,2,3),
    1 <= x_i+x_j <= 10            (1 <= i<j <= 3),
    2 <= x_1+x_2+x_3 <= 11.         (2.1)

Indeed necessity is immediate for x=v+u, v in 8D, u in U. Conversely, set u_i=min(x_i,1), v_i=(x_i-1)_+. We have sum u_i >= 2: if at least two x_i >= 1, this is immediate; if exactly one x_i >=1, the other two sum to at least 1 by (2.1); otherwise sum u_i=sum x_i >=2. For the sum v_i, let I={i:x_i>1}. If |I|=0 it vanishes; for every nonempty I, (2.1) gives sum_{i in I} x_i <= 8+|I|. Hence sum v_i <=8. Thus u in U and v in 8D.

In particular H is a full-dimensional compact convex polytope, H is contained in 11D, and
    H = conv( U union (8e_1+U) union (8e_2+U) union (8e_3+U)).
The equality follows from distributivity of Minkowski sums over convex hulls when U is convex. Its explicit twelve extreme vertices, though unnecessary for the proof, are the three permutations of (0,1,1), the three permutations of (9,1,1), and the six permutations of (9,1,0).

## 3. Exact lattice covering

Every point of R^3 is z+f with z in Z^3 and f in [0,1]^3. It suffices for each residue r of z to find a nonnegative integer q having that residue such that q+f is in H. Then z-q is in L.

Let s=q_1+q_2+q_3. For s=2,...,8, all nonnegative integer q with at least two nonzero coordinates have q+[0,1]^3 contained in H. To see this, each coordinate q_i is at most 7 because the other coordinates have positive sum. All pair sums of q are at least 1 and at most 8, and s+3<=11. This verifies every inequality in (2.1). Enumerating these integer triples yields exactly 140 whole cubes, with 96 distinct residues. The following table lists the new residues first reached at each s. It is obtained by finite loops i=0,...,s and j=0,...,s-i, k=s-i-j, omitting the three axis triples; all entries are calculated with i+32j+57k modulo 104.

s | number of triples | new residues
2 | 3 | 33,58,89
3 | 7 | 11,17,34,42,59,65,90
4 | 12 | 12,18,35,43,49,60,66,68,74,91,97,99
5 | 18 | 2,13,19,21,25,27,36,44,50,52,61,67,69,75,81,92,98,100
6 | 25 | 3,5,9,14,20,22,26,28,37,45,51,53,57,62,70,76,78,82,84,93,101
7 | 33 | 4,6,10,15,23,29,31,38,41,46,54,63,71,77,79,83,85,94,102
8 | 42 | 7,16,24,30,32,39,47,55,64,72,73,80,86,88,95,103

The missing residues are 0,1,8,40,48,56,87,96. Write f=(a,b,c), S=a+b+c. For each missing residue the following row specifies two integer q values with that residue and complementary closed subsets of the cube, for each of which q+f is in H.

r | first q and condition | second q and condition
0 | (5,1,3), S<=2 | (0,0,0), S>=2
1 | (0,8,1), b+c<=1 | (1,0,0), b+c>=1
8 | (3,1,5), S<=2 | (8,0,0), S>=2
40 | (8,1,0), a+b<=1 | (0,0,8), a+b>=1
48 | (6,1,2), S<=2 | (0,8,0), S>=2
56 | (4,1,4), S<=2 | (0,5,0), S>=2
87 | (3,2,4), S<=2 | (0,0,7), S>=2
96 | (7,1,1), S<=2 | (0,3,0), S>=2

Every row can be checked by substituting its condition and 0<=a,b,c<=1 in (2.1). For instance S>=2 implies every pair sum of the fractions is >=1, and the converse is not needed. For r=1, b+c<=1 implies S<=2, so (0,8,1)+f is admissible; b+c>=1 implies S>=1, so (1,0,0)+f is admissible. For r=40 the same argument uses a+b. To make all the finite checks explicit, the accompanying exact JavaScript verifies each region by enumerating its cube vertices. A cube cut by a coordinate-subset-sum equal to an integer has only binary vertices: an intersection point on a cut plane and a cube edge has one variable coordinate, which is forced integer by the cut equation; other vertices are original cube vertices. Thus affine inequalities holding on those vertices hold throughout the cut region. Closed halfspaces cover their common boundaries too. This proves H+L=R^3.

## 4. Inclusion minimality: four forced tetrahedra

Let H' be any convex subset of H whose L-translates cover R^3. We show H'=H (for a convex body H' it is closed, as required in the definition).

For q in {0,8e_1,8e_2,8e_3}, the residue r(q) is respectively 0,8,48,40. Each q is the unique nonnegative integer triple of its residue with coordinate sum <=8. This is a small finite calculation over exactly binom(11,3)=165 triples: i=0,...,8, j=0,...,8-i, k=0,...,8-i-j. The attached integer checker enumerates the four lists exactly:
    r=0: (0,0,0)
    r=8: (8,0,0)
    r=48: (0,8,0)
    r=40: (0,0,8).

Take f in (0,1)^3 with S>2. We have q+f in H. If p in 11D is congruent to q+f modulo L, then p=q'+f for an integer triple q' with r(q')=r(q). Since p_i>=0 and 0<f_i<1, q'_i>=0. Since sum p_i<=11 and S>2, sum q'_i<9, hence sum q'_i<=8. Uniqueness forces q'=q. Thus q+f is the unique point of its L-coset in 11D, and in particular the unique one in H. The fact that H'+L covers implies q+f in H'. Such f are dense in U, so closedness gives q+U contained in H' for all four q. Convexity now yields H contained in H' by the sum-of-hulls identity of Section 2. Therefore no proper convex subbody of H covers. H is inclusion-minimal for L.

The use of strict inequalities 0<f_i<1 and S>2 is important: uniqueness need not hold on the boundary of U, but closure suffices to force the entire tetrahedron.

## 5. A lattice tetrahedron wholly in the interior

Set
    p0=(2,1,7), p1=(0,2,1), p2=(1,7,0), p3=(7,0,2).
All four integer points have residue 17 modulo 104. Indeed their unreduced residues are 433,121,225,121 respectively. (These unreduced integers follow directly from r(x)=x_1+32x_2+57x_3; the integer checker verifies them.)

The determinant of the three difference vectors p1-p0, p2-p0, p3-p0 is 208 (absolute value), hence
    Q = conv(0, p1-p0, p2-p0, p3-p0)
is a full-dimensional L-lattice tetrahedron.
Let a=(1/4,1/4,1/4). The four points p_i+a satisfy all fourteen inequalities (2.1) strictly. For example, their coordinate sums are 43/4, 15/4, 35/4, 39/4, all between 2 and 11; every coordinate lies strictly between 0 and 9, and all pair sums strictly between 1 and 10. As the interior of the convex body is convex,
    (p0+a)+Q = conv(p0+a,p1+a,p2+a,p3+a) is contained in int(H).
This proves the theorem.

## 6. Verification and scope

The proof uses exact finite computations only: residue enumeration, affine region inclusion, and the tetrahedron determinant. The standalone standard-library JavaScript checker [verify-index104.js](verify-index104.js) performs those checks using integer arithmetic, no optimization or floating point geometry; run `node verify-index104.js`. Floating point search was used only to locate the candidate; it is not a proof dependency.

The lattice and construction should not be confused with Lian--Xue's Proposition 4.1 for index 84. Their proof of that example uses an analogous convex hull of four inverted unit tetrahedra, which we credit explicitly. Here the new index-104 residue data, forced subbody and interior tetrahedron are what decide their Conjecture 3.4. The counterexample is in dimension three and does not classify all minimal covering bodies or answer the separate symmetric classification conjecture. Research priority remains provisional despite the completed internal audits and direct catalog gates.

## 7. Direct prior checks and source scope

- Original [Lian--Xue arXiv:2606.14584v3](https://arxiv.org/html/2606.14584v3), Section 3.1, Conjecture 3.4, and Proposition 4.1 were examined. The latter proves their earlier index-84 body, not the present index-104 counterexample. Adjacent [Codenotti--Freyer--Krivokuca arXiv:2606.14442v1](https://arxiv.org/html/2606.14442v1), especially Lemma 2.2 and Corollary 2.5, already develops inclusion-minimality through local necessary-point and cone criteria.
- [Formal Conjectures issue 4838](https://github.com/google-deepmind/formal-conjectures/issues/4838) and [linked pull request 4866](https://github.com/google-deepmind/formal-conjectures/pull/4866) were both open at the search snapshot. They specify this same conjecture (numbered 3.3 in the original version) and a proposed Lean statement, not an accepted proof or counterexample. The linked review notes nontriviality/discreteness hypotheses; our example is genuinely three-dimensional and its lattice is full-rank and discrete. No external changes or submissions have been made.
- Direct World Research State searches for exact arXiv ID 2606.14584, author names and minimal covering/interior lattice tetrahedron terminology found no matching result. The two related title hits, P009203 and P005947, concerned distinct problems. Direct Hexagon catalog searches on 25 December 2026 (HTTP 200) returned zero works for 2606.14584, minimal covering bodies, boundary vertex conjecture, interior lattice tetrahedron, and Lian Xue. The broader lattice covering search returned three works, inspected and distinct: *Lattice coverings do not characterize vector balancing* (2612.03698), *Lattice points in Minkowski sums of smooth three-dimensional polytopes with a common normal fan* (2612.03064), and *Multi-coverings by lattice translates of convex bodies* (2610.00165). The live Evidence Press structured papers.json index (454 records) returned no text match for exact source ID, Lian--Xue variants, minimal covering bodies, minimal lattice covering, lattice covering, boundary vertex conjecture, interior lattice tetrahedron, or index-104. Indexed searches also found the original and adjacent work but no matching counterexample.
- These checks are provisional negative searches, not evidence of absolute research priority. The mathematical theorem above is limited to the explicit checked three-dimensional counterexample. Its formal Lean version, if developed, requires separate verification; no Lean claim is made in this manuscript.
