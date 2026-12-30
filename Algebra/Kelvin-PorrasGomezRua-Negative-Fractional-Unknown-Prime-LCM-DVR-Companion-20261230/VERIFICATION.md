# Verification record

Two independent internal analytic reviews passed both retained results. One reviewer independently executed a Python exact radical-vector checker. The manuscript is deliberately limited to the LCM p-group unknown-prime/exponent extension and fixed-DVR unknown-exponent/direct inversion. The prior fixed-prime abelian negative phase, endpoint and collision constructions have been removed as theorem claims following the exact overlap check.

## Analytic checks

1. LCM p-group bounded-order sets are subgroups with strictly growing power cardinalities until the exponent. First-discrepancy weighted valuations have a unique minimum at t+1 if the smaller cumulative count continues, or at t if it stops. The positive gap is a multiple of 1+s.
2. For nontrivial groups valuation of the moment is s. The source real-radical monomial basis and trace-to-generated-field lemma imply the moment generates Q(p^(1/b)) for reduced s=−a/b. Distinct single-prime radical subfields intersect only in Q by common-denominator monomial independence. Thus prime and rational exponent are determined before the distribution is recovered. Trivial group exception and nonabelian order-type-only scope verified.
3. For fixed DVR with q=p^f, valuation scales by f; even if the moment is rational the normalized valuation yields s. The source recurrence has distinct terminal/nonterminal fractional parts, determines each conjugate-partition rank and exact next moment, and terminates at one.

## Independent exact diagnostic

The original checker, included without alteration, was independently executed using Python standard-library fractions and exact radical coefficient vectors. Relevant retained checks:

- 97 conjugate partitions through size 9, including zero; 11 reduced exponents −a/b with 2≤b≤6, 0<a<b; p=2,3,5 and f=1,2,3.
- 9,504 nontrivial moment valuations.
- 460,944 distinct-type first-discrepancy valuations.
- 34,155 recurrence identities and valuation steps.

All passed. The same checker also performed 873 endpoint and 1,674 collision checks. These corroborate prior fixed-prime results only and are not presented as contributions of this companion. Its group diagnostics use the abelian partition models; the LCM filtration extension and unknown-prime field-intersection arguments are analytic proofs, not numerical tests.

## Prior and overlap gate

Exact fixed-prime abelian negative phase prior: [a0c6ebd6271fd94d246708aad17d449157d84472](https://github.com/blakestone-x/math/tree/a0c6ebd6271fd94d246708aad17d449157d84472/Algebra/PorrasBarreraGomezRamirezRua-ElementOrderMoments-AllNegativeRationalPhase-20261230), README and paper.tex directly checked. It covers the complete negative rational phase, recurrence at fixed prime, the −1 endpoint and the collision family for s≤−2. These scopes are credited, not reasserted as new. The earlier positive-real result is also prior. Source [arXiv:2612.46675v1](https://arxiv.org/abs/2612.46675) direct PDF/HTML Sections 3–6 provide positive rational recognition, radical basis/trace lemma, DVR positive theorem and the −3/2 counterexample. Saha DOI10.32037/agta-2022-001 gives integer formulas. The narrower LCM unknown-prime/exponent and fixed-DVR unknown-exponent/direct inversion remain distinct from these exact sources. External novelty is provisional.

No external peer review, formal verification or new claim of the fixed-prime abelian phase is made.
