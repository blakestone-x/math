# Fixed location budgets

Use the [same directional problem](unified.md), with $k=12n+r$ fixed, $0\le r<12$ and $S=2n+\mathbf1_{\{r>0\}}$. For every fixed $k\ge1$ as $\varepsilon\downarrow0$ the minimum determinant degree satisfies
$$
       d_k(\varepsilon)\asymp_k
           L^{1-1/S}\varepsilon^{-1/(2S)},\qquad L=\log(1/\varepsilon).
$$
The lower bound permits a heat cap, arbitrary bias and floating states. The upper bound has exact heat at the ideal state and peak proper delay $O_k(\varepsilon^{-1/2})$. A multiplicative constant remains undetermined.

## 1. A shared location and twelve changes of one pair

Write $\sigma=\sqrt{\varepsilon}$ and $X=1/(L\sigma)$. Near any of the twelve separated boundaries of [the ideal optimum](../2026-12-19-directional-maximum/cost.md), a row changes its assigned column. On either side at distances $a$ to $2a$ from the actual moving boundary the integrated weight in that row outside the designated column is $O(\varepsilon/a)$. This uses the linear reward gap and integrated shortfall from the directional proof. Small loss forces the state into its local neighborhood, up to symmetries.

Thus Sections 2 and 3 of the [earlier allocation argument](../2026-12-19-locations/locations.md) apply to these twelve single changes. Poisson measure at height $a$ gives each test interval positive constant mass and the wrong entries squared integral $O(\varepsilon/a^2)$. Every entry in the switching row is wrong on at least one side. Apply Jensen and subharmonicity to each amplitude, then expand the determinant in that row. At heights $C\sigma\le a\le a_0$ this forces negative log determinant modulus at least $c\log(a/\sigma)$. The covering by pole widths and separated radii comparison there use only this inequality, fixed separation and the fixed count. They give a distinguished pole with $G=\max_j\min(\gamma_j,1/\gamma_j)$, assigned to cut 1 after relabeling, and nonnegative integers $m_i$ with $\sum_i m_i=k-1$. Writing $R=d/L$, their estimates (4)–(5) become
$$
 R G\gtrsim_k 1,\quad
 X\lesssim_k R^{1+2m_1}/G,\quad
 X\lesssim_k G R^{1+2m_i}\quad(i\ne1).
$$
They imply $R\to\infty$. If $r=0$, some $m_i\le n-1$, so $X\lesssim_k R^{2n}$ even using $1/G\lesssim_k R$. If $r>0$, either $m_1<n$ or some other $m_i\le n$, since $n+11(n+1)>k-1$. In either case $X\lesssim_k R^{2n+1}$. This proves the lower bound.

## 2. Attaining the order

Use $R=X^{1/S}$ and $D=LR$. Replace $\varepsilon$ throughout this construction by a sufficiently small fixed multiple if needed. In the divisible case assign the shared pole width $G=1/R$, $m_1=n-1$, and all other $m_i=n$. Otherwise use $G=1$ and all $m_i=n$, leaving $r-1$ unused locations. The initial smoothing scales are $G/D$ at the first change and $1/(GD)$ elsewhere. Each local refinement multiplies its scale by $b_0/R^2$ for a sufficiently small constant $b_0>0$. The final scales are exactly $b_0^{m_i}\sigma$ on every change. In particular the same initial scale works without any refinements for $1\le k\le11$.

Apply Sections 4 and 5 of the [scalar construction](../2026-12-19-locations/locations.md) to each of the six [interval indicators](critical-upper.md). The construction uses $DG\ge L$, disjoint fixed neighborhoods and a bounded number of refinements. It smooths the interval on the shared circle, then replaces the two ends by progressively narrower steps with local masks. Its error estimate (7) is uniform at each end, with $\sigma_i=\sigma$ here. This argument is scalar and uses no symmetry or disjointness of the transpositions active on the interval interiors.

Use the directional spectral factors and multiply in [the specified order](critical-upper.md). Every smoothed indicator lies strictly between zero and one on the compactified line, and its factors vary continuously in the cut positions. The determinant degree is $O_k(D)$ on the stated locations. In each collar all other factors can be replaced by phased permutations with $O_k(\varepsilon^6)$ amplitude error. The remaining gate mixes the two adjacent routings in probability. Equation (7) gives integrated error $O_k(\sigma)$ and distance-weighted error $O_k(\sigma^2)$. The same moment restoration by the nonsingular five-cut map gives $O_k(\sigma)$ shifts and $O_k(\varepsilon)$ loss. The shared width is $D$ times the first initial scale. Each new width is $D$ times that step's new scale. All used widths are therefore at least $c_kD\sigma$, giving peak delay $O_k(1/\sigma)$ by the sum of twice reciprocal widths with multiplicity.
