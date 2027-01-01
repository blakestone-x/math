# The path minimizes connected truncated Schatten graph norms throughout a polynomially growing rank regime

Blake Stone — January 1, 2027

## Abstract

Lin's Problem 7.5 asks for the minimum and all minimizers of the truncated Schatten norm of adjacency matrices of connected simple graphs. The earlier observation that a star cannot minimize when the truncation rank is fixed does not identify the minimizer. We prove that, for every fixed \(p\ge1\), the unique minimizer is the path for every truncation rank \(2\le k\le c_p n^{\min(2/3,p/(p+4))}\) and all sufficiently large graph orders \(n\). In particular all fixed \(p,k\) are settled within this asymptotic regime, and the result also allows polynomially growing \(k\). The proof uses a finite forbidden-subgraph characterization of spectral radius at most two and the classical Smith classification. We pack separated witnesses of spectral radius greater than two, then retain almost all residual vertices as a disjoint union of induced paths. The excess from each witness dominates the total deficit of the remaining top singular values. This forces an extremizer into the four large-order Smith families, whose exact spectra can be compared. The result is an exact minimization and uniqueness theorem in the specified range, not a classification for all truncation ranks.

## 1. Statement and original question

Let \(G\) be a finite connected simple graph of order \(n\) and adjacency matrix \(A_G\). Write \(s_1(G)\ge\cdots\ge s_n(G)\ge0\) for its singular values, and for \(p\ge1,\ 1\le k\le n\) put
\[
                  S_{p,k}(G)=\left(\sum_{i=1}^k s_i(G)^p\right)^{1/p}.
\]
Lin [1, Problem 7.5] asks for \(m^{\rm conn}_{p,k}(n)=\min_G S_{p,k}(G)\) and all the minimizing graphs, for fixed \(p\ge1\) and \(2\le k<n\). It observes that a path has \(S_{p,k}(P_n)<2k^{1/p}\), whereas a star has \(2^{1/p}\sqrt{n-1}\) and hence is not a minimizer in the small-rank regime. The exact minimum in this regime is not stated there. The question is also the canonical NLA problem MI-44 [2].

**Theorem.** Fix a real \(p\ge1\). There exist constants \(c_p>0\), \(N_p\), depending only on \(p\), with the following property. Put
\[
                         \alpha_p=\min\{2/3,\ p/(p+4)\}.
\]
For every integer \(n\ge N_p\) and every integer \(2\le k\le c_p n^{\alpha_p}\), among all connected simple graphs on \(n\) vertices the path \(P_n\) is the unique minimizer up to graph isomorphism, and
\[
    m^{\rm conn}_{p,k}(n)
       =2\left(\sum_{i=1}^k
          \cos^p\!\left(\frac{\pi\lceil i/2\rceil}{n+1}\right)
                    \right)^{1/p}.                                  \tag{1}
\]
The size constants can be reduced so \(k<n\) and the cosines in this formula are positive throughout the displayed collection. In particular for \(p=1\) the theorem includes \(k\le c_1 n^{1/5}\), for \(p=2\) includes \(k\le c_2 n^{1/3}\), and for \(p\ge8\) includes \(k\le c_p n^{2/3}\). The exponent is a sufficient range, not asserted sharp. No conclusion is made for arbitrary large \(k\) or for all small \(n\). The case \(k=2\) also follows from the classical minimum spectral-spread theorem of Gregory–Hershkowitz–Kirkland [5], as explained in §5; we do not claim that case first.

## 2. Some elementary spectral facts and prior structural inputs

The spectral radius of a connected graph is its largest adjacency eigenvalue, equal to its largest singular value by Perron–Frobenius for the nonnegative symmetric adjacency matrix. For any vertex of degree \(d\), \(\|A_G e_v\|_2=\sqrt d\), so
\[
                              d_{\max}(G)\le s_1(G)^2 .              \tag{2}
\]
Singular values cannot increase under compression to a coordinate subspace: for any principal submatrix \(B\) of \(A_G\), \(s_i(B)\le s_i(A_G)\) for \(i\le\operatorname{ord}(B)\). This follows from the general singular-value inequality \(s_i(P A Q)\le\|P\|_2\|Q\|_2 s_i(A)\) for coordinate restrictions, or from the best rank-\((i-1)\) approximation characterization. We will use this for an induced union of disjoint components, whose singular spectrum is the union of their separate singular spectra.

