# The full uncoloured parity Holant trichotomy: vertex-size truncated determinants

Blake Stone — January 1, 2027

## Abstract

Aivasiliotis, Göbel, Roth and Schmitt explicitly leave open whether counting uncoloured small matchings modulo two is possible in fixed-parameter matrix-multiplication time. We give an affirmative answer by computing a determinant over a truncated polynomial ring using block Schur complements. We then establish the full corresponding trichotomy for uncoloured parity Holants with arbitrary symmetric binary signatures, extending their coloured modular trichotomy: among the signatures with nonzero value at degree zero, linear-fingerprint signatures admit near-linear FPT algorithms, quadratic-fingerprint signatures admit matrix-multiplication-time FPT algorithms but no near-linear FPT algorithm unless the Triangle Conjecture fails, and signatures with higher nonzero fingerprints are Mod2-W[1]-hard. The new ingredient for the second class is a half-edge determinant with a rank-n update of a disjoint collection of 2-by-2 blocks. This shrinks the edge-sized determinant to a vertex-sized determinant; direct matching-gadget expansion alone would not give the claimed exponent in the number of graph vertices. A parameter-bounded set of arbitrary exceptional signatures, including all those vanishing at degree zero, is handled by a multivariate degree mark in the same determinant.

## 1. Source, definitions, and scope

