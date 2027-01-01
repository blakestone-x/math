# Random hyperplane projection products have asymptotically real leading spectra: the hard-edge limit

## 1. Statement and source

Let \(v_1,\dots,v_n\) be independent uniform directions of the real unit sphere in \(\mathbb R^n\), and write
\[
 A_n=(I-v_nv_n^T)\cdots(I-v_1v_1^T).
\]
List its eigenvalues in decreasing absolute value, counting algebraic multiplicities, breaking ties arbitrarily. For every fixed positive integer \(m\), with probability tending to one the first \(m\) eigenvalues are all distinct, real, strictly positive, and strictly ordered in modulus. Moreover, jointly in distribution,
\[
 \big(n^2(1-\lambda_1(A_n)),\ldots,n^2(1-\lambda_m(A_n))\big)
 \ \Rightarrow\ (2\Lambda_1,\ldots,2\Lambda_m),                    \tag{1}
\]
where \(0<\Lambda_1<\Lambda_2<\cdots\) is the real square Laguerre hard-edge point process in the normalization that \(n\) times the increasing eigenvalues of a standard real \(n\times n\) Gaussian Gram matrix converge to these points. The convergence is as complex-valued vectors (the probability of nonreal leading coordinates tends to zero).

In particular, putting
\[
 p_{n,s}=\Pr\{\operatorname{tr}(A_n^s)<\|A_n^s\|_F^2\},
\]
we have
\[
 \lim_{n\to\infty}\limsup_{s\to\infty}p_{n,s}=0.                 \tag{2}
\]
This answers affirmatively the large-power/large-dimension question on LeftToSolve [2], derived explicitly from Y. Bulatov's January 2025 MathOverflow question [1] on trace inequalities for these random projections. The original question [1] also asks about fixed or jointly growing powers; (2) concerns the iterated limit only. It does not give an arbitrary simultaneous \(s,n\to\infty\) statement or a deterministic trace upper bound. The lower trace inequality in [1] is elementary Cauchy–Schwarz, as the source discussion already notes.

The same theorem holds when the directions are obtained by normalizing independent columns with iid coordinates of any fixed centered variance-one real subgaussian law, including Rademacher signs (§8). Our proof uses an exact ordered Gram factor, a permutation-variance identity with cancellation after summing over weighted eigenpairs, and the known simple joint hard-edge law. In particular (1) identifies the entire fixed leading spectral window, not only the probability of a nonreal dominant eigenvalue.

## 2. Ordered Gram identity

Let \(X=n^{-1/2}(g_1,\ldots,g_n)\) with independent standard real Gaussian columns; normalizing these gives the \(v_i\) above. Almost surely \(X\) is invertible. Write \(G=X^TX\), \(D=\operatorname{diag}(G)\), and let \(L\) be the lower triangular part of \(G\) including its diagonal. If \(y\) undergoes successive projections onto the orthogonal complements of the columns \(x_i\), the residual after \(i\) projections is \(y-\sum_{j\le i}c_jx_j\). Orthogonality at step \(i\) gives
\[
 G_{ii}c_i=x_i^Ty-\sum_{j<i}G_{ij}c_j .
\]
Therefore \(Lc=X^Ty\) and exactly
\[
 A=I-XL^{-1}X^T,\qquad X^{-1}AX=I-L^{-1}G.                    \tag{3}
\]
By similarity its eigenvalues are \(1-\beta^{-1}\) for the eigenvalues \(\beta\) of
\[
 B=G^{-1/2}LG^{-1/2}
  =\frac12(I+G^{-1/2}DG^{-1/2})+G^{-1/2}KG^{-1/2},
 \qquad K=(L-L^T)/2.                                         \tag{4}
\]
Indeed \(B^{-1}=G^{1/2}L^{-1}G^{1/2}\) is similar to \(L^{-1}G\). The real symmetric comparison matrix is
\[
 S=\tfrac12(I+G^{-1}).
\]
We will prove the quantitative operator perturbation (all matrix norms without subscript are Euclidean operator norms)
\[
 n^{-2}\|B-S\|=O_{\Pr}\big(\sqrt{\log n/n}\big).                \tag{5}
\]
Here \(O_{\Pr}\) indicates boundedness in probability after division by the displayed positive scale. A second, relative numerical-range estimate will disallow spurious near-unit eigenvalues from small \(\beta\).

