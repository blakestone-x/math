# All three Deaett–Meyer minimum-rank separations: a prime-eleven radical certificate and cocktail-party graphs

2 January 2027. Manuscript with independent mathematical reconstruction.

## Abstract and source

Deaett and Meyer, *Linear Algebra and its Applications* 491 (2016), 386–418, DOI 10.1016/j.laa.2015.10.033, Question 7.3 in §7 of their author PDF https://arxiv.org/pdf/1511.07920 (PDF p.26), ask for explicit circulant graphs separating three as-yet unseparated pairs among their minimum-rank parameters. We answer all three affirmatively. First, an explicit rank-four real positive semidefinite Gram matrix on the complement of the square of the eleven-cycle separates unrestricted from circulant Hermitian minimum rank, by the source's prime-root uncertainty theorem. Second, a connected cocktail-party family separates Hermitian from real symmetric minimum circulant rank and unrestricted real symmetric from real symmetric circulant minimum rank. We give the exact values of all eight minimum-rank parameters on both examples. We work throughout with the exact graph convention (nonzero off-diagonal precisely at edges; diagonals unrestricted).

## 1. Exact statement

For \(m\ge3\), let \(G_m\) be the cocktail-party graph, the complete graph on \(2m\) vertices with a perfect matching removed. Label its vertices by \(\mathbb Z_{2m}\), so the removed perfect matching consists of pairs \(j,j+m\). It is a connected circulant graph. Write \(\operatorname{mr}_{\mathbb C},\operatorname{mr}_{\mathbb R}\) for the unrestricted minimum rank over Hermitian and real symmetric matrices respectively, and \(\operatorname{mcr}_{\mathbb C},\operatorname{mcr}_{\mathbb R}\) for the analogous minima restricted to circulant matrices; use a subscript \(+\) for their positive semidefinite versions.

**Theorem 1.** For every \(m\ge3\), all four unrestricted minima and both complex circulant minima are two, while both real symmetric circulant minima are three:
\[
 \begin{aligned}
 \operatorname{mr}_{\mathbb C}(G_m)&=\operatorname{mr}_{\mathbb C,+}(G_m)
 =\operatorname{mr}_{\mathbb R}(G_m)=\operatorname{mr}_{\mathbb R,+}(G_m)\\
 &=\operatorname{mcr}_{\mathbb C}(G_m)=\operatorname{mcr}_{\mathbb C,+}(G_m)=2,\\
 \operatorname{mcr}_{\mathbb R}(G_m)&=\operatorname{mcr}_{\mathbb R,+}(G_m)=3.
 \end{aligned}
\tag{1}
\]
Consequently both requested inequalities
\[
                   \operatorname{mcr}_{\mathbb C}(G_m)
                             <\operatorname{mcr}_{\mathbb R}(G_m),
 \qquad \operatorname{mr}_{\mathbb R}(G_m)
                             <\operatorname{mcr}_{\mathbb R}(G_m)
\tag{2}
\]
hold, even with analogous strict inequalities in the PSD classes as shown in (1). The first clause of Question 7.3 is treated in §4 on the graph of prime order eleven.

## 2. Unrestricted rank two and complex circulant rank two

No connected noncomplete graph with no isolated vertex has Hermitian minimum rank one: a nonzero rank-one Hermitian matrix is \(\lambda uu^*\) for a nonzero vector \(u\) and real \(\lambda\ne0\); a zero coordinate of \(u\) would give an isolated graph vertex, and if there are none then all off-diagonals are nonzero, giving a complete graph. Thus all minima in (1) are at least two.

An unrestricted real PSD rank-two construction is elementary. Choose \(m\) distinct angles \(\theta_j\in(0,\pi/4)\), \(j=0,\ldots,m-1\), and assign the two unit vectors
\[
                  u_j=(\cos\theta_j,\sin\theta_j), \qquad
                  u_{j+m}=(-\sin\theta_j,\cos\theta_j).
\]
Within each prescribed removed pair the dot product vanishes. Between different pairs, angle differences within each family have absolute value \(<\pi/4\), so their cosine is nonzero; opposite-family dot products are signed sines of distinct angles and hence nonzero as well. All \(2m\) vectors span \(\mathbb R^2\), so their Gram matrix has rank two and exactly graph \(G_m\). It is also a complex Hermitian PSD rank-two matrix.

