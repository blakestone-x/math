# Rank 34: ordinary order 32

Every reduced order-32 seed with the prescribed seventeen distinct once-subdivided links admits a 16-edge acyclic matching. The [rank-34 reduction](../rank34-reduction/README.md) handles cases with shorter decorated cycles, leaving the proof under ordinary girth at least six and decorated girth at least seven. The analytic proof splits into [deficiency one](deficiency-one.md) and [deficiencies three and five](deficiencies-three-and-five.md). The only new graph enumeration is the 18-endpoint literal quotient fixture; it is not a marked-seed enumeration. The candidate generator and a separate breadth-first search audit cover all 39,366 patterns and verify all 3,370 admitted witnesses.

```sh
node shore-tables.cjs | diff -u shore-tables.json -
node q9-expansion.cjs --rows > q9-witnesses.ndjson
sha256sum q9-witnesses.ndjson
python3 audit-q9.py q9-witnesses.ndjson | diff -u q9-independent.ndjson -
```

The witness stream SHA-256 is `2a9aee379790bdd34a438dcd372e4aac818580df415198f10550a275c80fdadd` (421,021 bytes).
