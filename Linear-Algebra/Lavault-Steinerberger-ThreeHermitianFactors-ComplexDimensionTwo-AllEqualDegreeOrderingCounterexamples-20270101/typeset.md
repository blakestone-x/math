# Three positive definite factors defeat every grouped order already in complex dimension two, at every equal degree

Blake Stone — January 1, 2027

## Abstract

We answer the complex-Hermitian alternative of Lavault's December 2026 open Question 2 on equal-degree matrix product rearrangements, reiterated as MI-41 in the Open Problems in Numerical Linear Algebra catalogue. For every integer \(d\ge2\) there exist three pairwise distinct positive definite Hermitian matrices of order two such that the interleaved word \((CB)^dA^d\) has strictly larger spectral norm than every grouped order of the \(d\)-th powers. In fact it has strictly larger norm for every nonzero unitarily invariant norm, and the matrices may be chosen arbitrarily close to identity. We give an elementary cubic-order expansion proving the entire degree range, and a small Gaussian-integer example at \(d=2\) with exact integer norm comparisons. The analogous question restricted to real symmetric matrices of order two is not settled here.

## 1. Exact source question

Lavault [1], Section 8, Question 2, states that the best-ordering question has been settled negatively for matrix dimension at least three, and asks whether in dimension two, with three positive definite matrices of equal multiplicity \(d\ge2\), a word can exceed every grouped order, over either real symmetric or complex Hermitian matrices. His Corollary 1 gives distinct matrices and the degree-(2,2,2) word \(A^2CBCB\) in the already resolved higher-dimensional case. The NLA catalogue [2], MI-41, checked December 30, 2026, restates the order-two question. These are the direct sources. The broader two-matrix rearrangement theory of Drury and Alaifari–Cheng–Pierce–Steinerberger [3,4] is antecedent background. We make no new claim about that theory, or the prior three-dimensional counterexamples.

**Theorem.** For every integer \(d\ge2\) and every \(t>1\), let
\[
 A=\begin{pmatrix}t&0\\0&1\end{pmatrix},\quad
 B_\epsilon=I+\epsilon\begin{pmatrix}0&1\\1&1\end{pmatrix},\quad
 C_\epsilon=I+\epsilon\begin{pmatrix}0&-\mathrm i\\\mathrm i&1\end{pmatrix}.
\]
For every sufficiently small \(\epsilon>0\) (depending on \(d,t\)) these are pairwise distinct positive definite Hermitian matrices, and
\[
 \|(C_\epsilon B_\epsilon)^dA^d\|>\max_{\pi\in S_3}
        \|A_{\pi(1)}^d A_{\pi(2)}^d A_{\pi(3)}^d\|,       \tag{1}
\]
where \(A_1=A,A_2=B_\epsilon,A_3=C_\epsilon\), and \(\|\cdot\|\) is any nonzero unitarily invariant norm. All inequalities hold for the same matrices simultaneously, not different matrices chosen for each norm. In particular, taking \(t>1\) arbitrarily close to one, the counterexamples can all lie in any prescribed open neighborhood of the identity.

## 2. Equal determinant reduces comparison to a polynomial

All words under consideration have identical positive determinant, because each uses each matrix exactly \(d\) times. For order two, if the singular values of a product \(X\) are \(s_1\ge s_2>0\) and \(\Delta=|\det X|\), then \(s_1s_2=\Delta\). Thus
\[
 f(X)=\|X\|_F^2=s_1^2+\Delta^2/s_1^2
\]
is strictly increasing as a function of \(s_1\) on \(s_1\ge\sqrt{\Delta}\) (strict even when one endpoint is the minimum, by integration or direct comparison). Consequently a strict comparison of \(f(X)\) gives the same strict comparison of the operator norm.

Furthermore, the sum \(s_1+s_2=s_1+\Delta/s_1\) is likewise strictly increasing there. If a product has both \(s_1\) and \(s_1+s_2\) strictly larger than another with the same determinant, its singular-value vector strictly weakly majorizes the other at both nonzero indices. More explicitly, choosing the smaller of these two strict ratios gives \(1+\delta>1\) such that its singular values weakly majorize \(1+\delta\) times the other vector. By Ky Fan dominance and positive homogeneity of any unitarily invariant norm, its norm is at least \(1+\delta\) times the other norm. Thus proving a strict \(f\) comparison suffices for every nonzero unitarily invariant norm. This is the standard singular-value comparison argument, not a new norm theorem.

