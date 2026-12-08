# Six frequent split-F8 roots cannot use at most five residues

**Reduction.** In a split dyadic residue-\(\mathbb F_8\) local type for a hypothetical 17-point Erdős–Pach #132 counterexample, suppose exactly six actual frequent colors are root, the diameter is deeper, and the root has at most five distinct norm residues. This case is impossible. Combined with the [six separate residues exclusion](rare-distance-split-F8-six-frequent-six-residues-17.md) and the [large-palette exclusions](rare-distance-split-F8-large-root-17.md), it shows that any such split residue-F8 counterexample must have at most five actual root colors. This is not a general split residue-F8 result or a sextic-field exclusion.

## 1. Old palette and necessary site shapes

There are two deeper squared colors, one frequent and the diameter. Thus \(22\le D\le28\) deeper pairs and \(108\le R=136-D\le114\) root pairs. Deeper pairs share their coarse row or column, and every other pair is root. The [split-F8 square-axis proof](rare-distance-split-F8-large-root-17.md) in this two-deeper-color situation gives the following necessary constraints:

1. An original row or column holds at most four points. A size-four axis is a square whose shorter side and longer diagonal are the two deeper colors, the latter being the diameter in the present case. Indeed the odd-residue-degree split completion does not contain a primitive cube root or \(\sqrt5\), ruling out equilateral and pentagonal possibilities. Among the other exact four-point two-color ratios, \(2+\sqrt3\) makes the two normalized old colors share both valuation and residue, and the fine product of even an old triple would then force a primitive cube root. Ratio 2 alone gives a square. No five-point set has every four-subset a square, since three vertices determine the fourth.
2. A size-four original axis occupies one weight-four site or two weight-two sites. To see this, project the complex affine template \(\{0,1,i,1+i\}\) into the two split coordinates. Since \(i\equiv1\) in the dyadic residue, any nonconstant projection digit splits the template into exactly two opposite-vertex pairs. If both digits are constant, it is one site. A doubled site in a size-four axis thus consists of its square's diagonal endpoints.
3. A doubled site cannot lie in two size-four axes. The two squares would share its diagonal and hence coincide, which would place all four vertices in the intersection site, contrary to that site's weight two.

All assignments below may be overcounts. Only these square-site constraints are used in the digit and weight traversal; no claim of exact real realizability is made.

## 2. Complete normalization of the minimum pivot

Let \(t\) be the minimum root degree. Axis cap four gives \(t\ge10\) from the union of the pivot axes, and \(t\le\lfloor2R/17\rfloor\le13\). The outsiders are exactly the \(t\) points not on either pivot axis.

- If both exclusive shoulders are nonempty, take the pivot and a selected site on each shoulder to \((0,0),(0,1),(1,0)\), respectively. The remaining occupied digits on each shoulder form arbitrary subsets of the six other nonzero digits; each occupied shoulder has at most three sites. The split axes may be swapped, so the checker keeps one lexicographic order of the two unweighted digit sets and allows all weights in that order. The shoulder products must lie in the root palette, which contains 1. All positive weights at the pivot and shoulder sites are enumerated so that the combined inside population is \(17-t\) and the axis capacities hold.
- If one shoulder is empty, the inside is an original axis of at most four points, hence \(t=13\) and the inside is a square. Every inside point is root to every outsider: there are at most 13 possible outside neighbors and the minimum root degree is 13. If all four inside points occupy one site, take it to \((0,0)\) and any outside site to \((1,1)\), with arbitrary available outside population one through four. If two sites of weight two form the square, take them to \((0,0),(0,a)\) and an arbitrary outside site to \((1,1)\). Here \(a\ne0,1\) and the root palette contains 1 and \(1+a\), so all choices are tested by taking \(a=r+1\) for each \(r\) in the palette other than 1. Outside sites cannot reuse either inside column, and none share the inside row.

With these normalizations the active palette \(\mathcal R\) is a subset of \(\mathbb F_8^\times\) containing 1; all such choices are enumerated modulo Frobenius.

## 3. The exact scan and its final 56 descriptions

The [standalone verifier](verify_split_F8_six_frequent_fewer_residues_17.js) works in the polynomial field \(\mathbb F_2[Z]/(Z^3+Z+1)\) and verifies its field multiplication. It enumerates every outside support and every positive weight up to original axis capacity four. Products with existing sites that are nonzero must lie in \(\mathcal R\). Combining weights accounts exactly for all deeper incidences, including within-site pairs. If a new site has weight \(w\), the increase in deeper pair count is \(w\) times the existing population along its two axes plus \(\binom w2\). Original square-site constraints above apply whenever an axis reaches four; the minimal degree test is also monotone because the number of deeper neighbors of an existing vertex cannot decrease, and equals \(r+c-w-1\) at a site of weight \(w\) with axis populations \(r,c\). The remaining-capacity prune overestimates admissible population by row or column caps. At completion demand total population 17 and \(D\ge22\); \(D\le28\) has already been checked during construction.

