# Attracting triangles at inverse-square power loss

## 1. A stable version of the triangle theorem

Use the [mixed triangle construction](triangles.md) with the unit flat-density inventory dynamics of [the averaged bound](active.md). Keep one mode per terminal and the matched bias and heat.

**Proposed theorem.** With at most $N$ probes, arranged as isolated triangles with only one vertex per triangle allowed to meet both leads, there are fixed reciprocal devices with a locally exponentially attracting equilibrium satisfying
$$
                 Q=Q_*,\qquad P_m-P=O(N^{-2}).
$$
Only $O(N)$ bands of swaps and reflection are required. The order is sharp by [the averaged lower bound](four.md), even under a positive heat cap.

The proof is local. It gives no uniform rate or basin, or upper bound on the required temperatures and energies as a function of accuracy. The high temperature construction creates a nearly conserved total energy in each triangle. We show that the other five directions are damped. One more very narrow contact with an existing lead damps the sixth direction, at an arbitrarily small cost in steady heat.

## 2. Choosing small reserves

Fix a sufficiently large mesh parameter $k$ in [the triangle theorem](triangles.md). Replace its choice of reserve by **any**
$$
                         0<\rho\le k^{-2}.
$$
The [four control corrections](../2026-12-19-resource-rates/resources.md), Section 4, work uniformly on this range. The triangle allocation proof is unchanged since the correction estimates are uniform and the right side of the first equation of (3) there is positive and uniformly $O(k^{-2})$. In fact the hot private mass stays bounded below, so the accounting shift $\delta$ is $O(\rho)$. After conic elimination the reserve in each triangle is $\delta d$, where $d>0$ is its absolute private hot particle amount.

In the following estimates constants with subscript $k$ may depend on the mesh but are uniform as $\rho\downarrow0$ and over retained groups. Write $A_i$ for the three constant logits, $q_i$ for net incoming particle amounts with actual signs, and $L_i$ for total physical lengths of their assigned pieces. One has
$$
       |A_i|\le C_k,\qquad |q_i|\le C_k d,\qquad L_i\ge c_k d .       \tag{1}
$$
Indeed the four absolute amounts in the positive dependence are comparable at fixed $k$. To see uniformity, keep the compact bounds on energies and logits for this $k$. In the secant argument in Section 2 of the triangle proof, the two points on each lead have a strict separation, and the secant intersection is in the gap with strict clearance from all four points. Affine interpolation therefore gives weights bounded in absolute value above and away from zero at fixed $k$, also after passing to limits. Positive scaling of a group preserves these bounds on ratios. Absolute particle density is at most one, giving the length bound even at a shared vertex with canceling currents.

Use the shared vertex as vertex 1. We first change the total **ordinary** contact moments of each triangle, excluding the new contact, from $(0,0)$ to $(0,\eta)$ by the two independent intercept controls of the triangle proof. Here $\eta>0$ is as small as needed per group, chosen after $\rho$ and the interval allocations. The extra contact will remove this energy. Continue to write $A_i,q_i$ for the adjusted data. By continuity, (1) holds with enlarged constants and the reserve
$$
                 R=-\sum_i A_i q_i
                   \quad\text{satisfies}\quad
               0<R\le 2\delta d .
$$
We can make all resulting changes in hot heat and power arbitrarily small at fixed mesh. The new contact will use the cold lead.

### The limiting circulation

Let $s=\theta x$ where the positive scaling parameter $\theta$ will tend to zero. Use logits $A_i+c_i s$ and [cyclic closure](four.md), Section 4. One may take
$$
   J_i=r+\sum_{j\le i}q_j,\quad r=2d+\sum_i|q_i|,\qquad
   \omega(c_{i+1}-c_i)=R_i-(A_{i+1}-A_i)J_i
