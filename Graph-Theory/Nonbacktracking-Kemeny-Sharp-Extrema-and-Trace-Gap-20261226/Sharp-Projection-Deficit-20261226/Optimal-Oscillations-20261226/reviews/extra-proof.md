# Independent check of the additional degree profile

26 December 2026. I checked the construction of the actual walk optimizers near the three-plan crossing. The computation in `independent_rounding.py` uses rational pairs in $\mathbb Q(\sqrt 6)$, with exact integer square roots for floors. The proof below is conditional on the triangle-tree reduction, the bounded leaf window and the unit-weight envelope calculation.

## Scales and the comparison

Write $X=48+16\sqrt6$, $\eta_0=6056/10000$, and let $L$ be the nearest integer to $X2^h-26.79$. Put $\gamma=L-X2^h\in[-27.29,-26.29]$. For $r=L\bmod3$ choose $k_r=3,4,4$ in order, and set
$$
 n=(\lfloor2L/3\rfloor+k_r)L+\operatorname{round}(\eta_0L),\qquad z=k_r+\eta_0-\{2r/3\}.
$$
Then $n/L=2L/3+z+O(1/L)$. For a competitor with $T=L+j$ leaves and $|j|\le25$, the fraction of longer pendant paths tends to $\eta_j=\{\eta_0-2j/3\}$ along the corresponding residue class. All three fractions are interior to $[0,1]$. Only degrees $(4^a,13)$ for $a=6,9,12$ need be retained at this phase by the stated envelope calculation. The competitors have $T-13-2a$ cubic vertices and $M=n-4T+b$ degree-two path vertices with $b=12+a$.

Let $W_a(T)$ be the unit-leaf objective including the degree penalty for this degree plan. Near $X$, put $x=T/2^h$, and write
$$
 W_a(T)=2h+Q_a(x)+2/T,\qquad \lambda_a=XQ'_a(X).
$$
The three values $Q_a(X)$ agree. Because $X$ is irrational, the squared distance series is differentiable there. Its tails have summable Lipschitz constants, justifying termwise differentiation. In $L$ times the deficit, the noncommon term from this phase is $(\gamma+j)\lambda_a+o(1)$, uniformly over bounded shifts and $\gamma$.

For the arms, let $m_i$ be the number of internal vertices on arm $i$ in FIFO order, shorter arms first, and put $\eta=\{M/T\}$ and $\delta_i=m_i-M/T$. The cut sum on all arms is
$$
 \frac2N\left(\sum m_i^2+8M+7T\right)
 -\frac2{N^2}\left(\tfrac43\sum m_i^3+16\sum m_i^2+\tfrac{191}3 M+49T\right),
 \qquad N=2(n+T-1).
$$
Use $\sum m_i^2=M^2/T+T\eta(1-\eta)$ and $\sum m_i^3=M^3/T^2+O(M)$ to obtain
$$
 n/T-1-\frac{2n}{3T^2}
 +\frac{2b+7/3}{T}+\frac Tn\big(-8+\eta(1-\eta)\big)+O(T^{-2}).
$$
In the cubic expression the terms of order $n^2/T$ from $4M^3/(3T^2)$ and $16M^2/T$ cancel. The overall leading pair $2T/3+n/T$ contributes $2j^2/3-zj$ after scaling and subtracting the value at $L$. The arm term $-2n/(3T^2)$ contributes $8j/9$.

For each nonroot branching vertex $v$, write $s_v$ for its descendant leaf count, $q_v=s_v/T$, $e_v=\sum_{i\text{ below }v}\delta_i$, and $r_v$ for the total excess over degree three of the descendant internal vertices including $v$. Its descendant mass satisfies
$$
 N(\mu_v-q_v)=2e_v+2(b+1)q_v-3-2r_v.
$$
This follows by summing $7+2m_i$ over the descendant arms and the degrees of the internal vertices. All high degrees occur in the final bounded plan. Thus $\sum r_v=O(1)$ and $\sum q_v=O(\log T)$ by the depth bound. The total squared mass error is $O(T^{-2})$ since $|e_v|\le s_v$ and $\sum q_v^2=O(1)$ by the binary square formula. Consequently the difference of the internal cut sums in the two mass models is
$$
 \frac4N\sum_v (1-2q_v)e_v-\frac{6T}N+O(\log T/T^2).
