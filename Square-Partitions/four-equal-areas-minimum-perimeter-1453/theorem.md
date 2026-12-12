# Least perimeter of four equal-area regions in a square

**Theorem.** Let four measurable sets partition the open unit square up to null sets, with each area 1/4. Count each internal interface once by taking half the sum of their relative perimeters. Then the exact minimum is

    L* = √2 + √(1 + π/3 − √3) = 1.9755928847815005159… .

Equivalently, the minimum of the sum of their planar perimeters is

    4 + 2√2 + 2√(1 + π/3 − √3) = 7.9511857695630010318… .

Regions need not be connected and no smoothness, equilibrium or symmetry assumption is imposed. The sum-of-perimeters normalization follows by extending each indicator by zero outside the square: along the square walls the traces sum to one, while internal interfaces are counted twice. Infinite-perimeter cases are immediate. The result concerns the minimum value; the proof does not claim uniqueness over all measurable partitions.

## Proof map

1. [Candidate and area computation](candidate.md). A straight diagonal segment connects two junctions; four circular arcs meet the walls orthogonally. The four areas are exactly 1/4 and the length is L*. In the notation below 2 sin θ cos θ=1/2 and cos θ−sin θ=1/√2, for θ=π/12; with K=cos θ+θ/sin θ−sin θ−√2 this gives 4 sin θ K=1+π/3−√3.
2. [Connected finite networks](connected.md). Relative isoperimetry forces a single tree with one wall tip per side. Two explicit vector fields calibrate the opposite corner cells of this tree; projecting the fifth edge onto the diagonal supplies the remainder of L*. No symmetry is assumed in the lower bound.
3. [Disconnected finite networks](disconnected.md). Keep the biggest connected component of each label. Relabeling the remaining components into neighboring cores saves more perimeter than the perturbed-area corner bound can lose. Separate inequalities exclude the other repaired topologies. This gives a strict bound for disconnected finite networks.
4. [Finite-perimeter extension](density.md). Strict polyhedral approximation and exact area repair pass the bound to arbitrary finite-perimeter partitions. There is no appeal to regularity of a minimizer.

## Prior work used

- [OEIS A307235, Zhao Hui Du (2019)](https://github.com/oeis/oeisdata/blob/main/seq/A307/A307235.seq) records the exact candidate cut length and describes minimality under cut assumptions. The constant and candidate are prior work. The contribution here is the global lower bound for arbitrary finite-perimeter partitions.
- [Cox and Flikkema (2010)](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v17i1r45) computed numerical candidates for confined equal-area partitions. This note addresses the square with four chambers, not the whole-plane cluster or sphere problem.
- [Brezis and Bruckstein (2021)](https://www.numdam.org/item/10.5802/crmath.243.pdf) give the sharp relative isoperimetric profile of the square.
- [Braides, Conti, and Garroni (2017)](https://arxiv.org/abs/2105.14530) give the polyhedral density theorem used in step 4.

This is an analytic proof, not a numerical search. No priority claim is made.

See also the [companion provenance note](../three-equal-areas-minimum-perimeter-1468/prior-art.md) for the pre-OEIS D447 and Baumann sources for the double-Y formula.
