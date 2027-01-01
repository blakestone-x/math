# Clique bordering of hypercubes: exact leading asymptotic and all perfect Hamming lengths

## Packing–covering bounds and a support-preserving orthogonal rotation construction

Blake Stone — January 1, 2027

### Abstract

Abiad, Fallat, Kempton, Levene, Oblak, Šmigoc, Tait and Vander Meulen asked in 2023 for the least positive clique size s such that the join K_s∨Q_t of a clique with the t-dimensional hypercube admits a symmetric matrix with exactly two distinct eigenvalues. We show that this least size is asymptotic to 2^t/(t+1), and determine it exactly at every perfect Hamming length t=2^a−1, where it equals 2^t/(t+1). The underlying mechanism holds for every graph that already admits a symmetric orthogonal realization: the maximum size of a distance-three packing is a lower bound for the clique-bordering threshold, and the minimum size of a dominating set is an upper bound. The upper construction mixes each dominating vertex with one separate auxiliary coordinate by an orthogonal rotation, preserving every original off-diagonal zero, and then rotates only the auxiliary coordinates to obtain the full join pattern. Hypercube matrices in this construction can be chosen rational. A Fourier Gram-matrix certificate gives an additional explicit lower bound ceil(2^t/(t+1)) for odd t and ceil(2^t/(t+2)) for even t. The classical radius-one packing and covering density theorem of Kabatiansky–Panchenko then yields the exact asymptotic constant for every sequence of dimensions. The exact threshold at arbitrary nonperfect lengths is not claimed.

## 1. Definition and original question

For a finite nonempty simple graph G, let S(G) denote the set of real symmetric matrices indexed by its vertices with off-diagonal entry ij nonzero exactly when i and j are adjacent in G. Main diagonal entries are unconstrained. Write q(G) for the minimum number of distinct eigenvalues of any matrix in S(G). For a graph with at least one edge, q(G)≥2, since a real symmetric matrix with only one eigenvalue is a scalar multiple of the identity. Such a graph has q(G)=2 exactly when it admits a symmetric orthogonal realization A∈S(G), A²=I. One direction is trivial; for the other, for eigenvalues λ<μ, the affine transform (2A−(λ+μ)I)/(μ−λ) has eigenvalues ±1 and exactly the same off-diagonal support.

Let K_s∨G be the join of G with a disjoint clique of positive size s, which adds all possible cross edges between the two vertex sets. Define the threshold
\[
 b(G)=\min\{s\in\mathbb Z_{\ge1}:q(K_s\vee G)=2\},
\tag{1}
\]
whenever such an s exists. In this paper it exists by our construction for any G with a symmetric orthogonal realization and no isolated vertices.

The t-dimensional hypercube Q_t has vertices x∈F_2^t with an edge exactly when the Hamming distance between two vertices is one. Set b_t=b(Q_t). The source of the question is [1], actual arXiv:2303.07949v2 §4.2, after Theorem 4.5 (printed p.11). Theorem 4.5 proves q(K_s∨Q_t)≤3 and q(K_s∨Q_{2a+2})=3 for s≤a; the following text explicitly asks for the minimum s giving q=2. The historical argument uses a small distance-separated independent set for a lower obstruction and an earlier joining theorem for existence at sufficiently large s. The current problem catalogue [2], SP-33, restates the exact open threshold. We determine the leading asymptotic and an infinite exact sequence, not the exact integer b_t for every t.

For any graph G let
\[
 p_3(G)=\max\{|C|:\operatorname{dist}_G(x,y)\ge3
                         \text{ for distinct }x,y\in C\}
\]
with distance between distinct components treated as infinity. Let γ(G) be its domination number, the minimum size of a vertex set C such that every vertex lies in C or has a neighbor in C. The radius-one closed neighborhoods of a distance-three packing are disjoint. Domination is precisely a covering by radius-one closed neighborhoods.

**Theorem 1 (general rotation bound).** For any graph G without isolated vertices, admitting a real symmetric orthogonal realization,
\[
                    p_3(G)\le b(G)\le\gamma(G).
\tag{2}
\]
More precisely a dominating set C of any size s provides a direct symmetric orthogonal realization of K_s∨G. If the given symmetric orthogonal realization of G is rational, the constructed realization can also be chosen rational.

