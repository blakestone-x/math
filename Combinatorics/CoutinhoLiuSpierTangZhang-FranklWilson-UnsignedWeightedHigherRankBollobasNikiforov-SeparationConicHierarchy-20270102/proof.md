# The higher-rank weighted Bollobás–Nikiforov extension fails for unsigned matrices: an exponential conic separation

Blake Stone and Fathom Research, January 2, 2027.

## 1. Exact source distinction and statement

In 2024 Elphick, Linz and Wocjan [ELW], *Two conjectured strengthenings of Turán's theorem*, Linear Algebra Appl. 684 (2024), 23–36, DOI 10.1016/j.laa.2023.12.010, arXiv:2101.05229v3, https://arxiv.org/pdf/2101.05229v3, Conjecture 2, proposed that for every nonempty simple graph G with clique number \(\omega\), the sum of squares of its largest \(\min(\omega,n^+)\) positive adjacency eigenvalues is at most \(2|E|(1-1/\omega)\). Here \(n^+\) is the number of positive eigenvalues.

The recent proof of the original two-eigenvalue Bollobás–Nikiforov conjecture by Coutinho, Liu, Spier, Tang and Zhang [CLSTZ], actual primary repository https://github.com/shengtongz/BN, README theorem "Weighted spectral inequality", and source manuscript https://github.com/shengtongz/BN/blob/main/docs/sol.tex, establishes the stronger weighted inequality
\[
 \sum_{i=1}^{2}(\lambda_i(W)_+)^2
 \le (1-1/\omega(G))\|W\|_F^2                         \tag{1}
\]
for every symmetric entrywise nonnegative zero-diagonal matrix W supported on the edges of G, where eigenvalues are ordered decreasingly and missing positive terms contribute zero. The same repository explicitly distinguishes the ELW higher-eigenvalue conjecture, which it does not address. The proof uses a rank-two positive Gram inequality and resolves Coutinho–Spier–Zhang [CSZ], *Conic programming to understand sums of squares of eigenvalues of graphs*, arXiv:2411.08184v1, https://arxiv.org/pdf/2411.08184v1, Conjectures 2 and 3. We credit [CLSTZ] for the rank-two result and its reported Lean formalization.

We show that the natural attempt to extend the **weighted** theorem (1) to the ELW range of ranks is impossible, even though the weights are nonnegative real numbers and the underlying graph is simple. We do not assert that ELW proposed this weighted extension, and our counterexamples are not counterexamples to their actual unweighted conjecture. This is a structural obstruction to extending the weighted rank-two proof architecture without additional use of the zero-one adjacency assumption.

Define for an edge-containing graph G and an integer \(r\ge1\)
\[
 \beta_r^+(G)=\sup_W
  \frac{\sum_{i=1}^r(\lambda_i(W)_+)^2}{\|W\|_F^2},       \tag{2}
\]
where the supremum is over nonzero real symmetric entrywise nonnegative matrices with zero diagonal and support contained in \(E(G)\). We distinguish this unsigned parameter from the signed, Hermitian and other generalizations recently investigated in AIRR papers ARR-2026-5Q25RX68VD801954 and ARR-2026-7B03VRC46Q9428DW, which allow negative or nonreal weights and whose rank-two counterexamples therefore do not apply here.

**Theorem 1.** There is an explicit infinite family of finite simple graphs \(G_p\), indexed by sufficiently large primes p, and nonzero nonnegative rational weighted adjacencies \(W_p\), with exactly \(r_p=\binom{4p}{2}\) positive eigenvalues, such that \(r_p\le\omega(G_p)\) and
\[
 \frac{\sum_{\lambda_i(W_p)>0}\lambda_i(W_p)^2}{\|W_p\|_F^2}
   > 1-\frac1{\omega(G_p)}.                            \tag{3}
\]
The normalized deficit is exponentially smaller than the clique-number deficit:
\[
 \frac{1}{1-\beta_{r_p}^+(G_p)}
       \ \ge\ \exp\bigl(c\sqrt{r_p}\bigr)\,\omega(G_p)    \tag{4}
\]
for some absolute \(c>0\) and all sufficiently large primes. The matrices have just three positive eigenvalues counted without multiplicity and one negative eigenvalue, with explicit multiplicities. Multiplying the weights by \(p^2\) makes every edge weight an integer without changing (3).

