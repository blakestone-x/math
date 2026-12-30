# Lean: an equal-order pair with a nonsimple chief factor

The finite counterexample in the parent manuscript is realized directly with permutations of two ten-point blocks, and a finite cyclic coordinate of order 16. No external classification of finite simple groups is needed for the counterexample itself.

The final theorem `Lewis.counterexample_equal_order` constructs an actual group G with an index-two subgroup NG, all elements outside NG of order exactly 16, and a normal subgroup KG below NG that is minimal among nontrivial normal subgroups, nonsolvable, and not simple. The theorem `Lewis.KG_equiv` realizes KG as S × S for the explicit simple nonabelian group S. The theorem `Lewis.radical_free` proves that every solvable normal subgroup of the actual permutation group H is trivial; H also has its exact index-two outside-order law (8 or 16), with both orders attained. The group orders are exactly |S|=360, |H|=518400, and |G|=2073600.

The finite tables certify the actual permutation generators, closure and predecessors, outer-coset powers, conjugacy witnesses, and simplicity; the later modules prove normal forms, split group and chief factor statements.

| Module | Scope |
|---|---|
| LewisTable | 360 projected rows, closure, predecessor and outer coset checks |
| LewisGroup | Actual S, L, α and β; outer coset powers; centralizer |
| LewisSplit | Actual H and G, index-two subgroups, exact order laws |
| LewisSimpleTable | Six conjugacy classes and explicit generator products |
| LewisSimple | Actual nonabelian simple S |
| LewisChief | Actual minimal normal nonsimple factor, exact equal-order counterexample and radical-free H |
| LewisCardTable | Exact S cardinality via injective table |
| LewisCard | Exact finite group cardinalities, both H outside orders attained, bundled radical-free counterexample |

Run `MATHLIB_ROOT=/path/to/pinned/mathlib LEAN_BIN=/path/to/lean bash build.sh`.

The formal scope is the finite counterexample and radical-free permutation group, not the parent paper's arbitrary-nonsoluble-length induction or the published-literature classification. Identification of the explicit projective permutation group with PSL2(9)≅A6 is explained in the parent paper; simplicity is proved directly in Lean.
