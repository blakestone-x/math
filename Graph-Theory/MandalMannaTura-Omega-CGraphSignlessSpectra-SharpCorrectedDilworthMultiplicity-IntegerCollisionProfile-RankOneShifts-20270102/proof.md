# The sharp corrected Dilworth multiplicity bound for signless spectra of C-graphs

Blake Stone — January 2, 2027.

## Abstract

The Mandal–Manna conjecture bounding the nonlocal distance-signless-Laplacian multiplicities of connected C-graphs by their Dilworth number was refuted by Omega/trureturing on the eight-vertex antiregular graph. We prove the sharp universal correction: the bound is the Dilworth number plus one. In fact this bounds every eigenvalue multiplicity in the creation-block quotient, even for arbitrary real rank-one shifts of the signless Laplacian. The ordinary and distance signless quotients also have multiplicity at most half their block count. Moreover every repeated eigenvalue of the quotient is an integer, from an explicit list independent of the rank-one shift. At each candidate integer we determine the multiplicity at every shift by completed tridiagonal blocks and at most one rational exceptional value. In particular all noninteger eigenvalues of the full shifted signless matrices are simple. The earlier exact counterexample and tridiagonal determinant formula are credited and not presented as new. The new ingredient is an exact count of resonant singleton blocks, together with their forced nonsingular neighbors.

## 1. Statements and direct antecedents

A connected C-graph in the sense of Mandal–Mehatari and Mandal–Manna [MM] is encoded by a positive integer sequence \((\alpha_1,\ldots,\alpha_{2k})\), \(k\ge1\), with \(n=\sum\alpha_i\). Its vertices are in the ordered cells \(C_i\) of respective sizes \(\alpha_i\). Odd cells induce cliques, even cells induce independent sets, and for two cells \(i<j\) their cross edges are complete if \(j\) is even and absent if \(j\) is odd. This agrees with the even-length complement-of-disjoint-union recursion in [MM, §2] and [MMT, Definition 2.3 and Proposition 10.4]. All graphs below are these connected C-graphs, with the creation partition, not a generic sequence-generated wider graph class.

Write \(Q=\operatorname{diag}(d_v)+A\) for the signless Laplacian, \(D^Q=\operatorname{diag}(\operatorname{Tr}_v)+D\) for the distance signless Laplacian, and J for the all-ones matrix. Here \(D\) is graph distance and \(\operatorname{Tr}_v=\sum_u D_{vu}\). Since these graphs have diameter at most two,
\[
 D^Q=(2n-4)I+2J-Q.                                                   \tag{1}
\]
This identity is recorded explicitly in [MMT, eq. (2)]. Put \(M_s=Q+sJ\) for real s. The creation partition is equitable for every \(M_s\). Denote by \(\mathcal B_s\) its \(2k\)-square quotient (action on vectors constant in each cell). It is similar to a real symmetric matrix by positive diagonal scaling and its eigenvalue multiplicities agree with the dimensions of its eigenspaces.

Let \(\nabla=\nabla(G)\) be the Dilworth number, the minimum number of vicinal chains covering the vertices, with \(u\preceq v\) if \(N(u)\subseteq N[v]\). It equals the largest antichain size.

**Theorem A (sharp amended bound).** For every real s and every real x,
\[
                  \operatorname{mult}_{\mathcal B_s}(x)
                         \le \nabla+1.                              \tag{2}
\]
If \(s\ne-1\), this multiplicity is also at most k. In particular, for every nonlocal eigenvalue \(\theta\) of \(D^Q\) in the precise sense of [MM, Conjecture 5.5],
\[
           \operatorname{mult}_{D^Q}(\theta)
                       \le\min\{k,\nabla+1\}.                        \tag{3}
\]
The universal additive correction of one is optimal, already on the eight-singleton C-graph identified by Omega/trureturing [O1]. The same bound holds for nonlocal eigenvalues of Q. No assertion is made that the two-variable minimum bound is attained for every prescribed \((k,\nabla)\).