## 3. Permutation variance identity

For a fixed real symmetric positive definite matrix \(G\), take a uniform random permutation \(\pi\) of its indices. In the permuted projection order, but expressed in the original coordinates, the skew part in (4) is
\[
 K_{ab}=\tfrac12G_{ab}\sigma_{ab},\quad a\ne b,\qquad
 \sigma_{ab}=\operatorname{sign}(\pi(a)-\pi(b)),\quad K_{aa}=0,
\]
where \(\pi(a)\) is the position of index \(a\). The simultaneous permutation back to the original coordinates restores \(G,D\). Since the Gaussian columns are exchangeable, allowing this independent order does not change the unconditional distribution of \(A,B,S\) up to a simultaneous orthogonal relabeling of \(B,S\) and hence leaves the distribution of \(\|B-S\|\) unchanged.

For real antisymmetric coefficients \(c_{ab}=-c_{ba}\), set \(Z=\sum_{a<b}c_{ab}\sigma_{ab}\). An exact calculation gives
\[
 \mathbb E_\pi Z=0,\qquad
 \mathbb E_\pi Z^2
 =\frac13\sum_{a<b}c_{ab}^2
   +\frac13\sum_a\left(\sum_{b\ne a}c_{ab}\right)^2 .          \tag{6}
\]
Indeed disjoint pairs have independent relative orders and zero covariance. For two edges written outward from a common endpoint \(a\), \(\mathbb E[\sigma_{ab}\sigma_{ac}]=1/3\), since \(a\) is first or last among three with total probability \(2/3\) and in the middle with probability \(1/3\). Reversing an edge negates both its coefficient and sign. Thus the full off-diagonal contribution is \((2/3)\sum_a\sum_{b<c,\,b,c\ne a}c_{ab}c_{ac}\). Expanding these squares and using that each edge appears twice in the sum over rows proves (6).

Let \(G u_i=\gamma_i u_i\) with an orthonormal real eigenbasis and \(0<\gamma_1\le\cdots\le\gamma_n\). With
\[
 c_{ab}=\tfrac12 G_{ab}(u_{i,a}u_{j,b}-u_{i,b}u_{j,a}),
\]
we have \(u_i^TKu_j=Z\). Set \(h=\max_{a\ne b}|G_{ab}|\), \(T=\operatorname{tr}G^{-1}\), \(d_*=\max_a G_{aa}\). By orthonormality
\[
 \sum_{a<b}c_{ab}^2\le h^2/4
\]
(the squared norm of the wedge of two orthogonal unit vectors is one; when \(i=j\) it is zero). The row sums satisfy
\[
 \sum_b c_{ab}=\tfrac12(\gamma_j-\gamma_i)u_{i,a}u_{j,a}.       \tag{7}
\]
Substitute (7) into the sum of variances (6), weighting each by \((\gamma_i\gamma_j)^{-1}\). The first sum is bounded by \(h^2T^2/12\). The second has the following exact cancellation:
\[
 \begin{split}
 \sum_{i,j}\frac{(\gamma_j-\gamma_i)^2}{\gamma_i\gamma_j}
                 u_{i,a}^2u_{j,a}^2
 &=\sum_{i,j}(\gamma_j/\gamma_i+\gamma_i/\gamma_j-2)
                 u_{i,a}^2u_{j,a}^2\\
 &=2(G_{aa}(G^{-1})_{aa}-1).
 \end{split}
\]
Consequently
\[
 \mathbb E_\pi\|G^{-1/2}KG^{-1/2}\|_F^2
 \le \frac{h^2 T^2}{12}+\frac16\sum_a
                  (G_{aa}(G^{-1})_{aa}-1)
 \le \frac{h^2T^2}{12}+\frac{d_*T}{6}.                       \tag{8}
\]
This does not need Haar eigenvectors or eigengap estimates for the bulk. The cancellation specifically exploits the skew, ordered Gram structure.

