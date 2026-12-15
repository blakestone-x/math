# Batch 3201: A saturated cut polygon incompatible with a full vacant jump

## Scope

The analytic theorem is all-order and all-palette for at least twelve
actual lengths. Its precise incidence hypotheses include cut-polygon
saturation, a fully armed singleton cut, a fully marked double vacancy,
and the two low ordinary bases of each jump. The third-rank deficit
and diameter scale retain their stated numerical inequalities.
The proof does not assume every cut-saturated polygon is in this scope.

The application excludes a hypothetical weak-band failure of the
two-rare-distances conclusion on 26 planar sites with two diameter
components, a retained path of at least eight vertices, and a cut
polygon with 22 vertices. It supplies all literal local roles on the
original set and is independent of batch 3200.

The proof uses prior exact cut-arc rank bounds, then forces a circular
shore and rejects the two possible extension phases by radial ranks.
See [the proof](theorem.md) and [immutable antecedents](antecedents.tsv).

See the [v2 change log](v2-change-log.md) for the actual-vertex correction.

## Reproduction

```sh
sha256sum -c 3201.sha256
python3 -IB verify.py | diff -u replay.txt -
```

The checker is a finite exact diagnostic for the symbolic index ranges,
phase comparisons and order-26 unit roles. Its finite range is not a
hypothesis of the analytic result. No formal-verification, external
referee or priority claim is made.
