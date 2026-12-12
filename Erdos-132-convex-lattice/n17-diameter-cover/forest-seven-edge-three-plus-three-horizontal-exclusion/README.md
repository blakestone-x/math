# Exclusion of the horizontal finite-core tranche in the N17 (3,3) case

## Scope

This excludes the **80 horizontal first-factor charts** of the 1,654 finite-core charts in the [(3,3) seven-edge support reduction](../forest-seven-edge-three-plus-three-finite/README.md). “Horizontal” means the irreducible first collision factor is a polynomial in the original \(w\) alone. The earlier [vertical exclusion](../forest-seven-edge-three-plus-three-vertical-exclusion/README.md) is separate and does not by symmetry prove this packet. The two packets together exclude 176 first-factor chart rows, leaving 1,478 mixed finite-core rows. The periodic \(\Phi_{10}(zw)\) chart is outside that finite-core census and was also [separately excluded](../forest-seven-edge-three-plus-three-periodic-exclusion/README.md).

The N17 hypotheses are the same: at most eight ambient distance values, and a subcubic diameter forest of at most ten edges. Choose seven connected diameter edges with exactly two direction gaps, each occurring three times. Each individual angle is positive and \(\alpha+\beta<\pi/3\), since the ordered support lies in a projective semicircle. The selected anchors are eight strict hull vertices; the selected tree is the entire unit graph on these anchors, since any other unit chord between them would close a cycle.

## Census before exchange, specialization after exchange

The checker makes the **original** 75 canonical marked words and uses the same nine coefficient-ordered squared polynomials from the original (3,3) reduction. It factors their 36 differences before any variable renaming, and selects only the factors of degree zero in the original \(z\), excluding the monomial \(w\). The same exact principal-ideal normal forms and reconstructed division identities discard the trivial and forced zero/extra-unit cases. Each of the remaining 80 rows has at least nine distinct normal forms and is a finite-core chart of the original enumeration.

Only then exchange \(z,w\): the fixed first-factor variable is now called \(z\), the other is called \(w\), and the mark set is complemented in the six positions. This is a change of coordinates inside each already-selected original chart, not a new canonical mark selection or an assumption of invariance of the nine original polynomials. Every transformed remainder is explicitly re-specialized and checked against the exact specialization of its original transformed polynomial. The initial fixed-variable census after exchange is:
 
| Polynomial \(P(z)\) | Horizontal chart rows |
|---|---:|
| \(z^2+z+1\) | 28 |
| \(z^4+1\) | 6 |
| \(\Phi_{10}(z)\) | 31 |
| \(z^4-z^3+z^2/2-z+1\) | 6 |
| \(z^6-z^4+z^3-z^2+1\) | 6 |
| \(\Phi_{14}(z)\) | 3 |

For each \(P\), use the same exact first-variable checks as in the vertical packet: reciprocal even-degree polynomial and real trace root in the rational enclosure \([1,2]\) for \(z+z^{-1}\). This excludes the 28 \(\Phi_3\) rows. Construct the fixed-variable coefficient field with a fresh generator per \(P\), verifying its normalized modulus and formal generator. The 52 surviving fixed-angle rows determine at least nine distinct opposite-width polynomials modulo their respective \(P\). Choose nine and factor all 36 differences in \(K[w]\) exactly, reconstructing each factorization. Any phase with at most eight labels must be a root of one of these irreducible factors.

The checker enumerates 1,635 opposite-width factors. By exact univariate arithmetic it excludes 227 with \(w=0,\pm1,z,z^{-1}\) (nonzero strict angle or distinctness), and 73 dividing \(z^3w^3+1\) (total angular aperture endpoint). Conjugate reciprocity is also imposed; none of these rows fails that gate alone. To see its necessity, at \(|w|=|z|=1\), the conjugate reciprocal also vanishes, and the opposite-width factor is irreducible over \(K\). There are 372 further factors forcing a zero or additional unit, and 958 still having more than eight distinct algebraic widths. These counts leave five late rows (three different algebraic phase ideals).

## The late angle table

This table uses the **renamed** \(z,w\), so its positions are the complements of the original canonical mark sets.

