# Rank 36: ordinary order 30

Every reduced simple connected bridgeless cubic seed of order 30 and ordinary girth at least six, with 20 distinct once-subdivided links, admits a 17-edge acyclic matching. Decorated girth six is handled by the [rank-drop-two hexagon transfer](../rank36-reduction/README.md#first-two-ordinary-orders-and-lower-girth). The rest proves decorated girth at least seven, covering even matching deficiencies zero, two, four, and six.

- [Deficiency zero and deficiency two with zero or two exposed ordinary vertices](low-deficiencies.md).
- [Deficiency two with one exposed ordinary vertex](deficiency-two-t1.md).
- [Deficiencies four and six: quotient argument](highd-quotient.md) and [dense reached shores](highd-dense.md).

The local certificates are confined to fixed small quotient or exterior shapes. No ambient cubic seed or marking census is needed. Replay from this directory:

```sh
set -eu
python3 t0-local.py | diff -u t0-local.tsv -
python3 audit-arithmetic.py | diff -u audit-arithmetic.tsv -
node highd-local.js | diff -u highd-receipt.txt -
```
