# Purely absolutely continuous block Jacobi operators with zero pointwise lower transport exponents

**Abstract.** Chen and Li prove pointwise ballistic escape for every scalar half-line or whole-line Jacobi operator with bounded positive hopping whenever the initial spectral measure has a nonzero absolutely continuous component. We show a sharp obstruction to extending their conclusion to finite-width block Jacobi operators. Already in complex width two (and real width three), a block Jacobi operator with bounded coefficients, invertible positive-definite hopping blocks and purely absolutely continuous interval spectrum of multiplicity one can have a finitely supported initial state whose unaveraged lower transport exponent is zero for every positive moment order, despite ballistic averaged moments and upper exponent one. The construction uses smooth, rank-deficient matrix spectral data that encode increasingly late phases into low-degree vector-polynomial spaces. We also prove that the scalar pointwise escape conclusion does extend to every finite width if the absolutely continuous boundary spectral density has full matrix rank almost everywhere on its support. This is a precise sufficient multiplicity condition, not a classification of all rank-deficient operators.

## 1. Statement

Let $m\ge1$ be the block width and $H$ a half-line block Jacobi operator on $\ell^2(\mathbb N_0;\mathbb C^m)$,
$$(Hu)_n=A_{n-1}u_{n-1}+B_nu_n+A_n^*u_{n+1},$$
with the $n=-1$ term omitted, $B_n=B_n^*$, and $A_n$ invertible for all $n$. Assume $\sup_n\|A_n\|<\infty$; the onsite matrices may be arbitrary Hermitian, with the self-adjoint operator on the domain of the diagonal part. The position moment for a unit initial state $\psi$ is
$$M_p(t)=\sum_{n\ge0}n^p\|(e^{-itH}\psi)_n\|^2,\quad p>0,$$
and write $\beta^-_\psi(p)$ and $\beta^+_\psi(p)$ for the limit inferior and superior of $\log(1+M_p(t))/(p\log t)$ as $t\to+\infty$. Let $q=\|P_{\rm ac}(H)\psi\|^2$ denote its absolutely continuous spectral mass.

**Theorem 1 (counterexamples).** For every $1\le r<m$ there exists a complex width-$m$ block Jacobi operator with $\|H\|\le1$, all $A_n$ positive definite and invertible, and purely absolutely continuous spectrum $[-1,1]$ of constant multiplicity $r$. There is an initial unit vector on block zero such that for some times $t_j\to\infty$ and integers $d_j=t_j^{o(1)}$,
$$\sum_{n>d_j}\|(e^{-it_jH}\psi)_n\|^2\le t_j^{-2j},\qquad
\beta^-_\psi(p)=0,\quad\beta^+_\psi(p)=1\quad(p>0). \tag{1}$$
The same operator has $T^{-1}\int_0^T M_p(t)dt\asymp T^p$ for every $p>0$. Its boundary matrix spectral density is smooth on the interior of the spectrum. In particular width two with $r=1$ suffices.

For real symmetric diagonal blocks and real positive definite hopping blocks, the same conclusions hold in width three with multiplicity one (and in width $r+2$ with multiplicity $r$ by adding independent scalar channels as in the proof). Thus the failure is not caused by complex-valued hopping alone. No uniform positive lower bound on all $A_n$ is asserted.

**Theorem 2 (full multiplicity suffices).** Let $\boldsymbol\mu$ be the $m\times m$ matrix spectral measure of the boundary block, and $W(E)$ its absolutely continuous density with respect to Lebesgue measure. Suppose $W(E)$ is positive definite at almost every $E$ where it is nonzero. For any initial unit state $\psi$ with $q>0$ and for every $0<\eta<q$, there exists $v>0$ such that
$$\sum_{n>v|t|}\|(e^{-itH}\psi)_n\|^2\ge\eta\qquad\text{for all sufficiently large }|t|. \tag{2}$$
If $M_p(0)<\infty$, then $M_p(t)\asymp |t|^p$ for large $|t|$. The positive condition is a sufficient full-multiplicity hypothesis for this uniform theorem; no converse for an individual rank-deficient operator is claimed.

The source is Cong Chen and Yong Li, *Pointwise Ballistic Transport for One-Dimensional Jacobi Operators*, arXiv:2612.48159v1 (2026), actual Theorem 1 and Lemma 3, https://arxiv.org/html/2612.48159v1. Their scalar theorem, which answers a scalar open problem of Damanik--Fillman, is an antecedent and is not contradicted here.

## 2. A smooth spectral phase encoding