$$
The second term cancels the $6T/N$ correction in the exact walk formula. The unit objective includes the terminal edges of total cost $2-2/T$, so these are removed when substituting the arm formula.

Altogether, discarding common terms and $o(1)$, the scaled score is
$$
 S_a(j)=\frac23j^2-zj+\frac89j+2a+\frac32\eta_j(1-\eta_j)
           +(\gamma+j)\lambda_a+3I_a(\eta_j),
 \qquad I_a(\eta_j)=\lim \frac1T\sum_v(1-2q_v)e_v .
$$

## Independent evaluation of the discrepancy

Take $m=45\cdot2^J$ active clusters and let $y=2^J X$. In a FIFO queue the ordered leaf intervals at any stage concatenate to one cyclic traverse of $[0,1]$. Each merge takes a consecutive initial segment, rotates it to the end and retains the same cyclic order. At the stopping time, the total length consumed is $h-J+2(1-m/x')$, where $x'=T/2^{h-J}$. Each leaf has been consumed $h-J$ times, with one additional consumption for precisely the initial fraction $2(1-m/x')$. This follows by viewing the consumed intervals as a single unwrapped traverse starting at zero. Hence the left endpoint of the active queue tends to $\alpha=2-90/X$ modulo one. The ordered cluster fractions tend to the usual frontier vector at $y$ divided by $y$.

Define the periodic primitive
$$
 E_\eta(u)=\max(0,\{u\}+\eta-1)-\eta\{u\}.
$$
Its increments integrate the arm discrepancy. The unweighted part $\sum e_v/T$ of the first $T-m$ outputs tends to $E_\eta(\alpha)$ because the complete traversals contribute zero. For each subsequent nonfinal merge, the produced cluster has a limiting interval of length $q$ starting at $\ell$. Add $(1-2q)(E_\eta(\ell+q)-E_\eta(\ell))$. This counts the initial binary outputs in the unweighted part and the remaining outputs in full. The initial $m$ active clusters are among the first $T-m$ outputs for large $T$.

The omitted term is bounded by twice the sum of squared masses of the first $T-m$ outputs. In the binary identity this square sum equals twice the frontier square sum minus $2/T$ plus the normalized squared mismatch sum. Its limit is at most $4/y+1/(3y^2)<4/m$. This also establishes existence of $I_a$ by sending $J$ to infinity, since the finite approximations have errors tending to zero. The error in the score at the chosen depth is at most $24/m$. For the same leaf count the omitted term cancels in the limiting scores between degree plans. The published manuscript gives an explicit vanishing bound for the finite discrepancy. The binary merges below the frontier and the limiting discrepancy fraction are identical.

## Exact margins

To compute $\lambda_a$ let $S$ be the sum of squared raw weights at the 45-cluster frontier and $U$ the series of squared distances. The derivative of each raw frontier or output mass $xq$ is $u\in\{0,1\}$, according as the cluster excludes or contains the one varying weight. Direct differentiation gives
$$
 \lambda_a=\frac{180}{X}+\frac{4(S+U)}{X^2}
        -\frac{2(S'+U')}{X}+\sum 2(1-2q)(u-q).
$$
The last sum includes the 45 frontier clusters and all nonfinal subsequent outputs. The derivative tail after 20 terms changes any scaled pair difference by less than $10^{-5}$, using $X>87$, $|\gamma+j|<53$, $\sum_{j\ge20}2^{-j}=2^{-19}$ and $\sum_{j\ge20}4^{-j}/4=4^{-20}/3$.

All score differences are affine in $\gamma$, so only its two endpoints need checking. The independent exact computation with $J=4$ checks all 12 same-count differences and 900 shifted-count differences against $(a,j)=(9,0)$ over the three possible residues. Truncated minima, rounded down, are $0.041382$ and $0.224836$. In the first case only the derivative tail is needed. In the second subtract the derivative bound and $48/720$. The respective limiting margins exceed $0.04$ and $0.15$. Thus the additional profile is strictly preferred for all sufficiently large $h$ in this construction, conditional on the stated window and envelope reductions.
