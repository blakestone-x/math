# Exact Fourier prediction with continuous source locations

Independent audit, 26 December 2026. I find the proposed comparison with the squared true recurrence valid, including the bidirectional extension and a single output for all spatial norms and cutoffs. The proof below needs only one square rational Hankel feasibility test in the algorithm. The smaller rectangular matrix and the true annihilator occur only in the analysis. A separate final section checks the direct root approach, which also works.

## Model and input to the argument

Take positive integers \(H\ge f\), \(r\ge1\) and rational \(\kappa>1\) as in Algorithms/paper.tex, with \(T=f/r\ge16\kappa/(\kappa-1)\). The support of a finite complex measure \(\mu\) on the circle has at most \(r\) points in each half-open arc of length \(\kappa r/f\), or in total if that length is at least one. No restriction on phases or amplitudes is needed. Write \(e(t)=\exp(2\pi i t)\), \(\widehat\mu(j)=\int e(-jt)\,d\mu(t)\). Given input \(y_j\in\mathbb Q(i)\), \(-f\le j\le f\), let
\[
 \begin{split}
  w_j&=1\quad\text{or}\quad 1-|j|/(f+1),\\
  s_i&=y_{i-f}/w_{i-f}\quad(0\le i\le2f),\qquad x_i=\widehat\mu(i-f)\quad(i\in\mathbb Z),\\
  z_j&=y_j-w_j\widehat\mu(j),\qquad
  z(t)=\sum_{|j|\le f}z_j e(jt),\qquad \delta=\max_{|j|\le f}|z_j|.
 \end{split}
\]
Use the deweighted entries \(s_i\) only in the recurrence procedure. The LP and all final stability bounds use the raw error \(z\), even for triangular measurements. We have \(\delta\le\|z\|_p\) on the probability circle for every \(1\le p\le\infty\). For a predicted vector \(v=(v_j)_{|j|\le H}\) write
\[
 \mathcal A_h v(t)=\sum_{|j|\le h}(1-|j|/(h+1))v_j e(jt),\qquad
 a_p=2r-1+1/p',\quad 1/p'=1-1/p .
\]

I use the additive guarantee from sr-continuous.md. For requested tolerance \(\eta\) one approximate LP output \(v^L\) satisfies
\[
 \|\mathcal A_h(v^L-\widehat\mu)\|_p
 \le C_\kappa^r(h/f)^{a_p}\|z\|_p+\eta
 \qquad (f\le h\le H,\ 1\le p\le\infty).                         \tag{1}
\]
The argument below removes the additive tolerance with polynomial bit complexity in the input length, \(f,H\). I checked compatibility with the off-grid LP draft. The data used in its synthetic polynomial have the whole required subband after flattening. The residual of the high test after truncation is \(P(h-h_L)\), which vanishes exactly on the true sites, and the LP candidate moments are controlled by the zero witness. These two points are necessary when the true source mass is unrestricted. When rounding range equations one must project the interpolant to the low band inside the pairing with the known synthetic data before invoking the measurement identity, as in that draft.

## Another required inequality and its justification

For two admissible complex measures \(\mu_1,\mu_2\), the difference \(v=\widehat\mu_1-\widehat\mu_2\) obeys
\[
       \|\mathcal A_h v\|_p
        \le C_\kappa^r(h/f)^{a_p}
             \left\|\sum_{|j|\le f}w_jv_j e(jt)\right\|_p .        \tag{2}
\]
This follows by taking one exact signal as noisy data for the other in the analytic guarantee and sending the tolerance to zero. Alternatively it follows from the previously proved grid theorem with no dependence on the continuous LP, as follows. Use arbitrarily fine grids of length \(N>2H\) with \(N\kappa r/f\) an integer, possible for rational \(\kappa\). Round every site down to the grid. Every half-open arc of length \(\kappa r/f<1\) on the grid contains precisely the grid sites starting at its first grid point and ending before that point plus \(\kappa r/f\). The preimage under rounding is exactly that half-open arc starting at the first grid point. The count is preserved as an upper bound. The total-count case is immediate.

