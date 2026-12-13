# Why the fully charged strip cannot close

Suppose the endpoint and staircase equalities at the end of [the cut proof](cuts.md) all hold. Both corners and all four arms are unit; in particular $\alpha=\gamma$ and the core has reflection symmetry. Put $X_*=X_1,\ Y_*=Y_1$. At this end we have
$$
 JX_*=TY_*=JV=d,\quad QX_*=PY_*=X_*Y_*=1,
 \qquad QZ=1,\quad RZ=Y_*Z=d,                             \tag{10}
$$
and the reversed conditions hold at the other end. We use fresh angle names $A_0,B_0$, not the upper bound $A$ in the main proof.

## 1. Local coordinates

The points $T,X_*$ are reflections of each other in the perpendicular bisector of $JY_*$. Indeed they interchange distances $1,d$ to those ends. They are on the same side of $JY_*$ as $P$, because $PJ=PY_*=1$, $JY_*\le d<1$ and $PT,PX_*<1$: for $T$ the angle $PJT$ is below $60^\circ$ whereas $PJY_*$ is above $60^\circ$; use the analogous angles at $Y_*$ for $X_*$. Hence $PX_*=PT=x$. Also $X_*,V$ are the two distinct intersections of the unit circle at $Q$ and the $d$-circle at $J$, so reflection in $QJ$ interchanges them and exchanges $P,T$. Thus $TX_*=PV=h$.

The core reflection exchanging the ends sends $X_*$ to $Y_t$ and $Y_*$ to $X_s$. The first follows from the same two-circle characterization with $V$ excluded. The second follows since $Y_*$ is at one from $P,X_*$ and on the inner side of the polygon edge $PX_*$, uniquely determining it. No symmetry of the intermediate cut lists has been assumed.

Put $x=2\sin A_0$, $JY_*=2\sin B_0$ with $0<A_0,B_0<\pi/6$. For this file only set $P=0,J=1$ in the complex plane, choosing $T$ below the real line. We get
$$
 T=1-e^{2iA_0},\qquad Q=1+\lambda e^{iA_0},
 \qquad Y_*=e^{-2iB_0},\qquad X_*=e^{-2iB_0}(1-e^{-2iA_0}),
 \qquad 0<\lambda=w_x<1/2 .
$$
Indeed $Q$ extends beyond $J$ on the bisector of $PT$; the ray $PY_*$ is between $PJ$ and $PT$ by (4) of the cut proof, and the formula for $X_*$ follows by reflection. In particular
$$
 QY_*>JY_*,\qquad h=2x\cos(A_0+B_0),\qquad
 \delta=8\sin A_0\sin B_0\cos(A_0+B_0).                    \tag{11}
$$
For the first comparison subtract squares to get $\lambda^2+2\lambda(\cos A_0-\cos(A_0+2B_0))>0$.

## 2. Alternation and closure

For a chain of unit edges with two-step chords in $(0,1)$ and all three-step chords equal to $d$, orient the consecutive edge vectors with alternating signs. The successive signed angles between these adjusted unit vectors have absolute values in $(0,\pi/3)$. For successive angles $\theta,\phi$,
$$
          \delta=8\sin(\theta/2)\sin(\phi/2)\cos((\theta+\phi)/2).
$$
This follows by squaring the three-edge sum with alternating signs. Thus all angles have the same sign and their absolute values repeat with period two by strict increase in each argument on $(0,\pi/3)$ (differentiate). Call the absolute angles bends. A bend $\theta$ gives two-step chord $2\sin(\theta/2)$.

In our strip every step turns and each missing cross corner at a turn has length $d$. The occupied cells are therefore an alternating unit chain, extended by the corresponding arm at each end. If the first step increases the $X$ index, the chain begins $Q,X_1,Y_1,X_2,\ldots$; otherwise it begins $P,Y_1,X_1,Y_2,\ldots$. The final arm is to $R$ if the last step increases $Y$, to $V$ if it increases $X$. The end extensions at $d$ in the strip account are exactly the first and last three-step chords; the other three-step chords are the turn equalities. All its two-step chords are subunit by the polygon inventory. Thus the chain has $c+2$ vertices and $c$ bends. The sum of these bends is below $\pi$: its alternating blocks lie in the disjoint boundary lists
$$
                       P,X_1,\ldots,X_s,R;\qquad Q,Y_1,\ldots,Y_t,V .
