# Exact power-profile norm orders for Wishart matrix words and an algebraic comparison procedure

January 1, 2027. Candidate for independent review.

## Abstract

For the normalized large-dimensional Wishart limit we determine the precise order of the norm of every fixed run pattern with arbitrary polynomially varying positive integer exponents. The answer is a finite min-plus recursion on the exponents of growth, involving deletion of runs and merging adjacent surviving runs of the same color. If all runs grow with comparable powers, the normalized limiting norm of an \(m\)-run word is exactly of order \(r^{-3(m-1)/4}\), whereas the grouped word is of order \(r^{-3/4}\). The general recursion determines exactly when the ratio tends to zero at a polynomial rate: for both colors with positive growth, this happens if and only if the positive-growth runs, after dropping the bounded ones and merging namesake runs, have at least three alternating color blocks. Strong Gaussian asymptotic freeness transfers each strict comparison for sufficiently large *fixed* profiles to probability-one limiting grouped dominance for real square Wishart matrices. We also give a finite rational polynomial system deciding the comparison of the two limiting norms for every fixed unscaled word, including equality. The system uses periodic colored noncrossing pairings and real quantifier elimination, and gives a small exact certificate of strict grouped dominance for the first deterministically bad word \(A^2BAB\). In fact every nongrouped binary word of length at most seven has strictly smaller free-limit norm than the grouped comparator, including all thirteen shortest invalid words classified in the source. In particular the shortest published counterexample is atypical in the square Wishart model, and the scaled run classes supply infinitely many further positive cases of the recent Steinerberger–Lavault question. Neither the unrestricted fixed-word inequality nor random violation probabilities on the algebraic equality set are asserted.

## 1. Source and statements

Stefan Steinerberger's *Some open problems*, January 6, 2025, §57, asks about word rearrangements for two positive definite matrices. Antoine Lavault [1], *Exact Classification, Unitarily Invariant Norms, Multi-Matrix Breakdown, and Extremal Ratios for Matrix Product Rearrangements*, Hexagon 2612.05301v1, actual §8, question 1, printed p.18, https://hexagonmath.org/pdf/2612.05301v1 , recalls the further probabilistic question. It asks whether for a fixed deterministically invalid word, including \(A^2BAB\), the measure of violating \(n\times n\) positive definite matrix pairs tends to zero in a natural model such as Wishart. Townsend's MI-36 [2] fixes the real independent square Wishart model:
\[
 A_N=G_NG_N^{T}/N,\qquad B_N=H_NH_N^T/N ,
\]
with independent real standard Gaussian matrices. A word \(w\) in \(A,B\) contains \(p\) occurrences of \(A\) and \(q\) of \(B\); the comparator is \(A^pB^q\). We take ordinary operator norm on finite matrices.

Let \(a,b\) denote free Marchenko–Pastur variables of parameter one in the faithful reduced free product, with operator norms \(4\), and write
\[
 X=a/4,\quad Y=b/4.
\]
These are positive norm-one contractions. The common probability law \(\mu\) of \(a,b\) has density \(\frac{\sqrt{4-t}}{2\pi\sqrt t}\) on \(0<t<4\), and moments \(C_j=\frac1{j+1}\binom{2j}{j}\). Its normalized version is the distribution of \(X,Y\).

A run pattern is a finite sequence \(c_1,\ldots,c_m\) from \(\{X,Y\}\) with adjacent colors different. A run word is
\[
 W(\mathbf n)=c_1^{n_1}\cdots c_m^{n_m},\qquad n_j\in\mathbb N_{\ge1}.
\]
The empty word is the identity. If a subset of runs is deleted, the remaining adjacent powers of the same variable are combined by adding their integer exponents, producing a new run word.