**Theorem B (integral collision spectrum and parameter profile).** Put
\[
 E_i=\sum_{\substack{j>i\\j\ {\rm even}}}\alpha_j,\qquad
 P_i=\sum_{j<i}\alpha_j,\qquad
 z_i=\begin{cases}
 2\alpha_i-2+E_i,&i\ {\rm odd},\\
 P_i+E_i-\alpha_i,&i\ {\rm even}.
 \end{cases}                                                        \tag{4}
\]
For every s, any repeated eigenvalue in the creation quotient \(\mathcal B_s\) lies in the finite integer set \(\{z_2,\ldots,z_{2k}\}\). In particular any noninteger eigenvalue of the full \(M_s\), including for arbitrary real nonrational s, is simple. The same holds for \(D^Q\), with its repeated nonlocal candidates reflected to \(2n-4-z_i\).

For each fixed candidate \(x\in\{z_2,\ldots,z_{2k}\}\), there is a nonnegative integer \(r_x\) and either no exceptional parameter or one rational exceptional parameter \(s_x\) such that the quotient multiplicity at x is exactly
\[
       \operatorname{mult}_{\mathcal B_s}(x)
                     =r_x+{\bf1}_{\{s=s_x\}},                       \tag{5}
\]
where the indicator is identically zero if the parameter does not exist. Both \(r_x\) and \(s_x\) are specified explicitly by path-block determinants in Section 4. This is an exact profile for every creation quotient and every real rank-one shift.

The direct primary [MM, pp.10–11] defines its exception set
\[
 T^Q(G)=\{\operatorname{Tr}_i-1:\ i\ {\rm odd},\alpha_i\ge2\}
       \cup\{\operatorname{Tr}_i-2:\ i\ {\rm even},\alpha_i\ge2\}.
\]
Conjecture 5.5 asks for \(\operatorname{mult}_{D^Q}(\theta)\le\nabla\) outside this set. The same question is Conjecture 10.10 in [MMT, p.20] and the multiplicity clause of its Open Problem 14.6. The wording excludes *actual* local values with \(\alpha_i\ge2\), not merely formal expressions at singleton cells.

The original inequality has already been refuted by Omega/trureturing [O1] on the eight-vertex antiregular C-graph, with exact Lean verification of two eigenvectors and width one. That source explicitly leaves the amended multiplicity bound unsettled. The same research program [O2] gives the exact semiseparable quotient determinant by consecutive row and column differences and a continuant, answering the determinant clause of [MMT, Open Problem 14.6]. We reproduce that transform with the new matrix family only as a tool. We claim neither the original refutation nor a first quotient determinant formula. The contribution is the sharp general correction (2)–(3), the integral collision theorem, and the all-shift profile.

## 2. Dilworth width and quotient entries

Let \(m=2k\). We first prove the exact width formula
\[
              \nabla=1+\#\{i:3\le i\le m,\ \alpha_i\ge2\}.             \tag{6}
\]
The formula follows directly from the vicinal preorder. In the disjoint union of nonempty graphs, a nonisolated vertex in one component cannot be comparable with a nonisolated vertex in another component: each has a neighbor in its own component that does not belong to the other's closed neighborhood. Isolated vertices are comparable with every vertex of the union, by their empty open neighborhood. Thus when at least one nonisolated component exists, the width is the sum of the widths of all nontrivial connected components; singleton components contribute no additional width. More generally for a disjoint union of arbitrary nonempty graphs, sum the widths of their nonisolated induced parts, or take one if there are no nonisolated vertices. The complement reverses the vicinal preorder, since for distinct u,v the condition \(N(u)\setminus\{v\}\subseteq N(v)\setminus\{u\}\) is transformed into the reversed inclusion. Thus taking a join is equivalent, for width computation, to taking the disjoint union of the complements and applying the same rule.

At two cells the graph is the join of the clique \(K_{\alpha_1}\) and the independent set on \(\alpha_2\) vertices, a threshold graph of width one. Explicitly vertices in each cell are mutually comparable and independent-side vertices precede clique-side vertices in the vicinal preorder. Build the final even C-graph from this prefix by alternating disjoint union with an odd clique and join with an even independent set. This is exactly the final block adjacency rule. At every odd step \(i\ge3\), the preceding even prefix is connected and nontrivial. A new singleton adds no width; a new clique of size at least two adds exactly one. At every even step \(i\ge4\), the preceding odd prefix is disconnected, so its complement is connected and nontrivial. The join case after complement again adds exactly one for a new independent set of size at least two and zero for a singleton. This proves (6), including all-singleton sequences and \(\alpha_2=1\).

