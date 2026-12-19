# Extension of the sharp cut law to arbitrary mode counts

**Proposed theorem.** In the notation of [the single-mode proof](sharp_many.md), fix $m\ge3$ probes with arbitrary positive integer mode counts, and one mode at each external lead. Let $n_i$ denote the number of modes at terminal $i$ and $N_k=\#\{i:n_i\ge k\}$, counting leads too. Then

$$
\lim_{\delta\downarrow0} \frac{P(\delta)}{\delta^2}
= K_*\sum_{k\ge1}\left\lfloor N_k^2/4\right\rfloor
= K_* C_{\rm cut}.
$$

Here $P(\delta)$ denotes the supremum in the same model, with these fixed budgets. In particular $m$ probes of $N$ modes each give $[\lfloor(m+2)^2/4\rfloor+(N-1)\lfloor m^2/4\rfloor]K_*$. We will use the uniform upper bound, the crossing expansions and exact-balance argument in the single-mode proof.

## Cut selection and notation

An edge $uv$ has capacity $c_{uv}=\min(n_u,n_v)$, a sum over the layers $k$ in which both endpoints have at least $k$ modes. Each layer contributes at most $\lfloor N_k^2/4\rfloor$ to a cut. Sort probes by nonincreasing mode count and put them alternately in the two groups. Adding one lead to each side splits the first layer as evenly as possible, and every higher layer is a prefix of the sorted probes, also split as evenly as possible. Thus the cut upper bound is attained combinatorially.

Label the hot and cold groups $H_0=H,H_1,\dots,H_p$ and $C_0=C,C_1,\dots,C_q$ where $p+q=m$, $p\le q\le p+1$. Use
$z=g(E-E_0)$ and
$$
x_{H_i}=v+(h+ei)z+e^2 a_i,\qquad
x_{C_j}=v+(h+1-ej)z+e^2 b_j,
$$
where $a_0=b_0=0$. The positive parameter $e$ will be small and fixed first. For a cross-group edge write
$$
c_{ij}=\min(n_{H_i},n_{C_j}),\quad d_{ij}=1-e(i+j),\quad
z_{ij}=e^2(a_i-b_j)/d_{ij},\quad
u_i=\sum_j c_{ij},\quad v_j=\sum_i c_{ij}.
$$
Each cross-group edge will use all $c_{ij}$ possible transpositions simultaneously, its own band disjoint from every other one. Let $Q_{ij}$ denote assigned total leading current. Define row loads $R_i=\sum_j Q_{ij}$, $M_i=\sum_j Q_{ij}z_{ij}$ and column loads $R'_j,M'_j$ by summing down columns.

## Cross-group currents for $p,q\ge2$

Choose the hot offsets
$$
a_i=i^2\quad(1\le i<p),\qquad a_p=-\frac{\sum_{i=1}^{p-1}u_i i^2}{u_p}.
$$
Choose $b_j$ by the same formula with $v_j,q$, then multiply every $b_j$ by a positive scale $\gamma$. In particular $\sum_i u_i a_i=\sum_j v_j b_j=0$. Take $\gamma$ sufficiently large to separate all nonidentical cross-group coefficients $a_i-b_j$ and both groups' internal crossing centers, as justified below.

Start at $Q_{ij}=d_{ij}c_{ij}$. With $D=\sum_{ij}c_{ij}(i b_j+j a_i)$, add $eD d_{10}/a_1$ to $Q_{10}$ and $eD d_{01}/b_1$ to $Q_{01}$. These corrections are $O(e)$ and preserve positivity for all sufficiently small $e$. They ensure
$$
\sum_i M_i=0,\qquad \sum_i(e i M_i+e^2 a_i R_i)=0. \tag{1}
$$
Indeed the first sum was zero and changes by $e^3D-e^3D$. The second was $-e^3D$ and changes by $e^3D$. The crossing equation also gives
$$
\sum_j(e j M'_j-e^2 b_j R'_j)
=\sum_i[(1-ei)M_i-e^2 a_i R_i]=0. \tag{2}
$$

## Cross-group currents for $p=1,q=2$

Use $b_1=1,b_2=-v_1/v_2$. Put
$$
A=\frac{\sum_j c_{1j} b_j}{u_1},\qquad
a_1=e(A+e),\qquad Z=-e a_1.
$$
Here $Z$ is the crossing of $H_0,H_1$. The strict weighted average satisfies $b_2<A<b_1$, even if $A=0$.

Again begin at $Q_{ij}=d_{ij}c_{ij}$. With row loads evaluated before corrections, add
$$
U=\frac{Z R_1-M_1}{z_{11}-Z}
$$
to $Q_{11}$ and then add $-(M_0+M_1+U z_{11})/z_{01}$ to $Q_{01}$. Since $M_1=-e^2 A u_1+O(e^3)$, $R_1=u_1+O(e)$ and $z_{11}-Z\sim e^2(A-b_1)$, the first correction is $O(e)$. So is the second as $M_0+M_1=e^2 a_1 u_1=O(e^3)$ before corrections. After these changes $M_1=Z R_1$ and $M_0+M_1=0$, yielding (1) and hence (2). Use just one internal hot-group edge $H_0\to H_1$ with current $R_1$ and moment $Z R_1$.

