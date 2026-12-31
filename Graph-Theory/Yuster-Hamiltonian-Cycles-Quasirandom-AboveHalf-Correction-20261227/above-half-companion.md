# Constant-order extremal Hamiltonian count at every density above one half, and correction of Yuster's Equation (5)

Two independent internal mathematical/source audits passed, 27 December 2026. This is a companion to our frozen small-discrepancy theorem (16,197 bytes SHA256 a08159d4b3e26d535be082e6a44f66865f6bed345bbb0c6a11bb808c45c2ddec). It uses the same exceptional-vertex pattern machinery, not a separate new method. Full source verification: Raphael Yuster, JCTB153(2022),195–222, DOI10.1016/j.jctb.2021.12.002, arXiv:2201.00165v1 https://arxiv.org/pdf/2201.00165. Author's current publications list https://math.haifa.ac.il/raphy/publications.html links the copy https://math.haifa.ac.il/raphy/papers/count-hamilton-dense.pdf, which also contains Theorem1.3 lower bound and Eq(5) exactly as analyzed below (physical pp3,9). Publisher fulltext was inaccessible, so we identify both directly checked versions, not assert inspection of an inaccessible publisher typesetting. The author-hosted document is currently linked under JCTB2022 publication. We found no indexed correction, but no first-priority or accepted erratum claim.

## Theorem

For every fixed p∈(1/2,1), as n runs through admissible densities,
\[
1\le \liminf_{n\to\infty}\frac{H_2(n,p)}{E(n,p)}
\le \limsup_{n\to\infty}\frac{H_2(n,p)}{E(n,p)}<\infty,
\qquad E(n,p)=p^n(n-1)!/2 .
\]
Thus the √n lower bound in the checked source Theorem1.3 does not hold for p>1/2. In particular H_2(n,p,ε)/E not diverging for any fixed ε>0 when p>1/2, without a quasirandomness assumption for the upper.

Independently its key derivation Eq(5), the balanced Turán graph count with fixed k≥3, should read
\[
H(T(n,k))=(1+o(1))\left(\frac{k}{k-2}\right)^{(k-1)/2}
E(n,(k-1)/k).\tag{T}
\]
The √n factor occurs at k=2, not k≥3. Here T(n,k) has part sizes differing by at most one and E uses the limiting density (k−1)/k, exactly source Eq(5), not the actual slightly higher density. No precise all-graph limiting constant is asserted. No claim for unrestricted p≤1/2; source's bipartite construction of √n enhancement there is not contradicted. Rounded density also covered.

## 1. Key prior, exact dependencies
Divoux–Wang, *The maximum number of Hamiltonian cycles in tournaments*, arXiv:2610.23755, https://arxiv.org/pdf/2610.23755, Props4.1 and5.1, physical pp21,25, are general nonnegative matrix results. We use them in precisely their stated form. The latter for nonnegative doubly stochastic D=J_N+B, max entry O(1/N), ||B||op≤ρ<1 fixed, gives weighted directed Hamiltonian count
\[
\operatorname{cyc}(D)=(1+o(1))\frac{(N-1)!}{N^N}\frac{\det(I-B)}{\sqrt{\det(I-B^TB)}}.
\]
Remark2.1 says uniform errors. Prop4.1 provides D=diag(e^x)Qdiag(e^y), ||x||∞+||y||∞=o(1), ||x||₂+||y||₂=O(||Q1−1||₂+||Q^T1−1||₂) under max-entry, small uniform defects and normalized spectral gap. Both propositions are explicitly matrix-general, not skew/tournament restrictions. Their Props8.1–8.2 exceptional degree pruning and path patterns are additionally credited. Our preceding proof in sections2,4–6 gives the following fully general consequence:

If fixed p>0, a sequence of graphs with exact density p has oriented count cyc(A)≥p^n(n−1)!, then deleting all vertices with degree deviations from p(n−1) larger than n(log n)^−3/2 leaves core size N=n−s, s=O_p(log⁴ n). This follows from Bregman and concavity as given there, independent of any quasirandomness assumption. Its normalized symmetric matrix Q0=A_core/(pN) has row/column defect vector δ of sup O(log^−3/2 n), L² O(√log n), L¹ O(√(n log n)). The proof of its spectral-gap bound in section3 was the only use of quasirandomness.

In fact if merely ||Q0−J_N||op≤ρ<1 fixed and ||Q0−J_N||F=O(1), sections4–5 carry over verbatim with a constant upper determinant factor: after replacing at most s rows by zero-diagonal probability vectors of max entry O_p(1/N), ||Q−Q0||F=o(1), row/column defects small, hence DW scaling applies and ||D−Q0||F=o(1). Then B=D−J_N has trace −1, ||B||op≤ρ'<1, ||B||F bounded. By convergent trace log series, log det(I−B) =−tr B+O_p,ρ'(||B||F²)=O(1), and −log det(I−B^TB)=O_ρ'(||B||F²). Thus cyc(Q)≤C_p,ρ (N−1)!N^−N exp(sum Q−N) by convexity of exp as in parent Eq(7), since sum Q≥N−∑x−∑y. Unlike the sharp small-discrepancy bound, no spectral smallness or determinant cancellation is needed.

