# The order-nine Steiner triple incidence graph has minimum semidefinite rank fifteen, over both fields: a Hesse SIC construction and projective-cap lower bounds

2 January 2027. Manuscript with independent mathematical and exact-arithmetic checks.

## Abstract

Deaett and Hall (2017), Question 5.3, ask whether the Heawood graph is the only Steiner triple system incidence graph attaining their lower bound \(b+3\), and specifically whether the order-nine incidence graph has a faithful orthogonal representation in \(\mathbb C^{15}\). We give exact affirmative existence in dimension fifteen, even in \(\mathbb R^{15}\), so the Heawood uniqueness question has a negative answer. One construction uses the nine Hesse symmetric informationally complete (SIC) lines in \(\mathbb C^3\): their twelve exceptional dependent triples are exactly the affine-plane lines of order three, and their negative triple products produce a complementary rank-three Schur matrix. A second independent construction uses nine short integer vectors in \(\mathbb R^3\), with an explicit table of twelve negative triple products. In addition, for every Steiner triple system of order \(v\) and independence number \(\alpha\), we derive a dimension-dependent lower bound on the semidefinite rank of its incidence graph, via spherical cap averaging in complex projective space. This improves \(b+3\) for systems with sufficiently small relative independence number, and yields a logarithmically growing additive term above the number of blocks for the affine systems on \(\mathbb F_3^m\), using the classical cap-set bound. We credit Deaett and Hall's general Schur/triple-product reduction, their lower bound, and the Hesse configuration and cap-set antecedents; the new step is connecting the Hesse and real vector configurations to the rank problem, and the general quantitative projective-cap implication.

## 1. Exact problem and statements

For a finite simple graph \(G\), its minimum semidefinite rank over \(\mathbb F=\mathbb R,\mathbb C\), written \(\operatorname{msr}_{\mathbb F}(G)\), is the smallest rank of a positive semidefinite symmetric or Hermitian matrix whose off-diagonal nonzero pattern is exactly the edge set of \(G\). Equivalently, it is the smallest ambient dimension of a faithful orthogonal representation: assign vectors to vertices so that two distinct vertices are adjacent if and only if their inner product is nonzero. We use this convention throughout; in particular it is not the different orthogonal-rank convention where adjacent vertices are required to be orthogonal.

A Steiner triple system \(\mathcal S\) of order \(v\) has \(v\) points and \(b=v(v-1)/6\) triples (blocks), every pair of distinct points occurring together in exactly one block. Its incidence graph \(G(\mathcal S)\) is bipartite on the point and block labels, with edges given by incidence. Its independence number \(\alpha(\mathcal S)\) below refers to the largest point subset containing no entire block, not the ordinary graph independence number of \(G(\mathcal S)\).