**Theorem A (finite recursive norm comparison).** Put
\[
 M(n)=\frac{C_n}{4^n},\qquad L(n)=\sqrt{\frac{C_{2n}}{4^{2n}}}.
\]
For every finite positive-integer run word define the explicit positive number \(F(W)\) recursively by \(F(1)=1\) and
\[
 F(W)=\max\left\{
 \max_{1\le i\le m}\prod_{j\ne i}L(n_j),\
 \max_{\varnothing\ne S\subseteq[m]}
       \left(\prod_{j\in S}M(n_j)\right) F(W\setminus S)
 \right\}.                                                     \tag{1}
\]
Here \(W\setminus S\) means the merged surviving word. There are finite constants \(0<c_m\le C_m'<\infty\), depending only on the number of runs and *not* on the positive integer exponents, such that
\[
 c_m F(W)\le \|W(X,Y)\|\le C'_m F(W).                           \tag{2}
\]
The constants need not be asymptotically sharp; the finite recursion absorbs all possible scalar contractions and merges.

**Theorem B (exact power-profile phase).** Fix arbitrary nonnegative real growth exponents \(h_1,\ldots,h_m\), and positive integer exponents \(n_j(r)\asymp r^{h_j}\) as \(r\to\infty\). In particular zero growth means bounded positive integer exponents. Define \(E(\mathbf h)=0\) for the empty word, and otherwise
\[
 E(\mathbf h)=\min\left\{
   \sum_j h_j-\max_j h_j,\
   \min_{\varnothing\ne S\subseteq[m]}
      \left(2\sum_{j\in S}h_j+E(\operatorname{merge}(\mathbf h\setminus S))\right)
 \right\}.                                                      \tag{3}
\]
The remaining colors are retained; when adjacent surviving equal colors are merged, their growth exponents combine by maximum. Then
\[
 \|W(\mathbf n(r))\|=\Theta(r^{-3E(\mathbf h)/4}).                \tag{4}
\]

If both colors occur, put \(H_X=\max_{c_j=X}h_j\) and \(H_Y=\max_{c_j=Y}h_j\). The grouped comparator with totals \(p(r)=\sum_{c_j=X}n_j(r)\) and \(q(r)=\sum_{c_j=Y}n_j(r)\) satisfies
\[
 \|X^{p(r)}Y^{q(r)}\|=\Theta(r^{-3\min(H_X,H_Y)/4}),\qquad
 E(\mathbf h)\ge\min(H_X,H_Y).                                  \tag{5}
\]
If \(H_X,H_Y>0\), strictness in the second inequality is equivalent to the positive-growth color sequence having at least three alternating blocks after deletion of zero-growth runs and merger of equal consecutive colors. In particular, for every \(m\ge3\) and every run word with all growth exponents equal to \(h>0\),
\[
 E=h(m-1),\qquad
 \frac{\|W(\mathbf n(r))\|}{\|X^{p(r)}Y^{q(r)}\|}
          =\Theta(r^{-3h(m-2)/4}).                              \tag{6}
\]
This holds for any fixed choices of colors and any offsets and multiplicative constants in the exponent growth.

For every profile in the strict part of (5), all sufficiently large *fixed* \(r\) give a strict free-limit norm comparison. Consequently, with run exponents frozen at that \(r\), the probability that the Wishart word exceeds its grouped comparator tends to zero as \(N\to\infty\). This is a sequential statement \(r\) large first, then \(N\) large, not a simultaneous strong-convergence claim for words of diverging degree with \(N\).

**Theorem C (exact algebraic comparison of fixed word limits).** For every positive finite word \(w\) in \(A,B\), the limiting operator norm of its value at independent real square Wishart matrices is a positive real algebraic number admitting a finite first-order description and a rational arithmetic algorithm for isolating it. The comparison of its limit with the grouped word's limit, including exact equality, is thus decidable. If the limits are distinct, the limiting violation probability is zero or one according to their order. For the source's explicit invalid word \(A^2BAB\), the strict comparison is
\[
 \|a^2bab\|\le 3^5<\|a^3b^2\|.                                  \tag{7}
\]
Here the norms in (7) refer to the unnormalized free Marchenko–Pastur variables. The right inequality and the left upper certificate are reduced to exact integer recurrences in §6. In addition, for all binary words of length at most seven with both colors, the limit is strictly smaller than the grouped comparator unless the word is one of the two grouped orders, in which case equality holds algebraically and identically for every pair of finite matrices. No extrapolation from floating-point samples is used.

The construction addresses broad power families, arbitrary fixed-word *algebraic comparison*, and all nongrouped words through length seven, including the specific first bad word. It does not assert a general sign theorem for all fixed words, and a comparison algorithm for limiting norms cannot by itself decide random probabilities at equal limits.

## 2. Positive Jacobi model

For one semicircular variable of variance one, its cyclic Hilbert space can be represented using the Jacobi operator \(J_0=S+S^*\) on \(\ell^2(\mathbb N_0)\), where \(S e_j=e_{j+1}\); the state is the vector state at \(e_0\). Indeed the moments of the vacuum count nonnegative Dyck paths, giving the even Catalan moments and vanishing odd moments, hence exactly the semicircular law. The squared operator preserves the even subspace, which is cyclic for the squared variable: on the basis \(f_j=e_{2j}\), it has matrix
\[
 J f_0=f_0+f_1,\qquad
 J f_j=f_{j-1}+2f_j+f_{j+1}\quad(j\ge1).                        \tag{8}
\]
This cyclic representation is the Marchenko–Pastur variable of parameter one, because its moments are exactly the Catalan moments and its law has compact support. Its norm is \(4\), either by the law or using arbitrary long constant blocks in the tail of (8). We use \(T=J/4\) for the normalized variable. Thus \(T^n\) has nonnegative entries, \(M(n)=\langle f_0,T^n f_0\rangle\), \(L(n)=\|T^n f_0\|\), and
\[
 L_0(n)=\|(1-|f_0\rangle\langle f_0|)T^n f_0\|
       =\sqrt{L(n)^2-M(n)^2}.                                  \tag{9}
\]
Since the distribution is not concentrated at a point, \(L_0(n)>0\). The Catalan asymptotic \(C_n/4^n\sim(\pi n^3)^{-1/2}\), obtained directly from Stirling's formula, implies absolute constants such that uniformly over positive integers,
\[
 M(n)\asymp n^{-3/2},\qquad L(n)\asymp n^{-3/4},\qquad
 L_0(n)\asymp L(n).                                             \tag{10}
\]
The last statement follows from \(M(n)^2/L(n)^2\to 0\) and strict positivity for each of the finitely many smaller \(n\). We always have \(0<L_0(n)\le L(n)\le1\).

A second elementary fact about the nonnegative tridiagonal matrix \(T\) is
\[
 (T^n)_{jj}\ge(T^n)_{00}=M(n),\qquad j\ge0.                      \tag{11}
\]
Each length-\(n\) closed walk contributing to the matrix entry at \(0\) stays in \(\mathbb N_0\). Translate it by \(j\). It is then an admissible closed walk at \(j\), with every weight at least the old weight: off-diagonal weights remain \(1/4\), and diagonal weights at positive indices increase relative to the root weight \(1/4\). The translation is injective and each walk contributes nonnegatively. This proves (11) by the finite walk expansion.

Let \(\mathcal H_X,\mathcal H_Y\) denote two copies of this Hilbert space, with distinguished vacuum vector \(f_0\) and orthogonal complement \(\mathcal H_c^0\) spanned by positive-index basis vectors. Form the usual reduced free product Hilbert space
\[
 \mathcal H=\mathbb C\Omega\oplus
 \bigoplus_{\ell\ge1}\ \bigoplus_{\substack{c_1,\dots,c_\ell\\
                                           c_i\ne c_{i+1}}}
       \mathcal H_{c_1}^0\otimes\cdots\otimes\mathcal H_{c_\ell}^0.
                                                                  \tag{12}
\]
For each color \(c\), factor this space as
\(\mathcal H_c\otimes\mathcal H^{(\ne c)}\), where the second factor consists of the vacuum and words whose leading color is not \(c\); the identification deletes \(f_0\) and prepends a positive-index vector. Let \(c\) act as \(T\otimes I\) in this decomposition. This is the standard reduced free product representation with state at \(\Omega\), gives the prescribed laws and freeness, and has faithful trace on the resulting reduced free product C*-algebra; the usual proof of faithfulness for tracial free product spaces follows from their commuting right actions and cyclicity of \(\Omega\). It is therefore an exact norm model for \(X,Y\). Equivalently one can define free Marchenko–Pastur variables by this model from the outset.

The basis of \(\Omega\) and the alternating tensors of the positive-index vectors is orthonormal. In this common basis every \(c^n\) is entrywise nonnegative, since in its own decomposition it is just copies of \(T^n\). By (11) we have the crucial entrywise order, in the common basis,
\[
              c^n\succeq_{\rm ew} M(n)I.                       \tag{13}
\]
This is not an operator-order inequality; \(c^n\) has spectrum touching zero. It is *entrywise* order on the specified basis only.

We use the elementary fact that for bounded operators on an \(\ell^2\) basis, if \(0\le_{\rm ew} D\le_{\rm ew} E\), then \(\|D\|\le\|E\|\): for any finite-support vector \(\xi\), \(|D\xi|\le D|\xi|\le E|\xi|\) coordinatewise, and pass to the norm and then by density. Products of bounded nonnegative-entry matrices preserve the entrywise order. This follows by summing the nonnegative coordinate products; the series converges by Cauchy–Schwarz on the row and column. Thus (13) can be applied to any selected run in a product even though the two colors do not commute.

## 3. Reduced word upper bound and pivot lower bound

We give a direct proof of exactly the estimates needed for (1). Let \(a_i=c_i^{n_i}\), \(\mu_i=M(n_i)\), and \(\widehat a_i=a_i-\mu_i I\). The factors are self-adjoint, \(0\le a_i\le I\); in particular \(\|\widehat a_i\|\le1\), \(\widehat a_i f_0\in\mathcal H_{c_i}^0\) has norm \(L_0(n_i)\) in its own factor, and is nonnegative in the positive-index basis.

### 3.1. Upper bound for centered alternating words

In the factorization of (12) for color \(c_i\), the centered factor has a block matrix relative to \(f_0\oplus\mathcal H_{c_i}^0\) with zero scalar vacuum entry. Its three blocks are a creation operator from empty/different head to a new \(c_i\)-head, annihilation from a \(c_i\)-head to its tail, and a preserving operator from a \(c_i\)-head to a \(c_i\)-head. The creation and annihilation operators have norm \(L_0(n_i)\); the preserving block has norm at most \(\|\widehat a_i\|\le1\).

Apply these blocks from the rightmost factor of a centered alternating word. Any nonzero term first has a suffix of annihilations (possibly absent). The first non-annihilation block is creation or preservation, in the sense of the three choices above. It leaves a nonvacuum head with its own color, so by alternation every subsequent factor must be creation: it cannot annihilate or preserve a different-colored head. If there is no non-annihilation block, every factor annihilates. Thus there are at most \(m+1\) patterns with no preservation and at most \(m\) patterns with one preservation. Taking products of block norms and summing proves
\[
 \|\widehat a_1\cdots\widehat a_m\|
 \le (m+1)\prod_j L_0(n_j)+
              \sum_i\prod_{j\ne i}L_0(n_j)
 \le (2m+1)\max_i\prod_{j\ne i}L(n_j).                           \tag{14}
\]
This is the elementary one-word case of a reduced free product Khintchine-type estimate. The general Ricard–Xu theory [5] is older; the three-block argument here is included to make the precise constants and lack of a rank/redundancy assumption transparent.

### 3.2. Lower bound at any pivot

Fix any \(1\le i\le m\). For each \(j\ne i\), write
\[
 v_j=(a_j-\mu_j I)f_0,\qquad \eta_j=v_j/\|v_j\|.
\]
Both are supported on positive indices and have nonnegative coefficients. Choose a positive-coefficient unit vector \(\xi\in\mathcal H_{c_i}^0\) with finite support so far out in the Jacobi basis that
\[
 \|T^{n_i}\xi\|\ge1-\varepsilon,\qquad
 T^{n_i}\xi\in\mathcal H_{c_i}^0.                                \tag{15}
\]
For example take a normalized constant block of very large length, entirely above index \(n_i\). On its interior \(T\xi=\xi\); the discrepancy at its endpoints has norm tending to zero as the block grows. Since \(\|T\|\le1\), for the fixed exponent \(n_i\) the telescoping identity yields \(\|(T^{n_i}-I)\xi\|\le n_i\|(T-I)\xi\|\), giving the norm estimate. The finite propagation \(n_i\) of the tridiagonal power prevents any root coefficient for such a far-out vector. This construction permits any positive \(\varepsilon\), with support depending on the exponent.

Use the unit input vector in (12)
\[
 \eta_m\otimes\eta_{m-1}\otimes\cdots\otimes\eta_{i+1}
                    \otimes \xi ,                             \tag{16}
\]
or simply \(\xi\) if \(i=m\). The tensors are valid alternating tensors because their colors are the reversed suffix of the original alternating pattern. All their coordinates are nonnegative.

In the action of \(a_m\), keep just the component that annihilates the leading \(\eta_m\)-head. This component has scalar coefficient
\(\langle f_0,T^{n_m}\eta_m\rangle=\|v_m\|=L_0(n_m)\).
It has nonnegative coordinates and leaves the tail of (16). Repeat for \(a_{m-1},\ldots,a_{i+1}\). At \(a_i\), keep the preserving component \(T^{n_i}\xi\), which has the required support and lower norm by (15). For \(a_{i-1},\ldots,a_1\), keep the new head component \(v_j\) of creation from a different-colored head. The product's output contains coordinatewise this particular nonnegative contribution: every applied \(a_j\) has nonnegative entries, and discarding components in a common orthonormal coordinate subspace never increases a coordinate; the selected operations are exactly such coordinate components at each step. The norm of the final displayed contribution is
\[
 \|T^{n_i}\xi\|\prod_{j\ne i}L_0(n_j).
\]
No cancellation with other histories is possible. Let \(\varepsilon\downarrow0\), and use (10). This proves, uniformly in all exponents,
\[
 \|a_1\cdots a_m\|\ge\max_i\prod_{j\ne i}L_0(n_j)
 \ge c^{m-1}\max_i\prod_{j\ne i}L(n_j)                           \tag{17}
\]
with some absolute \(c>0\). This lower bound applies at every pivot even if it lies in the middle of the word; taking an arbitrary vector in a one-factor Hilbert space alone would not suffice.

## 4. Proof of the recursive comparison and power-profile phase

By (13), deletion of any nonempty subset \(S\) of the original run indices gives the entrywise comparison, and hence the norm comparison
\[
 \|W\|\ge\left(\prod_{j\in S}M(n_j)\right)\|W\setminus S\|.       \tag{18}
\]
The nondeleted powers in the original product are retained in order and merge exactly if they become adjacent and have the same color. Equations (17) and (18), induction on the number of runs, and the maximum defining \(F\) prove the lower half of (2). More explicitly if \(c_0=1\) and
\(c_m=\min(c^{m-1},c_0,\ldots,c_{m-1})\) with \(0<c\le1\), each term in the maximum is bounded from below after multiplying by \(c_m\).

For the upper half, expand the centered word:
\[
 \widehat a_1\cdots\widehat a_m
 =\sum_{S\subseteq[m]}(-1)^{|S|}
      \left(\prod_{j\in S}M(n_j)\right)(W\setminus S).
\]
This identity is just multiplication in original order; only scalar identities are removed, so the merging interpretation is exact. Rearranging the empty-subset term and applying (14) gives
\[
 \|W\|\le(2m+1)\max_i\prod_{j\ne i}L(n_j)
     +\sum_{\varnothing\ne S\subseteq[m]}
        \left(\prod_{j\in S}M(n_j)\right)\|W\setminus S\|.        \tag{19}
\]
Each remaining word has strictly fewer runs, so induction and (1) prove the upper bound with, for example, \(C'_0=1\) and
\(C'_m=(2m+1)+(2^m-1)\max_{k<m}C'_k\).
This proves Theorem A entirely independently of the probabilistic transfer.

Now take \(n_j(r)\asymp r^{h_j}\). By (10),
\[
 M(n_j(r))=\Theta(r^{-3h_j/2}),\quad
 L(n_j(r))=\Theta(r^{-3h_j/4}).
\]
A sum of any fixed finite positive number of exponent sequences of the specified growth is of order \(r^{\max h_j}\). Therefore after each merging in (1) the exponents of growth combine exactly by maximum. Substituting the power bounds in (1) and inducting proves \(F(W)=\Theta(r^{-3E(\mathbf h)/4})\): the largest among finitely many positive power orders corresponds to the smallest exponent in (3). Equation (2) proves (4). No leading constants are claimed from this comparison.

For two alternating runs with growth exponents \(a,b\ge0\), the first option in (3) is \(\min(a,b)\); any deletion option has cost at least \(2\min(a,b)\), so \(E=\min(a,b)\). Applying this to the two totals proves the first assertion of (5).

For the second assertion, induct on \(m\). If one color is absent, or \(H_X H_Y=0\), the target lower bound is zero and follows from nonnegativity of every term defining \(E\). Otherwise let \(h_*=\min(H_X,H_Y)>0\). The first option in (3) omits only one growth exponent, so it retains a maximal exponent of the other color and is at least \(h_*\). Consider a deletion option. If each color still has a maximal exponent that survives, both maximal values remain the same after merging, and by induction the remaining \(E\) is at least \(h_*\). If one color loses all of its maxima, some deleted exponent is at least \(h_*\), and the deletion cost alone is at least \(2h_*>h_*\). This proves \(E\ge h_*\).

Moreover a deletion of any strictly positive growth exponent always produces a term strictly exceeding \(h_*\): either a maximal exponent is lost, as just discussed, or both maxima survive and the positive deletion cost is added to a residual \(E\ge h_*\). Thus equality could arise in a deletion option only by removing exclusively zero-growth runs. Deleting zero-growth indices and performing the ordinary merges does not change the sequence of positive-growth colors after merging it separately; in particular its number of alternating blocks is unchanged. If that number is at least three, then there are at least three strictly positive exponents. The first option \(\sum h_j-\max h_j\) strictly exceeds \(h_*\), since after removing one maximal exponent it still includes an opposite-color maximal exponent and at least one other positive exponent. By induction every zero-growth-only deletion also has strictly larger residual \(E\). Hence \(E>h_*\).

Conversely if there are exactly two positive-growth blocks after the deletion and merger, delete all zero-growth runs in one step (if none, the word is itself two-run). The residual merged two-run profile has maximal exponent \(H_X,H_Y\), giving \(E=h_*\) and zero deletion cost. The lower bound already proved gives equality. Both colors were assumed to have positive growth, so the reduced positive sequence cannot have fewer than two blocks. This proves the strictness criterion.

In the uniformly scaled case \(h_j=h>0\), compute \(E=h(m-1)\) by a direct induction. Its first option has that value. If \(k=|S|\ge1\) runs are deleted and the merged remaining number of runs is \(m'>0\), then \(m'\ge m-2k\): each removal of a run can additionally merge at most one neighboring pair. All remaining growth exponents are still \(h\). The deletion option is \(2kh+h(m'-1)\ge h(m-1)\). If no run remains, the cost is \(2mh\ge h(m-1)\). Thus equality holds at the first option; this proves (6).

## 5. Fixed real Wishart transfer

For completeness we verify the precise imported strong asymptotic freeness needed for the real model, so that the limit is not based only on normalized moments. We use Bandeira–Boedihardjo–van Handel [3], Theorem 2.10(b), actual printed p.12 in arXiv:2108.06312, https://arxiv.org/pdf/2108.06312#page=12 . This theorem states strong asymptotic freeness of independent self-adjoint matrices with jointly Gaussian entries when their mean matrices tend to zero, their expected squares tend to identity, and \(v(H)=\|\operatorname{Cov}(\operatorname{vec}H)\|^{1/2}=o((\log N)^{-3/2})\). Its norm conclusion holds almost surely for every fixed noncommutative polynomial.

For the real Ginibre matrix \(G_N/\sqrt N\) set
\[
 S_N=(G_N+G_N^T)/\sqrt{2N},\qquad
 T_N=(G_N-G_N^T)/(i\sqrt{2N}).
\]
Both are Hermitian. Their real Gaussian coefficients are independent: each off-diagonal pair of original real independent normals decomposes into its independent sum and difference, while the diagonal contributes only to \(S_N\). They have zero means, expected squares \((1+1/N)I\) and \((1-1/N)I\), respectively, and covariance operator norms at most \(2/N\). Indeed the scaled independent Gaussian coefficient matrices are orthogonal in Hilbert–Schmidt inner product, with squared norms at most \(2/N\); this gives the stated covariance bound. Thus the \(v\) hypothesis holds. Both analogous matrices formed from \(H_N\) are independent of these two. The theorem therefore yields a strongly convergent family of four free standard semicircular variables \(s_1,t_1,s_2,t_2\).

Since \(G_N/\sqrt N=(S_N+iT_N)/\sqrt2\) and likewise for \(H_N\), the Wishart matrices are the fixed noncommutative polynomial images converging strongly to \(c_1c_1^*,c_2c_2^*\), where \(c_i=(s_i+it_i)/\sqrt2\) are free circular elements. The two free positive limits each have Marchenko–Pastur law of parameter one. This standard circular-square identification follows directly from the free semicircular noncrossing pairing formula applied to the alternating \(c_i,c_i^*\) word; its moments are the Catalan counts, and the faithful trace and compact support determine the norm and law. The pair is free because their two sets of underlying semicirculars are disjoint free families. Thus the earlier reduced free product model applies exactly.

Multiplication of both variables by \(1/4\) multiplies the value of any fixed word, and its grouped comparator, by the same positive scalar \(4^{-(p+q)}\). Consequently strict inequalities in the normalized free model are equally strict in the Wishart limits. By almost-sure strong convergence for the two fixed polynomials, the strict inequality persists almost surely eventually, implying the claimed probability convergence by bounded convergence. For the profile results select \(r\) sufficiently large that the strict asymptotic ratio is less than one, and keep that integer word fixed during \(N\to\infty\). Nothing in the argument asserts joint limits in growing word-degree and growing dimension.

## 6. Algebraic comparison and exact smallest-bad-word certificate

This section works with \(a,b\) unnormalized. Since they have the same joint distribution as two free standard semicircular squares, write them as \(s^2,t^2\) for free standard semicirculars \(s,t\). For a fixed word \(w\) of length \(d=p+q\), form the cyclic word \(C\) by reversing \(w\), concatenating with \(w\), and replacing each letter by its double. It thus has length \(D=4d\), and has the property that positions \(2j,2j+1\) in its zero-based indexing have the same color. Continuing this word periodically defines a two-color string \(c_i\), with \(i\in\mathbb Z/D\mathbb Z\). Let \(N_i(\ell)\) count noncrossing perfect matchings of the interval of \(2\ell\) positions beginning at phase \(i\), subject to every pair joining equal colors. The empty matching gives \(N_i(0)=1\). Matching the first position to its partner leaves an independent inside interval and outside interval, yielding exactly
\[
 N_i(\ell)=\sum_{\substack{0\le r<\ell\\ c_i=c_{i+2r+1}}}
                 N_{i+1}(r)N_{i+2r+2}(\ell-r-1).              \tag{20}
\]
These are finite integer computations for any \(\ell\).

The free Wick pairing formula for the standard semicircular family counts such matchings, with all contributions of size one, giving
\[
 N_0(2dm)=\tau((w(a,b)^*w(a,b))^m).
\]
Faithfulness of the trace implies the usual positive-operator moment-root limit; specifically \(\lim_{m\to\infty}N_0(2dm)^{1/(2m)}=\|w(a,b)\|\). To see this directly, for a positive bounded element the spectral probability measure under a faithful trace has support containing its largest spectral value, because every nonzero positive continuous function of the element has positive trace. Its high moments yield that largest value. Apply this to \(w^*w\) and take square roots.

Introduce the series for each pair of phases of the same parity,
\[
 F_{ij}(z)=\sum_{\substack{\ell\ge0\\i+2\ell\equiv j\pmod D}}
                           N_i(\ell)z^\ell .
\]
For phases of opposite parity define \(F_{ij}=0\). Splitting (20) according to the residue of the partner position gives the finite polynomial system
\[
 F_{ij}=\delta_{ij}
       +z\sum_{\substack{k\not\equiv i\bmod2\\c_k=c_i}}
                       F_{i+1,k}F_{k+1,j},                    \tag{21}
\]
for \(i\equiv j\bmod2\), with all phases taken modulo \(D\). Conversely iteration from all-zero series of the right side of (21) gives the series counted by (20). Indeed each iteration counts finite-depth binary inside/outside decompositions of the matchings, and every finite matching arises after finitely many iterations. All coefficients are nonnegative. For each nonnegative real \(z\), the same iteration in nonnegative real numbers has limit equal to the evaluated series, allowing \(+\infty\), by monotone convergence applied to its coefficient expansion. In particular these series have finite evaluations simultaneously if and only if there exist finitely many real numbers \(u_{ij}\ge0\) satisfying
\[
 u_{ij}\ge \delta_{ij}
       +z\sum_{\substack{k\not\equiv i\bmod2\\c_k=c_i}}
                     u_{i+1,k}u_{k+1,j}.                      \tag{22}
\]
Necessity follows by taking the convergent nonnegative series values and (21); sufficiency follows by dominating all iterates from zero by the given numbers. At opposite parity use fixed zero entries. This avoids any claim that an arbitrary algebraic solution of (21) is its physical branch.

All these series have the same common finiteness threshold up to possible endpoint convergence, in the following sense: if \(F_{00}(z)\) is finite at \(z>0\) then every \(F_{ij}(z)\) is finite. We give the padding argument because periods with only a single type of coefficient are a potential concern. For fixed \(i,j\) and any segment counted by \(N_i(\ell)\), locate its beginning at the representative \(0\le i<D\) in the doubly repeated infinite color string, and extend its left boundary to phase zero and its right boundary to the next phase zero. Fewer than \(2D\) extra positions are added. If \(i,j\) are even, all added pieces consist of doubled letters; pair these locally. If \(i,j\) are odd, the segment begins with the second copy of one doubled letter and ends with the first copy of another doubled letter. All internal complete doubles contribute even color counts. A nonzero matching count implies each color occurs an even number of times in the interval, so the two endpoint colors coincide. In the padding, the corresponding unpaired copy just before and just after the segment therefore have the same color. Pair them to each other across the entire segment, and pair the remaining added complete doubles locally. This encloses all original matching pairs, with no crossing. If an endpoint happens to lie at phase zero in the even case, there is simply no padding at that endpoint. The empty interval, including odd phase, can be handled directly by its finite constant contribution. If \(N_i(\ell)=0\) there is nothing to inject.

For each fixed \(i,j\), the number of pair slots added is a fixed integer \(k_{ij}\) depending only on their phase representatives (take right padding zero if aligned at phase zero). Thus this is an injection from each counted matching into a matching of a complete number of periods, with \(N_i(\ell)\le N_0(\ell+k_{ij})\). The length \(\ell+k_{ij}\) increases with \(\ell\) and is always divisible by \(2d\). Summing after multiplication by \(z^\ell\) bounds the series by \(z^{-k_{ij}}F_{00}(z)\), along with a harmless constant for the empty case. This proves the required finiteness implication.

The radius \(z_*\) of the \(F_{00}\) series is positive and finite, from the moment-root formula and the positive finite norm of \(w\). Positivity of that norm also follows from the pivot lower bound, or from the positive moment pairing count. Since its nonzero indices are multiples of \(2d\), its Cauchy–Hadamard formula gives
\[
                    \|w(a,b)\|=z_*^{-d}.                     \tag{23}
\]
The equivalence of finiteness and (22), with the padding argument, says that \(z_*\) is exactly the supremum of the nonnegative \(z\) admitting the finite system (22). Whether the supremum belongs to its feasible set is immaterial. The feasible condition is a first-order existential formula over real closed fields with rational polynomial coefficients. Quantifier elimination gives a semialgebraic subset of the real line over the rationals, whose finite endpoints are algebraic and can be effectively isolated. Formula (23) is therefore an exact finite algebraic algorithm, without any promise of efficient running time. The norms of the unnormalized word and its grouped word are algebraic numbers computable for strict comparisons as well as equality, completing the general algebraic part of Theorem C.

### 6.1. The literal first bad word \(A^2BAB\)

Here \(w=\texttt{AABAB}\), \(d=5\), and \(D=20\). Use \(z=1/3\) in system (22). The following integer iteration at common denominator \(Q=10^9\) provides a feasible certificate. Set all \(u^{(0)}_{ij}=0\), and at each step, for same-parity phases, set
\[
 u^{(t+1)}_{ij}=Q\delta_{ij}
    +\left\lceil\frac{1}{3Q}
            \sum_{\substack{k\not\equiv i\bmod2\\c_k=c_i}}
              u^{(t)}_{i+1,k}u^{(t)}_{k+1,j}\right\rceil.       \tag{24}
\]
Use zero entries at opposite parity. This is iteration on integers representing the series values multiplied by \(Q\), with rounding always upward. With the given word the iterations at steps 78 and 79 coincide; their maximum entry is 1013720515. An exact reproduction of the integer iterate and its termwise independent inequality check is provided in the short code supplement; one only needs to verify stabilization and (22), not rely on convergence of an unspecified numerical solver. By the ceiling in (24), the stabilized integer matrix divided by \(Q\) satisfies (22). Formula (23) yields the claimed upper bound \(\|a^2bab\|\le 3^5\).

For the grouped word \(\texttt{AAABB}\), use the exact recurrence (20) until \(\ell=210\), the moment \(m=21\). It gives
\[
\begin{split}
 N_0(210)={}&20927671918986957306637390658424708728489764015236205627316529953253160919984536218461344445444915200,\\
 3^{210}={}&15684240429131529254685698284890751184639406145730291592802676915731672495230992603635422093849215049.
\end{split}
\]
The first integer is strictly larger. The moment lower bound \(\|a^3b^2\|\ge N_0(210)^{1/42}>3^5\) gives the other half of (7). The supplied code [7] uses only exact BigInt arithmetic, including modular indexing and ceiling division; it also verifies the quoted two values and independently checks the stabilized matrix as an upper supersolution. The first source word therefore enjoys vanishing violation probability for independent real square Wishart matrices by §5. This is a finite exact certificate of the motivating example, not a finite search offered as a proof of the all-word conjecture.

### 6.2. Complete comparison through length seven

The primary source [1] documents thirteen deterministically invalid canonical words of lengths at most seven, its complete finite classification being prior. The same rational method gives one exact finite result encompassing every binary word in these lengths: the two grouped orders have identical norms for any pair of self-adjoint matrices by adjunction, whereas all other words have strictly smaller operator norm in the free Wishart limit.

Here is a compact grouped certificate table. By reversal of a word (adjunction of its value) and by interchanging its two colors (which have identical free laws), it suffices to take \(3\le d\le7\), \(1\le p\le \lfloor d/2\rfloor\) and \(q=d-p\), with lexicographically least representatives under reversal and excluding the two grouped orders. When \(p=q\) we do not further remove color-swap duplicates; counting them is harmless. The length-two case contains just the two grouped orders. For length one there is no two-color case.

For each row use the rational pair-series parameter \(z=v/10000\). Compute the grouped moment \(N_0(80d)\) from (20) with \(m=40\). Verify exactly
\[
       N_0(80d)\,v^{80d}>10000^{80d},
\]
which implies \(\|a^pb^q\|>z^{-d}\). For every representative word of that row use denominator \(Q=10^{10}\) and iterate the upper-rounded version of (21) at this rational \(z\):
\[
 u_{ij}^{(t+1)}
 =Q\delta_{ij}
 +\left\lceil\frac{v}{10000Q}
       \sum_{\substack{k\not\equiv i\bmod2\\c_k=c_i}}
               u_{i+1,k}^{(t)}u_{k+1,j}^{(t)}\right\rceil .
\]
The first stabilization step, counted starting with the zero matrix at step zero, occurs by the maximum shown below. Checking the finite stabilized matrix against (22) proves every one of the represented norms is at most \(z^{-d}\). The table is reproduced by the supplement's exact BigInt computation, including rechecking all entrywise supersolution inequalities independently of stopping detection and all grouped strict integer comparisons:
\[
\begin{array}{c|c|r|r|r}
d&p&v&\mathrm{representatives}&\mathrm{max\ stabilization\ step}\\\hline
3&1&3476&1&105\\
4&1&3254&1&124\\
4&2&3404&3&88\\
5&1&3108&2&122\\
5&2&3275&5&88\\
6&1&3008&2&139\\
6&2&3165&8&95\\
6&3&3211&9&86\\
7&1&2936&3&145\\
7&2&3078&11&134\\
7&3&3138&18&90
\end{array}
\]
The sum is 63 representative words. Hence all thirteen deterministically invalid source words of length at most seven have vanishing limiting violation probabilities, by symmetry and §5. In fact the certificate establishes strict limiting norm inequality for the whole finite range aside from the exact grouped order equality. The finite certificate was executed, with all 63 checks returning PASS. It is separate from the all-profile analytic law and does not extrapolate the sign to longer words.

## 7. Scope and references

[1] Antoine Lavault, *Exact Classification, Unitarily Invariant Norms, Multi-Matrix Breakdown, and Extremal Ratios for Matrix Product Rearrangements*, Hexagon 2612.05301v1, December 2026, https://hexagonmath.org/pdf/2612.05301v1 , actual p.18 §8.1 (first remaining question). It explicitly identifies \(A^2BAB\) among invalid words and asks about probability of violations under a natural probability model (e.g. Wishart). This is a Hexagon identifier, not a statement about ordinary arXiv paper numbers. Its deterministic classification, relation to earlier Drury and Steinerberger work and witnesses are prior. The underlying older source is S. Steinerberger, *Some open problems*, January 6, 2025, §57, https://faculty.washington.edu/steinerb/openproblems.pdf . Also S.W. Drury, *Operator norms of words formed from positive-definite matrices*, ELA 18 (2009), 13–20, DOI10.13001/1081-3810.1290, and R. Alaifari, X. Cheng, L. B. Pierce, S. Steinerberger, *On matrix rearrangement inequalities*, Proc. AMS 148 (2020), 1835–1848, https://arxiv.org/abs/1904.05239 . No new deterministic word classification is asserted.

[2] A. Townsend, *Open Problems in Numerical Linear Algebra*, MI-36, canonical statement https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-inequalities-and-norms/MI-36/README.md , checked December 30, 2026. This explicitly fixes independent square real standard Gaussian Wisharts and a fixed word. Our strict sequential profile families supply a partial answer, not a proof of the universal sign. The algebraic procedure answers arbitrary fixed-word comparisons of the *limits*, not all violation probabilities at equal limits.

[3] A. S. Bandeira, M. T. Boedihardjo, R. van Handel, *Matrix concentration inequalities and free probability*, Invent. Math. 234 (2023), 419–487, DOI10.1007/s00222-023-01204-6, https://arxiv.org/pdf/2108.06312 , actual Theorem 2.10(b) printed p.12. This strong Gaussian asymptotic freeness theorem is the imported modern tool underlying the real Wishart transfer. Its hypotheses for the real case were explicitly verified in §5. It is not claimed as new, nor are classical Wishart limit laws.

[4] A. Nica and R. Speicher, *Lectures on the Combinatorics of Free Probability*, LMS Lecture Note Series 335, Cambridge, 2006. Standard semicircular Wick pairing formula, circular and free Poisson laws, reduced tracial free product and faithful-state representations. These are used as classical ingredients, not novel assertions.

[5] E. Ricard and Q. Xu, *Khintchine type inequalities for reduced free products and applications*, J. Reine Angew. Math. 599 (2006), 27–59, https://arxiv.org/abs/math/0505302 , general reduced free product norm theory and the decomposition into creation, preservation and annihilation operators. The single alternating word upper bound is a direct classical-type consequence; the positive Jacobi comparison in the present application supplies the matching scalar-deletion and all-pivot lower bounds.

[6] A. Tarski, *A Decision Method for Elementary Algebra and Geometry* (1948), and the usual modern quantifier elimination for real closed fields. The algebraicity and decidability of the endpoint of (22) use this prior theorem. General algebraicity of distributions of noncommutative polynomials in semicircular variables is also prior in free probability. Our explicit small finite recurrence fixes the physical radius and supplies an elementary rational check on all fixed word norm comparisons, without solving the general word inequality.

[7] Supplement: SteinerbergerLavault-WishartWord-ExactPeriodicPairingCertificate.js. Reproducible BigInt computation for (24) and the grouped \(m=21\) moment, plus the entire short-word comparison table using grouped \(m=40\) moments. The main recursion and all-profile theorem are analytic.

Primary current sources [1]–[3] were directly checked. Scoped preliminary recent/current searches plus independent raw registry screening (WRS 14,045, AIRR 5,249 records) and cached own paths found no matching power-profile norm orders or exact Wishart comparison from the original probabilistic question. An earlier deterministic three-factor result and Wishart matrix-order/eigenvalue monotonicity results on other models are distinct. The fresh untruncated own tree at d6c0f419 (87,393 paths, 17:30 UTC January 1, 2027) found no matching Steinerberger–Lavault Wishart word-power or pairing comparison. Both independent reviewers and the coordinating reviewer cold-reconstructed the positive Jacobi diagonal, pivot lower, centered block decomposition, deletion recurrence, strict profile criterion, strong real Gaussian transfer, phase padding and feasible-radius algebraic equivalence without finding a gap (HARD). An independent exact replay of the supplement returned PASS for the first bound and all 63 nongrouped short-word representatives, including exact grouped moments and all reported integer iteration maxima. The universal sign of longer fixed words is not asserted.
