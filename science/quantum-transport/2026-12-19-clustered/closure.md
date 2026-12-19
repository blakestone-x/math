# Sharp pole upper bound through clustered switching

The following proposed proof gives the coefficient $11/(8\pi^2)$ by a synthesis argument. It projects a nearly analytic symmetric unitary loop to an exact rational inner one while controlling which ports can mix near each switching edge. See the accompanying verification note for the most sensitive estimates.

## Statement

Put $h=e^{-L/4}$ and take the three intervals in scaled energy $y$

$$
 J_B=[-1-h,-h],\qquad J_H=[0,1],\qquad J_A=[1+h,2+h].
$$

Write $o=C$ for the common port and $i\in\{H,A,B\}$ for the spokes. Let $p_i$ denote the left endpoint of $J_i$. There exists a symmetric rational inner four-port $S$ of determinant degree at most

$$
 (11/(8\pi^2)+o(1)) L^2
$$

satisfying $S(\infty)=I$ with off-diagonal entries $O_L(y^{-2})$ and with

$$
 \begin{aligned}
 \int |(y-p_i)(y-p_i-1)|\,
 \big||S_{oi}|^2-\mathbf1_{J_i}\big|\,dy &\le e^{-L+o(L)},\\
 \int(1+y^2)|S_{ij}|^2\,dy &\le e^{-L+o(L)}
 \qquad(i\ne j\text{ both spokes}).
 \end{aligned} \tag{1}
$$

In addition the unweighted first three raw moments of $|S_{oi}|^2-\mathbf1_{J_i}$ are $O(e^{-L/2+o(L)})$ in absolute integral. The exact-probe application at the end adds only a bounded number of poles. The key to the construction is to price the phase of each occupied amplitude separately on the arcs where it is used.

## Construction of the real-axis target

Use $z=(y-i)/(y+i)$ and work on the unit circle $z=e^{ix}$. The endpoints $p$ in angular coordinates are a fixed distance from $z=1$. Every window has arc length comparable to one. Each internal gap has length comparable to $h$. Define $g_p=h$ for its four incident endpoints and $g_p=1$ for the two outer endpoints. Use circular distances and put

$$
 w=e^{-L/2},\qquad a=e^{-L},\qquad
 R_p=g_p e^{-L^{4/5}},\quad R=\min_p R_p,\quad
 d(x)=\min_p |x-p|,\quad d_i(x)=\operatorname{dist}(x,\partial J_i).
$$

In formulas for smooth functions, distance to a finite endpoint set may be replaced by $[\sum_p(a^2+|e^{ix}-e^{ip}|^2)^{-1}]^{-1/2}$, comparable to distance plus $a$. We specify scalar smooth outer functions as follows. Give each an active set $E$ and a nonnegative attenuation $b(x)$ equal to zero on $E$. Its boundary modulus is $e^{-b(x)}$, with phase given by the analytic exponential of the Schwarz integral of $-b$. On the inactive set use the following attenuations, with additive $O(1)$ permitted.

* $D_i$ is active on the complement of $J_i$. Inactive attenuation is $s+(L/2+\log d_i)_+$.
* $D_o$ is active on the complement of the union of windows. Inactive attenuation is $s+(L/2+\log d)_+$.
* $T_i$ is active on $J_i$. Inactive attenuation near either endpoint $p$ of this window for $|x-p|\le R_p/2$ is $s+(L/2+\log d_i)_+$. Elsewhere use $s+(L/2+\tfrac12\log d_i)_+$ apart from smooth blending in $R_p/2<|x-p|<R_p$.

Here $s=L^{3/4}$. Smooth the positive part within a bounded argument range and cut the attenuations to zero within distance $a$ of their own active boundaries, retaining the formulas outside $2a$. Fixed smooth rescaled cutoffs suffice. Each attenuation and its derivatives of order $k\ge1$ have bounds $C_k L$ and $C_k L a^{-k}$ respectively. For the harmonic conjugate its derivatives of order $k\ge1$ satisfy the same $C_k L a^{-k}$ bounds. To see this, differentiate the Hilbert kernel away from distance $a$ and use the extra derivative of the attenuation and cancellation in the inner interval, inserting an even smooth partition at scale $a$. On a fixed neighborhood of $z=1$ the corresponding derivative bounds are $C_k L$ by splitting the integral at fixed distance. We shall only need fixed orders.

