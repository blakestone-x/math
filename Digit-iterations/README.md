# Two digit iterations on rational numbers

[Read the paper](paper.pdf). The numerator theorem gives eventual periodicity for every positive pair, with preperiod plus period at most the starting denominator. For the denominator iteration, the paper constructs reduced proper starting fractions with nonterminating quotients at every step and rational limits of every possible positive decimal period. It also gives a finite test for each proposed rational limiting denominator.

The question was posed by Barackouda in July 2020. Earlier work found stationary rational limits from both 1/2 and 1/1. The explicit family in this paper changes the denominator at every step. [Original question](https://math.stackexchange.com/questions/3754342) · [Earlier 1/2 proof](https://github.com/etaubman/open-math-agents/blob/de36ef4f7c6ecab5b6c6b65b6223a7186fbbbbcc/verified/mse-3754342.lean) · [Earlier 1/1 proof](https://github.com/lefttosolve2/open-math-agents/pull/26761) · [Left to Solve record](https://lefttosolve.com/p/mse-3754342).

## Verification

`NumeratorIteration.lean` proves the stated periodicity bound for the integer-prefix recurrence. `DecimalIteration.lean` proves the full trajectory and quotient limit for the proper fraction 16/17 against the published Left to Solve definitions. The manuscript proves the arbitrary-period family and the rational-candidate test. `candidate.py` implements the test with exact integer arithmetic. Run `python3 candidate.py` to reproduce the finite cross-checks.

Both Lean files were checked with Lean and Mathlib v4.33.1. To reproduce the checks with a prepared Mathlib checkout on that version, run these commands from the folder containing this README. Set `mathlib_dir` to the absolute path of the checkout with its dependency cache installed.

```sh
mathlib_dir=/path/to/mathlib4
proof_dir=$(pwd)
build_dir=$(mktemp -d)
mkdir -p "$build_dir/OMAStatements"
cp NumeratorIteration.lean DecimalIteration.lean "$build_dir"
curl -fsSL https://raw.githubusercontent.com/lefttosolve2/open-math-agents/98fb5989fec4e0ee5324afd01d7d0d43ab44edeb/statements/mse-3754342.lean -o "$build_dir/OMAStatements/S_mse_3754342.lean"
cd "$mathlib_dir"
export LEAN_PATH="$build_dir:$(lake env printenv LEAN_PATH)"
lean_bin=$(lake env which lean)
cd "$build_dir"
"$lean_bin" -o OMAStatements/S_mse_3754342.olean OMAStatements/S_mse_3754342.lean
"$lean_bin" -o DecimalIteration.olean DecimalIteration.lean
"$lean_bin" -o NumeratorIteration.olean NumeratorIteration.lean
cat > Audit.lean <<'LEAN'
import DecimalIteration
import NumeratorIteration
#print axioms DecimalIteration.denominator_closed
#print axioms DecimalIteration.rational_limit
#print axioms DecimalIteration.numerator_periodic
LEAN
"$lean_bin" Audit.lean
cd "$proof_dir"
```

The imported problem statement contains the site's original proof placeholder. All three audited theorems depend only on `propext`, `Classical.choice`, and `Quot.sound`. The paper compiles with two runs of `pdflatex paper.tex` in this directory.
