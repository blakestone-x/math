# Fathom proof batch 963 · Exact rook mobility on every rectangle

[Proof, corner configurations, and independent exact checks](../A278211-rook-mobility-963/proof.md).

For the square-board problem in [OEIS A278211](https://oeis.org/A278211), the maximum legal same-color rook mobility is $4(n-2)^2+8$ for all $n\ge7$, proving that Chai Wah Wu's construction is optimal. The first six values are $0,4,12,28,48,76$.

For rectangles with both sides at least eight the maximum is $4(h-2)(w-2)+8$, attained by exactly 4,096 fixed-coordinate board configurations. The proof also gives explicit exact formulas for every thinner rectangle and counts its maximizers once its width reaches the stated threshold. The optimization model counts individual origin–destination moves, not distinct target squares.