The constant-weight construction gives a fully explicit failed weighted extension at p=11, where \(r_p=946\), and all truncation ranks \(r\ge946\). Section 7 uses an antipodal parity cube at the odd prime power p=9 to strengthen this: for every integer \(r\ge631\), some graph with \(\omega(G)\ge r\) violates \(\beta_r^+(G)\le1-1/\omega(G)\). We do not claim that 631 is the smallest rank of any unsigned counterexample.

**Conic consequence.** The analogous rank-r positive Gram inequality suggested by [CLSTZ],
\[
 \sum_{i,j:\,ij\in E(G)}(X_{ij})_+^2
    \le(1-1/\omega(G))\|X\|_F^2
 \quad (X\succeq0,\ \operatorname{rank}X\le r\le\omega(G)),      \tag{5}
\]
also fails for these graphs and ranks. Indeed their witnesses can be chosen entrywise nonnegative everywhere, including nonedges. Their diagonal/nonedge normalized Gram ratio divided by \(\omega(G_p)\) grows exponentially in \(\sqrt{r_p}\). Thus neither negative Gram entries nor signed adjacency weights are responsible for the obstruction. Equation (5) is exactly the higher-rank version of the rank-two Gram inequality in the [CLSTZ] README; no claim is made that their authors conjectured it.

## 2. Frankl–Wilson graph and exact clique bounds

Fix an odd prime p; write
\[
 d=4p,\qquad k=2p-1,\qquad N=\binom dk,\qquad a=p-1.
\]
Let vertices be all k-subsets S of \([d]\). Join distinct S,T precisely if \(|S\cap T|\ne a\). This is the classical forbidden-intersection graph of the Frankl–Wilson type. Define
\[
 L_p=\binom{3p}{p-1},\qquad U_p=\binom{4p}{p-1}.          \tag{6}
\]
Then
\[
                 L_p\le \omega(G_p)\le U_p.              \tag{7}
\]

The lower bound follows by choosing all k-subsets containing a fixed p-subset. Any two then have intersection at least p, strictly larger than a. The family has \(\binom{d-p}{k-p}=L_p\) members.

The upper bound is directly the modular Frankl–Wilson intersection theorem, Peter Frankl and Richard M. Wilson [FW], *Intersection theorems with geometric consequences*, Combinatorica 1 (1981), 357–368, DOI 10.1007/BF02579457, actual primary scan https://www.cs.umd.edu/~gasarch/TOPICS/CRT/FW.pdf, opening theorem. For distinct members of a clique, the intersection is in \(\{0,\ldots,2p-2\}\setminus\{p-1\}\), hence never congruent to \(k=p-1\pmod p\). The allowed residues are the remaining p−1 classes. The theorem therefore gives \(\binom d{p-1}\).

For self-contained verification of this special FW case, for each clique member S use the polynomial on Boolean characteristic vectors
\[
 f_S(x)=1-\Big(\sum_{i\in S}x_i-(p-1)\Big)^{p-1}
 \quad\text{over }\mathbb F_p .
\]
Its value is one at \(x=1_S\) and zero at \(x=1_T\) for every other clique member T, by Fermat's little theorem. Multilinear reduction makes its degree at most p−1. On all weight-k Boolean vectors, whenever \(|J|<p-1\),
\[
 x_J =\frac{1}{k-|J|}
       \sum_{i\notin J}x_{J\cup\{i\}},\qquad x_J=\prod_{j\in J}x_j.
\]
The denominator is nonzero modulo p because \(k\equiv p-1\) and \(0\le |J|\le p-2\). Iterating expresses all the polynomial restrictions as combinations of the \(\binom d{p-1}\) monomials of degree exactly p−1. Evaluation on the clique shows the f_S restrictions are linearly independent, proving (7). Both the forbidden-intersection construction and its clique bound are classical FW antecedents; the new use is the unsigned spectral and Gram obstruction below.

