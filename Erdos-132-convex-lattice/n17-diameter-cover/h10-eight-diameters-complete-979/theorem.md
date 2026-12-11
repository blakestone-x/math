# The ten-hull eight-diameter case of Erdős–Pach #132 is impossible

**Conditional on the previously pinned 17-point reductions,** a putative seventeen-point counterexample with exactly ten strict hull vertices cannot have exactly eight diameter pairs. Together with the earlier exclusions of four and nine diameter pairs, this leaves only five, six, or seven diameter pairs at ten hull vertices. This is not the full ten-hull case and does not settle the conjecture.

## Exhausting the one-tree branch

[Batch 972](https://github.com/blakestone-x/math/blob/5425fcba5fb57d8e3f2cba9fb30ab62b9b562872/notes/Fathom-proof-batch-2026-12-11-972utc.md) excludes the two-tree eight-diameter case and enumerates the 91 canonical one-tree shapes. Batches 972, 973, 975, 977 and 978 excluded 59 distinct shapes. The [coupled four-cycle and mandatory-sponsorship rule](https://github.com/blakestone-x/math/blob/57f431f70196cc97cdbaf97e5bf0b79f0510d2fc/Erdos-132-convex-lattice/n17-diameter-cover/h10-one-tree-c4-973/theorem.md) and the [eight-hull-mark cap](https://github.com/blakestone-x/math/blob/8838b60e1e54cac8294ad999fe3e96c1b9f49b02/Erdos-132-convex-lattice/n17-diameter-cover/h10-eight-diameter-layer-978/theorem.md) are necessary restrictions. The checker reconstructs the complementary 32 shape IDs and every admitted marking. Each marking is run in both exact top-rank chambers with the unchanged batch-967 terminal rules. The precise per-type node and leaf counts are in ledger.json. No incomplete chamber is used to exclude any input.

After all 5,732 markings across these 32 shapes and 11,464 complete chambers, the surviving 43 leaves yield 36 distinct full hull rank words (one, six, three, and 26 distinct words from types 71, 86, 88, and 90, respectively). Of these, 34 have full 120-dimensional span modulo 1009 of the cubic mixed minors of the doubled Gram matrix. The minors vanish for a planar realization, and full modular rank implies full rational rank, already forcing the positive maximum squared rank to vanish. A rank-119 word is ruled out by [binary Gram saturation](https://github.com/blakestone-x/math/blob/7bc668110407c60ea625b35e22751cf22fbfad0b/Erdos-132-convex-lattice/n17-diameter-cover/gram-binary-saturation-976/lemma.md): the binary vector (1,0,0,0,0,0,0,0) has exact Gram rank at most two, so its cubic monomials span the only kernel direction. Its vanished pure cubes contradict positive squared distances. The last word has rank 116 and needs the separate argument below.

## The last word admits at most one additional site

Write x_i for the squared length at rank i and m_ijk=x_i x_j x_k. Use x_8=1 and r=x_7. For the word `257887653257887652678876567887123451234123121`, exact rational reduction on 116 actual mixed-minor rows proves these necessary identities:

| Moment | Necessary expression |
|---|---|
| m378 | −2 m778 + 2 m788 |
| m388 | −13 m778/2 + 6 m788 |
| m678 | −3 m778/2 + 2 m788 |
| m288 | −m788 + m888 |
| m488 | 2 m688 − m888 |
| m188 | m688 − 13 m778/2 + 5 m788 |
| m578 | m778/2 |

In particular x_3=2(1−r) and 13r²−16r+4=0. The order x_3<r implies r>2/3, selecting r=(8+2 sqrt(3))/13. The remaining identities then give, in order,

```
x_1 = 4 − 9r/2
x_2 = 1 − r
x_3 = 2(1−r)
x_4 = 3 − 3r
x_5 = r/2
x_6 = 2 − 3r/2
x_7 = r
x_8 = 1
```

All ten hull sites determine their coordinates relative to the two noncollinear anchor vectors from vertex 0 to vertices 1 and 2. In this basis let A=x_{01}, B=x_{02}, C=(A+B−x_{12})/2, where subscripts on a pair denote its squared distance rather than its rank. The two anchor inner products of any possible new site with squared distances (u,v,w) to vertices (0,1,2) are ((A+u−v)/2,(B+u−w)/2). Inverting the 2-by-2 matrix with entries A,C,C,B gives one candidate. All arithmetic is exact in Q(sqrt(3)); no geometric reconstruction is required to be numerically stable.

This hull word contains all eight distance ranks, so any actual additional site must appear among the 512 positive-rank triples. Exactly 466 fail the anchor-norm consistency test; seven select an already present site; 38 fail at least one further hull distance; one novel candidate remains. Counting that last site even if it satisfies subsequent restrictions only relaxes the problem. A seventeen-point realization would require seven distinct additional sites, impossible. Thus the final hull word is excluded.

## Replaying

Run `python3 verify.py` with Node, C++17 and SymPy for the pure rank replay and exact certificates. The optional `--accelerated` reuses the native diagonal, trapezoid, product and SSS routines already used for ten-hull certificates. An individual pure/accelerated run can be restricted with `--only ID …`; the no-argument run reconciles all shape counts and then checks all 36 Gram/occupancy obstructions. No floating-point optimization or unverified coordinate assumption enters the proof.
