# Exact circulant rank spectra with arbitrarily many gaps: connected cycle-power clique blowups answer Deaett–Meyer Question 7.2 negatively

2 January 2027. Manuscript with independent mathematical reconstruction.

## Abstract

Deaett and Meyer, *Linear Algebra and its Applications* 491 (2016), Question 7.2, ask whether every integer between the minimum circulant rank and the order of a circulant graph is attained by a Hermitian circulant matrix with that graph, and whether the analogous assertion holds under positivity. We answer both questions negatively, even on connected graphs where the minimum unrestricted rank equals the minimum circulant positive semidefinite rank. For the connected circulant clique blowup \(C_p^d[K_q]\), the full attained rank set in both Hermitian and positive semidefinite circulant classes is
\[
                    \bigcup_{\ell=1}^{q}
                        \{\ell(p-2d),\ell(p-2d)+1,\ldots,\ell p\}.
\]
For \(d=1\), arbitrarily large \(p\) and \(q\) yield arbitrarily many and arbitrarily long missing rank intervals. The proof resolves every Fourier zero pattern independently on \(q\) spectral coordinate subgroups, and then uses generic positive rescaling to preserve all required nonzero circulant entries simultaneously. The local constructions are the known consecutive-circulant ones of Deaett and Meyer, which we explicitly credit and rederive elementarily for \(d=1\).

## 1. Graphs, rank classes, and exact source

For integers \(p\ge4,\ q\ge1,\ 1\le d<\lfloor p/2\rfloor\), set \(N=pq\). Define a graph \(G_{p,q,d}\) on \(\mathbb Z_N\) by the condition that distinct \(x,y\) are adjacent if and only if
\[
                     x-y\pmod p\ \in D_d=\{0,\pm1,\ldots,\pm d\}
                              \subseteq\mathbb Z_p .
\tag{1}
\]
Here the residues in \(D_d\) are distinct by the parameter choice; the actual difference zero in \(\mathbb Z_N\) corresponds to a diagonal entry and is not an edge. This is a circulant graph because adjacency depends only on the difference in \(\mathbb Z_N\). It is connected, since difference \(1\) is allowed and a spanning \(N\)-cycle occurs. Equivalently, group vertices by their residue modulo \(p\). Each group induces a \(q\)-clique, groups corresponding to vertices adjacent in the \(d\)-th power of the cycle \(C_p\) have all edges between them, and other groups have no edges between them. This is the lexicographic product \(C_p^d[K_q]\).

A Hermitian matrix has graph \(G\) if its off-diagonal entries are nonzero exactly on the edges of \(G\), with no graph restriction on diagonal entries. We write \(\mathcal R_{\rm H}(G)\) for the set of ranks of Hermitian circulant matrices with graph \(G\), and \(\mathcal R_+(G)\) for the same set restricted to positive semidefinite matrices. These are complex Hermitian classes, as in the source; we make no assertion that their real-symmetric analogues have the identical spectra.

The actual source is L. Deaett and S. A. Meyer, *The minimum rank problem for circulants*, Linear Algebra and its Applications 491 (2016), 386–418, DOI 10.1016/j.laa.2015.10.033, author PDF https://arxiv.org/pdf/1511.07920 . Section 7, p.25 of the author PDF, Question 7.2 explicitly asks whether all intermediate ranks from the minimum to the order are attainable by Hermitian circulant matrices, and then asks the same under positive semidefiniteness. The paragraph immediately following that question already answers affirmatively for consecutive circulants (using their Theorem 5.7 and a polynomial multiplier). We use exactly their local consecutive-circulant result for that purpose. Their relation between circulant PSD matrices and positive coefficient polynomials (Theorem 4.7) also motivates our Fourier decomposition.

**Theorem 1.** With the stated parameters,
\[
                    \boxed{\quad
                    \mathcal R_{\rm H}(G_{p,q,d})=
                    \mathcal R_+(G_{p,q,d})=
                    \bigcup_{\ell=1}^q
                            [\ell(p-2d),\ell p]\cap\mathbb Z .
                    \quad}
\tag{2}
\]
In particular the least rank is \(p-2d\), and this also equals the unrestricted minimum Hermitian and unrestricted minimum PSD rank of \(G_{p,q,d}\). If \(p-4d\ge2,\ q\ge2\), the first absent interval between two attainable ranks is
\[
                          p+1,\ldots,2(p-2d)-1.
\tag{3}
\]
For \(d=1,\ p\ge7\), the interval is nonempty and has length \(p-5\). Hence both clauses of Question 7.2 have a negative answer even for connected graphs where all four complex minimum-rank parameters agree.

