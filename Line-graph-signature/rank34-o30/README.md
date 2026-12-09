# Rank 34: ordinary order 30

Every reduced order-30 cubic seed with 18 distinct links subdivided once admits a 16-edge acyclic matching. The [structural reduction](../rank34-reduction/README.md) handles shorter decorated cycles, so the manuscripts assume ordinary girth at least six and decorated girth at least seven. The Tutte–Berge cut count gives matching deficiency at most six: each odd component of boundary two must contain a unit by degree parity, and there are only 18 units. Even parity leaves deficiencies zero, two, four and six.

- [Deficiencies zero and two](low-deficiency.md): literal quotient potential lemmas, exact cut arithmetic and an independent-triple cycle-packing argument.
- [Deficiencies four and six: quotient reduction](high-deficiency-quotients.md).
- [Deficiencies four and six: dense reached shores](dense-reached-shores.md).

No new graph or marking census is needed. The included short programs reproduce the integer tables and conservative packing bounds. The high-deficiency two-shore tables were independently regenerated.

```sh
python3 audit-potentials.py | diff -u audit-potentials.txt -
python3 audit-complete.py | diff -u audit-complete.txt -
node verify-quotient-arithmetic.cjs | diff -u quotient-arithmetic.json -
```
