# The exact dissipative-orbit complexity frontier: NP-completeness in discrete time and product-of-exponentials comparison equivalence in continuous time

January 2, 2027. Candidate complete proof, with exact comparisons rather than approximated logarithms.

## 1. Scope and statements

For \(r\) positive diagonal rational contractions
\[
                  A_i=\operatorname{diag}(a_{1i},\ldots,a_{di}),
                      \qquad 0<a_{ji}\le1,
\]
and \(s\) nonpositive diagonal rational generators
\[
                  B_i=-\operatorname{diag}(w_{1i},\ldots,w_{di}),
                      \qquad w_{ji}\ge0,
\]
consider independent nonnegative integer and real clocks, respectively, and a rational initial vector \(x\in\mathbb Q^d\). The mixed orbit consists of the states
\[
 X_j(n,t)=x_j\prod_{i=1}^r a_{ji}^{n_i}\,
                    \exp\left(-\sum_{i=1}^s w_{ji}t_i\right),
 \quad n_i\in\mathbb Z_{\ge0},\quad t_i\in\mathbb R_{\ge0}.
                                                               \tag{1}
\]
The generators commute and are bounded individually, even with respect to the usual Euclidean norm. We ask whether a prescribed rational \(y\in\mathbb Q^d\) belongs to the **full Euclidean closure** of (1). The matrix entries, dimensions, and generator counts are explicitly encoded in ordinary binary notation. This differs from the simultaneous all-clocks-late limit in the parent commuting-system theorem, which is trivial for these particular scalar diagonal dissipative systems, and from closure for compact commuting neutral systems, whose rational point membership is in P by that theorem.

Define \(\mathsf{PoE}\) to be the product-of-exponentials inequality decision problem: given positive binary integers \(a_i,b_j\) and nonnegative binary integer exponents \(e_i,f_j\), decide
\[
                      \prod_i a_i^{e_i}\ge\prod_j b_j^{f_j}.
\]
This is the familiar succinct integer-product comparison studied by Etessami, Stewart and Yannakakis [ESY]. Equivalently it tests the sign of a rational linear combination of logarithms of explicitly given positive rational numbers (clear coefficient denominators and expand rational bases as numerator and denominator). Strict and non-strict sign tests are equivalent under polynomial-time oracle reductions, by reversing the inequality or combining the two orientations. Equality is independently known to be in P. For a fixed total number of bases, comparison is in P by effective linear-forms-in-logarithms bounds [ESY, §3]; for an unbounded number of bases, [ESY] gives polynomial-time comparison conditional on an explicit refinement of ABC due to Baker or on the Lang–Waldschmidt conjecture. We do not claim to solve the comparison complexity problem itself.

**Theorem 1 (discrete diagonal contractions).** With only discrete maps, rational point membership in the full Euclidean closure of (1) is NP-complete under polynomial-time many-one reductions. Hardness holds for \(x=(1,\ldots,1)\), \(y=(1/2,\ldots,1/2)\), and matrices whose every diagonal entry is either \(1\) or \(1/2\), with exactly three entries \(1/2\) in each nontrivial generator. It holds even though the states being asked about in those instances are positive, so closure membership coincides with an actual finite orbit hit. If the number of discrete generators is fixed, the full closure decision problem is in deterministic P. The NP-completeness assertion is not a new first result about general exact commutative matrix-semigroup membership, which is already NP-complete by Babai–Beals–Cai–Ivanyos–Luks [BBCIL]. The contributions are the tightly restricted positive dissipation/closure model and the exact treatment of zero targets.

**Theorem 2 (continuous diagonal contractions).** With only continuous generators, the rational point membership problem for the full Euclidean closure of (1) is polynomial-time Turing equivalent to \(\mathsf{PoE}\). More strongly, the reduction from \(\mathsf{PoE}\) to this closure problem is polynomial-time many-one and produces \(x=(1,\ldots,1)\), rational \(0<y_j\le1\), integer nonpositive diagonal matrices, each with at most two nonzero diagonal entries, and a target that is attained if and only if it lies in the closure. Conversely deterministic polynomial time with an oracle for \(\mathsf{PoE}\) decides the complete full closure problem, including zero target coordinates. In particular it is in P if \(\mathsf{PoE}\) is in P, and only if the comparison problem is in P. This gives an exact number-theoretic comparison barrier rather than merely an upper bound by a potentially large real-oracle feasibility problem. The decision is unconditionally in P if the number of distinct ratios \(y_j/x_j\in(0,1]\) on nonzero target rows is bounded by a fixed constant (for example if dimension is fixed), and in P under either of the explicitly stated [ESY] sufficient conjectures. These are scoped conditional complexity statements, not a proof of those conjectures.

