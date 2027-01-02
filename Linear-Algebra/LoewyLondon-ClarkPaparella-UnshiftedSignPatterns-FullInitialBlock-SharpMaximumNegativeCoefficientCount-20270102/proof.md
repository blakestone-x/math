# Exact unshifted sign arithmetic for conventional nonnegative-matrix preservers with a full initial block, and the maximum possible number of negative coefficients

January 2, 2027.

## 1. Source and statement

For fixed integer n≥1 let \({\cal P}_n\) be the classical Loewy–London cone of real polynomials p such that \(p(A)\ge0\) entrywise for every real entrywise nonnegative n-by-n matrix A. Here p(A) is the conventional matrix polynomial. Clark–Paparella, *Polynomials that preserve nonnegative matrices*, LAA 637 (2022), 110–118, arXiv:2109.03360, actual https://arxiv.org/pdf/2109.03360 [CP], Corollary 4.2 and Theorem 4.11 show that the first and last n coefficients of every such polynomial are nonnegative. Their Corollaries 4.5/4.9 give the necessary nonnegativity of every residue-class subpolynomial for all moduli at most n, by the cyclic permutation matrices. Loewy, *Proof of a conjecture on polynomials preserving nonnegative matrices*, LAA 676 (2023), 267–276, actual https://arxiv.org/pdf/2202.00110 [L], Theorem 2, proves the existence of negative center examples at degree 2n and strictness of the dimension inclusions. These existing results are credited; neither is reproved as a priority claim.

Our preceding walk-Newton sign-characterization paper [W] gives a complete rational convex-hull criterion for prescribed coefficient signs and an eventual common degree-shift arithmetic criterion. We now establish a simpler exact arithmetic criterion for **unshifted** sign patterns whenever all first n coefficients are prescribed strictly positive. This yields the sharp maximum possible count of negative coefficients for every order and degree and extends to arbitrary entire-series signs with this same initial block. It is not a full numerical-amplitude criterion or an assertion that every polynomial with the admitted signs preserves matrix nonnegativity.

Let \(E,F\subset\mathbb Z_{\ge0}\) be disjoint finite sets of prescribed strictly positive and strictly negative coefficient degrees, respectively; all other coefficients are zero. A sign pattern is realizable if there exist coefficients with these exact signs defining a member of \({\cal P}_n\).

**Theorem 1 (complete unshifted criterion with initial block).** Assume
\[
                       \{0,1,\ldots,n-1\}\subseteq E.
\tag{1}
\]
Then the sign pattern is realizable in \({\cal P}_n\) if and only if
\[
 \forall m\in F,\quad\forall l\in\{1,\ldots,n\},\quad
 \exists e\in E:\qquad e>m,\qquad e\equiv m\pmod l .
\tag{2}
\]
There is no common degree shift and no restriction on the cardinality of F. Any strictly positive coefficients on E can be prescribed in advance; the negative coefficients on F may be chosen sufficiently small in magnitude. The case F empty is vacuous and consists of the usual nonnegative-coefficient polynomials.

**Corollary 2 (sharp maximum negative coefficient count).** For every integer degree bound d≥0, the maximum number of strictly negative coefficients among all \(p\in{\cal P}_n\) with degree at most d equals
\[
                           \max(0,d-2n+1).
\tag{3}
\]
For d≥2n, the maximum is achieved by a polynomial of degree exactly d whose first n and last n coefficients are strictly positive and whose entire intervening block consists of strictly negative coefficients. More generally, when d≥2n, **any** choice of positive, negative or zero signs on the middle block is realizable if the first and last n degrees are prescribed positive. This proves sharp sufficiency of the full first/last positive-block condition; CP's first/last nonnegative restriction alone was a necessary condition, not a sufficiency statement for arbitrary numerical magnitudes.

## 2. Credited convex criterion and cycle necessary condition

For each ordered pair i,j of vertices in the complete directed n-vertex graph with loops, write \(W_m(i,j)\subset\mathbb Z_{\ge0}^{n^2}\) for the directed edge-count vectors of walks of length m from i to j. The count vector of a length-zero walk from i to itself is zero; there is no length-zero walk between distinct vertices.

