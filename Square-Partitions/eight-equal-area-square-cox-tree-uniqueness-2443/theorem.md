# Eight equal areas in the unit square: uniqueness for the Cox tree incidence

**Theorem (computer-assisted).** Among [embedded pressure-balanced trees with the Cox incidence](equations.md) and eight face areas $1/8$, exactly one has interior interface length $L\le3.598$, up to square symmetries, relabeling and null modifications of the partition. It is symmetric in both coordinate axes in the centered square with the stated orientation. Its length satisfies
$$
 3.597842892054345519790824<L<3.597842892054345519790825.
$$
The theorem assumes neither reflection symmetry nor a short-arc choice. It is a classification within a specified incidence and cutoff, **not** an optimality result among arbitrary networks or measurable partitions.

[Cox and Flikkema (2010), Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf) give the numerical tree candidate; see also [Cox's table, p. 4](https://users.aber.ac.uk/sxc/MINPICS/best_candidates_1.pdf#page=4). The geometry is credited to that work. Their exterior-once, unit-area-per-face normalization gives $\sqrt8(4+L)$, consistent with their rounded 21.490. The global-to-local method is related to the [six-cell calculation](https://github.com/blakestone-x/math/blob/e74b5e049f5171f1604efac8c2ab8da55a7c8d26/Square-Partitions/six-equal-area-square-exact-wheel-2387/theorem.md), but the pressures, matching and area equations here are for a tree with no central chamber.

## Proof

1. **Physical existence.** The [explicit construction](construction.md) uses a four-variable contraction on a cube of radius $10^{-30}$. It gives positive lengths, distinct open-side tips, an embedded tree, exact masses, $120^\circ$ triples, orthogonal wall contacts and signed pressure curvatures. In the numbering of [the equations](equations.md) its upper right vertex is $B_1$ and its right middle vertex is $P_R$. Its remaining vertices, tips and arms are the indicated reflections, and it realizes this incidence below the cutoff with the stated length. Only this existence step uses a symmetric ansatz.
2. **Equations for arbitrary competitors.** Every physical tree in the stated class gives a vector of 13 lengths, 13 signed turns and 13 signed curvatures. [The matching and area calculation](equations.md) gives the necessary equations and shows that identical vectors determine identical embedded networks after normalization. The turning equations are real equalities from the eight positively traversed faces, so they also constrain any hypothetical long arcs.
3. **Global coverage, then injectivity.** The [box theorem](coverage.md) places every such vector in one closed box by eight weighted polygon tests, 8,192 conductance corners and seven rounds of checked rational linear inequalities. A selected 39-equation residual map is injective on that entire box. In particular its zero from step 1 is the only possible vector of a physical tree in the class. This proves the theorem, including the absence of equality at the cutoff.

The only use of a separate construction is the existence and length calculation. For standalone checking, [construction.md](construction.md), [upper.py](upper.py) and [upper.txt](upper.txt) are included byte-for-byte from the 2431 packet (manifest SHA-256 **004e3e286a0993f91a571a9f78a21e82b5db265a2c10e43e268581e2b488dd07**). No relaxation obstruction, connectedness result or lower-bound reduction is used. The proof does not invoke a theorem for seven cells.

## Reproduction and scope

Run in Bash from this directory with Python 3 and assertions enabled. The standard library and the included plain-text data suffice.

~~~
set -e -o pipefail
for f in upper lengths contract unique; do
  python3 -B "$f.py" | diff -u "$f.txt" -
done
~~~

The final check repeats the length, turn and linear coverage steps. The independent construction must also be checked. The numerical search that suggested the polygons and sparse row indices is not a proof input.

The incidence hypothesis specifies one embedded trivalent tree with eight distinct open-side tips and no extra contacts. Straight edges are included as zero-curvature limits. Length collapse is excluded by positive global lower bounds. Coincident tips, a junction on a wall, tips at square corners, other tree arrangements, cycles, disconnected interface graphs or repeated faces of one label are not classified by this theorem.