Two classical structural facts are used explicitly.

1. The property \(\rho(G)\le2\) has a *finite forbidden ordinary-subgraph characterization*. This is the \(\lambda=2\) case of Jiang–Polyanskii [3, Theorem 1] (earlier finite characterizations at this threshold are credited there and in [6]). In fact every minimal forbidden graph has at most ten vertices according to the older Kumar–Rao–Singhi result reported in [6, p.2]. It is enough here that the list is finite. Thus there is a finite family \(\mathcal F\) of nonempty connected graphs each with \(\rho(F)>2\) such that a graph has \(\rho(G)>2\) if and only if it contains some \(F\in\mathcal F\) as an ordinary, not necessarily induced, subgraph. We may take the family connected because spectral radius of a disjoint union is the maximum of those of its components. Fix
\[
              b_0=\max_{F\in\mathcal F}|V(F)|<\infty,\qquad
              a_0=\min_{F\in\mathcal F}\rho(F)>2.                    \tag{3}
\]
If \(F\) appears on a vertex set \(U\) of \(G\), the induced graph \(G[U]\) may have extra edges, but its spectral radius is at least \(\rho(F)\ge a_0\) by Perron monotonicity. Thus we may use these bounded-size induced vertex witnesses without assuming the original forbidden family is an induced-subgraph characterization.

2. By Smith's classical classification [4], a connected simple graph of spectral radius at most two is an ordinary path or cycle, a snake (the Dynkin \(D_v\) tree), a double snake (the affine \(D\) tree), or one of six exceptional trees on at most nine vertices. We use the classification in the form explicitly presented in Cvetković–Todorčević [4a, §1 and Fig. 1]. For \(v\) sufficiently large there are exactly four possibilities, denoted here \(P_v,C_v,D_v,W_v\), with the notation indexed throughout by their full vertex count \(v\). Here \(D_v\) is a path on \(v-2\) vertices with two leaves attached to one endpoint, and \(W_v\) is a path on \(v-4\) vertices with two leaves attached at each endpoint; the small-length coincidences and exceptions do not affect the large-order comparison. In particular *every* connected graph with spectral radius at most two has an induced path containing at least \(v-8\) of its vertices, where for \(v\le9\) one can simply retain any one vertex. Indeed the large infinite families have induced paths losing at most two vertices: delete one vertex from a cycle, one fork leaf from \(D_v\), or one leaf at each end of \(W_v\). For the finitely many exceptional graphs, losing at most eight vertices is automatic.

These two imported structural facts are antecedents, not new classification claims. The finite-witness packing and the use of the resulting path surplus below are the arguments specific to our truncated norm minimization.

## 3. Excluding every graph with spectral radius greater than two

