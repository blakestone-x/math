# Matching the full spaces without dividing by a short length

We prove (4) of the [theorem](theorem.md) using the [rigid trace coordinates and cut flux](cuts.md). Index ordinary pieces by the surviving reference edges after the bridge subdivision. Each short half-edge runs between one artificial cut site and one real tip. The real tips of different short arcs are disjoint, including in the terminal cells. The marked face and incidence data are fixed throughout.

## 1. Transfer of the cut coordinates

Given a reference field $F$, choose a compatible primitive $q$, and freely choose one real function $z_e\in L^2(0,1)$ per short half-edge. At each reference cut set
$$
          R_i=A_i^0 t_i^0,\qquad d_i=t_i^0-M_i^0 R_i,\qquad
                    t_i^a=M_i^a R_i+d_i.                           \tag{1}
$$
Here $d_i$ is a vector of residual traces, not a translation. Its only possible nonzero coordinates are the two signed normal traces at $T,B$. They are $b_T-b_M,b_B-b_M$ in the reference. Since $L d_i=0$, we recover $R_i=A_i^a t_i^a$ and $d_i=t_i^a-M_i^a R_i$ exactly. A change in the primitive constant transports the same change on the other side. Both adjacent cells use this one map. In particular, the two marked tips of a single disappearing exterior arc have the same residual vertical velocity, not necessarily the same residual horizontal velocity.

Choose in each cell one incident cut $i(j)$, possible for $r\ge2$. Write $R_*=R_{i(j)}$ in the following local constructions, using the rigid velocity and the primitive as functions of physical points as in (2) of the cut proof. All points in the cell are at bounded distance from its chosen cut origin; no global position enters those formulas.

## 2. The actual tips and the other vertices

For a real vertex $v$ **not** incident to a short arc transport
$$
 \begin{aligned}
 V_v^a&=V_v^0+R_*(X_v^a)-R_*(X_v^0),\\
 q_v^a&=q_v^0+q_{R_*}(X_v^a)-q_{R_*}(X_v^0).
 \end{aligned}                                                       \tag{2}
$$

For a real short tip $v$, instead use the rigid data $R_i$ of its own cut. Let $c$ be its artificial midpoint, $\sigma=+1$ at the top and $-1$ at the bottom, and
$$
                D_v=V_v^0-R_i(X_v^0).
$$
The vertical component $D_{v,y}$ is the corresponding residual in (1). Parametrize the actual half-edge by distance $s\in[0,l]$ **from** $c$ **toward** $v$, retaining the previously chosen whole-edge normal $\nu(s)$ even when this traversal goes backwards. Let $\zeta=+1$ for traversal in the whole-edge orientation, $-1$ otherwise. Define
$$
 \begin{aligned}
 u^a(s)&=R_i(X(s))\cdot\nu(s)+\sigma D_{v,y}
                +\sqrt l\int_0^{s/l} z_e(y)\,dy,\\
 V_v^a&=R_i(X_v^a)+D_v+
     \left(\sigma D_{v,y}+\sqrt l\int_0^1 z_e(y)\,dy
                   -D_v\cdot\nu(l)\right)\nu(l),\\
 q_v^a&=q_c^a+\frac{\zeta}{\sqrt3}\int_0^l u^a(s)\,ds .
 \end{aligned}                                                       \tag{3}
$$
At the midpoint the prescribed signed normal in (1) is matched. At the real endpoint the normal projection agrees with the field. The tangential projection of the residual $D_v$ onto the actual tangent is unchanged by the final correction.

These operations are reversible. For a given actual half-edge, read $R_i$ and $D_{v,y}$ from (1), then recover $z_e(y)$ as $\sqrt l$ times the $s$-derivative of the residual field at $s=ly$ in (3). The component $D_{v,x}$ is determined by the tangential projection just noted, since the actual tangent has horizontal component of magnitude at least $1/2$. The reference $q_v^0$ is $q_c^0$. The last equation of (3) is automatic for given actual data by the primitive condition. Thus no permitted rapid variation on an actual short interval was removed.

