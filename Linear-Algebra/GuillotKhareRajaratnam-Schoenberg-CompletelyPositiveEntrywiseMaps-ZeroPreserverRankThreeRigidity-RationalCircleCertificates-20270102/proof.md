# Zero-preserving entrywise maps from doubly nonnegative matrices to the completely positive cone: exact rank-three rigidity and rational obstructions to every positive integer power

January 2, 2027. Structural theorem and independent finite certificates. Independent mathematical and scoped prior review completed.

## 1. Statement and scope

For a real symmetric matrix \(A\), write \(A\succeq0\) for positive semidefiniteness. A doubly nonnegative matrix (DN) is positive semidefinite and has nonnegative entries. A completely positive matrix (CP), in the real matrix-cone sense, is a finite sum \(\sum_\ell v_\ell v_\ell^{\mathsf T}\) with every \(v_\ell\ge0\) entrywise. This does not refer to complete positivity of quantum maps. The CP cone is strictly smaller than the DN cone in general; in order at most four they coincide, and DN matrices of rank at most two are CP. Classical CP cone results are credited.

Let \(0<R\le\infty\). We study the entrywise action \(f[A]=(f(a_{ij}))\) of an arbitrary function \(f:[0,R)\to\mathbb R\). The relevant classical question in matrix positivity is which functions preserve positive semidefiniteness in all dimensions. Schoenberg, Rudin, Vasudeva, and the rank-two refinement of Guillot–Khare–Rajaratnam [GKR] characterize that class by nonnegative power series (absolute monotonicity). Here the target is the smaller real CP cone, a distinct preserver problem. We do not attribute a particular open conjecture in this stronger form to those authors.

**Theorem 1 (sharp rank dichotomy).**
1. A function \(f:[0,R)\to\mathbb R\) sends every DN matrix of rank at most two, in every finite order and with entries in \([0,R)\), to a CP matrix if and only if it has a convergent power series
\[
                         f(x)=\sum_{j\ge0}c_j x^j,\qquad c_j\ge0,
                         \quad 0\le x<R .
\tag{1}
\]
2. If in addition \(f(0)=0\), then the corresponding condition with input rank at most three holds if and only if \(f=0\). Consequently, for arbitrary input rank and matrix order, the only zero-preserving DN-to-CP entrywise map is zero. No continuity, measurability or differentiability is assumed beforehand.

The zero restriction is essential: for example, \(f(x)=\exp(tx)\), \(t\ge0\), maps every real positive semidefinite matrix (including matrices with negative entries) to CP in all dimensions. We do not classify all nonzero \(f(0)>0\) in this manuscript.

**Theorem 2 (explicit finite and rational obstruction).** For every positive integer \(p\), there is an explicit rank-three rational DN correlation matrix \(A_p\) of order \(4p+2\) such that \(A_p^{\circ p}\) is DN but is not CP. A strictly copositive rational matrix separating \(A_p^{\circ p}\) from CP is constructed below. In particular this failure holds not merely at matrices with zero entries: arbitrarily small perturbations give strictly positive-entry rational DN correlation matrices of rank three, and also positive definite DN correlation matrices, with the same failure.

For every real power \(s>0\) which is not an integer, there is already a rank-two positive-entry DN matrix of order \(\lfloor s\rfloor+3\) whose \(s\)-th Hadamard power is not PSD, as in the classical FitzGerald–Horn obstruction. Thus no positive real power universally maps DN to CP, even restricting inputs to rank three. The rank-three obstruction at positive integer powers is new candidate scope; the noninteger PSD obstruction is classical. At order \(N\), the integer obstructions occur for every positive integer \(p\le (N-2)/4\), by adding diagonal blocks if necessary. This last is an integer-specific statement; it is not an improvement on the classical noninteger PSD lower bound for a tail critical exponent.

**Corollary 3.** On the whole unbounded domain \([0,\infty)\), the only polynomial entrywise maps sending every rank-at-most-three DN matrix to CP are the nonnegative constants. More generally a positive function regularly varying at infinity with strictly positive index cannot be a universal DN-to-CP preserver even on rank-three inputs. For any such preserver, [GKR] forces its power series to have nonnegative coefficients, so a nonconstant preserver on \([0,\infty)\) must be a genuinely infinite entire power series with a strictly positive constant coefficient.