$$
with $R_i>0$ summing to $R$ and indices cyclic. This choice gives $J_i\ge2d>0$ on every edge. Take $\omega=C_k' d$ with $C_k'$ large enough. Then $c_1=3/2$ extends consistently with $1<c_i<2$, and $s_i=\omega/J_i$ is bounded above and away from zero at fixed $k$. At $s_i$ the oriented logit gap is $R_i/J_i>0$.

Use the two scaled points on each edge of the triangle proof, all six distinct, requiring each point $s_e$ to lie between $s_i/2$ and $2s_i$ and its logit gap between $R_i/(2J_i)$ and $2R_i/J_i$. Assign half the current $J_i$ to each by choosing the two points symmetrically about $s_i$. For an oriented point $e:i\to j$ put
$$
 D_e=F(A_i+c_i s_e)-F(A_j+c_j s_e)>0,
               \qquad w_e=\frac{J_i}{2D_e}.
$$
These positive limiting widths give the two target moments $(J_i,\omega)$ on each edge. For $g=F(1-F)$ put $g_{ie}=g(A_i+c_i s_e)$. Since $g$ is bounded below on compact intervals and $|g_{ie}-g_{je}|\le D_e$, we obtain
$$
   w_e g_{ie}\ge c_k d,\qquad
   \sum_e w_e \frac{(g_{ie}-g_{je})^2}{g_{ie}}\le C_k\delta d .   \tag{2}
$$
Indeed $D_e\le 2R_i/(4J_i)$ by $|F'|\le1/4$, so $w_eD_e^2\le R_i/4$.

## 3. Five damped directions

Represent a perturbation of each probe's logit by
$$
                 p_i(s)=a_i+b_i s,\qquad u(s)=(1,s)^{\mathsf T}.
$$
Identify $p$ with the stacked coefficient vector. The derivative of the particle and scaled energy inventories $(n_i,\theta W_i)$ with respect to those two logit coefficients is $-G_i/\theta$ where
$$
             G_i=\int_{\mathbb R}g(A_i+c_i s) u(s)u(s)^{\mathsf T}\,ds.
$$
This follows by differentiating the occupations, subtracting the fixed reference sea in the inventories. The matrices are positive definite with upper and lower bounds at fixed $k$ by compactness. Write $G$ for their block diagonal sum. We will vary the intercepts smoothly as $\theta$ increases. Symbols without a $\theta$ argument refer to the limiting matrices.

Let $D(\theta)$ be the derivative of the **incoming** particle and scaled energy currents with respect to the logit coefficients, with all scattering windows held fixed at their chosen values for that device. In time multiplied by $\theta$ the linearized equation is
$$
             \frac{dp}{d(\theta t)}=-G(\theta)^{-1}D(\theta)p .
$$
Indeed ordinary lead contacts contribute positive matrices $g u u^{\mathsf T}$ integrated over physical widths. An internal swap contributes $u(g_i p_i-g_j p_j)$ to vertex $i$ and the opposite to $j$, also integrated over physical width.

In the limit the ordinary contacts sit at $s=0$ and the new contact has zero width. Let $l$ be the vector with every block $(0,1)^{\mathsf T}$. Thus $l^{\mathsf T}D(0)=0$ and
$$
 p^{\mathsf T}D(0)p=\sum_i L_i g(A_i)a_i^2+
 \sum_{e:i\to j} w_e(p_i(s_e)-p_j(s_e))
                        (g_{ie}p_i(s_e)-g_{je}p_j(s_e)).
$$
For real vectors expand the second factor as $g_{ie}(p_i-p_j)+(g_{ie}-g_{je})p_j$. Young's inequality, (1) and (2) give
$$
 \begin{split}
 p^{\mathsf T}D(0)p
 &\ge c_k d \left(\sum_i a_i^2+
           \sum_{e:i\to j}|p_i(s_e)-p_j(s_e)|^2\right)
                  -C_k\delta d\,\|p\|^2\\
 &\ge c_k' d\,\operatorname{dist}(p,\mathbb R l)^2
                  -C_k\delta d\,\|p\|^2 .
 \end{split}\tag{3}
