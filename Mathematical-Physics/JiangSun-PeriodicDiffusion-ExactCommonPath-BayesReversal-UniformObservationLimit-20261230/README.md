# Exact common-path decomposition and Bayes reversal exponents for periodic elliptic diffusions

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

Source: Da-Quan Jiang and Weijian Sun, *Entropy Production and Circulations of Time-periodic Diffusion Processes on Compact Manifolds*, [arXiv:2612.00712v1](https://arxiv.org/html/2612.00712v1), Section 4. The source already proves non-equivalence when reflected diffusion tensors differ, sufficient mutual singularity, and the equivalent-case Girsanov/entropy-production law.

## Results
- For two smooth elliptic diffusions on a compact connected manifold, the exact absolutely continuous component is the restriction to paths on which both covariance tensors coincide at every time; the complementary parts are singular. Includes genuine partial overlap and infinite KL despite nonzero common mass.
- For periodic stationary forward and reverse path laws, a killed interpolated-drift Feynman–Kac transfer yields the exact affinity spectral radius and the optimal Bayes error exponent, even with irregular/reducible covariance coincidence sets.
- Symmetric midpoint gluing gives a universal even-period lower bound of order affinity divided by one plus its negative logarithm. When full path laws have nonzero common mass, the overlap is at least a fixed constant times the affinity divided by the number of periods, uniformly over observation grids.
- The exact exponential testing rate persists through arbitrary simultaneously diverging period counts and uniform samples per period; no relation between refinement and duration is needed, including mutually singular full paths.

Classical time reversal, Girsanov, geometric Markov transfer kernels, fluctuation symmetry and arrow-of-time testing are credited. Vecer (arXiv:2609.09470v1 Prop. 2.2) gives the covariance-coincidence obstruction and a sufficient singularity condition. No generic novelty claim about these tools, no exact prefactor or mesh-rate theorem. Two independent internal mathematical audits; not externally peer reviewed or formally Lean-verified.