Form a smooth symmetric matrix $F$ analytic in the disk from these entries. Use the $D$'s on its diagonal and $T_i$ on $oi,io$, with other entries zero. On the circle form the **unitary** target $U$ by retaining just the active entries, a phased permutation, except for arcs $|x-p|<3a$. There join the two permutations by a smooth unitary symmetric interpolation in the $o,i$ block, keeping all unaffected diagonal entries. For example use

$$
 e^{i\gamma}\begin{pmatrix}
 e^{i\psi}\cos\alpha&i\sin\alpha\\
 i\sin\alpha&e^{-i\psi}\cos\alpha
 \end{pmatrix}
$$

with $\alpha$ varying between $0$ and $\pi/2$. Choose $\psi$ as half the difference of the diagonal phases, and interpolate $\gamma$ between their half sum and the off-diagonal phase minus $\pi/2$. Take lifts differing by at most $2\pi$ at the center by adjusting the off-diagonal lift. This gives derivative bounds $C_k(L/a)^k$ for $U,F$ for $k\ge1$ and winding contributions $O(L)$ from the six interpolations.

## Winding budget

On an active arc the derivative of the outer phase is the positive integral of $b(u)\csc^2((x-u)/2)/(4\pi)$ over the inactive set. This follows by differentiating the Schwarz integral. Thus counting all active entries with multiplicity gives, apart from $O(L)$ for the interpolations, the following upper bound on the winding of $\det U$, summed per entry:

$$
 \frac1{8\pi^2}\int_E\int_{E^c}
 b(u)\csc^2((x-u)/2)\,du\,dx .
$$

For $D_i$ and $T_i$ each endpoint contributes, to leading order, the integral of its inactive attenuation at distance $r$ against $dr/(2\pi^2r)$ for $a\le r\le1$. Indeed the singular kernel on opposite sides is $4/(r+v)^2+O(1)$, and integrating the other variable $v$ up to a fixed positive length gives $4/r+O(1)$. Distances bounded away from zero give only $O(L)$. The same computation for $D_o$ uses a reflected arc of length comparable to $g_p$ across the endpoint. The effective upper cutoff in $r$ becomes $g_p$, with error $O(L)$, since $1/r-1/(r+g_p)$ has an integrable tail beyond $g_p$ and the second term costs only $O(1)$ in the inner range. The remaining arc pairs are separated by a fixed distance. Inside each window its own two endpoints are nearest.

Write $t=-\log r$, $b_0=(L/2-t)_+$ and $c_0=L/2-t/2$. The additive $s$ and the shift of the taper threshold from $g_p$ to $R_p$ cost $o(L^2)$ in total. For each outer endpoint count $4b_0$ (two transmissions, two diagonals). For each internal endpoint count $2c_0+b_0$ for $0<t<L/4$ and $4b_0$ for $L/4<t<L/2$. All contributions for $t>L/2$ are lower order. Hence

$$
 \operatorname{wind}\det U\le
 \frac{1}{2\pi^2}\left[
  2\int_0^{L/2}4b_0\,dt+
  4\left(\int_0^{L/4}(2c_0+b_0)\,dt+
            \int_{L/4}^{L/2}4b_0\,dt\right)\right]+o(L^2)
 =\left(\frac{11}{8\pi^2}+o(1)\right)L^2. \tag{2}
$$

## Projecting the loop without paying a leading phase cost

We give details of the projection because a bare rational approximation theorem or an unconstrained unitary projection would miss the channel estimates at a short gap. All norms below may be taken entrywise with fixed dimensional constants. Use the envelopes

$$
 W=\frac{w}{d+w},\qquad Z=\frac{w}{\sqrt{d+R}} .
$$

In estimates involving $W,Z$ we allow multiplicative $e^{o(L)}$ uniformly, specifying below why these factors stay subexponential. In particular $Z\le C W$. Only the entries of a single $o,i$ block and the other diagonal entries can require the larger $W$ near a given endpoint of window $i$.

