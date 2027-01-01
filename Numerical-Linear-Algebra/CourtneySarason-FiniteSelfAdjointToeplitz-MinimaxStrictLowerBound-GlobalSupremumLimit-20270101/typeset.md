# A strict finite Toeplitz minimax bound in every dimension, and convergence to the global extension constant

Blake Stone — January 1, 2027

## Abstract

Courtney and Sarason's 2012 finite self-adjoint Toeplitz minimax problem asks whether the ratio \(c_N\) of the least bounded-symbol norm to the operator norm can exceed \(\pi/2\) in every size \(N+1>2\). They prove this in infinitely many sizes and give numerical evidence for small sizes. We answer their Question 1 affirmatively, giving an explicit uniformly strict lower bound at every size. More generally we establish \(c_N\to\sup_{j\ge1}c_j\), with a quantitative propagation inequality from every fixed size to all sufficiently large sizes. The mechanism is an extension of their own residue-class dilation argument to nonmultiple sizes, where all residue blocks are full copies or principal compressions of the old matrix. Exact bounded-symbol minimality is preserved by rotation averaging. Two small explicitly certified step functions supply the required strict bounds without numerical optimization. We do not determine the value of the global supremum or assert strict monotonicity.

## 1. Historical question and theorem

Use normalized Haar measure on \(\mathbb T\), with Fourier coefficients \(\widehat f(k)=\int_{\mathbb T} f(z)\overline{z}^k\,dm(z)\). Define
\[
 A_N(f)=(\widehat f(i-j))_{0\le i,j\le N}.
\]
For a nonzero \((N+1)\)-by-\((N+1)\) Hermitian Toeplitz matrix \(A\), write
\[
 b(A)=\inf\{\|f\|_\infty:f\in L^\infty(\mathbb T),\,A_N(f)=A\},\qquad
 c_N=\sup_{A\ne0}\frac{b(A)}{\|A\|}.
 \tag{1}
\]
The functions can equivalently be required real almost everywhere, by replacing any symbol with its real part. The norm of a matrix is the Euclidean operator norm. These are precisely the constants of [CS, Introduction], with \(b(A)\) called \(c_A\) there. The same source records \(c_1=\pi/2\), \(c_N\le2\) (the upper bound attributed to Bakonyi–Timotin), and directly asks after its numerical computations in §8:

- Question 1: is \(c_N>\pi/2\) for all \(N>1\)?
- Questions 2 and 3: does the sequence increase strictly, and what is its supremum?

It proves the multiple-size relation \(c_{kj}\ge c_j\) in Proposition 7.1 and Corollary 7.2. We prove the following strengthening.

**Theorem.** For integers \(j,k\ge1\) and \(kj\le N<k(j+1)\),
\[
 \boxed{c_N\ge c_j.}                                            \tag{2}
\]
Consequently
\[
 \boxed{ c_N\ge \frac{100\pi}{197}>\frac{\pi}{2}
                    \quad(N\ge2),\qquad
         \lim_{N\to\infty}c_N=\sup_{j\ge1}c_j\le2 .}             \tag{3}
\]
More precisely for every \(J\ge1\) and every \(N\ge J(J+1)\),
\[
 c_N\ge \max_{1\le j\le J} c_j.                               \tag{4}
\]
The upper bound \(2\) in (3) is the known bound cited in [CS], not a new claim. The strict lower bound (3) is conservative, not the optimal value of \(c_2\) or \(c_3\).

## 2. Nonmultiple dimensions: exact propagation

Fix a real bounded symbol \(f\) of a nonzero Hermitian Toeplitz matrix \(A=A_j(f)\). Such a symbol always exists, for example the finite trigonometric polynomial having the prescribed coefficients. Set \(g(z)=f(z^k)\). Its Fourier coefficient at \(r\) is zero unless \(k\mid r\), when it equals \(\widehat f(r/k)\). Write \(N=kj+s\), \(0\le s<k\). The coordinate classes modulo \(k\) in \(\{0,\ldots,N\}\) yield an orthogonal direct sum of invariant blocks of \(A_N(g)\). The \(s+1\) classes with remainder \(0,\ldots,s\) yield copies of \(A\); the other \(k-1-s\) classes yield compressions of \(A\) to its first \(j\) coordinates. Hence
\[
 \|A_N(g)\|=\|A\|.                                            \tag{5}
\]
This is the same block mechanism as [CS, Proposition 7.1], with the nonmultiple case \(s>0\) included.

