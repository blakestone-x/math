# Sun’s disjoint cosets conjecture fails at 73

23 December 2026 · [Short proof](paper.md) · [Lean theorem](lean/Counterexample.lean) · [Build log](lean-verification.txt) · [Independent check](check-audit.md)

**LEAN-VERIFIED** There are 73 disjoint left cosets in a group of order 432. Every pair of subgroup indices has gcd **72**. This refutes the general assertion in [Kourovka 20.99](https://arxiv.org/pdf/1401.0300v52#page=177). The example is metabelian of exponent six. [Structure.lean](lean/Structure.lean) proves that any two commutators commute, every sixth power is the identity, and some element has no smaller positive power equal to the identity.

**Prior result and correction.** On 4 December 2026 [Ke Xiang reported a counterexample](https://doi.org/10.5281/zenodo.24818450) with 2,161 cosets in a group of order 12,960. The earlier [twelve-problem screen](../../2026-12-23/README.md) missed this report. We found it before constructing the example here. We used the parameters stated in [the abstract](https://api.datacite.org/dois/10.5281/zenodo.24818450) and did not verify that manuscript. Our group has one thirtieth the order. No claim of first resolution or minimality is made.

## Source and Lean statement

| [Sun, Conjecture 1.2, p. 7](https://arxiv.org/pdf/math/0501451#page=7) | [Counterexample.lean](lean/Counterexample.lean) |
| --- | --- |
| “Let $a_1 G_1,\ldots,a_k G_k$ $(k>1)$ be finitely many pairwise disjoint left cosets in a group $G$ with $[G:G_i]<\infty$ for all $i=1,\ldots,k$. Then $([G:G_i],[G:G_j])\ge k$ for some $1\le i<j\le k$.” | `theorem sun_false : ¬ Sun` with the exact definition below. The finite witness is `theorem counterexample`. |

```lean
def Sun : Prop :=
  ∀ (L : Type) [Group L] (k : ℕ), 1 < k →
    ∀ (a : Fin k → L) (U : Fin k → Subgroup L),
      (∀ i, (U i).FiniteIndex) →
      (∀ i j, i ≠ j → Disjoint (a i • (U i : Set L)) (a j • (U j : Set L))) →
      ∃ i j, i ≠ j ∧ k ≤ Nat.gcd (U i).index (U j).index
```

The scalar action is left multiplication. `Fin k` numbers the cosets from zero. Distinct indices suffice since gcd is symmetric. The explicit finite group lives in Lean’s universe zero, so this already refutes a universal claim about groups of any size. The source imposes no distinctness condition on the subgroups.

## Why this example works

In $(S_3\times C_2)\times(A_4\times C_3)$, four rectangles supply 70 cosets of size six. The remaining $4\times3$ rectangle splits into pieces of sizes $6,3,2,1$. Keep the first three. That gives 71 cosets of index 72 and one each of indices 144 and 216, leaving just one point uncovered. The [tables](paper.md) allow the whole construction to be checked by hand.

**Why it matters.** For the integers, these packings are arithmetic progressions. The example shows how far the general group version can depart from such arithmetic intuition. It does not decide the integer version. Background includes [Zhu](https://arxiv.org/abs/0807.2207), [Margolis and Schnabel](https://arxiv.org/abs/1803.03569), [Fornal and Y.-C. Sun](https://arxiv.org/abs/2607.24655) and [Menon](https://arxiv.org/abs/2608.15873).

**Expert check first.** [Groups.lean](lean/Groups.lean) defines the group by tables and checks the laws. [Blocks.lean](lean/Blocks.lean) verifies subgroup closure, size and the unique tag on each left translate. Compare `separated` and `actualIndex` with the theorem above. The identification with the named permutation groups and the description of the missing point are supplied by the short proof and [permutation checker](check.py). Run `python3 check.py` and `lean/verify.sh` from this directory. The checker is independent of the Lean data. [Replay details](../decisions.md) include the pinned environment.

## How small could a counterexample be?

**INFORMAL PROOF** A [separate argument](seven_proof.md) proves Sun’s assertion for $2\le k\le7$ under all index patterns. It uses Margolis–Schnabel for traces of at most four cosets and two finite enumerations ([primary](seven_check.py), [independent](independent.py)). An [adversarial review](break.md) caught a reversed inclusion in the initial argument. The revised §5 proves invariance directly. No Lean proof of this lower bound is supplied. If it holds, the least failing $k$ lies in $[8,73]$. The earlier single-tuple result retains its original PARTIAL label.
