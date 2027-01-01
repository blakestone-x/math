# Diagonal-angle rigidity

Formalizes the complete diagonal rational-angle case of Section 3.1 of the [parent manuscript](https://github.com/blakestone-x/math/blob/ce64aa2eaa84e385bd34f45185ff89cb86ac28d4/Geometry/LiuHui-OrthoschemeScissorsCongruence-FullRealClassification-RankTwoAnalyticCriticalRootObstruction-20270101/paper.md).

The literal theorem `actual_diagonal_angle_rationality` states that if a positive real right orthoscheme has zero Dehn tensor and diagonal angle a rational multiple of pi, then both remaining acute angles are rational multiples of pi.

The proof uses the exact two-term rational relation, the positive real Mobius disk identity on doubled phases, a common undoubled phase parameter, and a new explicit monic Laurent equation with integral coefficients. The latter eliminates the need for finite-place valuation existence in this diagonal-angle argument. Kronecker in Mathlib completes the proof. This does not claim the edge-angle part of Theorem A or the rational-angle classification is proved by this package.

Run `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh` (Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2). The exact previous four source packages are verified and rebuilt. All nine new source reports are compared to separate fresh-import reports.
