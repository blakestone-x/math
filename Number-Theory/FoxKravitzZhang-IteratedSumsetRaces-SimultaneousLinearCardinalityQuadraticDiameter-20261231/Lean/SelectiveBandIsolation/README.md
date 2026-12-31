# Iterated sumset races: exact construction in Lean 4

This formalizes the whole existence and quantitative theorem and sign-pattern corollary in the pinned parent manuscript. The theorem uses Mathlib pointwise additive finite sets and additive repeated sumsets, with repetitions permitted.

* `Gap`: literal positive-gap skeleton and its dilation, exact cardinality by the sum of truncated gaps.
* `Basis`: literal sparse outer basis, quotient/remainder proof that its double sumset fills the interval, cardinal bound, outer-block union and all higher iterated sumset equalities.
* `Bands`: exact outer dilation decomposition, common part disjoint from the varying part, repeated-sumset expansion into summand bands.
* `Isolation`: equality of all common bands, disjointness of the varying one through H, cardinal difference identity and eventual exact equality.
* `Telescope`: integer second differences, weighted telescoping identities, exact gap lists, total multiplicity and diameter difference.
* `Construction`: padded skeletons and explicit size/diameter estimates, full literal construction and sign-pattern theorem.

For every H≥1 and integer sequence m with m(h)=0 for h>H, let M be the sum of |m(h)| for 1≤h≤H. The theorem `source_arbitrary_differences` constructs finite A,B⊂ℕ containing zero, with |hA|−|hB|=m(h) in the window and hA=hB afterward. Both diameters are at most 24(H+1)M+H+7; cardinalities at most 16+7M+6 floor(sqrt(4(H+1)M+1)). These are explicit versions of the manuscript's asymptotic bounds, with harmless additive slack from taking the skeleton diameter at least one and using min(D,floor(sqrt(D))+1) for the sparse basis.

The corollary `source_sign_patterns` covers even the ternary patterns |m(h)|≤1 with diameter at most 24(H+1)H+H+7 and cardinality at most 19H+22. Since both sets contain zero, the maximum-element bound is the diameter bound. No claim is made about optimality of the universal bounds.

The original gap construction, sparse basis and arbitrary-difference existence originate in Fox–Kravitz–Zhang, EJC 33(1) (2026), P1.56. The quantitative improvement derives from selective isolation of the sole varying summand band; all common bands may overlap.

## Reproduce

Use a built Mathlib checkout at commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2` and Lean 4.30.0-rc1.

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script checks source hashes, compiles all source modules into a fresh temporary directory, imports them anew in a separate Lean process, compares complete source/fresh-import axiom reports byte for byte, and accepts only the standard Lean axioms. There are no prebuilt local oleans.