## 3. Squared sign-vector Gram and exact spectrum

For each S put \(v_S\in\mathbb R^d\), with coordinate +1 if in S and −1 otherwise, divided by \(\sqrt d\). Then \(\|v_S\|=1\), and for \(j=|S\cap T|\) we have
\[
 \langle v_S,v_T\rangle=1-\frac{4(k-j)}d
 =\frac{j-(p-1)}p .
\]
Thus the matrix
\[
 X_{ST}=\langle v_S,v_T\rangle^2
        =\frac{(j-a)^2}{p^2},\qquad W=X-I_N              \tag{8}
\]
is the Gram matrix of \(v_S\otimes v_S\), hence PSD and everywhere nonnegative, and has diagonal one. Its offdiagonal support is exactly \(G_p\). Therefore W is an unsigned nonnegative weighted adjacency with zero diagonal. Notice that its weights are rational and that \(p^2W\) is integral. Although the underlying vectors have signs, **all the edge weights** in (8) are nonnegative.

For complete spectral verification, let \(M_t\) be the real inclusion matrix whose rows are the k-subsets and columns are the t-subsets, with entry one if the column subset is contained in the row subset. Since \((M_t M_t^\top)_{ST}=\binom{|S\cap T|}{t}\), we have
\[
 X=\frac{2M_2M_2^\top+(3-2p)M_1M_1^\top+a^2 J_N}{p^2}.   \tag{9}
\]
This identity follows by expanding \((j-a)^2=2\binom j2+(3-2p)j+a^2\).

We derive the eigenvalues with elementary inclusion-matrix counting. Denote by \(V_t\) the column space of \(M_t\); \(V_0=\mathbb R\mathbf 1\). Then \(V_0\subset V_1\subset V_2\), because \(\sum_i 1_{\{i\in S\}}=k\) and \(\sum_{j\ne i}1_{\{\{i,j\}\subset S\}}=(k-1)1_{\{i\in S\}}\). The columns of \(M_1\) are independent: a zero linear combination on all k-sets, compared on sets differing by exchanging i and j, gives equal coefficients, and their common value is zero. Likewise the \(\binom d2\) columns of \(M_2\) are independent. In fact, if the coefficient sum \(\sum_{\{i,j\}\subset S}c_{ij}\) is zero on every k-set, compare the two k-sets \(T\cup\{i\},T\cup\{j\}\) for any (k−1)-set T avoiding i,j. It follows that all sums of k−1 distinct coordinates of the vector \((c_{it}-c_{jt})_{t\notin\{i,j\}}\) vanish. As \(1\le k-1<d-2\), exchanging one coordinate gives all its coordinates equal, hence all zero. This holds for every i,j, so all coefficients \(c_{ij}\) are equal and their common value must vanish. Consequently the orthogonal spaces
\[
 H_0=V_0,\quad H_1=V_1\ominus V_0,\quad
 H_2=V_2\ominus V_1,\quad H_\perp=V_2^\perp
\]
have dimensions \(1,d-1,\binom d2-d,N-\binom d2\).

Each \(M_t M_t^\top\) acts on \(H_0\) by \(\binom kt\binom{d-t}{k-t}\), the common row sum. On \(H_1\), every vector is \(g(S)=\sum_{i\in S}b_i\) with \(\sum_i b_i=0\). Direct counting gives
\[
 (M_1^\top g)_i=\binom{d-2}{k-1}b_i,\quad
 (M_2^\top g)_{ij}=\binom{d-3}{k-2}(b_i+b_j).
\]
Applying the corresponding \(M_t\) then gives eigenvalues \(\binom{d-2}{k-1}\) and \((k-1)\binom{d-3}{k-2}\) on \(H_1\).

