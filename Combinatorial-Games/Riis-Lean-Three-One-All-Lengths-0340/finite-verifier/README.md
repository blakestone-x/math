# Exact finite verifier and stronger genuine low-count tail exclusions

Lean 4.19.0 (6caaee842e94); Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. Use the existing research environment and prior published dependencies (finite census/rank foundation and low-count tails). Compile in this order:

```bash
# Use the pinned Lean 4.19.0 toolchain in your PATH.
export LEAN_PATH=.:$(lake env printenv LEAN_PATH)
for f in RiisFiniteIntegerRankFormal RiisFiniteResidualFormal RiisFiniteCensusFormal RiisFiniteVerifierFormal RiisThreeFinite62 RiisSharperLowCountTailFormal RiisTwoOneTail237Formal RiisThreeOneTail192Formal; do
  lean -o "$f.olean" "$f.lean" || exit 1
done
```

Core propositions: actual finite residual rank with integer formula; exact packed evaluator and direct score certificate actual W(p=1/16); broad shape-list coverage; checked decreasing rank scan implies no strict actual equal-length 2/3-one triangle. Single example n=62, 3 ones, gives a complete set of 350 profile rows, checked by kernel decide. No all-finite-length theorem is claimed. Separate actual analytic tail theorem excludes triangles at n≥237 with 2 ones and n≥192 with 3 ones, sharpened from n≥260. No native_decide, sorry, admit or nonstandard axioms. Sources all actually compiled exit 0 in the pinned environment; generated large finite groups are not included or claimed certified here.

Additional verified modules:
- `RiisFiniteExceptFormal.lean`: permits arbitrary outcomes for a declared set of disjoint adjacent rank pairs; proves such exceptions cannot produce a triangle. Compile after finite verifier.
- `RiisThreeFiniteGroup0.lean`: actual no strict three-one triangle at every exact length 3 through 62, including broad necessary shape coverage. Compile after finite verifier, using `lean -s 131072 -o RiisThreeFiniteGroup0.olean RiisThreeFiniteGroup0.lean`; it has author exit0 and all 60 theorem axiom reports standard.
- `RiisUniformFiniteGateFormal.lean`: actual interval-score sufficient inequality from exact residual rank expression, and transitivity of the numerical gate. Compile after finite integer rank. No concrete interval certificate yet in this package.
