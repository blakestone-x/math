# Random loops have symmetric multiplication groups: the Cameron–Kantor question and sharp exponential failure rates

Blake Stone — January 1, 2027

## Abstract

Cameron and Kantor (1993, Question 2) asked whether the multiplication group of almost every finite loop is symmetric or alternating. Cameron later asked for the full symmetric group, including the stronger normalized-row generation question. We prove both assertions and determine sharp exponential exceptional probabilities by combining a simple subgroup enumeration with the October 2026 parity theorem of Greenhill, Kopfová, Kwan and Petrova. In fact, the probability that either of the two translation groups of a uniformly random labelled loop fails to contain the alternating group is at most \(\exp(-c n^2)\). The probability the left group equals \(A_n\) is \(2^{-n+o(n)}\), and the probability the full multiplication group equals \(A_n\) is \(2^{-2n+o(n)}\). The latter identifies the exponential failure rate of full symmetric multiplication. We also show that only \(\lceil\sqrt n(\log n)^3\rceil\) prescribed rows of a random Latin square, normalized relative to their first member, suffice to generate \(S_n\) with probability tending to one. The stronger problem of the distribution of a single relative row is not assumed or solved.

## 1. Setup and source questions

Write \(\mathcal L_n\) for all order-\(n\) Latin squares with rows, columns and symbols labelled by \([n]\), and \(L_n=|\mathcal L_n|\). For a square \(L\) write \(r_i:j\mapsto L(i,j)\) for its row permutations and \(c_j:i\mapsto L(i,j)\) for its column permutations. All probability statements initially use the uniform measure on \(\mathcal L_n\).

A normalized square has first row the identity; a reduced square has first row and first column both the identity. A reduced square is the multiplication table of a loop with identity 1. For a reduced square denote its left and right translation groups by \(G_{\rm L}=\langle r_i:1\le i\le n\rangle\) and \(G_{\rm R}=\langle c_j:1\le j\le n\rangle\). The multiplication group is \(M=\langle G_{\rm L},G_{\rm R}\rangle\).

