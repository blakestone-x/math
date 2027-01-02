# Nonnegative weighted spectral Turán fails at rank three: exact cyclic-square witnesses and the obstruction to extending the planar Gram proof

Blake Stone — January 2, 2027

## Abstract

The September 2026 proof of the Bollobás–Nikiforov conjecture established a stronger weighted inequality for the two largest positive eigenvalues of every symmetric nonnegative matrix supported on a simple graph. The natural weighted extension to the sum of the largest \(\omega(G)\) positive eigenvalue squares, in analogy with the still-open simple-graph conjecture of Elphick–Linz–Wocjan, is false. We give a nonnegative integer circulant supported on the square of a ten-cycle, with only weights 3 and 2, whose first three squared positive eigenvalues have normalized sum \((163+5\sqrt5)/260>2/3\). We determine the exact best constant \((7+\sqrt{41})/20\) among all two-distance weights on this same support. A second strictly positive integer weighting on the cube of a thirteen-cycle violates even the clique-four bound using only three eigenvalues. These examples also show that the completely positive matrix construction of the successful planar Gram method cannot extend to rank three, even when the generating vectors lie in a common open half-space. All statements concern nonnegative weights; the original unweighted Elphick–Linz–Wocjan conjecture is not resolved.

## 1. Precise setting and distinction

For a real symmetric \(N\times N\) matrix \(B\), let \(\lambda_1(B)\ge\cdots\ge\lambda_N(B)\) be its eigenvalues and put
\[
 F_k(B)=\sum_{i=1}^{k}(\lambda_i(B)_+)^2,\qquad
 \|B\|_F^2=\sum_{i,j=1}^N B_{ij}^2,\qquad t_+=\max(t,0).
\]
For a simple graph \(G\), let \(A_G\) be its adjacency matrix and \(\omega(G)\) its clique number. A supported weighting means \(B_{ij}\ge0\), \(B_{ii}=0\), and \(B_{ij}=0\) whenever \(ij\notin E(G)\). All edges in the specific examples below receive strictly positive weights.

The original conjecture of Elphick–Linz–Wocjan [ELW, arXiv:2101.05229, Conjecture 2, printed p.6] asks whether every nonempty simple graph with \(m\) edges satisfies
\[
 F_{\omega(G)}(A_G)\le
 (1-1/\omega(G))\,2m=(1-1/\omega(G))\|A_G\|_F^2.                 \tag{1}
\]
This is not a statement about unrestricted edge weights. Our subject is the separate, stronger proposed inequality
\[
 F_{\omega(G)}(B)\stackrel{?}{\le}
             (1-1/\omega(G))\|B\|_F^2.                         \tag{2}
\]
In fact Coutinho–Liu–Spier–Tang–Zhang [CLSTZ], in their September 2026 proof of the 2007 Bollobás–Nikiforov conjecture, obtain its stronger weighted version
\[
 F_2(B)\le(1-1/\omega(G))\|B\|_F^2                             \tag{3}
\]
for all such weightings. Their actual public Lean README explicitly distinguishes (1) as the extension not addressed. The proof of (3) uses a completely positive matrix theorem for planar Gram matrices; §4 below shows why this theorem cannot be extended even to rank-three Gram matrices in a half-space.

**Theorem 1.** There is a strictly positive integer edge weighting \(B\) of a graph \(G\) with \(\omega(G)=3\) satisfying
\[
 \frac{F_3(B)}{\|B\|_F^2}=\frac{163+5\sqrt5}{260}>\frac23 .
\]
The graph is \(C_{10}^2\), and the weighting is constant on the cyclic-distance classes 1 and 2, with weights 3 and 2 respectively. Moreover the exact supremum of this ratio over all nonzero nonnegative two-distance weightings on \(C_{10}^2\) is
\[
                         \frac{7+\sqrt{41}}{20}.               \tag{4}
\]
It is attained at a strictly positive weighting.