$$
A line separates the two lists strictly (cut the polygon in the two intervening gaps). Hence all adjusted directions lie in one open semicircle, and all turns have the same sign.

We show
$$
                 B_0\le A_0,\qquad \sin B_0<.131 .          \tag{12}
$$
Recall $c\ge7$.

* If $c$ is even, $s=t$. In either spelling the first and last two-step chords are equal by the end reflection in §1. Since there are evenly many bends, they all equal some $\psi$.

  If the start is $P,Y_1,X_1$, the end is $Y_t,X_s,V$. Prepend $T,J$ and append $L,T$. This preserves the chain tests: the new three-step chords are $TY_*, JX_*$ and their reflections; the new two-step chords are $x,JY_*$ and their reflections. Thus $A_0=B_0=\psi/2$. The closed chain has $c+5$ unit edges and constant ordinary turning angle of magnitude $\pi-\psi$.

  If the start is $Q,X_1,Y_1$, the end is $X_s,Y_t,R$. Prepend $Z$; the new tests are $ZX_1<1,\ ZY_1=d$. Here $QY_*=2\sin(\psi/2)>2\sin B_0$, so $B_0<\psi/2<A_0$ by (11) and strict increase in the bend formula. All the vertices lie on a circle with constant signed central step of magnitude $\pi-\psi$: for a chain with constant nonzero turn, the successive unit vectors are related by one rotation and their partial sums lie on its circle, by the geometric sum formula. On this circle $Z$ has two different points $Y_1,R$ at $d$. They must have opposite angular offsets from $Z$, at chain indices $3$ and $c+2$ counting $Z$ as zero.

  In both cases $(c+5)(\pi-\psi)$ is a multiple of $2\pi$ (in the closed case use the geometric sum formula as well). Hence $(c+5)\psi$ is an odd multiple of $\pi$. It is below $3\pi$ since $c\psi<\pi$ and $\psi<\pi/3$. Thus $B_0\le\pi/(2(c+5))$.
* If $c$ is odd, reverse the spelling of the core if needed so the chain is
$$
                     Q,X_1,Y_1,\ldots,Y_t,X_s,V .
$$
  Now the period-two rule gives $QY_1=Y_tV=x$, so $B_0<A_0$ by (11). Continue the chain after $V$ with
$$
                        L,T,J,P,Y_1,X_1 .
$$
  All new two-step chords are subunit: $X_sL,VT,LJ,TP,JY_1,PX_1$ (use $JL<QL<1$). The new three-step chords are $Y_tL,X_sT,VJ,LP,TY_1,JX_1$, all at $d$. Thus the bends repeat $2A_0,2B_0$ in some order. The ending directed edge $Y_1X_1$ reverses the earlier $X_1Y_1$; their indices differ by $c+5$, even. The alternating signs are therefore the same, and the sum of the intervening bends is an odd multiple of $\pi$. This sum is $(c+5)(A_0+B_0)$ and is below $3\pi$: at most the original $c$ bends and six new bends, each new bend below $\pi/3$. Hence $B_0<(A_0+B_0)/2=\pi/(2(c+5))$.

This proves (12), since $\pi/24<.131$.

## 3. A strict local inequality

Write $a=\sin A_0,\ b=\sin B_0$, $C=\cos A_0$, $U=\cos(A_0+B_0)$, $v_0=\sin(2A_0+2B_0)$, $k=b/a\le1$. First $A_0<\pi/12$. Indeed $h=4aU\ge4a\cos(2A_0)$, which is at least one on $[\pi/10,\pi/6]$ by concavity of $4a-8a^3$ as a function of $a$ and its two endpoint values. Thus $A_0<\pi/10$. By (11),
$$
 1\ge h^2+\delta=8a\cos(A_0+B_0)\sin(2A_0+B_0)
       >4\sin^2(2A_0),
