# Addendum on the simultaneous lower estimate below two

**Independent internal review, 28 December 2026.** I checked the proposed transfer using the finite commutator theorem, its one-dimensional case, the CSZ weak estimate and the scale construction in `Entropy/Plane`. Conditional on those inputs, I find the following assertion justified. For compact $E\subset\mathbb R^d$ of positive diameter one can choose a single real $1$-Lipschitz function retaining all the preceding estimates and satisfying
$$
\Lambda_{p,N}(f,A)\ge c_d\min\{p',\log N,(\log |E|)^{1/d}\},
\qquad 1\le p\le2,
$$
simultaneously for every admissible rank cap $N\ge2$ and prescribed tuple $A$ with joint spectrum $E$. At $p=1$ use $p'=\infty$. This agrees with the existing upper estimate for every infinite $E$ and for $d=1$. For general finite $E$ in higher dimensions the two estimates can differ.

## Two ways to schedule the tests

In the notation of the scale construction, $n_j=2^{2^j}$, $L_j=(\log n_j)^{1/d}$, and the local set $F_j$ has size at least $n_j^{1/2}$, diameter at most $2h_{j-1}$ and separation at least $h_j$.

**Simpler option.** At sufficiently large even stages use the old operator-norm test on all $F_j$. At sufficiently large odd stages use only the projected trace test below. The existing clamping procedure works for either test. For the ordinary and $p\ge2$ bounds choose the last eligible even index. The inequality $n_{j+2}=n_j^4$ gives $\log n_j>\tfrac14\log B$ for the corresponding finite ceiling $B$ on $n_j$. The same selection on odd stages gives $L_j>4^{-1/d}$ times the finite ceiling on $L_j$. In either case if no eligible index exists, the desired factor is bounded by a constant depending on dimension, and the diametral test suffices. Infinite ceilings allow arbitrarily large eligible indices. This proves simultaneity without combining two functions at one stage.

**Proposed same-stage option.** Let $s=|F_j|$, $q=\lceil\sqrt s\rceil$, and choose a smallest-radius closed Euclidean ball containing at least $q$ points of $F_j$. A minimizing ball exists by finiteness, allowing centers in ambient space, and its radius $r$ is positive. Every ball of radius $r/2$ contains fewer than $q$ points. The concentric $4r$ ball is covered by at most $9^d$ balls of radius $r/2$, by packing a maximal separated set. Thus for large $j$ at least $s/2$ points remain outside it. Use this outer set $O$ for the original finite theorem. Its logarithmic cardinality is comparable to $\log n_j$. The inner set has logarithmic cardinality at least $\tfrac14\log n_j$. Use the projection argument there, retaining a subset $I$. Then $\operatorname{diam} I\le2r$ and $\operatorname{dist}(I,O)\ge3r$.

After adding a constant to one function so the values at a closest pair $a_0\in I$, $o_0\in O$ coincide, for $a\in I$, $o\in O$ the cross difference is at most
$$
|a-a_0|+|o-o_0|\le 2|a-a_0|+|a-o|+|a_0-o_0|
\le 4r+2|a-o|\le \tfrac{10}3 |a-o|.
$$
Divide both functions by four. The result is $1$-Lipschitz on $I\cup O$. Both test matrices can be extended by zero to that union. The clamping step needs only that union, so all discarded points can be ignored. The estimates below apply to either scheduling option.

## Finding a sufficiently long graph

Let $S$ be the set assigned to the trace test. In either option $\log|S|\ge\tfrac14\log n_j$. Write $L=L_j\ge1$. Cover the unit sphere by $M\le C_dL^{d-1}$ caps of angular radius $1/(2L)$, for example by a maximal separated net and surface-area packing. In dimension one take the two points of the unit sphere. For each center $e$ use the pointed convex cone
$$
\{z:e\cdot z>0,\quad |z-(e\cdot z)e|\le (e\cdot z)/L\}.
$$
The cones cover all nonzero vectors, since $\tan(1/(2L))\le1/L$. Order points by membership of the oriented difference in each cone. Each relation is a strict partial order by additivity of the cone. The vector of longest chain lengths ending at a point is injective, because every pair is comparable for at least one order and that chain length increases strictly. The product of maximum chain lengths is therefore at least $|S|$, so one chain has log size at least
$$
(\log |S|)/M\ge c_dL.
$$
Fix $0<a_d\le1$ strictly below this last constant and **truncate** the chain to $b=b_j=\lfloor\exp(a_dL_j)\rfloor$. After increasing the initial index, $\log b\ge a_dL_j/2$. A potentially much longer full chain could lose control of the transverse trace norms and of the rank cap.

On the selected chain write $x=te+z(t)$ where $t=e\cdot x$ and $z(t)\perp e$. The projection is injective, $z$ has Lipschitz constant at most $1/L$, and the $t$ values have separation at least $h_j/\sqrt2$. The last statement follows from $|x-y|^2\le (1+L^{-2})|t_x-t_y|^2$.

## A real skew generator from the one-dimensional test

Let $T$ be multiplication by $t$. The one-dimensional finite theorem supplies real skew $H$ and real $1$-Lipschitz $g$ such that $D=[T,H]$ has norm at most one and $Y=[g(T),H]$ has norm at least $c\log b$. Both are real symmetric. Choose a real unit eigenvector $v$ of $Y$ at an eigenvalue of maximum modulus. Define a real skew matrix by
$$
K_{xy}=\frac{v_xv_y}{t_x-t_y}\quad (x\ne y),\qquad K_{xx}=0.
$$
Then $[T,K]=vv^{\mathsf T}-\operatorname{diag}(v_x^2)$ has trace norm at most two. Entrywise multiplication gives the exact identity
$$
\operatorname{Tr}([g(T),K]D)=v^{\mathsf T}Yv.
$$
Indeed $D$ is symmetric and $Y$ has zero diagonal. Thus $\|[g(T),K]\|_1\ge c\log b$. This construction preserves the skew constraint and supplies a single generator for all coordinate inputs.

For each transverse scalar component $z_a$, the commutator $[z_a(T),K]$ is the divided-difference multiplier of $z_a$ on $vv^{\mathsf T}$ with the diagonal symbol set to zero. Apply CSZ in dimension one after real Lipschitz extension from the projection. Its singular values satisfy $s_i\le C/(Li)$ for $1\le i\le b$, so the trace norm is at most $C(1+\log b)/L=O(1)$. Consequently $\|[X_a,K]\|_1\le 2|e_a|+O(1)$ for all $a$. The scalar test $x\mapsto g(e\cdot x)$ is $1$-Lipschitz on the chain.

## Gluing, Schatten exponents and transfer

The Fourier multiplier argument in the original scale proof holds in trace norm because unitary conjugation preserves that norm. Applied in dimension one to the separated $t$ values, it gives
$$
\|K\|_1\le C h_j^{-1}\|[T,K]\|_1\le 2C h_j^{-1}.
$$
The zero diagonal is needed here. The original clamping construction at step $j$ changes the current function by at most $4h_{j-1}$ after matching at one point. Later steps change it by at most $C h_j$ in total. The resulting trace-norm commutator error is at most $2C h_j\|K\|_1=O(1)$. The original operator test has the same stability in operator norm. Increasing the starting index absorbs both losses and leaves at least half the original diametral gap.

For $1\le p\le2$ set $B=\min\{p',\log N,(\log |E|)^{1/d}\}$. For finite $B$ choose the largest eligible trace index with $L_j\le B$. This ensures $n_j\le|E|$, $b_j\le N$, and $b_j^{1/p'}\le e$. Since the output initially acts on $b_j$ dimensions, its $S_p$ norm is at least $b_j^{-1/p'}$ times its trace norm. Each input $S_p$ norm is bounded by its trace norm. The ratio is therefore at least $c_d L_j$, comparable to $B$ by the selection above. At $B=\infty$ use arbitrarily large finite trace indices. For bounded parameters below the first usable stage the two-point test gives ratio at least $1/2$ in every $S_p$ norm before transfer.

Finally, for the prescribed tuple use disjoint spectral neighborhoods and their unit vectors as in the original proof. For a fixed test the commutator errors are bounded by $2\epsilon\|K\|_p$ in $S_p$. Taking $\epsilon$ small after the choice of test suffices, including for $p=1$. The denominator cannot vanish with nonzero output, by joint functional calculus. The finite-dimensional norm comparison was made before this transfer, so no dimension assumption on the ambient Hilbert space is needed.