**Theorem 2 (hypercube bounds and asymptotic).** For every integer t≥1,
\[
 \max\{A_2(t,3),L_t\}\le b_t\le K_2(t,1),
\quad
 L_t=\begin{cases}
  \lceil 2^t/(t+1)\rceil,& t\text{ odd},\\
  \lceil 2^t/(t+2)\rceil,& t\text{ even},
 \end{cases}
\tag{3}
\]
where A_2(t,3) is the maximum size of a binary length-t code of minimum Hamming distance at least three, and K_2(t,1) the minimum size of a binary radius-one covering code. In particular
\[
 2^{t-\lceil\log_2(t+1)\rceil}
       \le b_t\le 2^{t-\lfloor\log_2(t+1)\rfloor},
       \qquad
 \boxed{\lim_{t\to\infty}\frac{(t+1)b_t}{2^t}=1}.
\tag{4}
\]
For every a≥1, we have the exact formula
\[
                 \boxed{b_{2^a-1}=2^{2^a-1-a}} .
\tag{5}
\]
The ratio between the two elementary code-based endpoints in (4) is at most two, and they coincide for (5). The limit in (4) is unconditional and uses the established 1988 radius-one optimum packing/covering theorem [3]. The Fourier certificate (3) is independent of that asymptotic theorem and supplies a direct strong finite lower bound.

The proofs of (2)–(5) follow.

## 2. The packing lower bound for all graphs

Suppose a symmetric orthogonal matrix for the join has block form
\[
 X=\begin{pmatrix}B&C\\C^T&D\end{pmatrix},
\qquad X^2=I,
\tag{6}
\]
where B has the original graph support and C is an |V(G)|×s matrix with every entry nonzero by the complete join. The original-original block of X² gives
\[
                         CC^T=I-B^2.
\tag{7}
\]
If vertices u,v have distance at least three in G, then (B²)_{uv}=0. In fact no index w can have both B_{uw} and B_{wv} nonzero: for w distinct from u,v this would give a path of length two, while w=u or v would require u,v adjacent. This also holds if u,v are in distinct components. Their two cross rows C_{u,*},C_{v,*} are therefore orthogonal by (7). All cross rows are nonzero.

For a set of p_3(G) pairwise distance-three separated vertices these rows are mutually orthogonal nonzero vectors in R^s. Hence s≥p_3(G), proving the lower inequality of (2). This is the same kind of common-neighbor obstruction already used in [1, Theorem 4.5], but applying it to a full Hamming code gives the much larger and sharp asymptotic lower bound for Q_t. No new generic common-neighbor obstruction is claimed.

## 3. The dominating-set rotation upper bound

Let A∈S(G) be symmetric orthogonal, and suppose G has no isolated vertices. Each diagonal entry A_{vv} is strictly less than one in absolute value: the v-th row has sum of squared entries one and at least one nonzero off-diagonal entry. In particular A_{vv}<1.

Choose a dominating set U with s=|U|≥1. Add one auxiliary dimension f_v for each v∈U, orthonormal and perpendicular to the coordinate spaces with basis e_v for original vertices. Start with the symmetric orthogonal block matrix
\[
                              Y_0=A\oplus I_s.
\tag{8}
\]
For every v∈U choose c_v,d_v∈(0,1) with c_v²+d_v²=1, and rotate the plane spanned by e_v,f_v, replacing the basis by
\[
 e'_v=c_ve_v+d_v f_v,\qquad
 f'_v=-d_v e_v+c_v f_v .
\tag{9}
\]
These planes are disjoint, so all the rotations form one orthogonal change of basis. For v outside U put e'_v=e_v and c_v=1,d_v=0 (with no associated auxiliary coordinate). In the new ordered bases for the original and auxiliary vertex sets, Y_0 becomes a symmetric orthogonal matrix Y with blocks B,C,D as in (6).

For any two distinct original vertices u,v, the compressed original block satisfies
\[
                    B_{uv}=c_uc_vA_{uv}.
\tag{10}
\]
Thus it has the exact original off-diagonal support, since every c_v>0. Its main diagonal can change, which is permitted. For any selected auxiliary vertex v∈U, the corresponding cross column satisfies
\[
         C_{u,v}=-c_ud_vA_{uv}+\mathbf1_{u=v}d_vc_v
                 \quad(u\in V(G)).
\tag{11}
\]
If u=v∈U, it contains C_{v,v}=d_v c_v(1−A_{vv})>0. If u∉U, there is by domination a neighbor v∈U, and its entry C_{u,v}=−d_v A_{uv} is nonzero. Thus every row of the cross block is nonzero. This is the only combinatorial condition needed before the final rotation.