For an arbitrary complex Hermitian circulant of order \(2m\), write its real eigenvalues \(\lambda_0,\ldots,\lambda_{2m-1}\), and put \(\zeta=e^{\pi i/m}\). The entry at difference \(k\) is
\[
                  \frac1{2m}f(k),\qquad f(k)=\sum_{j=0}^{2m-1}\lambda_j\zeta^{jk}.
\tag{3}
\]
This follows from standard unitary Fourier diagonalization: conjugate the real diagonal eigenvalue matrix by the unitary whose columns are \( (2m)^{-1/2}(\zeta^{jx})_{x=0}^{2m-1}\). Its rank counts nonzero \(\lambda_j\), and it is PSD exactly when all \(\lambda_j\ge0\).

Set \(\lambda_0=\lambda_1=1\) and all others zero. The resulting \(f(k)=1+\zeta^k\) vanishes among the roots exactly at \(k=m\), and is nonzero at every other off-diagonal difference. Therefore it is a Hermitian PSD circulant with graph \(G_m\), of rank two. Combined with the lower bound, this proves the complex circulant assertions.

## 3. Every real symmetric circulant has rank at least three

For a real symmetric circulant, (3) has the additional condition
\[
                             \lambda_j=\lambda_{-j\bmod 2m}.
\tag{4}
\]
Indeed reality of the entries is equivalent to conjugate symmetry of the DFT coefficients, which here are real by Hermitian symmetry; conversely (4) gives real even entries in (3).

Suppose a real symmetric circulant with graph \(G_m\) had rank at most two. Its rank cannot be below two by the earlier connected-noncomplete argument. Exactly two of its real eigenvalues are nonzero, and their support is invariant under negation by (4).

If those indices form a pair \(\{j,-j\}\) with \(j\ne-j\) modulo \(2m\), their two nonzero eigenvalues must equal a common nonzero real number \(c\). But then the required zero at the missing matching difference \(m\) fails:
\[
                           f(m)=c(\zeta^{jm}+\zeta^{-jm})
                                   =2c(-1)^j\ne0 .
\tag{5}
\]

Otherwise the only possible invariant two-element support consists of the two self-inverse indices \(0,m\). Write their nonzero real eigenvalues \(a,b\). The required equality \(f(m)=0\) becomes \(a+b(-1)^m=0\). Then
\[
                             f(k)=a+b(-1)^k=0
                        \quad\text{whenever }k\equiv m\pmod2 .
\tag{6}
\]
For \(m\ge3\), there is at least one nonzero residue \(k\ne m\) of the same parity as \(m\) (take \(m-2\)). This is an edge by the graph definition, so its zero is forbidden. This contradiction does not use PSD: both signs of eigenvalues were allowed. Thus every real symmetric circulant with the required graph has rank at least three.

A rank-three real PSD circulant exists: in (3) set \(\lambda_0=2\), \(\lambda_1=\lambda_{2m-1}=1\), all others zero. The resulting
\[
                               f(k)=2+2\cos(\pi k/m)
\]
has exactly the single zero \(k=m\) in \(\mathbb Z_{2m}\); its eigenvalues are real, symmetric under negation and nonnegative. It thus has graph \(G_m\) and rank three in the real PSD circulant class, proving all remaining assertions of (1).

The exclusion \(m\ge3\) genuinely matters: for \(m=2\) the cocktail-party graph is \(C_4\), and the self-inverse support \(\{0,2\}\) with opposite nonzero weights yields the correct graph in rank two for real symmetric circulants (not PSD). Deaett–Meyer Example 6.1 already uses \(C_4\) for field separation of PSD circulant rank, and we explicitly acknowledge that related example; it does not give separation of the signed minima in (2). The present family gives simultaneous strict separations of both signed parameters asked about in Question 7.3.

## 4. The first separation: the complement of the square of the eleven-cycle

Let \(H=\operatorname{Circ}(11,\{\pm3,\pm4,\pm5\})\), the complement of the square of the eleven-cycle. It is connected: the allowed difference \(3\) generates \(\mathbb Z_{11}\). For distinct graph vertices, a Gram entry must vanish precisely when cyclic distance is one or two.

**Theorem 2.** All four unrestricted Hermitian and real symmetric, signed and PSD, minimum ranks of \(H\) are four. All four corresponding circulant minimum ranks are five. In particular
\[
                     \operatorname{mr}_{\mathbb C}(H)
                                <\operatorname{mcr}_{\mathbb C}(H).
\tag{7}
\]
This supplies the first missing separation of Question 7.3, while Theorem 1 supplies the other two.

### 4.1 Exact algebraic rank-four Gram construction

