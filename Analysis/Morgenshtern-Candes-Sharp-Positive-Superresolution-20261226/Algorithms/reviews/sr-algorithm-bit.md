# Finite-bit implementation of the signed local LP iteration

This gives polynomial bit complexity **uniform in \(r\)** for the large-density-radius one-dimensional grid theorem, including no noise input and exactly zero error for noiseless rational or cyclotomic observations. It uses the local prediction mechanism of sr-algorithm-local.md. The only numerical approximation needed is dyadic rounding of the new moment data at each iteration. The key safeguards are a lower bound on nonzero data-to-model distances, and the observation that the zero signal is an admissible comparison for every datum. In particular exact LP outputs should **not** be passed through arbitrarily many subsequent LPs with their exact denominators.

## 1. Local implementation

Let \(v\) be a real signed measure on at most \(r\) points of a rational finite local grid in \([-1,1]\), with moment inputs \(m_0,\ldots,m_{2r-1}\) of maximum error \(\delta\). For an implementation with one LP, take any nonzero rational null vector of \((m_{i+j})_{0\le i<r,\ 0\le j\le r}\) and divide by its largest absolute coordinate. This costs polynomial bit complexity by exact rational linear algebra. The polynomial \(q\) so obtained need have neither degree \(r\) nor any particular roots. Then
\[
         \max_{0\le i<r}\Big|\int t^i q(t)\,dv\Big|
              \le (r+1)\delta,\qquad \|q\|_{\mathrm{coeff},1}\le r+1 .
\]
Use the second LP of the local note with \(A_r=2^{r+1}(2^r-1)\) unchanged. Its Newton interpolation witness still proves that the optimum is at most \(\delta\). Split complex moment inputs into real and imaginary parts and use separate real \(q\)'s and LPs. For each real component the LP involves \(O(rN)\) variables and rows with rational coefficients of polynomial size. The divided-difference denominators are products of at most \(r-1\) rational differences. Coefficients from \(q\), the moment powers and \(A_r\) have polynomial length. Standard rational LP with exact optimization and polynomial output bit complexity applies, also if the optimal face is unbounded. One can use standard form and a basic optimum. Taking \(m=0\) gives the zero solution, which we explicitly choose.

For completeness, the analytic-test estimate in Strengthening 2 of sr-algorithm-local.md survives this normalization. If \(q=c\prod_{j=1}^d(t-z_j)\), then \(|c|\prod(1+|z_j|)\ge1\) by \(\|q\|_{\mathrm{coeff},\infty}=1\). On the tube contour of radius \(u/R\), \(u\in[1,2], R\ge1\), the factors \(|z-z_j|/(1+|z_j|)\) with \(|z_j|>6\) are bounded below by \(3/7\). For the others they are at least \(|u-R\,\mathrm{dist}(z_j,[-1,1])|/(7R)\). Integrate the logarithms in \(u\) as in the local note to find a contour on which \(|q(z)|\ge(c_0/R)^r\). The Cauchy formulas there give a polynomial part of degree at most \(d-1<r\) (zero if \(d=0\)), coefficient norm at most \(C^rBR^r\), and a divided-difference norm for the quotient of at most \(C^rBR^{2r-1}\) for \(r\ge2\). Here \(B\) bounds the holomorphic test on the tube of radius \(2/R\). For \(r=1\) and constant \(q\), just divide by the constant. For degree 1, a root \(z_1\) within distance one of the interval forces \(|c|\ge1/2\). Subtract \(g(a)\) for \(a\) the nearest real-interval point to \(z_1\), and use \(|t-z_1|\ge |t-a|\) and Cauchy's derivative estimate \(O(BR)\). For a root farther than one, \(|q|\) is uniformly bounded below on the interval by the normalization and one divides directly. Thus in every case the local output \(w\) obeys
\[
                |\langle g,w-v\rangle|\le C^rBR^{2r-1}\delta .
 \tag{1}
\]
One can instead retain the original monic first LP with identical bit analysis. Then the contour proof needs no modification.

## 2. Rational masks and an elementary discrete cutoff