Apply the analytic grid theorem to the two rounded signals, using zero error for one and the difference as error for the other. The exact LP works for arbitrary complex grid amplitudes. Its direct estimate forces the output to equal the first signal on zero noise. Multiply both norms in its high-resolution estimate by \(N^{1/p'}\) to get sampled probability norms of the respective trigonometric polynomials. Their coefficients converge, and grid means or grid maxima converge to the continuous norms for every fixed degree. This proves (2), including lengths at which an original site pair lies exactly on the arc boundary. Taking a limit of either side of (2) only requires convergence on the finite frequency range in question.

## Algorithm and three precision scales

Write \(B\) for the total binary length of the real and imaginary parts of the rational entries \(s_i\), in numerator and denominator representation. Deweighting increases the original length by at most a polynomial. Set
\[
     U=H+f+B+100,\qquad
     \tau=2^{-U^8},\qquad \sigma=2^{-U^{10}},\qquad \eta=2^{-U^{12}} .
\]
Compute \(v^L\) from (1) with tolerance \(\eta\). For \(k\le f\) denote the Hankel matrix by
\[
              H_k=(s_{i+j})_{0\le i\le2f-k,\ 0\le j\le k}.
\]
**Use only \(H_f\) in the algorithm.** Find a monic polynomial \(q\) of degree \(f\) with \(q_0\ne0\) satisfying \(H_fq=0\), using its coefficient vector in ascending order. This is affine rational linear algebra over \(\mathbb Q(i)\). If a particular monic solution has zero constant term, add any homogeneous degree-at-most-\(f-1\) solution with nonzero constant term. If affine consistency fails, or if the constant term is forced to zero, there is no candidate. Otherwise extend \(s\) in both directions by \(q\). Denote the resulting bilateral sequence by \(\widetilde s\), and put \(v^R_j=\widetilde s_{j+f}\) through \(H\).

Return \(v^R\) when it exists and
\[
                   \max_{|j|\le H}|v^R_j-v^L_j|\le\sigma .
\]
Otherwise return \(v^L\). Final dyadic rounding of the LP output is already within its tolerance. The comparison of squared complex moduli is rational. This algorithm uses no information about the actual noise, locations, or cardinality. The largest threshold \(\tau\) is used only in the proof.

Every bilateral sequence satisfying a monic order-\(k\) recurrence with nonzero constant is determined by any \(k\) consecutive entries. Write \(S\) for the shift \((Su)_i=u_{i+1}\). If two extensions both have recurrences of orders at most \(f\) with nonzero endpoints, their difference obeys the product recurrence, since polynomials in \(S\) commute. That order is at most \(2f\), and the \(2f+1\) common entries force equality. Thus a candidate exists whenever the data have any such extension of order \(d\le f\). Multiply its recurrence by \((X-1)^{f-d}\) to obtain a degree-\(f\) relation with both endpoints nonzero. An affine system over \(\mathbb Q(i)\) having a complex solution with the required nonzero constant also has such a rational solution by the affine-basis argument above.

## Exact recurrence near an admissible truth

Suppose \(\delta\le\tau\). There are \(d\le f\) distinct true sites, by integrating the count bound or by the total count. Let \(D\le2^B\) be the product of the rational denominators in \(s\). Then \(Ds_i\in\mathbb Z[i]\) and \(|s_i|\le2^{B+1}\). If \(d=0\), every \(|s_i|\le(f+1)\tau<1/D\), so the data and candidate are zero and all claims below hold. Otherwise put
\[
              a(X)=\prod_{t\in\operatorname{supp}\mu}(X-e(-t)).
\]
The true sequence obeys \(a(S)x=0\). We have \(a_d=1\), \(|a_0|=1\) and \(\|a\|_1\le2^d\) in coefficient norm. Therefore the residual using the actual rational data satisfies
\[
              \|H_da\|_\infty\le 2^d(f+1)\delta.                 \tag{3}
\]
No amplitude enters this estimate.

Write \(H_d=[A\ c]\) with last column \(c\), and choose \(m=\operatorname{rank}A\) independent columns of \(A\). If \(c\) lies outside their span, a nonzero minor using them and \(c\) has absolute value at least \(D^{-(m+1)}\ge2^{-U^2}\). Replacing its last column by \(H_da\) leaves the determinant unchanged because the selected columns span all of \(A\). Its modulus then has upper bound
\[
         (m+1)!\,2^{(B+1)m+d}(f+1)\delta\le 2^{3U^2}\delta,
\]
a contradiction. Hence \(H_da\) belongs to the span. Correct just the corresponding \(m\) coefficients other than the leading one, solving on an invertible \(m\)-row subsystem. The correction works on every row. Cramer's rule with the same bounds gives a polynomial \(b\) satisfying
\[
            H_db=0,\quad b_d=1,\quad
            \|b-a\|_1\le2^{5U^2}\delta,\quad |b_0|\ge1/2 .      \tag{4}
\]
When \(m=0\) no correction is needed. The coefficient bound includes the factor \(m\) and the determinant lower bound. This is an affine correction preserving the monic constraint. The polynomial \(b\) need not be computed, and its coefficients need not be rational.

The observed segment therefore extends to a bilateral sequence satisfying \(b\), so \(v^R\) exists. By the uniqueness argument it uses this very extension, independently of the calculated \(q\). Write
\[
                 e_i=\widetilde s_i-x_i .
\]
Then \((ab)(S)e=0\), and \(|e_i|\le(f+1)\delta\) for \(0\le i\le2f\). It is essential to use \(ab\) of order \(2d\) for this proof. Replacing \(b\) by the possibly ill-conditioned algorithmic \(q\) would lose the small perturbation in (4).

## Independent check of comparison with the squared recurrence

Define \(E\) by \(a(S)^2E=0\) with \(E_i=e_i\) for \(0\le i<2d\). These seed indices are all observed. On the interval \([f-H,f+H]\) we have
\[
               \max_i |e_i-E_i|\le 2^{30U^2}\delta^2
                                      \le 2^{-U^6}\delta .       \tag{5}
\]
Here are explicit estimates. A monic recurrence \(c\) of order \(n\) with \(\|c\|_1\le2^{2d+1}\) and \(|c_0|\ge1/2\), even with an additive forcing of size \(B_1\), extends a window of \(n\) consecutive values one place in either direction at cost at most \(2^{2d+3}\max(M,B_1)\) when the current window maximum is \(M\). This follows directly by solving the first or last coefficient. If all seed values and the forcing are bounded by \(M_0\), at most \(2H+1\) steps suffice in either direction, so the maximum is bounded by \(2^{8U^2} M_0\). Both \(ab\) and \(a^2\) meet these hypotheses by (4).

First obtain \(\|e\|_{\infty,[f-H,f+H]}\le2^{8U^2}(f+1)\delta\). The difference \(e-E\) satisfies
\[
             a(S)^2(e-E)=[a(a-b)](S)e
\]
with zero seeds. Every translated right-hand side used in the forward or backward calculation involves only indices inside the displayed finite interval, since the two polynomials have degree at most \(2d\). Its size is at most \(2^d2^{5U^2}\delta\cdot 2^{8U^2}(f+1)\delta\). The second propagation bound gives (5). This calculation handles both endpoints of the predicted band and requires no bounds on individual true amplitudes, node separation, or algebraic root heights.

The bilateral solutions of \(a(S)^2 E=0\) have the form
\[
               E_{j+f}=\sum_{t\in\operatorname{supp}\mu}
                              (c_t+d_t j)e(-jt).
\]
Indeed \(S-\alpha\) reduces the polynomial degree of \(\alpha^i P(i)\) by one for \(\alpha\ne0\), while \(S-\beta\) acts invertibly on that polynomial space for \(\beta\ne\alpha\). Applying all other factors isolates the component at a node and proves independence. The \(2d\) functions thus obtained span the solution space, which has dimension \(2d\) by the recurrence.

Set \(u_t=-d_t/(2\pi i)\). As \(\epsilon\to0\) through positive real values, the moments of
\[
   \sum_t(c_t-u_t/\epsilon)\delta_t
                 -\sum_t(-u_t/\epsilon)\delta_{t+\epsilon}
\]
tend to \(E_{j+f}\) on every finite band. The two measures are individually admissible at the **original** parameter, since the second support is one common rotation of the first, with possible deletions. This is why no relaxation of the cutoff or count threshold is needed. Their weights may diverge, but (2) does not depend on those weights. Passing to the limit proves (2) for \(v_j=E_{j+f}\).

By (5), replacing these moments by \(e_{j+f}\) costs at most \((2H+1)2^{-U^6}\delta\) in any output norm and at most \((2f+1)2^{-U^6}\delta\) in the low norm, by the triangle inequality and \(|w_j|\le1\). On that low band \(w_j e_{j+f}=z_j\). Since \(\delta\le\|z\|_p\), enlargement of the constant in (2) gives
\[
        \|\mathcal A_h(v^R-\widehat\mu)\|_p
             \le C_\kappa^r(h/f)^{a_p}\|z\|_p
                      \qquad\text{whenever }\delta\le\tau .       \tag{6}
\]
This is a genuine multiplicative estimate at every positive error size down to zero.

## The gate is sound for every spatial norm and every target

Take a common constant base \(C_\kappa\ge1\) in (1) and (6).

* If \(\delta>\tau\), the possible change from the LP prediction is bounded in every output norm by \((2H+1)\sigma\). This and \(\eta\) together cost at most \(\tau\le\|z\|_p\), so (1) gives the required estimate.
* If \(\delta\le\tau\), the candidate exists. Acceptance is covered by (6). If it is rejected, at least one coefficient differs from the LP output by more than \(\sigma\). The smallest gain of the Fejér polynomial at \(H\) is \(1/(H+1)\). Every Fourier coefficient of this polynomial is bounded by its \(L^p\) norm. Hence for each \(p\),
\[
  \frac{\sigma}{H+1}
  < \|\mathcal A_H(v^R-v^L)\|_p
  \le 2 C_\kappa^r(H/f)^{a_p}\|z\|_p+\eta .
\]
Consequently \(C_\kappa^r(H/f)^{a_p}\|z\|_p\ge\sigma/(4(H+1))\). To infer the desired statement for *every smaller target*, use
\[
        \eta\le\frac{\sigma}{4(H+1)H^{2r}},\qquad
        (H/h)^{a_p}\le H^{2r}.
\]
Thus \(\eta\le C_\kappa^r(h/f)^{a_p}\|z\|_p\) for all \(h\), as required in (1). This extra scale comparison is useful because rejecting at the largest target alone need not control an arbitrary additive tolerance at the smallest target.

The result is (1) without the additive term after increasing the exponential base. Zero error forces acceptance and exact extrapolation. For normalized Fourier RMS through \(H\), run at maximum \(2H\) and use the gains at least \(1/2\) through \(H\), exactly as in the discrete proof.

## Bit complexity

The Gaussian rational affine solve for \(H_f\) has polynomial cost. To see a size bound, clear denominators by \(D\) and use invertible subsystems with free coordinates set to zero or one. Their minors have at most polynomially many bits by the same factorial estimate as in (4). Clearing all coefficients of \(q\) by one common denominator gives a recurrence \(Q\) over \(\mathbb Z[i]\) with polynomial-bit entries and \(Q_0 Q_f\ne0\). After \(m\) additional forward steps the common denominator divides \(D Q_f^m\), and after \(m\) backward steps it divides \(D Q_0^m\). At each step the magnitude grows by a factor at most \(1+\|Q\|_1\) since nonzero Gaussian integers have modulus at least one. Both numerator and denominator bit lengths are therefore polynomial in \(B,f,H\). The LP tolerance needs \(U^{12}\) bits after the point, still polynomial. This proves the stated bit claim without exact algebraic root manipulation.


## Separate audit of the original root and confluent-jet approach

The squared-recurrence proof is shorter and suffices for the main result. There is also an independent route in which passing a purely algebraic phase check certifies that the datum belongs to the closure of a slightly relaxed class. It can replace the comparison gate, and it establishes more about which rational data can lie extremely close to admissible measurements. Here are the details.

**Minimal recurrence.** On the near-data event \(\delta\le\tau\), take \(b\) from (4) and the associated bilateral extension. For \(k\le d\), any polynomial \(q\) in the kernel of \(H_k\) gives \(q(S)\widetilde s\) vanishing at \(2f-k+1\ge d\) consecutive indices. This sequence also satisfies \(b\), so is identically zero. Consequently the first \(H_k\) with nonzero kernel has \(k\le d\), the kernel has dimension one and its monic generator \(g\) has degree exactly \(k\). A lower degree would give an earlier kernel, and two independent generators would cancel in their leading coefficient. Minimality and polynomial division give \(g\mid b\), so \(g_0\ne0\). This argument justifies passing from a finite segment to the principal annihilator in both directions. The zero vector corresponds to \(k=0\).

**Matching with multiplicity.** Put \(R=2^{-U^6}\). Every root of every \(a+v(b-a)\), \(0\le v\le1\), lies in the union of the open radius-\(R\) disks about the true nodes. For \(|X|\ge2\), the product \(a\) has modulus at least \((|X|/2)^d\), while the perturbation is at most \(2^{5U^2}\delta |X|^{d-1}\). Inside \(|X|\le2\) outside the disks, the product is at least \(R^d\ge2^{-U^7}\), whereas the perturbation is at most \(2^{5U^2+d-U^8}\). Thus no root can leave the indicated union. By continuity of the root multiset, component counts are constant through the homotopy. This can also be seen by taking convergent subsequences of root lists along convergent parameter sequences and factoring the limit polynomial. No root can lie on a component boundary. Each component has diameter at most \(2dR\) by chaining the disks. Pair arbitrarily in each component. Every occurrence of a root of \(g\), including a repeated occurrence, thus matches a distinct true node within \(2dR\).

**Exact unit modulus.** The first \(k\) columns of \(D H_k\) are independent, so minors of an invertible subsystem give a multiple \(G\in\mathbb Z[i][X]\) of \(g\) of degree \(k\) with leading coefficient \(c\ne0\) and coefficient moduli at most \(M=k!2^{(2B+1)k}\le2^{4U^2}\). For a root \(\alpha\), the number \(\beta=c\alpha\) is an algebraic integer by its scaled monic equation. The field \(\mathbb Q(i,\beta,\overline\beta)\) has degree at most \(2k^2\), and every conjugate of \(\beta\) or \(\overline\beta\) has modulus at most \(2M\) by the elementary root bound for \(G\) or its conjugate. If \(\beta\overline\beta-|c|^2\) is nonzero, its algebraic integer norm has absolute value at least one. Therefore
\[
       \big||\alpha|^2-1\big|
         \ge M^{-2}(5M^2)^{-2k^2}\ge2^{-20U^4}.
\]
The matching bound gives at most \(6dR\), a contradiction. This proof uses only one algebraic root and its conjugate at a time.

**Direct rational checks.** For a test on general inputs take the first nonzero kernel among \(H_0,\ldots,H_f\). Require a one-dimensional kernel with monic generator of the full indicated degree and nonzero constant. Reject if this fails or there is no kernel. The zero case accepts directly. To test the unit circle, divide out \((X+1)^m\) to obtain \(g_1\) of degree \(n\) with \(g_1(-1)\ne0\). The removed roots have site \(1/2\). For \(n>0\) form
\[
             h(t)=(1-it)^n g_1((1+it)/(1-it))
\]
and normalize to monic. Its original leading coefficient is \((-i)^n g_1(-1)\ne0\). There is no extraneous root at a zero of \(1-it\). Require real coefficients and test the real symmetric rational matrix
\[
          B_{ij}=\operatorname{tr}(A^{i+j}),\qquad
                 0\le i,j<n
\]
for positive semidefiniteness, where \(A\) is the companion matrix of \(h\). For a real polynomial \(p\) of degree less than \(n\), its quadratic form is \(\sum_{h(t)=0}p(t)^2\), counting multiplicities. This is nonnegative for real roots. If a nonreal pair exists, prescribe the values \(i,-i\) on it and zero on all other distinct roots. The Lagrange interpolant has real coefficients by symmetry and gives a negative form. Thus the test is necessary and sufficient. Rational symmetric elimination decides it in polynomial time using Schur complements, whose entries are ratios of minors.

For an all-real-rooted polynomial the number of roots above a rational \(u\), counting multiplicities, is precisely the number of sign variations of \(h(u+x)\), ignoring zero coefficients. Descartes' rule bounds the two counts above and below \(u\) by the variations at \(x\) and \(-x\). The sum of the variations is at most the degree minus the order at zero, by summing the gaps of adjacent nonzero exponents. Thus both bounds are equalities. Differences give exact counts on \((u,v]\) with no root separation assumption.

Choose a power of two \(100f^2\le L<200f^2\). Assign roots in \((-\infty,-L]\) and \((L,\infty)\) to the approximate site \(1/2\). Bisect only occupied intervals in \((-L,L]\) until length at most \(1/L\). The site convention is \(t\mapsto-\arctan(t)/\pi\bmod1\), of Lipschitz constant \(1/\pi\), with tail error at most \(1/(\pi L)\). Approximate the angle of one endpoint in each bounded cell by a rational to \(1/(2L)\), keeping multiplicities. This yields site error at most \(1/L\) using \(O(k\log L)\) sign queries and elementary series for the angles. All rational sizes are polynomial.

**Count and closure.** Use \(\kappa_B=1+3(\kappa-1)/4\) and \(\kappa_C=1+2(\kappa-1)/3\). Test the approximate sites at \(\kappa_B\), counting every occurrence. Accept on success and extrapolate exactly by \(g\). The cutoff implies \((\kappa-1)r/f\ge16/f^2\). For near data, exact root sites differ from matched true sites by at most \(dR/2\), since chordal distance dominates four times circle distance. Thus each approximate occurrence differs from its matched site by at most \(2/(100 f^2)\). The count slack \((\kappa-\kappa_B)r/f\) is more than twice this displacement, so near data pass the test.

Conversely, on acceptance the bilateral solutions of the recurrence \(g\) are linear combinations of \(j^l e(-jt_\alpha)\) for \(0\le l<m_\alpha\) at each root of multiplicity \(m_\alpha\). The shift argument used for \(a^2\) proves this by the same independence and dimension count. These moments are limits of ordinary complex masses on at most \(m_\alpha\) sites near \(t_\alpha\), using the difference formulas for derivatives of orders \(0,\ldots,m_\alpha-1\) with a common step. In particular the required sites lie among \(t_\alpha+j\epsilon,\ 0\le j<m_\alpha\). Choose the step small enough that the displacement is below \(1/(100f^2)\), then round to arbitrarily fine grids with displacement below the same bound. Each final occurrence is within \(3/(100f^2)\) of an accepted approximate occurrence. The slack \((\kappa_B-\kappa_C)r/f=(\kappa-1)r/(12f)\) exceeds twice this total displacement. Every arc at \(\kappa_C\) therefore maps into a slightly longer arc allowed by the test. Whenever the longer length reaches one, the total count rule suffices. The grid approximants satisfy the class at \(\kappa_C\). For convergence one takes the grid limit at fixed difference step first, because the approximating masses can grow as the step goes to zero.

To use the grid estimates with \(\kappa_C\) under the original cutoff, keep the design value \(\rho=(1-\kappa^{-1})/8\) and the original \(J,b,M\). The only frame margin that needs checking is
\[
            (1-4\rho)\kappa_C
             =1+\frac{(2\kappa-1)(\kappa-1)}{6\kappa}
             \ge1+\frac{\kappa-1}{6}.
\]
The off-diagonal ratio bound in operators.tex becomes at most \(1/(1+(\kappa-1)/3)\), leaving gap at least \((1-1/\kappa)/3\). This suffices for the loose \(K^{-2}\) frame constant. The within-layer spacing still exceeds \(1/T\) and the degree budgets are unchanged. Use the same covering lift at the new count length. Thus the earlier estimates hold for \(\kappa_C\) without strengthening the original cutoff. Passing to the limit yields the sharp prediction bound for an accepted datum against any admissible truth. All rejected data obey \(\delta>\tau\), so a prescribed additive tolerance below \(\tau\) suffices.

This alternative is independent of the squared-recurrence comparison. It is unnecessary for the shorter gate algorithm.
