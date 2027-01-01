# Vu's stubborn-matrix conjecture from the new random-span and normal-concentration theorems

Blake Stone — January 1, 2027

## Abstract

Using two recent preprint theorems as stated, we resolve Van Vu's stubborn-matrix conjecture (2020): with probability tending to one, every one of the \(2^n\) diagonal sign replacements of an iid random sign matrix is nonsingular. In fact the failure probability is \(O_A(n^{-A})\) for every fixed \(A>0\), and the conclusion still holds with any prescribed fixed number of *additional adversarial sign changes anywhere off the diagonal*. The new connection is between two recent preprints: Xie's theorem that the span of \(n-1\) independent random sign vectors contains no additional cube vertices with superpolynomially high probability, and Hu–Song–Wu's near-optimal concentration bound for a random normal at the exponentially small scale. Their intersection gives a sharper iid singularity estimate: the probability of singularity without an equal/opposite pair of rows or columns is \(O_A(n^{-A}2^{-n})\), improving the polynomial-factor remainder in the recent ordinary singularity theorem. Averaging the shared diagonal completion count then suffices to establish local resilience. We explicitly use the cited new preprint results as inputs; we do not reprove or claim independent verification of their deep constituent theorems. The implication and all subsequent elementary counting arguments are proved here.

## 1. Statement

Let \(A_n\) be an \(n\times n\) matrix with independent uniform entries in \(\{-1,1\}\). Call it *stubborn* when every matrix obtained by replacing its diagonal entries by arbitrary signs is nonsingular. This is exactly Vu [V, Conjecture 11.6, printed p.17 of arXiv:2005.02797; published p.195], and is stated as Open Problems in Numerical Linear Algebra MD-10 (December 30, 2026) and MathDB 346404. Let \(D\) denote the ordinary elementary singularity event that some pair of full rows or columns is equal or opposite. In this sign model zero rows or columns are impossible.

**Theorem 1 (sharper ordinary remainder).** For every fixed \(a>0\), for all sufficiently large \(n\),
\[
 \Pr(A_n\text{ singular and }D^c)
                  \le C_a n^{-a}2^{-n}.                     \tag{1}
\]
Consequently
\[
 \Pr(A_n\text{ singular})=2n(n-1)2^{-n}
                          +O_a(n^{-a}2^{-n}) .              \tag{2}
\]

**Theorem 2 (full stubbornness, with fixed extra edits).** Independently sample the off-diagonal entries \(O=(O_{ij})_{i\ne j}\) as uniform signs. For any fixed nonnegative integer \(k\) and any fixed \(a>0\), the probability is \(1-O_{a,k}(n^{-a})\) that every matrix with these off-diagonal entries, except for at most \(k\) arbitrary off-diagonal sign flips, and with *arbitrary* diagonal signs, is nonsingular.

For \(k=0\) Theorem 2 proves Vu's conjecture in its literal model. The quantified extra edits are chosen adversarially after observing the matrix, not prespecified locations. We keep \(k\) fixed as \(n\) grows. This is not the different general rank-resilience conjecture allowing a number of arbitrary flips of order \(n\) across the entire matrix.

The inputs for these results are Xie [X, arXiv:2609.29756v2, Theorems 3 and 7 and Remark 4] and Hu–Song–Wu [HSW, arXiv:2609.39463v2, Lemmas 5.1, 5.3 and the exhibited normal estimate in their proof of Theorem 1.1]. Both are recent preprints, dated November 20 and October 16, 2026, respectively. Our theorem is a consequence of those precisely stated results, with no independent proof claim for the inputs themselves. In particular this resolves an older question using two newly available tools, rather than claiming to have proved the ordinary iid singularity theorem anew.

## 2. Exact new inputs

### 2.1 Xie's span theorem and rectangular dependence theorem