For $j=1,2$, the cross-group centers satisfy $z_{0j}\sim-e^2 b_j$ and $z_{1j}-z_{0j}\sim e^3(A-b_j)$. The contact center $Z=-e^2(A+e)$ lies apart from these by the strict average property. The last two cross-group centers are $0$ and $e^3(A+e)/(1-e)$, distinct from each other and from $Z$ at sufficiently small $e$.

## Internal completion for any group with at least two probes

For the hot group, put $n=p$ and write $a_n=-A_0<0$. Its internal edges are $H_0\to H_i$ for all probes and $H_i\to H_n$ for $1\le i<n$, with centers
$$
Z_{0i}=-ei,\qquad Z_{0n}=eA_0/n,\qquad
Z_{in}=e(A_0+i^2)/(n-i)\qquad(1\le i<n).
$$
Assign signed currents
$$
Y_i=\frac{M_i-Z_{0i}R_i}{Z_{0i}-Z_{in}}
\quad\text{on }H_i\to H_n,\qquad
R_i+Y_i\quad\text{on }H_0\to H_i,
\qquad R_n-\sum_i Y_i\quad\text{on }H_0\to H_n .
$$
The last sum runs over leaves only. Since $M_i=O(e^2)$ and $R_i\to u_i$, the limits $Y_i\to-u_i i(n-i)/(ni+A_0)$ lie strictly between $-u_i$ and zero. Thus every assigned current has bounded nonzero limit. The leaf balances and the hub particle balance are immediate. The remaining hub moment balance follows from (1). Indeed multiplying each vertex's outgoing moment by $ei$ and its outgoing particle current by $e^2a_i$, then summing, gives zero. Each internal edge contributes zero by the crossing equation, and all cross-group contributions sum to zero by (1). The external multiplier vanishes and only the hub moment remains, with coefficient $en\ne0$.

For the cold group reverse every internal edge, change the energy coordinate to $-z/\gamma$ and use the same formulas with $n=q$, normalized offsets $b_j/\gamma$, loads $R'_j,-M'_j/\gamma$ and limiting currents $v_j$. For $p=1$ take $\gamma=1$. Equation (2), multiplied by $-1/\gamma$, gives the required compatibility. Thus both floating balances hold at every probe to leading order.

The nonzero internal centers are distinct within each group. In local coordinates the positive hub center precedes every positive leaf-to-hub center, which increase strictly with the leaf index. The negative centers are distinct by inspection. For $p,q\ge2$ choose $\gamma$ so large that the smallest absolute coefficient of $e$ in the cold group exceeds the largest in the hot group. Also choose it so that the minimum spacing of the distinct $b_j$ exceeds the full range of the $a_i$. This proves all separation conditions. At $p=1$ the internal cold centers are order $e$ and all other centers are $O(e^2)$.

## Exact balances and coefficient

Use the construction of the single-mode proof, putting $l_{ab}=c_{ij}$ on each cross-group edge $H_i\to C_j$ and $l_{ab}=1$ on each internal edge. Use $l_{ab}$ disjoint transpositions on the indicated pair's band and reflect all remaining modes. For total assigned current $Q_{ab}$, slope difference $d_{ab}>0$ and crossing argument $X_{ab}$, the initial width factor is
$$
\sqrt{2|Q_{ab}|/[l_{ab}d_{ab} w(X_{ab})]} .
$$
All leading currents are nonzero for small fixed $e$. Both edges from each probe to the leads are present with distinct centers, hence the same block Jacobian in the lead-edge widths is invertible. The implicit function theorem gives exact balances. The hot current coefficient $J_0=\sum_{i,j}Q_{ij}$ tends to $C_{\rm cut}$ as $e\downarrow0$. The entropy cost factor is now
$$
B=\sum_{ab}\sqrt{d_{ab}/[l_{ab}w(X_{ab})]}\,|Q_{ab}|^{3/2}.
$$
Internal edges contribute $O(\sqrt e)$ in total. Since $Q_{ij}\to c_{ij}$ and $d_{ij}\to1$, one has $B\sqrt{w(v)}\to C_{\rm cut}$. Thus the achieved power coefficient $(9/8)(V/g)(gE_0)^2 J_0^3/B^2$, first taken as the efficiency gap vanishes at fixed $e$, converges to $C_{\rm cut} K_*$ at the maximizing bias as $e\downarrow0$. This matches the uniform upper bound.

## More than one mode at the leads

The same formula holds for arbitrary positive integer mode counts at both external leads. Start the alternating assignment of sorted probes on the side opposite the lead with more modes, breaking ties arbitrarily. Each layer has both leads, neither lead, or just the higher-mode lead. In all three cases its terminals are split as evenly as possible. The construction for $p,q\ge2$ is unchanged.

If the singleton probe group must be on the cold side, first build the leading data with the two groups interchanged and with their actual capacities. Exchange hot and cold roles back by taking each line $x=v+(h+s)z+r$ to $x'=v+(h+1-s)z-r$ and reversing every edge. This preserves crossing centers and signed currents in the reversed orientations. Both balances still vanish at each probe, the external lines are the prescribed ones after relabeling, and every slope difference in its new orientation is the original positive one. All inverse temperatures are positive since $0\le s\le1$. The exact-balance argument applies to the transformed crossing data. This proves the extension.