## 2. Fourier decomposition and the universal exclusion of ranks

Let \(\zeta_N=e^{2\pi i/N}\), \(\zeta_p=e^{2\pi i/p}\), \(\zeta_q=e^{2\pi i/q}\). A Hermitian circulant matrix is diagonalized by the unitary discrete Fourier transform and has a real eigenvalue array \(\lambda_j\), \(j\in\mathbb Z_N\). Choosing the Fourier sign so that the entry at difference \(k\) is \(N^{-1}f(k)\), write
\[
                f(k)=\sum_{j=0}^{N-1}\lambda_j\zeta_N^{jk}.
\tag{4}
\]
Indeed the vectors with components \(N^{-1/2}\zeta_N^{jx}\) form an orthonormal basis of \(\mathbb C^N\); conjugating the real diagonal eigenvalue matrix by their unitary matrix gives the stated entries. Conversely every real array \(\lambda\) gives a Hermitian circulant by this formula; positivity is exactly \(\lambda_j\ge0\) for all \(j\). Its rank is precisely the number of nonzero \(\lambda_j\). The graph restriction (1) is
\[
 \begin{aligned}
 f(k)&=0 &&\text{for every }k\bmod p\notin D_d,\\
 f(k)&\ne0 &&\text{for every }k\ne0\bmod N,\ k\bmod p\in D_d .
 \end{aligned}
\tag{5}
\]
No restriction on \(f(0)\) other than the Hermitian/PSD conditions is used for the necessity argument.

Write \(j=a+q b\), uniquely, with \(0\le a<q,\ 0\le b<p\). Define the local polynomial
\[
                          F_a(z)=\sum_{b=0}^{p-1}\lambda_{a+qb}z^b .
\tag{6}
\]
Writing likewise \(k=r+p t\) with \(0\le r<p,\ 0\le t<q\), formula (4) becomes
\[
                       f(r+pt)
                           =\sum_{a=0}^{q-1}
                                \zeta_N^{ar}\zeta_q^{at}F_a(\zeta_p^r).
\tag{7}
\]
To verify, expand \((a+qb)(r+pt)\) in the exponent; the factor from \(qbpt\) is \(1\), and the remaining three factors are exactly those displayed. In particular for a fixed forbidden \(r\bmod p\notin D_d\), all \(q\) values of \(t\) in (7) vanish by (5). Invertibility of the order-\(q\) DFT in \(t\), and nonvanishing of the factors \(\zeta_N^{ar}\), then forces
\[
                           F_a(\zeta_p^r)=0
                       \quad(0\le a<q,\ r\notin D_d).
\tag{8}
\]
This is the key separation: each spectral subgroup array individually obeys all the local forbidden-frequency equations, even though nonzero constraints at allowed frequencies involve their sum.

Every nonzero local polynomial \(F_a\) is divisible in \(\mathbb C[z]\) by
\[
                              P_{p,d}(z)=
                                  \prod_{r\notin D_d}(z-\zeta_p^r).
\tag{9}
\]
For the support lower bound we use Fourier rather than ordinary polynomial divisibility: by the order-\(p\) inverse DFT and (8), its coefficient sequence satisfies
\[
                \lambda_{a+qb}
                    =\frac1p\sum_{r=-d}^{d}
                          F_a(\zeta_p^r)\,\zeta_p^{-br}.
\tag{10}
\]
Thus as \(b\) ranges over these \(p\) distinct positions, the entries are the samples of a Laurent polynomial of degree range \([-d,d]\). Multiply the polynomial by \(z^d\); its numerator is an ordinary polynomial of degree at most \(2d\). If the local sequence is nonzero, so is this polynomial by the uniqueness of the DFT. It has at most \(2d\) distinct roots, so at most \(2d\) samples in (10) vanish. We conclude that each subgroup array either vanishes identically or has an integer number of nonzero eigenvalues between \(p-2d\) and \(p\). This argument works with arbitrary real signed eigenvalues and does not even require the exact graph nonzeros.

