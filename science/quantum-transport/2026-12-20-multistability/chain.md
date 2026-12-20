# The three-edge path already has unbounded multiplicity

The [many-state construction](many.md) allows both probes to contact both leads in order to bound their temperatures. Without the temperature inclusion requirement, the minimal connected graph suffices.

**Theorem.** Fix any two positive lead temperatures, possibly equal, and any positive integer $n$. For suitable lead chemical potentials a one-mode reciprocal path
$$
                    C\; -\; A\; -\; B\; -\; H
$$
has at least $n$ distinct regular, locally asymptotically stable positive-temperature solutions of all four floating-probe balances. Their chemical potentials lie strictly between the two lead values. Their lead currents are pairwise distinct. Only $n+2$ finite swap intervals are used, one per external link and $n$ on the internal link. The stability conclusion holds for every smooth symmetric positive definite capacity matrix in affine logit coordinates as in [the many-state proof](many.md).

The graph is minimal for multiple regular solutions. A probe leaf on an edge of positive measure must equal its neighbor's state, by testing the two balances with the logit difference. It can be deleted with zero current contribution. An unanchored component cannot give regular roots because a common state in the component is arbitrary, and the entropy identity of Section 7 of the many-state proof forces all its states equal. With at most three edges on the two leads and two probes, any connected graph is a tree. Unless both probes lie on the path joining the two leads, deleting probe leaves reduces it to at most one probe. Disconnected anchored components with just one lead likewise have only the common state. Thus the two-probe path is the unique three-edge possibility up to labels.

## 1. Positive prescribed slopes at the external contacts

Use physical energy $E=N x$ and logit functions
$$
       N[a_A+b_A x],\qquad N[a_B+b_B(x-1)] .
$$
Write $u=1/T_C>0$, $v=1/T_H>0$, both fixed. We seek contacts that pin the two intercepts directly to the respective leads, with effective slopes $u,v$. For $X>1$ sufficiently close to one put
$$
       B=\frac{(X+1)u+X^2 v/(X-1)}{2},
   \qquad C_*=\frac{(2-X)v-(X-1)^2u/X}{2}.
$$
Then $B>u$ and $0<C_*<v$. Choose a small positive $\eta$, let $L=XB$, and set
$$
\begin{aligned}
 b(x)&=\frac{L}{x+\eta},\qquad
 c(x)=v-\frac{x-1}{x}(b(x)-u),\\
 K&=(X-1-\eta)c(X),\qquad x_j=X+4j\eta,\qquad
 w_j=\frac{b(x_j)-u}{x_j}\quad(1\le j\le n).
\end{aligned}
$$
The quantities $K,w_j,b(x_j),c(x_j)$ are strictly positive for small $\eta$. Indeed at $\eta=0$ the displayed definitions give
$$
   b(X)=B,\qquad c(X)=C_*,\qquad
   c'(X)=\frac{(X-2)B+u}{X^2}=-\frac{C_*}{X-1}.
$$

Fix intercepts temporarily at $(a_A^*,a_B^*)=(-L,-K)$. For the slope pair $(b(x_j),c(x_j))$ the first Fermi step is centered at $x_j+\eta$. The second center is
$$
             1+K/c(x_j)=x_j-\eta+O_n(\eta^2).
$$
Indeed this holds without error at $x=X$, and the derivative in $x$ of $1+K/c(x)$ there is one at $\eta=0$. Thus only the sample $x_j$ is strictly between the two centers. Use the lead logits $N[-L+u x]$ and $N[-K+v(x-1)]$. Their centers $L/u$ and $1+K/v$ are strictly above and below the cluster, respectively, since at $\eta=0$ they straddle $X$ strictly. This yields the desired chemical potential ordering.

At these fixed intercepts the reduced equations are
$$
\begin{aligned}
 0&=u-b_A+\sum_l w_l x_l(f_A-f_B)(x_l),\\
 0&=v-b_B-\sum_l w_l(x_l-1)(f_A-f_B)(x_l).
\end{aligned}
$$
As in Section 1 of [the many-state proof](many.md), on a small closed slope ball around target $j$ the occupation differences converge in $C^1$ to $\mathbf 1_{l=j}$ with $N\to\infty$. Thus the maps converge there to the target minus the slope vector. The balls can be taken disjoint. Choose $N$ sufficiently large and finite to get a regular zero on each ball, with reduced Jacobian arbitrarily close to $-I$.

## 2. A single interval on each external edge

Set $r_A=0,r_B=1$, and $g=F(1-F)$ denoting the logistic density. Put
$$
       \lambda_i=\left(\frac{3}{2N g(Na_i^*)}\right)^{1/3}.
$$
Take $t>0$ sufficiently small. In the $x$ coordinate couple probe $i$ only to its indicated lead on $|x-r_i|<\lambda_i t$, and swap $A,B$ on $|x-x_j|< t^3 w_j/2$ for each $j$. All other modes reflect. Since $N$ and the samples are fixed, these $n+2$ windows are disjoint for sufficiently small $t$.

