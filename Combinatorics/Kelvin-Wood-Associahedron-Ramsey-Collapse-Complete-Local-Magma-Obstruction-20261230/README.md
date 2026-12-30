# Exact local-state boundary for associahedron colorings

**Status:** independently audited mathematical/computational proof; external review and priority provisional.

[Three-page proof](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](AUDIT.md) · [Actual exact results](exact-results.txt)

A Ramsey reduction collapses arbitrary position-dependent binary tables and arbitrary leaf labels to a single finite magma with constant leaves for arbitrarily large orders. Every three-state magma has an equal-root rotation odd cycle by nine leaves (all 19,683 tables checked exactly); four states plus one bit are therefore necessary even for positional schemes, and Wood's four-state construction is a matching upper bound. Every four-state magma has an equal-root edge by seven leaves, giving all eight realized pairs across orders in every valid uniform four-state scheme. For Wood's specific affine operation, all eight pairs occur at every order ≥18 even with arbitrary fixed leaf labels.

This is a local recursive label-plus-bit obstruction, **not an ordinary associahedron chromatic-number lower bound**. [Wood's source, §2–3](https://arxiv.org/abs/2611.19659v1) gives the affine upper construction and fixed-quasigroup lower argument. Those are credited.

Run with Node.js: check_three_state.js, check_three_state_independent.js, check_four_state.js, check_four_state_independent.js, check_affine_saturation.js. Two independent exact adjacency constructions and distinct search orders are included. Build with pdflatex twice.
