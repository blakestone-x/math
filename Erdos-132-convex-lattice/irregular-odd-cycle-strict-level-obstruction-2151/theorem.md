# The strict alternating level is impossible on a doubly rich odd diameter cycle

Let the whole diameter graph of $n$ distinct planar sites be one simple odd cycle of length $h\ge7$ and isolated vertices. There are no attached edges. Normalize the three largest distinct distances to $D>1>d$, and let $\mu$ count unordered pairs. Assume
$$
                         \mu(1)>n,\qquad \mu(d)>n .
$$
Use the diameter traversal $T_i$, angles $\theta_i=\angle T_{i-1}T_iT_{i+1}$, unit-disk arcs $C_i$ centered at $T_i$, and mixed-contact values $v_i$ of [2107](../irregular-odd-diameter-cycle-contact-ledger-2107/theorem.md). Thus $v_i$ is the number of $d$-contacts from actual sites on the closed arc to $T_{i-2},T_{i+2}$, minus the number of sites on the open arc. There is at most one contact per flank. A site on the open arc is a **single**.

**Theorem.** Every index with $v_i=2$ has
$$
                 \theta_{i-1}=\theta_i=\theta_{i+1}=\theta_*,
                 \qquad 2\cos\theta_*-1=1/D .
$$
In particular, each component of unit joins containing such an index is constant at $\theta_*$. This applies to every missing-join pattern and to arbitrary compatible isolated sites. It does not force the other components to be constant, nor does it prove rarity. The equality alternative genuinely occurs, for example in the regular family of [2089](../top-three-rank-obstruction-2089/theorem.md).

The proof is computer-assisted. A two-variable interval check below excludes the **entire** strict alternative $\lambda>\tau$ of [2124](../odd-cycle-alternating-block-surplus-2124/theorem.md), not just a choice of the number or locations of the missing joins.

## 1. The forced local arrangement

Write $p=D^2-1,\ \delta=1-d^2$ and
$$
 F(v,w)=8D^2\sin(v/2)\sin(w/2)\cos((v+w)/2).
$$
A join between successive angles $v,w$ has squared leg length $D^2-F(v,w)$; it is unit when $F=p$ and missing otherwise. All angles are in $(0,\pi/3)$, and $F$ increases strictly in each. By 2107 §§1–4 there are at least two indices with $v_i=2$, and all have the same angle triple $(\lambda,\tau,\lambda)$ with $F(\lambda,\tau)=p$ and $\lambda\ge\tau$. The inequality is a consequence of the contact ledger, not a freedom to permute the angles. At these centers both opposite junctions are selected and pay the $d$-contacts.

Suppose $\lambda>\tau$. The hypotheses of 2124 are exactly those above with this strict alternative. Its surplus-block theorem gives $h\ge9$, $2\lambda+\tau\le\pi/2$, and a boundary arc of value one at an angle $\lambda$, with inside neighbor $\tau$ across a unit join and outside neighbor $\gamma>\tau$ across a missing join of length $d$. Thus
$$
                 F(\lambda,\gamma)=p+\delta.
$$
For $\gamma\ne\lambda$ the boundary can moreover be chosen so that
$$
   2\lambda+\tau+\gamma\le\pi/2,\qquad
   \text{the exterior $\gamma$ arc has a single paying both flanks}.
$$
Its next angle is either $\lambda$ or an angle $\zeta$ with $F(\gamma,\zeta)=p$. These alternatives exhaust the theorem of 2124; no assertion about all other boundaries is needed. Also $D<1.14$ by [2095 §1](../simple-odd-diameter-cycle-structure-2095/theorem.md) and the $h\ge9$ estimate of [2117 §3](../three-subunit-legs-odd-diameter-cycle-rarity-2117/theorem.md).

For an arc of central angle $b$ in the mate wedge, measure a position $t$ from one bounding mate ray, and $b-t$ from the other. For the flank corresponding to a neighboring angle $2s$, the squared deficit from one at this position is, by 2117 (6)–(7),
$$
 J_s(t)=4D\sin s\,[\sin(s+t)-D\sin s].
$$
The junction on that side has displacement $\epsilon_{2s}=\arcsin(D\sin s)-s$ from the mate ray. The displacement paying that flank is unique when it exists: $s+t<\pi/2$, so $J_s$ is strictly increasing on the tested range.

Put
$$
   x=\lambda/2,\quad y=\tau/2,\quad \epsilon=\epsilon_\lambda,
   \qquad f=\tau-\epsilon,\quad \rho=\delta/p .
$$
At a value-two arc of central angle $\tau$, the opposite junction pays, giving $J_x(f)=\delta$. Since $D\sin x=\sin(x+\epsilon)$, subtraction of sines gives
$$
       \delta=8D\sin x\cos(x+y)\sin(y-\epsilon),
       \qquad \rho=\frac{\sin(y-\epsilon)}{D\sin y}.             \tag{1}
