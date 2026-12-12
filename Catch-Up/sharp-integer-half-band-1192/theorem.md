# A sharp integer cutoff for the upper Catch-Up reply band

After opening with 1 on the counters 1 through N, the first player can avoid losing against every reply r with **2r ≥ N+5**. The universal integer constant 5 is sharp: N=6 and r=5 gives a losing reply position. This does not claim a sharp bound for large N or settle the full game conjecture.

We refine the [minimum-prefix ascent proof](../half-band-safe-replies-1190/theorem.md), using its notation. The condition now gives a≥3 and A≥0. The ascent and terminal exchange are unchanged; the deleted initial counter r=x+1 supplies one more unit of budget slack.

## The extra missing value

The current deficits are strictly increasing and always available. Since x+1=r is missing, t_j≥x+j+1 for every j≥1, and q≤s−1 when q≥1. Inequality (1) of the earlier theorem remains valid. In inequality (2), replace B by B−1: for previous prefixes of index at least I their resulting deficits are distinct and at least x+I+2, which saves one per prefix. If the terminal prefix is included, its total is at most b−s−1, and the comparison with the new total bound h(B−1−I−h)−1 has slack s−I−h≥0, because h−1≤q−I≤s−1−I.

Both caps on M remain at least S since A≥0 and B≥S. Suppose none of the midpoint pairs survives.

* If M=A+2S, at most S−1 prefixes have total at most (4S²−3S−1)/3 by (1); the price is at least (3S²+S)/2, strictly greater.
* If M=(A+B+S)/2 and 2S≤B, at most S−1−I≤(5S+1)/8 prefixes contribute. The strengthened budget increases until that bound on the number of prefixes, so the price is at most (5S+1)(B−S)/8−1. With D=B−2S, eight times the price lower bound (3) minus eight times this upper bound is at least D²+(S−1)D+3S+7, positive for A,D≥0 and S≥2.
* If M=(A+B+S)/2 and 2S>B, each contributing prefix can hit only one pair. For h=floor(M)−S+1 such prefixes, their minimum price and the strengthened budget force 2S+3h≤2(B−I)−1. Since h≥(A+B−S+1)/2 this gives S+3A+5+4I≤B. The left side is at least (5S+1)/2>2S, a contradiction.

Thus a midpoint pair survives in each case with q≥1. When q=0 the earlier argument gives c≤3. If x=4 then b=1 and the only possible witness x+1 is missing. For x≥5, the pair (2,x−2) works unless y=2,c=3. In that exceptional case b≥3 and x≥6. For x≥7 use (3,x−3), since k=1. The remaining x=6,b=3 gives w=9 and would require L({3,4,5,8},7). Instead, taking 3 then 8 leaves the opponent {4,5} at deficit 4; either choice loses to the final counter. This rules out the last exception.

## Why the universal constant cannot be 4

At N=6, reply r=5 leaves {2,3,4,6} at deficit 4. The possible completed turns as sets and a winning response in each case are:

| First turn | Response |
|---|---|
| 4 | 6 |
| 6 | 4 |
| 2,3 | 6 |
| 2,4 | 6 |
| 2,6 | 3 then 4 |
| 3,4 | 6 |
| 3,6 | 2 then 4 |

After the response there is insufficient remaining total to catch, except in the second row: then the first player faces deficit 2 on {2,3}, and either choice loses. This proves sharpness of the constant for a bound valid over all N. It says nothing about the unrestricted draw conjecture.

Run `python3 check.py` for finite exact regression checks of the modified pricing and the small minimax examples.