Cameron and Kantor, *Random permutations: some group-theoretic aspects*, Combinatorics, Probability and Computing 2 (1993), 257–262, [DOI 10.1017/S0963548300000651](https://doi.org/10.1017/S0963548300000651), §1 Question 2 (third page of [authors' actual scan](https://darkwing.uoregon.edu/~kantor/PAPERS/cam-kan.pdf)), ask whether almost all loops have multiplication group symmetric or alternating. The closely related stronger question on the normalized row group appears in Cameron's [BCC problems, part (a)](https://webspace.maths.qmul.ac.uk/p.j.cameron/pjcatbcc.html) and his [2015 discussion](https://cameroncounts.wordpress.com/2015/01/24/a-niggling-problem/), which also asks for full symmetric multiplication. The 2008 paper of Cavenagh, Greenhill and Wanless, *The cycle structure of two rows in a random Latin square*, Random Structures and Algorithms 33 (2008), 286–309, [actual §6 PDF](https://users.monash.edu.au/~iwanless/papers/randLS2rowRSA.pdf), explicitly derives symmetric generation for reduced squares conditional on its substantially stronger Conjecture 6.1 concerning the relative second-row distribution. We bypass that conjecture altogether.

For a uniformly random normalized square write \(G=\langle r_1,\ldots,r_n\rangle\). Our theorem gives:

**Theorem 1.** For an absolute \(c>0\), as \(n\to\infty\),
\[
 \Pr(A_n\not\subseteq G)\le e^{-cn^2},\qquad
 \Pr(G=A_n)=2^{-n+o(n)},\qquad
 \Pr(G\ne S_n)=2^{-n+o(n)}.
\qquad \text{(1)}
\]
The same first two assertions hold for either translation group of a uniformly random reduced square. Furthermore for a uniformly random reduced square,
\[
\begin{split}
 \Pr(A_n\not\subseteq G_{\rm L}\ \text{or}\ A_n\not\subseteq G_{\rm R})&\le e^{-cn^2},\\
 \Pr(G_{\rm L}=G_{\rm R}=A_n)&=2^{-2n+o(n)},\\
 \Pr(G_{\rm L}=A_n,\ G_{\rm R}=S_n)&=2^{-n+o(n)},\\
 \Pr(G_{\rm L}=S_n,\ G_{\rm R}=A_n)&=2^{-n+o(n)},\\
 \Pr(M=A_n)&=\Pr(M\ne S_n)+O(e^{-cn^2})=2^{-2n+o(n)}.
\end{split}
\qquad \text{(2)}
\]
The final equality involving an \(O\)-term is an additive comparison, not a claimed relative error in the parity theorem. In particular this proves the full symmetric answer to the historical question.

**Theorem 2.** Put \(m_n=\lceil\sqrt n(\log n)^3\rceil\), for all sufficiently large \(n\) so \(m_n<n\). For a uniform \(L\in\mathcal L_n\) and any deterministic list \(i_1,\ldots,i_{m_n}\) of distinct row indices,
\[
 \Pr\big(\langle r_{i_1}^{-1}r_{i_2},\ldots,r_{i_1}^{-1}r_{i_{m_n}}\rangle=S_n\big)\longrightarrow1.
\qquad \text{(3)}
\]
More quantitatively its probability of not containing \(A_n\) is at most \(\exp(-c n(\log n)^7)\). This statement also holds after normalizing the first row and taking the first \(m_n\) rows in their original order. No uniformity over adversarially selected row sets or assertion about just two rows is claimed.

We use functional composition right to left.

## 2. Counting preliminaries

The classical permanent inequalities imply
\[
 D_n:=\frac{(n!)^{2n}}{n^{n^2}}\le L_n\le U_n:=\prod_{h=1}^n(h!)^{n/h}.
\qquad \text{(4)}
\]
Indeed, after \(n-h\) rows have been fixed, the possible next rows are the perfect matchings of an \(h\)-regular bipartite graph on two copies of \([n]\) (columns and symbols). The van der Waerden lower bound, proved by Egorychev and Falikman, gives at least \(h^n n!/n^n\) matchings; the Brégman upper bound gives at most \((h!)^{n/h}\). Multiply over \(h\); the lower bound ensures every prefix completes. Stirling's estimate in the form \(\log(h!)=h\log h-h+O(\log(h+1))\) gives
\[
 \log L_n=n^2(\log n-2)+O(n\log^2(n+1)),
 \qquad \log(U_n/D_n)=O(n\log^2(n+1)).
\qquad \text{(5)}
\]
For the upper bound, sum \(n/h\) times the Stirling error; for the lower bound use (4). These permanent and enumeration bounds are completely classical and are not claimed as new.

There are exactly \(L_n/n!\) normalized squares: applying the symbol permutation \(r_1^{-1}\) gives a normalized square, and undoing it with any of the \(n!\) symbol permutations gives its full fiber. Row-permuting the normalized square to place its first-column labels in order then gives a reduced square. This fixes the first row (its first-column label is 1); the fiber of each reduced square consists of all \((n-1)!\) reorderings of rows other than the first. Thus the two normalizations give uniform measures, and the reduced row group equals the normalized row group under this coupling. Transposition preserves the reduced uniform measure, so the reduced column group has the same distribution.

We use one standard finite permutation group order bound:
\[
 |H|\le \exp(C\sqrt n(\log n)^2)
\qquad \text{(6)}
\]
for every primitive subgroup \(H\le S_n\) not containing \(A_n\). This follows from Babai's uniprimitive bound \(\exp(4\sqrt n(\log n)^2)\) and Pyber's bound \(n^{O((\log n)^2)}\) for the doubly transitive case, both explicitly stated in Maróti's survey, *Minimal degree, base size, order: selected topics on primitive permutation groups*, Arch. Math. 121 (2023), 485–493, [§2 actual publisher text](https://link.springer.com/article/10.1007/s00013-023-01905-7). We need only (6), not the full structural classification. The bound is unconditional.

Every finite group of order \(h\) is generated by at most \(\lfloor\log_2 h\rfloor\) elements: adjoining a generator outside the subgroup already generated increases its order by at least a factor two. Thus the total number of primitive subgroups in (6), as actual labelled subgroups, is at most
\[
 (n!)^{\lceil C'\sqrt n(\log n)^2\rceil}
 =\exp(O(n^{3/2}(\log n)^3)).
\qquad \text{(7)}
\]
Padding generating tuples with identities is permitted. We do not assume an independent enumeration of conjugacy classes of primitive groups.

## 3. Exponentially rare proper nonalternating full groups

For a normalized Latin square the row group acts transitively: for each fixed column \(j\), its images \(r_i(j)\) run through all symbols. Thus failure to contain \(A_n\) is either primitive proper or imprimitive.

For a fixed subgroup as in (6), at most \(|H|^{n-1}\) normalized squares can have all rows in \(H\), because the first row is fixed and the rest determine the square. Sum using (7) and divide by \(L_n/n!\). Equations (5)–(7) show
\[
 \Pr(G\text{ primitive},\ A_n\not\subseteq G)
 \le \exp\{-n^2\log n+O(n^2+n^{3/2}(\log n)^3)\},
\qquad \text{(8)}
\]
which is smaller than \(\exp(-c n^2)\) for large \(n\).

For the imprimitive case we use an exact structural count. Fix an equal-size nontrivial partition of \([n]\) into \(a\) blocks \(B_1,\ldots,B_a\) of size \(b\), where \(a,b\ge2\) and \(ab=n\). Suppose all rows preserve the partition as a system. Every row \(i\) has a block permutation \(\pi_i\in S_a\); there are at most \((a!)^n\) block-permutation lists. Each possible Latin square has the property that, for any pair of blocks \(B_j,B_k\), exactly \(b\) rows send \(B_j\) to \(B_k\): fix one column in \(B_j\) and count its appearances of symbols of \(B_k\), which must equal \(b\).

Fix a block list satisfying those counts. For each ordered pair \(j,k\), the rectangular array of these \(b\) rows restricted to the \(b\) columns of \(B_j\) is a Latin square of order \(b\) on the symbols of \(B_k\). Conversely such an array for every pair, with their row order and column/symbol labels fixed, assembles a unique Latin square preserving the partition: each original row is a permutation because its block images are disjoint, and each column contains each symbol once because its subarray for each symbol block is Latin. The normalization may further restrict these choices, so the number of normalized squares preserving the given system is bounded by
\[
 (a!)^n L_b^{a^2}.
\qquad \text{(9)}
\]
In fact (9) bounds all squares with rows preserving that fixed partition.

There are at most \(n^n\) set partitions in total, since each partition can be encoded by the list of least elements of each element's block. We claim
\[
 \frac{(a!)^n L_b^{a^2}}{L_n/n!}\le e^{-c_0 n^2}
\qquad \text{(10)}
\]
with an absolute \(c_0>0\), uniformly over \(a,b\ge2\), \(ab=n\). For \(a\ge e^8\), use \(a!\le a^a\), \(L_b\le b^{b^2}\), and (5):
\[
 \log\frac{(a!)^n L_b^{a^2}}{L_n/n!}
 \le -n^2(1-1/b)\log a+2n^2+O(n\log^2 n)
 \le -2n^2+O(n\log^2 n).
\]
For \(2\le a<e^8\), there are only finitely many fixed possibilities, and (5) applied to the growing \(b=n/a\) gives the logarithm as
\[
 -n^2\log a +O_{a}(n\log^2 n).
\]
The maximum of the finitely many error constants is fixed, proving (10), e.g. with \(c_0=\log 2/2\) for all sufficiently large \(n\). Summing (10) over at most \(n^n\) partitions proves
\[
 \Pr(G\text{ imprimitive})\le e^{-c_1n^2}.
\qquad \text{(11)}
\]
Every transitive imprimitive subgroup preserves some equal-size nontrivial partition, so none is omitted. Combining (8) and (11) proves the first assertion of (1). Reduction and transposition from §2 prove the first bound in (2), by a union bound and, if necessary, a smaller absolute \(c\).

## 4. Sharp parity exponents

The recent input is C. Greenhill, L. Kopfová, M. Kwan and K. Petrova, *On the probability that a random Latin square is all-even*, [arXiv:2610.13487v1](https://arxiv.org/abs/2610.13487), 9 October 2026. Their actual [Theorem 1.1](https://arxiv.org/html/2610.13487v1) states that the all-even row probability is \(2^{-n+o(n)}\). Their Theorem 1.2 is stronger: for any three specified row, column, and symbol parity sequences \(\boldsymbol r,\boldsymbol c,\boldsymbol s\in\mathbb F_2^n\) satisfying the sole necessary total parity identity
\[
 |\boldsymbol r|_1+|\boldsymbol c|_1+|\boldsymbol s|_1\equiv f(n)\pmod2,\qquad
 f(n)=\begin{cases}0&n\equiv0,1\pmod4,\\1&n\equiv2,3\pmod4,\end{cases}
\qquad \text{(12)}
\]
the probability of that specification is \(2^{-3n+o(n)}\), uniformly over the specifications. Here the symbol permutation for symbol \(s\) maps each row to the column containing that symbol. We use this theorem exactly as stated. In particular it is the source of our exponential-scale parity rates, not a new proof of their theorem.

In the raw square define \(E_{\rm r}\) to be the event that all row parities are the same (all even or all odd), and \(E_{\rm c}\) analogously for columns. Normalization of the first row applies \(r_1^{-1}\) to all symbols. The new row parities are the old row parities minus the first row parity modulo two. Thus the normalized row group lies in \(A_n\) exactly on \(E_{\rm r}\). Arbitrary further row reordering to obtain the reduced square does not change this event. For columns, the symbol permutation changes every column parity by the same bit, and the reordering of rows composes all columns on the right by the same permutation, likewise changing every column parity by a common bit. Since the resulting first column is the identity, all reduced column permutations are even exactly on \(E_{\rm c}\).

Composing every raw row with one fixed odd symbol permutation is a measure-preserving bijection between the all-even and all-odd events. Thus
\[
 \Pr(E_{\rm r})=\Pr(E_{\rm c})=2^{-n+o(n)}
\qquad \text{(13)}
\]
by Theorem 1.1 and transposition. To compute the intersection use Theorem 1.2. There are exactly four choices of the constant row and column vectors; for each, (12) prescribes the parity of the symbol vector, leaving exactly \(2^{n-1}\) choices. These parity specification events are disjoint. Uniformity of the \(o(n)\) error therefore gives
\[
 \Pr(E_{\rm r}\cap E_{\rm c})
 =4\cdot2^{n-1}\,2^{-3n+o(n)}
 =2^{-2n+o(n)}.
\qquad \text{(14)}
\]
This holds for odd and even \(n\); the required symbol parity may differ but its number of admissible vectors is always \(2^{n-1}\).

On the event that \(G\) contains \(A_n\), it is either \(A_n\) or \(S_n\), and the first case occurs exactly on \(E_{\rm r}\). The probability of the complementary event is at most \(\exp(-cn^2)\) by §3. Subtracting such an error from (13) gives all remaining statements of (1), including its same-law reduced version.

For reduced squares put \(F=\{A_n\subseteq G_{\rm L}\cap G_{\rm R}\}\), whose complement has probability \(\le \exp(-cn^2)\). On \(F\), each component group equals \(A_n\) or \(S_n\) according to its corresponding constant-parity event, and \(M=A_n\) exactly when both are alternating. If either is symmetric then \(M=S_n\). Hence the probability that both groups equal \(A_n\) differs from (14) by at most \(\exp(-cn^2)\). For exactly one alternating group, e.g. left alternating and right symmetric, use \(\Pr(E_{\rm r}\setminus E_{\rm c})=2^{-n+o(n)}\) by (13)–(14). Finally \(M=A_n\) and \(M\ne S_n\) differ by probability at most \(\Pr(F^c)\). Since that error is negligible at both parity scales, all assertions (2) follow.

In particular the original Cameron–Kantor question has a positive answer even with alternating excluded from the typical outcome, and the exact exponential rate of the rare alternating exceptional case is determined.

## 5. Generation from a sublinear prefix

We give an independent refinement: a small prescribed family of normalized rows is enough. This does not use the exact block-array decomposition of §3, because at a prefix the counts there would not be saturated.

First, by row permutation invariance, it suffices to take the first \(m=m_n\) rows. For any fixed list of \(m\) rows with first row the identity, its probability as the first \(m\) rows of the normalized square is at most
\[
 \frac{n!}{D_n}\prod_{h=1}^{n-m}(h!)^{n/h}.
\qquad \text{(15)}
\]
An invalid Latin prefix has probability zero; otherwise this follows by the Brégman upper bound for every remaining row and the normalized denominator \(L_n/n!\). For \(m\le n/2\) apply (5) and estimate the product of the \(m\) omitted upper factors. Stirling gives for \(h=n-j,\ 0\le j<m\),
\[
 \log(n!)-\frac{n}{n-j}\log((n-j)!)
 =n\log\frac{n}{n-j}+O(\log n)
 \le 2j+O(\log n).
\]
Consequently (15) is at most
\[
 \frac{\exp(O(n\log^2 n+m^2))}{(n!)^{m-1}}.
\qquad \text{(16)}
\]
Write \(R_{n,m}=\exp(O(n\log^2 n+m^2))\) for a uniform multiplicative upper bound. For any event concerning the \(m-1\) nonidentity rows, its probability is bounded by \(R_{n,m}\) times the probability of the same event under \(m-1\) independent uniform permutations. This is just summation of (16) over possible tuples; it asserts a crude upper comparison, **not** a total-variation approximation.

Define \(K=\langle r'_1,\ldots,r'_m\rangle\) where \(r'_i=r_1^{-1}r_i\) is the normalized row. A valid Latin prefix has the property that the \(m\) images \(r'_i(j)\) are distinct for every \(j\). If \(K\) is intransitive, choose an orbit \(S\) with size \(k\le n/2\); all its points have their \(m\) listed images inside \(S\), so \(k\ge m\). For any prescribed invariant \(k\)-set, the probability under independent permutations is \(\binom nk^{-(m-1)}\). Summing over sets and applying (16) gives
\[
 \Pr(K\text{ intransitive})
 \le R_{n,m}\sum_{k=m}^{\lfloor n/2\rfloor}\binom nk^{-(m-2)}
 \le R_{n,m}\,n\,\binom nm^{-(m-2)}.
\qquad \text{(17)}
\]
For \(m=\lceil\sqrt n(\log n)^3\rceil\), the logarithm of the last bound is at most \(-c n(\log n)^7\): indeed \(\binom nm\ge(n/m)^m\), \(\log(n/m)\sim(\log n)/2\), and \(\log R_{n,m}=O(n\log^2 n+m^2)\).

For any partition into \(a\) blocks of size \(b\), \(ab=n,\ a,b\ge2\), the system stabilizer has index
\[
 I_{a,b}=\frac{n!}{(b!)^a a!}\ge \exp(c_2n)
\qquad \text{(18)}
\]
uniformly for large \(n\). To prove the lower bound without an asymptotic case split, let \(q=b\lfloor a/2\rfloor\), so \(n/3\le q\le n/2\). Every \(q\)-set can be realized as a union of \(\lfloor a/2\rfloor\) blocks of an equal-block partition, by dividing it and its complement into blocks of size \(b\). Each partition supplies at most \(2^a\) such sets. Thus \(I_{a,b}\ge \binom nq/2^a\). Stirling gives \(\log\binom nq\ge n H(1/3)-O(\log n)\), where \(H(x)=-x\log x-(1-x)\log(1-x)\). Since \(a\le n/2\) and \(H(1/3)>(\log2)/2\), (18) follows. There are at most \(n^n\) candidate partitions. Independent permutation tuples lie in any fixed stabilizer with probability \(I_{a,b}^{-(m-1)}\). Thus by (16),
\[
 \Pr(K\text{ transitive imprimitive})
 \le R_{n,m} n^n e^{-c_2n(m-1)}.
\qquad \text{(19)}
\]
Here \(nm\gg n\log n+m^2+n\log^2 n\), so the bound is \(\exp(-\Omega(nm))\), much smaller than \(\exp(-c n(\log n)^7)\).

Finally use (6)–(7) and (16) for primitive subgroups lacking \(A_n\):
\[
 \Pr(K\text{ primitive}, A_n\not\subseteq K)
 \le R_{n,m}\,
 \exp(O(n^{3/2}(\log n)^3))\,
 \left(\frac{\exp(C\sqrt n(\log n)^2)}{n!}\right)^{m-1}.
\qquad \text{(20)}
\]
The main negative exponent is \(-(m-1)\log(n!)\sim -n^{3/2}(\log n)^4\), dominating the subgroup count and all other errors. Equations (17), (19), (20) prove the stated \(\exp(-c n(\log n)^7)\) bound on failure to contain \(A_n\).

It remains to exclude alternating for this prefix. For a uniform raw square the row parity vector is within \(o(1)\) total variation of \(n\) independent fair bits, by M. Kwan, K. Petrova and M. Sawhney, *Parities in random Latin squares*, [arXiv:2509.13125v2](https://arxiv.org/html/2509.13125v2), Theorem 1.2 (also Theorem 1.3(4) and row-exchangeability). The probability that the first \(m\) raw row parities are all equal is therefore at most \(2^{1-m}+o(1)=o(1)\). They are all equal exactly when all the normalized relative permutations are even. The prefix group hence contains \(A_n\) and an odd permutation with probability \(1-o(1)\), in which case it is \(S_n\). This proves (3).

Alternatively, to establish just this convergence, the law of large numbers for the total number of odd rows and row permutation invariance suffice. If between \(n/3\) and \(2n/3\) rows are odd, the probability all first \(m\) rows have the same parity is at most \(2(2/3)^m\) conditionally on that count, by sampling without replacement. The exceptional counts have probability \(o(1)\). This shows the prefix conclusion does not need an exponentially accurate parity estimate.

## 6. Scope, dependencies, and prior checks

The full result is unconditional relative to classical permanent and group order theorems and the explicit recent parity theorems. It resolves the normalized-row and reduced-loop generation questions, determines their sharp exponential exceptional scales, and gives a sublinear deterministic prefix size sufficient for symmetric generation. We do not infer from this the relative second-row measure's convergence to the uniform derangement measure, nor answer Cameron–Kantor's separate first-two-raw-rows question.

Primary references were checked directly: Cameron–Kantor 1993 actual third PDF page Question 2; Cameron's BCC problem (a) and 2015 author discussion; Cavenagh–Greenhill–Wanless 2008 actual PDF §6 conditional generation; Maróti 2023 §2 actual publisher text including both classical primitive order bounds; Kwan–Petrova–Sawhney 2025 Thm1.2/1.3; Greenhill–Kopfová–Kwan–Petrova 2026 actual Thm1.1/1.2, Eq1.1. The recent parity results are explicitly credited as the critical inputs to (13)–(14) rather than asserted as new.

Scoped prior review: fresh broad primary/current exact searches for normalized Latin-square row generation, random reduced square multiplication group, Cameron–Kantor loop question, and the subgroup counting mechanism found the historical questions and the conditional 2008 implication but no matching unconditional proof. An independent checker directly confirmed the 1993 question and 2026 parity source, searched WRS 14,045 and AIRR 5,212 records by author and broad Latin/multiplication-group aliases, and found no exact match; cached own recursive tree gave only unrelated finite-field shear results. Fresh untruncated own main f98e37e8 (86,734 paths) found no Cameron–Kantor/random-loops or matching translation-group theorem. Three independent internal full mathematical cold reviews (prior, discovery and root) passed. No absolute priority claim is made.
