# Batch 17: binary affine circles

November 29, 2026 (America/Chicago).

This continuation completes **one finite classification**, together with two
further field orders in the same family. The main package is
[Sun-affine16](../Sun-affine16/README.md), with a
[five-page proof manuscript](../Sun-affine16/manuscript.pdf).

## Exact result

For every binary linear map $L:\mathbb F_2^4\to\mathbb F_2^4$ and every
constant $t$, there is a circular ordering of all sixteen vectors for which

$$
L(x_i)+t+x_{i+1}
$$

lists all sixteen vectors exactly once **if and only if $L\ne I$**.

This covers all 65,536 binary four-by-four matrices and all sixteen
translations: 1,048,560 of the 1,048,576 affine functions work. The sixteen
exceptions are $x\mapsto x+t$, whose labels necessarily omit $t$.

Over $\mathbb F_{16}$, this classifies every linearized polynomial
$a_0X+a_1X^2+a_2X^4+a_3X^8+t$. In particular, every genuine quadratic
$aX^2+bX+t$ with $a\ne0$ works.

Explicit additional circles for squaring at orders 32 and 64, followed by
the normal-basis identification and coefficient scaling, establish every
pure quadratic at those orders. Combined with the earlier
[mixed-quadratic theorem](../Sun-polynomial-cycles/singular.pdf), this
completes every genuine quadratic over fields of orders **16, 32, and 64**.

## Proof package

The affirmative classification uses 33 representative circles. Every matrix
has an explicit change-of-basis certificate, and applying that change of
basis transports the representative's circle to the actual matrix. The
negative case is the direct identity obstruction.

The package contains all data, two independently implemented exact
checkers, a Lean development with 137 local proof modules, a human proof,
an independent semantic and serialization review, and the complete build
receipts. The
[verification summary](../Sun-affine16/verification-summary.md) distinguishes
the compiled coordinate statements from the human field corollaries.
The source statement and the bounded prior-work search are recorded in
[source_checks.md](../Sun-affine16/source_checks.md).

This result does not classify arbitrary polynomial functions on sixteen
elements, classify all affine maps at orders 32 or 64, or settle the pure
quadratic family over every binary extension. The counts of matrices and
affine functions describe the scope of one theorem; they are not counts
of independently solved open problems.

## Attribution correction and screening

The review located an earlier completed proof of the square-divisibility
criterion in A291897, by the DhruRules project on November 27, 2026. The
earlier Batch 16 proof remains mathematically valid, but its attribution
and status have been corrected in
[commit f9c40a8](https://github.com/blakestone-x/math/commit/f9c40a8f79a971258ed89412cbaf1ac0fadd2f46).
It should be read as an independent formalization of a result with an
earlier located proof, not a first resolution.

The same review excluded the cubic Euler continuation, the esthetic-number
diagonal A377000, the factorial criterion A373725, and an additional
tree-compression line-graph theorem from the new-results count because
earlier proofs were located. The
[screening record](Math_Proofs_Batch17_screening.md) supplies the exact
primary references and records the unfinished fifth-power Franel argument.
