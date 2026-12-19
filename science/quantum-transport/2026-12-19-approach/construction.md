# Three probes at the six-edge limit with a two-ninths correction

Use the conventions of [the many-probe theorem](../2026-12-19-many-probes/sharp_many.md), with one mode at each terminal and $T_H>T_C>0$. Write
$$
 \Delta=T_H-T_C,\quad g=\beta_C-\beta_H,\quad h=\beta_H/g,\quad
 v=V/\Delta,\quad E_0=T_Hv,\quad z=g(E-E_0).
$$
Choose $v>0$ maximizing $v^3w(v)$ with $F(x)=(1+e^x)^{-1}$ and $w=-F'$. This fixes the bias $V$. Write $K_*=(9/8)(T_H/T_C)\Delta^2v^3w(v)$.

**Construction.** There exist ten disjoint bands of complete reciprocal swaps, one per edge, with three individually balanced probes and efficiency exactly $(1-\delta)\Delta/T_H$ for every sufficiently small positive $\delta$. They attain
$$
       P=6K_*\delta^2\left(1-\mathcal C\delta^{2/9}
                              +O(\delta^{1/3})\right).
$$
The coefficient $\mathcal C$ below is positive. It refers to the specified family. No optimality of this coefficient is assumed. All temperatures stay close to the lead temperatures and the energy range remains bounded.

## 1. One simultaneous scaling

Set
$$
 t=\delta^{1/9},\qquad L_*=\tfrac32 g E_0,\qquad
 \Gamma_0=\tfrac12 w(v)L_*^2,\qquad L=L_*(1+t).
$$
Fix arbitrary constants $a,B,c>0$. Use two hot-side terminals $H_0=H,H_1$ and three cold-side terminals $C_0=C,C_1,C_2$ with affine logits
$$
 \begin{aligned}
 x_{H_i}&=v+(h+ia t^4)z+iL t^9,\\
 x_{C_j}&=v+(h+1-jc t^4)z+b_j B t^4,\qquad (b_0,b_1,b_2)=(0,1,-1).
 \end{aligned}
$$
All slopes are positive for small $t$. Every logit is therefore a Fermi state with positive temperature and finite potential.

Normalize the particle current in $dz$ by $\Gamma t^{18}$, where $\Gamma$ is close to $\Gamma_0$. On each cross edge $H_i\to C_j$, the slope gap, crossing in $z$, and target particle currents are
$$
 d_{ij}=1-(ia+jc)t^4,\quad
 Z_{ij}=\frac{iLt^9-b_jBt^4}{d_{ij}},\quad
 (q_{ij})=
 \begin{pmatrix}
  1&1+tW&1-tW\\
  1&1+tU&1-tU
 \end{pmatrix}.
$$
Here $U,W$ will be bounded smooth controls. Let $R_j=q_{0j}+q_{1j}$ and $D=B/c$. The other four edges are as follows. Each slope gap is $t^4$ times the displayed positive factor.

| Edge name | Orientation | Crossing | Slope factor | Target current |
|---|---|---:|---:|---:|
| $H$ | $H_0\to H_1$ | $-Lt^5/a$ | $a$ | $3$ |
| $21$ | $C_2\to C_1$ | $-2D$ | $c$ | $Y$ |
| $10$ | $C_1\to C_0$ | $D$ | $c$ | $R_1+Y$ |
| $20$ | $C_2\to C_0$ | $-D/2$ | $2c$ | $R_2-Y$ |

The control $Y$ is near $-2/3$. Particle balance at each of the three probes is now automatic. The total normalized hot current is six. The table's edge names without a pair of indices always refer to internal edges.

## 2. Exact currents with smooth moment errors

For a single edge $e$ let $Z_e$ be the crossing, $X_e$ its common logit value and $q_e$ the desired signed normalized current. Write the slope gap as $t^{r_e}\kappa_e$, using $r_e=0,\ \kappa_e=d_{ij}$ on a cross edge and $r_e=4$ with the table factor otherwise. Set $\ell_e=9-r_e/2$, so the bandwidth in $z$ will be of order $t^9$ or $t^7$. All $q_e$ are nonzero near our limiting controls. Use a swap from $Z_e$ to $Z_e+\operatorname{sgn}(q_e)t^{\ell_e}l_e$ with $l_e>0$. Integrals are taken over the interval in increasing order.

With $s$ the nonnegative distance along this interval in units of $t^{\ell_e}$,
$$
 F(x_{\rm from})-F(x_{\rm to})
 =\operatorname{sgn}(q_e)t^{r_e+\ell_e}\kappa_e s\,\bar w_e(s),
$$
where $\bar w_e$ averages $w$ on the line segment joining the two logits at that point. This average is smooth by integration over a fixed unit parameter interval. The normalized particle current is exactly
$$
 \operatorname{sgn}(q_e)\frac{\kappa_e}{\Gamma}
               \int_0^{l_e} s\,\bar w_e(s)\,ds .
$$
At $t=0$ this equals $q_e$ for $l_e=\sqrt{2\Gamma|q_e|/(\kappa_e w(X_e))}$, and its derivative in $l_e$ is nonzero. The implicit function theorem gives smooth positive widths realizing all prescribed currents exactly. The displayed rescaled integrals supply smooth extensions at zero, even when a signed current is negative.

The normalized $z$ moment is $Z_e q_e+m_e$, with
$$
 \begin{aligned}
 m_e&=t^{\ell_e}\frac{\kappa_e}{\Gamma}\int_0^{l_e}s^2\bar w_e(s)\,ds\\
    &=t^{\ell_e}\left(\frac23
        \sqrt{\frac{2\Gamma}{\kappa_e w(X_e)}}\,|q_e|^{3/2}
        +O(t^{\ell_e})\right).                                    \end{aligned} \tag{1}
