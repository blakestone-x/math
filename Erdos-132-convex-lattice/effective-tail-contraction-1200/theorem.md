# Tail contraction: a logarithmic-power bound for Erdős–Pach #132

For a set of $n$ distinct points in the Euclidean plane let $r$ count the positive distances occurring on at most $n$ **unordered** pairs. Call these distances rare and the others rich.

**Theorem.** Given an integer $K\ge 1$, set
$$
L=6((K+1)^2+1),\qquad M=25(1+\lceil\log_2 L\rceil),\qquad
F(K)=2^{K\cdot 6^{M+9}} .
$$
If $n\ge F(K)$ then $r>K$. In particular, $n\ge 2^{6^{159}}$ suffices to force two rare distances. Uniformly in the point set,
$$
r=\Omega\!\left((\log n)^{1/131}\right).
$$

**Scope and dependencies.** This is a classical argument building on [Dwij Mehta's Lean proof of divergence](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md) and [the explicit one-band estimates of batch 1199, §§1–3](../effective-mehta-threshold-1199/theorem.md). The new step is to retain the **actual number of unpeeled points** in the edge inequality. It forces geometric decay from one band to the next. We do not use the final bound or the absolute pigeonhole step of batch 1199. The numerical result and the new argument are not themselves Lean-checked. No priority is asserted. This does not settle [the all-sizes question](https://www.erdosproblems.com/132), nor does it give a practical search cutoff.

## 1. Inputs and scale choices

Assume $r\le K$. Write $B_i$ for the union of the first $i$ layers obtained by repeatedly removing the extreme vertices of the remaining set. Let $\alpha=1/L$, $C_0=16(81\cdot36)^2+1=136048897$, $I_0=2$. At every step $0\le t<M$ take
$$
I=I_t,\quad W=L(6C_0 I^2+K+3),\quad J=I_{t+1}=W^3,\qquad
\epsilon=\frac{\alpha}{4(1+8J)}.
$$
Thus $J>I$, $J>K$. Set $R_t=n-|B_{I_t}|$.

Here are the exact inputs needed at this step. As shown in [batch 1199, §§2–3](../effective-mehta-threshold-1199/theorem.md), $n\ge 2^{47000}J^{25000}$ suffices. Those estimates use only $K\ge1$, $J\ge K$, $2\le I<J$, the constants $\alpha,C_0$ and the displayed $\epsilon$, not the previous rule for choosing $J$ or the number of steps.

* There are at least $J$ distinct distances, by the [two-anchor bound](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Main.lean#L226-L235) and $n\ge 2J^2+3$. Among the $J$ largest distances, at least $J-K$ are rich.
* The total number of pairs internal to $B_I$ at any of those $J$ distances is at most $(C_0 I^2 J^{2/3}+1/2)n$ ([few layers](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L312-L349)).
* For the 2-core of any such distance graph, at most $\epsilon n$ vertices outside $B_2$ have core degree above $36$ ([deep vertices](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/DeepAuxMain.lean#L326-L342)). All core degrees are below $8J$ ([degree bound as used in Main](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Main.lean#L134-L155)).
* The [surplus estimate for the remainder](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/SurplusAux.lean#L196-L216) gives $R_{t+1}\ge(\alpha-\epsilon)n$. We only need this estimate at the last step.

## 2. A relative, rather than absolute, loss

By averaging over the rich members of the $J$ largest distances, some rich $d$ has at most $\alpha n/6$ pairs internal to $B_I$. Indeed,
$$
(J-K)-6L(C_0 I^2 J^{2/3}+1/2)=L(K+3)W^2-K-3L>0
$$
since $W\ge L\ge30$. The distance $d$ may depend on $t$.

Let $H$ be the 2-core for $d$, with $v$ vertices and $e$ unordered edges. [All pairs at $d$ have both endpoints in $B_J$](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/Surplus.lean#L43-L59). Start with the graph on $B_J$: it has more than $n$ edges and $n-R_{t+1}$ vertices. Removing a vertex of degree zero or one cannot decrease edges minus vertices. Since the other sites are isolated, peeling this graph gives $H$. Consequently
$$
e-v>R_{t+1}.
$$
This is the inequality before substituting a uniform lower bound for the remainder in Mehta's surplus proof.

Set $x=|V(H)\setminus B_I|$. Every core edge not internal to $B_I$ is counted at least once in the sum of the core degrees of these $x$ vertices. They are outside $B_2$ and in $B_J$, hence $x\le R_t-R_{t+1}$. The deep-vertex estimate and degree bound give
$$
e\le\alpha n/6+36x+8J\epsilon n .
$$
Subtracting $v\ge x$ and using $8J\epsilon<\alpha/4$ yields
$$
R_{t+1}<35(R_t-R_{t+1})+\tfrac5{12}\alpha n,\qquad
R_{t+1}<\tfrac{35}{36}R_t+\tfrac1{36}\cdot\tfrac5{12}\alpha n .
$$
Iterating from $R_0\le n$ and using $2\cdot35^{25}<36^{25}$,
$$
R_M< (35/36)^M n+\tfrac5{12}\alpha n
\le (\tfrac12+\tfrac5{12})\alpha n=\tfrac{11}{12}\alpha n.
$$
But $\epsilon\le\alpha/36$ at the last step, so $R_M\ge(35/36)\alpha n$, a contradiction.

## 3. Paying for the finite sequence

We have $L\le30K^2$ and $30(6C_0+4)<2^{35}$. Thus $I_{t+1}\le 2^{105}K^9 I_t^6$. Summing this recurrence on logarithms from $\log_2 I_0=1$ gives
$$
\log_2 I_M\le\left(1+\frac{105+9\log_2 K}{5}\right)6^M
\le 24K\,6^M .
$$
For all $J=I_{t+1}\le I_M$, using $47000+25000\cdot24<6^9$ gives
$$
47000+25000\log_2 J\le (47000+25000\cdot24)K\,6^M
< K\,6^{M+9}=\log_2 F(K).
$$
This verifies all size assumptions simultaneously. For $K=1$, $L=30$, $M=150$, giving the claimed cutoff.

Finally $\lceil\log_2 L\rceil\le 6+2\log_2 K$ since $L\le30K^2$. Hence $M+9\le184+50\log_2 K$ and, by $6^{50}<2^{130}$,
$$
\log_2 F(K)\le6^{184}K^{1+50\log_2 6}\le6^{184}K^{131}.
$$
For $\log_2 n\ge6^{184}$ take $K=\lfloor((\log_2 n)/6^{184})^{1/131}\rfloor$. The theorem gives at least $K+1$ rare distances, proving the uniform growth bound.

### Checks

Run **python3 verify.py**. The standalone verifier includes the one-band coefficientwise majorant from batch 1199 and checks the new contraction, recurrence, rounding and growth constants by exact integer or rational arithmetic. It does not verify the underlying Lean files, the transcription of their witnesses or the geometric reasoning.