$$
In particular $0<\epsilon<y$.

At the chosen $\lambda$ end, the missing flank has opposite endpoint distance strictly below $d$ by 2107 §3. A positive net value therefore requires either the unit flank's opposite endpoint to pay, or one single to pay both flanks: there are only two slots and each single costs one. Thus
$$
     J_y(\lambda-t)=\delta,\qquad
     t=\epsilon_\gamma\quad\text{or}\quad J_{\gamma/2}(t)=\delta .    \tag{2}
$$
The first option is impossible when $\gamma=\lambda$, because the unit flank's opposite distance is then $\Phi(\lambda,\tau)<\Phi(\lambda,\lambda)=d$ by 2107 §3. This leaves exactly the following tests:

* **A.** $\gamma=\lambda$. Only the single option of (2) is possible.
* **B.** $\gamma\ne\lambda$ and the next angle after $\gamma$ is $\lambda$. The exterior single requires $\gamma=2f$ by uniqueness of $J_x$. Either option of (2) is possible a priori.
* **C.** $\gamma\ne\lambda$ and the next angle is $\zeta$ with $F(\gamma,\zeta)=p$. The exterior single requires $J_{\zeta/2}(\gamma-f)=\delta$. We will not need (2) for this case.

In B there is a useful cancellation. Subtract $F(\lambda,\tau)$ from $F(\lambda,\gamma)$, using $\gamma/2=2y-\epsilon$. The difference divided by $8D^2\sin x$ is $\sin(y-\epsilon)\cos(x+3y-\epsilon)$. By (1), division by the positive sine gives
$$
                        D\cos(x+y+f)=\cos(x+y).                   \tag{3}
$$

## 2. Normalization without singular divisions

We give all formulas used by the [exact verifier](verify.py). Put
$$
 u=\sin x,\quad a=u^2,\quad q=\sin y/u,\quad
 X=\sqrt{1-a},\quad Y=\sqrt{1-aq^2},\quad C=XY-aq.
$$
Here $C=\cos(x+y)$. Since $\lambda\le\pi/4$ and $y<x$, we have $0<a<147/1000$, $0<q<1$. The unit join gives
$$
 D^{-2}=1-8aqC>2500/3249 .
$$
Define
$$
 M=\frac{8D^2C}{DX+\sqrt{1-D^2a}},\qquad E=aqM,\qquad c_e=D-XE .
$$
Indeed $E=DX-\sqrt{1-D^2a}=\sin\epsilon/u$ by rationalization, so $c_e=\cos\epsilon$. Consequently
$$
 \begin{aligned}
 U&=2Yc_e-aM(1-2aq^2)=\sin f/(uq),\\
 c_f&=(1-2aq^2)c_e+2aqYE=\cos f,\\
 e_0&=\frac{E^2/(1+c_e)+MY}{D}=\frac{1/D-\rho}{a},
 \qquad \rho=1/D-ae_0 .
 \end{aligned}                                                   \tag{4}
$$
For the last identity expand (1) and use $1-c_e=aE^2/(1+c_e)$. Dividing (3) in difference form by $Daq$ yields the necessary zero in case B:
$$
           0=\frac{8DC^2}{D+1}-\frac{CqU^2}{1+c_f}-(Y+Xq)U .    \tag{5}
$$
Here $(D-1)/(Daq)=8DC/(D+1)$ and $1-c_f=aq^2U^2/(1+c_f)$.

Next determine the exterior angle. The identity
$$
 F(2s,b)=4D^2\sin s\, [\sin(s+b)-\sin s]
$$
gives
$$
 R=1+2(1+\rho)qC=\sin(x+\gamma)/u,\quad Q=\sqrt{1-aR^2},
 \quad c_g=XQ+aR,\quad K=\sqrt{(1+c_g)/2}.
$$
Here $Q=\cos(x+\gamma)>0$, $c_g=\cos\gamma$, $K=\cos(\gamma/2)$. Define
$$
 V=\frac{2(1+\rho)C(1+(1+\rho)qC)}{(XR+Q)K},\qquad
 r=qV=\sin(\gamma/2)/u .                                        \tag{6}
$$
Indeed $r=(XR-Q)/(2K)$ and $(XR-Q)(XR+Q)=R^2-1$. Thus A needs $r=1$, while B and C need
$$
                   1000a(2+q+r)^2\le618,                         \tag{7}
$$
because $2u(2+q+r)\le2\lambda+\tau+\gamma\le\pi/2$ and $\pi<22/7$.

## 3. Contact tests

