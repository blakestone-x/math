# The exact cycle-forest reveal extremum at nonsquare orders

**Theorem.** Let \(t=\lceil\sqrt n\rceil\ge6\). Among unions of simple cycles on \(n\) vertices whose unrestricted burning time is \(t\), the maximum least persistent reveal width needed to attain time \(t\) is
\[
                   n-2t+2+\mathbf 1_{\{n<t^2\}} .
\]
This holds both when all newly revealed vertices fill slots and when only those still unburned do. The square case was proved in the [original packet](theorem.md). This companion proves the nonsquare case throughout \(1\le d=t^2-n\le2t-2\).

## Which vertices can be ignited first?

A capacity assignment distributes the odd lengths \(1,3,\ldots,2t-1\), one per round, to the cycles, with total assigned length at least each cycle's order. This is necessary because a round-\(i\) source covers at most \(2(t-i)+1\) vertices in its cycle by round \(t\). The first source cannot be omitted in a successful play: subsequent capacities sum to \((t-1)^2<n\). Capacities from omitted later rounds may be assigned arbitrarily.

Conversely, partition each cycle into consecutive arcs of integer sizes bounded by its assigned lengths, allowing empty arcs. To prescribe a first vertex in the cycle assigned \(2t-1\), ensure that its largest arc has at least one vertex, moving one unit of arc size from a nonempty arc if necessary, then rotate that cycle's layout so a midpoint of the largest arc is the prescribed vertex. Each nonempty arc is covered by the final radius of its planned midpoint. A midpoint already burned at its planned time is harmless: if round-\(j\) fire reached round-\(i\)'s midpoint by round \(i\), its distance from that source is at most \(i-j\). The triangle inequality puts the whole planned radius-\((t-i)\) ball inside that earlier source's final radius-\((t-j)\) ball. In such a round, or an empty-arc round, one can ignite any unburned vertex if needed without invalidating the plan. Thus the possible first vertices are precisely the vertices of cycles that can receive \(2t-1\) in some capacity assignment.

Write \(S\) for their total order. A width \(k\le n-S\) allows the first reveal to avoid these vertices. For \(k\ge\max(n-S+1,\lceil n/2\rceil)\), choose an eligible revealed first vertex and fix a compatible rotated assignment. All remaining unburned vertices are known by the second reveal: two full batches would disclose \(2k\ge n\) distinct vertices, while a short batch exhausts unrevealed unburned vertices. All subsequent choices in the preceding construction are then legal. We obtain
\[
    n-S+1\ \le\ k^*(G)\ \le\ \max(n-S+1,\lceil n/2\rceil).
\]

## Swapping the two largest lengths

Suppose \(S\le2t-3\). Take a capacity assignment with \(2t-1\) in cycle \(A\) and \(2t-3\) in cycle \(B\). If they differ, exchange the two lengths: the second-largest alone covers \(A\), and the larger only helps \(B\). Thus both original recipients are eligible (also when they coincide). Their total assigned length is at least \(4t-4\). Across all cycles the sum of excess assigned lengths is exactly \(d\), with every cycle's excess nonnegative. The union of these recipients therefore has order at least \(4t-4-d\ge2t-2\), contradicting \(S\le2t-3\). Hence \(S\ge2t-2\). Since \(n-2t+3\ge\lceil n/2\rceil\) for \(t\ge6\), the upper bound is \(n-2t+3\).

## An attaining forest for every nonsquare slack

Start with \(t-1\) cycles: a distinguished cycle of length \(2t-2\), a four-cycle, and one of each odd length \(5,7,\ldots,2t-3\). They sum to \(t^2-1\). Reduce nondistinguished lengths by a total \(d-1\), keeping each at least four. The total possible reduction is \((t-3)^2\ge2t-3\) for \(t\ge6\), so this is always possible. The old odd lengths cover the shortened cycles, with \(1+3\) for the four-cycle and \(2t-1\) for the distinguished one. The forest has unrestricted time \(t\), since \((t-1)^2<n\).

If \(2t-1\) were assigned to another cycle, the distinguished one would need at least two lengths. With \(t\) lengths and \(t-1\) cycles, each other cycle would get exactly one. Every cycle has order at least four, so 1 and 3 must both go to the distinguished cycle, contradicting its order \(2t-2>4\). It follows that \(S=2t-2\), attaining the upper width.

## Verification and scope

Independently reconstructed the prescribed-first-vertex covering argument, largest-length swap, and attaining family. The optional [integer replay](check-nonsquare.cjs) enumerates 4,964 and 43,104 cycle-order partitions for \(t=6,7\), of which 2,014 and 12,309 are \(t\)-burnable; all orders agree with the theorem. The enumeration is not a proof dependency. The model is the persistent version of [Bonato, Marbach, Marcoux and Mishura's liminal burning](https://arxiv.org/abs/2505.10727). [Ambrose et al.](https://arxiv.org/html/2509.20572v2#S3) use tilings to study square paths; their first-centre restrictions address a different graph family. Targeted source checks did not locate this nonsquare extremum. This does not settle the exact width of a single cycle or of every disconnected instance. No external peer review is claimed.
