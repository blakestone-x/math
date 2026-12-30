# Lean verification: Maubach nested monomial square forms and finite universality tests

This package formalizes the explicit negative solution to Stefan Maubach, *Universality of monomial square forms*, arXiv:2611.03057v1, Problem 9. The actual witness family consists of the nested squarefree nonconstant monomials

    F_k(x_1,...,x_k) = x_1² + (x_1x_2)² + ... + (x_1...x_k)².

The literal integer evaluation of the nonempty prefix products is checked in `intValue_literal_monomial_squares`. The squarefree supports are the finite initial variable sets `range (i+1)` for i<k; `nestedSupports_card`, `nestedSupports_nonconstant` and `nestedSupports_variable_bound` prove k distinct nonempty supports and that every support uses only these k variables. Thus this is an actual source-form family, not an unrelated recurrence. The representation predicate is explicitly about integer inputs of length k. Natural input reduction via absolute values is proved, not assumed.

## Exact checked results

* The literal recurrence `F_k=x_1²(1+F_{k−1})` is proved equivalent to the prefix-square evaluation. Padding zeros preserves values; first positive n≤k are represented uniquely only as an existence claim (not a uniqueness theorem).
* `repr_exponential` proves by induction that every 0≤n<4^j has a natural representation with at most 4j−1 slots (j≥1). The constructive step uses n mod 4 copies of 1 followed by 2 and the residual n/4−1. `represents_exponential_floor` derives the bound for arbitrary k≥3.
* Actual finite tuple enumeration, weight sums and a finite reciprocal-square-root telescoping inequality prove that a missing positive n exists with n≤3^{4(k+1)} for every k. This does not depend on an infinite zeta-function hypothesis. After truncating at the first zero, the positive tuple product's square is at most its represented value. Each positive-factor tuple of product≤Y contributes weight at least 1/(Y√Y); the actual finite weight sum of tuples is proved by disjoint head enumeration. The bound sum_{a≤Y}1/(a√a)≤3 follows from the proved termwise inequality comparing to 2(1/√(a−1)−1/√a). At Y=3^{2(k+1)}, the sum of geometric bounds is strictly below Y². The finite value image therefore cannot cover all positive integers up to Y².
* `firstMiss` is the actual least positive nonrepresented integer defined by Nat.find. The checked bounds are firstMiss(k)≥k+1, firstMiss(k)≥4^{floor((k+1)/4)} when k≥3, and firstMiss(k)≤3^{4(k+1)}.
* `no_finite_chain_universality_test` proves for every finite set S of natural targets, there exists k≥1 whose actual integer chain represents every target in S but misses a positive integer. The theorem even permits zero in S. This gives the negative answer to the source's positive-integer test-set question. The bounded-k corollary `bounded_test_lower` verifies that any such test containing only integers below 4^{floor((k+1)/4)} cannot distinguish all universal from nonuniversal forms with at most k monomials.
* An explicit epsilon theorem `density_zero_epsilon` proves natural density zero of the positive represented values for each fixed k. It uses actual cardinalities of finite sets of represented integers and the finite weighted bound; no asymptotic oracle.
* The separate sharp count proof uses an actual finite tuple-cardinality recurrence, yielding D_n(Y)≤Y H_Y^{n−1} and H_Y≤1+log Y. The checked estimate `represented_sharp_count` bounds the number of distinct represented positive integers at most Y² by kY(1+log Y)^{k−1} for k,Y≥1. The all-T estimate `represented_sharp_count_all` derives the bound 2^k k√T(1+log T)^{k−1} for integer T≥1. In particular this is the stated O_k(√T(1+log T)^{k−1}) bound with an explicit constant.

The chain family alone suffices to refute existence of a finite universal test of the source type. No claim is made about other open problems in Maubach, a restricted fixed-degree family, an exact optimal first-gap size across every form, or a sufficient bounded-k test. The finite-set negative theorem and all stated quantitative chain bounds are actual checked mathematical propositions.

## Build

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and exact manifest dependencies. After normal pinned dependency/cache preparation:

```bash
MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script freshly compiles Full.lean and independently imports it in Check.lean. It compares 56 source and 56 importer axiom reports; it rejects extra axioms, mismatched revision pins, warning/error diagnostics and count mismatches. Standard allowed axioms are propext, Classical.choice and Quot.sound. No admitted proof or trusted-native bypass is used. Independent module/importer replay is performed before release.