The exact theorem of [W] is that E,F is realizable if and only if, for every negative m and ordered endpoint pair,
\[
 W_m(i,j)\subseteq
       \operatorname{conv}\bigcup_{e\in E}W_e(i,j).
\tag{4}
\]
For clarity the sufficiency used below is elementary: the monomial associated to a walk count vector \(\alpha=\sum_s\theta_s\beta_s\) in this convex hull is bounded by \(\sum_s\theta_s X^{\beta_s}\) for every positive entry matrix X, by weighted AM–GM applied to its individual entries. The bound extends to entries zero by continuity. Each \(\beta_s\) appears with positive integer multiplicity in a positive-degree matrix entry. Summing over the finitely many negative walks bounds each negative matrix power entry by a fixed finite constant times the sum of positive matrix power entries. Taking the negative coefficient magnitudes sufficiently small relative to the least chosen positive coefficient gives the claimed preservation. The necessity of (4) uses strict separating linear weights and positive entries \(X_{ab}=t^{u_{ab}}\), as in [W]. This companion uses only sufficiency and the elementary cycle test from [CP].

For necessity of (2), fix any l≤n and use the directed l-cycle with all its edges of common positive weight t, isolated vertices filling the total order n. Select an initial vertex and the endpoint reached after m steps on this cycle. The corresponding entry of p(A) is exactly the scalar subpolynomial on the degrees congruent to m modulo l; this remains true for an initial=final endpoint and for the loop case l=1. Its coefficient at m is strictly negative. A scalar polynomial nonnegative for every t>0 with such a negative coefficient must have at least one strictly positive coefficient at a larger degree, because otherwise its leading nonzero coefficient would be negative. Thus (2) is necessary, for every m,l.

## 3. Unshifted sufficiency by circulation interpolation

Assume (1),(2). Every negative degree m lies at least n, because E and F are disjoint. Fix an arbitrary walk count vector \(\alpha\in W_m(i,j)\) of that length. We construct directly the convex representation in (4), without any quantitative lower bound on the number of cycle repetitions.

Loop-erase the walk to obtain a simple directed path from i to j with count vector \(\beta\le\alpha\) coordinatewise. Explicitly delete each subwalk between two instances of the same vertex until no vertex repeats; this leaves the same endpoints and uses only original edges. If i=j, use the empty path. Its length \(h=\sum_{ab}\beta_{ab}\) is at most n−1, including h=0 if i=j. Hence \(\beta\in W_h(i,j)\) belongs to a positive degree by (1).

The remaining directed edge counts \(\alpha-\beta\) form a nonnegative integral circulation. They are nonzero because m≥n>h. Decompose the circulation into simple directed cycle count vectors \(\gamma_1,\ldots,\gamma_s\) with positive integral multiplicities \(b_1,\ldots,b_s\):
\[
                     \alpha-\beta=\sum_{t=1}^{s}b_t\gamma_t .
\tag{5}
\]
Existence is the elementary directed circulation decomposition: while positive counts remain, follow outgoing positive edges until a vertex repeats; the resulting simple cycle may be subtracted by its least positive multiplicity, preserving balance and eliminating at least one edge from the remaining support. Repeat finitely many times. Each cycle has length \(l_t=\sum\gamma_t\in[1,n]\). Every edge and vertex on every cycle already belongs to the support of the original walk.

By (2), for each t there is a positive integer \(q_t\) with \(m+q_t l_t\in E\). Then
\[
                  \alpha+q_t\gamma_t\in W_{m+q_t l_t}(i,j).
\tag{6}
\]
To see this directly, choose any occurrence in the original walk of a vertex on the selected cycle (such an occurrence exists because the cycle edges are in its support). Insert q_t full traversals of that cycle at this vertex and continue with the original walk. It is a valid directed walk with the same endpoints and exactly the new edge counts; the original walk need not have contained this particular cycle contiguously. This handles loops, closed walks and cycles not adjacent to the simple path in (5).

Define the positive rational weights
\[
 \theta_0=\left(1+\sum_{t=1}^{s}\frac{b_t}{q_t}\right)^{-1},
 \qquad \theta_t=\theta_0\,\frac{b_t}{q_t}\quad(1\le t\le s).
\]
They sum to one, and (5) gives the exact identity
\[
 \begin{aligned}
 \theta_0\beta+\sum_t\theta_t(\alpha+q_t\gamma_t)
 &=\theta_0\beta+(1-\theta_0)\alpha
                      +\theta_0\sum_t b_t\gamma_t\\
 &=\alpha.
 \end{aligned}
\tag{7}
\]
Every count vector on the left belongs to an E-degree, by the simple path condition (1) and by (6). Thus (4) holds for every negative m and every endpoint pair, proving sufficiency. This interpolation uses the same elementary circulation decomposition as [W] but in a different convex combination: instead of removing many equal-cycle copies, we keep the entire original walk in every upper vector, and interpolate back to its short positive path. Consequently no large shift or cycle-multiplicity condition is required when the initial positive block is available.

