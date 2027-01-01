# Leading and rightmost eigenvalues of nonnormal matrices from one Krylov sequence

## Abstract

Problem 3.9 of the Simons workshop on Linear Systems and Eigenvalue Problems asks for a matrix–vector-query algorithm returning an approximation to a leading eigenvalue of an arbitrary diagonalizable nonnormal matrix; it also proposes finding all near-leading eigenvalues and a rightmost-eigenvalue variant. We give randomized algorithms answering these questions using only \(O(\epsilon^{-1}\log(nK/\delta))\) products with \(A\), where \(K\) is a supplied upper bound on its eigenvector condition number and \(1-\delta\) is the success probability. All queries form one ordinary Krylov sequence from one Gaussian starting vector. No products with \(A^*\), shifted linear solves, eigengap assumption, or spectral discretization of more than \(O(1/\epsilon)\) directions or heights are required. The single-output result approximates an actual eigenvalue in the stipulated near-leading band, both for maximum modulus and maximum real part. For the stronger list variant, every eigenvalue in the specified near-edge band lies within \(\epsilon\) times the spectral radius of some reported point, and every reported point is likewise within that distance of a true eigenvalue (with only a slightly widened radial or real-part band for this reverse inclusion). The key is a single random vector simultaneously testing the supremum of every spectral polynomial, followed by explicit bounded analytic filters realized by finite-degree polynomials; a positive Laplace-kernel representation also yields an efficient exterior pole filter on an arbitrary spectral half-plane without actually inverting a matrix. We address exact matvec query complexity, not floating-point stability.

## 1. Statement and scope

Let \(A=V\Lambda V^{-1}\in\mathbb C^{n\times n}\) be diagonalizable, with its eigenvalues listed with multiplicity in diagonal \(\Lambda\). Write \(R=\rho(A)=\max_{\lambda\in\sigma(A)}|\lambda|\), \(r=\max_{\lambda\in\sigma(A)}\operatorname{Re}\lambda\). A matvec query specifies a vector \(u\) and returns \(Au\). The algorithm is supplied \(n\), an upper bound \(K\ge1\) for the condition number \(\|V\|_2\|V^{-1}\|_2\) of some diagonalization, and parameters \(0<\epsilon\le1/2\), \(0<\delta<1\). One may take any known bound exceeding the infimum over all diagonalizations; no eigenvectors, eigenvalues, spectral norm or spectral radius are supplied.

**Theorem 1.** There is a randomized algorithm which, with probability at least \(1-\delta\), produces the following, simultaneously:

(a) A point \(w_{\rm mod}\) with \(|w_{\rm mod}-\lambda|\le\epsilon R\) for some actual eigenvalue \(\lambda\) satisfying \(|\lambda|\ge(1-\epsilon)R\).

(b) A point \(w_{\rm re}\) with \(|w_{\rm re}-\lambda|\le\epsilon R\) for some actual eigenvalue \(\lambda\) satisfying \(\operatorname{Re}\lambda\ge r-\epsilon R\).

(c) A finite list \(L_{\rm mod}\) of at most \(C/\epsilon\) points, every eigenvalue of modulus at least \((1-\epsilon)R\) having distance at most \(\epsilon R\) to this list. Each reported point is within \(\epsilon R\) of some actual eigenvalue of modulus at least \((1-1.3\epsilon)R\).

(d) A finite list \(L_{\rm re}\) of at most \(C/\epsilon\) points, every eigenvalue with real part at least \(r-\epsilon R\) having distance at most \(\epsilon R\) to this list. Each reported point is within \(\epsilon R\) of some actual eigenvalue of real part at least \(r-1.3\epsilon R\).

The total number of matrix–vector products for **all four** outputs is at most
\[
C'\epsilon^{-1}\log(2nK/\delta) . \tag{1}
\]
All products lie in the one Krylov sequence \(b,Ab,A^2b,\ldots\) from a standard complex Gaussian \(b\). Repeated eigenvalues are allowed. The constants are absolute. For \(R=0\) the algorithm returns zero and singleton lists, correctly since diagonalizability then implies \(A=0\).