These results concern arbitrary nonnegative entry values and arbitrary diagonal values, not only correlation-matrix inputs. The explicit obstruction in Theorem 2 is a correlation matrix. The rank-three classification uses scalar rescaling of it.

## 2. A rank-three rational circle construction

Fix \(p\ge1\) and set \(m=2p+1\) and \(n=2m=4p+2\). Define \(m\) complex numbers of unit modulus by
\[
 z_j=\frac{1+ij}{1-ij}
    =\frac{1-j^2+2ij}{1+j^2},\qquad j=0,\ldots,m-1,
\]
and then define \(z_{j+m}=-z_j\). These \(n\) numbers are pairwise distinct: the fractional linear map is injective on distinct real \(j\), its images for \(j>0\) are in the open upper semicircle, \(z_0=1\), and their antipodes lie in the lower semicircle except for \(-1\). Write \(z_j=e^{i\theta_j}\).

Let \(u_j=(1,\Re z_j,\Im z_j)/\sqrt2\in\mathbb R^3\). These are unit vectors, with nonnegative pairwise inner products
\[
 A_{jk}=\langle u_j,u_k\rangle
  =\frac{1+\Re(z_j\overline{z_k})}{2}
  =\frac{2+z_j\overline{z_k}+\overline{z_j}z_k}{4}.
\tag{2}
\]
All entries are rational. The matrix \(A\) is DN of rank exactly three: the three real coordinate vectors \(1,\Re z,\Im z\) are independent since a real affine line meets the circle in at most two distinct points. It has unit diagonal, and
\[
 A_{j,j+m}=0\quad(0\le j<m).
\tag{3}
\]
These are its only zero entries off the diagonal.

For a fixed positive integer \(p\), write \(M=A^{\circ p}\). The expansion of (2), using that \(z_j\overline{z_k}\) has modulus one, gives
\[
 M_{jk}=4^{-p}(z_j\overline{z_k})^{-p}
            (1+z_j\overline{z_k})^{2p}
       =4^{-p}\sum_{\ell=-p}^{p}\binom{2p}{p+\ell}
                                  z_j^\ell\overline{z_k^\ell}.
\tag{4}
\]
All coefficients are strictly positive. In particular \(M\) is PSD and nonnegative. Let
\[
 U=\{(q(z_0),\ldots,q(z_{n-1})):
               q(z)=\sum_{\ell=-p}^{p}a_\ell z^\ell,\ a_\ell\in\mathbb C\}
       \subset\mathbb C^n .
\tag{5}
\]
The \(n\times m\) evaluation matrix \(V=(z_j^\ell)_{j,\ell}\) has full column rank, since any \(m\) rows are a Vandermonde matrix after multiplying row \(j\) by \(z_j^p\). Thus the complex column space of \(M\) is exactly \(U\), and its real column space is \(U\cap\mathbb R^n\). Any nonzero vector of \(U\) has at most \(2p=m-1\) zero coordinates: multiply its representing Laurent polynomial by \(z^p\) to obtain a nonzero polynomial of degree at most \(2p\), evaluated at distinct nonzero points.

Suppose \(M=\sum_\ell b_\ell b_\ell^{\mathsf T}\) were CP with \(b_\ell\ge0\). Each \(b_\ell\in\operatorname{ran}M\), since for every real \(x\in\ker M\) one has \(0=x^{\mathsf T}Mx=\sum_\ell(x^{\mathsf T}b_\ell)^2\). But (3) remains true for \(M\), so the nonnegative summands satisfy
\[
                    (b_\ell)_j(b_\ell)_{j+m}=0
                    \qquad (0\le j<m).
\tag{6}
\]
Every \(b_\ell\) has at least \(m\) zero coordinates, one in each of the disjoint antipodal pairs. By (5) it must vanish identically. This contradicts the unit diagonal of \(M\). Thus \(M\notin\mathrm{CP}_n\).

This argument works for any \(m=2p+1\) distinct circle points with distinct antipodes, including equally spaced points and the explicit rational points above. It also works with any larger number of antipodal pairs. The property is geometric, not an artifact of one numerical evaluation. In particular the input rank does not grow with \(p\).

## 3. Explicit rational strictly copositive certificate

We provide quantitative separation, without an appeal to an unspecified separating functional. Let \(P\) be the orthogonal projector onto \(U^\perp\) in (5). It is real and rational. Indeed \(U\) is invariant under complex conjugation and has a real rational basis consisting of the coordinate vectors \(1,\Re z^k,\Im z^k\), \(1\le k\le p\). If \(T\) is the matrix of these basis columns, then \(P=I-T(T^{\mathsf T}T)^{-1}T^{\mathsf T}\).