Use \(N>2f\), \(\ell=f/(2br)\ge20\) with a fixed sufficiently large integer \(b\), the rescaled period from several.tex. Suppose each arc of length \(40br/f\) contains at most \(r\) true sites. In rescaled coordinates \(y\) set \(n=\lfloor\ell\rfloor\), \(d=\ell/n\), \(z_i=id\), \(p=4r+4\). On a mesh interval use the complementary weights
\[
 B(u)=\frac{\int_0^u t^p(1-t)^p\,dt}{\int_0^1 t^p(1-t)^p\,dt},\quad
 w_{i+1}=B((y-z_i)/d),\quad w_i=1-w_{i+1},
\]
with all other weights zero there. They join to \(C^p\) on the circle. The \(w_i\)'s are nonnegative and sum to one, each supported on \([z_i-d,z_i+d]\) periodically. For \(0\le j<2r\), use \(g_{ij}(y)=w_i(y)((y-z_i)/2)^j\) in that chart and zero off it. Their values on the grid are rational, with polynomial bit complexity by binomial expansion and the beta integral \(p!^2/(2p+1)!\). The lifted local grid points \((y-z_i)/2\) are rational as well. For any choice of \(|c_i|\le1,j_i<2r\) put \(G=\sum_i c_i g_{i,j_i}\). Then \(\|G\|_\infty\le1\), \(\|G^{(p)}\|_\infty\le(Cr)^p\) by the absolute coefficient bounds \(C^p\) on the mesh polynomials, derivative factors of order \(O(p)\), and finite overlap.

Take \(m=\lfloor f/4\rfloor\) and use
\[
              S G=(2K_{2m-1}-K_{m-1})*_{\rm grid} G
\]
using grid averaging and extending the resulting trigonometric polynomial to the circle. The symbol is exactly 1 up through \(|j|=m\), vanishing for \(|j|\ge2m\), and the grid-to-continuum sup norm is at most three by nonnegativity and the translated Fejér means. The matrix on the grid is in \(D=\mathbb Q(\zeta_{4N})\). Write \(L=Q_f\) or \(A_f\) in mass-vector convention. Let \(R G\) be \(SG\) for the flat case and its Fourier coefficients divided by \(1-|j|/(f+1)\) in the triangular case, sampled on the grid. This is also a cyclotomic matrix. By triangular.tex or the same second-difference estimate \(\|R G\|_\infty\le C\). In either case \(\langle R G,L\mu\rangle=\langle S G,\mu\rangle\) by exact discrete orthogonality. The bracket pairs test values with vector masses by summation.

