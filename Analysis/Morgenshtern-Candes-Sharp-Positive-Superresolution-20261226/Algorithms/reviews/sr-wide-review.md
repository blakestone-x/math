# Wide windows at every fixed density above one

26 December 2026. I checked the algorithm in sr-complex-literature.md and found no substantive gap in the main one-dimensional result for fixed r and \(\kappa>1\), including its finite-bit noise-oblivious claim. Its \(N^{O_{r,\kappa}(1)}\) support enumeration can be avoided altogether. Below I give a new fixed-parameter argument with bit complexity
\[
                  F(r,\kappa)(N+B)^{C}
\]
for an absolute exponent C and input bit length B in the rational or cyclotomic model of that note. The dependence F may be extremely large. This is **not** a claim of polynomial dependence on r or the inverse density margin. I give the proposed improvement first, the independent audit of the original proof afterwards.

## Principle of the improvement

Replace exact fits on grid subsets by compact fits with **continuous positions** on a window. A single fit of measured samples by a low-degree polynomial approximation to the kernel would cause a bias proportional to the unknown amplitudes. Instead use the polynomial approximation only on the *difference from the previous fit*. The existing two-sided theorem controls this Taylor error by a small multiple of the previous low-frequency discrepancy. Thus the polynomial degree is independent of the precision and grid size. Compress the residual into a fixed number of spatial bin sums which retain a fixed fraction of the \(\ell^1\) norm on each admissible difference. The fit becomes a semialgebraic feasibility problem with a bounded number of constraints, variables and degrees, no enumeration of support positions. The two approximations are made in an order that avoids circular dependence on the window length.

Off-grid fits are used throughout the iteration. At the end use an interpolatory flat-top kernel to return to the data grid. The use of a flat top here is important. A generic Fejér interpolant of grid samples introduces alias frequencies of order N even on low-frequency tests, which could lose powers of \(N/H\).

### Standing conventions and parameters