| Word; renamed marks | \(P(z)\) | \(D(w)\) |
|---|---|---|
| \(\mathrm{LLRLRL};(3,4,5)\) | \(\Phi_{10}\) | \(w+z^3\) |
| \(\mathrm{LLRLRL};(1,2,3)\) | \(\Phi_{10}\) | \(w+z^3\) |
| \(\mathrm{LRLRLR};(2,4,5)\) | \(\Phi_{10}\) | \(w^2-zw+z^2\) |
| \(\mathrm{LRLRRL};(3,4,5)\) | \(\Phi_{14}\) | \(w^2-z\) |
| \(\mathrm{LRRLLR};(2,3,5)\) | \(\Phi_{10}\) | \(w+z^3\) |

The strict small positive angle of \(z\) is \(\pi/5\) at \(\Phi_{10}\), and \(\pi/7\) at \(\Phi_{14}\). The equation \(w+z^3=0\) gives argument \(8\pi/5\) for \(w\), impossible. The equation \(w^2-zw+z^2=0\) would make \(w/z\) a primitive sixth root, whose absolute shortest argument is \(\pi/3\); two distinct widths both in \((0,\pi/3)\) cannot have that difference. Thus the only remaining phase has \(z=\xi^2,w=\xi\), with \(\xi=e^{i\pi/14}\).

## Exact conductor-28 exterior test

Take the remaining word \(\mathrm{LRLRRL}\), with the three \(w\)-steps at \((3,4,5)\), and construct its anchors over the explicit integral polynomial quotient by
\[
\Phi_{28}(t)=t^{12}-t^{10}+t^8-t^6+t^4-t^2+1 .
\]
As in the vertical completion, write a complex anchor \(P\) by coordinates \((P+\overline P,P-\overline P)\), so \(4d^2=(\Delta a)^2-(\Delta b)^2\). This gives exactly seven observed labels, including unit. Among the nonunit radii to an exterior point there can therefore be at most one hidden label.

There must be at least six outside points with **no unit contact to the core**, because the seven selected unit edges leave at most three of the at most ten unit edges to reach the nine outside points. Among the distances from such a point to the five anchors \((0,2,4,6,7)\), either three are observed or three are copies of the one hidden radius. For each of the ten triples, enumerate every \(6^3\) ordered known-radius choice and the equal-radius circumcenter choice. Each recipe gives at most one point: subtract the first distance equation from the other two and solve the nondegenerate linear system on the strict-hull triple.

The checker reduces the explicitly computed anchor polynomials at the splitting prime \(p=113\), \(\xi_0=2\). It verifies the root, distinct observed and zero residues, and all ten nonzero reduced determinants. All anchor and radius denominators are controlled by the explicit integral polynomial quotient; the additional solver denominator is the triple determinant and is inverted only when nonzero modulo \(p\). If there is a prescribed first radius, the **first unsubtracted equation is tested explicitly before making any anchor classification**. Thus a constant nonzero offset in the three prescribed radii cannot be mistaken for an anchor identity. All residue-anchor cases that pass this check are verified to be exact anchor identities in \(\mathbb Q[t]/(\Phi_{28})\). A real unknown radius may reduce to any value, including an observed label, zero, or the unit; the only necessary residue condition is at most one unknown among the eight anchor distances.

The exact 2,170-recipe census is 2,114 failures of the first radius, 16 exact anchor identities, 35 with more than one unknown residue, and five retained. **Even counting all five recipes as different eligible points is below the required six.** The checker also lifts all five exactly. Four describe one common algebraic point, and the other has two unit contacts to core anchors 0 and 7. The argument does not require identifying any of these lifts as a valid vertex of a physical configuration.

This completes the exclusion of the 80 original horizontal charts, with no assumptions about the remaining mixed chart rows.

## Replay

Run `python verify.py` with Python 3.12 and SymPy 1.14. The file independently re-enumerates the original marked-word and horizontal-factor census, performs opposite-width factorization and exact quotient tests in the exchanged chart, and verifies the conductor-28 completion. It uses neither floating-point phases nor an identification of the horizontal and vertical censuses.