Let \(J_{\mathrm{ant}}\) be the real permutation matrix interchanging \(j\) and \(j+m\). For every vector \(x\ge0\) define
\[
               h(x)=\sum_{j=0}^{m-1}x_jx_{j+m}
                    =\tfrac12 x^{\mathsf T}J_{\mathrm{ant}}x .
\tag{7}
\]
Set the following explicit rational constants:
\[
 d=\frac{m^{-(2m(m-1)+m-1)}}{2m},
 \qquad \delta=\frac{d^2}{32}>0.
\tag{8}
\]
We claim that
\[
                     C=P+\tfrac12J_{\mathrm{ant}}-\delta I
\tag{9}
\]
is strictly copositive, and that \(\langle C,M\rangle=-\delta n\).

First we bound the restriction of the evaluation subspace to any \(m\) coordinate positions \(Z\). Each \(z_j\) has real and imaginary rational coordinates with denominators at most \(1+(m-1)^2\le m^2\). Distinct points differ in at least one rational coordinate, so their chord distance is at least \(m^{-4}\). The determinant of the square evaluation matrix \(V_Z\) has modulus the product of pairwise distances, by the same Vandermonde formula, hence at least \(m^{-2m(m-1)}\). All entries have modulus one, so the operator norm of \(V_Z\) is at most its Frobenius norm \(m\). Its smallest singular value is at least its determinant modulus divided by \(m^{m-1}\). Also \(\|V\|\le\sqrt{nm}\le2m\). If \(u=Va\in U\), these inequalities give the uniform estimate
\[
                    \|u_Z\|\ge d\|u\|.
\tag{10}
\]
All norms in this section are Euclidean; the complex argument applies in particular to real \(u\).

If \(w\) vanishes on at least \(m\) coordinates, select \(m\) of them as \(Z\). Write \(u=(I-P)w\). On \(Z\) one has \(u_Z=-(Pw)_Z\), so (10) gives \(\|Pw\|\ge d\|u\|\). Orthogonality then implies
\[
             \|Pw\|\ge \lambda\|w\|,
             \qquad \lambda=\frac{d}{\sqrt{1+d^2}} .
\tag{11}
\]
Here \(0<d<1\), so \(\lambda^2>d^2/2\).

For a nonnegative unit vector \(x\), obtain \(w\ge0\) by setting to zero the smaller coordinate in each antipodal pair (break ties arbitrarily). Then \(w\) has at least \(m\) zeros, and
\[
             \|x-w\|^2=\sum_j\min(x_j,x_{j+m})^2\le h(x).
\tag{12}
\]
If \(h(x)\ge\lambda^2/16\), then \(\|Px\|^2+h(x)\ge\lambda^2/16\). Otherwise \(\|x-w\|<\lambda/4\) and \(\|w\|\ge1-\lambda/4\ge3/4\), so (11) and (12) give
\[
 \|Px\|\ge\|Pw\|-\|P(x-w)\|
         \ge\lambda\|w\|-\|x-w\|>\lambda/2.
\]
In either case \(\|Px\|^2+h(x)\ge\lambda^2/16>\delta\). Using (7), (9) and \(P^2=P=P^{\mathsf T}\), we get \(x^{\mathsf T}Cx>0\) for all nonnegative unit vectors, hence by homogeneity for all nonzero nonnegative vectors. This is strict copositivity.

Finally \(PM=0\) by (4)-(5), \(\operatorname{Tr}(J_{\mathrm{ant}}M)=0\) by (3), and \(\operatorname{Tr}M=n\) by the unit diagonal. Therefore
\[
                      \langle C,M\rangle
                      =-\delta n<0 .
\tag{13}
\]
For every CP matrix \(B\), the trace pairing with a copositive \(C\) is nonnegative because each rank-one nonnegative term pairs to \(b^{\mathsf T}Cb\ge0\). Equations (8)-(13) are an explicit rational certificate, not merely a finite search. The crude size of \(\delta\) is not asserted optimal.

