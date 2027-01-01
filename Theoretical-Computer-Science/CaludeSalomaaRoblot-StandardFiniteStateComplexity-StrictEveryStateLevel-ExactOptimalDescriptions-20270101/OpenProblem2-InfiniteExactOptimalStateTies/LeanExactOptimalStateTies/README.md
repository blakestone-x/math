# Exact one/two-state optimal-description ties for standard finite-state transducers

Formal companion to [Open Problem 2 manuscript](https://github.com/blakestone-x/math/blob/ea7a1d4a5734713d0bded5ebf2331b20d0dcf484/Theoretical-Computer-Science/CaludeSalomaaRoblot-StandardFiniteStateComplexity-StrictEveryStateLevel-ExactOptimalDescriptions-20270101/OpenProblem2-InfiniteExactOptimalStateTies/paper.md), immutable commit ea7a1d4a5734713d0bded5ebf2331b20d0dcf484, Git blob d3cfc25a5c35e5f32151c42edef1355331da8d79, SHA-256 e270ee3abdd6b93ffe977f552193be46bb57f25d5c5ed6d5a3002465ca70d178.

The exact standard description-cost model from [the power manuscript](https://github.com/blakestone-x/math/blob/ea7a1d4a5734713d0bded5ebf2331b20d0dcf484/Theoretical-Computer-Science/CaludeSalomaaRoblot-StandardFiniteStateComplexity-StrictEveryStateLevel-ExactOptimalDescriptions-20270101/PowerConjectureFalse-ExactOneStateOptimalPowers/paper.md) is copied as the unchanged dependency [`Power.lean`](https://github.com/blakestone-x/math/blob/29553b0a3a865c75fcfa81d33449a59ed767b6cb/Theoretical-Computer-Science/CaludeSalomaaRoblot-StandardFiniteStateComplexity-StrictEveryStateLevel-ExactOptimalDescriptions-20270101/PowerConjectureFalse-ExactOneStateOptimalPowers/LeanExactPowerOptimum/Power.lean) (12 prior theorem reports; source SHA-256 9820d7989b949e82a9ae49af70050f2699e29e164e13aab1ca3adae6c33c2d10). It uses a literal finite transition table `Fin (s+1) → Bool → Fin (s+1) × List Bool`, deterministic recursive word output, initial state 0 (source state 1), two transitions per state, every state final with no final output, and exact formula (1) with the binary destination length defined by Nat.log2(label)+1 for positive destination labels.

## Actual theorem

For every natural t, put u=12+5005t, L=88u²+10u−1, M=2L². Define the actual binary word x=0^M1^(M+1) (the formal data uses lists rather than run-length estimates).

- `CSR.Tie.all_tie_cost_lower` proves every table and input that emits x costs at least 8L+15.
- `CSR.Tie.actual_two_descriptions` constructs literal one-state and two-state tables and input words with correct output x and cost exactly 8L+15.
- `CSR.Tie.every_tie_optimum` proves the cost of every shortest description equals 8L+15, and its number of states is either one or two.
- `CSR.Tie.exact_optimal_state_set` proves that a shortest description of x exists with s+1 states if and only if s=0 or s=1, ruling out all other state sizes while attaining both.
- `CSR.Tie.tieWords_strict_in_length` proves the words for increasing t are strictly longer, giving an infinite family.

This is the exact affirmative answer to Calude–Salomaa–Roblot's 2010/2012 standard-encoding Open Problem 2, not an enumeration or asymptotic proxy. The original paper's cost formula is modeled directly; the binary bitstring parser/encoder itself and their wider hierarchy theorems are not formalized here.

## Proof structure

1. All-family CRT arithmetic rules out each of the ten smaller odd-run factored costs using exact finite ZMod nonresidue tests, and constructs the explicit positive equality divisor. No exhaustive search over words or machines.
2. The recursive trace realizes the literal emitted word. The target has a single zero-to-one boundary. Pairwise monotonicity proves there is at most one used mixed-label occurrence, so its entire contribution is bounded by the residual dictionary.
3. Finite maxima of pure zero and pure one labels provide two distinct dominant edges with lengths at least L/23. The exact dictionary partition and pure/mixed trace counts bound the residual length E by 15.
4. Refined step and symbol counts for all remaining edges yield the integral rounding inequality and r≤30; the entire leakage loss is strictly less than 1. The proof uses integer multiplication by L and a square identity, avoiding numerical rounding or division.
5. In an optimum, any nonempty label must occur in the actual computation, because erasing its output otherwise strictly lowers exact cost. If E=0 the run divisibility lower bounds settle the minimum. If E>0, the two dominant labels and a third used label imply a traversed first nonloop departing the initial state. Its destination has at least two binary digits. This supplies the state/destination lower bound directly; no unused-state deletion or reindexing assumption is needed.
6. Well-ordering of natural costs provides a shortest description because the explicit witness exists. Thus the lower bound for an optimum extends to every competing description; the two explicit equality witnesses are shortest.

## Reproduce

Lean 4.30.0-rc1, Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2 and its built dependencies:
```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
The script checks source hashes, builds every source module into fresh temporary outputs, imports all modules in a new Lean invocation and compares every axiom report. There are 78 theorem reports, 66 new for Open Problem 2 and 12 exact prior dependency reports.