Let
\[
                             s=\frac{33+\sqrt{1705}}{14},
                    \qquad 7s^2-33s-22=0.
\tag{8}
\]
The discriminant \(1705=5\cdot11\cdot31\) is not a square, so \(s\) is irrational. Take the following eleven vectors in \(\mathbb R^4\), listed in cyclic order:
\[
\begin{array}{c|rrrr}
 i & \multicolumn{4}{c}{v_i}\\ \hline
0&1&0&0&0\\
1&0&1&0&0\\
2&0&0&1&0\\
3&1&0&0&1\\
4&1&1&0&-1\\
5&1&-2&1&-1\\
6&66-14s&-55+7s&-165+21s&11-7s\\
7&22&2s&11-3s&33-7s\\
8&s&-10&3&-1\\
9&0&1&3&-1\\
10&0&0&1&3
\end{array}
\tag{9}
\]
Their first four vectors span \(\mathbb R^4\).

Here is a completely exact dot-product certificate. Write each vector coordinate as \(a+b s\), with \(a,b\in\mathbb Z\). For each pair \(i<j\), multiply coordinates and sum to obtain
\[
               v_i\cdot v_j=A+B s+C s^2,\qquad
             7v_i\cdot v_j=(7A+22C)+(7B+33C)s
\tag{10}
\]
using (8). Since \(s\) is irrational, the dot product vanishes if and only if the two resulting integers vanish. List, in row \(i\), the pairs \((7A+22C,7B+33C)\) for all \(j=i+1,\ldots,10\), in that order:
\[
\begin{array}{c|l}
0&(0,0),(0,0),(7,0),(7,0),(7,0),(462,-98),(154,0),(0,7),(0,0),(0,0)\\
1&(0,0),(0,0),(7,0),(-14,0),(-385,49),(0,14),(-70,0),(7,0),(0,0)\\
2&(0,0),(0,0),(7,0),(-1155,147),(77,-21),(21,0),(21,0),(7,0)\\
3&(0,0),(0,0),(539,-147),(385,-49),(-7,7),(-7,0),(21,0)\\
4&(0,0),(0,0),(-77,63),(-63,7),(14,0),(-21,0)\\
5&(0,0),(0,0),(168,7),(14,0),(-14,0)\\
6&(0,0),(0,0),(-3927,539),(-924,0)\\
7&(0,0),(0,0),(770,-168)\\
8&(0,0),(0,0)\\
9&(0,0)
\end{array}
\tag{11}
\]
Every zero pair is exactly a cyclic distance one or two, and every other pair is nonzero. Thus the Gram matrix of (9) has graph \(H\), is real PSD and has precisely rank four. No numerical tolerance is used. The companion exact executable diagnostic computes these integer reductions directly from the vector list and checks all 55 unordered pairs. The construction is explicit; no classification of orthogonal representations is required.

### 4.2 Matching unrestricted lower rank bound, including indefinite matrices

Let \(M\) be any Hermitian matrix with graph \(H\), of rank \(r\). Its nonzero-eigenvalue spectral decomposition gives a factorization \(M=V^*JV\), where \(V\) has \(r\) rows, full row rank, and \(J\) is a nondegenerate diagonal Hermitian form with entries \(1\) or \(-1\). In particular a zero off-diagonal entry is orthogonality in this possibly indefinite nondegenerate form. The columns \(u_i\) of \(V\) are all nonzero, because \(H\) has no isolated vertices.

No two columns can be proportional. Indeed for distinct vertices \(i,j\), the graph has another vertex \(k\) adjacent to exactly one of them. To check explicitly, translate and reflect the cyclic indices so \(i=0\) and \(1\le j\le5\); take \(k=-2\bmod11\). It has cyclic distance two from \(i\), and distance between three and five from \(j\), so exactly one is adjacent in \(H\). Consequently \(M_{ik}\) and \(M_{jk}\) have different zero status. Proportional columns would give simultaneous zero/nonzero against every other vector in the \(J\)-form, contradiction. Thus every two distinct columns are linearly independent.

In particular the two independent columns \(u_0,u_1\) have common orthogonal neighbors in the form, namely \(u_{-1},u_2\), because each of these four distinct pairs has cyclic distance one or two. The two latter columns are independent as well. A nondegenerate Hermitian form in dimension \(r\) gives the orthogonal complement of a two-dimensional subspace dimension \(r-2\): the two independent vectors define two independent linear functionals under the form. Therefore \(r-2\ge2\), hence \(r\ge4\), without requiring the form to be positive definite. The rank-four PSD witness (9) now proves equality in every unrestricted class.

### 4.3 Exact circulant lower and upper bounds over both fields