We first give a simple construction for arbitrary complex rank defect. Let $\rho(dE)=\frac12\mathbf1_{[-1,1]}(E)dE$, and let $l=m-r\ge1$. Choose an assignment $i(j)\in\{1,\ldots,l\}$ that visits each index infinitely often, for example cyclically. We construct increasing positive integer times $t_j$ and coefficients
$$\epsilon_j=t_j^{-j},\qquad\delta_j=t_j^{-j},$$
and set
$$f_h(E)=\sum_{j:i(j)=h}\epsilon_j e^{-it_jE},\qquad 1\le h\le l. \tag{3}$$
They will satisfy $t_j\ge 2^j$ and
$$\epsilon_{j+1}\le\frac18\epsilon_j\delta_j,\quad
\epsilon_{j+1}\le\frac12\epsilon_j. \tag{4}$$
At stage $j$, there exist polynomials $Q_{h,j}$ (complex coefficients), each of degree at most $d_j\le t_j^{1/j}$, such that
$$\left\|f_h-Q_{h,j}-\mathbf1_{\{i(j)=h\}}\epsilon_j e^{-it_jE}\right\|_{L^\infty([-1,1])}\le\epsilon_j\delta_j. \tag{5}$$

Here is the construction, including the dependence of the approximation accuracy on the chosen time. At stage $j$ the earlier finite sums in (3) are fixed. For $j=1$ take the approximating polynomials to be zero, $d_1=1$, and $t_1\ge4$. For $j>1$, take $t_j$ so large that the inequalities at stage $j-1$ in (4) and $t_j\ge 2^j$ hold, and choose
$$d_j=\left\lceil\max\{2e t_{j-1},\log_2(8t_j^{2j})\}\right\rceil.$$
We may also ensure $d_j\le t_j^{1/j}$ because for fixed previous $t_{j-1}$ and fixed $j$ a logarithm grows more slowly than that positive power. Truncate the Taylor series of every earlier exponential at degree $d_j$ and multiply by its coefficient. For $s\le t_{j-1}$ and $|E|\le1$, the Taylor remainder is at most $2\,2^{-d_j}$: the estimate $k!\ge(k/e)^k$ bounds the first omitted term and the ratio of subsequent term magnitudes by at most $1/(2e)$. The sum of all coefficients is at most one by (4) and $t_1\ge4$. Thus these approximants to earlier terms have error at most $\epsilon_j\delta_j/4$. All later terms total at most $2\epsilon_{j+1}\le\epsilon_j\delta_j/4$. In particular (5) holds (with room in the error constant). This also covers the first stage. The series (3) and every termwise derivative converge uniformly on the real interval, since for any fixed derivative order $k$, $\sum_j\epsilon_j t_j^k=\sum_jt_j^{k-j}<\infty$. Thus the functions are smooth.

The family $1,f_1,\ldots,f_l$ has no nontrivial polynomial relation over the complex numbers. Indeed suppose
$$P_0(E)+\sum_{h=1}^lP_h(E)f_h(E)=0\quad\text{for almost every }E\in[-1,1].$$
All functions are continuous, so the identity holds everywhere on that interval. If all $P_h$ for $h\ge1$ vanish, then $P_0$ vanishes. Otherwise select $h$ with $P_h$ not identically zero and take the infinite subsequence $i(j)=h$. Inserting (5) and dividing by $\epsilon_j$ gives a polynomial of degree at most $d_j+D$, where $D$ is fixed (the maximum original polynomial degree), approximating $P_h(E)e^{-it_jE}$ with uniform error at most $C\delta_j\to0$. This is impossible. To see it directly, choose a nondegenerate closed interval $I$ in $(-1,1)$ on which the real part of $e^{i\phi}P_h(E)$ is bounded below by a positive constant for a fixed phase $\phi$. At the consecutive alternating grid points $E_k=k\pi/t_j\in I$, the real parts of the approximating polynomial times $e^{i\phi}$ must have strictly alternating signs for sufficiently large $j$. The real polynomial must therefore have at least $|I|t_j/\pi-O(1)$ distinct real zeros by the intermediate value theorem. This contradicts $d_j+D=o(t_j)$. This proof does not assume any rational-function asymptotics or polynomial density criterion beyond the elementary zero count.