Write $H^k=W^{k,2}(\mathbb T)$ for the periodic Sobolev spaces and $P_-$ for strictly negative Fourier projection. We shall use the following elementary estimates on smooth functions.

1. For functions with $H^4$ norm bounded by $e^{O(L\log L)}$, $P_-$ has a sup bound $C L^4\|f\|_\infty+O(e^{-L^4/2})$. Split the singular Cauchy integral at distance $e^{-L^4}$, using the derivative and cancellation inside. The same argument gives this bound with the sup norm replaced by either weighted sup norm with envelope $W$ or $Z$, keeping the additive tiny error. Indeed on $|x-u|\le (d(x)+b)/2$ the weights $(d+b)^{-\alpha}$ are comparable from above, with $(b,\alpha)$ equal to $(w,1)$ or $(R,1/2)$. On the rest use dyadic annuli of radius $r\gtrsim d(x)+b$. The integral of either unscaled weight on an arc of length $O(r)$ is $O((1+L) r^{1-\alpha})$ by summing over the six endpoints. These bounds also apply to any smooth localized input with the stated norm controls.

2. To prevent spreading of a correction from a short gap, suppose $f$ is supported within radius $2r_p$ about $p$. Set $b_*=L^{1/2}$, $u_p=r_p e^{b_*}$, $q=1-u_p$ and $m=\lceil L\rceil$. Replace $P_- f$ by

$$
 K_p(f)=\phi P_-(f/\phi),\qquad
 \phi(z)=\left(\frac{1-q}{1-q e^{-ip}z}\right)^m .
$$

Then $f-K_p(f)$ is analytic, meaning it has no negative Fourier coefficients. The reciprocal of $\phi$ has modulus at most two on the support, and $|\phi|\le1$. Beyond radius $r_p e^{2 b_*}$, its modulus is less than $e^{-L^{4/3}}$ for large $L$. Thus item 1 applies with the same envelopes. The key extra property is that $K_p(f)^*$ becomes analytic upon multiplication by the scalar Blaschke product with $m$ zeros at $q e^{ip}$, since $\bar\phi$ on the circle is rational with only this pole in the disk, and $(P_-g)^*$ is analytic. The star means boundary conjugate transpose. This works entrywise using the same projection on transposed entries.

3. All projections used below obey the norm controls invoked in item 1. Here is a bookkeeping justification. At each step multiply by smooth cutoffs at scales at least $a$, by inner factors with pole distances at least $a$, or by the above $\phi$. Derivatives through order four are bounded by $e^{O(L)}$. For $1/\phi$ use this only on the localized support, where the modulus is bounded and the derivative estimates follow by differentiation. The projections $P_-$ have norm one in $H^4$. Products of a fixed number of uniformly bounded functions have $H^4$ norm bounded linearly in the sum of their $H^4$ norms, with fixed constants. This is the ordinary tame product estimate, obtained by interpolating intermediate derivatives between $L^\infty$ and $H^4$ and applying Hölder. The same bound holds for smooth matrix functions on a fixed compact neighborhood of the unitary group. Thus the initial $e^{O(L)}$ norm grows by at most an $e^{O(L)}$ factor per step for $O(\log L)$ steps. Bootstrap the uniform sup bound using items 1 and 2 on the input before taking products. This justifies the $e^{O(L\log L)}$ bound throughout.

### The initial smallness step

The discrepancy $U-F$ comes from attenuated entries except on the six tiny interpolation arcs. Suppress the negative frequencies from these arcs by first multiplying $U,F$ by a scalar Blaschke product $B_0$ having $m_0=\lceil L^{3/2}\rceil$ zeros at each $(1-a)e^{ip}$. This costs $4\cdot6 m_0=o(L^2)$ in determinant winding. Write $U_0=B_0 U$, $F_0=B_0 F$. Split $G_0=U_0-F_0$ as follows.

