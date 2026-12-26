# Independent adversarial review of the exact-prediction argument

26 December 2026. I checked Prediction/exact.tex (SHA-256 prefix dc64f517914b) against Prediction/paper.tex (4ad5594306ed). I used the additive prediction proposition as the input to this review. The corresponding versions of predict.tex and cutoff.tex that I checked at the interface have prefixes 2dd05015477b and 998aec801534.

**Verdict.** The recurrence argument proves the claimed removal of the additive tolerance in the stated bit model. I found no gap at the smallest cutoff \(f=r\), in extrapolation to negative frequencies, in the simultaneous choice for all \(p,h\), or in the treatment of arbitrarily small noise and unbounded amplitudes. The proof only needs a polynomial-time procedure producing rational predictions with the stated additive guarantee for rational measurements. Its use of the two-support inequality can be justified from that assumption alone. This is a mathematical audit of the reduction. I did not implement the full optimization program or independently certify the entire preceding additive construction.

## Scope and interfaces

In the terminology of paper.tex, let \(z(t)=\sum_{|j|\le f} u_j e(jt)\) and \(\delta=\max |u_j|\). The circle has unit mass. Consequently \(\delta\le\|z\|_{L^p}\) simultaneously for all \(1\le p\le\infty\). All stability bounds use the original, possibly triangularly weighted, error. The factor \(f+1\) appears when bounding the coefficient error after division by gains. It need not appear in the final estimate.

