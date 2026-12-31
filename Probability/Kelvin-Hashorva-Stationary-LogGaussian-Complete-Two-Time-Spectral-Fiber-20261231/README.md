# The complete two-time spectral fiber of stationary log-Gaussian particle systems

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact checker](verify.js)

[Hashorva's recent stationary multihomogeneous particle-systems paper](https://arxiv.org/abs/2612.47448v1) shows that two-time particle laws leave a skew covariance ambiguity in dimensions three and above. We characterize exactly which stationary Gaussian alternatives are possible on the real time line, including singular spectra and saturation.

At each positive frequency, the two-time observations determine the real symmetric spectral density R and the imaginary skew density applied to the all-ones vector. The remaining freedom is an arbitrary skew contraction on a residual space determined explicitly by R and that observed vector. This gives an exact necessary-and-sufficient rank criterion for identifiability:

- If the all-ones vector has zero projection after multiplication by the square root of R, the spectral rank must be at most one.
- Otherwise, in the unsaturated case the rank must be at most two.
- In the saturated case the rank may be three.

When the condition fails on a set of positive spectral measure, continuum many distinct stationary systems produce the same full two-time laws. The theorem supplies the entire measurable family, not only an example of nonuniqueness.

The proof combines the source's Gaussian anchor and observation characterization with the stationary-increment spectral representation and a precise positive-semidefinite completion. It does not claim a new general spectral theorem or Schur complement identity, or infer stationarity among arbitrary nonstationary systems from two-time data.

Two independent internal mathematical audits passed; the exact finite checker confirms 4,228 Schur comparisons including singular saturation. External review and publication priority remain provisional.
