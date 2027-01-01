# Arbitrarily labelled forests and bipartite Stieltjes matrices satisfy Bapat's q-permanent conjecture: an exact random-cycle coupling

## Abstract

For a Hermitian positive-semidefinite matrix with strictly positive diagonal, whose off-diagonal support is a forest, the q-permanent is strictly increasing on [-1,1] unless the matrix is diagonal. No noncrossing assumption on the ordering of the vertices is needed. More generally, the same holds on [-1,infinity) for every such matrix which can be made real with nonpositive off-diagonal entries by diagonal unitary conjugation and whose support is bipartite. On [-1,0] bipartiteness is unnecessary. The proof represents the normalized q-permanent at q=-r as the probability that no cycle of an independent random outdegree-one graph is activated, with an explicit monotone coupling for 0≤r≤1. Its central combinatorial observation is a nonnegative pairwise interaction decomposition of inversion length for disjoint cycles, with a sharp enough degree budget to realize these interactions by independent common uniforms. This removes the noncrossing hypothesis from the earlier forest result of Eduardo Marques de Sá (2018), recently emphasized by da Fonseca and Goyal (2026), and likewise extends de Sá's noncrossing bipartite nonnegative result. The unrestricted Hermitian Bapat conjecture has an independently reported order-144 complex Hermitian counterexample by Kenta Kitamura (October 2026); we prove structured positive cases of the now-disproved general assertion.

## 1. Statement and exact scope

For the fixed ordered index set [n], let

\[
 P_q(A)=\sum_{\pi\in S_n}q^{\ell(\pi)}\prod_i a_{i,\pi(i)},
 \qquad
 \ell(\pi)=\#\{i<j:\pi(i)>\pi(j)\}.
\tag{1}
\]

We interpret \(0^0=1\). No permutation of the indices is implicit in any assertion. Bapat's conjecture, originally in Bapat–Lal [1], asks whether \(P_q(A)\) is strictly increasing on \([-1,1]\) for every nondiagonal Hermitian positive definite A. The unrestricted Hermitian statement was subsequently disproved by Kitamura [7], whose order-144 complex Gram certificate and Lean verification were reported on October 6, 2026 (the reported result does not settle the unrestricted real symmetric case). Mitchell [2] proves the appropriate positive-semidefinite version is equivalent, under exclusion of a zero row. For PSD matrices that exclusion is equivalent to strictly positive diagonal.

**Theorem 1.** Suppose \(A=A^*\succeq0\) has strictly positive diagonal. Assume there is a diagonal unitary U such that \(U^*AU\) is real and all its off-diagonal entries are nonpositive.

(i) \(P_q(A)\) is nondecreasing on \([-1,0]\), and strictly increasing unless A is diagonal.

(ii) If the undirected off-diagonal support graph of A is bipartite, the same statements hold on \([-1,\infty)\).

(iii) Every Hermitian PSD A with positive diagonal and forest support satisfies the hypothesis in (ii), for every labelling. The same is true of every real entrywise nonnegative PSD A with positive diagonal and bipartite support.

(iv) After division by \(\prod_i a_{ii}\), the function \(P_{-r}(A)\) is the survival function, up to the choice of strict/weak inequality at its endpoints, of an explicit random threshold of cycle activation on \(0\le r\le1\). In particular the normalized function admits the exact probability representation (12) below.

Zero diagonal PSD cases have an entire zero row and identically zero q-permanent. Diagonal positive matrices give a constant. Hence the strictness conditions here are exact.

For forests this proves the ordered case omitted from the statement of an earlier result; noncrossing labels are not assumed, and the proof does not use a permutation similarity. For nonbipartite supports no positive-q assertion is made, except where follows from another source.

## 2. Inversion length of disjoint cycles

A directed cycle C of length at least two means a cyclic permutation \(\pi_C\) on its vertex set \(V_C\), extended by the identity on the complement. A two-cycle is counted once, and longer opposite orientations can be different cycles. Let \(L_C=\ell(\pi_C)\). We require the following lemma for arbitrary vertex-disjoint directed cycles.

**Lemma 2.** For a disjoint cycle family \(\mathcal F\) there exist integers \(\Delta_{CD}=\Delta_{DC}\ge0\) for each unordered distinct pair such that, for every subfamily \(\mathcal S\subseteq\mathcal F\),