For each $p$ take the entries allowed to be large there (the $o,i$ block and the other diagonals), with a smooth cutoff equal to one on $|x-p|\le R_p$ and zero beyond $2R_p$. Apply item 2 with $r_p=R_p$ to these six local pieces. Apply ordinary $P_-$ to the remainder. Call the sum $K_0$. To see the small uniform norm for the local projections, separate smoothly within each the contribution of $|x-p|\le 3a$, with support in $4a$. In the variable $v=(x-p)/a$ each negative Fourier coefficient of this piece divided by $\phi$ is bounded by

$$
 C_N a \left(\frac{L}{m_0+a |k|}\right)^N,\qquad k<0.
$$

Indeed the inner factor at $p$ has increasing phase with derivative comparable to $m_0$ in this variable and all fixed higher derivatives $O_N(m_0)$ on the support. The Fourier exponential adds $a|k|$ to the derivative. The other inner factors there have scaled phase derivatives $o(1)$ as the other endpoints are at distance at least a constant times $h$. The amplitude derivatives through order $N$ are $O_N(L^j)$ at order $j$ by the smooth target construction and the bounds on $1/\phi$. Repeated integration by parts gives the display. Summing, with $N=500$, bounds the projection by $L^{-200}$ for large $L$. Beyond distance $8a$ one also has the direct Cauchy bound $O(a/|x-p|)$, which is $O(W)$.

On the rest of each local piece the discrepancy is $O(e^{-s})$ in sup norm and bounded by $O(W)$, since the quadratic crossing attenuation gives $\min(1,w/d_i)$ near its active boundary. The remainder after extracting the local pieces is $O(e^{-s})$ in sup norm. Its diagonal entries are $O(W)$, and every off-diagonal entry is $O(Z)$ since the $T_i$ attenuation off its own local arcs gives $w/\sqrt{d_i}$, with $d_i\gtrsim R$ there. Here $O(Z)$ also follows near another endpoint since $d_i\ge d$. These facts and items 1–2 give

$$
 \|K_0\|_\infty\le L^{-150},\qquad
 |K_0|\le e^{o(L)} W .
$$

All off-diagonal entries except $oi,io$ within $|x-p|<R_p e^{2b_*}$ at an endpoint of $J_i$ are $\le e^{o(L)} Z$. Every internal off-diagonal entry is zero at this initial step. In particular no large correction is allowed to leak across the short gap.

### The quadratic iteration

Suppose $U_j$ is a smooth symmetric unitary loop and $F_j$ an analytic symmetric loop. Construct $K_j$ from $G_j=U_j-F_j$ by exactly the local/global splitting of the previous step with radii $r_{p,j}=R_p e^{2j b_*}$. Thus $A_j=U_j-K_j$ is analytic symmetric, and $B_{j+1} K_j^*$ is analytic for the product $B_{j+1}$ of the six item 2 Blaschke factors. Set

$$
 F_{j+1}=B_{j+1}(A_j+A_j K_j^* A_j),\qquad
 U_{j+1}=\operatorname{polar}(F_{j+1}).
$$

Take the unitary polar factor pointwise. It preserves symmetry, as is seen from a Takagi factorization, or by moving the positive square root through the matrix. The new $F_{j+1}$ is analytic and symmetric. The first variation $-K_j+U_j K_j^* U_j$ is tangent to the unitary group at $U_j$, by multiplication by $U_j^*$ on the left. Consequently

$$
 |G_{j+1}|\le C |K_j|^2,\qquad
 |U_{j+1}-B_{j+1}U_j|\le C |K_j| . \tag{3}
$$

The winding increases exactly by $4\deg B_{j+1}$, by uniform closeness. Using item 1, $\|K_{j+1}\|_\infty\le C L^4\|K_j\|_\infty^2+O(e^{-L^4/2})$. Within $O(\log L)$ iterations the discrepancy $G_j$ has sup norm below $e^{-L^3}$. All enlarged radii still satisfy $r_{p,j}\le g_p e^{-L^{4/5}/2}$, so the local supports remain disjoint. The extra winding cost is $O(L\log L)$.

