# An explicit deterministic family with acyclic chromatic number asymptotic to twice its maximum degree

January 2, 2027.

## 1. Main result and scope

A vertex coloring of a simple graph is acyclic if it is proper and no cycle is bichromatic. The acyclic chromatic number is \(\chi_a(G)\). The 1991 theorem of Noga Alon, Colin McDiarmid and Bruce Reed [AMR] gives the upper bound \(O(\Delta^{4/3})\) and probabilistic lower examples \(\Omega(\Delta^{4/3}/(\log\Delta)^{1/3})\). The explicit deterministic construction problem remains separately meaningful. Louis Esperet's public open-problem list [E], section “Constructive lower bounds for ayclic and star coloring” (spelling from the page), expressly asks for a deterministic infinite family with acyclic chromatic number greater than \(c\Delta\) for some fixed \(c>1\), noting that even this weaker target was not known to him.

**Theorem 1.** There exists a uniform explicit infinite family of simple graphs \(G_q\), indexed by odd primes \(q\), on \(n=q(q^7-1)\) vertices, with regular degree
\[
 \Delta_q=n-1-\frac{(q-1)^2q^6}{2},
\]
such that
\[
 n-\frac32q^7\ \le\ \chi_a(G_q)\ \le\ n,
 \qquad
 \lim_{q\to\infty,\ q\ {\rm prime}}\frac{\chi_a(G_q)}{\Delta_q}=2.
\]
The family is constructible by deterministic pairwise arithmetic in time polynomial in its number of vertices, with a simple adjacency rule that uses seven-dimensional finite-field dot products. In particular, for every fixed \(1<c<2\) it gives the desired explicit deterministic examples for sufficiently large prime \(q\). The same construction works for star coloring, which forbids a bichromatic path on four vertices and in particular forbids bichromatic four-cycles.

The proof only uses the absence of bichromatic four-cycles and elementary codegrees of a finite-field matrix. We do not resolve the superlinear explicit-construction problem, nor claim asymptotic optimality of 2 among all deterministic graph families. The much larger probabilistic scale from [AMR] is not improved.

## 2. A complement partition principle

Let \(H\) be any simple graph with a specified partition into \(t\) independent parts \(V_1,\ldots,V_t\), each of size \(m\). Suppose that, between any two distinct parts, its adjacency matrix \(B_{ij}\) is \(b\)-regular on both sides, and satisfies a mixing inequality
\[
 e_H(X,Y) \le p\,|X||Y|+\lambda\sqrt{|X||Y|},\qquad
 X\subseteq V_i,\ Y\subseteq V_j,\quad
 p=b/m<1/2.
 \tag{1}
\]
Set \(G=\overline H\). Its parts \(V_i\) are cliques, and each proper color class of \(G\) is a clique of \(H\), with at most one vertex in each part.

Take any proper coloring of \(G\) with no bichromatic four-cycle, using \(k\) nonempty colors. In every color class with \(s\) vertices, select \(s-1\) pairs forming a star on the class (for \(s=1\), select none). All selected pairs are edges of \(H\), with endpoints in two different parts. Over all colors the number of selected pairs is exactly \(tm-k\), the total number of saved colors relative to the all-distinct coloring.

Fix two distinct parts \(V_i,V_j\). Let there be \(r\) selected pairs between them, written \((x_\ell,y_\ell)\) with \(x_\ell\in V_i,y_\ell\in V_j\), \(1\le\ell\le r\). There is at most one pair from any one color class, since a class has at most one vertex per part. Pairs from different classes are vertex-disjoint. Thus the \(x_\ell\)'s are distinct, the \(y_\ell\)'s are distinct, and the pairs correspond to distinct colors.

For any two distinct indices \(a,b\), the cross pairs \(x_ax_b\) and \(y_ay_b\) are edges of \(G\) because they lie within a part. If both other cross pairs \(x_ay_b,x_by_a\) were edges of \(G\), these four cross edges would make a four-cycle alternating between the two colors. Hence at least one of \(x_ay_b,x_by_a\) is an edge of \(H\). Also every \(x_\ell y_\ell\) is an edge of \(H\) by the selection rule. Consequently, for \(X=\{x_1,\ldots,x_r\},Y=\{y_1,\ldots,y_r\}\),
\[
 e_H(X,Y)\ \ge\ r+\binom r2=\frac{r(r+1)}2 .
 \tag{2}
\]
There is no double count: each unordered index pair \(a,b\) uses one or both off-diagonal matrix entries indexed by that pair, distinct from every other pair's entries and from all diagonals.

Combining (1) and (2), for \(r>0\) we obtain
\[
 \left(\frac12-p\right)r\le \lambda-\frac12 .
 \tag{3}
\]
In particular \(r\le \lambda/(1/2-p)\); this weaker bound also holds for \(r=0\). Summing over \(\binom t2\) unordered part pairs yields:

