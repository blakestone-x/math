# Three-deficit nine-cycles with no singleton turn type

**Theorem.** In a planar set with at most eight distances, a simple diameter nine-cycle with exactly three distinct turn deficits cannot have multiplicities `(5,2,2)` or `(4,3,2)`. The type `(3,3,3)` can have no point outside its nine trunk vertices. Together with the [singleton-turn treatment](../c9-three-deficit-singleton.md), every exactly-three-deficit diameter nine-cycle is excluded at seventeen points. No bound on diameter multiplicity is used here. The four- and five-deficit cases are not settled.

Normalize the diameter to one and use the [odd-trunk traversal](../diameter-odd-trunk-two-deficits.md): deficits are in `(0,π/3)`, sum to π, and their unit edge rotation steps are `−exp(−iθ)`.

## 1. The odd multiplicity and two even multiplicities

Use letters A,B,C with multiplicities `(a,b,2)=(5,2,2)` or `(3,4,2)`. Let u denote the positive-imaginary square root of A's physical step, of argument `(π−A)/2`, and let v denote B's step. Then the three rotation steps are
```
A-step = u²,       B-step = v,       C-step = u^(−a) v^(−b/2).
```
The sign of the latter expression is fixed, not an unselected square root: the argument of `u^a v^(b/2)(C-step)` is `(9π−(aA+bB+2C))/2=4π`.

Form the nine directed edge monomials from the nine prefixes of a nine-letter word, omitting the full prefix and beginning at 1. Each A adds exponent vector `(2,0)`, each B `(0,1)`, and each C `(−a,−b/2)`. The sum P of the monomials must be zero, and so must its reciprocal Q on the unit torus. Clear only monomial factors. Generate 30 and 76 words respectively modulo rotation, reversal and, for `(5,2,2)`, interchange of B and C. All prefixes have distinct exponents: if a difference has C count zero it is trivially nonzero, and otherwise its first coordinate can vanish only when there are two C's and all a A's; its second can then vanish only with all b B's, impossible for a proper subword.

Exact closure and palette certification follow the [singleton-turn elimination](../c9-three-deficit-singleton.md): separate common factors of P,Q from zeros of the resultant after removing the gcd; on each nonvertical common curve with more than eight formal squared labels, project every possible label collision and require enough combined mergers to bring the label count down to eight. Include all roots of leading-coefficient and reduced-representation denominator factors. The only nonvertical common factors with at most eight formal squares are the four occurrences of `u²v²+uv+1` in the `(3,4,2)` words. They give `(uv)^3=1` and hence `u^(−3)v^(−2)=v`, so B and C coincide, contrary to exactly three deficits. The checker explicitly prohibits any unhandled low-spectrum curve.

Project u to a real phase by `u=(1+ix)/(1−ix)`, and v by `v=(−1+iy)/(1+iy)`. Inclusive intervals `[.57,1]` and `[0,.58]` respectively cover the physical phase regions `1/√3<x<1` and `0<y<1/√3`. For each minimal x-factor use its exact field and factor the specialized real-imaginary closure gcd in y. The exact squared spectra in these field factors account for every possible branch. Each retained factor has a forbidden equality or boundary, a coalesced vertex or unit chord, or at least nine exact squared labels. No further extension argument is needed in these two types.

## 2. Equal multiplicities: all nonperiodic words

For `(3,3,3)`, write the steps u,v,w directly and `ω=−1/2+i√3/2`. The exact total angles give `uvw=ω`, so `w=ω/(uv)`. Make the edge prefix sum P and its conjugate-reciprocal Q in `Q(ω)[u,v]` after clearing monomials. Rotation, reversal and letter interchange leave 25 normalized words. Only `ABCABCABC` yields identically zero closure.

The common factors in the other 24 words are, up to scalar, among `u−conj(ω)`, `u²v−ω`, and `v+1`. They give respectively a negative-imaginary A step, C=A, and zero B deficit. The remaining necessary resultant over `Q(ω)` projects to a rational polynomial by multiplying by its coefficient conjugate. Make the standard tangent substitution `u=(−1+ix)/(1+ix)`, and use the gcd of real and imaginary parts on `[0,.58]`. For each real x-root in the window specialize the original two-angle tangent closure over `Q(x,√3)`, using the real positive square root, and factor its real-imaginary gcd in y. Every finite factor is empty or contradicts the boundary and distinctness conditions in the replay. Each x-root is treated separately before adjoining √3, so there is no assumption that a chosen conjugate embedding preserves the sign of that auxiliary root.

## 3. Periodic ABCABCABC

Set `α<β<γ` for the three deficits and `S=α+β+γ=π/3`; rotation and reversal let the motif be in this order. The boundary squares are `S_t=2−2cos t` for `t=α,β,γ`. Convex offset three has the three squares
```
F(a,b)=3−2cos a−2cos b+2cos(a+b).
```
They are strictly decreasing in each argument on `(0,π/3)^2`, so `F(β,γ)<F(α,γ)<F(α,β)`. All exceed the largest boundary square, since
```
F(β,γ) > F(S−γ,γ),     F(S−γ,γ)−S_γ = 2−2cos(S−γ)>0.
```
Here `β<S−γ` since α>0.

Convex offset two consists of four-edge star chords. Let G_b denote the square with middle deficit b, and with the other two deficits a,c. Pair its first and last two-edge chords. Their lengths are `2sin(a/2)`, `2sin(c/2)`, and their angle is `b+(a+c)/2=(S+b)/2). Expanding the cosine rule gives
```
G_b = 1 + 4sin²(b/2) − 4sin(b/2) cos((a−c)/2).
```
Swapping two distinct middle choices while holding one endpoint fixed shows `G_γ<G_β<G_α`: each squared endpoint term and the positive mixed term increase when the larger deficit becomes the endpoint instead of the middle. Also `G_b>max(S_a,S_c)` by the same positive cosine. For either endpoint c there is the exact identity
```
F(b,c)−G_b = 4sin(b/2) cos(π/6+b/2+c)>0,
```
since `b/2+c<S`. Thus `S_γ<G_β<F(β,γ)`, and G_β necessarily supplies the eighth label beyond the unit, the three boundary levels, and the three F levels. G_γ is below G_β, above S_β and below all F levels, so it must equal S_γ. G_α is above G_β and above the boundary labels; it is strictly below F(α,γ) and F(α,β), so it must equal F(β,γ). These two equalities are the necessary phase tests.

The standalone Node cover enforces the two equalities on outward dyadic-style fixed-point intervals with denominator 10^27, a rational alternating Machin enclosure for S, and alternating Taylor sine/cosine bounds. It starts at `[0,.35] × [0,1.05]` for `(α,β)`, recovers γ by the sum identity, and keeps all strict chamber boundaries unless individually disproved. On retained boxes containing the two equalities, the measured palette is exactly the eight known labels above. Reconstruct the nine reference points by accumulating their unit edges and test each of at most 512 assignments of distances to the first three noncollinear references. At fixed support, subtracting the original circle equations gives a unique point per triple; all nine reference distances are enclosed and checked against the palette. A candidate too close to any reference to realize the least positive palette value is not a distinct extra point. The 887 visited boxes reach maximum depth 32, with 19 terminal extension boxes and zero eligible new points. The checker throws on any unresolved cell.

**Replay.** Run `python verify-two-multiplicities.py`, `python verify-balanced.py`, and `node verify-periodic.js`, comparing their concatenated stdout in that order to the receipt. These are exact algebraic or outward interval checks, not a sample of nine-gon coordinates.