**Corollary 3 (mixed diagonal contractions).** In the full mixed model (1), the closure decision problem is in \(\mathsf{NP}^{\mathsf{PoE}}\), and is both NP-hard and \(\mathsf{PoE}\)-hard by restriction. In particular it is NP-complete if \(\mathsf{PoE}\in\mathsf P\), e.g. under either [ESY] sufficient conjecture. We do not assert a general \(\mathsf{NP}^{\mathsf{PoE}}\)-completeness classification.

The difficult algorithmic direction in Theorem 2 is resolved in §4 by an exact cost-rounding procedure for rational linear programs with logarithmic objective coefficients. It is a Tardos-style variable-fixing argument, implemented using only comparisons of rational linear logarithmic forms, not arithmetic comparisons of arbitrary products of logarithms or access to an exact-real-arithmetic oracle. The explicit proof controls the number and binary sizes of oracle queries. General exact matrix-exponential semigroup membership has a decidability theory using Baker's theorem [OPSW]; the present result concerns the precise bit-complexity barrier in the positive commuting diagonal subclass and its ordinary full Euclidean closure, not general matrix exponential semigroup decision.

## 2. Exact reduction of closure to nonzero rows

Coordinates that are zero initially stay zero, so if \(x_j=0\) and \(y_j\ne0\) reject; otherwise remove such rows. For each remaining \(j\), every finite state has the sign of \(x_j\) and magnitude at most \(|x_j|\), and every limit is either zero or has that sign and still has magnitude at most \(|x_j|\). Reject if these necessary conditions fail. Let \(J_+\) consist of the nonzero target rows and \(J_0\) of the remaining rows (which now have \(x_j\ne0,y_j=0\)). For each \(j\in J_+\), put the positive rational ratio \(q_j=y_j/x_j\in(0,1]\).

Call a discrete generator eligible if \(a_{ji}=1\) for every \(j\in J_+\); call a continuous generator eligible if \(w_{ji}=0\) on every \(j\in J_+\). These are directly testable rational conditions. A necessary condition for closure membership is that every row \(j\in J_0\) is strictly contracted by at least one eligible generator, that is \(a_{ji}<1\) or \(w_{ji}>0\) for some eligible generator.

We prove this necessity and an exact converse. Suppose a sequence of clock vectors yields states converging to \(y\). Every ineligible generator acts strictly contractively on some fixed nonzero target row. Since all other factors in that row are at most one, its clock remains bounded along the sequence: otherwise a subsequence along which it tends to infinity would force that row to zero. After a subsequence, the finitely many ineligible discrete clocks are constant and the finitely many ineligible continuous clocks converge to finite nonnegative limits. Thus their limit factors in any row with \(x_j\ne0\) are positive. If a zero target row sees no eligible strict contraction, all eligible factors there equal one, so it cannot converge to zero. This proves necessity, and also shows that any feasible \(y\) must solve the exact reduced finite-clock system
\[
        \prod_{i\text{ ineligible discrete}} a_{ji}^{n_i}
           \exp\left(-\sum_{i\text{ ineligible continuous}}
                                          w_{ji}t_i\right)=q_j
                    \quad(j\in J_+).                             \tag{2}
\]
Conversely suppose the zero-row eligibility test passes and (2) has nonnegative integer and real clock solutions of the specified types. Hold every ineligible clock at its solution value and send **all** eligible clocks simultaneously to infinity. Their action is the identity on \(J_+\), so those rows equal their target exactly at all times along the sequence. Each row of \(J_0\) now decays to zero by at least one eligible strict contraction. The surviving states converge to \(y\). Thus the two tests are necessary and sufficient. No search over which clocks should diverge is required.

If \(J_+\) is empty, (2) is vacuous, so the zero-row eligibility test alone is the answer. A system with no effective generators has only its original state. If all effective target rows are nonzero, every eligible generator acts trivially on all of them, and closure membership is equivalent to actual attainment at finite clocks. These observations apply separately to both pure models and to the mixed one.

This reduction is a consequence of all scalar factors lying in \((0,1]\). It would fail for sign changes, individual unbounded growth, or general noncommuting matrices, since gains could offset losses. We make no claims in those more general settings.

## 3. The discrete theorem