## 3. All-degree perturbation calculation

Let the two Hermitian perturbation matrices in the theorem be denoted by \(b,c\), set \(s=b+c,\ q=cb\), and put
\[
 u=t^d>1,\quad D_0=A^d=\operatorname{diag}(u,1),\qquad
 n_2=\binom d2,\quad n_3=\binom d3 .
\]
In this section \(D_0\) is a matrix, not the degree. For \(W=(C_\epsilon B_\epsilon)^d A^d\), polynomial multiplication gives
\[
 W=(I+\epsilon M_1+\epsilon^2M_2+\epsilon^3M_3)D_0
             +O(\epsilon^4),                            \tag{2}
\]
with
\[
 M_1=ds,\quad M_2=dq+n_2s^2,\quad
 M_3=n_2(sq+qs)+n_3s^3.                                  \tag{3}
\]
This follows by expanding \((I+\epsilon s+\epsilon^2q)^d\), a power of one matrix; the two cubic second-order contributions to the ordinary binomial formula have the displayed noncommuting order.

For an exterior grouped order \(C_\epsilon^dB_\epsilon^d A^d\), its first three coefficients before the final \(D_0\) are
\[
 G_1=ds,\qquad
 G_2=n_2(b^2+c^2)+d^2cb,\qquad
 G_3=n_3(b^3+c^3)+dn_2(c^2b+cb^2).                       \tag{4}
\]
For the reverse order of \(B,C\) interchange \(b,c\) in (4). For the middle grouped order \(B_\epsilon^d A^d C_\epsilon^d\), its four coefficients including \(D_0\) are
\[
\begin{split}
 P_0&=D_0,\\
 P_1&=d(bD_0+D_0c),\\
 P_2&=n_2(b^2D_0+D_0c^2)+d^2bD_0c,\\
 P_3&=n_3(b^3D_0+D_0c^3)+dn_2(b^2D_0c+bD_0c^2).
\end{split}                                             \tag{5}
\]
Again the reverse order of \(B,C\) interchanges them. Reversal of any entire word replaces its product by its adjoint and leaves the Frobenius and all singular-value norms unchanged. Thus these exterior and middle orders include all six grouped orders up to reversal.

For completeness, the following coefficient table verifies the strict comparisons by direct two-by-two arithmetic. For a product \(P(\epsilon)=\sum_{j\ge0}\epsilon^jP_j\), the coefficient at order \(k\) of \(f(P(\epsilon))\) is
\[
 [\epsilon^k]f(P)=\sum_{j=0}^k \operatorname{tr}(P_j^*P_{k-j}).
\]
Inserting the two displayed perturbations \(b,c\) and (2)–(5) yields the following table; all listed expressions are real.
\[
\begin{array}{c|l}
 k&\text{coefficient common to interleaved and every grouped order}\\\hline
 0&u^2+1\\
 1&4d\\
 2&2d(2du^2+6d-u^2-2)
\end{array}
\]
At order three the respective coefficients are
\[
\begin{array}{c|l}
 \text{word}&[\epsilon^3]f\\ \hline
 (CB)^d A^d&
 \frac{2d}{3}(2d-1)(4du^2+16d-u^2-7)\\
 C^d B^d A^d\ \text{or}\ B^d C^d A^d&
 \frac{2d}{3}(7d^2u^2+33d^2-6du^2-30d+2u^2+6)\\
 B^d A^d C^d\ \text{or its reverse}&
 \frac{4d}{3}(2d-1)(du^2+9d-u^2-3).
\end{array}                                               \tag{6}
\]
All entries follow from multiplying at most the matrices in (2)–(5); no spectral approximation is involved. In particular subtracting gives the leading nonzero differences:
\[
 \begin{split}
 f(W)-f(C_\epsilon^dB_\epsilon^d A^d)
 &=\tfrac23 d(d-1)(d+1)(u^2-1)\epsilon^3+O(\epsilon^4),\\
 f(W)-f(B_\epsilon^dC_\epsilon^d A^d)
 &=\tfrac23 d(d-1)(d+1)(u^2-1)\epsilon^3+O(\epsilon^4),\\
 f(W)-f(B_\epsilon^d A^d C_\epsilon^d)
 &=\tfrac23 d(2d-1)(2d+1)(u^2-1)\epsilon^3+O(\epsilon^4).
 \end{split}                                             \tag{7}
\]
By reversal these cover every grouped order. Each leading coefficient is strictly positive for every fixed integer \(d\ge2\), \(t>1\). The remainders in (7) are ordinary polynomial remainders with fixed \(d,t\), so taking sufficiently small positive \(\epsilon\) makes all differences strictly positive. The perturbation matrices are bounded Hermitian, hence \(B_\epsilon,C_\epsilon\) are positive definite for sufficiently small \(\epsilon\); directly, their leading principal minors are \(1\) and \(1+\epsilon-\epsilon^2\). They are distinct from one another and from the diagonal \(A\). This proves the theorem using Section 2.

