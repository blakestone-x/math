# Fathom proof batch 1241: reachability obstruction for translated Catch-Up pairs

From the actual initial board [1,N], a player who always picks the
largest weak-parity counter can prevent entry into either of the
two translated-pair regions of batch 1236 when N≥6, regardless of
which player starts or is trying to reach the region. The main
height region is already avoidable for N≥4. The [theorem](../Catch-Up/paired-region-avoidance-1241/theorem.md)
gives the complete small-board forcing classification with initial
visits and visits during an unfinished turn counted.

The weighted score identity is an obstruction to forcing these
subgames against every legal reply. It neither evaluates the
original minimax game nor says the avoiding plays are score-optimal.
An independently implemented whole-turn solver matched every N≤8
case, including immediate insufficient-sum termination. The
published replay uses the same terminal convention and matches
153,880 main-target and 153,790 spread-target states.