The new auxiliary diagonal is
\[
                     D_{vv}=d_v^2 A_{vv}+c_v^2
                              =1-d_v^2(1-A_{vv}).
\tag{12}
\]
If s≥2 we may choose these values pairwise distinct: each decreases strictly from one as d_v increases from zero, and its image contains an interval just below one. Choose distinct numbers in the common intersection of these finitely many intervals, and use the corresponding d_v. Thus D is nonscalar. This also follows by choosing the rotations successively to avoid the finitely many already specified values. If the initial A is rational, all these choices can be made with c_v,d_v rational via the rational Pythagorean parametrization
\[
 c_v=(1-z^2)/(1+z^2),\qquad d_v=2z/(1+z^2),
                     \quad z\in\mathbb Q\cap(0,1).
\tag{13}
\]
There are infinitely many such choices near zero, so avoiding finitely many diagonal coincidences is exact.

We now conjugate Y by I on original coordinates and a single real orthogonal matrix R on auxiliary coordinates:
\[
 X(R)=\begin{pmatrix} I&0\\0&R^T\end{pmatrix}
      Y
      \begin{pmatrix} I&0\\0&R\end{pmatrix}
       =\begin{pmatrix}B&CR\\R^TC^T&R^TDR\end{pmatrix}.
\tag{14}
\]
This preserves symmetry, orthogonality and the entire original block.

If s=1, (11) already implies every cross entry is nonzero (one column, no zero row), and there are no off-diagonal entries to require in a one-vertex clique. Hence (14) already works with R=1.

For s≥2, we claim an R∈SO(s) exists such that every entry of CR is nonzero and every off-diagonal entry of R^TDR is nonzero. Each entry is a real analytic function of R on the connected real analytic manifold SO(s). For a given cross entry (u,j), the row C_{u,*} is nonzero; by choosing the j-th column of R parallel to that row, one makes the entry nonzero. The column can be extended to an oriented orthonormal frame. Thus this analytic function is not identically zero.

For a given pair i≠j, the symmetric D has at least two different eigenvalues since it is nonscalar. Choose orthonormal eigenvectors a,b for them, and give the two designated columns of R the values (a+b)/√2 and (a−b)/√2. The (i,j) entry of R^TDR is then half the difference of those eigenvalues and is nonzero. Extend to an orthonormal frame and if needed change a column sign to make its determinant +1; this preserves nonzeroness. This works also when s=2. Hence none of the finitely many requested analytic functions is identically zero. A nonzero real analytic function on a connected real analytic manifold has zero set of empty interior; thus the intersection of the finitely many open dense nonzero sets is nonempty. Choose R there.

If the initial A and preliminary rotations are rational, there is also a rational R satisfying all conditions. Rational special orthogonal matrices are dense in a neighborhood of the identity via the Cayley transform R=(I−J)(I+J)^{-1} of real skew-symmetric J near zero, taking rational J. The analytic nonzero conditions above have an open dense common solution set, so it intersects that neighborhood in an open subset; density supplies a rational R inside it. All blocks of (14) then remain rational.

This constructs a symmetric orthogonal matrix whose off-diagonal support is exactly the join: original-original support is verified in (10), full cross and full auxiliary clique support in (14). Since this graph has edges the realization cannot be a scalar matrix; its two possible eigenvalues ±1 both occur. Thus q(K_s∨G)=2 for this exact s=|U|, proving the upper bound of (2) and the rational supplement.

The construction also works for any s'≥|U| if desired: begin with additional isolated auxiliary coordinates of diagonal ±1 before the final generic mixing, with zero cross columns there. Every original cross row remains nonzero, and if the enlarged auxiliary block has size at least two it can be made nonscalar by its diagonal signs or the already distinct values (12). This confirms upward availability directly. The threshold bound (2) itself does not require this extra observation.

## 4. Application to the cube and explicit code bounds

The hypercube has a rational zero-diagonal symmetric orthogonal realization. For Q_1 use
\[
 A_1=\begin{pmatrix}0&1\\1&0\end{pmatrix}.
\]
Inductively given A_t choose fixed nonzero rational α,β with α²+β²=1, e.g. α=3/5,β=4/5, and define
\[
 A_{t+1}=\begin{pmatrix}\alpha A_t&\beta I\\
                         \beta I&-\alpha A_t\end{pmatrix}.
\tag{15}
\]
It is rational and symmetric, has zero diagonal, squares to I by the inductive identity, and has exactly the support of the two copies of Q_t and their matching cross edges, i.e. Q_{t+1}. This is the known hypercube construction also recalled in [1, Theorem 4.5]; it is not asserted new. Each cube has no isolated vertices. By Theorem 1 applied to it,
\[
                 A_2(t,3)\le b_t\le K_2(t,1).
\tag{16}
\]
The upper bound yields rational join matrices because (15) is rational. Thus all our existence upper bounds, including the exact optimum at the perfect lengths, hold even with rational symmetric orthogonal entries. At arbitrary t we do not assert that all possible real optimal thresholds are rationally attainable.