Use the notation and ingredients (A), (B) from sr-complex-literature.md. Grid vectors are masses, so for an arbitrary measure \(\sigma\) write \(P\sigma\) for the vector with entries \(p_\sigma(x)/N\) where \(p_\sigma(t)=\int K_P(t-u)\,d\sigma(u)\). Here \(K_P\) is the low, continuous flat-top polynomial of degree \(f''\). The reproduction argument and (A) remain valid for off-grid supports. Indeed for a test of degree at most \(f'\) all frequencies of its product with \(p_\sigma\) lie in \((-N,N)\), so discrete averaging gives the exact integral. Thus
\[
    |\sigma(g)|\le C_A\|g\|_{s,T'}\|P\sigma\|_1,
    \qquad s=2r-1,\quad T'=f'/r                                      \tag{1}
\]
for differences of arbitrary continuous-position complex measures in the relaxed class. For complex coefficients, separate real and imaginary parts of tests and measures. The frequency gap assumptions of the original algorithm leave \(f''/f\) bounded away from one.

Reserve one more rational parameter \(1<\kappa_0<\kappa_1<\kappa_2<\kappa\). Use \(\kappa_1\) for (1), \(\kappa_2\) in the local feasibility constraints, and \(\kappa\) for the truth. Rounding positions with sufficiently small error preserves the \(\kappa_1\) condition. Choose the window errors (B) first so that
\[
       \sum_i\|P(e_i\sum_j\sigma_j)\|_1
          \le \epsilon_0 \sum_j\|P\sigma_j\|_1                         \tag{2}
\]
with \(\epsilon_0=1/100\) or smaller and \(\sigma_j\) any admissible differences. This follows by the original proof testing against \(\sum_i e_i P^*a_i\). The test extends to all real positions, and \(P^*a_i\) and its scaled derivatives are uniformly bounded on the full circle. Multiplication by \(e_i\) now acts on off-grid measures. Choose the window constants \(c,c'\) as in the original note. The \(i\)-th window \(J_i\) is centered at \(z_i=i/I\) with radius \(1/I\), hence in rescaled coordinate \(u=f(t-z_i)\) has radius \(M=f/I\le M_0\), a bounded constant depending on \(r,\kappa\). Assume f sufficiently large below, with bounded f treated separately. In particular windows and their fixed rescaled enlargements lie in single charts.

### Compress the spatial residual with absolute distortion

For each window there exists a map \(C_i:\mathbb C^N\to\mathbb C^{D_0}\) summing disjoint bins of samples, where \(D_0\) depends only on \(r,\kappa\), with
\[
       \|C_i\|_{1\to1}\le1,\qquad
       \|C_iP\sigma\|_1\ge\tfrac34\|P\sigma\|_1                        \tag{3}
\]
for all differences of admissible measures supported in that window. Use bins of width at most \(\eta/f\) inside the enlarged arc of radius \((M_0+J)/f\), discarding the complement. Take J large and \(\eta\) small constants in that order.

First, the tail has mass at most \(C/J\) times \(\|P\sigma\|_1\). The flat-top kernel is a bounded linear combination of Fejér kernels at the two cutoff scales. Hence
\[
       |K_P^{(q)}(v)|\le C_q f^{q-1}\|v\|_{\mathbb T}^{-2}
             \quad(0\le q\le s,\ f\|v\|_{\mathbb T}\ge C).
\]
This follows by differentiating the squared sine quotient and using the fixed fractional gaps of the cutoffs. Multiply \(K_P(t-\cdot)\) by a smooth mask equal to one on \(J_i\) and vanishing outside radius \((M_0+1)/f\), with derivative bounds \(C_q f^q\). For \(d=\|t-z_i\|_{\mathbb T}\ge (M_0+J)/f\), (1) gives
\[
        |p_\sigma(t)|\le
           \frac{C}{f(d-(M_0+1)/f)^2}\,\|P\sigma\|_1.
\]
Summing over the grid with weight \(1/N\) gives the claimed tail bound since \(N>2f\).

Second, the variation on all bins costs at most \(C\eta\|P\sigma\|_1\). In fact
\[
       \|p_\sigma'\|_{L^1(\mathbb T)}\le C f\|P\sigma\|_1 .
\]
To see this reproduce \(p_\sigma\) from its grid samples by a continuous flat-top kernel equal to one on the spectrum through \(f''\) and tapering to zero at f. Such reproduction is exact by \(N>2f\), and the reproducing kernel's derivative has integral norm \(O(f)\) by the same Fejér estimate away from zero and \(O(f^2)\) inside distance \(C/f\). Bins with at most one sample lose nothing. In each other bin U the triangle deficit after summing the entries is at most \(2(\#U/N)\int_U|p_\sigma'|\), by comparison with a common sample, and \(\#U/N\le2\eta/f\). This proves (3). Bins may be chosen with rational boundaries. There are at most \(2(M_0+J)/\eta+2\) bins.

### Polynomial approximation used only for a difference

For each bin b define
\[
          G_b(u)=N^{-1}\sum_{x\in b} K_P(x-z_i-u/f).
\]
These polynomials in the angle are bounded on the real line by a constant independent of \(f,N\), by the translated sampled norm of \(K_P\). Bernstein and rescaling bound their l-th derivatives in u by \(C(2\pi)^l\) for every l. On \([-M_0-1,M_0+1]\) approximate them through s derivatives by real rational polynomials \(T_b(u)\) of degree at most D with error \(\xi\). D is fixed from \(M_0,s,\xi\), independent of grid and input precision. Use the Taylor expansion at zero with factorial remainder, rounding the coefficients to suitable fixed absolute accuracy. Define
\[
                     (J_i^*\sigma)_b=\int T_b(f(t-z_i))\,d\sigma(t)
\]
where the integral is over the window. The superscript in \(J_i^*\) is just notation for this compressed polynomial map. Multiplying the error by a smooth mask supported on the enlarged chart, then applying (1), shows
\[
       \|(J_i^*-C_iP)\sigma\|_1\le \lambda\|P\sigma\|_1,
         \qquad \|J_i^*\sigma\|_1\ge(3/4-\lambda)\|P\sigma\|_1            \tag{4}
\]
for all admissible differences in the chart, by taking \(\xi\) sufficiently small after fixing bins. Use \(\lambda\le1/100\). There is no absolute-amplitude error in (4). All constants entering (1), (2) were fixed before J, bins and D were chosen.

### Corrected local update and contraction

Let \(m_i=w_i\mu\) denote the true window measures. Write Y for the observation, pre-equalized on the retained band for triangular measurements as in the original algorithm. Initialize \(\nu_i^0=0\). With \(\nu^t=\sum_i\nu_i^t\) set
\[
      Y_i^t=P(W_i Y+e_i\nu^t),\qquad
      b_i^t=C_i(Y_i^t-P\nu_i^t)+J_i^*\nu_i^t.
\]
For each i choose \(\nu_i^{t+1}\) supported in the chart, admissible with \(\kappa_1\), satisfying
\[
       \|J_i^*\nu_i^{t+1}-b_i^t\|_{\rm RI}
           \le \|J_i^*m_i-b_i^t\|_{\rm RI}+\tau/I,                    \tag{5}
\]
where \(\|z\|_{\rm RI}=\sum_j(|\Re z_j|+|\Im z_j|)\). Here \(\tau>0\) is an internal computational tolerance, independent of the actual noise. Only the right side competitor is unknown. An approximate minimum at the stronger margin \(\kappa_2\) suffices, as explained below. Position rounding loses only the reserved slack.

Write \(R_i^t=\|P(\nu_i^t-m_i)\|_1,\ E_t=\sum_iR_i^t\). Exactly,
\[
 b_i^t-J_i^*m_i =
 C_iP(W_i z+e_i(\nu^t-\mu))+
               (J_i^*-C_iP)(\nu_i^t-m_i) .
\]
Here z denotes the effective noise, with norm bounded by a fixed multiple of the original noise, and one uses exact spectral reproduction on the narrower band. Combining (3)–(5), the triangle inequality and norm comparison,
\[
  (3/4-\lambda) R_i^{t+1}
    \le 2\sqrt2\left[\|P(W_i z)\|_1+
       \|P(e_i(\nu^t-\mu))\|_1+\lambda R_i^t\right]+\tau/I .
\]
By (2) and the nonnegative partition \(W_i\),
\[
                    E_{t+1}\le C\|z\|_1+\tfrac12 E_t+2\tau .           \tag{6}
\]
In particular the constants determining window length do not depend on the local optimizer's dimension, compression constants or Taylor degrees. The model allows arbitrary complex amplitudes.

### Solving (5) without enumerating grid supports

The true amplitudes can be put in a known finite box. Use the direct estimate in (A) with zero competitor to obtain
\[
           \|\mu\|_1\le C(N/f)^s(\|y\|_1+\|z_{\rm orig}\|_1).
\]
Here y is the original input and \(z_{\rm orig}\) its original noise. If \(\|z_{\rm orig}\|_1\le N\|y\|_1\), take an amplitude box of radius \(B_*=C(1+N)^{s+1}\max(1,\|y\|_1)\), rounded up by any rational upper bound of polynomial bit length. The true local coefficients fit. Otherwise run the analysis with zero truth and y as noise. The original truth has output at most the target bound by (1) and the low multiplier applied to \(y-z_{\rm orig}\). The factor N in the cutoff is convenient for all \(\ell^p\) at once. In the second case \(\|y\|_p\le\|y\|_1\le\|z_{\rm orig}\|_p\). For that simultaneous statement, the truth's separate \(\ell^p\) output inequality follows by the original \(\ell^p\) modulus argument. No actual test of the unknown noise size is used.

Allocate \(1+\lceil 2M_0/(\kappa_2 r)\rceil\) potential sites in each of r colors. For each slot use a variable \(\epsilon_j\in\{0,1\}\) encoded by \(\epsilon_j^2=\epsilon_j\), a position \(u_j\in[-M,M]\), and two real amplitudes in \([-B_*,B_*]\). Use the effective coefficient \(\epsilon_j(a_j+i b_j)\). Require within-color spacing by
\[
             \epsilon_i\epsilon_j((u_i-u_j)^2-\kappa_2^2r^2)\ge0
\]
for distinct slots of that color. Window arcs have length at most \(1/2\), so ordinary coordinate distance suffices. Distinct colors may coincide and can be merged. Fit the finite vector with components \(\sum_j\epsilon_j(a_j+i b_j) T_b(u_j)\) to \(b_i^t\) in the indicated real-imaginary norm. A proposed objective threshold is tested by polynomial inequalities with absolute-value auxiliaries, or finitely many sign-vector inequalities. The number of variables, constraints and the degrees depend only on \(r,\kappa\). There is no support search over N nodes.

Fixed-format real quantifier elimination treating all rational coefficients as free parameters gives the absolute polynomial bit exponent needed here. Precompute the existential formula with every coefficient, objective threshold and coordinate-box endpoint as a free real parameter. Eliminate quantified variables using effective Tarski–Seidenberg over the rationals. The result has size and degrees depending only on the format. Evaluating its polynomial signs on rational inputs of bit size L by schoolbook arithmetic costs \(F(r,\kappa)(1+L)^2\). This argument is effective but impractical.

Approximate \(b_i^t\) by rationals in real-imaginary norm within \(\tau/(20I)\). Use feasibility bisection between zero and the cost of the zero measure to obtain a feasible threshold within \(\tau/(10I)\) of optimum. Then bisect the coordinate boxes one coordinate at a time, checking feasibility, keeping one feasible box with the same threshold. First fix binary variables by testing zero and otherwise choosing one. The final box contains a feasible point. Evaluate at rational midpoints for all continuous variables. Since the \(T_b\) and first derivatives are bounded on \([-M_0,M_0]\), side lengths \(\le c_{r,\kappa}\tau/[I(1+B_*)]\), also \(\ll(\kappa_2-\kappa_1)r\), give (5) for the exact target and preserve the \(\kappa_1\) spacing. Choose the midpoint within the original interval so no chart enlarges.

The next target uses sums and products of rational numbers, input roots of unity and bounded-frequency exponentials at rational angles. Approximate the latter by range reduction and Taylor series to the required precision. The amplitudes are bounded by \(B_*\), the number of terms and kernel sizes cost at most \(F(r,\kappa)\operatorname{poly}(N)\). Masks \(w_i\) use piecewise polynomials at rational positions and exact branch selection. Preparing \(b_i^t\) to \(\tau/(20I)\) needs \(F(r,\kappa)\operatorname{poly}(N,B,\log(1/\tau))\) bits and operations. Positions and amplitudes are reset at each step, so precision bounds do not multiply through the iteration.

### Returning to the grid and exact stopping

Set \(\Lambda(t)=\sum_j\lambda(j/N)e(jt)\) with \(\lambda\) even, one through \(1/4\), linear to zero at \(3/4\), zero thereafter. Then \(\sum_l\lambda(u+l)=1\), so \(G\sigma=(N^{-1}\int\Lambda(x-t)\,d\sigma(t))_{x\in G_N}\) equals \(\sigma\) for grid-supported inputs. Its translated sampled kernel has uniformly bounded absolute sum by two summations by parts. Consequently \(G^*v\) has norm \(O(1)\) for unit grid signs v and derivatives bounded by \(C_s N^s\). If \(H\le N/4\), \(G^*A_H^*v\) exactly reproduces the continuous degree-H high test because the multiplier stays one there and its aliases vanish. For larger H, direct testing with \(G^*\) and \(N\le4H\) suffices. Applying (1) and summing yields both desired output bounds with \(E_t\) on the right. Round the final G outputs to total \(\ell^1\) precision \(\tau\).

Use the minor bound \(2^{-p}\) of sr-complex-literature.md and take \(\tau\) with \(C N^{s+2}\tau\le2^{-p-10}\). Run enough iterations for the geometric term, even multiplied by \(C N^{s+2}\), to be at most \(2^{-p-10}\). These bit budgets are \(F(r,\kappa)\operatorname{poly}(N,B)\). Then threshold the returned grid vector at \(2^{-p-1}\). On a candidate support of size at most f solve exact original data consistency by Vandermonde or linear algebra in the cyclotomic field. **No support membership test is necessary** if one accepts the exact interpolant only when its distance from the returned grid vector in coordinate supremum norm is at most \(2^{-p-3}/N\). Indeed if data admit an exact relaxed representation, the estimate applied to that representation with zero noise recovers the correct support and passes this distance test. If they do not, any actual noise is at least \(2^{-p}\) in \(\ell^1\), and accepting a different exact interpolant changes the output by at most \(2^{-p-3}\) in \(\ell^1\), absorbed by the noise. For simultaneous p bounds use another factor N in this tolerance and in the iteration budgets.

For the \(\ell^p\) extension one uses the same local recurrence with an added diagonal \(\lambda R_i^t\) term and \(\tau/I\) per coordinate. The far-bin derivative estimate applies to the returned grid transfer kernel \(\Lambda\) as well since its flat-top coefficients are piecewise linear, giving the direct bound without exact support of the returned fits. Equivalently for a near output region use \(\ell^1\) bounds and interpolate as in the original note. For a far direct region one can use the direct pointwise tail bound \(C (N/f)^s R_i^t(I/N)^2 D^{-2}\), with over \(O(N/I)\) grid sites per region. For \(H\le N/4\) transfer is exact at H, and for larger H use direct error and bounded \(\ell^p\) convolution.

### Bounded f

For bounded f depending only on the fixed parameters and \(f\ge r\), take the full Fourier vector of length \(2f+1\) as compressed data. Its maximum-coordinate norm and spatial \(\ell^1\) norm of the low-pass error are equivalent with constants depending on f. A continuous fit as above is semialgebraic directly in the unit-circle coordinates of the sites since Fourier powers have bounded degrees. Use squared chord separations with rational slack between \(\kappa,\kappa_2,\kappa_1\), requiring at most one point per color if the true arc spacing exceeds \(1/2\). After bisection project approximate unit-circle coordinates radially onto the circle, with the spacing slack and accuracy guarantees retained. All low terms are bounded-degree polynomial expressions before this rounding, with rational or algebraically approximated coefficients. The exact stopping procedure is unchanged.

For clarity, the needed relaxed smooth-test inequality is valid for every fixed \(f\ge r\) even if the original interpolation threshold misses by one after relaxing the density. A union of two admissible supports has \(d\le2f\) distinct nodes. Cut at a largest gap, ordering \(t_1<\dots<t_d\) in a real segment of length \(\le1-1/(2f)\). Interpolate \(g(t)e(ft)\) by a polynomial in \(z=e(t)\) through degree \(d-1\), then multiply by \(e(-ft)\). Newton coefficients of order \(l-1\le 2r-1\) are controlled because the divided difference at \(e(t_j)\), \(1\le j\le l\), is the real divided difference at \(t_j\) of
\[
       g(t)e(ft)e'(t)\prod_{j=1}^l \frac{t-t_j}{e(t)-e(t_j)} .
\]
Here \(e'(t)=2\pi i e(t)\), and all factors have bounded derivatives on the cut segment by removable extension. This identity follows by the barycentric formula and applies to consecutive sublists. For longer lists the extreme points are separated by a fixed amount on both sides of the circle by the \(2r\) colors and the initial cut. Use the ordinary divided-difference recursion, whose denominator is then bounded below. The resulting polynomial has uniformly bounded sup norm for normalized smooth tests, giving (1) also for bounded f with either observation. In fixed f all p estimates follow by Fourier-mode inequalities and the support-local bounds, or direct finite-window estimates.

## Audit of the original enumerative draft

* The choices \(f',f'',L,I\) give exact (A) and (B). For \(N>2f\), every product used to project sampled data into P reads input modes from \([-f''-L,f''+L]\subset[-f,f]\). The absolute derivative sum in (B) uses the freedom to choose signs separately at each argument and derivative order before Bernstein. For the value tail the splitting radius times N is larger than one, so the translated Fejér sum is uniformly bounded by the stated tail integral. The C-smoothness of the beta masks suffices.
* Testing each local difference separately is essential and done correctly. Multiplication by the window-error test costs \(O(\epsilon)\) because its absolute derivative sum is controlled before summing over input windows. All constants determining \(\epsilon\) precede the choice of the number of sites in a window. The initial bound, contraction, and two output estimates then follow. Triangular equalization must use the actual narrower margin, as stated.
* For exact enumeration each local data map is injective using consecutive frequencies. The coercive real-imaginary absolute objective has a bounded nonempty set of optimizers. A vertex of its intersection with a closed sign cell can be taken at linearly independent active residual hyperplanes because the objective is linear there and its minimum in that cell is a face. Height growth under fixed rational-field maps with a common denominator is additive at the logarithmic level per iteration. Arithmetic and sign tests are polynomial in N and the height using the norm argument. That exact enumeration gives polynomial degree depending on the local cardinality. The semialgebraic replacement above avoids this dependence.
* The minor lower bound is valid uniformly over all supports since only the common dimension and entry heights enter. At size d the column rank is d, so nonrepresentability forces a nonzero augmented minor. Its last-column expansion after subtracting any proposed fit gives the residual bound. Cramer's rule gives the amplitude bound on exact fits. If the input is exactly representable by a relaxed candidate, one must apply the recurrence to **that** candidate with zero noise to prove the threshold test, before comparing to any actual noisy truth. It has the same allowed window cardinality and spacing. This is the correct interpretation of the stopping proof.
* Line 75 of the original version says global membership is unnecessary and then prescribes checking it. Its final membership-based rule is safe, and the fixed-r first/last-index dynamic program works. The stronger near-output acceptance rule above dispenses with this check. An unconstrained exact solve without either check is not justified.
* For the simultaneous \(\ell^p\) argument the perturbation has both row and column sums bounded by \(C\epsilon+C_s I/L\), by separating nearby and distant windows. Weighted Hölder costs \((N/I)^{1/p'}\) on the noise, uniform endpoint conventions included. The asserted high-output far-cell factor follows from \(C D^{-2} (I/H)^2(H/N)(H/f)^s R_j^t\) per site and \(O(N/I)\) sites per cell. Multiplication by \((N/I)^{1/p}\) gives precisely the factor stated there. Direct \(\ell^2\) and normalized Fourier RMS agree after the factor \(N^{-1/2}\) from Parseval. The noise-oblivious stopping tolerance for simultaneous p requires the extra \(N\) margin noted above.
* The finite-line transference works for grid spacing \(\Delta\) with \(F\Delta<1/2\), since choosing \(f=\lceil FP\rceil\) makes the required separation weakly smaller and leaves the outer wrap gap feasible. Truncating two square-summable laws converges in full Fourier \(L^2\), hence on the restricted interval. The higher-dimensional extension in the original note uses fixed-dimensional **enumeration** and a separate cube count. I have not claimed the new fixed-parameter implementation there.
