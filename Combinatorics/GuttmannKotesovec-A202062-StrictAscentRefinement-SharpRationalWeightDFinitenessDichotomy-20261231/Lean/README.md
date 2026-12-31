# Lean: exact primitive-block and mode-shift bridge for A202062

Parent manuscript: *The strict-ascent refinement of 201-avoiding ascent sequences is not D-finite*, published f7c5668f. The mathematical freeze is included unchanged. This packet formalizes the complete combinatorial block model and its independent labeled mode-shift inventory, the Section 1–2 bridge, not the separate equal-run compression generating-function identity or the subsequent analytic cone theorem, cyclotomic irrationality, or G-function non-D-finiteness conclusion.

## Literal source words

The actual reverse-chronological words, ascent rule, strict ascent count, 201 avoidance, and legal lower letters come from the repository's earlier `201-avoiding-ascent-sequences/CountingTree.lean` at f7c5668f. The original is included byte-for-byte as UPSTREAM-CountingTree.lean.txt, Git blob c5405f8226172e48878d44cfbce16e236b1791e1. COMPATIBILITY.patch documents only Lean 4.24→4.30 proof-tactic and List.Sublist constructor adaptations. The old propositions and definitions are unchanged; the build also checks the earlier actual enumeration and avoidance equivalence, not its entire algebraic length recurrence.

`Primitive` means no equal adjacent letters. `blocks_iff` proves exactly that a nonempty valid primitive word has k ascent/descents blocks iff its genuine strict-ascent count is k; `cut_unique` proves the terminal ascent-followed-by-descents cut is unique, so backward recursive decomposition is deterministic. The first block is exactly 01 or 010 in chronological notation, with transformed states (1,0) and (0,1).

## Actual weighted multiplicities

After a valid primitive ascent to a high letter, a literal valid primitive run of subsequent strict descents is exactly an increasing sublist of the original sorted legal-below list in reverse chronological notation. This is proved in `descentBlock_iff_sublist`, including both directions of actual word admissibility. The legal lower list then truncates at the last chosen letter.

For each valid final rank i+1, let D be the size of the original lower list minus (i+1). `descentWords_iff` identifies an explicit list of complete literal ending words with precisely all ways to obtain that final cardinality using r+1 descents. Its duplicate-freeness and exact count are proved:

    length(descentWords u i r) = choose(D,r).

The index r here is one less than the total number of descents, so each such block has additional length r+2 including its ascent. `descent_weight` proves the exact finite polynomial evaluation:

    sum_{r=0}^D choose(D,r) x^(r+2) = x²(1+x)^D.

The high ending block has no descents, hence one appended ascent of length weight x. `ascent_append_iff` also proves exactly which literal ascent letters are admissible, and `ascent_state` verifies their actual cardinality/strict-ascent/peak changes.

## Exact independent mode shift

Write A=|legalBelow|-1, S=rises+1-peak-1, h=1 if high else 0. Both coordinates are nonnegative after the first ascent. The literal block transition has integer j,D, with h≤j≤S+1, 0≤D≤A+j, D=0 if h'=1, and A'=A+j-D, S'=S+1-j. `literal_block_local` and `literal_block_realize` prove necessity and realization of every such permitted transition in actual words.

For Z=(A+h,S+1-h), g=j-h, the exact equivalence `mode_shift_iff` gives the independent label constraints g,D≥0 and D=0 if new mode h'=1, and increments

    ΔZ=(g+h'-D,1-g-h').

The only remaining state restrictions are Z_1≥h, Z_2≥1-h for each endpoint. `actual_shifted_transition_iff` directly connects these signed integer conditions to actual literal valid primitive block extensions, in both directions. This is the combinatorial input to the parent manuscript's tilted-walk argument. No tilt probabilities, cone exponent, irrationality, or analytic D-finiteness claim is formalized here.

## Reproduce

Lean 4.30.0-rc1 with Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. The script checks source hashes, compiles six modules in a new temporary directory, verifies source theorem axiom reports against a separate fresh import, and rejects warnings/errors and nonstandard axioms. No compiled outputs are included.