In addition, the least bounded-symbol norm is preserved *exactly*. The inequality \(b(A_N(g))\le b(A)\) follows by extending any admissible symbol of \(A\) by \(z\mapsto z^k\); the composition preserves essential supremum and has exactly the required coefficients of \(A_N(g)\). For the reverse inequality, let \(h\) be any bounded symbol realizing \(A_N(g)\). Define its rotation average
\[
 h_*(z)=\frac1k\sum_{\ell=0}^{k-1} h(e^{2\pi i\ell/k}z).
\]
This has norm at most \(\|h\|_\infty\) and is invariant under the \(k\)th roots of unity. Thus it is \(H(z^k)\) for a bounded measurable \(H\), with \(\|H\|_\infty=\|h_*\|_\infty\), and \(\widehat H(r)=\widehat h(kr)\). For every \(|r|\le j\), the inequality \(|kr|\le N\) implies \(\widehat H(r)=\widehat f(r)\). Therefore \(H\) is a symbol of \(A\). Taking the infimum over \(h\) gives
\[
 b(A_N(g))=b(A).                                             \tag{6}
\]
Equations (5)–(6) preserve the ratio of the individual input matrix, not merely the optimized constant. Taking the supremum over \(A\) proves (2).

For a fixed \(j\), the closed-right interval
\[
 \frac{N}{j+1}< k\le\frac{N}{j}
\]
contains an integer whenever \(N\ge j(j+1)\), since its length is \(N/[j(j+1)]\ge1\). This gives (4). In particular \(\liminf_N c_N\ge c_j\) for every \(j\), and \(\limsup_N c_N\le\sup_j c_j\) by definition. The known uniform upper bound makes the common value finite. This proves the convergence claim.

## 3. Exact bounded-symbol witnesses

We include the elementary minimum-norm certification for the particular step functions below, so neither the existence of a minimizing alternating step function in [CS, Theorem 4.2] nor a numerical minimax estimate is needed for the lower bound.

Let \(\psi\) take the alternating values \(\pm1\) on the arcs between \(2m\) distinct points \(e^{i\theta_\ell}\) in their cyclic order. For \(m\le N\), the real function
\[
 p(\theta)=C\prod_{\ell=1}^{2m}\sin\big((\theta-\theta_\ell)/2\big)
\]
is a real trigonometric polynomial of degree at most \(m\). This follows by expanding each sine into its two half-integer-frequency exponentials: every resulting frequency is an integer between \(-m\) and \(m\). Each zero is simple, and choosing the sign of the nonzero real constant \(C\) gives \(\psi=\operatorname{sign}p\) almost everywhere. If \(h\in L^\infty\) has the same Fourier coefficients as \(\psi\) for \(|r|\le N\), then
\[
 \int h p\,dm=\int\psi p\,dm=\int |p|\,dm>0,\qquad
 \left|\int h p\,dm\right|\le\|h\|_\infty\int |p|\,dm .
\]
Thus \(\|h\|_\infty\ge1\). The symbol \(\psi\) itself has norm one, so \(b(A_N(\psi))=1\). This is the standard sign-polynomial dual argument underlying the alternating-step characterization in [CS].

### 3.1. Size three (\(N=2\))

Follow the order-two step family of [CS, §7], with fixed, rational angles in radians
\[
 L=\frac14,\qquad M=\frac{33}{32}.
\]
Take \(\psi=1\) on the arcs of radius \(L\) about angle \(0\) and radius \(M\) about angle \(\pi\), and \(-1\) elsewhere. The arcs are disjoint since \(L+M<\pi\); there are four distinct discontinuities. Direct integration gives, with the notation \(a=\pi\widehat\psi(0)\), \(b=\pi\widehat\psi(1)\), \(c=\pi\widehat\psi(2)\),
\[
 a=2L+2M-\pi,\qquad b=2(\sin L-\sin M),\qquad
 c=\sin(2L)+\sin(2M).
\]
The Fourier coefficients are real and even. Consequently
\[
 \pi A_2(\psi)=
 \begin{pmatrix}a&b&c\\b&a&b\\c&b&a\end{pmatrix},
 \qquad
 \operatorname{spec}(\pi A_2(\psi))
 =\left\{a-c,\ a+\frac c2\pm\sqrt{\frac{c^2}{4}+2b^2}\right\}.
 \tag{7}
\]
The eigenvalues follow by splitting into odd and even subspaces under coordinate reversal.

Here are exact rational inequalities sufficient to certify the result:
\[
 -\frac{580}{1000}<a<-\frac{577}{1000},\quad
 |b|<\frac{1222}{1000},\quad
 \frac{1360}{1000}<c<\frac{1362}{1000}.                       \tag{8}
\]
For completeness, \(\pi\in(3141/1000,3142/1000)\) is more than sufficient for the first inequality. For each positive rational angle \(x\) in the following table, the alternating sine series decreases in term magnitude because \(x^2/6<1\). The partial sums through degrees 11 and 9 are respectively lower and upper bounds. Exact rational substitution gives the displayed intervals, in thousandths:
\[
\begin{array}{c|cc}
x&1000\sin x\text{ greater than}&1000\sin x\text{ less than}\\ \hline
1/4&247&248\\
33/32&857&858\\
1/2&479&480\\
33/16&881&882
\end{array}
\]
For \(|b|\), the difference of these first two intervals is strictly less than \(611/1000\), and for \(c\) their last two sums are strictly between \(1360/1000\) and \(1362/1000\), proving (8). The bounds can be checked by multiplying the finite sums by their positive common denominator. No rounding of an approximate eigenvalue is involved.

