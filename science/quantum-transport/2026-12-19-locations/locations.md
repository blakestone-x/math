# A hierarchy for repeated resonance locations

Work in the [matched-heat local problem](../2026-12-19-heat-cost/cost.md) with the same four one-mode terminals and the same state box. The rational inner scatterer has reciprocal probabilities and is contractive above the real axis. Write $d$ for determinant degree and limit the number of **distinct** poles of that determinant in the lower half-plane to a fixed integer $k\ge1$. They may move and acquire arbitrary multiplicity as the allowed power loss $\epsilon$ tends to zero. Write $d_k(\epsilon)$ for the smallest possible degree. All losses in this paper are absolute.

With unrestricted locations the earlier result gives $d_*(\epsilon)\sim7\log^2(1/\epsilon)/(2\pi^2)$. Here we propose that **every fixed location budget forces a power law**. The exponents follow from a finite allocation problem. The physical difference from a collection of identical parallel filters is important. A matrix can use a pole repeatedly in series and in parallel. Only its total determinant multiplicity enters the degree.

## 1. Allocation rule

The ideal routing has [eight changes](../2026-12-19-heat-cost/balance.md). Assign $\theta_i=1$ to the two changes of incompatible matchings and $\theta_i=1/2$ to the six changes of a single edge. Let $\sigma_i=\epsilon^{\theta_i}$. An allocation selects one distinguished change $j$ and assigns nonnegative integer counts $n_i$ to the eight changes with $\sum_i n_i=k-1$. Put $L=\log(1/\epsilon)$. Take a continuous variable $0<G\le1$.

The other location, used across the entire design, has a width measured by $G$. We claim that to logarithmic precision one may take the smallest $d$ subject to
$$
  Gd\ge1,\qquad
  G d^{-(1+2n_j)}\le \sigma_j,\qquad
  G^{-1} d^{-(1+2n_i)}\le \sigma_i\quad(i\ne j).
$$

The following stronger rule specifies even the powers of the logarithm. Define $D_k(\epsilon)$ by minimizing $d\ge1$ over all those allocations and $G$ subject to
$$
 dG\ge L,\qquad
 \frac{G L^{2n_j}}{d^{1+2n_j}}\le\sigma_j,\qquad
 \frac{L^{2n_i}}{G d^{1+2n_i}}\le\sigma_i\quad(i\ne j).
 \tag{1}
$$
Then, for fixed $k$,
$$
 \boxed{d_k(\epsilon)\asymp_k D_k(\epsilon).}                      \tag{2}
$$
Multiplicative constants are allowed. The upper bound uses symmetric amplitudes and fixes all five state coordinates at the exact ideal values, including the voltage. Heat and both balances on each probe are imposed exactly. The lower bound also allows a heat cap.

Eliminate $G$ by requiring each lower endpoint
$L/d$ and $L^{2n_i}/(\sigma_i d^{1+2n_i})$ for $i\ne j$ to be at most both upper endpoints $1$ and $\sigma_j d^{1+2n_j}/L^{2n_j}$. Each comparison has the form $d\ge\epsilon^{-a}L^b$. For each allocation take the lexicographic maximum of the pairs $(a,b)$, then minimize lexicographically over the finite list. This gives the exact exponents of (2). In particular the exponent of inverse loss is always positive because of the distinguished change.

## 2. Required determinant loss at each scale

We use the local [eight score bounds](../2026-12-19-heat-cost/cost.md) for an approaching sequence. All cuts converge to distinct limits. For each change fix a small neighborhood about its limiting cut, disjoint from the others. We first show there are constants $c,C,r_0>0$ such that at each change, for every
$$
 C\sigma_i\le r\le r_0 ,
$$
there exists a center $x$ within the inner half of the neighborhood satisfying
$$
 -\log|\det S(x+ir)|\ \ge\ c\log(r/\sigma_i).                     \tag{3}
$$

Use the Poisson measure of $x+ir$. For an entry $f$ whose squared modulus has integral at most $\eta$ on a set of measure at least $c_0>0$, subharmonicity of $\log|f|$ and Jensen's inequality give $|f(x+ir)|\le C_0\eta^{c_0/2}$ for small $\eta$. This uses $|f|\le1$ everywhere on the boundary.

At a single change take the actual cut as center. On the two intervals at distances from $r$ to $2r$ take the probabilities in a changed row. The switched entry is small on one side and the other three entries are small on the other. Indeed the integrated pointwise shortfall is at most $\epsilon$, and the price cost per unit of wrong probability is at least a constant times $r$. As the Poisson density is at most $1/(\pi r)$, each required squared integral is $O(\epsilon/r^2)$. Both intervals have fixed positive measure. Expand the determinant along that row to get (3), enlarging $C$.