\[
 \ell\left(\prod_{C\in\mathcal S}\pi_C\right)
 =\sum_{C\in\mathcal S}L_C
 -\sum_{\{C,D\}\subseteq\mathcal S}\Delta_{CD},
\tag{2}
\]

and for every \(C\in\mathcal F\),

\[
 L_C-\sum_{D\in\mathcal F,\ D\ne C}\Delta_{CD}\ge1.
\tag{3}
\]

Proof. For two disjoint cycles C,D, the inversion counts contributed by unordered position pairs with one position in each set can be written as Hamming distances of binary comparison arrays on \(V_C\times V_D\). Define

\[
 \begin{aligned}
 X_{ij}&={\bf1}_{i<j},&
 Y_{ij}&={\bf1}_{\pi_C(i)<j},\\
 Z_{ij}&={\bf1}_{i<\pi_D(j)},&
 W_{ij}&={\bf1}_{\pi_C(i)<\pi_D(j)}
 \end{aligned}
\tag{4}
\]

and write \(x=d_H(X,Y),y=d_H(X,Z),z=d_H(X,W)\). The order reversal condition is exactly the inequality of the two binary comparisons, whether or not \(i<j\) initially. Thus x is the cross contribution when only C acts, y when only D acts, and z when both act.

We have

\[
 \max(x,y)\le z\le x+y.
\tag{5}
\]

For the upper bound, the triangle inequality gives \(z\le x+d_H(Y,W)\); the latter distance equals y by reindexing \(i\) via \(\pi_C\). For the first lower bound, fix i. The sets of j with \(X_{ij}=1\) and \(Y_{ij}=1\) are nested final segments of the ordered set \(V_D\). Consequently their binary row Hamming distance is the absolute difference of their row sums. Row W has the same sum as row Y because \(\pi_D\) permutes \(V_D\). Its Hamming distance to row X is at least this absolute difference. Sum over i to get \(z\ge x\). The column argument is identical in content: for fixed j the sets of i with \(X_{ij}=1\) and \(Z_{ij}=1\) are nested initial segments of \(V_C\), and W has the same column sum as Z because \(\pi_C\) permutes \(V_C\). Thus \(z\ge y\).

Set \(\Delta_{CD}=x+y-z\). This is symmetric under exchanging C,D, since the three quantities x,y,z respectively interchange or remain unchanged, and (5) gives

\[
 0\le \Delta_{CD}\le\min(x,y).
\tag{6}
\]

The inversion count of a product of disjoint cycles is computed separately for pairs of positions: pairs in one support, pairs in two active supports, and pairs with a fixed position. Internal pairs are unchanged from their single-cycle contributions; fixed-position pairs are unchanged or zero. For pairs in two active supports C,D, the sum of the two single-cycle contributions x+y must be replaced by z. This proves (2).

For a fixed C, \(L_C\) consists of its internal inversion count plus its cross contributions to every exterior vertex. Its internal inversion count is at least one because a nontrivial cycle cannot preserve the order on its ordered support (the unique increasing bijection of a finite ordered set is the identity). For each other cycle D, (6) bounds \(\Delta_{CD}\) by the cross contribution of C alone against \(V_D\), and these comparison pairs are disjoint as D varies. Hence the sum is at most \(L_C-1\), proving (3). ∎

For example, the transpositions (1,3) and (2,4) individually have inversion lengths 3 each, while their product has length 4. Their discount \(\Delta=2\) is precisely the crossing interaction. The lemma handles this and all interactions, including cycles of length larger than two; it is not a noncrossing factorization.

## 3. A probabilistic cycle representation

First let \(A=I-B\), where \(B=B^T\) is real, entrywise nonnegative, zero diagonal, and \(I-B\succeq0\).

Since the maximum eigenvalue of B is at most one, the Perron eigenvalue of each of its nontrivial connected components is at most one. Perron–Frobenius gives a strictly positive vector on each component, with eigenvalue \(\rho_j\le1\). On isolated vertices set its coordinate equal to one. Assemble these vectors into \(x>0\), which satisfies \(Bx\le x\). Define

\[
 p_{ij}=B_{ij}x_j/x_i\quad(i\ne j).
\tag{7}
\]

For each vertex i independently, choose one directed arrow \(i\to j\) with probability \(p_{ij}\), or no arrow with probability \(1-\sum_{j\ne i}p_{ij}\ge0\). Let \(\mathcal F\) be the family of directed cycles of length at least two occurring in this random graph. Since outdegree is at most one, any two such cycles are vertex-disjoint: if they shared a vertex, iteration of its unique successor would force them to coincide. Thus Lemma 2 applies to every realized \(\mathcal F\).