$$
For the second bound, $s_e$ is bounded away from zero, so each difference of adjacent slopes is controlled by the indicated differences and intercepts. The triangle is connected.

The hyperplane $l^{\mathsf T}Gp=0$ is invariant under $-G^{-1}D(0)$. On it, distance to $\mathbb R l$ is at least a fixed positive multiple of $\|p\|$ at fixed $k$, since $l^{\mathsf T}Gl>0$ and $G$ has uniform bounds. Choose $\rho$ sufficiently small in Section 2 so (3) is positive definite there, for every group. The squared $G$-norm strictly decays at an exponential rate on this hyperplane. The quotient action vanishes. Hence the linearization has five eigenvalues of strictly negative real part and a simple zero eigenvalue.

Let $p^*$ span the kernel with $l^{\mathsf T}Gp^*=l^{\mathsf T}Gl$. By (3) it has distance at most $C_k\sqrt\delta\,\|p^*\|$ to $\mathbb R l$. Its normalization then gives $\|p^*-l\|\le C_k'\sqrt\delta$, since the projection along the invariant hyperplane has bounded norm. In particular $b_1^*>1/2$ on taking the same reserve sufficiently small. This estimate needs no positive lower bound on the current through the shared vertex.

## 4. A cold contact damps the last mode

For this group choose a large fixed $S>0$ beyond all internal scaled sites. At $x=S/\theta$ add a swap between vertex 1 and the cold lead with full physical width
$$
                      w(\theta)=
           \frac{\theta\eta}{S F(A_1+c_1 S)} .                    \tag{4}
$$
Here $A_1$ is the adjusted limiting intercept, fixed in (4). This width tends to zero, even though its coefficient may be extremely large.

