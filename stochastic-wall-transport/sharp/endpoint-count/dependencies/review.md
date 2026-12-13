# Independent review of the assembled endpoint dependency candidate

**Artifact:** `stochastic-wall-transport/sharp/endpoint-count/dependencies`  
**Status:** PASS, internal review only; not externally peer reviewed.

## Verdict

No blocking mathematical or claim-scope objection was found.  The assembled
candidate correctly repairs the two delicate dependency interfaces without
promoting the parent endpoint criterion from a theorem conditional on its
remaining inherited inputs to an unconditional theorem.

In particular:

1. D4a retains the global `eta v` estimates needed by the localized IMS
   proof, while D4b uses a distinct projection of `beta v` only after strict
   strip saturation.  No coefficient or measure is silently identified
   across these two roles.
2. The localized measure `mu_beta` is normalized by its actual projected
   mass.  The two-wall constants give
   `Gamma_beta = sqrt(32) Delta + o(sqrt(Delta))`, and the final error is
   strictly `o(L^-1/2)`.
3. The molecular correction is explicitly controlled by the support of
   `beta`, with the correct two-wall factor.
4. The D5 Poisson exponent, integrated omitted tails, nearest-integer
   rounding estimate, direct positive-core proof, endpoint substitution and
   duplicate merging are correct.
5. The abstract, README, source map and final claim boundary accurately say
   what is proved here and what remains inherited.

One optional wording improvement is noted below.  It is not a mathematical
objection.

## D4a/D4b separation

The parent endpoint supplement originally packages two logically different
uses under D4:

- global projections of the wall-tapered profiles `eta v`, whose unit-band
  projected mass and bounded total remainder control the IMS ramps; and
- the post-saturation projection needed to feed the rank inequality.

The candidate separates these correctly.  Proposition D4a reproduces only
the global inherited estimates

\[
 \sup_y\sum_{\log k_i\in[y,y+1]}(\gamma^\eta_{i,\sigma})^2\le C,
 \qquad \sum E(g^\eta_{i,\sigma})\le C.
\]

Theorem D4b then defines new coefficients from

\[
 f^\beta_{i,\sigma}(t)
 =\sqrt{k_i}(\beta_\sigma v_i)(t/k_i)
 =\gamma^\beta_{i,\sigma}u+g^\beta_{i,\sigma}.
\]

The middle multiplier vanishes smoothly at both ends of each half-slab, so
zero extension is clamped and the half-line identity applies without a trace
correction.  Multiplication by `beta` changes no radius.  Combining equal
atoms across profiles and the two walls leaves at most the original number
of distinct radii.  Thus `mu_beta`, not the earlier global measure, is the
correct input to the projector-rank inequality.

This organization implements both integration repairs requested by the prior
D4 cross-review: preserve D4a for IMS and rename/reconstruct the localized
measure for the post-saturation step.

## D4b normalization and rate

Let

\[
 a_\sigma=(\varepsilon+q_\sigma)/r,\qquad
 a_0=1/\sqrt8,\qquad H=P(u)=1/8.
\]

For each wall, the minimum of `8a+1/a` is `4 sqrt(2)=sqrt(32)`.
Consequently the exact two-wall decomposition is

\[
 J_\beta(v)-2\sqrt{32}\,\Delta
 =G_H+G_A-8M_\varepsilon.
\]

The candidate's factor `2 sqrt(32)` is therefore correct.  On the printed
support `A <= x <= T-A`,

\[
 M_\varepsilon
 =\varepsilon\sum_\sigma\int \beta^2/r\,dx
 \le 2e^{-T}\int_A^{T-A}e^x\,dx
 \le2e^{-A}=o(1).
\]

Strict strip saturation and nonnegativity then give `G_H=o(1)` and
`G_A=o(1)` separately.

The scalar square and Cauchy--Schwarz yield

\[
 \left\|d-2a_0\beta^2\right\|_1=o(\sqrt\Delta),
 \qquad
 d=\sum_\sigma\beta^2 q_\sigma/r.
\]

The half-line spectral gap gives
`sum E(g^beta)=o(1)` and hence `sum P(g^beta)=o(1)`.  Factoring the
difference of squares only after summing in the direct-sum norm gives

\[
 \|d-d_0\|_1=o(\sqrt\Delta),
 \qquad d_0=H(\mathcal K*\nu_\beta).
\]

The kernel coefficient is exact: if
`t=k_i r=exp(-(x-log k_i))`, then

\[
 \frac{u(t)^2}{t}=\frac12t^3e^{-2t}
 =H\mathcal K(x-\log k_i).
\]

Writing `m0=int d0=H Gamma_beta`, integration gives

\[
 m_0=2a_0\Delta+o(\sqrt\Delta),
 \qquad
 \Gamma_\beta=\frac{2a_0}{H}\Delta+o(\sqrt\Delta)
 =\sqrt{32}\,\Delta+o(\sqrt\Delta).
\]

