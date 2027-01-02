# Unbounded separation between circulant and unrestricted minimum rank on connected circulants

2 January 2027. Manuscript with independent mathematical reconstruction.

## Abstract

Starting from the exact prime-eleven separation in our answer to Deaett–Meyer Question 7.3, we construct connected circulant graphs \(G_h\) of order \(11^h\) for which all four signed and positive semidefinite, Hermitian and real symmetric minimum circulant ranks equal \(5^h\), whereas the unrestricted real positive semidefinite minimum rank is at most \(4^h\). Therefore in each of those four matrix classes the minimum circulant rank exceeds the unrestricted minimum rank by a ratio at least \((5/4)^h\) and an additive difference at least \(5^h-4^h\). This is a polynomially growing separation in the number of vertices, not merely a sequence of finite counterexamples. We prove the circulant lower bound by an exact Fourier coset recursion. The matching upper bound uses a product of sparse positive Laurent polynomials and the cyclotomic extension degree, ensuring preservation of every allowed nonzero entry without generic cancellation assumptions. We construct the small unrestricted rank by tensoring real positive semidefinite Gram realizations with independently rotated copies.

## 1. Source and statement

Deaett and Meyer, *The minimum rank problem for circulants*, Linear Algebra Appl. 491 (2016), 386–418, DOI 10.1016/j.laa.2015.10.033, actual author PDF https://arxiv.org/pdf/1511.07920 , §7 Question 7.1 asks for a characterization of circulant graphs on which unrestricted and circulant positive semidefinite minimum rank agree, and Question 7.3 first asks for an explicit strict separation of unrestricted Hermitian and circulant Hermitian minimum rank. Our separate exact manuscript [P] answers all three separation clauses of Question 7.3, with their actual Lemma 5.8 (prime Fourier sparse polynomials) fully credited. Specifically
\[
                         G_1=\operatorname{Circ}(11,\{\pm3,\pm4,\pm5\})
\tag{1}
\]
has minimum unrestricted real PSD rank four by the explicit radical Gram matrix in [P, §4.1], and every corresponding unrestricted minimum is four. All four minimum circulant ranks are five, including real PSD rank, as proved in [P, §4.3]. We use that exact base proof, not a first prime-order circulant rank theorem.

For \(h\ge1\), define \(G_h\) on \(\mathbb Z_{11^h}\) by declaring distinct vertices adjacent if the first nonzero digit of their difference in base eleven, starting from the least significant digit, belongs to
\[
                        S=\{\pm3,\pm4,\pm5\}\subseteq\mathbb Z_{11}.
\tag{2}
\]
Equivalently for the nonzero difference \(d\in\mathbb Z_{11^h}\), choose its unique divisibility order \(j\in\{0,\ldots,h-1\}\) by eleven. Then adjacency holds if \(d/11^j\bmod11\in S\). This is well-defined independent of the representative of \(d\), and is symmetric since \(S=-S\). It is a circulant graph by construction, connected since difference 3 is an edge and is a generator modulo \(11^h\).

Write \(\operatorname{mr}\), \(\operatorname{mcr}\) for respectively unrestricted and circulant minimum rank and add subscripts \(\mathbb C,\mathbb R,+\) to specify Hermitian or real symmetric and PSD restrictions, just as in [P]. The graph convention is exact off-diagonal nonzero iff adjacency, with unrestricted diagonals. 

**Theorem.** For every \(h\ge1\),
\[
 \begin{aligned}
  \operatorname{mcr}_{\mathbb C}(G_h)&=\operatorname{mcr}_{\mathbb C,+}(G_h)
      =\operatorname{mcr}_{\mathbb R}(G_h)=\operatorname{mcr}_{\mathbb R,+}(G_h)=5^h,\\
   \operatorname{mr}_{\mathbb R,+}(G_h)&\le4^h.
 \end{aligned}
\tag{3}
\]
In particular the unrestricted minimum in each of the four matrix classes is at most \(4^h\), by inclusion of the real PSD class. Hence their corresponding circulant minimum exceeds the unrestricted minimum by ratio at least \((5/4)^h=(11^h)^{\log_{11}(5/4)}\) and difference at least \(5^h-4^h\). This establishes unbounded, indeed polynomially growing, gaps on explicit connected circulants. It does not claim exact values of the unrestricted minima for \(h>1\) or the full characterization in Question 7.1.

## 2. The cyclic lexicographic tower and small unrestricted rank