To continue exact balances, vary the two intercepts used in Section 2 while keeping the slopes $c_i$ fixed. For candidate intercept $A_1'$ the incoming particle and **unscaled** energy moments of the added contact are
$$
 w(\theta)\int_{-1/2}^{1/2}
 \binom{1}{S/\theta+w(\theta)y}
 \left[F(S/\theta+w(\theta)y)
       -F(A_1'+c_1(S+\theta w(\theta)y))\right]\,dy .
$$
These extend smoothly to $\theta=0$ because the divergent factor cancels and the cold occupation extends by zero from the positive side. The limiting vector is
$$
               \left(0,-\eta\frac{F(A_1'+c_1 S)}{F(A_1+c_1 S)}\right).
$$
At the chosen intercept it cancels $(0,\eta)$ exactly. Its intercept derivative has norm at most $\eta$ there for every $S$. The two ordinary control columns stay independent under this perturbation, by taking $\eta$ sufficiently small when it is first chosen. Thus the implicit function theorem continues exact total balance for small $\theta>0$.

For each edge the desired moments are the cumulative corrected demands plus the circulation, in the form given in [the four-vertex proof](four.md), Section 4. The extra unscaled energy demand is multiplied by $\theta$ here. Thus these targets still limit to $(J_i,\omega)$. The two width columns per edge are independent by the strict gaps and distinct scaled points. The same implicit function argument as in [the triangle proof](triangles.md), Section 5, continues all six positive internal widths and gives a separately balanced equilibrium. In particular the matrices $D(\theta)$ and $G(\theta)$ used above extend smoothly to zero.

### The sign of the remaining eigenvalue

Let $\lambda(\theta)$ be the simple eigenvalue of $-G(\theta)^{-1}D(\theta)$ continuing zero. It is real. Differentiate the eigenvector equation $D(\theta)p(\theta)=-\lambda(\theta)G(\theta)p(\theta)$ at zero and multiply on the left by $l^{\mathsf T}$. This gives
$$
          \lambda'(0)=-\frac{l^{\mathsf T}D'(0)p^*}
                                  {l^{\mathsf T}Gp^*}.
$$
All internal terms disappear since they cancel at every $\theta$. The ordinary external terms have energy factor $\theta x$, and the added term has width proportional to $\theta$. Consequently, writing $I_i$ for the ordinary assigned exterior pieces,
$$
 l^{\mathsf T}D'(0)p^*
   =\sum_i g(A_i)a_i^*\int_{I_i}x\,dx
       +\eta[1-F(A_1+c_1S)] (a_1^*+b_1^* S).                    \tag{5}
$$
The first term and $p^*$ are independent of $S$. Since $\eta>0$ and $b_1^*>1/2$, choosing $S$ sufficiently large makes (5) positive. Thus $\lambda'(0)<0$. For all sufficiently small positive $\theta$, every eigenvalue has strictly negative real part, including in physical time. The vector field is smooth near the positive-temperature equilibrium, so the equilibrium is locally exponentially attracting.

## 5. Combining groups

Use distinct sufficiently large $S$ across the finitely many groups, then choose one common $\theta>0$ small enough for every continuation, stability and disjointness requirement. The extra windows escape all ordinary contacts and do not overlap one another or any internal site in their own group. The lead occupations are fixed, hence the probe dynamics are a product over groups. Local exponential attraction persists in this product.

The new contacts use only the cold lead. The hot heat and power change arbitrarily little by taking first the $\eta$'s and then $\theta$ small enough. In particular the direct-only heat correction in [the four-probe proof](four.md) can restore $Q_*$ exactly at cost $O(k^{-2})$, without affecting any probe equation. There is at most one extra band per group before common refinement, so the $O(k)$ band and probe counts persist. Taking $k$ a small fixed multiple of $N$ proves the theorem.

## 6. Two extensions

**One lead per probe.** Split the shared vertex into two private vertices just after the triangle allocation and before the adjustment by $\eta$. Apply exactly the same construction to a four-cycle, using any cold vertex as vertex 1. For two independent intercept controls take the two original hot labels, whose intervals are disjoint. The proof of (1) already bounds every individual absolute amount, so it applies to the four vertices. All matrix arguments hold with seven damped directions on the invariant hyperplane and the same one remaining mode. Hence the sharp $N^{-2}$ order is also attainable with locally exponentially attracting isolated four-cycles and one lead per vertex.

**Uncertain storage.** Fix $0<m<M<\infty$. The same existence conclusions hold for one design simultaneously under every time-independent measurable probe density of states in $[m,M]$, with inventories and their evolution as in [the stability theorem](stable.md). The averaged lower bound used in Section 1 was for unit density. Here we address the attaining devices. At a fixed equilibrium the new capacity matrix has the same integral as $G_i$ with the density factor evaluated at $v_m+s/\theta$. The new matrix lies between $mG_i$ and $MG_i$ as quadratic forms. No derivative in $\theta$ of this factor is needed.

To check this, allow any fixed positive definite matrix $H$ in a compact spectral range containing all these capacity matrices for small $\theta$. Such bounds depend only on $m,M,k$ by (1) and the slope bounds. For $-H^{-1}D(0)$ the hyperplane proof uses $l^{\mathsf T}Hp=0$ and works uniformly by choosing $\rho$ small enough. Keep $p^*$ normalized by the original flat $G$. Then $l^{\mathsf T}Hp^*>0$ uniformly by closeness to $l$. Formula (5) is unchanged and the derivative of the eigenvalue with $H$ held fixed uses this new positive denominator. The simple eigenvalue and its derivative are continuous locally in $(H,\theta)$ by the implicit function theorem. Compactness gives a common small positive $\theta$ range on which this eigenvalue and all other real parts are negative for every $H$ in the range. In particular this holds for the actual capacity matrix at that $\theta$. The equilibrium itself is independent of storage.

This is an AI-assisted mathematical derivation for independent review.