The source is P. Aivasiliotis, A. Göbel, M. Roth, J. Schmitt, *Parameterised Holant Problems*, ICALP 2025, DOI [10.4230/LIPIcs.ICALP.2025.7](https://doi.org/10.4230/LIPIcs.ICALP.2025.7), full version [arXiv:2409.13579v2](https://arxiv.org/pdf/2409.13579v2). The actual published paper, Definition 3 and discussion immediately following Theorem 10, p. 7:9 of the proceedings PDF, states that it remains unknown to its authors whether the uncoloured parity k-matching problem is solvable in FPT-matrix-multiplication time. The same statement appears on full-version p. 8 after Theorem 1.10. Their Section 4.1, Theorem 4.13 (printed p. 31), gives a trichotomy for **edge-coloured** modular Holants with s(0) nonzero modulo the prime.

We work on finite simple undirected graphs G=(V,E), n=|V| and m=|E|, with vertices assigned symmetric signatures s_v from a fixed finite family S of functions on the nonnegative integers, taking values in F_2 with s(0)=1. Equivalently the source integer signatures are reduced modulo 2 and have odd s(0). The uncoloured problem is to compute

\[
 H(G,k)=\sum_{A\subseteq E,\ |A|=k}\prod_{v\in V}s_v(\deg_A(v))\quad\text{in }\mathbb F_2.
\tag{1}
\]

All signatures are fixed and their evaluations are effectively available; the finite tables through k can be precomputed in parameter-only time. For the coloured variant, the edges have k prescribed colors and we instead sum over subsets taking exactly one edge of each color. Our upper bounds are deterministic. Sections 1–6 first treat normalized signatures. Section 7 removes the restriction at degree zero. We do not claim a corresponding result for odd primes or arbitrary non-symmetric signatures.

The source's fingerprint, reduced modulo two, is

\[
 \chi(d,s)=\sum_{\pi\in\Pi_d}(-1)^{|\pi|-1}(|\pi|-1)!
             \prod_{B\in\pi}s(|B|),\qquad d\ge1.
\tag{2}
\]

Here \(\Pi_d\) is the lattice of set partitions of [d]. The source's classes T_2[Lin], T_2[\omega], T_2[\infty] are defined respectively by: all fingerprints of orders at least 2 vanish for every signature; all of orders at least 3 vanish but at least one order-2 fingerprint is nonzero; at least one fingerprint of order at least 3 is nonzero. Its coloured trichotomy is the sole complexity-hardness antecedent we need.

As usual for statements in terms of a matrix multiplication exponent, our running time means \(f(k)O(n^\gamma)\) for every fixed attainable matrix multiplication exponent \(\gamma\) over \(\mathbb F_2\), i.e. for which multiplication of two n-by-n matrices uses \(O(n^\gamma)\) field operations. In standard notation this is FPT-matrix-multiplication time \(f(k)O(n^\omega)\), with the same conventional interpretation of attainable exponents as in the source. In particular no extra \(\log n\) is incurred by our determinant reduction. We do not assert that the infimum of admissible exponents is attained.

## 2. A truncated determinant algorithm without divisions by integers

Let \(R_L=\mathbb F_2[t]/(t^{L+1})\) for an integer \(L\ge0\). Elements are represented by their L+1 binary coefficients. Addition costs O(L+1) bit operations and elementary multiplication costs O((L+1)^2). A unit with constant term 1 has an inverse computable by its geometric polynomial or coefficient recurrence in O((L+1)^2) operations.

**Lemma 1.** Suppose \(B\in R_L^{n\times n}\) has \(B(0)=I_n\). Its determinant and inverse can both be computed in
\[
 O((L+1)^2 n^\gamma)
\tag{3}
\]
bit operations using any fixed attainable exponent \(\gamma\ge2\) over \(\mathbb F_2\).

**Proof.** Multiplication of matrices over R_L need not assume a fast matrix-multiplication algorithm over arbitrary rings: expand each matrix into its L+1 coefficient matrices over F_2. For each pair of coefficient matrices whose indices sum to at most L, multiply them over F_2 and accumulate in the appropriate coefficient. This directly costs O((L+1)^2 n^\gamma) bit operations on bounded-size field words. The same bound covers rectangular blocks by padding.

Split B into two nearly equal square diagonal blocks P,T and rectangular off-diagonal blocks Q,R. Both diagonal constant coefficients are identity, and Q(0)=R(0)=0. Recursively compute \(\det P,P^{-1}\), form
\[
 S=T-RP^{-1}Q,
 \qquad S(0)=I.
\]
Recursively compute \(\det S,S^{-1}\). Then
\[
 \det B=\det P\,\det S,\qquad
 B^{-1}=
 \begin{pmatrix}
 P^{-1}+P^{-1}Q S^{-1}RP^{-1}&-P^{-1}QS^{-1}\\
 -S^{-1}RP^{-1}&S^{-1}
 \end{pmatrix}.
\tag{4}
\]
These formulas are identities over any commutative ring when the displayed block inverses exist: multiply the block factors of the Schur decomposition to prove both. Every block at a recursive call has constant coefficient identity, so every needed inverse exists. At the 1-by-1 base use the scalar inverse. The empty matrix has determinant 1. Padding to a power of two by an identity block does not alter the determinant or the requested inverse.

The recurrence is two calls of size n/2 and a fixed number of matrix multiplications, additions and scalar operations at the current size. Since \(\gamma>1\), the resulting geometric sum is O((L+1)^2 n^\gamma). This proves (3), without division by the index of a power sum or interpolation over too small a field. \(\square\)

## 3. The original parity-matching question

Let A be the zero-diagonal symmetric 0/1 adjacency matrix of G. Let M_j be its number of j-edge matchings. Over \(\mathbb F_2[t]\),

\[
 \det(I+tA)=\sum_{j\ge0}(M_j\bmod2)t^{2j}.
\tag{5}
\]

Indeed, use the determinant permutation expansion. Signs are all 1 in characteristic two. Any permutation with a cycle of length at least 3 is paired with the permutation reversing the cycle of length at least 3 containing the least vertex among such cycles. The map is a fixed-point-free involution and preserves the monomial because A is symmetric. These terms cancel. The survivors consist of fixed points with weight 1 and transpositions on actual edges with weight t squared. Such transpositions are exactly matchings.

For k>n/2 the answer is zero. Otherwise use Lemma 1 with B=I+tA, L=2k, then read coefficient t^{2k}. This computes simultaneously all matching parities through order k in O((k+1)^2 n^\gamma) deterministic bit operations. Taking L=2k is exact since passage to the truncated ring preserves the coefficients in this range.

**Corollary 2.** The uncoloured problem \(\oplus\mathrm{Match}\) explicitly left open after the source's Theorem 10 (full-version Theorem 1.10) is solvable in FPT-matrix-multiplication time.

We emphasize that the determinant identity is classical and not a novelty claim. Curticapean, Dell and Husfeldt, *Modular counting of subgraphs: Matchings, matching-splittable graphs, and paths*, ESA 2021, [DOI 10.4230/LIPIcs.ESA.2021.34](https://doi.org/10.4230/LIPIcs.ESA.2021.34), explicitly recall the parity matching reduction to determinant. The recent manuscript *The parity of the number of L-cycles, L≥3, is determined by the 2-dimensional Weisfeiler-Leman test exactly for L in 3,4,5,6,7,9*, [Hexagon 2612.02863v1, Appendix C](https://hexagonmath.org/pdf/2612.02863v1), also explicitly uses the characteristic polynomial coefficients for matching parity in the proof of their different 2-WL invariance statement. Neither ingredient requires our parameterized truncation algorithm. The point here is to extract exactly the source-requested matrix multiplication exponent without a factor depending on n from full symbolic interpolation or power-series precision.

## 4. All normalized quadratic-fingerprint signatures

Möbius inversion on the partition lattice gives the inverse of (2):

\[
 s(d)=\sum_{\pi\in\Pi_d}\ \prod_{B\in\pi}\chi(|B|,s)
 \quad(d\ge1),\qquad s(0)=1.
\tag{6}
\]

For completeness, on each partition \(\pi\) take the product of (2) on its individual blocks. This equals \(\sum_{\rho\le\pi}\mu(\rho,\pi)\prod_{C\in\rho}s(|C|)\), by factorization of the partition-lattice interval Möbius function. Summing over \(\pi\) gives only the top partition term, proving (6). These finite integer identities reduce modulo two.

Assume henceforth all fingerprints of order at least three vanish. For each vertex write

\[
 a_v=\chi(1,s_v)=s_v(1),\qquad b_v=\chi(2,s_v)=s_v(2)+s_v(1)^2.
\tag{7}
\]

Then (6) expresses each s_v(d) as the weighted sum of partitions of d distinct elements into singletons and pairs, with weights a_v for a singleton and b_v for a pair. Because the weights are in F_2, there are only four possible normalized signatures: a=b=0 gives s(d)=1 iff d=0; a=1,b=0 gives s(d)=1 for all d; a=0,b=1 gives s(d)=1 iff d is even (the number of perfect pairings of 2j elements is odd); a=b=1 gives s(d)=1 iff d≤1 (the singleton/pair partition counts follow I_d=I_{d-1}+(d-1)I_{d-2}, with I_0=I_1=1 and I_2=0 modulo two, and all d≥2 then vanish modulo two). Conversely any such signature satisfies (6) with those a,b, and the unique inverse (2) gives vanishing higher fingerprints.

The next construction is useful because it applies simultaneously to any mixture of these four signatures, not only to matching or even-degree subgraphs individually.

Construct the set of 2m half-edges
\(\mathcal H=\{(v,e):v\in e\}\). For a half-edge h=(v,e) let \(\bar h\) be the other half-edge of the same edge, and let v(h)=v. Define a symmetric matrix W(t) on \(\mathcal H\), as follows.

* Diagonal entry \(W_{hh}=t a_{v(h)}\).
* If \(h\ne h'\) lie at the same vertex v, set \(W_{hh'}=t b_v\).
* If \(h'=\bar h\), set \(W_{hh'}=1\).
* All other entries are zero.