For example, for any sufficiently small rational \(\eta>0\),
\[
          A'=(A+\eta\mathbf1\mathbf1^{\mathsf T})/(1+\eta)
\]
is a rank-three DN correlation matrix with strictly positive entries: its constant coordinate already belongs to the range of \(A\), and adding the PSD rank-one constant matrix preserves positive eigenvalues on exactly that range. The continuous map \(A'\mapsto \langle C,(A')^{\circ p}\rangle\) remains negative for \(\eta\) small by (13). Further mixing with an arbitrarily small positive rational multiple of \(I\), renormalizing to unit diagonal, gives positive definite examples. These robustness statements use the explicit strict separator (13), not a claim of a uniform perturbation size in \(p\).

## 4. Rank two and the exact zero-preserver classification

We record standard CP cone closure for completeness. The convex hull of the compact set \(\{vv^{\mathsf T}:v\ge0,\ \|v\|=1\}\) is compact in finite dimension by Carathéodory's theorem. It is exactly the CP matrices of trace one, so a convergent sequence of CP matrices has CP limit after normalizing traces, or limit zero if traces tend to zero. The CP cone is also closed under nonnegative sums and Hadamard products: the product of two rank-one nonnegative terms is \((v\circ w)(v\circ w)^{\mathsf T}\).

Every rank-at-most-two DN matrix is CP. To see rank two directly, represent it by planar Gram vectors with pairwise nonnegative inner products, discarding any zero vectors. Choose one nonzero vector's direction as angle zero. Each of the others has a representative angle in \([-\pi/2,\pi/2]\), since its inner product with that vector is nonnegative. The difference between the extreme angles is at most \(\pi\); their mutual nonnegative inner product forces the difference to be at most \(\pi/2\). Rotate the whole configuration so these angles lie in the first quadrant. The Gram vectors then have nonnegative coordinates, giving a CP factor. Rank one is even simpler, and zero vectors can be put back unchanged.

Consequently, if \(f\) has (1), it maps every rank-at-most-two DN matrix to CP, because every nonnegative integer Hadamard power (with the constant term interpreted as the all-ones matrix) of a CP matrix is CP. The convergent nonnegative series is a limit of such CP sums. This proves sufficiency in Theorem 1(1).

For necessity, suppose \(f\) maps all rank-at-most-two DN matrices with entries in \([0,R)\) to CP. In particular their images are PSD. Restrict first to strictly positive inputs. The actual Theorem C of Guillot–Khare–Rajaratnam [GKR] states that for a function on \(I=(0,R)\), the condition
\[
     f[a\mathbf1\mathbf1^{\mathsf T}+uu^{\mathsf T}]\succeq0
           \quad\text{in all orders whenever all input entries are in }I
\]
with \(a\in[0,R)\) is equivalent to absolute monotonicity on \(I\). The matrices in this test have rank at most two, PSD, and strictly positive entries, so their hypothesis holds. That theorem needs no a priori continuity. By their Remark 6.3 and classical Bernstein–Boas–Widder theorem (their Theorem 6.1), \(f\) is nonnegative and nondecreasing, has a finite nonnegative right limit \(L=f(0+)\), and reassigning its endpoint to this limit gives a power series with nonnegative coefficients, converging throughout \([0,R)\).

For clarity we prove continuity at zero from the available rank-two tests, rather than importing a stronger full-rank hypothesis at the endpoint. Write \(c=f(0)\ge0\) (the scalar zero input proves nonnegativity). The rank-one matrix \(\operatorname{diag}(t,0)\) has image \(\left(\begin{smallmatrix}f(t)&c\\c&c\end{smallmatrix}\right)\succeq0\), so \(c\le L\) whenever \(c>0\), and this also holds if \(c=0\). Conversely let \(B\) be the Gram matrix of the planar vectors \(e_1,e_1+e_2,e_2\). All its entries are strictly positive except positions \(13,31\), and its rank is two. Applying \(f\) to \(tB\) for \(t\downarrow0\) yields the PSD limit
\[
             \begin{pmatrix}L&L&c\\ L&L&L\\ c&L&L\end{pmatrix}.
\]
The quadratic form at \((1,-2,1)^{\mathsf T}\) equals \(2(c-L)\), so \(c\ge L\). Thus \(c=L\), and the entire representation (1) holds on the original domain including zero. This proves Theorem 1(1) without a continuity assumption.

