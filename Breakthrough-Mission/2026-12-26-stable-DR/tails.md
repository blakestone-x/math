# How much control of individual masses is needed?

Assume criticality and the unbounded, regularly varying truncated third moment in [the scaling theorem](scaling.md). This supplement uses (1)–(2) there, independently of its pointwise hypothesis. Recall $\beta=2-d$.

## The local theorem without the extra assumption when $\beta>1$

For $1<\beta\le2$ we can prove estimate (3) of [the lattice lemma](lattice.md) with a smaller positive exponent directly. The remainder of that proof uses only this estimate, the weak limit and the asymptotic for $g_n$. Work with the same held masses $H_j(K)$ as there. Fix $0<\gamma<\beta-1$.

For every fixed $\delta>0$, large integer $K\ge 2/\delta$ and $0\le j\le K$, the upper estimate in (P) of the scaling proof at $x=1-1/(3K)$ gives

$$
 \sum_{k\ge\delta K} k f_j(k)\le C_\delta\Delta_j(x)
 \le C_\delta P_j/V(K).
$$

Indeed the bracket in $\Delta_j$ is at least $1-(1+\delta/3)e^{-\delta/3}>0$ there, and $x^{-K}$ stays bounded. The power bounds following (5) in the scaling proof and the two-sided product estimate imply

$$
 P_j/V(K)\le C((j+1)/K)^{1+\gamma}.
$$

For $1\le L\le K/(4m)$ use the envelope $W_L(b)=\mathbf 1_{b>L}H_{2L}(b)$. Its sum is $O(1/L)$ by the lattice proof. For $2\le r\le m$ and $b\ge K/r$, we have $b-2L\ge K/(2m)$ and thus

$$
 \sum_{b\ge K/r} W_L(b)\le C K^{-1}(L/K)^{1+\gamma}.
$$

As in the meeting-time argument, every ordered tuple for the same output $K$ and arity $r$ occurs at most once over $L\le j<2L$, and one coordinate is at least $K/r$. Hence all increments in this block, or any subset of it, sum to at most

$$
 \sum_{r=2}^m C K^{-1}(L/K)^{1+\gamma} L^{1-r}
 \le C K^{-2}(L/K)^\gamma .
$$

For larger $L<K$ the same bound follows from $O(L^{-2})$ using the full envelope alone. The initial term costs $O(K^{-2-\gamma})$ since $f_0(K)\le T(K)/K^3$. The first increment at $j=0$ satisfies that bound too, by taking one incoming argument at least $K/m$, bounding its mass by $C K^{-2-\gamma}$ and summing over the other arguments. Summing the remaining dyadic blocks up to $j$ gives $H_j(K)\le C K^{-2}((j+1)/K)^\gamma$ for $0\le j<K$. This proves the claimed replacement. In particular the limit in (3) of the scaling theorem holds without any extra bound on individual atoms for $1<\beta\le2$.

## Obstructions when $0<\beta\le1$

Regular variation alone cannot imply pointwise survival in this range. The construction uses the single large input mechanism, related to [Shmalo's sparse example, Theorem 1.1](https://github.com/yspennstate/derrida-retaux-survival-constant). Here we preserve a prescribed regular variation index while forcing an infinite upper limit.

For $k\ge2$ let $I_k$ indicate a power of two. Choose

$$
 u_k=
 \begin{cases}
 k^{-2-\beta}+I_k k^{-1-\beta-(1-\beta)/2},&0<\beta<1,\\
 k^{-3}\log k+I_k k^{-2}\sqrt{\log k},&\beta=1.
 \end{cases}
$$

Set $f_0(1)=0$, $f_0(k)=c u_k$ for $k\ge2$, $p_0=c\sum_{k\ge2}(ak-1)u_k$ and $c^{-1}=\sum_{k\ge2}(ak-1+m^{-k})u_k$. Both sums are finite. Then $m^{-k}f_0(k)$ defines a critical probability law, including $f_0(0)=p_0$.

For $\beta<1$, $T(n)\sim c n^{2-\beta}/(2-\beta)$ since the spikes contribute $O(n^{2-\beta-(1-\beta)/2})$. For $\beta=1$, $T(n)\sim c n\log n$ since the spikes contribute $O(n\sqrt{\log n})$. In both cases (1) gives $h_n=O(1/n)$, so telescoping as in the lattice proof gives $A=\prod p_j^a>0$. The term with just one positive input implies

$$
 q_n\ge f_n(1)/m\ge A f_0(n+1)/m.
$$

Thus $n^2 q_n$ tends to infinity along $n=2^r-1$, even though the weak convergence in (2) still holds. This comparison establishes a boundary for a guarantee over the entire class at each index. It does not classify every individual law below the boundary.
