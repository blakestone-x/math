# Berlinkov–Ferens–Szykula Problem 9: finite preimage dichotomy, checked mathematical kernels

Source: arXiv:1704.08233v4 (Problem 9). The accompanying mathematical manuscript additionally invokes the prior sink-hardness theorem and binary coding theorem for computational complexity. This Lean package checks the actual finite automata constructions and both mathematical decision equivalences, not the complexity classes PSPACE or P themselves.

## Files and provenance

Preserve the exact checked bytes under these filenames:

| File | Bytes | SHA-256 |
|---|---:|---|
| DoubleStar.lean | 24829 | 523c2e08cfcbd49d0b5a7ee6cf0b952d31093a01c2fce151b0f8274fbb36441a |
| WeightedTransversal.lean | 36184 | cc646a04db5ec96bfe5faac9b7680294a26c55f9adced5d98b9b18af3afbc375 |
| Check.lean | 9009 | b439b3dfb0b2cdc5f0057d4523bbfe80802d9d765781f3192d71b99f77b2c1bf |
| build.sh | 1653 | 96ff07ec03577bf8203174a8fcec4d836d70874cf8d5cdb7b5436b6676d5169d |

The 46 declarations of the preceding DoubleStar module are unchanged. The second module adds 54 declarations, for 100 distinct explicitly checked declarations. The independent replay of the exact integrated package completed successfully (EXIT0), with 200 axiom reports across the modules and importer; no warnings, admissions, or nonstandard axioms. Independent replay log SHA-256: e24bd722eddcf36257dc8fe11189edb204e5798f9583c5bbca7abdf9bde3be47. This is an independent local pinned-dependency build, not a public CI claim.

## Actual formal statement boundaries

DoubleStar establishes the deterministic guard reduction from an input sink automaton with a two-element omitted set to a strongly connected automaton with any fixed complement size k≥3, subject to the explicit input size condition. The argument uses actual finite state-transition functions, words and preimage counts. It proves both directions, rules out spurious witnesses involving special letters, and checks the binary layered codec, preimage equality and strong connectivity. The final theorem is `exact_binary_extensibility_reduction`.

WeightedTransversal proves the polynomial-side mathematical theorem for arbitrary finite strongly connected DFAs. It works with actual finite images and preimages of words. Every suffix is injective on minimum-rank representatives; a suitable word power is idempotent and has the same image. A word achieving preimage cardinality ≤1 can be replaced by one with a minimum-rank idempotent prefix. This uses a separate checked argument for an unavoidable singleton and its noncompressibility with any other state.

The weighted tuple automaton uses ordered z-tuples of actual states and immutable Boolean flags recording whether their minimum-rank fibers are of size one or greater than one, where z is the number of relevant image classes. The initial tuples are injective selections of actual representatives. The acceptance predicate requires class coverage and a total truncated weight ≤1. Actual preimage cardinality equals the untruncated weighted sum, and truncation at 2 preserves the test. Both implications are proved with explicit finite selections. The exact state count is n^z 2^z, at most 4 n² when the omitted set has size at most 2 and n≥1. A finite deterministic path-shortening theorem proves a witness suffix has length strictly below 4 n².

The prefix-power bound is also proved, using actual finite permutations and the cycle length of a chosen representative, not the potentially much larger permutation order. A pair automaton yields a short merging word of length less than n². Iterated rank descent yields a minimum-rank word of length at most n³. Replacing the idempotent prefix by a bounded power preserves the existence of a witness, giving the checked original-word bound n⁴+4n².

Key final statements:

* `exact_two_complement_decision`: original strict extensibility condition iff actual weighted tuple reachability with suffix length <4n².
* `exact_two_complement_polynomial_witness`: an original witness word of length ≤n⁴+4n² exists whenever the extensibility condition holds.
* `singleton_avoidability_compressible`, `singleton_decision`: the source's prior singleton avoidance/compressibility equivalence and a pair-merging witness of length <n² (not the latter bound on the singleton avoiding word itself).

No executable BFS implementation, polynomial machine-time/space analysis, PSPACE-completeness formalization, or independent novelty proof is asserted here. The source's prior complexity results and the implementation complexity of the finite reachability procedure remain in the mathematical manuscript.

## Reproduce

Use Lean 4.30.0-rc1, commit `714601baf118066cbf3f282361339c6d06665b2a`, and Mathlib at `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. All transitive package SHAs are validated by build.sh. The dependency directory is a Lake packages directory with the pinned checkout of mathlib itself exposed as a child named mathlib, and prebuilt .olean dependencies. Run, with the four files in one directory:

```sh
LEAN_BIN=/path/to/lean DOUBLE_STAR_DEPS=/path/to/pinned/.lake/packages bash build.sh
```

The wrapper verifies all pins, copies exact sources to a fresh temporary directory, creates separate objects in dependency order, independently imports both and checks the theorem signatures and axioms. The dependencies must already be built or populated with a matching Mathlib cache. No native_decide, sorry, admit, or custom axioms are used.

Author's subsequent fresh integrated replay also passed (EXIT0, 200 reports, 100 distinct): 65 declarations use propext, Classical.choice, Quot.sound; 13 use propext and Quot.sound; 10 use propext alone; 1 uses Quot.sound alone; 11 are axiom-free. No warnings, errors or admission markers. Author log SHA-256: 857c4963b83640e94085958449f58a36cb94923a2805168bb5b1592bef9af1df.