## 3. Ordinary intervals and gluing

On each ordinary piece in cell $j$, use the normalized parameter $y\in[0,1]$ in the fixed edge orientation. First transport by
$$
 u^{\rm pre}(y)=u^0(y)
               +R_*(X^a(y))\cdot\nu^a(y)-R_*(X^0(y))\cdot\nu^0(y).
$$
Then add the unique polynomial of degree at most two correcting the two endpoint values and the integral to their actual prescriptions. The endpoints are the real projections from (2) or (3), or the shared trace from (1) at an artificial bridge midpoint. The desired integral in $y$ is $\sqrt3(q_{\rm end}^a-q_{\rm start}^a)/l^a$ with $l^a$ the actual length of this piece. Affine interpolation followed by a multiple of $y(1-y)$ gives the polynomial. All ordinary lengths are bounded below. When reversing the transfer, the reference interval's prescribed integral is already known from its recovered primitives, as are the endpoints. Thus the polynomial is known and the operation is invertible; equivalently the inverse is subtraction of the rigid difference followed by the same three-data correction in the reverse direction.

At each cut both sides match in precisely the six coordinates of [cuts.md](cuts.md). The velocity traces glue in $H^1$ and the primitive gives every area constraint. The construction and its inverse use only a harmless common additive gauge. This proves the linear bijection $\Phi$. It works on one cell also, without imposing a neighboring cell's data. If the input on that cell is rigid with $z=0$, all cut extractions give the **same physical** rigid and primitive, expressed in their own origins. The output is that rigid and primitive on the actual cell. No extra polynomial is then needed on the ordinary pieces. In particular globally corresponding rigid spaces match in both directions.

## 4. Uniform local estimates

Put $n_j=N_{0,j}(F)$, $Z_j=\sum_{e\text{ short half in }j}\|z_e\|_2^2$ and
$$
                 h_j=\epsilon\sqrt{n_j}+\sqrt{\epsilon Z_j}.
$$
We spell out the bounds with constants independent of the local opening lengths.

* Differences of any two $q$'s in this reference cell are bounded by $C\sqrt{n_j}$ by integrating along a path of bounded length and using Cauchy–Schwarz; the zero halves cost nothing. The middle trace $b_M$ is controlled by the $H^1$ trace estimate on the cell's positive bridge half. The top and bottom values are real endpoint projections. Consequently all the velocities, angular speeds and nonconstant parts of the extracted rigids have size at most $C\sqrt{n_j}$ in local coordinates. One may always subtract a constant from the cell's primitives for estimates.
* On the ordinary intervals, positions, unit tangents and normals in normalized parametrization are $O(\epsilon)$ close in $C^1$, and lengths differ by $O(\epsilon)$. Indeed the tangent rotates through $\kappa l y$ from its initial value and the position is obtained by integrating $l\tau$. The same estimates hold on either half bridge. On a short half the positions and normals are uniformly $O(\epsilon)$ from the corresponding mark and limiting normal, and $0<l\le\epsilon$.
* Equation (1) changes cut coordinates by $O(\epsilon\sqrt{n_j})$. From (2)–(3) the real velocity and primitive changes are at most $C h_j$. In (3) use $\nu(l)=\sigma(0,1)+O(\epsilon)$, $\|\int_0^y z_e\|_\infty\le\|z_e\|_2$, and the length factor in the primitive. All ordinary endpoint and normalized integral corrections are therefore at most $C h_j$, including the change from dividing by the new ordinary length. The transported ordinary profiles differ from their reference profiles by at most $C h_j$ in $H^1(0,1)$, since the rigid differences and the three-data polynomial have this bound.
* On a short half, $\int|u^a|^2\le C(\epsilon n_j+\epsilon^2 Z_j)$. For the derivative norm, rescale the derivative by $\sqrt l$. It is $z_e$ plus a term of $L^2(0,1)$ norm at most $C\sqrt{\epsilon n_j}$: the rigid normal derivative is bounded by $C\sqrt{n_j}$ even before rescaling. Thus the derivative energy differs from $\|z_e\|_2^2$ by at most $C(\epsilon n_j+\sqrt{\epsilon n_j Z_j})$.