For clarity, at stage $j$ the core about $p$ has radius $r_{p,j}$, and its enlarged arc has radius $r_{p,j+1}$. The localized pieces of $G_j$ use core cutoffs with support up to $2r_{p,j}$. The permitted exceptional arcs for $K_j$ and for the change from $U$ to $U_{j+1}$ after removing scalar factors are the enlarged arcs. In particular these become the next cores, and the estimates on the loops concern differences from the phased target, never smallness of a dominant entry.

The weighted bounds used through the iteration are as follows. A global bound $|K_j|\le C_j W$ propagates by (3) and items 1–2 with factors $O(L^4)$ per step, using the uniform small sup norm for one factor. For internal off-diagonal entries and the transmissions $o,i$ outside their own enlarged arcs, the bound $C'_j Z$ propagates with subexponential constants. Within an enlarged arc all unitaries have only $O(e^{o(L)} Z)$ entries outside its allowed blocks (the $o,i$ block and the remaining singleton diagonals). Initially these entries of $U$ are zero there. To see the propagation, the formulas for $F_{j+1}$ and its polar factor are smooth with bounded derivatives, and preserve the indicated block structure when both inputs have that structure. Replacing $U_j,K_j$ by their block truncations therefore costs at most a constant times the discarded entries. The same applies to $G_{j+1}$. The projections on the localized block entries vanish to better than $e^{-L}$ beyond the enlarged support. In the global remainder outside all local cores, diagonals may always use $W$. Off-diagonals can use $Z$ since $d\ge R$ there and

$$
 W^2/Z\le C w/R^{3/2}=e^{-L/8+o(L)} .
$$

In the cutoff collar this also applies. Outside all enlarged arcs, write $U_j=\Pi+E$, where $\Pi$ is the current scalar multiple of the phased permutation $U$ and $|E|\le C_j W$ (increase $C_j$ to include accumulated errors). By (3),

$$
 \overline{B_{j+1}}\,U_{j+1}-U_j
 =-K_j+\Pi K_j^*\Pi+O(C_j^2 W^2).
$$

The permutation of $\Pi$ is an involution. Consequently $\Pi K_j^*\Pi$ moves diagonal entries only to diagonals, and every first-order off-diagonal term is controlled by $C'_j Z$. The second-order remainder is admissible by the displayed $W^2/Z$ bound. Prior to enlargement the next new part of each arc lies away from previous cores, where the same bounds hold for all off-diagonal **errors relative to the phased permutation target**. Thus one can induct on the accumulated change of $U_j$ relative to $U$ times the previous scalar factors, and on $K_j$, with constants at most $O(L^4)$ times their previous sum, plus $O(L^4 C_j^2)$ for the displayed $W^2/Z$ estimate. Together with $O(\log L)$ steps these are $e^{o(L)}$, as required. This argument does not assume that the dominant entry itself is small.

### Exact unitarity and regularity at infinity

At the final step let $A=F_j$ with unitarity defect $H=A^* A-I$. It is $O(e^{-L^3})$ uniformly and bounded by $e^{O(L\log L)}$ in $H^4$. Interpolation gives $H^3$ norm below $e^{-L^3/5}$ for large $L$. For Hermitian $H$, let $H_+$ be its strictly positive Fourier part plus half the constant. Iterate in analytic symmetric matrices

$$
 A\longmapsto A-\tfrac12(A H_+ + H_+^t A).
$$

Here $H=H_++H_+^*$ and symmetry of $A$ gives $H^t A=A H$. For $T=A H_++H_+^t A$ the new defect is exactly

$$
  \tfrac14 T^*T-\tfrac12(H H_++H_+^*H+H^2).
$$

Indeed $A^*H^t A=(I+H)H$, so the linear defect cancels without a commutativity assumption. The new $H^3$ norm of the defect is at most $C(1+\|A\|_{H^3})^2\|H\|_{H^3}^2$ by the Sobolev product estimate and boundedness of projection. Thus the iteration converges, with total correction smaller than $e^{-L^2}$ in $H^3$ (hence in $C^2$), and winding unchanged. The resulting symmetric unitary analytic loop is rational inner. Its determinant is a scalar inner function continuous and nonzero on the circle, hence a finite Blaschke product of degree its winding. The entries extend meromorphically outside by reflected matrix inversion, gluing across the boundary by continuity and Morera's theorem. This proves rationality on the sphere. Contractivity in the disk follows by the maximum principle on scalar matrix elements between unit vectors. The real-coordinate map takes disk determinant zeros, with multiplicity, to upper-half-plane zeros and takes their reciprocal conjugates to lower-half-plane poles. The point $z=1$ has unimodular determinant, so no pole at infinity is counted. The winding therefore equals precisely the determinant pole count.