These cases are disjoint since G has no loops. In \(\mathbb F_2[t]\),

\[
 \boxed{\det W(t)=
   \sum_{A\subseteq E}t^{2|A|}\prod_{v\in V}s_v(\deg_A(v)).}
\tag{8}
\]

To see this, pair permutations containing cycles of length at least three by reversal of the unique such cycle containing the least half-edge in such cycles, exactly as in (5). The only noncancelled terms are permutations of fixed points and 2-cycles. For such a permutation, call original edge e unselected if its two half-edges form their partner 2-cycle, whose weight is 1. Otherwise call e selected. Both its half-edges must then be covered separately at their respective vertices: each is a local singleton, or belongs to a local pair at its vertex. Conversely any edge subset A and a singleton/pair partition of its incident selected half-edges at each vertex specify a unique such permutation, by assigning all unselected edges their partner transpositions. A local singleton contributes \(t a_v\), and a local pair contributes \((t b_v)^2=t^2 b_v\) because \(b_v^2=b_v\) in F_2. There are exactly 2|A| half-edges in the local partitions. The powers of t hence sum to 2|A| and summing the weights of local partitions gives s_v(\deg_A(v)) by (6). This proves (8), including degenerate zero weights and isolated vertices.

The determinant (8) appears to have size 2m, but a low-rank form collapses it to size n. Let J be the permutation matrix of the fixed-point-free partner involution \(h\mapsto\bar h\). Let U be the 2m-by-n vertex-incidence matrix, with U_{hv}=1 iff v=v(h). Define C=diag(b_v) on V and let
\[
 D=J+t\,\operatorname{diag}(a_{v(h)}+b_{v(h)}:h\in\mathcal H).
\]
Then
\[
 W=D+tUCU^{\mathsf T}.
\tag{9}
\]
Indeed the rank-n term places \(t b_v\) at all entries of each local half-edge block, including its diagonal, and the diagonal correction in D makes the final diagonal \(t a_v\). Grouping the two partners of every edge together, D is a direct sum over e=uv of 2-by-2 blocks
\[
 D_{e}=
 \begin{pmatrix}
  t(a_u+b_u)&1\\
  1&t(a_v+b_v)
 \end{pmatrix}.
\tag{10}
\]
The constant term of each block determinant is 1. Thus D is invertible in the truncated ring \(R_L\) for L=2k. Its determinant and its sparse block inverse can be computed in O((L+1)^2 m) bit operations (using scalar unit inversion and multiplication for each block).