Write \(N=11^h\), \(q=11^{h-1}\) for \(h\ge2\), and index each vertex uniquely as \(i+11a\), \(i\in\{0,\ldots,10\}\), \(a\in\mathbb Z_q\). If \(i\ne j\), the difference between \(i+11a\) and \(j+11b\) is not divisible by eleven; adjacency depends exactly on whether \(i-j\bmod11\) belongs to \(S\), regardless of \(a,b\). If \(i=j\), their difference is eleven times \(a-b\), and adjacency is exactly that of \(G_{h-1}\). Thus
\[
                              G_h=G_1[G_{h-1}]
\tag{4}
\]
as a lexicographic graph product. This identifies the ordinary graph operation precisely, although the graph is also circulant in the original cyclic labeling.

Take a faithful real Gram representation \(v_i\in\mathbb R^4\) of \(G_1\) from [P] and, inductively, a faithful real Gram representation \(w_a\in\mathbb R^{4^{h-1}}\) of \(G_{h-1}\). All these vectors are nonzero, since their graphs have no isolated vertices. We choose eleven orthogonal rotations \(U_i\in O(4^{h-1})\) so every cross-family inner product \(\langle U_iw_a,U_jw_b\rangle\) with \(i\ne j\) is nonzero. Such a choice exists: choose each \(U_i\) independently from Haar probability on the orthogonal group. For fixed \(i\ne j,a,b\), condition on \(U_j\); \(U_iw_a/\|w_a\|\) is uniform on the unit sphere, and its dot product with the fixed nonzero \(U_jw_b\) vanishes on a sphere equator of surface measure zero. There are only finitely many conditions, so with probability one all hold simultaneously. The dimension \(4^{h-1}\ge4\) here; no exceptional zero-dimensional sphere arises.

Assign the vector
\[
                                 z_{i,a}=v_i\otimes U_iw_a
                          \in\mathbb R^{4^h}
\tag{5}
\]
to vertex \(i+11a\). Its Gram entries factor as
\[
                       \langle z_{i,a},z_{j,b}\rangle
                           =\langle v_i,v_j\rangle
                                  \langle U_iw_a,U_jw_b\rangle .
\]
Within a group \(i=j\), the first factor is strictly positive, and the second is \(\langle w_a,w_b\rangle\); hence the required local graph is exactly \(G_{h-1}\). Across different groups the second factor is nonzero by choice, so the graph nonzero is precisely controlled by \(\langle v_i,v_j\rangle\), giving the complete-or-empty cross-group adjacencies in (4). Therefore (5) is a faithful real Gram representation of \(G_h\), of rank at most \(4^h\). The base case is the explicit rank-four certificate for \(G_1\); induction proves the unrestricted upper bound in (3).

The argument is a simple general lexicographic-product Gram construction with no assumption that the chosen copies have cyclic symmetry. The random rotations merely prove existence of a finite family of rotations satisfying open nonzero conditions.

## 3. Lower bound for every signed Hermitian circulant

A Hermitian circulant of order \(N=11^h\) has real Fourier eigenvalues \(\lambda_j\) for \(j\in\mathbb Z_N\) and entry at difference \(k\) equal to \(N^{-1}f(k)\), where
\[
                       f(k)=\sum_{j=0}^{N-1}\lambda_j\zeta_N^{jk},
                   \qquad \zeta_N=e^{2\pi i/N}.
\tag{6}
\]
Its rank equals the number of nonzero \(\lambda_j\). For this lower bound they may have either sign; positivity and real-entry symmetry will not be assumed.

For \(h=1\), the signed minimum circulant rank five follows directly from Deaett–Meyer Lemma 5.8, since the graph forces four distinct vanishing Fourier evaluations at the eleventh roots with indices \(\pm1,\pm2\), so a nonzero real eigenvalue polynomial must have at least five terms.

Assume \(h\ge2\) and let \(q=11^{h-1}\). Write \(j=a+qb\) with \(0\le a<q,\ 0\le b<11\), and define
\[
                          F_a(z)=\sum_{b=0}^{10}\lambda_{a+qb}z^b .
\tag{7}
\]
Then for \(k=r+11t\), \(0\le r<11,\ 0\le t<q\), exactly
\[
                  f(r+11t)=\sum_{a=0}^{q-1}
                                \zeta_N^{ar}\zeta_q^{at}F_a(\zeta_{11}^r).
\tag{8}
\]
This is the spectral coset decomposition of our Question 7.2 manuscript [R]; it also follows immediately by multiplying \((a+qb)(r+11t)\) in (6), using \(N=11q\).