Since the graph has edges (indeed difference 1 is an edge), not all \(\lambda\) vanish. There are between one and \(q\) active subgroup arrays; if their number is \(\ell\), summing the support lower and upper bounds gives the necessary rank constraint
\[
                           \ell(p-2d)\le \operatorname{rank}\le\ell p.
\tag{11}
\]
This proves the inclusion of \(\mathcal R_{\rm H}(G_{p,q,d})\) in the right side of (2), and a fortiori the same necessity for \(\mathcal R_+\).

## 3. Every rank in the intervals is realized by a PSD circulant

The local graph \(C_p^d\) is the consecutive circulant with allowed nonzero differences \(\pm1,\ldots,\pm d\). For every integer \(s\in[p-2d,p]\) there is a real nonnegative coefficient polynomial \(P_s(z)\) of degree at most \(p-1\) having exactly \(s\) nonzero coefficients and satisfying
\[
                          P_s(\zeta_p^r)=0
                                  \quad\Longleftrightarrow\quad r\notin D_d
                         \qquad (r\in\mathbb Z_p).
\tag{12}
\]
This local statement is not new: it follows exactly from Deaett–Meyer Lemma 5.6, Theorem 5.7 and the paragraph following Question 7.2. To be explicit, their Lemma 5.6 states that the product (9) has strictly positive real coefficients in every degree from zero through its degree \(p-2d-1\); the positivity result they use is Barnard–Dayawansa–Pearce–Weinberg's theorem on deletion of root arguments from positive polynomials. Formula (9) then gives the exact zeros among roots of unity and positive value at \(1\). Multiply by \((z+2)^{s-(p-2d)}\). The new polynomial has positive coefficients throughout its degree range by positivity of both factors and no internal gaps, and degree \(s-1\le p-1\). Its additional roots are all \(-2\), not roots of unity, so (12) remains exact. This reproduces the source's local no-gap construction, with explicit attribution.

An independent elementary special-case verification for \(d=1\) is also useful. At sample angles \(2\pi b/p\), take
\[
         L_b=\cos(2\pi b/p-\phi)-
                    \min_{j}\cos(2\pi j/p-\phi).
\]
For \(\phi\) chosen so two adjacent sample angles are equally closest to the cosine minimum at \(\phi+\pi\), exactly two entries vanish and all others are strictly positive. If that minimum is attained at one sample angle rather than midway between them, exactly one vanishes. Adding a positive constant to either pattern makes all entries positive. These nonnegative sequences have respectively \(p-2,p-1,p\) nonzero coordinates; their Fourier transforms vanish outside \(0,\pm1\) by cosine expansion, and the zero mode is strictly positive while the \(\pm1\) coefficients are nonzero as the cosine has amplitude one and the frequencies \(\pm1\) are distinct. Thus they provide (12) directly for the cycle case.

Now fix any integer \(R\in[\ell(p-2d),\ell p]\) for any \(1\le\ell\le q\). Choose \(\ell\) integer sizes \(s_a\in[p-2d,p]\) whose sum is \(R\); this is possible since one may start with all sizes \(p-2d\) and distribute the remaining integer \(R-\ell(p-2d)\) in increments of at most \(2d\) per size. Select \(\ell\) distinct indices \(a\in\{0,\ldots,q-1\}\) and use the local polynomials \(P_{s_a}\) from (12). For these active indices put \(F_a=c_a P_{s_a}\) with positive real scalars \(c_a\), and put \(F_a=0\) otherwise. The corresponding eigenvalues in (6) are nonnegative and have total support exactly \(R\), independent of the positive scalars.

All forbidden entries vanish in (7) by (12). We must also ensure every allowed off-diagonal entry nonzero, not merely graph containment. For each allowed \(k=r+pt\) with \(k\ne0\), the function of the \(\ell\) positive scalars
\[
                        \sum_{a\ {\rm active}}
                       c_a\zeta_N^{ar}\zeta_q^{at}
                                      P_{s_a}(\zeta_p^r)
\tag{13}
\]
is a nonzero complex linear form: by (12), in fact every displayed coefficient is nonzero, including those with allowed residue \(r=0\). Its zero set in real \(\ell\)-space is contained in a proper real hyperplane (take a nonzero real or imaginary component). The union of these finitely many zero sets cannot contain the open positive orthant, by the empty-interior property of a finite union of proper real hyperplanes. Choose positive scalars outside their union. Equivalently, after enumerating active indices \(a_1,\dots,a_\ell\), set \(c_{a_j}=t^{j-1}\) and choose any positive \(t\) avoiding the finitely many roots of the finitely many nonzero complex polynomials in (13). This supplies a fully deterministic existence strategy and includes \(\ell=1\), when every form is already a nonzero constant. The diagonal value is automatically positive because the eigenvalues are nonnegative and not all zero.