The determinant lemma over a commutative ring gives
\[
 \det W=\det D\cdot
  \det\left(I_n+tC U^{\mathsf T}D^{-1}U\right).
\tag{11}
\]
Specifically, first factor D and use \(\det(I+XY)=\det(I+YX)\) for rectangular X,Y. The latter identity follows by taking the two Schur complements of the matrix with identity diagonal blocks and off-diagonal blocks X and -Y. It holds over any commutative ring. This proves (11) even if the diagonal matrix C is singular.

Compute \(U^{\mathsf T}D^{-1}U\) without large dense matrix multiplication: each inverse block (10) contributes its four scalar entries to positions (u,u),(u,v),(v,u),(v,v) in the n-by-n matrix. These are the only entries of \(D^{-1}\); therefore the accumulation is exact. Initialize the n-by-n coefficient arrays to zero, accumulate for all edges, then left multiply by the diagonal C and multiply by t. Constructing the matrix in (11) costs O((L+1)^2(m+n^2)) bit operations, which is O((L+1)^2 n^\gamma) for simple graphs. Its constant coefficient is I_n. Apply Lemma 1 and multiply by det D, then extract coefficient t^{2k}. By (8) and truncation this equals (1).

**Theorem 3.** For every graph with normalized symmetric binary signatures whose fingerprints of order at least three all vanish, the uncoloured parity Holant can be evaluated simultaneously through size k in deterministic O((k+1)^2 n^\gamma) bit operations. This includes arbitrary mixtures of the four signatures described after (7).

If all b_v=0, the definition instead gives the simpler elementary-symmetric-polynomial product
\[
  \sum_{A\subseteq E} x^{|A|}\prod_v s_v(\deg_A(v))
    =\prod_{uv\in E}(1+x a_u a_v).
\tag{12}
\]
Updating an array of coefficients through degree k at each edge yields O((k+1)(m+n)) time (reading the vertices and edges inclusive). This is the source's near-linear class in the uncoloured setting without needing (11).

