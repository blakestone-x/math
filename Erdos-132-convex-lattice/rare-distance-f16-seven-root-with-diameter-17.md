# Seven actual root colors cannot include the diameter

**Reduction.** In the split dyadic real-quartic Erdős–Pach #132 setting on 17 points, the root cannot consist of exactly six frequent colors and the diameter, leaving one frequent squared color deeper. The other seven-actual-color case, where the diameter alone is deeper, is handled by the [nonmatching](rare-distance-f16-seven-frequent-nonmatching-17.md) and [matching](rare-distance-f16-seven-frequent-matching-17.md) diameter reductions. This note treats only the root-diameter case.

## 1. Axis cap, pivot and fine-product shape

Use the [split normalization and core bounds](../Erdos-132-grid/rare-distance-split-root-two-colors-17.md). The two split coordinates are independently translated and divided by appropriate powers of the local uniformizer so as to be integral and nonconstant modulo that uniformizer. Their difference products equal a common nonzero scalar times the original squared colors. Root pairs are exactly the pairs that differ in both coarse residue digits, and their first product residue is the product of the two coarse differences. Deeper pairs share at least one coarse axis (and have positive product valuation).

In the present palette the root edge count \(R\) satisfies
\[
       112=6\cdot18+4\le R\le136-18=118.
\]
All deeper pairs have the same exact squared color, of one normalized valuation \(k\ge1\). Each axis uses this one length and therefore has population at most three. As in the [isolation argument](rare-distance-f16-six-root-with-diameter-17.md), any site of size at least two is isolated in both axes: if \(P,Q\) share a site and \(S\) shares exactly one axis with them, then the coordinate differences from \(P,Q\) to \(S\) along that shared axis have valuation \(k\), because the other differences have valuation zero. The ultrametric inequality makes the corresponding difference for \(P Q\) at least \(k\); its other coordinate difference has positive valuation, contradicting the common \(k\). One may use \(v(0)=+\infty\) in this inequality (in fact a coordinate difference of distinct points cannot be zero because its product with the other difference is a nonzero normalized squared length).

Choose a pivot of minimum root degree \(t\). The union of its axes has at most five inhabitants, so \(t\ge12\), while \(t\le\lfloor2R/17\rfloor\le13\). An empty exclusive shoulder would leave an axis of population \(17-t\ge4\), impossible. Both shoulders are therefore nonempty, the pivot itself is singleton by isolation, and all other sites on its axes are singleton as well. The respective shoulder sizes are \(2+2\) at \(t=12\), and \(2+1\) at \(t=13\) (swap axes if necessary).

For any axis of three singleton sites, consider the coordinate constant at its coarse digit, say \(U\), and the other, say \(V\). All three \(V\) digits are distinct. Subtract the pivot coordinate in \(U\) and divide by \(\pi^k\), where \(\pi\) is the local uniformizer. All three pair differences in this scaled \(U\) are units, because their raw \(V\) differences were units and their raw product valuation was \(k\). After subtracting the pivot in \(V\), the pair product residues in these fine-\(U\)/coarse-\(V\) coordinates are all one common nonzero \(\lambda\) (the exact deeper squared color times a common scale, divided by \(\pi^k\)). If the two nonpivot \(V\) digits after subtraction are \(u,v\ne0\), their fine \(U\) digits are \(\lambda/u,\lambda/v\). Their mutual product then gives
\[
       (u+v)(\lambda/u+\lambda/v)=\lambda
       \quad\Longrightarrow\quad
       (u/v)^2+(u/v)+1=0.
\]
Thus after normalizing one shoulder digit to 1, the other is one of the two primitive cube roots in \(\mathbb F_4^\times\). The same proof applies with \(U,V\) exchanged. Independent digit scales now give the seeds
\[
         (0,0),(0,1),(0,a),(1,0),\quad
         \text{and also }(b,0)\text{ when }t=12,
\]
with \(a,b\) primitive cube roots. The products between the two shoulders include 1 and \(a\), so the number \(h\) of active root residues is between two and seven.

