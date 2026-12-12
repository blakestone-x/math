# AP4 one-contact crossings: contact-only versus two old nonunit hits

**Proposition.** In a seventeen-point AP4 degree-four candidate, there is no true crossing with exactly one contacting endpoint, the contacting endpoint having no old nonunit anchor hit and the noncontact endpoint having two. Nothing is asserted here about the other old-hit patterns.

Let \(P\) be the contact-only endpoint. Aside from its terminal unit contact, it has three different novel arc values. The noncontact \(Q\) has two different novel arc values, since two of its four values are old nonunit values. With at most four novel values globally, some novel value is shared. The two Q old hits take one of the [five two-hit profiles](five-old-hit-profiles.md). Choose one of the two Q novel slots and one of the first three P slots for a shared novel value. This gives \(5\cdot2\cdot3=30\) assignments. All possibilities are covered without assuming the selected novel value is the only common one.

Reflect the two-old \(Q\) through the central anchor bisector and apply the [two-circle midpoint reconstruction and double norm](ap4-noncontact-one-two.md#double-norm). First recover \(Q'\) in a one-radical phase algebra from its two old assignments; then compute its selected shared novel value in that algebra. Recover \(P\) from its selected arc value and its far-anchor unit contact. Its second radical lies over the first algebra. Eliminating the signs by the same two successive norms gives a necessary nonzero univariate numerator in \(t=\tan(u/2)\) for each of the 30 assignments. The proof reevaluates the actual negative midpoint roots after isolating every phase row in \(0<t<9/100\).

Exact rational isolating intervals, evaluated outward on the \(2^{-150}\) grid, give 54 phase rows. The necessary physical and palette tests reject every one:

| Certified rejection | Rows |
|---|---:|
| Center radius at least one | 23 |
| Diameter bound violated | 2 |
| Chosen label order impossible | 1 |
| Negative \(P\) radicand | 8 |
| Incorrect outer rays | 5 |
| At least nine support-level groups required | 2 |
| Physical branches not at unit crossing distance | 13 |

No extension-point check is used. The palette check needs no exact equality assumption: distinct nonoverlapping groups of interval distances from the seven references imply distinct exact labels.

**Replay.** `python ap4-single-contact-zero-two.py | diff -u ap4-single-contact-zero-two-replay.txt -`, Python 3 with SymPy 1.14.