We record derivative control near the point $z=1$. On a fixed smaller neighborhood there every error relative to the phased target has $C^2$ norm at most $w e^{o(L)}$, while the phased target has derivatives $e^{o(L)}$. Here are details to justify using local rather than global derivative bounds. At step zero the discrepancy near $1$ consists of inactive $T_i$ of size $O(w)$ with derivatives through order two $O(\operatorname{poly}(L)w)$ by the fixed-distance phase estimates. The scalar products $B_j$ have polynomially bounded derivatives there, also for $j=0$. In each projection split the input by a smooth cutoff around $1$, shrinking the available neighborhood by $1/\operatorname{poly}(L)$ each time for $O(\log L)$ steps. For the local part use item 1's unweighted argument on its first two derivatives, which commute with projection. The global $H^4$ bound controls the required extra derivative. For the distant part differentiate the kernel, costing a polynomial in $L$ times the $L^1$ norm of the input. This norm is $w e^{o(L)}$ since $\int W=O(L w)$. The same distant argument applies to the localized projections, whose $\phi$ and its first two derivatives near $1$ are bounded. This proves the local claim inductively by (3) and the smooth update formulas. More explicitly, local derivatives through order two of the exact phased target are polynomially bounded by differentiation of the product of the $O(\log L)$ scalar factors. Provided the accumulated errors are small in $C^2$, the update differences are Lipschitz there with polynomial constants. The resulting product of polynomial constants is $e^{O(\log^2 L)}$.

At $z=1$ normalize the nearly diagonal unitary by a constant diagonal congruence followed by a constant unitary congruence $I+O(w e^{o(L)})$ to make it identity exactly. For the latter use the inverse principal square root of the symmetric unitary near $I$. The normalized loop’s angular derivative there is $iG$ with $G$ real symmetric and off-diagonal entries $O(w e^{o(L)})$. Impose zero off-diagonal derivative by a further analytic unitary congruence $V^t A V$. Choose $V(1)=I$ and angular derivative $i(I-\operatorname{offdiag}(G)/2)$. Diagonalize this real positive matrix orthogonally and use scalar real Blaschke factors $(z-q)/(1-qz)$ with $(1+q)/(1-q)$ equal to the eigenvalues. Their distance from $z$ in $C^2$ is $O(w e^{o(L)})$. This adds only eight determinant poles. On returning to the real energy line one has $S(\infty)=I$ and every off-diagonal entry bounded on the tails by $w e^{o(L)}(1+|y|)^{-2}$ by Taylor's theorem.

## Error integration

On bounded energies internal entries are $\le e^{o(L)} Z$. For a transmission $oi$ use the same estimate for its amplitude error outside its own endpoint neighborhoods, and $e^{o(L)}W$ inside them. When this entry is active use row unitarity to measure $1-|S_{oi}|^2$ by squared amplitude errors in the rest of the row. Outside the $oi$ neighborhoods but inside $J_i$, the common reflection also satisfies $e^{o(L)}W$, with $d$ there equal to distance to a boundary of $J_i$. Hence $\int Z^2=O(L w^2)$ and $\int d W^2=O(L w^2)$ suffice for (1). The six tiny interpolation arcs contribute at most $O(a)$ even without weights. The raw moment estimate uses $\int W^2=O(w)$. The tail bounds just proved handle the unbounded energies. This completes the synthesis claim.

## Exact balances with two floating probes

Use the temperatures and bias conventions of the pole-count paper, in particular $c=\beta_C-\beta_H$, $v=v_*$ maximizing $v^3g(v)$ and $U=T_H v$. For clarity $U$ now means the lead crossing energy. Take the scaled coordinate $y=(E-U)/t$, and logits

