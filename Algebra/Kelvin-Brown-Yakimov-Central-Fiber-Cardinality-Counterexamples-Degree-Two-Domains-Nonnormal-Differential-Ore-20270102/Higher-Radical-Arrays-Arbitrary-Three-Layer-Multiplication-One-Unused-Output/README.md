# Arbitrary three-layer radical multiplication in PI fibers

**A single unused output direction can absorb all kernel relations.**

For a single multiplicity-one Braun trace row, the central-fiber radical may have arbitrarily large off-diagonal primitive Peirce corners. This paper constructs prescribed radical-cube-zero multiplication maps supported on three layers. The central domain itself supplies the flexibility, through private affine-modification denominators.

## Results

- Every joint map from the sum of the middle-layer tensor products into a target corner is simultaneously realizable if it is injective or if its rank is strictly below the target dimension. Thus one unused target direction absorbs arbitrarily many independent kernel relations.
- If the target dimension is at least the full input dimension, a polynomial smooth center suffices.
- Every surjective nonzero fixed-factor multiplication slice is an isomorphism; in particular, a nonzero product into a one-dimensional target forces both contributing source corners to be one-dimensional; this gives an exact classification in the single-target cyclic case.
- For a surjective single-middle multiplication, the dual image must contain a nonzero rank-one tensor. Generic maps with target dimension at most (r−1)(s−1), where r and s are the source dimensions, can fail this criterion.
- The realizing split prime orders transfer to affine PI domains by the previously established exact-fiber domain-transfer theorem.

The centers are not prescribed in advance. The construction does not supply a closed-form classification of general surjective noninjective multiplication, arbitrary multirow higher multiplication, or arbitrary radical multiplication patterns. These are genuine remaining questions.

## Reading and reproduction

- [Paper (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification](VERIFICATION.md)
- [Exact finite-field diagnostic](check.py) and [recorded output](check.json)

Run `python3 check.py` to reproduce the finite-field diagnostic. It is a check of the graded-generator mechanism, not a replacement for the general proof.

The paper passed two independent internal mathematical audits. External review and priority are provisional.
