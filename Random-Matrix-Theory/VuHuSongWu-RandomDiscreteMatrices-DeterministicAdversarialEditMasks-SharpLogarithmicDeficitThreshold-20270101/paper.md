# A sharp logarithmic deficit threshold for deterministic edit masks of random discrete matrices

## 1. Model, result and relation to Vu's stubborn-matrix conjecture

Let \(S\subset\mathbb R\) be a fixed finite alphabet with \(q=|S|\ge2\). Let \(A\) be an \(n\times n\) matrix whose entries are independent and uniform on \(S\). Fix a deterministic set \(\mathcal M\subset[n]\times[n]\) of editable entries, of size \(m\). An adversary sees all the uneditable entries and may fill the editable ones with any values in \(S\). Write \(\mathsf B(\mathcal M)\) for the event that at least one of its \(q^m\) completions is singular.

The mask \(\mathcal M\) is fixed independently of the random matrix. The conclusions are uniform over such deterministic masks, not a simultaneous assertion for all masks chosen after seeing the entries. This is a different problem from the adaptive total-edit resilience studied in [3]. It is also related to Vu's [1, Conjecture 11.6] stubborn-matrix conjecture, which asks whether the \(n\) diagonal entries of a random sign matrix may all be replaced by arbitrary signs while preserving nonsingularity with probability tending to one. Our earlier companion [4] resolves that full diagonal question using Xie and Hu–Song–Wu's recent preprint theorems as stated; another earlier companion [5] obtained near-full diagonal resilience from Hu–Song–Wu alone. Rather than re-proving either diagonal-specific result, here we determine the first-order optimal budget for an arbitrary deterministic edit mask, for every fixed uniform alphabet. For Rademacher entries we then import the stronger non-elementary estimate from [4] to obtain the exact full critical-window failure law.

**Theorem 1.** For every \(\varepsilon>0\) there is a constant \(C_{S,\varepsilon}\) such that for every \(n\ge2\), every deterministic mask \(\mathcal M\) of size \(0\le m\le n\), and every \(z\ge0\),
\[
 \Pr\{\min_{\text{completions }B} s_n(B)\le z/\sqrt n\}
 \le C_{S,\varepsilon}
   \left(q^m z+n^{1+\varepsilon}q^{m-n}+n^2q^{-n}\right).       \tag{1}
\]
In particular, for every fixed \(\delta>0\), uniformly over all deterministic masks with
\[
                         m\le n-(1+\delta)\log_q n,             \tag{2}
\]
every possible completion is nonsingular with probability tending to one. More quantitatively, for every fixed \(\beta>0\), all completions have least singular value at least
\[
                  n^{-\beta}q^{-m}/\sqrt n                     \tag{3}
\]
with probability tending to one uniformly in (2). This does not require the alphabet elements to be algebraic.

The coefficient of \(\log_q n\) in the budget deficit is sharp. If
\(m\ge n-(1-\delta)\log_q n\), \(0<\delta<1\), there is a deterministic mask of size \(m\) admitting a singular completion with probability tending to one. Namely, put all edits in one row. Thus the robust budget for arbitrary independently fixed masks has sharp threshold \(n-\log_q n+o(\log n)\) in the sense of the two displayed relative-deficit bounds. The lower example does not contradict the previously proved diagonal-mask resilience, because its mask geometry is different.

**Theorem 2 (elementary failure in the critical window).** Suppose \(k=n-m\) is an integer sequence with \(nq^{-k}\to\lambda\in(0,\infty)\) along a subsequence. Let \(\mathsf E(\mathcal M)\) be the event that some completion has a zero row or column, or two equal or opposite rows or columns. Set
\[
 c_S=\begin{cases}2,&-S=S,\\1,&-S\ne S.\end{cases}
\]
Then
\[
              \sup_{|\mathcal M|=m}\Pr(\mathsf E(\mathcal M))
                       \longrightarrow 1-e^{-c_S\lambda}.      \tag{4}
\]
The maximum is asymptotically attained by a mask concentrated in a single row or column. More precisely, if the largest number of editable entries in any row or column is \(m-g_n\) with \(g_n\to\infty\), the elementary failure probability tends to zero. If \(g_n=g\ge0\) is fixed along a subsequence, the same probability tends to
\[
                              1-e^{-c_S\lambda q^{-g}}.          \tag{5}
\]
Theorem 2 characterizes elementary obstructions exactly in that critical window. It is not in general a statement that the full singularity probability equals (4); the available error term in [2] does not prove this at \(k=\log_q n+O(1)\). For Rademacher entries the stronger prior [4] removes that gap, as follows.

