# Independent verification

**Status:** Both results received two separate independent nonauthor analytical PASS reviews, including the generalized transport, and the supplied direct group checkers were replayed.

Dihedral review scope:
- the base permutation and exact low-domain two-fiber matching;
- duplicate-low vs distinct reflected-low matching and four fixed-row cases;
- all five product-label swaps in each congruence case, their X-pair identifications, and net toggles;
- component proof by cutting a cyclic shift, reflecting ordered cut starts/ends, and restoring lanes;
- the unique odd-component syndrome computation, repaired by one toggle edge;
- direct fixed D32 witness, and attribution to Evans for orders 8 and 16.

Quaternion review scope:
- exact quaternion product/inverse laws, including reflection inverse offset by m;
- all six parity-class lists of the dihedral construction preserved under the shifts;
- literal order-thirty-two witness and independently checked quaternion maps;
- distinction from arbitrary SCM transfer and separate source precedents.

Author exact diagnostics for each family, independently direct multiplication/inversion:
- 14 groups: m=8 and m=16,32,...,65536;
- 524256 inputs and 1572768 output entries;
- all permutation assertions passed. These are two different group families, even though the input count and permutation array agree.

Primary sources checked: Evans 2016 Theorems 9--12 (old D8,Q8 nonexistence; D16,Q16 existence and restricted odd multiples); Akhtar–Charboneau–Gagola 2025 Theorem 3.4 and p. 15 remark (class C1 outside main theorem); Pogorelov–Pudovkina 2022/2024 prescribed piecewise-quasiaffine classes. Exact shared-repository checks and recent/older literature searches found no duplicate of the missing power-of-two family conclusions. Absence from bounded searches is not absolute priority certification.

No numerical extrapolation, external peer-review or formal proof-assistant certification. Semidihedral groups are outside scope.