The degree common to cell i is
\[
 d_i=\begin{cases}
 \alpha_i-1+E_i,&i\ {\rm odd},\\
 P_i+E_i,&i\ {\rm even}.
 \end{cases}                                                        \tag{7}
\]
Indeed an odd cell has only its own clique neighbors and all later even cells, whereas an even cell has all earlier vertices and all later even cells. Define \(h_i=0\) for odd i and \(h_i=1\) for even i, and \(\delta_i=1-h_i\). The quotient for \(M_s\) has diagonal and off-diagonal entries
\[
 (\mathcal B_s)_{ii}=d_i+(\alpha_i-1)\delta_i+s\alpha_i,\qquad
 (\mathcal B_s)_{ij}=\alpha_j(h_{\max(i,j)}+s)\quad(i\ne j).            \tag{8}
\]
These follow by summing a row into each cell. On the cell-supported sum-zero subspace of dimension \(\alpha_i-1\), the full \(M_s\) acts as scalar \(d_i-\delta_i\). In particular the local eigenvalues are integers independent of s, and these subspaces together with the block-constant subspace form an orthogonal decomposition of the full real vector space. This justifies the interpretation of nonlocal multiplicities for Q and, via (1), for \(D^Q\).

## 3. Tridiagonal reduction and the amended bound

We use the consecutive-difference congruence from [O2]. To make all index and sign conventions explicit, for a fixed real x let
\[
  U=(\mathcal B_s-xI)\operatorname{diag}(1/\alpha_1,\ldots,1/\alpha_m).
\]
This matrix is symmetric, with diagonal
\[
 b_i=b_i^0+s,\qquad b_i^0=\frac{d_i+(\alpha_i-1)\delta_i-x}{\alpha_i},
\]
and off-diagonal \(U_{ij}=g_{\max(i,j)}\) with \(g_i=h_i+s\). Its nullity equals the quotient multiplicity. Let R be the invertible matrix whose first \(m-1\) rows are \(e_i^T-e_{i+1}^T\) and whose last row is \(e_m^T\). Then \(RUR^T\) is a real symmetric tridiagonal matrix \(\mathcal T_{x,s}\) with
\[
 \begin{split}
   a_i&=b_i+b_{i+1}-2g_{i+1}\quad(i<m),\qquad a_m=b_m,\\
   c_i&=g_{i+1}-b_{i+1}\quad(i<m).
 \end{split}                                                       \tag{9}
\]
Here \(a_i\) are diagonal entries and \(c_i\) are adjacent off-diagonal entries. This follows by direct difference subtraction; entries of U beyond those neighbors are constant in the difference coordinate and cancel. The congruence preserves nullity. In (9) all entries except \(a_m=b_m^0+s\) are independent of s, since consecutive differences annihilate the all-ones direction.