The source is Amsel et al., *Linear Systems and Eigenvalue Problems: Open Questions from a Simons Workshop*, latest directly checked [arXiv:2602.05394v3](https://arxiv.org/html/2602.05394v3), §3.5, scribe Rikhav Shah, Problem 3.9. Its main question seeks an approximation to **some** eigenvalue of modulus at least \((1-\epsilon)R\); the immediately following strengthening explicitly asks to approximate each such eigenvalue, and Lin Lin's variant asks about the rightmost eigenvalue. Our (a) directly answers the main problem, (c) answers that strengthening in the stated no-spurious-approximation list sense, and (b),(d) give the analogous rightmost results. The source already observes that ordinary power iteration can give a mixed forward/backward spectral-radius approximation and suggests shifted inverse iteration on a circle as a possible further step. We credit that observation rather than claiming new power-iteration fundamentals. Our new method requires no inverse iteration.

The list theorem deliberately states the reverse inclusion with a widened near-edge band. It is not an exact classification of eigenvalues at a sharp radial cutoff and gives no multiplicities or one-to-one eigenvalue labeling. In particular it does not assert that a reported list point must match an eigenvalue *inside* the un-widened band. This is unnecessary for the source's demand that every near-leading eigenvalue receive an approximation and is distinct from (a), whose single-output band is exactly the source's. The guarantee is in the oracle model of exact vector arithmetic and a supplied conditioning bound; we do not count finite precision bits or claim an a posteriori verification of an unknown \(K\).

## 2. The uniform polynomial-norm event

Let \(b\) have independent standard complex Gaussians, normalized so that a scalar standard complex Gaussian has \(\mathbb E|b_j|^2=1\). Set
\[
J=2nK/\delta,\qquad \ell=\log J.
\]
For a scalar polynomial \(p\) define
\[
M(p)=\max_{\lambda\in\sigma(A)}|p(\lambda)|,\qquad
N(p)=\|p(A)b\|_2/\|b\|_2 .
\]
We claim that with probability at least \(1-\delta\) the single event
\[
J^{-1}M(p)\le N(p)\le J M(p)
\quad\text{holds for every complex scalar polynomial }p. \tag{2}
\]
Here the quantifier truly is simultaneous, including any adaptively chosen coefficients and degrees.

Indeed the rows \(u_i^*\) of \(V^{-1}\) satisfy \(\|u_i\|\ge\|V\|^{-1}\), since each row pairs to one with the corresponding column of \(V\). Each \(u_i^*b\) is complex Gaussian of variance \(\|u_i\|^2\), so
\[
\Pr\big(|u_i^*b|<\|V\|^{-1}\sqrt{\delta/(2n)}\big)
\le\delta/(2n)
\]
from the exponential law of its squared normalized modulus. A union bound gives the good minimum-coordinate event with probability at least \(1-\delta/2\). Markov's inequality and \(\mathbb E\|b\|^2=n\) give \(\|b\|\le\sqrt{2n/\delta}\) with probability at least \(1-\delta/2\). On their intersection, letting \(a=V^{-1}b\) and selecting any maximizing eigenvalue index for \(p\),
\[
\begin{split}
\|p(A)b\|&=\|V p(\Lambda)a\|
 \ge \|V^{-1}\|^{-1}M(p)\min_i|a_i|,\\
\|p(A)b\|/\|b\|&\ge (\delta/(2nK))M(p).
\end{split}
\]
The deterministic upper inequality \(\|p(A)\|\le K M(p)\) proves (2). No independence of the coordinates of \(V^{-1}b\) was used. If eigenvalues repeat, the same proof uses their repeated indices and does not require individual spectral separation. We condition on the event (2) for the rest of the proof.

Whenever the Krylov vectors up to degree \(D\) have been computed, the vector \(p(A)b\) for **any** polynomial of degree at most \(D\) is computable exactly as a scalar linear combination of them, with no additional \(A\)-query. In particular each filter introduced below can be chosen using information already obtained from earlier parts of this same sequence, and all the angle or height tests reuse it. The cost is the **maximum degree** used, not the number or sum of the individual test degrees.

## 3. Estimate the scale and a right spectral half-plane

Choose
\[
m=\lceil 10^4\ell/\epsilon\rceil,\qquad
S=(\|A^mb\|/\|b\|)^{1/m},\qquad
\widehat R=e^{\ell/m}S.
\]
Equation (2) for \(p(z)=z^m\) gives \(R\le\widehat R\le e^{2\ell/m}R\), in particular
\[
R\le \widehat R\le (1+.001\epsilon)R. \tag{3}
\]
The final numerical inequality uses \(2\ell/m\le\epsilon/5000\) and \(0<\epsilon\le1/2\). If \(S=0\), equation (2) implies \(R=0\); return the zero outputs. Otherwise work with the normalized matrix \(B=A/\widehat R\). Its eigenvalues \(z\) lie in \(|z|\le1\). The normalized spectral abscissa is \(\alpha=r/\widehat R\in[-1,1]\). Event (2) remains true, with \(A\) replaced by \(B\), because every polynomial of \(B\) is a polynomial of \(A\) of the same degree, also when the chosen scale depends on \(b\). Denote the normalized quantities by \(M_B(p),N_B(p)\).

For the rightmost tests we need a data-dependent upper bound \(a\) for \(\alpha\) with accuracy .001\(\epsilon\), not an assumed knowledge of the half-plane. Let \(q_m(z)\) be the Taylor polynomial of \(e^{mz}\) at zero through degree \(D_0=\lceil(4m+\log2)/\log2\rceil\). Cauchy's coefficient bound on \(|z|=2\) gives
\[
\sup_{|z|\le1}|q_m(z)-e^{mz}|\le e^{2m}2^{-D_0}\le e^{-2m}/2.
\]
Since \(e^{m\alpha}\ge e^{-m}\), it follows that \(\frac12 e^{m\alpha}\le M_B(q_m)\le\frac32 e^{m\alpha}\). Therefore
\[
a=\frac{\log N_B(q_m)+\log(2J)}{m}
\]
is well-defined and satisfies
\[
0\le a-\alpha\le \frac{\log(3J^2)}m\le .001\epsilon. \tag{4}
\]
The last bound uses \(J>2\), so \(\log(3J^2)<4\ell\), and the choice of \(m\). This proves \(|a|\le1+.001\epsilon\) and that every eigenvalue of \(B\) has real part at most \(a\). This step has degree \(D_0=O(\epsilon^{-1}\ell)\). It is another application of the polynomial-power norm idea, not a call to the matrix exponential.

## 4. One guaranteed near-leading eigenvalue

Put \(L=\lceil16/\epsilon\rceil\), \(t=\lceil100\ell+100\rceil\). Use a circular grid with angles spaced by at most \(\epsilon/1000\). For each \(\theta\), form the Dirichlet polynomial
\[
f_\theta(z)=\frac1L\sum_{j=0}^{L-1}(e^{-i\theta}z)^j.
\]
On the unit disk \(|f_\theta(z)|\le1\) and, for \(z\ne e^{i\theta}\),
\[
|f_\theta(z)|\le \frac{2}{L|1-e^{-i\theta}z|}. \tag{5}
\]
Let \(z_*\) be an eigenvalue of \(B\) of modulus \(R/\widehat R\) and choose the angle nearest its argument. By (3) and the grid, \(|1-e^{-i\theta}z_*|\le .002\epsilon\). Since \(|e^{-i\theta}z_*|\le1\), telescoping \(w^j-1=(w-1)\sum_{i<j}w^i\) shows
\[
|f_\theta(z_*)-1|\le (L-1)|1-e^{-i\theta}z_*|/2
\le .017.
\]
In particular \(|f_\theta(z_*)|\ge .96\). Conversely if every eigenvalue \(z\) lies farther than \(\epsilon/2\) from \(e^{i\theta}\), the geometric estimate (5) gives \(|f_\theta(z)|\le1/4\) for all eigenvalues.

Compute \(N_B(f_\theta^t)\) for all grid directions and choose a maximizing \(\theta_0\). At the good direction this norm is at least \(J^{-1}(.96)^t\); at any direction with no eigenvalue within \(\epsilon/2\), it is at most \(J(1/4)^t\). Our choice of \(t\) makes the first strictly larger, since \(t\log(.96/(1/4))>2\ell\). Thus for the maximizing direction an actual eigenvalue \(z\) obeys \(|z-e^{i\theta_0}|\le\epsilon/2\). Return \(w_{\rm mod}=\widehat R e^{i\theta_0}\). Its matched eigenvalue \(\lambda=\widehat R z\) satisfies
\[
|w_{\rm mod}-\lambda|\le(\epsilon/2)\widehat R<\epsilon R,\qquad
|\lambda|\ge (1-\epsilon/2)\widehat R\ge(1-\epsilon)R.
\]
The degree is \(t(L-1)=O(\epsilon^{-1}\ell)\). This obtains the literal main Problem 3.9 guarantee, not merely a good estimate to the largest radius.

## 5. One guaranteed rightmost eigenvalue

Use a real grid of heights \(y\in[-1,1]\) of mesh at most \(\epsilon/1000\), including endpoints. Choose \(a\) from (4) and for each \(y\) use the entire function
\[
f_y(z)=\frac1L\int_0^L e^{s(z-a-iy)}ds .
\]
On the half-plane \(\operatorname{Re}z\le a\), one has \(|f_y(z)|\le1\) and
\[
|f_y(z)|\le\frac{2}{L|z-a-iy|}\quad(z\ne a+iy), \tag{6}
\]
by performing the integral and using \(|e^{L(z-a-iy)}|\le1\). At a rightmost eigenvalue \(z_*\) (real part \(\alpha\)), a nearest height \(y\) has \(|z_*-a-iy|\le .002\epsilon\) by (4). For \(\operatorname{Re}v\le0\) we have \(|e^{s v}-1|\le s|v|\) by integrating its derivative in \(s\), so \(|f_y(z_*)-1|\le L(.002\epsilon)/2\le .017\). Thus \(|f_y(z_*)|\ge .96\). If all eigenvalues lie farther than \(\epsilon/2\) from \(a+iy\), equation (6) gives \(|f_y|\le1/4\) on the whole spectrum.

There is no need to evaluate the entire function at the matrix directly. On \(|z|\le2\), \(|f_y(z)|\le e^{4L}\): the integrand magnitude is bounded by \(e^{s(2+|a|)}\le e^{4L}\), using (4). Thus the Taylor polynomial \(P_y\) of \(f_y^t\) through degree \(D_1=\lceil(4Lt+5t+1)/\log2\rceil\) satisfies
\[
\sup_{|z|\le1}|P_y(z)-f_y(z)^t|\le e^{-5t}<(.01)^t,
\]
again by Cauchy's bound. At a good height, \(|P_y(z_*)|\ge(.96)^t-(.01)^t\ge(.95)^t\); if all eigenvalues lie farther than \(\epsilon/2\), \(M_B(P_y)\le(.25)^t+(.01)^t\le(.26)^t\). The elementary binomial inequality justifies both comparisons for the positive integer \(t\).

Compute \(N_B(P_y)\) on the height grid and choose a maximizing \(y_0\). On the event (2) this is a good height in the same sense as above: \(J^{-1}(.95)^t>J(.26)^t\), so there exists a true eigenvalue \(z\) with \(|z-(a+iy_0)|\le\epsilon/2\). Return \(w_{\rm re}=\widehat R(a+iy_0)\). The matched eigenvalue \(\lambda=\widehat R z\) obeys
\[
|w_{\rm re}-\lambda|<\epsilon R,\qquad
\operatorname{Re}\lambda\ge \widehat R(a-\epsilon/2)\ge r-(\epsilon/2)\widehat R\ge r-\epsilon R.
\]
In particular no gap separating the rightmost real parts was needed. The query degree \(D_1=O(\epsilon^{-1}\ell)\) is of the same order as for the leading eigenvalue. Taylor coefficients of \(f_y^t\) can be obtained from those of \(f_y\) (finite integrals of scalar functions times powers of \(s\)) by polynomial multiplication, retaining at most degree \(D_1\); no matrix inversion or matrix exponential computations occur.

## 6. Low-degree exterior analytic filters: the all-near-edge tests

The previous Dirichlet filters guarantee a single eigenvalue near the extreme. To cover an entire band of width \(\epsilon\), one must detect even those points lying a distance of order \(\epsilon\) *inside* the spectral boundary, without being fooled by unrelated spectral points farther away. The following polynomial approximation gives an explicit test valid in either geometry.

### 6.1. Uniform scalar approximation on a spectral half-plane

Suppose \(|z|\le1\), \(|p|\le3\), \(\operatorname{Re}(p-z)\ge\epsilon/4\). With \(t\) as above, the analytic multiplier
\[
\exp\left(\frac{t\epsilon}{p-z}\right)
\]
admits a polynomial \(Q_p(z)\) of degree \(O(t/\epsilon)\) satisfying
\[
\left|Q_p(z)-\exp\left(\frac{t\epsilon}{p-z}\right)\right|\le 3e^{-2t} \tag{7}
\]
uniformly on the stated region. Unlike Taylor expansion of the rational function about zero, this holds even if \(p\) lies **inside** the unit disk, as long as it lies outside the permitted spectral half-plane.

Here are the estimates. Write \(q=p-z\) and first truncate the exponential in \(t\epsilon/q\) at \(r_0=\lceil64t\rceil\). Its absolute tail is bounded by
\[
\sum_{r>r_0}(4t)^r/r!\le e^{-2t};
\]
for \(r\ge64t\), the usual \(r!\ge(r/e)^r\) gives each term at most \((e/16)^r<(1/4)^r\). For integer \(r\ge1\), \(\operatorname{Re}q>0\) yields the Laplace identity \(q^{-r}=\frac1{(r-1)!}\int_0^\infty s^{r-1}e^{-qs}ds\). Define the nonnegative kernel
\[
K_t(s)=\sum_{r=1}^\infty\frac{(t\epsilon)^r s^{r-1}}{r!(r-1)!},\quad s\ge0.
\]
Its Laplace transform at \(\epsilon/8\) is exactly \(e^{8t}-1\), by termwise nonnegative integration. Let \(K_t^{(r_0)}\) be its finite truncation through \(r_0\). Truncate the common integration interval at \(S_0=80t/\epsilon\). The remaining error in the finite exponential expansion is bounded by the positive full-kernel tail:
\[
\int_{S_0}^\infty e^{-\epsilon s/4} K_t(s)ds
\le e^{-\epsilon S_0/8}(e^{8t}-1)<e^{-2t}.
\]
The truncated function is entire in \(z\):
\[
F_p(z)=1+\int_0^{S_0}e^{s(z-p)}K_t^{(r_0)}(s)ds .
\]
On \(|z|=2\), the same weighted kernel bound gives \(|F_p(z)|\le 2e^{6S_0+8t}\), because \(\operatorname{Re}(z-p)\le2+|p|\le5\) and \(5+\epsilon/8<6\). Choose \(Q_p\) to be the Taylor polynomial of \(F_p\) at zero through degree \(D_2=\lceil(6S_0+10t+\log2)/\log2\rceil\). Cauchy's coefficient inequality on radius two bounds its uniform error on the unit disk by \(2e^{6S_0+8t}2^{-D_2}\le e^{-2t}\). This proves (7) by summing the three errors and \(D_2=O(t/\epsilon)\). Its coefficients are a finite combination of scalar integrals of \(e^{-ps}\) times powers of \(s\) over a specified finite interval. They may be computed directly or via scalar approximation with any required tolerance. No matrix resolvent is involved. A rotation of the argument \(z\) simply rotates each Taylor coefficient and leaves the degree unchanged.

### 6.2. The exact scalar disk test

Let \(c\) be a normalized candidate center and \(p=c+3\epsilon/4\) an exterior point in the positive real direction. In a rotated coordinate system the same expression applies in a radial direction. Put \(g_p(z)=\epsilon/(p-z)\). Write \(q=(p-z)/\epsilon\). Then \(\operatorname{Re}g_p(z)=\operatorname{Re}(1/q)\). The exact level relation
\[
\operatorname{Re}g_p(z)\ge 2/3
\quad\Longleftrightarrow\quad
|z-c|\le 3\epsilon/4 \tag{8}
\]
follows by completing the square in \(\operatorname{Re}q\ge (2/3)|q|^2\), yielding \(|q-3/4|\le3/4\). The pole itself does not belong to our spectral half-plane. A tighter-distance witness also has a uniform positive gap: whenever \(|z-c|\le .52\epsilon\), we have \(|q-.75|\le .52\) and
\[
\operatorname{Re}g_p(z)\ge\frac1{.75+.52}>.78. \tag{9}
\]
For example the disk inequality \(|q-A|\le b<A\) implies \(\operatorname{Re}(1/q)\ge1/(A+b)\): from \(|q|^2\le2A\operatorname{Re}q-A^2+b^2\) and \(\operatorname{Re}q\le A+b\) deduce \(|q|^2\le(A+b)\operatorname{Re}q\). Use \(A=.75,b=.52\).

We test this disk using the polynomial \(Q_p\) of (7) on the entire spectrum of \(B\) and declare the candidate accepted whenever
\[
N_B(Q_p)\ge e^{.75t}. \tag{10}
\]
For rotated coordinates \(Q_p\) is composed with that rotation in the matrix polynomial. The following assertions hold on (2).

If some actual eigenvalue obeys \(|z-c|\le .52\epsilon\), the candidate is accepted: by (9) and (7), \(M_B(Q_p)\ge e^{.78t}-3e^{-2t}\ge\frac12 e^{.78t}\). Then (2) gives \(N_B(Q_p)\ge e^{.77t}/2>e^{.75t}\), since \(\ell\le .01t\) and \(t\ge100\). Conversely if accepted, an eigenvalue attaining the finite maximum of \(|Q_p|\) has \(|Q_p(z)|\ge e^{.75t}/J\ge e^{.74t}\); (7) yields \(e^{t\operatorname{Re}g_p(z)}\ge e^{.74t}-3e^{-2t}\ge\frac12 e^{.74t}\ge e^{.73t}\). Thus \(\operatorname{Re}g_p(z)\ge.73>2/3\), and (8) gives an actual eigenvalue within \(3\epsilon/4\) of the candidate center. The inequalities even leave fixed strict margins in the accepted/rejected classes used for the proof.

### 6.3. All near-leading eigenvalues in modulus

Use the same angle grid as §4. In the rotated coordinate \(z'=e^{-i\theta}z\) define
\[
c'=1-\epsilon/2,\qquad p'=1+\epsilon/4
\]
and test by (10). The required half-plane holds: \(|z'|\le1\) entails \(\operatorname{Re}(p'-z')\ge\epsilon/4\) and \(|p'|\le3\). For every accepted candidate report \(\widehat R e^{i\theta}c'\). This is \(L_{\rm mod}\).

Take any actual eigenvalue \(\lambda\) of modulus at least \((1-\epsilon)R\). In normalized coordinates \(z=\lambda/\widehat R\), (3) gives \(1-(1.001)\epsilon\le |z|\le1\); a nearest grid angle puts \(z'\) within distance \(.502\epsilon<.52\epsilon\) of \(c'\), by the radial difference and angular spacing. Consequently its chosen center is accepted, and its physical distance to the reported point is at most \(.52\epsilon\widehat R<\epsilon R\). This holds simultaneously for all such eigenvalues. Conversely every accepted center lies within \(3\epsilon/4\) in normalized coordinates of an actual eigenvalue by (8)–(10). Its physical distance is again \(<\epsilon R\). Its matched eigenvalue has modulus at least \((1-1.25\epsilon)\widehat R\ge(1-1.3\epsilon)R\) because \(\epsilon\le1/2\) and \(\widehat R\ge R\). There are \(O(1/\epsilon)\) angles and all the tests have the single degree \(D_2\) bound.

### 6.4. All near-rightmost eigenvalues

Use the height grid as §5 and set
\[
c=a-\epsilon/2+iy,\qquad p=a+\epsilon/4+iy .
\]
Every normalized eigenvalue satisfies \(\operatorname{Re}(p-z)\ge\epsilon/4\) by (4), even when the pole \(p\) is inside the unit disk. Also \(|p|\le3\). Report the physical point \(\widehat R c\) at every accepted height.

Take an eigenvalue \(\lambda\) with \(\operatorname{Re}\lambda\ge r-\epsilon R\). Then \(\alpha-\epsilon\le\operatorname{Re}z\le\alpha\), and (4) gives a horizontal difference from \(\operatorname{Re}c\) of at most .501\(\epsilon\). Choose \(y\) nearest its imaginary part (in \([-1,1]\)). The total distance is at most .502\(\epsilon<.52\epsilon\). Thus it has an accepted center within \(\epsilon R\) physically, as in (c). Conversely any accepted point is matched within \((3\epsilon/4)\widehat R<\epsilon R\) to an actual eigenvalue of real part at least \(\widehat R(a-1.25\epsilon)\ge r-1.3\epsilon R\) by (3),(4). This proves the all-rightmost list statement with \(O(1/\epsilon)\) heights and identical query degree. In particular the half-plane construction works without assuming that the eigenvalues are of nonnegative real part.

## 7. Implementation in the matrix–vector oracle model

The degree \(m\), \(D_0\), \(t(L-1)\), \(D_1\), and \(D_2\) is in every case at most an absolute constant times \(\epsilon^{-1}\ell\). One may therefore compute the Krylov sequence through their maximum, stopping early for the zero case, then perform all norm tests as scalar linear combinations of those vectors. There are \(O(1/\epsilon)\) angle or height tests; their number does not multiply the matrix–vector query count. The data-dependent \(\widehat R\) and \(a\) are obtained from earlier combinations and do not affect the simultaneous event (2). Exact vector arithmetic and the scalar formulas above specify the algorithm without requiring eigenvectors or orthogonality of the Krylov columns.

The scalar coefficients in the integral/Taylor filters are ordinary computable scalars: expand the finite sums and use the elementary integrals \(\int_0^{S_0}s^j e^{-ps}ds\), interpreted in their continuous limit at \(p=0\); alternatively evaluate them to any specified absolute error by power series with a bounded remainder on the fixed interval. For each polynomial of degree \(D\), choosing coefficient errors whose absolute sum is below a specified tolerance bounds the scalar polynomial error on the unit disk by that tolerance. One may, for example, tighten the Taylor remainders used above by adding a constant to the degree before allocating any remaining tolerance to scalar coefficient evaluation. The strict margins in the tests and the more than tenfold slack in the scale/half-plane accuracy constants permit small such perturbations of scalar computation. This does not imply stable evaluation of the Krylov combination from finite-precision matvec outputs: the query model uses exact matrix products and vector arithmetic. No precision or bit-complexity guarantee is claimed. The answer to the supplied-\(K\) query model is randomized; it is not a derandomization claim for the source.

All bounds hold on the **one** event (2), so no union bound over grid sizes or polynomial choices is needed. Together with its probability at least \(1-\delta\), this proves the theorem.

## References and priority

[1] N. Amsel et al., *Linear Systems and Eigenvalue Problems: Open Questions from a Simons Workshop*, arXiv:2602.05394v3, actual source https://arxiv.org/html/2602.05394v3 , §3.5 Problem 3.9 and its Remarks. The author list includes scribe Rikhav Shah; the rightmost variant is credited there to Lin Lin. Actual v3 still includes this question. The same §3.5 in v1 also includes it. Earlier updated results on the distinct random Ritz compression question (3.5) are not claimed here.

[2] R. Shah, N. Srivastava, E. Zeng, *Sparse Pseudospectral Shattering*, arXiv:2411.19926, https://arxiv.org/html/2411.19926 . This is cited by [1] in connection with the spectral-radius power-method observation. The actual primary paper concerns spectral regularization and GMRES; no first claim about sparse perturbation or classical eigenvector conditioning is made here.

[3] Y. Saad, *Numerical Methods for Large Eigenvalue Problems*, 2nd ed., SIAM, 2011. Polynomial Krylov methods, random initial vectors and spectral filters are classical numerical linear algebra. The contribution here is the simultaneous polynomial test and explicit inverse-free analytic filter construction with their near-leading/rightmost query guarantees and the full stated covering variants, rather than novelty of polynomial filtering itself.

Stage-zero own-repository and current targeted checks found no matching result, and the live raw WRS (14,045 entries) and AIRR (5,252 entries) broad source/semantic scan also gave no exact matching theorem. The primary latest problem, including its strengthened list version, was read directly. Independent mathematical reviews and a fresh repository check at commit 886178ab45bdd98a9059b2fb79dea4c914514ccd found no unresolved proof gap or exact matching result in the stated scope.
