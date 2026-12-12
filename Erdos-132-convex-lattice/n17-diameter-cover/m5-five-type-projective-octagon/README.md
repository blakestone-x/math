# Five factor types: the fixed four-angle /8 spectrum is impossible

**Theorem.** Consider five disjoint unit segments with ten distinct endpoints, every other endpoint distance strictly below one, and at most seven distinct nondiameter distances among those endpoints. These segments cannot have exactly five retained monic pair-factor types if their four shorter projective angles, in units of the projective circumference, are \(\{1,2,3,4\}/8\). This is a pure ten-endpoint restriction; no condition on seven additional N17 points is needed. It does not close other angular spectra.

## Midpoint equations, including perpendicular pairs

Use the [exact block-factor convention and the linear midpoint atlas](../m5-four-type-fixed-four-angle-exclusion/README.md). The retained monic factor groups on any fixed named support are precisely the \(D_4\) orbits of the four cross-label slots; the standalone checker repeats the exact 75-assignment audit. Thus equal types give an isometry of the two marked segments, permitting endpoint swaps and a swap of segments. In particular a type has a definite shorter projective angle.

For each canonical five-subset of the projective residue circle modulo 8 having this angle spectrum, partition its ten pairs into exactly five nonempty types, without mixing angles. Every support has four angle classes, so in each partition exactly one angular class is split into two types. Use restricted-growth words for each split; quotient by the exact projective dihedral stabilizer of the support and by renaming the type classes. This gives an overcover; no realization is inferred from a partition alone.

Set \(z=e^{\pi \mathrm i/8}\), \(t=z+z^{-1}\), and the first midpoint \(m_0=0\). On a pair with the same type as a fixed reference pair the midpoint difference is \(\pm z^k\) times the reference difference, or \(\pm z^k\) times its conjugate. To enumerate all allowable transformations, try both source-segment orders and both determinant signs; test that the two unoriented reference directions map to the new directions. The possible source-pair reversal is absorbed by the overall sign. This produces four choices per nonperpendicular comparison and eight for a perpendicular comparison. In the real coordinate basis \(1,z\), multiplication by \(z\) and conjugation act respectively by
\[
 (x,y)\mapsto (-y,x+ty),\qquad
 (x,y)\mapsto (x+ty,-y).
\]
Each branch is thus a homogeneous eight-column row system over \(\mathbb Z[t]\).

The coefficient modulus is \(t^4-4t^2+2\), with its largest real root selected. The modular evaluation \(t\mapsto583\bmod2017\) is only a screen: a full-rank modular minor implies full rank in the exact coefficient field, since the original rows are integral polynomials in \(t\). Every remaining system is solved exactly over the physical field. For basis caching, an exact candidate cached under the modular echelon key is reused only after every vector is tested against every new exact row and its dimension equals the modular nullity, an upper bound on the exact nullity. Otherwise exact row reduction constructs the basis. Repeated and zero midpoint differences are allowed in the overcover.

The all-zero branch cannot have five types: for equal midpoints, every cross square is \((1-\cos\theta)/2\) or \((1+\cos\theta)/2\), each occurring on an opposite pair of slots, where \(\theta\) is the shorter projective angle. The \(D_4\) block type then depends only on \(\theta\), including \(\theta=\pi/2\). There are only four angle classes here. This also justifies discarding the zero parameter tuple in a nonzero subspace.

## Exact short/long interval guard

For a two-segment block, orient its unit vectors \(u,v\) so \(c=u\cdot v=\cos\theta\geq0\). Let \(p\) be the midpoint difference and \(A=(u+v)/2,\ B=(u-v)/2\). The four cross lengths are the norms of \(p\pm A,p\pm B\). Both long squares \(|p\pm A|^2\) are below one, so
\[
 |p|^2+2|p\cdot A|<1-|A|^2=|B|^2.
\]
This gives each long square strictly greater than \(|A|^2-|B|^2+2|p|^2\ge c\). It also gives \(|p|<|B|\), so each short square is strictly less than \(4|B|^2=2(1-c)\). Thus the respective squared ranges are
\[
  (c,1),\qquad(0,\min\{1,2(1-c)\}).
\]
The constant term of a cross polynomial (its value at zero midpoint displacement) distinguishes long from short for \(c>0\). Perpendicular blocks use the original open interval \((0,1)\). All endpoint comparisons of these bounds use exact signs in the indicated embedding of the coefficient field.

## Exact palette exhaustion

In each surviving line or plane the 40 cross squares are quadratic polynomials in the free parameters. At the zero ideal and after each imposed coincidence, reduce the polynomials by the exact Gröbner basis. Assign provisional labels to the distinct remainders; their actual specializations can only **merge** provisional labels, never split them. Two provisionally dihedral-equivalent blocks remain equivalent at a specialization. Thus any node with fewer than five provisional block types is impossible for the exact five-type problem.

Reject an inconsistent ideal, the origin, and any cross polynomial forced to an inadmissible constant. Intersect the open short/long ranges of all slots having the same remainder. An empty intersection proves that the ideal is unphysical. With at least eight different remaining polynomials, choose eight. Any point using at most seven squared distances must make two of these coincide, so branch on all such differences except those excluded by disjoint ranges or a nonzero constant difference. Gröbner bases and all remainder identities are exact in the coefficient field, and accidental further equality on a specialization is always allowed. In one parameter the new ideal generator is simply the monic gcd; in two the checker computes a new Gröbner basis. A nonzero remainder adds a strict ideal inclusion, and the computation records every distinct visited ideal.

| Canonical /8 support | Exact lines | Exact planes | Palette-ideal nodes | Terminal survivors |
| --- | ---: | ---: | ---: | ---: |
| \(0,1,2,3,4\) | 34 | 14 | 1,378 | 0 |
| \(0,1,2,3,5\) | 16 | 4 | 536 | 0 |
| \(0,1,2,4,5\) | 32 | 4 | 734 | 0 |
| \(0,1,2,4,6\) | 42 | 14 | 1,770 | 0 |
| \(0,1,3,4,6\) | 34 | 14 | 1,850 | 0 |
| Total | 158 | 50 | 6,268 | 0 |

There are 41 compatible type refinements across the five direction supports, with 6,740 modular leaf branches. Of the exact 158 lines and 50 planes, 148 and 46 respectively have exactly five provisional types at the initial node.

No palette terminal survives, so no shape with the specified angular spectrum can have the required palette. The full source runs in SymPy 1.14. The default run prints the exact receipt. The optional '--audit' mode prints the block-factor audit alone. Shards '0' through '4' use the corresponding support in the displayed order. Each independent support shard prints the same modular atlas header, then its support row and subtotal; the default prints the atlas once, all support rows, and the total.