## 4. Gaussian estimates and proof of (5)

The following elementary or classical estimates concern \(G=X^TX\):
\[
 \|G\|=O_{\Pr}(1),\quad \|D-I\|=O_{\Pr}(\sqrt{\log n/n}),
 \quad h=O_{\Pr}(\sqrt{\log n/n}),\quad T=O_{\Pr}(n^2).         \tag{9}
\]
The first follows directly from fixed-radius sphere nets and Gaussian scalar tails for \(u^TXv\): a \(1/4\)-net has size at most \(9^n\), and the union bound over two nets, with the usual net approximation \(\|X\|\le2\max|u^TXv|\), gives a fixed sufficiently large operator bound with exponentially high probability. The diagonal bound follows by the chi-square moment generating function and union over columns. For offdiagonal entries condition on one Gaussian column: its inner product with a second has centered Gaussian distribution of variance its squared norm divided by \(n\); using the diagonal bound gives the stated maximum after union over \(n(n-1)\) entries.

To see the last bound without a growing-index hard-edge estimate, delete two columns of \(X\), obtaining \(Y\) of size \(n\times(n-2)\). Write increasing eigenvalues \(\eta_1,\ldots,\eta_{n-2}\) of \(Y^TY\). Interlacing gives \(\eta_i\le\gamma_{i+2}\), hence
\[
 \sum_{j=3}^n\gamma_j^{-1}\le\operatorname{tr}(Y^TY)^{-1}.
\]
The expected latter trace is \(n(n-2)\): each diagonal entry of the inverse equals the reciprocal squared distance of a column of \(Y\) to the span of the other \(n-3\) columns, by the Schur complement. Conditional on those columns, this squared distance has law \(\chi_3^2/n\). Its reciprocal mean is \(n\), using the elementary gamma integral. Markov gives \(O_{\Pr}(n^2)\) for the tail. The first two reciprocal eigenvalues are \(O_{\Pr}(n^2)\) because the real square Wishart law has jointly
\[
 (n^2\gamma_1,\ldots,n^2\gamma_m)\Rightarrow
               (\Lambda_1,\ldots,\Lambda_m),\quad
 0<\Lambda_1<\cdots<\Lambda_m<\infty\text{ a.s.}              \tag{10}
\]
This is exactly the normalization of Ramírez–Rider [3, Theorem 1, \(\beta=1,a=0\)]; their unscaled Laguerre matrix has entries of order one, whereas \(X\) has entries of order \(1/\sqrt n\). Thus (9) follows.

Reinsert the independent permutation. On a set of \(G\) of arbitrarily high probability the right side of (8) is at most a fixed constant times \(n^3\log n\). Conditional Markov's inequality then yields
\[
 \|G^{-1/2}KG^{-1/2}\| \le \|G^{-1/2}KG^{-1/2}\|_F
                  =O_{\Pr}(n^{3/2}\sqrt{\log n}).
\]
For example first bound the probability that the right side of (8) exceeds \(M n^3\log n\), then let the conditional Markov threshold tend to infinity. By exchangeability of the order this is the desired unconditional estimate. Finally the diagonal perturbation in (4) has norm at most \(\|G^{-1}\|\|D-I\|/2\le T\|D-I\|/2\), also \(O_{\Pr}(n^{3/2}\sqrt{\log n})\). This proves (5).

## 5. A relative sector bound and exclusion of spurious unit-modulus eigenvalues

We need more than (5), since eigenvalues \(\beta\) of small modulus might conceivably yield \(1-\beta^{-1}\) close to the unit circle. Two deterministic facts resolve this.

First the triangular part of a matrix of order \(n\) has operator norm at most \((1+\lceil\log_2 n\rceil)\) times the full matrix norm. For the strict lower part, pad by zeros to a power of two, and write it as the sum over levels of the offdiagonal lower-left blocks of all dyadic parent intervals at that level. Within each level row and column supports are disjoint, so the norm of the block sum is at most the matrix norm. There are \(\lceil\log_2 n\rceil\) levels. The diagonal costs at most one additional matrix norm. The same bound applies in every permuted order. Hence \(\|K\|\le C\log(n+1)\|G\|\).