For a Hermitian circulant of order eleven, (3) holds with \(\zeta\) replaced by \(\omega=e^{2\pi i/11}\) and the normalizing denominator \(11\), with real eigenvalues \(\lambda_j\). Its graph forces zero Fourier evaluations at \(\omega^{\pm1},\omega^{\pm2}\), four distinct eleventh roots of unity. The polynomial \(q(z)=\sum_{j=0}^{10}\lambda_j z^j\) is nonzero and has as many terms as the rank. The classical prime-order Fourier minor theorem, in the form of **Deaett–Meyer Lemma 5.8** (actual author PDF p.16), says that a real polynomial of degree at most \(p-1\) with \(k\) terms cannot vanish at \(k\) or more distinct \(p\)-th roots of unity when \(p\) is prime. This applies to signed as well as nonnegative coefficients, and is exactly the source's proof using nonsingularity of every square Fourier minor. Hence the rank must be at least five. This lower bound applies in all four circulant classes and does not infer a signed lower bound merely from the PSD theorem. Deaett–Meyer Theorem 5.9 also gives explicitly the complex PSD upper bound \(11-|S|=5\), where \(S=\{\pm3,\pm4,\pm5\}\).

We can additionally achieve this value over real symmetric PSD circulants as follows. Set
\[
       x=\cos(6\pi/11),\quad y=\cos(12\pi/11),\quad
       u=\cos(8\pi/11),\quad v=\cos(16\pi/11)=x.
\]
The inequalities \(y<x<0,\ u<x<0\) hold directly: replace the argument \(12\pi/11\) by \(10\pi/11\) using the cosine reflection, and compare to \(6\pi/11\) and \(8\pi/11\) on the decreasing interval \((0,\pi)\). Put
\[
                                r_0=\frac{u-v}{y-x}>0,\qquad
                                c_0=-r_0 x-u>0 .
\]
Take the eleven real nonnegative Fourier eigenvalues
\[
                           \lambda_0=c_0,\qquad
                       \lambda_{3}=\lambda_{-3}=r_0/2,\qquad
                       \lambda_{4}=\lambda_{-4}=1/2,
\]
with all other eigenvalues zero, indices modulo eleven. They are symmetric under negation, so their circulant is real symmetric and PSD with exactly rank five. Its entry function is
\[
                   f(k)=c_0+r_0\cos(6\pi k/11)+\cos(8\pi k/11).
\]
By the definition of \(c_0\), \(f(1)=0\); by \(r_0(y-x)=u-v\), \(f(2)=0\). Evenness gives both negative-index zeros. By the already cited Lemma 5.8, the underlying five-term polynomial cannot vanish at more than four eleventh roots, so there are no other zeros among the residue classes, and \(f(0)>0\). Thus this real PSD circulant has exactly graph \(H\). The signed and PSD minima in both fields are now all five.

Combining this prime-eleven example with Theorem 1 resolves every one of the three existence questions in the literal Question 7.3. It also shows the first strict inequality even in the real PSD class (not just the signed complex one) and determines every displayed minimum exactly.

## References and scope

[DM16] Louis Deaett and Seth A. Meyer, *The minimum rank problem for circulants*, Linear Algebra and its Applications 491 (2016), 386–418, DOI 10.1016/j.laa.2015.10.033. Author PDF https://arxiv.org/pdf/1511.07920 , especially Example 6.1 (PSD field separation for the 4-cycle), Examples 6.20–6.21 and §7 Question 7.3 on the three remaining pairs in their Hasse diagram. Fourier diagonalization is classical and included only to make the example exact. The ordinary unrestricted rank-two construction is elementary; the elementary cocktail-party computation addresses the simultaneous exact **signed** field and circulant separations, while the prime-eleven rank-four certificate addresses the formerly separate first inequality. Their prime Fourier lemma and PSD existence theorem are expressly credited.

All three existence clauses of Question 7.3 are covered; no full characterization of circulants in Question 7.1 is claimed. Verification: independent cold mathematical reconstructions by director, prior and combinatorics lanes all passed the full two-example proof. The portable companion diagnostic `DeaettMeyer-Q73-PrimeEleven-RadicalGram-ExactDiagnostic.js` passed exact BigInt identity and support checks for 22 required zero pairs, 33 required nonzero pairs, all 11 diagonal entries and rank four; the director independently recomputed all 55 pair reductions. The actual source Question 7.3, Example 6.1, Lemma 5.8 and Theorem 5.9 were directly checked. Fresh direct and dual native AIRR (5,391 entries) and WRS (14,045 entries) current screens at 14:04 UTC January 2 found no exact solution matching these two constructions. Closest actual records concerned generic symmetric minimum-rank integer programming, sparse-complement projectors, orthogonal circulant norm curvature, field separation of ordinary nonfaithful orthogonal rank, and Smith forms of cocktail-party operators, all distinct. The own tree gate found no exact prior Deaett–Meyer circulant separation. These are scoped literature and internal verification checks, not external peer review.