Louis Deaett and H. Tracy Hall, *Orthogonal representations of Steiner triple system incidence graphs*, Discrete Mathematics 340 (2017), 3044–3054, [DOI10.1016/j.disc.2017.07.009](https://doi.org/10.1016/j.disc.2017.07.009), [actual author PDF arXiv:1708.07741](https://arxiv.org/pdf/1708.07741), establish \(\operatorname{msr}_{\mathbb C}(G(\mathcal S))\ge b+3\) for \(v\ge7\) (Theorem 4.4, p.10 of the author PDF). They show equality over both fields for the Fano plane / Heawood incidence graph. Their actual Question 5.3, p.11, is:
> Is the Heawood graph the only incidence graph of a Steiner triple system for which the lower bound of Theorem 4.4 is met?
They then ask specifically if the order-nine system admits an orthogonal representation in \(\mathbb C^{15}\). Thus the finite target is literal, not inferred. The subsequent Question 5.4 also asks for geometry-assisted low-dimensional constructions and the text invites a higher-dimensional geometric interpretation of their conditions on complementary vectors. We give an exact order-nine construction and a general geometric lower-bound implication, not a full classification of all systems attaining \(b+3\).

**Theorem 1.** For the incidence graph \(G_9\) of the unique order-nine Steiner triple system,
\[
                  \operatorname{msr}_{\mathbb R}(G_9)
                  =\operatorname{msr}_{\mathbb C}(G_9)=15.
\tag{1}
\]
There is an explicit integer-vector certificate for the real construction and a cyclotomic equal-modulus cross-block certificate for the complex construction. Hence the answer to the first part of Question 5.3 is no, and to its specific order-nine question is yes.

**Theorem 2.** For every Steiner triple system of order \(v\ge7\) with block count \(b\) and independence number \(\alpha=\alpha(\mathcal S)\),
\[
 \operatorname{msr}_{\mathbb C}(G(\mathcal S))
   \ \ge\ b+\max\left\{3,\ 1+\left\lceil\log_4(v/\alpha)\right\rceil\right\}.
\tag{2}
\]
A real-field refinement is obtained by replacing the complex projective cap volume by the real one: if \(s=\operatorname{msr}_{\mathbb R}(G(\mathcal S))-b\), then
\[
 \frac{\alpha}{v}\ \ge\
 \frac{2\int_0^{\pi/6}\sin^{s-2}\theta\,d\theta}
      {\int_0^\pi \sin^{s-2}\theta\,d\theta}
 \ \ge \ \frac{2^{2-s}}{\pi(s-1)} .
\tag{3}
\]
In particular for the affine systems on \(v=3^m\) points, the classical cap-set bound implies
\[
       \operatorname{msr}_{\mathbb C}(G(\mathcal S))
          \ge b+\Omega(m)=b+\Omega(\log v).
\tag{4}
\]
The same consequence holds over the reals because real PSD rank is no smaller; (3) gives a stronger asymptotic cap-volume implication. Thus \(b+3\) is not uniformly sharp for larger systems, although it is attained by both the Fano and order-nine systems. We do not resolve whether the rank for general systems is determined by their order, the exact zero-forcing question 5.1, or the full low-dimensional upper-bound question 5.4.

## 2. The block reduction, with an exact converse

We give the elementary Schur-complement reduction to fix conventions; its essential triple-product condition is already in [DH17, Lemma 3.3 and its extension in Theorem 4.4], credited here. Let \(\mathcal S\) be any Steiner triple system with \(v\ge3\) and block count \(b\). Suppose a faithful orthogonal representation of its incidence graph exists in dimension \(r\). Points and blocks are independent sets, so the \(b\) block vectors are mutually orthogonal and nonzero. Normalize them to unit vectors and identify their span with the first \(b\) coordinate directions. Write the point vectors as \((\beta_i,u_i)\), where \(\beta_i\in\mathbb F^b\), \(u_i\in\mathbb F^s\) and \(s=r-b\). The coefficient matrix \(B\) of the point–block Gram entries has \(v\) rows indexed by points and \(b\) columns indexed by blocks, with exact support of the incidence matrix. The point Gram block is diagonal, since distinct points are orthogonal. With the conjugations chosen appropriately (or use the row Gram convention directly), the full Gram is
\[
       \mathcal G=\begin{pmatrix}D&B\\ B^*&I_b\end{pmatrix},\qquad
       D=\operatorname{diag}(D_i)>0,\quad
       D-BB^*=C=U^*U\ge0,\quad \operatorname{rank} C\le s,
\tag{5}
\]
where \(U\) has the complementary point vectors as columns. Equivalently \(C\) is the Gram of the projections of the point vectors onto the orthogonal complement of the block span. This uses the ordinary Schur complement of the identity block, and
\[
                  \operatorname{rank}\mathcal G
                         =b+\operatorname{rank} C .
\tag{6}
\]

For distinct points \(i,j\), let \(T\) be their unique common block. Then
\[
             C_{ij}=-B_{i,T}\overline{B_{j,T}}\ne0 .
\tag{7}
\]
In particular every \(u_i\) is nonzero, since it has a nonzero inner product with every other point vector in the complement. For every block \(\{i,j,k\}\), multiplication of (7) yields
\[
                  C_{ij}C_{jk}C_{ki}
               =-|B_{i,T}B_{j,T}B_{k,T}|^2<0 .
\tag{8}
\]
Here the inequality means a strictly negative real number, also in the complex field. This is exactly the negative triple-product condition in [DH17].

Conversely, suppose \(v\) vectors \(u_i\in\mathbb F^s\) have all pairwise inner products \(C_{ij}\ne0\) for distinct points, and satisfy (8)'s strict negative-real property for all triples \(T=\{i,j,k\}\). Then we can construct the exact incidence-support matrix \(B\) satisfying (7). For each triple, choose \(B_{i,T}>0\) real with
\[
             B_{i,T}^2=-\frac{C_{ij}C_{ki}}{C_{kj}} .
\]
The right side is positive real: multiplying numerator and denominator by \(C_{jk}\) gives minus the negative-real triple product divided by \(|C_{jk}|^2\). Define
\[
             B_{j,T}=-\frac{C_{ji}}{B_{i,T}},\qquad
             B_{k,T}=-\frac{C_{ki}}{B_{i,T}},
\tag{9}
\]
and set the other entries of column \(T\) to zero. Then \(-B_{i,T}\overline{B_{j,T}}=C_{ij}\) and similarly for the pair \(i,k\). For the third pair, substituting the square value gives
\(B_{j,T}\overline{B_{k,T}}=C_{ji}C_{ik}/B_{i,T}^2=-C_{jk}\), using the conjugate (equally real) expression for \(B_{i,T}^2\). All these coefficients are nonzero. Repeating this for each block is consistent because a pair occurs in just one block. Consequently \(BB^*+C\) is exactly diagonal, and its diagonal is strictly positive as \(C_{ii}>0\). Take
\[
                D=\operatorname{diag}\big((BB^*)_{ii}+C_{ii}\big).
\]
Then (5) defines a PSD Gram matrix of the incidence graph with exact rank \(b+\operatorname{rank}C\le b+s\). The off-diagonal support is exactly the given graph: the two diagonal blocks contain no off-diagonal entries, and the off-diagonal cross block is the incidence pattern by construction. Thus the negative triple-product vectors suffice.

For clarity, the real specialization of (9) simplifies to \(B_{i,T}=\sqrt{-C_{ij}C_{ik}/C_{jk}}\), \(B_{j,T}=-C_{ij}/B_{i,T}\), \(B_{k,T}=-C_{ik}/B_{i,T}\). We use this exact formula with integer \(C_{ij}\) in §4.

Therefore the minimum possible excess \(s\) above \(b\) is the minimum dimension permitting a vector family with the negative triple-product property. No assumption that the complement vectors are normalized or equiangular is needed for this characterization.

## 3. Exact complex order-nine construction from Hesse SIC

Use the affine plane \(\mathrm{AG}(2,3)\) with points indexed by \(A_i,B_i,C_i\), \(i\in\mathbb F_3\), corresponding to first coordinate \(0,1,2\) and second coordinate \(i\). Its twelve lines are the three vertical groups \(A,B,C\) and the nine transversal triples
\[
                    \{A_i,B_j,C_k\},\qquad i+j+k=0
                                           \quad\text{in }\mathbb F_3 .
\tag{10}
\]
Indeed a nonvertical affine linear graph on the first coordinate has values summing to zero, and equivalently every choice of its first two values determines the third. Every pair occurs exactly once. This is the unique order-nine Steiner triple system, as also specified by [DH17].

Let \(\omega=e^{2\pi i/3}\) so \(1+\omega+\omega^2=0\), \(\overline\omega=\omega^2\). Use the following unnormalized vectors in \(\mathbb C^3\):
\[
       v_{A_i}=(0,1,-\omega^i)^t,\qquad
       v_{B_j}=(-\omega^j,0,1)^t,\qquad
       v_{C_k}=(1,-\omega^k,0)^t .
\tag{11}
\]
Dividing by \(\sqrt2\) gives a standard form of the nine Hesse SIC lines. This configuration and its relation to the affine plane are classical, not a new SIC construction; we recall every needed calculation to make the rank certificate self-contained.

Each vector has norm squared two. Distinct vectors of the same group have inner product of modulus one, by \(1+\omega^r=-\omega^{2r}\) for \(r\ne0\pmod3\). Distinct-group vectors have exactly one common nonzero coordinate, so their inner product has modulus one as well. Thus every distinct pair has unit-modulus inner product. Each vertical triple lies in a coordinate two-plane and is linearly dependent. For a transversal triple the determinant of the three columns from (11) is
\[
                       1-\omega^{i+j+k},
\]
which vanishes exactly for the line condition (10). Consequently every line triple has singular \(3\times3\) Gram matrix, with diagonal two and all off-diagonal magnitudes one. Its determinant equals
\[
                           8-2(1+1+1)+
                             2\operatorname{Re}(C_{ij}C_{jk}C_{ki})
                        =2+2\operatorname{Re}(C_{ij}C_{jk}C_{ki}).
\]
It is zero, and the triple product has modulus one, so the triple product equals \(-1\). This is precisely (8), with a much stronger equal-modulus property. In particular all pair inner products are nonzero.

Let \(V\) be the \(3\times9\) matrix of the vectors (11), and \(C=V^*V\). By directly summing their outer products,
\[
                               VV^*=6 I_3.
\tag{12}
\]
Each coordinate appears with modulus one in six of the vectors, giving its diagonal entry six, and each off-diagonal sum is a multiple of \(1+\omega+\omega^2=0\) within the one group in which both corresponding coordinates occur. Hence \(C\) has rank three, with nonzero eigenvalues six.

Apply the converse reduction of §2. In each triple the three pair magnitudes are one, and the product is \(-1\), so each chosen incidence coefficient in (9) has modulus one. In fact every \(-C_{ij}\) is a cube root of unity in the displayed arrangement, and every column of \(B\) can be chosen with its three nonzero entries cube roots of unity (choose one to be one and use (9)). Every point of the affine plane lies on four lines, so \((BB^*)_{ii}=4\). Since \(C_{ii}=2\) and the off-diagonal sums are zero as in §2, this proves the exact identities
\[
                               BB^*=6I_9-C,
                   \qquad \operatorname{rank} C=3.
\tag{13}
\]
Consequently the normalized block matrix
\[
                \mathcal G_{\mathbb C}
                       =\begin{pmatrix}
                       I_9&B/\sqrt6\\
                       B^*/\sqrt6&I_{12}
                       \end{pmatrix}
\tag{14}
\]
is PSD, because its Schur complement of the identity block is \(C/6\), and has rank \(12+3=15\). Its exact off-diagonal pattern is the STS9 incidence graph: cross entries are nonzero precisely at incidences and the point/point and block/block off-diagonal entries vanish. This gives the desired faithful complex orthogonal representation and proves the upper bound in (1) in that field.

The lower bound \(\operatorname{msr}_{\mathbb C}\ge b+3=15\) is exactly [DH17, Theorem 4.4], with \(v=9,b=12\). Thus we attain their lower bound, not merely exhibit some small representation.

## 4. An independent real-integer certificate

In the same point ordering \((A_0,A_1,A_2,B_0,B_1,B_2,C_0,C_1,C_2)\), take the following nine real column vectors:
\[
\begin{array}{c|rrr}
 A_0&9&1&3\\
 A_1&-2&-8&3\\
 A_2&-2&5&-7\\
 B_0&2&-8&-3\\
 B_1&4&3&-8\\
 B_2&7&-6&2\\
 C_0&9&2&1\\
 C_1&3&7&6\\
 C_2&2&-3&-8
\end{array}
\tag{15}
\]
Their rank is three: the determinant of the first three displayed rows (equivalently their transposed column matrix) is \(9(56-15)-1(14+6)+3(-10-16)=369-20-78=271\ne0\).

For every vertical or transversal line from (10), the table below lists the three cyclic pair dot products in the displayed point order:
\[
\begin{array}{c|rrr}
 A_0 A_1 A_2&-17&-57&-34\\
 B_0 B_1 B_2&8&-6&56\\
 C_0 C_1 C_2&47&-63&4\\
 A_0 B_0 C_0&1&-1&86\\
 A_0 B_1 C_2&15&63&-9\\
 A_0 B_2 C_1&63&-9&52\\
 A_1 B_0 C_2&51&52&-4\\
 A_1 B_1 C_1&-56&-15&-44\\
 A_1 B_2 C_0&40&53&-31\\
 A_2 B_0 C_1&-23&-68&-13\\
 A_2 B_1 C_0&63&34&-15\\
 A_2 B_2 C_2&-58&16&37
\end{array}
\tag{16}
\]
All 36 numbers are nonzero and every row has negative product. As the lines partition point pairs, these facts verify all pair and triple conditions in §2 without any numerical tolerance. Apply the real formula (9) to each row, take \(C=U^tU\) for the matrix \(U\) of (15), and choose \(D=BB^t+C\), which is diagonal as proved there. Equation (5) is then an explicit real PSD matrix of rank \(12+3=15\) with the graph's exact off-diagonal support. Although the nonzero incidence coefficients can involve square roots of positive rationals, the certificate is exact and all requisite signs are checked by integers. No search is needed to verify it.

This proves \(\operatorname{msr}_{\mathbb R}(G_9)\le15\); the complex lower bound applies a fortiori over \(\mathbb R\), so equality holds. This resolves both portions of [DH17, Question 5.3] and strengthens its explicitly complex existence request to real existence. The complex construction §3 is independent of (15) and supplies a particularly symmetric rational-cyclotomic certificate.

## 5. General projective-cap lower bound

We now use the negative triple-product condition to relate incidence rank to the combinatorial independence number for every Steiner triple system. Let \(s=\operatorname{msr}_{\mathbb C}(G(\mathcal S))-b\), with \(v\ge7\), so \(s\ge3\) by [DH17, Theorem 4.4]. By §2 take the complementary vectors in \(\mathbb C^s\), all nonzero, and normalize them to unit length; this changes each triple product by a positive scale, so (8) still holds.

For a line triple, write the three pair inner product magnitudes as \(a,b,c>0\). Its normalized \(3\times3\) Gram determinant is
\[
                  1-a^2-b^2-c^2-2abc\ge0 ,
\tag{17}
\]
using strict negative-real triple product. If \(a,b,c>1/2\), then \(a^2+b^2+c^2>3/4\) and \(2abc>1/4\), which contradict (17). Thus each line triple contains a pair with inner product magnitude at most \(1/2\).

For unit vectors considered as projective lines, the angular distance
\[
                d_{\mathrm{pr}}([u],[w])=\arccos|\langle u,w\rangle|
\]
is a metric: it is the quotient of the ordinary real spherical angle metric under multiplication by unit scalar (real signs or complex phases). More explicitly, choose phases realizing the shortest spherical angle to an intermediate unit vector in both terms, and apply the real spherical triangle inequality (realifying the complex space); the projected direct distance is at most this spherical distance. Every pair of points in a projective open cap of radius \(\pi/6\) has projective distance strictly less than \(\pi/3\), hence inner product magnitude strictly larger than \(1/2\). Such a cap cannot contain an entire line triple, by (17). Thus it contains at most \(\alpha\) of the labeled complementary vectors. The argument does not assume that their projective lines are pairwise distinct; multiplicities count as point labels, and the same forbidden-triple implication holds.

Average this count over a uniformly random projective cap center. For fixed unit \(u\in\mathbb C^s\), a Haar-uniform unit vector \(w\in\mathbb C^s\) gives \(|\langle u,w\rangle|^2\) with density \((s-1)(1-x)^{s-2}\) on \([0,1]\). This standard cap probability follows directly by writing \(w=g/\|g\|\) for a vector of independent standard complex Gaussians: the squared moduli are independent exponential variables, and the normalized first squared modulus has beta distribution \(\mathrm{Beta}(1,s-1)\). Equivalently
\(\Pr[X/(X+Y)>q]=\mathbb E e^{-qY/(1-q)}=(1-q)^{s-1}\) for \(X\) exponential and \(Y\) sum of the other \(s-1\) exponentials. Since \(\cos^2(\pi/6)=3/4\), the open cap probability is exactly
\[
                        4^{-(s-1)}.
\]
Linearity of expectation and the cap independence bound now give \(v\,4^{-(s-1)}\le\alpha\). Rearranging, since \(s\) is an integer, yields \(s\ge1+\lceil\log_4(v/\alpha)\rceil\). Together with the prior lower \(s\ge3\), this is (2).

For the real field let \(s=\operatorname{msr}_{\mathbb R}-b\ge3\). The same angular argument works with real signs, and a projective open cap is the union of two antipodal ordinary spherical caps of angular radius \(\pi/6\). The exact Haar probability is the ratio of polar-angle integrals in (3). The numerator is at least
\[
 2\int_0^{1/2}\frac{t^{s-2}}{\sqrt{1-t^2}}\,dt
       \ \ge\ \frac{2^{2-s}}{s-1},
\]
where the first expression is in fact equal to the numerator by \(t=\sin\theta\). The denominator is at most \(\pi\), since \(\sin^{s-2}\theta\le1\) for \(s\ge2\). This proves (3) by the same averaging. For example it gives
\(s+\log_2(s-1)\ge\log_2(v/\alpha)+2-\log_2\pi\).
In either field, as the ratio \(v/\alpha\) grows without bound, so must the excess dimension \(s\).

### 5.1 Explicit affine-system consequence

For each integer \(m\ge2\), the points of \(\mathbb F_3^m\) with all affine lines as blocks form a Steiner triple system: any two distinct points determine a unique three-point line, whose third point is minus their sum. Its independent point subsets are precisely cap sets (subsets containing no three distinct collinear points). The Ellenberg–Gijswijt classical cap-set theorem bounds their size by \(O(c_0^m)\) for an absolute \(c_0<3\). For example their Theorem 4 bounds the cap size by three times the number of monomials of total degree at most \(2m/3\), with each exponent at most two. Multiplying each such monomial count by \(x^{2m/3}\) for \(0<x<1\) gives a quantity bounded by the total weighted count \((1+x+x^2)^m\), so one obtains the bound
\[
                   \alpha\le 3\left(\frac{1+x+x^2}{x^{2/3}}\right)^m
\]
for any \(0<x<1\); choosing \(x=1/2\) gives \(c_0=\frac74\,2^{2/3}<3\). In the notation \(v=3^m\) this implies
\[
 \operatorname{msr}_{\mathbb C}(G(\mathrm{AG}(m,3)))\ \ge\
 b+1+\left\lceil\frac{m\log(3/c_0)-\log 3}{\log 4}\right\rceil .
\tag{18}
\]
Together with the prior \(b+3\) lower bound this establishes (4). Hence the exact excess above \(b\) is not uniformly bounded by three across Steiner triple systems; indeed this is true already in the explicit affine family. The cap-set size bound is a prior theorem, not derived or claimed new here. This is a quantitative rank-theoretic application of it via the Deaett–Hall negative triple-product condition.

## 6. References and scope

[DH17] L. Deaett and H. T. Hall, *Orthogonal representations of Steiner triple system incidence graphs*, Discrete Mathematics 340 (2017), 3044–3054, [DOI10.1016/j.disc.2017.07.009](https://doi.org/10.1016/j.disc.2017.07.009), [arXiv:1708.07741 author PDF](https://arxiv.org/pdf/1708.07741), Lemma 3.3, Theorem 4.4, Question 5.3 p.11, and the subsequent geometry question after 5.4. Their triple-product reduction and \(b+3\) lower bound are essential prior ingredients. Their exact Heawood result is also credited. Our order-nine construction is distinct, and the general cap lower argument quantifies a higher-dimensional geometric consequence of their conditions.

[Hesse] B. C. Stacey, *SIC-POVMs and Compatibility among Quantum States*, Mathematics 4(2) (2016), 36, [DOI10.3390/math4020036](https://doi.org/10.3390/math4020036), actual Eq. (14) and Hesse triple-product discussion. Standard nine complex Hesse SIC lines and their affine-plane/MUB incidence structure. We reproduce the explicit coordinate formula (11) and all necessary determinant and tight-frame facts, rather than rely on an unstated geometric equivalence. The SIC, dependent triples and affine-plane structure themselves are classical; no new SIC or MUB existence result is claimed.

[EG17] J. S. Ellenberg and D. Gijswijt, *On large subsets of F_q^n with no three-term arithmetic progression*, Annals of Mathematics 185 (2017), 339–343, [arXiv:1605.09223](https://arxiv.org/abs/1605.09223). Their classical exponential cap-set bound is invoked solely in §5.1 for the explicit affine consequence; the rank inequality (2) itself uses only the geometric cap argument and the already-known complement-vector reduction.

Verification: independent cold mathematical reconstructions by root, prior and combinatorics lanes all passed. The real integer and cyclotomic certificates were also replayed exactly (12 lines, 36 unordered pairs, 81 cyclotomic Gram identities; real determinant 271). Source and novelty screening: the actual [DH17] author PDF p. 11, [Hesse] Eq. (14), and [EG17] Theorem 4 were read. On 2 January 2027 at 13:45 UTC, independent current searches and dual-ranked scans over the 14,045-entry WRS and 5,391-entry AIRR catalogues found no exact answer to the stated order-nine question or the projective-cap lower bound; the nearest orthogonal-rank work uses a distinct convention. The immutable own-repository tree at 7a4e5c96 was checked for matching aliases and had no exact antecedent. These are scoped checks, not a claim of exhaustive novelty or external peer review. The result resolves the specific order-nine question and disproves Heawood uniqueness, proves a new general lower-bound implication in terms of \(\alpha\), and does not claim a complete classification of all Steiner triple systems of rank \(b+3\), exact ranks above order nine, or the other Deaett–Hall questions.