Every vector in \(H_2\) is of the form \(g(S)=\sum_{\{i,j\}\subset S}c_{ij}\) with edge coefficient array satisfying \(\sum_{j\ne i}c_{ij}=0\) for all i. Indeed these coefficient constraints have rank d, because the only relation between the star-sum functionals would give \(b_i+b_j=0\) for every pair and hence all \(b_i=0\). They imply total coefficient sum zero and \(\langle g,M_1 e_i\rangle=0\) by splitting the coefficient count into pairs incident and not incident with i. The dimension \(\binom d2-d\) and injectivity of \(M_2\) prove this spans \(H_2\). For a fixed pair e, the total coefficients of pairs meeting e in exactly one vertex is \(-2c_e\), and of disjoint pairs is \(c_e\). Therefore
\[
 (M_2^\top g)_e
 =c_e\Big[\binom{d-2}{k-2}
       -2\binom{d-3}{k-3}+\binom{d-4}{k-4}\Big]
 =c_e\binom{d-4}{k-2}.
\]
Thus \(M_2M_2^\top\) acts by \(\binom{d-4}{k-2}\) on \(H_2\). Both \(M_1 M_1^\top\) and \(J_N\) vanish there. All the terms in (9) vanish on \(H_\perp\).

Substituting \(k=2p-1,d=4p\) in (9) gives the following complete spectrum of X:
\[
\begin{array}{c|c}
 \text{eigenvalue}&\text{multiplicity}\\ \hline
 x_0=\big[2\binom k2\binom{d-2}{k-2}
       +(3-2p)k\binom{d-1}{k-1}+a^2N\big]/p^2 &1\\
 x_1=\binom{d-2}{k-1}/[p^2(2p-1)]&d-1\\
 x_2=2\binom{d-4}{k-2}/p^2 &\binom d2-d\\
 0&N-\binom d2.
\end{array}                                                        \tag{10}
\]
For \(x_1\), the simplification uses
\[
 2(k-1)\frac{\binom{d-3}{k-2}}{\binom{d-2}{k-1}}+3-2p
 =\frac{2(2p-2)^2}{4p-2}+3-2p
 =\frac{1}{2p-1}.
\]
The constant eigenvalue is also \(\sum_T X_{ST}>0\), since the entries are nonnegative and the diagonal is one. All three displayed nonzero eigenvalues are positive. In particular the rank of X is exactly \(r_p=\binom d2\).

As p grows, \(N\sim 2^{4p}/\sqrt{2\pi p}\) by Stirling's formula (the ratio between the k=2p−1 and central binomial coefficients tends to one). Both binomial ratios in \(x_1,x_2\) to N are bounded above and below by positive absolute constants as p grows, by their fixed factorial shifts. Hence \(x_1=\Theta(N/p^3)\) and \(x_2=\Theta(N/p^2)\); the row-sum \(x_0\ge N/r_p\) follows because X has rank r_p and trace N, and its constant-row-sum nonnegative matrix eigenvalue is the spectral maximum. Thus all three exceed one for sufficiently large primes. The eigenvalues of W=X−I are \(x_0-1,x_1-1,x_2-1\) with the same multiplicities and −1 with multiplicity \(N-r_p\). This proves the exact positive-rank assertion and negative-square deficit
\[
    s^-(W)=N-r_p .                                        \tag{11}
\]

## 4. Exponential failure and a fixed explicit certificate

Since \(\operatorname{tr}X=N\) and \(\operatorname{rank}X=r_p\), Cauchy–Schwarz gives \(\|X\|_F^2\ge N^2/r_p\). Because \(W=X-I\),
\[
 \|W\|_F^2=\|X\|_F^2-N
        \ge N(N-r_p)/r_p.
\]
Together with (11) this implies
\[
 D_p:=\frac{\|W\|_F^2}{s^-(W)}\ge N/r_p.                \tag{12}
\]
Equivalently \(s^+(W)/\|W\|_F^2=1-1/D_p\). The exact failure criterion is \(D_p>\omega(G_p)\) and sufficient verifiable criterion \(D_p>U_p\).

