# Exact optimal powers in literal standard finite-state transducers

Companion to Section 2 of [the source manuscript](https://github.com/blakestone-x/math/blob/ea7a1d4a5734713d0bded5ebf2331b20d0dcf484/Theoretical-Computer-Science/CaludeSalomaaRoblot-StandardFiniteStateComplexity-StrictEveryStateLevel-ExactOptimalDescriptions-20270101/PowerConjectureFalse-ExactOneStateOptimalPowers/paper.md). Immutable commit ea7a1d4a5734713d0bded5ebf2331b20d0dcf484, Git blob 0f337c8acdbae079973725c78ee7751b62be4ec7, SHA-256 4fcd296ae0b38e33f04b5a4df2ae456d848d08dc7bb4751feb17b01bf991056d.

## Actual exact theorem

The original encoding's description-cost formula (1) is modeled literally: a machine with s+1 states has a finite table of two transitions per state, with labels that are binary words, arbitrary destination, and no final output. Start state is 0 (source state 1), all states final. Nonloop destination labels are shifted to positive integers and their binary lengths are Nat.log2(label)+1. The cost is exactly four bits per state, twice the total transition output length, twice the nonloop destination binary length, and input length.

For every binary word w and natural q, let n be its length and target be the concatenation of 2*n*q² copies of w. `CSR.exact_power_optimum` constructs an actual one-state transducer whose 0 loop outputs q copies of w and whose 1 loop is empty, with input consisting of 2*n*q zeros. Its output is literally the target word, its exact cost is 4+4*n*q, and every other table/input generating that same word has cost at least this. `CSR.every_power_optimum_one_state` proves every optimum has exactly one state and the same exact cost. This includes the nonempty w and positive q case in the manuscript, as well as the degenerate empty target.

The lower proof uses total dictionary length A rather than maximal transition label length. Induction on the actual transducer recursion gives output.length ≤ input.length*A. The target has length 2*(n*q)²; a square inequality proves 2*A+input.length≥4*n*q, and state overhead then gives a strict excess for any multi-state machine. No brute-force search or finite extrapolation is used.

The source Calude–Salomaa–Roblot 2010 Conjecture 6.1 / 2012 Conjecture 11 is disproved in the manuscript by combining this theorem with the source authors' existing hierarchy theorem. This companion does not itself formalize that hierarchy theorem, the source encoding parse algorithm, or the distinct Open Problem 2 tie construction; only the exact cost formula and self-contained Section 2 theorem above.

## Reproduce

Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built dependencies:
```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
The script builds fresh output, independently imports the module, verifies the exact source hashes and matches all theorem-axiom reports.
