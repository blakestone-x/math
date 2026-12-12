# Six frequent roots require an empty pivot shoulder

**Reduction.** In a hypothetical 17-point real-quartic Erdős–Pach counterexample of split dyadic residue \(\mathbb F_{16}\) type, if the root consists of exactly six actual colors, all frequent (so the diameter is deeper), a minimum-root-degree pivot cannot have both of its exclusive shoulders occupied. This does not address the empty-shoulder case by itself.

The root pair count is \(108\le R\le114\), since there are six root colors of multiplicity at least 18 and the deeper layer contains one frequent color and the diameter, of total multiplicity at least 22. Every row/column uses only the two deeper colors and has population at most five. If \(t=0\) for the minimum root degree then \(R=AB\le16\) from the axis caps, impossible. In the present subcase \(t>0\) and both shoulders are occupied, so normalize one site on each of them with the pivot to \((0,0),(0,1),(1,0)\), as usual.

For at most two active root residues, the [four-cell support theorem](../Erdos-132-grid/rare-distance-split-root-two-frequent-17.md) gives either a rectangle with \(R\le57\), or a nonrectangle whose outside site is isolated in its row/column, so \(t\le5\). In the nonrectangle \(R=AB+t(17-t)\le4\cdot4+5\cdot12=76\), since the two shoulder populations are at most four. Thus there are at least three active residues.

## Two necessary weight branches

If every axis population is at most three, simply use the cap three without any additional isolation assumption. Otherwise a 4-point axis subset uses only the two deeper colors. By [the exact four-point ratio theorem](four-point-two-color-ratios-17.md), the squared ratio is 2, 3, \(2+\sqrt3\) or \((3+\sqrt5)/2\). Ratio 2 would give a square, impossible in our split metric over an unramified dyadic quartic (it would force \(i\) in that completion). Ratio \(2+\sqrt3\) requires \(\sqrt3\), also absent in it. The two remaining ratios are dyadic units. Hence both deeper colors occur at the same positive product valuation, so the [equal-valuation argument](rare-distance-f16-six-root-with-diameter-17.md) applies unchanged: every cell with population at least two is isolated in its row and column. In this branch use axis cap five and force weight one for any nonisolated site. This split into branches does not assume any geometric feasibility of the remaining profiles.

## Exact scan

The [standalone verifier](verify_f16_six_frequent_positive_shoulders_17.js) uses the established finite-field normalization and support enumeration of the [six-root-with-diameter scan](rare-distance-f16-six-root-with-diameter-17.md), now with \(t\le13\), \(R\le114\), the above two weight branches, and six frequent root colors with no root diameter. For clarity: normalize residue palettes containing 1 up to Frobenius, enumerate nonempty shoulders containing the chosen sites up to axis swap, enumerate compatible outside site subsets, and weight with positive integers totaling 17. Each chosen residue must occur on a root pair. For each normalized support test allocations \(f_\lambda\ge1\), \(\sum f_\lambda=6\), with edge windows \(18f_\lambda\le E_\lambda\le18f_\lambda+6\), as total \(R\le114\). Monochromatic and biclique bounds are exactly those already proved in the earlier scan: at most 17 monochrome edges confined to one \(\mathbb F_4\)-direction, no mono \(K_4\), no doubled cell in a mono triangle because its inside squared length would equal 3 times the root color, no monochrome \(K_{2,3}\), and the two-color \(K_{2,9}\) upper cap. No constraint is imposed for three or more colors in one residue. The exact weight scan maintains unassigned occupied cells at lower-bound weight one for all upper bounds, and would require the pivot degree to be minimum on completion.

| Active residues | Supports | Static allocations, cap 3 | Static allocations, cap 5 and isolated multis | Completed weighted assignments, either branch |
|---:|---:|---:|---:|---:|
| 3 | 5,191 | 2,198 | 5,258 | 0 |
| 4 | 694 | 1,867 | 1,867 | 0 |
| 5 | 13,784 | 5,313 | 5,425 | 0 |
| 6 | 96,635 | 3,909 | 4,075 | 0 |

No real positions are enumerated and nothing is asserted from the intermediate support counts. In both branches not even a completed assignment survives the necessary upper bounds, so no frequency-lower-bound or final geometric check is needed.

Replay with Node.js 18 or later, no packages or data:

    node verify_f16_six_frequent_positive_shoulders_17.js

An empty shoulder (the only situation not addressed here) would require \(t=12\) or \(13\), because the pivot axis population \(17-t\) then is at most five.
