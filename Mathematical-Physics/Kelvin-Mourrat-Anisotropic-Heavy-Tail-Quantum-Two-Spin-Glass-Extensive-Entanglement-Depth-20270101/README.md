# Extensive entanglement depth in anisotropic heavy-tailed quantum two-spin glasses

This extends the Gaussian quantum two-spin glass theorem in Jean-Christophe Mourrat, [arXiv:2612.48408v1](https://arxiv.org/html/2612.48408v1), to centered independent pair blocks. Within a pair all nine coefficients may be dependent, and the laws may vary across pairs and system sizes.

Assume the squared Frobenius norms are uniformly integrable and a fixed positive proportion of pairs have covariance bounded below by a positive multiple of the nine-dimensional identity. Then with high probability the maximal energy is separated by an extensive margin from the energies of all product states, and from energies of states whose entangled blocks have size at most a sufficiently small positive fraction of the spins. Sublinear block sizes give only subextensive improvement over product states. The same conclusions hold for minimum energies. Under a uniform directional sub-Gaussian mgf bound, the fixed-gap conclusions have exponentially small failure probabilities and an explicit restricted-block estimate holds.

The proof first constructs a cutoff-uniform improvement on the truncated model, then controls the heavy-tail quantum Hamiltonian directly at the level of its operator norm, using second moments and block-independent Efron–Stein concentration. This avoids any assumption of uniformly bounded tail coupling-matrix norm.

Mourrat's deterministic rotation and block-bound propositions, Bandeira–van Handel's random-matrix inequality, and the neighboring Gaussian large-p work of Al-Ghattas–Gamarnik–Kiani are explicitly credited. The theorem does not cover arbitrary pair dependence, degenerate Heisenberg laws, arbitrary p-spin models, an optimal depth fraction, or a thermodynamic energy limit.

- [Proof manuscript](paper.tex)
- [Verification and scope](VERIFICATION.md)

## Gauge-optimized anisotropy and rank-three exchange

The [companion](gauge-README.md) replaces full nine-dimensional covariance by a uniform double-excitation condition, satisfied already by diagonal rank-three XYZ exchange and symmetric tracefree rank-five exchange. Three is the exact minimum covariance rank for this uniform pairwise criterion, not for entanglement gaps in general. [Proof PDF](gauge-paper.pdf) · [TeX](gauge-paper.tex) · [verification](gauge-VERIFICATION.md).
