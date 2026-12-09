# Exactly four factor types: the fixed two- and three-angle spectra are impossible

**Theorem.** Let five disjoint unit segments have ten distinct endpoints in the plane and let every other pair of endpoints have distance strictly below one. Suppose the 40 nondiameter pairs take at most seven values and the ten pairs of unit segments have exactly four retained monic pair-factor types. Then the projective directions cannot use only two or three shorter angular distances. This is a pure endpoint exclusion; it needs no assumption about the other seven points in an N17 matching configuration.

The [exact direction census](../m5-three-pair-factor-dimension/README.md) gives all supports with two or three angular distances: the full projective pentagon, a five-subset of the projective hexagon, or a five-subset of the projective heptagon. Their spectra are, respectively, \(\{1,2\}/5,\{1,2,3\}/6,\{1,2,3\}/7\), in units of the projective circumference. The [fixed four-angle packet](../m5-four-type-fixed-four-angle-exclusion/README.md) treats three different spectra and is not used as an exclusion premise here. It gives the detailed framework for the exact checks below. The included checker is standalone.

## Direction and type templates

The Gram determinant defines a retained monic factor in the actual named squared-distance labels, after removing affine factors of strict sign on the open unit box. Equal types are exactly the dihedral orbits of the four cross slots of a two-segment block. The eight permutations permute the two unordered opposite pairs; they are precisely the independent endpoint swaps and the exchange of the two segments. The checker independently factors all 75 ordered assignments to full supports of size 1 through 4; the exact match counts between factor groups and orbits are \(1,4,6,3\). Therefore a type carries the complete marked two-segment metric and determines its shorter projective angle.

Enumerate the five-subsets of the direction residue circle modulo translation and reversal. On each support refine the angle partition on the ten index pairs into exactly four nonempty classes. No class merges unequal angles, but an angular class may split into two or even three factor classes. Canonicalize the split partitions under the stabilizer of the direction support and relabel the classes by first occurrence. This gives the full overcover; refinements not realized by any locations do not affect the exclusion.

Put \(z=e^{\pi\mathrm i/n}\), \(t=z+z^{-1}\), and \(m_0=0\). A pair \((i,j)\) in the same type as its representative \((a,b)\) is congruent to the latter by the complete block metric. Thus its midpoint difference is one of
\[
  \pm z^k(m_b-m_a),\qquad \pm z^k\overline{(m_b-m_a)}.
\]
Here \(k\) and the determinant sign are determined by trying both orders of \((a,b)\) and testing both images of the two projective directions; the overall sign also accommodates the source-pair reversal. Choosing one equation for each nonrepresentative block gives eight-column midpoint systems over the integral order \(\mathbb Z[t]\), using the coordinate basis \(1,z\). Multiplication by \(z\) acts by \((x,y)\mapsto(-y,x+ty)\), and conjugation by \((x,y)\mapsto(x+ty,-y)\). The perpendicular case (possible for \(n=6\)) has eight compatible orthogonal choices instead of four and is included.

| \(n\) | Exact modulus for \(t\) | Modular screen \((p,t\bmod p)\) |
| ---: | --- | ---: |
| 5 | \(t^2-t-1\) | \((2011,1276)\) |
| 6 | \(t^2-3\) | \((2017,258)\) |
| 7 | \(t^3-t^2-2t+1\) | \((2003,1836)\) |

The physical \(t\) is the largest real root of the exact minimal polynomial. The modular rank screen only deletes branches displaying eight independent rows: their determinant is nonzero modulo the stated good specialization, hence nonzero over the physical field. It never treats modular rank loss as exact rank loss. All remaining branches are solved over the coefficient field. To reuse a known basis, the checker verifies all its vectors satisfy all rows in exact coefficients and its dimension equals the modular nullity, an upper bound on the exact nullity. Thus all actual nonzero midpoint subspaces survive.

All-zero midpoint coordinates are impossible even without the N17 cocircularity result. If the midpoints coincide, the two cross values for angle \(\theta\) are \((1-\cos\theta)/2\) and \((1+\cos\theta)/2\), each occupying an opposite pair, or all four the same for a perpendicular angle. Hence there is just one factor type per angular class, so at most three total. This also justifies the origin exclusion in the palette recursion.

| \(n\) | Dihedral supports | Type refinements | Modular leaf branches | Exact lines | Exact planes |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 5 | 1 | 37 | 5,560 | 12 | 6 |
| 6 | 1 | 11 | 1,110 | 38 | 10 |
| 7 | 3 | 27 | 3,810 | 12 | 6 |

## Palette constraints and the pentagon type guard

On each exact line or plane, evaluate the endpoints \(m_j\pm z^{q_j}/2\) and their 40 cross squares as quadratic polynomials in the one or two free real parameters. Starting with the zero ideal, reduce these by the exact Gröbner basis in the coefficient field. Dismiss an inconsistent ideal, the origin, or a cross value forced to be 0 or 1. Otherwise, if at least eight distinct remainder polynomials are present, a putative seven-value realization forces a coincidence within any selected eight. Branch on all their pair differences (nonzero constant differences can be omitted), computing the new exact bases and identifying duplicates. This covers every specialization adding more coincident labels. Residue equality always implies actual equality on that ideal, not conversely.

The heptagon has no remaining terminal. The hexagon has 24 terminal ideals with linear bases determining exact isolated field-valued parameter tuples. Direct evaluation excludes all 24 by a cross square strictly greater than 1.

The pentagon has 38 terminal ideals, including positive-dimensional ones. At such a terminal assign a provisional label to each distinct remainder polynomial of the cross squares. Put those labels back into the **original ordered slots** of all ten blocks and count their dihedral orbits. At any parameter in that locus, the actual numerical labels are obtained by possibly merging provisional labels. Every two provisionally dihedral-equivalent blocks remain equivalent after those merges. Therefore the number of actual factor types is at most the quotient orbit count. The checker excludes 36 terminal ideals with at most three such orbits, including every positive-dimensional one. It does not incorrectly treat distinct residue classes as distinct values at all points. The last two terminal ideals have linear bases giving isolated parameter tuples, and direct evaluation again finds a cross square strictly greater than 1 at each.

All field-valued sign comparisons use rational isolation of the largest real root of the stated coefficient modulus and rational interval Horner evaluation. There is no numerical approximation, little-o tolerance, or assumed ideal radicality. A polynomial lying in the ideal, which is all the proof needs for residue equivalence, vanishes on the entire common zero set.

| \(n\) | Exact palette-ideal nodes | Palette terminals | Dropped for \(\leq3\) types | Dropped for above-diameter cross square |
| ---: | ---: | ---: | ---: | ---: |
| 5 | 2,305 | 38 | 36 | 2 |
| 6 | 5,248 | 24 | 0 | 24 |
| 7 | 2,174 | 0 | 0 | 0 |

No parameters survive. Together with the separate fixed four-angle packet, this removes every fixed angular spectrum for exactly four types in the N17 five-diameter matching branch. The continuous angular families and all branches with five or more types are outside this packet.

## Replay

Use SymPy 1.14. The standalone program with no arguments emits the attached receipt. It can also run the independent shards '--audit', '5', '6', and '7'; concatenating their standard outputs in that order reproduces the receipt.
