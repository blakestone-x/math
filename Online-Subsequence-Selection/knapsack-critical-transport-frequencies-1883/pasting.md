# Pasting with a bounded primitive

Let $(I,\mathcal L)$ satisfy 1–3 of the [statement](theorem.md). We construct one permissible curve in the sense of [Profiles and time changes](profiles.md) with point cluster interval $I$ and weighted frequency cluster family $\mathcal L$. The same curve is used for the whole family. Write $d_{\rm BL}$ for the bounded Lipschitz metric defined there.

## 1. A chain of finite targets

Choose $\rho_j\in\mathcal L$ with
$$
    d_{\rm BL}(\rho_{j+1},\rho_j)\longrightarrow0,\qquad
                \{\text{subsequential limits of }\rho_j\}=\mathcal L .
$$
Indeed in a connected metric space any two points can be joined by a finite chain of steps shorter than any prescribed $\delta>0$, since the chain classes are open and relatively closed. At level $k$ traverse a finite $1/k$-net of the compact family by such chains, starting at the previous endpoint. Include at least one target per level. This does not require path connectedness.

By the [three-cap construction](construction.md), each $\rho_j$ is a mixture of normalized time laws of periodic curves with uniform bounds, exact average $C$ and initial and final velocity zero at the same trough. Take a finite mixture with error at most $1/j$ in $d_{\rm BL}$, retaining actual component curves: partition the compact space of probabilities on $I$ into finitely many measurable sets of diameter at most $1/j$ and choose a representative from the realized mixture in each positive-mass set. For a given $j$ denote the resulting weights by $p_i$, periods by $T_i$, and troughs by $x_i$.

## 2. Corrected connections

For each retained component run $\lfloor Wp_i/T_i\rfloor$ whole periods, with $W$ to be large for this fixed finite list. Connect from $C$ to $x_i$ before those copies, and back to $C$ afterwards. For a general trough or target $x\in I$, the inbound connector is the unit-time cubic
$$
                    C+(x-C)(3s^2-2s^3)\qquad(0\le s\le1),
$$
and the outbound connector is its time reverse. Their total signed integral about $C$ is $x-C$. To cancel it, append a correction of length $j$,
$$
       C+\frac{C-x}{j}\,\chi(t/j)\qquad(0\le t\le j),\qquad
       \chi(s)=30s^2(1-s)^2.
$$
Here $\chi$ is nonnegative, integrates to one on $[0,1]$ and has zero value and derivative at both ends. Include two further such corrected trips, to $l$ and to $u$, with **no** intervening periods. They ensure endpoint visits even when the empirical supports omit those values. All connectors and corrections begin and end with zero velocity.

Each corrected piece returns to $C$ with exact zero signed integral. Its primitive about $C$ from the start stays bounded independently of $j,W$ and the list: whole periods have zero integral, partial ones cost at most one, and the total absolute integral of the two connectors and the correction is at most $2(u-l)$. The speed and upper curvature have uniform bounds by the fixed polynomials, the factors $1/j$ and the component bounds. The range is within $\|\chi\|_\infty(u-l)/j$ of $I$. Discard finitely many starting indices so the infimum stays strictly above $1/2$.

Concatenate these pieces into one cycle of length $P_j$ based at $C$. At fixed $j$, the total duration lost to rounding repetitions is bounded by $\sum_i T_i$ and the inserted duration is at most $(\#\{i\}+2)(2+j)$, both independent of $W$. Thus we may fix $W$ so large that the normalized time law $\sigma_j$ of the cycle is within $2/j$ of $\rho_j$ in $d_{\rm BL}$. We have obtained all cycles before choosing their stage lengths.

## 3. Weighted prefixes

Choose $R_j$ recursively so
$$
 R_j\ge j^2P_j,\qquad R_{j+1}\ge j R_j,\qquad
                      R_{j+1}-R_j\ \text{is a positive multiple of }P_j.
$$
This is possible by taking enough whole repetitions also to meet the next lower bound $(j+1)^2P_{j+1}$. Use the constant $C$ on the whole line before the first stage. On $[R_j,R_{j+1}]$ repeat the $j$th cycle. Only finitely many joins occur on compact sets and they preserve the slope. The resulting $f$ satisfies all of (7), including the bound on every interval by taking differences of the bounded primitive at its endpoints. Its point cluster set is exactly $I$: each stage visits both endpoints, all intermediate values occur by continuity, and the possible excursions outside $I$ vanish.

For $R_j\le T\le R_{j+1}$ we have
$$
 d_{\rm BL}\left(\Pi_T^f,\,
      (R_j/T)^p\Pi_{R_j}^f+\big[1-(R_j/T)^p\big]\sigma_j\right)
                              \le \frac{4pP_j}{T}.                       \tag{14}
$$
Indeed for a test $h$ of norm and Lipschitz constant at most one the primitive of $h(f)-\int h\,d\sigma_j$ from $R_j$ is bounded by $2P_j$ on this stage. Integrate it by parts against the increasing weight $pr^{p-1}/T^p$. At the endpoint $R_{j+1}$, the old prefix has weight at most $j^{-p}$, so $d_{\rm BL}(\Pi_{R_{j+1}}^f,\rho_j)\to0$. Throughout the stage the old prefix is consequently close to $\rho_{j-1}$, which itself approaches $\rho_j$ in the successive-distance sense of §1. Equation (14) shows that no other weak limits are introduced, and the stage endpoints realize every member of $\mathcal L$.

The converse in [Profiles and time changes](profiles.md) now gives, with a fixed dilation and then sampling at the required horizons, each of the three size-law realizations with exactly these two cluster sets. This completes the joint classification.
