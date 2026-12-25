# Checked one-step line graph cut descent — Lean 4.19.0

The exact structural cut-descent lemma is kernel-checked. It assumes a finite covered arc list, the stated minimum in/outdegree alternative, and a consistent loop color (automatic for simple directed graphs), and proves existence of a base-vertex coloring with exactly one arc crossing each way from exactly one crossing each way in the line graph. Arc/vertex lists for an ordinary simple graph are duplicate-free. The remaining SCC/unequal-word reductions, Markov-chain recurrence, and full classification are independently audited prose math, not fully formalized.

Reproduce with the official pinned Lean toolchain and Std only:

```sh
lean --version
lean -o LineGraphCut.olean LineGraphCut.lean
printf 'import LineGraphCut\n#print axioms LineGraphCut.actual_line_graph_cut_descends\n#print axioms LineGraphCut.line_crossing_pairs_count\n#print axioms LineGraphCut.mixed_descent\n' | LEAN_PATH="$PWD" lean --stdin
```

No sorryAx or custom axioms. See [source](LineGraphCut.lean) and [receipt](LEAN-RECEIPT.md).