For clarity the exceptional-vertex step, independent of spectral conditions, is recalled explicitly. With a_i degrees of deleted vertices into core, sum Q0−N=−1+2s−2∑_S a_i/(pN)+o(1). For each oriented induced linear forest F on S with r edges, k=s−r path components, fix distinct core predecessor i_P of each path P from u to v. Deleting S maps original cycles injectively into core cycles per pattern. Replace row i_P by uniform probability on core neighbors of v excluding i_P if b_P=degree into core≥τN, τ=p²e^-2/2, and all core except i_P otherwise; let h_P=b_P or N respectively. Every actual transition replacing P has weight ≥1/h_P and every other transition weight 1/(pN). Thus pattern count≤(pN)^{N−k}∏h_P cyc(Q). The modified matrix sum Q is sum Q0−∑δ_iP. Summing distinct predecessor choices with constraints dropped bounds the product by weights w_P=h_P/(pN)∑_{i adjacent to u in core} e^-δ_i. For singleton deleted vertex v, w_v≤pN exp(2(a_v/(pN)−1))(1+C_p L/N): above cutoff use a_v²/(pN) and log t≤t−1, below cutoff use a_v/p≤pN e^-2/2, with error O_p(L) in both. For a path of length ℓ≥2 vertices, w_P=O_p(N) and hence ≤pN C_p^ℓ exp[2∑_{v∈P}(a_v/(pN)−1)]. Nonsingleton size sum≤2r. Product over components exactly cancels exp(2s−2∑a_i/(pN)) from total matrix sum, giving each forest count≤C_p,ρ (N−1)!p^N(pN)^s(C_p'/N)^r. Sum over at most binom(s(s−1),r) forests costs exp(O_p(s²/N))=1+o(1). Thus C_p,ρ p^n(n−1)! is upper bound on oriented count. This restates the whole parent insertion step to make dependence on only a spectral gap completely explicit. No tournament-specific complementary degrees assumed. If full graph has fewer cycles than p^n(n−1)! at start, upper already follows.

## 2. Above one half automatic spectral gap

Fix p>1/2. Use pruning just described with no QR. Let U=core vertices, N its size, A_U symmetric its adjacency matrix, Q0=A_U/(pN). Let J=11^T/N and P=I−J orthogonal projection. Since all core degrees are pN(1+o(1)) uniformly, Q0 1=1+δ, ||δ||₂=O(√log n)=o(√N). Thus in decomposition span(1)⊕1⊥ we have top-left block of Q0−J equal (∑δ)/N=o(1), cross-block norm ≤||δ||₂/√N=o(1). For the orthogonal block, set A^c_U=11^T−I−A_U (ordinary simple complement). Its maximum degree is (1−p+o(1))N uniformly. For any real vector, symmetric nonnegative A^c_U has op norm at most its maximum row sum (or the sum-of-squares bound using 2|x_i x_j|≤x_i²+x_j²). Consequently
\[
\|P Q_0 P\|_{\rm op}
=\left\|-\frac{P(I+A^c_U)P}{pN}\right\|_{\rm op}
\le\frac{1+(1-p+o(1))N}{pN}
=\frac{1-p}{p}+o(1).
\]
Together with cross-block o(1), ||Q0−J_N||op≤(1−p)/p+o(1). This number is strictly below one for fixed p>1/2. Frobenius bounded from max entries O_p(1/N). Thus aforementioned insertion argument yields full unrestricted upper H_2≤C_p E for all admissible n, contradiction to source √n lower. There is no subtle requirement on exceptional vertices' original degrees: their exact mass and arbitrary low-degree weights were treated in the insertion step.

The lower bound 1−o(1) follows from exact-edge-count near-regular pseudorandom circulant construction in parent section6, whose proof depended only on fixed p∈(0,1) and DW matrix formulas, not an upper assumption. Alternatively elementary average over fixed-edge-count graphs gives a fixed positive lower constant enough for contradiction, without any extra theorem. Explicitly E[H]/E(n,p)=(m)_n/(M)_n p^−n→exp(−(1−p)/p), where M=binom(n,2), m=pM; Taylor log(1−j/m)−log(1−j/M) sums to −(1−p)/p+o(1). Our liminf≥1 improves this using the already-proved parent construction.

## 3. Independent localization of source Eq(5) error

Take k≥3 fixed, q=(k−1)/k, n divisible by k, G balanced complete k-partite. Q=A/(qn) is already doubly stochastic. Its eigenvalues are 1 on constant vector, −1/(k−1) on the k−1-dimensional space of part-constant vectors summing to zero, zero on within-part-sum-zero vectors. Thus B=Q−J has op≤1/(k−1)<1. Prop5.1 gives exactly
\[
\frac{H(G)}{E(n,q)}
=(1+o(1))
\frac{(1+1/(k-1))^{k-1}}{(1-1/(k-1)^2)^{(k-1)/2}}
=(1+o(1))\left(\frac{k}{k-2}\right)^{(k-1)/2}.
\]
This subsequence by itself refutes source Eq(5) for k≥3. All n extension: part sizes m_i=n/k+O(1), Q=A/(qn) has row/column deviations O(1/n), L² O(n^-1/2), and sum Q=n+O(1/n), since ∑ m_i²=n²/k+O(1). The block Q on orthonormal part-indicator basis has entries √(m_i m_j)/(qn) for i≠j, zero otherwise and vanishes on within-part-zero subspace. Therefore the block of Q−J converges to the same finite matrix eigenvalues 0 and −1/(k−1) (J block entries √(m_i m_j)/n). DW scaling gives D−Q Frobenius o(1), op o(1), both D−J and Q−J trace −1, trace-log comparisons on the fixed op gap yield their determinant ratios differ by 1+o(1). More explicitly, trace(B−C)=0 and for r≥2, |tr(B^r−C^r)|≤r ρ'^{r−2} (||B||F+||C||F)||B−C||F by telescoping cyclic products, with uniform ρ'<1. The squared-matrix determinant similarly follows from trace-norm bound on B^TB−C^TC. Scaling z=∑x+∑y satisfies sum Q=n−z+O(1/n) by squared norms O(1/n); hence z=o(1) and cyc(Q)=exp(o(1))cyc(D). This proves (T) across all n.

Independent exact finite check for k=3: count cyclic color words of length 3m with m occurrences of each of 3 colors and no equal neighboring including wrap. Start first symbol 0, use integer DP state (a,b,c,last), advance other color respecting cap m, sum end last≠0, multiply by 3 choices first. Multiply resulting W by (m!)³ for labeled permutations, divide by 2n to obtain Hamiltonian cycles, so H/E=W (m!)³ 3^(3m)/[(3m)!2^(3m)]. Exact BigInt integer divisions to 8 decimal truncation yield m5:3.00664501, m10:3.00157022, m20:3.00038141, m30:3.00016787, m50:3.00005996, supporting limit exactly 3. These are exact finite checks, not proof of limit. For k=2, n even, H= (n/2)! (n/2−1)!/2 gives H/E(n,1/2)∼√(2π n), consistent with source's √n lower construction. Odd cycle impossible in bipartite graph, but source almost-bipartite constructions unaffected.

The cited source [27] is N.V. Smirnov, O.V. Sarmanov, V.K. Zakharov, 1966, *A local limit theorem for the number of transitions in a Markov chain and its applications*, Dokl. Akad. Nauk SSSR167(6),1238–1241, direct mathnet bibliographic https://www.mathnet.ru/php/archive.phtml?jrnid=dan&option_lang=rus&paperid=32234&wshow=paper. Its full scan has not been inspected. It is credited as original local-limit prior; do not attribute a specific erroneous equation to it. The error analyzed here is specifically in Yuster's two checked texts' Eq(5), not necessarily in [27]. Exact DW Prop5.1 proves the corrected equation independently. For heuristic context the random color chain with transition uniform on other k−1 colors is aperiodic for k≥3, so balanced occupation probability is n^−(k−1)/2, which cancels multinomial denominator scale; bipartite k=2 is periodic and has occupation counts exactly balanced, creating √n. We do not use this heuristic in proof.

## 4. Prior and claims

Author's current publication page links the manuscript with Eq(5), Theorem1.3 and explicit admissibility intact. Publisher DOI landing and metadata confirmed but primary full PDF not accessible. A subsequent priority check on December 31, 2026 located the earlier Henry Chan Jung, [*Above half density, the Hamilton cycle bonus stays bounded*](https://www.transoperability.com/research/455/), public edition December 12, 2026, [DOI 10.5281/zenodo.25083104](https://doi.org/10.5281/zenodo.25083104). Its accessible abstract directly includes unrestricted boundedness for p>1/2 and the correction to Yuster's lower bound; it also reports sharp unrestricted limsup 3/e at p=2/3 and two half-set regimes at lower densities. The full PDF was unavailable, so detailed proof and exact lower-density scope were not compared. This manuscript preserves an independent transfer proof, not a first proof or first correction. Divoux–Wang general matrix formula is required and establishes the Turán correction as a direct corollary, so no novelty claim for that enumeration itself. The degree concentration, automatic complement spectral gap and exceptional-vertex density cancellation explain our transfer. No claims about exact maximum constant, unrestricted critical density one half, or hypergraphs.
