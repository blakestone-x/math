# AP4: two contacts with nonunit old-hit counts zero and one

**Proposition.** In the seventeen-point AP4 degree-four residual, there is no true crossing with both far-anchor contacts and nonunit old-hit counts zero and one.

Use \(P\) for the endpoint with no old nonunit label: aside from its unit contact it realizes three distinct novel values. The endpoint \(Q\) realizes its unit contact, one old nonunit label, and two distinct novel values. Since there are at most four novel values globally, the two lists share at least one novel value. Since they already share the unit, they share exactly one novel value by the [shared-label restriction](../ap4-reflected/ap4-shifted-extension.md). Its slots differ: equal slots for that value together with the shared last unit slot make an equal-gap pair, excluded by the [reflection results](../ap4-reflected/ap4-double-shift.md).

The contacting old hit of \(Q\) has six possible slot/label choices by [the strict contact rotor](five-old-hit-profiles.md), \(j>i\): any of \(S_1,S_2,S_3\) at slot zero, \(S_2,S_3\) at slot one, or \(S_3\) at slot two. For each choice there are two possible shared-novel slots at \(Q\) and two different possible slots at \(P\). Thus the necessary assignment ledger has 24 rows.

Reflect \(Q\) to the common near-to-far orientation, and place its squared old and unit assignments in the [midpoint two-circle reconstruction](ap4-noncontact-zero-two.md#double-norm-in-one-phase-variable). This determines \(Q'\) over one quadratic phase algebra, and its proposed shared novel value is computed in that algebra. Reconstruct \(P\) by its unit contact and the designated shared novel value. As in the zero-two packet, the nested radical equation \(|P-Q|^2=1\) gives the necessary double norm; the checker keeps both algebraic signs until reevaluating the physical minus branches. Exact factorization is not necessary: the 24 nonzero reduced numerator polynomials are isolated directly in \(0<t<9/100\), \(t=\tan(u/2)\). There are 50 real phase rows, with degree at most 96.

The checker tests the actual two-circle minus branches with outward \(2^{-150}\)-grid intervals using rational root isolators. The tested physical support restrictions are the short arc, radii below one, real circle intersections, the correct outer rays, both unit contacts, the unit crossing distance, and at most eight distinct support label groups. Distinct groups are disjoint interval components of the enclosing distances, so any ninth group makes a geometry impossible under the palette limit. The ledger is:

| Certified rejection | Phase rows |
|---|---:|
| Short arc | 1 |
| Radius at least one | 5 |
| Negative \(P\) radicand | 8 |
| Physical branches not at unit crossing distance | 14 |
| Nine or more distinct support levels required | 22 |
| **Survivors** | **0** |

No extra point calculation is used. Together with the separate both-contact one-one packet, the contacting two-old exclusion and the pigeonhole exclusion when both nonunit counts are zero, this closes the **both-contact** AP4 case at seventeen points. It does not exclude crossings with exactly one contacting endpoint.

**Replay.** `python ap4-double-contact-zero-one.py | diff -u ap4-double-contact-zero-one-replay.txt -`, Python 3 with SymPy 1.14.
