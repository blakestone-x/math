# Endpoint clarification for the no-preliminary-pin argument

[1840, §4, “Without a preliminary pin”, lines 135–139](https://github.com/blakestone-x/math/blob/67f0312497165435a5771e98a5a0a066ec818266/Erdos-132-convex-lattice/adaptive-pin-rotation-frequency-1840/theorem.md#L135-L139), theorem SHA-256 `ace3bc35b4e2a2415f529f8c07e2567efc7c9184a5661a180adb86323ec4cdb3`, line 137: replace the **second** strict comparison by a weak one:
$$
 \Lambda>Q_0+E/2\ \ge\ \max(1/3,2E,F(G)).
$$
Equality in the second comparison is possible when $E=0$ and $Q_0=F(G)$.

1. The contradiction hypothesis after cropping is $A-5E/2>Q_0$, so $\Lambda=A-2E>Q_0+E/2$ strictly.
2. Since $0\le E\le h$, (3) gives $Q_0+E/2>\max(1/3,2E)$ and $Q_0+E/2\ge F(G)$. Therefore $\Lambda>\max(1/3,2E,F(G))$ strictly, as required.

In particular $\Lambda>2E$ implies $\Lambda>A/2$, and $\Lambda>F(G)$ implies $A+F(G)<2(A-E)$, $F(G)<2\Lambda$ and an empty final guard. The hypotheses, conclusions and all later estimates, including the $13/25$ application, are unchanged. The original theorem file is not modified.
