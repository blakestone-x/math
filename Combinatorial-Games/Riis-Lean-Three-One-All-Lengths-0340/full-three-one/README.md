# Genuine all-length three-one cycle exclusion, p=1/16

Proposition (using the actual Riis word race probability W, not a surrogate): For all natural n and all binary words a,b,c with exactly 3 ones among their first n positions, it is impossible simultaneously to have W(p,n,n,a,b)>1/2, W(p,n,n,b,c)>1/2 and W(p,n,n,c,a)>1/2. This is a formalization of the three-one equal-length subcase of the full Q2 answer, not the full Q2.

Proof structure: 
- finite exact lengths 3–62: actual finite rank/direct polynomial certificate verifier (already published independently);
- lengths 63–79: every ambiguous pair is a disjoint adjacent rank pair, so no need to certify its orientation; actual no-triangle theorem follows from the general verified exception theorem.
- 80–191: for absent two-one proper border, a single 2,399-profile interval checker certifies the proper-mean order using exact integer arithmetic, bounding rank perturbations uniformly over every length. For at least one present two-one border, the signed leading-term mathematical theorem supplies actual mean order. Their joint actual theorem gives no triangle.
- n≥192: previously verified genuine analytic tail exclusion.

Lean 4.19.0 (6caaee842e94), pinned Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b. With previously published modules installed and compiled, run:
```bash
# Use the pinned Lean 4.19.0 toolchain in your PATH.
export LEAN_PATH=.:$(lake env printenv LEAN_PATH)
for f in RiisUniformFiniteGateFormal RiisUniformFiniteCheckFormal RiisUniformFiniteConcludeFormal RiisThreePresentTail80Formal RiisUniformExamples3_80_191 RiisThreeMiddleFormal RiisThreeFiniteGroup0 RiisThreeFiniteGroup1 RiisThreeFullActualFormal; do
  lean -s 131072 -o "$f.olean" "$f.lean" || exit 1
done
```
The generators are auxiliary Python source; the included Lean lists are the actual kernel-checked certificates, so Python is not trusted. The source generators reference the previously existing Python checker. They are not needed to compile. No native_decide or nonstandard axioms.
