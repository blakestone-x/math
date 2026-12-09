# Rank 34: ordinary order 28

Every simple connected bridgeless cubic graph of ordinary order 28 and girth at least six with 19 distinct links subdivided once admits a 16-edge acyclic matching. This completes the order-28 branch of the [rank-34 upper reduction](../rank34-reduction/README.md), without marking or graph enumeration and without assuming cyclically four-edge-connected seeds.

A decorated six-cycle is handled by the [bare hexagon transfer](hexagon-transfers.md), which also proves the geometry for the pure marked-hexagon transfers used below. At decorated girth at least seven, Tutte–Berge bounds maximum matching deficiency by six; parity leaves only one, three, or five. Choose a maximum matching maximizing the exposed ordinary count `t` and write `s=d−t` for exposed subdividing units.

| Deficiency | Scope | Proof |
|---:|---|---|
| 1 | `t=0,1` | [Near-perfect matching](deficiency-one.md) |
| 3 | `t=0` | [Reached excess three](excess-three.md) |
| 3 | `t=1` | [Two-dimer argument](deficiency-three-t1.md) |
| 3 | `t=2,3` | [Cycle-rank and shore argument](deficiency-three-t2-t3.md) |
| 5 | `s≤2` | [Cycle-rank argument](deficiency-five.md) |
| 5 | `s=3` | [Reached excess three](excess-three.md) |
| 5 | `s=4` | [Large shores](excess-four-large-shore.md) and [12-vertex hexagon case](hexagon-transfers.md) |
| 5 | `s=5` | [Reached excess five](excess-five.md) |

The only ambient forest bounds used are the explicitly cited small-girth induced forest and acyclic matching theorems. The rest is ordinary cut arithmetic, exact graph reductions, and constructive matching transport.
