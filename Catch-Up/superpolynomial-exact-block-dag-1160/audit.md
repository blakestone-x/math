# Independent proof audit

The scope is the pure exact-block rule with every residual witness above the block maximum present, and no alternate terminal or semantic rule. It includes arbitrary concrete blocks and shares identical game positions, so it is stronger than a certificate-language obstruction or a tree-only count. It does not state the true game outcome.

The 148-state finite response table and all 468 short choices were freshly replayed. In a bounded prefix with j≤22, only the first exact block can be a singleton: in every child the running deficit is the counter just removed. Each subsequent block therefore consumes at least one of the 21 small counters 2 through 22 outside its maximum. This proves the 22-step prefix bound without assuming the tracked absence set survives recentering.

For the first split, j≥T+7 makes both witnesses and both child windows available. The second witness is above the first child's new top, and preservation of every counter above a window top is an invariant of selected continuation because chosen exact blocks and witnesses are at most that top. In the long case the window of child i ends at old offset T+7i+m≤T+8m−7<j, so the exact block touches none of its counters. Child i deletes a witness that is strictly above any later child's top. Thus the counted continuations are disjoint as sets of concrete positions, even in a DAG.

The width induction is strict. The two-child case uses Bernoulli's inequality, and the many-child case uses m≥U/(512p) and U>H_p to absorb the extra power of m. Taking p=floor(log W/(4 log log W)) then gives a positive constant times (log W)²/log log W in the log of the lower bound. This count is conditional on the existence of a proof in the prescribed language.