Assign \(f_r\ge1\) frequent root colors to each active residue, with sum six. The exact weighted residue edge count \(E_r\) must obey \(18f_r\le E_r\le18f_r+28-D\) on completion. At a partial assignment only the monotone upper bound \(18f_r+\min(6,28-D)\) is applied. It is necessary because the eventual root total is at most 114 and at most \(136-D\) for the partial \(D\). After the frequency windows, the only geometry tests are that a mono residue cannot contain the monochromatic \(K_{2,3}\), and that a two-color residue cannot contain \(K_{2,9}\). These follow by intersecting the two circles about two distinct centers, with one or two allowed radii per center, respectively. In the weighted graph the two centers can be from distinct sites or the same doubled/multiple site; the checker tests both. No square-free mixed biclique bound is assumed.

| Active residues \(h\) | Min \(t\) | Palettes | Seeds (before shape filters) | Max candidate pool | Recursion nodes | Complete old-count/upper-pass weights | Full frequency windows | After mono \(K_{2,3}\) | After mixed \(K_{2,9}\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 10 | 1 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| 1 | 11 | 1 | 3 | 1 | 0 | 0 | 0 | 0 | 0 |
| 1 | 12 | 1 | 6 | 1 | 3 | 0 | 0 | 0 | 0 |
| 1 | 13 | 1 | 7 | 1 | 7 | 0 | 0 | 0 | 0 |
| 2 | 10 | 2 | 6 | 1 | 0 | 0 | 0 | 0 | 0 |
| 2 | 11 | 2 | 14 | 1 | 0 | 0 | 0 | 0 | 0 |
| 2 | 12 | 2 | 20 | 1 | 8 | 0 | 0 | 0 | 0 |
| 2 | 13 | 2 | 24 | 6 | 72 | 0 | 0 | 0 | 0 |
| 3 | 10 | 5 | 42 | 5 | 0 | 0 | 0 | 0 | 0 |
| 3 | 11 | 5 | 75 | 5 | 0 | 0 | 0 | 0 | 0 |
| 3 | 12 | 5 | 78 | 5 | 64 | 0 | 0 | 0 | 0 |
| 3 | 13 | 5 | 85 | 14 | 10,912 | 80 | 56 | 56 | 56 |
| 4 | 10 | 8 | 172 | 11 | 0 | 0 | 0 | 0 | 0 |
| 4 | 11 | 8 | 250 | 11 | 0 | 0 | 0 | 0 | 0 |
| 4 | 12 | 8 | 188 | 11 | 21,402 | 189 | 12 | 0 | 0 |
| 4 | 13 | 8 | 176 | 22 | 459,940 | 4,994 | 376 | 0 | 0 |
| 5 | 10 | 5 | 273 | 20 | 0 | 0 | 0 | 0 | 0 |
| 5 | 11 | 5 | 311 | 20 | 0 | 0 | 0 | 0 | 0 |
| 5 | 12 | 5 | 170 | 20 | 2,334,586 | 17,642 | 96 | 0 | 0 |
| 5 | 13 | 5 | 135 | 30 | 10,524,690 | 34,385 | 298 | 0 | 0 |

The last 56 weighted descriptions all have one inside site of weight four, \(h=3\), \(t=13\), and two frequent colors in each active residue. The script asserts the following classification in its final accepted branch:

| Descriptions | \(D\) | All site weights | Diameter lower bound from disjoint weight-four sites | Diameter upper bound \(D-18\) |
|---:|---:|---|---:|---:|
| 32 | 24 | \(4,4,4,4,1\) | 8 | 6 |
| 24 | 22 | \(4,4,4,3,2\) | 6 | 4 |

Each weight-four site must be a real square if the description is realized, because all six internal pairs are deeper. Its diagonals are the larger deeper squared color, which is the global diameter. Distinct sites have disjoint internal pairs; thus each site of weight four contributes exactly two distinct diameter pairs. On the other hand the other deeper color is frequent and uses at least 18 of the \(D\) deeper pairs. This proves the displayed contradictions without assigning a single extra actual color in the board. Counts are of necessary normalized descriptions, not realizations.

Replay with Node.js 18 or later, no inputs or packages:

    node verify_split_F8_six_frequent_fewer_residues_17.js

Optionally pass \(h\) and \(t\) as two positional arguments to replay a single shard. The only expensive shard is \(h=5,t=13\); the final 56 descriptions are audited independently by the short shard:

    node verify_split_F8_six_frequent_fewer_residues_17.js 3 13
