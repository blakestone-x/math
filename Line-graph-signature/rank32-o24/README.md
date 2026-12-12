# Rank 32: complete ordinary-order-24 higher-girth case

A connected bridgeless simple cubic seed on 24 ordinary vertices of ordinary girth at least six, with 19 distinct links each subdivided once and decorated girth at least seven, has a fifteen-edge acyclic matching.

The deficiency d is odd and at most five, by the Tutte–Berge port bound. Choose a maximum matching maximizing t, the number of exposed ordinary vertices. All cases are covered as follows:

| Cases | Proof |
|:--|:--|
| d=1, t=1; d=3, t≥1; d=5, t≥3 | [Quotient and reversible reduction cases](../rank32-o24-partial/README.md) |
| d=1, t=0 | [Remove the three ordinary dimers](deficiency-one-no-ordinary.md) |
| d=3, t=0; d=5, t=2 | [Excess-three marked shores](excess-three.md) |
| d=5, t=0 or 1 | [The two remaining dense shores](deficiency-five-low-exposure.md) |

Only 65 explicitly bounded local exterior templates enter the new finite checks; these were independently verified in the literal graph and the whole receipt reproduced. There is no enumeration of order-24 seed markings. This is the last high-girth ordinary order needed for the [unrestricted rank-32 theorem](../rank-thirty-two-exact-max.md).