$$
since the product increases from $B_0=0$ with derivative $\cos(3A_0+2B_0)>0$. So $a<.26$.

Write $R=e^{2i r}$, where $r>0$ because $PR$ is beyond $PQ$ away from $PJ$ in the polygon order. The angular separation at $P$ from $R$ to $Y_*$ is $2(r+B_0)<\pi/3$ because $RY_*<1$ ($t\ge2$) and the rays are in the active open semicircle. Comparing $RT^2=D^2$, $PQ^2=D^2$ and $QX_*^2=1$ in the coordinates of §1 gives
$$
 \begin{aligned}
 p&=4x\sin r\cos(A_0-r)=\lambda(2C+\lambda),\\
 p-\delta&=2\lambda x v_0,\\
 \sin r\cos(A_0-r)&=bU+\lambda v_0/2 .                     \tag{13}
 \end{aligned}
$$
We have $B_0<r<A_0+B_0$. For the upper bound $\lambda v_0/2<a$ since $\lambda<1/2,v_0\le4a$; at $r=A_0+B_0$ the left side of the last line equals $bU+a$. At $r=B_0$ it is $bU+2ab^2$, strictly smaller than the right side: indeed $\lambda>\delta/2.5=8abU/2.5$ and $v_0\ge\sin(4B_0)>3b$. Use strict increase on $[0,\pi/6]$.

Since $Z$ sees $R,Y_*$ at the same distance $d$ and $PR=PY_*=1$, we have $Z=l e^{i(r-B_0)}$, $l=PZ>0$: the opposite ray is impossible by $d<1$. Also $l\le\lambda$. In fact the argument of $Q=1+\lambda e^{iA_0}$ is strictly between zero and $A_0/2$, so the projection of $Q$ onto the ray of $Z$ is at least that onto angle $A_0$. On the latter ray the unit circle at $Q$ has radial roots $\lambda,\lambda+2C$. Increasing the projection increases the larger root and decreases the smaller one. Use $QZ=1$, $l\le d<1$.

Subtracting $Y_*Z^2=d^2$ from $QZ^2=1$, and using (13), gives
$$
 \lambda x v_0=l[2b\sin r+\lambda\cos(A_0-r+B_0)] .
$$
As $\lambda\le2x\sin r/C$ by (13), it follows that
$$
                   v_0\le(k+2/C)\sin r .
$$
But $\lambda(2C+\lambda-2xv_0)=\delta=4xbU$, so
$$
 \lambda\le\frac{2xbU}{C-xv_0},\qquad
 \sin r\le\frac{bU}{C-xv_0}
$$
by (13) and $\cos(A_0-r)\ge C$. The denominator is positive as checked below. Substituting $v_0=2a(\cos B_0+kC)U$ yields
$$
           2(\cos B_0+kC)(C-xv_0)\le k(k+2/C).
$$
This is impossible. Divide by $1+k$, use $\cos B_0\ge C$, $xv_0\le4a(a+b)$, and the following rational bounds from (12). For each interval the penultimate column is a strict lower bound for the left side after division; the last is a strict upper bound for the right. Substitute the indicated lower $C$ and upper $k$ (the ratio on the right is increasing in $k$) and $b<.131$.
$$
\begin{array}{c|c|c|c|c}
 a & C> & k\le & 2C(C-4a(a+b))> & k(k+2/C)/(1+k)<\\ \hline
 (0,.15]     &.988&1    &1.61&1.52\\
 (.15,.20]   &.979&.874 &1.39&1.37\\
 (.20,.23]   &.973&.655 &1.24&1.08\\
 (.23,.26)   &.965&.57  &1.07&.97
\end{array}
$$
This proves the obstruction. All decimal guards are rational; no limiting regularity argument or numerical search for a polygon is required.