An off-diagonal split \(c_{i-1}=0\), \(2\le i\le m\), occurs exactly when \(b_i^0=h_i\), i.e.
\[
                      x=d_i+(\alpha_i-1)\delta_i-\alpha_i h_i=z_i .
                                                                         \tag{10}
\]
The last equality is (4),(7). Thus split sites are entirely integer and independent of s. The tridiagonal matrix decomposes at these splits into consecutive irreducible tridiagonal blocks. Each block has nullity at most one: if its adjacent entries are all nonzero, the first equation determines the second coordinate from the first, and subsequent equations recursively determine all remaining coordinates, so a kernel vector is determined by its first coordinate. A singleton block has the same bound. Therefore the quotient multiplicity is at most \(1+\#\{i\ge2:z_i=x\}\), and every repeated quotient eigenvalue satisfies the integer-candidate assertion of Theorem B.

We now sharpen this preliminary count by analyzing the singleton sites, which are not charged in (6).

**Claim 1.** Among odd singleton cells \(i\ge3\), there is at most one split site at any fixed x. Among even singleton cells \(i\ge2\), there is likewise at most one.

For an odd singleton \(z_i=E_i\). Between distinct odd indices there is at least one even block of positive size, so \(E_i\) is strictly decreasing along them. For two even singleton indices \(i<j\), \(z_i=P_i+E_i-1\). Since both \(\alpha_i=\alpha_j=1\),
\[
 z_j-z_i
   =\sum_{i\le a<j}\alpha_a
       -\sum_{\substack{i<a\le j\\a\ {\rm even}}}\alpha_a
   =\sum_{\substack{i<a<j\\a\ {\rm odd}}}\alpha_a>0 .
\]
This proves Claim 1.

**Claim 2.** If both an odd singleton o and an even singleton e are split sites, they must be \(o=3,e=2\), and \(\alpha_1=\alpha_2=\alpha_3=1\). In that case the isolated second index of \(\mathcal T_{x,s}\) is nonsingular.

In fact equality of their split labels reads
\[
                         E_o-E_e=P_e-1.                             \tag{11}
\]
If \(o<e\), then \(E_o-E_e\) sums the even block sizes strictly after o through e, including \(\alpha_e=1\). Comparing this with \(P_e-1\) yields
\[
 \sum_{\substack{a<e\\a\ {\rm odd}}}\alpha_a+
 \sum_{\substack{a<o\\a\ {\rm even}}}\alpha_a=2.
\]
This is impossible: \(o\ge3\) and \(e>o\) imply at least the odd blocks 1,3 and the even block 2 are present on the left, each positive. If \(o>e\), then \(E_o-E_e\le0\) while \(P_e-1\ge0\). Both must be zero. Hence \(P_e=1\), forcing \(e=2,\alpha_1=1\); also no even index lies strictly between e and o, forcing \(o=3\). Since e,o are singletons, their sizes are one. Their adjacent split conditions give \(b_2=g_2\) and \(b_3=g_3\), so the second index has diagonal \(a_2=g_2-g_3=1\) and both its incident off-diagonals are zero. It is a nonsingular isolated block. This proves Claim 2 for every s.

**Claim 3.** If the second cell is nonsingleton and is a split site, the first isolated index of \(\mathcal T_{x,s}\) is nonsingular.

Indeed \(b_2=g_2=1+s\) and \(x=z_2=\alpha_1+E_2-\alpha_2\). Using \(E_1=\alpha_2+E_2\) and (7),(9),
\[
  a_1=b_1-g_2
      =\frac{2\alpha_1-2+\alpha_2+E_2-x}{\alpha_1}-1
      =\frac{2(\alpha_2-1)}{\alpha_1}>0.                             \tag{12}
\]
The edge \(c_1=0\), so this is indeed a nonsingular isolated block. Note that the bound does not charge the possibly large cell \(\alpha_2\) in (6), making this special boundary check necessary.

Put \(L=\#\{i\ge3:\alpha_i\ge2\}=\nabla-1\). There are at most L split sites at such cells. Let S be the number of singleton split sites and B the indicator that the second cell is nonsingleton and is a split site. The total number of blocks of (9) is at most \(1+L+S+B\). Claims 1–2 give \(S\le2\), with a nonsingular block whenever \(S=2\). Claim 3 gives one nonsingular block whenever \(B=1\). Moreover \(S=2\) implies that the second cell is a singleton, so those two possible deductions never conflict (and \(B=0\) in that case). Subtract these nonsingular blocks from the block count, using the at-most-one nullity of each remaining block:
\[
 \operatorname{nullity}(\mathcal T_{x,s})
    \le 1+L+S+B-{\bf1}_{\{S=2\}}-B
    \le L+2=\nabla+1.
\]
This proves (2).

For the additional k bound when \(s\ne-1\), consider the \(k\times k\) submatrix of U with odd rows \(2a-1\) and even columns \(2b\), \(1\le a,b\le k\). They are disjoint sets, so no diagonal x enters. Its entry is \(1+s\) when \(a\le b\) and s when \(a>b\). Subtract every preceding row from its successor simultaneously. The new first row is constant \(1+s\), and row a for \(a\ge2\) has only a single nonzero entry \(-1\) in column \(a-1\). The determinant is nonzero exactly when \(1+s\ne0\) (for k=1 this is immediate). Thus rank U is at least k and nullity at most k. This applies to Q at \(s=0\), and to \(D^Q\) at \(s=-2\) via (1). The local-eigenvalue decomposition from Section 2 now proves (3), and the same bound for Q outside its actual local values. We do not claim the k bound at \(s=-1\).

## 4. Exact shift-dependent collision profile

For any fixed integer candidate x, calculate the tridiagonal entries in (9) at \(s=0\). The locations of all zero adjacent entries, by (10), are known exactly in integer arithmetic. Divide the path into its consecutive blocks there. All blocks except the final one are independent of s. Compute their determinants by the classical continuant formula, also used in [O2]:
\[
        K_0=1,\qquad K_1=a_j,\qquad
        K_\ell=a_{j+\ell-1}K_{\ell-1}
                   -c_{j+\ell-2}^2K_{\ell-2},                      \tag{13}
\]
for the block starting at j. Its nullity is exactly one when its final determinant vanishes, and zero otherwise, by irreducibility. Let \(r_x\) count the singular blocks among those not containing the final index m. These have rational entries and \(r_x\) is a nonnegative integer.

Let the last block have length \(\ell\). Its determinant is affine in s, because only the final diagonal changes by s. More precisely if \(\ell=1\), it is \(a_m^0+s\); if \(\ell\ge2\), let \(K_{\ell-1},K_{\ell-2}\) be the initial continuants of that final block at the fixed x. Then
\[
    \det(\text{final block})=(a_m^0+s)K_{\ell-1}
                                   -c_{m-1}^2K_{\ell-2}.             \tag{14}
\]
Consecutive principal continuants cannot simultaneously vanish in an irreducible path block. Indeed recurrence (13) with nonzero \(c_i\) would propagate two consecutive zeros all the way down to the impossible \(K_0=0\). Thus for \(\ell\ge2\), if \(K_{\ell-1}=0\), (14) is a nonzero constant. Otherwise it has exactly one zero at the rational number
\[
       s_x=\frac{c_{m-1}^2K_{\ell-2}}{K_{\ell-1}}-a_m^0 .
\]
For \(\ell=1\) take \(s_x=-a_m^0\). The final block has nullity at most one, and exactly one at its exceptional shift if it exists. Summing the block nullities proves (5). In particular the rank-one shift changes the multiplicity of a given collision candidate at no more than one rational parameter. The rationality uses only the integer block sizes and candidate x, not rationality of s at other parameters.

For a real x outside the candidate set, the congruence gives one irreducible tridiagonal block, so its quotient multiplicity is always at most one. All full local eigenvalues \(d_i-\delta_i\) are integers by (7), even for nonrational s. Thus any full noninteger eigenvalue is simple. This also proves the asserted analogous statement for distance signless Laplacian eigenvalues, and explains explicitly why nonlocal repeats here need not imply arbitrary algebraic repeated roots.

## 5. Sharpness, credited exact example, and scope

The additive correction in (3) cannot be removed. We reproduce the prior [O1] eight-singleton example to certify the sharpness claim, without claiming a new counterexample. For \(C(1,1,1,1,1,1,1,1)\), (6) gives \(\nabla=1\), and \(k=4\). Its DQ matrix (directly by (1),(7),(8) or by native distances) is
\[
\begin{pmatrix}
10&1&2&1&2&1&2&1\\
1&10&2&1&2&1&2&1\\
2&2&11&1&2&1&2&1\\
1&1&1&9&2&1&2&1\\
2&2&2&2&12&1&2&1\\
1&1&1&1&1&8&2&1\\
2&2&2&2&2&2&13&1\\
1&1&1&1&1&1&1&7
\end{pmatrix}.
\]
The independent integer vectors
\[
 (1,1,-1,-1,0,0,0,0)^T,\qquad(0,0,0,2,-1,1,-1,1)^T
\]
are both sent to eight times themselves, directly by multiplication. All creation block sizes are one, so the precise local exception set \(T^Q(G)\) in [MM] is empty. Even if one instead merges the first two equal-neighborhood singleton cells into their actual true-twin class, its local eigenvalue is 9, not 8. The original graph is connected, and (3) gives equality of the multiplicity with \(\nabla+1=2\). This proves that the uniform correction is best possible, and the known counterexample already supplies its sharpness. No prior priority for that vector witness or the original conjecture's refutation is claimed.

Theorem A improves the crude block-count nullity bound even when the creation sequence contains arbitrarily many singleton cells, precisely the degeneracy that makes the original conjecture fail. Theorem B supplies a finite explicit integer list and exact parameter profile; neither simply re-states the determinant expansion nor assumes that every candidate is an eigenvalue. We do not assert an all-cograph multiplicity theorem for Q or DQ with unrestricted branching cotrees, or a stronger \(\nabla\)-only inequality for Q. The latter could hold with extra structure but is unnecessary for the sharp universal DQ correction.

## References and source receipt

[MM] Santanu Mandal and Pallabi Manna, *The Distance Laplacian and Distance Signless Laplacian Spectra of C-Graphs*, arXiv:2610.08599v1, actual full source https://arxiv.org/pdf/2610.08599v1 . Definition 5.1 and Conjecture 5.5, printed pp.10–11, with the local exception sets explicitly requiring block size at least two. The block quotient and factorization are given in Theorems 4.1, 4.3 and 4.6. Their earlier creation sequence theory is due to S. Mandal and R. Mehatari, *Spectral properties of C-graphs*, Comput. Appl. Math. 44 (2025), Art.136. 

[MMT] P. Manna, S. Mandal and F. C. Tura, *The Spectral Theory of Cographs: A Survey, Organized by Graph Matrix*, arXiv:2611.06981v1, actual https://arxiv.org/pdf/2611.06981v1 . Definitions 2.3, 2.8 and equation (2), Conjecture 10.10, Open Problem 14.6. The survey records the exact diameter-two identities and the same multiplicity question.

[O1] Omega/trureturing, *Refutation of Mandal–Manna Conjecture 5.5*, actual https://the-omega-institute.github.io/trureturing-mdbook/Problems/mandal-manna-dq-dilworth.html . Exact eight-singleton counterexample, formal theorem D5/S3/Combinatorics/SpectralGraph/MandalMannaDQDilworthRefutation.result. It explicitly leaves amended universal bounds outside its result. The original conjecture's refutation is fully credited.

[O2] Omega/trureturing, *The distance signless Laplacian quotient determinant of a C-graph*, actual https://www.trureturing.org/research/mandal-manna-dq-quotient-determinant/ , lines 40–42, formal theorem D5/S3/Combinatorics/SpectralGraph/MandalMannaDQQuotientDeterminant.result. This proves the precise quotient determinant reduction by diagonal scaling, consecutive differences and a matching/continuant formula. Section 3 adapts that already known transform to Q+sJ to derive the new multiplicity bound and all-shift profile; no claim to the determinant solution itself.

**Verification receipt, 2 January 2027.** Two independent cold mathematical audits reconstructed the complete frozen 22,256-byte proof, including the width recurrence, both singleton resonance cases, special second-cell nonsingularity, rank minor, integer collision list, and exact affine continuant profile. Both found no gap. The new exact BigInt diagnostic `MandalMannaCGraphSignless-ExactIntegerCandidateShiftMultiplicityCheck-20270102.js` (2,241 bytes) independently compares the original quotient's fraction-free rank against the split-block profile at the integer candidates and all exceptional shifts, as well as ordinary test shifts: PASS 2,075 block sequences, 58,380 integer candidate/shift profiles, maximum observed nullity minus width one. This is a regression check, not a premise of the theorem. Fresh AIRR 5,340 full raw broad cograph/signless/Dilworth screen returned no matching amended bound. WRS direct refresh was temporarily unavailable (HTTP 403); the earlier validated 14,045-record broad cograph signless screen was clear for this scope. Current direct literature searches found the two explicitly credited Omega results, neither claiming the amended bound. The director's broad own repository gate found the previous adjacency/distance rank-one-shift and gap packets, not signless or distance-signless multiplicity bounds. This is scoped screening rather than exhaustive priority or external peer review.


The director independently cold-audited the frozen 23,624-byte note, reconstructing the consecutive-difference congruence, exact width and singleton split accounting, odd/even rank minor, affine final continuant and source attribution. No mathematical gap found. No mathematical edits follow this receipt.
