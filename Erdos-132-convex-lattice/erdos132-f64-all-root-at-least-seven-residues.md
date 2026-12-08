# An all-root F64 palette needs at least seven active residues

**Scope.** Consider the split unramified dyadic residue-\(\mathbb F_{64}\) model on 17 points, **every pair root**. Let the active product palette have full affine span over both \(\mathbb F_4\) and \(\mathbb F_8\), as in the earlier [full-subfield-affine-span reduction](erdos132-f64-all-root-full-subfield-affine-span.md). Then at least seven distinct product residues are active. In a hypothetical eight-color example, there are therefore either eight monochromatic hues, or seven hues with only one containing two actual squared colors. The computation does not address the remaining seven/eight-hue boards, a deeper layer, or sextic closure.

## A small pair normalization

All root means both residue projections are injective. Translate and scale the two coordinates independently to take an ordered pair of sites to \((0,0),(1,1)\). If \(r_0\) is their original product hue, this multiplies every hue by \(r_0^{-1}\); the normalized palette \(R\) contains 1. For any other site \((x,y)\), let \(r,s\) be its respective product hues to the two anchors. Then
\[
 xy=r,\qquad (x+1)(y+1)=s,\qquad x+y=r+s+1 .
\]
For each ordered choice \(r,s\in R\), the coordinates are ordered roots of a fixed quadratic. There are at most two choices, and no valid candidate shares a coordinate with an anchor. In the exact checker the candidate table is formed once by evaluating these two products on all \(x,y\notin\{0,1\}\). A candidate is included for a unique table entry.

The product graph on this candidate pool joins sites whose mutual product lies in \(R\). Membership in \(R\subset E^\times\) already enforces that both projections differ. Thus a 17-site board would yield a 15-vertex clique in one such graph. The input pool size is not a clique bound.

## Scalar/Frobenius orbits and exact coverage

For palette size \(h\), start from all \(\binom{62}{h-1}\) sets containing 1. An actual palette by definition uses every element. In particular, **any** \(r\in R\) is the hue of an available anchor pair, so the same board can be normalized using that pair and the new palette is \(R/r\). Applying any residue Frobenius power to coordinates gives the transformed palette \((R/r)^{2^j}\), \(0\le j<6\). Conversely the displayed sets are exactly the scalar/Frobenius orbit members that contain 1. This justifies inspecting one palette from each orbit; it does not assume any symmetry of a fixed real realization. Full affine spans over both subfields are invariant under these operations.

The checker visits normalized palettes in increasing tuple order, marks all orbit members when an unmarked one first appears, and applies the two affine-span tests to its representative. The bitset uses the combinadic rank of the sorted remaining labels \(a_1<\cdots<a_{h-1}\) in \(\{2,\ldots,63\}\),
\[
       \sum_{i=1}^{h-1}\binom{a_i-2}{i}.
\]
This is colexicographic rank (fixing successive largest labels counts the preceding smaller combinations), hence bijective onto the bitset indices \(0,\ldots,\binom{62}{h-1}-1\). The replay verifies that exactly that many indices are marked. The binomial table, all finite-field products, and all span tests are exact; the field implementation directly verifies every nonzero inverse.

The clique recursion greedily partitions each available subgraph into independent color classes. A clique in the prefix through class \(j\) has size at most \(j\). Recursing backwards through the class-ordered vertices, with previously listed neighbors as the possible continuation, enumerates every relevant extension. The color number only supplies an upper bound for pruning. It stops early if it reaches 15 outside vertices; no graph does so. Thus the reported maxima are exact for the finite product graphs considered, not claims of real realizations.

## Exact results

Full affine span over \(\mathbb F_4\) already forces \(h\ge4\). The remaining cases through six give:

| \(h\) | Covered palettes containing 1 | Scalar/Frobenius orbits | Both affine spans full | Max candidate pool | Clique nodes | Max total sites (including anchors) |
|---:|---:|---:|---:|---:|---:|---:|
| 4 | 37,820 | 1,607 | 1,202 | 32 | 4,103 | 16 |
| 5 | 557,845 | 18,689 | 17,758 | 48 | 83,029 | 16 |
| 6 | 6,471,002 | 180,069 | 178,410 | 66 | 1,357,417 | 16 |

The maximum-size histograms, one entry per full-span palette representative, are:
- \(h=4:\ 4:1139,\ 5:50,\ 7:6,\ 8:5,\ 16:2\).
- \(h=5:\ 4:14044,\ 5:3008,\ 6:31,\ 7:134,\ 8:443,\ 16:98\).
- \(h=6:\ 4:84513,\ 5:70396,\ 6:2153,\ 7:1851,\ 8:16823,\ 11:5,\ 16:2669\).

Run the standalone \(\texttt{node verify_f64_all_root_at_least_seven_residues_17.js}\) with no packages or input. The outer work is fixed by the three covered palette counts; each palette type has an explicit 20-million clique-node abort bound, and the exact combined replay visits 1,444,549 clique nodes. The checker asserts coverage, span counts, max pool sizes, histograms, and the absence of any 15-vertex outside clique.