The resulting PSD Hermitian circulant has exactly the graph \(G_{p,q,d}\) and requested rank \(R\). Therefore the right side of (2) is contained in \(\mathcal R_+(G_{p,q,d})\), which is itself contained in \(\mathcal R_{\rm H}\). Together with §2 this proves (2).

## 4. Explicit missing intervals, and equality of the minimum ranks

For adjacent successive interval indices \(\ell,\ell+1\) in (2), the missing integer interval is
\[
                    \ell p+1,\ldots,(\ell+1)(p-2d)-1,
\tag{14}
\]
provided the upper endpoint is at least the lower endpoint. Its length is \(p-2d(\ell+1)-1\), positive precisely when \(p-2d(\ell+1)\ge2\). Because the interval endpoints in (2) increase with \(\ell\), no other interval covers the gap between these adjacent ones. In particular the first gap exists when \(p-4d\ge2,\ q\ge2\). For \(d=1,\ p\ge7\), the exact example \(G_{7,2,1}\) on fourteen vertices has spectrum
\[
                      \{5,6,7\}\ \cup\ \{10,11,12,13,14\},
\]
missing exactly ranks \(8,9\) between its minimum and order. For fixed \(d=1\) one may make both the number of gaps and each of their initial lengths arbitrarily large by choosing \(p\) large and \(q\) increasing with \(p\); for instance \(p\ge4q+4\) and \(q\ge2\) ensures a gap between every successive pair of the \(q\) intervals, all of length at least \(p-2q-1\).

Finally the graph contains an induced copy of \(C_p^d\) by taking one vertex in each residue class modulo \(p\). Any Hermitian matrix, circulant or not, with graph \(G_{p,q,d}\) has a corresponding principal submatrix with graph \(C_p^d\); its rank is at least the minimum Hermitian rank \(p-2d\) by Deaett–Meyer Theorem 5.7 (regardless of the unspecified diagonal). The whole matrix's rank is at least that of its submatrix. Since the PSD circulant rank \(p-2d\) is attained in (2), all the unrestricted and circulant Hermitian and PSD minimum ranks agree. In particular these negative answers to the rank interpolation question do not rely on the separate issue of minimum ranks failing to be achieved by a circulant matrix.

## 5. Scope and references

[DM16] L. Deaett and S. A. Meyer, *The minimum rank problem for circulants*, Linear Algebra and its Applications 491 (2016), 386–418, DOI 10.1016/j.laa.2015.10.033, author PDF https://arxiv.org/pdf/1511.07920 , actual Lemma 5.6, Theorems 4.7 and 5.7, Question 7.2 and the following paragraph. Their local consecutive-circulant no-gap result and positivity lemma are credited as prior; the new mechanism is the spectral coset split (7)–(8) combined with exact rank interval sums and avoidance of all allowed-frequency cancellations on connected lexicographic blowups.

[B91] R. W. Barnard, W. Dayawansa, K. Pearce and D. Weinberg, *Polynomials with nonnegative coefficients*, Proc. Amer. Math. Soc. 113 (1991), 77–85. Their Theorem 1.1 is the antecedent quoted as Theorem 5.5 by [DM16] and used there to prove Lemma 5.6. The separate \(d=1\) local verification above needs no such antecedent.

The result is for the complex Hermitian and PSD rank spectra in the original Question 7.2, and does not characterize all circulant graphs with this property, nor assert the same complete spectrum with the restriction of real symmetric circulant matrices. Verification: independent cold mathematical reconstructions by director, prior and combinatorics lanes all passed. The actual source author PDF's Lemma 5.6, Theorem 5.7 and Question 7.2 paragraph were reopened and checked. Fresh current direct searches and dual-ranked native AIRR (5,391 records) and WRS (14,045 records) checks at 13:55 UTC January 2 found no exact antecedent. Retrieved closest primary WRS papers P001784 (PSD multilevel Toeplitz torus moments), P004684 (norm filtered two-spectrum Hermitian circulants) and P011738 (inverse spectral stochastic Toeplitz interior) have distinct statements, not the graph-sparsity attained rank spectrum. The own immutable main tree at 60fe06b0 was also checked without finding a matching circulant rank manuscript. These are scoped prior and internal proof checks, not external peer review.
