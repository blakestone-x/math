# Exact boundary-trace growth and arithmetic stability for implicit midpoint Stokes

**Source:** Płociniczak, [arXiv:2612.42309v1](https://arxiv.org/html/2612.42309v1), Section 8 asks how the long-time endpoint gradient instability depends on the boundary trace and geometry, and raises the issue of variable time steps. The paper proves a precise answer for linear Stokes.

- **Alternating load:** in any smooth bounded connected domain, dimension at least two, for solenoidal tangential \(g\in H^1\) the exact gradient asymptotic is
  \[
  \lim_{n\to\infty}n^{-1/2}\|u_n\|_V^2
  =\frac{\tau^{3/2}}{\sqrt\nu}\frac{2-\sqrt2}{\sqrt\pi}
                    \|\gamma g\|^2.
  \]
  Boundedness holds exactly when the tangential trace is zero.
- **Near-alternating frequency:** the steady amplitude has norm comparable to \(|1+e^{i\omega}|^{-1/4}\) for nonzero trace, with the exact leading constant proved.
- **Arithmetic classification:** for nonzero trace, every smooth scalar periodic modulation is stable at a fixed step-to-period ratio iff the ratio is rational with odd denominator or irrational with a polynomial lower bound on the distance of its integer multiples from half-frequency. Irrational ratios failing this condition admit a fixed smooth periodic forcing with unbounded gradients despite no exactly resonant harmonic.
- **Periodic variable steps:** the exact law replaces the fixed step with the harmonic mean and the spatial force with the signed alternating average of the periodically sampled loads. Odd common period is stable; even common period is bounded iff that profile has zero trace, when the profile is \(H^1\).

**Nonperiodic variable steps:** for steps bounded above and away from zero with a convergent inverse-step mean, the same exact law holds if uniformly bounded \(H^1\) vector loads have a strongly convergent signed \(H^1\) Cesàro mean. A scalar signed mean times a fixed \(H^1\) profile is included. Zero leading coefficient in a nonperiodic sequence does not imply uniform boundedness.

The theorem uses the previously published [sharp Dirichlet Stokes resolvent trace law](https://github.com/blakestone-x/math/blob/1e72b997c9691192b6568fe28b91a6c6a2b20b50/Mathematical-Physics/Kelvin-Goodair-No-Slip-Higher-Dimensions-Matrix-Infinite-Codimension-Planar-Topology-20270101/Sharp-Stokes-Spectral-Boundary-Trace-Logarithmic-Noise-Divergence/paper.tex) as an exact dependency. The source's Proposition 4.9, Remark 4.12, and earlier harmonic and alternating-mean analysis are credited explicitly; the new scope is arbitrary smooth geometry, exact individual-field susceptibility, universal smooth-forcing arithmetic classification, and periodic varying steps.

This is a linear Dirichlet Stokes theorem at fixed positive viscosity and step size(s), not a theorem on general nonlinear Navier–Stokes, nonperiodic variable steps without the stated Cesàro hypotheses, or uniform small-step limits. All assertions were checked by multiple independent mathematical reviews; no external referee acceptance is claimed.

