# Rainbow four-isolate anchors are impossible for an eight-hue zero-intercept pair

**Theorem.** In the split all-root residue-\(\mathbb F_{64}\) eight-mono-hue full-affine branch of a hypothetical 17-point Erdős #132 counterexample, take an affine zero-intercept indicator of a pair \(\{d,s\}\) consisting of the diameter hue and a shorter hue. If its real two-color graph has four isolates, their six pair hues cannot all be distinct.

This is only a four-isolate rainbow exclusion. It does not address four-isolate sets with repeated hues, graphs with fewer isolates, the other affine intercept, or full dimension nine. The earlier [pair-isolate theorem](erdos132-f64-eight-hue-zero-intercept-pair-isolates.md) and [dimension-nine refinement](erdos132-f64-eight-hue-pair-four-isolates-dimension-nine.md) place four-isolate graphs in dimension nine, but the elementary filtering here does not need a chosen basis of that dimension or a search over dimension-nine digit sets.

## Six known hues, not a palette scan

There are exactly eight actual colors in this branch and each hue is mono. The eight homogeneous hue columns \((r,1)\) have exactly one nonempty kernel relation, their even zero-sum relation \(C_{\rm ev}\). The diameter belongs to it by the [even-circuit corollary](erdos132-f64-eight-hue-diameter-in-even-circuit.md). Since the pair indicator extends affinely, its parity on that relation is zero, so \(s\) belongs to \(C_{\rm ev}\) too. In particular the six nonselected hue columns have no even relation and are affinely independent (affine rank five). The pair's zero intercept means it is a nonzero linear trace functional on \(E\); all six nonselected hues are in its linear hyperplane of dimension five. Their linear span therefore also has dimension five.

All six distances between isolated anchors avoid \(d,s\). If those distances have six distinct hues, they give the entire nonselected palette \(H\) immediately. Every one of the thirteen other points has all four of its isolate-anchor hues in this same known \(H\), because the anchors are isolated in the selected graph. No choice of \(d,s\), hue palette completion, or extra points is enumerated.

## Exact finite coverage

Work in \(E=\mathbb F_2[X]/(X^6+X+1)\), using polynomial-bit encoding. The checker verifies the irreducibility criterion \(X^{64}\equiv X\), and relatively prime residues \(X^8-X\) and \(X^4-X\) against the modulus (the prime divisors of six are 2 and 3).

Choose any two of the four isolates. Translate the first to zero and independently scale both coordinates by the inverse corresponding coordinate of the other. These inverses exist by all-root. The two chosen digit anchors are now \((0,0)\) and \((1,1)\); the coordinate scaling multiplies all hues by the same nonzero field element, preserving the relevant ranks and incidences. The remaining two anchors \((a,b),(c,d')\) have coordinates in \(E\setminus\{0,1\}\). The six simultaneous Frobenius maps and the coordinate swap fix both chosen anchors, preserve the split product up to field automorphism, and preserve all ranks and common-root checks. Thus take the lexicographically least encoding \((a,b)\) in its orbit under these twelve operations. The fourth anchor \((c,d')\) then ranges over **all** coordinates in \(E\setminus\{0,1\}\) with \(c\ne a,\ d'\ne b\); only the case \((a+c,b+d')=(1,1)\) is removed, because it would violate the [pinned Sidon property](https://github.com/blakestone-x/math/blob/33b377bdffd6cc65d91ae90297b7951cd52ca03c/Erdos-132-convex-lattice/erdos132-f64-eight-mono-hues-sidon.md). This is a full cover, since the normalization acts on both remaining anchors together and the fourth is unrestricted after normalizing the third.

For every such quartet retain it only when its six product hues are distinct and have both ranks exactly five. Against the first two anchors, a possible outside site \((x,y)\) has values \(r=xy\in H,\ s=(x+1)(y+1)\in H\). These enforce \(x+y=r+s+1\) and \(xy=r\), so there are at most two ordered coordinate pairs for each ordered hue pair. The checker builds exactly these finite lookup pools by enumerating each \(x,y\in E\setminus\{0,1\}\) once. It discards a candidate sharing a coordinate with either of the remaining anchors, and requires both remaining anchor products to lie in \(H\). No compatibility among different outsiders is assumed, so this is an upper bound on their possible number, not a search that could discard a true many-point placement.

## Replay and result

Save the companion `verify_f64_eight_hue_four_isolates_rainbow.js` and run:
```text
node verify_f64_eight_hue_four_isolates_rainbow.js
```
There are no dependencies beyond Node's standard assertion module. It runs one process, enforces at most 1,500,000 normalized quartets, a 120-second wall cap and a 300-MiB RSS cap, and checks the complete output:
- canonical third-anchor orbits: **335**;
- normalized quartets: **1,246,200**;
- rainbow quartets: **965,516**;
- rainbow with both required ranks: **329,356**;
- surviving outside-pool histogram, for sizes 0 through 9: **193512, 50445, 10425, 2512, 54870, 8994, 6996, 894, 612, 96**.

The maximum outside candidate pool is **9**, below the **13** distinct sites needed. Therefore the four-isolate rainbow case is impossible. No nonrainbow quartet completion is used or claimed.
