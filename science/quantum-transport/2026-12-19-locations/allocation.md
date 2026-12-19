# A closed allocation rule and sharp delay at the same degree

Use the notation of [the location theorem](locations.md). Write $k=10m+r$ with $m\ge0$ and $1\le r\le10$. Let $\epsilon_k(d)$ denote the infimum of the absolute shortfall under the same state, heat and location restrictions with degree at most $d$. Then
$$
 \epsilon_k(d)\asymp_k d^{-A}(\log d)^B,\qquad
 d_k(\epsilon)\asymp_k \epsilon^{-1/A}L^{B/A}.
$$

| $r$ | $A$ | $B$ |
|---:|---:|---:|
| 1 | $4m+1$ | $4m$ |
| 2 | $4m+4/3$ | $4m$ |
| 3 through 7 | $4m+2$ | $4m$ |
| 8 | $4m+8/3$ | $4m+4/3$ |
| 9 | $4m+3$ | $4m+2$ |
| 10 | $4m+4$ | $4m+8/3$ |

Adding ten available locations multiplies the optimal loss scale by $(\log d/d)^4$. In particular, a second location improves the inverse-degree loss scale to $d^{-4/3}$ and a third to $d^{-2}$. Four further locations leave the latter scale unchanged.

## Exact inverse location count

For small enough $\epsilon$, put
$$
 R=d/L,\qquad H=\epsilon^{-1}/L,\qquad S=\epsilon^{-1/2}/L .
$$
Here $H,S>1$. Feasibility of (1) requires $R>1$. Define
$$
 x=\log_R H,\qquad y=\log_R S,\qquad
 h=\lceil(x-1)/2\rceil,\qquad s=\lceil(y-1)/2\rceil .
$$
Then the least feasible location budget for (1) at this trial $d$ is exactly
$$
 \boxed{K=1+2h+6s-\mathbf1_{\{x+y\le2(h+s)\}} .}
$$

Indeed write $G=R^{-\alpha}$ with $0\le\alpha\le1$. The two incompatible changes require capacity at least $x$, the other six capacity at least $y$. A change with count $n$ has capacity $2n+1-\alpha$, except that the distinguished change has capacity $2n+1+\alpha$. At $\alpha=0$ the allocation uses $h$ or $s$ at each change. At most one count can be saved, by lowering the distinguished count by one. Let $u=2h+1-x$ and $w=2s+1-y$ be the two unused capacities, each in $[0,2)$. A saving requires
$$
 2-\max(u,w)\le \alpha\le\min(1,u,w).
$$
There remains an ordinary change of each type whichever type is distinguished. This interval is nonempty exactly when $u+w\ge2$. In that case distinguish a change of larger unused capacity. Its count is positive since its unused capacity is at least one and both demands are positive. This proves the formula, including the equality convention.

## Recovering the table

For fixed $m$ and sufficiently small loss the minimizing $R=D_k(\epsilon)/L$ and its two ordinary counts are as follows. The final column is the saving at that exact value.

| $r$ | $R$ | $h$ | $s$ | Saving |
|---:|---:|---:|---:|---:|
| 1 | $H^{1/(4m+1)}$ | $2m$ | $m$ | 0 |
| 2 | $(HS)^{1/(6m+2)}$ | $2m+1$ | $m$ | 1 |
| 3 through 7 | $S^{1/(2m+1)}$ | $2m+1$ | $m$ | 0 |
| 8 | $(HS)^{1/(6m+4)}$ | $2m+1$ | $m+1$ | 1 |
| 9 | $H^{1/(4m+3)}$ | $2m+1$ | $m+1$ | 0 |
| 10 | $(HS)^{1/(6m+6)}$ | $2m+2$ | $m+1$ | 1 |

To check the rows, $y/x=\log S/\log H$ tends to $1/2$ strictly from below. In rows 1, 3 through 7, and 9 the binding demand is respectively $x=4m+1$, $y=2m+1$, and $x=4m+3$. No count can be saved there. Immediately below the tabulated $R$ the respective count rises by one at each change of the binding type, offset by a saving of at most one. In the remaining rows $x+y=2(h+s)$ exactly and neither demand is an odd integer. Lowering $R$ loses the saving immediately. Since $K$ is nonincreasing in $R$ by the capacity formulation, each row is optimal. Extra unused counts can be padded.

In the last row specifically, $4m+4<x<4m+5$ and $2m+1<y<2m+2$ for small loss. Distinguish a **single-edge** change and take $\alpha=y-2m-1<1$. Choosing $\alpha=1$ would instead give $R\ge H^{1/(4m+4)}$, losing a logarithmic factor even though the power exponent is the same.

Substituting $H,S$ into $D_k=LR$ yields the first table. For fixed $A>0$ the inverse estimate follows by evaluating the degree scale at $\epsilon=C d^{-A}(\log d)^B$ with sufficiently small and sufficiently large fixed $C$. Then $L\sim A\log d$.

## Simultaneously attaining the peak delay scale

The upper construction in [the location theorem](locations.md) can also attain peak proper delay $O_k(1/\epsilon)$. This matches the lower [speed obstruction](../2026-12-19-heat-cost/speed.md) even with the degree restricted to $O_k(D_k(\epsilon))$.

Set $D=D_k(\epsilon)$. The base width satisfies $G\ge D\epsilon$ for small enough loss. For $k=1$ one incompatible change is ordinary with count zero, and $D=\epsilon^{-1}$ forces $G=1$. For $k=2$ an ordinary single-edge change has count zero, and $D=\epsilon^{-3/4}$ forces $G\ge\epsilon^{1/4}$. For $k\ge3$ use $D\le D_3=\epsilon^{-1/2}$ and $DG\ge L$.

At each change stop refining as soon as the current scale $u$ is at most $\sigma_i$. When refining from $u_{\rm old}>\sigma_i$ at parent radius $R_0=b_0Lu_{\rm old}$, take
$$
 \gamma=\max(R_0 L/D,D\epsilon),\qquad
 u=\gamma/D=\max\{b_0(L/D)^2u_{\rm old},\epsilon\}.
$$
Whenever the second choice dominates, that refinement is the last because $\epsilon\le\sigma_i$. Otherwise the old recurrence is unchanged. Thus at most the allotted number of locations is used. For fixed $0<b_0<1$,
$$
 L/D\le \gamma/R_0\le D/(b_0L).
$$
At a fixed fractional buffer from the parent weight boundaries, the angular separation is bounded below by a constant times $\min(\gamma/R_0,R_0/\gamma)$, by the arctangent formula. This is at least a fixed positive multiple of $L/D$. The unwanted infinity jump of the local step also remains at angular distance at least $cL/D$ throughout the parent interval. The new radius $b_0Lu$ is at most $R_0$ because $u\le u_{\rm old}$. Therefore the two kernel error estimates and the subsequent balance argument still apply, with the kernel threshold chosen small enough in terms of $b_0$. A jump may stop using new poles as soon as its target scale has been reached.

Every used width is now at least $D\epsilon$. For a contractive rational inner $S$, the proper-delay matrix $-iS^\dagger S'$ is positive semidefinite on the real axis by differentiating contractivity in the upward direction. Its trace is the angular derivative of the determinant. Each pole contributes at most $2/\gamma$ per multiplicity. Since the total degree is $O_k(D)$, the peak eigenvalue is $O_k(1/\epsilon)$ as claimed. Rescaling the working loss by a fixed factor leaves this conclusion unchanged.