## 4. Explicit Gaussian-integer example of degree two

Here no perturbative smallness choice is necessary. Set
\[
 A=\begin{pmatrix}2&0\\0&1\end{pmatrix},\quad
 B=\begin{pmatrix}13&1\\1&14\end{pmatrix},\quad
 C=\begin{pmatrix}13&-\mathrm i\\\mathrm i&14\end{pmatrix}.
\]
These matrices are pairwise distinct positive definite Hermitian matrices, with determinants \(2,181,181\) and positive leading entries. Every word of degree \((2,2,2)\) has common determinant \(2^2 181^4\). Exact Gaussian-integer multiplication, taking the sum of squared moduli of the four entries, gives:
\[
\begin{array}{c|r}
 W=CBCBA^2&15{,}718{,}301{,}207\\
 A^2B^2C^2,\ A^2C^2B^2,\ B^2C^2A^2,\ C^2B^2A^2
        &15{,}717{,}650{,}615\\
 B^2A^2C^2,\ C^2A^2B^2&15{,}609{,}295{,}700
\end{array}
\]
Thus the strict gap over the largest grouped Frobenius-square value is \(650{,}592\). By Section 2 this certifies the strict spectral-norm inequality and the simultaneous unitarily invariant norm inequality. It also supplies a simple independently checkable witness for the smallest eligible degree.

## 5. Scope and references

The source question in [1] is posed for either the real-symmetric or complex-Hermitian order-two class. We prove the affirmative existence answer for complex Hermitian matrices, in fact throughout every equal degree. We explicitly do **not** settle the real-symmetric-only variant. The classical two-matrix rearrangement theory, the prior higher-dimensional three-matrix counterexamples, and the use of equal determinant to bridge Frobenius and spectral norm are credited. Direct current searches for the exact source's dimension-two best-ordering question found [1], its new December 2026 preprint, and the NLA catalogue; no matching complex all-degree or degree-two result was found. The result is the explicit and analytic order-two counterexample, not a first generic observation that three factors can behave differently from two.

[1] A. Lavault, *Exact Classification, Unitarily Invariant Norms, Multi-Matrix Breakdown, and Extremal Ratios for Matrix Product Rearrangements*, Hexagon 2612.05301v1 (December 2026), Corollary 1 and §8 Question 2, p.18. https://hexagonmath.org/pdf/2612.05301v1

[2] *Open Problems in Numerical Linear Algebra*, MI-41, “Can three positive definite factors beat every grouped order in dimension two?”, status checked December 30, 2026. https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-inequalities-and-norms/MI-41/README.md

[3] S. W. Drury, *Operator norms of words formed from positive-definite matrices*, Electron. J. Linear Algebra 18 (2009), 13–20. DOI:10.13001/1081-3810.1290.

[4] R. Alaifari, X. Cheng, L. B. Pierce and S. Steinerberger, *On matrix rearrangement inequalities*, Proc. Amer. Math. Soc. 148 (2020), 1835–1848. DOI:10.1090/proc/14831.