Here are the elementary code bounds explicitly. Let a=floor log_2(t+1), and r=2^a−1≤t. For length r form a binary a×r parity-check matrix whose columns are all distinct nonzero vectors of F_2^a. Its kernel H is a binary linear code of size 2^{r-a} and distance at least three: a nonzero codeword of weight one or two would give respectively a zero column or two equal columns. Every vector's syndrome is either zero or exactly one of these nonzero columns, so zero or one bit change reaches H. Thus H is a perfect radius-one code, and H×F_2^{t-r} covers F_2^t by radius-one balls with 2^{t-a} centers. This proves the upper bound of (4).

For the lower bound let b=ceil log_2(t+1). Choose t distinct nonzero columns of F_2^b containing a basis (possible since b≤t and t≤2^b−1). Their kernel has size 2^{t-b}, again distance at least three. This proves the lower bound in (4) by (16). The two endpoints differ by at most a factor two. At t=2^a−1 both are 2^{t-a}, proving the exact (5), including t=1 where the join K_1∨Q_1 is K_3.

Finally the primary classical theorem [3] gives
\[
              \frac{(t+1)A_2(t,3)}{2^t}\to1,
           \qquad \frac{(t+1)K_2(t,1)}{2^t}\to1 .
\tag{17}
\]
It concerns packings and coverings by unit-radius closed Hamming balls, whose common cardinality is t+1. Disjointness is exactly minimum distance at least three. Its conclusion holds as t tends to infinity through *all* positive integers, not just perfect-code lengths. Squeeze (16) between (17) to prove the exact limit (4). This is a direct new connection between the inverse eigenvalue threshold and the classical coding result; (17) is credited in full, not re-proved or called a new coding result.

An optional quantitative consequence of a reported December 2026 improvement is worth distinguishing from this unconditional argument: Nilsson's certxiv:2612.00134v4 [4, Theorem 6.1] states K_2(t,1)(t+1)/2^t≤1+O(t^{-1/8}). If this reported theorem is used, the explicit lower certificate below gives \(b_t=(1+O(t^{-1/8}))2^t/(t+1)\), since its relative lower error is at most O(1/t). We inspected the exact PDF statement but have not independently replayed its formal verification. The unconditional all-length leading constant above uses only the published 1988 result and is independent of [4].

## 5. Direct Fourier Gram rank certificate

We prove the finite lower bound L_t in (3) independently of any existence theorem for distance-three codes. Write n=2^t; t=1 was proved already, so assume t≥2. In any join realization (6), normalize the nonzero cross rows to unit length, writing v_x=C_{x,*}/||C_{x,*}|| for x∈Q_t. Let M be their real Gram matrix:
\[
                    M_{xy}=\langle v_x,v_y\rangle .
\]
It is PSD, has diagonal one, rank≤s, and by (7) satisfies M_{xy}=0 whenever the Hamming distance is at least three.

For a subset S⊆[t] write χ_S(x)=(-1)^{\sum_{i\in S}x_i}, a Walsh character. For k=0,...,t set
\[
                    Y_k=\binom tk^{-1}\sum_{|S|=k}\chi_S\chi_S^T.
\tag{18}
\]
Here χ_S is the vector of its signs on all n vertices. Each Y_k is PSD with diagonal one; it depends entrywise only on the Hamming distance. Put x_k=t−2k. At distance one, the entry is x_k/t, because a uniform k-subset contains a given coordinate with probability k/t. At distance two it is
\[
                    \frac{x_k^2-t}{t(t-1)} .
\tag{19}
\]
Indeed for a uniform assignment of k minus signs and t−k plus signs to the coordinates, the sum of the t signs is exactly x_k. The mean product of an ordered distinct pair is ([(Σ signs)^2−Σ signs²]/[t(t−1)])=(x_k²−t)/(t(t−1)). The character product at Hamming distance two is exactly such a pair product.