Here is an elementary way to justify the high-frequency error for this **discrete** mask without taking Fourier transforms of the partition polynomials. For an integer \(M\ge2\) let \(\Phi_M\) be continuous convolution on the rescaled circle by the normalized square of \(K_{\lfloor M/2\rfloor}\), expressed at period \(\ell\). Its degree is at most \(M\), its operator norm is 1, and its first absolute moment in the rescaled variable is \(O(\ell/M)\). Indeed \(K_j\le Cj\min(1,(j\,\mathrm{dist})^{-2})\) at unit period and \(\int K_j^2\asymp j\) by Parseval. Put \(P_M=I-(I-\Phi_M)^p\), which is bandlimited to \(M\). Repeated first-order estimates commuting derivatives with convolution give
\[
       \|G-P_MG\|_\infty\le(C\ell/M)^p\|G^{(p)}\|_\infty .
\]
For \(M=2^l m,\ l\ge0\), this is at most \((C/(2^l b))^p\). Since \(S P_m G=P_m G\) by grid orthogonality, write
\[
     G-SG=P_mG-SG+\sum_{l\ge0}(P_{2^{l+1}m}G-P_{2^lm}G).
\]
The first term has norm at most \(4(C/b)^p\), and each increment has norm at most \(2(C/(2^l b))^p\). Their degrees are at most \(2m\) and \(2^{l+1}m\), respectively. In any local coordinate \(t=(y-z_i)/2\), the tube of radius \(2/(2^l b)\) incurs an additional factor at most \(\exp(Cr)\) by the trigonometric Bernstein bound, since \(m/\ell=O(br)\). Use \(l=0\) for the first term. Thus by (1) a local LP output of moment-input error \(\eta\) satisfies
\[
            |\langle G-SG,w-v\rangle|
               \le (C'/b^2)^r \eta .
 \tag{2}
\]
The sum converges geometrically since \(p=4r+4\). This proof uses the continuous \(P_M\)'s only in the estimate. The implemented \(S,R\) use rational multiplier coefficients and finite DFTs only.

## 3. Rounding and the contraction

For observed complex vector \(y_{\rm obs}\in D^N\) define the ideal new moment entries from the current aggregate \(x^{(t)}=\sum_k w_k^{(t)}\) by
\[
    b_{ij}=\langle Rg_{ij},y_{\rm obs}\rangle+
                 \langle g_{ij}-Sg_{ij}, x^{(t)}\rangle .
\]
Before either local LP or the kernel calculation, round real and imaginary parts of **these entries only** to a fixed dyadic mesh \(\varepsilon=2^{-P}\), with absolute complex error at most \(2\varepsilon\). The LP inputs are then rational. Compute \(w_i^{(t+1)}\) by (1) for the rounded entries. Start at zero inputs and zero outputs \(w_i^{(0)}=0\). No rounding of LP outputs is necessary.

Compare with any admissible truth \(\mu\) and noise \(\delta=\|y_{\rm obs}-L\mu\|_1\). Let \(E_t\) be the sum over charts of the maximum discrepancy between local input moments and true moments at step \(t\), including \(E_0\) defined from the zero inputs. Choose the maximizing moment and a phase per chart in \(G\). By the grid identity, (2) and \(n\le N\), for sufficiently large fixed \(b\) we have
\[
       E_{t+1}\le C\delta+\tfrac12 E_t+2N\varepsilon.
\]
For \(E_0\), test \(\mu\) against the maximizing \(G\), split at \(S\), and apply (2) to the zero inputs. This yields \(E_0\le C(\|y_{\rm obs}\|_1+\delta)+\tfrac12 E_0\). In particular
\[
 E_t\le C(\delta+2^{-t}\|y_{\rm obs}\|_1+N\varepsilon),\qquad
 \|A_H(x^{(t)}-\mu)\|_1
        \le C^r(H/f)^{2r-1}E_t
 \tag{3}
\]
by testing with the high Fejér kernel and (1) in charts, with \(R=H/f\). The analogous direct bound uses \(H=N\) and test \(K_{N-1}\).

**Bit safeguard.** Apply (3) to the always-admissible truth \(\mu=0\). Its noise is exactly \(\|y_{\rm obs}\|_1\), so all rounded LP inputs at every iteration have magnitude \(O(\|y_{\rm obs}\|_1+N\varepsilon)\), even for extreme cancellations and nonunique LP optima. Thus all rounded input entries have \(O(P+\log(2+\|y_{\rm obs}\|_1)+\log N)\) bits. Every local computation is a fresh rational LP of polynomial bit length, so each LP output has polynomial bit size independent of the iteration number. Each new \(b_{ij}\) is computed by a single linear combination with polynomially many terms and precomputed rational or cyclotomic coefficients of polynomial length. Algebraic rounding of the real and imaginary parts to the fixed mesh is polynomial time. One may approximate within \(\varepsilon/4\) and round, which removes tie concerns entirely. No nested sequence of unrounded LP denominators is passed to the next step.

## 4. An exact noiseless branch without any amplitude threshold

Take \(D=\mathbb Q(\zeta_{4N})\) in its designated complex embedding, specified by the usual power basis with rational coefficients. This covers rational real and imaginary data, and exact grid Fourier transforms of such data. Elementary arithmetic, equality and conjugation take polynomial time in \(N\) and bit sizes. Powers of \(\zeta_{4N}\) can be kept modulo \(z^{4N}-1\) for straightforward sums and reduced modulo the cyclotomic polynomial to test equality. Cyclotomic coefficients have \(O(N)\) bits by the elementary symmetric sums over unit-modulus roots. Rational determinants of size \(O(N)\) over \(D\) have polynomial bit length by clearing denominators and bounding formal numerator coefficient sums in that representation, followed by polynomial reduction. Fraction-free elimination or exact linear algebra over the corresponding rational multiplication matrices suffices. To round an element to \(P\) dyadic places, compute the roots of unity to polynomially many extra guard bits using the coefficient sum, for example from the power series for sine and cosine with a polynomial-precision computation of \(\pi\). No algebraic comparison oracle is required.

Before the rounded iteration, test whether the datum is **exactly** representable by an admissible grid signal. There are at most \(f\) true sites under the density condition, since at most \(r\) occur in each of \(\lceil f/(40br)\rceil\) equal arcs, and \(f\ge40br\). Compute the consecutive candidate Fourier moments \(s_0,\ldots,s_{2f}\) from frequencies \(-f,\ldots,f\) of \(y_{\rm obs}\), dividing observed gains in the triangular case. Find the smallest \(0\le d\le f\) for which
\[
            (s_{i+j})_{0\le i\le 2f-d,\ 0\le j\le d}
\]
has a nonzero right null vector. If none exists, proceed to iteration. Otherwise take any nonzero null polynomial and find all its **grid** roots by evaluating it at each \(\zeta_N^{-j}\). Solve for candidate weights on those roots by consecutive Fourier modes. Verify the complete datum \(L\mu=y_{\rm obs}\) and the occupancy constraint exactly, returning the candidate on success. For \(d=0\) the candidate is zero. If a representation with \(d_*\le f\) nonzero amplitudes exists, the moment matrices for \(d\le d_*\) factor as rectangular Vandermonde times a nonsingular diagonal times transposed Vandermonde. The left matrix has at least \(d_*+1\) rows and full column rank. Hence the first nullity occurs at \(d=d_*\) and the polynomial vanishes exactly on those sites. This works without any sign assumption. Occupancy can be tested by scanning successive \(r+1\) occupied sites cyclically. Thus every exactly representable signal is detected. A noisy datum equal to a different exact model signal is harmless: apply the two-sided stability theorem to the returned candidate and the actual truth.

## 5. A priori polynomial threshold for all remaining inputs

This branch handles data that have failed the preceding exact consistency check. Let \(B\ge1\) be the total bit length of the power-basis coefficients of the data, including denominators, and let \(U=N+B+10\). For any support \(S\) admissible in the model the matrix \(L_S\) has full column rank by the consecutive frequencies. Since \(y_{\rm obs}\) is outside its span, some \((|S|+1)\)-square minor \(\Delta\) of \([L_S\ y_{\rm obs}]\) is nonzero. We give deliberately loose explicit estimates.

Clear denominators of all data and operator entries by
\[
        D_0=N(f+1)\prod_{\text{input coefficients}}\mathrm{denominator}.
\]
Then \(\log_2 D_0\le B+2\log_2(N+1)\), and each resulting entry is an algebraic integer with every conjugate at most \(2^{10U}\) in modulus. This follows from the DFT formulas for \(L\), the unit modulus of all conjugates of roots of unity, and the bound on input length. For \(a=|S|+1\le N\), the algebraic integer \(D_0^a\Delta\) has all conjugates bounded by \(a!2^{10Ua}\le2^{12U^2}\). Its norm to \(\mathbb Q\) is a nonzero integer and the extension degree is at most \(4N\). Thus \(|\Delta|\ge2^{-60U^3}\). Replacing the data column by \(y_{\rm obs}-L_Sx\) leaves the minor unchanged **even for arbitrary complex amplitudes**. Expanding in that column and using \(\max |L_{ij}|\le(2f+1)/N\le1\) gives
\[
                 \|y_{\rm obs}-L_Sx\|_1
                  \ge |\Delta|/a!\ge 2^{-70U^3}.
\]
The bound is uniform over all admissible supports without enumerating them. If the input format counts only a maximum coefficient bit length, first replace \(B\) by a total bound.

Take \(P=100U^4\) and perform \(P\) iterations. Since \(\|y_{\rm obs}\|_1\le 2^{10U}\), both \(2^{-P}\|y_{\rm obs}\|_1\) and \(N2^{-P}\) are smaller than every possible residual in this branch. In (3) absorb them into \(\delta\). The result is a simultaneous \(C^r(H/f)^{2r-1}\|z\|_1\) error guarantee, including direct grid error \(C^r(N/f)^{2r-1}\|z\|_1\), with a deterministic algorithm polynomial in \(N,r,B\), independent of the unknown noise size. One can of course choose a substantially smaller precision in practice.

## Boundaries of the claim

The algorithm assumes a finite grid and input in the specified number field. A bit bound for arbitrary continuum locations or arbitrary exact reals is a different statement. If the input is arbitrary real data rounded to such a field, the same reconstruction error includes the prescribed observation rounding. The polynomial solves the large absolute occupancy-radius case uniformly in \(r\); the full \(\kappa>1\) algorithm of sr-complex-literature.md uses finite local enumeration, so its polynomial degree currently depends on \(r,\kappa\). No issue with the local LP's feasibility or divided-difference identity was found.
