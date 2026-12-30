# Quarter-turn-invariant queens on all sufficiently large admissible boards

[Read the paper (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md)

A shifted application of Dai–Kelly's reflecting-queens rainbow theorem proves existence on all sufficiently large even boards of size 4m. The odd 4m+1 branch for m≥3 already follows from Huff (1973). We also prove that any rainbow partial bipartite magnitude matching of size at most γm extends, for a fixed γ>0, and obtain log a(n)=Θ(n log n) for the count of quarter-turn-invariant placements on admissible orders.

This supplies eventual existence and logarithmic enumeration-order bounds for Question 18 of *Forgotten Open Questions II* ([Hexagon 2612.08091v1, p. 38](https://hexagonmath.org/pdf/2612.08091v1)). The exact leading enumeration coefficient and potential finite exceptional even orders are not settled.

The finite certificates cover all n=4m and n=4m+1 with 3≤m≤100. Run `python3 verify.py` to check every actual coordinate configuration and the exact color-weight calculations.