## 2. Exact scan using only upper bounds and edge counts

The [standalone verifier](verify_f16_seven_root_with_diameter_17.js) checks the finite field in the basis \(\mathbb F_2[Z]/(Z^4+Z+1)\); the two cube roots have labels 6 and 7. It enumerates every active palette of size \(h\) containing 1, up to Frobenius, and all permitted choices of \(a\) and \(b\) with the above seed-compatibility condition. Applying Frobenius preserves product equations, rook adjacency and the full set of possible seed choices; it is a symmetry of the necessary descriptions.

There must be \(t\) outsiders, all occupying sites with both coordinates nonzero (outside both pivot axes). Enumerate every compatible outside support with weights one through three. Nonzero products between any distinct sites must lie in the palette. Zero products are allowed only with original row and column capacities three and the isolation condition: a site of weight greater than one cannot share either axis with a different occupied site. The recursion incrementally tallies the exact old deeper pair count \(D\) and root edge counts \(E_r\) by residue. On adding a site of weight \(w\) it contributes \(w\) times the sum of the existing populations on its two axes, plus \(\binom w2\), to \(D\). If the sum of remaining axis capacities cannot hold the needed weight, the branch is pruned; this is a pessimistic test only in the safe direction, using an *upper* bound on what can still be added. On completion require \(18\le D\le24\), and that every vertex have root degree at least \(t\). At a site of weight \(w\) with row and column populations \(r,c\), its deeper degree is \(r+c-w-1\), so the latter test is exact. The minimum is already attained at the pivot.

For each palette assign nonnegative integers \(f_r\) and \(d_r\in\{0,1\}\) with \(f_r+d_r\ge1\), \(\sum f_r=6\), and \(\sum d_r=1\), where \(d_r\) records the diameter. Set \(L_r=18f_r+4d_r\). A partial assignment can be pruned if any \(E_r\) exceeds \(L_r+\min(6,24-D)\). This is necessary since \(\sum L_r=112\), the final root count is at most \(118\) and also at most \(136-D\) for the current \(D\). At completion require
\[
       L_r\le E_r\le L_r+24-D.
\]
No additional cross-color or real-geometry tests are used.

| Minimum \(t\) | Active residues | Palettes | Seed choices | Largest candidate pool | Recursion nodes | Complete upper-test weights | Old count pass | Minimum-degree pass | Full frequency-window pass |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 12 | 2 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 12 | 3 | 25 | 4 | 9 | 4 | 0 | 0 | 0 | 0 |
| 12 | 4 | 94 | 12 | 9 | 12 | 0 | 0 | 0 | 0 |
| 12 | 5 | 257 | 72 | 10 | 72 | 0 | 0 | 0 | 0 |
| 12 | 6 | 508 | 220 | 12 | 1,035 | 0 | 0 | 0 | 0 |
| 12 | 7 | 761 | 516 | 17 | 62,774 | 335 | 120 | 120 | 0 |
| 13 | 2 | 4 | 1 | 0 | 1 | 0 | 0 | 0 | 0 |
| 13 | 3 | 25 | 8 | 9 | 8 | 0 | 0 | 0 | 0 |
| 13 | 4 | 94 | 42 | 9 | 42 | 0 | 0 | 0 | 0 |
| 13 | 5 | 257 | 146 | 11 | 218 | 0 | 0 | 0 | 0 |
| 13 | 6 | 508 | 365 | 15 | 2,356 | 0 | 0 | 0 | 0 |
| 13 | 7 | 761 | 654 | 20 | 191,950 | 2,003 | 120 | 0 | 0 |

The counts describe necessary normalized boards, not geometric solutions. No frequency assignment survives, excluding the root-diameter seven-color palette.

Replay with Node.js 18 or later, no packages or inputs:

    node verify_f16_seven_root_with_diameter_17.js