For every forbidden lowest residue \(r\in\{1,2,9,10\}\), all \(q\) evaluations in (8) vanish, because the differences \(r+11t\) are all nonedges of \(G_h\) by definition. Invert the order-\(q\) DFT in \(t\). This gives \(F_a(\zeta_{11}^r)=0\) at all four forbidden local roots for each \(a\). A nonzero \(F_a\) therefore has at least five terms by Deaett–Meyer Lemma 5.8, applied to its real signed coefficients and degree at most ten. Call such an \(a\) active.

On the other hand set \(r=0\) in (8). Then
\[
                              f(11t)=\sum_{a=0}^{q-1}
                                               F_a(1)\zeta_q^{at}.
\tag{9}
\]
For \(t\ne0\) the left side is nonzero if and only if \(t\) is an edge difference in \(G_{h-1}\), by the lowest-nonzero-digit definition (or by (4)). The real array \(F_a(1)\) consequently diagonalizes a Hermitian circulant of order \(q\) with exact graph \(G_{h-1}\): use (9) as its Fourier entry function and the normalizing factor \(1/q\), which does not affect any graph zero. The diagonal is unrestricted, so no condition on \(f(0)\) is needed. By induction this quotient circulant has rank at least \(5^{h-1}\), i.e. at least that many nonzero local sums \(F_a(1)\). Every such \(a\) is active, though a signed active block may have sum zero. Hence the original circulant has at least \(5^{h-1}\) active blocks, each with support at least five. Their supports are disjoint by (7), proving
\[
                           \operatorname{rank}\ge5^h .
\tag{10}
\]
This proves the lower bound for all four circulant matrix classes simultaneously, since every real symmetric or PSD circulant is in the Hermitian class on which the argument was made.

## 4. Exact real PSD circulant upper by cyclotomic field extension

The base Laurent polynomial from [P, §4.3] is
\[
   P(z)=c_0+\tfrac{r_0}2(z^3+z^{-3})+\tfrac12(z^4+z^{-4}),
\quad
     r_0=\frac{u-v}{y-x}>0,\quad c_0=-r_0 x-u>0,
\tag{11}
\]
where \(x=\cos(6\pi/11),y=\cos(12\pi/11),u=\cos(8\pi/11),v=\cos(16\pi/11)=x\).
Its five coefficients are positive, symmetric in the exponent, and belong to the cyclotomic field \(K=\mathbb Q(\zeta_{11})\) since each cosine is a sum of roots of unity divided by two. As proved in [P], \(P(\zeta_{11}^r)=0\) exactly for \(r=\pm1,\pm2\bmod11\): the definitions force the two positive-index equations, evenness the two negative-index ones, and sparse Fourier Lemma 5.8 excludes any further root since multiplying by a Laurent monomial gives an ordinary five-term polynomial of degree at most ten. Also \(P(1)>0\).

Construct recursively the Laurent polynomial
\[
             Q_1(z)=P(z),\qquad Q_h(z)=P(z^{11^{h-1}})Q_{h-1}(z).
\tag{12}
\]
By induction its coefficient list consists of exactly \(5^h\) strictly positive coefficients, each in \(K\), symmetric in the exponent; all other coefficients are zero. Here we check that no terms collide: the exponents of \(Q_{h-1}\) are contained in the centered integer interval \([-(q-1)/2,(q-1)/2]\) of length \(q\) integer positions. Exponents of \(P(z^q)\) are multiples \(bq\) with \(b\in\{0,\pm3,\pm4\}\subseteq[-5,5]\). Thus the new exponents have the unique form \(bq+a\) with \(|a|\le(q-1)/2\), and lie in \([-(N-1)/2,(N-1)/2]\): indeed \(5q+(q-1)/2=(11q-1)/2\). This also proves the inductive exponent bound. Reduction of these exponents modulo \(N\) is injective on the centered interval of \(N\) consecutive integers, so the coefficient list of (12) defines a nonnegative eigenvalue array of length \(N\), still symmetric under negation and with exactly \(5^h\) nonzero coordinates.

We prove that this array's real PSD circulant has precisely graph \(G_h\). Its Fourier entry function at \(k\) is \(Q_h(\zeta_N^k)\). If \(11\mid k\), write \(k=11t\); then
\[
                Q_h(\zeta_N^{11t})
                   =P(1)\,Q_{h-1}(\zeta_q^t).
\tag{13}
\]
For nonzero \(k\) the result has exactly the required graph zero by induction, and for \(k=0\) it is positive (as all coefficients of \(Q_h\) are nonnegative and not all zero). It remains to consider \(k\) not divisible by eleven. The first factor in (12) gives the exact local zero test \(P(\zeta_N^{kq})=P(\zeta_{11}^k)\). We claim the other factor \(Q_{h-1}(\zeta_N^k)\) is nonzero for **every** such \(k\).

