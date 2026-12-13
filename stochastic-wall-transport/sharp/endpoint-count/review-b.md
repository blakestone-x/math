# Referee B: adversarial reconstruction

**Date:** 13 December 2026 (UTC)

**Reviewed artifact:** `Endpoint-Count-Supplement.tex`, including the final
normalization, Jensen, and molecular-region patches recorded in
`SHA256SUMS`.

## Verdict

I attempted to break the endpoint theorem by re-deriving the localization,
normalization, convolution, rank, and diagonal steps independently.  I found
no counterexample, sign error, or missing scale factor in the final source.
The result remains conditional on D1--D7 and has not received external or
formal verification.

## Analytic reconstruction

For the bilinear modal energy

\[
E_k(f,g)=\int\{k^{-2}f''g''+2f'g'+k^2fg\}\,dr,
\]

direct expansion gives

\[
\begin{aligned}
E_k(hw)-E_k(w,h^2w)=\int [&k^{-2}\{(2h'w'+h''w)^2
-2(h')^2w''w\}\\
&+2(h')^2w^2],dr.
\end{aligned}
\]

With logarithmic ramps of width (A), the physical derivatives satisfy

\[
|h'|\le C/(Ar),\qquad |h''|\le C/(Ar^2).
\]

The positive quadratic majorant printed in the supplement follows.  The
projected ground-state contribution is a convolution with an integrable
kernel and costs (O(A)) on the two ramps; the remainder is bounded by the
three displayed Hardy inequalities.  Multiplication by (A^{-2}) therefore
gives (O(A^{-1}+A^{-2})=o(1)).

The penalty variables are formed from (v=\sqrt p,w).  Thus the unit-band
projected masses and total remainder energy used in the IMS lemma are
correctly (O(1)).  The final text removes the earlier ambiguity about
hatted versus physical coefficients.

The Jensen competitor has the correct direction because (x\mapsto1/x) is
convex and

\[
\varepsilon+\sum_jh_j^2q_j
=\sum_jh_j^2(\varepsilon+q_j).
\]

Combining this with IMS gives the subtraction and addition of the two middle
functionals exactly.  Global minimality supplies one inequality and the
matched-strip deletion estimate supplies the reverse inequality.

The resulting (o(1)) Hardy and AM--GM gaps imply an unnormalized density
error (o(\sqrt L)) by Cauchy--Schwarz.  Normalizing by the strip length
gives (o(L^{-1/2})).  Applying the full-rectangle rank inequality with

\[
n=\left\lfloor\frac{|I|}{2\pi^2}
(\log L+5\log\log L+c)\right\rfloor
\]

makes its right side (o_c(1/\log L)).  A bounded endpoint-count parameter
would leave a deficit of order (1/\log L), a contradiction.

## Constructive reconstruction

- The Poisson estimate has exponent (-\pi^2/h) and prefactor
  (h^{-5/2}); substituting the proposed (h) makes the integrated
  quadratic oscillation (o(1)).
- Counting a fixed logarithmic window gives order (h^{-1}) grid nodes,
  each weighted by (h), hence a uniform positive core density.
- The corrected inner/core/outer partition makes the molecular denominator
  estimate independent of common zeros of the fixed base list.
- The second-order rescaling identity was checked symbolically by
  `rescaling_check.py`; the Taylor remainder is (O(1)) after multiplying
  by (p).
- Sharing radii between the two walls and merging rounded duplicates gives
  the node count printed in the supplement.
- The unused half of the diverging count margin absorbs every fixed-base and
  diagonal count error.

## Final recheck and claim boundary

After the objections from the two reviews were incorporated, I re-opened the
patched source and rechecked the penalty normalization, Jensen signs,
inner/core/outer ramp geometry, all three molecular integrals, and the
two-wall factors.  They pass.  The theorem counts distinct radii only; it
does not prove a finite-budget support theorem or a minimum driver dimension.
