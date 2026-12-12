# Three-deficit nine-cycles with a singleton turn type

**Theorem.** In a planar set with at most eight distances, a simple nine-cycle of diameter edges having exactly three distinct turn deficits cannot have multiplicities `(7,1,1)`, `(5,3,1)`, or `(4,4,1)`. If it has multiplicities `(6,2,1)`, the whole set consists of its nine trunk vertices. In particular all four types are excluded at seventeen points. The result does not require a diameter-multiplicity bound or an assumption about the rest of the diameter graph.

Use the [odd-trunk angle and traversal reduction](diameter-odd-trunk-two-deficits.md). All deficits are in `(0,π/3)`, sum to π, and the unit edge directions turn by factors `−exp(−iθ)`. An additional diameter chord within an odd cycle is impossible, since the two complementary arcs with a chord would include an even cycle.

## 1. The portable two-exception obstruction

Let E_j be the j-th unit edge in the trunk traversal, and θ_j its following turn deficit. Relative to a baseline deficit β and q=−exp(−iβ), the two facts that the cyclic edge list closes and the rotated list is the same give
```
Σ_j (E_(j+1)−qE_j)=0.
```
Terms with θ_j=β vanish. Write S_j=θ_0+...+θ_(j−1). After factoring out one common nonzero complex scalar the identity is
```
Σ_{j: θ_j≠β} (−1)^j exp(−i(S_j+θ_j/2)) sin((θ_j−β)/2)=0.
```
The phases S_j+θ_j/2 are distinct and strictly inside an interval of length π; their projective directions are distinct, even with the parity multipliers. Two nonzero terms therefore cannot sum to zero. This rules out `(7,1,1)` independently of the distance count. The same proof works at any odd trunk length with exactly two exceptions from one deficit.

For `(6,2,1)` this also gives a useful independent reduction. Starting from the singleton C, the other two exceptional turns have the same deficit B and hence coefficients of equal absolute value. Their nonzero sum lies on a bisector line of their projective directions and must lie along the singleton direction. If their positive midpoint phase differences from C are x<y<π, this forces `x+y=π` (the bisector-line congruence is `x+y=0 mod π`). Equating the two flanking half-angles gives an equal number of majority turns on both sides of C. Thus the eight letters after cutting at the singleton form a palindrome. The exact replay below does not depend on this extra reduction and checks all sixteen words in the type.

## 2. Two-variable edge closure and exact collision restriction

For the other three types, cut immediately after the singleton C and denote the remaining eight turn letters by `w` on `A,B`. Its length-nine unit edge list has leading direction 1 and directions `u^r v^s`, where `u=−exp(−iA)`, `v=−exp(−iB)` and `(r,s)` ranges over the nine prefix counts, including the empty prefix. Let `P_w(u,v)` sum these directions, and let `Q_w(u,v)=u^a v^b P_w(1/u,1/v)`, where a,b are the letter multiplicities. Closure and complex conjugation imply `P_w=Q_w=0`. Exhaustively generate binary words modulo reversal (and letter interchange for a=b). There are 16, 28, and 23 words. At a common zero either an irreducible factor of their polynomial gcd vanishes, or both polynomials after gcd removal vanish; in the latter case the v-resultant is zero. This covers degree drops because the original specialized equations still give a common finite root.

A vertical common factor only gives the forbidden angle A=π/3 in the inclusive search window. The two periodic common-factor occurrences `u^4 v^2+u²v+1=0` force `(u²v)^3=1`, so the total rotation makes the singleton turn equal B in word `AABAABAA`, or equal A in word `ABAABAAB`. They therefore do not give three deficits. The six other common curves have these profiles:

| Internal word | Formal number of squared distances | Distinct necessary tangent factors in [0,29/50] |
|---|---:|---:|
| `BAAAAAAB` | 10 | 7 |
| `ABAAAABA` | 12 | 7 |
| `AAABBAAA` | 13 | 6 |
| `ABBAABBA` | 12 | 4 |
| `ABABBABA` | 12 | 5 |
| `AABBBBAA` | 13 | 5 |

For each irreducible nonvertical curve factor H, compute the 36 pair squares by multiplying an edge sub-sum by its reciprocal and reducing in `Q(u)[v]/(H)`. Monomial denominators are safe on unit steps. Distinct formal labels have nonzero pairwise differences. For each difference project possible zeros onto u by taking the numerator of its v-resultant with H, then take its gcd with its reciprocal since physical u is unit. Attach to each irreducible u-factor every label pair it could merge. The rank of this possible-merger graph is the number of formal labels minus its number of components. A physical spectrum has at most eight labels, so the graph's rank must be at least the formal count minus eight. This is only a necessary credit: all mergers are allowed together even if they require different branches. Independently admit every factor from the H leading coefficient or any quotient-representation denominator, so special fibers with poles cannot be lost.

The tangent substitution `u=(-1+ix)/(1+ix)` turns each projected factor into real and imaginary coefficient polynomials. Isolate roots of their gcd in the inclusive rational interval `[0,29/50]`, which contains `0<tan(A/2)<1/√3`. The univariate boundary factors for x=0 and 3x²−1=0 are rejected exactly. At each remaining minimal x factor, use `Q(x)` and the original closure polynomial after both tangent substitutions. The real and imaginary parts have the gcd in y that covers every candidate `y=tan(B/2)`. The denominator powers of `1+ix` and `1+iy` used in the substitutions never vanish on real angles. Factor this gcd over `Q(x)`. In each resulting exact field, recover the final step as `w_C=(u^a v^b)^−1` via conjugation, remove exact repeated angles and angle boundaries, and test all pair squares. If any pair coalesces or a noncycle pair has square one, discard the branch. If there are more than eight distinct squares in the field, every real embedding of that field violates the palette.

## 3. Exact extension at the remaining phase

For each remaining number-field possibility with at most eight distances, the norm resultant of its y-factor gives rational real-root isolation for y. Test each paired x,y interval against the actual specialized factor, the original closure, and the diameter and turn sectors using rational outward intervals. The specialized-factor test is important: a y root of a norm for another x embedding can otherwise follow a true closure branch that belongs to a different exact y-factor.

The only remaining pair of isolating intervals is in word `BAAAAAAB`, with the x-factor
```
11x^10−165x^8+462x^6−330x^4+55x²−1
```
and `x≈0.14377829, y≈0.22224646` (the receipt lists exact rational endpoints). This support has eight exact squared labels. Every additional point W must use these same labels in its three distances to vertices V0,V1,V2, the first three in the star traversal. They are noncollinear. The normalized coordinates have V0=(0,0), V1=(1,0), and V2 with nonzero second coordinate. For label assignment (r,t,k) subtract the three circle equations:
```
X=(1+r−t)/2,
Y=(|V2|²+r−k−2X (V2)_x)/(2(V2)_y).
```
Enumerate all 512 assignments. Check the radial equation and possible palette agreement to each of the nine reference vertices. If the distance enclosure to a reference lies strictly below the smallest positive palette value, the candidate is not a distinct extra point. All tests are necessary and use the root isolators and rational outward arithmetic. No extra point survives in the replay.

**Replay.** Run `python c9-three-deficit-singleton.py | diff -u c9-three-deficit-singleton-replay.txt -` with SymPy 1.14; optional arguments 6, 5, 4 select one or more of the repeated-A counts. The default run covers all 67 normalized words and throws on an unresolved final physical row. The separate analytic two-exception proof covers `(7,1,1)`. The no-singleton three-deficit types `(5,2,2),(4,3,2),(3,3,3)` and the remaining four-/five-deficit families are not settled by this packet.