**Theorem 3 (full Rademacher critical-window law).** For \(S=\{-1,1\}\), using the stronger ordinary non-elementary estimate established in our prior companion [4] from its named preprint inputs, for every fixed \(a>0,C\ge0\) one has uniformly over deterministic masks \(|\mathcal M|\le n+C\log_2 n\),
\[
 0\le\Pr(\mathsf B(\mathcal M))-\Pr(\mathsf E(\mathcal M))
                   \le O_{a,C}(n^{-a}).                       \tag{6a}
\]
Consequently when \(n2^{-(n-m)}\to\lambda\in(0,\infty)\), the exact worst-mask **full singularity** probability is \(1-e^{-2\lambda}\). For masks of size \(m\) with largest row/column edit count \(m-g_n\), it tends to zero if \(g_n\to\infty\) and to \(1-e^{-2\lambda\,2^{-g}}\) if \(g_n=g\) is fixed. This imports [4]'s stronger random-matrix theorem as an input, not the weaker polynomial remainder (6); the arbitrary mask critical-window conclusion is distinct from the diagonal-only statements in [4,5].

The deep input in Theorem 1 is the newly available polynomial-precision singularity estimate [2]. The proof here transfers that result by counting completions and treating the simple dependencies *before* the completion union bound. The latter is essential for the sharp budget coefficient; a direct union bound on the full singularity probability would lose an additional \(\log_q n\). The exact elementary critical-window analysis needs no deep random-matrix result.

## 2. The recent input and its non-elementary consequence

For a fully random independent uniform \(S\)-valued matrix write \(E_n\) for the union of the elementary dependency events from Theorem 2, and \(a_n(S)\) for the sum of their probabilities, with overlaps counted with multiplicity. Theorem 1.1 of Hu–Song–Wu [2], arXiv:2609.39463v2 (October 16, 2026), actual PDF p.2, gives
\[
 \Pr\{s_n(A)\le z/\sqrt n\}
 \le C_S z+a_n(S)+C'_{S,\varepsilon}n^{1+\varepsilon}q^{-n}
                    \qquad (z\ge0).                           \tag{6}
\]
This is the imported primary theorem, not a result proved here. Corollary 1.2 of [2] gives the sharp singularity asymptotic for uniform alphabets, and its proof (actual PDF pp.43–44) controls all intersections of distinct elementary events. For completeness we explain the elementary subtraction needed here.

Each possible zero row, equality of two rows or opposite equality of two rows corresponds to a linear constraint with coefficient vector \(e_i\) or \(e_i\pm e_j\) acting on every column. Similarly a column constraint acts on every row. The coefficient vectors of distinct row constraints are linearly independent in pairs (using unordered pairs and distinct signs); the same holds for column constraints. Two distinct row constraints therefore form a linear system of rank \(2n\) on the \(n^2\) entries, and two distinct column constraints do as well. A row constraint and a column constraint have joint rank \(2n-1\): their constraint row spaces are respectively \(a\otimes\mathbb R^n\) and \(\mathbb R^n\otimes b\) with one-dimensional intersection \(\operatorname{span}(a\otimes b)\). The intersection assertion follows by choosing bases with first vectors \(a,b\). Even if an event is empty because of the alphabet, this rank argument remains a valid upper bound on its intersection.