Now suppose the same CP-preserving condition holds for rank at most three and \(f(0)=0\). The rank-two necessity gives (1) with \(c_0=0\). If \(f\ne0\), take its first nonzero coefficient \(c_p>0\), \(p\ge1\). Let \(A_p\) be (2), and take \(0<t<R\) tending to zero. Every \(tA_p\) is DN of rank three. CP preservation and conic scaling would imply
\[
       \frac{f[tA_p]}{c_p t^p}\in\mathrm{CP}_n,\qquad
       \frac{f[tA_p]}{c_p t^p}\longrightarrow A_p^{\circ p}.
\tag{14}
\]
The entrywise limit follows from the expansion at zero, including the zero entries by \(f(0)=0\). CP closure contradicts Section 2. Equivalently the exact copositive certificate (13) pairs negatively with (14) for all sufficiently small \(t>0\), so there is a finite witness, not only an infinite-dimensional limiting obstruction. Hence \(f=0\), which plainly satisfies the preservation condition.

All positive integer monomials are valid nonzero rank-two DN-to-CP preservers but fail the rank-three test. Therefore the qualitative threshold rank three is sharp.

For an arbitrary \(f\) satisfying the rank-two tests, the representation (1) permits the preceding proof even if the user does not assume smoothness, and regardless of whether the interval endpoint \(R\) is finite. We deliberately do not claim that arbitrary all-order correlation-only tests enforce absolute monotonicity; scalar multiplication of inputs and the rank-two test matrices are used essentially.

## 5. Other exponents and the unbounded polynomial consequence

For completeness the classical obstruction for noninteger powers admits a short exact rank-two construction. Let \(s>0\) be noninteger and \(k=\lfloor s\rfloor+2\). Choose \(k+1\) distinct positive real numbers \(x_0,\ldots,x_k\), and define the Gram matrix \(B(t)=\mathbf1\mathbf1^{\mathsf T}+t xx^{\mathsf T}\), of rank two for \(t>0\). By the Vandermonde determinant, choose a vector \(\xi\) perpendicular to \((x_i^j)_i\) for \(0\le j<k\) but not to \((x_i^k)_i\). For sufficiently small \(t\), the binomial expansion gives
\[
 \xi^{\mathsf T}B(t)^{\circ s}\xi
 =\binom{s}{k}t^k\Big|\sum_i\xi_i x_i^k\Big|^2+O(t^{k+1})<0,
\tag{15}
\]
because the first negative binomial coefficient of \(s\) occurs at \(k\). This is the familiar FitzGerald–Horn-type necessary bound, not a new noninteger obstruction. Scaling the matrix places all entries inside any chosen domain \([0,R)\). Thus a positive real power fails to map DN to CP for all orders, and if it is an integer the new obstruction requires only rank three.

If \(f\) is a nonconstant polynomial on \([0,\infty)\) and preserves CP on all rank-three DN inputs, its coefficients are nonnegative by Theorem 1(1). Write \(p\ge1\) for the highest degree and \(c_p>0\). For the same \(A_p\), take \(t\to\infty\): the scaled CP matrices \(f[tA_p]/(c_p t^p)\) converge to \(A_p^{\circ p}\), including the zero entries since \(f(0)\) is finite. This contradicts Section 2, whether or not \(f(0)=0\). The nonnegative constants do preserve CP. This proves the first statement of Corollary 3. By Theorem 1(1), every preserver on the entire positive domain has a power series with nonnegative coefficients converging at every positive number, hence is entire. A nonconstant one must have infinitely many nonzero coefficients by the polynomial obstruction and have \(c_0>0\) by Theorem 1(2).

More generally suppose \(f\) is eventually positive and regularly varying at infinity with index \(s>0\), so that \(f(tx)/f(t)\to x^s\) for every fixed \(x>0\). For integer \(s=p\) use the positive-entry rank-three perturbation of Section 3; for noninteger \(s\) use the positive-entry rank-two witness of (15). In either case choose a fixed matrix \(B\) with all entries strictly positive and \(B^{\circ s}\notin\mathrm{CP}\). Universal preservation would imply \(f[tB]/f(t)\in\mathrm{CP}\) for all large \(t\), and CP closure contradicts its limit \(B^{\circ s}\). No supplementary assumption at zero is needed in this argument.

