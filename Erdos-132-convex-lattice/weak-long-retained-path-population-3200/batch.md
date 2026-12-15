# Batch 3200: Weak long-path forest population and equality roles

## Scope

This batch removes specific population and cut roles for a hypothetical
two-rare-distances failure on 25 or 26 sites in the weak band, with at
least two edge-bearing diameter components and a retained path on at
least eight vertices. It does not close every remaining weak instance,
does not treat a connected diameter graph, and is not a solution of
Erdős–Pach #132.

The twelve-rank restriction uses literal previously verified smaller-
palette statements. The stronger cut-polygon bound and its matching
equality antecedent are already public (2444). The new deductions
combine those facts with the original unit identity to give the
strict order-25 incidence cap for two components with cuts, the
retained-order cap, and the high-population exact roles.

See [the proof](theorem.md), [immutable antecedents](antecedents.tsv)
and [primary convex-position references](primary-sources.md).

## Reproduction

```sh
sha256sum -c 3200.sha256
python3 -IB verify.py | diff -u replay.txt -
```

The checker tests integer implications of the proven necessary
inequalities. Its rows are not assertions of realizability. No
formal verification, external referee report, or priority claim is made.