A real linear system of rank \(h\) in \(n^2\) variables has at most \(q^{n^2-h}\) solutions from \(S^{n^2}\), since choosing the nonpivot coordinates determines the pivot coordinates uniquely. Consequently the probability of any intersection of two distinct elementary events is at most \(q^{1-2n}\). There are \(O(n^2)\) elementary events and \(O(n^4)\) such pairs, so the first two Bonferroni bounds yield
\[
                       0\le a_n(S)-\Pr(E_n)\le O(n^4 q^{1-2n}).               \tag{7}
\]
In particular \(E_n\subseteq\{s_n(A)=0\}\). Subtracting (7) from (6), and absorbing the exponentially smaller error, proves
\[
 \Pr\{s_n(A)\le z/\sqrt n,\ E_n^c\}
 \le C_{S,\varepsilon}(z+n^{1+\varepsilon}q^{-n}).              \tag{8}
\]
This includes \(z=0\) and is the non-elementary estimate needed below. The bound is directly a consequence of the new theorem (6), not a claim that a sharp error of this order follows from the older exponential-rate singularity theorem.

## 3. Deterministic masks: transfer of the non-elementary part

For a fixed mask \(\mathcal M\), its uneditable entries have exactly the independent uniform law on \(S^{n^2-m}\). Count the number \(N_*(A_{\mathcal M^c})\) of completions with \(s_n(B)\le z/\sqrt n\) and no elementary dependency. Uniformly completing the \(m\) free entries independently gives precisely the original independent matrix law. Consequently
\[
 \begin{split}
 \mathbb E N_* &=q^m\,\Pr\{s_n(A)\le z/\sqrt n,\ E_n^c\}\\
               &\le C_{S,\varepsilon}(q^m z+n^{1+\varepsilon}q^{m-n}).       \tag{9}
 \end{split}
\]
Thus the probability that any such non-elementary completion exists is at most the right side, by Markov's inequality. Equivalently one can count the projection of the relevant set of full matrices onto the complement of the mask; the number of projected words is at most the number of full words, and the denominator shrinks by exactly \(q^m\). In particular, no independence across different completions is asserted or needed. The argument applies even if the adversary chooses a completion after inspecting all the uneditable entries.

If the same factor \(q^m\) were applied to the elementary contributions in (6), the resulting \(n^2q^{m-n}\) bound would only guarantee a deficit of about \(2\log_q n\). Instead we bound directly the probability that the uneditable entries permit any elementary dependency.

## 4. Elementary failure bound for every deterministic mask

Let
\[
 r_i=|\{j:(i,j)\in\mathcal M\}|,\qquad
 d_j=|\{i:(i,j)\in\mathcal M\}|
\]
be its row and column edit counts. Both lists are nonnegative integers summing to \(m\). For a pair of distinct rows \(i,j\), at least \(n-r_i-r_j\) columns have both their entries uneditable. If some completion makes these two rows equal, their uneditable entries in every such column must agree. If it makes them opposite, they must be negatives. The probability of equality in one column is \(1/q\); opposition has probability \(|S\cap(-S)|/q^2\le1/q\). The tests across columns are independent. For either event use the common upper bound \(q^{-n+r_i+r_j}\), and hence the union probability is at most \(2q^{-n+r_i+r_j}\). This remains an upper bound if the overlap count is zero. Similarly, if zero is in the alphabet, a row can be completed to zero only when its \(n-r_i\) uneditable entries are all zero; this has probability \(q^{-n+r_i}\). If zero is not in the alphabet the event is absent. Analogous estimates hold for column pairs and zero columns.

The following convexity bounds are exact elementary inequalities:
\[
 \sum_i q^{r_i}\le q^m+n-1,\qquad
 \sum_{i<j}q^{r_i+r_j}\le (n-1)q^m+\binom{n-1}{2}.             \tag{10}
\]
Indeed each left-hand function of the nonnegative real vector \(r\) is convex and permutation invariant. The simplex \(\sum_i r_i=m\), \(r_i\ge0\), is the convex hull of its vertices \(m e_i\), at which these functions have the same displayed respective values. This proves the upper bounds by Jensen; at \(m=0\) they are immediate. Apply the same inequalities to the column counts. The union bound for elementary possibilities therefore gives
\[
 \Pr(\mathsf E(\mathcal M))
   \le 2q^{-n}(q^m+n-1)+
             4q^{-n}\left((n-1)q^m+\binom{n-1}{2}\right)
   = O(nq^{m-n}+n^2q^{-n}).                                    \tag{11}
\]
This estimate is uniform over the geometry of the fixed mask.