If \(\mathcal S\) is a specified family of vertex-disjoint directed cycles (all with length at least two), independence of the outgoing choices and telescoping around cycles give

\[
 \Pr(\mathcal S\subseteq\mathcal F)
 =\prod_{C\in\mathcal S}\prod_{i\in V_C}p_{i,\pi_C(i)}
 =\prod_{C\in\mathcal S}\prod_{i\in V_C}B_{i,\pi_C(i)}.
\tag{8}
\]

Zero-weight arcs cause no difficulty. In particular every nonzero edge \(ij\) gives positive probability \(B_{ij}^2\) of a two-cycle.

Conditionally on the realized \(\mathcal F\), take independent Uniform[0,1] variables \(U_C\) for its cycles and \(U_{CD}\) for every unordered pair. These can equivalently be preassigned to all possible cycles and pairs independently of the graph, so all r below use the same random experiment. Set

\[
 a_C=L_C-\sum_{D\in\mathcal F,\ D\ne C}\Delta_{CD}\ge1 .
\tag{9}
\]

For \(r\in[0,1]\), call C active if

\[
 U_C\le r^{a_C},\qquad U_{CD}\le r^{\Delta_{CD}}
 \quad\text{for every }D\in\mathcal F\setminus\{C\}.
\tag{10}
\]

For zero discounts the second threshold is one, even at r=0. A common variable for a pair imposes one constraint, not two, when both cycles are required active. For any \(\mathcal S\subseteq\mathcal F\), conditional independence of the uniforms gives

\[
 \begin{aligned}
 \Pr(\text{every }C\in\mathcal S\text{ active}\mid\mathcal F)
 &=r^{\sum_{C\in\mathcal S}a_C+
             \sum_{\{C,D\}\subseteq\mathcal F:\{C,D\}\cap\mathcal S\ne\varnothing}
                      \Delta_{CD}}\\
 &=r^{\sum_{C\in\mathcal S}L_C-\sum_{\{C,D\}\subseteq\mathcal S}\Delta_{CD}}
 =r^{\ell(\prod_{C\in\mathcal S}\pi_C)} .
 \end{aligned}
\tag{11}
\]

In the middle equality, a pair with one member in \(\mathcal S\) cancels once, a pair with both members cancels only one of its two subtractions, and a pair with neither contributes nothing. This also holds at r=0, since a nonempty collection has a nonidentity permutation and positive inversion length.

For a permutation \(\pi=\prod_{C\in\mathcal S}\pi_C\), its nontrivial cycle family \(\mathcal S\) is unique. The sign \((-1)^{\ell(\pi)}\) equals its permutation sign, hence equals \(\prod_C(-1)^{|V_C|-1}\). The product of entries of \(I-B\) from its moved vertices contributes \(\prod_C(-1)^{|V_C|}\prod_{i\in V_C}B_{i,\pi_C(i)}\); fixed points contribute 1. Therefore the sign of the term in \(P_{-r}(I-B)\), after extracting the nonnegative arc weights and \(r^{\ell(\pi)}\), is \((-1)^{|\mathcal S|}\). Inclusion-exclusion conditional on the realized outdegree-one graph, followed by averaging and using (8) and (11), now yields the exact identity

\[
 \begin{aligned}
 \Pr(\text{no cycle active at }r)
 &=\mathbb E\sum_{\mathcal S\subseteq\mathcal F}
       (-1)^{|\mathcal S|}r^{\ell(\prod_{C\in\mathcal S}\pi_C)}\\
 &=\sum_{\mathcal S\ {\rm vertex\!-\!disjoint}}
       (-1)^{|\mathcal S|}r^{\ell(\prod_{C\in\mathcal S}\pi_C)}
         \prod_{C\in\mathcal S}\prod_{i\in V_C}B_{i,\pi_C(i)}\\
 &=P_{-r}(I-B).
 \end{aligned}
\tag{12}
\]

The sum includes the empty family. All operations are finite. The formula also gives the endpoints: at r=0 the probability is one, and at r=1 all cycles present are active, so the determinant is the probability of an acyclic outdegree-one graph. No separate appeal to q-positivity is needed.

## 4. Strict monotonicity and its extension to the positive interval

Under the common-uniform coupling (10), the set of active cycles increases with r. Thus (12) is nonincreasing in r, equivalently \(P_q(I-B)\) is nondecreasing in q on \([-1,0]\).