Write \(a_p=2r-1+1/p'\). For an arbitrary pair of admissible complex signals with moments \(x,x'\), one may deduce the required inequality
\[
 \|\mathcal A_h(x'-x)\|_{L^p}\le C_\kappa^r (h/f)^{a_p}
 \left\|\sum_{|j|\le f}\ell_j(x'_j-x_j)e(jt)\right\|_{L^p}
\]
even if the additive procedure were only proved for rational observations. Take rational vectors tending to the weighted moments of \(x'\), run once on each such vector with tolerance tending to zero, apply the guarantee to the very same output with \(x'\) and \(x\) in turn, and pass to the limit in the triangle inequality. There is no continuity assumption on the algorithm. All the Fourier polynomials in question have fixed finite degree in this limiting argument.

The exact step returns to the original problem before taking a cover. This matters because the supplied low coefficients need to be given on a consecutive band with nonzero gains. Both proposed gain choices have this property. The support size \(k\) is at most \(f\). For \(\kappa r/f<1\), integrating the count inequality gives \(k\kappa r/f\le r\). Otherwise \(k\le r\le f\) by the total-count convention. No lower bound on \(f/r\) stronger than one enters this step.

## Exact extrapolation search, lines 24–48

Use ascending coefficients and the shift \(Sv_j=v_{j+1}\). The recurrence is \(b(S)v=0\). The linear system includes all shifts whose length-\((k+1)\) window lies in the supplied band. With the leading term fixed to one, this is an affine system over the Gaussian rationals. If a complex solution has nonzero constant coefficient, the rational system is consistent. Rational elimination yields a particular solution and a basis of directions spanning the complex nullspace. If the particular constant is zero, some rational direction has a nonzero constant. Adding this direction gives an allowed rational recurrence. At degree zero this is the equation \(v=0\).

A recurrence of degree \(k>0\) with both endpoint coefficients nonzero extends a consistent segment in both directions and is determined by any \(k\) consecutive entries. For two such extensions the difference is annihilated by the product because polynomials in \(S\) commute. Its order is at most \(2f\), and both endpoints remain nonzero. The \(2f+1\) shared entries force equality in both directions. This proves uniqueness even against an auxiliary recurrence with arbitrary complex coefficients. In particular the computed recurrence need have neither minimal degree nor well-conditioned coefficients.

One optional simplification is to search just degree \(f\). Any feasible degree-\(k\) recurrence can be multiplied by \((X-1)^{f-k}\), yielding a valid degree-\(f\) recurrence with nonzero endpoints and the same extension. The search through the lower degrees in the manuscript is already polynomial and correct.

## The affine correction and its size, lines 50–92

Let \(\zeta_t=e(-t)\) and \(a(X)=\prod_t(X-\zeta_t)\) on the actual distinct support. Then \(a(S)x=0\), \(|a_0|=1\), \(a_k=1\), and \(\|a\|_1\le2^k\le2^f\) in coefficient norm. With \(y'_j=y_j/\ell_j\), each \(|y'_j-x_j|\le(f+1)\delta\). Thus the residual in the rectangular matrix \(M\) on lines 62–65 has maximum modulus at most \(2^f(f+1)\delta\), regardless of the true masses.

For the stated \(A=100+B_{\rm in}+4H+f+r\) the clearing integer
\[
 D=(f+1)!\prod_{\text{input rational components}}\operatorname{denominator}
\]
suffices. Each inverse triangular gain is \((f+1)/(f+1-|j|)\). Its denominator divides \((f+1)!\). We have \(\log_2 D\le B_{\rm in}+(f+1)\log_2(f+1)\), and \(|y'_j|\le(f+1)2^{B_{\rm in}+1}\), which gives the claimed \(2^{A^2}\) bound on both \(D\) and the Gaussian integer entries after clearing. A nonzero cleared determinant has modulus at least one.

Let \(m=\operatorname{rank}M\). For \(m>0\), choose a nonsingular \(m\)-row, \(m\)-column submatrix \(M_{I,J}\). Its inverse entries are bounded by
\[
 D (m-1)!\, 2^{(m-1)A^2}\le 2^{3A^3}.
\]
Correct the coefficients on \(J\) by \(-(M_{I,J})^{-1}(Ma)_I\). The selected rows span the whole row space, so the corrected vector \(\tilde a\) is annihilated by all of \(M\). Its coefficient change satisfies
\[
 \|\tilde a-a\|_1
 \le m^2\,2^{3A^3+f}(f+1)\delta\le 2^{A^5}\delta .
\]
For rank zero the change is zero. This reasoning is also sound when testing the possibility of full column rank. In that case it would exhibit a kernel vector whose leading coefficient is close to one, a contradiction. Thus full column rank is impossible in the small-noise regime.

Put \(b=\tilde a/\tilde a_k\). For \(\delta\le2^{-A^9}\), the bound \(w=2^{A^5}\delta<1/8\) implies
\[
 |b_0|\ge(1-w)/(1+w)>1/2,\qquad
 \|b-a\|_1\le w(1+2^f)/(1-w)\le 2^{2A^5}\delta.
\]
This proves the renormalization claim even though the selected minor might include both endpoint columns. If \(k=0\), a nonzero scalar in the kernel gives zero deweighted data. If \(k>0\), the extension by \(b\) agrees with the exact rational candidate by uniqueness. The nearby \(b\) is only an analytic witness.

## A direct check of the quadratic error, lines 94–115

Take \(c=ab\), \(g=a^2\). The error \(e^*=v^R-x\) satisfies \(c(S)e^*=0\). It is crucial here that the near polynomial \(b\) is used in the analysis. The rational polynomial returned by the search may have quite different coefficients. On the observed band the seed norm is at most \((f+1)\delta\). The initial \(2k\) samples start at \(-f\) and end at \(-f+2k-1\le f-1\), including if \(k=f\).

For a monic polynomial \(c\) of degree \(n=2k\), the forward matrix shifts the window and has last row \(-(c_0,\ldots,c_{n-1})\). The backward matrix has first row \(-(c_1,\ldots,c_n)/c_0\) and shifts the other entries. The corresponding bounds are
\[
 \|c\|_1\le 2^{2f+1},\quad \|g\|_1\le2^{2f},
 \quad |c_0|\ge1/2,\quad |g_0|=1,\quad
 \|c-g\|_1\le 2^{f+2A^5}\delta .
\]
Thus all four matrix norms in maximum row sum are at most \(2^{4A}\). The forward difference is at most \(\|c-g\|_1\). The backward difference is at most
\[
       2\|c-g\|_1+2\|g\|_1 |c_0-g_0|
             \le 2^{3A^5}\delta .
\]
Either end of \([-4H,4H]\) is reached within \(2A\) shifts from the common seed. For corresponding matrices \(P,Q\) and \(l\le2A\),
\[
 \|P^l-Q^l\|_\infty
 \le l\,2^{4A(l-1)}\,2^{3A^5}\delta
 \qquad(l\ge1).
\]
This telescoping estimate needs no commutation of the matrices. Applying it to the common seed gives the upper bound
\[
  2A(f+1)2^{8A^2+3A^5}\delta^2
          \le 2^{A^6}\delta^2\le 2^{-A^7}\delta .
\]
This checks the hidden direction and amplification factors in the manuscript. The estimate never propagates a perturbation against the magnitudes of the true moments.

An independent derivation uses \(g(S)(e^*-E)=[a(a-b)](S)e^*\) with zero seeds. First propagate \(e^*\) along the finite interval by \(c\), using \(\|e^*\|_\infty\le 2^{8A^2}(f+1)\delta\) there. The forcing has size at most \(2^{f+2A^5}\delta\) times this bound. A second forward and backward propagation with \(g\) and that forcing costs at most another \(2^{O(A^2)}\), still within \(2^{A^6}\delta^2\). Every required forcing window lies inside the finite interval. This also explains why the comparison is quadratic in the raw noise.

## The derivative functional, lines 117–149

For nonzero distinct \(\zeta_t\) the sequences \(\zeta_t^j,j\zeta_t^j\) are killed by the squared recurrence. To check independence, transpose their \(0,\ldots,2k-1\) evaluation matrix. Its kernel consists of polynomials \(P\) of degree less than \(2k\) with \(P(\zeta_t)=\zeta_tP'(\zeta_t)=0\) for every \(t\). Each node would be a double root, so \(P=0\). The \(2k\) sequences therefore form a basis, also for bilateral solutions since the recurrence has nonzero constant coefficient. The functional in the paper gives moments \((\alpha_t-2\pi i j\beta_t)\zeta_t^j\) after summing over nodes, as required.

The signs of the finite-difference representation are correct. Acting on a test \(v\) the difference of the two displayed measures is
\[
    \sum_t\big(\alpha_t v(t)+\beta_t[v(t+\epsilon)-v(t)]/\epsilon\big).
\]
Each support separately is a subset of the true support or a common rotation of it. Neither new support has to contain both copies. The count condition remains valid even at exact ties in half-open arcs and in the total-count regime. The masses can diverge, because the two-support bound is independent of amplitude. Convergence on a finite range of moments gives uniform convergence of the corresponding polynomials, hence convergence in all the claimed norms including \(L^\infty\). This argument uses the availability of arbitrary complex amplitudes. It makes no positivity claim about the output.

Because \(\ell_j e_j^*=u_j\) on the observed band, replacing \(E\) by \(e^*\) changes the measured polynomial in supremum norm by at most \((2f+1)2^{-A^7}\delta\), and the high image through \(4H\) by at most \((8H+1)2^{-A^7}\delta\). These estimates have the correct number of coefficients, with all gains at most one. Absorb them using \(\delta\le\|z\|_{L^p}\) and \((h/f)^{a_p}\ge1\). This proves the small-noise lemma with an increased base independent of the population.

## Selection, simultaneous cutoffs, and RMS, lines 151–179 and paper.tex 109–120

Let \(\sigma=2^{-A^{11}}\), \(\eta=2^{-A^{14}}\). When \(\delta>2^{-A^9}\), any accepted change is at most \((4H+1)\sigma\) in every image norm through \(2H\). Together with \(\eta\) this is bounded by \(\delta\). When \(\delta\le2^{-A^9}\), existence of the rational candidate was proved above. Acceptance has the small-noise guarantee. Rejection therefore means some coefficient of index at most \(2H\) in absolute value has discrepancy greater than \(\sigma\). At cutoff \(4H\) its gain is greater than \(1/2\). For every \(p\),
\[
 \sigma/2
   <\|\mathcal A_{4H}(v^R-v^L)\|_{L^p}
   \le (C_1^r+C_2^r)(4H/f)^{2r}\|z\|_{L^p}+\eta .
\]
The two constants describe the exact and additive bounds. Since \((4H/f)^{2r}\le2^{2A^2}\) and \(2^{2A^2+2}\eta\le\sigma\), rejection implies \(\eta\le C_\kappa^r\|z\|_{L^p}\). This deliberately absorbs the entire highest-cutoff ratio. It therefore covers *all smaller cutoffs* for the same selected output. In particular at zero error rejection is impossible and extrapolation is exact.

The selected vector is kept through \(2H\) to certify the output through \(H\). For each integer target \(f\le h\le H\),
\[
 |v-x|_{h,\mathrm{av}}
     \le \frac{2}{\sqrt{2h+1}}\|\mathcal A_{2h}(v-x)\|_2
     \le 2 C_\kappa^r (2h/f)^{2r-1+1/2}
          \sqrt{\frac{2f+1}{2h+1}}\, |u|_{f,\mathrm{av}} .
\]
The factor \(\sqrt{(2h/f)(2f+1)/(2h+1)}\) is at most \(\sqrt3\), and the fixed dilation factor \(2^{2r-1}\) is absorbed in the base. This gives the simultaneous RMS assertion with no residual precision error. A small editorial clarification would be to specify “integer \(h\)” at paper.tex 87 and call the vector through \(2H\) the intermediate selected vector.

## Bit model

The search uses at most \(f+1\) exact rational systems of dimensions \(O(f)\), with the stated polynomial-bit clearing factor. Rational elimination over \(\mathbb Q(i)\) is implementable by ordinary rational systems in real and imaginary parts. The particular solutions and nullspace directions can use invertible subsystems with nonpivot coordinates zero or one, so their bit sizes are polynomial by minors. To check repeated exact recurrence arithmetic explicitly, clear the chosen recurrence coefficients to Gaussian integers \(Q_l\), with \(Q_0Q_k\ne0\). At step \(m\) the forward entries have common denominator \(D Q_k^m\), and the backward entries \(D Q_0^m\). In either direction their magnitudes increase by a factor at most \(1+\sum_l|Q_l|\) per step, since nonzero Gaussian integers have modulus at least one. Both numerator and denominator lengths grow at most linearly in the number of steps times a polynomial input bound. Converting a Gaussian integer denominator to a real one by its conjugate also costs polynomially many bits.

The additive call uses \(b_1=A^{14}\) and maximum original target \(4H\). Both are polynomial in the explicit parameters of the theorem. Comparing squared moduli of Gaussian rational differences with the squared dyadic threshold and restricting the selected vector require polynomial bit cost. The complexity is polynomial in \(H\), consistent with returning \(\Theta(H)\) moments. The theorem does not assume that an arbitrary unknown real support is supplied algebraically or can be recovered in finite precision.

## An adversarial limiting example

A datum can have zero distance to the model while belonging to no admissible source of the specified type. Here is a unit-root example with exact rational observations. Let \(r=2,\ f\ge2\), \(\zeta=(3+4i)/5=e(-t_0)\), and \(y_j=\ell_j j\zeta^j\) on \([-f,f]\). The site \(t_0\) is irrational, since a root of unity would make \(\zeta+\zeta^{-1}=6/5\) an algebraic integer. For \(\epsilon>0\) tending to zero use
\[
    \mu_\epsilon=\frac{i}{4\pi\epsilon}
           (\delta_{t_0+\epsilon}-\delta_{t_0-\epsilon}).
\]
The support is always admissible. Its moments are \(\zeta^j\sin(2\pi j\epsilon)/(2\pi\epsilon)\), tending to \(j\zeta^j\) with leading discrepancy of order \(j^3\epsilon^2\) on fixed bands. The masses are unbounded. The limiting data have recurrence \((X-\zeta)^2\). Any representation by at most \(f\) distinct simple sites would agree with the limiting sequence for all integer indices by the product recurrence and the \(2f+1\) common entries. This is impossible since a finite measure has bounded moments and \(|j\zeta^j|=|j|\).

This example rules out using a uniform positive residual floor for all nonrepresentable rational data. The present procedure handles it. For fixed data the LP output at the prescribed tolerance is within that tolerance in the \(4H\) image of the limiting sequence, by applying the same bound to \(\mu_\epsilon\) and taking the limit. The recurrence test must accept and give the exact rational continuation. Thus the confluent limiting case exercises the central step of the proof.