For either the norm or the scaled energy on ordinary pieces, finite sums of changes of the derivative, mass, endpoint and vertex terms are bounded by
$$
 E_j=C\big[\epsilon(n_j+Z_j)+\sqrt{\epsilon n_j Z_j}\big].
$$
Indeed every reference datum entering these terms is bounded in the corresponding norm by $C\sqrt{n_j}$, the changes by $C h_j$ and the coefficients by $O(1)$ with changes $O(\epsilon)$. This also applies to the genuine endpoint terms of the short halves, which are present at both settings. Each cut correction changes by $O(\epsilon n_j)$ by (1) and the uniform coefficient estimate of [cuts.md §4](cuts.md#4-a-quadratic-extension-and-its-cancellation). Adding the new short integrals gives
$$
 \begin{aligned}
 |N_{a,j}(\Phi)-n_j-Z_j|&\le E_j,\\
 |P_j^a(\Phi)-P_j^0(F)-\sqrt3 Z_j|&\le E_j .
 \end{aligned}                                                       \tag{4}
$$
Use a larger absolute $C$ for both inequalities if necessary. **Only for the second line**, replace $F$ by $F-R$ on this cell, with $R$ its closest rigid in the cell norm. This is a local operation in the estimate, not an attempted gluing of independent motions. The left side is unchanged by linearity, rigid correspondence and the two local radical identities. By (3) of the theorem the $n_j$ on this right side may now be replaced by $C P_j^0(F)$. Summing, using the telescoping and Cauchy–Schwarz, proves the first two inequalities of (4) of the theorem.

## 5. A stronger estimate after cancelling the derivatives

For either unprojected form, $D=N-Q$ contains only vertex squares, endpoint products and $\int (1+\kappa^2)u^2$. At the marked geometry the internal edges are straight. At a vertex of the exterior cycle the two successive exterior right normals differ by an angle of magnitude $\pi/3$, including the zero contact marks. The difference of the two products of normal and tangential projections of any one velocity $V$ has absolute value at most $\sin(\pi/3)|V|^2$: write the product as $|V|^2\sin(2\theta)/2$ in an appropriate angular coordinate. At a remaining vertex there is no product. Therefore
$$
 d_j:=D_{0,j}(F)\ \ge\
       (1-\sqrt3/2)\sum_{\text{real vertices in }j}|V_v|^2+
               \sum_{\text{ordinary pieces in }j}\int (u^0)^2 .     \tag{5}
$$
Here $D_{0,j}$ groups the **raw, unscaled** terms of $N_0-Q_0$ by cells, with no cut correction. Each true vertex and all its endpoint products are in one cell. In particular $D_0=\sum d_j\ge0$ and $d_j\le C n_j$.

Revisit the bounds of §4 in this difference. The reference factors paired with changes of size $O(h_j)$ are now bounded by $C\sqrt{d_j}$ because no derivative and **no artificial midpoint value** enters (5)'s form. Thus
$$
 D_{a,j}(\Phi)-d_j
 \le C\left(\epsilon n_j+\sqrt{d_j}\,h_j+h_j^2+\epsilon^2 Z_j\right)
 \le C\left[\epsilon(n_j+Z_j)+\sqrt{\epsilon d_j Z_j}\right].
$$
The extra short mass is included here; the short derivative energy cancels identically, not just to leading order. This proves the last inequality of (4) of the theorem after summation. Estimates with $\sqrt{n_j}$ alone in place of $\sqrt{d_j}$ in this mixed term would not give the same all-index bound.