At either incompatible change let $w=T_{HC}$. The earlier bound gives $\int\min(w,1-w)=O(\epsilon)$ in the neighborhood. On the selector sets $w\le1/2$ and $w>1/2$ the total integrated discrepancy from the respective permutation probabilities is $O(\epsilon)$. For each $r$ take a center in the inner half where the Poisson average of $w$ equals $1/2$. Such a center exists by continuity. At two fixed interior points a positive distance from the cut on opposite sides, the strict price gap gives integrated error $O(\epsilon)$ on a fixed short interval about each, with $O(r)$ Poisson mass outside that interval. For $r\ge C\epsilon$ and small $r_0$ these averages straddle $1/2$.

At the chosen center each selector set in the neighborhood has Poisson measure at least $1/3$, since the Poisson integral of the difference between $w$ and its selector is $O(\epsilon/r)$ there and the missing mass is $O(r)$. The two permutations differ in every row. For each entry choose a selector on which that entry should vanish. Its squared Poisson integral on that selector is $O(\epsilon/r)$. The same determinant estimate proves (3).

## 3. How many scales one pole can cover

Each pole $\xi-i\gamma$ of the rational inner determinant contributes, per multiplicity, the nonnegative amount
$$
 H=\frac12\log\left(1+\frac{4\gamma r}{(x-\xi)^2+(\gamma-r)^2}\right) \tag{4}