Indeed \(k\) coprime to eleven makes \(\zeta_N^k\) a primitive \(N=11^h\)-th root of unity, so
\[
              K(\zeta_N^k)=\mathbb Q(\zeta_N),\qquad
                  [\mathbb Q(\zeta_N):K]=
                       \frac{\varphi(11^h)}{\varphi(11)}
                       =11^{h-1}=q .
\tag{14}
\]
Here \(K\) is a subfield since \(\zeta_N^q=\zeta_{11}\), and we used the classical cyclotomic degree formula and the tower law. The minimal polynomial of \(\zeta_N^k\) over \(K\) therefore has degree \(q\). Multiplying the nonzero \(Q_{h-1}(z)\) by \(z^{(q-1)/2}\) yields an ordinary nonzero polynomial over \(K\) of degree at most \(q-1\), by the centered exponent bound above. It cannot vanish at an element of field degree \(q\). Since \(\zeta_N^k\ne0\), neither can the Laurent polynomial. This proves the claim and gives the precise local zero criterion for \(Q_h\) at every \(k\) not divisible by eleven:
\[
                       Q_h(\zeta_N^k)=0
                                  \quad\Longleftrightarrow\quad
                           k\bmod11\in\{\pm1,\pm2\}.
\tag{15}
\]
Together with (13), this is exactly the definition of \(G_h\), including all allowed nonzero entries. The circulant generated by (12) is therefore real symmetric PSD, has graph \(G_h\) and rank exactly \(5^h\). In combination with (10) this proves all equalities in (3).

## 5. References and scope

[P] *All three Deaett–Meyer minimum-rank separations: a prime-eleven radical certificate and cocktail-party graphs*, same date; immutable parent https://github.com/blakestone-x/math/blob/f1d48764cfc8a8a3a5f0e35b949e9f369569e980/Graph-Theory/DeaettMeyer-CirculantMinimumRank-Question73-AllThreeSeparations-PrimeElevenAndCocktailParty-20270102/proof.md . Its §4 proves the base \(G_1\) minima and supplies (11) with strict coefficient positivity. This companion depends on its exact rank-four real Gram and local polynomial; its new content is the entire tower and unbounded rank ratio, proved independently thereafter.

[R] *Exact circulant rank spectra with arbitrarily many gaps: connected cycle-power clique blowups answer Deaett–Meyer Question 7.2 negatively*, same date; immutable parent https://github.com/blakestone-x/math/blob/a75e76a30d0e6b139e09c49f46ffb17bd4ca2498/Graph-Theory/DeaettMeyer-CirculantRankSpectrum-Question72Negative-ConnectedLexicographicCyclePowers-ExactRankGaps-20270102/proof.md . The elementary DFT coefficient coset decomposition (8) is used with a new hereditary quotient constraint, not as a mere repetition of that theorem.

[DM16] Louis Deaett and Seth A. Meyer, *The minimum rank problem for circulants*, Linear Algebra Appl. 491 (2016), 386–418, DOI 10.1016/j.laa.2015.10.033, author PDF https://arxiv.org/pdf/1511.07920 . Their actual Lemma 5.8 is the prime-order Fourier sparse-polynomial bound, cited in both the lower and upper constructions; Theorem 5.9 gives the prior complex PSD minimum circulant value at prime order. The classical Fourier diagonalization, prime-root uncertainty, and cyclotomic degree theorem are not new. The question of precisely characterizing all circulants attaining equality of the two minimum-rank classes remains open; the theorem instead shows quantitatively how far apart those parameters can be, over either field and with or without PSD restriction.

Verification: all three director, prior and combinatorics lanes independently reconstructed the complete mathematical proof without finding a gap, conditional on the above pinned base and the actual source's prime sparse-polynomial lemma. Fresh direct and dual native AIRR (5,391 entries) and WRS (14,045 entries) rankings at 14:06 UTC January 2 found no exact prior for the lexicographic tower or the unbounded circulant/unrestricted rank ratio. Closest actual records concerned generic minimum-rank ILP, Smith forms of lexicographic products, and ordinary PSD-versus-signed rank inequality (last item verified by native abstract; inaccessible primary PDF); none matches the circulant-versus-unrestricted parameter. The own tree gate had no matching manuscript. These are scoped internal proof and current-literature checks rather than external peer review.
