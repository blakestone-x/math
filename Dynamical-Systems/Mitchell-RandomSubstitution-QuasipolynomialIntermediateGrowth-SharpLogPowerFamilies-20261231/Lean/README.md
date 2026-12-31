# Lean: exact logarithmic-power growth for the Mitchell random-substitution family

Source Andrew Mitchell, *On word complexity and topological entropy of random substitution subshifts*, arXiv:2305.04817v2 §5. The parent manuscript's mathematical freeze is included unchanged. This packet formalizes the entire displayed logarithmic-power asymptotic for the explicit dimension-zero intermediate family, rather than just the substitution count recurrence.

## Exact source statement

For every k≥2, r≥2, a set S of s≥2 distinct allowed positions in {0,...,k−1}, and positive multipliers t_i≤k−1, define the exact source constant-length substitution on alphabet {0,1,...,r,r+1}, corresponding to c,a_1,...,a_r,d. The formal parameter function t can be defined arbitrarily within the same bounds outside the used indices 2,...,r.

**`Mitchell.mitchell_exact_quasipolynomial`** proves the source asymptotic as an explicit all-large-n inequality: the coefficient

    A = (log s) (∏_{i=2}^r t_i) / (r! (log k)^r)

is strictly positive, and there is D>0 such that for every integer n≥k^r,

    |log p_X(n) - A (log n)^r| ≤ D (log n)^(r−1).

Here p_X(n) is the actual cardinality of the distinct length-n words appearing in a bi-infinite point x of X. A point is in X precisely when each finite integer-coordinate window is a factor of an inflation word rooted in the specified finite alphabet. No finite language proxy or assumption that all inflated words are legal is used.

## Proof structure

* `Words.lean` uses finite sets of lists and independent per-letter concatenation choices to define the literal substitution and its iterates. Equal-length block concatenation is provably injective and cardinalities multiply exactly.
* `Counts.lean` proves N_m(a_1)=s^m by the unique active letter's block position, and N_m(a_i)=s^((∏_{j=2}^i t_j) choose(m,i)) by the Pascal recurrence. This is the actual cardinality of the finite set of distinct words, not the number of derivations.
* `ActualLanguage.lean` constructs actual bi-infinite points containing every a_r inflation word. A nested prefix extension tower exists because each a_r production starts with a_r; negative coordinates are c, and each finite window is witnessed inside a sufficiently long d-inflation with the requisite leading c context. Thus every counted a_r word is legal in X.
* `Composition.lean` proves exact arbitrary-depth substitution composition and that every positive-depth ancestor word has no d and at most one a_r. `Complexity.lean` defines the exact finite set of actual words, proves the lower count and monotonicity in n.
* `Upper.lean` performs the finite two-block count at lengths k^m, sufficient for general lengths by monotonicity. A window intersects at most two consecutive equal-length level-m blocks; they cannot both have source a_r. The count includes the l=m inflation case, including d.
* `Quantitative.lean` bounds low-letter word counts and proves explicit real-log inequalities at k^m. `Leading.lean` uses the enclosing powers k^m≤n≤k^(m+1), exact binomial factorial bounds and the finite power-gap inequality to obtain the exact asymptotic error. `SourceTheorem.lean` verifies the product formula and positive coefficient.

No broader all-rules spectral-radius classification is claimed. The source's intermediate-growth, zero-entropy, and entropy-dimension-zero statements are mathematical consequences of the proven positive-coefficient all-large-n error estimate, but are not separately formalized as limit theorems here.

## Reproduction

Pinned Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with Mathlib import dependencies built. The script verifies source hashes, builds nine proof modules in a fresh temporary directory, compares all source axiom reports to a separate fresh import, and rejects warnings/errors and nonstandard axioms. No compiled outputs are included.
