# One-point rigidity of the regular pentadecagon

**Lemma.** If a planar point set contains all vertices of a regular pentadecagon and realizes at most eight positive distances, the only possible additional point is the center. In particular, there is no such 17-point set containing this polygon. This strengthens the one-point statement in an already excluded branch of the Erdős–Pach #132 finite search; it does not close any surviving 17-point case.

## Proof

Scale the circumradius to 1. Put `s_k = 2 cos(2πk/15)` for `k=0,…,7`. The old squared chord lengths in increasing order are `2-s_1,…,2-s_7`.

If a new point `P` is not the center, every circle centered at `P` meets the original circumcircle in at most two vertices. Thus its distances to the vertices give at least eight levels. They give exactly eight under the hypothesis, and those levels must contain all seven old lengths. Some two vertices are equidistant from `P`; their perpendicular bisector contains `P` and the center, and reflection in it preserves the regular vertex set. Since 15 is odd, a reflection axis fixes a vertex. Rotate to take that vertex as `v_0` and write `P=t v_0`, with `t≠0`. Its eight squared levels are `1+t²-t s_k`. Their increasing order is by increasing index when `t>0`, and the reverse when `t<0`.

Delete the one level not used by the seven old squared lengths. Set `A=s_1-s_2` and `B=s_2-s_3`, the first two old gaps. For the first three remaining indices in increasing level order let `C,D` be the positive absolute differences of successive `s_k`. A necessary condition is `AD-BC=0`, since the candidate gaps are `|t|C, |t|D`.

Here is an exact computation of that determinant. Set `x=s_1=z+z⁻¹`, with `z=e^(2πi/15)`. The recurrences are `s_0=2, s_1=x, s_(k+1)=x s_k-s_(k-1)`. Dividing the cyclotomic identity `Φ_15(z)=0` by `z⁴` gives `x⁴-x³-4x²+4x+1=0`. Since `z²-xz+1=0` and `z` has degree 8 over the rationals, this quartic is minimal for `x`. Consequently, a nonzero reduced coefficient vector represents a nonzero value.

Each entry below lists the coefficients in order `1,x,x²,x³`. To reproduce the table, generate the eight `s_k` by the recurrence and replace every `x⁴` by `x³+4x²-4x-1` in `AD-BC`.

| Omitted index | Positive t | Negative t |
|---:|:---|:---|
| 0 | (0, 0, 0, 0) | (-6, 3, 2, -1) |
| 1 | (5, -4, -3, 2) | (-6, 3, 2, -1) |
| 2 | (5, 3, -3, 0) | (-6, 3, 2, -1) |
| 3 | (8, -4, -2, 1) | (-6, 3, 2, -1) |
| 4 | (8, -4, -2, 1) | (-6, 3, 2, -1) |
| 5 | (8, -4, -2, 1) | (-2, -2, 0, 1) |
| 6 | (8, -4, -2, 1) | (0, 5, -1, -1) |
| 7 | (8, -4, -2, 1) | (6, -3, -2, 1) |

Only positive `t` with index 0 omitted survives. The first remaining gap then gives `t=1`, making `P=v_0`, not a new point. The center genuinely works: its distances to the vertices are all 1, and a unit chord on the unit circle would require angular separation π/3, not a multiple of 2π/15. This proves the lemma.

For the earlier two-point obstruction, see the [diameter-cover notes](../README.md).
