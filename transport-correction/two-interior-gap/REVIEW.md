# Independent review record

**13 December 2026 · internal review only**

## Primary directed certificate

The primary implementation assembles every endpoint matrix over exact
rationals and then applies an outward-rounded Decimal block-Schur/LDL
recurrence at 300 digits. All 48 endpoints of the 24-cell cover passed. The
largest propagated interval width was `1e-281`; at the final endpoint it was
`1e-284`.

The global minimum determinant lower endpoint was
`3.5255099973577132e13` at `t=280`. At `t=657` it was
`1.23518914709766896e17`.

## Fresh clean-room reconstruction

A separately written explicit `2 x 2` Schur recurrence, using 100-digit
`mpmath`, replayed all 24 parameter cells and all 48 endpoint matrices. It
independently reconstructed the exact negative/nonnegative/crossing branch
census, wall signs, low cutoff and high-tail synthesis. This floating replay
is implementation-diversity evidence; the primary outward-rounded recurrence
is the rigorous numerical decision.

The clean-room implementation also summed the 65,536 correction bands in
forward order. It exactly matched the reverse-order common-denominator total
`41517578042670183505794` and the endpoint `c_*>-2.529060670`.

## Hostile audit

The adversarial audit verified the source pins, exact 24-cell branch census,
Loewner transfer direction, wall factors, range junctions, tail matrix,
fixed rank-one normalization and correction factor. A distinct outward-
rounded 300-digit recurrence replayed the advertised global-minimum cell and
the terminal 24,000-cell case, reproducing strictly positive determinant
lower bounds at `t=280` and `t=657`. No counterexample survived.

## Weakest remaining links

The finite arithmetic is not the whole theorem. The certificate imports:

1. the optimizer-shape and potential-envelope boxes;
2. the residual square completion and shared local budget;
3. the projected-low, collar, averaged-operator and joint-boundary lemmas;
4. the universal Hermite-complementarity/Loewner continuum lemma;
5. the Hardy--Rellich density passage for the singular wall potential.

The decimal correction endpoint additionally imports correction-limit
existence and physical identification, including the common-cut trace,
denominator-floor, uniform-tail and insertion steps. These implications have
been internally audited in earlier packages, but external specialist review
and formal verification remain pending.

The initial failures on wide cells and meshes below 24,000 were certified-
lower-bound resolution losses, not upper witnesses against the theorem. They
were resolved by narrower parameter cells and increased spatial resolution.

