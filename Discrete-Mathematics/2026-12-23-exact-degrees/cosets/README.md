# A 49-coset counterexample to Sun’s conjecture

23 December 2026 · [Table and proof](paper49.md) · [By hand](hand49.md) · [Search](search49.md) · [Lean log](../verification.txt)

**LEAN-VERIFIED** In a group of order 288, 49 pairwise disjoint left cosets occupy 287 points. All 1,176 pairs of indices have gcd 48. This reduces the number of cosets from [73 in the earlier construction](../../2026-12-23-frontiers/cosets/README.md) to 49. The earlier example has extra structural properties that we do not assert here.

## Source and Lean statement

| [Sun, Conjecture 1.2, p. 7](https://arxiv.org/pdf/math/0501451#page=7) | [Counterexample.lean](lean/Counterexample.lean) |
| --- | --- |
| “Let $a_1 G_1,\ldots,a_k G_k$ $(k>1)$ be finitely many pairwise disjoint left cosets in a group $G$ with $[G:G_i]<\infty$ for all $i=1,\ldots,k$. Then $([G:G_i],[G:G_j])\ge k$ for some $1\le i<j\le k$.” | `theorem sun_false : ¬ Sun`. The definition follows verbatim. |

```lean
def Sun : Prop :=
  ∀ (L : Type) [Group L] (k : ℕ), 1 < k →
    ∀ (a : Fin k → L) (U : Fin k → Subgroup L),
      (∀ i, (U i).FiniteIndex) →
      (∀ i j, i ≠ j → Disjoint (a i • (U i : Set L)) (a j • (U j : Set L))) →
      ∃ i j, i ≠ j ∧ k ≤ Nat.gcd (U i).index (U j).index
```

The action is left multiplication. We number cosets from zero. Distinct indices suffice by symmetry of gcd. The finite counterexample lives in the first universe and therefore suffices against the universal assertion. The subgroups may repeat.

## The witness

Take the triples $(p,r,c)$ in $S_4\times S_3\times C_2^2$ with $p,r$ of the same sign. Each of the 24 permutations $p$ allows three choices of $r$ and four of $c$. The table gives 47 blocks of size six, one of size three and one of size two. The indices are respectively 48, 96 and 144. Each exceptional index occurs only once and $\gcd(96,144)=48$. [Coverage.lean](lean/Coverage.lean) checks the multiplicities and identifies the only missing point, label 276.

**LEAN-VERIFIED** [Family.lean](lean/Family.lean) gives $48t+1$ cosets with common pairwise gcd $48t$ in a group of order $288t$, for every positive integer $t$. Take a direct product with a group of size $t$, for instance a cyclic one. In the identity layer keep these 49 blocks. In each other layer use the 48 translates partitioning the first factor for a single subgroup of order six. All indices are multiplied by $t$.

**Why it matters.** [Kourovka 20.99](https://arxiv.org/pdf/1401.0300v52#page=177) extends a problem on disjoint arithmetic progressions to groups. The integer problem remains separate. See [Zhu](https://arxiv.org/abs/0807.2207), [Margolis and Schnabel](https://arxiv.org/abs/1803.03569), [Fornal and Y.-C. Sun](https://arxiv.org/abs/2607.24655) and [Menon](https://arxiv.org/abs/2608.15873). [Ke Xiang](https://doi.org/10.5281/zenodo.24818450) reported 2,161 cosets in order 12,960 on 4 December 2026. We checked the [abstract](https://api.datacite.org/dois/10.5281/zenodo.24818450) only. Neither priority nor minimality is claimed.

**Expert check first.** Verify the numbering and the test $a^{-1}x\in U$ against the table. [Groups.lean](lean/Groups.lean) checks the group laws. [Blocks.lean](lean/Blocks.lean) checks subgroup closure and the tag on every translated point. Compare `actualIndex` and `separated` with the displayed assertion. The named permutation description is a way to reconstruct the finite tables. [An independent audit](audit49.py) reads the human-readable tables directly.
