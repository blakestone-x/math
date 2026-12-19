# Optimizing the leading coefficient at equal total mode count

Fix $S\ge2$ total terminal modes. Divide them into positive integer counts on two external leads and $p$ probes. Each terminal counts its own modes, so a direct one-mode pair costs two. Keep $p$ and $S$ fixed before taking the near-Carnot limit, and use the [reciprocal model](README.md) throughout. All coefficients below multiply the direct one-mode coefficient $K_*$. Put $L(n)=\lfloor n^2/4\rfloor$.

## The optimal allocation

For $0\le p\le S-2$ the best coefficient is

$$
 A(S,p)=
 \begin{cases}
 \lfloor S/2\rfloor & p=0,1,\\
 \lfloor 3S/4\rfloor & p=2,\\
 q L(p+2)+L(r)& p\ge3,\quad S=q(p+2)+r,\quad 0\le r<p+2.
 \end{cases}
$$

Only finitely many positive allocations exist at fixed $S$, so maximizing the individual limits gives the limit of the maximum.

* **No probe.** Split the modes as evenly as possible.
* **One probe.** Write $h\ge m$ for the external counts and $n$ for the probe count. The [one-probe law](../2026-12-19-one-probe/README.md) gives $\min(h,m+n)\le\lfloor S/2\rfloor$. Take $h=\lfloor S/2\rfloor$, $m=1$, $n=S-h-1$.
* **Two probes.** Order their counts $a\le b$. The simultaneous term $\min(h+a,m+b)$ is at most $\lfloor S/2\rfloor$. The separated term is bounded by $\min(m+2h,S-h)\le\min(3h,S-h)\le3S/4$. Write $S=4q+r$ with $0\le r<4$. Start all four counts at $q$ and add the $r$ extra modes, one each, in the order larger lead, larger probe, smaller probe. The separated term attains the claimed integer bound for every residue.
* **Three or more probes.** If $N_k$ terminals have at least $k$ modes then $\sum_k N_k=S$. The [many-probe law](../2026-12-19-many-probes/weighted.md) gives $\sum_k L(N_k)$. The increments $L(n)-L(n-1)=\lfloor n/2\rfloor$ are nondecreasing. Moving units from a smaller nonempty layer to a larger one until the latter reaches $p+2$ cannot lower the sum. Reordering layers if needed, this leaves $q$ full layers and one residual layer. This profile is feasible by assigning each terminal $q$ modes and giving $r$ of them one extra.

For $S\ge5$ and no fixed probe count, one mode at every terminal attains $L(S)$. The same layer argument bounds any allocation by this number, including the simpler formulas for at most two probes. At $S=4$ the optimum is three. For $S=2,3$ it is one.

## If the leads are already fabricated

At fixed $h\ge m$ distribute a total $P\ge2$ of internal modes over just two probes. Here $P$ denotes a count. The best coefficient becomes

$$
 \max\left(m+\min(2h,P),\ \min(\lfloor(h+m+P)/2\rfloor,m+P-1)\right).
$$

The first term is maximized with a balanced split. For the second maximize $\min(h+a,m+P-a)$ over integers $1\le a\le\lfloor P/2\rfloor$. Balance the two arguments as closely as possible, clipping to the interval. If the crossing lies below one take $a=1$. It cannot lie above $P/2$ before rounding. The best of the two separate maxima gives the stated result.

## What the comparison buys

At six total modes the direct optimum is three units. One probe can match that total. Two probes reach four, and four probes reach nine. With four probes both external leads now have only one mode. The nine-to-three comparison fixes the total mode count while reallocating the leads. It does not hold the lead sizes fixed at the same time.

This count omits filter complexity, reservoir volume, equilibration rates, control energy and resolution. It supplies no hardware-cost advantage. Higher coefficients describe a limit in which absolute output goes to zero. The [calculator](capacity.py) includes exhaustive regression tests of the formulas on small allocations.
