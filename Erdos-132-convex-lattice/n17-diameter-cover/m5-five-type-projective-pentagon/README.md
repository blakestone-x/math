# Five factor types: the projective pentagon is impossible

**Theorem.** Consider five disjoint unit segments with ten distinct endpoints, every other endpoint distance strictly below one, and at most seven distinct nondiameter distances among those endpoints. These segments cannot have exactly five retained monic pair-factor types if their projective directions form a regular pentagon. By the [exact angular census](../m5-three-pair-factor-dimension/README.md), this is the entire branch with two shorter projective angles. This is a pure ten-endpoint restriction; no condition on seven additional N17 points is needed. It does not concern three or more angular values.

## Midpoint equations, including perpendicular pairs

Use the [exact block-factor convention and the linear midpoint atlas](../m5-four-type-fixed-four-angle-exclusion/README.md). The retained monic factor groups on any fixed named support are precisely the \(D_4\) orbits of the four cross-label slots; the standalone checker repeats the exact 75-assignment audit. Thus equal types give an isometry of the two marked segments, permitting endpoint swaps and a swap of segments. In particular a type has a definite shorter projective angle.

On the single regular pentagon support, partition the ten index pairs into exactly five nonempty types, without mixing angles. There are two angular classes of five pairs each; allow every nonempty split-size pair whose total is five. Use restricted-growth words for each split; quotient by the exact projective dihedral stabilizer of the support and by renaming the type classes. This gives an overcover; no realization is inferred from a partition alone.

Set \(z=e^{\pi \mathrm i/5}\), \(t=z+z^{-1}\), and the first midpoint \(m_0=0\). On a pair with the same type as a fixed reference pair the midpoint difference is \(\pm z^k\) times the reference difference, or \(\pm z^k\) times its conjugate. To enumerate all allowable transformations, try both source-segment orders and both determinant signs; test that the two unoriented reference directions map to the new directions. The possible source-pair reversal is absorbed by the overall sign. This produces four choices per nonperpendicular comparison and eight for a perpendicular comparison. In the real coordinate basis \(1,z\), multiplication by \(z\) and conjugation act respectively by
\[
 (x,y)\mapsto (-y,x+ty),\qquad
 (x,y)\mapsto (x+ty,-y).
\]
Each branch is thus a homogeneous eight-column row system over \(\mathbb Z[t]\).

The coefficient modulus is \(t^2-t-1\), with its largest real root selected. The modular evaluation \(t\mapsto1276\bmod2011\) is only a screen: a full-rank modular minor implies full rank in the exact coefficient field, since the original rows are integral polynomials in \(t\). Every remaining system is solved exactly over the physical field. For basis caching, an exact candidate cached under the modular echelon key is reused only after every vector is tested against every new exact row and its dimension equals the modular nullity, an upper bound on the exact nullity. Otherwise exact row reduction constructs the basis. Repeated and zero midpoint differences are allowed in the overcover.

The all-zero branch cannot have five types: for equal midpoints, every cross square is \((1-\cos\theta)/2\) or \((1+\cos\theta)/2\), each occurring on an opposite pair of slots, where \(\theta\) is the shorter projective angle. The \(D_4\) block type then depends only on \(\theta\), including \(\theta=\pi/2\). There are only two angle classes here. This also justifies discarding the zero parameter tuple in a nonzero subspace.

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

There are 94 canonical candidate type refinements, giving 9,206 modular leaves. Exact row reduction and duplicate removal give 96 midpoint lines and 45 planes; 76 lines and 34 planes still have five provisional types initially. The 45 exact planes are sorted by a canonical coefficient tuple and split into four shards by index modulo four.

| Shard | Exact palette-ideal nodes | Terminal survivors |
| --- | ---: | ---: |
| Lines | 1,195 | 0 |
| Plane 0 | 1,159 | 0 |
| Plane 1 | 1,189 | 0 |
| Plane 2 | 1,159 | 0 |
| Plane 3 | 1,263 | 0 |
| Total | 5,965 | 0 |

No palette terminal survives in any shard. The full source runs in SymPy 1.14. The default run prints the exact receipt. For independent parallel runs, use '--audit' for the block-factor audit and 'lines', 'p0', 'p1', 'p2', 'p3' for the geometric shards. The default prints the modular atlas header once, followed by the geometric shard outputs in that order; independent shard runs repeat the same atlas header.