$$
to (3), by scalar inner factorization. If $\gamma$ and $r$ differ by a factor at least two, then $H\le 8\min(r/\gamma,\gamma/r)$. Thus on the logarithmic scale every radius in (3) must belong to a union of at most $k$ intervals of length $2\log(C'd)$ centered on the pole widths. Otherwise their total contribution is too small. This already gives $\log d\ge c_k L$ for large $L$.

Let $G=\max_\ell\min(\gamma_\ell,1/\gamma_\ell)\le1$. Then $dG\gtrsim L$. Indeed if $G$ exceeds a small fixed constant this follows from the previous estimate. Otherwise all widths lie outside $[r_0/2,2r_0]$ and at $r=r_0$ each pole contributes $O(G)$.

Distinguish one pole giving $G$. Assign every pole to the neighborhood containing its real part, choosing any one change for poles outside the neighborhoods. Take $j$ to be the assignment of the distinguished pole. Let $n_i$ count other poles assigned to $i$, padding by unused counts to sum to $k-1$. A pole assigned elsewhere contributes at most $C G r$ by (4) and fixed horizontal separation, using $r_0<1/2$. The distinguished pole at change $j$ contributes at most $C r/G$ when $r<G/2$.

Fix a change with $n=n_i$. Write $A=1/G$ there if $i=j$, $A=G$ otherwise. We show
$$
 \sigma_i\gtrsim\frac{L^{2n}}{A d^{1+2n}}.                         \tag{5}
$$
If this fails along a subsequence, take radii
$$
 R_0=C\sigma_i,\qquad R_b=C\sigma_i K^b d^{2b}/L^{2b-1}
 \quad(1\le b\le n)
$$
where $C$ is the large constant in (3) and $K$ is a sufficiently large fixed constant. They are increasing since $\log d\gtrsim L$. For $n\ge1$ the last radius satisfies $dA R_n=o(L)$, hence $R_n=o(1)$ and, in the distinguished case, $R_n/G=o(1)$. For $n=0$ directly $dA R_0=o(1)$ and the same small-radius conditions hold. The contribution from all poles other than the $n$ local ones is $O(d A R_b)$. At $b=0$ this is $o(1)$, and for all $b\ge1$ it is $o(L)$.

By (3), at each of these radii some local pole has $H\ge c_k'/d$ at $b=0$ or $H\ge c_k'L/d$ at $b\ge1$, since $\log(R_b/\sigma_i)\gtrsim_k L$ in the latter case. Thus for $b=0$ its width must be in $[R_0/(C'd),C'dR_0]$ and for $b\ge1$ in $[R_b L/(C'd),C'dR_b/L]$. Take $K>(C')^2$. The constant $C'$ can be taken independently of $K$ using just $K\ge1$ in the logarithmic lower bound. All these intervals are disjoint, impossible with just $n$ locations. This proves (5), including when $n=0$. Increasing $d$ by a fixed factor absorbs every constant in (1), proving the lower half of (2).

## 4. A positive filter on one circle

Put $D=D_k(\epsilon)$ and choose minimizing data $j,n_i,G$ in (1). In particular $D$ grows at least as a power of inverse loss and $\log D=O_k(L)$. We use real trigonometric polynomials of degree $O_k(D)$ on a circle. For a fixed $p$ and arbitrarily large fixed $B$ there is a nonnegative convolution kernel of mass one satisfying the following two tail bounds at circular distance $a$:
$$
 \int_{|t|\ge a}K(t)\,dt
 \le C(1+Da)^{-p},\qquad
 \int_{|t|\ge a}K(t)\,dt\le\epsilon^B
 \quad\text{if }a\ge \eta L/D .                                 \tag{6}
$$
The constant $\eta>0$ can be chosen arbitrarily small and fixed at the cost of a larger degree constant. Take the normalized product
$$
 \left|\frac{\sin(nt/2)}{n\sin(t/2)}\right|^{2b}
 \left|\frac{\sin(mt/2)}{m\sin(t/2)}\right|^{2h},
 \quad
 n=\lceil D\rceil,\quad b>p+1,\quad
 m=\lceil C_1 D/L\rceil,\quad h=\lceil C_2 L\rceil ,
$$
with integer powers. The unnormalized mass is at least $c/D$ by restricting to $|t|\le c'/D$, since $h m^2/D^2=O(1/L)$. The first factor is at most $\min(1,\pi/(n|t|))^{2b}$. On the second tail the second ratio is at most $1/2$ if $C_1\eta>2\pi$. Taking $C_2$ large proves (6). Convolution of an indicator with this kernel lies in $[0,1]$, and at distance $a$ from its boundary its error obeys (6).

For a pole $a-i\gamma$ use the circle coordinate
$$
 z(E)=\frac{E-a-i\gamma}{E-a+i\gamma}.
$$
Its angular derivative is $2\gamma/((E-a)^2+\gamma^2)$. A real trigonometric polynomial of degree $b$ in this coordinate is a real rational function with denominator $((E-a)^2+\gamma^2)^b$ and numerator of degree at most $2b$.

## 5. A bounded approximation to each swap indicator

Allow all cuts $p_i$ to move continuously in small disjoint intervals around the eight limiting cuts. Each desired edge has a binary indicator on the compactified real line, with the same value in both tails. Use first the circle at $p_j-iG$ and convolve each indicator by (6). Fix $p=12$ and $B=12$. At a fixed small neighborhood of $p_i$ write
$$
 u_{i,0}=G/D\ \ (i=j),\qquad u_{i,0}=1/(GD)\ \ (i\ne j).
$$
The probability indicator error is at most $C(1+|E-p_i|/u_{i,0})^{-12}+\epsilon^{12}$ there. It is at most $\epsilon^{12}$ whenever $|E-p_i|\ge b_0 L u_{i,0}/2$, for any sufficiently small fixed $b_0>0$, taking $\eta$ small enough. Away from every neighborhood it is also at most $\epsilon^{12}$.

Indeed on the circle the distance to the distinguished endpoint is $2\arctan(|E-p_j|/G)$, bounded below by a positive constant times $\min(1,|E-p_j|/G)$. At each other endpoint it is at least a constant times $G|E-p_i|$ locally, by the derivative or the chord formula. Outside an endpoint's fixed neighborhood the distance to it is at least $cG$, also at infinity. Since $DG\ge L$, (6) gives the assertions. If a particular indicator does not jump at a cut it is accurate throughout that neighborhood.

For each cut with $n_i>0$ refine the indicators that jump there. The first parent radius is $R=b_0 L u_{i,0}$, smaller than the fixed neighborhood by taking $b_0$ sufficiently small. Given this parent, add one pole at $p_i-i\gamma$ with
$$
 \gamma=R L/D,\qquad u=\gamma/D,\qquad R'=b_0 L u.
$$
In that circle convolve the indicator of $|E-p_i|\le3R/4$ to obtain $W$. Separately convolve the desired half-line step at $p_i$ to obtain $T$. It also jumps at infinity. Replace the current approximation $F$ by
$$
 (1-W)F+WT .
$$
This stays in $[0,1]$. The weight differs from one by at most $\epsilon^{12}$ on $|E-p_i|\le R/2$, and is at most $\epsilon^{12}$ outside radius $R$. Indeed both buffers have angular separation at least $c\gamma/R=cL/D$ from the weight boundaries. Throughout $|E-p_i|\le R$ the step is at angular distance at least $cL/D$ from its unwanted jump at infinity, while the distance to the desired jump is $2\arctan(|E-p_i|/\gamma)$. Thus its error there is at most $C(1+|E-p_i|/u)^{-12}+\epsilon^{12}$ and is at most $\epsilon^{12}$ when $R'/2\le |E-p_i|\le R$. The previous error in the annulus from $R/2$ to $R$ was already $O_k(\epsilon^{12})$. All claims hold by choosing $\eta$ once for these finitely many estimates.

Repeat with parent $R'$ until $n_i$ refinements have been made, using the same locations for all edges jumping there. By induction each rational indicator $F_e$ lies in $[0,1]$, has error $O_k(\epsilon^{12})$ away from its own cuts, and near each such cut has error bounded by
$$
 C_k\left[(1+|E-p_i|/\sigma_i)^{-12}+\epsilon^{12}\right].          \tag{7}
$$

Indeed each refinement multiplies the scale $u$ by $b_0(L/D)^2$, giving at most $\sigma_i$ by (1). The rational expressions vary continuously with the cuts. Each has a common denominator $Q=D_- D_-^\#$ where $D_-$ is monic with zeros at the selected lower half-plane poles with suitably large integer multiplicities totaling $O_k(D)$. This follows by clearing the denominators of the finitely many products of trigonometric polynomials. Here $\#$ denotes coefficient conjugation. The indicators are strictly between zero and one everywhere including infinity, since every nonconstant interval indicator and its complement have positive length in the circle convolution and the kernel has at most finitely many zeros.

## 6. Turning the scalar functions into a reciprocal scatterer

To implement one edge with rational indicator $F=F_e$, put
$$
 a=1-(1-\cos(\pi/4))F,\qquad b=\sin(\pi/4)F.
$$
Then $1-a^2-b^2=2(1-\cos(\pi/4))F(1-F)>0$. Write this as $c^2+d^2$ with $c,d$ real rational functions of denominator $Q$. Indeed the polynomial $(1-a^2-b^2)Q^2$ is strictly positive on the real line with strictly positive leading coefficient at degree $2\deg Q$. Take all its lower half-plane roots with multiplicity and the positive square root of the leading coefficient. Divide the resulting factor by $Q$ and use its real and imaginary parts on the real line. These depend continuously on the cut positions, even at multiple roots, by continuity of the separated root multisets.

With $X,Y,Z$ the Pauli matrices, place the block
$$
 aI+i(bX+cY+dZ)
$$
on the two edge ports, with identity elsewhere. This is unitary on the real line. Multiply the entire four-port by $D_-^\#/D_-$. The result has no poles in the upper half-plane and is contractive there by the maximum principle. Its determinant degree is $O_k(D)$, since all entries have denominator dividing $D_-^2$. No further pole locations occur.

Order all these edge factors arbitrarily and take their product $U$, then $S=UU^{\mathsf T}$. This is symmetric, rational inner and has determinant degree $O_k(D)$ at the same locations. Indeed each edge block has determinant one before the common phase, so the final determinant for $M$ gates is $(D_-^\#/D_-)^{8M}$. To analyze probabilities ignore the common phases. Each block differs from its intended value (identity or $\exp(i\pi X/4)$) in operator norm by at most a constant times the square root of its scalar indicator error. The ideal factors at each energy occupy disjoint ports when active. After transposition and multiplication they give the desired full swaps up to phases. Finite products of unitary matrices transmit the sum of the individual norm errors as an upper bound by telescoping.

## 7. Loss and balance

At the fixed optimal state, (7) bounds errors of all probabilities against the shifted ideal by $C_k((1+|E-p_i|/\sigma_i)^{-6}+\epsilon^6)$ on each cut neighborhood, and by $C_k\epsilon^6$ elsewhere. The integrated error in the five moments is $O_k(\sqrt\epsilon)$, using the integrability of all Fermi differences times $1+|E|$. This is uniform over the small movable cuts.

Use [the nonsingular five-cut matrix](../2026-12-19-heat-cost/balance.md). By the inverse function theorem use the shifted ideal moment errors themselves as local coordinates. In these coordinates the new five equations are $y+e(y)=0$ with continuous $e$ bounded by $C_k\sqrt\epsilon$. Brouwer on that closed ball restores every balance and heat exactly. Thus all cut displacements have magnitude at most $C'_k\sqrt\epsilon$.

The shifted ideal costs $O_k(\epsilon)$ in integrated price shortfall since the exchanged matchings tie at their original switch and their smooth scores change at bounded speed. Near each incompatible change the cost difference between the shifted ideal and the rational design is $O_k(\epsilon)$ by (7) and bounded scores. At a single-edge change, all other gates are within $O_k(\epsilon^6)$ of their ideal blocks up to common phases. Those active are disjoint from the changing pair. Replacing them by the ideal blocks costs $O_k(\epsilon^6)$ in the fixed neighborhood.

The remaining edge block after transpose multiplication is symmetric and unitary, so the only probability change is partial transmission on that edge instead of zero or one. Its score difference is bounded by
$$
 C_k\left(|E-p_i|+\sqrt\epsilon\right)
 \left[(1+|E-p_i|/\sqrt\epsilon)^{-6}+\epsilon^6\right],
$$
since the edge reward vanishes at the unshifted cut. Integration costs $O_k(\epsilon)$. Outside the neighborhoods all score errors integrate to $O_k(\epsilon^6)$ by exponential tails. Since the probes and heat balance exactly, the integrated price shortfall equals the power loss. Replacing the working $\epsilon$ by a sufficiently small fixed multiple yields the claimed loss while changing $D_k$ only by a constant factor. This proves (2).
