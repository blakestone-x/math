# Arbitrary radical power thresholds and finite Baer heights with principal radical

A paired companion extending [Gubarev, arXiv:2612.50077v1](https://arxiv.org/abs/2612.50077v1).

**Theorem 1.** Every integer t≥2 occurs as the threshold W(A)=P(A)^t⊊P(A)=J(A)=(x) of a two-generated graded monomial algebra over every field, with GK dimension two, locally nilpotent nonnilpotent prime radical, no maximal nilpotent ideal, and exact component powers. For t≥3 and any infinite doubling gap alphabet D, cumulative growth is asymptotic to n²C_D(n)^(t−2)/2, where C_D counts the gap alphabet. This includes arbitrarily slowly superquadratic growth. The Baer termination is exactly two.

**Theorem 2.** Every positive finite Baer height H is realized by a two-generated graded monomial algebra over every field at GK dimension two, P=J=(x) locally nilpotent, and cumulative growth O(n²g(n)) for any positive eventually nondecreasing divergent g. For H≥2 the radical is nonnilpotent and there is no maximal nilpotent ideal. The height-one base has square-zero radical. The first-stage Wedderburn radical is not prescribed as a power in this second theorem.

The constructions work in the nonunital form as stated or with an adjoined identity.

## Prior and scope

Gubarev already gives threshold t=2, optimal GK dimension and generator count, and a sharper explicit quadratic asymptotic for that case. His coefficient-isolation mechanism is credited. Earlier monomial radical results, the affine monoid examples of Krempa–Okniński, and prime nonsemiprimitive quadratic monomial examples are credited. Chebotar–Lee–Puczyłowski (2010) Theorem 7 already gives two-generated unital affine algebras of every countable successor Baer height. The new finite-height result is the conjunction of graded monomial construction, principal equality P=J=(x), and optimal GK dimension with the specified growth.

No exact quadratic claim for t≥3 or H≥3; no arbitrary-ordinal theorem with P=J=(x); no assertion that the terminal layer in these principal-radical constructions is nonnilpotent. In fact principal P forces the final successor layer nilpotent. [The separate all-countable-ordinal construction](https://github.com/blakestone-x/math/blob/8f433f1d0a8dc993778b0a56d5a5585dfac31a43/Algebra/Kelvin-Chebotar-Lee-Puczlowski-Questions8-9-All-Countable-Baer-Termination-Ordinals-Graded-Monomial-Algebras-20270101/README.md) with P strictly smaller than J answers the 2010 Questions 8–9, but is not duplicated here.

Files: `paper.tex`, `paper.pdf` when rendered, `VERIFICATION.md`, and `checker.js` with exact observed `checker-output.txt`. Run the finite diagnostic with Node.js. Independent cold mathematical reviews check the infinite statements; finite testing only illustrates structural identities.