## 4. Complete count extremum and arbitrary interior signs

Any negative coefficient at degree m in a polynomial of degree at most d must have both a smaller and a larger positive coefficient congruent to m modulo n, by the n-cycle test and the first/last nonzero coefficient behavior of scalar polynomials nonnegative on \((0,\infty)\). Thus \(m\ge n\) and \(m\le d-n\), proving the elementary upper bound in (3), including the case \(d<2n\). This also follows from [CP]'s first/last coefficient restrictions. For d<2n the bound zero is attained, for example by \(x^d\).

For d≥2n prescribe positive signs on \(0,\ldots,n-1\) and \(d-n+1,\ldots,d\). The latter set is a block of n consecutive integers. For every m in the middle range \(n\le m\le d-n\) and every modulus \(l\le n\), that last positive block contains an e with e≡m modulo l and e>m. Therefore the condition (2) holds regardless of which of the middle signs are selected as negative; all other middle degrees may be positive or zero. By Theorem 1 these signs are jointly realizable, not merely realizable one negative coefficient at a time under incompatible coefficient choices. In particular choose every middle degree strictly negative. There are exactly d−2n+1 such degrees, attaining (3), and the polynomial has degree exactly d. This proves all assertions.

No claim about the largest possible negative magnitudes jointly, or the complete coefficient cone, is made. In particular even when the first and last blocks are positive, condition (2) is a realizability result, not numerical sufficiency for arbitrary magnitudes.


## 5. Arbitrary entire series signs with the full initial block

The same arithmetic criterion is exact for entire **conventional** matrix-function preserving power series, with no finiteness restriction on the two coefficient-sign sets. This is in the setting of Bharali–Holtz, *Functions preserving nonnegativity of matrices*, SIAM J. Matrix Anal. Appl. 30 (2008), 84–101, https://arxiv.org/abs/math/0511325 [BH], explicitly a study of entire matrix functions of fixed order; their necessary and special-class sufficient tests are credited. We do not claim the full classification of numerical entire functions.

**Theorem 3 (entire extension).** Let \(E,F\subset\mathbb Z_{\ge0}\) be arbitrary disjoint sets, either finite or infinite, with the complete initial block \(\{0,\ldots,n-1\}\subseteq E\). There exists an entire function
\[
 g(z)=\sum_{e\in E}c_e z^e-\sum_{m\in F}b_m z^m,\qquad c_e>0,\ b_m>0,
\tag{8}
\]
such that \(g(A)\) is entrywise nonnegative for every entrywise nonnegative real n-by-n matrix A if and only if (2) holds. Furthermore the positive coefficients \(c_e>0\) may be prescribed as any already convergent entire positive series, without adjusting them; the negative coefficients can then be chosen. Zero coefficients outside E∪F are exact. If no magnitudes are prescribed, \(c_e=1/e!\) is one admissible starting choice.

Necessity follows by the same l-cycle test as in §2, now applied to the absolutely convergent scalar series in a fixed residue class. If the negative coefficient at m has no positive coefficient at any larger degree in that residue, all positive terms in the tested entry lie in a finite polynomial of degree strictly less than m. At argument t>0 the additional negative terms are nonpositive, so the negative term at m dominates that finite positive polynomial as t→∞. This contradicts the required nonnegativity. Therefore (2) is still necessary even when infinitely many negative terms are present.

For sufficiency fix m∈F and choose one e_{m,l}>m from E satisfying (2) for each of the finitely many l≤n. Let
\[
             E_m=\{0,\ldots,n-1\}\cup\{e_{m,l}:1\le l\le n\}.
\]
This is a finite subset of E. The convex interpolation (7) takes place entirely among walk vectors of degrees in this finite set, because each lower path has length at most n−1 and each cycle length at most n. By the weighted AM–GM argument in §2, summing over all length-m walks at fixed endpoints gives the pointwise entrywise bound
\[
             A^m\le n^m\sum_{e\in E_m} A^e
 \qquad(A\ge0\text{ entrywise}).
\tag{9}
\]
For fixed n≥1, n^m is at least the number of walks of length m between specified endpoints (m≥n≥1). The statement is uniform over all nonnegative A, including zeros by continuity.

