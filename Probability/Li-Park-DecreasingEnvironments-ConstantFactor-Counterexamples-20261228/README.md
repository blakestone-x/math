# Decreasing conductances can reverse both recurrence and transience

Negative answer to Li–Park Question 7.4: deterministic one-drop conductances decrease by at most a fixed factor on a fixed planar graph of maximum degree four, all frozen networks are transient, but the actual walk is recurrent almost surely. A separate prior-derived companion strengthens the authors' opposite direction from high-probability to almost-sure transience while all frozen networks are recurrent, answering their final §7 question in their original graph class. Prior holding-room and backtracking estimates fully credited. No uniform-total-conductance or bounded-degree claim for the opposite construction in these manuscripts. Two independent internal mathematical/source audits passed for each; priority provisional.

[Main proof](paper.md) · [Opposite direction](opposite-almost-sure.md) · [Main audit A](audit-main-a.md) · [Opposite audit A](audit-opposite-a.md) · [Both audit B](audit-both-b.md)

## Bounded-degree decreasing-recurrence counterexample

[Degree-three port-ray realization](degree-three.md) · [Audit A](degree-three-audit-a.md) · [Audit B](degree-three-audit-b.md). Every frozen network recurrent, actual walk transient almost surely from every fixed start. Exact bound on combinatorial degree three; vertex weighted totals are not uniformly bounded in this construction.

## Uniform total conductance by exact bundle lumping

[Bundle lift](uniform-total.md) · [Audit A](uniform-total-audit-a.md) · [Audit B](uniform-total-audit-b.md) gives an almost-sure decreasing-recurrence reversal with every weighted vertex total ≤1. This is a separate answer to the other alternative in Remark6.5, not simultaneously bounded degree; elementary strong lumping credited.

## Simultaneous bounded degree and total conductance

[Direct weighted shortcut and finite binary-tree room construction](simultaneous-bounded-degree-total.md) strengthens the earlier separate reductions: max combinatorial degree and every weighted vertex total are both ≤5, all edge weights≤1, deterministic one-drop fixed-factor decrease, every frozen network recurrent and actual walk transient almost surely. This simultaneously meets both restrictions in Remark6.5 and answers the final §7 almost-sure question. [Audit A](simultaneous-audit-a.md) · [Audit B](simultaneous-audit-b.md). No uniform positive lower bound on weights.

## Uniform degree/total bound in the opposite Question7.4 direction

[Branching grouped binary-room construction](q74-uniform-degree-total.md) · [Audit A](q74-uniform-audit-a.md) · [Audit B](q74-uniform-audit-b.md). Fixed graph max degree and total conductance both ≤5, every frozen network transient, actual walk recurrent almost surely. This stronger alternative is not asserted planar, unlike original degree-four spine construction. Same source question; priority provisional.

## Optimal simultaneous combinatorial degree

[Triangle subdivision expander construction](optimal-degree-three.md) gives max degree three and uniformly bounded total conductance three simultaneously, every frozen network recurrent and actual walk transient almost surely. Degree three is optimal under fixed-factor comparable decreasing conductances; the degree-two obstruction is prior one-dimensional recurrence plus the two-sided reduction. Holds for sufficiently small fixed α, while the degree-five direct result above has wider factor range α<1/2. [Degree-four parent construction and exit law](finite-expander-degree-four.md) · [Parent review](finite-expander-degree-four-audit.md) · [Optimal-degree review A](optimal-degree-three-audit-a.md) · [Review B](optimal-degree-three-audit-b.md). Same source program, priority provisional.
