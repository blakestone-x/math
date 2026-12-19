# Realizing every current pair with two intervals

Use the notation and prices of [the engine proof](one-probe.md).

For **equal** external multiplicities the attainable pair $(I,Q)$ at a fixed bias is unchanged by adding a single probe, even without restricting signs, efficiency or reciprocity. Every such pair has a two-lead realization with full swaps on at most two intervals, allowing an unbounded interval. This concerns the given two integrated moments, with no assertion about matching energy-resolved currents.

First, for any real affine $\phi(E)$,

$$
\int \phi(E)j_H(E)\,dE
\le m\int [\phi(E)(f_H-f_C)]_+\,dE .
$$

To see this for $\phi(U)\phi'\ne0$, put $h=\phi(U)$, $L=-h/\phi'$ and $t=(E-U)/L$, allowing either sign of $L$. If $hcL>0$, keep the two input populations in their given order. Otherwise first interchange the **incoming** hot and cold populations, leaving the output labels and prices untouched. Equal multiplicities allow this relabeling for computing the assignment maximum. Let $x_1,x_2$ be the two incoming logits in this order, so $x_2-x_1=\gamma t$ with $\gamma=\pm cL$ and $h\gamma>0$. Set $d=(x_A-x_1)/\gamma$. Use the same affine-price construction on $0,d,t$, and multiply all three prices by $h$. The order argument still applies: the product of an actual price difference and an actual logit difference has the sign of its normalized counterpart. The exceptional case of a strictly extremal probe on both sides of $U$ is unchanged by a preliminary interchange and still forces disconnection. The maximizing assignment leaves all probe modes in place and chooses the better of the two actual external assignments. Its gain relative to the actual unpermuted inputs is precisely $m[\phi(f_H-f_C)]_+$. Since the probe price is affine, its integrated contribution to the objective vanishes. Passage to the remaining affine prices follows by continuity, using finite first absolute moments at the given finite reservoir states.

For an explicit realization define $d\nu=m|f_H-f_C|\,dE$, $W=\nu(\mathbb R)$ and

$$
(r,s)=(I,Q)+\int_{E<U}(1,E)\,d\nu.
$$

The support inequalities give $a r+b s\le\int[a+bE]_+\,d\nu$ for every $(a,b)$. The constant prices give $0\le r\le W$. For $0<r<W$, using $\phi=z-E$ where $\nu(E<z)=r$ shows $s\ge\int_{E<z}E\,d\nu$. The price $E-z'$ with $\nu(E>z')=r$ gives the analogous upper bound by the highest-energy portion. Between these extremes, move an interval of fixed $\nu$-mass $r$ continuously from the bottom to the top in quantile coordinates. Its energy integral is continuous by integrability of the quantile function. Thus some interval $B$ has the desired two moments. If $r=0$ the inequalities for $\phi=E-z$ as $z\to+\infty$ and $\phi=z-E$ as $z\to-\infty$ force $s=0$. If $r=W$ apply the zero-mass case to $(W-r,\int E\,d\nu-s)$, whose support inequalities follow by negating the prices. These cases give the empty or full interval. Swapping all external pairs on the symmetric difference of $B$ with $(-\infty,U)$ and reflecting elsewhere gives exactly $(I,Q)$.

### Unequal external multiplicities

Suppose the larger and smaller lead counts are $M_0>m$, and the probe count is $n$. The whole attainable region is contained in the direct region with

$$
m_{\rm eff}=\min(M_0,m+n)
$$

modes on each lead. To see this, aggregate the doubly stochastic probability matrix by terminal. The diagonal entry of the larger lead is at least $M_0-(m+n)$, as its entire off-diagonal row sum is bounded by the total size of the other columns. Decrease this diagonal entry by $M_0-m_{\rm eff}$ and increase the smaller lead's diagonal entry by $m_{\rm eff}-m$. This changes no terminal current, while the two external row and column sums become $m_{\rm eff}$. The aggregate matrix lifts measurably to a doubly stochastic matrix by distributing each block total uniformly over its entries. The equal-count upper argument needs only double stochasticity. Combining this with the strict construction gives a gain over the physical direct bottleneck $m$ but never beyond the direct comparison at $m_{\rm eff}$.
