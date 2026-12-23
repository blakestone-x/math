# Global sharp order 288 for the 6/3/2/1 disjoint-coset pattern

**Independent internal mathematical audit: PASS.** This proof establishes an exact global minimum for the block-size pattern used by Blake Stone's 49-coset witness.

[Proof PDF](Sharp-Order-288-All-Finite-Groups.pdf) · [LaTeX source](Sharp-Order-288-All-Finite-Groups.tex) · [Independent global cold audit](audit-global.md) · [Solvable-subproof audit](audit-solvable.md)

## Exact conclusion

No finite group of order less than 288 can be partitioned into cosets of order-six subgroups, exactly one coset of order three, exactly one coset of order two, and one singleton. Stone's existing [Lean-certified order-288 witness](https://github.com/blakestone-x/math/tree/27e93463b8a36ceebe4816ce9a4e21e3015b98ff/Discrete-Mathematics/2026-12-23-exact-degrees/cosets) attains equality; removing the singleton gives 49 disjoint cosets with every pairwise index gcd equal to 48. The explicit construction is prior work, with Ke Xiang credited for the first earlier general-group counterexample.

This is a global minimum **for those exact block sizes**. It does not exclude different-size coset counterexamples in smaller groups and does not determine the minimum number of cosets refuting Sun's unrestricted conjecture or resolve the integer case.

The proof first handles all solvable groups using elementary primitive quotient structure and the four companion audited papers, then every smaller nonsolvable group using Thompson's minimal-simple classification, characteristic-two representations and a direct transfer argument. No finite-group database or numerical estimates are required. The companion S4-quotient result uses an exact finite projection-profile certificate, with a standard Python checker supplied in the structural four-paper packet.

The global proof has not been externally peer reviewed or formally Lean-verified. The concrete 49-coset witness's separate Lean-verification status is unchanged.

## Integrity check

```sh
sha256sum -c SHA256SUMS
```

The TeX source may be compiled twice with pdflatex. The included PDF was rendered from the exact source.