Given the prescribed entire positive coefficient sequence, let
\[
 0<b_m\le \min\left\{\frac1{m!},\
      \frac{2^{-m-1}}{n^m}\min_{e\in E_m} c_e\right\}.
\tag{10}
\]
Every minimum is strictly positive because E_m is finite and all c_e>0. The second series in (8) then has infinite radius of convergence by the factorial bound. Both scalar series are entire and their matrix series converge absolutely in any fixed submultiplicative matrix norm for each A: the norms of the terms are at most \(c_e\|A\|^e\) or \(b_m\|A\|^m\), respectively, and the numerical entire series converge at every finite \(\|A\|\). Thus subtraction and passage to infinite sums are justified without any uniform bound on A.

By (9),(10) we have for each fixed nonnegative A,
\[
  \sum_{m\in F}b_m A^m
   \le_{\rm entrywise}
      \sum_{m\in F}2^{-m-1}\sum_{e\in E_m}c_e A^e
   \le_{\rm entrywise}
      \left(\sum_{m\in F}2^{-m-1}\right)
                              \sum_{e\in E}c_e A^e
   \le_{\rm entrywise}\sum_{e\in E}c_e A^e .
\]
Every series in the comparison is nonnegative entrywise; the argument may also be applied first to finite negative subsets and then to their increasing limit by absolute convergence. This proves \(g(A)\ge0\) and realizes exactly the prescribed signs, retaining all chosen positive coefficients. If F is empty the same result holds without any budget argument. No default sign or hidden extra coefficient is introduced.

As a simple example, with every initial degree \(0,\ldots,n-1\) positive, one may prescribe arbitrary signs on all higher coefficients so long as the positive set has an element above every requested negative degree in its congruence class for each l≤n. In particular an unbounded positive subsequence in every residue class of every modulus l≤n suffices for all possible remaining signs, even infinitely many negatives. This is sharp by the cycle test.


## 6. Sources and exact distinction

[CP] Clark–Paparella, *Polynomials that preserve nonnegative matrices*, LAA 637 (2022), 110–118, https://arxiv.org/pdf/2109.03360 . Actual Corollaries 4.2, 4.5/4.9 and Theorems 4.11–4.12 directly read and credited as the coefficient restrictions and lower/upper degree bounds.

[L] R. Loewy, *Proof of a conjecture on polynomials preserving nonnegative matrices*, LAA 676 (2023), 267–276, https://arxiv.org/pdf/2202.00110 . Actual Theorem 2 and its simple-cycle deletion/repetition proof directly read. The strict hierarchy and existence of negative coefficient at degree 2n are prior.

[W] *Exact sign patterns of Loewy–London nonnegative-matrix polynomial preservers: walk-count convexity and the eventual cycle arithmetic criterion*, January 2 2027, immutable https://github.com/blakestone-x/math/blob/883af6920aa16c4063d5b644f9bb8af4add009db/Linear-Algebra/LoewyLondon-ClarkPaparella-NonnegativeMatrixPolynomialPreservers-ExactSignPatterns-WalkNewtonConvexity-EventualCycleArithmetic-20270102/proof.md . Actual Theorems 1–3 (convex walk condition, first single negative degree n, and eventual shift) as established in that independent companion. The unshifted multi-negative condition with a full first positive block and sharp maximal negative count of this note are separate consequences of the new interpolation (7), not claims for the already-published companion alone.

Own category-independent tree at 883af6920aa16c4063d5b644f9bb8af4add009db returns only the [W] parent as relevant. Fresh independent current-prior and cold checks pending.

## Final independent verification (January 2, 2027)

Independent cold audits by the Director and the combinatorics lane reconstructed the circulation convex interpolation, upper-residue necessity and simultaneous coefficient budget, exact sharp count, and entire absolute matrix norm convergence; both returned HARD. The independent prior lane's current broader search identified Clark–Paparella, Loewy, BCK, and arXiv:2401.01471 (monomial-input preservers only); no matching simultaneous all-middle-negatives sign theorem was found. The monomial residue tests are antecedent; the proof here establishes sufficiency simultaneously on every nonnegative matrix. Raw WRS 14,045 / AIRR 5,372 title and abstract gate at 10:27 UTC had no matching result. Scope is prescribed signs and existence of suitable magnitudes, not full numerical coefficient cone.