First the upper bound. We have the finite system of rational multiplicative equations in (2) after discarding eligible maps. Let \(L\) be the entire binary input length. Each positive rational ratio \(q_j\le1\) satisfies \(-\log q_j\le C L\) for a universal \(C\): the ratio of positive rational input numbers has numerator and denominator bit lengths bounded by a constant times \(L\). For every effective ineligible generator choose a row \(j\in J_+\) with \(a_{ji}<1\). Its denominator is at most \(2^L\) in reduced form, hence
\[
            -\log a_{ji}\ge1-a_{ji}\ge2^{-L}.
\]
Taking logarithms in the positive equation (2) shows \(n_i(-\log a_{ji})\le-\log q_j\), since every term is nonnegative in that negative logarithm. Thus any solution has
\[
                         0\le n_i\le C L2^L .                     \tag{3}
\]
Every exponent has polynomial binary size even when its value is exponential. To verify a guessed exponent vector, compare in each row the two rational products by the \(\mathsf{PoE}\) **equality** algorithm of [ESY, Proposition 2.1] (not the inequality problem). Alternatively one may compute the exact multiplicative lattice on the union of the rational entries and row targets, using the polynomial algebraic relation theorem of Combot [C] specialized to rational numbers. Both approaches avoid expanding the potentially exponential-length products and use polynomial time. Therefore the closure problem is in NP.

For the hardness, reduce the standard Exact Cover by 3-Sets problem (X3C): an explicitly listed universe of \(d\) elements and a collection \(C_1,\ldots,C_r\) of three-element subsets, decide whether a disjoint subcollection covers each element exactly once. This is NP-complete. For each set define
\[
              a_{ji}= \begin{cases}1/2,&j\in C_i,\\1,&j\notin C_i.\end{cases}
\]
Take the initial vector all ones and target all \(1/2\). The input is polynomial and all target rows are positive. Each generator is ineligible since its set is nonempty. Hence membership in the closure is equivalent by §2 to the exact equations \(2^{-\sum_{i:j\in C_i}n_i}=1/2\), or \(\sum_{i:j\in C_i}n_i=1\) for every element \(j\). Every generator appears in some such equation, forcing \(n_i\in\{0,1\}\). The selected generators thus encode exactly an exact cover. Conversely an exact cover reaches the prescribed vector in finitely many generator applications. This reduction proves all the advertised restrictions and NP-completeness.

For a fixed generator count, a direct route is [BBCIL]'s polynomial algorithm for exact finite membership in fixed-generated commuting rational matrix semigroups, applied after §2 to diagonal matrices on the positive target rows, with the diagonal target entries \(q_j\). To see explicitly how our reduced system fits the theorem or to avoid relying on a broader finite-time result, compute the multiplicative relation lattice for the union of all entries and targets by [C]. In a given row, membership of the integer exponent vector (with target exponent \(-1\)) in this character lattice encodes precisely the multiplicative equation. Stack all these equations with auxiliary integer lattice coordinates. Exact integer linear algebra (Smith or Hermite normal form) computes the affine integer solution lattice projected onto the original \(n\)-coordinates, or certifies that it is empty. If nonempty, it has the form \(n_0+Wz\) with a polynomial-size rational/integer description and at most \(r\) independent integer parameters \(z\); obtaining the lattice of projected solutions uses ordinary projection of integer kernel generators and integer normal form, not real relaxation. Finally impose \(n_0+Wz\ge0\) by Lenstra's fixed-dimensional integer linear programming algorithm. Since \(r\) is fixed this is polynomial time, even if \(d\) varies. The zero-row test in §2 is plainly polynomial. This proves Theorem 1 completely.

## 4. A cost-log exact linear programming algorithm using only PoE comparison

We isolate an algorithmic lemma to be used for the continuous theorem. The structure is classical cost rounding and fixing (Tardos [T]); we give the details needed to show that no comparison other than signs of *linear forms in logarithms* is required. Let
\[
                  \mathcal P=\{z\in\mathbb R^n:Hz=b,\ z\ge0\}
                                                               \tag{4}
\]
be a nonempty bounded rational polytope in standard form, with rational \(H,b\). Input the objective vector \(c\) by explicitly specifying each coordinate as a rational linear combination of logarithms \(\log u_1,\ldots,\log u_m\) of positive rational numbers. We claim that an exact minimizer of \(c^Tz\) over (4), as a rational feasible vector, can be found in deterministic polynomial time with a \(\mathsf{PoE}\) comparison oracle. Oracle calls use ordinary binary rational linear coefficient data of polynomial size. This is true even when no known polynomial-bit numerical approximation could resolve all relevant near-linear logarithmic relations.

Clear denominators in each row of \(H,b\), making the constraints integral with polynomial bit length. Choose a binary integer \(\Delta\ge1\) bounding the absolute value of every square minor of \(H\), including the empty minor 1; for instance \(\Delta=n!(1+\max_{ij}|H_{ij}|)^n\). This has polynomial bit length and also bounds all minors of submatrices formed by deleting columns and selecting independent rows. We recursively delete variables proved to be zero in every exact \(c\)-minimizer. The feasible set on the remaining variables stays nonempty and bounded, because we will only delete variables zero in every true optimum. Extend any resulting solution by zeros to recover a solution of the original problem.