$$
Indeed $\bar w_e=w(X_e)+O(t^{\ell_e})$ on the bounded rescaled interval, so the width formula at zero holds with error $O(t^{\ell_e})$ using the current parameters. In particular $m_e>0$ for either current sign. The edge entropy in $dz$, divided by $\Gamma t^{18}$, is $t^{r_e}\kappa_e m_e$.

## 3. The independent moment equations

Denote cross moments by $N_{ij}=Z_{ij}q_{ij}+m_{ij}^{\times}$ and their column sums by $M_j=\sum_i N_{ij}$. Use $m_H,m_{21},m_{10},m_{20}$ for the internal errors. The three remaining balances require the following expressions to vanish.
$$
 \begin{aligned}
 F_H &=\sum_j N_{1j}+3Lt^5/a-m_H,\\
 F_1 &=M_1-2D Y+m_{21}-D(R_1+Y)-m_{10},\\
 F_2 &=M_2+2D Y-m_{21}+(D/2)(R_2-Y)-m_{20}.
 \end{aligned}
$$
The cold equations would be dependent at zero. Eliminate $Y$ in their crossing terms first.
$$
 F_1+2F_2=M_1+2M_2+D(R_2-R_1)-m_{21}-m_{10}-2m_{20}.
$$
Use $F_H/t^5,(F_1+2F_2)/t,F_1$ as equations. These have smooth extensions with values at zero
$$
              3L_*/a-2BU,\qquad -2D(U+W),\qquad -D(2+3Y).         \tag{2}
$$
In the first equation the order-$t^4$ terms cancel since the opposite cold offsets are equal in magnitude. The perturbed currents on those two edges give $-2BUt^5$ and all finite-width errors are $O(t^7)$ or smaller. In the second equation $M_j=O(t^4)$ and $R_2-R_1=-2t(U+W)$. The smooth expansions and these cancellations justify both divisions.

Let $\mathcal S=\sum_e t^{r_e}\kappa_e m_e$ be total normalized entropy. With exact balances the physical current and entropy are $J=6\Gamma t^{18}/g$ and $S=\Gamma t^{18}\mathcal S/g$. As $S=g(Q-E_0J)$, achieving the requested efficiency is equivalent to
$$
             (1-t^9)\mathcal S/t^9-6gE_0=0.                       \tag{3}
$$
By (1) this fourth equation is smooth at zero and there equals
$$
             4\sqrt{2\Gamma/w(v)}-6gE_0=0 .
$$
Its derivative in $\Gamma$ is strictly positive. Together with (2) this gives an invertible Jacobian in $(U,W,Y,\Gamma)$ at
$$
           U_*=\frac{3L_*}{2aB},\qquad W_*=-U_*,
           \qquad Y_*=-2/3,\qquad \Gamma=\Gamma_0 .
$$
Thus all balances and the efficiency equation hold exactly for smooth controls at small positive $t$. The moments in $z$ give the physical energy balances because $z$ is an affine coordinate and particle balance holds.

## 4. Power and separation of the ten bands

For an internal edge $e$, write $X_e^0$ for the limiting common logit. It is $v$ at $H$ and $v+(h+1)Z_e$ on the other three. Denote its limiting current by $q_e^0$, in table order $3,-2/3,4/3,8/3$. Define
$$
 A_0=\frac34(U_*^2+W_*^2)
       +\sum_{e\ {\rm internal}}
        \sqrt{\frac{\kappa_e w(v)}{w(X_e^0)}}\,|q_e^0|^{3/2}.
$$
On cross edges $X_e=v+O(t^4)$ and $\kappa_e=1+O(t^4)$. The sum of the $q_{ij}^{3/2}$ has no linear correction by the two opposite pairs. Its quadratic correction is $\tfrac34(U_*^2+W_*^2)t^2$. On each internal edge $r_e+\ell_e=11$. Hence (1) gives
$$
 \frac{\mathcal S}{t^9}
 =\frac23\sqrt{\frac{2\Gamma}{w(v)}}(6+A_0 t^2+O(t^3)).
$$
Using (3),
$$
 \frac{\Gamma}{\Gamma_0}=1-\frac{A_0}{3}t^2+O(t^3),
 \qquad P=\frac{6V\Gamma}{g}t^{18}.
$$
Since $V\Gamma_0/g=K_*$, the claimed expansion holds with $\mathcal C=A_0/3$.

It remains to check the one-mode constraint. The three internal cold crossings are distinct nonzero constants, and the hot crossing is asymptotic to $-L_*t^5/a$. Internal widths are $O(t^7)$. The two cross columns $j=1,2$ have centers asymptotic to $-b_jBt^4$. Within either column the separation is asymptotic to $aBt^8$, larger than the $O(t^9)$ widths. The remaining column has centers zero and $Lt^9/(1-at^4)$. Its first band points to the right and has width
$$
                     t^9(L_*+O(t^2)).
$$
This follows from the width estimate in Section 2 with $q_{00}=1$, $d_{00}=1$, $X_{00}=v$ and $\Gamma=\Gamma_0+O(t^2)$. The second band starts at $t^9(L_*+L_*t+O(t^4))$ and also points right. This is why the small extra factor $1+t$ was included in $L$. All ten intervals are disjoint. Using just one transposition on each and reflection elsewhere gives a reciprocal unitary.

This is an AI-assisted research proposal for independent review.
