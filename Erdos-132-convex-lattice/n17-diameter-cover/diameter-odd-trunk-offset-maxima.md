# Chord extension and strictly increasing offset maxima in odd diameter trunks

**Theorem.** In any finite planar set, let an odd simple diameter trunk have length `n=2h+1≥5`. Normalize its diameter to one and write its trunk vertices in counterclockwise convex order as `V_0,…,V_(n−1)`, all indices cyclic. Put `M_k=max_j |V_j V_(j+k)|` for `1≤k≤h`. Then
```
M_1 < M_2 < ... < M_h = 1.
```
More strongly, for every `1≤k<h` and every `j`, at least one of `V_(j−1)V_(j+k)` and `V_jV_(j+k+1)` is strictly longer than `V_jV_(j+k)`. If the trunk's turn deficits take `d` distinct values, the trunk itself determines at least `d+h−1` distances. In particular, an eight-distance set with a nine-cycle has at most five distinct trunk deficits; a seven-cycle has at most six. No bound on the maximum diameter degree or multiplicity is needed.

## 1. Exterior turns of the ordinary convex polygon

Every diameter endpoint is strictly exposed, and disjoint diameter edges cross properly. Consequently the odd cycle is the canonical star: its edges join convex indices separated by `h`, and the clockwise-opposed rays of its two spokes at `V_i` enclose its turn deficit `θ_i>0`. The known odd-trunk argument gives `Σθ_i=π`: traversing by convex step `h`, all positive turns are `π−θ_i`, and the turning index is `h`. See the [odd-trunk angle lemma](diameter-odd-trunk-two-deficits.md#traversal-and-total-deficit).

For a boundary side `V_iV_(i+1)`, the two endpoints have the common unit-spoke center `V_(i+h+1)`. The base angle of that isosceles triangle is `(π−θ_(i+h+1))/2`. At `V_i`, the preceding side's corresponding angle is `(π−θ_(i+h))/2`. The rays of the two centers occur in order `V_(i+h),V_(i+h+1)` when sweeping the interior tangent cone from its outgoing side to its reversed incoming side. Thus the two base angles overlap by `θ_i`, and the ordinary convex exterior turn is
```
ω_i = θ_i + (θ_(i+h)+θ_(i+h+1))/2.
```

For any consecutive block `V_j,…,V_(j+k)` with `1≤k<h`, the original block of indices and the union of the two shifted blocks by `h` and `h+1` are disjoint: after starting at index zero they are contained in `[0,k]` and `[h,h+k+1]` with `h+k+1≤2h`. Every deficit contributes at most once to the sum of the block's exterior turns. Some positive deficit contributes strictly less than once, for example the first or last shifted index, each counted with weight one-half. Therefore
```
ω_j + ... + ω_(j+k) < π.
```

## 2. The chord extension

Lift boundary edge directions of this block and its incoming and outgoing edges to a strictly increasing sequence from direction `ψ_-` of `V_(j−1)V_j` to direction `ψ_+` of `V_(j+k)V_(j+k+1)`; their total increase is the block sum above, less than π. The direction `χ` of the chord from `V_j` to `V_(j+k)` lies between the first and last walked edge directions, since the chord is their vector sum within this sector. This is also true for `k=1`, where the chord itself is the sole walked edge.

The angles between the chord and the two outward wing edges at its endpoints are `π−(χ−ψ_-)` and `π−(ψ_+−χ)`. Their sum exceeds π, so at least one is strictly obtuse. By the cosine rule the opposite side of that wing triangle is strictly longer than the original chord; it is the asserted offset-`k+1` chord. Taking a maximal chord for each k proves the strict chain. Finally, the `n` boundary sides encode exactly the deficit lengths `2 sin(θ_i/2)`; the common centers give a bijection and this function is strictly increasing in the physical angle range. The (h-1) subsequent maxima all exceed every boundary side.

## 3. Two more nine-cycle restrictions away from large angles

Read the successive deficits `α,β,γ` along the star traversal. The three-edge chord is at convex offset three and has squared length
```
F(α,β)=3−2cos α−2cos β+2cos(α+β).
```
The function strictly decreases in either argument on `(0,π/3)^2`: for example its derivative in α is `−4 sin(β/2) cos(α+β/2)<0`. Its minimum when all deficits are at most M is at least `(2cos M−1)^2`. A four-edge chord, at convex offset two, is the sum of the first and last two-edge chords. Their lengths are `ℓ_α,ℓ_γ` with `ℓ_t=2sin(t/2)`, and their mutual angle is `β+(α+γ)/2`.

If all deficits lie in the rational radian interval `[.30,.40]`, offset one is at most `ℓ_.4`, offset two is between `2ℓ_.3 cos .4` and `2ℓ_.4 cos .3`, and offset three is at least `2cos .4−1`. For the offset-two estimate, use the cosine rule with the two lengths in `[ℓ_.3,ℓ_.4]` and mutual angle in `[.6,.8]`; the cosine is positive throughout, so the squared expression is increasing in both chord lengths. The consecutive bands are disjoint: the offset-one maximum is less than .4, the offset-two minimum exceeds .54, its maximum is below .8, and the offset-three minimum is at least .84, all from the first alternating sine and cosine inequalities.

A nonregular nine-trunk has at least two offset-two lengths. Otherwise the step-two traversal (coprime to nine) has equal edges and equal two-step chords, because convex offset four is always the diameter. Cosine law and convex index order give a constant positive turn at every vertex, so the vertices are regular. At least three distinct deficits also entail at least two offset-three lengths: if F is constant along angle adjacencies, each angle type has a unique neighbor by strict monotonicity, so a connected cyclic angle word visits at most two types. Thus four or more deficits in this separated-band regime would give at least `4+2+2+1=9` distinct distances. An eight-distance nine-trunk whose deficits all lie in the indicated interval therefore has at most three types.

Finally, suppose a nine-trunk has exactly five deficits and the maximum M is strictly below π/5. Since `2cos M−1>ℓ_M` there, every offset-three chord exceeds every boundary side. With five boundary levels and the diameter, there can be at most two offset-three values in an eight-distance set. Color each undirected adjacency of deficit types by its F value, including loops. Each color is a matching with loops allowed, because for a fixed angle F is injective in its neighbor. The underlying simple graph is connected, has five vertices and maximum degree two, and is not a five-cycle because alternating two colors cannot color an odd cycle. It is therefore a four-edge path. Each path edge must be traversed at least twice by the closed nine-step deficit walk, so all four occur exactly twice and there is precisely one loop. Only a path endpoint can have a loop, as the two colors are already used at an interior vertex. Rotating if necessary, the angle word has form `A A B C D E D C B` with five distinct letters, giving multiplicities `(2,2,2,2,1)`. The inequality `2cos M−1>ℓ_M` follows by writing `s=sin(M/2)`, since `1−4s²>2s` holds for `s<sin(π/10)=(√5−1)/4`.

In the large-angle regime, this last palindrome reduction is not claimed. The universal offset-maxima theorem itself has no angular restriction beyond that of an odd diameter trunk.