**Theorem 2.** There is a strictly positive integer weighting \(B'\) of a graph \(G'\) with \(\omega(G')=4\) satisfying
\[
                        F_3(B')>\tfrac34\|B'\|_F^2.           \tag{5}
\]
The graph is \(C_{13}^3\), with distance-1, distance-2 and distance-3 weights 7, 6 and 4 respectively. Thus even the stronger bound at clique number four already fails with only three positive eigenvalues.

**Theorem 3.** There is a rank-three real positive-semidefinite matrix \(X\) such that its generating vectors lie in a common open half-space of \(\mathbb R^3\), but the matrix
\[
 \mathcal M(X)=X\circ X+
       \sum_{\substack{i<j\\ X_{ij}<0}}X_{ij}^2(e_i-e_j)(e_i-e_j)^t     \tag{6}
\]
is not completely positive. Indeed \(X\) can be taken as the positive spectral part of the three Fourier modes used in Theorem 1. This disproves the direct rank-three analog of the planar Gram theorem in [CLSTZ]. It does not contradict the actual rank-two theorem.

## 2. Exact clique-three example and optimal two-distance constant

Write \(C_N^s\) for the undirected graph on \(\mathbb Z/N\mathbb Z\) with edges at cyclic distances \(1,\ldots,s\). If \(N>3s\), its clique number is \(s+1\). Indeed the consecutive vertices \(0,\ldots,s\) form such a clique. Translate any clique so that it contains 0; all its vertices then have representatives in the integer interval \([-s,s]\). If two of these representatives differ by \(d\in[0,2s]\), then \(N-d>s\), so their cyclic distance is \(\le s\) precisely when \(d\le s\). Thus the entire set has ordinary integer diameter at most \(s\) and size at most \(s+1\). This applies to both \(N=10,s=2\) and \(N=13,s=3\).

For \(C_{10}^2\), let \(B(x,y)\) have entries \(x\) at cyclic distance 1 and \(y\) at distance 2, and zero otherwise. Here \(x,y\ge0\), not both zero. There are exactly 10 undirected edges of each type, so
\[
 \|B(x,y)\|_F^2=20(x^2+y^2).                                  \tag{7}
\]
The characters of the cyclic group diagonalize this circulant, and its complete eigenvalue list is
\[
 \Lambda_j=2x\cos(j\pi/5)+2y\cos(2j\pi/5),\quad j=0,\ldots,9 .
                                                                    \tag{8}
\]
Put \(c=\cos(\pi/5)=(1+\sqrt5)/4\), \(d=\cos(2\pi/5)=(\sqrt5-1)/4\). The elementary trigonometric identities follow from the fifth roots of unity, or from \(1+2\cos(2\pi/5)+2\cos(4\pi/5)=0\) and the double-angle formula. In particular \(cd=1/4\) and \(c^2+d^2=3/4\). The distinct indexed eigenvalues in (8), with paired copies for \(j=1,2,3,4\), are
\[
 \begin{array}{c|rrrrrr}
 j &0&1&2&3&4&5\\ \hline
 \Lambda_j/2 &x+y&cx+dy&dx-cy&-dx-cy&-cx+dy&-x+y .
 \end{array}
\]
Since \(x,y\ge0\), \(\Lambda_0\) is largest and \(\Lambda_1=\Lambda_9>0\). The values at \(j=2,3,4\) are no larger than \(\Lambda_1\), and hence
\[
 F_3(B)=
 \begin{cases}
 \Lambda_0^2+2\Lambda_1^2,&\Lambda_5\le\Lambda_1,\\
 \Lambda_0^2+\Lambda_5^2+\Lambda_1^2,&\Lambda_5>\Lambda_1 .
 \end{cases}                                                     \tag{9}
\]
This remains valid if eigenvalues coincide or one distance weight vanishes.

For \(x=3,y=2\), the first case applies because \(\Lambda_5=-2\). The three top eigenvalues are \(10,(1+5\sqrt5)/2,(1+5\sqrt5)/2\), so
\[
 F_3(B)=163+5\sqrt5,\quad \|B\|_F^2=260,\quad
 3 F_3(B)-2\|B\|_F^2=15\sqrt5-31>0.                              \tag{10}
\]
The last strict inequality follows upon squaring the positive quantities, since \(1125>961\).

For the first case of (9), its normalized ratio is
\[
 \frac{(x+y)^2+2(cx+dy)^2}{5(x^2+y^2)}
 =\frac{1}{5(x^2+y^2)}
 \begin{pmatrix}x&y\end{pmatrix}
 \begin{pmatrix}(7+\sqrt5)/4&3/2\\3/2&(7-\sqrt5)/4\end{pmatrix}
 \begin{pmatrix}x\\y\end{pmatrix}.
\]
The largest eigenvalue of the displayed \(2\times2\) matrix is
\((7+\sqrt{41})/4\). Its corresponding positive eigenvector has ratio \(y/x=(\sqrt{41}-\sqrt5)/6\in(0,1)\), so \(\Lambda_5<0<\Lambda_1\) and this direction is genuinely in the first case. In the second case the normalized ratio is
\[
 \frac{2(x^2+y^2)+(cx+dy)^2}{5(x^2+y^2)}
      \le\frac{2+c^2+d^2}{5}=\frac{11}{20}
      < \frac{7+\sqrt{41}}{20}.
\]
This proves the exact optimum (4) over the entire indicated nonnegative circulant family. No claim about the maximum over arbitrary weightings of this graph, or the universal maximum over all graphs with clique number three, is made.

## 3. Exact clique-four example using three eigenvalues

Let \(B'\) be the circulant on \(\mathbb Z/13\mathbb Z\) with weights 7, 6 and 4 at distances 1, 2 and 3. Its graph has clique number four by the preceding clique argument. The squared Frobenius norm is
\[
 \|B'\|_F^2=26(49+36+16)=2626.
\]
The constant Fourier mode has eigenvalue 34, while modes \(1\) and \(-1\) have the common eigenvalue \(2K\), where
\[
 K=7\cos(2\pi/13)+6\cos(4\pi/13)+4\cos(6\pi/13).
\]
We need only a lower bound from these three positive eigenvalues, not an ordering claim about the other Fourier modes.

Here is an elementary exact certificate. Use the classical rational bound \(\pi<355/113\). For \(j=1,2,3\), put \(x_j=710j/(113\cdot13)\). These numbers lie in \((0,3/2)\). Monotonicity of cosine there and the alternating Taylor series bound give
\[
 \cos(2\pi j/13)>
 1-x_j^2/2+x_j^4/24-x_j^6/720+x_j^8/40320-x_j^{10}/3628800.
\]
The Taylor terms decrease in magnitude from the quadratic term onward, since \(x_j<3/2\). The three rational expressions on the right are respectively greater than \(8854/10000,5680/10000,1205/10000\). This is a rational comparison, obtained simply by clearing the common positive denominator \(10!\,(113\cdot13)^{10}\); an independent short exact-integer checker is included below. Thus
\[
 K>\frac{7\cdot8854+6\cdot5680+4\cdot1205}{10000}
   =\frac{100878}{10000}.
\]
In particular all three selected eigenvalues are positive and
\[
 F_3(B')\ge 34^2+8K^2
       >1156+8(100878/10000)^2
       >\tfrac34\cdot2626 .
\]
The last inequality is again a strict integer comparison after clearing denominators. This proves (5).

## 4. Direct obstruction to the completely positive Gram theorem

For a symmetric matrix \(B\), a positive-semidefinite matrix \(X\) formed by keeping selected positive eigenspaces of \(B\) with their eigenvalues has
\[
 \operatorname{tr}(BX)=\operatorname{tr}(X^2)=\|X\|_F^2=S,
\]
where \(S\) is the corresponding sum of squared positive eigenvalues. Apply this construction to the particular \(B=B(3,2)\) from Theorem 1 and its top three modes \(0,1,-1\), using a real orthonormal basis of the latter two-dimensional Fourier space. Then \(X=ZZ^t\) with row vectors
\[
  z_j=\left(\sqrt{10/10},
       \sqrt{2\Lambda_1/10}\cos(2\pi j/10),
       \sqrt{2\Lambda_1/10}\sin(2\pi j/10)\right),
       \quad j=0,\ldots,9.
\]
These real vectors span \(\mathbb R^3\), and their first coordinate is exactly one, establishing the common open-half-space condition. In particular \(\operatorname{rank}X=3\).

Because \(B\) is nonnegative, has zero diagonal and is supported on \(G=C_{10}^2\), Cauchy–Schwarz gives
\[
 S=\sum_{i,j}B_{ij}X_{ij}
 \le \|B\|_F\left(\sum_{i,j}(A_G)_{ij}(X_{ij})_+^2\right)^{1/2}.
\]
Using (10),
\[
 \sum_{i,j}(A_G)_{ij}(X_{ij})_+^2
 \ge S^2/\|B\|_F^2
 > (1-1/\omega(G))S
 = (1-1/\omega(G))\|X\|_F^2 .                                   \tag{11}
\]

A real symmetric matrix is completely positive if it is a finite sum of outer products \(u u^t\) with entrywise nonnegative real vectors \(u\). The planar matrix theorem of [CLSTZ] states that for vectors in a closed half-plane through the origin in \(\mathbb R^2\), the matrix \(\mathcal M(X)\) in (6) is completely positive. Our counterexample has the following two exact identities:
\[
 \mathcal M(X)_{ij}=(X_{ij})_+^2\quad(i\ne j),\qquad
 \mathbf{1}^t\mathcal M(X)\mathbf{1}=\|X\|_F^2 .
\]
The second follows because every added difference-vector outer product has zero total sum. Suppose \(\mathcal M(X)=\sum_\alpha u_\alpha u_\alpha^t\) with \(u_\alpha\ge0\). The classical Motzkin–Straus inequality for \(G\) says that for every such \(u\),
\[
 u^t A_G u\le (1-1/\omega(G))(\mathbf1^t u)^2 .
\]
Summing this over the completely positive factorization and using the two exact identities gives
\[
 \sum_{i,j}(A_G)_{ij}(X_{ij})_+^2
 \le (1-1/\omega(G))\|X\|_F^2 ,
\]
contradicting (11). Thus \(\mathcal M(X)\) is not completely positive, proving Theorem 3. The contradiction holds even with our Gram-generating vectors in an open half-space. It delineates precisely why the successful rank-two completely positive proof cannot become a rank-three proof of the weighted analog.

## 5. Scope and references

The weightings are integer and nonnegative on every edge; this is not a signed, complex, quaternionic, or gain-graph example. The negative result (2) concerns the natural weighted analog only. It neither falsifies nor proves (1), which has ordinary unweighted adjacency matrices. In particular replacing weighted edges by dense random bipartite connections in a blow-up does not preserve the relevant ratio: edge counts scale linearly in the densities whereas squared block weights scale quadratically. No such invalid transfer is used. Both examples are regular circulant *weighted* matrices, so they also rule out the corresponding weighted regular-matrix extension. Equation (3) correctly concerns just two positive eigenvalues and is unaffected.

[ELW] C. Elphick, W. Linz, P. Wocjan, *Two conjectured strengthenings of Turán's theorem*, Linear Algebra Appl. 684 (2024), 23–36, DOI 10.1016/j.laa.2023.12.010, arXiv:2101.05229. Actual printed p.6, Conjecture 2, https://arxiv.org/pdf/2101.05229 . Their unweighted C7 three-eigenvalue example has clique number two, outside the \(\ell\le\omega\) regime; our nonnegative weighted rank-three examples specifically keep the selected rank at most the clique number.

[CLSTZ] G. Coutinho, Y. Liu, T. J. Spier, Q. Tang, S. Zhang, *A proof of the Bollobás–Nikiforov conjecture in Lean*, September 2026, actual public formalization and manuscript at https://github.com/shengtongz/BN . The README's statements “Weighted spectral inequality”, “Planar Gram matrices” and “Rank-two Gram inequality” give precisely the rank-two theorem and (6) on planar Gram matrices. These are credited rather than reproved. Its comparison explicitly excludes the Elphick–Linz–Wocjan extension. The parent theorem's proof includes GPT-6 Astra ideation, as disclosed there; the present examples are an obstruction to generalizing its specific matrix mechanism.

[BN] B. Bollobás, V. Nikiforov, *Cliques and the spectral radius*, J. Combin. Theory Ser. B 97 (2007), 859–865, DOI 10.1016/j.jctb.2006.12.002. [MS] T. S. Motzkin, E. G. Straus, *Maxima for graphs and a new proof of a theorem of Turán*, Canad. J. Math. 17 (1965), 533–540, DOI 10.4153/CJM-1965-053-6.

Liu–Tang–Zhang, arXiv:2607.18044, *A positive square-energy strengthening of Turán's theorem*, proves the distinct all-positive-square-energy Wilf order bound depending on \(n\), not (2), and is not contradicted by these examples.

Eriksson's several December 2026 AIRR papers establish prior obstructions in the signed, complex and generalized weighted settings, including signed cycle powers and odd-cycle complements. See the actual records ARR-2026-4AKG7AEZ299FAR0J (signed cycle powers), ARR-2026-5Q25RX68VD801954 (signed rank-three Möbius ladder and odd-cycle complement), and ARR-2026-5EH1FZPQ0S89GTTT (signed K4-free families and non-Abelian square energy). We expressly do not claim the first weighted obstruction when signs or phases are allowed. The examples above use solely nonnegative entries and show failure in the very matrix class of (3) beginning at rank three, with exact support clique three or four. Current targeted primary search and raw WRS14,045/AIRR5,303 at January 2, 2027, approximately 01:07 UTC, including the later direct narrower review of the above AIRR records, found signed prior obstructions but no matching nonnegative rank-three cyclic-power result. Own broad current tree checked by parent; final peer audit and exact pin pending.

## Appendix: exact arithmetic check of the rational cosine margins

The following independent arithmetic snippet clears denominators and checks every inequality in the clique-four example; the clique-three example uses just the explicit radicals in (10).

~~~javascript
const d=113n*13n, D=3628800n*d**10n;
for (const [j,b] of [[1n,8854n],[2n,5680n],[3n,1205n]]) {
  const a=710n*j;
  const P=D-1814400n*a*a*d**8n+151200n*a**4n*d**6n
          -5040n*a**6n*d**4n+90n*a**8n*d*d-a**10n;
  if (!(10000n*P>b*D)) throw Error("cosine lower bound");
}
const R=100878n, Q=10000n;
if (!(4n*(1156n*Q*Q+8n*R*R)>3n*2626n*Q*Q))
  throw Error("rank-three clique-four margin");
if (!(15n*15n*5n>31n*31n)) throw Error("rank-three clique-three margin");
console.log("PASS: all five strict rational margins.");
~~~


## Final verification receipt (2027-01-02)
The exact mathematical manuscript passed independent cold reconstruction by the combinatorics and prior-work lanes at 16,402 bytes. The combinatorics lane independently replayed the five strict rational margins in the certificate. The September 2026 rank-two source README was directly checked at `https://github.com/ShengtongZhang-alt/BN/blob/main/README.md`, redirecting to the cited `shengtongz/BN` repository. The latest prior scan covered 14,045 WRS records and 5,303 AIRR records; signed-weight antecedents are credited and no matching nonnegative rank-three obstruction was found. The repository's full own tree at `9545a55c0c5258e72757979402c1d529cd786ddd` (also `62a5c29540f08c47145ae948ad543aad37f780cb`) had no matching earlier result. The scope remains explicitly weighted: the unweighted simple-graph question is not claimed.