Combining (9) and (11) proves (1). Under (2), choose \(0<\varepsilon<\delta\); then \(n^{1+\varepsilon}q^{m-n}\le n^{-\delta+\varepsilon}\to0\), proving the uniform nonsingularity conclusion at \(z=0\). With \(z=n^{-\beta}q^{-m}\), the first term in (1) is \(n^{-\beta}\), proving the robust singular-value conclusion (3) (in fact the strict inequality greater than the bound holds with the indicated probability). All these limits are uniform in the allowed deterministic mask.

For the matching lower threshold, let the mask consist of \(m\) entries in the first row. It leaves \(k=n-m\) uneditable entries in that row. Conditional on their values, each other row independently agrees with them on these \(k\) positions with probability exactly \(q^{-k}\). If such a row exists, fill the editable positions of the first row to match it, making the matrix singular. The event is thus elementary and its probability of a matching row is exactly
\[
                           1-(1-q^{-k})^{n-1}.                \tag{12}
\]
If \(k\le(1-\delta)\log_q n\) with fixed \(0<\delta<1\), then \((n-1)q^{-k}\to\infty\), and (12) tends to one. This proves sharpness in Theorem 1. The example uses a mask of prescribed size chosen before any entry is sampled.

## 5. Exact elementary critical window

We prove the finer statement (4)–(5). Throughout this section \(k=n-m\) and \(nq^{-k}\to\lambda\in(0,\infty)\), so \(k=\log_q n+O(1)\) and \(m\sim n\).

### 5.1. Absence of a heavily editable row or column

Suppose first that all row edit counts and all column edit counts are at most \(m-g_n\), where \(g_n\to\infty\). We may replace \(g_n\) by a smaller sequence \(g=\min(g_n,\lfloor m/2\rfloor)\to\infty\), so every count is at most \(m-g\) and \(0\le g\le m/2\). The polytope
\[
        \sum_i r_i=m,\qquad 0\le r_i\le m-g
\]
has all its extreme points equal up to permutation to \((m-g,g,0,\ldots,0)\). To prove this, at an extreme point at most one coordinate can be strictly between the lower and upper bounds, since two such coordinates would allow opposite small perturbations. Because \(m-g\ge m/2\), either exactly one coordinate equals \(m-g\) and the remaining positive coordinate equals \(g\), or two equal \(m-g=m/2\) (the same displayed vector), or \(g=0\) and a single coordinate equals \(m\). This exhausts the cases. Thus convexity as in (10) yields
\[
 \sum_i q^{r_i}\le q^{m-g}+q^g+n-2,\quad
 \sum_{i<j}q^{r_i+r_j}
 \le q^m+(n-2)(q^{m-g}+q^g)+\binom{n-2}{2}.                 \tag{13}
\]
For \(g=0\) the formula still equals (10). Multiplying by \(q^{-n}\), the right side of the pair bound tends to zero: its respective terms are \(q^{-k}=O(1/n)\), \(nq^{-k-g}=O(q^{-g})\), \(nq^{g-n}\le n q^{-n/2}\), and \(O(n^2q^{-n})\). The zero-row bound is smaller as well. Apply identically to the column counts. The same elementary feasibility union bound used in (11) now gives \(\Pr(\mathsf E(\mathcal M))\to0\).

### 5.2. A heavily editable row or column with bounded deficit

It remains to analyze a subsequence on which the largest row or column count equals \(m-g\) for fixed \(g\ge0\). Transpose the matrix if necessary and assume it is the first row. The other rows have total edit count \(g\), so at most \(g\) of them are edited at all. Every column has at most \(g+1\) edits (at most one in the heavy row and at most \(g\) elsewhere). Thus by the elementary row/column feasibility estimates, all elementary events involving only other rows, or any column dependency, have probability \(o(1)\): each pair has at least \(n-2(g+1)\) common uneditable positions, and there are \(O(n^2)\) such pairs. Likewise every zero row among the other rows, and every zero column, contributes \(o(1)\). A zero heavy row requires its \(k+g\) uneditable entries all zero, of probability at most \(q^{-(k+g)}=O(1/n)\). The probability of matching or opposition between the heavy row and any one of the at most \(g\) edited other rows is at most \(2q^{-n+(m-g)+g}=2q^{-k}\), so their contribution is \(o(1)\) too.