For clarity one can compute the exact leading constant as well: for fixed S and uniform T let \(J=|S\cap T|\). This has the hypergeometric law
\[
 \Pr(J=j)=\frac{\binom kj\binom{d-k}{k-j}}{N},
 \qquad 0\le j\le k.
\]
Then
\[
 \|X\|_F^2=N^2\mathbb E[(J-a)^4]/p^4,\qquad
 D_p=\frac{N^2\mathbb E[(J-a)^4]/p^4-N}{N-r_p}.           \tag{13}
\]
The same norm is given by the exact eigenvalue formula (10). That formula implies
\[
 D_p \sim 3N/d^2 \qquad(p\to\infty).
\]
Indeed \(x_0 \sim N/d\) follows from the hypergeometric mean \(k^2/d=a+1/d\) and variance \(k^2(d-k)^2/[d^2(d-1)]\sim d/16\), since \(p=d/4\), so \(x_0=N\mathbb E[(J-a)^2]/p^2\sim N/d\). Also \(\binom{d-4}{k-2}/N\to 1/16\), so \(x_2\sim 2N/d^2\) while its multiplicity \(\binom d2-d\sim d^2/2\). The \(H_1\) contribution to the squared norm is \(O(N^2/d^5)\). Subtracting N and dividing by \(N-r_p\sim N\) yields the asserted asymptotic. None of the exponential gap arguments needs this sharper multiplicative constant.

Using natural logarithms and the binary entropy \(h(t)=-t\log t-(1-t)\log(1-t)\), Stirling gives
\[
 \log N=d\log2+O(\log d),\qquad
 \log U_p=d\,h(1/4)+O(\log d),
\]
and \(h(1/4)<\log2\). Thus from (7) and (12)
\[
 \log(D_p/\omega(G_p))
 \ge (\log2-h(1/4))d-O(\log d).                        \tag{14}
\]
In particular this exceeds \(c\sqrt{r_p}\) for some absolute \(c>0\) and all sufficiently large primes. The explicit clique L_p grows exponentially in p by Stirling, hence exceeds \(r_p\) eventually. Equations (11)–(14) prove (3) and (4), with \(D_p\le1/(1-\beta_{r_p}^+(G_p))\) interpreted also when the supremum is one.

Here is a small-parameter symbolic finite certificate, so that the construction does not rely solely on asymptotics. At p=11 the exact quantities are
\[
\begin{gathered}
 d=44,\quad k=21,\quad N=2012616400080,\quad r_p=946,\\
 L_p=92561040,\qquad U_p=2481256778,\\
 x_0=\frac{5641070174220}{121},\quad
 x_1=\frac{24466267020}{121},\quad
 x_2=\frac{23869528800}{11},\\
 D_p=\frac{99399099037724550724920}{31148749154039},\\
 D_p-U_p=\frac{22111054073043515898578}{31148749154039}>0 .
\end{gathered}                                                        \tag{15}
\]
All three x values exceed one, \(L_p\ge r_p\), and the last exact rational inequality proves (3) without knowing the exact clique number. Although N is large, the graph and weights are explicit and the verification uses only small binomial and rational arithmetic, not graph enumeration.