Strictness follows from the actual coupling, not just from a coefficient test. Assume \(B\ne0\) and choose \(0\le r_1<r_2\le1\). There is positive probability that \(\mathcal F\) is nonempty by (8) for a nonzero edge. Given any such family, fix one cycle C. Require \(r_1^{a_C}<U_C\le r_2^{a_C}\), all its incident pair uniforms \(U_{CD}\le r_2^{\Delta_{CD}}\), and each other cycle's individual uniform \(U_D>r_1^{a_D}\). These are different independent uniforms. Each event has positive probability because \(a_C,a_D\ge1\), \(r_1<1\), \(r_2>0\). They force no active cycles at \(r_1\) but C active at \(r_2\). The unconditional event has positive probability; therefore \(P_{-r_1}(I-B)>P_{-r_2}(I-B)\).

If the support of B is bipartite, every directed cycle with nonzero weight has even length. Each nonzero permutation-entry product in the expansion of \(P_q(I-B)\) is consequently nonnegative. There is a positive coefficient of strictly positive degree from any nonzero edge, since the corresponding two-cycle has positive weight and inversion length at least one. Thus \(P_q(I-B)\) is strictly increasing for \(q\ge0\) when \(B\ne0\). Together with (12) this gives strict monotonicity on \([-1,\infty)\) for bipartite support. Without bipartiteness odd cycles can make coefficients negative, and this part of the proof does not apply.

For the general A in Theorem 1, let \(D\) be its diagonal matrix of positive diagonal entries. Diagonal unitary conjugation leaves every permutation-entry product unchanged, since the phase factors telescope (or because \(\pi\) is a bijection). Positive diagonal congruence by \(D^{-1/2}\) divides every permutation-entry product by \(\prod_i a_{ii}\). Hence \(D^{-1/2}U^*AU D^{-1/2}=I-B\) has exactly the preceding properties, and \(P_q(A)=(\prod_i a_{ii})P_q(I-B)\). This proves (i), (ii), and (iv).

If the support is a forest, root each tree and choose the unitary phase at its root arbitrarily. Recursively choose the phase at each child so that the corresponding parent-child entry after diagonal unitary conjugation is a negative real number. The reverse entry is its conjugate, hence the same real number. There is no cycle consistency requirement, and isolated phases are arbitrary. Every edge is treated, and the graph is bipartite. If A is real nonnegative with bipartite support, put one sign +1 on one color class of each component and -1 on the other; this changes every positive edge to a negative edge. This proves (iii) and Theorem 1. ∎

## 5. The inversion budget in action and limitations

The key step was (5), not a multiplication identity for ordered blocks. The activation thresholds (10) generally share uniforms across cycles, precisely because inversions of their products need not add. For disjoint crossing transpositions on four positions, the two individual thresholds have exponent 1 after subtracting the shared discount 2, and the pair uniform exponent is 2; each individual cycle is active with probability \(r^3\), both are active with probability \(r^4\), as required. This also illustrates why solely independent cycle activation at probabilities \(r^{L_C}\) would be wrong.

A direct consequence of (12) for all phase-switchable PSD matrices is \(0\le P_{-r}(A)\le\prod_i a_{ii}\) and \(P_{-r}(A)\ge\det A\). These inequalities are not claimed as new in broader matrix classes; the strict dependence on r and the exact joint activation law are the points of the argument.

The class in Theorem 1 includes arbitrary support graphs for real PSD matrices having nonpositive off-diagonal entries, with no graphic restrictions on the negative interval. On the positive interval the theorem includes arbitrary labelled nonnegative PSD matrices with bipartite support, as well as Hermitian matrices of bipartite support whose phases can be made negative simultaneously. Arbitrary Hermitian phases around cycles need not satisfy that hypothesis, and even real PSD matrices may fail it. Moreover positive-q monotonicity for the nonbipartite phase-switchable class is not asserted. Thus this paper proves structured positive cases of Bapat's original assertion, in contrast with Kitamura's reported negative answer in the unrestricted Hermitian setting [7]. It makes no claim to settle the unrestricted real symmetric case.

## 6. Primary sources and distinction from prior work

[1] R. B. Bapat and A. K. Lal, *Inequalities for the q-permanent*, Linear Algebra and its Applications 197–198 (1994), 397–409, https://www.sciencedirect.com/science/article/pii/0024379594904979 . Original monotonicity conjecture and prior structured inequalities.