For any unit join $F(2s,b)=p$, put $v=\sin s/u$. Direct expansion gives
$$
 \frac{J_s(b-t)-\delta}{p}
   =a\left(e_0-\frac{4Dv^2}{D+1}\right)
      -\frac{v}{2qDC}\frac{\sin t}{u}
       \left[\cos(s+b)+\sin(s+b)\frac{\sin t}{1+\cos t}\right].    \tag{8}
$$
Indeed $J_s(b)=p/D-4D(D-1)\sin^2s$; subtract $J_s(b-t)$ using the half-angle identity. The apparent division by $q$ cancels in each use.

**C.** From $F(\gamma,\zeta)=p$, similarly to (6), put
$$
 R_z=r+2C/V,\quad Q_z=\sqrt{1-aR_z^2},\qquad
 X_z=\sqrt{(1+KQ_z+arR_z)/2},\quad
 z=(KR_z-rQ_z)/(2X_z).
$$
These give $R_z=\sin(\gamma/2+\zeta)/u$, $X_z=\cos(\zeta/2)$, $z=\sin(\zeta/2)/u$. Taking $s=\zeta/2,b=\gamma,t=f$ in (8), case C requires
$$
 \begin{aligned}
 W&=X_zc_g-2azrK+(zc_g+2X_zrK)\frac{aqU}{1+c_f},\\
 0&=a\left(e_0-\frac{4Dz^2}{D+1}\right)-\frac{zUW}{2DC}.
 \end{aligned}                                                    \tag{9}
$$

**A and B.** For (2) use $s=y,b=\lambda$ in (8). Write
$$
 A=Y(1-2a)-2aqX=\cos(y+\lambda),\quad
 B=q(1-2a)+2YX=\sin(y+\lambda)/u,\quad
 T=e_0-4Dq^2/(D+1).
$$
For an endpoint $t=\epsilon_\gamma$, put
$$
 M_g=\frac{8D^2C}{DK+\sqrt{1-D^2ar^2}} .
$$
Then $\sin t/u=raqM_g$, $\cos t=D-KaqM_g$ by the same rationalization as before. Dividing (8) by $a$ gives the required zero for the endpoint option in B:
$$
             0=T-\frac{rqM_g}{2DC}
                       \left(A+B\frac{a^2rqM_g}{1+D-KaqM_g}\right).   \tag{10}
$$
For a single paying the exterior flank,
$$
 R_f=D(r+2\rho C/V)=\sin(\gamma/2+t)/u,\quad
 Q_f=\sqrt{1-aR_f^2},\qquad L=KR_f-rQ_f=\sin t/u
$$
by $J_{\gamma/2}(t)=\delta$. The single option in A or B requires
$$
              0=aT-\frac{L}{2DC}
                       \left(A+B\frac{aL}{1+KQ_f+arR_f}\right).    \tag{11}
$$
All angle sums whose cosines are taken by positive square roots are below $\pi/2$: each is a half-angle plus at most one full angle from $(0,\pi/3)$, or a half-angle itself. A negative radicand for an angle required by one branch excludes that branch.

## 4. Exhaustion and conclusion

Run `python3 -IB verify.py` and compare with [replay.txt](replay.txt). The checker encloses $[0,147/1000]\times[0,1]$ by rounding the first upper endpoint up to a multiple of $2^{-52}$. It bisects alternately in $a,q$ at a grid midpoint, keeping both closed halves. Only the original open domain is required: the canceled formulas remain usable on boxes touching $a=0$ or $q=0$. No physical configuration at those two boundaries is assumed.

For each box the verifier first applies the scale and angular restrictions. If (7) remains possible, it excludes C by (9) or an impossible radicand; otherwise C is already excluded. A box with $r\ne1$ and (5) impossible can now be discarded. When (7) and (5) both remain possible, the endpoint option in B must be excluded by (10). The remaining single option is tested by (11). The checker may impose extra work by also testing a branch on a box where it is not needed; it never discards a box on the basis of one branch alone while another is open.

All interval endpoints are integers over $2^{52}$. Products take all four endpoint products and round outwards; reciprocals require a positive lower endpoint. Square roots use integer square root on the nonnegative part with one extra upper grid unit. An inconclusive computation requests subdivision, not acceptance. The run exhausts 513 terminal boxes to maximum depth 15: 20 by scale, 78 by angular budget, 375 by the midpoint test after excluding C, and 40 by the final contact tests. There are no unresolved leaves.

Thus the strict alternative is impossible. We must have $\lambda=\tau=\theta_*$. From $F(\theta_*,\theta_*)=p$ we have $(2\cos\theta_*-1)^2=D^{-2}$, with the positive root since $\theta_*<\pi/3$. Strict increase of $F$ propagates this angle along every unit join of its component. $\square$