Thus `Gamma_beta>0` for large `L`.  Dividing by the actual mass `m0`, rather
than only its leading term, proves

\[
 \left\|\mathcal K*\mu_\beta-\beta^2/\Delta\right\|_1
 =o(\Delta^{-1/2}).
\]

Finally `Delta asymp L` and

\[
 \|\beta^2/\Delta-\mathbf1_I/|I|\|_1
 =O(A/\Delta)=o(L^{-1/2})
\]

because the candidate assumes `A=o(sqrt(L))`; in the parent specialization
`A=T^(2/5)` gives `O(L^-3/5)`.  The strict little-o rate is therefore valid.
Merely assuming `A=o(L)` would not suffice, and the candidate does not make
that weaker substitution.

## D5 reconstruction

For

\[
 G(s)=4e^{3s}e^{-2e^s},
\]

the Fourier convention printed in the candidate gives

\[
 \widehat G(\xi)=2^{-1+i\xi}\Gamma(3-i\xi).
\]

Stirling's estimate contributes
`|xi|^(5/2) exp(-pi |xi|/2)`.  The Poisson frequencies are
`2 pi m/h`, with no additional `1/h` factor because the periodization is
`h sum_j G`.  Therefore

\[
 \|\rho_h\|_\infty\le
 C h^{-5/2}e^{-\pi^2/h}.
\]

This confirms both the exponent and polynomial prefactor.

For omitted nodes, `G(s)<=4e^(3s)` at the low end and
`G(s)<=C e^(-3s)` at the high end.  The candidate integrates each positive
term before summing.  The factors `h/(1-e^(-3h))` remain uniformly bounded,
so both the low and high omitted tails have `L1` norm `O(e^-3d)`, with no
factor `|I_d|`.  Their pointwise `O(e^-3d)` bound then controls the square.

Nearest-integer rounding has `|k_j-e^(y_j)|<=1/2` and, because
`y_->=log 2`, relative ratio in `[3/4,5/4]`.  The mean-value bound reduces
the lattice sum to a translate of a fixed `W^{1,1}` function, proving

\[
 |R_h(x)|\le Ce^{-x},
\]

and hence the stated `L1` and `L2` contributions
`O(exp(-(y_-+d)))`.  Combining these errors proves equation (27).

The direct positive-core argument is also valid independently of small
Poisson error.  For `x in I_d`, `[x,x+1]` lies inside the retained grid and
contains at least `floor(1/h)` nodes.  Their nominal arguments lie in
`[1,e]`; rounding moves them by at most `1/(4e)`, so all rounded arguments
lie in `[3/4,3]`.  For `h<=1/2`, their total lattice weight is at least
`1/2`, giving the uniform lower bound

\[
 P_h(e^{-x})\ge\frac12\min_{[3/4,3]}g>0.
\]

With `y_-=T0-W`, `y_+=T+W`, and `d=3W`, the core is exactly
`[T0+2W,T-2W]`, and the integrated error becomes

\[
 Ce^{-9W}+Ce^{-(T_0+2W)}\le Ce^{-9W}+Ce^{-T_0}.
\]

Merging equal rounded radii by adding their weights preserves `P_h`; in the
physical construction this is exactly addition of squared amplitudes and
also preserves the quadratic energy at that radius.

## Relation to the parent theorem

The candidate is a dependency repair, not a standalone proof of the endpoint
count criterion.  It explicitly retains as inputs:

- D4a global stability;
- the compact half-line spectral gap;
- the matched-strip replacement producing strict saturation;
- the improved IMS estimate;
- the full-projector rank inequality; and
- the remaining D1--D3/D6 dependencies of the parent supplement.

Its abstract says it isolates two dependencies, its README says it does not
alter the main theorem proof, and its final claim boundary repeats the omitted
inputs.  Thus it correctly strengthens the evidence for the parent
conditional theorem by proving D4b and D5, without claiming to discharge the
entire inherited ledger or to determine finite-budget optimizer support,
driver number, or exact optimizers.

Optional wording improvement: in the D5 theorem, replace “merged by adding
their weights” with “merged by adding their squared-amplitude weights.”  The
current statement is mathematically correct because the weights in (24) are
already the coefficients of identical positive summands, but the longer
phrase makes the physical realization explicit.

## Build and integrity verification

The frozen manifest passes for all four listed artifacts.  A fresh Tectonic
build, with the frozen PDF creation epoch, reproduces the PDF byte for byte:

`2896de203871f06581fb22b2b9076b22cda46821d61db88669cb5f2be525c34c`.

Without freezing the creation epoch, the rebuilt PDF has different metadata
but identical extracted text, 7 pages, and the same 87,633-byte size.  The
build log contains no warning, error, undefined-reference or overfull-box
diagnostic.

Reproduction commands and output are preserved in `rebuild.txt`.

