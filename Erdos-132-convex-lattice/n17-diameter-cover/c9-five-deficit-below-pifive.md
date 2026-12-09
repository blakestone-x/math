# No five-deficit diameter nine-cycle below the π/5 aperture

**Theorem.** In a planar set with at most eight distances, a simple diameter nine-cycle whose largest turn deficit is strictly below π/5 has at most four distinct turn deficits. In particular any five-deficit nine-cycle must have a turn of at least π/5. This is an analytic statement, with no point count or diameter-multiplicity restriction.

Use the [offset-maxima and five-type path lemma](diameter-odd-trunk-offset-maxima.md). Normalize the diameter to one. If five distinct deficits occur under the aperture, their angle word must have the form `A A B C D E D C B`, where letters are angle values, not assumed in size order. The argument for that prior restriction is that every length at convex offset three is above the largest boundary side, so there are exactly two such offset-three levels. Their two colors on angle-type adjacencies are matchings. The five-vertex type graph is a path whose four edges are each traversed twice, with one loop at its endpoint A. Strictly order the two colors along the path (the loop is opposite in color to AB). For
```
F(x,y)=3−2cos x−2cos y+2cos(x+y)
```
the two color equalities are therefore
```
F(A,A)=F(B,C)=F(D,E),     F(A,B)=F(C,D).
```
Because F is strictly decreasing in either variable, B,C are on opposite sides of A. If B>A, the second equality forces D>B, and the first forces E<C. In this case the order is `E<C<A<B<D`. If B<A, the same reasoning gives `D<B<A<C<E`.

Write `ℓ_t=2sin(t/2)`, `S_t=ℓ_t²`. The convex offset-two square associated with three consecutive star turn deficits x,y,z is
```
G(x,y,z) = S_x+S_z+2ℓ_xℓ_z cos(y+(x+z)/2).
```
This follows by pairing the first and last two-edge chords. Below our aperture, G is strictly increasing in each endpoint and strictly decreasing in its middle variable. For example
```
∂G/∂x = 2sin x + 2ℓ_z cos(y+x+z/2)>0,
```
since each angle is below π/5. The middle derivative is strictly negative. All mixed terms are positive, so G exceeds both endpoint squares.

There is only one possible convex offset-two length strictly above the largest boundary side in the full eight-distance palette. Indeed the two offset-three levels are the only nonunit palette entries above that side, and the larger is the maximum M3 of offset three. By strict offset extension the maximum M2 of offset two is less than M3. Thus the only possibility above all boundary levels for any offset-two square is the smaller F level.

If `E<C<A<B<D`, the word has both `G(B,C,D)` and `G(D,E,D)`, and the latter is strictly greater by monotonicity. Both exceed the largest boundary square S_D, contradiction. It remains to treat `D<B<A<C<E`. The word supplies the five strictly ordered values
```
G(C,D,E)>G(A,B,C)>G(A,A,B)>G(B,C,D)>G(D,E,D).
```
The first exceeds S_E; all four others must be old boundary squares by uniqueness of the available new level and strict ordering. The next exceeds S_C, so it equals S_E. The third exceeds S_A, so it must equal S_C. The fourth exceeds S_B, so it must equal S_A. The fifth exceeds S_D, so it must equal S_B. In particular
```
r := ℓ_B/ℓ_D = 2cos((D+E)/2) > 2cos(π/5) = φ,
```
where `φ=(1+√5)/2`, since `G(D,E,D)=S_B`.

To use the F equalities, first note that at equal F a strictly larger spread between the two positive angles forces a strictly larger sum. Let T=x+y, z=|x−y|/2, and write
```
1−F(x,y) = 4(cos z−cos(T/2))cos(T/2).
```
This strictly decreases as z increases at fixed T. It strictly increases with T at fixed spread for `0<T<2π/5`, since `2cos(T/2)>1≥cos z`. The two formulas with the same T need not correspond to physical points to make this monotone comparison; the stated formula holds throughout the relevant argument rectangle. In `F(D,E)=F(B,C)` the first pair has larger spread, so D+E>B+C. Likewise `F(C,D)=F(A,B)` gives C+D>A+B. Now
```
1−F(x,y)=2ℓ_xℓ_y cos((x+y)/2)
```
and the strict cosine comparisons imply
```
ℓ_E/ℓ_C = r cos((B+C)/2)/cos((D+E)/2) > r,
ℓ_C/ℓ_A = r cos((A+B)/2)/cos((C+D)/2) > r.
```
Since `ℓ_B<ℓ_A` and `ℓ_D=ℓ_B/r`, the sum of the four smaller chord-to-largest ratios is strictly less than
```
r^(−1)+2r^(−2)+r^(−3) < φ^(−1)+2φ^(−2)+φ^(−3) = φ < 2.
```
Their angle-to-largest ratios are smaller still, as `ℓ_t/t` strictly decreases for positive t below π/5. Consequently D+B+A+C<2E. But the angle word has total deficit `2(D+B+A+C)+E=π` and `E<π/5`, forcing D+B+A+C>2E, contradiction.

The proof intentionally stops at the exact upper aperture: at M=π/5 a neighboring pair of maximum deficits can make one offset-three level equal a boundary level, so the prior two-color path statement cannot simply be assumed.
