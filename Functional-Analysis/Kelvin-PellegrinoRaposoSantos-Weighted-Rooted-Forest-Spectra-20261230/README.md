# Spectral disks for weighted rooted-forest shifts on solid quasi-Banach sequence lattices

**Status:** Complete analytical proof, independently reconstructed by two reviewers. No external peer-review or formal-proof claim.

## Result

Let $E$ be a complex solid quasi-Banach sequence lattice on a nonempty finite or countable rooted forest, containing every finitely supported vector. For any choice of complex weights (including zeros), every bounded weighted forward or backward shift $T$, taken separately, satisfies

$
\sigma(T)=\{z\in\mathbb C:|z|\leq R_T\},\qquad
R_T=\lim_{n\to\infty}\|T^n\|^{1/n}.
$

No Fatou property, order continuity, dense finite-support assumption, or local convexity is needed. Arbitrary countable branching and leaves are allowed. For a backward shift with nonnegative weights, a positive λ is an eigenvalue exactly when some nonzero nonnegative $w\in E$ satisfies $Bw\geq\lambda w$. The backward point spectrum is therefore a centered disk (possibly open at its outer boundary); the forward shift has no nonzero eigenvalues.

The main proof constructs a nonnegative eigenvector from a positive subsolution by allocating mass among descendants, then extending it along the finite ancestor chain. This gives positivity of any existing positive-real backward resolvent. The forward resolvent is positive by root recursion. Positivity bounds powers of the operator, placing the entire disk in its spectrum.

## Prior work and scope

- [Pellegrino–Raposo–Santos, arXiv:2612.00304v1](https://arxiv.org/abs/2612.00304v1), Theorem 1, already resolves Pietsch's 2023 question for the unweighted backward shift on shift-monotone sequence ideals. Its positivity mechanism is the antecedent of our proof.
- [Pietsch 2023](https://doi.org/10.1007/s00020-023-02726-7) poses that question; Pietsch 2018 proved the corresponding forward theorem.
- [Chavan–Trivedi](https://arxiv.org/abs/1510.03075v2), Theorem 5.1(ii), explicitly proves disk spectrum in the left-invertible finite-branching-index Hilbert case. Classical Hilbert rooted-shift disk results follow from analyticity and circularity. [Jabłoński–Jung–Stochel](https://arxiv.org/abs/0911.3821) developed the directed-tree shift framework.
- [Grosse-Erdmann–Papathanasiou](https://arxiv.org/abs/2303.03980) and [Azevedo–Costa–Pinto](https://arxiv.org/abs/2611.10053v1) study dynamics of backward tree shifts on sequence spaces.

The claimed extension is the simultaneous generality of arbitrary solid quasi-Banach lattices and arbitrary bounded weighted rooted-forest shifts, together with the positive-subsolution criterion. We do not claim to re-solve Pietsch's question, to classify essential or approximate-point spectra, or to cover arbitrary unrooted graphs. The bilateral unit-weight shift on $\ell^2(\mathbb Z)$ shows why rootedness cannot simply be removed.

## Files

- `manuscript.tex` — standalone proof and references.
- `VERIFICATION.md` — review details and limits of verification.

The mathematical proof does not depend on numerical experiments.

- `manuscript.pdf` — compiled proof.