**Lemma 2.** Every proper coloring of \(\overline H\) without bichromatic four-cycles has at least
\[
          tm-\binom t2\,\frac{\lambda}{1/2-p}
 \tag{4}
\]
colors under the stated hypotheses.

A stronger numerical bound could retain the \(-1/2\) term in (3), but it is unnecessary. The same proof applies to any coloring constraint forbidding bichromatic four-cycles. Only the cross-part mixing hypothesis is used.

## 3. An explicit finite-field mixing matrix

Fix an odd prime \(q\), an integer \(d\ge2\), and put
\[
 \mathcal V=\mathbb F_q^d\setminus\{0\},\quad
 m=q^d-1,\quad s=(q-1)/2.
\]
Choose the explicit set \(S=\{1,2,\ldots,(q-1)/2\}\subset\mathbb F_q^\times\), identifying the field with residues modulo \(q\). Let \(B\) be the real zero-one square matrix on row and column sets \(\mathcal V\), with
\[
 B_{xy}=1_{\{x\cdot y\in S\}} .
 \tag{5}
\]
For each nonzero \(x\), the linear map \(y\mapsto x\cdot y\) is onto \(\mathbb F_q\), each fiber has \(q^{d-1}\) vectors, and the excluded zero vector does not lie in any of the counted fibers since \(0\notin S\). Thus every row sum is exactly \(b=sq^{d-1}\). Symmetry gives the same column sum. Write \(p=b/m\), which is strictly less than \(1/2\):
\[
 \frac12-p=\frac{q^{d-1}-1}{2(q^d-1)}.
 \tag{6}
\]

We verify mixing directly. Let \(J\) denote the all-ones \(m\times m\) matrix and \(R=B-pJ\). For linearly independent nonzero vectors \(x,z\), the map \(y\mapsto(x\cdot y,z\cdot y)\) is onto \(\mathbb F_q^2\) with fibers of size \(q^{d-2}\), so their row codegree is exactly \(c_0=s^2q^{d-2}\). Again the excluded zero column was not counted. Since rows have sum \(b\), the corresponding entry of the centered Gram matrix \(RR^{\mathsf T}\) is
\[
 (RR^{\mathsf T})_{xz}=c_0-\frac{b^2}{m}
       =-\frac{c_0}{m}
 \quad\text{if }x,z\text{ are linearly independent}.
 \tag{7}
\]
For linearly dependent row labels (including the diagonal), their uncentered row codegree lies between 0 and \(b\). Since \(0\le b^2/m\le b\), the corresponding centered entry has absolute value at most \(b\).

For a fixed nonzero \(x\), exactly \(q-1\) nonzero row labels are linearly dependent on \(x\). Hence the absolute row sum in \(RR^{\mathsf T}\) is at most
\[
  (q-1)b+(m-q+1)\frac{c_0}{m}
  \le (q-1)b+c_0
  \le qb
  \le q^{d+1}.
 \tag{8}
\]
Here \(c_0/b=s/q\le1\), and \(b=sq^{d-1}<q^d\). The matrix \(RR^{\mathsf T}\) is real symmetric and positive semidefinite. Its largest eigenvalue is at most its largest absolute row sum (for example apply the eigenvalue equation at a coordinate of largest absolute value). Therefore
\[
          \|R\|_{2\to2}\le q^{(d+1)/2}.
 \tag{9}
\]
For subsets \(X,Y\subseteq\mathcal V\), with indicator vectors \(\mathbf1_X,\mathbf1_Y\),
\[
 \left|\sum_{x\in X,y\in Y}B_{xy}-p|X||Y|\right|
 =|\mathbf1_X^{\mathsf T}R\,\mathbf1_Y|
 \le q^{(d+1)/2}\sqrt{|X||Y|}.
 \tag{10}
\]
This is the desired mixing estimate, proved by exact elementary arithmetic, without any asymptotic exponential-sum or pseudorandomness theorem.

## 4. The actual family and ratio

Set \(d=7\) and \(t=q\). Define \(H_q\) with vertex set
\[
          [q]\times(\mathbb F_q^7\setminus\{0\}).
\]
There are no edges within any part \(\{i\}\times\mathcal V\). Between distinct parts, declare
\[
  (i,x)(j,y)\in E(H_q)
       \quad\Longleftrightarrow\quad x\cdot y\in S.
\]
This rule allows the same vector label in different parts, which are still distinct graph vertices. The graph is undirected by symmetry of the dot product, simple, and regular of degree \((q-1)b\). Its complement \(G_q\) is simple and regular of degree
\[
 \Delta_q=q(q^7-1)-1-(q-1)\frac{q-1}{2}q^6.
\]
The part size is \(m=q^7-1\), and between any two different parts the adjacency matrix is exactly (5). By (9), in Lemma 2 we can take \(\lambda=q^4\). By (6), for \(q\ge3\),
\[
 \frac12-p=\frac{q^6-1}{2(q^7-1)}\ \ge\ \frac1{3q},
\]
because \(3q(q^6-1)-2(q^7-1)=q^7-3q+2>0\). Thus (4) gives
\[
 \chi_a(G_q)\ \ge\ n-\binom q2 3q^5
                 \ \ge\ n-\frac32q^7 .
\]
The upper bound \(n\) is the distinct-color coloring, which is also a valid star coloring. A star coloring necessarily forbids a bichromatic four-cycle because the four consecutive vertices of such a cycle contain a bichromatic path with four distinct vertices. Hence the identical bounds hold for the star chromatic number \(\chi_s(G_q)\).

