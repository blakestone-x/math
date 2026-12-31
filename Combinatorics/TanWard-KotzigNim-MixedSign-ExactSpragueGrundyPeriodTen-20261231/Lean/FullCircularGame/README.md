# Mixed-sign Kotzig Nim: exact period-ten Grundy values, in Lean

## Exact theorem

`Kotzig.source_period_ten (n : ℕ) (hn : 3 ≤ n)` proves
`Kotzig.initial n = Kotzig.grundyTable n`, where the ten values by
`n % 10` are **1, 1, 2, 0, 1, 2, 1, 0, 0, 2**.
This is the original circular geography game, not a table-only surrogate:
the token is at vertex 0, the initially unvisited vertices are
`(Finset.range n).erase 0`, and each move consumes its destination.
The two successor maps are `(v+1)%n` and `(v+n-2)%n`.
The well-founded `value` recursion uses the cardinality of the unvisited
set; `mex_characterization` proves the minimum-excluded-value condition,
including when the two destinations coincide. The exact normal-play
winning/losing predicate is independently defined by its legal moves;
`winning_iff` relates it to the Grundy value.
`source_second_player_wins_iff` proves that the starting position is
losing precisely at residues 3, 7, 8.

## Proof architecture

- `Game.lean`: literal directed geography, mex and unreachable-region
  trimming (retained subgraph preserves the actual game value).
- `Chains.lean`: exact forward and backward forced chain values.
- `Intervals.lean`: actual circular subsets realizing the interval
  with portal states, including all base cases, right-hole reversal,
  and justification for discarding the unreachable old hole.
- `Table.lean`: the exact interval tables by strong recursive induction;
  the exceptional positive even portal length at B_1 is handled explicitly.
- `Circle.lean`: literal first +1 and -2 branches, exact reverse/continue
  state equations, and starting value as the mex of the two actual options.
- `Result.lean`: all-n period-ten theorem: four prefix mex compositions
  suffice for n≥11; n=3..10 via the kernel-reduced primitive-recursive fuel
  evaluator proved equal to the original game. No native evaluation axiom
  or proof assumption.

The main theorem and its losing-residue characterization are formalized.
The manuscript's additional board relabellings for the three Tan–Ward
conjectures and conditional corollary, and its list of first winning
moves, are not separately formalized in this directory.

## Source and reproduction

Byte-identical manuscript: `source-manuscript.tex`, repository path
`Combinatorics/TanWard-KotzigNim-MixedSign-ExactSpragueGrundyPeriodTen-20261231/manuscript.tex`,
commit `4b246b318`, blob `3d154cd0f191284df7383adf423c7dd677b47d8d`;
SHA-256 `78012322b7d79944243b866db8f7e66680ebcccd99483a7b84de7f269d4f8dbb`.
See the manuscript for the Tan–Ward (2014), Arun (2025) and Liang (2026)
citations. This formalization makes no independent priority claim.

Use Lean 4.30.0-rc1 and Mathlib commit
`a090f46da78e9af11fee348cd7ee47bf8dd219d2` with built dependencies.
Set `LEAN_BIN` and `MATHLIB_ROOT`, then run `bash build.sh`.
The build checks the source hashes and recompiles every module in a fresh
temporary directory, imports every theorem separately from source proofs,
compares the axiom reports, and rejects anything outside the standard
axiom whitelist.