For a real version, take one copy each of
$$f_c(E)=\sum_j\epsilon_j\cos(t_jE),\qquad f_s(E)=\sum_j\epsilon_j\sin(t_jE),\tag{6}$$
using the same stage construction with $d_j$ if necessary increased to meet the same error bounds (the real and imaginary Taylor parts have the same bound). Their earlier approximants $Q_{c,j},Q_{s,j}$ are real polynomials. The same bounds as (5) hold with leading cosine and sine respectively; choosing the slack of the construction above ensures that the **combined complex approximation**
$$\left\|\epsilon_j^{-1}\{(f_c-Q_{c,j})-i(f_s-Q_{s,j})\}-e^{-it_jE}\right\|_\infty\le\delta_j. \tag{7}$$
Indeed the combined error is bounded directly by the complex Taylor and tail errors for the series $f_c-if_s=\sum_j\epsilon_j e^{-it_jE}$. Independence over polynomials of $1,f_c,f_s$ follows from the same sign-change proof. If a relation has coefficient polynomials $P_c,P_s$ not both zero, its polynomial approximant has target $P_c(E)\cos(t_jE)+P_s(E)\sin(t_jE)$ up to vanishing uniform error. Choose an angle $\vartheta$ and a phase $\phi$ so that the real part of $e^{i\phi}(P_c(E)\cos\vartheta+P_s(E)\sin\vartheta)$ is bounded below by a positive constant in a nondegenerate interval. Such a choice exists because at a point where one polynomial is nonzero, one may take $\vartheta=0$ or $\pi/2$ and choose the phase. Use now the alternating grid $E_k=(\vartheta+k\pi)/t_j$. The same contradiction follows even for complex coefficient relations, and hence certainly for real ones.

## 3. Building bounded block Jacobi operators

On $\mathcal H=L^2([-1,1],\rho;\mathbb C^r)$ let $L$ be multiplication by $E$. Let $e_1,\ldots,e_r$ be the constant coordinate vectors. Take the $m$ generating vectors
$$e_1,\ldots,e_r,\ f_1e_1,\ldots,f_le_1.$$
Let $\mathcal V_n$ be the span of their products by $E^k$ for $0\le k\le n$. Section 2 shows these $m(n+1)$ vectors are linearly independent: a relation in the first coordinate reduces to the polynomial independence proved there, and in the other coordinates to an ordinary polynomial relation. Thus $\dim\mathcal V_n=m(n+1)$. Their increasing union is dense since it contains all coordinate-vector polynomials.

Put $\mathcal K_n=\mathcal V_n\ominus\mathcal V_{n-1}$ ($\mathcal V_{-1}=0$). Then each $\mathcal K_n$ has dimension $m$ and their orthogonal direct sum is all of $\mathcal H$. Since $L\mathcal V_n\subset\mathcal V_{n+1}$ and $L$ is self-adjoint, it maps $\mathcal K_n$ into $\mathcal K_{n-1}\oplus\mathcal K_n\oplus\mathcal K_{n+1}$. Also
$$\mathcal V_{n+1}=\mathcal V_n+L\mathcal V_n,\qquad L\mathcal V_{n-1}\subset\mathcal V_n,$$
so the map $A_n=P_{\mathcal K_{n+1}}L|_{\mathcal K_n}$ is onto and hence invertible. In orthonormal bases of each block this is a block Jacobi matrix. One can recursively make all its lower hopping blocks positive definite by polar decomposition: after choosing the basis of block $n$, choose the basis of block $n+1$ via the unitary factor of the invertible lower block, leaving its positive factor as the matrix of $A_n$. This recursion does not change the previously chosen blocks. The diagonal matrices are Hermitian and the whole operator has norm one since $\|L\|=1$. In the real construction start with $r$ coordinate generators and $f_ce_1,f_se_1$, so $m=r+2$. All inner products for real generators are real; choose real Gram--Schmidt bases and real orthogonal polar gauges. This gives the claimed real version.

The first block basis can be chosen with first vector the unit constant $e_1$, and the initial block-zero vector $\psi$ corresponds to it. The operator is unitarily equivalent by construction to $L$, which has purely absolutely continuous spectrum $[-1,1]$ of constant multiplicity $r$. The boundary spectral measure's entries in the first block basis are inner products of smooth generator combinations at $E$ times $\rho(dE)/dE$; its density is smooth on $(-1,1)$ and has rank $r$ there. (Values at the two endpoints of the support are not relevant.) This is ordinary block orthogonalization or matrix Favard correspondence, included directly to verify that our model really has the asserted finite block width and invertible positive hopping.

## 4. Vanishing pointwise lower exponents and averaged ballisticity

