# Quadratic-exponential abundance and a game-theoretic split characterization of extremal simplicial 0/1 polytopes

Blake Stone, AI-assisted mathematical candidate. December 25, 2026.

## Abstract and scope

Kaibel and Pokutta's recent counterexample to Ziegler's cross-polytope question resolves existence in dimension seven but raises three further questions. We determine the logarithmic order of growth of cube-inequivalent noncentrally symmetric extremal simplicial 0/1 polytopes: their number in dimension d is 2^{Theta(d^2)}, with lower bound 2^{d^2-O(d log d)}. We give a structural, non-enumerative characterization of the split-simplex pairs in their third question, in terms of the classical best-response nondegeneracy condition for a matrix game. An explicit cube-realizable free-sum operation and two exact dimension-eight seeds make all fixed antipodal defects 0, 2, and every integer at least 4 realizable in all sufficiently high dimensions; defect 1 is impossible. These are answers to the logarithmic-growth and structural-characterization questions, and substantial partial progress on the antipodal-count question. The remaining defect 3 and antipode-free existence issues are not resolved.

**Primary source.** V. Kaibel and S. Pokutta, *A Counterexample to Ziegler's Cross-Polytope Conjecture for Simplicial 0/1-Polytopes*, arXiv:2606.31640v2 (July 2026), https://arxiv.org/html/2606.31640v2, Proposition 2.1, Theorem 3.1, Section 4 split reduction and Section 5 questions 1–3. The source proves the dimension-seven noncentral seed, the lower-dimensional classification and dimension-seven enumeration; we claim none of these as new. Its first concluding question asks how the noncentral count grows, the second asks which antipodal counts occur and whether there are any 2-neighborly extremal examples, and the third asks for a structural characterization of split pairs yielding simplicial polytopes. Here count refers to equivalence under the cube symmetry group, as in their classification table, not arbitrary affine equivalence.

Indexed searches December 25 for the exact source title, Kaibel–Pokutta simplicial antipodal pairs, 2-neighborly extremal 0/1 polytopes, and two-simplex prismatoid matrix-game nondegeneracy identified the source and earlier separate 2-neighborly-polytope enumerations, but not these results. The classical game nondegeneracy notion is explicitly credited below. Direct WRS searches by exact source ID, title/abstract and full-text authors/antipodal keywords returned no match. Direct Left To Solve exact ID endpoint returned HTTP 404, ID search 89 unrelated records and author search 4 unrelated records. These are provisional prior checks, not a priority guarantee.

## 1. Basic structure

Use the affine map x -> 2x-1 to work in the sign cube \{-1,1\}^d. Call a full-dimensional simplicial polytope with 2d cube vertices extremal. By the source Proposition 2.1, each of the two coordinate faces in each direction contains exactly d vertices and is a simplex: any proper face of a d-dimensional simplicial polytope has at most d vertices, and the two coordinate faces partition its 2d vertices. Consequently the vertex set is balanced in every coordinate and has barycenter 0, which belongs to the interior. All selected cube points are vertices, since each is uniquely exposed in the entire cube by its own sign vector.

The number of opposite pairs is denoted a(P); the defect is r(P)=d-a(P). The number of unmatched vertices is 2r(P). In dimension d>=2 every opposite pair is a nonedge because its midpoint is interior, whereas edges are proper faces. Conversely, every pair of vertices not opposite agrees in some coordinate, so they belong to the same simplex coordinate face and form an edge. Thus exactly the opposite pairs are the nonedges for extremal examples in dimension d>=2, and in that scope zero opposite pairs is equivalent to 2-neighborliness. The dimension-one segment instead has its opposite pair as its edge; it is used below only for the free-sum construction. There cannot be defect 1: the two unmatched vertices must sum to zero since the entire vertex set sums to zero and the matched pairs cancel, contradicting that these two are unmatched.

### Cube-realizable free-sum lemma