To obtain the stated every-rank assertion, first note that (12) is eventually enough. We give an elementary uniform verification for all primes p≥13, so there are no gaps in selecting rank intervals. We use the simple bound
\[
 \frac{N}{U_p}
 = \frac{\binom{4p}{2p-1}}{\binom{4p}{p-1}}
 =\prod_{j=p}^{2p-1}\frac{4p-j+1}{j}.
\]
Each factor is greater than one. Direct binomial arithmetic at p=13 gives \(N>r_p U_p\). To see the inequality propagates through all integer p≥13, write
\[
 Q(p)=\frac{\binom{4p}{2p-1}}{\binom{4p}{p-1}}
      =\frac{(p-1)!(3p+1)!}{(2p-1)!(2p+1)!}.
\]
Its ratio on consecutive integers is
\[
 \frac{Q(p+1)}{Q(p)}
   =\frac{p(3p+2)(3p+3)(3p+4)}{(2p)(2p+1)(2p+2)(2p+3)}
   =\frac{(3p+2)(3p+3)(3p+4)}
           {2(2p+1)(2p+2)(2p+3)}.
\]
For p≥13 each factor \((3p+j)/(2p+j-1)\), j=2,3,4, exceeds \(7/5\) (indeed \(p>3\) suffices), so \(Q(p+1)/Q(p)>(7/5)^3/2=343/250>1.37\). The rank ratio \(r_{p+1}/r_p = (4p+4)(4p+3)/[(4p)(4p-1)]<1.18\) for p≥13, by monotonicity of the factors. At p=13 the exact inequality \(N>r_p U_p\) is readily verified by the accompanying certificate. Hence \(N/r_p>U_p\) for every p≥13. Both \(x_1,x_2\) exceed one for all these p: e.g. \(\binom{d-2}{k-1}\ge\binom{d-2}{3}\) for p≥13 by unimodality, and \(\binom{4p-2}{3} > p^2(2p-1)\) by direct expansion; likewise \(\binom{d-4}{k-2}\ge\binom{d-4}{3}>p^2\). Also the clique lower bound \(L_p\ge\binom{3p}{4}\) for p≥5 is immediate by unimodality, and for p≥11 this last binomial exceeds \(\binom{8p}{2}\) (its four factors are at least \(3p-3\), so the growth is at least quartic). Thus \(L_p\) exceeds \(r_q=\binom{4q}{2}\) for every next prime q<2p by Bertrand's postulate. In particular the intervals of allowable positive-rank truncation
\[
                   [r_p,L_p]\cap\mathbb Z
\]
over successive primes p≥11 overlap. Their left endpoints start at 946 and their right endpoints tend to infinity. For every integer r in one of these intervals, the same W_p has exactly \(r_p\le r\) positive eigenvalues and the graph has clique at least \(L_p\ge r\). The top-r positive-square sum equals \(s^+(W_p)\), so it violates the asserted clique bound. This establishes the every-rank consequence.

## 5. Consequence for the Gram hierarchy and a general transfer

For X in (8), the numerator in (5) is simply \(\|X\|_F^2-N\), since all offdiagonal entries are nonnegative and the nonedges vanish. Thus the associated clique-normalized Gram parameter obtained by maximizing \(\|X\|_F^2 / \sum_{ij\notin E} X_{ij}^2\) (diagonal included in the denominator) is at least \(\|X\|_F^2/N\ge N/r_p\). By (14) and by the explicit p=11 eigenvalues (10), this exceeds the clique number by the same exponential order. For p=11, \(\|X\|_F^2/N=\big(\|W\|_F^2+N\big)/N\); direct rational comparison with \(U_p\) is included in the checker. The rank remains exactly \(r_p\). This proves (5) fails even with X doubly nonnegative, and isolates a limitation of extending the planar Gram theorem in [CLSTZ] to higher-rank doubly nonnegative matrices. The witnesses cannot be completely positive: if X were completely positive, so would be X∘X, and the usual Motzkin–Straus inequality applied to each nonnegative rank-one summand would prove (5). This also makes the conic separation explicit.

More generally the mechanism needs no special graph beyond a unit-vector orthogonality representation. Suppose a graph G on N vertices admits real unit vectors \(u_i\in\mathbb R^d\) such that \(ij\) is a nonedge exactly when \(\langle u_i,u_j\rangle=0\). Then their squared-inner-product Gram X is doubly nonnegative of rank at most \(R=d(d+1)/2\). The nonnegative weighted adjacency W=X−I has at most R positive eigenvalues and all negative eigenvalues in [−1,0). Thus even if some positive eigenvalues of X are below one, one always has
\[
 \frac{\|W\|_F^2}{s^-(W)}
 \ge \frac{N^2/R-N}{N}=N/R-1.                          \tag{16}
\]
Here a nonzero W with trace zero necessarily has negative spectrum, so the denominator is positive. Consequently whenever \(R\le\omega(G)\) and \(N/R-1>\omega(G)\), the unsigned weighted higher-rank bound fails on this graph. The same sufficient condition for (5) follows even more directly from \(\|X\|_F^2/N\ge N/R\). This gives a reusable transfer from orthogonality/forbidden-intersection representations with a large vertex-to-clique ratio to structural obstructions for weighted spectral Turán bounds. Our specific FW slices furnish explicit finite certificates, exact spectrum and a quantified exponential scale.

## 6. Boundaries