For contrast, positive \(f(0)\) allows genuine nonconstant entire preservers. If \(A\) is any real PSD matrix, represent \(a_{ij}=\langle u_i,u_j\rangle\) in a finite-dimensional Euclidean space. For \(t\ge0\) and a standard Gaussian vector \(g\) in that space, nonnegative features
\[
         v_i(g)=\exp(\sqrt t\,g\cdot u_i-t\|u_i\|^2/2)
\]
satisfy \(\mathbb E[v_i(g)v_j(g)]=\exp(t a_{ij})\). A finite expectation of rank-one CP matrices is CP, by the same compact-cone closure and approximation by simple functions, or equivalently by testing every copositive functional and using cone duality. Thus \(\exp(t\,\cdot)\) sends PSD to CP even on signed real entries, and nonnegative integral mixtures of such functions do also wherever the defining expectations are finite. This is the standard positive-feature/Gaussian factorization, credited rather than claimed new.

On bounded domains, even positive-constant polynomials can preserve CP. For example take PSD \(A_{ij}=\langle u_i,u_j\rangle\) with \(\|u_i\|^2\le1\). The nonnegative features
\[
    v_i(g)=1+\frac{(g\cdot u_i)^2-\|u_i\|^2}{\sqrt2}\ge1-1/\sqrt2>0
\]
satisfy \(\mathbb E[v_i(g)v_j(g)]=1+a_{ij}^2\), by the standard fourth Gaussian moment. This confirms why the whole-plane polynomial consequence is stated only for the unbounded nonnegative domain.

## 6. References and scope of candidate novelty

[GKR] D. Guillot, A. Khare and B. Rajaratnam, *Preserving positivity for rank-constrained matrices*, Trans. Amer. Math. Soc. 369 (2017), 6105–6145, [arXiv:1406.0042](https://arxiv.org/pdf/1406.0042), Theorem C, Theorem 6.1, Remark 6.3 and related endpoint Theorem 6.4; DOI [10.1090/tran/6826](https://doi.org/10.1090/tran/6826). The actual rank-two no-regularity positivity theorem and power-series equivalence are imported above, not new claims. The classical full-order PSD antecedents of Schoenberg, Rudin and Vasudeva are explicitly credited in their paper.

[FH] C. H. FitzGerald and R. A. Horn, *On fractional Hadamard powers of positive definite matrices*, J. Math. Anal. Appl. 61 (1977), 633–642. The noninteger restriction is classical, as explained in Section 5.

[BSM] A. Berman and N. Shaked-Monderer, *Completely Positive Matrices*, World Scientific, 2003. Standard real CP cone, dual copositive cone, rank-two DN complete positivity, closure, and Schur product closure. These are background.

[DVV] E. DeCorte, F. M. de Oliveira Filho and F. Vallentin, *Complete positivity and distance-avoiding sets*, Math. Programming (2020 online), [DOI 10.1007/s10107-020-01562-6](https://doi.org/10.1007/s10107-020-01562-6). Existing general CP kernels and the fact that zero pairs force each nonnegative factor to avoid simultaneous support are credited. We use only the elementary finite version of that observation. No new general CP kernel representation is claimed.

Present scope: an exact arbitrary-entry preserver classification with endpoint zero and sharp input rank threshold, an explicit rational family and copositive certificates at every integer order of powering, and the unbounded polynomial/regular-variation obstruction. These are distinct from the classical scalar positivity preserver theorem, from ordinary matrix powers, from quantum-map complete positivity, and from the question of Hadamard powers preserving factor width (Shitov 2026's proof of the Johnston–Moein–Plosker conjecture concerns PSD sparse factors, not entrywise nonnegative factors). We do not claim a complete classification permitting \(f(0)>0\), nor a universal fixed-order CP tail exponent beyond the integer-specific examples. Current direct focused searches for zero-preserving arbitrary-dimensional DN-to-CP maps, rational circle/antipodal Hadamard obstructions, and CP-kernel or CP-preserver variants found classical CP cone and linear preserver literature, positive-feature kernels and the cited background, but no matching theorem. Fresh WRS 14,045 title-only and AIRR 5,387 title-plus-abstract catalog checks were scoped GREEN, with adjacent rational CP factorization/copositivity and PSD-entrywise topics distinct. Root verified the complete own repository tree at f3d26df4a8cf49e42ff061da213f16d717384ab0 with no exact result, and independently read the actual [GKR] primary Theorem C and endpoint statements. Root, comb and prior independently reconstructed the complete proof including the rational copositive witness and all scaling consequences (cold HARD receipts, January 2, 2027). No claim is made to a named historical conjecture absent an actual source, nor to external peer review or exhaustive world priority.