Now \(|a-c|<1942/1000\), \(|a+c/2|<104/1000\), and
\[
 \frac{(1362/1000)^2}{4}+2(1222/1000)^2
 =\frac{3450329}{1000000}<\left(\frac{1860}{1000}\right)^2 .
\]
Therefore every eigenvalue in (7) has absolute value less than \(1964/1000<197/100\). Section 3's exact dual argument gives \(b(A_2(\psi))=1\), and hence \(c_2>100\pi/197\).

### 3.2. Size four (\(N=3\))

The source [CS, §7] already gives a strict lower bound in this size which can be verified by hand. For an additional very simple exact witness from its same order-three step family, let \(L=\arcsin(1/6)\in(0,\pi/2)\). Start with \(\psi=1\) near angle zero and alternate signs at angles
\[
 \pm L,\quad \pm\pi/2,\quad \pi\pm L
\]
modulo \(2\pi\). Direct integration gives \(\widehat\psi(0)=\widehat\psi(2)=0\) and
\[
 \pi\widehat\psi(1)=2(2\sin L-1)=-\frac43,\qquad
 \pi\widehat\psi(3)=\frac23(2\sin(3L)+1)=\frac{106}{81},
\]
using \(\sin(3L)=3\sin L-4\sin^3 L=13/27\).
All coefficients are again real and even. On permuting the four indices into even and odd classes, the symmetric matrix \(\pi A_3(\psi)\) has two zero diagonal blocks and off-diagonal blocks \(D,D^T\), where
\[
 D=\begin{pmatrix}-4/3&106/81\\-4/3&-4/3\end{pmatrix}.
\]
Its norm equals \(\|D\|\). Replace its upper-right entry by \(4/3\) to obtain \(D_0\). Then \(D_0D_0^T=(32/9)I\), and \(\|D-D_0\|=2/81\). It follows that
\[
 \|\pi A_3(\psi)\| \le\frac{4\sqrt2}{3}+\frac2{81}<\frac{197}{100}.
\]
The last inequality follows, for example, from \(\sqrt2<10/7\) and direct rational arithmetic. The six distinct sign jumps give \(b(A_3(\psi))=1\) by the same dual argument; hence \(c_3>100\pi/197\).

### 3.3. Every size

For \(N=2,3\) we have the explicit witnesses just proved. For every \(N\ge4\), put \(k=\lfloor N/2\rfloor\ge2\). Then \(2k\le N\le2k+1<3k\). Thus (2) with \(j=2\) gives \(c_N\ge c_2>100\pi/197\). Since \(100/197>1/2\), this completes (3), and answers [CS, §8 Question 1] in full. It also gives a uniform nonzero gap above the old lower bound for all \(N>1\), as distinct from merely strict pointwise inequalities.

## 4. Scope and references

[CS] Dennis Courtney and Donald Sarason, *A mini-max problem for self-adjoint Toeplitz matrices*, Mathematica Scandinavica **110** (2012), 82–98, arXiv:1009.2553v2, https://arxiv.org/pdf/1009.2553v2 and https://journals.msp.org/mscand/article/view/499 . Actual Introduction (arXiv pp.1–2) defines \(c_A,c_N\), states the known \(\pi/2\le c_N\le2\), identifies the small-size numerical evidence and infinitely many strict cases. Actual Proposition 7.1 and Corollary 7.2 (arXiv pp.9–10) already prove dilation for exactly \(N'=kN\). Actual §7 provides the order-two and order-three step families and lower computations, and §8 (arXiv p.13, journal p.97) asks Question 1 literally. We expressly credit their dilation and witness families; the nonmultiple dimension transfer and exact uniform lower bound, and full-sequence limit conclusion, are the present contribution.

[M] M. Bakonyi and D. Timotin, *On an extension problem for polynomials*, Bulletin of the London Mathematical Society **33** (2001), 599–605, cited by [CS] for the known upper bound \(c_N\le2\). We use that bound as stated in the primary source [CS]; the exact propagation (2), strict lower bound, and equality of limit and supremum would remain true even if that bound were replaced by any other uniform finite upper bound.

Targeted own repository searches by exact source identifier 1009.2553 and author names returned no matches. Recent WRS (14,045 entries) and AIRR (5,021 entries) checks for the source identifier, author names and self-adjoint Toeplitz minimax terms found no match. Current targeted literature searches located the original question and related bounded-symbol literature, including arXiv:2610.28417 on general model spaces, and the September 2026 NLA IE-02 triangular Toeplitz order-of-minimax result, which concerns a different Carathéodory–Fejér interpolation problem, not these Hermitian size constants. This is a bounded search, and no first general bounded-symbol theorem is claimed. We do not assert strict monotonicity (Question 2), the numerical value of the global supremum (Question 3), or the uniqueness of its step maximizers (Question 4).