Consequently, up to an event of probability tending to zero, elementary failure occurs precisely when some wholly uneditable other row agrees with the heavy row's \(k+g\) uneditable entries, or is their negative. Such agreement permits an actual completion to full equality, and opposition permits an actual completion to full opposition whenever the other row entries in the editable positions have negatives in \(S\). For this last point the alphabet symmetry matters as follows.

If \(-S=S\), the opposition completion is always possible whenever the retained coordinates are opposite; every value in those positions or any others has its negative available. Conditional on the retained heavy-row word, each wholly uneditable row independently has probability \(2q^{-(k+g)}\) of equality or opposition there, except when the retained word equals its own negative. In a real alphabet this exceptional word is the all-zero word, of probability at most \(q^{-(k+g)}=o(1)\). Thus the equality-or-opposition probability with at least one of \(n-1-O(1)\) uneditable rows tends to
\[
                       1-e^{-2\lambda q^{-g}}.
\]

If \(-S\ne S\), put \(S_0=S\cap(-S)\), with \(|S_0|<q\). For opposition at even the retained coordinates to be possible, every retained heavy-row entry must lie in \(S_0\). This event has probability \((|S_0|/q)^{k+g}\to0\), since \(k\to\infty\). (Any additional condition on the editable positions can only reduce this probability.) Therefore opposite equality is negligible. Conditional on the retained heavy-row word, each wholly uneditable other row independently matches it with probability exactly \(q^{-(k+g)}\), and the matching probability for \(n-1-O(1)\) such rows tends to \(1-e^{-\lambda q^{-g}}\). This proves (5) in both alphabet cases, carefully accounting for whether opposite values are available for actual completions.

For arbitrary sequences of masks, consider any subsequence. One can pass to a further subsequence along which the integer \(g_n=m-\max\{\max_i r_i,\max_j d_j\}\) either tends to infinity or is a fixed nonnegative integer. The preceding analysis gives in the first case zero limit, and in the second (5), bounded above by the value at \(g=0\). Hence the supremum in (4), which is attained for each fixed \(n\) because the masks form a finite set, has limsup at most \(1-e^{-c_S\lambda}\). A mask entirely in one row has \(g=0\) and attains this limit by the same calculation, giving the matching liminf. This proves (4). In particular the stated exact law is about elementary dependencies only; (9) has a potentially growing upper bound in this critical window and we have not dropped that missing term for the full singularity problem.

## 6. The exact Rademacher full law via the stronger companion

The ordinary sign singularity theorem in the previous companion [4, Theorem 1] establishes, for every \(b>0\),
\[
 \Pr(A_n\text{ singular},E_n^c)\le C_b n^{-b}2^{-n}.
\]
This improves the polynomial factor in [2] by combining Xie's random-span and rectangular dependence theorems with the random-normal estimates in Hu–Song–Wu. We use that theorem, with exactly its hypotheses and the same elementary event \(E_n\); [4] imports the deep recent preprint inputs as stated. A new proof of that ordinary theorem is not claimed here. Its sign-specific stronger error cannot be inferred from [2, Theorem 1.1] alone.

Apply the exact counting argument of §3 at \(z=0\) with this stronger estimate. For \(m\le n+C\log_2 n\), the expected number of non-elementary singular completions is at most
\[
 2^m C_b n^{-b}2^{-n}\le C_b n^{C-b}.
\]
Choose \(b>a+C\) and use Markov to obtain (6a). Since an elementary completion is always singular, this bounds the difference of the two existence probabilities in the required direction. Theorem 2 then gives all of the exact Rademacher critical-window probabilities in Theorem 3. This argument concerns any deterministic shape of mask, including highly concentrated masks; the earlier diagonal resilience and prescribed fixed extra adaptive flips of [4] are already antecedents, and are not new corollaries claimed as problem firsts here.

## 7. References and scope