$$
 x_i=x_H+c t(s_i y+r_i),\qquad
 (s_H,s_A,s_B,s_C)=(0,\eta,2\eta,1),\qquad
 (r_H,r_A,r_B,r_C)=(0,p_A,r,0).
$$

The free offset $r$ will be close to $p_B=-p_A$. The limit order is $L$ fixed large, $\eta$ fixed small depending on $L$, then $t$ small depending on both. We give a uniform limiting argument as $\eta\to0$ after taking the small-$t$ limit. Probe states are positive-temperature Fermi states.

### Return contacts

Use three two-pole filters from *Six passive rational filters can beat an ideal rectangular switch* on $HA,HB,AB$. In these orientations write $k_l=1,2,1$, respectively. Their logit differences divided by $ct$ are $k_l\eta(y-z_l)$ with

$$
 \eta z_{HA}=-p_A,\qquad
 \eta z_{HB}=-r/2,\qquad
 \eta z_{AB}=p_A-r.
$$

These three centers remain separated from each other and from zero on this enlarged scale. For free signed currents $q_l$ in compact intervals away from zero, define $b_l>0$ by

$$
 b_l^2=|q_l|/(k_l M_0),\qquad M_0=\int_{\mathbb R}(1+\xi^4)^{-2}d\xi,\qquad
 \xi_l=\sqrt\eta\,(y-z_l)/b_l-\operatorname{sign}(q_l).
$$

Let $P$ be the product in the displayed edge order of the embedded matrices

$$
 \frac1{D_2(\xi_l)}
 \begin{pmatrix}
 \xi_l^2+i/\sqrt2&1/\sqrt2\\
 -1/\sqrt2&\xi_l^2-i/\sqrt2
 \end{pmatrix},
$$

where $D_2$ is the monic lower-root factor of $1+\xi^4$. Replace $S$ by $P S P^t$. This is symmetric rational inner with twelve extra determinant poles at most. A single factor against identity gives probability $(1+\xi_l^4)^{-2}$ in the indicated pair, directly by multiplication.

### Limiting equations

Scale particle currents by $c g(v)t^2$, and first moments about $U$ by $c g(v)t^3$. At fixed $\eta$, the limit $t\downarrow0$ replaces the occupation difference divided by $c g(v)t$ by $(s_j-s_i)y+r_j-r_i$. The convergence of both integrated quantities is uniform on compact boxes of parameters by the Fermi derivative bound and the $O_{\eta,L}(y^{-2})$ off-diagonal tails.

Now send $\eta\to0$ and multiply the probe first-moment equations by $\eta$. The main particle contributions, with $T_i=|S_{iC}|^2$ and $T_{ij}=|S_{ij}|^2$ for the original synthesized matrix, are

$$
 M_i=\int (y-r_i)T_i\,dy+
 \sum_{j\ne i,\,j\ne C}\int (r_j-r_i)T_{ij}\,dy .
$$

Their rescaled first moments vanish. The extra return contributions on oriented edge $l$ are $(q_l,(\eta z_l) q_l)$ to its sender and their negatives to its receiver. We justify these limits also for the interference terms. Since $P$ acts only on the three spokes, total common-lead transmission is unchanged pointwise. It has a finite second moment. On compact sets $P\to I$ uniformly, proving the external limits. On disjoint neighborhoods of the return centers of radius $c_0/\eta$ for sufficiently small fixed $c_0$, $S=I+O_L(\eta)$, and the other return factors have diagonal entries $1+O(\sqrt\eta)$ and off-diagonals $O(\eta)$. In each such neighborhood the active off-diagonal amplitude is bounded by $C[(1+\xi_l^2)^{-1}+\eta]$ and tends on compact $\xi_l$ to the isolated filter amplitude. Its own affine difference is $k_l\sqrt\eta b_l(\xi_l+\operatorname{sign}q_l)$. After rescaling, the limiting current is $k_l b_l^2 M_0\operatorname{sign}q_l$, and $\eta y\to\eta z_l$ in the same integral. The additive $O(\eta^2)$ in the squared-amplitude bound costs $O(\eta)$ after integration. All other internal off-diagonal amplitudes there are $O(\eta)$. Outside the neighborhoods, internal off-diagonal amplitudes are bounded by