Second, for any eigenvalue \(\beta\) of \(B\) with complex unit eigenvector \(z\), set \(w=G^{-1/2}z\), \(u=\operatorname{Re}\beta\), \(v=\operatorname{Im}\beta\). Equation (4) gives
\[
 u=\frac12(1+w^*Dw),\qquad |v|\le\|K\|\|w\|^2.                \tag{11}
\]
On the event \(\|G\|\le C_0\) and \(D\ge I/2\), this implies
\[
 u\ge 1/2+1/(4C_0),\qquad
 |\beta|\le C_1\log(n+1)\,u,\qquad 2u-1\ge c_1u.             \tag{12}
\]
Indeed \(\|w\|^2\ge\|G\|^{-1}\) and \(\|w\|^2\le2 w^*Dw=4(u-1/2)\). The constants depend only on \(C_0\). By (9) this event has arbitrarily high probability for fixed sufficiently large \(C_0\); the net proof in fact gives one fixed \(C_0\) with probability tending to one.

For \(\lambda=1-\beta^{-1}\) the exact modulus defect is
\[
 1-|\lambda|^2=\frac{2u-1}{|\beta|^2}.                        \tag{13}
\]
Thus if \(|\beta|\le n^2/\log^2(n+1)\), (12)–(13) give
\[
 1-|\lambda|^2\ge \frac{c_2\log(n+1)}{n^2}.                   \tag{14}
\]
This is much larger than the leading hard-edge defects of order \(n^{-2}\).

For the other eigenvalues \(|\beta|>n^2/\log^2(n+1)\), put \(e_n=\|B-S\|\). The elementary resolvent bound for the symmetric matrix \(S\) puts every eigenvalue of \(B\) within distance \(e_n\) of the spectrum of \(S\): if the distance is larger, factor through \(S-\beta I\) and use the Neumann series. Its spectrum is positive real, so \(|v|\le e_n\). By (5), uniformly in these other eigenvalues,
\[
 |v|/|\beta|\le e_n n^{-2}\log^2(n+1)=o_{\Pr}(1).
\]
Since \(u>0\), \(u/|\beta|\to1\) uniformly in probability and \(u\to\infty\) uniformly on this set, in probability. In particular (13) becomes
\[
 1-|\lambda|^2=\frac{2}{|\beta|}(1+o_{\Pr}(1))                \tag{15}
\]
uniformly over this set.

## 6. Joint real leading eigenvalues

The decreasing eigenvalues of \(S\) are \(s_j=(1+\gamma_j^{-1})/2\). Fix \(m\). By (10),
\[
 (n^{-2}s_1,\ldots,n^{-2}s_{m+1})
      \Rightarrow (1/(2\Lambda_1),\ldots,1/(2\Lambda_{m+1})).
                                                                    \tag{16}
\]
These limiting numbers are strictly decreasing positive finite almost surely. Given any small \(\epsilon>0\), choose fixed \(a>0\), \(M<\infty\) such that with probability at least \(1-\epsilon\) for all sufficiently large \(n\), the first \(m+1\) scaled values of \(S\) are in \([a,M]\) and successive gaps through index \(m+1\) are at least \(a\). This follows by taking \(a\) sufficiently small and \(M\) large, avoiding any boundary atoms of the distributions. On this event each \(s_j,\ j\le m\), is separated from the rest of the spectrum by at least \(a n^2\). By (5), \(e_n=o_{\Pr}(n^2)\). On the additional event \(e_n<a n^2/4\), disjoint complex circles of radius \(a n^2/3\) around those first \(m\) eigenvalues contain exactly one eigenvalue of \(B\) each, with multiplicity: along the homotopy \(S+t(B-S)\), \(0\le t\le1\), the same resolvent bound prevents crossing. Denote these eigenvalues by \(\beta_j\); each is simple and real, because \(B\) is real and the circle is conjugation invariant. Each satisfies \(|\beta_j-s_j|\le e_n\), by the resolvent bound and the separation.

