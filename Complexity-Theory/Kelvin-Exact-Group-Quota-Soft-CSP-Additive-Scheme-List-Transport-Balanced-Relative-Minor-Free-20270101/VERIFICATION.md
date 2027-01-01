# Verification

Two independent mathematical audits of the precise A–C theorem passed. They separately checked the local marginal convex hull, weighted home-bag separation, global count-slice extremality, exact residual integral transportation with variable lists, the balanced probability bound (including small groups), and deletion of weighted primal edge classes while retaining all variables and quotas. The final proof keeps the theorem's scope: soft nonnegative factors, only list and disjoint group quota hard constraints.

The exact diagnostic runs with Python 3 standard library:

```sh
python check.py
```

36 fixtures; 5,961 rational bases examined, 1,406 feasible bases, 3 fractional optima with strict LP gaps. All checks pass, including original quota/list feasibility, repair, exact integer optimum by exhaustive search, and additive loss bound. SHA-256 checker a69588ff0937f8cdb0fa99d82209bd06a2d9a61b26d11613158ee4464d3c56d7. A first diagnostic implementation omitted empty residual network initialization; corrected and reran. This is a finite product-slice diagnostic, not an implementation or validation of the full asymptotic scheme.

Prior checked January 1, 2027, including targeted last-90-day plus older source searches and actual current canonical categories/index. The preceding weighted MaxLA EPTAS supplies the separator/product repair mechanism. Prior transportation, junction-tree marginal, block-angular LP and graph-minor decomposition results are explicit. Raghavendra–Tan general global-cardinality SDP, Jansen–Karpinski–Lingas planar Max Bisection PTAS, Panolan–Yaghoubizade planar-incidence at-most-k MAX-SAT, and Romero–Wrochna–Živný treewidth-pliability are credited as related rather than claimed new. No external review or absolute-priority assertion.