In the spectral representation $e^{-it_jH}\psi$ is $e^{-it_jE}e_1$. The vector $\epsilon_j^{-1}(f_{i(j)}-Q_{i(j),j})e_1$ lies in $\mathcal V_{d_j}$ and is within distance $\delta_j$ of it in Hilbert norm by (5). In the real case use the combination (7) instead, which is also in that space. Therefore the orthogonal projection onto the first $d_j+1$ blocks has squared tail error at most $\delta_j^2=t_j^{-2j}$, as in (1).

To control moments, a bounded banded operator has a simple exponential spatial tail outside a linear cone. The $n$th block of $H^k\psi$ vanishes for $k<n$. For $n\ge\lceil2e|t|\rceil$ and $n\ge1$ the Taylor series of the unitary and $\|H\|\le1$ give
$$\|(e^{-itH}\psi)_n\|\le\sum_{k\ge n}\frac{|t|^k}{k!}\le2\,2^{-n}.$$
Consequently with $L_j=\lceil2et_j\rceil$,
$$M_p(t_j)\le d_j^p+L_j^p\delta_j^2+4\sum_{n>L_j}n^p4^{-n}. \tag{8}$$
For every fixed $p>0$, the right-hand side is at most $t_j^{p/j}+o(1)$ since $d_j\le t_j^{1/j}$. This proves zero lower transport exponent. The same linear-cone tail bound, without the special times, gives $M_p(t)\le C_p(1+|t|^p)$ for all times.

For completeness the averaged lower bound is direct and does not require a general transport theorem. For any normalized spatial block basis vector $\varphi$ (viewed in $\mathcal H$), the matrix element against the evolved initial vector is the Fourier transform of $\overline{\varphi_1(E)}\mathbf1_{[-1,1]}/2$. Plancherel gives
$$\int_{\mathbb R}|\langle\varphi,e^{-itL}e_1\rangle|^2dt
=\pi\int_{-1}^1|\varphi_1(E)|^2\rho(dE)\le\pi.$$
There are $m(N+1)$ basis vectors in the blocks $0,\ldots,N$. Thus the average mass in those blocks over any time interval of length $T$ is bounded by $\pi m(N+1)/T$. Take $N=\lfloor T/(4\pi m)\rfloor$ and $T$ large, to obtain at least half the averaged mass outside. This proves $T^{-1}\int_0^T M_p(t)dt\ge c_{p,m}T^p$. The upper bound was just proved. Applying the same estimate on the interval $[T/2,T]$, with $N=\lfloor T/(8\pi m)\rfloor$, provides a time $s_T\in[T/2,T]$ with exterior mass at least (say) $1/3$, and hence $M_p(s_T)\ge c_{p,m}T^p$. The upper exponent is one. This completes Theorem 1.

## 5. Full-rank density: positive block extension

For an arbitrary half-line block Jacobi matrix as in Theorem 2, the first block is cyclic as a collection: invertibility of the hopping blocks inductively gives that vector polynomials in $H$ of degree at most $n$ applied to the boundary block span exactly the first $n+1$ blocks. Every finite-support vector is in the domain of all powers, because application of $H$ preserves finite support. The spectral representation of this cyclic collection is the matrix-measure Hilbert space $L^2(\boldsymbol\mu)$ with $H$ acting as multiplication by $E$, and the spatial projection onto the first $n+1$ blocks is the projection $\Pi_n$ onto vector polynomials of degree at most $n$. These facts follow equally by the elementary spectral theorem for the finite set of generators; the preceding span identity proves the required projection correspondence, not merely inclusion.

An absolutely continuous state is represented by a vector function $f$ in $L^2(W(E)dE)$, set equal to zero on the singular part of the matrix measure. We show
$$\lim_{v\downarrow0}\limsup_{|t|\to\infty}
\|\Pi_{\lfloor v|t|\rfloor}(e^{-itE}f)\|_{L^2(\boldsymbol\mu)}=0. \tag{9}$$
Set $F_K=\{|E|\le K,\ K^{-1}I\le W(E)\le KI\}$. The full-rank hypothesis gives $f_K=\mathbf1_{F_K}f\to f$ in the absolutely continuous Hilbert norm as $K\to\infty$ by monotone exhaustion (outside the support $W=0$ contributes no norm). For any vector polynomial $P=(P_1,\ldots,P_m)$ of degree at most $n$ and unit norm in the matrix measure, each component satisfies
$$\int_{F_K}|P_i(E)|^2dE\le K.$$
On $F_K$ every component $g_i=(Wf_K)_i$ lies in $L^2(\mathbf1_{F_K}dE)$, since $W\le KI$ and $\|Wf_K\|^2\le K f_K^*Wf_K$. The inner product is
$$\langle P,e^{-itE}f_K\rangle=\sum_i\int_{F_K}\overline{P_i(E)}e^{-itE}g_i(E)dE.$$
Apply the scalar polynomial projection Lemma 3 of Chen--Li to the finite compactly supported absolutely continuous measure $\mathbf1_{F_K}dE$ and each $g_i$. If this measure is zero the assertion is trivial. Each scalar polynomial has norm at most $\sqrt K$ therein, and the fixed finite sum tends to zero in the iterated low-speed limit, uniformly over the unit vector-polynomial ball. This proves (9) for $f_K$; the omitted $f-f_K$ contributes at most its Hilbert norm uniformly, so (9) follows by $K\to\infty$. This is a direct extension of the source's scalar lemma under the specified full-rank condition; the source lemma is an antecedent.

