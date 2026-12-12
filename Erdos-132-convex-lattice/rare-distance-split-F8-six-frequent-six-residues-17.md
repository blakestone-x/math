# Six frequent split-F8 roots cannot occupy six separate residues

**Reduction.** In a split dyadic residue-\(\mathbb F_8\) local type for a hypothetical 17-point Erdős–Pach #132 counterexample, suppose the root has exactly six actual frequent colors, the diameter is deeper, and the six root colors have six distinct root residues. This is impossible. The case of that same actual palette using at most five distinct residues is not handled here.

Use the [split-F8 root bounds](rare-distance-split-F8-large-root-17.md). There are two actual deeper colors, one frequent and the diameter, and the number \(D\) of deeper pairs is between 22 and 28. Thus \(108\le R=136-D\le114\) and every original axis has capacity four. Choosing a minimum root degree \(t\), these capacities give \(t\ge10\) (the union of two axes of an occupied site has size at most seven); also \(t\le\lfloor2R/17\rfloor\le13\).

Suppose a site has weight at least two and choose two points \(A,B\) there. Each active residue has one actual root color \(s^2\), and every root neighbor of this site in that residue is at squared radius \(s^2\) from both \(A\) and \(B\). At most two such neighbors exist by circle intersection. If there are two \(C,D\), they are symmetric on the perpendicular bisector, with squared separation \(4s^2-A B^2\), using the same normalization for all squares. It has positive valuation since \(s^2\) is root, \(4\) has positive valuation, and \(A B^2\) is deeper. This separation must therefore be one of the two actual deeper colors. For fixed \(A,B\), the map \(s^2\mapsto4s^2-A B^2\) is injective, so at most two mono residues have two neighbors. The site's root degree is at most \(6+2=8<t\), impossible. Thus all sites are singleton.

By the [split-F8 square-axis shape](rare-distance-split-F8-large-root-17.md), a four-point original axis uses a single site or two sites of size two. Since all sites are singleton, the axis cap is three. Now \(12\le t\le13\) and both shoulders of a minimum pivot are positive (an empty shoulder would leave an axis of size at least four). Their populations are \(2+2\) for \(t=12\) or \(2+1\) for \(t=13\). As usual swap axes as necessary, and normalize the pivot and a selected site in each shoulder to \((0,0),(0,1),(1,0)\). At \(t=12\) the additional shoulder digits are any allowed \(a,b\ne0,1\), and at \(t=13\) only \(a\) is needed. The root palette contains 1 and misses exactly one of the other six nonzero residues.

The [standalone verifier](verify_split_F8_six_frequent_six_residues_17.js) uses the exact polynomial field \(\mathbb F_2[Z]/(Z^3+Z+1)\), choosing the omitted residue up to Frobenius. The two orbits are both enumerated. For each admissible set of seed sites, enumerate all outside subsets (both digits nonzero) whose pair products never equal the single omitted residue. Zero products count as deeper and are allowed subject to axis cap three, \(22\le D\le28\) on completion, and minimum root degree \(t\) attained at the pivot. The recursion tallies all products, prunes only nondecreasing upper limits and bounds on remaining row/column candidate capacity. Since all six root residues are monochromatic and frequent, each must have at least 18 edges. In particular no residue can ever exceed 24 because the other five need at least 90 root edges and \(R\le114\). The enumeration yields:

| Minimum \(t\) | Palette representatives | Seed choices | Largest candidate pool | Recursion nodes | Complete boards | All root frequencies pass |
|---:|---:|---:|---:|---:|---:|---:|
| 12 | 2 | 40 | 24 | 157,831 | 4,580 | 0 |
| 13 | 2 | 10 | 28 | 74,762 | 0 | 0 |

No full frequency profile survives. These are normalized necessary-board counts rather than counts of geometric realizations.

Replay with Node.js 18 or later, no inputs or packages:

    node verify_split_F8_six_frequent_six_residues_17.js