Let P and Q be extremal sign-cube polytopes in dimensions d and e. Their free sum is
F=conv((P,0) union (0,Q)) in R^{d+e}. It is full-dimensional, has 2(d+e) vertices and contains the origin in its interior. The linear map with output coordinates
  x_i+y_1  (i=1,...,d),
  x_1+y_j  (j=2,...,e),
  x_1-y_1
is an isomorphism: its first and last coordinates determine x_1,y_1, and then each other variable is determined. Every input vertex has all output coordinates equal to signs, since on its free-sum factor the other factor is zero.

The free sum is simplicial. Indeed its polar is the direct product P^circ x Q^circ, since the polar inequalities for the two factors are independent. Vertices of the product are pairs of vertices of the polar factors, and the associated facet of F is the convex hull of the two corresponding factor facets in the complementary subspaces. These facets are simplices of dimensions d-1 and e-1; their affine join has d+e vertices and dimension d+e-1. For the join dimension, the supporting hyperplanes of the factor facets do not contain 0, so the affine spans are disjoint and their direction spaces lie in complementary coordinate subspaces; adjoining one cross-factor difference adds one further independent direction. This also covers a one-dimensional segment factor. Alternatively, a simplex-facet polar is simple and the product of simple polytopes is simple. Every factor vertex remains exposed by extending its exposing functional by zero on the other factor, since its positive support value exceeds zero.

An antipodal pair cannot run between the two complementary factors and the isomorphism preserves antipodal pairs. Hence a(F)=a(P)+a(Q), r(F)=r(P)+r(Q) in the new cube embedding. In particular the one-dimensional segment adds one dimension without changing defect, and free sums combine any known defects additively.

## 2. Growth of the count (Question 1)

Let N_d be the number of cube-equivalence classes of noncentrally symmetric extremal simplicial 0/1 polytopes. For d=7+m, take P to be the dimension-seven seed from Kaibel–Pokutta Theorem 3.1, converted to the sign cube. Its 14 vertices are noncentrally symmetric, and all the preceding free-sum hypotheses hold. Take Q to be the ordinary m-dimensional cross polytope conv{+e_j,-e_j}, which contains 0 in its interior. For each invertible binary m by m matrix C, put B=J-2C where J is the all-ones matrix. Use the linear map
  (x,y) -> (x_i+sum_j y_j)_{i=1}^7 concatenated with (x_1+(By)_i)_{i=1}^m.
Subtracting its first output from each final output gives -2Cy, so the map is invertible. It maps every vertex (x,0) to sign coordinates and every vertex (0,+/- e_j) to sign coordinates. Therefore each image is an extremal simplicial sign polytope of dimension d and, by the invertible map and free-sum property, not centrally symmetric.

There are at least
  prod_{k=0}^{m-1} (2^m-2^k) = 2^{m^2} prod_{j=1}^m(1-2^{-j})
  >= c 2^{m^2}
invertible binary matrices, where c>0 is the infinite product. To see the inequality choose the rows successively: a k-dimensional linear subspace has an injective projection on some k coordinates, by taking pivot columns of a basis matrix, hence contains at most 2^k binary vectors. The product is positive since the sum of 2^{-j} is finite.

For a fixed image vertex set V, the ordered list of the m image vertices corresponding to (0,+e_j) determines B, hence C, from their final m coordinates. Thus there are at most (2d)^m possible preimages C of any V, regardless of whether some of the factor vertices can be recognized intrinsically. The cube group has size 2^d d!, so each cube-equivalence class yields at most that many labeled sets V. Consequently
  N_d >= c 2^{m^2}/[(2d)^m 2^d d!].
The total number of vertex sets of size 2d in the cube is at most (2^d)^{2d}, so N_d <= 2^{2d^2}. Since m=d-7, this proves
  2^{d^2-O(d log d)} <= N_d <= 2^{2d^2}, and N_d=2^{Theta(d^2)}.
Thus the scale of growth is quadratic-exponential. We do not identify a limiting coefficient of d^2 in log_2 N_d or an exact enumeration. The result concerns cube equivalence; the construction deliberately allows many inequivalent cube embeddings of the same underlying affine free sum.