The final inequality that fails is the natural rank extension of the *unsigned weighted* two-eigenvalue theorem (1), not that rank-two theorem. Our matrix W is not a zero-one adjacency matrix: the weights vary according to squared inner products. It therefore does **not** settle the ELW 2024 higher-eigenvalue conjecture for simple unweighted graphs. No ordinary-graph disproof, minimal failed rank, or sharp all-rank extremal constant is claimed. The underlying forbidden-intersection graph and modular clique bound are Frankl–Wilson's classical method; our contribution is the entrywise-square spectral transfer, exact spectrum, and the exponential weighted/conic separation in the conjectural ELW rank range.

Current source gate: actual [CLSTZ] primary README explicitly proves the weighted two-positive-eigenvalue inequality and rank-two Gram theorem while leaving the ELW higher-eigenvalue bound untouched; actual [CSZ] pp.28–29 describes its rank-two conic conjecture and weighted reformulation; [FW] original 1981 abstract and theorem checked directly. Own complete canonical tree 13bc15db483a23bbec73d48519a1c0b6c27356a4 was searched for Bollobas–Nikiforov, Coutinho–Spier, Frankl–Wilson and orthogonality-graph aliases; only unrelated Fejes–Tóth line orthogonality files were found. Fresh January 2, 2027, 10:59 UTC raw WRS 14,045 and AIRR 5,373 records checked; actual AIRR abstracts 4AKG..., 56NFH..., 5EH..., 7B03..., and 5Q25... examined, with signed/complex/nonabelian counterexamples or a distinct fixed-rank upper theorem, not the unsigned weighted higher-rank obstruction. Core mathematical proof independently reconstructed by root, prior and comb reviewers, who each found no gap. No Lean verification claim or external review.
## 7. Smaller exact rank 631 via the antipodal parity cube

A second explicit family yields a smaller certified failed rank. This uses the classical orthogonality graph in dimension \(d=4p\), where \(p\) is an odd prime power. Its exact independence-number theorem is due to Peter Frankl (Combinatorica 6 (1986), 279–285), as explicitly recalled in the primary Ihringer–Tanaka paper *The independence number of the orthogonality graph in dimension \(2^k\)*, arXiv:1901.04860, https://arxiv.org/abs/1901.04860, and Combinatorica 39 (2019), 1425–1428, DOI 10.1007/s00493-019-4134-9. The orthogonality graph and its clique/independence bound are not new. We include a direct proof for the parity-restricted antipodal model.

Write \(p=\ell^a\) for an odd prime \(\ell\), and take the elementary abelian group
\[
 H=\{x\in\{-1,1\}^{d}:x_1=1,\ \prod_{i=1}^d x_i=1\},
 \qquad N=|H|=2^{d-2}.
\]
Use the simple graph with an edge between distinct x and y if their Hamming distance \(D(x,y)\ne 2p\), equivalently if \(x\cdot y\ne0\). Its clique number is
\[
 U=\sum_{j=0}^{p-1}\binom{d-1}{j}.
 \tag{17}
\]
For the upper bound, fix y and let \(b_i(x)\) be the Boolean mismatch bit of \(x_i\) and \(y_i\) for \(i=2,\ldots,d\). Thus \(D=\sum b_i\). Over \(\mathbb F_\ell\), consider the multilinear polynomial of degree at most \(p-1\)
\[
 f_y(x)=\sum_{j=0}^{p-1}(-1)^{p-1-j}
                \sum_{\substack{J\subseteq\{2,\ldots,d\}\\|J|=j}}
                    \prod_{i\in J} b_i(x)
       =\binom{D-1}{p-1}\pmod\ell .
 \tag{18}
\]
The equality is the elementary generalized binomial identity \(\binom{D-1}{h}=\sum_{j=0}^{h}(-1)^{h-j}\binom Dj\), valid also at D=0, by the coefficient of \(z^h\) in \((1+z)^D/(1+z)\). If D=0 the value is one because \(p-1\) is even. For D>0, Lucas's theorem gives value one precisely when D is divisible by p, and zero otherwise: the base-\(\ell\) low \(a\) digits of D−1 must all equal \(\ell-1\). Since the distance is even (both vertices have even sign parity) and at most \(d-2\) (the first bit is fixed), the only positive divisible distance is \(2p\). Thus the f_y evaluated on any clique give the identity matrix. The functions \(b_i\) equal either the i-th coordinate bit or one minus it, so all these polynomials lie in the same degree-\((p-1)\) multilinear space of dimension U. This proves the upper bound in (17).