[2] L. H. Mitchell, *A note on Bapat's q-permanent conjecture*, Operators and Matrices 14 (2020), 915–919, https://files.ele-math.com/articles/oam-14-56.pdf . Positive-definite/positive-semidefinite equivalence, and rank-one and order-three cases.

[3] E. Marques de Sá, *Noncrossing partitions, noncrossing graphs, and q-permanental equations*, Linear Algebra and its Applications 541 (2018), 36–53, DOI 10.1016/j.laa.2017.11.024, actual author preprint https://www.mat.uc.pt/preprints/ps/p1722.pdf . Theorem 6.1 (preprint p. 14) proves monotonicity for noncrossing-labelled forests; Theorem 6.2 treats a noncrossing graph with all-even cycles for entrywise nonnegative positive definite matrices. The same work explains why permutation similarity cannot simply remove an ordering constraint (Corollary 4.5 discussion and related corrections). These are directly relevant prior results. Our extension removes the labelling constraint, admits PSD directly and uses a different random-cycle coupling. We do not claim that monotonicity on the historical noncrossing classes is new.

[4] C. M. da Fonseca, *The mu-permanent revisited* (2018), sections on graph-dependent monotonicity and conjectures. Related corrections and ordered tree results are antecedents.

[5] C. M. da Fonseca and D. D. Goyal, *Real positive definite counterexamples to a monotonicity conjecture for the q-permanent*, arXiv:2611.14694v1 (November 2026), https://arxiv.org/abs/2611.14694 . The current paper distinguishes Bapat's original [-1,1] conjecture from the 2010 extension beyond that interval, supplies positive definite counterexamples at every q>1 to the extension, and explicitly notes the noncrossing-labelling hypothesis missing from an earlier forest statement. The result here concerns the original interval on a restricted support class and, for phase-switchable bipartite support, the positive half-line. Kitamura's earlier October 2026 complex counterexample on the original interval is separately credited in [7]. The q>1 counterexamples of [5] do not contradict this restricted class.

[6] Open Problems in Numerical Linear Algebra, MI-18, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-inequalities-and-norms/MI-18/README.md . The question is the strict comparison for all non-diagonal Hermitian PSD matrices with strictly positive diagonal and \(-1\le q_1<q_2\le1\). The current direct registry page records the October 6, 2026 negative resolution of that unrestricted complex Hermitian assertion (see [7]), as well as a prior exact order-four positive result. Theorems 1(i)–(iii) give positive results on structured support classes in arbitrary dimension.

[7] K. Kitamura, *A Lean disproof of the Bapat–Lal q-permanent monotonicity conjecture* (October 2026), author certificate and formalization at immutable revision https://github.com/KitaKen1/bapat-lal-q-permanent-lean/tree/4200da4fc1a132d69c23fb877795b5b72089544b , reported in https://github.com/ajt60gaibb/OpenProblemsInNLA/issues/329 . Direct public mathematical exposition of the supplied certificate, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-inequalities-and-norms/MI-18/solution.md (especially §§1–4), gives a rank-two complex Gram matrix of order 144 with negative endpoint derivative and a small positive diagonal perturbation producing a positive definite counterexample on [-1,1]. The registry reports Lean verification; we checked the direct conventional exposition, not a fresh Lean replay. This disproof is a distinct antecedent and is fully credited: it does not prove the arbitrary-labelled forest or phase-switchable Stieltjes results here. The positive order-four result recorded in the same current registry is also distinct from the all-order structured theorem.

Current targeted source search found [3] as the direct closest prior and [5] as the recent relevant correction; direct refreshed registry inspection also found the earlier October 2026 disproof [7], missed by stale search-index snippets. Live WRS 14,045 and AIRR 5,298 exact q-permanent, Bapat–Lal, da Fonseca–Goyal, labelled forest and Stieltjes/bipartite aliases returned no corresponding unrestricted-label cycle-coupling result (2027-01-01 23:09 UTC). Independent cold mathematical audits by the prior-screening, combinatorics and director workers all reconstructed Lemma 2, (8)–(12), strictness, phase normalization and the bipartite extension without a gap. The complete own repository tree at 6949dbc2ea50e14fedbc5d67a9d891501f1ff7a9 returned no broad q-permanent/Bapat–Lal/da Fonseca–Goyal aliases. These checks are scoped evidence, not a priority certificate.