Fix \(p\ge1\). Throughout this proof constants depending only on \(p\) and the absolute finite forbidden family are denoted by \(C_p\) and \(c'_p\), allowed to change from display to display. The number \(a_0^p-2^p>0\) from (3) will give a fixed excess per chosen witness. Put \(D=d_{\max}(G)\), and suppose for contradiction that a graph with \(\rho(G)>2\) can compete with the path:
\[
                            S_{p,k}(G)^p\le S_{p,k}(P_n)^p
                                                  <2^p k.           \tag{4}
\]
The strict inequality on the right is immediate from every path eigenvalue having magnitude less than two. It follows from (2),(4) that
\[
                               D\le 4 k^{2/p}.                     \tag{5}
\]
We assume henceforth \(2\le k\le c_p n^{\alpha_p}\) where \(c_p\) is chosen sufficiently small and \(n\) sufficiently large, uniformly in this whole range.

### 3.1. Separated finite witnesses and the residual path set

Starting from \(G\), choose an ordinary forbidden subgraph \(F_1\in\mathcal F\), with vertex set \(U_1\), and delete its *entire closed neighborhood* from the working graph (that is, \(U_1\) and every vertex adjacent to some member of it). Repeat in the remaining induced graph while a connected component has spectral radius greater than two, always choosing a forbidden subgraph therein. Stop once \(k\) witnesses have been chosen, or no witness remains.

At each step record \(U_i\) separately. The sets \(U_i\) are disjoint and no edge of the original graph joins \(U_i\) to \(U_j\) for different \(i,j\), because the vertices adjacent to earlier witnesses were removed at their selection. Likewise no edge joins a witness to a vertex still present in the final residual graph. The graph induced by their union, with or without any subset of that residual graph, therefore has precisely the corresponding block-diagonal adjacency matrix. Each induced witness subgraph has spectral radius at least \(a_0\) by (3), even though the chosen forbidden subgraph need not have been induced.

If \(k\) witnesses have been chosen, their induced union has at least \(k\) singular values at least \(a_0>2\), and the same lower bound for these singular values holds in the whole graph. This contradicts (4). Otherwise let \(m\) be their number, so \(1\le m<k\). Let \(S\) denote the set of all vertices removed from the working graph, including the witnesses themselves. Since every witness has at most \(b_0\) vertices,
\[
                        |S|\le b_0 m(D+1).                          \tag{6}
\]
The final graph \(G-S\) has spectral radius at most two in every connected component, by maximality of the selection and the forbidden characterization. Denote its component count by \(J\). As \(G\) is connected and \(S\) nonempty, each nonempty component of \(G-S\) has an edge to \(S\) in the original graph. Different components give different such edges. Thus
\[
                          J\le D|S|\le b_0 m(D+1)^2.                \tag{7}
\]
If the residual graph is empty this inequality still holds with \(J=0\).

By Smith's classification retain from each residual component an induced path, dropping at most eight vertices per component. Denote the number of vertices on these paths by \(L\) in total, and their individual orders by \(l_1,\ldots,l_J\). They induce a disjoint union in \(G\), and also have no edge to any chosen witness. By (6),(7),
\[
                       L\ge n-|S|-8J
                          \ge n-Cm(D+1)^2.                         \tag{8}
\]
Since \(m<k\), (5) and \(\alpha_p\le p/(p+4)=1/(1+4/p)\) imply
\[
 m(D+1)^2\le C k^{1+4/p}
               \le C c_p^{\,1+4/p} n^{\alpha_p(1+4/p)}
               \le C c_p^{\,1+4/p} n .                             \tag{9}
\]
By choosing \(c_p\) sufficiently small, (8) yields \(L\ge n/2\), and in fact the coefficient of \(n\) lost in (8) can be as small as needed. This handles the possibility of very many tiny residual components without assuming the diameter of the graph is large.

### 3.2. Counting large singular values in the union of paths

The eigenvalues of an \(l\)-vertex path are \(2\cos(\pi j/(l+1))\), \(1\le j\le l\), obtained by the sine vectors in the elementary three-term recurrence. For \(0<\theta<\pi/2\), the number of its singular values at least \(2\cos\theta\) is exactly
\[
                   2\left\lfloor\frac{\theta(l+1)}{\pi}\right\rfloor .
\]
Indeed there are that many positive-angle eigenvalues near the two endpoints \(0,\pi\) of the angle interval; the two sets are disjoint because \(\theta<\pi/2\). If the floor vanishes this statement is still correct. In particular the count is at least \(2\theta l/\pi-2\).

For the entire disjoint path union the count is accordingly at least \(2\theta L/\pi-2J\). Set
\[
                        \theta=\frac{\pi(k+2J)}{2L}.                \tag{10}
\]
Using (7),(8),(9), we can ensure \(0<\theta\le1/4\) by taking \(c_p\) sufficiently small and \(n\) sufficiently large: the numerator \(k+2J\) is at most \(C(k+m(D+1)^2)\) and its ratio to \(n\) can be uniformly made small by (9), since \(\alpha_p<1\). Thus the path union supplies at least \(k\) singular values at least \(2\cos\theta\). We need only \(k-m\) of them, since the \(m\) witness blocks each supply one singular value at least \(a_0\). All these blocks together form a principal submatrix of \(A_G\), as explained above. Singular-value comparison now gives
\[
                   S_{p,k}(G)^p
                   \ge m a_0^p+(k-m)(2\cos\theta)^p.               \tag{11}
\]

The elementary inequality \(1-\cos^p\theta\le C_p\theta^2\) for \(0\le\theta\le1/4\) follows by a Taylor bound at zero (or differentiating the smooth function). Therefore (11) implies
\[
 S_{p,k}(G)^p
 \ge 2^p k+m(a_0^p-2^p)-C_p k\theta^2
 \ge 2^p k+m(a_0^p-2^p)
              -C_p\,\frac{k(k+m(D+1)^2)^2}{n^2},                   \tag{12}
\]
where (7)–(10) and \(L\ge n/2\) were used.

To compare the deficit to the positive witness excess, divide it by \(m\ge1\). The elementary square estimate and \(m<k\) give
\[
 \begin{split}
 \frac{k(k+m(D+1)^2)^2}{m n^2}
 &\le \frac{2k^3}{m n^2}
                    +\frac{2km(D+1)^4}{n^2}\\
 &\le C\left(\frac{k^3}{n^2}
                    +\frac{k^{2+8/p}}{n^2}\right),                 \tag{13}
 \end{split}
\]
using (5). The definition of \(\alpha_p\) gives both \(\alpha_p\cdot3\le2\) and \(\alpha_p(2+8/p)\le2\). Hence for \(k\le c_p n^{\alpha_p}\), the right side of (13) is at most \(C(c_p^3+c_p^{2+8/p})\). Reduce \(c_p\) to make the deficit coefficient in (12) smaller than \((a_0^p-2^p)/2\) per witness. Then
\[
                       S_{p,k}(G)^p>2^p k,
\]
contradicting (4). All reductions of \(c_p\) have been independent of the graph, of \(k\) in its range, and of \(n\) beyond the chosen sufficiently-large threshold. This proves that **every graph competing with the path has spectral radius at most two**, over the full polynomially growing \(k\)-range.

The finite-forbidden-subgraph step is important here. Using only a single induced diameter path would give a logarithmic rank range; the separated witnesses and the many residual paths are what allow a power of \(n\).

## 4. Exact comparison of the large Smith families

We now treat all connected graphs with spectral radius at most two, for \(n\ge10\) large enough. The six exceptional trees of the classical list have at most nine vertices, so each remaining graph is \(P_n,D_n,W_n,C_n\) as in §2. We compare every one explicitly.

The path singular values in the top range \(k=o(n)\) are
\[
                     s_i(P_n)=2\cos\left(
                       \frac{\pi\lceil i/2\rceil}{n+1}\right),
                         \quad 1\le i\le k,                         \tag{14}
\]
since the positive eigenvalues near \(2\) and their negative partners give consecutive duplicate magnitudes. Our bound \(k\le c_p n^{2/3}\) in particular lies within this range for all sufficiently large \(n\).

### 4.1. The two fork families

In \(D_n\), compress the two symmetric pendant leaves at its fork by replacing them with one coordinate equal to their normalized sum. Their normalized difference is a zero eigenvector. The remaining orthonormal coordinates give a Jacobi path of \(n-1\) vertices with first off-diagonal weight \(\sqrt2\), all others 1, and zero diagonals. Its characteristic polynomial is \(P_{n-1}(x)-P_{n-3}(x)\), where here \(P_l(x)\) denotes the characteristic polynomial of an ordinary \(l\)-vertex path. This identity follows directly from the tridiagonal determinant recurrence \(P_l=xP_{l-1}-P_{l-2}\), \(P_0=1,\ P_1=x\): the first weighted edge changes the two-vertex polynomial from \(x^2-1\) to \(x^2-2\), and all subsequent recurrence steps are unchanged. Evaluating \(P_l(2\cos t)=\sin((l+1)t)/\sin t\) gives
\(2\cos((n-1)t)\) for the difference. Thus the \(n-1\) Jacobi eigenvalues are
\[
                2\cos\left(\frac{(2j-1)\pi}{2(n-1)}\right),
                    \quad j=1,\ldots,n-1.
\]
Together with the zero they give the full fork spectrum. Its top singular values, using their duplicate signs, are consequently
\[
                 s_i(D_n)=2\cos\left(
                         \frac{(2\lceil i/2\rceil-1)\pi}
                                      {2(n-1)}\right).              \tag{15}
\]
For \(j=\lceil i/2\rceil<(n+1)/4\), \((2j-1)/(2(n-1))<j/(n+1)\), by direct multiplication, so (15) is strictly larger than (14) for every \(1\le i\le k\) once \(n\) is large. This proves strict \(S_{p,k}(D_n)>S_{p,k}(P_n)\).

For \(W_n\), compress the normalized sums of the two pairs of fork leaves at its two ends, keeping their two normalized differences as zero eigenvectors. The reduced Jacobi path has \(m=n-2\) vertices with weights \(\sqrt2\) at both ends and unit weights at all interior edges, zero diagonals. Its characteristic polynomial is \(P_m-2P_{m-2}+P_{m-4}\) (for \(m\ge4\)): in the determinant expansion as matchings of a path, changing an end edge weight square from one to two contributes minus the characteristic polynomial of the remaining \(m-2\)-vertex path, for each end independently, and the joint change contributes plus the characteristic polynomial of the middle \(m-4\) vertices. At \(x=2\cos t\) this polynomial equals \(-4\sin t\sin((m-1)t)\) using the sine formula, so its \(m\) distinct roots occur at \(t=j\pi/(m-1)\) for \(j=0,\ldots,m-1\) (the endpoints follow by continuity). It follows that for our top range
\[
                 s_i(W_n)=2\cos\left(
                       \frac{(\lceil i/2\rceil-1)\pi}{n-3}\right).
                                                                         \tag{16}
\]
The spectra can also be read from the classical Smith identities \(Z_\ell+P_\ell\) cospectral with \(P_{2\ell+1}+P_1\) and \(W_\ell\) cospectral with \(C_4+P_\ell\) in [4a, §2, Eq. (2)], after translating the source's indexing into full vertex counts. The direct calculations above remove any dependence on an indexing convention. For \(j<(n+1)/4\) we again have \((j-1)/(n-3)<j/(n+1)\), so (16) is entrywise strictly larger than (14). Thus the double fork also has strictly larger norm.

### 4.2. Cycles: a strict aggregate comparison

The cycle eigenvalues are \(2\cos(2\pi j/n)\), \(0\le j<n\), using the finite Fourier vectors. Near the largest magnitude the ordering depends on the parity of \(n\). For \(k=o(n)\), define nonnegative integers \(q_i\) by
\[
 \begin{array}{ll}
 n\ \text{odd}: & q_i=\lfloor i/2\rfloor,\\
 n\ \text{even}:& q_1=q_2=0,\quad q_i=2\lceil(i-2)/4\rceil\quad(i\ge3).
 \end{array}                                                        \tag{17}
\]
Then \(s_i(C_n)=2\cos(\pi q_i/n)\) for \(1\le i\le k\). Indeed for odd \(n\), the angles nearest zero or \(\pi\) correspond to each successive small integer frequency \(q=1,2,\ldots\) with both signs of angular displacement, and frequency zero once. For even \(n\), the zero frequency gives both eigenvalues \(2,-2\), and each subsequent even frequency gives four eigenvalues of that magnitude. No wraparound near \(\pi/2\) occurs in the stated top range. In particular these formulas hold for every \(k\) in our range once \(n\) is sufficiently large.

Write \(j_i=\lceil i/2\rceil\). The integer sequences satisfy \(0\le q_i\le j_i\) for all these indices, but this alone does not compare the norm because the cycle denominator \(n\) is smaller than \(n+1\). We claim the stronger sum estimate
\[
                         \sum_{i=1}^k(j_i^2-q_i^2)\ge c k^2
                                   \quad(k\ge2),                   \tag{18}
\]
uniform for both parities, with an absolute \(c>0\). To see it let \(u=\lfloor k/2\rfloor\ge k/3\) and consider only its \(u\) complete pairs of positions \(2j-1,2j\). For odd \(n\) the corresponding \(q\)'s are \(j-1,j\) for each pair, so the sum difference over these pairs is exactly \(\sum_{j=1}^u(2j-1)=u^2\). For even \(n\) the two \(q\)'s in each pair are both \(j\) for even \(j\), and both \(j-1\) for odd \(j\), including the first pair. Thus the difference is \(2\sum_{1\le j\le u,\ j\ {\rm odd}}(2j-1)\). If \(v=\lceil u/2\rceil\), this equals \(4v^2-2v\ge2v^2\ge u^2/2\). The possibly unpaired final position has nonnegative difference. This proves (18), e.g. with \(c=1/18\).

Set \(x_i=\pi j_i/(n+1)\) and \(y_i=\pi q_i/n\). From (18) and \(\sum j_i^2\le C k^3\),
\[
 \begin{split}
        \sum_{i=1}^k(x_i^2-y_i^2)
     &=\frac{\pi^2}{n^2}\sum_{i=1}^k(j_i^2-q_i^2)
             -\pi^2\left(\frac1{n^2}-\frac1{(n+1)^2}\right)
                                    \sum_{i=1}^k j_i^2\\
     &\ge c'\frac{k^2}{n^2}-C\frac{k^3}{n^3}
      \ge c''\frac{k^2}{n^2}                                         \tag{19}
 \end{split}
\]
for all sufficiently large \(n\) uniformly in \(k\le c_p n^{2/3}\). For fixed \(p\ge1\), on a fixed small real angle interval, Taylor's formula gives
\[
             1-\cos^p z=\frac p2 z^2+O_p(z^4).
\]
Both sets of angles are within this interval for large \(n\). By (19) and the fourth-power sum bounds,
\[
 \begin{split}
  S_{p,k}(C_n)^p-S_{p,k}(P_n)^p
    &=2^p\sum_{i=1}^k\{(1-\cos^p x_i)-(1-\cos^p y_i)\}\\
    &\ge c'_p\,\frac{k^2}{n^2}
                       -C_p\,\frac{k^5}{n^4}>0 .                    \tag{20}
 \end{split}
\]
The strict last step is uniform for all \(k\le c_p n^{\alpha_p}\): divide by \(k^2/n^2\) and use \(k^3/n^2\le c_p^3\), reducing \(c_p\) one final time. This proves strict cycle comparison, including even cycles where a few individual singular values can be smaller than their path counterparts.

The only remaining Smith family is the path itself, so Sections 3–4 establish the theorem with strict uniqueness among all connected simple graphs and exact value (1). In the comparisons \(\lceil i/2\rceil<(n+1)/4\) used for the fork families holds uniformly once \(n\) is sufficiently large because \(k\le c_p n^{2/3}\). Every strict inequality in the proof is thus valid simultaneously for the whole claimed rank range.

## 5. Scope and attribution

The result settles the exact asymptotic minimizer for all fixed \(p,k\) and a uniform polynomially growing range of \(k\). It is not the complete MI-44 classification for all \(k\). In particular the larger truncation ranks cannot simply inherit the conclusion: for \(1\le p<2\), the source already cites full-spectrum star-minimality for \(1<p<2\), and stars may beat paths when \(k\) grows quickly. Even at small \(k\), the order threshold here is not explicitly optimized.

The \(k=2\) result has an independent classical antecedent: Gregory–Hershkowitz–Kirkland [5] showed that the path is the unique minimum-spread adjacency graph among connected graphs of a fixed order. If \(\lambda_1\) and \(\lambda_n\) are the largest and smallest eigenvalues, then \(s_1+s_2\ge\lambda_1-\lambda_n\ge4\cos(\pi/(n+1))\). By convexity of \(x^p\), \(s_1^p+s_2^p\ge2((s_1+s_2)/2)^p\), with the claimed minimum and uniqueness for a path. We explicitly credit this case; our new scope is the larger fixed and growing truncation ranks and the finite-witness packing.

[1] Zhen Lin, *Extremal Ky Fan \(p\)-\(k\) norms of graphs*, arXiv:2611.26648v1, https://arxiv.org/html/2611.26648v1 . Actual §7, Problem 7.5, asks for all connected minimizers and only records the path-versus-star comparison. Their general vertex-partition inequality and extremal maximum results are antecedents, not claimed here.

[2] A. Townsend, *Open Problems in Numerical Linear Algebra*, MI-44, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-inequalities-and-norms/MI-44/README.md . Exact canonical statement, literature checked December 30, 2026; our theorem supplies the specified range, not all \(k\).

[3] Z. Jiang, A. Polyanskii, *Forbidden subgraphs for graphs of bounded spectral radius, with applications to equiangular lines*, Israel J. Math. 236 (2020), 393–421; https://arxiv.org/abs/1708.02317 . Theorem 1 supplies the finite forbidden-subgraph theorem for the threshold two (indeed more general thresholds); this is a prior indispensable input, not a new assertion of the classification.

[4] J. H. Smith, *Some properties of the spectrum of a graph*, Combinatorial Structures and Their Applications (1970), 403–406. Classical classification of spectral radius at most two.

[4a] D. M. Cvetković, V. P. Todorčević, *Cospectrality Graphs of Smith Graphs*, Filomat 33 (2019), 3269–3276, DOI 10.2298/FIL1911269C, actual full primary PDF https://doiserbia.nb.rs/ft.aspx?id=0354-51801911269C . §1 and Fig. 1 on printed p.3270 explicitly list the infinite path, cyclic, snake, double-snake and six exceptional families; §2 Eq. (2) gives the cospectral transformations quoted above. In our notation the subscript always denotes the full number of vertices, unlike their snake indices.

[5] D. A. Gregory, D. Hershkowitz, S. J. Kirkland, *The spread of the spectrum of a graph*, Linear Algebra Appl. 332–334 (2001), 23–35, DOI 10.1016/S0024-3795(00)00086-0 . The classical connected minimum spread is credited for \(k=2\), rather than claimed as a new consequence of our general method.

[6] Z. Jiang, A. Polyanskii, *Forbidden induced subgraphs for graphs and signed graphs with eigenvalues bounded from below*, Forum Math. Sigma 13 (2025), e163, https://www.cambridge.org/core/journals/forum-of-mathematics-sigma/article/forbidden-induced-subgraphs-for-graphs-and-signed-graphs-with-eigenvalues-bounded-from-below/1D3B9BBD43B8B2EFC17307E615B09C6F . Actual p.2 recalls the prior Rao–Singhi–Vijayan and Kumar–Rao–Singhi bounds on minimal forbidden subgraph orders for spectral radius at most two and restates the ordinary-subgraph threshold theorem of [3]. Only the finite characterization of ordinary graph spectral radius is needed for our proof; the paper's new least-eigenvalue induced-subgraph theorem is not used.

The primary question, finite ordinary forbidden-subgraph theorem and Smith graph classification were directly checked. Independent prior-scope screening of recent sources, the WRS (14,045 records), AIRR (5,212 records), and the full repository tree at 74f8613 (87,281 paths, 17:15 UTC January 1, 2027) found no exact fixed or growing rank path-minimality theorem beyond the credited two-singular-value antecedent. Two independent cold mathematical reconstructions by the combinatorics and prior-audit reviewers verified the witness packing, Smith path/fork/cycle comparisons and uniform polynomial rank exponent without gap. The theorem is restricted to the stated rank range; it does not determine the whole MI-44 problem or assert priority for the known k=2 case.