For a unit initial state $\psi$, split into absolutely continuous and singular parts of norms $\sqrt q$ and $\sqrt{1-q}$. The interior spatial norm of the evolved singular part is at most $\sqrt{1-q}$ by unitarity; that of the absolutely continuous part can be made arbitrarily small for all sufficiently large times by (9), choosing a fixed sufficiently small $v>0$. Hence the interior norm of the full state is eventually bounded above by $\sqrt{1-q}+\varepsilon$. Choose $\varepsilon>0$ so that its square is below $1-\eta$. This proves (2), with no initial spatial moment assumption.

For the moment upper bound when $M_p(0)<\infty$, here is a direct argument allowing unbounded diagonal blocks. Fix a scale $L\ge1$ and bounded weights $w_n=\min((L+n)^p,R)$ with $R\ge L^p$. These scalar block weights commute with the diagonal part and neighboring weights have ratio at most $(1+1/L)^p$. The commutator with the hopping part, using $2ab\le a^2+b^2$, gives for the evolved state
$$\left|\frac d{dt}\sum_n w_n\|\psi_t(n)\|^2\right|
\le\frac{C_p\sup\|A_n\|}{L}\sum_n w_n\|\psi_t(n)\|^2.$$
To justify the derivative first use vectors in the operator domain: the bounded block-scalar weight preserves the diagonal domain and its commutator with the bounded hopping part is bounded. Extend the resulting bound to all initial vectors by norm approximation with the fixed bounded weight. Gronwall for $|t|\le L$, then monotone convergence $R\to\infty$, gives
$$M_p(t)\le C_{p,H}\big(L^p+M_p(0)\big),\qquad |t|\le L,$$
using $(L+n)^p\le C_p(L^p+n^p)$. Set $L=\max(1,|t|)$. The lower bound follows from (2) by summing $n^p$ over the exterior. This completes Theorem 2.

## 6. Scope and antecedents

The scalar pointwise theorem of Chen--Li remains valid and is used in Section 5. Their scalar proof relies on truncation of scalar polynomial representatives; a rank-deficient matrix weight does not control the individual polynomial coordinates, as the explicit construction shows. The positive result and counterexamples identify a genuine finite-width multiplicity distinction, even with interval spectrum and smooth interior spectral density. The operator is a general bounded block Jacobi matrix with invertible (gauge-positive) hopping, not necessarily a standard strip Schrödinger operator with identity hopping, a periodic or ergodic block operator, or one with a uniform positive lower bound on hopping singular values.

D. Damanik, T. Malinovitch and G. Young, *What is ballistic transport?*, arXiv:2403.19618 (2024), J. Spectr. Theory, DOI10.4171/JST/532, discuss (Open Question 4) scalar one-dimensional Schrödinger pointwise ballisticity from pure absolutely continuous spectrum and distinguish several averaged/unaveraged notions. The present counterexample is block-valued and does not purport to disprove their scalar Schrödinger question. Classical matrix orthogonal-polynomial/block Favard realization and time-averaged transport via the absolutely continuous spectrum are antecedents; our realization and elementary Plancherel average are given explicitly. The new mechanism is the low-degree phase encoding in smooth but rank-deficient spectral data, which realizes arbitrarily late subpolynomial-position concentration in genuinely finite block width.

## References

- C. Chen and Y. Li, *Pointwise Ballistic Transport for One-Dimensional Jacobi Operators*, arXiv:2612.48159v1, 2026, https://arxiv.org/html/2612.48159v1, especially Theorem 1, Proposition 2.1, and Lemma 3.
- D. Damanik, T. Malinovitch, G. Young, *What is ballistic transport?*, arXiv:2403.19618, https://arxiv.org/abs/2403.19618, DOI 10.4171/JST/532.