## 3. A matrix-game characterization (Question 3)

For an arbitrary pair of (d-1)-simplices A=conv{a_i:1<=i<=d}, B'=conv{b_j:1<=j<=d} in the same R^{d-1} with equal centroid, define the barycentric transition matrix M by
  b_j = sum_i M_ij a_i,    sum_i M_ij=1.
Since both are simplices, this matrix is uniquely determined and invertible. Their common centroid implies sum_j M_ij=1 for each i (affine uniqueness applied to the centroid). Entries may be negative.

The cube split of Kaibel–Pokutta has layers A and B=1-B', with A and B' sharing the centroid by balance. Translate and shear the first d-1 coordinates affinely in the vertical coordinate so that the layer centroids both become 0, rescale vertical coordinates to -1,+1, and relabel the centered A and B' as a_i and b_j. Thus the split polytope is affinely equivalent to
  P_M=conv{(a_i,-1),(-b_j,+1): i,j=1,...,d}.
Here each layer is a simplex with all d vertices, and the total polytope is full-dimensional and has 2d vertices. The affine map preserves simpliciality, and centering does not change M.

**Theorem.** P_M is simplicial if and only if for every probability vector v in the standard d-strategy simplex,
  |argmax_j (M^T v)_j| <= |supp v|.   (*)
This is precisely the usual one-sided game-nondegeneracy condition: in the matrix game whose payoff to the column player is v^T M, no mixed row strategy has more pure best responses than the size of its support. The condition is structural and does not require enumerating the facets or point subsets. It applies to arbitrary real split simplices with equal centroid, not only binary ones.

**Proof.** A linear functional on the ambient space has horizontal part ell and vertical coefficient t. Put u_i=ell(a_i), so sum_i u_i=0. Affine independence and centering show that the map ell -> u is a linear isomorphism onto the zero-sum subspace: if ell(a_i)=0 for all i then ell=0 and dimensions agree. The functional on the first layer has values u_i-t, and on the second layer values -(M^T u)_j+t. Any proper face lying wholly in either layer is a simplex face and contains at most d vertices. A mixed-layer exposed face for horizontal u nonconstant occurs precisely when t is chosen so the maxima on the two layers agree. Such t always exists:
  2t=max_i u_i+min_j(M^T u)_j.
Its vertex count is
  |argmax_i u_i|+|argmin_j(M^T u)_j|.
The case ell=0 is pure-layer if t != 0, and the whole polytope if t=0, so gives no other proper mixed face.

For nonzero u of zero sum, set w=(max_i u_i)1-u. It is nonnegative, not zero, and has at least one zero coordinate. Normalizing by its sum gives a probability v. Because M^T1=1, the first summand above equals d-|supp v|, and the second equals |argmax_j(M^T v)_j|. Thus all proper mixed faces have at most d vertices if (*) holds. Every facet has dimension d-1 and at least d vertices, so each is a simplex. Conversely if (*) fails for some v, that v has proper support (full support has size d and cannot violate the condition). Choose u=(1/d)1-v, of zero sum and nonzero, and choose ell and t as just shown. Then the resulting proper mixed face has more than d vertices, which is impossible in a simplicial d-polytope. This proves the exact equivalence. QED.

For terminology and context, the game-theoretic definition of nondegeneracy is classical, e.g. B. von Stengel, *Equilibrium computation for two-player games in strategic and extensive form*, in Nisan et al., Algorithmic Game Theory (2007), Definition 3.2, and his 2002 Handbook of Game Theory chapter on computing equilibria for two-person games. We do not claim the definition or the general polyhedral best-response theory as new. The contribution is its exact connection to the Kaibel–Pokutta split question. It provides access to game-theoretic nondegeneracy tests without assuming any genericity of binary configurations, and it does not assert a polynomial-time algorithm.

## 4. New exact antipodal defects (Question 2)

The following two ordered vertex lists in the binary 8-cube are extremal.

