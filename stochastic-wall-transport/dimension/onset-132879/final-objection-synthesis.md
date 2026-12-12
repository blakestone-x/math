# Synthesis of the two fresh objection reviews

**Date:** 2026-12-12  
**Status:** internal review only; nothing here is externally reviewed.

## Dimension separation at B = 13.2879

The dimension objection review found one material defect in the first
independent verifier: adjacent local Hermite forms used cell-scaled slope
coordinates and were glued without a change to common coordinates. This was
not cosmetic because the rounded mesh has two cell lengths.

The defect is resolved in `dimension-132879/verify.py` by the exact
common-slope congruence before fixed-point rounding. The corrected standalone
program also asserts witness hashes, mesh endpoints and strict monotonicity,
integer types, row sizes, boundary conditions, positive radii, positive saved
scale, subdivision count, and reflected total length. A clean replay certifies

\[
N_2(13.2879)\le1.775608697777
 <1.775608697882\le N_3(13.2879).
\]

The exact generator invocation has now been reconstructed and preserved. It
reproduces both integer JSON files byte for byte on the recorded platform.
The JSON files remain the authoritative self-contained witnesses.

## Degree-five correction endpoint

Two fresh audits, `alternative/degree5-objection-review.md` and
`alternative/degree5-fresh-audit.md`, independently reconstruct the modal
energy, normalization, inner and outer resistance limits, and directed
rational bounds. Both find no reversed inequality, missing positive tail,
factor error, or violated monotonicity condition. The exact certificate proves,
conditional on the companion existence/insertion reduction,

\[
c_*<-2.445.
\]

The certificate's outward-rounded diagnostic is
\(-2.445492758\ldots\); independent symbolic/high-precision evaluation gives
\(-2.4457937219886\ldots\). The latter is diagnostic only.

## Remaining weak links

1. The dimension result is computationally exact but has not been checked in
   a formal proof assistant or by an external referee.
2. The degree-five arithmetic is exact, but the inner-outer limit and
   insertion/existence passage remains inherited from the companion analytic
   argument. Neither audit formalizes that passage in a proof assistant.
3. Reproducing floating optimizer output on a different numerical platform is
   not guaranteed. This is provenance-only: the integer witness verifier has
   no floating-point dependency.
