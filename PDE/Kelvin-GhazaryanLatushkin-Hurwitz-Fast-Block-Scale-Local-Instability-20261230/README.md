# Scale-local Hurwitz damping and singular-scale instability

This note extends the stronger fast-block Hermitian damping hypothesis in [Ghazaryan–Latushkin, Uniform High-Frequency Spectral Bounds for Singularly Perturbed Block Operators](https://arxiv.org/abs/2612.45459v1), Theorem 4.

- A bounded uniformly Hurwitz fast matrix field has a uniform exponentially decaying fast semigroup if its essential spatial oscillation is small at a sufficiently large multiple of the combined transport–diffusion scale `sqrt(epsilon*delta)+delta*|c1|`. This implies a uniform right-half-plane spectral enclosure and a uniform exponential growth bound for the coupled operator, including zero fast diffusion.
- Pointwise Hurwitz stability alone does not suffice: smooth periodic two-component fields with both instantaneous eigenvalues exactly −1 can have positive full-line spectral values proportional to 1/delta, in both pure transport and pure diffusion.
- In each regime this failure can also be realized by one fixed bounded smooth coefficient along any prescribed sequence delta_j→0, by arranging arbitrarily long blocks of repeating spatial scales.

The slow resolvent and Schur method are credited to Ghazaryan–Latushkin; matrix Lyapunov metrics, slowly varying stability and switched instability are classical. The note is an extension of the source's assumptions, not a counterexample to its valid theorem, nor a claim of full-system stability or an optimal numerical oscillation threshold.

The manuscript contains a complete analytical proof, independently reviewed twice. No numerical or formal-proof claim is made. Compile using standard LaTeX (two runs for cross-references).
