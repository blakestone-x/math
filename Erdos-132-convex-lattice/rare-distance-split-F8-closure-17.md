# The split dyadic residue-F8 case of Erdős–Pach #132 at 17 points

**Restricted theorem.** Let \(F\subset\mathbb R\) be a number field containing the squared-distance ratios of a 17-point planar set with at most eight distinct distances. If its metric is split at a dyadic completion \(K\) of \(F\) with residue field \(\mathbb F_8\), then at least two distinct distances have multiplicity at most 17. There is no assumption on the base ramification index \(e(K/\mathbb Q_2)\). This closes this one local type, including its occurrence in real sextic ratio fields; it does not close all real sextic fields, the nonsplit residue-F8 type, other residue sizes, or unrestricted #132.

Use the [at-most-three-root reduction](https://github.com/blakestone-x/math/blob/b02965379ae3edc43e69e12a68d7b1e14efaa57a/Erdos-132-convex-lattice/rare-distance-split-F8-q4-root-palettes-17.md), the [one- and two-root exclusions](https://github.com/blakestone-x/math/blob/7e86abbb47261c1708ce46e8d274c7cb39da454d/Erdos-132-convex-lattice/rare-distance-split-F8-q1-q2-17.md), and the [exact three-root frontier](https://github.com/blakestone-x/math/blob/6e6d05374cc1502b50d49159238e143e47154967/Erdos-132-convex-lattice/rare-distance-split-F8-q3-weighted-frontier-17.md). The root is nonempty because the independently normalized split coordinates each have nonconstant digits. Thus the only outstanding case has three actual root colors, all in one root norm residue, with nine canonical weighted boards as listed in the frontier. The old palette has five colors. We refine the old-axis capacity and shape by an exact catalog audit.

## 1. Exact provenance of the nine- and ten-point catalog inputs

The geometric completeness inputs are the realization propositions for \(L_9\) and \(L_{10}\) in [Amit–Claude v3, Sections 3, 4 and 8](https://hexagonmath.org/pdf/2610.00534v3). The pinned input tag is \(\mathrm{g7\mbox{-}v3}\), commit [c2b14bc8c617fbcb1ef8eea993b1185acc4d5642](https://github.com/alonamit1729/planar-distance-sets/tree/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances). We use only catalog records with at most five distinct squared colors. As in the [earlier full provenance note](https://github.com/blakestone-x/math/blob/2b92b8db91779ada722ac49530e4080cd150fa98/Erdos-132-grid/rare-distance-eisenstein-split-F4-closure-17.md), the raw file paths and Git object IDs are:

| Local name | Pinned input path under \(\mathrm{seven\mbox{-}distances/}\) | Git blob SHA |
|---|---|---|
| \(\texttt{L9.json}\) | \(\texttt{certificates/L9.json}\) | \(\texttt{1af9e30a2612fa9bbd7264b56d7a6e232ee03d31}\) |
| \(\texttt{solutions9.json}\) | \(\texttt{fifteen/solutions9.json}\) | \(\texttt{5ce4dbc4d289fea9be3faa707068c88035da2a5d}\) |
| \(\texttt{L10.json}\) | \(\texttt{data/L10.json}\) | \(\texttt{b49a49d183e5d6a8187af99674c472ea651765d8}\) |
| \(\texttt{solutions.json}\) | \(\texttt{data/solutions.json}\) | \(\texttt{1846a0723a220a7f1db69ff42a62055ca57402cb}\) |

The [exact original census](https://github.com/blakestone-x/math/blob/2b92b8db91779ada722ac49530e4080cd150fa98/Erdos-132-grid/verify_eisenstein_split_catalog_17.js), [quadratic Gram and grid verifier](https://github.com/blakestone-x/math/blob/2b92b8db91779ada722ac49530e4080cd150fa98/Erdos-132-grid/verify_quadratic_rare_distance_catalog_17.js), and [cubic Gram verifier](https://github.com/blakestone-x/math/blob/2b92b8db91779ada722ac49530e4080cd150fa98/Erdos-132-grid/verify_cubic_rare_distance_catalog_17.js) independently extract the census, arithmetic fields and Gram classes from those inputs. The [new local verifier](verify_split_F8_catalog_closure_17.js) checks the actual Git hashes, the quintic polynomials and generators, both possible labeled octagon realizations, the exact square grid, and the remaining weighted-axis splits. These replays verify the used records and deductions; they do not independently prove the completeness of the upstream geometric catalog.

Here are all at-most-five-color records, with indices zero-based:

| Field / shape type | At 9 points | At 10 points |
|---|---|---|
| Rational, Gram \([3]\) | 48 records | 15 records |
| Rational, Gram \([1]\) | ID 84, square grid | none |
| \(\mathbb Q(\sqrt2)\) | ID 0, Gram \([1]\), octagon plus center | none |
| \(\mathbb Q(\sqrt3)\) | ID 123, Gram \([1]\) | none |
| \(\mathbb Q(\sqrt5)\) | IDs 49, 143 | IDs 19, 63 |
| Cubic, Gram \([3]\) | IDs 97, 219 | ID 62 |
| Quintic | ID 286 | ID 139 |
| Flexible | ID 124 | none |

## 2. Local exclusions of old axes of size nine or ten

We rule out every table entry except the nine-point square grid and the nine-point octagon plus center. An original axis uses only the five deeper colors, so this will force axis cap nine.

- **Gram \([3]\):** splitting would put \(\sqrt{-3}\) in \(K\), hence a primitive cube root. Its reduction would be a root of \(X^2+X+1\) in \(\mathbb F_8\), impossible. This rules out all 63 rational Gram-\([3]\) records and the three exact cubic Gram-\([3]\) records. Square classes persist after scalar extension from the checked ratio field.
- **Gram \([1]\) over \(\mathbb Q(\sqrt3)\):** splitting would give \(i\in K\), while the exact old ratio field contains \(\sqrt3\). Their product gives the same forbidden \(\sqrt{-3}\). Similarly, \(\sqrt5\notin K\), because the integral element \((1+\sqrt5)/2\) would reduce to a root of \(X^2+X+1\). Thus all four \(\sqrt5\) records are forbidden, independently of their Gram classes.
- **Quintics:** the ratio lists for IDs 286 and 139 contain the exact polynomial generator (coefficient vector \((0,1,0,0,0)\) in the power basis). The generator polynomials are
  \[
  \begin{aligned}
     x^5-14x^4+41x^3-40x^2+12x-1 &\quad (9{:}286),\\
     x^5-12x^4+40x^3-41x^2+14x-1 &\quad (10{:}139).
  \end{aligned}
  \]
  Their reductions \(x^5+x^3+1\) and \(x^5+x^2+1\) have no root in \(\mathbb F_2\), and have remainders \(x+1\) and \(1\) on division by the only irreducible quadratic \(x^2+x+1\). Thus both reductions are irreducible of degree five: any reducible quintic has a factor of degree at most two. Since the original polynomials are monic integral, any root in \(K\) is integral and would reduce to a root in \(\mathbb F_8\), impossible since \(5\nmid3\). This exclusion is purely local and permits arbitrary base ramification. For a global sextic ratio field the same records are also prohibited by degree divisibility, \(5\nmid6\).
- **Flexible ID 124:** the exact affine-lattice family checked in the original census has coordinates \(a_j(s)+b_j(s)\omega\) with \(a_j,b_j\in\mathbb Q[s]\) and \(\omega=(1+\sqrt{-3})/2\). In that model the five squared values are
  \[
    L_0=s^2+3,\quad L_1=s^2+6s+21,\quad L_2=s^2+6s+9,\quad L_3=12,\quad L_4=s^2+12s+39 .
  \]
  The ratios \(L_3/L_0\) and \(L_2/L_0\) show \(s\in F\): recover \(L_0=12/(L_3/L_0)\), then \(L_2\), and \(6s=L_2-L_0-6\). The model thus has Gram class \([3]\) over the actual containing field, not merely some uncontrolled extension. It is excluded as above. The census checks all 36 squared pair expressions against the catalog mask.

Thus no old-color axis can contain ten points. Every old-color axis of nine points is either ID 84 or ID 0. ID 0 is **not discarded** merely because it needs both \(\sqrt2\) and \(i\); those can occur when the base is sufficiently ramified. In a sextic completion with residue degree three they cannot occur simultaneously: they generate \(\mathbb Q_2(\zeta_8)\) with \(\zeta_8=(1+i)/\sqrt2\), totally ramified quartic by the Eisenstein polynomial \((X+1)^4+1\), whereas \(e(K/\mathbb Q_2)\) is one or two. The general proof instead treats the octagon geometry directly.

## 3. Exact allowed digit partitions of the two nine-point shapes

For ID 84 the checked grid coordinates are \(\{0,1,2\}^2\) up to similarity. Transfer the complex template \(x+iy\) into either split projection with an affine multiplier; an orientation reversal just conjugates the template. The multiplier has nonnegative valuation since template differences include a unit (1) and actual projected differences are integral. If it is a unit, \(i\equiv1\) gives the two parity digit classes \(x+y\bmod2\), of sizes five and four. If its valuation is positive, all projected digits are the same. Thus on a fixed original axis this old nine-point grid occupies either one site of size nine or a \(5+4\) pair of sites.

For ID 0 the exact squared palette has entries \(1,4,4-u,u,2\), \(u^2-4u+2=0\). Its index-0 point is at squared distance 1 from each other point. For \(u=2+\sqrt2\) the shorter outer-edge colors follow the cyclic order \(1,3,8,6,2,5,7,4\) around that center; for \(u=2-\sqrt2\) the order is \(1,5,8,4,2,3,7,6\). The new verifier checks every outer chord at each cyclic separation (squared gaps \(2-\sqrt2,2,2+\sqrt2,4\)), as well as the eight radii. Thus the full squared matrix gives a regular octagon plus its center, not another shape of the same five colors. The first label order is illustrated here:

\[
\begin{array}{ccccc}
 &&8&&\\
 &6&&3&\\
 2&&0&&1\\
 &5&&4&\\
 &&7&&
\end{array}
\]

Under either split projection the complex affine template is \(\{0\}\cup\{\zeta^j:0\le j<8\}\) with \(\zeta\) primitive eighth root (the side-vector ratio supplies it in the metric field). Every \(\zeta^j\) reduces to 1, since its order divides a power of two and the residue multiplicative group is odd. The center-to-vertex difference is a unit in the template, so the actual affine multiplier has nonnegative valuation. If that multiplier is a unit, the eight outer vertices share one digit and the center occupies a different one; if not, all nine digits agree. Thus this shape on a fixed axis has either one site or a partition \(8+1\), with the singleton the circumcenter.

## 4. The only cap-nine weights cannot realize these shapes

Use the exact one-residue boards from the [three-root frontier](https://github.com/blakestone-x/math/blob/6e6d05374cc1502b50d49159238e143e47154967/Erdos-132-convex-lattice/rare-distance-split-F8-q3-weighted-frontier-17.md). Its normalization places pivot weight \(C\) at \((0,0)\), shoulder weights \(A,B\) at \((0,1),(1,0)\), and outsider weight \(t\), when positive, at \((1,1)\); take \(A\le B\). With the new old-axis cap nine, only three of the nine canonical weight rows survive. The new verifier checks their pairs of size-nine axis splits:

| Diameter level | \((t,C,A,B)\) | Partitions on the two size-nine axes |
|---|---|---|
| Root | \((2,2,6,7)\) | \(2+7,\ 2+7\) |
| Root | \((2,3,6,6)\) | \(3+6,\ 3+6\) |
| Deeper | \((1,1,7,8)\) | \(1+8,\ 1+8\) |

The first two rows are impossible: neither \(2+7\) nor \(3+6\) occurs for either allowed nine-point shape. In the final row the two size-nine axes are the column \(0\) and row \(1\), intersecting exactly in all eight points of site \(B=(1,0)\):
\[
  \begin{array}{c|cc}
        & y=0&y=1\\ \hline
     x=0& C=1 & A=7\\
     x=1& B=8 & t=1
  \end{array}.
\]
Both axes must be the octagon-plus-center alternative, since neither has \(5+4\). In each the same eight points of \(B\) are its outer regular octagon. The two different singleton sites would then both be its unique circumcenter, impossible. This exhausts the last three-root boards and proves the restricted split residue-F8 closure.

## Exact replay

Fetch the four raw JSON files at the pinned upstream commit above. The following Node.js 18+ commands use no other packages or data:

    node verify_eisenstein_split_catalog_17.js L9.json solutions9.json L10.json solutions.json
    node verify_quadratic_rare_distance_catalog_17.js L9.json solutions9.json L10.json solutions.json
    node verify_cubic_rare_distance_catalog_17.js L9.json solutions9.json L10.json solutions.json
    node verify_split_F8_catalog_closure_17.js L9.json solutions9.json L10.json solutions.json
    node verify_split_F8_q3_weighted_frontier_17.js

The first three scripts are linked to immutable versions in Section 1. The final two verify the pinned raw shapes and the separate exact finite weighted reduction. No replay of a real-coordinate search is required for the cap-nine argument.