All remaining eigenvalues \(\beta\) are within \(e_n\) of some \(s_j\) with \(j>m\), since they lie outside those circles. In particular \(|\beta|\le s_{m+1}+e_n\). Equations (14) and (15) prove that the corresponding \(\lambda=1-\beta^{-1}\) have strictly smaller moduli than \(1-\beta_m^{-1}\) with probability tending to one on our compact separation event: (14) excludes the small \(\beta\)'s; for the other ones, \(\beta_m-(s_{m+1}+e_n)\ge an^2-2e_n\), and \(s_m\le Mn^2\), giving a fixed positive relative separation in the reciprocal defects in (15). Here the leading defect of \(1-\beta_m^{-1}\) is \(2/\beta_m-1/\beta_m^2\le 2/\beta_m\). Meanwhile \(\beta_1>\cdots>\beta_m\) are real and exceed one for large \(n\), so \(1-\beta_j^{-1}\) are positive, simple and strictly decreasing. Letting \(\epsilon\downarrow0\) establishes the claimed probability. In particular
\[
 n^2(1-\lambda_j(A))=\frac{n^2}{\beta_j}
   =2n^2\gamma_j+o_{\Pr}(1),\qquad j\le m,                    \tag{17}
\]
with the first equality on this event. To see the last equality, divide \(\beta_j-s_j=o_{\Pr}(n^2)\) by \(n^2\) and invert on \([a/2,2M]\); also \(n^2/s_j=2n^2\gamma_j/(1+\gamma_j)\) differs from \(2n^2\gamma_j\) by \(o_{\Pr}(1)\) there. The probability outside those events can be made arbitrarily small. The joint convergence (1) follows from (10) and (17).

## 7. Consequence for the trace inequality

For fixed \(n\), almost surely \(\|A\|<1\): if a nonzero vector preserves its norm under the product of orthogonal projections, each step must preserve its norm and hence fix the vector at that step. It is then orthogonal to every spanning column of \(X\), impossible. Compactness of the unit sphere yields the strict norm bound. If \(A\) has a real positive simple strictly dominant eigenvalue \(r\in(0,1)\), the spectral decomposition gives
\[
 A^s=r^sP+o(r^s),\qquad \operatorname{tr}P=1,
\]
where \(P\) is the rank-one algebraic spectral projection. Any Jordan blocks on the remaining eigenvalues only contribute a polynomial in \(s\) times a smaller exponential. Thus \(\operatorname{tr}(A^s)=r^s(1+o(1))\), while \(\|A^s\|_F^2=O(r^{2s})\). The upper inequality holds for all sufficiently large integer powers for that matrix. Bounded convergence on this event gives
\[
 \limsup_{s\to\infty}p_{n,s}
 \le \Pr\{A_n\text{ has no simple positive strictly dominant eigenvalue}\}.
\]
The right side tends to zero by the \(m=1\) case. Equation (2) follows, even without assuming existence of the inner limit. In particular if using the fixed-dimensional inner-limit identity described by [2], its iterated limit is zero. No such identity was needed for our proof.


## 8. Universal real subgaussian coordinates, including discrete directions

The Gaussian assumption of Theorem 1 can be replaced by independent coordinates of a fixed real centered variance-one subgaussian law. More precisely, let \(M_n=(\xi_{ij})\) have independent copies of such a law, normalize each column to a unit vector, and take the ordered product of hyperplane projections as in Section 1. On the event of a zero column, use any fixed unit vector instead. Then all conclusions (1), (2), (5) and the high-probability real simple modulus ordering hold with the very same real square Laguerre hard-edge limit (1). This includes independent Rademacher entries \(\pm1\); no density, rotational invariance, symmetry of the coordinate law, or matching of moments above the second is imposed. The law is held fixed as \(n\to\infty\).

The proof needs only to re-establish the four estimates (9) and the joint convergence (10), replacing \(X\) by \(M_n/\sqrt n\). All remaining parts of the proof are deterministic or conditional on a uniform independent column order. Since the columns of \(M_n\) are iid, that conditioning step remains exactly valid. In particular the cancellation (8) needs no eigenvector distribution hypothesis.