The classical unparameterized parity Holant literature also contains substantive antecedents. H. Guo, P. Lu and L. G. Valiant, *The Complexity of Symmetric Boolean Parity Holant Problems*, [actual paper](https://homepages.inf.ed.ac.uk/hguo/papers/ParityHP.pdf), Section 3.3, Theorem 3.9 and Lemma 3.14, already give polynomial-time parity algorithms and characterize symmetric Boolean matchgate signatures, including matching and parity signatures. Their reduction via gadgets and Pfaffian sums is not claimed here as new. Our result uses the cardinality mark and fast vertex-size compression (11), not merely polynomial time for the unmarked parity problem. In particular simply running a determinant algorithm on a generic gadget expansion with O(m) vertices would not yield the required exponent in n on dense graphs.

## 5. The complete normalized uncoloured parity trichotomy

**Theorem 4.** Let S be a fixed finite family of normalized F_2 signatures, and use the source's classes of (2). Then the following hold for uncoloured parity Holants.

1. Type T_2[Lin]: deterministic FPT-near-linear time.
2. Type T_2[\omega]: deterministic FPT-matrix-multiplication time; no FPT-near-linear algorithm unless the Triangle Conjecture fails, in exactly the sense of the coloured lower bound in the source's Theorem 4.13.
3. Type T_2[\infty]: Mod2-W[1]-hard under the parameterized reductions of the source.

This is a trichotomy of algorithmic bound/hardness regimes, in the same conditional sense as the source's coloured modular result; it does not assert an unconditional separation of FPT and Mod2-W[1].

**Proof.** The upper bounds are (12) and Theorem 3. For the lower bounds we reduce the source's edge-coloured modular Holant problem to its uncoloured version for the identical family S.

Write E_i for the edges of color i, i=1,...,k, a partition of E. For each subset B of [k] let G_B have all n vertices of G, the same assigned signatures, and only edges in the classes indexed by B. Its uncoloured size-k value is \(H(G_B,k)\). Inclusion-exclusion says that the coloured answer is

\[
 \sum_{B\subseteq[k]}(-1)^{k-|B|}H(G_B,k).
\tag{13}
\]

Indeed a given subset A of exactly k edges survives iff every color occurs, and this is equivalent to taking exactly one edge of each color. The inclusion-exclusion identity is an integer polynomial identity so holds modulo two, where all signs happen to be 1. Keeping isolated vertices with their original signatures causes no problem (s(0)=1). This is a parameterized Turing reduction, with 2^k queries, unchanged n, unchanged parameter k, and each input at most the original size. Its preparation overhead is O(2^k(m+n)) and it never divides by k!.

The lower bounds for coloured Holants in the source's Theorem 4.13 now transfer. For type T_2[\omega], a hypothetical FPT-near-linear uncoloured algorithm would yield a coloured one by (13), contradicting that theorem's conditional lower bound unless the Triangle Conjecture fails. For type T_2[\infty], use its stated Mod2-W[1]-hardness and compose its parameterized reductions with (13). The modulus and fixed signature family are unchanged.

The source's final fine-grained clause in Theorem 4.13 prints the un-subscripted p-Holant symbol although its surrounding statement is explicitly modular; we conservatively use only its unambiguous Mod_p-W[1]-hardness conclusion in the third branch. No separate stronger exponent claim is needed for this complete trichotomy. \(\square\)

Thus both the specific open parity matching question and the normalized uncoloured analogue of the source's parity trichotomy follow from vertex-sized truncated determinants, while the higher-fingerprint obstruction is inherited from the established coloured lower bounds.

## 6. Relation to other counting problems and limits

The key distinction from characteristic-zero Holants is genuine cancellation. In characteristic two there is no division by k! in (13), and the half-edge determinant (8) exactly removes longer permutation cycles rather than estimating or ignoring them. For odd primes, reversal would add rather than cancel the two terms in general, and the singleton/pair partition expansion does not reduce to (8). We therefore make no all-prime claim.

The source's coloured modular theorem assumes nonzero s(0) modulo the prime. The next section removes this restriction from the uncoloured trichotomy by a different exact multivariate marking argument; no extension of the source's coloured lower-bound proof is necessary.

Finally the new result is an uncoloured exact cardinality coefficient algorithm with a specified matrix multiplication exponent. The classical parity determinant, matchgates, Möbius inversion, Schur complements, and the source's coloured trichotomy are explicitly used as antecedents. There is no first determinant representation or first polynomial-time parity matching claim.


## 7. The full trichotomy without the normalization hypothesis

We now allow any finite signature family \(\mathcal S\) with values in \(\mathbb F_2\), and arbitrary s(0). Define the normalized subfamily \(\mathcal S_+=\{s\in\mathcal S:s(0)=1\}\). The fingerprints of (2) are computed on that subfamily only. In particular an empty \(\mathcal S_+\) satisfies the linear-fingerprint criterion vacuously. The criterion agrees in form with the source's exact (non-modular) coloured Theorem 5.9 and its treatment of zero constants in Section 5, but the source's Theorem 4.13 on modular counts explicitly assumes all constants are nonzero. Its exact uncoloured classification in Section 6 also does not apply to parity. We give an upper bound by a direct multivariate extension of (11).

In fact the algorithm is a little more general: designate a set T of r exceptional vertices, each with an arbitrary effectively evaluable binary symmetric signature, and suppose all vertices outside T have normalized signatures with no fingerprints beyond order 2. The running time is \(f(k,r)O(n^\gamma)\). When all vertices outside T have only linear fingerprints, the time is \(f(k,r)O(n+m)\). The finite families of signatures are fixed; one can more generally supply their tables through degree k for exceptional vertices.

Temporarily replace each exceptional vertex's original signature by the constant-one signature, i.e. use \(a_v=1,b_v=0\) there, and leave other signatures unchanged. Denote these temporary signatures by \(\widetilde s_v\). Associate a distinct formal variable \(z_v\) to each \(v\in T\), and write \(w_v=z_v\) on T and \(w_v=1\) outside T. Use the marked generating polynomial
\[
 \mathcal P(t,\boldsymbol z)=
 \sum_{A\subseteq E} t^{2|A|}
       \prod_{v\notin T}s_v(\deg_A(v))\,
       \prod_{v\in T}z_v^{2\deg_A(v)} .
\tag{14}
\]
The original uncoloured parity count at size k is extracted from this polynomial by the linear operation
\[
 H(G,k)=
 \sum_{(d_v)_{v\in T}\in\{0,\dots,k\}^T}
       [t^{2k}\prod_{v\in T}z_v^{2d_v}]\mathcal P(t,\boldsymbol z)
       \prod_{v\in T}s_v(d_v).
\tag{15}
\]
The original signatures on T are restored by the final product, not by assuming any special form of their positive-degree values. For a simple graph with k selected edges every degree is at most k, so (15) includes every contributing subset exactly once. In particular all mandatory-vertex conditions are tested, including any zeros at positive degrees.

To compute (14), alter the half-edge determinant construction of Section 4 as follows. For a half-edge h incident to v let \(w_h=w_v\). Put:
- \(t a_v w_h^2\) on its diagonal;
- \(t b_v w_h w_{h'}\) for a pair of different half-edges h,h' at the same vertex v;
- 1 for its unselected partner pair \(h,\bar h\);
- 0 elsewhere.

Call this symmetric matrix \(W(t,\boldsymbol z)\). In the determinant expansion, reversing a cycle of length at least three still preserves its entire multivariate monomial, so the same cancellation holds. A selected half-edge now contributes \(t w_h^2\): for a singleton this is directly its diagonal factor times a_v; for a local pair the transposition contributes
\[
 (t b_v w_h w_{h'})^2=t^2 b_v w_h^2 w_{h'}^2 .
\]
An unselected edge has its partner transposition with weight 1. Therefore an edge subset A acquires the degree-mark monomial in (14). Local singleton/pair partitions sum to the temporary normalized signatures, whose values at the exceptional vertices are all 1. The proof of (8) now gives the exact identity
\[
 \det W(t,\boldsymbol z)=\mathcal P(t,\boldsymbol z).
\tag{16}
\]
The degree doubling in the auxiliary variables, just as in t, is deliberate to preserve symmetry in the transposition terms over characteristic two.

Let \(U_w\) have entries \((U_w)_{hv}=w_h\) when \(v=v(h)\) and zero otherwise. For the temporary a_v,b_v put \(C=\operatorname{diag}(b_v)\) and
\[
 D=J+t\,\operatorname{diag}((a_{v(h)}+b_{v(h)})w_h^2).
\tag{17}
\]
Then exactly as in (9), \(W=D+tU_w C U_w^{\mathsf T}\), so
\[
 \mathcal P=\det D\,
    \det\left(I_n+t C U_w^{\mathsf T}D^{-1}U_w\right).
\tag{18}
\]
For the computational interpretation work throughout in
\[
 R_{k,r}=\mathbb F_2[t,(z_v)_{v\in T}]
         /(t^{2k+1},(z_v^{2k+1})_{v\in T}).
\tag{19}
\]
All coefficient indices in (15) survive this quotient exactly. The matrix D is again a direct sum of 2-by-2 partner blocks, each with determinant of constant t-term 1 even as a polynomial in the z variables. Thus D is invertible in R_{k,r}: the ideal (t) is nilpotent. Its blocks are computed by their scalar determinant and adjugate. Their contributions to \(U_w^{\mathsf T}D^{-1}U_w\) use the same four entries per edge, multiplied by the corresponding w_h and w_{h'}. No matrix of size 2m need be materialized.

The second determinant in (18) has constant term I_n with respect to t. Lemma 1 applies without substantive change over (19). To verify complexity explicitly, elements of this ring have at most \(M=(2k+1)^{r+1}\) binary coefficients; naive polynomial multiplication followed by truncation costs a parameter-only polynomial in M,k,r. Matrix multiplication over the ring is the sum of coefficient matrix products for the at most M² pairs of exponents which survive truncation, each computed over F_2 with cost O(n^\gamma). Coefficient organization costs at most a parameter-only factor times n² (each index has at most (r+1) entries). Scalar unit inversion for all pivots uses the finite t-geometric series, with at most 2k+1 terms, since the constant t-term is 1. The Schur complement keeps constant t-term I; the same recurrence proves the O(n^\gamma) exponent with a factor depending only on k,r. The block contributions, initialization, det D multiplication, and the coefficient sum (15) also fit this bound. Hence the entire algorithm requires \(f(k,r)O(n^\gamma)\) bit operations in the same matrix multiplication model as before.

If the non-exceptional signatures have only linear fingerprints, the temporary signatures all have b_v=0 and we may directly compute the simpler marked polynomial
\[
 \mathcal P_0(x,\boldsymbol y)=\prod_{uv\in E}
     \left(1+x a_u a_v y_u y_v\right),
\tag{20}
\]
where \(y_v\) is a formal variable for v in T and 1 otherwise. Its coefficients at \(x^k\prod_{v\in T}y_v^{d_v}\) are exactly the same marked subset counts, without degree doubling. Truncate every variable above degree k. Updating the coefficient array of size \((k+1)^{r+1}\) at every edge, then performing the coefficient sum with the original exceptional signatures as in (15), costs \(f(k,r)O(n+m)\). This is a direct near-linear algorithm for this regime.

We have proved the desired general exceptional-vertex bound, without imposing any conditions on the exceptional signatures themselves. We now specialize it to remove the normalization restriction entirely.

**Theorem 5 (full uncoloured parity trichotomy).** Let \(\mathcal S\) be any fixed finite effectively evaluable family of symmetric signatures over \(\mathbb F_2\), and classify its normalized subfamily \(\mathcal S_+\) by the fingerprints (2).

1. If \(\mathcal S_+\) is type T_2[Lin], the uncoloured parity Holant for \(\mathcal S\) has a deterministic FPT-near-linear-time algorithm.
2. If \(\mathcal S_+\) is type T_2[\omega], the problem for \(\mathcal S\) has a deterministic FPT-matrix-multiplication-time algorithm, and cannot have an FPT-near-linear algorithm unless the Triangle Conjecture fails (with the source's same interpretation).
3. Otherwise \(\mathcal S_+\) is type T_2[\infty], and the problem for \(\mathcal S\) is Mod2-W[1]-hard under the parameterized reductions of the source.

**Proof.** Let T be the set of all vertices whose assigned signature equals zero at degree zero, and r its cardinality. Any nonzero term in (1) has at least one selected incident edge at every vertex in T. Since any chosen set of k edges has at most 2k nonisolated vertices, if r>2k all terms vanish and we may return zero after reading the input. Otherwise replace the exceptional vertices as in (14)–(20), with r≤2k. Their algorithmic factors \(f(k,r)\) are now bounded by a computable function of k alone (take the maximum for 0≤r≤2k). This proves each of the two tractability statements, including the empty normalized subfamily. For type T_2[\omega] or T_2[\infty], restriction of inputs to the normalized subfamily gives exactly the problems in Theorem 4, with unchanged signature assignments, n, and k. Thus the already-established conditional lower bound and hardness carry over to the full family directly. No modular lower-bound theorem for signatures vanishing at degree zero is invoked. \(\square\)

This completes the entire uncoloured parity classification for symmetric binary signatures. The source's explicit smaller question about uncoloured matching parity is addressed independently in Section 3, even without the later extensions.

