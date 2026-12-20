# The first overlapping windows are incompatible at every batch budget

**Candidate result.** Fix any number $r\ge2$ of batches. Suppose $r+1$ laboratories on a path can be reproduced exactly in $r$ batches at the weakest possible independent depolarization. Adding just one further laboratory at that noise level makes exact reproduction impossible. There is an explicit positive error bound valid for adaptive schedules. The result uses the finite game of [duality.md](../v5/duality.md) and complements the all-length two-batch result in [two-batches.md](two-batches.md).

## 1. Statement

Let $a=d^{-2}$ with $d\ge2$. On a path of $r+2$ laboratories the $r+1$ wires carry independent Weyl labels with identity probability $H\in[a,1]$ and all nonidentity probabilities equal. The simulator must preserve the global private records in the model of duality.md. The minimum achievable error in at most $r$ batches is at least
$$
 \boxed{\displaystyle
 E_r\ \ge\
 \left[\frac{2(H^r-a)+a(1-a)(1-H)^2}{2}\right]_+.}        \tag{1}
$$
By [oneround.md](../v5/oneround.md), the threshold for $r+1$ labs is $H=a^{1/r}$. At that parameter the numerator in (1) is strictly positive. The threshold for $r+2$ labs is therefore strictly lower by compactness. Equivalently it is bounded above by the unique root in $(a,a^{1/r})$ of
$$
                2(H^r-a)+a(1-a)(1-H)^2=0 .
$$
The expression is strictly convex, negative at $a$ since $r\ge2$, and positive at $a^{1/r}$. This bound need not be tight. For qubits and $r=2$ the true error there is $1/16$ by [amplification.md](../v5/amplification.md).

## 2. Reveal order and an adaptive scheduling inequality

Number the wires consecutively. A cut is a wire whose sender is called no earlier than its receiver. In each game batch, first choose the laboratories and all newly available free labels, then reveal the fresh independent labels on the cuts resolved that batch. These choices may depend arbitrarily on earlier batches. A cut is resolved when its sender is called, with identity probability $a$. The proof below never conditions on a future schedule.

Consider any window $W$ of $r$ successive wires. At least one of them must be a cut on every completed schedule, since $r+1$ vertices cannot have strictly increasing batch numbers in $r$ batches. Stop just before the first cut labels of this window are revealed, **after** the current batch and its free labels have been chosen. This stopping rule and the following bad event $B_W$ use only the information available at that moment, including all calls committed in the current batch. Declare the event bad if any of these conditions holds.

1. A free label in the window already assigned, including this batch, is nonidentity.
2. At least two cuts in the window will be revealed in this batch.
3. A wire in the window has its receiver already called or committed in this batch but its sender still outside the committed set.

In the third case choose the leftmost such wire. It must be a future cut, with a fresh independent uniform label at whatever later batch its sender is called. This remains true conditional on all current cut outcomes. Formally, sum over the possible future reveal batches, using the probability $a$ of identity conditional on each reveal decision just before the draw. Calling every lab once guarantees a reveal. Thus in all three bad cases the conditional chance that every wire in the window has identity is at most $a^2$. In the first case it is zero, in the second it requires at least two fresh current successes, and in the third it requires at least one current and one future success. In a good history it is at most $a$. Consequently for the game output law $Q$ and the all-identity event $G_W$,
$$
            Q(G_W)\le a-a(1-a)\Pr(B_W).                       \tag{2}
$$

On a good history, if the first wire in the window eventually has a nonidentity label, it must itself be the unique cut at this first reveal. To see this, suppose that the unique cut starts at a later sender $j$. Then that sender is committed. All preceding vertices in the window are also committed, by induction backwards using the absence of condition 3. The first wire was already resolved or is being resolved now. It is free by uniqueness of the cut and the stopping rule, so its label is identity by the absence of condition 1.

## 3. The contradiction between two windows

Let $W_1$ consist of wires $1,\ldots,r$ and $W_2$ of wires $2,\ldots,r+1$. Let $F$ be the event that wires 1 and 2 both carry nonidentity labels. On $F$ the two histories cannot both be good. Otherwise wire 1 must be the first cut of $W_1$ and wire 2 the first cut of $W_2$. Being a cut on wire 1 implies the sender of wire 1 is called no earlier than the sender of wire 2. But wire 2 is also in $W_1$, and the unique first cut of $W_1$ must be resolved strictly before every other cut of that window. This would place the sender of wire 1 strictly earlier.

By the union bound and (2), every admissible game law satisfies the linear inequality
$$
        Q(G_{W_1})+Q(G_{W_2})+a(1-a)Q(F)\le 2a.               \tag{3}
$$
Under the ideal law the three probabilities are $H^r,H^r,(1-H)^2$. The score on the left of (3) ranges from zero to two, since $F$ is disjoint from each all-identity event. A total variation distance of at most $\epsilon$ therefore changes its expectation by at most $2\epsilon$, yielding (1). The quantum lower bound uses the dense-coding experiment and the batched reduction from duality.md. It includes the coherent control class defined there.

In particular the first decrease past the one-round-saving threshold persists at every fixed budget. This argument does not establish strict decreases at every subsequent length for $r>2$. The two-batch theorem uses a stronger interior argument specific to that case.