Let \(v_1,\ldots,v_r\) be independent uniform sign vectors in \(\{-1,1\}^n\). Xie [X, Theorem 3, numbered printed p.3] states that for all \(1\le r\le n-1\), with probability at least \(1-Cn^{-99}\) they are linearly independent and
\[
        \operatorname{span}_{\mathbb R}(v_1,\ldots,v_r)
                              \cap\{-1,1\}^n
                        =\{\pm v_1,\ldots,\pm v_r\}.         \tag{3}
\]
Remark 4 immediately following the theorem explicitly states that the exponent 99 can be replaced by any fixed positive exponent \(b\), with the implicit constant depending on \(b\). We use precisely the endpoint \(r=n-1\); in particular the statement is not just for subspaces of codimension bounded away from one. This recent random-span theorem confirms a weaker form of the Kalai–Linial–Odlyzko conjecture, and is fully credited.

Xie's Theorem 7, printed p.5, gives the separate rectangular probability formula
\[
 \Pr(v_1,\ldots,v_r\text{ linearly dependent})
    =2\binom r2\,2^{-n}+O(2^{-n}e^{-c n}),\qquad1\le r\le n-1,    \tag{4}
\]
for an absolute \(c>0\). The leading term is the sum of the probabilities of vectors coinciding up to sign. Distinct pair constraints have intersection probability at most \(2^{-2n}\) unless inconsistent, by two independent equalities in every coordinate. A Bonferroni lower bound on their union, followed by subtraction from (4), gives in particular
\[
 \Pr(v_1,\ldots,v_{n-1}\text{ dependent but no proportional pair})
                             \le C2^{-n}e^{-c'n}             \tag{5}
\]
for some \(c'>0\); the \(O(n^42^{-2n})\) Bonferroni error is absorbed by reducing \(c'\). We use (4) only with \(r=n-1\).

### 2.2 Hu–Song–Wu's compressibility and random normal estimates

Let \(\xi\) be iid uniform signs as a vector in \(\mathbb R^n\), and let
\(\mathcal L(\langle\xi,x\rangle,u)=\sup_{a\in\mathbb R}\Pr(|\langle\xi,x\rangle-a|\le u)\).
For fixed constants \(\delta_0,\nu_0\in(0,1)\) let \(\operatorname{Comp}(\delta_0,\nu_0)\) consist of unit vectors within Euclidean distance \(\nu_0\) of a vector supported on at most \(\delta_0 n\) coordinates, with \(\operatorname{Incomp}\) its complement.

The actual Lemma 5.1, equation (5.1), pp.38–39 of [HSW] supplies absolute \(\delta_0,\nu_0,\eta_0>0\) such that, for iid square \(A_n\), all large \(n\), and \(0\le t\le1\),
\[
 \Pr\left(\inf_{x\in\operatorname{Comp}}\|A_nx\|_2\le t\right)
 \le n(n-1)2^{-n}+(t+2^{-n})e^{-\eta_0n}.                  \tag{6}
\]
Here \(n(n-1)2^{-n}\) is exactly half their elementary-event sum \(a_n(S)\) for \(S=\{-1,1\}\). We only use \(t=0\). A column pair equal/opposite is witnessed by a two-sparse unit kernel vector, hence is included in the event on the left when \(n\) is large. These column-pair event probabilities sum to \(n(n-1)2^{-n}\); pair intersections are \(O(2^{-2n})\), so their union probability is at least \(n(n-1)2^{-n}-O(n^4 2^{-2n})\). Subtracting this latter lower bound from (6) shows
\[
 \Pr(\exists x\in\operatorname{Comp}:A_nx=0,\ 
                    \text{no equal/opposite column pair})
                           \le C2^{-n}e^{-c_0n}              \tag{7}
\]
for some absolute \(c_0>0\). No additive elementary contribution remains. This is why the compressible estimate, rather than an unconditional bound on singularity, applies here.

Next let \(B\) be the first \(n-1\) rows of \(A_n\), viewed as an independent \((n-1)\times n\) sign matrix, and select any unit normal \(x(B)\in\ker B\) measurably from \(B\) alone. Such a choice is always possible, e.g. normalize the projection of the first standard basis vector having nonzero projection onto its nullspace. On rank \(n-1\) matrices the choice is unique up to overall sign and therefore has the intrinsic concentration of the hyperplane.

For a constant \(L\ge1\), take HSW's scale
\[
 t_n=(n+1)^2 2^{-n},\qquad
 \tau(x)=\sup\{u\in(0,1]:\mathcal L(\langle\xi,x\rangle,u)>Lu\}.
\]
In their proof choose \(\varepsilon=1/2\) and \(D=1+\varepsilon=3/2\). We use the weaker threshold \(t_n\) displayed above, which is larger than their threshold \((n+1)^{3/2}2^{-n}\). Their Lemma 5.3, (5.2), pp.40–41, gives for incompressible \(x\)
\[
 \mathcal L(\langle\xi,x\rangle,u)\le Lu\quad (u\ge\tau(x)).
                                                                  \tag{8}
\]
In the actual proof of Theorem 1.1, pp.42–43, HSW first bound the event that a measurable unit normal \(Y_j\) orthogonal to the other \(n-1\) columns is both incompressible and has \(\tau(Y_j)>t_n\) by \(q^{-2n}\), for \(q=|S|\). Transpose the iid matrix to interpret their exposed columns as our first \(n-1\) rows. We obtain the exact bound
\[
      \Pr_B(x(B)\in\operatorname{Incomp},\
                           \tau(x(B))>t_n)\le 2^{-2n}       \tag{9}
\]
for all sufficiently large \(n\). This is their displayed estimate before (5.6), not an inference from the final least singular value distribution after conditioning on the last row. The normal is chosen before the independent last row is exposed.

For clarity, the essential proof of (9) in their paper uses the deterministic net \(\mathcal N_T\) of Lemma 5.3 at each dyadic concentration scale \(T\ge2t_n\). It has cardinality at most \(e^{-Mn}(C N_T)^n\), \(N_T\le\nu_0/T\); every net point \(y\) has centered Rademacher concentration \(\Pr(|\langle\xi,y\rangle|\le a)\le C T a/\sqrt n\) for \(a\ge\sqrt n\), and every incompressible normal at that scale rounds to a point with \(\|y-\sqrt n\,x/\tau(x)\|_\infty\le1\). With \(\|B\|\le K\sqrt n\), the rounded point has \(\|By\|\le K n\). Independence of the \(n-1\) rows gives probability at most \((C'T)^{n-1}\) for any such fixed point (the same tensorization as their proof). Multiplying by the net size leaves \(e^{-(M-C'')n}/T\). The dyadic sum is at most \(t_n^{-1}\le 2^n\), and the freely chosen constant \(M\) and standard exponentially small operator-norm tail give (9). Thus the bound is genuinely in the law of the exposed rows, as required. The adjustable constants and scale conditions are stated explicitly in [HSW, Lemma 5.3], and their proof already performs exactly this missing-one-row estimate after transposition. We use it as an existing result.

It follows at once from (8) that on the event that the chosen normal is incompressible and \(\tau(x(B))\le t_n\), its exact-atom probability is bounded by
\[
   \Pr_\xi(\langle\xi,x(B)\rangle=0)
         \le\mathcal L(\langle\xi,x(B)\rangle,t_n)
         \le L(n+1)^22^{-n}.                                \tag{10}
\]
Crucially this bound holds conditionally on \(B\) for an independent new sign row. Equations (9) and (10) tell apart a very small exceptional set of atypically concentrated hyperplanes and the typical hyperplanes with tiny atom probability.

## 3. A stronger ordinary square singularity estimate

We prove (1) using the two independent types of information about the same exposed rectangular matrix. Let \(B\) consist of the first \(n-1\) rows, \(R\in\{-1,1\}^n\) the last row, independent of \(B\). Consider a singular \(A_n\) with *no elementary row or column duplicate*. There are four possibilities to bound.

**First, the exposed rows are dependent.** In this case \(B\) has no proportional pair of rows by the assumed absence of elementary duplicates in \(A_n\). Thus (5) bounds its probability by \(C2^{-n}e^{-c'n}\). From now on suppose \(\operatorname{rank}B=n-1\), so \(\operatorname{span}(B)=x(B)^\perp\).

**Second, the normal is compressible.** Because \(A_n\) is singular and the first \(n-1\) rows have rank \(n-1\), its last row belongs to their span and \(A_n x(B)=0\). If \(x(B)\) is compressible, (7) applies, since there is no equal/opposite column pair in \(A_n\). The probability is therefore \(C2^{-n}e^{-c_0n}\).

**Third, the normal is incompressible but high-concentration.** If \(\tau(x(B))>t_n\), its probability is at most \(2^{-2n}\) by (9), regardless of the last row. Thus we may restrict to \(\operatorname{rank}B=n-1\), incompressible \(x(B)\), and \(\tau(x(B))\le t_n\).

**Fourth, the remaining case.** Since \(A_n\) is singular, the last row \(R\) is in \(\operatorname{span}(B)\). Since \(A_n\) has no elementary duplicate, \(R\) is not equal or opposite to any of the exposed rows. Hence the span of \(B\) must contain an *additional* cube vertex: the event (3) fails. Denote this additional-vertex event for full-rank \(B\) by \(F(B)\). By Xie's Theorem 3 and Remark 4,
\[
                              \Pr_B(F(B))\le C_b n^{-b}      \tag{11}
\]
for every fixed \(b>0\). Notice that \(F(B)\) depends only on the exposed rows, not on \(R\).

Conditional on any particular \(B\) of rank \(n-1\) and with the good normal inequalities in this fourth case, the probability that the independent \(R\) belongs to its span equals
\(\Pr_R(\langle R,x(B)\rangle=0)\), which is at most \(Lt_n\) by (10). If \(F(B)\) does not occur, none of these possible last rows can give a non-elementary singularity. We may consequently multiply this conditional upper bound by the probability of \(F(B)\):
\[
 \begin{split}
 &\Pr(A_n\text{ singular},D^c,\operatorname{rank}B=n-1,\
                     x(B)\in\operatorname{Incomp},\tau(x(B))\le t_n)\\
 &\qquad\le
 \mathbb E_B\left[\mathbf1_{F(B)}
   \mathbf1_{\{\operatorname{rank}B=n-1,\ x(B)\in\operatorname{Incomp},
                      \ \tau(x(B))\le t_n\}}
   \Pr_R(R\in\operatorname{span}B\mid B)\right]\\
 &\qquad\le Lt_n\,\Pr_B(F(B))
        \le C_b L(n+1)^2 n^{-b} 2^{-n}.                     \tag{12}
 \end{split}
\]
This is the main new combination. It does **not** assert independence of \(F(B)\) and the normal-concentration event; their indicator product is only bounded by \(\mathbf1_{F(B)}\). The required independence is solely of the final row from all the exposed rows, which is exact in this iid model. Nor do we condition the exposed-row law on singularity before invoking Xie.

For any desired \(a>0\), choose the fixed \(b=a+3\) in (11). Then the last expression in (12) is \(O_a(n^{-a}2^{-n})\). Adding the three previously bounded cases, all exponentially smaller than this on the \(2^{-n}\) scale, proves (1). Even Xie's explicitly displayed exponent 99, without its arbitrary-exponent remark, would suffice for Vu's original conjecture and give an error \(O(n^{-97}2^{-n})\).

Finally \(D\) is contained in the singular event, and Bonferroni gives
\(\Pr(D)=2n(n-1)2^{-n}+O(n^42^{-2n})\) by the pair intersection estimate for full rows and columns (for one row event and one column event impose their comparisons outside the cross of the two index pairs, giving two disjoint sets of at least \(n-2\) constraints). Add (1) to this identity and absorb the exponential Bonferroni error into \(O_a(n^{-a}2^{-n})\). This proves (2). We emphasize that the main leading asymptotic \((2+o(1))n^22^{-n}\) itself is exactly HSW's breakthrough; our improvement is its remainder using the other new result (3).

## 4. From iid to correlated diagonal completions

We now prove the exact stubbornness assertion, retaining correlations between all possible choices. Fix \(k\ge0\) and for an off-diagonal realization \(O\) consider all matrices \(M_O(d,S)\), where
- \(d\in\{-1,1\}^n\) is an arbitrary new diagonal pattern;
- \(S\) is an arbitrary subset of at most \(k\) off-diagonal positions, whose signs are flipped relative to \(O\).
Choices of \(d,S\) may be adversarial, depending on \(O\).

First exclude the event \(E_k\) that a row pair or a column pair is within \(k\) discrepancies of equality up to sign when compared only outside its two own indices. For each row pair \(i,j\) and fixed sign \(s=\pm1\), the numbers of discrepancies between \(O_{i\ell}\) and \(sO_{j\ell}\) on the \(n-2\) other columns is distributed as \(\operatorname{Bin}(n-2,1/2)\). The column analogue is the same. Thus for fixed \(k\) a union bound gives
\[
     \Pr(E_k)\le 4\binom n2\,2^{-(n-2)}
                              \sum_{j=0}^k\binom{n-2}{j}
                       =O_k(n^{k+2}2^{-n}).                \tag{13}
\]
If any candidate \(M_O(d,S)\) has an elementary proportional pair, then its initial partial row or column pair must have had at most \(k\) discrepancies: changing a compared entry can fix at most one comparison, the diagonal choices do not affect those comparisons, and there are at most \(k\) off-diagonal flips. Therefore \(E_k^c\) rules out elementary singularity for *every* candidate. No assumption about non-overlapping edit positions across different candidate matrices is needed.

Let \(Y_k(O)\) count all pairs \((d,S)\) for which \(M_O(d,S)\) is singular **without** an elementary duplicate (duplicates between different pairs are harmless in this counting). For each prescribed \(S\), average over a uniformly chosen \(d\) independent of iid \(O\). Flipping a fixed set \(S\) preserves the iid uniform sign law, so \(M_O(d,S)\) in this averaging is exactly distributed as \(A_n\). Even though all candidates for a fixed \(O\) share their off-diagonal entries, linearity of expectation and (1) give, for every \(b>0\),
\[
 \begin{split}
 \mathbb E_O Y_k
 &=2^n\sum_{\substack{S\subseteq \{(i,j):i\ne j\}\\|S|\le k}}
                           \Pr(A_n\text{ singular},D^c)\\
 &\le 2^n\sum_{j=0}^k\binom{n(n-1)}{j}
                                  C_b n^{-b}2^{-n}\\
 &\le C_{b,k} n^{2k-b}.                                    \tag{14}
 \end{split}
\]
Choose \(b>2k+a\). Markov's inequality then gives
\(\Pr(Y_k\ge1)=O_{a,k}(n^{-a})\). Combining with (13), all candidate matrices are nonsingular with probability \(1-O_{a,k}(n^{-a})\). This is Theorem 2. In particular when \(k=0\) it is the entire family of \(2^n\) diagonal choices of the original conjecture, not almost all choices and not merely a fixed large subcube.

The argument extends to an arbitrary fixed family of at most polynomially many off-diagonal edit masks if its union of possible masks cannot create elementary duplicates with other than a negligible probability. We only assert the uniform fixed-\(k\) model above, for which (13) explicitly proves this condition.

## 5. Relation to the preceding partial work

The earlier companion [P] derived a typical polynomial bound on the number of bad assignments and an exact rare macroscopic count law using HSW's original iid remainder. Its rare-event conclusions remain valid, while its explicit unresolved square question is now resolved by Theorem 2 using the additional Xie input. The new result sharpens even the rare law's error: for \(k=0\), (14) gives \(\mathbb E Y_0=O_a(n^{-a})\) at every fixed \(a>0\), where \(Y_0\) is the count of non-elementary bad completions. As in [P], the partial-duplicate event \(E\) has exact leading term \(8n(n-1)2^{-n}\) with Bonferroni error \(O(n^42^{-2n+8})\), and whenever one such event occurs, it yields exactly a \(2^{n-2}\)-element forced bad subcube. Consequently for each fixed \(0<\theta\le1/4\),
\[
 \Pr\bigl(Z\ge\theta2^n\bigr)=8n(n-1)2^{-n}+O_{a,\theta}(n^{-a}2^{-n}),
\]
and for fixed \(\theta>1/4\) the probability is \(O_{a,\theta}(n^{-a}2^{-n})\). Indeed the non-elementary count exceeds a fixed positive fraction of \(2^n\) with probability \(O_{a,\theta}(n^{-a}2^{-n})\) by Markov applied to this stronger expectation, and two partial duplicate events have exponentially smaller joint probability. This sharper macroscopic law is compatible with (13)–(14) and with the full high-probability stubborn conclusion. The present proof does not determine the exponentially small probability of *any* non-elementary bad completion (our arbitrary-power upper bound can be much larger than the elementary probability).

The result also makes no assertion about the same problem in the symmetric sign ensemble, where the independent-last-row argument of (12) does not apply. Nor do we claim Euclidean robustness under unrelated continuous diagonal perturbations or arbitrary many additional adversarial edits.

## References and scope

[V] Van H. Vu, *Recent progress in combinatorial random matrix theory*, Probability Surveys **18** (2021), 179–200, arXiv:2005.02797, https://arxiv.org/pdf/2005.02797 . Actual Conjecture 11.6 on printed p.17 defines stubbornness under every diagonal sign switch; the published version p.195 is the same question. The distinct rank resilience conjecture concerns arbitrary edit locations and many flips.

[X] Xinyuan Xie, *Boolean threshold functions, neuron capacity, and memory retrieval*, arXiv:2609.29756v2, November 20, 2026, https://arxiv.org/pdf/2609.29756v2 . Actual Theorem 3 and Remark 4, printed p.3, prove exactly the span statement (3) for \(r\le n-1\) with displayed exponent 99 and the explicitly allowed arbitrary fixed exponent. Actual Theorem 7, printed p.5, gives the exponentially precise rectangular dependence formula (4). These recent theorems are essential black-box inputs. We do not claim to reprove the random-span or rectangular singularity theorem. Their combination with the separate normal-concentration input is the new step in Section 3.

[HSW] Xuanang Hu, Zeyan Song, Xinglong Wu, *Sharp singularity asymptotics for discrete random matrices*, arXiv:2609.39463v2, October 16, 2026, https://arxiv.org/pdf/2609.39463v2 . Their Theorem 1.1 and Corollary 1.2 settle the leading ordinary square singularity asymptotic with error \(O_\varepsilon(n^{1+\varepsilon}2^{-n})\). We rely more specifically on Lemma 5.1 (5.1), Lemma 5.3 (5.2)–(5.5), pp.38–41, and their exposed-normal estimate in the proof of Theorem 1.1, pp.42–43 before (5.6), which bounds precisely the high-\(\tau\) event in the exposed rows after transposition. This latter estimate is existing theorem-proof input, not our new claim. Hu–Song–Wu themselves cite Xie's rectangular Theorem 7 after Corollary 1.2; our method uses Xie's different Theorem 3 to remove the remaining polynomial error in the iid singularity estimate and to resolve Vu's local resilience conjecture.

[P] Blake Stone, *Near-full diagonal resilience, structure and a rare-event counting law for Vu's stubborn sign matrices*, January 1, 2027, immutable https://github.com/blakestone-x/math/blob/ee905ccb1fd83d017454feef875028ede24ed082/Random-Matrix-Theory/Vu-HuSongWu-StubbornSignMatrices-NearFullDiagonalResilience-RareCompletionCountLaw-20270101/paper.md . Prior partial diagonal-count consequences of HSW's ordinary estimate; now superseded regarding the open stubbornness question by this full implication.

[FLM] Asaf Ferber, Kyle Luh and Gweneth McKinley, *Resilience of the Rank of Random Matrices*, Combinatorics, Probability and Computing (2021), DOI 10.1017/S0963548320000413, arXiv:1910.03619, https://arxiv.org/abs/1910.03619 . Their arbitrary-location resilience result is for a rectangular matrix with gap \(m-n\ge n^{1-\varepsilon/6}\), and permits order \(m/2\) edits. Theorem 2's square, full-diagonal replacement model with fixed extra edits is different.

Direct targeted current searches by the exact stubborn-matrix question, Vu's source, both new preprint IDs and author names, and their combination with singularity error or diagonal completion, found the original question and the cited adjacent works but no matching full implication. NLA MD-10's latest canonical entry dated December 30, 2026 still explicitly states the stubborn problem as open. MathDB 346404's actual page has no recorded solution. This is a bounded comparison, and the novelty is scoped to the implication of the two already existing recent results, not priority for those inputs. The raw WRS index (14,045 records) and AIRR index (5,021 records) likewise contain no exact hit for any of the three source arXiv IDs, diagonal completion or random sign matrices. The three WRS titles containing “stubborn” concern unrelated quadrics, forms or mixing laws; the AIRR author-name hit concerns Talagrand's convex distance. This comparison is not a proof of priority.