For the matching lower bound, start with all sign vectors on the last \(d-1\) coordinates having at most \(p-1\) negative signs. For each such vector, append a first sign chosen to make its full parity even. The distance between any two of the resulting full vectors is at most \(2(p-1)+1<2p\). Next if their first sign is −1, replace all signs by their negatives. The output lies in H. These replacements are bijective on the chosen family: no two initially selected vectors are antipodal because their mutual distance is <2p. Negating one vector replaces D by d−D and does not change whether the distance equals 2p. Thus the outputs are a clique of exactly U vertices. This gives (17) and independently reconstructs its special classical case.

The Gram matrix \(X_{xy}=(x\cdot y/d)^2\) is PSD, entrywise nonnegative, diagonal one, and has zeros exactly on nonedges. Expand
\[
 X_{xy}=\frac1d+
        \frac{2}{d^2}\sum_{1\le i<j\le d}(x_i x_j)(y_i y_j).
 \tag{19}
\]
The functions \(\chi_{ij}(x)=x_ix_j\) are distinct nontrivial characters of H for \(d\ge12\). Indeed on sign group coordinates 2 through d the sole character relation is the product of all \(d-1\) signs being one. A pair involving index 1 represents a singleton among these coordinates; every other pair a two-element subset. No two distinct such subsets have symmetric difference empty or the full set of \(d-1>4\) coordinates. Orthogonality of characters follows by pairing a sum with its translate by an element on which the nontrivial quotient character is −1. Formula (19) therefore gives the entire nonzero spectrum of X:
\[
 x_0=N/d\quad(1),\qquad x_2=2N/d^2\quad\left(\binom d2\right),\qquad
 R=1+\binom d2.
 \tag{20}
\]
In particular, when \(x_2>1\), \(W=X-I_N\) has precisely R positive eigenvalues and \(N-R\) negative eigenvalues, the latter all −1. Its effective dimension is
\[
 D=\frac{x_0^2+\binom d2 x_2^2-N}{N-R}.
 \tag{21}
\]

For \(p=9=3^2\), all these comparisons can be made in integers and fractions:
\[
 \begin{gathered}
 d=36,\quad N=17179869184,\quad R=631,\quad \omega(G)=U=32267668,\\
 x_0=4294967296/9,\qquad x_2=2147483648/81,\\
 D=488838705429178482688/12524124175137,\\
 D-U=84714424555083912172/12524124175137>0 .
 \end{gathered} \tag{22}
\]
Both nonzero eigenvalues of X exceed one. Also \(\|X\|_F^2/N>U\) by exact rational comparison, so the same X violates (5). All weights of W are nonnegative rational, and multiplying by \(d^2\) makes them integers. Thus this graph is an unsigned weighted and doubly nonnegative Gram counterexample for every truncation rank from 631 through its clique number 32,267,668. Together with the interval argument of §4, we obtain the strengthened conclusion: **every integer truncation rank \(r\ge631\) has an explicit counterexample with \(\omega(G)\ge r\)**. We make no claim about the least possible failed rank or the literal ordinary zero-one ELW conjecture.

This additional verification uses the classical Frankl prime-power orthogonality result, reproduced explicitly by (18), and the elementary character spectrum (19). The new point is the weighted-square spectral transfer and the exact failed rank. The accompanying pure integer/rational checker verifies (22) and the strict Gram comparison without constructing the huge matrices.
Final freeze: Section 7 independently reconstructed by prior and comb reviewers (no gap). The portable checker `UnsignedWeightedBN-FranklWilsonExactCertificate-20270102.py` (1,533 bytes) was run with Python and returned PASS for the constant-weight p=11 spectral identities and both violations, p=13 interval base, and all 37 modular distance values and exact antipodal parity cube p=9 rank-631 spectral/Gram comparisons. Both proof stages retain the ordinary unweighted ELW conjecture as unresolved.