Let \(K_0\) be a fixed subgaussian scale of \(\xi\), i.e. \(\mathbb E e^{t\xi}\le e^{K_0^2t^2/2}\) for real \(t\), which exists by centered subgaussianity. For any deterministic real unit vectors \(u,v\), \(u^TXv\) is a sum of independent centered variables with squared coefficients summing to \(1/n\), so its tail is bounded by \(2\exp(-nt^2/(2K_0^2))\). Two fixed-radius sphere nets as in §4 thus give \(\|G\|=O_{\Pr}(1)\), in fact bounded by a fixed constant with probability tending to one. The centered variables \(\xi_{ia}^2-1\) are uniformly subexponential. For example, their absolute moments of order \(j\ge2\) are at most \(j!(C K_0^2)^j\), by integrating the subgaussian tail of \(\xi\), so their centered moment generating functions are bounded by \(\exp(C'K_0^4 t^2)\) for \(|t|\le c/K_0^2\), by Taylor expansion. The elementary exponential Markov bound and union over \(n\) columns prove
\[
 \|D-I\|=O_{\Pr}(\sqrt{\log n/n}).
\]
Conditioning on column \(x_a\) of \(X\), the inner product \(x_a^T x_b,\ b\ne a\), is a centered subgaussian variable with scale \(K_0\|x_a\|/\sqrt n\), since column \(x_b\) is independent and has centered independent coordinates. Restricting \(\|x_a\|\le2\) by the diagonal estimate and taking the union over all ordered pairs gives \(h=O_{\Pr}(\sqrt{\log n/n})\), as before.

For the fourth bound we use the published rectangular least-singular-value inequality of Rudelson–Vershynin [4, Theorem 1.1, equation (1.10)]. For an \(n\times q\) matrix \(M\) with the same independent centered variance-one subgaussian entries and \(1\le q\le n\),
\[
 \Pr\{s_{\min}(M)\le t(\sqrt n-\sqrt{q-1})\}
 \le (Ct)^{n-q+1}+e^{-cn},\qquad t>0,                          \tag{18}
\]
with \(C,c>0\) depending on the fixed scale. Letting \(t\downarrow0\) for \(q=n\) shows that \(M_n\) is invertible except on a set of exponentially small probability, so the possible exceptional convention at zero columns is irrelevant. On the invertible event define \(G,D,L,K,B,S,T\) exactly as before. We may put all inverse-dependent quantities equal to zero on the exceptional singular event when making probability estimates.

Take, for each \(j\ge2\), the rectangular submatrix consisting of the first \(n-j+1\) columns of \(M_n\). Its normalized Gram matrix is a principal compression of \(G\). By interlacing its smallest eigenvalue is at most the \(j\)-th increasing eigenvalue \(\gamma_j\) of \(G\). Since
\[
 \sqrt n-\sqrt{n-j}=\frac{j}{\sqrt n+\sqrt{n-j}}\ge \frac{j}{2\sqrt n},
\]
(18) at any fixed \(t_0>0\) with \(Ct_0\le1/2\), followed by the scaling \(n^{-1/2}\), gives
\[
 \Pr\{\gamma_j<c_0 j^2/n^2\}\le 2^{-j}+e^{-cn},
 \qquad 2\le j\le n,\quad c_0=t_0^2/4.                        \tag{19}
\]
Hence for every fixed \(J\ge2\), except on a set of probability at most \(2^{1-J}+n e^{-cn}\), all \(j\ge J\) satisfy
\[
 n^{-2}\sum_{j=J}^n\gamma_j^{-1}
       \le c_0^{-1}\sum_{j=J}^\infty j^{-2}.
\]
The lower tail of \(\gamma_1\) follows either by (18) for \(q=n\), allowing \(t\downarrow0\), or from the joint universality below. In particular \(n^{-2}\gamma_1^{-1}=O_{\Pr}(1)\) on the invertible event. For any desired probability error first choose \(J\) large to control the exceptional event, then bound the at most \(J-1\) remaining reciprocals by \((J-1)\gamma_1^{-1}\). This proves \(T=O_{\Pr}(n^2)\) without any finite moments of the inverse of a discrete matrix.

Finally Tao–Vu [5, Theorem 6.2, §6.1] give the joint universality of each fixed number of least singular values of \(M_n\) in the scaling \(n s_j^2\), under the existence of a sufficiently high absolute moment. Subgaussianity meets that hypothesis. In particular the law of \((n^2\gamma_1,\ldots,n^2\gamma_m)\) has the same weak limit as the real Gaussian model: apply their two-sided shrinking-neighborhood probability comparison to continuity sets of the limit in (10), using a slightly enlarged and reduced fixed neighborhood before passing to the limit if needed. Ramírez–Rider [3] thus gives (10), including strict simplicity and positivity of the limiting points. (This step does not claim that the finite non-Gaussian Gram eigenvalues are distinct almost surely; the required scaled gaps hold with arbitrarily high probability by (16).)

All four bounds (9) and the joint convergence (10) are established. On the invertible event, the ordered projection identity (3) follows for any nonzero columns, independently of normalization. Equations (5) and (11)–(17) and the fixed-probability spectral-window argument remain valid verbatim. The trace-power implication in §7 is deterministic on the good event, and the singular probability tends to zero. Thus (2) holds also for these normalized iid coordinate directions. No general fixed-\(n\) limit identity for non-Gaussian directions is needed or asserted.


## References


[1] Y. Bulatov, *Trace inequality involving random projections*, MathOverflow, January 5, 2025, https://mathoverflow.net/questions/485413/trace-inequality-involving-random-projections . Actual post asks for explanation of empirical inequalities and notes the role of large dimension or power.

[2] *Does the failure probability of Bulatov's trace inequality vanish for large dimension?*, LeftToSolve community-proposed problem, https://lefttosolve.com/p/mo-485413-large-power . Exact iterated large-power/large-dimension conjecture. We give a mathematical proof without relying on or claiming any platform submission.

[3] J. A. Ramírez and B. Rider, *Diffusion at the random matrix hard edge*, Communications in Mathematical Physics 288 (2009), 887–906, https://arxiv.org/abs/0803.2043 , Theorem 1 (simple positive hard-edge eigenvalues and joint convergence of each fixed finite window), in the real square case \(\beta=1,a=0\). This classical hard-edge input is explicitly imported; our transfer to the nonnormal ordered projection product is the new argument.



[4] M. Rudelson and R. Vershynin, *The smallest singular value of a random rectangular matrix*, Communications on Pure and Applied Mathematics 62 (2009), 1707–1739, https://arxiv.org/abs/0802.3956 , Theorem 1.1, equation (1.10). Exact rectangular tail for iid centered variance-one real subgaussian entries, including discrete laws.

[5] T. Tao and V. Vu, *Random matrices: the distribution of the smallest singular values*, Geometric and Functional Analysis 20 (2010), 260–297, https://arxiv.org/abs/0903.0614 , §6.1, Theorem 6.2 (joint bottom-\(k\) singular-value universality for finite sufficiently high moments). The classical hard-edge law and these universality/least-singular-value theorems are credited inputs; our new transfer concerns the leading eigenvalues of the nonnormal ordered projection product, not the Gram matrix itself.


## Verification and scoped prior screen

The 17,033-byte Gaussian proof and 6,947-byte universal delta were independently cold reconstructed by the root and both prior/combinatorics reviewers, all HARD, including the exact permutation variance and weighted cancellation, hard-edge scaling, sector comparison, simple real homotopy count, and RV/Tao–Vu subgaussian extension. The integrated mathematical content is unchanged. Current direct sources [1–3] and the adjacent fixed-moment/global singular-density literature were checked; raw WRS 14,045 / AIRR 5,265 at 19:15 UTC were screened with Bulatov, random projection and trace-power aliases, with no exact matching result. Fresh complete own main-tree review at 209e448c1da0d9a163b0a04362cafc3a213d1b71 found no Bulatov or projection-product match. This is a scoped claim for the iterated trace question and fixed leading eigenvalue hard edge, not the entire original all-powers inequality or a global eigenvalue-density claim.