For odd t≥3 choose Y=Y_{(t+1)/2}, so x_k=−1. Its entries at both distances one and two are −1/t by (19). For even t≥2 choose
\[
 Y=(1-w)Y_{t/2}+w Y_{t/2+1},\qquad
                   w=\frac{t}{2(t+1)}.
\tag{20}
\]
The corresponding x_k values are 0 and −2. Their mixture has mean −2w=−t/(t+1), so the distance-one value is −1/(t+1). Their mean square is 4w=2t/(t+1); substitution in (19) gives
\[
  \frac{2t/(t+1)-t}{t(t-1)}=-\frac1{t+1},
\]
the same distance-two value. Thus in either case Y is PSD, has diagonal one, and has entry −1/h at distances one and two, with h=t if t is odd and h=t+1 if t is even. This particular test is an elementary Hamming-scheme Fourier certificate; we do not need general semidefinite-program duality.

The entrywise square M∘M is PSD by the Schur product theorem (or as the Gram matrix of the vectors v_x⊗v_x). For PSD matrices R,S, tr(RS)=tr(R^{1/2} S R^{1/2})≥0. Therefore using the support zeros of M and the exact values of Y,
\[
       0\le\operatorname{tr}((M\circ M)Y)
             =n-\frac1h(\|M\|_F^2-n).
\]
It follows that ||M||_F²≤n(h+1). Finally Cauchy–Schwarz on the nonzero eigenvalues of PSD M gives
\[
 n^2=(\operatorname{tr}M)^2
       \le\operatorname{rank}(M)\|M\|_F^2
       \le s\,n(h+1).
\]
Hence s≥ceil(n/(h+1)), exactly L_t. For t=1 the same asserted value is one, already given by the positive size threshold and the construction. This proves all finite and asymptotic assertions of Theorem 2.

## 6. Sources and exact scope

[1] Aida Abiad, Shaun M. Fallat, Mark Kempton, Rupert H. Levene, Polona Oblak, Helena Šmigoc, Michael Tait and Kevin Vander Meulen, *Bordering of Symmetric Matrices and an Application to the Minimum Number of Distinct Eigenvalues for the Join of Graphs*, arXiv:2303.07949v2 (August 31, 2023), https://arxiv.org/pdf/2303.07949v2; Linear Algebra Appl., https://www.sciencedirect.com/science/article/pii/S0024379523003506. Actual §1 fixes the unconstrained-main-diagonal support convention. Actual §4.2 after Theorem 4.5, printed p.11, asks for the minimum clique size giving q(K_s∨Q_t)=2. The recursive orthogonal cube representation and the small independent-set obstruction in that theorem are expressly credited.

[2] *Open Problems in Numerical Linear Algebra*, canonical SP-33, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/eigenvalues-and-inverse-problems/SP-33/README.md (December 30, 2026 check). Restates the exact threshold open problem; used as a pointer to the primary source [1], not as a mathematical premise.

[3] G. A. Kabatiansky and V. I. Panchenko, *Unit Sphere Packings and Coverings of the Hamming Space*, Problems Inform. Transmission 24(4) (1988), 261–272 (Russian original Probl. Peredachi Inf. 24(4), 3–16). Official primary archive https://www.mathnet.ru/php/archive.phtml?jrnid=ppi&option_lang=eng&paperid=717&wshow=paper. The actual archive abstract states that the densities of optimal unit-radius sphere packings and coverings tend to one as dimension grows; this is the published all-length binary radius-one theorem used in (17). Their short announcement is https://www.mathnet.ru/dan7368.

[4] Willy Nilsson, *Asymptotically optimal binary Hamming coverings at every length*, certxiv:2612.00134v4 (December 2026), https://certxiv.org/pdf/certxiv:2612.00134v4.pdf. Actual Theorem 6.1 (printed p.9) states the improved O(n^{-1/8}) excess bound for radius one and other rates at higher radii. This recent reported theorem is credited for the optional quantitative implication described in §4; no independent formal replay is claimed, and it is not needed for the unconditional leading law or exact perfect lengths.

The classical Hamming parity-check construction, sphere packing and covering terminology, and the elementary orthogonality argument from [1] are credited. The new proof connects both packing and covering thresholds to clique bordering using the distinct-coordinate rotation construction, yields the sharp asymptotic and exact perfect lengths, and gives an additional Fourier finite certificate. It does not claim the exact integer answer at every other length. The current direct source search on the exact Abiad hypercube join question, bordering, Hamming codes and orthogonal supports found [1], the canonical SP-33 registry, and adjacent unrelated hypercube/coding work, not this asymptotic or construction. The raw WRS 14,045-record and AIRR 5,212-record exact and broader searches found no direct match. Our full repository tree at ddcffedc (86,168 paths) likewise found no corresponding theorem after author and synonymous-term screening. Three independent mathematical cold audits reconstructed the complete proof, including the rotation, coding and Fourier certificates; this is a scoped source and proof audit, not an externally refereed priority or formal-verification claim.