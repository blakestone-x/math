# Six root colors are necessary in the split dyadic quartic case

**Reduction.** In the remaining split dyadic \(\mathbb F_{16}\) quartic case for a hypothetical 17-point Erdős–Pach counterexample, the root cannot contain exactly five actual colors all of which are frequent. Together with the [five-root-with-diameter theorem](rare-distance-f16-five-root-with-diameter-17.md) and the prior smaller-palette exclusions, this leaves **only six or seven actual root colors**, of which at least five are frequent. This does not establish a full quartic exclusion.

For five frequent colors and the diameter deeper, the pair total is \(90\le R\le96\): at least \(5\cdot18\) root pairs, and at least \(2\cdot18+4\) deeper pairs. Each row and column uses at most the three deeper colors, so has population at most seven. The minimum-root-degree pivot has degree \(t\le11\). At \(t=0\) the root count \(AB\) between its two shoulders is at most \((7-C)^2\le36\), impossible. An empty shoulder is [independently excluded](rare-distance-f16-q5-empty-shoulders-17.md) by the centered-hexagon argument or the bounded induced rook board and exact digit checks. Thus \(t>0\) and both shoulders are occupied.

## 1. At most two active norm residues

Normalize the pivot and one occupied site in each shoulder to \((0,0),(0,1),(1,0)\). If the actual root norm residues lie in \(\{1,\lambda\}\), the [characteristic-2 support theorem](../Erdos-132-grid/rare-distance-split-root-two-frequent-17.md) places the board on exactly four sites. A rectangular support has \(R\le57\) by the [four-cell population bound](../Erdos-132-grid/rare-distance-f16-four-root-diameter-two-residues-17.md). Otherwise the outside cell is \((w,w)\) with \(w=1+\lambda,\ \lambda^2+\lambda+1=0\) and its \(Ct\) edges to the pivot cell constitute the entire residue-\(\lambda\) graph. As the axes have cap seven, \(C,t\le7\), and in fact \(C\le6\) because both shoulders are positive. Thus \(Ct\le42\).

If the residue carries one actual frequent color, then \(Ct\) cannot reach 18 by the monochromatic \(K_{2,3}\) obstruction. If it carries two frequent colors, \(Ct\ge36\) with both part sizes at most seven makes both parts at least six, impossible by the square-free two-color \(K_{4,5}\) bound. Three or more frequent colors require at least 54 pairs, also impossible. Hence at least three active residues are necessary.

## 2. Exact search of the remaining normalized supports

The [standalone checker](verify_f16_five_frequent_root_17.js) uses the same exact field, normalized site, and positive weight framework as the [five-root-with-diameter scan](rare-distance-f16-five-root-with-diameter-17.md), with the changes below.

For \(k=3,4,5\) active residues choose one palette representative under \(\mathbb F_{16}\) Frobenius, with 1 included. Choose both occupied shoulder digit sets containing 1 from the palette, retaining one order by axis swap, and require every shoulder product to lie in it. Enumerate all mutually compatible outside supports of size at most 11, ensuring all root pairs (both digits different) use residues in the palette, and every palette residue appears on at least one pair. This enumeration is by recursive compatible extension over a finite site list, not by assigning real points. We then enumerate positive integer site populations of total 17, row and column caps seven, outside population \(t\le11\) and a root-pair cap 96. At completion require that \(t\) is truly the minimum root degree across all occupied sites.

Allocate \(f_\lambda\ge1\) frequent colors to each active residue \(\lambda\), with \(\sum_\lambda f_\lambda=5\). With no root diameter, the necessary window is
\[
    18f_\lambda\le E_\lambda\le18f_\lambda+6,
\]
where \(E_\lambda\) counts all root pairs of that residue; the upper bound comes from overall root cap 96 and minimum 90. The same geometric constraints apply: monochrome \(K_{2,3}\) and \(K_4\) are forbidden; a monochrome triangle of sites cannot have a doubled cell (the squared length ratio 3 within the doubled cell would contradict the local root/deeper distinction); and a monochromatic frequent residue restricted to one additive \(\mathbb F_4\)-direction has at most 17 edges. A two-color residue cannot contain \(K_{2,9}\) or a square-free \(K_{4,5}\). No additional geometric constraint is used for a residue carrying three colors. For full statements and proofs of these tests and their application to weighted sites, see [the preceding five-color scan](rare-distance-f16-five-root-with-diameter-17.md).

Pruning uses site populations at least one for unassigned occupied sites. The partial residue counts, the common-neighbor weights, and assigned-site duplicate tests are necessary for all completions: later weights only increase the quantities tested against caps. The mono conditions are applied only to an allocation's monochromatic residues and the mixed conditions only to those with exactly two colors. This is a relaxation, not a claim that its intermediate valid boards are realizable.

| Active residues | Palette representatives | Shoulder branches | Supports | Static surviving allocations | Complete weighted assignments | Minimum-pivot-degree assignments | Full frequency-window allocations |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 25 | 111 | 5,191 | 40 | 0 | 0 | 0 |
| 4 | 94 | 856 | 694 | 575 | 76 | 40 | 0 |
| 5 | 257 | 5,112 | 13,770 | 143 | 0 | 0 | 0 |

There are therefore no weighted profiles in any of the last cases. This also accounts for the \(\mathbb F_4^\times\) residue palette when it occurs; unlike earlier separate scans, the monochrome direction test already excludes any needed mono frequency there. Combined with the analytic cases this finishes the exclusion of exactly five actual root colors, all frequent, independently of any geometric realization theory for the surviving six- or seven-color palettes.

Replay with Node.js 18 or later, no inputs or packages:

    node verify_f16_five_frequent_root_17.js