$$
 C_L(1+y^2)^{-1}+C\eta(1+\eta|y|)^{-2}.
$$

Against the weight $O((1+\eta|y|)^2)$ the squared second term costs $O(\eta)$, and the first term allows dominated convergence. These estimates are uniform on sufficiently small fixed parameter boxes. They establish the claimed limits.

The four limiting probe equations are therefore

$$
 \begin{aligned}
 M_A-q_{HA}+q_{AB}&=0,& M_B-q_{HB}-q_{AB}&=0,\\
 p_A q_{HA}+(p_A-r)q_{AB}&=0,&
 (r/2)q_{HB}-(p_A-r)q_{AB}&=0.
 \end{aligned}
$$

Elimination gives the compatibility condition $p_A M_A+r M_B=0$ and

$$
 q_{AB}=-p_A M_A/(2p_A-r),\quad
 q_{HA}=M_A+q_{AB},\quad q_{HB}=M_B-q_{AB}.
$$

By (1) and the raw moment estimate, the compatibility equation at $r=p_B$ has residual $e^{-L/2+o(L)}$ in magnitude and derivative $1/2-p_B+o(1)$ there. Its second derivative stays bounded. Thus there is a simple root $r=p_B+O(e^{-L/2+o(L)})$. The currents tend as $L\to\infty$ to $q_{AB}=-1/6,q_{HA}=1/3,q_{HB}=2/3$. Elimination establishes nonsingularity of the four-variable Jacobian. The limiting system has nonzero local degree on arbitrarily small fixed boxes about this root. Uniform convergence first in $\eta$ of the $t=0$ equations and then in $t$ at fixed $\eta$ preserves the degree. This proves existence of exact balances at all sufficiently small $t$ with errors in parameters as small as desired at fixed $L$.

### Power and deficit

By the exact balances, the hot particle and centered energy moments may be measured at the common lead with signs reversed. Their scaled limiting values are

$$
 J=\sum_i\int(y-r_i)T_i\,dy,\qquad
 D=\sum_i\int y(y-r_i)T_i\,dy .
$$

Both can be approximated as closely as desired by the above box procedure. We have $J=3/2+O(e^{-L/2+o(L)})$. Compatibility gives

$$
 J-D=\sum_i\int(y-r_i)(1-y+r_i)T_i\,dy
  -\sum_{i<j,\ i,j\ne C}\int(r_i-r_j)^2T_{ij}\,dy
 =1/2+O(e^{-L+o(L)}).
$$

For the last equality, at $r_i=p_i$ each ideal interval contributes $1/6$ with the weighted defect in (1). Moving $r_i$ to its true value changes this by $O(e^{-L+o(L)})$ because the first derivative integrates to zero on the ideal interval and the raw moment errors and offset perturbation are $O(e^{-L/2+o(L)})$. Thus $D=1+O(e^{-L/2+o(L)})$. The entropy loss is second order in the offset correction.

Use $t=(1-\sigma)\delta U J/D$ with arbitrarily small fixed $\sigma>0$ for each $L$. Taking the parameter boxes and $\eta$ sufficiently small, the scaled moment errors ensure relative Carnot deficit at most $\delta$ for all sufficiently small $\delta$ (the deficit is the centered heat divided by total heat). Sending $\sigma$ and the moment errors to zero in the supremum gives the coefficient in units of $K_*$ at least

$$
 \frac89 \frac{J^3}{D^2}=3+O(e^{-L+o(L)}).
$$

Indeed the linear variation at $(3/2,1)$ is six times the variation of $J-D$. Choosing $L=(1+\kappa)\log(1/\varepsilon)$ for any fixed $\kappa>0$ and then letting $\kappa\downarrow0$ yields the limsup pole coefficient $11/(8\pi^2)$ claimed. With the unrestricted lower bound this closes the proposed argument for both limiting conventions.