Use moments $1,x-r_i$ and divide by $N t^3$ when integrating in physical energy. Write the resulting particle residuals as $P$, the centered first moments as $S$. At the external windows use $x=r_i+t y$. Taylor expansion or symmetric integration gives smooth limits as $t\to0$.
$$
\begin{aligned}
 t^2P_i&\longrightarrow
     2\lambda_i[F(Na_i)-F(Na_i^*)],\\
 S_{i,\rm ext}&\longrightarrow
     d_i-b_i\frac{g(Na_i)}{g(Na_i^*)},\qquad (d_A,d_B)=(u,v).
\end{aligned}
$$
For the second line the leading constant integrates to zero against $y$ and the derivative uses $\int_{-\lambda_i}^{\lambda_i}y^2\,dy=2\lambda_i^3/3$. At the internal windows the scaled integrals converge smoothly to their point masses. At $a=a^*$ the limiting second block thus gives precisely the reduced equations. The first block has negative definite diagonal derivative in the intercepts, and zero slope derivative. Apply the implicit function theorem to $(t^2P,S)$ at each of the $n$ regular limiting zeros.

As in Section 3 of [the many-state proof](many.md), the unscaled negative Jacobian for $(P,S)$ has symmetric part positive definite for small $t>0$. In fact the intercept block grows as $t^{-2}$ times a matrix converging to a positive diagonal matrix. The off-diagonal blocks stay bounded, since the symmetric integral defining $t^2P$ has zero first derivative in $t$ at zero. The slope block approaches a matrix arbitrarily close to $I$ by choice of $N$. Positive definiteness carries over to physical coordinates by congruence, proving stability and regularity.

Finally the outgoing particle current from $C$ equals the net current from $A$ to $B$, by the particle equation at $A$. Dividing by $Nt^3$ and taking $t\to0$ followed by $N\to\infty$ gives $w_j$ on branch $j$. These are strictly positive and strictly decreasing in $j$ since $b(x)-u$ is positive and decreasing on the cluster. Take $N$ large and then $t$ small to preserve their order. The pure path carries current down the imposed bias. For engine states with strict temperature inclusion see [the four-contact family](many.md).

## 3. At least $n-1$ additional saddles on the same path

This refinement is void for $n=1$. Keep $u,v$ fixed and permit arbitrarily small perturbations of $K$ and of the internal weights $w_l$ after choosing the large finite $N$. Write $U(b,c),V(b,c)$ for the two reduced residuals. As in Section 6 of [the many-state proof](many.md), $U_b<0<U_c$, and between the extreme sink coordinates the first equation gives an analytic function $b=B_1(c)$. The scalar residual $V(B_1(c),c)$ crosses downward at each selected sink. There is at least one upward sign change in each intervening gap. We verify that the needed regular perturbations exist even with the external temperatures fixed.

At a reduced zero put $q=V_b/(-U_b)$. After solving the first equation, the scalar residual has derivatives in $w_l$ and $K$ given by
$$
    [q x_l-(x_l-1)]\,(f_A-f_B)(x_l),\qquad
    -\sum_l N w_l g(N[-K+c(x_l-1)])[q x_l-(x_l-1)],
$$
respectively. The two logits cannot agree identically at a zero, since then the reduced equations would require $b=u,c=v$ and the two distinct lead centers would coincide. Thus the occupation difference vanishes on at most one sample. The factor $q x_l-(x_l-1)$ likewise vanishes on at most one sample. For $n\ge3$ some weight derivative is nonzero. For $n=2$, if both weight derivatives vanish, the two factors vanish at different samples, and the derivative in $K$ is nonzero.

The scalar function is analytic on a neighborhood of the closed range of interest, and has finitely many zeros there since its derivatives at the sinks are nonzero. Pick one perturbation direction in $(K,w_1,\ldots,w_n)$ avoiding the finitely many null hyperplanes at the singular zeros. Near each such zero the scalar equation therefore expresses the perturbation parameter as an analytic function of $c$. This function is nonconstant, since otherwise the unperturbed zeros would not be isolated. Avoid its finitely many critical values on a smaller closed neighborhood. Simple zeros persist and no additional zeros arise on the remaining compact set for sufficiently small perturbations. The strict signs between sinks persist. This gives at least $n-1$ regular scalar zeros with positive derivative and hence negative reduced Jacobian determinant. Their slope coordinates lie between the extreme sink coordinates.

All strict conclusions about the original sinks persist under this small perturbation. For the additional roots the argument in Section 6 of [the many-state proof](many.md) applies with the leading intercept block a positive diagonal matrix in place of the identity. They continue to hyperbolic saddles with one unstable direction at small positive $t$, under both dynamics of [the finite examples](../2026-12-19-bistability/roots.md).