List A (16 vertices):
10011001 10001010 11100011 00000111 11100100 01101101 01011000 10100110
11111000 00101001 01110101 00010010 00011011 11010111 01100110 10011100

List B (16 vertices):
11011011 10111110 01110111 11000000 01101010 11101001 01011100 10100010
10010101 00111000 00000001 00010010 00111111 11000111 01100100 10001101

A has exactly four antipodal pairs, 276 simplex facets and 1104 ridges. B has exactly three antipodal pairs, 301 simplex facets and 1204 ridges. Both have exactly the expected number of nonedges. Their defects are 4 and 5. The accompanying standard-library Python file Kaibel-Pokutta-Dimension8-Antipodal-Defect-Exact-Certificates-20261225.py contains explicit facet masks and an integer verifier. The discovery heuristic used random balanced bit swaps and a floating convex hull, but no floating computations enter the certificate.

For each proposed facet index set of size d, form the d by (d+1) homogeneous point matrix whose rows are (1,v_i). The alternating maximal minors give a nonzero integer normal in its nullspace. Its evaluations on the d listed vertices vanish exactly and its evaluations on all other vertices have strictly the same sign (strict supporting facet). Nonzero normal and a nonzero outside evaluation establish full ambient affine rank. Every listed facet is consequently a true simplex facet of the full hull. Each (d-1)-element subset of its indices is a ridge of that hull, since it is a codimension-one face of the facet simplex. Exactly two facets of any full-dimensional convex polytope contain a given ridge. Every such ridge occurs exactly twice in the given list, so the list is closed under true facet adjacency. The facet adjacency graph is connected, as follows from the connected vertex-edge graph of the polar after translating an interior point to the origin. Hence the nonempty list contains every true facet. This certifies simpliciality and exhaustiveness without trusting the numerical candidate generator. Direct bit-complement counting gives the claimed antipodal pair counts.

Defect 2 is realized in dimension 7 by the source's witness. Defect 0 is realized by any cube embedding of a cross polytope; for example starting with a segment and applying the free-sum lemma repeatedly. The new seeds and the free-sum lemma imply:
- Every defect r in {0,2} or r>=4 occurs in all sufficiently large dimensions. Even r is a sum of 2's; odd r>=5 is 5 plus a sum of 2's.
- More quantitatively, for r>=4 write r=5q+s (0<=s<5). Use q copies of the defect-5 dimension-eight seed. For s=2 add one defect-2 dimension-seven seed, and for s=4 add one defect-4 dimension-eight seed. For s=1 and q>=1 replace one 5 by 6=2+4, and for s=3 replace one 5 by 8=4+4. Thus the required dimension is at most 8q+8. Increase dimension arbitrarily by segment free sums. In particular all such r with d>=8 floor(r/5)+8 occur, and r=2 for every d>=7. This yields deficits proportional to dimension, in contrast to the common defect two of the dimension-seven examples.
- Defect 1 is impossible, as proved in Section 1. No claim is made about defect 3 or all deficits near d.

The unresolved possibility of r=d is the antipode-free, 2-neighborly case. Our bounded mutation searches did not find such a seed; a numerical failure to find one is not a nonexistence result. We do not present a full count classification for Question 2.

## Verification status and references

The free-sum, count and game-matrix arguments are mathematical candidate proofs pending independent audit. The two finite certificates are exact and independently replayable from the supplied integer code. No formal theorem-prover or external review is implied.

- V. Kaibel and S. Pokutta, arXiv:2606.31640v2, primary source https://arxiv.org/html/2606.31640v2 (July 2026), especially §5.
- G. M. Ziegler, *Lectures on 0/1-polytopes*, DMV Seminar 29 (2000), 1–41; arXiv:math/9909177.
- B. von Stengel, *Equilibrium computation for two-player games in strategic and extensive form*, in *Algorithmic Game Theory* (Cambridge University Press, 2007), chapter 3, Definition 3.2. Game nondegeneracy terminology.
