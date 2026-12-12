# Equal angular gaps: symmetric double contacts cannot reuse a middle old chord

**Proposition.** In the seventeen-point degree-four case, suppose the four anchors are equally spaced on their short arc and a true crossing \(PQ\) is reflected about the arc bisector. If both far arc incidences are diameters, neither middle incidence can be one of the three old short chord lengths. This does not exclude asymmetric crossings, or symmetric double contacts with both middle incidences novel.

## Reduce the six cases to exact phase fields

Write the anchor angles as \(-3u,-u,u,3u\), \(0<u<\pi/18\), and take \(P=(h,-1/2)\), \(Q=(h,1/2)\) in the unit diameter normalization. Set \(s=\sin u,c=\cos u,S=\sin3u,C=\cos3u\) and \(S_j=4\sin^2(ju)\) for \(j=1,2,3\). The squared distance from \(P\) at angle \(\gamma\) is
\[
 F(\gamma)=5/4+h^2-2h\cos\gamma+\sin\gamma .
\]
The far contact is \(F(3u)=1\). If \(F(\eta u)=S_j\) for \(\eta\in\{-1,1\}\), subtraction gives
\[
 h=\frac{1-S_j-S+\eta s}{2(c-C)}.
\]
Its denominator is nonzero in the strict short arc. Substitute this rational function into the far-contact equation and use \(t=\tan(u/2)\) as the rational phase. This gives an explicit polynomial in \(t\) for each of the six assignments. Exactly factor and retain all irreducible factors with a real root in the overinclusive rational interval \(0<t<9/100\); a factor on which \(S_3=1\) is incompatible with the strict arc.

The five surviving factors have degrees \(4,20,22,12,24\), with respective positive interval root counts \(1,2,2,1,2\). They all give exactly seven distinct nonzero squared distances among the seven references in their fields. One factor gives a collinear reference triple and cannot be physical, since all seven references are diameter endpoints and so are in strict convex position.

## An exact extension sieve in four number fields

There is at most one additional squared label in a set with at most eight distances. If an additional point has at least three incidences in the known seven-label palette, reconstruct it from any such triple by linear subtraction and check its first full squared equation. Enumerate these assignments over all 35 triples. A row that reconstructs an existing reference is omitted (the three difference coordinates determine it uniquely).

If an additional point has fewer than three known incidences, at least five references are equidistant to it. If three anchors are in that equal group then the point is the already present star center, impossible. Otherwise the five references include all of \(O,P,Q\), so there is just one candidate, their circumcenter, to test directly in the number field.

For speed, the first enumeration uses an exact modular sieve. For an irreducible phase factor \(f\), choose a prime and a phase root modulo it with all reference-coordinate denominators and all three-reference determinants invertible. The map to the prime field preserves every equality from the number field, and can only reduce the count of distinct incidence values outside the known palette. A genuine extension row therefore passes the modular full squared equation and has at most one outside value there. All rows passing the sieve are then checked in the number field itself. The exact circumcenter is tested separately. No numerical approximation, interval sign guess, or probability of the modular test is used for exclusion.

| Middle slot, old label | Degree | Modulus and phase residue | Triple rows tested | Modular survivors | Exact extra points |
|---|---:|---|---:|---:|---:|
| \(-u,S_2\) | 20 | \(101,8\) | 11,865 | 0 | 0 |
| \(-u,S_3\) | 22 | \(127,43\) | 11,865 | 0 | 0 |
| \(u,S_2\) | 12 | \(101,56\) | 11,865 | 1 | 0 |
| \(u,S_3\) | 24 | \(109,32\) | 11,865 | 0 | 0 |

The collinear factor was the \(-u,S_1\) row, and \(u,S_1\) had no phase. Thus none of the remaining seven-point supports can add an eighth point with at most one extra squared distance.

**Replay.** Python 3 and SymPy: run `python diameter-degree-four-ap4-symmetric-double-contact-middle-old.py | diff -u diameter-degree-four-ap4-symmetric-double-contact-middle-old-replay.txt -`.