Since \(n=q^8-q\), the lower bound implies \(\chi_a(G_q)/n\to1\) and also \(\chi_s(G_q)/n\to 1\). Directly from the degree formula,
\[
 \frac{\Delta_q}{n}
 =1-\frac1n-\frac{(q-1)^2q^6}{2(q^8-q)}
 \longrightarrow \frac12.
\]
Thus both chromatic numbers divided by the maximum degree converge to 2. In particular, for every fixed \(1<c<2\), all sufficiently large odd primes produce examples whose acyclic chromatic number exceeds \(c\Delta_q\).

The construction is explicit in a strong ordinary sense: given an odd prime \(q\), the vertex labels and adjacency are produced deterministically, a label uses \(O(\log q)\) bits, and the adjacency test requires seven modular multiplications and additions, and one comparison with \(S\). Enumerating the adjacency matrix takes polynomial time in \(n\) (indeed \(O(n^2\operatorname{polylog}q)\) bit operations). There are infinitely many odd primes. One may enumerate them deterministically by elementary trial division in order, which is polynomial in the output graph order. No exhaustive search over candidate graphs or colorings enters the construction.

## 5. Context and limits

The bipartite case \(t=2\) of Lemma 2 already yields a ratio approaching \(4/3\); using many parts while controlling every individual part-pair mixing loss is what improves the ratio to 2. The explicit construction has degree of order \(n\), not bounded degree. It provides a positive answer to Esperet's stated weaker linear-factor question, within the classical probabilistic acyclic-coloring program. It does not provide \(\chi_a=\omega(\Delta)\) and does not resolve whether a comparably simple deterministic construction reaches the probabilistic \(\Delta^{4/3}/(\log\Delta)^{1/3}\) scale.

## References

[AMR] Noga Alon, Colin McDiarmid and Bruce Reed, *Acyclic coloring of graphs*, Random Structures & Algorithms 2 (1991), 277–288, DOI 10.1002/rsa.3240020303. https://onlinelibrary.wiley.com/doi/10.1002/rsa.3240020303 . The original probabilistic extremal lower and upper bounds are antecedents.

[E] Louis Esperet, *Open problems*, section “Constructive lower bounds for ayclic and star coloring”, current live author page https://oc.g-scop.grenoble-inp.fr/esperet/problems/ . Explicitly distinguishes the known probabilistic lower bounds from the weaker deterministic construction with any fixed multiplicative constant \(c>1\). The current statement also asks about a superlinear exponent, which is not resolved here.

Quentin Chuet, Johanne Cohen and François Pirot, *Acyclic Colorings of Graphs with Obstructions*, SIAM Journal on Discrete Mathematics DOI 10.1137/23M1556162, investigate related extremal lower scales through random graphs. No claim to improve those probabilistic results.

The mixing inequality here is standard spectral linear algebra; its explicit underlying bilinear matrix and norm bound are computed directly. The novel target is the precise use of pairwise selected color-class edges in multipartite complements, forcing enough cross edges to contradict explicit discrepancy. 

## Exact diagnostic and audit receipts

Companion \(\texttt{EsperetAcyclicColoring-ExplicitMultipartiteComplement-ExactMixingAndPairCountDiagnostic-20270102.js}\) independently evaluates the exact row sums, dependent direction counts, independent codegrees, integer-scaled centered Gram entries and absolute row-sum bound on finite cases \((q,d)=(3,2),(5,2),(7,2),(3,3),(5,3)\): 18,996 row pairs passed. It also enumerates all cross-part graphs on three two-vertex parts, and every partition coloring, checking the exact saving and part-pair inequality for 65,548 proper colorings without bichromatic four-cycles. All finite checks passed. The unrestricted proof above is independent of the code.

Prior and discovery independently reconstructed the exact 11,844-byte mathematical proof without a gap, including selected star savings, off-diagonal pairs, finite-field Gram norm and ratio. At 11:38 UTC the direct current raw WRS 14,045 and AIRR 5,379 title/abstract alias scans found no corresponding deterministic vertex-coloring lower bound (acyclic edge-coloring records are distinct). Direct current source searches found Esperet's open author statement, the probabilistic Alon–McDiarmid–Reed lower bound and the Chuet–Cohen–Pirot obstruction work, without an exact explicit multipartite complement construction. The director checked the full own tree at ab0eff39 (Esperet/acyclic color/McDiarmidReed), with no corresponding result. This is scoped screening, not exhaustive priority certification. No Lean verification claim.