Consider a stage, working in its current \(n'\le n\) coordinates, and denote the current constraint matrix and objective by \(H',c'\). Let \(H_0\) be independent rows of \(H'\), and let \(P\) be the Euclidean orthogonal projector onto \(\ker H'\):
\[
              P=I-H_0^T(H_0H_0^T)^{-1}H_0
\]
if there are nonzero rows, otherwise \(P=I\). This rational matrix is computed with polynomial bit length by exact rational linear algebra, since \(H'\) is a submatrix of the original rational input. Put \(p=Pc'\). Every component is still a specified rational linear form in the original logarithms, with polynomial-size rational coefficients. If \(p=0\), then \(c'\) lies in the row space of \(H'\), so \(c'^Tz\) is constant on (4); any rational feasible point, found by ordinary rational LP, is a minimizer, and we are done. Test this case by exact sign queries.

Otherwise choose an index with \(|p_j|=\|p\|_\infty>0\), comparing linear forms and determining their signs with the oracle. Choose the integer \(K=10n^2\Delta\), of polynomial bit size, and the positive scaling factor \(\tau=\|p\|_\infty/K\). Define the rounded integer objective
\[
                     \widetilde c_i=\left\lceil p_i/\tau\right\rceil.
                                                               \tag{5}
\]
It has all entries in \([-K,K]\). We never compute \(\tau\) as an approximate real or form a symbolic reciprocal of a logarithm. Instead, each integer ceiling in (5) is found by binary search over \([-K,K]\) with tests of the sign of \(Kp_i-h|p_j|\) for candidate integers \(h\); since the sign of \(p_j\) is already known, these are rational linear logarithmic forms. Each such test is a \(\mathsf{PoE}\) comparison: clear rational coefficient denominators (binary size polynomial in the vector length), convert each rational logarithm to the difference of its numerator and denominator logarithms, and move negative powers to the opposite side. All bases and powers are explicitly binary and polynomial size. Equality can also be decided by testing both weak inequality directions. The number of binary search steps is \(O(\log(K+1))\), polynomial. The original real objective is only projected linearly, and no multiplication of two logarithms ever occurs.

Solve the ordinary rational linear program with objective \(\widetilde c\) on the current feasible set. It has rational primal and dual optimal vectors \(\widetilde z,\widetilde y\), computable in polynomial time by an exact rational LP algorithm (the constraint bounds and rounded objective bit lengths are polynomial). Its dual slack is
\[
                  s=\widetilde c-H'^T\widetilde y\ge0,\qquad
                     s_i\widetilde z_i=0                         \tag{6}
\]
by complementary slackness. The sign convention is for minimizing \(c^Tz\) subject to \(H'z=b,z\ge0\); dual feasibility is \(H'^T\widetilde y\le\widetilde c\). Since \(P\) is a Euclidean orthogonal projector and \(P H'^T=0\), we have \(Ps=P\widetilde c\). The rounding error \(\varepsilon=\widetilde c-p/\tau\) satisfies \(0\le\varepsilon_i<1\). Therefore
\[
  \|s\|_2\ge\|Ps\|_2
   =\|p/\tau+P\varepsilon\|_2
   \ge K-\sqrt{n'},
\]
using \(\|p/\tau\|_\infty=K\) and \(\|P\|_{2\to2}\le1\). Some slack satisfies
\[
                  s_j\ge(K-\sqrt{n'})/\sqrt{n'}> n\Delta .
                                                               \tag{7}
\]
The strict inequality follows from our deliberately large \(K\), \(n\ge1,\Delta\ge1\). Such an index is found by comparing exact rational slack entries. We prove that every true minimum of the original \(c'\) objective in this stage has zero \(j\)-th coordinate, so this variable can be deleted safely.

### 4.1. Conformal circuit lemma

We need a bounded integer circuit in a prescribed sign cone. Let \(g^0\in\ker H'\) be a real vector with \(g^0_j>0\). There exists a nonzero integer vector \(g\in\ker H'\) such that \(g_j>0\), its coordinates have the signs of \(g^0\) or are zero, and
\[
                         \|g\|_1\le n\Delta\,g_j.                \tag{8}
\]
Here is a self-contained proof. Let \(I=\operatorname{supp}(g^0)\). In the real cone
\[
 \{u\in\ker H':u_i=0\ (i\notin I),\
                          u_i\operatorname{sgn}(g^0_i)\ge0\ (i\in I)\}
\]
normalize by the sum of the nonnegative signed coordinates, \(\sum_{i\in I}\operatorname{sgn}(g^0_i)u_i=1\). This gives a nonempty compact polytope: the coordinates have prescribed signs and their absolute sum is one. The normalized \(g^0\) belongs to it, with a positive \(j\)-th entry. Being a convex combination of its vertices, it has some vertex \(u\) with positive \(j\)-th entry. If the kernel of \(H'\) supported on \(S=\operatorname{supp}(u)\) had dimension at least two, it would contain a nonzero vector \(h\) with zero signed-coordinate sum (one homogeneous linear equation). Both \(u+\epsilon h\) and \(u-\epsilon h\) would then satisfy the same normalization and sign constraints for sufficiently small \(\epsilon>0\), because all coordinates of \(u\) on \(S\) are strictly nonzero and \(h\) vanishes off \(S\). This contradicts that \(u\) is a vertex. Thus the supported kernel has dimension exactly one.

The rank of the submatrix of \(H'\) with columns \(S\) is \(|S|-1\). Choose that many independent rows. The signed maximal column-deletion minors of the resulting \((|S|-1)\)-by-\(|S|\) integer matrix give a nonzero integer null vector by cofactor expansion (when \(|S|=1\), use the empty minor). It is also a null vector for all original rows because the selected rows span the rowspace on these columns. Extend it by zeros off \(S\), and choose its overall sign so that it is a positive multiple of \(u\). All its entries have absolute value at most \(\Delta\); in particular \(g_j\) is a strictly positive integer, hence at least one. Therefore \(\|g\|_1\le|S|\Delta\le n\Delta\le n\Delta g_j\). Its signs are conformal with those of \(u\), and hence \(g^0\), proving (8).

### 4.2. Exact variable fixing despite objective rounding

Let \(z^*\) be any exact minimizer of the true objective \(c'\). It exists because the current polytope is compact and nonempty. If \(z_j^*>0\) for the slack index in (7), (6) implies \(\widetilde z_j=0\). The difference \(g^0=z^*-\widetilde z\) lies in \(\ker H'\), with \(g^0_j>0\). Apply §4.1 to obtain \(g\). Since a positive coordinate of \(g\) is a positive coordinate of \(g^0\), the corresponding \(z^*\)-coordinate is strictly positive. All negative \(g\)-coordinates are harmless for decreasing in the direction \(-g\). Thus \(z^*-\epsilon g\) is feasible for small enough positive \(\epsilon\), and true optimality implies
\[
                  c'^Tg\le0,\qquad p^Tg=c'^Tg\le0.              \tag{9}
\]
The second equality holds since \(g\in\ker H'\) and \(P\) is the orthogonal projector. On the other hand, whenever \(g_i<0\), conformity means \(z_i^*-\widetilde z_i<0\), hence \(\widetilde z_i>0\); (6) gives \(s_i=0\). All positive \(g\)-coordinates have nonnegative dual slack. Therefore
\[
                \widetilde c^Tg=s^Tg\ge s_jg_j
                                     >n\Delta g_j\ge\|g\|_1 .    \tag{10}
\]
The equality uses \(H'g=0\), and the last two inequalities are (7),(8). Yet \(\widetilde c=p/\tau+\varepsilon\), where \(|\varepsilon_i|\le1\). By (9) this gives \(\widetilde c^Tg\le\varepsilon^Tg\le\|g\|_1\), contradicting (10). It follows that \(z_j^*=0\). This is a statement about every exact optimum, not merely about the rounded solution. Deleting coordinate \(j\) hence preserves the original optimal value and an optimal feasible point.

Repeat until the projected objective is zero or no variables remain. There are at most \(n\) variable-deletion stages. Each stage uses a rational projection formula with polynomial-size coefficients, a polynomial number of exact logarithmic sign queries to produce the bounded integer objective (5), and one ordinary rational LP solve with polynomial-size data. The current \(c'\) is merely a subvector of the original \(c\) (variables fixed at zero); projections are recomputed directly from the current rational constraints rather than repeatedly composing large symbolic expressions. All query sizes and arithmetic overhead are polynomial in the original input. The final rational solution, extended by zeros, is an exact optimizer for the original logarithmic objective. This proves the algorithmic lemma. Its use of a rounded bounded cost and a variable-fixing certificate is in the spirit of [T], while the explicit sign-oracle implementation above establishes exactly which operations are needed here. No unsupported assumption of polynomial numerical precision or general exact transcendental LP arithmetic is used.

## 5. The continuous theorem: reduction to a logarithmic cone and its exact solution

Under §2 with only continuous generators, (2) is the linear real cone-membership question
\[
                        W t=b,\quad t\ge0,\qquad
                   b_j=\log(1/q_j)\quad(j\in J_+),              \tag{11}
\]
where \(W\) is the rational nonnegative rate matrix of the ineligible generators restricted to the nonzero target rows. Let \(C\) be the finitely generated rational cone of columns of \(W\). By Farkas's lemma (or elementary closed-polyhedral-cone separation), \(b\in C\) is equivalent to \(b^Tv\ge0\) for every real vector \(v\) with \(W^Tv\ge0\). This in turn is equivalent to
\[
                  \min_{v:W^Tv\ge0,\ -1\le v_j\le1} b^Tv\ge0.
                                                               \tag{12}
\]
If there is a strict negative separating vector anywhere in the dual cone, scale it by a positive factor to lie in the box; if no such vector exists the minimum is zero (the origin is feasible). The polytope in (12) is nonempty, rational, bounded, and has explicit inequalities. Convert it to bounded nonnegative standard form by shifting \(v\) by the all-ones vector, adding upper-bound slacks and nonnegative slacks for the inequalities \(W^Tv\ge0\). The new coordinates and slacks are all bounded because \(v\) lies in a fixed box; there is no artificial unbounded slack direction. The transformed objective has the original logarithmic coefficients on the shifted coordinates, zero coefficients on slacks, and a constant \(-\sum_j b_j\). This constant does not affect its minimizer. The algorithm of §4 finds an exact rational minimizer of (12) in deterministic polynomial time with a \(\mathsf{PoE}\) oracle. Evaluating whether its objective is nonnegative requires just one further exact logarithmic sign query. This proves the upper reduction in Theorem 2, including the complete closure test in §2. If the number of distinct ratios \(q_j\) is fixed, every comparison contains only a fixed number of distinct positive rational bases (at most twice that many integer numerators and denominators), so [ESY]'s fixed-base polynomial result makes the algorithm unconditionally polynomial. If their stated Baker or Lang–Waldschmidt conjecture holds, their unrestricted comparison algorithm is polynomial as well.

For the lower reduction we give an elementary rational cone construction that exactly encodes any \(\mathsf{PoE}\) comparison. Rewrite its input as
\[
                         \sum_{j=1}^d c_j\log u_j\ge0,           \tag{13}
\]
where \(u_j\) are positive integers at least one and \(c_j\) are signed binary integers; simply list all numerator and denominator bases of the original comparison with the corresponding signed exponents. Let
\[
                C_c=\{v\in\mathbb R_{\ge0}^d:c^Tv\ge0\}.
\]
Construct an explicit list of nonnegative integer ray generators for this cone:

- For each \(i\) with \(c_i\ge0\), include the coordinate ray \(e_i\).
- For each pair \(i,j\) with \(c_i>0,\ c_j<0\), include \((-c_j)e_i+c_i e_j\).

All these vectors lie in \(C_c\), are nonnegative, and each has at most two nonzero entries. The list has length at most \(d+d^2\) and coefficients of polynomial bit length. To prove that it generates the whole cone, take \(v\ge0\) satisfying \(c^Tv\ge0\). Regard the positive indices \(i\) as supplies \(s_i=c_i v_i\), and the negative indices \(j\) as demands \(d_j=(-c_j)v_j\). Total supply is at least total demand. Hence nonnegative allocations \(m_{ij}\) exist with column sums \(d_j\) and row sums at most \(s_i\), by filling the demands from the supplies one by one. A multiple \(m_{ij}/[c_i(-c_j)]\) of the pair ray supplies exactly \(m_{ij}/c_i\) in coordinate \(i\) and \(m_{ij}/(-c_j)\) in coordinate \(j\). All negative coordinates are thus filled; any remaining positive-coordinate mass and all \(c_i=0\) coordinates can be filled by the included coordinate rays. This proves the cone identity, including cases with empty positive or negative index groups (no positive supply forces all negative demands to vanish; if there are no negative indices the cone is simply the relevant orthant). If the list is empty, include a harmless zero ray.

For each listed ray \(g_i\), set the rational continuous generator \(B_i=-\operatorname{diag}(g_i)\), initial vector \(x=(1,\ldots,1)\), and rational target \(y_j=1/u_j\). The matrices are integer nonpositive diagonal, at most two nonzero entries per matrix. Every target coordinate is positive. Hence by §2 its membership in the full closure is equivalent to finite attainment, which by the scalar exponential equation is precisely
\[
                 (\log u_1,\ldots,\log u_d)\in C_c .
\]
The components \(\log u_j\) are nonnegative, so that is equivalent to (13). The reduction has polynomial size, does not construct \(\prod u_j^{c_j}\), and works even for very large binary exponents. This proves the many-one lower reduction from \(\mathsf{PoE}\) and completes Theorem 2. In particular the unbounded-generator, variable-dimension exact continuous closure problem in this very simple dissipative subclass has precisely the product-of-exponentials comparison barrier, in the stated polynomial Turing sense. We make no complexity assumption resolving which side of that barrier is P.

## 6. The mixed model

For arbitrary mixtures of discrete and continuous diagonal contractions of (1), apply §2. Every ineligible discrete clock has the exponent bound (3), because all discrete and continuous contraction terms contribute nonnegative amounts after taking the negative logarithm of each nonzero row. Guess these exponents in polynomially many bits. The remaining equations in the continuous clocks are
\[
              Wt=\bigl(\log(1/q_j)+
                   \sum_i n_i\log a_{ji}\bigr)_{j\in J_+},
                  \qquad t\ge0 .
\]
The right-hand side now consists of rational-linear (indeed integer-weighted, apart from the unit coefficient on the target log) combinations of explicitly supplied logarithms. It may have negative entries, in which case cone membership will correctly reject; the algorithm of §§4–5 did not require any sign condition on the objective logarithmic vector. Its binary coefficients have polynomial lengths by (3). Apply the same Farkas dual bounded-polytope comparison and logarithmic-cost algorithm, using a \(\mathsf{PoE}\) oracle. This gives a nondeterministic polynomial-time decision algorithm with that oracle. Hardness from the pure discrete model and separately from the pure continuous model is immediate by using no generators of the other type (or a single neutral zero generator). Thus if \(\mathsf{PoE}\in\mathsf P\), mixed closure membership is NP-complete. We do not infer an unconditional exact class unless those comparison signs are available. The classification does not extend automatically to general rational affine/commuting non-diagonal dissipative systems where spectral projectors or Jordan factors can introduce new constraints.

## 7. Exact antecedents and comparison with the compact theorem

[BBCIL] László Babai, Robert Beals, Jin-Yi Cai, Gábor Ivanyos, Eugene M. Luks, *Multiplicative equations over commuting matrices*, SODA 1996, actual author group report DIMACS TR 95-32 https://archive.dimacs.rutgers.edu/TechnicalReports/abstracts/1995/95-32.html . Its primary abstract states exact finite semigroup membership is NP-complete for variable generator count and polynomial for fixed generator count, and signed group membership is polynomial with explicit affine-lattice solutions. This unrestricted exact membership complexity is expressly credited; our X3C proof isolates the positive diagonal contraction/full-closure scope and §2 covers vanishing-target limits. We do not claim a first general semigroup NP-completeness theorem.

[OPSW] Joël Ouaknine, Amaury Pouly, João Sousa Pinto, James Worrell, *On the decidability of membership in matrix-exponential semigroups*, JACM 66(2) (2019), actual author abstract and full-paper link https://people.mpi-sws.org/~joel/publications/matrix-exponential17abs.html . This proves exact matrix-exponential semigroup membership decidability under commutation and undecidability in general, using integer-programming versions with transcendental constants and Baker's theorem. That decidability and linear logarithmic reformulation theme is antecedent, not claimed new. Here the restricted positive diagonal subclass admits an exact bit-complexity equivalence with the succinct product-inequality problem, by an explicit sign-only logarithmic cost optimization proof, and full Euclidean closure is handled including zero targets.

[DOW] J. D'Costa, J. Ouaknine, J. Worrell, *Nonnegativity Problems for Matrix Semigroups*, STACS 2024, actual author's PDF https://people.mpi-sws.org/~joel/publications/matrix-nonnegativity24.pdf , §§4.2–4.3, Problem 13 and Theorem 14 pp. 6–8. Their strict homogeneous IP-log problem uses a **constraint matrix with logarithmic entries** arising from joint eigenvalue dominance, and an integer modular phase condition; their decision result uses Schanuel's conjecture and general rational expressions in logarithms arising from Fourier--Motzkin elimination. This is a pertinent but different model. Here the constraint matrix in the cone and its rational Farkas polytope is rational, with logarithms only in the right-hand-side/objective vector. Section 4 avoids any multiplication of logarithms and uses only comparisons of rational linear logarithmic forms, giving a polynomial oracle reduction without a Schanuel assumption. We make no extension to general log-coefficient matrices or their non-negativity/dominance problem.

[ESY] Kousha Etessami, Alistair Stewart, Mihalis Yannakakis, *A note on the complexity of comparing succinctly represented integers, with an application to maximum probability parsing*, ACM Transactions on Computation Theory 6(2) (2014), actual arXiv:1304.5429v2 https://arxiv.org/abs/1304.5429 . Its Problems 1 and 2 are precisely succinct product equality and inequality, with polynomial equality, unconditional fixed-base comparison and the stated sufficient conjectures for polynomial unbounded-base comparison. No first arithmetic comparison result is claimed.

[T] Éva Tardos, *A strongly polynomial algorithm to solve combinatorial linear programs*, Operations Research 34(2) (1986), 250–256, actual https://doi.org/10.1287/opre.34.2.250 . Cost rounding and variable fixing are a classical algorithmic framework; we explicitly credit them. Our §4 proves in detail the oracle simulation in which the only nonrational operations are signs of rational linear logarithmic expressions, not generic real-oracle arithmetic, and controls all coefficient sizes. Standard rational LP solvers, Farkas's lemma, integer normal form and fixed-dimensional integer linear programming are classical ingredients. [C] Thierry Combot, *Computing linear relations between algebraic numbers*, Math. Comp. 95 (2026), 999–1022, DOI 10.1090/mcom/4081, Theorem 1 (polynomial multiplicative relation algorithm) is optional for our discrete proof and is credited. [X3C] Classical NP-completeness of Exact Cover by 3-Sets, as in Garey–Johnson, *Computers and Intractability* (1979), problem SP2.

[FT/DVZ] András Frank and Éva Tardos, *An application of simultaneous Diophantine approximation in combinatorial optimization*, Combinatorica 7 (1987), 49–65; Daniel Dadush, László A. Végh and Giacomo Zambelli, *On finding exact solutions of linear programs in the oracle model*, SODA 2022, actual author PDF https://personal.lse.ac.uk/veghl/papers/Dadush-Vegh-Zambelli-SODA-2022.pdf , pp. 2701–2703, Theorem 1.1 and its remarks. The latter explicitly describes the former short-objective rounding method and proves cost-independent real-arithmetic complexity for much broader separation-oracle inputs. These are additional relevant optimization antecedents. The explicit rational-coefficient linear-form sign-oracle simulation in §4 is specialized to the present input model and no priority for general exact real-cost optimization is claimed.

[OAI] OpenAI, *Strongly polynomial linear programming*, dated November 24, 2026, actual manuscript https://www.alphaxiv.org/abs/2612.openai-strongly-polynomial-linear-programming.pdf , Theorem 1 and §1.2. Its much broader asserted result uses ordered-field scalar arithmetic, including multiplication and division, with arbitrary real coefficient data, and bit-length guarantees for rational data. Its own logarithmic compression in §5 concerns ratios of minors and different arithmetic conventions. Our application neither assumes that result nor claims a new strongly polynomial general real-arithmetic LP algorithm. It works with explicitly rational constraints and a sign oracle for rational linear combinations of input logarithms; products of logarithms or comparable arbitrary real expressions are never needed.

The prior independently audited rational point orbit closure theorem [P] and its commuting mixed semilinear compact-schedule sequel show polynomial algorithms for a much different compact neutral regime (and the all-independent-clocks-late limit after common peripheral projection for individually bounded commuting systems). This paper does not contradict those results: for positive diagonal dissipation the all-clocks-late limit is simply a rational zero/peripheral projection, while full closure can retain selected finite clocks with arithmetic feasibility constraints. The present complexity frontier is specifically the full closure in the positive dissipative model (1).

Exact own canonical gate: personally retrieved complete nontruncated recursive trees at actual main e2d775d1e8c71f1ade9e28a1b49000a46a4ae98b, Algebra 4599, Algorithms 38, Archive 20, Complexity-Theory 94, Complexity 20, Computer-Science 567, Control-Theory 41, Convex-Optimization 9, Dynamical-Systems 224, Dynamics 29, Linear-Algebra 871, Logic 37, Number-Theory 3485, Optimization 886, Papers 160, Quantum-Information 777, Theoretical-Computer-Science 1837, notes 3236, papers 89. Broad ProductOfExponentials/Etessami/PoE/LogCone/Tardos/DiagonalDynamics/OrbitClosure/CommutingSemigroup aliases found only the explicitly credited own published orbit and hyperplane limit parents, plus unrelated nilpotent-semigroup isomorphism. Independent direct and native exact current gate at 17:24 UTC, AIRR 5,408 live and WRS 14,045 live. Two independent normalized claim rankings for full dissipative diagonal cone-log PoE orbit closure and restricted positive commuting membership complexity produced no exact counterpart; nearest native Frobenius algebraic orbit closure, automatic address closure, semigroup perfect powers and numerical proportion semigroup are distinct. Closest exact public antecedents [ESY], [BBCIL], [OPSW], [T] and [DOW] credited above; no exact full-closure diagonal PoE equivalence or this application of a sign-only log-cost oracle optimizer retrieved. Independent cold mathematical reconstruction: combinatorics lane HARD (35,967-byte mathematical version), prior lane HARD (37,443-byte source-updated version), both checking all mathematical sections, including zero-row eligibility and finite clocks, exact-cover hardness, projected logarithmic sign rounding, conformal supported-kernel vertex, cofactor bound, slack contradiction, rational dual box, and two-coordinate cone rays. Director independently reconstructed the complete mathematical proof and reported HARD on the same arguments and exact source scope. Final freeze January 2, 2027; no general polynomial-time sign comparison theorem, Lean formalization, or external refereeing is asserted.
