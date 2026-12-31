# Verification

## Mathematical audit

Two independent nonauthor full mathematical reviews passed the abstract theorem, the sigma-finite multiplier consequence, and the broader Hilbertizable lattice and arbitrary-measure operator corollaries.

The reviews separately checked:

- The approximate spectral-angle construction, including the case where no angle eigenvector exists, and the ordering of finite-word approximation and approximate-eigenvector limits.
- The exact two-dimensional commutator and its rotation angle; no closure assumption on the original group is used.
- Spectral separation with the precise squared threshold and strict high/low spectral endpoints.
- The nested invariant saturation, orthogonal reducing differences, upper/lower comparison and operator-norm convergence of dyadic step sums.
- The central normalization and invariance of the new positive form, and the universal lower bound on every possible unitarizer, yielding exact attainment rather than approximate optimality.
- The lattice extension using principal bands with weak units, bounded simple multiplier approximation, range solidity, closed ideal/band identification, and the reference orthogonal band projection.
- Arbitrary measure enlargement to the full isometry group of the invariant lattice norm, preserving the actual supremum of the operator norms. Measurable multiplier form is asserted only where justified by the source's direct-sum argument.

There is no numerical or proof-assistant component required for these arguments.

## Source and prior art

Primary source: Beata Randrianantoanina, [arXiv:2612.49028v1](https://arxiv.org/abs/2612.49028), direct text at [arXiv HTML](https://arxiv.org/html/2612.49028v1). Theorem 1.4 (lines 86–93) establishes the multiplier weight with quadratic bounds; Remark 6.4 (lines 680–686) gives the condition-number upper estimate K². Lemma 7.1/Theorem 7.2 (lines 692–743) supplies the reference Hilbert norm and invariant form on complex Hilbertizable lattices, including lattices without a weak unit. Corollary 7.3 (lines 744–756) extends existence to arbitrary measure spaces and distinguishes measurable-weight representations. Example 7.4 (lines 757–766) shows why measurable weights cannot be claimed for every arbitrary measure space.

The proof starts from the source's invariant form and adds the exact optimal-constant argument. Classical two-projection structure (Halmos 1969), matrix commutator approximations and general unitarization theory are credited; no priority claim is made for those ingredients. Focused older and recent searches found general quadratic similarity estimates and finite von Neumann algebra unitarization, not an exact per-group K result under the stated phase hypothesis. This does not establish absolute priority.

Not formal proof-assistant certification or external peer review. No claim about arbitrary groups lacking the phase assumption, the real sign-only setting, or the unrestricted Mazur rotations problem.
Root compiled twice and visually inspected all five pages; SHA-256 `8c2e3279f7073d6824ce7520f48b758d302c7cd9afa019d6532465e32343d4e5`. Two distinct mathematical reviewers, root and nonauthor independent reviewer; no numerical check required.
