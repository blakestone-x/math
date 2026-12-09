# Equal angular gaps: symmetric double contacts cannot reuse a near old chord

**Proposition.** In the seventeen-point degree-four case with four equally spaced anchors, a true crossing reflected about the arc bisector cannot have both far unit contacts and an old short chord as its near incidence. Taken with the [middle-incidence exclusion](diameter-degree-four-ap4-symmetric-double-contact-middle-old.md), any remaining symmetric double contact must have all three nonunit incidences novel at each endpoint.

## Exact supports and seven-reference palettes

Keep the coordinates and notation of the middle-incidence packet: anchors at \(-3u,-u,u,3u\), \(P=(h,-1/2)\), \(Q=(h,1/2)\), old squared short values \(S_j=4\sin^2(ju)\), and squared incidence \(F(\gamma)=5/4+h^2-2h\cos\gamma+\sin\gamma\). If \(F(3u)=1\) and \(F(-3u)=S_j\), subtraction gives \(2\sin3u+S_j=1\). With \(t=\tan(u/2)\) this is an exact univariate condition. Factor its numerator and use exact root counting on the overinclusive interval \(0<t<9/100\), rejecting \(S_3=1\). The three resulting irreducible phase factors have degrees \(6,6,8\), each with one interval root.

Over each phase field factor the contact equation \(h^2-2h\cos3u+1/4+\sin3u=0\). Each splits into two distinct linear factors over that field. The checker examines both even if a branch were geometrically inadmissible, so this yields an overinclusive list. Two support branches have collinear reference triples and cannot be physical. The other four branches have exact squared palettes of size six or seven.

## Exact extension and joint palette budget

Assign three known squared lengths to a triple of noncollinear references and solve the two difference equations as in the middle-old packet. Use the same exact modular sieve followed by arithmetic in the phase field. In the six-label case allow two new labels; in the seven-label case allow one. An extra point with fewer than three known incidences has at least five incidences using at most two unknown values, so it is equidistant from at least three references; include all reference circumcenters. Each candidate's distances to the references determine its required new labels.

Candidate individual counts are not enough in the six-label fields. Enumerate compatible subsets by maintaining the union of their required new squared labels, including each selected pair's squared distance when it is not an old support label. Discard a choice once this union exceeds the remaining palette budget. This exact subset test can only overestimate extensions, since even unrealizable phase branches were permitted.

| Near label | \(h\) factor index (replay order) | Support palette size | Individual candidate points | Maximum simultaneous additions |
|---|---:|---:|---:|---:|
| \(S_1\) | 0 | 6 | 13 | 2 |
| \(S_1\) | 1 | collinear | – | – |
| \(S_2\) | 0 | 6 | 15 | 2 |
| \(S_2\) | 1 | 7 | 1 | 1 |
| \(S_3\) | 0 | collinear | – | – |
| \(S_3\) | 1 | 6 | 19 | 2 |

All upper bounds fall short of the ten additional points required. This completes the near-old branch.

**Replay.** Python 3 and SymPy:
`python diameter-degree-four-ap4-symmetric-double-contact-near-old.py | diff -u diameter-degree-four-ap4-symmetric-double-contact-near-old-replay.txt -`.