[1] V. H. Vu, *Recent progress in combinatorial random matrix theory*, arXiv:2005.02797, Conjecture 11.6, [primary](https://arxiv.org/abs/2005.02797); the full diagonal-sign completion question. The corresponding registry formulations MD-09 and MD-10 distinguish total adaptive entry flips and a prescribed diagonal support: https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-discrepancy-and-optimization/MD-10/README.md .

[2] X. Hu, Z. Song and X. Wu, *Sharp singularity asymptotics for discrete random matrices*, September 2026, [arXiv:2609.39463v2](https://arxiv.org/pdf/2609.39463v2) (October 16 revision), actual 47-page PDF, Theorem 1.1 Eq. (1.2), Corollary 1.2, and its Bonferroni proof on PDF pp.43–44. The new polynomial-precision uniform-alphabet small-singular-value bound is imported explicitly. The original sharp exponential rate and nonuniform finite-support singularity theorems of Tikhomirov and Jain–Sah–Sawhney are also antecedents, cited in [2], but do not alone give (2).

[3] A. Ferber, K. Luh and L. McKinley, *Resilience of the rank of random matrices*, Combinatorics, Probability and Computing (2020), [arXiv:1910.03619](https://arxiv.org/abs/1910.03619). The earlier rank-resilience literature concerns adaptive support selection or total changes; we do not assert a first resilience bound or improve its separate model. The deterministic-mask budget established here is a different quantifier order.

[4] B. Stone, *Vu's stubborn-matrix conjecture from the new random-span and normal-concentration theorems*, January 1, 2027, [immutable manuscript](https://github.com/blakestone-x/math/blob/4ecebb3544c9560f158e7ae1f171c8b7680dc429/Random-Matrix-Theory/Vu-XieHuSongWu-StubbornSignMatrices-FullLocalResilience-SuperpolynomialNontrivialSingularity-20270101/paper.md). Actual Theorems 1–2 directly read: ordinary sign non-elementary remainder \(O_b(n^{-b}2^{-n})\), full diagonal stubbornness and any fixed number of additional adaptive off-diagonal flips, from the Xie and Hu–Song–Wu preprints as stated. This prior same-repository theorem is imported in §6.

[5] B. Stone, *Near-full diagonal resilience, structure and a rare-event counting law for Vu's stubborn sign matrices*, January 1, 2027, [immutable manuscript](https://github.com/blakestone-x/math/blob/eb5c31656669bfc3b37b270164eb635f4e40481a/Random-Matrix-Theory/Vu-HuSongWu-StubbornSignMatrices-NearFullDiagonalResilience-RareCompletionCountLaw-20270101/paper.md). Actual Theorems 1–2 directly read: near-full prescribed diagonal resilience from HSW, residual completion counts and rare macroscopic law. The present arbitrary-mask budget and single-heavy-row critical law are different assertions; no first diagonal-only transfer claim is made.

The sharp budget and critical elementary law are for deterministic support masks fixed independently of the random entries and uniform on a fixed finite alphabet. In the sign case the stronger prior remainder from [4] also gives the exact critical-window full singularity law for arbitrary masks. We do not assert that law for arbitrary nonsign alphabets, or simultaneously quantify masks selected after the matrix is seen. The transfer uses the recent polynomial-error theorem [2] and the stronger sign remainder [4], both fully credited rather than re-proved.

## Review and prior-scope receipt

Independent cold mathematical reviews reconstructed the HSW non-elementary subtraction, completion-counting transfer, unrestricted and capped convex-simplex bounds, concentrated-mask lower bound and all heavy-row/column elementary critical-window cases. Two separate cold reviews also checked the added sign-specific full law from the stronger immutable prior theorem [4]. The earlier own full and near-full diagonal resilience manuscripts were directly read and fully credited; neither asserts the arbitrary deterministic-mask critical law. Actual HSW v2 of October 16, 2026, and Vu's source were directly checked; current targeted searches for the deterministic support budget and critical laws found no exact matching result. Live WRS (14,045 records), AIRR (5,275 records) and the own eb5c31656669bfc3b37b270164eb635f4e40481a snapshot were screened, with the diagonal antecedents [4,5] identified and distinguished. The proof depends on the cited preprint results as stated, and the general alphabet near-singular guarantee does not import the sign-only stronger remainder.